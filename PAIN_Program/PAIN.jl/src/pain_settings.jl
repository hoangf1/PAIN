# Phase 127 (2026-11-04): every constant on the run path as a named setting.
#
# Author 2026-11-04: "i dont like there being any constants hidden inside pain ... if there are any constants then make it
# available for change in the gui". Each field below was a literal in the code; its default is that literal, so a run with
# `PainSettings()` is the run before Phase 127, bit for bit. The GUI edits them; `run_pain_pipeline(; settings)` scopes
# them over one run (`with(PAIN_SETTINGS => s)`), and every site reads `pain_settings()`.
#
# Not settings (fixed definitions, changing them relabels the scale rather than the physics): p_ref = 20 µPa, the
# A-weighting curve, the nominal and exact 1/3-octave centres; numerical guards (1e-30 in log10, 1e-12 divisors);
# NASA's printed tables used as data (Table D-1, Table C-1, the PF-105 table).

using Base.ScopedValues: ScopedValue, with

"""
    PainSettings

Constants of the PAIN run path, defaults equal to the values they replaced (Phase 127). Groups: grid (User Manual §3),
propeller source (CCBlade + F1A), blocking (CR-3813 Eq. 43, CR-172428 §5.3.2), CYL2D (App. C), App. D structural solver
(Phase 123 cutoff rule, card 8 series limits), coupling and damping options, tones and broadband. `PAIN_SETTING_SPECS`
gives each field's label, unit and source.
"""
Base.@kwdef struct PainSettings
    # Grid (User Manual §3: 16 × 10 points, propeller plane at k = 8, 10° steps; ΔA = (πa/18)²)
    grid_k_max::Int = 16
    grid_ell_max::Int = 10
    grid_k_p::Int = 8
    grid_step_deg::Float64 = 10.0
    grid_auto_grow::Bool = false   # ISSUE-053 option 1 (2026-12-21), opt-in: off is the run before it
    # Propeller source (CCBlade BEMT + AcousticAnalogies F1A)
    num_src_times::Int = 64
    n_rev_src::Int = 2
    static_v_min_mps::Float64 = 1.0
    static_v_sub_mps::Float64 = 20.0
    tip_correction::Bool = true
    polar_cl_slope::Float64 = 2π
    polar_alpha_max_rad::Float64 = 0.35
    polar_cd0::Float64 = 0.01
    polar_cd2::Float64 = 0.15
    # Blocking, Eq. (43): F = 10^(c1 − c2·e^(c3 γ)); R2 multiplies by r2_scale; F not below floor
    block_c1::Float64 = 0.3
    block_c2::Float64 = 0.000224
    block_c3::Float64 = 0.08
    block_r2_scale::Float64 = 0.8
    block_floor::Float64 = 1.0
    # CYL2D (App. C)
    cyl2d_n_modes::Int = 20
    cyl2d_node_tol::Float64 = 0.4
    cyl2d_grid_rule::Symbol = :printed   # Phase 140 (2026-11-10): CR-165869 pp. 60–62; :threshold = r ≤ 1 + node_tol·h
    cyl2d_ny_extra::Int = 10
    c_cyl2d_mps::Float64 = 341.0
    # App. D structural modes (card 8 series limits; Phase 123 cutoff rule)
    n_struct_modes::Int = 32
    appd_cut_factor::Float64 = 2.0
    appd_cut_round_Hz::Float64 = 100.0
    appd_n_axial::Int = 10
    appd_n_circ::Int = 12
    appd_n_floor_max::Int = 5
    appd_conv_frac::Float64 = 0.01
    appd_conv_min::Int = 2
    appd_max_terms::Int = 640
    appd_n_keep_shell::Int = 5
    appd_n_keep_floor::Int = 3
    appd_floor_cross_terms::Bool = false
    # Coupling and damping options (PainInputs)
    q0_coupled::Bool = false
    eta_n_per_mode::Bool = true
    eta_n_band_omega::Bool = true
    eta_n_band_floor_Hz::Float64 = 100.0
    eta_r_trimmed_area::Bool = true
    eta_r_band_is_prime::Bool = false
    floor_sign::Float64 = 1.0
    trim_band_centre::Bool = false
    crossover_band_Hz::Float64 = 0.0     # 0 = Eq. (24) crossover
    eta_r_cap::Float64 = 0.0             # 0 = no cap
    c_omega::Float64 = 0.232
    # Tones and broadband
    tone_model::Symbol = :eq8
    broadband::Bool = true
    bb_start_Hz::Float64 = 1000.0
    bb_tone_skip::Float64 = 1.15
    j2_fallback::Float64 = 2.5e-4
    j2_min::Float64 = 1e-6
    surr_bw_rel::Float64 = 0.2316
    surr_n_coef::Float64 = 0.015
    surr_n_fref_Hz::Float64 = 500.0
    surr_df_min_Hz::Float64 = 1.0
    surr_nref_modes::Float64 = 3.0
    surr_nref_fc_Hz::Float64 = 1500.0
    surr_chi_min::Float64 = 0.25
    surr_chi_max::Float64 = 4.0
end

"""Settings of the current run (`PainSettings()` outside a scoped run)."""
const PAIN_SETTINGS = ScopedValue(PainSettings())

pain_settings() = PAIN_SETTINGS[]

"""c_ω of the current run (CR-3813 p. 10; 0.232 by default)."""
c_omega() = PAIN_SETTINGS[].c_omega

"""
    with_pain_settings(f, s::PainSettings)

Run `f()` with `s` as the settings of every site on the run path.
"""
function with_pain_settings(f, s::PainSettings)
    for (k, v) in pain_settings_diff(s)
        _note_method!(Symbol("setting_", k), v)   # a setting away from its default (`with_method_log`)
    end
    return with(f, PAIN_SETTINGS => s)
end

"""
    pain_settings_from_dict(d) -> PainSettings

Fields from a Dict (string or symbol keys; a JSON object); missing keys keep the default. Unknown keys error, so a
mistyped name in a project file is not silently dropped.
"""
function pain_settings_from_dict(d)
    base = PainSettings()
    kw = Dict{Symbol,Any}()
    names = fieldnames(PainSettings)
    for (k, v) in pairs(d)
        s = Symbol(k)
        s in names || error("unknown PAIN setting \"$k\" (known: $(join(names, ", ")))")
        T = fieldtype(PainSettings, s)
        kw[s] =
            T === Symbol ? Symbol(String(v)) :
            T === Bool ? (v isa Bool ? v : v in ("true", "1", 1)) :
            T === Int ? Int(v isa AbstractString ? parse(Float64, v) : v) :
            Float64(v isa AbstractString ? parse(Float64, v) : v)
    end
    return PainSettings(; (f => get(kw, f, getfield(base, f)) for f in names)...)
end

"""Fields of `s` that differ from the defaults, as a Dict (for a project file)."""
function pain_settings_diff(s::PainSettings)
    base = PainSettings()
    return Dict{String,Any}(
        String(f) => (getfield(s, f) isa Symbol ? String(getfield(s, f)) : getfield(s, f)) for
        f in fieldnames(PainSettings) if getfield(s, f) != getfield(base, f)
    )
end

"""
GUI metadata of every `PainSettings` field: (key, group, label, unit, kind, choices, tip). `kind` is :float, :int,
:bool or :choice. Defaults come from `PainSettings()`; `test_pain_settings` checks that every field is listed.
"""
const PAIN_SETTING_SPECS = [
    # Grid
    (
        key = :grid_k_max,
        group = "Grid",
        label = "Axial stations k_max",
        unit = "",
        kind = :int,
        choices = String[],
        tip = "Number of grid stations along the fuselage.",
    ),
    (
        key = :grid_ell_max,
        group = "Grid",
        label = "Circumferential lines ℓ_max",
        unit = "",
        kind = :int,
        choices = String[],
        tip = "Number of grid lines around the fuselage, on the side nearest the propeller.",
    ),
    (
        key = :grid_k_p,
        group = "Grid",
        label = "Propeller-plane station k_p",
        unit = "",
        kind = :int,
        choices = String[],
        tip = "Which station along the fuselage sits in the propeller plane.",
    ),
    (
        key = :grid_step_deg,
        group = "Grid",
        label = "Grid step",
        unit = "deg",
        kind = :float,
        choices = String[],
        tip = "Angle between grid lines; the spacing along the fuselage is the radius times the same angle.",
    ),
    (
        key = :grid_auto_grow,
        group = "Grid",
        label = "Grow the grid until covered",
        unit = "",
        kind = :bool,
        choices = String[],
        tip = "Off: the grid is as set. On: when the grid coverage check warns, the run is repeated with the grid larger at the same spacing (forward, aft and round toward 180°) until the check passes or the grid reaches the cabin's ends and 180°. Each step repeats the whole run.",
    ),
    # Source
    (
        key = :num_src_times,
        group = "Source",
        label = "Source times per blade passage",
        unit = "",
        kind = :int,
        choices = String[],
        tip = "Time points per blade passage at which the sound is computed.",
    ),
    (
        key = :n_rev_src,
        group = "Source",
        label = "Source span",
        unit = "rev",
        kind = :int,
        choices = String[],
        tip = "Propeller turns computed before the sound is read.",
    ),
    (
        key = :static_v_min_mps,
        group = "Source",
        label = "Static guard: V below",
        unit = "m/s",
        kind = :float,
        choices = String[],
        tip = "Flight speeds below this count as standing still and are replaced.",
    ),
    (
        key = :static_v_sub_mps,
        group = "Source",
        label = "Static guard: V used",
        unit = "m/s",
        kind = :float,
        choices = String[],
        tip = "Speed used instead of a speed below the limit.",
    ),
    (
        key = :tip_correction,
        group = "Source",
        label = "Prandtl tip/hub loss",
        unit = "",
        kind = :bool,
        choices = String[],
        tip = "Reduce the blade loads near the tip and hub, where air leaks around the blade.",
    ),
    (
        key = :polar_cl_slope,
        group = "Source",
        label = "Default polar: lift slope",
        unit = "1/rad",
        kind = :float,
        choices = String[],
        tip = "Lift gained per radian of angle of attack, for sections with no airfoil data.",
    ),
    (
        key = :polar_alpha_max_rad,
        group = "Source",
        label = "Default polar: α clamp",
        unit = "rad",
        kind = :float,
        choices = String[],
        tip = "Largest angle of attack before the simple airfoil model holds its lift.",
    ),
    (
        key = :polar_cd0,
        group = "Source",
        label = "Default polar: c_d0",
        unit = "",
        kind = :float,
        choices = String[],
        tip = "Blade section drag at zero lift, for sections with no airfoil data.",
    ),
    (
        key = :polar_cd2,
        group = "Source",
        label = "Default polar: c_d2",
        unit = "1/rad²",
        kind = :float,
        choices = String[],
        tip = "How fast drag grows with angle of attack.",
    ),
    # Blocking
    (
        key = :block_c1,
        group = "Blocking",
        label = "Eq. 43 constant c1",
        unit = "",
        kind = :float,
        choices = String[],
        tip = "First constant of the blocking curve (0.3 gives a doubling head-on).",
    ),
    (
        key = :block_c2,
        group = "Blocking",
        label = "Eq. 43 constant c2",
        unit = "",
        kind = :float,
        choices = String[],
        tip = "Second constant of the blocking curve.",
    ),
    (
        key = :block_c3,
        group = "Blocking",
        label = "Eq. 43 constant c3",
        unit = "1/deg",
        kind = :float,
        choices = String[],
        tip = "Third constant of the blocking curve, per degree.",
    ),
    (
        key = :block_r2_scale,
        group = "Blocking",
        label = "R2 amplitude factor",
        unit = "",
        kind = :float,
        choices = String[],
        tip = "Factor R2 multiplies the blocking rise by.",
    ),
    (
        key = :block_floor,
        group = "Blocking",
        label = "Minimum F",
        unit = "",
        kind = :float,
        choices = String[],
        tip = "Lowest blocking factor allowed (1 = never below the free field).",
    ),
    # CYL2D
    (
        key = :cyl2d_n_modes,
        group = "Cabin modes",
        label = "CYL2D modes kept",
        unit = "",
        kind = :int,
        choices = String[],
        tip = "How many cross-section acoustic modes are kept: the lowest, both symmetries together.",
    ),
    (
        key = :cyl2d_grid_rule,
        group = "Cabin modes",
        label = "CYL2D grid rule",
        unit = "",
        kind = :choice,
        choices = ["printed", "threshold"],
        tip = "How the cross-section grid meets the curved wall (printed = NASA's rule).",
    ),
    (
        key = :cyl2d_node_tol,
        group = "Cabin modes",
        label = "CYL2D node tolerance",
        unit = "cell",
        kind = :float,
        choices = String[],
        tip = "For the threshold rule: how near the wall a node counts as on it.",
    ),
    (
        key = :cyl2d_ny_extra,
        group = "Cabin modes",
        label = "CYL2D: extra NY tried",
        unit = "",
        kind = :int,
        choices = String[],
        tip = "How many finer grids to try if the chosen one has no solution.",
    ),
    (
        key = :c_cyl2d_mps,
        group = "Cabin modes",
        label = "Speed of 2-D mode part",
        unit = "m/s",
        kind = :float,
        choices = String[],
        tip = "Speed of sound for the cross-section part of each cabin-mode frequency (0 = the cabin air's).",
    ),
    # App. D
    (
        key = :n_struct_modes,
        group = "Structural modes",
        label = "Structural modes kept (min)",
        unit = "",
        kind = :int,
        choices = String[],
        tip = "Fewest wall modes kept.",
    ),
    (
        key = :appd_cut_factor,
        group = "Structural modes",
        label = "App. D cutoff / highest tone",
        unit = "",
        kind = :float,
        choices = String[],
        tip = "Wall modes are kept up to this multiple of the highest tone.",
    ),
    (
        key = :appd_cut_round_Hz,
        group = "Structural modes",
        label = "App. D cutoff rounding",
        unit = "Hz",
        kind = :float,
        choices = String[],
        tip = "That limit is rounded up to a multiple of this.",
    ),
    (
        key = :appd_n_axial,
        group = "Structural modes",
        label = "App. D axial terms M",
        unit = "",
        kind = :int,
        choices = String[],
        tip = "Starting number of half-waves along the fuselage in the wall-mode series.",
    ),
    (
        key = :appd_n_circ,
        group = "Structural modes",
        label = "App. D shell terms n",
        unit = "",
        kind = :int,
        choices = String[],
        tip = "Starting number of waves around the shell in the wall-mode series.",
    ),
    (
        key = :appd_n_floor_max,
        group = "Structural modes",
        label = "App. D floor terms",
        unit = "",
        kind = :int,
        choices = String[],
        tip = "Number of floor terms in the wall-mode series.",
    ),
    (
        key = :appd_conv_frac,
        group = "Structural modes",
        label = "App. D convergence fraction",
        unit = "",
        kind = :float,
        choices = String[],
        tip = "The series grows until doubling it adds less than this fraction of the modes.",
    ),
    (
        key = :appd_conv_min,
        group = "Structural modes",
        label = "App. D convergence minimum",
        unit = "modes",
        kind = :int,
        choices = String[],
        tip = "…or fewer than this many modes.",
    ),
    (
        key = :appd_max_terms,
        group = "Structural modes",
        label = "App. D series limit cap",
        unit = "",
        kind = :int,
        choices = String[],
        tip = "Most series terms allowed before stopping with an error.",
    ),
    (
        key = :appd_n_keep_shell,
        group = "Structural modes",
        label = "Shell terms kept per mode",
        unit = "",
        kind = :int,
        choices = String[],
        tip = "Shell terms kept to describe each wall mode's shape.",
    ),
    (
        key = :appd_n_keep_floor,
        group = "Structural modes",
        label = "Floor terms kept per mode",
        unit = "",
        kind = :int,
        choices = String[],
        tip = "Floor terms kept to describe each wall mode's shape.",
    ),
    (
        key = :appd_floor_cross_terms,
        group = "Structural modes",
        label = "Floor cross terms",
        unit = "",
        kind = :bool,
        choices = String[],
        tip = "Keep the floor's cross terms between its symmetric and antisymmetric parts (off = NASA's program).",
    ),
    # Coupling and damping
    (
        key = :q0_coupled,
        group = "Coupling",
        label = "Couple q = 0 cabin modes",
        unit = "",
        kind = :bool,
        choices = String[],
        tip = "Let cabin modes uniform along the cabin take part in the tone sum (off = NASA's CR-172428 program).",
    ),
    (
        key = :eta_n_per_mode,
        group = "Coupling",
        label = "η_n per cabin mode",
        unit = "",
        kind = :bool,
        choices = String[],
        tip = "Give each cabin mode its own lining loss.",
    ),
    (
        key = :eta_n_band_omega,
        group = "Coupling",
        label = "η_n at the band centre",
        unit = "",
        kind = :bool,
        choices = String[],
        tip = "Work out a cabin mode's lining loss at the centre of its 1/3-octave band.",
    ),
    (
        key = :eta_n_band_floor_Hz,
        group = "Coupling",
        label = "Lowest η_n band",
        unit = "Hz",
        kind = :float,
        choices = String[],
        tip = "Cabin modes below this band use this band's lining properties.",
    ),
    (
        key = :eta_r_trimmed_area,
        group = "Coupling",
        label = "η_r over the trimmed area",
        unit = "",
        kind = :bool,
        choices = String[],
        tip = "Spread the lining's damping of the wall over the lined area only.",
    ),
    (
        key = :eta_r_band_is_prime,
        group = "Coupling",
        label = "Per-band η_r is η_r′",
        unit = "",
        kind = :bool,
        choices = String[],
        tip = "Read per-band wall loss factors as the structure's own part only.",
    ),
    (
        key = :floor_sign,
        group = "Coupling",
        label = "Floor term sign",
        unit = "±1",
        kind = :float,
        choices = String[],
        tip = "Sign of the floor's part in each wall mode's shape.",
    ),
    (
        key = :trim_band_centre,
        group = "Coupling",
        label = "Trim at the band centre",
        unit = "",
        kind = :bool,
        choices = String[],
        tip = "Work out the lining's effect at the band centre instead of at the tone.",
    ),
    (
        key = :crossover_band_Hz,
        group = "Coupling",
        label = "Crossover band (0 = Eq. 24)",
        unit = "Hz",
        kind = :float,
        choices = String[],
        tip = "Band from which the high-frequency forms are used (0 = Eq. 24).",
    ),
    (
        key = :eta_r_cap,
        group = "Coupling",
        label = "η_r cap (0 = none)",
        unit = "",
        kind = :float,
        choices = String[],
        tip = "Largest wall loss factor allowed (0 = no limit).",
    ),
    (
        key = :c_omega,
        group = "Coupling",
        label = "Band width c_ω",
        unit = "Δω/ω",
        kind = :float,
        choices = String[],
        tip = "Width of a 1/3-octave band as a fraction of its centre.",
    ),
    # Tones and broadband
    (
        key = :tone_model,
        group = "Tones",
        label = "Tone model",
        unit = "",
        kind = :choice,
        choices = ["eq8", "eq15_16", "auto"],
        tip = "How a tone's cabin level is summed: mode by mode (Eq. 8), a high-frequency average, or auto.",
    ),
    (
        key = :broadband,
        group = "Tones and broadband",
        label = "High-frequency broadband",
        unit = "",
        kind = :bool,
        choices = String[],
        tip = "Add broadband noise between the tones.",
    ),
    (
        key = :bb_start_Hz,
        group = "Tones and broadband",
        label = "Broadband from",
        unit = "Hz",
        kind = :float,
        choices = String[],
        tip = "Lowest band given broadband noise.",
    ),
    (
        key = :bb_tone_skip,
        group = "Tones and broadband",
        label = "Broadband above last tone ×",
        unit = "",
        kind = :float,
        choices = String[],
        tip = "Bands up to this multiple of the highest tone get no broadband noise.",
    ),
    (
        key = :j2_fallback,
        group = "Tones and broadband",
        label = "⟨j²⟩ with no mode",
        unit = "",
        kind = :float,
        choices = String[],
        tip = "How well the outside pressure drives the wall in a band with no wall mode.",
    ),
    (
        key = :j2_min,
        group = "Tones and broadband",
        label = "⟨j²⟩ lower limit",
        unit = "",
        kind = :float,
        choices = String[],
        tip = "Smallest joint acceptance allowed in the surrogate.",
    ),
    (
        key = :surr_bw_rel,
        group = "Tones and broadband",
        label = "Surrogate band width",
        unit = "Δf/f",
        kind = :float,
        choices = String[],
        tip = "Band width used to count modes in the surrogate.",
    ),
    (
        key = :surr_n_coef,
        group = "Tones and broadband",
        label = "Surrogate density coefficient",
        unit = "modes/(Hz m²)",
        kind = :float,
        choices = String[],
        tip = "Coefficient of the modes-per-band estimate.",
    ),
    (
        key = :surr_n_fref_Hz,
        group = "Tones and broadband",
        label = "Surrogate density f_ref",
        unit = "Hz",
        kind = :float,
        choices = String[],
        tip = "Reference frequency of that estimate.",
    ),
    (
        key = :surr_df_min_Hz,
        group = "Tones and broadband",
        label = "Surrogate minimum Δf",
        unit = "Hz",
        kind = :float,
        choices = String[],
        tip = "Narrowest band width used in counting modes.",
    ),
    (
        key = :surr_nref_modes,
        group = "Tones and broadband",
        label = "Surrogate n_ref modes",
        unit = "",
        kind = :float,
        choices = String[],
        tip = "Reference number of modes per band.",
    ),
    (
        key = :surr_nref_fc_Hz,
        group = "Tones and broadband",
        label = "Surrogate n_ref band",
        unit = "Hz",
        kind = :float,
        choices = String[],
        tip = "Centre of the band that reference applies to.",
    ),
    (
        key = :surr_chi_min,
        group = "Tones and broadband",
        label = "Surrogate χ minimum",
        unit = "",
        kind = :float,
        choices = String[],
        tip = "Lowest allowed ratio of the mode count to its reference.",
    ),
    (
        key = :surr_chi_max,
        group = "Tones and broadband",
        label = "Surrogate χ maximum",
        unit = "",
        kind = :float,
        choices = String[],
        tip = "Highest allowed ratio of the mode count to its reference.",
    ),
]
