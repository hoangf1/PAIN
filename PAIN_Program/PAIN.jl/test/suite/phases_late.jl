# Testsets of test/runtests.jl, by subject (GitHub #10, 2026-12-26: moved here unchanged, in their order;
# the titles are the filters' names). Run through test/runtests.jl, which defines `_run_if` and the fixtures.

_run_if("Sharp sound bridges and the App. D mode extension (phases 59, 60)") do
    # Criteria and mapping fixed 2026-10-23 (plan §8g) before any run. Recorded first-run results.
    # 59a pieces by hand: Eq. (5) at normal incidence, Eq. (22), Eqs. (23) and (25), and the Fig. 5 construction
    @test PAIN.sharp_mass_law_TL(10.0, 1000.0; ρc1 = 415.0, ρc2 = 415.0) ≈ 20log10(1e4) - 10log10(415.0^2) + 10 atol =
        1e-12
    @test PAIN.sharp_f0(4.448, 4.448, 0.0826) ≈ sqrt(1.21 * 343.0^2 * 8.896 / (4.448^2 * 0.0826)) / 2π rtol = 1e-12
    @test PAIN.sharp_dTL_line(0.5, 10000.0) ≈ 10log10(5000.0) - 25 atol = 1e-12
    @test PAIN.sharp_dTL_point(0.2, 10000.0) ≈ 20log10(2000.0) - 51 atol = 1e-12
    f0 = PAIN.sharp_f0(4.448, 4.448, 0.0826)
    fb = f0 * 2.0^(12 / (18 - 20log10(2)))
    @test PAIN.sharp_double_panel_TL(4.448, 4.448, 0.0826, 2fb; ΔTL_M = 12.0) ≈
          PAIN.sharp_mass_law_TL(8.896, 2fb; ρc1 = 1.21 * 343, ρc2 = 1.21 * 343) + 12 atol = 1e-9
    @test PAIN.sharp_double_panel_TL(4.448, 4.448, 0.0826, fb * (1 - 1e-9); ΔTL_M = 12.0) ≈
          PAIN.sharp_double_panel_TL(4.448, 4.448, 0.0826, fb * (1 + 1e-9); ΔTL_M = 12.0) atol = 1e-6   # continuous at f_b
    # 59b: off leaves Eq. (23) unchanged; on adds τ_B by hand to the trimmed term
    inp = PAIN.r172428_inputs(4000)
    fc = 1000 * 2^(1 / 3)
    off = PAIN.hf_pressure_ratio(inp, fc)
    on = PAIN.hf_pressure_ratio(inp, fc; bridges = true)
    @test off.τ_B == 0.0
    @test off.den ≈ off.τ_t * off.τ * off.A_t + off.τ * off.A′ rtol = 1e-12
    b = PAIN.bridge_tau(inp, fc)
    arc = 2 * 0.508 * (π - deg2rad(56.6))
    @test b.e ≈ sqrt(arc * inp.fuse.L / 9) rtol = 1e-12
    @test b.b ≈ arc / 2 rtol = 1e-12
    ml = PAIN.sharp_mass_law_TL(inp.m_wall + 1.456, fc; ρc1 = inp.ρ_ext * inp.c_ext, ρc2 = inp.ρ_int * inp.c_int)
    @test b.τ_B ≈ 10^(-ml / 10) * (10^(-b.ΔTL_pt / 10) + 10^(-b.ΔTL_ln / 10)) rtol = 1e-12
    @test on.den ≈ off.den + b.τ_B * off.A_t rtol = 1e-12
    # 59e (T2_MEAS_EXT_BR) retired in Phase 150e (2026-11-11); 59c and 59d in Phase 137a
    # 60a recorded (not met: App. D count 2.3× the asymptotic density at 1000 Hz, 0.19× at 2000 Hz)
    ap = PAIN.appd_modes(
        PAIN.appd_test_article_geometry();
        n_modes = 5000,
        n_axial = 7,
        n_circ = 8,
        n_floor_max = 5,
        f_max_Hz = 3000.0,
    )
    cω = PAIN.C_OMEGA_THIRD_OCTAVE
    nband(f) = count(m -> f * (1 - cω / 2) ≤ m.f_Hz ≤ f * (1 + cω / 2), ap.modes)
    d1 = PAIN.structural_modes_from_table_d1()
    ratio(f) = nband(f) / (PAIN.structural_modal_density(d1, f) * cω * 2π * f)
    @test ratio(1000.0) > 2 && ratio(2000.0) < 0.5
end

_run_if("Open items (phases 53, 56, 57)") do
    # Criteria fixed 2026-10-23 (plan §8f Phases 53, 56, 57) before these checks were run.
    # Phase 50 (NR_PROP_TP2444_PF and its propeller-field band NR) was retired in Phase 137a (2026-11-10).
    # 53b guard (off by default): the E-21 inputs at 400 Hz; off = production value, on = asymptotic branch
    inp_nr = PAIN.noise_reduction_test_article_inputs(; η_lining = 1.0)
    off = PAIN.hf_pressure_ratio(inp_nr, 1000 * 2^(-4 / 3); η_r_cap = 0.15)
    on = PAIN.hf_pressure_ratio(inp_nr, 1000 * 2^(-4 / 3); η_r_cap = 0.15, sparse_guard = true)
    @test !off.band.asymptotic && on.band.asymptotic
    @test on.NR_dB < off.NR_dB
    @test PAIN.hf_pressure_ratio(inp_nr, 1000.0; η_r_cap = 0.15, sparse_guard = true).NR_dB ≈
          PAIN.hf_pressure_ratio(inp_nr, 1000.0; η_r_cap = 0.15).NR_dB rtol = 1e-12   # a well-populated band is unchanged

    # 56a: the new switches leave the default solver unchanged; MRP_RITZ keeps its recorded 26/32
    L, a = PAIN.test_article_length(), 0.508
    fuse = PAIN.FuselageGeometry(L, a, 56.6)
    d = PAIN.structural_modes(fuse)
    e = PAIN.structural_modes(fuse; include_floor = true, include_stiffeners = true)
    @test [m.f_Hz for m in d.modes] == [m.f_Hz for m in e.modes]
    # 56b (40f): bare shell from the Ritz solver against closed-form Donnell–Mushtari (recorded not met)
    bare = PAIN.structural_modes(
        PAIN.FuselageGeometry(L, a, 0.0);
        include_floor = false,
        include_stiffeners = false,
        hybrid = false,
        include_antisym = false,
        n_keep = 60,
    )
    dm(st) = PAIN.donnell_mushtari_frequency_Hz(
        st.M_axial,
        st.n_shell[1],
        L,
        a,
        PAIN.MRP_T_SKIN,
        PAIN.MRP_E_2024,
        PAIN.MRP_NU_2024,
        PAIN.MRP_RHO_2024,
    )
    errs = sort([(dm(st), st.f_Hz / dm(st) - 1) for st in bare.modes]; by = first)[1:10]
    @test all(abs(x[2]) > 0.01 for x in errs)                  # none of the first 10 within 1 %
    @test all(isempty(st.C_floor) for st in bare.modes)

    # 57 functions the suite never executed (off the T1/T2 paths), each against a hand value
    # parse_aircraft_trim_json: a two-element sidewall and a mechanical path from JSON-like input
    obj = Dict(
        "sidewall" => Dict(
            "elements" => [
                Dict("type" => "insulation", "thickness_m" => 0.05),
                Dict("type" => "limp_mass", "m_kg_m2" => 1.5, "eta" => 0.2),
            ],
        ),
        # every panel and connection input given: a missing one is an error since GitHub #8 (these four were the code's
        # placeholders until then)
        "mechanical" =>
            Dict("m_t" => 0.1, "h_t" => 0.00079, "c_t" => 3200.0, "eta_t" => 0.05, "N_points" => 9, "n_lines" => 2),
    )
    t = PAIN.parse_aircraft_trim_json(obj; cabin_a = 0.8, cabin_L = 4.0, cabin_theta0_deg = 50.0)
    ref = PAIN.TrimStack(
        PAIN.TrimElement[PAIN.InsulationLayer(0.05, PAIN.default_insulation_table()), PAIN.LimpMass(1.5, 0.2)],
    )
    @test PAIN.trim_tau_insulation(t.sidewall, 2π * 1000) ≈ PAIN.trim_tau_insulation(ref, 2π * 1000) rtol = 1e-12
    @test t.mech.N_points == 9 && t.mech.line_length ≈ 8.0
    @test t.mech.A_t ≈ 2 * 0.8 * (π - deg2rad(50.0)) * 4.0 rtol = 1e-12
    @test length(t.ends.elements) == 1 && t.ends.elements[1].thickness == 0.013
    # _rand_triangular: sample mean (lo + hi + mode)/3, all samples inside [lo, hi]
    rng = PAIN.Random.MersenneTwister(7)
    xs = [PAIN._rand_triangular(rng, 1.0, 4.0, 1.5) for _ = 1:200_000]
    @test abs(sum(xs) / length(xs) - (1.0 + 4.0 + 1.5) / 3) < 0.01
    @test all(1.0 .≤ xs .≤ 4.0)
    # fit_mrp_to_table_d1: on a one-point grid it returns that point and its own match count
    best = PAIN.fit_mrp_to_table_d1(; scales = 0.6:0.1:0.6, edges = 2.2:0.1:2.2, floor_scales = 2.4:0.1:2.4)
    @test best.k_scale == 0.6 && best.edge_factor == 2.2 && best.floor_scale == 2.4
    m = PAIN.structural_modes(
        PAIN.FuselageGeometry(L, a, 56.6);
        k_scale = 0.6,
        edge_factor = 2.2,
        floor_scale = 2.4,
        n_keep = 48,
        hybrid = false,
    )
    @test best.npass == PAIN.match_ritz_to_table_d1(m; tol_frac = 0.05)[1]
    # appd_constraint_residuals: an App. D eigenvector satisfies the floor–shell junction constraints (D.4)
    g = PAIN.appd_test_article_geometry()
    b = PAIN._appd_basis(1, true)
    K, Mm, _, _ = PAIN._appd_assemble_KM(b, g)
    C = PAIN._appd_constraint_matrix(b, g)
    Kr, Mr, E = PAIN._appd_reduce(K, Mm, C)
    F = PAIN.eigen(PAIN.Symmetric(Kr), PAIN.Symmetric(Mr))
    q = E * F.vectors[:, 1]
    @test maximum(abs, PAIN.appd_constraint_residuals(q, b, g)) ≤ 1e-8 * maximum(abs, q)
    @test maximum(abs, PAIN.appd_constraint_residuals(ones(length(q)), b, g)) > 1e-6    # an arbitrary vector does not
    # scale_acoustic_freq: f_unit/a equals the q = 0 cabin frequency from the mode eigenvalue (c0 = 340)
    cy = PAIN.cyl2d_modes(56.6; n_modes = 6, NY = 10)
    for mo in cy.modes[2:6]
        @test PAIN.scale_acoustic_freq(mo.f_Hz_unit, 0.508) ≈
              PAIN.cabin_frequency_3d(mo, 0.508, 1.83, 0; c0 = 340.0, c2d = 340.0) rtol = 1e-9
    end
    # hf_broadband_spectrum: its 1.25 kHz band is the Eq. (19)–(23) value of the blocked broadband level
    rp = run_pain_pipeline(; source = :e11, n_harmonics = 5, bpf_Hz = 200.0, blocking = R2)
    sp = PAIN.hf_broadband_spectrum(rp.inputs; bpf_Hz = 200.0, n_harmonics = 5)
    bnd = PAIN.nearest_third_octave(1250.0, PAIN.resolve_bands(rp.inputs))
    p2bl = PAIN.blocked_broadband_band_p2(rp.inputs, bnd, 200.0)
    @test sp.third_octave_SPL_dB[bnd] ≈ 10log10(PAIN.hf_broadband_band_p2(rp.inputs, bnd, p2bl) / 4e-10 + 1e-30) atol =
        1e-9
end

_run_if("Exterior broadband from RP-1218 (phase 48)") do
    # Criteria fixed 2026-10-23 (plan §8d Phase 48); 48b–48d decisions fixed before any comparison.
    r = run_validation_case("RP1218_BPM_VS_NASA_CODE")
    @test r.verdict === :no_verdict &&
          PAIN.underlying_verdict(r) === :met &&
          r.inputs_echo.n_ok == r.inputs_echo.n == 270   # information since Phase 85
    # scaling laws of the port: span L → +3 dB per doubling, distance r → −6 dB, M⁵ in U at fixed Strouhal
    a = PAIN.bpm_tbl_te(1000.0, 0.3, 0.4, 1.2, 90.0, 90.0, 3.0, 50.0)
    b = PAIN.bpm_tbl_te(1000.0, 0.3, 0.8, 1.2, 90.0, 90.0, 3.0, 50.0)
    c = PAIN.bpm_tbl_te(1000.0, 0.3, 0.4, 2.4, 90.0, 90.0, 3.0, 50.0)
    @test b.s - a.s ≈ 10log10(2) atol = 1e-9
    @test a.s - c.s ≈ 20log10(2) atol = 1e-9
    @test PAIN.bpm_directivity(90.0, 90.0, 0.2)[1] ≈ 1.0 atol = 1e-12
    @test PAIN.bpm_directivity(0.0, 90.0, 0.2)[1] ≈ 0.0 atol = 1e-12        # no TE radiation straight downstream
    # PROP_BB_FIG14, PROP_BB_FIG17 and T2_PRED_BB retired as cases in Phase 150e (2026-11-11)
end

_run_if("Trim and high-frequency inputs (phase 49)") do
    # Criteria fixed 2026-10-23 (plan §8e Phase 49) before these checks were written or run.
    # 49a τ_t of Eq. (A.22), insulation path: |a11|⁻² rebuilt by hand, element by element (skin side first),
    # from the material table and the limp-mass law, without element_matrix / stack_matrix
    function a11_hand(st, ω)
        p, v = 1.0 + 0im, 0.0 + 0im
        for el in st.elements
            if el isa PAIN.InsulationLayer
                q = PAIN.insulation_properties(el.material, ω / 2π; allow_extrapolation = true)
                γd = complex(q.alpha_Np_per_m, -2π / q.lambda_m) * el.thickness
                W = q.W_abs * cis(PAIN.W_PHASE_SIGN * q.phi_rad)
                p, v = cosh(γd) * p + im * ω * W * sinh(γd) * v, -im * sinh(γd) / (ω * W) * p + cosh(γd) * v
            else
                p = p + ω^2 * el.m * (1 + im * el.η) * v
            end
        end
        return p
    end
    p3 = phase3_trim(; η_lining = 1.0)
    appb = PAIN.r172428_inputs(4000).sidewall
    for st in (p3.sidewall, appb), f in (250.0, 1000.0, 2000.0)
        @test PAIN.trim_tau_insulation(st, 2π * f; allow_extrapolation = true) ≈ 1 / abs2(a11_hand(st, 2π * f)) rtol =
            1e-12
    end
    # limits: one layer alone gives |cosh γd|⁻²; a limp mass alone on the blocked face transmits fully
    lay = PAIN.InsulationLayer(0.05, PAIN.pf105_table())
    q = PAIN.insulation_properties(lay.material, 1000.0)
    γd = complex(q.alpha_Np_per_m, -2π / q.lambda_m) * 0.05
    @test PAIN.trim_tau_insulation(PAIN.TrimStack(PAIN.TrimElement[lay]), 2π * 1000) ≈ 1 / abs2(cosh(γd)) rtol = 1e-12
    @test PAIN.trim_tau_insulation(PAIN.TrimStack(PAIN.TrimElement[PAIN.LimpMass(2.0, 0.5)]), 2π * 1000) ≈ 1.0 rtol =
        1e-12
    # Eq. (20) reading (CR-3813 p. 24): τ_f sums the modes resonant below the band, not the in-band modes
    r = run_pain_pipeline(; source = :e11, n_harmonics = 1, bpf_Hz = 200.0, blocking = R2)
    inp = r.inputs
    a, L = inp.fuse.a, inp.fuse.L
    proto = inp.structural.modes[13]
    mk(i, f) = PAIN.StructuralMode(
        i,
        f,
        proto.symmetric,
        proto.M_r,
        proto.M_axial,
        proto.C_shell,
        proto.n_shell,
        proto.C_floor,
        proto.n_floor,
    )
    syn = PAIN.StructuralModes(
        [mk(1, 300.0), mk(2, 400.0), mk(3, 500.0), mk(4, 900.0)],
        L,
        a,
        inp.fuse.theta0_deg,
        "49 synthetic",
    )
    inp_s = PAIN._with_fields(inp; structural = syn)
    ω = 2π * 500.0
    j2(f) = PAIN.structural_joint_acceptance(mk(0, f), ω; a, L, c0 = inp.c_ext)
    b = PAIN.hf_structural_band(inp_s, 500.0)
    @test b.sum_j2sq_below ≈ j2(300.0)^2 + j2(400.0)^2 rtol = 1e-12
    tc = PAIN.hf_transmission_coeffs(inp_s, 500.0)
    @test tc.τ_f ≈
          (32 / π) * inp.ρ_int^2 * (PAIN.cylinder_surface_area(a, L) / inp.m_wall^2) * (j2(300.0)^2 + j2(400.0)^2) rtol =
        1e-12
end

_run_if("T2 with the measured TP-2444 exterior (phase 47)") do
    # Criteria fixed 2026-10-23 (plan §8d Phase 47); 47b–47d implementation decisions fixed the same day
    # before any band level was computed. Recorded: TP2444_PROP_NR_VS_MEAS not met 1/7, T2_MEAS_EXT not met.
    # 47b conversion on synthetic spectra (exact results)
    f = collect(0.0:1.0:2500.0)
    L = fill(60.0, length(f))
    b = PAIN.narrowband_third_octave(f, L, 1000.0)
    @test b.n_bins == 46                                         # bins 895 … 1120 Hz in [891, 1122.5)
    @test b.L_total ≈ 60 + 10log10(46) atol = 1e-9
    @test b.L_bb ≈ b.L_total atol = 1e-9
    Ls = copy(L)
    Ls[abs.(f .- 1000.0) .≤ 2.5] .= 80.0           # one tone bin (all its columns) 20 dB up
    bt = PAIN.narrowband_third_octave(f, Ls, 1000.0; tone_Hz = [1000.0])
    @test bt.L_total ≈ 10log10(45 * 10^6 + 10^8) atol = 1e-9
    @test bt.L_bb ≈ 60 + 10log10(46) atol = 1e-9
    @test bt.n_tone == 5
    keep = f .≤ 1000.0                                           # partial coverage: flat density assumed
    bp = PAIN.narrowband_third_octave(f[keep], L[keep], 1000.0)
    @test bp.n_covered == 22
    @test bp.L_total ≈ 60 + 10log10(46) atol = 1e-9
    @test isnan(PAIN.narrowband_third_octave(f[f .≤ 950.0], L[f .≤ 950.0], 1000.0).L_total)  # 12/46 < 40 %
    @test PAIN.narrowband_third_octave(f, L, 1000.0; B = 10.0).L_total ≈ 60 + 10log10(23) atol = 1e-9
    # 47a data: the Fig. 17 exterior tone peaks sit at H·200 Hz within 7 Hz
    c = PAIN._read_csv_numeric_nan(PAIN._p47_csv(:ext, 'A'))
    pk = PAIN._p47_tone_peaks(c[:f_Hz], c[:L_top_dB], 200.0, 7)
    @test all(abs.(pk .- 200.0 .* (1:7)) .≤ 7.5)
    # recorded results
    r = run_validation_case("TP2444_PROP_NR_VS_MEAS")
    @test r.verdict === :no_verdict &&
          PAIN.underlying_verdict(r) === :not_met &&
          r.inputs_echo.n_ok == 1 &&
          r.inputs_echo.n == 7   # Phase 137a
    @test r.inputs_echo.changeover_band_Hz ≈ 1000 * 2^(1 / 3)
    @test all(25 .< r.inputs_echo.NR_meas .< 40)
    for (id, rr) in (("TP2444_PROP_NR_VS_MEAS", r),)   # T2_MEAS_EXT retired in Phase 150e
        png = plot_case(rr, VALIDATION_CASES[id].plot_spec; path = joinpath(TEST_OUT, "$(id).png"))
        @test isfile(png) && filesize(png) > 0
    end
end

_run_if("T2 HF path on TP-1964 (phase 45)") do
    # Criteria pre-registered 2026-10-23 (plan §8c); recorded not met 9/18 and 8/18.
    for (id, n_ok) in (("TP1964_NR_CHANGEOVER_VS_MEAS", 9), ("TP1964_NR_CHANGEOVER_VS_NASA_PRED", 8))
        r = run_validation_case(id)
        # TP1964_NR_CHANGEOVER_VS_NASA_PRED carries no verdict since Phase 138b (NASA's ref. 2 inputs not printed); outcome kept
        @test PAIN.underlying_verdict(r) === :not_met &&
              (r.verdict === :no_verdict) == (id == "TP1964_NR_CHANGEOVER_VS_NASA_PRED")
        @test r.inputs_echo.n_ok == n_ok
        @test r.inputs_echo.changeover_band_Hz == 2500.0            # band containing f = 4.1 c₀/∛V
        @test count(t -> occursin("Eq. 19", t.quantity), r.table) == 4
        png = plot_case(r, VALIDATION_CASES[id].plot_spec; path = joinpath(TEST_OUT, "$(id).png"))
        @test isfile(png) && filesize(png) > 0
    end
end

_run_if("CR-172428 reproduction (phase 44)") do
    # Criteria fixed 2026-10-23 in IMPLEMENTATION_PLAN.md §8b Phase 44 (before transcription or run).
    inp = r172428_inputs(4000)
    fuse = inp.fuse
    # 44c V-UNIT: App. A m̄_r reduces to m when the shell bending mass equals the total modal mass.
    st0 = inp.structural.modes[13]
    MX = trimmed_modal_mass(st0, fuse, inp.m_wall)
    st_full = PAIN.StructuralMode(
        st0.index,
        st0.f_Hz,
        st0.symmetric,
        MX,
        st0.M_axial,
        st0.C_shell,
        st0.n_shell,
        st0.C_floor,
        st0.n_floor,
    )
    @test abs(app_a_modal_mass_per_area(st_full, fuse, inp.m_wall) - inp.m_wall) ≤ 1e-12 * inp.m_wall
    # mode with no shell motion: no trim damping (m̄ = Inf → η_r′ = η_r)
    st_floor = PAIN.StructuralMode(1, 200.0, true, 1.0, 1, Float64[], Int[], [1.0], [0])
    @test app_a_modal_mass_per_area(st_floor, fuse, inp.m_wall) == Inf
    # Shell bending mass (App. A GMASS(IR,2)) against App. B "SHELL W" (code check; recorded 2026-10-23 after the
    # first comparison: median 0.19 %, max 3.8 % over the 21 modes ≥ 0.05 kg — Table D-1 prints five shell terms per mode)
    sm = PAIN._read_csv_numeric_nan(PAIN._data_path("cr172428", "appB_structural_modes.csv"))
    for (i, mode) in enumerate(Int.(sm[:mode]))
        mode ≤ length(inp.structural.modes) || continue
        st = inp.structural.modes[mode]
        ref = sm[:M_shell_kg][i]
        ref < 0.05 && continue                 # 4-decimal print: relative check meaningless below 0.05 kg
        @test abs(trimmed_modal_mass(st, fuse, inp.m_wall) / ref - 1) ≤ 0.04
    end
    # Eq. (83) uses the bare f′ (τ = 1), Eq. (8) the trimmed f̄′: an independent sum must equal the code.
    inp = PAIN._cr3813_tone_form(inp)          # the hand sum below is the tone sum as CR-3813 prints it (Phase 93)
    H = 1
    ωH = 2π * 200.0
    a, L = fuse.a, fuse.L
    θ0 = deg2rad(fuse.theta0_deg)
    Lp = 2a * sin(θ0)
    A = L * (Lp + 2a * (π - θ0))
    V = PAIN.cabin_volume(inp)
    τ = PAIN.sidewall_tau(inp, ωH)
    @test τ > 1                                 # trim resonance at 200 Hz: f̄′ ≠ f′
    ξ = PAIN.trim_conductance(inp.sidewall, ωH, inp.m_wall; ρ0 = inp.ρ_int, c0 = inp.c_int)
    ξe = PAIN.trim_conductance(inp.endplates, ωH, Inf; ρ0 = inp.ρ_int, c0 = inp.c_int)
    pref = (inp.c_int / V)^2 * (inp.ρ_ext * inp.c_ext * A)^2 * ωH^4
    qtop = PAIN.axial_truncation(ωH, inp.L_c, inp.c_int)
    p2 = 0.0
    for q = 0:qtop, ac in inp.acoustic.modes
        ωn = 2π * PAIN.cabin_frequency_3d(ac, a, inp.L_c, q; c0 = inp.c_int)
        εn = PAIN.cabin_eps_3d(ac, q)
        N = PAIN.acoustic_N(inp, ac, q, 200.0, ωn; ξ, ξ_e = ξe, V)
        for st in inp.structural.modes
            fbar = coupling_factor(ac, st, inp; τ_t = τ, q)
            fbar == 0 && continue
            fprime = coupling_factor(ac, st, inp; τ_t = 1.0, q)
            ωr = 2π * st.f_Hz
            Ψ = generalized_force(st, H, inp.amplitudes, inp.phases, inp.pts, fuse; ΔA = inp.ΔA)
            ηpp = inp.ρ_int * inp.c_int^2 * A^2 * εn * fprime^2 / (st.M_r * V) * N / ((ωn^2 - ωr^2)^2 + N^2)
            ηp = PAIN.structural_η_r_prime(inp, st, ωr)
            Dn = (ωn^2 - ωH^2)^2 + N^2
            Dr = (ωr^2 - ωH^2)^2 + ((ηp + ηpp) * ωr^2)^2
            p2 += pref * εn * fbar^2 * Ψ / (st.M_r^2 * Dn * Dr)
        end
    end
    @test PAIN.tone_mean_square_pressure(PAIN._cr3813_tone_form(inp), H, ωH) ≈ p2 rtol = 1e-10   # hand sum: CR-3813 tone form
    # 44f: the bare f′ against the f′ implied by NASA's printed η_r″ (Eq. 83 solved with NASA's own ε_n, η_n, M_r).
    # Recorded 2026-10-23 (post-hoc): 4000 rpm pairs chose the sign; 5000 rpm pairs are out of sample. Pairs with
    # η_r″ printed to one significant digit (< 1e-4) are skipped.
    let ac_tab = PAIN._read_csv_numeric_nan(PAIN._data_path("cr172428", "appB_acoustic_modes.csv")),
        st_tab = PAIN._read_csv_numeric_nan(PAIN._data_path("cr172428", "appB_structural_modes.csv"))

        θ0r = deg2rad(fuse.theta0_deg)
        Lp = 2fuse.a * sin(θ0r)
        Aw = fuse.L * (Lp + 2fuse.a * (π - θ0r))
        Vc = PAIN.cabin_volume(inp)
        n_checked = 0
        for file in ("appB_contributors_4000rpm.csv", "appB_contributors_5000rpm.csv")
            c = PAIN._read_csv_numeric_nan(PAIN._data_path("cr172428", file))
            for i in eachindex(c[:H])
                c[:eta_r_hash][i] < 1e-4 && continue
                ia = findfirst(==(c[:ac_mode][i]), ac_tab[:mode])
                ia === nothing && continue
                r = Int(c[:st_mode][i])
                q = Int(c[:Q][i])
                I = Int(c[:I][i])
                ωn = 2π * ac_tab[:f_Hz][ia]
                N = ac_tab[:loss_factor][ia] * ωn^2
                ε = ac_tab[:epsilon][ia]
                ωr = 2π * st_tab[:f_Hz][r]
                Mr = st_tab[:M_total_kg][r]
                fN = sqrt(
                    c[:eta_r_hash][i] * Mr * Vc / (inp.ρ_int * inp.c_int^2 * Aw^2 * ε) * ((ωn^2 - ωr^2)^2 + N^2) / N,
                )
                ac = inp.acoustic.modes[findfirst(m -> m.index == I, inp.acoustic.modes)]
                fo = coupling_factor(ac, inp.structural.modes[r], inp; τ_t = 1.0, q)
                @test abs(abs(fo) / fN - 1) ≤ 0.05
                n_checked += 1
            end
        end
        @test n_checked ≥ 15
    end
    # Grid: 16 × 19 points, θ = 0..180°, printed z from the forward end
    f = r172428_appb_field(4000)
    @test length(f.pts) == 16 * 19 && f.n_missing == 16    # p. 204 row L = 1 below the page edge
    @test extrema(p.theta_deg for p in f.pts) == (0.0, 180.0)
    # CR172428_APPB_WALL_ETA_VS_PAIN: 17/32 not met until ISSUE-032 (2026-11-12); 32/32 since, post-hoc, and without a verdict (the miss was
    # located by comparing with App. B, the case's own data: the author's independence rule of 2026-11-09); 31/32 after
    # ISSUE-057 (2026-12-17: mode 1 at 188.5 Hz takes the 200 Hz row of NASA's deck, η_r′ +32 % against 25 %), still no verdict
    expected = (
        ("CR172428_APPB_LEVELS_PRINTED_FORM_VS_PAIN", :not_met),
        ("CR172428_LEVELS_VS_MEAS", :not_met),
        ("CR172428_APPB_WALL_ETA_VS_PAIN", :not_met),
        ("CR172428_APPB_TRIM_FACTOR_VS_PAIN", :no_verdict),
    )   # R172428_PAIRS retired in Phase 150e
    for (id, verd) in expected
        r = run_validation_case(id)
        @test PAIN.underlying_verdict(r) === verd   # the check itself; verification cases carry no verdict since Phase 85
        @test (r.verdict === :no_verdict) == (PAIN.no_verdict_by_rule(id) || verd === :no_verdict)
        @test !isempty(r.table)
        png = plot_case(r, VALIDATION_CASES[id].plot_spec; path = joinpath(TEST_OUT, "$(id).png"))
        @test isfile(png) && filesize(png) > 0
    end
end

_run_if("Merlin IVC loss factors, held-out test of ISSUE-032 (ISSUE-041)") do
    # Criterion fixed and committed 2026-11-12 (d0f6a07) before the column was read. Recorded first run: met, 218/221.
    # Re-recorded 2026-12-17 after ISSUE-057 (NASA's deck read one row per band, author 2026-12-16): met, 216/221
    # (COMPLETED_PHASES 8dk). This testset sat after the failure count until 2026-12-17, so its failures were not counted.
    r = run_validation_case("CR172428_MERLIN_WALL_ETA_VS_PAIN")
    @test r.verdict === :met && r.inputs_echo.n == 221 && r.inputs_echo.n_ok == 216
    rows =
        [split(l, ",") for l in eachline(PAIN._r172428_csv("appC_merlin_loss_factors.csv")) if !startswith(l, "#")][2:end]
    lf = Dict(parse(Int, r[1]) => parse(Float64, r[4]) for r in rows)
    @test length(rows) == 221 && lf[13] == 0.54897 && lf[188] == 0.03076          # the two cells the passes disagreed on
    png = plot_case(
        r,
        VALIDATION_CASES["CR172428_MERLIN_WALL_ETA_VS_PAIN"].plot_spec;
        path = joinpath(TEST_OUT, "CR172428_MERLIN_WALL_ETA_VS_PAIN.png"),
    )
    @test isfile(png) && filesize(png) > 0
end
