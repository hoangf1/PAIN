"""
    PAIN

Julia recreation of NASA Propeller Aircraft Interior Noise (PAIN).
Propeller free-field source: CCBlade.jl + AcousticAnalogies.jl (replaces ANOPP).
See `docs/validation/VALIDATION_GUIDELINE.md` and `docs/guide/flowchart.md`.
"""
module PAIN

using LinearAlgebra
using JSON3
using FFTW
using CCBlade
using AcousticAnalogies
using AcousticMetrics
using Observables
using QML
using Dates
using PrecompileTools: @setup_workload, @compile_workload

# CairoMakie is loaded on the first plot, not by `using PAIN`: it took ~5 s of every GUI start (2026-11-21).
# The plotting entry points (`plot_case`, `plot_coverage_chart`, the `render_*` mode pictures) go through
# `_with_cairomakie`, which loads it once and runs the plotting body in the newest world, where its names resolve.
const _CAIROMAKIE_LOADED = Ref(false)

"""
    load_plotting!()

Load CairoMakie into PAIN (once). The plotting functions do this themselves; call it only before using CairoMakie
names through `PAIN` directly (as some tests do), from top level so the next statement sees them.
"""
function load_plotting!()
    if !_CAIROMAKIE_LOADED[]
        Core.eval(@__MODULE__, :(using CairoMakie))
        _CAIROMAKIE_LOADED[] = true
    end
    return nothing
end

_with_cairomakie(f, args...; kw...) = (load_plotting!(); Base.invokelatest(f, args...; kw...))

include("pain_settings.jl")          # phase 127 run-path constants as settings
include("method_options.jl")         # which options a run sets away from the shipped default (2026-12-23)
include("geometry.jl")
include("blocking.jl")
include("grid_extension.jl")
include("cyl2d.jl")
include("mrp.jl")
include("mrp_appd.jl")
include("propeller_ccblade.jl")
include("polars.jl")
include("freefield_digitized.jl")
include("trim_loss.jl")
include("pain_core.jl")
include("aircraft_provenance.jl")
include("uncertainty.jl")
include("mode_animation.jl")
include("noise_reduction.jl")
include("circular_cavity.jl")        # phase 43d: exact circular cavity + Donnell NR
include("high_freq_tones.jl")
include("hf_broadband.jl")
include("metrics.jl")
include("loudest_point.jl")          # phase 42 interior level at the loudest point
include("printed_outputs.jl")
include("validation_report.jl")
include("validation_cases.jl")
include("cases_isolation.jl")                    # isolation checks: free field, grid, blocking, cabin
include("cases_isolation_hand.jl")               # hand calculations behind the failing cases
include("cases_tp1964.jl")                       # TP-1964 bare cylinder, and the T1 root-cause helpers
include("cases_cr172428_test_article.jl")        # CR-172428 test article (App. A / App. B)
include("cases_tp1964_crossover.jl")             # TP-1964 with PAIN's changeover
include("sharp_bridges.jl")          # phase 59 Sharp sound bridges (CR-172490), option
include("bpm_airfoil_noise.jl")      # phase 48 airfoil self-noise (NASA RP-1218)
include("prop_broadband.jl")         # phase 48 propeller broadband at a field point
include("cases_tp2444.jl")                       # TP-2444 measured exterior
include("cases_broadband.jl")                    # propeller broadband (BPM, RP-1218)
include("cases_sound_bridges.jl")                # Sharp sound bridges
include("cases_cr3813_high_frequency.jl")        # CR-3813 high-frequency noise reduction
include("cases_input_checks.jl")                 # inputs and plumbing checks
include("cases_bemt_f1a.jl")                     # BEMT and F1A closed-form checks
include("cases_polars.jl")                       # section polars and the chordwise check
include("cases_mrp.jl")                          # App. D structural solver checks
include("cases_appb_per_mode.jl")                # NASA's App. B per-mode values
include("cases_cr172428_eta_t2.jl")              # CR-172428 Table 12 (η_T = 2.0)
include("cases_band_centre.jl")                  # the band-centre η_n rule
include("cases_pf105_deck.jl")                   # NASA's per-band PF-105 table
include("cases_flight_modes.jl")                 # Merlin IVC structural modes
include("cases_flight_run10.jl")                 # flight run 10, H2–H4
include("cases_cyl2d_printed.jl")                # CYL2D against PAIN's printed cabin modes
include("cases_cabin_frequency.jl")              # cabin-mode frequency (2-D part at 341 m/s)
include("cases_t1_appb.jl")                      # T1 on App. B's printed field
include("cases_commander695a.jl")                # Commander 695A cabin against CR-178004
include("cases_flight_loss_factors.jl")          # Merlin IVC loss factors (ISSUE-041)
include("cases_wall_reflection.jl")              # Eq. (43) blocking against Report 996 Fig. 10
include("cases_core.jl")                         # the original cases and the registry's finish
include("validation_map.jl")
include("validation_plots.jl")
include("validation_coverage.jl")     # phase 134 chain coverage chart
include("case_short_names.jl")       # 2026-12-22 short display names of the cases
include("validation_causes.jl")       # phase 145e why each not-met case is not met
include("gui_inputs.jl")            # phase 127 every input as a GUI field
include("gui_model.jl")
include("gui_main.jl")

export TEST_ARTICLE_L,
    TEST_ARTICLE_L_DEFAULT,
    test_article_length,
    test_article_length_overridden,
    set_test_article_length!,
    reset_test_article_length!,
    with_test_article_length,
    FuselageGeometry,
    floor_angle_deg,
    PRINTED_FLOOR_ANGLES,
    auto_floor_angle,
    PropellerPlacement,
    GridSpec,
    grid_points,
    grid_coverage,
    GRID_EDGE_RISE_DB,
    GRID_GROW_MAX_STEPS,
    grid_growth_step,
    incidence_angle_deg,
    blocking_factor,
    blocked_amplitude,
    BlockingVariant,
    R1,
    R2,
    delta_L_blocking_dB,
    BLOCKING_P68_CHECKPOINTS,
    extend_line_to_grid,
    cyl2d_modes,
    cyl2d_modes_search,
    cyl2d_modes_solvable,
    Cyl2DResult,
    AcousticMode,
    CYL2D_C0,
    TABLE_C1_FREQ_HZ,
    TABLE_C1_GENMASS,
    TABLE_C1_SYMMETRIC,
    TABLE_C1_C0,
    cabin_frequency_3d,
    cabin_eps_3d,
    axial_truncation,
    cabin_modes_3d,
    mode_animation_frames,
    render_mode_animation,
    render_mode_frame_pngs,
    axial_factor,
    open_mode_window,
    mode_window_cmd,
    FIG_C3_PRINTED_ROWS,
    CYL2D_C1_DISPLAY_INPUTS,
    cyl2d_c1_for_display,
    mode_animation_cache_dir,
    structural_mode_display,
    coupling_display,
    render_structural_mode_png,
    structural_mode_frames,
    render_structural_frame_pngs,
    fill_cabin_modes_gui!,
    scale_acoustic_freq,
    acoustic_boundary_value,
    structural_modes,
    structural_modes_from_table_d1,
    fit_mrp_to_table_d1,
    match_ritz_to_table_d1,
    match_modes_by_identity,
    match_modes_by_shape,
    mode_shape_field,
    modal_assurance,
    channel_centroidal_I,
    angle_centroidal_I,
    StructuralModes,
    StructuralMode,
    structural_shell_psi,
    structural_floor_psi,
    TABLE_D1_CORE,
    TABLE_D1_FULL,
    AppDGeometry,
    AppDDeck,
    appd_nasa_deck,
    nasa_deck_modes,
    appd_test_article_geometry,
    appd_modes,
    build_structural_modes,
    APPD_READINGS,
    donnell_mushtari_frequency_Hz,
    appd_shell_harmonic_frequency_Hz,
    appd_shell_condensed_frequency_Hz,
    appd_generalized_mass_from_shape,
    appd_smeared_stringer_frequency_Hz,
    appd_constraint_residuals,
    appd_max_constraint_residual,
    appd_mode_orthogonality,
    shell_circumferential,
    coupling_factor,
    axial_coupling,
    FreeFieldHarmonicGrid,
    Observer,
    SourceResult,
    propeller_freefield_grid,
    synthetic_freefield_grid,
    evaluate_propeller_source,
    blade_station_check,
    grid_observers,
    hub_observers,
    R996_X_SIGN,
    pereira_observers,
    airfoil_area_over_chord2,
    naca4_area_over_chord2,
    station_area_over_chord2,
    report996_area_over_chord2,
    apply_table8_calibration,
    ScaledLoads,
    load_polar_set,
    PolarStats,
    PolarSet,
    section_polar,
    station_polars,
    AIR_MU_PA_S,
    measured_polar_series,
    interp_no_extrap,
    ccblade_section_operating_points,
    polar_coverage_recount,
    total_rms,
    pressure_coefficient_pc,
    pa_to_dyne_cm2,
    dyne_cm2_to_pa,
    blade_form_geometry,
    apply_blocking,
    freefield_from_e11_csv,
    delta_dig_dB,
    default_e11_paths,
    spl_dB_to_Pa,
    spl_dB_to_peak_Pa,
    peak_Pa_to_spl_dB,
    PainInputs,
    InteriorSpectrum,
    interior_spl,
    cabin_volume,
    tone_mean_square_pressure,
    generalized_force,
    generalized_force_amplitude,
    apply_rotation_direction_phases!,
    absorption_coefficient,
    C_OMEGA_THIRD_OCTAVE,
    nr_b,
    nr_c,
    nr_ln,
    nr_arctan,
    nr_D,
    nr_brace,
    nr_band_integral_closed,
    nr_band_integral_quad,
    cylinder_surface_area,
    coupling_area,
    mass_law_factor,
    acoustic_modes_in_band,
    acoustic_crossover_band,
    apply_η_r_cap,
    volume_crossover_frequency_Hz,
    volume_crossover_band,
    tp1964_hf_inputs,
    cabin_interior_points,
    cabin_quadrature_points,
    point_tone_p2,
    point_volume_average,
    loudest_point,
    trimmed_modal_mass,
    app_a_modal_mass_per_area,
    r172428_appb_field,
    r172428_inputs,
    w_in_reverberant,
    noise_reduction_band,
    noise_reduction_spectrum,
    noise_reduction_test_article_inputs,
    CircularAcousticMode,
    circular_cavity_modes,
    besselj_prime_zeros,
    donnell_shell_modes,
    circular_coupling_factor,
    circular_acoustic_eps,
    loglog_interp_eta,
    eta_from_reverberation_csv,
    noise_reduction_band_circular,
    noise_reduction_spectrum_circular,
    hf_absorbing_areas,
    hf_trim_areas,
    hf_structural_band,
    hf_band_loss_factors,
    hf_transmission_coeffs,
    hf_pressure_ratio,
    hf_broadband_band_p2,
    hf_broadband_spectrum,
    g_resonance,
    expected_g_closed,
    expected_g_pi,
    expected_g_quad,
    tone_Q_H,
    modes_in_tone_band,
    band_average_loss_factors,
    tone_expected_value,
    tone_eq13_sample,
    resolve_crossover_Hz,
    tone_mean_square_pressure_pair,
    third_octave_centers,
    default_bands,
    nearest_third_octave,
    standard_third_octave_centers,
    validate_band_set,
    resolve_bands,
    containing_third_octave,
    third_octave_band_edges,
    snap_third_octave_center,
    loss_factor_override,
    structural_η_r_prime,
    acoustic_N,
    resolve_η_n_band,
    InsulationTable,
    load_insulation_table,
    pf105_table,
    pf105_deck_table,
    default_insulation_table,
    insulation_properties,
    insulation_range,
    TrimElement,
    InsulationLayer,
    LimpMass,
    TrimStack,
    element_matrix,
    stack_matrix,
    stack_extrapolated,
    trim_tau_insulation,
    trim_Cw,
    trim_admittance,
    trim_conductance,
    trim_tau,
    MechanicalPath,
    coupling_loss_factor_21,
    trim_tau_mechanical,
    phase3_trim,
    sine_integral,
    cin,
    ring_joint_acceptance,
    axial_joint_acceptance,
    structural_joint_acceptance,
    acoustic_loss_modal,
    acoustic_loss_average,
    absorption_from_loss_factor,
    structural_loss_vacuo,
    radiation_loss_factor,
    structural_loss_total,
    structural_loss_with_trim,
    structural_loss_coupled,
    a_weight_dB,
    sil_dB,
    overall_dBA,
    sil_from_third_octave,
    ValidationRecord,
    write_validation_record,
    run_pain_pipeline,
    evaluate_T1,
    evaluate_T2,
    validate_mrp_table_d1,
    parse_tagged_value,
    apply_aircraft_cabin_json,
    collect_nasa_defaults_used,
    provenance_header_labels,
    empty_provenance,
    NASA_DEFAULTS,
    nasa_default_m_wall,
    resolve_cabin_blocks,
    build_appd_geometry,
    parse_aircraft_trim_json,
    UncertaintyBudgetRow,
    UncertaintyBudget,
    UncertaintyChainCache,
    uncertainty_budget,
    active_budget_rows,
    nominal_sample,
    build_testarticle_cache,
    build_aircraft_cache,
    evaluate_uncertainty_sample,
    oat_sweep,
    monte_carlo_band,
    coverage_check,
    e16_measured_means,
    phase_bounding_cases,
    bbn_h1_residual_gradient_ratio,
    bbn_printed_pair_phase,
    uncertainty_report_md,
    UNC_REQUIRED_STATEMENTS,
    UNC_MC_N,
    UNC_MC_SEED,
    PainSettings,
    PAIN_SETTINGS,
    PAIN_SETTING_SPECS,
    pain_settings,
    with_pain_settings,
    c_omega,
    pain_settings_from_dict,
    pain_settings_diff,
    gui_input_specs,
    gui_field_values,
    gui_build_project,
    gui_run_args,
    gui_default_project_path,
    gui_set_input!,
    gui_open_project!,
    gui_save_project!,
    gui_reset_project!,
    main,
    make_gui_observables,
    run_pain_gui!,
    PlotSeries,
    PlotSpec,
    FigureRef,
    ValidationTableRow,
    ValidationCase,
    ValidationCaseResult,
    VALIDATION_CASES,
    VALIDATION_CASE_ORDER,
    list_validation_cases,
    validation_case_runnable,
    run_validation_case,
    format_validation_result,
    plot_case,
    validation_figure_path,
    validation_figure_stale,
    validation_figure_dir,
    VALIDATION_FIGURE_DIRS,
    validation_source_figure_path,
    case_error_summary,
    case_error_summary_path,
    write_case_error_summary,
    recorded_case_errors,
    validation_scoreboard_markdown,
    write_validation_scoreboard,
    no_verdict_cases_markdown,
    no_verdict_cases_path,
    write_no_verdict_cases,
    has_verdict,
    on_validation_map,
    VALIDATION_SOURCE_FIGURE_FALLBACKS,
    CaseInfo,
    MapBlock,
    ValidationMap,
    CASE_INFO,
    VALIDATION_MAPS,
    validation_guideline_path,
    case_records_path,
    validation_status_path,
    parse_validation_guideline_section,
    load_validation_docs!,
    reload_validation_docs!,
    coverage_rows,
    case_short_name,
    short_name_parts,
    short_name_markdown,
    CASE_SHORT_NAMES,
    coverage_json,
    plot_coverage_chart,
    write_coverage_figures,
    CHAIN_STAGES,
    case_info_json,
    validation_map_case_order,
    f1a_gutin_h1_comparison,
    run_validation_gui!,
    run_all_validation_gui!,
    reload_validation_docs_gui!,
    structural_modes_in_band,
    modal_tone_contributions,
    printed_outputs,
    write_printed_outputs_md,
    format_printed_outputs_text,
    printed_outputs_gui_json,
    run_printed_outputs_gui!,
    run_cabin_modes_from_qml,
    set_cabin_mode_from_qml,
    set_cabin_q_from_qml,
    cabin_modes_step_frame_from_qml,
    set_cabin_struct_from_qml

"""
    wall_mass_used(m_wall, trim_used, fuse, appd_overrides, solver) -> (; m, from_phase3, fallback)

The wall mass per area [kg/m²] of Eqs. (81)–(82) a run uses: `m_wall` when given (not NaN); else, with the Phase III trim,
that trim's smeared test-article wall; else, with the project's own structure inputs (Phase 130, 2026-11-04), smeared from
them (skin + stringers + frames, or the card mass; a partial card set is skipped here and errors only on the App. D path);
else the CR-3813 test article's (`nasa_default_m_wall`, `fallback = true`). Shared by the pipeline and the program
window, which shows this value (2026-12-16).
"""
function wall_mass_used(
    m_wall::Real,
    trim_used::Symbol,
    fuse::FuselageGeometry,
    appd_overrides::AbstractDict,
    solver::Symbol,
)
    m = float(m_wall)
    from_phase3 = false
    if isnan(m) && trim_used === :phase3
        m = phase3_trim(; a = fuse.a, L = fuse.L, theta0_deg = fuse.theta0_deg).m_wall
        from_phase3 = true
    end
    n_cards = count(sp -> haskey(appd_overrides, Symbol(sp.name)), APPD_DECK_SPECS)
    if isnan(m) && !isempty(appd_overrides) && (solver === :appd || n_cards in (0, length(APPD_DECK_SPECS)))
        m = _appd_shell_props(build_appd_geometry(fuse, appd_overrides)).ms
    end
    fallback = isnan(m)
    fallback && (m = nasa_default_m_wall())
    return (; m, from_phase3, fallback)
end

"""
    run_pain_pipeline(; source=:aircraft | :e11 | :synthetic, trim=:auto,
                      cabin_blocks=:auto, ...)

End-to-end: free-field → blocking → CYL2D + MRP → interior SPL (Eq. 8 chain).

**User source (phase 33g):** `:aircraft` (BEMT + F1A) is the only user option in the GUI.
`:e11` and `:synthetic` remain callable for T1/T2, smoke tests and `Pkg.test()` only.

Cabin treatment (`trim`): `:bare` (τ_t = 1, η_n = `η_n_bare`), `:phase3` (the App. E Phase III stacks of
`phase3_trim`, test article only), or `:auto` (`:phase3` for `source=:e11`, `:bare` otherwise). Giving
`sidewall_trim_stack` and `end_trim_stack` (and optionally `mech`) overrides it with the user's stacks.
`C_struc` is the C of Eq. (80), `q_max` the axial truncation of the cabin modes, `NY` the CYL2D grid,
`allow_extrapolation` continues the insulation table beyond its range (`insulation_range`; X-EXTRAP).

**cabin_blocks (phase 30):** `:parametric` | `:surrogate` | `:auto`.
`:auto` → `:parametric` on `source=:aircraft`, `:surrogate` otherwise (validation/e11/synthetic
bit-identical). `:parametric` selects `broadband_model=:eq19` (Eqs. 19–23; open readings I-21 →
X-EXTRAP with phase-31 epistemic band, not a prediction of accuracy), `structural_solver=:appd`
(App. D modes from user geometry / skin / stringer / frame / floor), and no η_r cap / no
absorption curve / no `bb_j2_scale` unless the JSON asks for them. `:surrogate` keeps the
current Table D-1 + absorption/`bb_j2_scale` path.

**settings (Phase 127):** the run-path constants (`PainSettings`). `settings` given → used; otherwise the aircraft
JSON's `"settings"` object (fields that differ from the defaults) over `PainSettings()`; otherwise the settings in scope.

**grid_growth (ISSUE-053 option 1, 2026-12-21):** with the setting `grid_auto_grow` on, a run whose grid coverage
check warns is repeated with the grid one `grid_growth_step` larger, until the check passes, no open edge can grow,
or `GRID_GROW_MAX_STEPS` steps; the result is the last run, and `grid_growth` says how many steps, the grid's
settings and the check's last message. Off (the default) it is `nothing` and the run is as before. Each step repeats
the whole run, so a long cabin can take many runs' time: before each, `on_grid_step(step, settings)` is called (the
window logs it) and an `@info` names the step. `grid_spec` in the result is the grid the run used.
"""
function run_pain_pipeline(; settings::Union{Nothing,PainSettings} = nothing, on_grid_step = nothing, kw...)
    s = settings
    if s === nothing
        js = get(kw, :aircraft_json, nothing)
        cfg_s = js === nothing ? nothing : _get(_load_aircraft_json(js), :settings, nothing)
        s = cfg_s === nothing ? pain_settings() : pain_settings_from_dict(cfg_s)
    end
    r = with_pain_settings(() -> _run_pain_pipeline(; kw...), s)
    s.grid_auto_grow || return merge(r, (; grid_growth = nothing))
    return _grow_grid(r, s, kw; on_grid_step)
end

"""Most grid growth steps one run makes (ISSUE-053 option 1): a bound on the run time, not a convergence rule."""
const GRID_GROW_MAX_STEPS = 40

"""
    grid_growth_step(s::PainSettings, cov, fuse, prop; n_k=4, n_ell=3) -> PainSettings or nothing

The grid settings one step larger at the same spacing, on each open edge of the coverage check `cov` (`grid_coverage`):
`n_k` stations forward (`grid_k_max` and `grid_k_p` both grow, so the propeller keeps its station) and aft, and `n_ell`
lines round toward 180°. Stations stay on the cabin (0 ≤ z ≤ L), as the User Manual (p. 9) asks, and the last line at
180° at most. `nothing` when no open edge can grow (an end less than one step beyond the grid stays open).
"""
function grid_growth_step(
    s::PainSettings,
    cov,
    fuse::FuselageGeometry,
    prop::PropellerPlacement;
    n_k::Int = 4,
    n_ell::Int = 3,
)
    spec = GridSpec(s.grid_k_max, s.grid_ell_max, s.grid_k_p, s.grid_step_deg)
    dz = π * fuse.a / grid_divisor(spec)
    z1 = prop.z_p - dz * (spec.k_p - 1)               # the first station
    zk = prop.z_p + dz * (spec.k_max - spec.k_p)      # the last
    open_edge(p) = any(e -> startswith(e.name, p), cov.edges)
    fwd = open_edge("forward") ? clamp(floor(Int, z1 / dz + 1e-9), 0, n_k) : 0
    aft = open_edge("aft") ? clamp(floor(Int, (fuse.L - zk) / dz + 1e-9), 0, n_k) : 0
    ell_cap = floor(Int, 180 / spec.step_deg + 1e-9) + 1
    lines = open_edge("last line") ? clamp(ell_cap - spec.ell_max, 0, n_ell) : 0
    fwd + aft + lines == 0 && return nothing
    nt = (; (f => getfield(s, f) for f in fieldnames(PainSettings))...)
    grown =
        (; grid_k_max = s.grid_k_max + fwd + aft, grid_k_p = s.grid_k_p + fwd, grid_ell_max = s.grid_ell_max + lines)
    return PainSettings(; merge(nt, grown)...)
end

function _grow_grid(r, s::PainSettings, kw; on_grid_step = nothing)
    steps = 0
    if r.source === :e11
        msg = "Grid growth is on, but this run's outside field is NASA's printed 16 × 10 field, so the grid was not grown."
        return merge(r, (; grid_growth = (; steps, settings = s, message = msg)))
    end
    while r.grid_coverage.warn && steps < GRID_GROW_MAX_STEPS
        s2 = grid_growth_step(s, r.grid_coverage, r.fuse, r.prop)
        s2 === nothing && break
        s = s2
        steps += 1
        @info "Grid growth step $steps: running again on $(s.grid_k_max) stations × $(s.grid_ell_max) lines (propeller plane at station $(s.grid_k_p))"
        on_grid_step === nothing || on_grid_step(steps, s)
        r = with_pain_settings(() -> _run_pain_pipeline(; kw...), s)
    end
    state =
        !r.grid_coverage.warn ? "the coverage check passes" :
        steps == GRID_GROW_MAX_STEPS ? "the check still warns after the most steps a run makes" :
        "the check still warns, and no open edge can grow"
    msg =
        steps == 0 ? "Grid growth is on; the grid was not grown ($state)." :
        "Grid grown $steps time$(steps == 1 ? "" : "s") at the same spacing, to $(s.grid_k_max) stations × " *
        "$(s.grid_ell_max) lines (propeller plane at station $(s.grid_k_p)); $state. To start the next run from this " *
        "grid, set grid_k_max = $(s.grid_k_max), grid_k_p = $(s.grid_k_p), grid_ell_max = $(s.grid_ell_max). " *
        r.grid_coverage.message
    steps > 0 && r.grid_coverage.warn && @warn msg
    return merge(r, (; grid_growth = (; steps, settings = s, message = msg)))
end

function _run_pain_pipeline(;
    L::Float64 = test_article_length(),
    a::Float64 = 0.508,
    theta0_deg::Float64 = 56.6,
    r_p::Float64 = 0.965,  # a+0.457 User Manual grid; tip clearance ≈0.076 m @ Rtip=0.381
    phi_p_deg::Float64 = 90.0,
    z_p::Float64 = 0.662,  # CR-3813 App. E p. E-8 / CR-172428 Table 6 (Phase 65; was 0.90 m)
    rotation_direction::Int = 1,
    aircraft_json::Union{Nothing,String} = nothing,
    source::Symbol = :aircraft,
    use_synthetic::Bool = false,   # legacy: true + no aircraft_json → :synthetic (tests)
    use_table_d1::Bool = true,
    structural_solver::Symbol = :table_d1,
    blocking::BlockingVariant = R2,
    n_harmonics::Int = 5,
    bpf_Hz::Float64 = 150.0,
    e11_amp_csv::Union{Nothing,String} = nothing,
    e11_phase_csv::Union{Nothing,String} = nothing,
    trim::Symbol = :auto,
    sidewall_trim_stack::Union{Nothing,TrimStack} = nothing,
    end_trim_stack::Union{Nothing,TrimStack} = nothing,
    mech::Union{Nothing,MechanicalPath} = nothing,
    η_n_bare::Float64 = 0.05,
    C_struc::Float64 = 3.0,
    q_max::Union{Nothing,Int} = nothing,
    NY::Int = 0,                     # 0: the grid of CR-165869 p. 60 (Phase 140); 10 at θ0 = 56.6°
    allow_extrapolation::Bool = false,
    ρ0::Float64 = 1.225,
    c0::Float64 = 340.0,
    ρ_ext::Union{Nothing,Float64} = nothing,
    c_ext::Union{Nothing,Float64} = nothing,
    ρ_int::Union{Nothing,Float64} = nothing,
    c_int::Union{Nothing,Float64} = nothing,
    L_c::Union{Nothing,Float64} = nothing,
    d::Float64 = 0.0,
    bands = nothing,
    η_r_band = nothing,
    η_n_band = nothing,
    m_wall::Float64 = NaN,
    bb_j2_scale::Float64 = 0.5,
    bb_α::Float64 = 2.0,
    broadband_model::Symbol = :surrogate,
    spbl_anchor_H::Int = 3,
    cabin_blocks::Symbol = :auto,
    appd_overrides::Dict{Symbol,Float64} = Dict{Symbol,Float64}(),
    grid_fill::Symbol = :gext,
    f1a_pattern_amps::Union{Nothing,Array{Float64,3}} = nothing,
    f1a_pattern_phases::Union{Nothing,Array{Float64,3}} = nothing,
    tone_model::Symbol = pain_settings().tone_model,
    η_r_band_is_prime::Bool = pain_settings().eta_r_band_is_prime,
    η_r_trimmed_area::Bool = pain_settings().eta_r_trimmed_area,
)
    st = pain_settings()
    trim in (:auto, :bare, :phase3, :custom) || error("trim must be :auto, :bare, :phase3 or :custom")
    # method options away from the shipped default (`with_method_log`; blocking is noted in `blocking_factor`)
    tone_model === PainSettings().tone_model || _note_method!(:tone_model, tone_model)
    grid_fill === :gext || _note_method!(:grid_fill, grid_fill)
    broadband_model === :surrogate || _note_method!(:broadband_model, broadband_model)
    cabin_blocks === :auto || _note_method!(:cabin_blocks, cabin_blocks)

    # Resolve source. User path is :aircraft. :e11 / :synthetic stay for validation scripts and tests
    # (phase 33g); the GUI does not offer them.
    src = source
    cfg = nothing
    prov_inputs = NamedTuple[]
    trim_defaults = NamedTuple[]
    supplied = Set{String}()
    if aircraft_json !== nothing
        src = :aircraft
        cfg = _load_aircraft_json(aircraft_json)
        # Phase 29b/29c/30: cabin provenance + 38f card keys (geometry L/a/θ0 only from cabin.*)
        applied = apply_aircraft_cabin_json(
            cfg,
            (;
                L,
                a,
                theta0_deg,
                r_p,
                phi_p_deg,
                z_p,
                rotation_direction,
                η_n_bare,
                C_struc,
                NY,
                ρ0,
                c0,
                ρ_ext,
                c_ext,
                ρ_int,
                c_int,
                L_c,
                d,
                use_table_d1,
                structural_solver,
                m_wall,
                bb_j2_scale,
                bb_α,
                broadband_model,
                spbl_anchor_H,
                q_max,
                allow_extrapolation,
                bands,
                η_r_band,
                η_n_band,
                trim,
                cabin_blocks,
                sidewall_trim_stack,
                end_trim_stack,
                mech,
            ),
        )
        kw = applied.kwargs
        L = kw.L
        a = kw.a
        theta0_deg = kw.theta0_deg
        r_p = kw.r_p
        phi_p_deg = kw.phi_p_deg
        z_p = kw.z_p
        rotation_direction = kw.rotation_direction
        η_n_bare = kw.η_n_bare
        C_struc = kw.C_struc
        NY = kw.NY
        ρ0 = kw.ρ0
        c0 = kw.c0
        ρ_ext = kw.ρ_ext
        c_ext = kw.c_ext
        ρ_int = kw.ρ_int
        c_int = kw.c_int
        L_c = kw.L_c
        d = kw.d
        use_table_d1 = kw.use_table_d1
        structural_solver = kw.structural_solver
        m_wall = kw.m_wall
        bb_j2_scale = kw.bb_j2_scale
        bb_α = kw.bb_α
        broadband_model = kw.broadband_model
        spbl_anchor_H = kw.spbl_anchor_H
        q_max = kw.q_max
        allow_extrapolation = kw.allow_extrapolation
        bands = kw.bands
        η_r_band = kw.η_r_band
        η_n_band = kw.η_n_band
        trim = kw.trim
        cabin_blocks = kw.cabin_blocks
        sidewall_trim_stack = kw.sidewall_trim_stack
        end_trim_stack = kw.end_trim_stack
        mech = kw.mech
        appd_overrides = kw.appd_overrides
        prov_inputs = applied.provenance_inputs
        supplied = applied.supplied_names
        trim_defaults = applied.input_defaults
    elseif use_synthetic && source !== :e11
        src = :synthetic
    end

    # Phase 30b/30c: resolve cabin_blocks and apply parametric defaults when not JSON-supplied
    blocks = resolve_cabin_blocks(cabin_blocks, src)
    if blocks === :parametric
        if !("structural_solver" in supplied)
            structural_solver = :appd
            use_table_d1 = false
        end
        if !("broadband_model" in supplied)
            broadband_model = :eq19
        end
        # No η_r cap on the parametric path (callers may still pass η_r_cap into
        # printed_outputs / noise_reduction separately; interior_spl default is nothing).
    end

    if src === :aircraft
        # the cabin's geometry and air must be physical: a value outside gave −300 dB or an error naming no input
        # (GitHub #8)
        _check_cabin_values(; L, a, theta0_deg, ρ0, c0, ρ_ext, c_ext, ρ_int, c_int)
    end
    fuse = FuselageGeometry(L, a, theta0_deg)
    prop = PropellerPlacement(r_p, phi_p_deg, z_p, rotation_direction)
    if src === :aircraft
        # the blade tip should clear the fuselage: a propeller whose disk reaches the skin is a wrong or missing input
        # (with NASA's r_p on the ATR's cabin the run gave 191 dB). A warning, not an error: ten propeller-only examples
        # put a full-size propeller on NASA's test fuselage; whether that becomes an error is the author's (GitHub #22)
        R_tip = Float64(_required(_section(_load_aircraft_json(aircraft_json), :propeller), :tip_radius_m, "propeller"))
        r_p - R_tip > a || @warn(
            "the propeller disk reaches the fuselage: cabin.r_p_m ($(r_p) m) minus propeller.tip_radius_m ($(R_tip) m) " *
            "is not more than cabin.a_m ($(a) m)" *
            ("r_p_m" in supplied ? "" : "; r_p_m is not given, and NASA's test-article value was taken"),
        )
    end
    spec = GridSpec()

    paths = default_e11_paths()
    if src === :e11
        amp = something(e11_amp_csv, paths.A)
        ph = something(e11_phase_csv, paths.phases)
        nH = min(n_harmonics, 3)
        ff = freefield_from_e11_csv(
            amp,
            ph,
            fuse,
            prop,
            spec;
            bpf_Hz = bpf_Hz,
            n_harmonics = nH,
            anopp_spl_csv = paths.anopp_spl,
            broadband_clip_dB = 10.0,
            grid_fill = grid_fill,
            f1a_pattern_amps = f1a_pattern_amps,
            f1a_pattern_phases = f1a_pattern_phases,
        )
    elseif src === :aircraft
        aircraft_json === nothing && error("source=:aircraft requires aircraft_json")
        ff = propeller_freefield_grid(aircraft_json, fuse, prop, spec; n_harmonics = n_harmonics)
    else
        ff = synthetic_freefield_grid(fuse, prop, spec; n_harmonics = n_harmonics, bpf_Hz = bpf_Hz)
    end
    bl = apply_blocking(ff, fuse, prop; variant = blocking)

    # CYL2D: aircraft/user c0 and θ0 (no hard-coded path constants beyond the NY default); the next solvable grid
    # when NY has no App. C solution for this floor angle (Q60)
    acoustic = cyl2d_modes_solvable(theta0_deg; n_modes = st.cyl2d_n_modes, NY = NY, c0 = c0)
    # Default structural path unchanged for :surrogate: Table D-1 when use_table_d1.
    # :parametric / structural_solver=:appd → App. D with aircraft geometry (30c).
    solver = structural_solver
    if solver === :table_d1 && !use_table_d1
        solver = :ritz
    end
    appd_g = (solver === :appd) ? build_appd_geometry(fuse, appd_overrides) : nothing
    # Phase 123 (2026-11-03): computed App. D modes are kept up to twice the highest tone of the run (series converged
    # there; at least 32); the 32 lowest alone ended at 105 Hz on a 5.33 m cabin. Table D-1 / Ritz unchanged. The cutoff
    # is rounded up to the next 100 Hz (only adds modes), so runs at nearby rpm share one cached mode set.
    f_cut =
        solver === :appd ? appd_cut_frequency(min(n_harmonics, size(bl.amplitudes, 3)), bl.bpf_Hz; settings = st) :
        nothing
    structural = build_structural_modes(
        fuse;
        structural_solver = solver,
        n_keep = st.n_struct_modes,
        appd_geometry = appd_g,
        f_cut_Hz = f_cut,
    )

    ΔA = (π * a / grid_divisor(spec))^2  # User Manual grid spacing scale (πa/18)² for the 10° grid
    trim_used = trim === :auto ? (src === :e11 ? :phase3 : :bare) : trim
    sidewall = end_stack = mech_used = nothing
    if sidewall_trim_stack !== nothing || end_trim_stack !== nothing
        sidewall, end_stack, mech_used = sidewall_trim_stack, end_trim_stack, mech
        trim_used = :custom
    elseif trim_used === :phase3
        p3 = phase3_trim(; a = a, L = L, theta0_deg = theta0_deg)
        sidewall, end_stack, mech_used = p3.sidewall, p3.ends, p3.mech
    elseif trim_used === :custom
        error("trim=:custom requires sidewall_trim_stack / end_trim_stack")
    end
    wm = wall_mass_used(m_wall, trim_used, fuse, appd_overrides, solver)   # the window shows the same (2026-12-16)
    m_wall_eff = wm.m
    m_wall_from_phase3 = wm.from_phase3
    m_wall_was_fallback = wm.fallback
    inp = PainInputs(
        fuse,
        prop,
        structural,
        acoustic,
        bl.amplitudes,
        bl.phases,
        bl.pts,
        ΔA;
        sidewall = sidewall,
        endplates = end_stack,
        mech = mech_used,
        m_wall = m_wall_eff,
        η_n_bare = η_n_bare,
        C_struc = C_struc,
        q_max = q_max,
        allow_extrapolation = allow_extrapolation,
        ρ0 = ρ0,
        c0 = c0,
        ρ_ext = ρ_ext,
        c_ext = c_ext,
        ρ_int = ρ_int,
        c_int = c_int,
        L_c = L_c,
        d = d,
        bands = bands,
        η_r_band = η_r_band,
        η_n_band = η_n_band,
        η_r_band_is_prime = η_r_band_is_prime,
        η_r_trimmed_area = η_r_trimmed_area,
        floor_sign = st.floor_sign,
        q0_coupled = st.q0_coupled,
        η_n_per_mode = st.eta_n_per_mode,
        η_n_band_omega = st.eta_n_band_omega,
        trim_band_centre = st.trim_band_centre,
        crossover_band_Hz = st.crossover_band_Hz > 0 ? st.crossover_band_Hz : nothing,
        c_cyl2d = st.c_cyl2d_mps > 0 ? st.c_cyl2d_mps : nothing,
    )   # 0 = the cabin air (Phase 130)
    # Parametric HF path: Eqs. 19–23 (I-21 open readings → X-EXTRAP); η_r_cap=nothing
    # the documented defaults the chain takes where no input is read (j2_fallback), listed below (GitHub #8)
    spec_out, chain_defaults = with_defaults_taken() do
        interior_spl(
            inp;
            bpf_Hz = bl.bpf_Hz,
            n_harmonics = min(n_harmonics, size(bl.amplitudes, 3)),
            bb_j2_scale = bb_j2_scale,
            bb_α = bb_α,
            spbl_anchor_H = spbl_anchor_H,
            broadband_model = broadband_model,
            η_r_cap = st.eta_r_cap > 0 ? st.eta_r_cap : nothing,
            tone_model = tone_model,
            broadband = st.broadband,
        )
    end
    src === :aircraft || warn_input_defaults!(chain_defaults)

    provenance = empty_provenance()
    if src === :aircraft
        nasa_defs = collect_nasa_defaults_used(;
            L,
            a,
            theta0_deg,
            r_p,
            phi_p_deg,
            z_p,
            rotation_direction,
            η_n_bare,
            C_struc,
            NY,
            ρ0,
            c0,
            L_c = inp.L_c,
            d,
            m_wall_resolved = inp.m_wall,
            m_wall_was_fallback = (m_wall_was_fallback || m_wall_from_phase3),
            structural_solver = solver,
            use_table_d1,
            bb_j2_scale,
            bb_α,
            broadband_model,
            spbl_anchor_H,
            trim_used,
            sidewall_is_phase3 = (trim_used === :phase3),
            cabin_blocks = blocks,
            appd_overrides,
            supplied,
            input_rows = prov_inputs,
        )
        warn_nasa_defaults!(nasa_defs)
        input_defs = vcat(trim_defaults, propeller_input_defaults(_load_aircraft_json(aircraft_json)), chain_defaults)   # GitHub #8
        warn_input_defaults!(input_defs)
        provenance =
            (; nasa_defaults = nasa_defs, inputs = prov_inputs, cabin_blocks = blocks, input_defaults = input_defs)
    end

    # ISSUE-053 (option 2, 2026-12-16): what the skin grid covers, and a warning when the skin outside it could add
    # GRID_EDGE_RISE_DB or more; the run itself is unchanged
    coverage = grid_coverage(fuse, prop, spec, inp.amplitudes)
    coverage.warn && @warn coverage.message
    # ISSUE-062 (2026-12-21): blade stations solved off the propeller branch or past the built-in polar's clamp;
    # information only, the run is unchanged
    blade_check = nothing
    if src === :aircraft
        blade_check = blade_station_check(_ccblade_setup(_load_aircraft_json(aircraft_json)))
        blade_check.warn && @warn blade_check.message
    end
    return (;
        fuse,
        prop,
        ff = bl,
        acoustic,
        structural,
        spectrum = spec_out,
        source = src,
        trim = trim_used,
        inputs = inp,
        provenance,
        cabin_blocks = blocks,
        grid_coverage = coverage,
        grid_spec = spec,   # the grid this run used (its settings', grown or not): use it, not GridSpec(), after a run
        blade_check,
    )
end

"""
    evaluate_T1(spectrum; targets_csv=...) -> Vector{ValidationRecord}

Compare tonal H=1..3 interior SPL to digitized Fig. E-16/E-17 mean ± range.
"""
function evaluate_T1(
    spectrum::InteriorSpectrum;
    targets_csv::AbstractString = joinpath(dirname(default_e11_paths().A), "t1_interior_targets.csv"),
)
    cols = _read_csv_numeric(targets_csv)
    records = ValidationRecord[]
    for i in eachindex(cols[:harmonic])
        H = Int(round(cols[:harmonic][i]))
        H > length(spectrum.harmonic_SPL_dB) && continue
        got = spectrum.harmonic_SPL_dB[H]
        mean = cols[:measured_mean_SPL_dB][i]
        # Primary: mean ± 4 dB (CR-172428 σ ≈ 4 dB). Secondary: inside measured
        # envelope AND within 4 dB of NASA PAIN prediction on E-16 (code-to-code).
        tol = 4.0
        lo_env = cols[:measured_low_dB][i]
        hi_env = cols[:measured_high_dB][i]
        nasa = cols[:nasa_pain_pred_dB][i]
        ok_mean = abs(got - mean) ≤ tol
        ok_nasa = (lo_env ≤ got ≤ hi_env) && abs(got - nasa) ≤ tol
        ok = ok_mean || ok_nasa
        band = haskey(cols, :band_Hz) ? Int(round(cols[:band_Hz][i])) : Int(round(H * spectrum.bpf_Hz))
        gate = ok_mean ? "mean±$(tol)" : (ok_nasa ? "NASA±$(tol)+env" : "FAIL")
        push!(
            records,
            ValidationRecord(
                "T1",
                "V-EXP",
                "Fig.E-16 re-digitized ($targets_csv)",
                "interior SPL H=$H @ $(band) Hz band",
                "mean ± $(tol) dB or NASA±$(tol) in env $(lo_env)-$(hi_env)",
                ok ? "PASS" : "FAIL",
                "got=$(round(got; digits=2)) dB; d_mean=$(round(got - mean; digits=2)); d_nasa=$(round(got - nasa; digits=2)); gate=$(gate)",
            ),
        )
    end
    return records
end

"""
    evaluate_T2(spectrum; targets_csv=...) -> Vector{ValidationRecord}

1/3-octave gate vs Fig. E-9 mean ± tol (flowchart T2, 1.25–8 kHz).
"""
function evaluate_T2(
    spectrum::InteriorSpectrum;
    targets_csv::AbstractString = joinpath(dirname(default_e11_paths().A), "t2_third_octave_targets.csv"),
)
    cols = _read_csv_numeric(targets_csv)
    records = ValidationRecord[]
    third = spectrum.third_octave_SPL_dB
    for i in eachindex(cols[:fc_Hz])
        fc = cols[:fc_Hz][i]
        mean = cols[:measured_mean_SPL_dB][i]
        tol = cols[:tol_dB][i]
        # nearest available band
        b = nearest_third_octave(fc, collect(keys(third)))
        got = get(third, b, NaN)
        ok = isfinite(got) && abs(got - mean) ≤ tol
        push!(
            records,
            ValidationRecord(
                "T2",
                "V-EXP, calibrated (bb_j2_scale, stale)",
                "Fig.E-9 digitized targets ($targets_csv)",
                "1/3-oct SPL fc=$(round(fc; digits=0)) Hz",
                "mean ± $(tol) dB",
                ok ? "PASS" : "FAIL",
                "got=$(round(got; digits=2)) dB mean=$(mean) band=$(round(b; digits=1))",
            ),
        )
    end
    return records
end

"""Compare structural mode frequencies to Table D-1 (V-CODE)."""
function validate_mrp_table_d1(modes::StructuralModes; tol_frac::Float64 = 0.05, label::AbstractString = "V-CODE")
    records = ValidationRecord[]
    n = min(length(modes.modes), length(TABLE_D1_FULL))
    for i = 1:n
        ref = TABLE_D1_FULL[i][2]
        got = modes.modes[i].f_Hz
        err = abs(got - ref) / max(ref, 1e-9)
        ok = err ≤ tol_frac
        push!(
            records,
            ValidationRecord(
                "MRP",
                String(label),
                "CR-3813 Table D-1",
                "mode $i frequency",
                "≤ $(100 * tol_frac)%",
                ok ? "PASS" : "FAIL",
                "got=$(round(got; digits=2)) Hz ref=$ref Hz err%=$(round(100 * err; digits=2))",
            ),
        )
    end
    return records
end

# Precompile the GUI's start-up state: `make_gui_observables` compiled for ~2-6 s on every start (2026-11-21).
# Julia side only (what `main()` runs before `loadqml`): no Qt and no plotting at precompile time. The cache it
# fills is cleared so no file read now is stored in the package image.
@setup_workload begin
    @compile_workload begin
        make_gui_observables()
    end
    _RECORDED_ERRORS_CACHE[] = nothing
end

end # module
