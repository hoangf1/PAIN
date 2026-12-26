# Phase 34 — validation case registry.
# One implementation per case: GUI, scripts and Pkg.test() call the same `run` function.
# Cases are read-only (fixed inputs, fixed criterion). No tuning from the GUI (CLAUDE.md).

"""One series drawn on a case plot (reference digitized data or computed output)."""
struct PlotSeries
    name::String
    kind::Symbol   # :reference_points | :reference_band | :reference_curve | :computed | :computed_points
    x::Vector{Float64}
    y::Vector{Float64}
    ylow::Vector{Float64}
    yhigh::Vector{Float64}
    panel::Int
end

function PlotSeries(name::AbstractString, kind::Symbol, x, y; ylow = Float64[], yhigh = Float64[], panel::Int = 1)
    return PlotSeries(
        String(name),
        kind,
        collect(Float64, x),
        collect(Float64, y),
        collect(Float64, ylow),
        collect(Float64, yhigh),
        panel,
    )
end

"""Axis / panel layout mirroring the published figure (34c)."""
struct PlotSpec
    xlabel::String
    ylabel::String
    xscale::Symbol   # :identity | :log10
    yscale::Symbol
    xlim::Union{Nothing,NTuple{2,Float64}}
    ylim::Union{Nothing,NTuple{2,Float64}}
    panel_titles::Vector{String}
    tolerance_band::Union{Nothing,Float64}  # light band around reference (same units as y)
    error_mode::Symbol   # :absolute | :relative_pct | :db_ratio | :none
    error_ylabel::String
    error_tol::Union{Nothing,Float64}
    error_xlabel::Union{Nothing,String}  # nothing → reuse xlabel (main-panel x)
    # Optional per-panel overrides (empty / missing → fall back to xlabel/ylabel/xlim/ylim).
    panel_xlabels::Vector{String}
    panel_ylabels::Vector{String}
    panel_xlims::Vector{Union{Nothing,NTuple{2,Float64}}}
    panel_ylims::Vector{Union{Nothing,NTuple{2,Float64}}}
    # error panel at least ±this (same units as the error), so a case with few points shows its largest miss
    error_halfwidth::Union{Nothing,Float64}
end

PlotSpec(;
    xlabel = "",
    ylabel = "",
    xscale = :identity,
    yscale = :identity,
    xlim = nothing,
    ylim = nothing,
    panel_titles = String[],
    tolerance_band = nothing,
    error_mode = :absolute,
    error_ylabel = "",
    error_tol = nothing,
    error_xlabel = nothing,
    panel_xlabels = String[],
    panel_ylabels = String[],
    panel_xlims = Union{Nothing,NTuple{2,Float64}}[],
    panel_ylims = Union{Nothing,NTuple{2,Float64}}[],
    error_halfwidth = nothing,
) = PlotSpec(
    xlabel,
    ylabel,
    xscale,
    yscale,
    xlim,
    ylim,
    panel_titles,
    tolerance_band,
    error_mode,
    error_ylabel,
    error_tol,
    error_xlabel,
    panel_xlabels,
    panel_ylabels,
    panel_xlims,
    panel_ylims,
    error_halfwidth === nothing ? nothing : float(error_halfwidth),
)

"""Published figure citation for a case."""
struct FigureRef
    document::String
    figure::String
    pdf_page::Union{Nothing,Int}
end

"""Group key for error-panel marker shape (quantity with harmonic/mode/station tokens stripped)."""
function _error_quantity_group(quantity::AbstractString)
    s = String(quantity)
    s = replace(s, r"\bH=?\d+\b" => "")
    s = replace(s, r"\bmode \d+\b" => "")
    s = replace(s, r"\bk=\d+\b" => "")
    s = replace(s, r"\bpair\d+\b" => "")
    s = replace(s, r"\s+" => " ")
    s = strip(s)
    return isempty(s) ? "value" : s
end

"""
One row of the comparison table shown in the GUI / report. `in_verdict` (Phase 145a, 2026-11-10; default true) is
false for a row that is shown but not judged (for example a point a parameter was fitted to): it stays in the table
and figure, and leaves the counts and the error roll-up, as a row labelled "(info" does.
"""
struct ValidationTableRow
    quantity::String
    x::Float64
    reference::Float64
    computed::Float64
    residual::Float64
    within_tolerance::Bool
    group::String
    in_verdict::Bool
end

"""6-arg constructor: `group` derived from `quantity` (backward compatible)."""
function ValidationTableRow(
    quantity::AbstractString,
    x,
    reference,
    computed,
    residual,
    within_tolerance::Bool;
    in_verdict::Bool = true,
)
    q = String(quantity)
    return ValidationTableRow(
        q,
        Float64(x),
        Float64(reference),
        Float64(computed),
        Float64(residual),
        within_tolerance,
        _error_quantity_group(q),
        in_verdict,
    )
end

function ValidationTableRow(
    quantity::AbstractString,
    x,
    reference,
    computed,
    residual,
    within_tolerance::Bool,
    group::AbstractString;
    in_verdict::Bool = true,
)
    return ValidationTableRow(
        String(quantity),
        Float64(x),
        Float64(reference),
        Float64(computed),
        Float64(residual),
        within_tolerance,
        String(group),
        in_verdict,
    )
end

"""Registered validation case (fixed inputs; no GUI edits)."""
struct ValidationCase
    id::String
    title::String
    phase::String
    reference_files::Vector{String}
    figure_ref::FigureRef
    criterion_text::String
    criterion_date::String
    label::String
    run::Function
    plot_spec::PlotSpec
    unavailable_reason::String   # non-empty → listed greyed in the GUI
end

"""Result of `run_validation_case(id)`."""
struct ValidationCaseResult
    id::String
    date::String
    inputs_echo::NamedTuple
    table::Vector{ValidationTableRow}
    series::Vector{PlotSeries}
    verdict::Symbol   # :met | :not_met | :no_verdict
    reason::String
    label::String
    report_path::String
end

# --- helpers ------------------------------------------------------------------------

# Reports (Markdown) are in docs/history/reports since 2026-12-17; the figures and the recorded snapshot are in
# docs/validation/results (ISSUE-058; moved there from docs/validation_reports on 2026-12-25).
const _VAL_REPORT_DIR = joinpath(@__DIR__, "..", "..", "docs", "history", "reports")
const _VAL_FIG_DIR = joinpath(@__DIR__, "..", "..", "docs", "validation", "results", "figures")

function _data_path(parts...)
    return abspath(joinpath(@__DIR__, "..", "..", "data", parts...))
end

function _missing_refs(files::Vector{String})
    miss = String[]
    for f in files
        isempty(f) && continue
        isfile(f) || push!(miss, f)
    end
    return miss
end

function _verdict_all(ok::Bool, n_ok::Int, n::Int, reason_ok::AbstractString, reason_fail::AbstractString)
    return ok ? (:met, String(reason_ok)) : (:not_met, String(reason_fail))
end

_today_iso() = string(Dates.today())

# --- case runners -------------------------------------------------------------------

"""CYL2D vs Table C-1 / Fig. C-3 (fast smoke case for 34f)."""
function _run_cyl2d_c1()
    θ0 = 56.6
    NY = 10
    c0 = TABLE_C1_C0
    res = cyl2d_modes(θ0; n_modes = 20, NY = NY, c0 = c0)
    ref_f = collect(Float64, TABLE_C1_FREQ_HZ)
    ref_g = collect(Float64, TABLE_C1_GENMASS)
    modes = collect(0:(length(res.modes)-1))
    got_f = [m.f_Hz_unit for m in res.modes]
    got_g = [m.gen_mass_unit for m in res.modes]
    table = ValidationTableRow[]
    n_ok = 0
    n = 0
    # Rigid mode; absolute frequencies are not a test (c0 back-solved from Table C-1).
    m0 = res.modes[1]
    rok = abs(m0.f_Hz_unit) < 0.01
    n += 1
    n_ok += rok
    push!(table, ValidationTableRow("f mode 0", 0.0, 0.0, m0.f_Hz_unit, m0.f_Hz_unit, rok))
    # c0-free ratios vs first non-rigid mode (Julia index 2); re-stated 2026-10-21 after result known.
    f1_ref = TABLE_C1_FREQ_HZ[2]
    f1_got = res.modes[2].f_Hz_unit
    for i = 3:20
        m = res.modes[i]
        ref = TABLE_C1_FREQ_HZ[i] / f1_ref
        computed = m.f_Hz_unit / f1_got
        ok = abs(computed / ref - 1) ≤ 1e-3
        n += 1
        n_ok += ok
        push!(table, ValidationTableRow("f/f₁ mode $(m.index)", Float64(m.index), ref, computed, computed - ref, ok))
    end
    for (i, m) in enumerate(res.modes)
        gref = ref_g[i]
        gerr = abs(m.gen_mass_unit - gref) / gref
        gok = gerr ≤ 0.001
        n += 1
        n_ok += gok
        push!(
            table,
            ValidationTableRow(
                "Φ_G mode $(m.index)",
                Float64(m.index),
                gref,
                m.gen_mass_unit,
                m.gen_mass_unit - gref,
                gok,
            ),
        )
        sok = m.symmetric == TABLE_C1_SYMMETRIC[i]
        n += 1
        n_ok += sok
        push!(
            table,
            ValidationTableRow(
                "symmetry mode $(m.index)",
                Float64(m.index),
                Float64(TABLE_C1_SYMMETRIC[i]),
                Float64(m.symmetric),
                Float64(m.symmetric) - Float64(TABLE_C1_SYMMETRIC[i]),
                sok,
            ),
        )
    end
    all_ok = n_ok == n
    verdict, reason = _verdict_all(
        all_ok,
        n_ok,
        n,
        "$n_ok/$n within criterion (≤0.1 % f ratios and Φ_G; symmetry equal)",
        "$n_ok/$n within criterion",
    )
    series = [
        PlotSeries("Table C-1 f", :reference_points, modes, ref_f; panel = 1),
        PlotSeries("CYL2D f (c0 = 341 m/s, back-solved from Table C-1)", :computed, modes, got_f; panel = 1),
        PlotSeries("Table C-1 Φ_G", :reference_points, modes, ref_g; panel = 2),
        PlotSeries("CYL2D Φ_G", :computed, modes, got_g; panel = 2),
    ]
    return ValidationCaseResult(
        "CR3813_CABIN_MODES_VS_TABLEC1",
        _today_iso(),
        (;
            theta0_deg = θ0,
            NY = NY,
            c0 = c0,
            n_modes = 20,
            scheme = "App. C",
            c0_note = "341 m/s back-solved from Table C-1; criterion uses ratios",
            reference_tables = ["TABLE_C1_FREQ_HZ", "TABLE_C1_GENMASS", "TABLE_C1_SYMMETRIC", "TABLE_C1_C0"],
        ),
        table,
        series,
        verdict,
        reason,
        "V-CODE",
        joinpath(_VAL_REPORT_DIR, "cyl2d_table_c1.md"),
    )
end

"""MRP Table D-1 seed frequencies (transcription check — residual 0 by construction)."""
function _run_mrp_d1()
    sm = structural_modes_from_table_d1(; n_keep = 32)
    idxs = Float64[r[1] for r in TABLE_D1_FULL]
    ref_f = Float64[r[2] for r in TABLE_D1_FULL]
    got_f = Float64[m.f_Hz for m in sm.modes]
    table = ValidationTableRow[]
    n_ok = 0
    for i in eachindex(ref_f)
        # Seed path loads Table D-1 exactly → residual 0 by construction; not evidence.
        ok = abs(got_f[i] - ref_f[i]) ≤ 1e-12
        n_ok += ok
        push!(
            table,
            ValidationTableRow("f_Hz mode $(Int(idxs[i]))", idxs[i], ref_f[i], got_f[i], got_f[i] - ref_f[i], ok),
        )
    end
    series = [
        PlotSeries("Table D-1", :reference_points, idxs, ref_f; panel = 1),
        PlotSeries("MRP seed", :computed, idxs, got_f; panel = 1),
    ]
    return ValidationCaseResult(
        "CR3813_TABLED1_TRANSCRIPTION",
        _today_iso(),
        (; n_keep = 32, source = "TABLE_D1_FULL", reference_tables = ["TABLE_D1_FULL"]),
        table,
        series,
        :no_verdict,
        "seed loads Table D-1 → residual 0 by construction; transcription check, not evidence (raw Ritz fit: see mrp_ritz_vs_d1.md)",
        "transcription (by construction)",
        joinpath(_VAL_REPORT_DIR, "fig_d2_check.md"),
    )
end

"""T1 tonal vs Fig. E-16 / E-17 (e11 path; no claim per phase 32/33)."""
function _run_t1()
    targets = _data_path("cr3813", "t1_interior_targets.csv")
    r = run_pain_pipeline(; source = :e11, n_harmonics = 3, bpf_Hz = 200.0, blocking = R2)
    cols = _read_csv_numeric(targets)
    bands = Float64[haskey(cols, :band_Hz) ? cols[:band_Hz][i] : i * 200.0 for i in eachindex(cols[:harmonic])]
    mean_v = Float64[cols[:measured_mean_SPL_dB][i] for i in eachindex(cols[:harmonic])]
    lo = Float64[cols[:measured_low_dB][i] for i in eachindex(cols[:harmonic])]
    hi = Float64[cols[:measured_high_dB][i] for i in eachindex(cols[:harmonic])]
    nasa = Float64[cols[:nasa_pain_pred_dB][i] for i in eachindex(cols[:harmonic])]
    tol = 4.0
    got = Float64[]
    table = ValidationTableRow[]
    n_ok = 0
    gate_parts = String[]
    for i in eachindex(cols[:harmonic])
        H = Int(round(cols[:harmonic][i]))
        H > length(r.spectrum.harmonic_SPL_dB) && continue
        g = r.spectrum.harmonic_SPL_dB[H]
        push!(got, g)
        ok_A = abs(g - mean_v[i]) ≤ tol
        ok_B = (lo[i] ≤ g ≤ hi[i]) && abs(g - nasa[i]) ≤ tol
        ok = ok_A || ok_B
        n_ok += ok
        push!(
            table,
            ValidationTableRow("H$H vs measured mean (gate A: ±4 dB)", bands[i], mean_v[i], g, g - mean_v[i], ok_A),
        )
        push!(
            table,
            ValidationTableRow("H$H vs NASA PAIN, inside envelope (gate B)", bands[i], nasa[i], g, g - nasa[i], ok_B),
        )
        push!(gate_parts, ok_A ? "H$H A" : (ok_B ? "H$H B" : "H$H fail"))
    end
    while length(got) < length(bands)
        push!(got, NaN)
    end
    all_ok = n_ok == length(got) && !isempty(got)
    reason =
        join(gate_parts, ", ") *
        (all_ok ? " — T1 still no claim: GEXT flips (phase 32)" : " — T1 not claimable (GEXT bound)")
    series = [
        PlotSeries("measured mean", :reference_points, bands, mean_v; panel = 1),
        PlotSeries("measured range", :reference_band, bands, mean_v; ylow = lo, yhigh = hi, panel = 1),
        PlotSeries("NASA PAIN pred", :reference_points, bands, nasa; panel = 1),
        PlotSeries("PAIN H1–H3", :computed, bands[1:length(got)], got; panel = 1),
    ]
    return ValidationCaseResult(
        "T1",
        _today_iso(),
        (; source = :e11, bpf_Hz = 200.0, blocking = :R2, n_harmonics = 3, η_T = 0.5, csv = targets),
        table,
        series,
        all_ok ? :met : :not_met,
        reason * " (amplitude convention fixed 2026-10-21, I-17)",
        "calibrated (in-sample; amplitude convention fixed 2026-10-21, I-17)",
        joinpath(_VAL_REPORT_DIR, "phase20_baseline.md"),
    )
end

"""18b-r reproduction vs NASA PAIN predictions on Fig. E-16 (±4 dB)."""
function _run_repro_18b()
    targets = _data_path("cr3813", "t1_interior_targets.csv")
    paths = default_e11_paths()
    p3 = phase3_trim(; η_lining = 0.5)
    r = run_pain_pipeline(;
        source = :e11,
        e11_amp_csv = paths.anopp_spl,
        n_harmonics = 3,
        bpf_Hz = 200.0,
        blocking = R1,
        sidewall_trim_stack = p3.sidewall,
        end_trim_stack = p3.ends,
        mech = p3.mech,
    )
    cols = _read_csv_numeric(targets)
    bands = Float64[haskey(cols, :band_Hz) ? cols[:band_Hz][i] : i * 200.0 for i in eachindex(cols[:harmonic])]
    nasa = Float64[cols[:nasa_pain_pred_dB][i] for i in eachindex(cols[:harmonic])]
    tol = 4.0
    table = ValidationTableRow[]
    got = Float64[]
    n_ok = 0
    margins = String[]
    for i in eachindex(cols[:harmonic])
        H = Int(round(cols[:harmonic][i]))
        H > length(r.spectrum.harmonic_SPL_dB) && continue
        g = r.spectrum.harmonic_SPL_dB[H]
        push!(got, g)
        d = g - nasa[i]
        ok = abs(d) ≤ tol
        n_ok += ok
        push!(margins, "H$H margin=$(round(tol - abs(d); digits=2)) dB (Δ=$(round(d; digits=2)))")
        push!(table, ValidationTableRow("vs NASA PAIN H=$H", bands[i], nasa[i], g, d, ok))
    end
    all_ok = n_ok == length(got) && !isempty(got)
    series = [
        PlotSeries("NASA PAIN pred", :reference_points, bands[1:length(got)], nasa[1:length(got)]; panel = 1),
        PlotSeries("reproduction", :computed, bands[1:length(got)], got; panel = 1),
    ]
    return ValidationCaseResult(
        "REPRO_18b",
        _today_iso(),
        (;
            free_field = "ANOPP Table 8 (GEXT)",
            blocking = :R1,
            η_T = 0.5,
            trim = :phase3,
            criterion = "|Δ|≤4 dB vs NASA PAIN pred",
            date = "2026-10-20",
            csv = targets,
        ),
        table,
        series,
        all_ok ? :met : :not_met,
        "$n_ok/$(length(got)) within ±4 dB of NASA PAIN prediction; " *
        join(margins, "; ") *
        " (amplitude convention fixed 2026-10-21, I-17)",
        "η_T = 0.5 input correction, result known from 19f (amplitude convention fixed 2026-10-21, I-17)",
        joinpath(_VAL_REPORT_DIR, "pain_reproduction_e16.md"),
    )
end

"""T2 1/3-octave vs Fig. E-9 (stale bb_j2_scale; no claim)."""
function _run_t2()
    targets = _data_path("cr3813", "t2_third_octave_targets.csv")
    isfile(targets) || (targets = _data_path("cr3813", "t2_third_octave_targets_B.csv"))
    r = run_pain_pipeline(; source = :e11, n_harmonics = 5, bpf_Hz = 200.0, blocking = R2)
    recs = evaluate_T2(r.spectrum; targets_csv = targets)
    cols = _read_csv_numeric(targets)
    fcs = Float64[cols[:fc_Hz][i] for i in eachindex(cols[:fc_Hz])]
    mean_v = Float64[cols[:measured_mean_SPL_dB][i] for i in eachindex(cols[:fc_Hz])]
    tols = Float64[cols[:tol_dB][i] for i in eachindex(cols[:fc_Hz])]
    got = Float64[]
    table = ValidationTableRow[]
    n_ok = 0
    third = r.spectrum.third_octave_SPL_dB
    for i in eachindex(fcs)
        b = nearest_third_octave(fcs[i], collect(keys(third)))
        g = get(third, b, NaN)
        push!(got, g)
        ok = isfinite(g) && abs(g - mean_v[i]) ≤ tols[i]
        n_ok += ok
        push!(
            table,
            ValidationTableRow("1/3-oct fc=$(round(fcs[i]; digits=0))", fcs[i], mean_v[i], g, g - mean_v[i], ok),
        )
    end
    all_ok = n_ok == length(fcs) && !isempty(fcs)
    series = [
        PlotSeries("measured mean", :reference_points, fcs, mean_v; panel = 1),
        PlotSeries("±tol", :reference_band, fcs, mean_v; ylow = mean_v .- tols, yhigh = mean_v .+ tols, panel = 1),
        PlotSeries("PAIN 1/3-oct", :computed, fcs, got; panel = 1),
    ]
    return ValidationCaseResult(
        "T2",
        _today_iso(),
        (; source = :e11, bpf_Hz = 200.0, bands = "1.25–2 kHz (targets CSV)", bb_j2_scale = 0.5, csv = targets),
        table,
        series,
        all_ok ? :met : :not_met,
        "$n_ok/$(length(fcs)) PASS; T2 carries stale bb_j2_scale (no claim) (amplitude convention fixed 2026-10-21, I-17). " *
        "Phase 47/55 (2026-10-23): fed the measured TP-2444 exterior, this surrogate cabin path gives 38.6 dB at 1250 Hz " *
        "and the printed Eqs. (19)–(23) 21.6 dB, against E-9's 51.0; the modelled exterior is 17 dB above the measured one",
        "calibrated (in-sample; amplitude convention fixed 2026-10-21, I-17)",
        joinpath(_VAL_REPORT_DIR, "phase20_baseline.md"),
    )
end

"""Unavailable / deferred placeholder result (greyed in GUI)."""
function _run_unavailable(id::AbstractString, reason::AbstractString, label::AbstractString, report::AbstractString)
    return ValidationCaseResult(
        String(id),
        _today_iso(),
        (;),
        ValidationTableRow[],
        PlotSeries[],
        :no_verdict,
        String(reason),
        String(label),
        String(report),
    )
end

# --- registry -----------------------------------------------------------------------

function _make_registry()
    cases = ValidationCase[]

    push!(
        cases,
        ValidationCase(
            "CR3813_CABIN_MODES_VS_TABLEC1",
            "Cabin acoustic modes (CYL2D) vs Table C-1 / Fig. C-3",
            "15",
            String[],
            FigureRef("CR-3813", "Table C-1 / Fig. C-3", nothing),
            "Frequency ratios f_i/f_1 of modes 2–19 within 0.1 % of Table C-1 (independent of sound speed c0; c0 = 341 m/s is back-solved from the table, so absolute frequencies are not a test); rigid mode < 0.01 Hz; generalized mass Φ_G within 0.1 %; symmetry equal. Fig. C-3 node values are checked in Pkg.test. Ratio form re-stated 2026-10-21 after the result was known.",
            "2026-10-20 (criteria set after results: restated 2026-10-21 as frequency ratios, which do not depend on the sound speed fitted to this table; tolerance unchanged)",
            "V-CODE",
            _run_cyl2d_c1,
            PlotSpec(;
                xlabel = "mode number",
                ylabel = "frequency (Hz) / Φ_G",
                panel_titles = ["frequency vs mode", "Φ_G vs mode"],
                tolerance_band = nothing,
                error_mode = :relative_pct,
                error_tol = 0.1,
            ),
            "",
        ),
    )

    push!(
        cases,
        ValidationCase(
            "CR3813_TABLED1_TRANSCRIPTION",
            "Structural mode frequencies from Table D-1 seed (transcription)",
            "15",
            String[],
            FigureRef("CR-3813", "Table D-1 / Fig. D-2", 113),
            "Production seed frequencies equal Table D-1 (exact load): a transcription check, no verdict. Raw Ritz vs D-1 is a calibrated fit (MRP_RITZ), not evidence.",
            "2026-10-20",
            "transcription (by construction)",
            _run_mrp_d1,
            PlotSpec(;
                xlabel = "mode number",
                ylabel = "frequency (Hz)",
                panel_titles = ["frequency vs mode"],
                error_mode = :absolute,
                error_ylabel = "Hz",
            ),
            "",
        ),
    )

    push!(
        cases,
        ValidationCase(
            "T1",
            "Tonal interior sound-pressure level vs Fig. E-16 / E-17",
            "18",
            [_data_path("cr3813", "t1_interior_targets.csv")],
            FigureRef("CR-3813", "Fig. E-16 / E-17", 142),
            "Harmonics H1–H3: |computed − measured mean| ≤ 4 dB (gate A), or inside the measured envelope and |computed − NASA PAIN prediction| ≤ 4 dB (gate B). Label: calibrated (in-sample); T1 not claimable after the grid-extension (GEXT) importance bound (phase 32). (amplitude convention fixed 2026-10-21, I-17)",
            "2026-10-20",
            "calibrated (in-sample; amplitude convention fixed 2026-10-21, I-17)",
            _run_t1,
            PlotSpec(;
                xlabel = "1/3-octave band (Hz)",
                ylabel = "SPL (dB)",
                xscale = :log10,
                xlim = (160.0, 2000.0),
                panel_titles = ["Fig. E-16 interior SPL"],
                tolerance_band = 4.0,
                error_tol = 4.0,
            ),
            "",
        ),
    )

    push!(
        cases,
        ValidationCase(
            "T2",
            "1/3-octave interior sound-pressure level vs Fig. E-9 / E-10 (surrogate)",
            "18",
            filter(
                isfile,
                [
                    _data_path("cr3813", "t2_third_octave_targets.csv"),
                    _data_path("cr3813", "t2_third_octave_targets_B.csv"),
                ],
            ),
            FigureRef("CR-3813", "Fig. E-9 / E-10", 132),
            "Bands listed in the targets CSV: |computed − measured mean| ≤ tol_dB from that CSV. Uses stale broadband scale bb_j2_scale = 0.5; no claim. (amplitude convention fixed 2026-10-21, I-17)",
            "2026-10-20",
            "calibrated (in-sample; amplitude convention fixed 2026-10-21, I-17)",
            _run_t2,
            PlotSpec(;
                xlabel = "1/3-octave band (Hz)",
                ylabel = "SPL (dB)",
                xscale = :log10,
                xlim = (1000.0, 2600.0),
                panel_titles = ["Fig. E-9"],
                error_mode = :absolute,
                error_tol = 3.5,
            ),
            "",
        ),
    )

    push!(
        cases,
        ValidationCase(
            "REPRO_18b",
            "Cabin-chain reproduction vs NASA PAIN predictions (18b-r)",
            "18",
            [_data_path("cr3813", "t1_interior_targets.csv")],
            FigureRef("CR-3813", "Fig. E-16 NASA PAIN pred", 142),
            "|computed − NASA PAIN prediction| ≤ 4 dB at harmonics H1–H3 (registered 2026-10-20). (amplitude convention fixed 2026-10-21, I-17)",
            "2026-10-20",
            "η_T = 0.5 input correction, result known from 19f (amplitude convention fixed 2026-10-21, I-17)",
            _run_repro_18b,
            PlotSpec(;
                xlabel = "harmonic band (Hz)",
                ylabel = "SPL (dB)",
                xscale = :log10,
                panel_titles = ["vs NASA PAIN"],
                tolerance_band = 4.0,
                error_tol = 4.0,
            ),
            "",
        ),
    )

    # Filled by `_finish_validation_registry!` in cases_core.jl after extra runners load.
    return cases
end

# Populated at the end of cases_core.jl
const VALIDATION_CASES = Dict{String,ValidationCase}()
const VALIDATION_CASE_ORDER = String[]

function list_validation_cases()
    return [VALIDATION_CASES[id] for id in VALIDATION_CASE_ORDER if haskey(VALIDATION_CASES, id)]
end

"""True when the GUI should enable Run (not greyed)."""
function validation_case_runnable(id::AbstractString)
    haskey(VALIDATION_CASES, id) || return false
    return isempty(VALIDATION_CASES[id].unavailable_reason)
end

"""
Cases that are not validation cases under the meaningfulness rule (Phase 82, author 2026-10-29; `CLAUDE.md`): a verdict
needs a comparison with experimental data, or a check that the code works exactly like PAIN given PAIN's own inputs.
These compare with something else, so they run unchanged but carry no verdict (information); the outcome they
recorded is kept in `inputs_echo.original_verdict` and in the reason text. Never a pass.
"""
const INFORMATION_ONLY_CASES = Dict(
    "CR3813_EQ43_GAIN_RANGE_CHECK" => "a 0–6.02 dB gain range is a property of Eq. (43), not a PAIN output or a measurement",
    "CODE_F1A_VS_GUTIN_OFF_PLANE" => "Gutin's far-field formula is a different method, not a measurement",
    # Phase 83d (2026-10-29): a path calibrated to the data it is compared with (CLAUDE.md); T2_EQ19 is the printed-method T2
    # Phase 85 (Q63, 2026-10-29): the met cases audited with the same rule. Each compares with an identity, a hand or closed
    # form, a property, another method or code, or checks inputs rather than reproducing a PAIN output: verification.
    "CODE_FREEFIELD_CONVERSION_IDENTITY" => "SPL↔Pa round trip and loader against a hand conversion: identity",
    "CR3813_TABLE8_SCALING_IDENTITY" => "the Table 8 calibration is the identity on its own peaks: identity",
    "MANUAL_FIG3_GRID_CHECK" => "grid coordinates against the User Manual's formulas: an input check, not a PAIN output",
    "CODE_GRID_EXTENSION_LINE_IDENTITY" => "grid extension returns its input on ℓ = 1: identity",
    "CR3813_EQ43_BLOCKING_GRID_IDENTITY" => "full-grid blocking against the same Eq. (43) factor: identity",
    "CR3813_APPD_SHAPES_TRUNCATION_CHECK" => "a property of the solver's shapes (unit maximum), not a PAIN output or a measurement",
    "CR3813_CYL2D_VS_EXACT_CIRCLE" => "an analytic circular duct, not a PAIN output or a measurement",
    "CR3813_CYL2D_BOUNDARY_CHECK" => "boundary values and mode list against the code's own nodes: internal consistency",
    "CR3813_TRIM_VS_CLOSED_FORM" => "the trim stack against a closed-form transfer matrix: hand form",
    "CR3813_JOINT_ACCEPTANCE_VS_QUADRATURE" => "joint acceptance against numerical quadrature of the same integral",
    "CR3813_MODAL_DENSITY_VS_COUNT" => "modal density against a count of the same modes: internal consistency",
    "CODE_BROADBAND_BAND_VS_CLOSED_FORM" => "band integral against its closed form",
    "CODE_SIL_VS_HAND" => "SIL against a hand evaluation",
    "CR3813_EQ8_POINT_FORM_CHECK" => "the point form against Eq. (8): internal consistency",
    "CR3813_EQ17_18_NR_BAND_VS_HAND" => "one NR band against a hand evaluation of Eqs. (17)–(18)",
    "CR3813_EQ20_MASS_LAW_VS_HAND" => "HF transmission against a hand evaluation of Eq. (20)",
    "RP1218_BPM_VS_NASA_CODE" => "NASA's BPM code is not PAIN, and RP-1218's tables are its output, not a measurement",
    "CR172490_PANEL_D_SHAPE_VS_DESIGN" => "CR-172490's design figure is neither PAIN nor a measurement",
    "MANUAL_F1A_PEAK_ON_PROP_LINE_CHECK" => "where the peak lies is a property of the field, not a PAIN output or a measurement",
    "CODE_SOURCE_PASSTHROUGH_IDENTITY" => "the stored inputs against the source grid: plumbing identity",
    "CR3813_APPE_STRUCT_INPUTS_CHECK" => "structural inputs against App. E's printed values: an input check, not a PAIN output",
    "CR3813_CABIN_GEOMETRY_VS_HAND" => "cabin geometry against hand formulas",
    "CR3813_PE9_TRIM_INPUTS_CHECK" => "trim inputs against App. E's printed values: an input check, not a PAIN output",
    "CR3813_TRIM_PASSIVITY_CHECK" => "passivity is a physical bound, not a PAIN output or a measurement",
    "MANUAL_CABIN_INPUTS_CHECK" => "resolved inputs against the User Manual's formulas: an input check, not a PAIN output",
    "CODE_AIRCRAFT_DBA_BAND_SUM_CHECK" => "the dB(A) sum against its own bands: arithmetic",
    "CODE_BEMT_MOMENTUM_IDENTITY" => "BEM momentum = blade element: identity of the converged solution",
    "CODE_BEMT_TIP_LOSS_VS_HAND" => "the BEMT wrapper against a hand BEM",
    "CODE_BEMT_INTEGRALS_CHECK" => "integrals, the Froude bound and station convergence: internal consistency",
    "CODE_BEMT_SIMILARITY_IDENTITY" => "coefficients at fixed J: similarity identity",
    "CODE_F1A_VS_GARRICK_WATKINS" => "Garrick–Watkins is a different method, not a measurement",
    "CODE_F1A_THICKNESS_VS_COMPACT" => "the compact monopole form is a different method, not a measurement",
    "CODE_F1A_PROPERTIES_CHECK" => "blade-count and 1/r scaling and convergence: internal consistency",
    "CODE_BEMT_VS_HAND" => "the BEMT wrapper against a hand BEM",
    "CODE_F1A_VS_GUTIN" => "Gutin's far-field formula is a different method, not a measurement",
    "CODE_F1A_VS_INDEPENDENT_F1A" => "an independent F1A implementation is another code, not a measurement",
    "CR158919_PHASE_KINEMATICS_VS_HAND" => "the phase step m·B·Δψ is kinematics, not a PAIN output or a measurement",
    # Phase 118a (2026-11-02): input completeness. An input that enters the compared quantity is filled by an assumption,
    # an extrapolation or a stand-in rather than printed or measured for that comparison, so the outcome cannot be judged.
    "CR158919_CIRC_PHASE_VS_MEAS" => "inputs incomplete: the Aero Commander blade geometry is assumed",
    # Phase 121 (2026-11-03): Commander 695A run from the inputs CR-178004 prints plus assumed ones
    "CR178004_C695A_CABIN_DBA_VS_MEAS" => "inputs incomplete: the 695A blade, cabin cross-section and stiffener sections are not printed (assumed)",
    "CR178004_C695A_CABIN_TONES_VS_MEAS" => "inputs incomplete: the 695A blade, cabin cross-section and stiffener sections are not printed (assumed)",
    "CR178004_C695A_EXTERIOR_TONES_VS_MEAS" => "inputs incomplete: the 695A blade is not printed (assumed)",
    "CR178004_C695A_SEAT_TONES_VS_MEAS" => "inputs incomplete: the 695A blade, cabin cross-section and stiffener sections are not printed (assumed)",
    # Phase 135f (2026-11-10; the author's sorting of 2026-11-09, ISSUE-029): the chart rule. Off the chart: a unit check,
    # a check of an input, or a comparison one of whose inputs is not printed or measured.
    "CR172428_P68_BLOCKING_VS_PRINTED" => "Eq. (43) against its own printed narrative (CR-172428 p. 68): a unit check of the equation (Phase 144d)",
    "TN1546_SECTION_POLARS_VS_MEAS" => "it tests the section data that the Report 996 cases are fed, an input rather than the tool",
    "NACA996_P12_PHASE_VS_MEAS" => "inputs incomplete: Report 996 does not state the two stations its one measured phase lies between",
    "CR3813_FIGE22_HF_NR_VS_PAIN" => "inputs incomplete: NASA's 1983 high-frequency routine, whose output it is compared with, is not printed",
    "TP1964_NR_VS_NASA_PRED" =>
        "inputs incomplete: NASA's ref. 2 curve is CR-159363 Fig. 34, whose mode spacing, radiation damping " *
        "and excluded (1,1) mode were chosen against the measurement and are not printed (Phase 138b)",
    "TP1964_NR_CHANGEOVER_VS_NASA_PRED" =>
        "inputs incomplete: NASA's ref. 2 curve is CR-159363 Fig. 34, whose mode spacing, radiation " *
        "damping and excluded (1,1) mode were chosen against the measurement and are not printed (Phase 138b)",
    "CR3813_FIGE14_CABIN_LOSS_VS_PAIN" =>
        "inputs incomplete: the side the facing sits on and the end-plate backing are not printed, and the " *
        "compared loss factor moves with them by up to 8.5 % and 43 % (tolerance 25 %; ISSUE-037, 2026-11-12)",
    "CR172428_APPB_WALL_ETA_VS_PAIN" =>
        "fixed using its own data: met 32/32 only after the ISSUE-032 fix (2026-11-12; User Manual §5.4.3), whose place was found by comparing " *
        "with App. B, this case's own data; first run not met 17/32; 31/32 since ISSUE-057 (2026-12-17, NASA's deck read per band)",
    # ISSUE-052 (author 2026-12-01: "do whats logical to mrp appd"): calibrated by one option selected with its own data
    "CR3813_APPD_SOLVER_VS_TABLED1" =>
        "calibrated: met 32/32 only with the diagonal floor form (floor_cross_terms=false), selected " *
        "by matching Table D-1, this case's own data (13/32 with the cross terms App. D prints); CR172428_MERLIN_STRUCT_MODES_VS_PAIN " *
        "tests the form held out (ISSUE-052, 2026-12-01)",
    "TP2444_PROP_NR_VS_MEAS" => "inputs incomplete: run on CR-172428's trim, whose fiberglass weight does not match the lining TP-2444 prints (Phase 137a′)",
)

"""
Cases retired in Phase 150e (2026-11-11; the author's list of 2026-11-10 in ISSUE-029): their question is answered or
their inputs can never be completed. Each is unregistered, with its runner, its record and the tests of its old outcome;
the report named here (none for a few) stays in `docs/history/reports/`. `(why, report)` per id. The first group
(diagnostic re-runs) had its runners removed; for the rest the registry drops the case and its runner stays where other
code or the frozen-baseline regression (R11) still calls it.
"""
const RETIRED_CASES = Dict{String,Tuple{String,String}}(
    "REPRO_18b_PRE" => (
        "re-runs REPRO_18b with the pre-correction Eq. (52) floor sign (Phase 61b): refuted",
        "phase61_cr3813_reproduction.md",
    ),
    "E21_PRE" => (
        "re-runs the E-21 NASA comparison with the pre-correction Eq. (52) floor sign (Phase 61c): refuted",
        "phase61_cr3813_reproduction.md",
    ),
    "REPRO_18b_DECK" =>
        ("re-runs REPRO_18b_PRE on NASA's 300 MRP-deck modes (Phase 83e): refuted", "phase83_deck_modes.md"),
    "E21_PRE_DECK" =>
        ("re-runs E21_PRE on NASA's 300 MRP-deck modes (Phase 84c): refuted", "phase83_deck_modes.md"),
    "E22_HF_DECK" => (
        "re-runs CR3813_FIGE22_HF_NR_VS_PAIN on NASA's 300 MRP-deck modes (Phase 83b): refuted",
        "phase83_deck_modes.md",
    ),
    "T2_EQ19_DECK" =>
        ("re-runs T2_EQ19 on NASA's 300 MRP-deck modes (Phase 83c): refuted", "phase83_deck_modes.md"),
    "R172428_CODE_DECK" => (
        "re-runs CR172428_APPB_LEVELS_PRINTED_FORM_VS_PAIN on NASA's 300 MRP-deck modes (Phase 84b): refuted",
        "phase83_deck_modes.md",
    ),
    "R172428_EXP_DECK" => (
        "re-runs CR172428_LEVELS_VS_MEAS on NASA's 300 MRP-deck modes (Phase 84b): refuted",
        "phase83_deck_modes.md",
    ),
    "Q0_REPRO_18b" =>
        ("re-runs REPRO_18b_PRE with the q = 0 cabin modes uncoupled (Phase 88a)", "phase88_q0_held_out.md"),
    "Q0_E18" => (
        "re-runs E18_TONES in the pre-correction form with the q = 0 cabin modes uncoupled (Phase 88b)",
        "phase88_q0_held_out.md",
    ),
    "Q0_E21" => ("re-runs E21_PRE with the q = 0 cabin modes uncoupled (Phase 88c)", "phase88_q0_held_out.md"),
    "R172428_CODE_ETAN" => (
        "re-runs CR172428_APPB_LEVELS_PRINTED_FORM_VS_PAIN with η_n per cabin mode, trim per 1/3-octave band (Phase 89b)",
        "phase87_appb_per_mode.md",
    ),
    "APPB_PAIRS" => (
        "sets this code's Eq. (8) pair terms against NASA's printed largest contributors (Phase 92a)",
        "phase92_appb_pairs.md",
    ),
    "APPB_PAIRS_Q0_ETAN" => (
        "re-runs APPB_PAIRS with q = 0 off and η_n per cabin mode, calibrated: both inferred from NASA's output (Phase 92c)",
        "phase92_appb_pairs.md",
    ),
    "R172428_CODE_Q0" => (
        "re-runs CR172428_APPB_LEVELS_PRINTED_FORM_VS_PAIN with the q = 0 cabin modes uncoupled; 3000 rpm held out (Phase 92b)",
        "phase92_appb_pairs.md",
    ),
    "R172428_CODE_Q0_ETAN" => (
        "re-runs CR172428_APPB_LEVELS_PRINTED_FORM_VS_PAIN with q = 0 off and η_n per cabin mode, calibrated: both inferred from NASA's output (Phase 92c)",
        "phase92_appb_pairs.md",
    ),
    "BAND_REPRO_18b" =>
        ("re-runs REPRO_18b_PRE with the band-centre η_n of Phase 95 (Phase 99a)", "phase99_band_rule_cr3813.md"),
    "BAND_E18" => (
        "re-runs E18_TONES in the pre-correction form with the band-centre η_n (Phase 99b)",
        "phase99_band_rule_cr3813.md",
    ),
    "FLIGHT10_FLOOR_SIGN" => (
        "tests on the printed H1/H5 pairs whether run 10 used the pre-correction floor-term sign (Phase 108)",
        "phase108_run10_floor_sign.md",
    ),
    "E11_FREEFIELD" => (
        "two digitizations against each other: a data check, recorded in the data file's header",
        "e11_delta_dig.md",
    ),
    "FF_E11_MAP" =>
        ("holds by construction, which CLAUDE.md step 6 does not allow as a test", "phase62_65_map_blocks_grid.md"),
    "MRP_SHAPE_NORM" =>
        ("tests a property of NASA's printed table, not this code", "phase62_65_map_blocks_grid.md"),
    "CYL2D_WEYL" => (
        "missed through its own design; CR3813_CYL2D_VS_EXACT_CIRCLE and CR3813_CABIN_MODES_GRID_CONVERGENCE cover the same ground",
        "phase62_65_map_blocks_grid.md",
    ),
    "LOUDEST_PT" => ("missed through its own design; CR3813_EQ8_POINT_FORM_CHECK covers the same ground", ""),
    "SHARP_PANEL_D" => (
        "a design figure that is neither PAIN nor a measurement, for an option that is not the default",
        "phase59_60_bridges_modes.md",
    ),
    "T2" => ("a fitted path compared with the data it was fitted to", "t2_third_octave.md"),
    "REPRO_18b" => (
        "CR-3813's run on an off-line field that is not printed; CR3813_FIGE16_TONES_APPB_FIELD_VS_MEAS on the printed field replaced it",
        "pain_reproduction_e16.md",
    ),
    "E18_TONES" => (
        "CR-3813's run on an off-line field that is not printed; CR3813_FIGE16_TONES_APPB_FIELD_VS_MEAS on the printed field replaced it",
        "e18_tones_eta1.md",
    ),
    "UNC_COVER" => (
        "CR-3813's run on an off-line field that is not printed; CR3813_FIGE16_TONES_APPB_FIELD_VS_MEAS on the printed field replaced it",
        "uncertainty_budget_testarticle.md",
    ),
    "T1" => (
        "CR-3813's run on an off-line field that is not printed; CR3813_FIGE16_TONES_APPB_FIELD_VS_MEAS on the printed field replaced it",
        "t1_tonal.md",
    ),
    "T1_FROM_E12" => (
        "CR-3813's run on an off-line field that is not printed; CR3813_FIGE16_TONES_APPB_FIELD_VS_MEAS on the printed field replaced it",
        "t1_tonal.md",
    ),
    "T1_MEAS_DAMPING" => (
        "CR-3813's run on an off-line field that is not printed; CR3813_FIGE16_TONES_APPB_FIELD_MEAS_DAMPING_VS_MEAS replaced it",
        "h3_attribution.md",
    ),
    "T1_F1A_FILL" => (
        "CR-3813's run on an off-line field that is not printed; CR3813_FIGE16_TONES_APPB_FIELD_VS_MEAS on the printed field replaced it",
        "",
    ),
    "T2_EQ19" =>
        ("the test article's exterior broadband is not measured above 1250 Hz", "phase38c_hf_broadband.md"),
    "T2_MEAS_EXT" =>
        ("the test article's exterior broadband is not measured above 1250 Hz", "t2_measured_exterior.md"),
    "T2_MEAS_EXT_BR" =>
        ("the test article's exterior broadband is not measured above 1250 Hz", "phase59_60_bridges_modes.md"),
    "T2_PRED_BB" =>
        ("the test article's exterior broadband is not measured above 1250 Hz", "phase48_exterior_broadband.md"),
    "PROP_BB_FIG14" => ("broadband on an assumed blade", "phase48_exterior_broadband.md"),
    "PROP_BB_FIG17" => ("broadband on an assumed blade", "phase48_exterior_broadband.md"),
    "GEXT_BOUND" => ("belongs to the retired T1 family", "gext_importance_bound.md"),
    "H3_ATTRIB" => ("belongs to the retired T1 family", "h3_attribution.md"),
    "T1_F1A_MEAS_DAMP" => ("belongs to the retired T1 family", ""),
    "BBN_LONG" => ("no criterion and an assumed blade", "bbn_phase.md"),
    "BBN_LEVELS" => ("no criterion and an assumed blade", "bbn_phase.md"),
    "PER_FIG6" => ("spectra that Figs. 8 and 9 already cover", "pereira_forward_flight.md"),
    "MRP_RITZ" => ("the fitted surrogate that the App. D solver replaced", "mrp_ritz_vs_d1.md"),
    "MRP_COUPLED_LIMITS" =>
        ("12 of 78 rows miss by design (NASA's floor form is not the exact energy); decided in Phase 150", ""),
    "R172428_PAIRS" => ("used to state the share of the largest mode pair (Phase 136, done)", ""),
)

"""
Cases kept as tests only (ISSUE-029, the author's list of 2026-11-10; done 2026-11-12, ISSUE-040): checks of the code
against a formula, an identity or another method. They stay registered, so their tests run them, but leave the GUI's
case list, the case records, the summary file and the figures. `NO_VERDICT_CASES.md` no longer lists them.
"""
const TEST_ONLY_CASES = Set([
    "CODE_BEMT_VS_HAND",
    "CODE_BEMT_MOMENTUM_IDENTITY",
    "CODE_BEMT_TIP_LOSS_VS_HAND",
    "CODE_BEMT_INTEGRALS_CHECK",
    "CODE_BEMT_SIMILARITY_IDENTITY",
    "CODE_F1A_VS_INDEPENDENT_F1A",
    "MANUAL_F1A_PEAK_ON_PROP_LINE_CHECK",
    "CODE_F1A_VS_GUTIN",
    "CODE_F1A_VS_GUTIN_OFF_PLANE",
    "CODE_F1A_VS_GARRICK_WATKINS",
    "CODE_F1A_THICKNESS_VS_COMPACT",
    "CODE_F1A_PROPERTIES_CHECK",
    "CR158919_PHASE_KINEMATICS_VS_HAND",
    "CR3813_TABLE8_SCALING_IDENTITY",
    "CODE_FREEFIELD_CONVERSION_IDENTITY",
    "CODE_SOURCE_PASSTHROUGH_IDENTITY",
    "MANUAL_FIG3_GRID_CHECK",
    "CODE_GRID_EXTENSION_LINE_IDENTITY",
    "CR3813_EQ43_BLOCKING_GRID_IDENTITY",
    "CR3813_EQ43_GAIN_RANGE_CHECK",
    "CR3813_APPE_STRUCT_INPUTS_CHECK",
    "CR3813_APPD_SHAPES_TRUNCATION_CHECK",
    "CR3813_CABIN_GEOMETRY_VS_HAND",
    "CR3813_CYL2D_VS_EXACT_CIRCLE",
    "CR3813_CYL2D_BOUNDARY_CHECK",
    "CR3813_PE9_TRIM_INPUTS_CHECK",
    "CR3813_JOINT_ACCEPTANCE_VS_QUADRATURE",
    "CR3813_TRIM_VS_CLOSED_FORM",
    "CR3813_TRIM_PASSIVITY_CHECK",
    "MANUAL_CABIN_INPUTS_CHECK",
    "CR3813_MODAL_DENSITY_VS_COUNT",
    "CODE_BROADBAND_BAND_VS_CLOSED_FORM",
    "CR3813_EQ17_18_NR_BAND_VS_HAND",
    "CR3813_EQ20_MASS_LAW_VS_HAND",
    "CODE_SIL_VS_HAND",
    "CR3813_EQ8_POINT_FORM_CHECK",
    "CODE_AIRCRAFT_DBA_BAND_SUM_CHECK",
    "CR172428_APPD_DECK_TRIM_VS_PAIN",
    "NACA996_F1A_CHORDWISE_VS_COMPACT",
    "CR3813_CABIN_MODES_GRID_CONVERGENCE",
    "CR3813_TABLED1_TRANSCRIPTION",
    "RP1218_BPM_VS_NASA_CODE",
    "CR172490_PANEL_D_SHAPE_VS_DESIGN",
])

"""
Diagnostic runs (author 2026-10-29: "these diagnostics shouldnt be included in a validation map"): a re-run of another
case with one program form or input set changed to test a documented cause of that case's miss. The case they re-run
carries the verdict; the diagnostic answers whether the cause holds, so it carries no verdict and stays off the map.
Its recorded outcome is kept in `inputs_echo.original_verdict`, like an information case. The rule is by kind, applied
to every such re-run whatever its outcome.
"""
const DIAGNOSTIC_CASES = Dict(
    # Phase 96 (2026-10-30): the band-centre η_n rule read from App. B (post-hoc on those values)
    "CR172428_APPB_CABIN_ETA_BAND_RULE_VS_PAIN" => "sets the default η_n rule against the App. B values it was read from: calibrated (Phase 96a)",
    "CR172428_APPB_LEVELS_SHIPPED_FORM_VS_PAIN" => "re-runs CR172428_APPB_LEVELS_PRINTED_FORM_VS_PAIN with the code as it ships: calibrated, its default form was inferred from these points (Phase 96d)",
    # Phase 100 (2026-10-30): NASA's per-band PF-105 table against the App. B admittances (selects the insulation input)
    "CR172428_APPD_DECK_TRIM_VS_PAIN" => "sets NASA's App. D PF-105 deck table against App. B's trim admittances; selects the input (Phase 100a)",
    # Phase 102 (2026-10-30): flight run 10, H2–H4; no criterion was fixed for it (CR172428_MERLIN_STRUCT_MODES_VS_PAIN was not met then; met since
    # Phase 142, 2026-11-11, on the settled reference file). It stays the diagnostic of the trim-per-band question; the
    # reproduction of run 10 with a verdict is CR172428_MERLIN_FLIGHT10_LEVELS_VS_PAIN (Phase 155, 2026-11-15)
    "CR172428_MERLIN_FLIGHT10_H2_TO_H4_VS_PAIN" => "sets the code as it ships and the trim per band against PAIN's printed run 10 levels (Phase 102)",
    # Phase 135f / 136a (2026-11-10; the author's sorting of 2026-11-09): runs a program form or option that is not the
    # shipped default, or repeats another case's measurement. By kind, whatever the outcome.
    "CR172428_APPB_LEVELS_PRINTED_FORM_VS_PAIN" =>
        "runs CR-3813's printed program form, not the shipped default; CR172428_APPB_LEVELS_SHIPPED_FORM_VS_PAIN runs the shipped form on the " *
        "same printout (calibrated), CR172428_TABLE12_ETAT2_LEVELS_VS_PAIN tests it held out (Phase 136a, 136b)",
    "CR172428_DB_PRINTED_FORM_VS_PAIN" =>
        "runs CR-3813's printed program form, not the shipped default; the shipped form on the same " *
        "tones is CR172428_APPB_LEVELS_SHIPPED_FORM_VS_PAIN; no separate test of the total (ISSUE-034; Phase 136a, 136b)",
    "CR172428_DBA_PRINTED_FORM_VS_PAIN" =>
        "runs CR-3813's printed program form, not the shipped default; the shipped form on the same " *
        "tones is CR172428_APPB_LEVELS_SHIPPED_FORM_VS_PAIN; no separate test of the total (ISSUE-034; Phase 136a, 136b)",
    "CR172428_APPB_CABIN_ETA_VS_PAIN" =>
        "runs CR-3813's printed damping form, not the shipped default; CR172428_APPB_CABIN_ETA_BAND_RULE_VS_PAIN sets the shipped rule against " *
        "the same printout (calibrated), CR172428_P85_CABIN_ETA_ETAT2_BAND_RULE_VS_PAIN tests it held out (Phase 136a, 136b)",
    "CR172428_P85_CABIN_ETA_ETAT2_VS_PAIN" => "η_n with the trim at the mode frequency (the Phase 93 form); CR172428_P85_CABIN_ETA_ETAT2_BAND_RULE_VS_PAIN carries the shipped rule",
    "TP1964_NR_VS_MEAS" => "runs without the Eq. (18)/(19) changeover the tool uses; TP1964_NR_CHANGEOVER_VS_MEAS carries the verdict",
    "CR3813_FIGE21_E22_NR_VS_PAIN_AND_MEAS" => "compared with NASA's program before its corrections, and with measurement above the trim model's stated range",
    "CR3813_FIGE16_TONES_APPB_FIELD_MEAS_DAMPING_VS_MEAS" => "re-runs CR3813_FIGE16_TONES_APPB_FIELD_VS_MEAS with measured damping in place of the tool's damping model",
    "CR3813_FIGE12_BLOCKED_SPL_VS_PAIN" => "runs the R1 blocking, not the shipped R2, against a hand-read curve whose spread (2.91 dB) is near its tolerance",
    "CR172428_DB_VS_MEAS" => "the dB sum of CR172428_LEVELS_VS_MEAS's tones: a row of that case, not a case of its own",
    "CR172428_DBA_VS_MEAS" => "the dB(A) sum of CR172428_LEVELS_VS_MEAS's tones: a row of that case, not a case of its own",
    "PEREIRA_FIG9_HARMONICS_VS_MEAS" => "the same measured values as PEREIRA_FIG8_DIRECTIVITY_VS_MEAS at its three angles (within 0.15 dB): a row of PEREIRA_FIG8_DIRECTIVITY_VS_MEAS",
    "CR3813_FIGE16_TONES_APPB_FIELD_VS_MEAS" => "the measurement and field of CR172428_LEVELS_VS_MEAS's 4000 rpm points with T1's gate: a row of that case",
)

"""
Cases whose comparison runs a form that is not the code as it ships, with no case of the shipped form to carry the
verdict (author 2026-12-23: every verdict comes from the code as it ships). They run unchanged and keep their recorded
outcome in `inputs_echo.original_verdict`; never a pass.
"""
const NOT_SHIPPED_FORM_CASES = Dict(
    "NACA996_FIG10_BLOCKING_FLAT_VS_MEAS" =>
        "judges Eq. (43) R1, which is not the shipped form; the shipped R2 is NASA's fuselage form, not meant for a flat " *
        "wall, and would not meet the criterion (1 of 5 within ±1.5 dB, R1 5 of 5); no measurement checks R2 (2026-12-23)",
)

"""
The method options a case with a verdict may take away from the shipped default, each with its reason (author
2026-12-23: every verdict comes from the code as it ships). "Unit tests: method_options" runs every case with a verdict
under `with_method_log` and fails on any option not listed here, and on an entry no case uses.
"""
const VERDICT_METHOD_EXCEPTIONS = Dict{String,Dict{Pair{Symbol,Any},String}}(
    "CR172428_MERLIN_FLIGHT10_LEVELS_VS_PAIN" => Dict(
        (:floor_sign => -1.0) =>
            "the information rows only (in_verdict = false): the pre-correction floor sign run 10's printout follows; " *
            "the verdict rows run the shipped +1 (2026-12-23)",
    ),
    "TP1964_NR_CHANGEOVER_VS_MEAS" => Dict(
        (:η_r_band_is_prime => true) =>
            "an input, not a form: the bare cylinder's band loss factors are TP-1964's measured total decay " *
            "(η = 2.2/(f T₆₀)), so they are taken as η_r′ with nothing added (`tp1964_hf_inputs`, Phase 45)",
    ),
)

"""
Verdicts whose computation changed after their results were known, to make them run the code as it ships (author
2026-12-23), each with what changed and the result before and after. No criterion or tolerance changed. Listed on the
status page (`validation_scoreboard_markdown`) and in each case's record.
"""
const VERDICT_FORM_CHANGES = [
    (
        id = "CR172428_MERLIN_FLIGHT10_LEVELS_VS_PAIN",
        date = "2026-12-23",
        what = "the verdict rows run the shipped Eq. (52) floor sign +1; until then they ran −1, the sign run 10's " *
               "printout follows (this project's inference, Phase 108), which are kept as information rows",
        before = "met, 15/15 rows (5/5 in each form)",
        after = "met, 12/15 rows (4/5 in each form; H5 outside, largest gap 4.71 dB)",
    ),
    (
        id = "CR172428_APPB_WALL_ETA_PAIRS_VS_PAIN",
        date = "2026-12-23",
        what = "η_r″ is taken from the shipped tone sum (N per cabin mode, `tone_acoustic_N`); until then the case " *
               "computed it in a function of its own with N at the tone (`acoustic_N`)",
        before = "met, 16/19 pairs",
        after = "met, 19/19 pairs",
    ),
]

"""True for an information case whose reason is the Phase 118a input-completeness rule (an unprinted input)."""
input_incomplete(id::AbstractString) = startswith(get(INFORMATION_ONLY_CASES, id, ""), "inputs incomplete")

"""True for a case whose result was reached after a change located with its own compared data (the author's independence
rule of 2026-11-09, ISSUE-021): its `INFORMATION_ONLY_CASES` reason starts with "fixed using its own data:" or "calibrated:" (labels of 2026-12-01, ISSUE-051)."""
independence_rule(id::AbstractString) = (
    r = get(INFORMATION_ONLY_CASES, id, "");
    startswith(r, "fixed using its own data:") || startswith(r, "calibrated:")
)

"""True for a case that carries no verdict by rule: an information case or a diagnostic run."""
no_verdict_by_rule(id::AbstractString) =
    haskey(INFORMATION_ONLY_CASES, id) || haskey(DIAGNOSTIC_CASES, id) || haskey(NOT_SHIPPED_FORM_CASES, id)

"""Verdict of the check itself: an information or diagnostic case's recorded outcome (`original_verdict`), else its verdict."""
underlying_verdict(r::ValidationCaseResult) = get(r.inputs_echo, :original_verdict, r.verdict)

"""Turn a verdict-bearing result of an `INFORMATION_ONLY_CASES` or `DIAGNOSTIC_CASES` case into a result with no verdict."""
function _as_information_case(r::ValidationCaseResult)
    info = get(INFORMATION_ONLY_CASES, r.id, nothing)
    diag = get(DIAGNOSTIC_CASES, r.id, nothing)
    form = get(NOT_SHIPPED_FORM_CASES, r.id, nothing)
    (info === nothing && diag === nothing && form === nothing || r.verdict === :no_verdict) && return r
    rule =
        input_incomplete(r.id) ? "the 2026-11-02 input rule" :
        independence_rule(r.id) ? "the 2026-11-09 independence rule" : "the 2026-10-29 rule"
    head =
        info !== nothing ? "information: not a validation case under $rule ($info)" :
        form !== nothing ? "no verdict: not the code as it ships (the 2026-12-23 rule: $form)" :
        "diagnostic: $diag; the case it re-runs carries the verdict"
    reason = "$head; recorded outcome unchanged, not a pass: $(replace(String(r.verdict), "_" => " ")), $(r.reason)"
    return ValidationCaseResult(
        r.id,
        r.date,
        merge(r.inputs_echo, (; original_verdict = r.verdict)),
        r.table,
        r.series,
        :no_verdict,
        reason,
        r.label,
        r.report_path,
    )
end

"""
    run_validation_case(id) -> ValidationCaseResult

Run the registered case. Inputs are fixed; missing reference files yield `:no_verdict`; an
`INFORMATION_ONLY_CASES` or `DIAGNOSTIC_CASES` case returns no verdict (Phases 82, 86).
Greyed cases (`unavailable_reason` non-empty) still return their stub result if Run is forced.
"""
function run_validation_case(id::AbstractString)
    haskey(VALIDATION_CASES, id) || error("unknown validation case id: $id")
    case = VALIDATION_CASES[id]
    if !isempty(case.unavailable_reason)
        return case.run()
    end
    miss = _missing_refs(case.reference_files)
    if !isempty(miss)
        return ValidationCaseResult(
            case.id,
            _today_iso(),
            (; missing = miss),
            ValidationTableRow[],
            PlotSeries[],
            :no_verdict,
            "missing reference: " * join(miss, ", "),
            case.label,
            "",
        )
    end
    return _as_information_case(case.run())
end

"""Format a case result as plain text for the GUI results pane."""
function format_validation_result(r::ValidationCaseResult)
    io = IOBuffer()
    println(io, "id: ", r.id)
    println(io, "date: ", r.date)
    println(io, "label: ", r.label)
    println(io, "verdict: ", r.verdict)
    println(io, "reason: ", r.reason)
    println(io, "report: ", r.report_path)
    println(io, "inputs: ", r.inputs_echo)
    println(io)
    # Phase 145f (2026-11-10): a case may name its reference and computed columns (with the unit) in its inputs echo
    refname = haskey(r.inputs_echo, :reference_name) ? r.inputs_echo.reference_name : "reference"
    compname = haskey(r.inputs_echo, :computed_name) ? r.inputs_echo.computed_name : "computed"
    println(io, "quantity\tx\t", refname, "\t", compname, "\tresidual\tok")
    for row in r.table
        println(
            io,
            row.quantity,
            '\t',
            row.x,
            '\t',
            row.reference,
            '\t',
            row.computed,
            '\t',
            row.residual,
            '\t',
            row.within_tolerance,
        )
    end
    return String(take!(io))
end
