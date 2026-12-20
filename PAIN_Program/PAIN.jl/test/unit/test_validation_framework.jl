# Unit tests: src/validation_cases.jl, src/validation_report.jl and the evaluators in src/PAIN.jl (Phase 64).
@testset "registry helpers" begin
    @test PAIN._error_quantity_group("SPL H2") == "SPL" && PAIN._error_quantity_group("mode 3 f_Hz") == "f_Hz"
    @test PAIN._error_quantity_group("phase pair2 k=4") == "phase" && PAIN._error_quantity_group("H1") == "value"
    r = PAIN.ValidationTableRow("SPL H1", 1, 80, 81, 1, true)
    @test r.group == "SPL" && r.x === 1.0 && PAIN.ValidationTableRow("q", 1, 2, 3, 4, false, "g").group == "g"
    @test endswith(replace(PAIN._data_path("cr3813", "x.csv"), '\\' => '/'), "data/cr3813/x.csv")
    f = joinpath(UNIT_OUT, "unit_present.txt")
    write(f, "x")
    @test PAIN._missing_refs([f, "", joinpath(UNIT_OUT, "absent.txt")]) == [joinpath(UNIT_OUT, "absent.txt")]
    rm(f)
    @test PAIN._verdict_all(true, 3, 3, "ok", "no") == (:met, "ok") &&
          PAIN._verdict_all(false, 1, 3, "ok", "no") == (:not_met, "no")
    @test occursin(r"^\d{4}-\d{2}-\d{2}$", PAIN._today_iso())
    ids = [c.id for c in PAIN.list_validation_cases()]
    @test allunique(ids) && union(Set(ids), PAIN.TEST_ONLY_CASES) == Set(keys(PAIN.VALIDATION_CASES))   # listed, or test-only (ISSUE-040)
    @test isempty(intersect(Set(ids), PAIN.TEST_ONLY_CASES)) &&
          all(id -> !haskey(PAIN.CASE_INFO, id), PAIN.TEST_ONLY_CASES)
    @test all(id -> haskey(PAIN.VALIDATION_CASES, id), PAIN.TEST_ONLY_CASES) && length(PAIN.TEST_ONLY_CASES) == 43
    @test [c.id for c in PAIN._make_registry()] == ["CR3813_CABIN_MODES_VS_TABLEC1", "CR3813_TABLED1_TRANSCRIPTION", "T1", "T2", "REPRO_18b"]
    @test !PAIN.validation_case_runnable("NO_SUCH_CASE") &&
          PAIN.validation_case_runnable("CR3813_CABIN_MODES_VS_TABLEC1")
    @test_throws ErrorException PAIN.run_validation_case("NO_SUCH_CASE")
    u = PAIN._run_unavailable("X", "deferred", "lbl", "rep.md")
    @test u.verdict == :no_verdict && u.reason == "deferred" && isempty(u.table)
    # missing reference file → no verdict (temporary registry entry, removed afterwards)
    c0 = PAIN.VALIDATION_CASES["CR3813_TABLED1_TRANSCRIPTION"]
    tmp = PAIN.ValidationCase(
        "UNIT_MISSING",
        "t",
        "64",
        [joinpath(UNIT_OUT, "absent.csv")],
        c0.figure_ref,
        "none",
        "2026-10-24",
        "unit",
        () -> error("must not run"),
        c0.plot_spec,
        "",
    )
    PAIN.VALIDATION_CASES["UNIT_MISSING"] = tmp
    try
        rm_ = PAIN.run_validation_case("UNIT_MISSING")
        @test rm_.verdict == :no_verdict && startswith(rm_.reason, "missing reference")
    finally
        delete!(PAIN.VALIDATION_CASES, "UNIT_MISSING")
    end
    res = PAIN.run_validation_case("CR3813_TABLED1_TRANSCRIPTION")
    txt = PAIN.format_validation_result(res)
    @test occursin("id: CR3813_TABLED1_TRANSCRIPTION", txt) &&
          occursin("quantity\tx\treference", txt) &&
          count('\n', txt) ≥ length(res.table) + 8
end
@testset "evaluate_T1 / evaluate_T2 / validate_mrp_table_d1 / write_validation_record" begin
    tg = PAIN._read_csv_numeric(joinpath(dirname(PAIN.default_e11_paths().A), "t1_interior_targets.csv"))
    sp = PAIN.InteriorSpectrum(200.0, collect(tg[:measured_mean_SPL_dB]), Dict{Float64,Float64}(), "u")
    @test all(r.result == "PASS" for r in PAIN.evaluate_T1(sp))
    off = PAIN.InteriorSpectrum(200.0, tg[:measured_mean_SPL_dB] .+ 4.01, Dict{Float64,Float64}(), "u")
    for (i, r) in enumerate(PAIN.evaluate_T1(off))                                 # gate A fails just past 4 dB
        gB =
            tg[:measured_low_dB][i] ≤ off.harmonic_SPL_dB[i] ≤ tg[:measured_high_dB][i] &&
            abs(off.harmonic_SPL_dB[i] - tg[:nasa_pain_pred_dB][i]) ≤ 4
        @test r.result == (gB ? "PASS" : "FAIL")
    end
    t2 = PAIN._read_csv_numeric(joinpath(dirname(PAIN.default_e11_paths().A), "t2_third_octave_targets.csv"))
    sp2 = PAIN.InteriorSpectrum(
        200.0,
        [80.0],
        Dict(t2[:fc_Hz][i] => t2[:measured_mean_SPL_dB][i] for i in eachindex(t2[:fc_Hz])),
        "u",
    )
    @test all(r.result == "PASS" for r in PAIN.evaluate_T2(sp2))
    sp3 = PAIN.InteriorSpectrum(
        200.0,
        [80.0],
        Dict(t2[:fc_Hz][i] => t2[:measured_mean_SPL_dB][i] + t2[:tol_dB][i] + 0.01 for i in eachindex(t2[:fc_Hz])),
        "u",
    )
    @test all(r.result == "FAIL" for r in PAIN.evaluate_T2(sp3))
    sm = PAIN.structural_modes_from_table_d1()
    @test all(r.result == "PASS" for r in PAIN.validate_mrp_table_d1(sm))
    shifted = PAIN.StructuralModes(
        [
            PAIN.StructuralMode(
                m.index,
                1.06m.f_Hz,
                m.symmetric,
                m.M_r,
                m.M_axial,
                m.C_shell,
                m.n_shell,
                m.C_floor,
                m.n_floor,
            ) for m in sm.modes
        ],
        sm.L,
        sm.a,
        sm.theta0_deg,
        "",
    )
    @test all(r.result == "FAIL" for r in PAIN.validate_mrp_table_d1(shifted))
    p = joinpath(UNIT_OUT, "unit_record.md")
    PAIN.write_validation_record(p, PAIN.validate_mrp_table_d1(sm)[1:2]; header = "H")
    s = read(p, String)
    rm(p)
    @test startswith(s, "H\n\n# PAIN validation report") && count("result: PASS", s) == 2
end

@testset "information-only cases (Phase 82 meaningfulness rule)" begin
    @test all(id -> haskey(PAIN.VALIDATION_CASES, id), keys(PAIN.INFORMATION_ONLY_CASES))   # no stale or misspelt ids
    row = PAIN.ValidationTableRow("x", 1.0, 1.0, 2.0, 1.0, false)
    mk(id, v) =
        PAIN.ValidationCaseResult(id, "2026-10-29", (; n_ok = 0), [row], PAIN.PlotSeries[], v, "0/1", "V-UNIT", "")
    r = PAIN._as_information_case(mk("MANUAL_FIG3_GRID_CHECK", :not_met))
    @test r.verdict === :no_verdict && r.inputs_echo.original_verdict === :not_met && r.inputs_echo.n_ok == 0
    @test occursin("not a pass: not met, 0/1", r.reason) && r.table == [row]
    @test PAIN._as_information_case(mk("CR172428_LEVELS_VS_MEAS", :not_met)).verdict === :not_met     # a validation case is untouched
    @test PAIN._as_information_case(mk("MANUAL_FIG3_GRID_CHECK", :no_verdict)).reason == "0/1"
    # underlying_verdict: the recorded outcome of an information case, else the verdict
    @test PAIN.underlying_verdict(r) === :not_met &&
          PAIN.underlying_verdict(mk("CR172428_LEVELS_VS_MEAS", :met)) === :met
    # Phase 85: the met cases that keep a verdict compare with measurement (E) or reproduce a PAIN printout (P)
    keep = [
        "NACA996_FIG14_HARMONICS_VS_MEAS",
        "NACA996_FIG12_HARMONICS_VS_MEAS",
        "NACA996_FIG13A_H1_VS_MEAS",
        "PEREIRA_FIG7_PHASE_SHIFT_VS_MEAS",
        "CR3813_CABIN_MODES_VS_TABLEC1",
        "CR172428_MERLIN_STRUCT_MODES_VS_PAIN",
    ]   # CR3813_APPD_SOLVER_VS_TABLED1 left 2026-12-01 (ISSUE-052)
    @test !any(id -> haskey(PAIN.INFORMATION_ONLY_CASES, id), keep)
    @test all(
        id -> haskey(PAIN.INFORMATION_ONLY_CASES, id),
        [
            "MANUAL_FIG3_GRID_CHECK",
            "CR3813_APPE_STRUCT_INPUTS_CHECK",
            "RP1218_BPM_VS_NASA_CODE",
            "CODE_F1A_VS_GUTIN",
            "CODE_SIL_VS_HAND",
        ],
    )
    # Phase 118a: the 14 cases (18 since Phases 121-125) whose compared quantity rests on an input that is not printed or measured carry no verdict,
    # named by the rule; full-input cases on both sides of the map keep theirs
    p118 = [
        "CR158919_CIRC_PHASE_VS_MEAS",   # the T1/T2 family and the propeller broadband cases retired in Phase 150e (2026-11-11)
        "CR178004_C695A_CABIN_DBA_VS_MEAS",
        "CR178004_C695A_CABIN_TONES_VS_MEAS",
        "CR178004_C695A_EXTERIOR_TONES_VS_MEAS",
        "CR178004_C695A_SEAT_TONES_VS_MEAS",   # Phases 121-125 (2026-11-03): assumed 695A blade and cabin section
        "NACA996_P12_PHASE_VS_MEAS",
        "CR3813_FIGE22_HF_NR_VS_PAIN",
        "TP1964_NR_VS_NASA_PRED",
        "TP2444_PROP_NR_VS_MEAS",   # Phase 135f (2026-11-10); _BR, _PF and E22_BR retired in Phase 137a
        "TP1964_NR_CHANGEOVER_VS_NASA_PRED",   # Phase 138b (2026-11-10): NASA's ref. 2 inputs not printed
        "CR3813_FIGE14_CABIN_LOSS_VS_PAIN",
    ]   # ISSUE-037 (2026-11-12): facing side and end-plate backing not printed
    @test all(PAIN.input_incomplete, p118) &&
          !PAIN.input_incomplete("MANUAL_FIG3_GRID_CHECK") &&
          !PAIN.input_incomplete("CR172428_LEVELS_VS_MEAS")
    @test count(PAIN.input_incomplete, keys(PAIN.INFORMATION_ONLY_CASES)) == length(p118)
    @test !any(
        id -> haskey(PAIN.INFORMATION_ONLY_CASES, id),
        [
            "CR172428_LEVELS_VS_MEAS",
            "TP1964_NR_CHANGEOVER_VS_MEAS",
            "CR172428_MERLIN_STRUCT_MODES_VS_PAIN",
            "NACA996_THRUST_TORQUE_VS_MEAS",
            "PEREIRA_FIG8_DIRECTIVITY_VS_MEAS",
        ],
    )   # on the chart (Phase 135f)
    r118 = PAIN._as_information_case(mk("CR158919_CIRC_PHASE_VS_MEAS", :not_met))
    @test r118.verdict === :no_verdict && occursin("the 2026-11-02 input rule (inputs incomplete", r118.reason)
    @test occursin("the 2026-10-29 rule", PAIN._as_information_case(mk("MANUAL_FIG3_GRID_CHECK", :not_met)).reason)
    # 2026-11-12: a result reached after a change located with the case's own data names the independence rule
    @test PAIN.independence_rule("CR172428_APPB_WALL_ETA_VS_PAIN") &&
          !PAIN.independence_rule("MANUAL_FIG3_GRID_CHECK") &&
          !PAIN.input_incomplete("CR172428_APPB_WALL_ETA_VS_PAIN")
    @test occursin(
        "the 2026-11-09 independence rule",
        PAIN._as_information_case(mk("CR172428_APPB_WALL_ETA_VS_PAIN", :met)).reason,
    )
    # ISSUE-052 (2026-12-01): CR3813_APPD_SOLVER_VS_TABLED1's floor form was selected by matching Table D-1, so its 32/32 is no pass;
    # CR172428_MERLIN_STRUCT_MODES_VS_PAIN, run on the same form with a criterion fixed first, keeps its verdict
    @test PAIN.independence_rule("CR3813_APPD_SOLVER_VS_TABLED1") &&
          !PAIN.no_verdict_by_rule("CR172428_MERLIN_STRUCT_MODES_VS_PAIN")
    @test PAIN._as_information_case(mk("CR3813_APPD_SOLVER_VS_TABLED1", :met)).verdict === :no_verdict
    # Phase 86: diagnostic re-runs carry no verdict; the case each re-runs keeps its verdict
    @test all(id -> haskey(PAIN.VALIDATION_CASES, id), keys(PAIN.DIAGNOSTIC_CASES))
    @test isempty(intersect(keys(PAIN.DIAGNOSTIC_CASES), keys(PAIN.INFORMATION_ONLY_CASES)))
    d = PAIN._as_information_case(mk("CR172428_APPB_LEVELS_SHIPPED_FORM_VS_PAIN", :not_met))
    @test d.verdict === :no_verdict && PAIN.underlying_verdict(d) === :not_met && startswith(d.reason, "diagnostic: ")
    @test PAIN.no_verdict_by_rule("CR172428_APPB_CABIN_ETA_BAND_RULE_VS_PAIN") &&
          PAIN.no_verdict_by_rule("MANUAL_FIG3_GRID_CHECK") &&
          !PAIN.no_verdict_by_rule("CR172428_LEVELS_VS_MEAS") &&
          PAIN.no_verdict_by_rule("CR172428_APPB_LEVELS_PRINTED_FORM_VS_PAIN")
    @test PAIN._as_information_case(mk("CR172428_LEVELS_VS_MEAS", :not_met)).verdict === :not_met
    @test startswith(
        PAIN._as_information_case(mk("CR172428_APPB_LEVELS_PRINTED_FORM_VS_PAIN", :not_met)).reason,
        "diagnostic: ",
    )   # old program form (Phase 136a)
    # Phase 150e (2026-11-11): a retired case is registered nowhere, and each names a report that exists
    @test !isempty(PAIN.RETIRED_CASES) && all(
        id ->
            !haskey(PAIN.VALIDATION_CASES, id) &&
            !(id in PAIN.VALIDATION_CASE_ORDER) &&
            !haskey(PAIN.DIAGNOSTIC_CASES, id) &&
            !haskey(PAIN.INFORMATION_ONLY_CASES, id) &&
            !haskey(PAIN.CASE_INFO, id),
        keys(PAIN.RETIRED_CASES),
    )
    @test all(v -> isempty(v[2]) || isfile(joinpath(PAIN._VAL_REPORT_DIR, v[2])), values(PAIN.RETIRED_CASES))
end

# ISSUE-059 (2026-12-20): a case's report link (the window's Open report) named three files that were never written.
# Every report the case runners name, as a literal or through a `_P…_REPORT` constant, must exist.
@testset "every report a case names exists (ISSUE-059)" begin
    src = joinpath(pkgdir(PAIN), "src")
    text = join((read(joinpath(src, f), String) for f in readdir(src) if endswith(f, ".jl")), "\n")
    named = vcat(
        [m.captures[1] for m in eachmatch(r"_VAL_REPORT_DIR,\s*\"([^\"]+)\"", text)],
        [m.captures[1] for m in eachmatch(r"const _P\w*_REPORT\s*=\s*\"([^\"]+)\"", text)],
    )
    @test length(named) > 40                                                 # the scan finds the case runners' reports
    missing = unique(filter(n -> !isfile(joinpath(PAIN._VAL_REPORT_DIR, n)), named))
    @test isempty(missing)
    isempty(missing) || @info "reports named by a case but not in docs/history/reports" missing
    @test isfile(PAIN.case_records_path())                                   # the record the two polar displays point to
end
