# Testsets of test/runtests.jl, by subject (GitHub #10, 2026-12-26: moved here unchanged, in their order;
# the titles are the filters' names). Run through test/runtests.jl, which defines `_run_if` and the fixtures.

_run_if("Validation map errors (V-UNIT)") do
    # Synthetic table covering each error_mode (display only; no criterion change).
    rows_abs = [
        ValidationTableRow("a", 1.0, 10.0, 12.0, 2.0, true),
        ValidationTableRow("b", 2.0, 10.0, 15.0, 5.0, false),
        ValidationTableRow("c", 3.0, 10.0, 11.0, 1.0, true),
    ]
    r_abs = ValidationCaseResult("SYN_ABS", "2026-10-22", (;), rows_abs, PlotSeries[], :met, "ok", "", "")
    s_abs = case_error_summary(r_abs, PlotSpec(; error_mode = :absolute, error_tol = 3.0, error_ylabel = "error (dB)"))
    @test s_abs.n_rows == 3
    @test s_abs.n_within == 2
    @test s_abs.max_abs ≈ 5.0
    @test s_abs.median_abs ≈ 2.0
    @test s_abs.unit == "dB"
    @test occursin("2/3 in tol", s_abs.text)
    @test occursin("max |err| 5", s_abs.text)
    @test occursin("med 2", s_abs.text)
    @test occursin("dB", s_abs.text)
    @test s_abs.chip_text == "2/3 · 5.0 dB max"

    s_abs_unit = case_error_summary(r_abs, PlotSpec(; error_mode = :absolute, error_tol = 3.0))
    @test s_abs_unit.unit == ""   # Phase 145b: no "abs" pseudo-unit
    # T1-style: unit from last (...) of ylabel when error_ylabel has none / is empty.
    s_t1_unit = case_error_summary(r_abs, PlotSpec(; error_mode = :absolute, error_tol = 3.0, ylabel = "SPL (dB)"))
    @test s_t1_unit.unit == "dB"
    @test !occursin("SPL", s_t1_unit.unit)
    # Whole error_ylabel without (...): do not paste; fall back to ylabel (...).
    s_whole = case_error_summary(
        r_abs,
        PlotSpec(;
            error_mode = :absolute,
            error_tol = 3.0,
            error_ylabel = "computed − Manual Fig. 3",
            ylabel = "azimuth α (deg)",
        ),
    )
    @test s_whole.unit == "deg"
    @test s_whole.unit != "computed − Manual Fig. 3"

    # NaN reference still counts in n_rows; max/median use finite _row_error only.
    rows_nan =
        [ValidationTableRow("a", 1.0, 10.0, 12.0, 2.0, true), ValidationTableRow("b", 2.0, NaN, 15.0, NaN, false)]
    r_nan = ValidationCaseResult("SYN_NAN", "2026-10-22", (;), rows_nan, PlotSeries[], :met, "ok", "", "")
    s_nan = case_error_summary(r_nan, PlotSpec(; error_mode = :absolute, error_tol = 3.0, error_ylabel = "error (dB)"))
    @test s_nan.n_rows == 2
    @test s_nan.n_within == 1
    @test s_nan.max_abs ≈ 2.0
    @test s_nan.median_abs ≈ 2.0

    rows_rel = [
        ValidationTableRow("a", 1.0, 100.0, 110.0, 10.0, true),   # +10%
        ValidationTableRow("b", 2.0, 100.0, 80.0, -20.0, false),  # -20%
    ]
    r_rel = ValidationCaseResult("SYN_REL", "2026-10-22", (;), rows_rel, PlotSeries[], :not_met, "x", "", "")
    s_rel = case_error_summary(r_rel, PlotSpec(; error_mode = :relative_pct, error_tol = 15.0))
    @test s_rel.n_rows == 2
    @test s_rel.n_within == 1
    @test s_rel.max_abs ≈ 20.0
    @test s_rel.median_abs ≈ 15.0
    @test s_rel.unit == "%"
    @test occursin("%", s_rel.text)

    rows_db = [
        ValidationTableRow("a", 1.0, 1.0, 10.0, NaN, false),  # 20 dB
        ValidationTableRow("b", 2.0, 1.0, 2.0, NaN, true),   # ~6.02 dB
    ]
    r_db = ValidationCaseResult("SYN_DB", "2026-10-22", (;), rows_db, PlotSeries[], :not_met, "x", "", "")
    s_db = case_error_summary(r_db, PlotSpec(; error_mode = :db_ratio, error_tol = 2.0))
    @test s_db.n_rows == 2
    @test s_db.unit == "dB"
    @test s_db.max_abs ≈ 20.0
    @test isapprox(s_db.median_abs, (20.0 + 20 * log10(2.0)) / 2; rtol = 1e-9)

    # :none + :no_verdict → no criterion (even with a non-empty table).
    s_none = case_error_summary(r_abs, PlotSpec(; error_mode = :none))
    # r_abs verdict is :met → coverage-style text, not "no criterion".
    @test s_none.text == "2/3 within criterion · count only"
    @test s_none.n_within == 2
    @test s_none.n_rows == 3
    @test s_none.unit == ""
    @test isnan(s_none.max_abs) && isnan(s_none.median_abs)

    rows_cover = [
        ValidationTableRow("H1", 1.0, 10.0, 10.0, 0.0, true),
        ValidationTableRow("H2", 2.0, 10.0, 10.0, 0.0, false),
        ValidationTableRow("H3", 3.0, 10.0, 10.0, 0.0, false),
    ]
    r_none_nm = ValidationCaseResult(
        "SYN_NONE_NM",
        "2026-10-22",
        (;),
        rows_cover,
        PlotSeries[],
        :not_met,
        "1 of 3 inside band",
        "",
        "",
    )
    s_none_nm = case_error_summary(r_none_nm, PlotSpec(; error_mode = :none))
    @test s_none_nm.text == "1/3 within criterion · count only"
    @test s_none_nm.n_within == 1
    @test s_none_nm.n_rows == 3
    @test s_none_nm.unit == ""
    @test isnan(s_none_nm.max_abs) && isnan(s_none_nm.median_abs)

    r_none_nv = ValidationCaseResult(
        "SYN_NONE_NV",
        "2026-10-22",
        (;),
        rows_cover,
        PlotSeries[],
        :no_verdict,
        "informational",
        "",
        "",
    )
    @test case_error_summary(r_none_nv, PlotSpec(; error_mode = :none)).text == "no criterion"
    # an information case keeps its recorded count, labelled as carrying no verdict (Phase 118a: UNC_COVER)
    r_none_info = ValidationCaseResult(
        "SYN_NONE_INFO",
        "2026-10-22",
        (; original_verdict = :not_met),
        rows_cover,
        PlotSeries[],
        :no_verdict,
        "information",
        "",
        "",
    )
    s_info = case_error_summary(r_none_info, PlotSpec(; error_mode = :none))
    @test s_info.text == "no verdict · 1/3 within criterion · count only" && s_info.n_rows == 3

    r_empty =
        ValidationCaseResult("SYN_EMPTY", "2026-10-22", (;), ValidationTableRow[], PlotSeries[], :met, "x", "", "")
    @test case_error_summary(r_empty, PlotSpec(; error_mode = :absolute, error_tol = 1.0)).text == "no criterion"
    @test case_error_summary(r_empty, PlotSpec(; error_mode = :none)).text == "no criterion"
    # :no_verdict + empty table → no criterion (any error_mode).
    r_nv_empty = ValidationCaseResult(
        "SYN_NV_EMPTY",
        "2026-10-22",
        (;),
        ValidationTableRow[],
        PlotSeries[],
        :no_verdict,
        "x",
        "",
        "",
    )
    @test case_error_summary(r_nv_empty, PlotSpec(; error_mode = :absolute, error_tol = 1.0)).text == "no criterion"

    # :no_verdict + table + non-:none → no verdict · max/med (no k/n in tol).
    r_nv =
        ValidationCaseResult("SYN_NV", "2026-10-22", (;), rows_abs, PlotSeries[], :no_verdict, "informational", "", "")
    s_nv = case_error_summary(r_nv, PlotSpec(; error_mode = :absolute, error_ylabel = "Hz"))
    @test startswith(s_nv.text, "no verdict")
    @test occursin("max |err|", s_nv.text)
    @test occursin("med", s_nv.text)
    @test !occursin("in tol", s_nv.text)
    @test s_nv.n_within == 2
    @test s_nv.n_rows == 3
    @test occursin("no verdict", s_nv.chip_text)
    @test !occursin("in tol", s_nv.chip_text)

    # Snapshot writer/loader round-trip (temp dir); corrupt header → empty; one bad row keeps good.
    mktempdir() do tmp
        path = joinpath(tmp, "case_error_summary.csv")
        write_case_error_summary(path; run_date = "2026-10-22", results = _all_case_results())
        rec = recorded_case_errors(path)
        @test haskey(rec, "NACA996_FIG14_HARMONICS_VS_MEAS")
        @test rec["NACA996_FIG14_HARMONICS_VS_MEAS"].n_within == 22      # ISSUE-047 (2026-11-22, post-hoc): published 16-series sections (Phase 76: 24, Phase 72: 14, before: 20)
        @test rec["NACA996_FIG14_HARMONICS_VS_MEAS"].n_rows == 24
        @test !isempty(rec["NACA996_FIG14_HARMONICS_VS_MEAS"].text)
        @test hasproperty(rec["NACA996_FIG14_HARMONICS_VS_MEAS"], :source_date)
        @test rec["NACA996_FIG14_HARMONICS_VS_MEAS"].run_date == "2026-10-22"
        bad = joinpath(tmp, "bad.csv")
        write(bad, "not,a,valid\n{{{")
        @test isempty(recorded_case_errors(bad))
        @test isempty(recorded_case_errors(joinpath(tmp, "missing.csv")))
        # One malformed data row among good rows → good rows still load.
        mixed = joinpath(tmp, "mixed.csv")
        open(mixed, "w") do io
            println(io, "id,run_date,source_date,verdict,n_within,n_rows,max_abs,median_abs,unit,text")
            println(
                io,
                "GOOD_A,2026-10-22,2026-10-21,met,1,1,0.5,0.5,\"dB\",\"1/1 in tol · max |err| 0.5 dB · med 0.5 dB\"",
            )
            println(io, "BAD,,,not_a_number,,,,,\"\",\"\"")
            println(
                io,
                "GOOD_B,2026-10-22,2026-10-21,not_met,0,2,3.0,1.5,\"dB\",\"0/2 in tol · max |err| 3.0 dB · med 1.5 dB\"",
            )
        end
        mixed_rec = recorded_case_errors(mixed)
        @test haskey(mixed_rec, "GOOD_A")
        @test haskey(mixed_rec, "GOOD_B")
        @test !haskey(mixed_rec, "BAD")
        @test mixed_rec["GOOD_A"].source_date == "2026-10-21"
        # Old column set (no source_date) still loads; source_date falls back to run_date.
        old = joinpath(tmp, "old.csv")
        open(old, "w") do io
            println(io, "id,run_date,verdict,n_within,n_rows,max_abs,median_abs,unit,text")
            println(io, "OLD1,2026-10-20,met,2,2,1.0,1.0,\"dB\",\"2/2 in tol · max |err| 1.0 dB · med 1.0 dB\"")
        end
        old_rec = recorded_case_errors(old)
        @test haskey(old_rec, "OLD1")
        @test old_rec["OLD1"].source_date == "2026-10-20"
        @test old_rec["OLD1"].run_date == "2026-10-20"
    end

    # Running a case must not write the snapshot (or any tracked report file).
    # the snapshot and figures (docs/validation/results) and the reports (docs/history/reports since 2026-12-17)
    rep_dir = [
        abspath(joinpath(TEST_DIR, "..", "..", "docs", "validation", "results")),
        abspath(joinpath(TEST_DIR, "..", "..", "docs", "history", "reports")),
    ]
    function _report_mtimes(dirs)
        d = Dict{String,Float64}()
        for dir in dirs, (root, _, files) in walkdir(dir)
            for f in files
                p = joinpath(root, f)
                d[p] = mtime(p)
            end
        end
        return d
    end
    before = _report_mtimes(rep_dir)
    run_validation_case("CR3813_CABIN_MODES_VS_TABLEC1")
    after = _report_mtimes(rep_dir)
    @test before == after

    fig14 = run_validation_case("NACA996_FIG14_HARMONICS_VS_MEAS")
    s14 = case_error_summary(fig14, VALIDATION_CASES["NACA996_FIG14_HARMONICS_VS_MEAS"].plot_spec)
    @test s14.n_within == 22                     # ISSUE-047 (2026-11-22, post-hoc) recorded rerun (Phase 76: 24, Phase 72: 14, before: 20)
    @test s14.n_rows == 24
    @test count(r -> r.within_tolerance, fig14.table) == 22
    @test length(fig14.table) == 24
    # Phase 141c: the unscaled-load second line (12 measured points) is drawn but leaves the table and the count
    @test fig14.inputs_echo.unscaled_n == 12 && count(s -> occursin("not scaled", s.name), fig14.series) == 3

    # Live no_verdict cases: no k/n in tol in the display text.
    for id in ("CR3813_FIGE15_WALL_LOSS_VS_MEAS", "CR158919_CIRC_PHASE_VS_MEAS")   # GEXT_BOUND, MRP_RITZ, BBN_LEVELS retired in Phase 150e
        r = run_validation_case(id)
        @test r.verdict === :no_verdict
        s = case_error_summary(r, VALIDATION_CASES[id].plot_spec)
        @test !isempty(r.table)
        @test startswith(s.text, "no verdict")
        @test !occursin("in tol", s.text)
    end

    sess = Dict{String,NamedTuple}("NACA996_FIG14_HARMONICS_VS_MEAS" => s14)
    # session text wins over the snapshot (the map chips that also showed it were retired in Phase 147)
    info = JSON3.read(
        case_info_json(
            "NACA996_FIG14_HARMONICS_VS_MEAS";
            session_errors = sess,
            recorded_errors = Dict{String,NamedTuple}(),
        ),
    )
    @test String(info.error) == s14.text
    @test String(info.error_source) == "run"
    @test String(info.error_snapshot) == ""
end

_run_if("Validation case registry (34d)") do
    @test Set(keys(VALIDATION_CASES)) == union(Set(VALIDATION_CASE_ORDER), PAIN.TEST_ONLY_CASES)   # ISSUE-040
    for id in VALIDATION_CASE_ORDER
        @test haskey(VALIDATION_CASES, id)
        c = VALIDATION_CASES[id]
        @test c.plot_spec isa PlotSpec
        @test !isempty(c.id)
        @test !isempty(c.criterion_date)
    end
    # Task C: every registry id has CASE_INFO and appears in exactly one map block, except the cases kept off the map
    # ("Map / block: none / …", Phase 78f 2026-10-28: CR3813_TABLED1_TRANSCRIPTION, MRP_RITZ), which appear in none
    block_hits = Dict{String,Int}()
    for m in VALIDATION_MAPS
        for b in m.blocks
            for id in b.cases
                block_hits[id] = get(block_hits, id, 0) + 1
            end
        end
    end
    for id in VALIDATION_CASE_ORDER
        @test haskey(CASE_INFO, id)
        @test get(block_hits, id, 0) == (CASE_INFO[id].map_id == "none" ? 0 : 1)
    end
    @test sort([id for id in VALIDATION_CASE_ORDER if CASE_INFO[id].map_id == "none"]) == String[]   # CR3813_TABLED1_TRANSCRIPTION, the one off-block case, is test-only since ISSUE-040
    # Task F2 — §2.13 is the single source for CASE_INFO
    ut_ids = String[]
    for m in VALIDATION_MAPS
        for b in m.blocks
            for id in b.cases
                id == "MANUAL_FIG3_GRID_CHECK" && push!(ut_ids, id)   # the unit-test case on a block (was UT_GRID, ISSUE-054)
            end
        end
    end
    for id in Iterators.flatten((VALIDATION_CASE_ORDER, ut_ids))
        @test haskey(CASE_INFO, id)
        info = CASE_INFO[id]
        @test !isempty(info.title)
        @test !isempty(info.verifies)
        @test !isempty(info.why)
        @test !isempty(info.meaning)
        @test !isempty(info.missing)
        @test !isempty(info.recorded)
        @test !isempty(info.explanation)
        @test !isempty(info.source)
    end
    # Phase 147 (2026-11-10): the block layout, membership and map-text tests were retired with the block map; a
    # case's block now only names its figure folder (one block per case, checked above).
    @test !haskey(CASE_INFO, "R996_FIG8")
    # Every case Map / block points at total, except the off-map regression cases (Phase 78f, "none")
    for id in keys(CASE_INFO)
        @test CASE_INFO[id].map_id == "total"
    end
    # Temp-doc edit → case_info_json changes (single source)
    mktempdir() do tmp
        src = PAIN.case_records_path()   # Phase 148b: the records left the guideline
        dst = joinpath(tmp, "CASE_RECORDS.md")
        md = read(src, String)
        md2 = replace(
            md,
            "**Explanation:** Code-on-code (against printed values): ANOPP/PAIN gives propeller pressure in free space;" => "**Explanation:** TEMP_DOC_PROBE_R2 Code-on-code (against printed values): ANOPP/PAIN gives propeller pressure in free space;";
            count = 1,
        )
        @test md2 != md
        write(dst, md2)
        maps2, cases2 = parse_validation_guideline_section(read(dst, String))
        @test occursin("TEMP_DOC_PROBE_R2", cases2["CR172428_P68_BLOCKING_VS_PRINTED"].explanation)
        @test occursin("R2", cases2["CR172428_P68_BLOCKING_VS_PRINTED"].explanation)
        # Restore live CASE_INFO unchanged (parser on temp only)
        @test !occursin("TEMP_DOC_PROBE_R2", CASE_INFO["CR172428_P68_BLOCKING_VS_PRINTED"].explanation)
        @test length(maps2) == length(VALIDATION_MAPS)
    end
    blk = JSON3.read(case_info_json("CR172428_P68_BLOCKING_VS_PRINTED"))
    @test occursin("R2", String(blk.explanation))
    r1 = run_validation_case("CR3813_CABIN_MODES_VS_TABLEC1")
    r2 = run_validation_case("CR3813_CABIN_MODES_VS_TABLEC1")
    @test r1.verdict === :met
    @test length(r1.table) == length(r2.table)
    for (a, b) in zip(r1.table, r2.table)
        @test a.computed ≈ b.computed rtol=1e-9 atol=0
        @test a.reference ≈ b.reference rtol=1e-9 atol=0
    end
    ref_f = only(s for s in r1.series if s.name == "Table C-1 f")
    @test ref_f.kind === :reference_points
    @test ref_f.y == collect(Float64, TABLE_C1_FREQ_HZ)
    ref_g = only(s for s in r1.series if s.name == "Table C-1 Φ_G")
    @test ref_g.y == collect(Float64, TABLE_C1_GENMASS)
    m1 = run_validation_case("CR3813_TABLED1_TRANSCRIPTION")
    m2 = run_validation_case("CR3813_TABLED1_TRANSCRIPTION")
    @test m1.verdict === :no_verdict
    for (a, b) in zip(m1.table, m2.table)
        @test a.computed ≈ b.computed rtol=1e-9 atol=0
        @test a.reference == b.reference
    end
    # REPRO_18b retired as a case (Phase 150e, 2026-11-11); its runner stays and the regression of its levels is kept
    rr = only(c for c in PAIN._make_registry() if c.id == "REPRO_18b").run()
    # regression at L = 1.83 m (I-22, 2026-10-22, post-hoc; earlier 1.803 m: see length_sensitivity.md)
    # Expected from length_sensitivity @ 1.83: 85.90, 78.35, 79.82; re-recorded 2026-10-23 after the
    # Phase 44 code-on-code fix of Eq. (83) (η_r'' with the bare f'): 85.93, 78.32, 79.57; and after the
    # Phase 44f floor-term sign (2026-10-23, post-hoc): 89.03, 81.24, 77.06; and after the Phase 65
    # grid axial correction 2026-10-23 (code vs User Manual p. 9 / App. E p. E-8: z_k = z_p − x₃,
    # z_p = 0.662 m; not a fit): 88.20, 80.43, 78.21; and after the Phase 93 default form (CR-172428 program,
    # taken from CR-172428's printouts, not from E-16; 2026-10-29): 88.94, 79.35, 78.57; and after the Phase 96
    # band-centre η_n rule (2026-10-30, read from App. B, not from E-16): 88.55, 79.36, 78.36; and after Phase 106 (2-D cabin-mode
    # part at CYL2D's 341 m/s, from CR-172428's printed cabin lists, not from E-16; 2026-10-30, post-hoc): 88.55, 79.56, 78.81;
    # and after Q95 (R1 held at F = 1 past γ = 90°, read from CR-3813 p. 31 / CR-172428 p. 68, not from E-16; 2026-11-02,
    # Phase 118d; the case carries no verdict since 118a): 88.63, 79.91, 78.83; and after ISSUE-057 (NASA's deck read one
    # row per band, as PAIN reads cards 22–33, User Manual pp. 31–32; author 2026-12-16; re-recorded 2026-12-17): 88.65, 79.76, 78.90
    @test rr.table[1].computed ≈ 88.65 atol=0.01
    @test rr.table[2].computed ≈ 79.76 atol=0.01
    @test rr.table[3].computed ≈ 78.90 atol=0.01
    png = plot_case(
        r1,
        VALIDATION_CASES["CR3813_CABIN_MODES_VS_TABLEC1"].plot_spec;
        path = joinpath(TEST_OUT, "CR3813_CABIN_MODES_VS_TABLEC1.png"),
    )
    @test isfile(png)
    @test filesize(png) > 0
    # R996_FIG8 removed 2026-10-21 (I-20: M_t=1.0 out of scope)
    @test !haskey(VALIDATION_CASES, "R996_FIG8")
    # Task C new cases — Fig.14 counts after A_rms = A/√2 (I-17 / F4 2026-10-21, post-hoc);
    # Phase 72 (2026-10-28): Fig. 14 microphone placed behind the plane as Report 996 defines it (was 20/24, met)
    fig14 = run_validation_case("NACA996_FIG14_HARMONICS_VS_MEAS")
    @test count(r -> r.within_tolerance, fig14.table) == 22   # ISSUE-047 (2026-11-22, post-hoc): published sections (Phase 76: 24)
    @test length(fig14.table) == 24
    @test fig14.verdict === :met            # Phase 76 (2026-10-28): thickness on; still met after ISSUE-047
    @test PAIN.underlying_verdict(run_validation_case("CR172428_P68_BLOCKING_VS_PRINTED")) === :met   # a unit check since Phase 144d
    f1a_gutin = run_validation_case("CODE_F1A_VS_GUTIN")   # information since Phase 85 (2026-10-29); the check itself still holds
    @test f1a_gutin.verdict === :no_verdict && PAIN.underlying_verdict(f1a_gutin) === :met

    # Task C4 — converted report-pointer cases → CSV replays
    # Allowed transcribed constant tables in src/ (not read from page images):
    allowed_src_constants = (
        "TABLE_C1_FREQ_HZ",
        "TABLE_C1_GENMASS",
        "TABLE_C1_SYMMETRIC",
        "TABLE_C1_C0",
        "TABLE_D1_FULL",
        "BLOCKING_P68_CHECKPOINTS",
    )
    # Live in-process cross-checks with no digitized reference file:
    allowed_live_no_csv = (
        "CODE_F1A_VS_GUTIN",
        "CR158919_PHASE_KINEMATICS_VS_HAND",
        "MANUAL_FIG3_GRID_CHECK",
        "CR3813_EQ43_BLOCKING_GRID_IDENTITY",
        "CODE_FREEFIELD_CONVERSION_IDENTITY",
        "CODE_GRID_EXTENSION_LINE_IDENTITY",
        "CR3813_TABLE8_SCALING_IDENTITY",
        "CR3813_CYL2D_VS_EXACT_CIRCLE",
        "CR3813_CYL2D_BOUNDARY_CHECK",
        "CR3813_JOINT_ACCEPTANCE_VS_QUADRATURE",
        "CR3813_CABIN_MODES_GRID_CONVERGENCE",
        "CR3813_EQ8_POINT_FORM_CHECK",
        "CR3813_MODAL_DENSITY_VS_COUNT",
        "CODE_BROADBAND_BAND_VS_CLOSED_FORM",
        "CODE_SIL_VS_HAND",
        "CR3813_TRIM_VS_CLOSED_FORM",
        "CR3813_EQ17_18_NR_BAND_VS_HAND",
        "CR3813_EQ20_MASS_LAW_VS_HAND",
        "CODE_BEMT_VS_HAND",
        "CODE_F1A_VS_INDEPENDENT_F1A",
        # Phase 62 live checks (hand formulas, bounds, pipeline echo; MRP/CR3813_PE9_TRIM_INPUTS_CHECK read appE_article_inputs.csv)
        "MANUAL_F1A_PEAK_ON_PROP_LINE_CHECK",
        "CODE_SOURCE_PASSTHROUGH_IDENTITY",
        "CR3813_EQ43_GAIN_RANGE_CHECK",
        "CR3813_CABIN_GEOMETRY_VS_HAND",
        "CR3813_TRIM_PASSIVITY_CHECK",
        "MANUAL_CABIN_INPUTS_CHECK",
        "CODE_AIRCRAFT_DBA_BAND_SUM_CHECK",
        # Phase 66 closed-form BEMT / F1A checks
        "CODE_BEMT_MOMENTUM_IDENTITY",
        "CODE_BEMT_TIP_LOSS_VS_HAND",
        "CODE_BEMT_INTEGRALS_CHECK",
        "CODE_BEMT_SIMILARITY_IDENTITY",
        "CODE_F1A_VS_GUTIN_OFF_PLANE",
        "CODE_F1A_VS_GARRICK_WATKINS",
        "CODE_F1A_THICKNESS_VS_COMPACT",
        "CODE_F1A_PROPERTIES_CHECK",
        "NACA996_F1A_CHORDWISE_VS_COMPACT",
    )   # Phase 67 diagnostic (TN1546_SECTION_POLARS_VS_MEAS reads its CSV/JSON references)
    converted = (
        "PEREIRA_THRUST_TORQUE_VS_MEAS",
        "PEREIRA_FIG7_PHASE_SHIFT_VS_MEAS",
        "PEREIRA_FIG8_DIRECTIVITY_VS_MEAS",
        "PEREIRA_FIG9_HARMONICS_VS_MEAS",
        "NACA996_FIG6_RMS_VS_MEAS",
        "NACA996_FIG7_LOADING_TREND_VS_MEAS",
        "CR158919_CIRC_PHASE_VS_MEAS",
    )   # PER_FIG6, BBN_LONG, BBN_LEVELS retired in Phase 150e
    results_by_id = _all_case_results()   # every case, run once per session (shared with "Validation map errors")
    ut = run_validation_case("MANUAL_FIG3_GRID_CHECK")   # test-only since ISSUE-040 (off the case list), still registered
    @test ut.verdict === :no_verdict && PAIN.underlying_verdict(ut) === :met   # information since Phase 85
    for id in converted
        r = results_by_id[id]
        @test !isempty(r.series)
        @test !isempty(r.table)
    end
    bbn = results_by_id["CR158919_CIRC_PHASE_VS_MEAS"]
    # Post-hoc pair convention (I-19, 2026-10-22); pre-registered FAIL was 26/168
    @test bbn.inputs_echo.n_ok == 134
    @test bbn.inputs_echo.n_tot == 168
    @test occursin(
        "CR-158919 §3.4/Table 8, adopted 2026-10-22 after",
        VALIDATION_CASES["CR158919_CIRC_PHASE_VS_MEAS"].label,
    )   # ISSUE-051: no post-hoc label
    # Pereira H1/H2 counts after peak_Pa_to_spl_dB (I-17 / F4 2026-10-21, post-hoc)
    per9 = results_by_id["PEREIRA_FIG9_HARMONICS_VS_MEAS"]
    @test per9.inputs_echo.n1ok == 9 && per9.inputs_echo.n1 == 9   # Phase 74a (2026-10-28): Fig. 9 re-read from the PDF vectors (Phase 72: 0, before: 3)
    @test per9.inputs_echo.n2ok == 6 && per9.inputs_echo.n2 == 9
    @test results_by_id["NACA996_FIG6_RMS_VS_MEAS"].verdict === :no_verdict
    for id in VALIDATION_CASE_ORDER
        @test !isempty(results_by_id[id].series)
    end
    # Task F1 — every case with a table renders a PNG; error-panel legend ≤ 10 entries;
    # CR158919_CIRC_PHASE_VS_MEAS residuals wrapped to ±180°; GEXT_BOUND :no_verdict.
    for id in VALIDATION_CASE_ORDER
        r = results_by_id[id]
        isempty(r.table) && continue
        png = plot_case(r, VALIDATION_CASES[id].plot_spec; path = joinpath(TEST_OUT, "$(id).png"))
        @test isfile(png) && filesize(png) > 0
        groups = unique(
            String[
                isempty(row.group) ? PAIN._error_quantity_group(row.quantity) : row.group for row in r.table if
                isfinite(PAIN._row_error(row, VALIDATION_CASES[id].plot_spec.error_mode)) && isfinite(row.x)
            ],
        )
        # Cap is 8 quantity groups + within/outside → ≤ 10 legend entries.
        @test length(groups) <= 64  # many groups may exist; legend display caps at 8
        n_legend = min(length(groups), 8) + (isempty(groups) ? 0 : 2)
        @test n_legend <= 10
    end
    for row in results_by_id["CR158919_CIRC_PHASE_VS_MEAS"].table
        @test -180 <= row.residual <= 180
    end
    # Data-source guard: non-empty table → existing .csv or allowed src constant; never .png
    for id in VALIDATION_CASE_ORDER
        c = VALIDATION_CASES[id]
        r = results_by_id[id]
        isempty(r.table) && continue
        echo = string(r.inputs_echo)
        refs = join(c.reference_files, " ")
        blob = echo * " " * refs
        @test !occursin(".png", lowercase(blob))
        id in allowed_live_no_csv && continue
        csv_paths = String[p for p in c.reference_files if endswith(lowercase(p), ".csv")]
        json_paths = String[p for p in c.reference_files if endswith(lowercase(p), ".json")]
        for v in values(r.inputs_echo)
            if v isa AbstractString
                s = String(v)
                endswith(lowercase(s), ".csv") && push!(csv_paths, s)
                endswith(lowercase(s), ".json") && push!(json_paths, s)
            end
        end
        has_csv = any(isfile, csv_paths)
        has_json = any(isfile, json_paths)  # polar display cases use XFOIL JSON
        has_const = any(occursin(name, blob) for name in allowed_src_constants)
        @test has_csv || has_json || has_const
    end
end



# Length override plumbing (I-22). Default is 1.83 m; override still scales geometry.
# No length selected from any error.
_run_if("Length override") do
    reset_test_article_length!()
    @test test_article_length() == 1.83
    @test !test_article_length_overridden()

    # Default path: identical to hard-coded 1.83
    fuse0 = FuselageGeometry(test_article_length(), 0.508, 56.6)
    V0 = cabin_volume(fuse0)
    @test V0 == cabin_volume(TEST_CYLINDER)
    p3_0 = phase3_trim()
    @test p3_0.A_curved == phase3_trim(; L = 1.83).A_curved
    sm0 = structural_modes_from_table_d1(; n_keep = 4)
    @test sm0.L == 1.83
    g_appd0 = appd_test_article_geometry()
    @test g_appd0.L == 1.83   # App. D follows test_article_length()
    @test run_pain_pipeline(; source = :synthetic, n_harmonics = 1, use_synthetic = true).inputs.fuse.L == 1.83

    # Override to former caption value 1.803: cabin volume scales with L
    with_test_article_length(1.803) do
        @test test_article_length() == 1.803
        @test test_article_length_overridden()
        fuse1 = FuselageGeometry(test_article_length(), 0.508, 56.6)
        V1 = cabin_volume(fuse1)
        @test V1 / V0 ≈ 1.803 / 1.83 rtol=1e-14
        @test phase3_trim().A_curved / p3_0.A_curved ≈ 1.803 / 1.83 rtol=1e-14
        @test structural_modes_from_table_d1(; n_keep = 4).L == 1.803
        @test appd_test_article_geometry().L == 1.803
        # L_c default follows structure length
        inp = noise_reduction_test_article_inputs(; η_lining = 1.0)
        @test inp.fuse.L == 1.803
        @test inp.L_c == 1.803
    end

    # Restored after with_test_article_length
    @test test_article_length() == 1.83
    @test !test_article_length_overridden()
    @test appd_test_article_geometry().L == 1.83

    # Restored even when the body errors
    @test_throws ErrorException with_test_article_length(1.803) do
        error("probe")
    end
    @test test_article_length() == 1.83
    @test !test_article_length_overridden()
end

_run_if("Git porcelain docs/data parse helper") do
    synthetic = """
 M PAIN_Program/docs/flowchart.md
?? PAIN_Program/docs/untracked.md
R  PAIN_Program/docs/old.md -> PAIN_Program/docs/renamed.md
 M "PAIN_Program/docs/quoted name.md"
 M PAIN_Program/PAIN.jl/src/not_docs.jl
 M PAIN_Program/docs/validation/results/figures/x.png
 M PAIN_Program/data/foo.csv
 M rea-work/docs/old_prefix.md
 M Cabin_Noise/docs/other_project.md
"""
    got = _parse_docs_data_porcelain(synthetic)
    @test got == [
        "PAIN_Program/docs/flowchart.md",
        "PAIN_Program/docs/renamed.md",
        "PAIN_Program/docs/quoted name.md",
        "PAIN_Program/docs/validation/results/figures/x.png",
        "PAIN_Program/data/foo.csv",
    ]
end
