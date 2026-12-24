# Unit tests: src/validation_plots.jl (Phase 64). Labels, error roll-up, snapshot CSV, rendering.
_res(id, rows; verdict = :met, series = PAIN.PlotSeries[]) =
    PAIN.ValidationCaseResult(id, "2026-10-24", (;), rows, series, verdict, "r", "lbl", "")

@testset "labels and limits" begin
    s = PAIN.PlotSpec(;
        xlabel = "f (Hz)",
        ylabel = "SPL (dB)",
        xlim = (1.0, 2.0),
        panel_xlabels = ["", "k"],
        panel_ylabels = ["A (Pa)"],
        panel_xlims = Union{Nothing,NTuple{2,Float64}}[nothing, (3.0, 4.0)],
        error_mode = :relative_pct,
    )
    @test PAIN._panel_xlabel(s, 1) == "f (Hz)" &&
          PAIN._panel_xlabel(s, 2) == "k" &&
          PAIN._panel_xlabel(s, 5) == "f (Hz)"
    @test PAIN._panel_ylabel(s, 1) == "A (Pa)" && PAIN._panel_ylabel(s, 2) == "SPL (dB)"
    @test PAIN._panel_xlim(s, 1) == (1.0, 2.0) &&
          PAIN._panel_xlim(s, 2) == (3.0, 4.0) &&
          PAIN._panel_ylim(s, 1) === nothing
    @test PAIN._error_ylabel(s) == "error (%)" &&
          PAIN._error_ylabel(PAIN.PlotSpec(; error_mode = :db_ratio)) == "error (dB)"
    @test PAIN._error_ylabel(PAIN.PlotSpec(; error_ylabel = "Δ (Hz)")) == "Δ (Hz)" &&
          PAIN._error_ylabel(PAIN.PlotSpec()) == "computed − reference"
    @test PAIN._error_xlabel(s) == "f (Hz)" && PAIN._error_xlabel(PAIN.PlotSpec(; error_xlabel = "H")) == "H"
    @test PAIN._mach_from_series_name("XFOIL M = 0.55 Re 1e6") == 0.55 &&
          PAIN._mach_from_series_name("none") === nothing
    @test PAIN._alpha_from_series_name("TN1546 α=-2.5") == -2.5 && PAIN._alpha_from_series_name("alpha = 3.77") == 3.77
    cols = Dict{Float64,Symbol}()
    ord = Float64[]
    c1 = PAIN._color_for_alpha!(cols, ord, 2.0)
    c2 = PAIN._color_for_alpha!(cols, ord, 4.0)
    @test c1 != c2 && PAIN._color_for_alpha!(cols, ord, 2.0) == c1 && ord == [2.0, 4.0]
    @test PAIN._unit_in_parens("SPL (dB) re (20 µPa)") == "20 µPa" &&
          PAIN._unit_in_parens("x ()") === nothing &&
          PAIN._unit_in_parens("") === nothing
    @test PAIN._unit_in_parens("this code − NASA PAIN (dB(A))") == "dB(A)" &&
          PAIN._unit_in_parens("level (dB) (dB(A))") == "dB(A)"   # Phase 124: one nesting level
    @test PAIN._absolute_error_unit(PAIN.PlotSpec(; ylabel = "f (Hz)")) == "Hz" &&
          PAIN._absolute_error_unit(PAIN.PlotSpec()) == ""
    @test PAIN._legend_kw("") == (;) && PAIN._legend_kw("a") == (; label = "a")
    @test PAIN._percentile([1.0, 2.0, 3.0, 4.0], 0.5) ≈ 2.5 &&
          PAIN._percentile([7.0], 0.9) == 7 &&
          isnan(PAIN._percentile(Float64[], 0.5))
    lims, clipped = PAIN._error_ylims([0.1, -0.2, 50.0], 1.0)
    @test lims[2] ≥ 2.0 && lims[1] == -lims[2]
    @test PAIN._error_ylims([NaN], nothing) == (nothing, false)
    @test PAIN._fmt_err_sig(0.012345) == "0.012"
    @test PAIN._fmt_err_sig(42.2) == "42.2" && PAIN._fmt_err_sig(12.43) == "12.4" && PAIN._fmt_err_sig(850.0) == "850.0"   # Phase 145b
    # Phase 145b (2026-11-11): "dimensionless" is not a unit; the rule beside a fractional count comes from the criterion text
    @test PAIN._absolute_error_unit(PAIN.PlotSpec(; error_ylabel = "Δc_l (dimensionless)")) == ""
    @test PAIN._count_rule("±3 dB of NASA's Table 12 prediction at ≥ 7 of 9 points (fixed 2026-10-29)") ==
          "needs ≥ 7 of 9"
    @test PAIN._count_rule("|η_r″/NASA − 1| ≤ 10 % at ≥ 80 % of the printed pairs") == "needs ≥ 80 %"
    @test PAIN._count_rule("≥ 75 % of 32 modes within 5 %") == "needs ≥ 75 %"
    @test PAIN._count_rule("Within ±4 dB of the measured space average at each of the 9 points.") == ""
    @test PAIN._case_count_rule("CR172428_APPB_WALL_ETA_PAIRS_VS_PAIN") == "needs ≥ 80 %" &&
          PAIN._case_count_rule("NO_SUCH_CASE") == ""
end
@testset "error roll-up (case_error_summary)" begin
    rows = [PAIN.ValidationTableRow("a", 1, 100, 101, 1, true), PAIN.ValidationTableRow("b", 2, 100, 97, -3, false)]
    @test PAIN._row_error(rows[2], :absolute) == -3 && PAIN._row_error(rows[2], :relative_pct) ≈ -3
    @test PAIN._row_error(rows[1], :db_ratio) ≈ 20log10(1.01) && isnan(PAIN._row_error(rows[1], :none))
    s = PAIN.case_error_summary(_res("X", rows; verdict = :not_met), PAIN.PlotSpec(; ylabel = "f (Hz)"))
    @test s.n_within == 1 && s.n_rows == 2 && s.max_abs == 3 && s.median_abs == 2 && s.unit == "Hz"
    @test s.text == "1/2 in tol · max |err| 3.0 Hz · med 2.0 Hz" && s.chip_text == "1/2 · 3.0 Hz max"
    @test PAIN.case_error_summary(_res("X", rows; verdict = :no_verdict), PAIN.PlotSpec()).chip_text ==
          "no verdict · 3.0 max"
    @test PAIN.case_error_summary(_res("X", PAIN.ValidationTableRow[]), PAIN.PlotSpec()).text == "no criterion"
    n = PAIN.case_error_summary(_res("X", rows), PAIN.PlotSpec(; error_mode = :none))
    @test n.text == "1/2 within criterion · count only" && n.chip_text == "1/2 within criterion" && isnan(n.max_abs)
    @test PAIN._error_chip_text(; text = "no criterion", n_within = 0, n_rows = 0, max_abs = NaN, unit = "") ==
          "no criterion"
    @test PAIN._error_chip_text(; text = "x", n_within = 2, n_rows = 3, max_abs = NaN, unit = "") == "2/3"
    # a count-only case rebuilt from the snapshot: the chip drops the snapshot's " · count only" (as the live chip has it)
    @test PAIN._error_chip_text(;
        text = "3/4 within criterion (needs ≥ 3 of 4) · count only",
        n_within = 3,
        n_rows = 4,
        max_abs = NaN,
        unit = "",
    ) == "3/4 within criterion (needs ≥ 3 of 4)"
    @test PAIN._is_info_row(PAIN.ValidationTableRow("x (info)", 1, 1, 1, 0, true)) && !PAIN._is_info_row(rows[1])
    # Phase 79a: a failing information row stays out of the count and the error statistics
    info = vcat(
        [PAIN.ValidationTableRow("a", 1, 100, 101, 1, true), PAIN.ValidationTableRow("c", 3, 100, 101, 1, true)],
        [PAIN.ValidationTableRow("f mode 2 NY10 (info, production grid)", 2, 100, 150, 50, false)],
    )
    si = PAIN.case_error_summary(_res("X", info), PAIN.PlotSpec(; ylabel = "f (Hz)"))
    @test si.n_within == 2 && si.n_rows == 2 && si.max_abs == 1
    # Phase 145a: the information row is counted apart, as every row outside the verdict is
    @test PAIN.case_error_summary(_res("X", info), PAIN.PlotSpec(; error_mode = :none)).text ==
          "2/2 within criterion (+ 1 shown, not judged) · count only"
    grp = [PAIN.ValidationTableRow("η f=1", 1, 1, 2, 1, false, "V-EXP η (info)")]                  # info by group; only info rows
    @test PAIN.case_error_summary(_res("X", grp; verdict = :no_verdict), PAIN.PlotSpec()).n_rows == 1
    # Phase 145a: a row shown but not judged (in_verdict = false) leaves the count and the worst error, counted apart
    nj = [
        PAIN.ValidationTableRow("a", 1, 100, 101, 1, true),
        PAIN.ValidationTableRow("fit point", 2, 100, 150, 50, false; in_verdict = false),
    ]
    sj = PAIN.case_error_summary(_res("X", nj; verdict = :met), PAIN.PlotSpec(; ylabel = "f (Hz)"))
    @test sj.n_within == 1 && sj.n_rows == 1 && sj.max_abs == 1 && occursin("(+ 1 shown, not judged)", sj.text)
    sr = PAIN.case_error_summary(
        _res("CR172428_APPB_WALL_ETA_PAIRS_VS_PAIN", rows; verdict = :met),
        PAIN.PlotSpec(; ylabel = "f (Hz)"),
    )   # a registered fractional rule
    @test sr.text == "1/2 in tol (needs ≥ 80 %) · max |err| 3.0 Hz · med 2.0 Hz"
    @test nj[1].in_verdict && !nj[2].in_verdict && PAIN._is_info_row(nj[2])
    @test PAIN.ValidationTableRow("q", 1, 2, 3, 4, false, "g"; in_verdict = false).group == "g"
    # Phase 145f: a case names its reference and computed columns in the printed table
    named = PAIN.ValidationCaseResult(
        "X",
        "2026-11-10",
        (; reference_name = "measured (dB)", computed_name = "this code (dB)"),
        nj,
        PAIN.PlotSeries[],
        :met,
        "",
        "V-EXP",
        "",
    )
    @test occursin("quantity\tx\tmeasured (dB)\tthis code (dB)\tresidual\tok", PAIN.format_validation_result(named))
    @test occursin("quantity\tx\treference\tcomputed", PAIN.format_validation_result(_res("X", nj)))
end
@testset "figure staleness flag (Phase 75b)" begin
    png = joinpath(UNIT_OUT, "stale_probe.png")
    write(png, "x")              # written today
    rec(d) = Dict("X" => (; run_date = d))
    @test PAIN.validation_figure_stale("X"; png, recorded = rec("2099-01-01"))       # result recorded after the figure
    @test !PAIN.validation_figure_stale("X"; png, recorded = rec("2000-01-01"))      # figure newer than the result
    @test !PAIN.validation_figure_stale("X"; png, recorded = Dict{String,NamedTuple}()) &&
          !PAIN.validation_figure_stale("X"; png = joinpath(UNIT_OUT, "none.png"), recorded = rec("2099-01-01"))
end
@testset "snapshot CSV round trip and lookups" begin
    p = joinpath(UNIT_OUT, "unit_case_errors.csv")
    write(
        p,
        "# c\nid,run_date,source_date,verdict,n_within,n_rows,max_abs,median_abs,unit,text\n" *
        "A,2026-10-24,2026-10-23,met,2,2,0.5,0.1,\"dB\",\"2/2 in tol, fine\"\nBAD,1,2\n",
    )
    d = @test_logs (:warn, r"skipped malformed") PAIN._load_recorded_case_errors(p)
    @test collect(keys(d)) == ["A"] && d["A"].text == "2/2 in tol, fine" && d["A"].source_date == "2026-10-23"
    r1 = PAIN.recorded_case_errors(p)
    @test PAIN.recorded_case_errors(p) === r1                                       # cached by path + mtime
    hdr = ["id", "run_date", "verdict", "n_within", "n_rows", "max_abs", "median_abs", "unit", "text"]
    id, row = PAIN._parse_recorded_error_row(
        ["B", "2026-10-24", "met", "1", "1", "", "", "%", "t"],
        Dict(h => i for (i, h) in enumerate(hdr)),
    )
    @test id == "B" && isnan(row.max_abs) && row.source_date == "2026-10-24"
    @test isempty(PAIN._load_recorded_case_errors(joinpath(UNIT_OUT, "absent.csv")))
    rm(p)
    f = PAIN._case_error_json_fields("A"; session = Dict("A" => (; text = "t", chip_text = "c")))
    @test f.error_source == "run" && f.error_chip == "c"
    g = PAIN._case_error_json_fields("A"; recorded = d)
    @test g.error_source == "recorded 2026-10-23" && g.error_snapshot == "snapshot 2026-10-24"
    @test PAIN._case_error_json_fields("Z").error == ""
    @test endswith(
        replace(PAIN.case_error_summary_path(), '\\' => '/'),
        "docs/validation_reports/case_error_summary.csv",
    )
    @test endswith(
        replace(PAIN.validation_figure_path("CR172428_LEVELS_VS_MEAS"), '\\' => '/'),
        "figures/vs_measurement/CR172428_LEVELS_VS_MEAS.png",
    )
    @test endswith(
        replace(PAIN.validation_figure_path("NACA996_FIG14_HARMONICS_VS_MEAS"), '\\' => '/'),
        "figures/F1A_amplitude/NACA996_FIG14_HARMONICS_VS_MEAS.png",
    )
    @test endswith(replace(PAIN.validation_figure_path("NO_SUCH_CASE"), '\\' => '/'), "figures/NO_SUCH_CASE.png")
    froot = PAIN._validation_figures_root()
    @test isabspath(froot) && isdir(froot) && endswith(replace(froot, '\\' => '/'), "docs/validation_reports/figures")
    @test PAIN.validation_figure_dir("NO_SUCH_CASE") == froot                     # unregistered id: the root
    @test PAIN.validation_figure_dir("CR172428_LEVELS_VS_MEAS") == joinpath(froot, "vs_measurement")    # registered id: its block's folder
    @test isdir(PAIN.validation_figure_dir("NACA996_FIG14_HARMONICS_VS_MEAS"))
    # every map block has a figure folder, and no two blocks share one
    block_ids = [b.id for m in PAIN.VALIDATION_MAPS for b in m.blocks]
    @test all(b -> haskey(PAIN.VALIDATION_FIGURE_DIRS, b), block_ids)
    @test length(unique(values(PAIN.VALIDATION_FIGURE_DIRS))) == length(PAIN.VALIDATION_FIGURE_DIRS)
    @test isfile(PAIN.validation_source_figure_path("NACA996_FIG14_HARMONICS_VS_MEAS"))                  # QA overlay fallback
    # writer on a one-case registry order (the real order is restored afterwards)
    saved = copy(PAIN.VALIDATION_CASE_ORDER)
    try
        empty!(PAIN.VALIDATION_CASE_ORDER)
        push!(PAIN.VALIDATION_CASE_ORDER, "CR3813_TABLED1_TRANSCRIPTION")
        q = PAIN.write_case_error_summary(joinpath(UNIT_OUT, "unit_summary.csv"); run_date = "2026-10-24")
        L = readlines(q)
        rm(q)
        @test startswith(L[1], "# generated 2026-10-24") && startswith(L[3], "CR3813_TABLED1_TRANSCRIPTION,2026-10-24,")
    finally
        empty!(PAIN.VALIDATION_CASE_ORDER)
        append!(PAIN.VALIDATION_CASE_ORDER, saved)
    end
end
@testset "CairoMakie loads on the first plot, not at start-up" begin
    # 2026-11-21 (GUI start-up): `using PAIN` and the GUI's start-up state leave CairoMakie unloaded, and a plot entry
    # point then loads it and draws. Fails if `using CairoMakie` returns to the module, if start-up plots, or if the
    # entry point does not run the plotting body in the newest world (UndefVarError on `Figure`). Fresh process.
    png = joinpath(UNIT_OUT, "unit_lazy_cov.png")
    code = """
        using PAIN
        cm = Base.PkgId(Base.UUID("13f3f980-e62b-5c42-98c6-ff1f3baf88f0"), "CairoMakie")
        PAIN.make_gui_observables()
        haskey(Base.loaded_modules, cm) && exit(2)
        PAIN.plot_coverage_chart($(repr(png)))
        haskey(Base.loaded_modules, cm) || exit(3)
        """
    p = run(ignorestatus(`$(Base.julia_cmd()) --startup-file=no --project=$(Base.active_project()) -e $code`))
    @test p.exitcode == 0 && filesize(png) > 0
end
PAIN.load_plotting!()   # the next testset uses CairoMakie's Figure / Axis through PAIN (top level: next statement sees them)
@testset "plot_case and log ticks" begin
    fig = PAIN.Figure()
    ax = PAIN.Axis(fig[1, 1])
    PAIN._apply_log_ticks!(ax, [150.0, 900.0, 4000.0])
    @test ax.xticks[] == ([200.0, 500.0, 1000.0, 2000.0], ["200", "500", "1000", "2000"])   # round ticks inside the span ×/÷ 1.2
    PAIN._apply_log_ticks!(ax, [3.0, 3.5]; dim = :y)
    @test ax.yticks[][2] == ["3.0", "3.5"]                                        # not all integers: decimal labels
    rows = [PAIN.ValidationTableRow("a", 1, 100, 101, 1, true)]
    ser = [
        PAIN.PlotSeries("ref", :reference_points, [1.0, 2.0], [100.0, 99.0]),
        PAIN.PlotSeries("comp", :computed, [1.0, 2.0], [101.0, 98.0]),
    ]
    png = PAIN.plot_case(
        _res("UNIT", rows; series = ser),
        PAIN.PlotSpec(; xlabel = "x", ylabel = "y");
        path = joinpath(UNIT_OUT, "unit_case.png"),
    )
    @test filesize(png) > 0 && isfile(replace(png, ".png" => ".pdf"))
    e = PAIN.plot_case(
        _res("UNIT0", PAIN.ValidationTableRow[]),
        PAIN.PlotSpec();
        path = joinpath(UNIT_OUT, "unit_empty.png"),
    )
    @test filesize(e) > 0                                                           # placeholder image
end

@testset "no-verdict figures carry no criterion band" begin
    @test PAIN._has_criterion(_res("X", PAIN.ValidationTableRow[]; verdict = :met))
    @test PAIN._has_criterion(_res("X", PAIN.ValidationTableRow[]; verdict = :not_met))
    @test !PAIN._has_criterion(_res("X", PAIN.ValidationTableRow[]; verdict = :no_verdict))
end

@testset "error-panel colours: information rows grey (Phase 81)" begin
    ok = PAIN.ValidationTableRow("x", 1.0, 1.0, 1.0, 0.0, true, "g")
    bad = PAIN.ValidationTableRow("x", 1.0, 1.0, 2.0, 1.0, false, "g")
    inf = PAIN.ValidationTableRow("x (info)", 1.0, 1.0, 2.0, 1.0, true, "g")
    @test PAIN._error_point_color(ok, true) == :green && PAIN._error_point_color(bad, true) == :red
    @test PAIN._error_point_color(inf, true) == :gray40 && PAIN._error_point_color(ok, false) == :gray40
end

@testset "validation scoreboard (top of VALIDATION_GUIDELINE.md)" begin
    @test PAIN._scoreboard_block_status(["met", "met", ""]) === :met
    @test PAIN._scoreboard_block_status(["met", "not_met"]) === :partial
    @test PAIN._scoreboard_block_status(["not_met", "no_verdict"]) === :not_met
    @test PAIN._scoreboard_block_status(["no_verdict", ""]) === :none
    # cell helpers: Markdown pipes escaped, Mermaid quotes and pipes replaced, points and verdict text
    @test PAIN._md_cell("a|b") == "a\\|b"
    @test PAIN._mermaid_text("say \"x\" | y") == "say 'x' / y"
    @test PAIN._scoreboard_points(nothing) == "—" && PAIN._scoreboard_points((; n_within = 3, n_rows = 7)) == "3/7"
    @test PAIN._scoreboard_verdict((; verdict = "not_met"), "CR172428_LEVELS_VS_MEAS") == "not met"
    @test PAIN._scoreboard_unrun("NO_SUCH_CASE") == "not in snapshot"
    @test PAIN._scoreboard_verdict(nothing, "NO_SUCH_CASE") == "not in snapshot"
    # a synthetic snapshot: every case of block P_MEAS met except one, which must be listed in the not-met table with its
    # points and an escaped error text; a met case is not (Phase 147: the block map and its colours are retired)
    b = first(b for b in PAIN._map_by_id("total").blocks if b.id == "P_MEAS")   # verdict and information cases both (ISSUE-040)
    row(v, k, n, t) = (;
        run_date = "2000-01-01",
        source_date = "2000-01-01",
        verdict = v,
        n_within = k,
        n_rows = n,
        max_abs = 1.0,
        median_abs = 1.0,
        unit = "%",
        text = t,
        chip_text = t,
    )
    rec = Dict(id => row("met", 3, 3, "3/3") for id in b.cases)
    shown = filter(id -> !PAIN.no_verdict_by_rule(id), b.cases)
    bad = shown[end]
    rec[bad] = row("not_met", 1, 4, "1/4 · max |err| 9 %")
    md = PAIN.validation_scoreboard_markdown(; rec)
    @test occursin("latest run 2000-01-01", md)
    notmet = split(split(md, "### Not met (fewest points within criterion first)")[end], "### Verdicts reached")[1]
    @test occursin("(`$bad`) |", notmet) &&
          occursin("| $(PAIN.case_plain_title(bad)) (`$bad`) |", notmet) &&
          occursin("| 1/4 | 1/4 · max \\|err\\| 9 % |", notmet)
    @test length(shown) > 1 && !occursin("(`$(shown[1])`) |", notmet)
    # Phase 86: only cases with a verdict are on the map; a met information case and an unrun case are listed elsewhere
    info = first(id for id in b.cases if PAIN.no_verdict_by_rule(id))
    @test !occursin("(`$info`) |", md) &&
          !occursin("| `$info` ", md) &&
          !PAIN.on_validation_map(info; rec) &&
          PAIN.on_validation_map(bad; rec)
    @test !occursin("(`CR3813_APPD_SOLVER_VS_TABLED1`) |", md) &&
          !PAIN.on_validation_map("CR3813_APPD_SOLVER_VS_TABLED1"; rec)                # not in this snapshot
    nv = PAIN.no_verdict_cases_markdown(; rec)
    @test occursin("| `$info` ", nv) && occursin("| `CR3813_APPD_SOLVER_VS_TABLED1` ", nv) && !occursin("| `$bad` ", nv)
    @test occursin("## Information and verification under the meaningfulness rule", nv)
    @test occursin("Pkg.test only", nv) || !any(i -> PAIN.CASE_INFO[i].kind === :pkgtest, keys(PAIN.CASE_INFO))
    rec2 = merge(
        rec,
        Dict(
            "CR172428_APPB_LEVELS_SHIPPED_FORM_VS_PAIN" => row("not_met", 4, 9, "4/9"),
            "CR172428_LEVELS_VS_MEAS" => row("not_met", 4, 9, "4/9"),
        ),
    )
    nv2 = PAIN.no_verdict_cases_markdown(; rec = rec2)
    @test occursin("## Diagnostic re-runs", nv2) &&
          occursin("| `CR172428_APPB_LEVELS_SHIPPED_FORM_VS_PAIN` ", nv2) &&
          !occursin("| `CR172428_LEVELS_VS_MEAS` ", nv2)
    @test sort(PAIN._no_verdict_case_ids(; rec = rec2)) ==
          sort([id for id in keys(PAIN.CASE_INFO) if !PAIN.on_validation_map(id; rec = rec2)])
    @test PAIN._no_verdict_kind("CR172428_APPB_CABIN_ETA_BAND_RULE_VS_PAIN", nothing)[1] == "Diagnostic re-runs" &&
          PAIN._no_verdict_kind("NO_SUCH", nothing)[1] == "Not in the snapshot"
    @test PAIN._no_verdict_kind("CR172428_LEVELS_VS_MEAS", row("no_verdict", 0, 0, ""))[1] ==
          "No criterion (displays and records)"
    @test startswith(PAIN._no_verdict_kind("CR158919_CIRC_PHASE_VS_MEAS", nothing)[1], "Inputs not printed or measured")    # Phase 118a
    @test PAIN._no_verdict_kind("MANUAL_FIG3_GRID_CHECK", nothing)[1] ==
          "Information and verification under the meaningfulness rule"
    @test startswith(
        PAIN._no_verdict_kind("CR172428_APPB_WALL_ETA_VS_PAIN", nothing)[1],
        "Fixed using their own data, or calibrated (independence rule, 2026-11-09",
    )
    @test endswith(PAIN.no_verdict_cases_path(), joinpath("docs", "validation", "NO_VERDICT_CASES.md"))
    pn = joinpath(UNIT_OUT, "no_verdict.md")
    PAIN.write_no_verdict_cases(pn; rec)
    sn = read(pn, String)
    rm(pn)
    @test startswith(sn, "# Cases without a verdict") && !occursin(r"[^\r]\n", sn)
    # writing replaces the marked section in place (idempotent) and keeps the rest of the file
    p = joinpath(UNIT_OUT, "guideline_scoreboard.md")
    write(p, "# Title\r\n\r\nbody\r\n")
    PAIN.write_validation_scoreboard(p; rec)
    s1 = read(p, String)
    PAIN.write_validation_scoreboard(p; rec)
    s2 = read(p, String)
    @test s1 == s2 && startswith(s1, "# Title\r\n\r\n<!-- scoreboard:start") && endswith(s1, "---\r\n\r\nbody\r\n")
    @test !occursin(r"[^\r]\n", s1)                                               # CRLF kept
end
