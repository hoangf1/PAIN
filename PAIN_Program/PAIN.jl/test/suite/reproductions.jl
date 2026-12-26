# Testsets of test/runtests.jl, by subject (GitHub #10, 2026-12-26: moved here unchanged, in their order;
# the titles are the filters' names). Run through test/runtests.jl, which defines `_run_if` and the fixtures.

_run_if("CR-3813 reproduction with NASA's pre-correction form (phase 61)") do
    # Criteria fixed 2026-10-23 (plan §8h) before any run. Recorded first-run results (all not met).
    # 61a: floor_sign = +1 is the default and leaves f′ unchanged; −1 flips only the floor integral of Eq. (52)
    inp = PAIN._cr3813_tone_form(PAIN.noise_reduction_test_article_inputs(; η_lining = 1.0))   # q = 0 coupled (Phase 93)
    @test inp.floor_sign == 1.0
    pre = PAIN._with_fields(inp; floor_sign = -1.0)
    fuse = inp.fuse
    a = fuse.a
    θ0 = deg2rad(fuse.theta0_deg)
    Lp = 2a * sin(θ0)
    den = Lp + 2a * (π - θ0)
    n_checked = 0
    for ac in inp.acoustic.modes[2:6], st in inp.structural.modes[1:8], q in (0, 1)
        Is = PAIN.coupling_shell_integral(ac, st, a)
        Ip = PAIN.coupling_floor_integral(ac, st, a, Lp)
        ax = PAIN.axial_coupling(q, st.M_axial; L = fuse.L, L_c = inp.L_c, d = inp.d)
        @test PAIN.coupling_factor(ac, st, inp; q) ≈ ax * (Is + Ip) / den atol = 1e-12
        @test PAIN.coupling_factor(ac, st, pre; q) ≈ ax * (Is - Ip) / den atol = 1e-12
        n_checked += 1
    end
    @test n_checked == 80
    # code-review fixes (2026-10-23): floor_sign checked where it is used
    @test_throws ErrorException PAIN.coupling_factor(
        inp.acoustic.modes[2],
        inp.structural.modes[1],
        PAIN._with_fields(inp; floor_sign = 0.5),
    )
    @test PAIN._p48_af() === PAIN._p48_af()
    @test_throws ErrorException PAIN.PainInputs(
        inp.fuse,
        inp.prop,
        inp.structural,
        inp.acoustic,
        inp.amplitudes,
        inp.phases,
        inp.pts,
        inp.ΔA;
        floor_sign = 0.5,
    )
    # Phase 150e (2026-11-11): REPRO_18b_PRE and E21_PRE retired; report phase61_cr3813_reproduction.md kept
    r3 = run_validation_case("CR3813_FIGE22_HF_NR_VS_PAIN")
    @test r3.verdict === :no_verdict && PAIN.underlying_verdict(r3) === :not_met && r3.inputs_echo.n_ok == 1   # inputs incomplete since Phase 135f
    @test all(r3.inputs_echo.nasa_minus_measured .> 30)              # NASA's own HF prediction misses by > 30 dB
    @test all(abs.(r3.inputs_echo.code .- r3.inputs_echo.nasa) .< 10) # within 10 dB of NASA (8 before the Phase 93 defaults)
    for id in ("CR3813_FIGE22_HF_NR_VS_PAIN",)
        png = plot_case(run_validation_case(id), VALIDATION_CASES[id].plot_spec; path = joinpath(TEST_OUT, "$(id).png"))
        @test isfile(png) && filesize(png) > 0
    end
end

_run_if("NASA's App. B per-mode values, the q = 0 hypothesis, η_n per mode (phases 87–89)") do
    # Criteria fixed 2026-10-29 (plan §8ae, §8af) before any run. Recorded first-run results.
    inp = PAIN._cr3813_tone_form(r172428_inputs(4000))                                               # q = 0 coupled
    ac0 = inp.acoustic.modes[1]
    st = inp.structural.modes[13]
    nq = PAIN._with_fields(inp; q0_coupled = false)
    @test coupling_factor(ac0, st, nq; q = 0) == 0.0 && coupling_factor(ac0, st, inp; q = 0) != 0.0     # q = 0 uncoupled
    @test coupling_factor(ac0, st, nq; q = 1) == coupling_factor(ac0, st, inp; q = 1)                     # q > 0 untouched
    # η_n per mode: one N per mode whatever the tone, equal to Eq. (77) with the band-centre trim conductance
    ac = PAIN._acmode_by_I(inp, 1)
    ωn = 2π * PAIN.cabin_frequency_3d(ac, inp.fuse.a, inp.L_c, 1; c0 = inp.c_int)  # 218 Hz
    ωc = 2π * PAIN.nearest_third_octave(ωn / 2π, PAIN.third_octave_centers())
    V = PAIN.cabin_volume(inp)   # 200 Hz band
    ξ = PAIN.trim_conductance(inp.sidewall, ωc, inp.m_wall; ρ0 = inp.ρ_int, c0 = inp.c_int)
    ξe = PAIN.trim_conductance(inp.endplates, ωc, Inf; ρ0 = inp.ρ_int, c0 = inp.c_int)
    p89 = PAIN._with_fields(inp; η_n_band_omega = false)                                               # the Phase 89 reading
    @test PAIN.acoustic_N_per_mode(p89, ac, 1, ωn; V) ≈ PAIN.acoustic_N(p89, ac, 1, ωn / 2π, ωn; ξ, ξ_e = ξe, V) rtol =
        1e-12
    @test PAIN.acoustic_N_per_mode(p89, ac, 1, ωn; V) != PAIN.acoustic_N(p89, ac, 1, ωn / 2π, ωn; ξ = 0.5ξ, ξ_e = ξe, V)
    pm = PAIN._with_fields(inp; η_n_per_mode = true)
    @test tone_mean_square_pressure(pm, 1, 2π * 200.0) != tone_mean_square_pressure(inp, 1, 2π * 200.0)
    d = r172428_inputs(4000)
    @test d.η_n_per_mode && !d.q0_coupled && d.η_r_trimmed_area                                     # Phase 93 defaults
    # 87a–c (P cases)
    e = run_validation_case("CR172428_APPB_CABIN_EPS_VS_PAIN")
    @test e.verdict === :met && e.inputs_echo.n == 48 && all(r -> abs(r.computed / r.reference - 1) < 1e-4, e.table)
    h = run_validation_case("CR172428_APPB_CABIN_ETA_VS_PAIN")
    @test h.verdict === :no_verdict &&
          PAIN.underlying_verdict(h) === :not_met &&
          h.inputs_echo.n_ok == 13 &&
          h.inputs_echo.n == 46 &&
          h.inputs_echo.skipped == [1, 2]   # 11 with Fig. A-2, 16 with the deck table; 12 after Phase 106 (post-hoc); 13 after ISSUE-057 (deck per band, 2026-12-17)
    @test isnan(PAIN._eta_n_at_mode(inp, inp.acoustic.modes[1], 1))                                 # 93.8 Hz: below Fig. A-2
    hi = [r for r in h.table if r.x ≥ 25]                                                           # modes ≥ 465 Hz
    @test all(r -> abs(r.computed / r.reference - 1) ≤ 0.10, hi)
    p = run_validation_case("CR172428_APPB_WALL_ETA_PAIRS_VS_PAIN")
    # 8 with Fig. A-2, 12 with the deck table (not met); 16 after Phase 106 (post-hoc); 19 since 2026-12-23, when the case
    # took η_r″ from the shipped tone sum (N per mode) in place of its own N at the tone (after the results were known)
    @test p.verdict === :met && p.inputs_echo.n_ok == 19 && p.inputs_echo.n == 19
    # NASA prints one η_r″ for cabin mode 19 × structural mode 6 at 400 and 250 Hz; the shipped N per mode gives one too
    # (until 2026-12-23 the case's N at the tone gave 9.5× apart)
    i4 = findfirst(r -> occursin("4000 rpm H2: cabin mode 19 × structural mode 6", r.quantity), p.table)
    i5 = findfirst(r -> occursin("5000 rpm H1: cabin mode 19 × structural mode 6", r.quantity), p.table)
    @test p.table[i4].reference == p.table[i5].reference && p.table[i5].computed == p.table[i4].computed
    # Phase 150e (2026-11-11): Q0_REPRO_18b, Q0_E18, Q0_E21, R172428_CODE_ETAN retired (refuted, Phases 88-89)
    for id in
        ("CR172428_APPB_CABIN_EPS_VS_PAIN", "CR172428_APPB_CABIN_ETA_VS_PAIN", "CR172428_APPB_WALL_ETA_PAIRS_VS_PAIN")
        png = plot_case(run_validation_case(id), VALIDATION_CASES[id].plot_spec; path = joinpath(TEST_OUT, "$(id).png"))
        @test isfile(png) && filesize(png) > 0
    end
end

_run_if("Eq. (43) blocking against Report 996 Fig. 10 (phase 90)") do
    # Criterion fixed 2026-10-29 (plan §8ag) before digitizing. Recorded first-run results.
    r = run_validation_case("NACA996_FIG10_BLOCKING_FLAT_VS_MEAS")
    # 2026-12-23: no verdict (R1 is not the shipped form; NOT_SHIPPED_FORM_CASES); the recorded R1 outcome is kept
    @test r.verdict === :no_verdict &&
          PAIN.underlying_verdict(r) === :met &&
          r.inputs_echo.n_ok == 5 &&
          r.inputs_echo.n == 5
    @test r.inputs_echo.n_ok_R2 == 1                                          # the shipped R2 would not meet ≥ 4 of 5
    @test all(4.0 .< r.inputs_echo.measured_dB .< 7.5)                       # about the doubling (6.02 dB)
    @test maximum(abs.(r.inputs_echo.R1_dB .- r.inputs_echo.measured_dB)) < 1.5
    @test all(r.inputs_echo.R2_dB .< r.inputs_echo.R1_dB .- 1.9)            # R2 is 0.8 F: about 2 dB under R1
    # Phase 144b: the R2 rows are in the table, shown but not judged; the verdict and its 5/5 are R1's alone
    r2rows = filter(t -> !t.in_verdict, r.table)
    @test length(r2rows) == 5 && count(t -> t.in_verdict, r.table) == 5
    @test isapprox([t.computed for t in r2rows], r.inputs_echo.R2_dB; atol = 0.006)
    @test PAIN.case_error_summary(r, VALIDATION_CASES["NACA996_FIG10_BLOCKING_FLAT_VS_MEAS"].plot_spec).n_rows == 5
    c = run_validation_case("NACA996_FIG10_BLOCKING_CIRC_VS_MEAS")
    @test c.verdict === :no_verdict && c.inputs_echo.R1_dB == r.inputs_echo.R1_dB   # Eq. (43): same γ, same F
    @test all(c.inputs_echo.measured_dB .< r.inputs_echo.measured_dB)              # the curved wall raises less
    for id in ("NACA996_FIG10_BLOCKING_FLAT_VS_MEAS", "NACA996_FIG10_BLOCKING_CIRC_VS_MEAS")
        png = plot_case(run_validation_case(id), VALIDATION_CASES[id].plot_spec; path = joinpath(TEST_OUT, "$(id).png"))
        @test isfile(png) && filesize(png) > 0
    end
end

_run_if("NASA's printed mode-pair contributions (phase 92)") do
    # Plan §8ai; 92b criterion fixed 2026-10-29 before the run. Recorded first-run results.
    inp = r172428_inputs(4000)
    terms = NamedTuple[]
    p2 = tone_mean_square_pressure(inp, 1, 2π * 200.0; terms)
    @test sum(t.p2 for t in terms) ≈ p2 rtol = 1e-12                              # the pair terms are the sum
    @test length(terms) > 100
    @test tone_mean_square_pressure(inp, 1, 2π * 200.0) == p2                     # collecting changes nothing
    # Phase 150e (2026-11-11): APPB_PAIRS, APPB_PAIRS_Q0_ETAN, R172428_CODE_Q0, R172428_CODE_Q0_ETAN retired; report phase92_appb_pairs.md kept
    @test !inp.q0_coupled && inp.η_n_per_mode                                      # Phase 93 defaults
end

_run_if("CR-172428 program form as default; held-out Table 12 (phases 93, 94)") do
    # Plan §8aj, §8ak; Phase 94 criteria fixed 2026-10-29 before any run (commit 8387c80). Recorded first-run results.
    inp = r172428_inputs(4000)
    old = PAIN._cr3813_tone_form(inp)
    @test old.q0_coupled && !old.η_n_per_mode && old.η_r_trimmed_area == inp.η_r_trimmed_area
    pre = PAIN._pre_correction_form(inp)
    @test pre.floor_sign == -1.0 && !pre.η_r_trimmed_area && pre.q0_coupled && !pre.η_n_per_mode
    # every tone path takes the same N: the point field averages to Eq. (8) in the default form too
    ωH = 2π * 200.0
    ac = inp.acoustic.modes[3]
    ωn = 2π * PAIN.cabin_frequency_3d(ac, inp.fuse.a, inp.L_c, 1; c0 = inp.c_int)
    V = PAIN.cabin_volume(inp)
    @test PAIN.tone_acoustic_N(inp, ac, 1, 200.0, ωn; ξ = 0.0, ξ_e = 0.0, V) ==
          PAIN.acoustic_N_per_mode(inp, ac, 1, ωn; V)
    @test PAIN.tone_acoustic_N(old, ac, 1, 200.0, ωn; ξ = 0.1, ξ_e = 0.0, V) ==
          PAIN.acoustic_N(old, ac, 1, 200.0, ωn; ξ = 0.1, ξ_e = 0.0, V)
    @test tone_mean_square_pressure(inp, 1, ωH) != tone_mean_square_pressure(old, 1, ωH)
    # CR172428_APPB_LEVELS_PRINTED_FORM_VS_PAIN keeps CR-3813's tone sum (its recorded 4/9); the default form against it is post-hoc
    c = run_validation_case("CR172428_APPB_LEVELS_PRINTED_FORM_VS_PAIN")
    @test c.verdict === :no_verdict &&
          PAIN.underlying_verdict(c) === :not_met &&
          count(r -> r.within_tolerance, c.table) == 5   # diagnostic since Phase 136a   # 4 before Phase 106 (post-hoc)
    # 94a, 94b (P, held out): met
    t = run_validation_case("CR172428_TABLE12_ETAT2_LEVELS_VS_PAIN")
    @test t.verdict === :met && t.inputs_echo.n_ok == 9 && maximum(abs(r.residual) for r in t.table) < 2.15   # 1.69 before Phase 96, 2.09 after
    e = run_validation_case("CR172428_P85_CABIN_ETA_ETAT2_VS_PAIN")
    @test e.verdict === :no_verdict && PAIN.underlying_verdict(e) === :met && e.inputs_echo.n_ok == 3   # diagnostic since Phase 135f
    @test e.inputs_echo.ours ≈ [0.0889, 0.0786, 0.0835] atol = 1e-4   # ISSUE-057 (deck per band, 2026-12-17); Phase 106: 0.0884, 0.0787, 0.0833; deck table 0.0876, 0.0779, 0.0827; Fig. A-2: 0.0877, 0.0782, 0.0829
    # η_T is an input: the η_T = 2.0 run differs from the Table 6 one
    @test interior_spl(r172428_inputs(4000; η_T = 2.0); bpf_Hz = 200.0, n_harmonics = 1).harmonic_SPL_dB[1] !=
          interior_spl(inp; bpf_Hz = 200.0, n_harmonics = 1).harmonic_SPL_dB[1]
    for id in ("CR172428_TABLE12_ETAT2_LEVELS_VS_PAIN", "CR172428_P85_CABIN_ETA_ETAT2_VS_PAIN")
        png = plot_case(run_validation_case(id), VALIDATION_CASES[id].plot_spec; path = joinpath(TEST_OUT, "$(id).png"))
        @test isfile(png) && filesize(png) > 0
    end
end

_run_if("NASA's band-centre η_n rule (phases 95, 96)") do
    # Plan §8al, §8am; 96b criterion fixed 2026-10-30 before the run. Recorded first-run results.
    @test PAIN.nominal_band_centre(281.3) == 315.0 && PAIN.nominal_band_centre(280.0) == 250.0   # edge 280.6 Hz
    @test PAIN.nominal_band_centre(562.6) == 630.0 && PAIN.nominal_band_centre(199.5) == 200.0
    inp = r172428_inputs(4000)
    V = PAIN.cabin_volume(inp)
    @test inp.η_n_band_omega                                                         # Phase 96 default
    # the rule by hand: Eq. (77) with ω and the conductance both at the nominal centre (238 Hz → 250 Hz)
    ac = PAIN._acmode_by_I(inp, 2)
    ωn = 2π * PAIN.cabin_frequency_3d(ac, inp.fuse.a, inp.L_c, 0; c0 = inp.c_int)
    ωc = 2π * 250.0
    ξ = PAIN.trim_conductance(inp.sidewall, ωc, inp.m_wall; ρ0 = inp.ρ_int, c0 = inp.c_int)
    ξe = PAIN.trim_conductance(inp.endplates, ωc, Inf; ρ0 = inp.ρ_int, c0 = inp.c_int)
    hand = PAIN.acoustic_loss_modal(ac, 0, ωc, ωn; a = inp.fuse.a, L = inp.L_c, V, c0 = inp.c_int, ξ, ξ_e = ξe).N
    @test PAIN.acoustic_N_per_mode(inp, ac, 0, ωn; V) ≈ hand rtol = 1e-12
    @test PAIN.acoustic_N_per_mode(PAIN._with_fields(inp; η_n_band_omega = false), ac, 0, ωn; V) != hand
    a = run_validation_case("CR172428_APPB_CABIN_ETA_BAND_RULE_VS_PAIN")                                       # 96a, post-hoc
    @test a.verdict === :no_verdict &&
          a.inputs_echo.n == 46 &&
          a.inputs_echo.n_10pct == 46 &&
          a.inputs_echo.n_2pct_nasa_admittance == 46   # 42 with Fig. A-2, 45 with the deck table; 46 after Phase 106 (post-hoc)
    b = run_validation_case("CR172428_P85_CABIN_ETA_ETAT2_BAND_RULE_VS_PAIN")                                    # 96b, P, held out
    @test b.verdict === :met && b.inputs_echo.n_ok == 3
    @test b.inputs_echo.ours ≈ [0.0898, 0.0783, 0.0827] atol = 1e-4                 # Phase 106; deck table 0.0887, 0.0776, 0.0822
    d = run_validation_case("CR172428_APPB_LEVELS_SHIPPED_FORM_VS_PAIN")                                  # 96d, post-hoc
    @test d.verdict === :no_verdict && count(r -> r.within_tolerance, d.table) == 9   # 8 before Phase 106
    for id in (
        "CR172428_APPB_CABIN_ETA_BAND_RULE_VS_PAIN",
        "CR172428_P85_CABIN_ETA_ETAT2_BAND_RULE_VS_PAIN",
        "CR172428_APPB_LEVELS_SHIPPED_FORM_VS_PAIN",
    )
        png = plot_case(run_validation_case(id), VALIDATION_CASES[id].plot_spec; path = joinpath(TEST_OUT, "$(id).png"))
        @test isfile(png) && filesize(png) > 0
    end
end

_run_if("NASA's per-band PF-105 table (phase 100)") do
    # Plan §8ap; predictions and decision fixed 2026-10-30 before the run. Recorded first-run results.
    d = PAIN.pf105_deck_table()
    @test length(d.f_Hz) == 21 && first(d.f_Hz) == 50.0 && last(d.f_Hz) == 5000.0
    @test d.alpha_dB_per_m[d.f_Hz .== 200.0] == [10.1] && d.lambda_m[d.f_Hz .== 1600.0] == [0.01]   # as printed (App. D p. 229)
    @test r172428_inputs(4000).sidewall.elements[1].material.name == "PF-105 (App. D deck)"          # Phase 100 default
    @test r172428_inputs(4000; insulation = :fig_a2).sidewall.elements[1].material.name == "PF-105"
    @test_throws ErrorException r172428_inputs(4000; insulation = :foo)
    t = run_validation_case("CR172428_APPD_DECK_TRIM_VS_PAIN")                                     # 100a, diagnostic
    @test t.verdict === :no_verdict
    @test abs(t.inputs_echo.p200) ≤ 10 && abs(t.inputs_echo.p1600) ≤ 15               # both predictions hold
    @test t.inputs_echo.n_deck == 84 && t.inputs_echo.of_deck == 84 && t.inputs_echo.n_fig == 49
    # the deck table reproduces NASA's printed trim factor (App. B p. 187) where Fig. A-2 did not, 200 Hz included
    tr = run_validation_case("CR172428_APPB_TRIM_FACTOR_VS_PAIN")
    @test maximum(abs(r.residual) for r in tr.table if startswith(r.quantity, "trim factor")) < 0.01
    inp_f = r172428_inputs(4000; insulation = :fig_a2)
    @test abs(-10 * log10(PAIN.trim_tau(inp_f.sidewall, 2π * 200.0)) + 17.316) > 0.5
    png = plot_case(
        t,
        VALIDATION_CASES["CR172428_APPD_DECK_TRIM_VS_PAIN"].plot_spec;
        path = joinpath(TEST_OUT, "CR172428_APPD_DECK_TRIM_VS_PAIN.png"),
    )
    @test isfile(png) && filesize(png) > 0
end

_run_if("Merlin IVC modes vs CR-172428 App. C (phase 101)") do
    # Plan §8aq; criterion fixed 2026-10-30 before the run. First run (2026-10-30): not met, 197/221, on the first-pass file.
    # Phase 142 (2026-11-11): one re-run on the settled transcription, criterion unchanged; it carries the verdict (author 2026-11-09).
    d = PAIN.merlin_mrp_deck()
    @test d.a == 0.84 && d.L == 9.27 && d.theta0_deg == 50.0 && d.n_circ == 14 && d.m_floor == 13.66
    r = run_validation_case("CR172428_MERLIN_STRUCT_MODES_VS_PAIN")
    @test r.verdict === :met && r.inputs_echo.n == 221 && r.inputs_echo.n_ok == 200 && r.inputs_echo.n_freq == 220
    r1 = PAIN._run_flight_modes(; file = "appC_merlin_structural_modes.csv")              # the first-pass file, as first run
    @test r1.verdict === :not_met && r1.inputs_echo.n_ok == 197 && r1.inputs_echo.n_freq == 219
    m1 = only(t for t in r.table if startswith(t.quantity, "mode 1 "))                  # 39.60 Hz, 137.89 kg printed
    @test abs(m1.computed / m1.reference - 1) < 0.01
    png = plot_case(
        r,
        VALIDATION_CASES["CR172428_MERLIN_STRUCT_MODES_VS_PAIN"].plot_spec;
        path = joinpath(TEST_OUT, "CR172428_MERLIN_STRUCT_MODES_VS_PAIN.png"),
    )
    @test isfile(png) && filesize(png) > 0
end

_run_if("CR172428_MERLIN_STRUCT_MODES_VS_PAIN settled transcription and mass parts (phases 110, 142)") do
    # Phase 110 read the list a second time; Phase 142 a third time, blind, and settled the one cell that differed (mode 41).
    # FLIGHT_MODES_P2 (the Phase 110 re-run, 199/221 with mode 41 misread) was retired in Phase 142.
    @test !haskey(VALIDATION_CASES, "FLIGHT_MODES_P2")
    c = PAIN._appc_mode_rows("appC_merlin_structural_modes_checked.csv")
    @test length(c.mode) == 221 &&
          c.M[findfirst(==(230), c.mode)] == 4 &&
          c.M_total_kg[findfirst(==(174), c.mode)] == 73.40
    @test c.M_total_kg[findfirst(==(41), c.mode)] == 1802.69
    # mass parts: the shell and plate normal-displacement parts match NASA's, and so does mode 41's total (1802.69 printed)
    g = PAIN.merlin_mrp_deck()
    full = PAIN.appd_modes(
        g;
        n_modes = 60,
        n_axial = 10,
        n_circ = 14,
        n_floor_max = 5,
        n_keep_shell = typemax(Int),
        n_keep_floor = typemax(Int),
    ).modes
    x = only(m for m in full if m.symmetric && m.M_axial == 1 && abs(m.f_Hz - 231.09) < 1)
    pr = PAIN._mode_mass_parts(x, g)
    @test isapprox(pr.shell, 19.749; rtol = 0.01) &&
          isapprox(pr.plate, 4.557; rtol = 0.01) &&
          isapprox(x.M_r, 1802.69; rtol = 0.01)
end

_run_if("Run 10's floor-term sign on the printed H1/H5 pairs (phase 108)") do
    # Plan §8ax; test fixed 2026-10-30 before any H1/H5 pair was computed. Recorded first run: H_pre supported (8 vs 5).
    # Phase 150e (2026-11-11): FLIGHT10_FLOOR_SIGN retired (answered); report phase108_run10_floor_sign.md kept. Its result is
    # the run 10 input checked here.
    # 2026-12-23: the run 10 inputs ship +1 like every other run; −1, the sign run 10's printout follows, is an option
    @test PAIN.r172428_flight10_inputs().floor_sign == 1.0 && PAIN.r172428_inputs(4000).floor_sign == 1.0
    @test PAIN.r172428_flight10_inputs(; floor_sign = -1.0).floor_sign == -1.0
end

_run_if("Cabin-mode frequency: CYL2D's 2-D part at 341 m/s (phase 106)") do
    # Plan §8av; criterion fixed 2026-10-30. Recorded first run: met (47/47; 6/47 in the form before Phase 106).
    ac = PAIN.cyl2d_modes(56.6; NY = 10, c0 = 343.0)
    m = ac.modes[2]
    @test PAIN.cabin_frequency_3d(m, 0.508, 1.829, 0; c0 = 343.0) ≈ 195.87 atol = 0.01            # App. B p. 185, (0, 1)
    @test PAIN.cabin_frequency_3d(m, 0.508, 1.829, 0; c0 = 343.0, c2d = 343.0) ≈ 195.87 * 343 / 341 rtol = 1e-4
    @test PAIN.cabin_frequency_3d(ac.modes[1], 0.508, 1.829, 1; c0 = 343.0) ≈ 343 / (2 * 1.829)       # axial part at card 2's c
    r = run_validation_case("CR172428_CABIN_FREQ_341MPS_VS_PAIN")
    @test r.verdict === :met && r.inputs_echo.n_ok == r.inputs_echo.n == 47 && r.inputs_echo.n_old == 6
    @test r.inputs_echo.m_ok == 80 && r.inputs_echo.m_n == 81
    # Phase 145a (2026-11-11): the seen lists are shown, not judged, so the summary counts the 47 held-out rows only
    @test count(t -> t.in_verdict, r.table) == 47 && count(t -> !t.in_verdict, r.table) == 81
    s = PAIN.case_error_summary(r, VALIDATION_CASES["CR172428_CABIN_FREQ_341MPS_VS_PAIN"].plot_spec)
    @test s.n_within == 47 && s.n_rows == 47 && occursin("(+ 81 shown, not judged)", s.text)
end

_run_if("MRPMOD's 5 shell / 3 floor terms on the solver path (phase 107)") do
    # Plan §8aw (verification; seen in Phase 103): the solver keeps MRPMOD's term budget, and the kept index sets are
    # Table D-1's (what PAIN reads) at all 32 modes.
    d1 = PAIN.structural_modes_from_table_d1(; n_keep = 32)
    so = PAIN.appd_modes(PAIN.appd_nasa_deck(); n_modes = 32)
    @test all(length(m.n_shell) == 5 && length(m.n_floor) == 3 for m in so.modes)
    @test count(i -> Set(d1.modes[i].n_shell) == Set(so.modes[i].n_shell), 1:32) == 32
    @test count(i -> Set(d1.modes[i].n_floor) == Set(so.modes[i].n_floor), 1:32) == 32
    wide = PAIN.appd_modes(PAIN.appd_nasa_deck(); n_modes = 32, n_keep_shell = 8, n_keep_floor = 5)
    @test all(length(m.n_shell) == 8 for m in wide.modes) && [m.M_r for m in wide.modes] == [m.M_r for m in so.modes]
end

_run_if("CYL2D grid rule vs PAIN's printed cabin modes (phase 105)") do
    # Plan §8au; criterion fixed 2026-10-30 before the two held-out lists were transcribed. Recorded first run: not met.
    @test PAIN.cyl2d_modes(56.6).NY == 10 && PAIN._build_grid(deg2rad(50.0), 11).h > 0          # NK = 10 at 56.6° (Phase 140)
    # Phase 140 (2026-11-10): the printed rule of CR-165869 pp. 60–62 gives exactly the earlier 0.4h nodes at 56.6° and 62.6°,
    # and NK = 11, 10, 8 at 50°, 62.6°, 73.7°
    for θ in (56.6, 62.6)
        @test PAIN._build_grid(deg2rad(θ), 10; rule = :printed).incab ==
              PAIN._build_grid(deg2rad(θ), 10; rule = :threshold, node_tol = 0.4).incab
    end
    @test PAIN.cyl2d_printed_NK.((50.0, 56.6, 62.6, 73.7)) == (11, 10, 10, 8)
    @test PAIN._build_grid(deg2rad(50.0), 11; rule = :printed).incab !=
          PAIN._build_grid(deg2rad(50.0), 11; rule = :threshold, node_tol = 0.4).incab   # 0.4h misses one node there
    sd = PAIN._printed_2d_list("appC_smalldia_acoustic_modes.csv")
    nb = PAIN._printed_2d_list("appC_narrowbody_acoustic_modes.csv")
    @test sd.eps00_printed && sd.eps00 == 0.96858 && !nb.eps00_printed && nb.eps00 ≈ 1.9508 / 2
    @test isapprox(sd.Δ, 14.913; atol = 0.001) && isapprox(nb.Δ, 8.1667; atol = 0.001)                # the prints' own axial spacing
    r = run_validation_case("CR172428_CABIN_MODES_3_AIRCRAFT_VS_PAIN")
    # Re-run 2026-11-10 on the shipped (printed) rule, both lists seen before: not met. The narrow body is reproduced on
    # NASA's NK = 8. Re-run 2026-11-12 (ISSUE-033, post-hoc): at 62.6° NASA's NK = 10 grid is solved on the real parts (was
    # NY = 12, 0/53 frequencies, 37/53 types); ε(0,0) and every mode type now equal NASA's, and every frequency is 0.30–0.31 %
    # low, one common factor, so the case stays not met
    @test r.verdict === :not_met
    @test occursin("narrow body (θ₀ 73.7°, NY 8)", r.reason) && occursin("2-D f 61/61", r.reason)
    @test occursin("small diameter (θ₀ 62.6°, NY 10)", r.reason) && occursin("2-D f 51/51", r.reason)  # Merlin (seen) reproduced
    sdr = [t for t in r.table if startswith(t.quantity, "small diameter") && occursin("2-D frequency", t.quantity)]
    @test length(sdr) == 53 && all(t -> 0.0029 < 1 - t.computed / t.reference < 0.0032, sdr)        # the uniform offset
    @test only(t for t in r.table if startswith(t.quantity, "small diameter: ε(0,0)")).within_tolerance
    # Diagnostic (after the verdict): NASA's narrow-body grid is NY = 8 with 0.45h
    cy = PAIN.cyl2d_modes(73.7; NY = 8, c0 = 341.0, node_tol = 0.45)
    @test cy.modes[1].eps_n ≈ nb.eps00 rtol = 2e-4
    @test all(
        abs(cy.modes[findfirst(m -> m.index == q.I, cy.modes)].f_Hz_unit / 1.875 / q.f2d - 1) < 2e-4 for q in nb.pts
    )
end

_run_if("Run 10's field angle as printed (phase 104)") do
    # Plan §8at: the deck's printed field cards (k = 1, ℓ = 1, 2) sit on printed grid lines L = 9 + ℓ, θ from the bottom.
    f = PAIN.r172428_flight10_field()
    θ(L) = only(p.theta_deg for p in f.pts if p.k == 1 && p.ell == L)
    @test θ(10) == 75.0 && θ(19) == 165.0 && θ(1) == -15.0                                     # upper quarter: 75° → 165°
    @test PAIN.r172428_flight10_inputs().prop.phi_p_deg == 75.0
    deck =
        [split(l, ",") for l in eachline(PAIN._r172428_csv("appD_run10_deck_field.csv")) if !startswith(l, "#")][2:end]
    n = 0
    for c in deck
        k, l, H = parse.(Int, c[[1, 2, 6]])        # all 11 printed cards, H1–H5 since Phase 155a
        ph, A = parse(Float64, c[7]), parse(Float64, c[8])
        @test isapprox(rad2deg(f.phases[k, 9+l, H]), ph; atol = 0.1)                           # deck phase = printed phase
        ΔdB = 20log10(f.amps[k, 9+l, H] / A)                                                  # printed blocked / deck free field
        @test 3.8 ≤ ΔdB ≤ 20log10(0.8 * 10^0.3) + 0.05                                          # App. A item 3: ≤ 4.06 dB
        n += 1
    end
    @test n == 11
end

_run_if("Flight run 10, H2–H4, and the trim per band (phase 102)") do
    # Plan §8ar; diagnostic, recorded first-run result (not supported).
    inp = PAIN.r172428_flight10_inputs()
    bnd = PAIN.r172428_flight10_inputs(; trim_band_centre = true)
    @test !inp.trim_band_centre && bnd.trim_band_centre
    @test PAIN._trim_ω(inp, 2π * 209.1) == 2π * 209.1 && PAIN._trim_ω(bnd, 2π * 209.1) == 2π * 200.0
    @test PAIN.sidewall_tau(bnd, 2π * 209.1) == PAIN.sidewall_tau(inp, 2π * 200.0) != PAIN.sidewall_tau(inp, 2π * 209.1)
    f = PAIN.r172428_flight10_field()
    @test f.amps[7, 10, 1] ≈ PAIN.spl_dB_to_peak_Pa(140.3) && f.amps[7, 10, 3] ≈ PAIN.spl_dB_to_peak_Pa(133.3)   # H1, H3 peaks as printed
    @test only(p.theta_deg for p in f.pts if p.k == 1 && p.ell == 10) == 75.0                    # propeller line (Phase 104)
    r = run_validation_case("CR172428_MERLIN_FLIGHT10_H2_TO_H4_VS_PAIN")
    @test r.verdict === :no_verdict && r.inputs_echo.closer == 2   # 0/3 until Phase 108 (pre-correction sign); post-hoc; 3/3 until ISSUE-057 (deck per band, 2026-12-17: H2 94.21 → 94.52 dB)
    # Re-recorded after Phase 104 (θ as printed) and Phase 105 (NASA's printed Merlin grid, NY = 11, 0.45h); post-hoc, seen
    # in Phase 103. Phase 102 recorded 98.30 / 89.76 / 79.19 and 98.68 / 89.77 / 79.17; Phase 104 96.80 / 88.85 / 80.67.
    # After Phases 106 (2-D part at 341 m/s) and 107 (5 shell / 3 floor terms): post-hoc; Phase 105 gave 97.13 / 89.37 / 81.34.
    # After Phase 108 (run 10's pre-correction floor-term sign, post-hoc): Phases 106–107 gave 97.33 / 89.00 / 82.86.
    # After ISSUE-032 (2026-11-12, post-hoc: a card η_r is η_r^struc only, radiation added): Phase 108 gave 94.60 / 87.44 / 83.89
    # After ISSUE-057 (NASA's deck read one row per band, author 2026-12-16; re-recorded 2026-12-17): ISSUE-032 gave 94.21 / 86.29 / 82.64
    @test r.inputs_echo.as_shipped ≈ [94.52, 86.35, 82.61] atol = 0.01
    @test r.inputs_echo.band ≈ [94.60, 86.31, 82.74] atol = 0.01
    png = plot_case(
        r,
        VALIDATION_CASES["CR172428_MERLIN_FLIGHT10_H2_TO_H4_VS_PAIN"].plot_spec;
        path = joinpath(TEST_OUT, "CR172428_MERLIN_FLIGHT10_H2_TO_H4_VS_PAIN.png"),
    )
    @test isfile(png) && filesize(png) > 0
end

_run_if("Merlin flight run 10, H1–H5, both propellers, against PAIN (phase 155)") do
    # Criterion fixed 2026-11-15 (ISSUE-045, commit 5d293ac) before any H1, H5 or upsweep run.
    d = PAIN.r172428_flight10_field()
    u = PAIN.r172428_flight10_field(; sweep = -1)
    @test u.amps[:, 1, :] == d.amps[:, 19, :] &&
          u.phases[:, 1, :] == d.phases[:, 19, :] &&
          u.phases[:, 10, :] == d.phases[:, 10, :]
    @test_throws Exception PAIN.r172428_flight10_field(; sweep = 0)
    @test d.amps[:, 1:9, :] == d.amps[:, 19:-1:11, :]                       # the printed field is mirror-symmetric in amplitude
    r = run_validation_case("CR172428_MERLIN_FLIGHT10_LEVELS_VS_PAIN")
    # 2026-12-23 (author: every verdict comes from the code as it ships): the verdict rows run the shipped floor sign +1,
    # 4/5 in each form (H5 outside); recorded after the results were known
    @test r.verdict === :met && r.inputs_echo.counts == Dict("downsweep" => 4, "upsweep" => 4, "both sides" => 4)
    @test r.inputs_echo.down ≈ [101.47, 97.07, 88.11, 81.26, 67.68] atol = 0.01
    @test r.inputs_echo.up ≈ [101.39, 98.37, 89.31, 80.63, 64.49] atol = 0.01
    @test r.inputs_echo.both ≈ PAIN._dB_sum.(r.inputs_echo.down, r.inputs_echo.up) atol = 0.01
    # the floor sign −1 rows (information; the verdict's form until 2026-12-23, 15/15). First run 2026-11-15: down 97.14,
    # 94.21, 86.29, 82.64, 68.64; up 97.21, 93.08, 87.82, 82.61, 66.96. Re-recorded 2026-12-17 after ISSUE-057
    m1 = r.inputs_echo.floor_sign_minus1
    @test m1.down ≈ [97.16, 94.52, 86.35, 82.61, 68.68] atol = 0.01
    @test m1.up ≈ [97.24, 93.29, 87.88, 82.57, 67.01] atol = 0.01
    @test count(x -> !x.in_verdict, r.table) == 15 && count(x -> x.in_verdict, r.table) == 15
    t23 = sort([x for x in PAIN.r172428_table23() if x.run == 10]; by = x -> x.H)
    # the upsweep follows PAIN's printed change from downsweep (Table 23) in the form run 10's printout follows; a
    # magnitude-only swap would give zero change
    @test all(abs((m1.up[H] - m1.down[H]) - (t23[H].up - t23[H].down)) < 0.5 for H = 1:5)
    @test all(abs(PAIN._dB_sum(x.down, x.up) - x.both) ≤ 0.051 for x in PAIN.r172428_table23())   # Table 23 as transcribed
    png = plot_case(
        r,
        VALIDATION_CASES["CR172428_MERLIN_FLIGHT10_LEVELS_VS_PAIN"].plot_spec;
        path = joinpath(TEST_OUT, "CR172428_MERLIN_FLIGHT10_LEVELS_VS_PAIN.png"),
    )
    @test isfile(png) && filesize(png) > 0
end
