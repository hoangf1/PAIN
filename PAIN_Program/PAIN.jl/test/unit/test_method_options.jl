# method_options.jl: every verdict comes from the code as it ships (author 2026-12-23). A case with a verdict that takes a
# method option away from its shipped default fails here unless VERDICT_METHOD_EXCEPTIONS gives the reason.
#
# The limit: the log sees an option only where the program takes it (the PainInputs options, the blocking variant, the
# CYL2D grid, a PainSettings field, the run path's tone_model / grid_fill / broadband_model / cabin_blocks). A case that
# computes a step in a helper of its own, bypassing the program's function, takes no option and is not seen: the App. B
# pairs case did until 2026-12-23 (its own N at the tone), and TP1964_NR_CHANGEOVER_VS_MEAS does below the changeover
# for a reason in its record (a bare cylinder: `noise_reduction_band_circular`). Such a case is kept right by building
# it from the program's own function, as the pairs case now reads the tone sum's per-pair terms.

@testset "the log notes an option away from its default, and only inside with_method_log" begin
    PAIN._note_method!(:floor_sign, -1.0)                          # outside: nothing is kept
    _, none = PAIN.with_method_log(() -> PAIN.blocking_factor(30.0; variant = PAIN.R2))
    @test isempty(none)
    _, got = PAIN.with_method_log(() -> PAIN.blocking_factor(30.0; variant = PAIN.R1))
    @test got == Set([:blocking => PAIN.R1])
    s = PAIN.PainSettings(; c_omega = 0.3)
    _, set = PAIN.with_method_log(() -> PAIN.with_pain_settings(() -> nothing, s))
    @test (:setting_c_omega => 0.3) in set
    _, grid = PAIN.with_method_log(() -> PAIN.cyl2d_modes(56.6; n_modes = 5, NY = 13))
    @test (:cyl2d_NY => 13) in grid
    inp = PAIN.r172428_inputs(4000)
    _, def = PAIN.with_method_log(() -> PAIN.r172428_flight10_inputs())
    @test !any(p -> first(p) === :floor_sign, def)                  # the Merlin inputs ship +1 since 2026-12-23
    _, old = PAIN.with_method_log(() -> PAIN.r172428_flight10_inputs(; floor_sign = -1.0))
    @test (:floor_sign => -1.0) in old
    @test inp.floor_sign == 1.0
    # a copy with changed fields (`_with_fields`, e.g. `_pre_correction_form`) is noted like the keyword constructor
    _, pre = PAIN.with_method_log(() -> PAIN._pre_correction_form(inp))
    @test (:floor_sign => -1.0) in pre && (:q0_coupled => true) in pre && (:η_n_per_mode => false) in pre
    # the run path's own step past an unsolvable default grid is the shipped search, not an option
    step_r, step = PAIN.with_method_log(() -> PAIN.cyl2d_modes_solvable(110.0; n_modes = 5))   # default NY 4 has no solution
    @test step_r.NY > PAIN._cyl2d_default_NY(110.0, :printed) && !any(p -> first(p) === :cyl2d_NY, step)
    _, own = PAIN.with_method_log(() -> PAIN.cyl2d_modes_solvable(56.6; NY = 13, n_modes = 5))
    @test (:cyl2d_NY => 13) in own
end

@testset "every case with a verdict runs the shipped options, or gives its reason" begin
    rec = PAIN.recorded_case_errors()
    ids = sort([id for id in keys(PAIN.VALIDATION_CASES) if PAIN.has_verdict(id; rec)])
    @test length(ids) >= 18
    used = Set{Tuple{String,Pair{Symbol,Any}}}()
    for id in ids
        _, opts = PAIN.with_method_log(() -> run_validation_case(id))
        allowed = get(PAIN.VERDICT_METHOD_EXCEPTIONS, id, Dict{Pair{Symbol,Any},String}())
        for o in opts
            ok = haskey(allowed, o) && !isempty(strip(allowed[o]))
            ok ||
                @info "a case with a verdict takes a method option away from its default, with no recorded reason" id o
            @test ok
            push!(used, (id, o))
        end
    end
    for (id, d) in PAIN.VERDICT_METHOD_EXCEPTIONS, o in keys(d)   # no stale entry
        @test (id, o) in used
    end
end

@testset "cases that judge a form the code does not ship carry no verdict" begin
    rec = PAIN.recorded_case_errors()
    for id in keys(PAIN.NOT_SHIPPED_FORM_CASES)
        @test haskey(PAIN.VALIDATION_CASES, id)
        @test !PAIN.has_verdict(id; rec)
    end
    r = run_validation_case("NACA996_FIG10_BLOCKING_FLAT_VS_MEAS")
    @test r.verdict === :no_verdict && PAIN.underlying_verdict(r) === :met
    @test r.inputs_echo.n_ok == 5 && r.inputs_echo.n_ok_R2 == 1   # R1 5/5, the shipped R2 1/5 within ±1.5 dB
    @test occursin("not the code as it ships", r.reason)
    kind, _ = PAIN._no_verdict_kind("NACA996_FIG10_BLOCKING_FLAT_VS_MEAS", nothing)
    @test kind == "Not the code as it ships (2026-12-23 rule)"
end
