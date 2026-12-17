# Unit tests: src/validation_coverage.jl (Phase 134, 2026-11-05). Every documented case has a chain span and a
# reference; no case with a verdict is a verification; the rows, JSON, §0 table and figures follow §2.13.
@testset "chain coverage rows (Phase 134)" begin
    rec = PAIN.recorded_case_errors()
    all_rows = PAIN.coverage_rows(; rec)
    @test length(all_rows) == length(PAIN.CASE_INFO)                         # every §2.13 case carries a chain span
    @test all(r -> 1 <= r.from <= r.to <= length(PAIN.CHAIN_STAGES), all_rows)
    @test all(r -> r.reference in (:measurement, :nasa, :verification), all_rows)
    # Rule (CLAUDE.md): only a comparison with measurement or NASA's printed prediction may carry a verdict.
    vrows = PAIN.coverage_rows(; rec, verdict_only = true)
    @test !isempty(vrows) && all(r -> r.verdict in ("met", "not met"), vrows)
    bad = [r.id for r in vrows if r.reference === :verification]
    isempty(bad) || @info "verdict cases marked verification" bad
    @test isempty(bad)
    @test Set(r.id for r in vrows) == Set(id for id in keys(PAIN.CASE_INFO) if PAIN.has_verdict(id; rec))
    @test all(r -> r.verdict == "no verdict", filter(r -> !PAIN.has_verdict(r.id; rec), all_rows))
    # Spot checks against the §2.13 text: the 695A dB(A) case runs the whole chain, CR172428_LEVELS_VS_MEAS starts at the skin.
    byid = Dict(r.id => r for r in all_rows)
    @test (
        byid["CR178004_C695A_CABIN_DBA_VS_MEAS"].from,
        byid["CR178004_C695A_CABIN_DBA_VS_MEAS"].to,
        byid["CR178004_C695A_CABIN_DBA_VS_MEAS"].reference,
    ) == (1, length(PAIN.CHAIN_STAGES), :measurement)
    @test (
        PAIN.CHAIN_STAGES[byid["CR172428_LEVELS_VS_MEAS"].from],
        PAIN.CHAIN_STAGES[byid["CR172428_LEVELS_VS_MEAS"].to],
    ) == ("Skin field", "Interior tones") && byid["CR172428_LEVELS_VS_MEAS"].reference === :measurement
    @test byid["CR172428_P68_BLOCKING_VS_PRINTED"].reference === :nasa
    # Sorted by first stage, then last stage.
    @test issorted([(r.from, r.to) for r in all_rows])
end
@testset "chain coverage JSON, §0 table and figures (Phase 134)" begin
    rec = PAIN.recorded_case_errors()
    j = PAIN.JSON3.read(PAIN.coverage_json(; rec))
    @test collect(j.stages) == collect(PAIN.CHAIN_STAGES) && length(j.references) == 3
    @test length(j.rows) == length(PAIN.CASE_INFO) && all(r -> 0 <= r.from <= r.to <= 8, j.rows)   # 0-based for QML
    jv = PAIN.JSON3.read(PAIN.coverage_json(; rec, verdict_only = true))
    nv = length(PAIN.coverage_rows(; rec, verdict_only = true))
    @test length(jv.rows) == nv
    md = PAIN.coverage_markdown(; rec)
    @test count(l -> startswith(l, "| ") && occursin(" → ", l), split(md, '\n')) == nv   # the chart table; the cause table follows
    @test occursin("chain_coverage_verdict.png", md)
    pv, pa = PAIN.write_coverage_figures(joinpath(UNIT_OUT, "coverage"); rec)
    png_height(p) = Int(ntoh(reinterpret(UInt32, read(p)[21:24])[1]))   # IHDR height
    @test isfile(pv) && isfile(pa) && png_height(pa) > png_height(pv) > 0   # every case: more rows than the verdict cases
    @test PAIN.JSON3.read(PAIN.case_info_json("NOPE"; recorded_errors = Dict{String,NamedTuple}())).compared_with == ""
end
@testset "every verdict case has a source figure and a title (Phase 146e)" begin
    rec = PAIN.recorded_case_errors()
    vrows = PAIN.coverage_rows(; rec, verdict_only = true)
    nofig = [r.id for r in vrows if isempty(r.figure) || isempty(r.title)]
    isempty(nofig) || @info "verdict cases without a source figure or title" nofig
    @test isempty(nofig)
    @test PAIN._coverage_figure("NOPE") == ""
    @test PAIN._coverage_figure("CR172428_LEVELS_VS_MEAS") == "NASA CR-172428, Table 5 / Table 10, PDF p. 89"
    @test occursin("\"figure\":\"NASA CR-172428, Table 5 / Table 10, PDF p. 89\"", PAIN.coverage_json(; rec))
    # Phase 146c (2026-11-11): every verdict case has its own plain title, with no phase tag such as "(44e)"
    noplain = [r.id for r in vrows if !haskey(PAIN.PLAIN_TITLES, r.id)]
    isempty(noplain) || @info "verdict cases without a plain title" noplain
    @test isempty(noplain)
    @test !any(r -> occursin(r"\(\d+[a-z]?\)", r.title), vrows)
    @test PAIN.case_plain_title("CR172428_LEVELS_VS_MEAS") ==
          PAIN.PLAIN_TITLES["CR172428_LEVELS_VS_MEAS"] !=
          PAIN.CASE_INFO["CR172428_LEVELS_VS_MEAS"].title
    @test PAIN.case_plain_title("CR172428_APPB_LEVELS_SHIPPED_FORM_VS_PAIN") ==
          "CR-172428 reproduction with the code as it ships"
    @test PAIN.case_plain_title("NO_SUCH_CASE") == "NO_SUCH_CASE"
end
@testset "NASA's own printout on the same gate (Phases 136f, 137c)" begin
    # hand count from the data files (2026-11-10): NASA App. B / Table 10 within ±4 dB of measured at 5 of 9 tones;
    # TP-1964 Fig. 8 ref. 2 within ±5 dB of measured in 12 of 18 bands 100–5000 Hz (under 75 %)
    g = PAIN.nasa_printout_on_gate("CR172428_LEVELS_VS_MEAS")
    @test (g.n_ok, g.n, g.met) == (5, 9, false)
    t = PAIN.nasa_printout_on_gate("TP1964_NR_VS_MEAS")
    @test (t.n_ok, t.n, t.met) == (12, 18, false) && PAIN.nasa_printout_on_gate("TP1964_NR_CHANGEOVER_VS_MEAS") == t
    # H1–H3 sums per rpm, NASA − measured (hand sums 2026-11-10): dB −12.7, +1.2, −8.3; dB(A) −7.2, +0.8, −4.8
    for id in ("CR172428_DBA_VS_MEAS", "CR172428_DB_VS_MEAS")
        s = PAIN.nasa_printout_on_gate(id)
        @test (s.n_ok, s.n, s.met) == (1, 3, false)
    end
    @test PAIN.nasa_printout_on_gate("CR3813_APPD_SOLVER_VS_TABLED1") === nothing &&
          !PAIN.method_limit("CR3813_APPD_SOLVER_VS_TABLED1") &&
          PAIN.method_limit("CR172428_LEVELS_VS_MEAS")
    rec = PAIN.recorded_case_errors()
    @test occursin("misses too: method limit", PAIN.why_not_met_markdown(; rec))
    rows = PAIN.coverage_rows(; rec)
    @test only(r for r in rows if r.id == "CR172428_LEVELS_VS_MEAS").method_limit
    @test !any(r -> r.method_limit, filter(r -> r.verdict == "no verdict", rows))     # the mark is for verdict cases only
    # ISSUE-031 (2026-11-12): the mark needs PAIN's own printout or a higher-fidelity method. TP1964_NR_CHANGEOVER_VS_MEAS's NASA curve
    # is an earlier model (CR-159363): shown, no mark. PEREIRA_FIG8_DIRECTIVITY_VS_MEAS: Pereira's CFD against the measured points, hand count
    # from pereira_fig8_directivity.csv: H1 7/7 within ±1.7 dB, H2 5/7 within ±3 dB (−3.9 dB at −20°, −3.1 dB at −10°)
    @test sort([r.id for r in rows if r.method_limit]) == ["CR172428_LEVELS_VS_MEAS", "PEREIRA_FIG8_DIRECTIVITY_VS_MEAS"]   # sorted (new names sort differently, ISSUE-054)
    p = PAIN.published_prediction_on_gate("PEREIRA_FIG8_DIRECTIVITY_VS_MEAS")
    @test (p.n_ok, p.n, p.met) == (12, 14, false) && occursin("CFD", p.source)
    x = PAIN.published_prediction_on_gate("TP1964_NR_CHANGEOVER_VS_MEAS")
    @test (x.n_ok, x.n) == (12, 18) &&
          !PAIN.method_limit("TP1964_NR_CHANGEOVER_VS_MEAS") &&
          occursin("not PAIN", x.source)
    @test PAIN.published_prediction_on_gate("CR3813_APPD_SOLVER_VS_TABLED1") === nothing
    md = PAIN.why_not_met_markdown(; rec)
    @test occursin("12/14, Pereira's CFD (Fig. 8, Numerical) (misses too: method limit)", md) &&
          occursin("(misses; no mark)", md)
end
@testset "families and derived cases (Phase 145d)" begin
    @test all(id -> haskey(PAIN.VALIDATION_CASES, id), keys(PAIN.CASE_FAMILIES))            # no stale or misspelt ids
    for (id, f) in PAIN.CASE_FAMILIES
        isempty(f.derived_from) && continue
        p = PAIN.case_family(f.derived_from)
        @test p.family == f.family && isempty(p.derived_from)       # a parent is in the same family and is not derived
    end
    @test PAIN.case_family("NOPE") == (family = "", derived_from = "")
    rec = PAIN.recorded_case_errors()
    rows = PAIN.coverage_rows(; rec, verdict_only = true)
    all_rows = PAIN.coverage_rows(; rec)
    dba = only(r for r in all_rows if r.id == "CR172428_DBA_VS_MEAS")
    @test dba.derived_from == "CR172428_LEVELS_VS_MEAS" && dba.verdict == "no verdict"        # a sum: no verdict of its own (135f)
    @test all(r -> isempty(r.derived_from), rows)                 # fails if a derived case regains a verdict
    @test occursin(
        "$(length(rows)) cases with a verdict, $(length(rows)) independent comparisons",
        PAIN.coverage_markdown(; rec),
    )
    @test count(r -> r.family == "Report 996 static sound levels", rows) == 3
end
@testset "cause record per not-met case (Phase 145e)" begin
    rec = PAIN.recorded_case_errors()
    notmet = [
        id for (id, r) in rec if
        r.verdict == "not_met" && !PAIN.no_verdict_by_rule(id) && haskey(PAIN.VALIDATION_CASES, id)
    ]
    missing_cause = [id for id in notmet if PAIN.case_cause(id) === nothing]
    isempty(missing_cause) || @info "not-met cases without a cause record" missing_cause
    @test isempty(missing_cause)                                                  # every not-met case on the chart says why
    @test all(c -> c.kind in PAIN.CAUSE_KINDS, values(PAIN.CASE_CAUSES))
    @test all(c -> isfile(joinpath(PAIN._VAL_REPORT_DIR, c.source)), values(PAIN.CASE_CAUSES))   # each cites a report that exists
    md = PAIN.why_not_met_markdown(; rec)
    @test all(id -> occursin("| `$id` |", md), notmet) && !occursin("no cause recorded", md)
    nocause = [
        id for id in sort(collect(keys(PAIN.VALIDATION_CASES))) if
        PAIN.case_cause(id) === nothing && !PAIN.no_verdict_by_rule(id)
    ]
    if isempty(nocause)
        @info "every registered verdict case has a cause record; the missing-record row is not exercised"
    else
        fake = merge(rec, Dict(nocause[1] => rec[first(notmet)]))
        @test occursin("| `$(nocause[1])` |", PAIN.why_not_met_markdown(; rec = fake)) &&
              occursin("no cause recorded", PAIN.why_not_met_markdown(; rec = fake))  # a registered case without a record shows it
    end
    gone = merge(rec, Dict("NO_SUCH_CASE" => rec[first(notmet)]))
    @test !occursin("NO_SUCH_CASE", PAIN.why_not_met_markdown(; rec = gone))      # a row of a retired case is left out (Phase 137a)
end
