# Testsets of test/runtests.jl, by subject (GitHub #10, 2026-12-26: moved here unchanged, in their order;
# the titles are the filters' names). Run through test/runtests.jl, which defines `_run_if` and the fixtures.

_run_if("Trim / loss helpers") do
    @test 0.02 ≤ absorption_coefficient(1000) ≤ 0.65
    # The tuned surrogates trim_T_fc, acoustic_loss_factor and structural_loss_factor were removed in 17a.
    @test !isdefined(PAIN, :trim_T_fc) && !isdefined(PAIN, :TrimPanel)
    @test !isdefined(PAIN, :acoustic_loss_factor) && !isdefined(PAIN, :structural_loss_factor)
end

_run_if("App. A trim transfer matrices (16a)") do
    mat = pf105_table()
    @testset "Fig. A-2 table" begin
        for (i, f) in enumerate(mat.f_Hz)
            p = insulation_properties(mat, f)
            @test p.lambda_m ≈ mat.lambda_m[i] rtol = 1e-12
            @test p.alpha_Np_per_m ≈ mat.alpha_dB_per_m[i] * PAIN.NP_PER_DB rtol = 1e-12
            @test p.W_abs ≈ mat.W_rayl[i] rtol = 1e-12
            @test rad2deg(p.phi_rad) ≈ mat.phi_deg[i] rtol = 1e-12
            @test !p.extrapolated
        end
        @test mat.f_Hz == [100, 315, 630, 1000, 2500, 6300]
        @test_throws ErrorException insulation_properties(mat, 80.0)
        @test_throws ErrorException insulation_properties(mat, 8000.0)
        p = insulation_properties(mat, 8000.0; allow_extrapolation = true)
        @test p.extrapolated && p.lambda_m > 0 && p.alpha_Np_per_m > 0
        @test_throws ErrorException stack_matrix(TrimStack([InsulationLayer(0.013, mat)]), 2π * 8000.0)
    end

    ins = InsulationLayer(0.013, mat)
    for f in (100.0, 250.0, 700.0, 1500.0, 4000.0)
        ω = 2π * f
        @testset "limits and reciprocity at $f Hz" begin
            I2 = ComplexF64[1 0; 0 1]
            @test stack_matrix(TrimStack(TrimElement[]), ω) == I2
            @test trim_tau(TrimStack(TrimElement[]), ω) == 1.0
            @test trim_Cw(TrimStack(TrimElement[]), ω) == 0
            # a limp mass alone: lining moves with the skin, a11 = 1, τ = 1 (Eq. A.11)
            lm = TrimStack([LimpMass(1.7, 0.05)])
            M = stack_matrix(lm, ω)
            @test M[1, 1] == 1 && M[2, 2] == 1 && M[2, 1] == 0
            @test M[1, 2] ≈ ω^2 * 1.7 * (1 + 0.05im)
            @test trim_tau_insulation(lm, ω) == 1.0
            # zero thickness is the identity
            @test stack_matrix(TrimStack([InsulationLayer(0.0, mat)]), ω) ≈ I2 atol = 1e-14
            # determinant 1 for each element and for the cascade
            st = phase3_trim().sidewall
            for el in (ins, LimpMass(0.095, 0.5), InsulationLayer(0.05, mat))
                Me = element_matrix(el, ω)
                @test Me[1, 1] * Me[2, 2] - Me[1, 2] * Me[2, 1] ≈ 1 atol = 1e-10
            end
            Mc = stack_matrix(st, ω)
            @test Mc[1, 1] * Mc[2, 2] - Mc[1, 2] * Mc[2, 1] ≈ 1 rtol = 1e-8
        end
    end
    @testset "insulation + limp mass: a11 of Eqs. (A.13)–(A.14)" begin
        for f in (150.0, 400.0, 1200.0, 3000.0)
            ω = 2π * f
            m, η, L = 1.67, 0.5, 0.013
            st = TrimStack([ins, LimpMass(m, η)])
            p = insulation_properties(mat, f)
            γ = complex(p.alpha_Np_per_m, -2π / p.lambda_m)
            W = p.W_abs * cis(PAIN.W_PHASE_SIGN * p.phi_rad)
            C, S = cosh(γ * L), sinh(γ * L)
            a11_A14 = (C + ω * η * m * S / W) - im * ω * m * S / W          # Eq. (A.14)
            @test stack_matrix(st, ω)[1, 1] ≈ a11_A14 rtol = 1e-12
            @test trim_tau_insulation(st, ω) ≈ abs(a11_A14)^-2 rtol = 1e-12
        end
    end
    @testset "passivity: Re β ≥ 0 (W phase sign)" begin
        p3 = phase3_trim()
        tab = default_insulation_table()          # over the default table's own range (NASA's deck, 50 Hz–5 kHz, since 2026-12-16)
        for f in range(first(tab.f_Hz), last(tab.f_Hz); length = 60)
            ω = 2π * f
            @test trim_conductance(p3.sidewall, ω, p3.m_wall) ≥ 0
            @test trim_conductance(p3.ends, ω, Inf) ≥ 0
        end
    end
    @testset "Phase III stack (App. E p. E-8)" begin
        p3 = phase3_trim()
        @test count(e -> e isa InsulationLayer, p3.sidewall.elements) == 4
        @test all(e -> e.thickness == 0.013, filter(e -> e isa InsulationLayer, p3.sidewall.elements))
        @test p3.septum_mass_per_area * p3.A_curved ≈ 6.58 rtol = 1e-12
        @test 0.22 - 0.013 * 9.61 ≈ 0.095 atol = 1e-3                 # facing = layer surface density − fiberglass
        @test length(p3.ends.elements) == 2
        @test p3.A_curved ≈ 2 * 0.508 * (π - deg2rad(56.6)) * 1.83
        # mechanical path: no connections, no transmission; positive and below the series limit otherwise
        mp0 = PAIN.MechanicalPath(;
            (f => getfield(p3.mech, f) for f in (:m_t, :A_t, :h_t, :c_t, :η_t, :m, :A, :h, :c_l))...,
        )
        @test trim_tau_mechanical(mp0, 2π * 1000) == 0
        τm = trim_tau_mechanical(p3.mech, 2π * 1000)
        @test 0 < τm < (p3.mech.m_t * p3.mech.A_t * p3.mech.n_t) / (p3.mech.m * p3.mech.A * p3.mech.n_r)
        ω = 2π * 1000
        @test trim_tau(p3.sidewall, ω; mech = p3.mech) ≈ trim_tau_insulation(p3.sidewall, ω) + τm
    end
end

_run_if("Loss factors, Eqs. (62)–(83) (16b)") do
    @testset "Si and Cin to machine precision" begin
        @test sine_integral(1.0) ≈ 0.9460830703671830 rtol = 1e-14
        @test sine_integral(10.0) ≈ 1.658347594218874 rtol = 1e-14
        @test sine_integral(π) ≈ 1.851937051982466 rtol = 1e-14
        @test sine_integral(-2.0) ≈ -sine_integral(2.0)
        @test cin(1.0) ≈ 0.2398117420005648 rtol = 1e-13
        @test cin(10.0) ≈ 0.5772156649015329 + log(10) + 0.04545643300445537 rtol = 1e-13   # Cin = γ + ln x − Ci
        @test cin(-3.0) == cin(3.0)
        # continuity across the series/continued-fraction switch at x = 4
        @test abs(sine_integral(4 - 1e-9) - sine_integral(4 + 1e-9)) < 1e-8
        @test abs(cin(4 - 1e-9) - cin(4 + 1e-9)) < 1e-8
        @test sine_integral(200.0) ≈ π / 2 - cos(200.0) / 200 atol = 1e-4
    end
    # direct quadrature of the joint acceptance, ζ = a|θ1 − θ2| along the ring (the form behind Eqs. 65–73)
    function ring_quad(n, ka, kind; N = 500)
        h = 2π / N
        th = h .* ((1:N) .- 0.5)
        f = kind === :psi ? cos.(n .* th) : sin.(n .* th)
        s = 0.0
        for i = 1:N, j = 1:N
            x = ka * abs(th[i] - th[j])
            s += f[i] * f[j] * (x == 0 ? 1.0 : sin(x) / x)
        end
        return s * h * h / (2π * (n == 0 ? 2π : π))
    end
    @testset "ring joint acceptance vs quadrature" begin
        for (n, ka) in ((0, 0.4), (0, 1.9), (1, 0.3), (2, 1.7), (3, 0.9), (2, 2.5), (4, 2.0))
            if n == 0
                @test ring_joint_acceptance(0, ka, :psi) ≈ ring_quad(0, ka, :psi) rtol = 2e-3
            else
                for kind in (:psi, :phi)
                    q = ring_quad(n, ka, kind)
                    # printed Eqs. (69)–(70) are half of the mode-normalized quadrature for n > 0
                    @test ring_joint_acceptance(n, ka, kind) ≈ q / 2 rtol = 2e-3
                    @test ring_joint_acceptance(n, ka, kind; mode_normalized = true) ≈ q rtol = 2e-3
                end
            end
        end
        @test ring_joint_acceptance(0, 1e-9, :psi) ≈ 1 atol = 1e-12
        @test_throws ErrorException ring_joint_acceptance(0, 1.0, :phi)
        # Eq. (64): the sum of the two printed forms is 2(I2 + I3)
        n, ka = 3, 1.3
        I1, I2, I3 = PAIN._joint_I123(n, ka)
        @test ring_joint_acceptance(n, ka, :psi) + ring_joint_acceptance(n, ka, :phi) ≈ 2 * (I2 + I3)
        # the printed I3 and its finite form agree, and the form is finite at ka = n
        @test I3 ≈ (1 - cos(2π * ka)) / (4 * (n * π)^2 * (1 - (ka / n)^2)) rtol = 1e-12
        @test all(isfinite, PAIN._joint_I123(2, 2.0))
        @test all(isfinite, ring_joint_acceptance.(1:4, 2.0, :psi)) &&
              all(isfinite, ring_joint_acceptance.(1:4, 2.0, :phi))
    end
    @testset "axial joint acceptance vs quadrature" begin
        function axial_quad(M, kL; N = 2000)
            h = 1 / N
            z = h .* ((1:N) .- 0.5)
            f = sin.(M * π .* z)
            s = 0.0
            for i = 1:N, j = 1:N
                x = kL * abs(z[i] - z[j])
                s += f[i] * f[j] * (x == 0 ? 1.0 : sin(x) / x)
            end
            return s * h * h / 0.5
        end
        for (M, kL) in ((1, 3.0), (2, 6.5), (3, 11.0))
            @test axial_joint_acceptance(M, kL; mode_normalized = true) ≈ axial_quad(M, kL; N = 800) rtol = 5e-3
            @test axial_joint_acceptance(M, kL) ≈ axial_joint_acceptance(M, kL; mode_normalized = true) / 2
        end
    end
    sm = structural_modes_from_table_d1(; n_keep = 32)
    @testset "structural mode joint acceptance and η_r (Eqs. 66–81)" begin
        ω = 2π * 300
        for m in sm.modes[1:8]
            j2 = structural_joint_acceptance(m, ω; a = 0.508, L = 1.83)
            @test isfinite(j2) && j2 ≥ -1e-12
            @test isfinite(structural_loss_total(m, 2π * m.f_Hz; a = 0.508, L = 1.83, m = 3.2))
        end
        @test structural_loss_vacuo(300.0; C = 3.0) ≈ 0.01
        @test radiation_loss_factor(0.1, 1000.0; Abar = 2.0, m = 3.0) ≈ 2 * 1.225 * 1000 * 2.0 / (π * 3.0 * 340.0) * 0.1
    end
    @testset "η_r' of Eq. (82)" begin
        ω, m, η = 2π * 400, 3.2, 0.01
        @test structural_loss_with_trim(η, ω, m, 0.0im) ≈ η                       # no trim coupling: η_r' = η_r
        # limp mass alone, C_w = −ω²m_t(1 + iη_t): η_r'² = μ² + (η_r + μη_t)², μ = m_t/m (the printed form; recorded in 16b)
        mt, ηt = 1.7, 0.5
        Cw = trim_Cw(TrimStack([LimpMass(mt, ηt)]), ω)
        @test Cw ≈ -ω^2 * mt * (1 + ηt * im)
        μ = mt / m
        @test structural_loss_with_trim(η, ω, m, Cw)^2 ≈ μ^2 + (η + μ * ηt)^2 rtol = 1e-12
        # degenerate radicand ≤ 0 is an error
        # (exact in binary: ω = 2, m = 2, η = 1/4, C_w = i m ω² η gives |C_w|²/(mω²)² − 2C_w^I η/(mω²) + η² = 0)
        @test_throws ErrorException structural_loss_with_trim(0.25, 2.0, 2.0, im * 2.0 * 4.0 * 0.25)
    end
    @testset "η_n of Eq. (77) and η_r'' of Eq. (83)" begin
        cy = cyl2d_modes(56.6; n_modes = 6, NY = 10)
        V = cabin_volume(TEST_CYLINDER)
        for q in (0, 1, 3), md in cy.modes[1:4]
            ω_n = 2π * cabin_frequency_3d(md, 0.508, 1.83, q)
            r = acoustic_loss_modal(md, q, 1000.0, ω_n; a = 0.508, L = 1.83, V = V, ξ = 0.05, ξ_e = 0.02)
            @test r.N > 0 && isfinite(r.η_n) || ω_n == 0
            z = acoustic_loss_modal(md, q, 1000.0, ω_n; a = 0.508, L = 1.83, V = V, ξ = 0.0, ξ_e = 0.0)
            @test z.N == 0
            # linear in ξ and ξ_e
            r2 = acoustic_loss_modal(md, q, 1000.0, ω_n; a = 0.508, L = 1.83, V = V, ξ = 0.10, ξ_e = 0.04)
            @test r2.N ≈ 2 * r.N rtol = 1e-12
        end
        # rigid-body mode (ω_n = 0): N finite, η_n = Inf
        md0 = cy.modes[1]
        @test md0.f_Hz_unit < 1e-3                       # the rigid-body mode (Table C-1: 0 Hz)
        r0 = acoustic_loss_modal(md0, 0, 1000.0, 0.0; a = 0.508, L = 1.83, V = V, ξ = 0.05, ξ_e = 0.02)
        @test isfinite(r0.N) && r0.N > 0 && r0.η_n == Inf
        # Eq. (83): finite at ω_n = 0, equals the printed form elsewhere, peak value pref/N on resonance
        pref(f, ε, M) = 1.225 * 340.0^2 * 2.0^2 * ε * f^2 / (M * V)
        N = 4.0e4
        ω_n, ω_r = 2π * 250, 2π * 230
        η_n = N / ω_n^2
        printed = pref(0.3, 1.1, 1.05) / ω_n^2 * η_n / ((1 - ω_r^2 / ω_n^2)^2 + η_n^2)
        @test structural_loss_coupled(N, ω_n, ω_r, 0.3, 1.1, 1.05, V, 2.0) ≈ printed rtol = 1e-12
        @test isfinite(structural_loss_coupled(N, 0.0, ω_r, 0.3, 1.1, 1.05, V, 2.0))
        @test structural_loss_coupled(N, ω_r, ω_r, 0.3, 1.1, 1.05, V, 2.0) ≈ pref(0.3, 1.1, 1.05) / N rtol = 1e-12
        @test structural_loss_coupled(N, ω_n, ω_r, 0.0, 1.1, 1.05, V, 2.0) == 0
    end
    @testset "Eq. (78) and Eq. (24)" begin
        ω, V, S, Se = 2π * 1000, 1.2, 4.0, 0.7
        ηbar = acoustic_loss_average(ω; V, S, S_e = Se, ξ = 0.02, ξ_e = 0.3)
        @test ηbar ≈ 8 * 340 / (4ω * V) * (0.02 * S + 2 * 0.3 * Se)
        @test absorption_from_loss_factor(ηbar, ω; V, S = S + 2Se) ≈ 8 * (0.02 * S + 0.6 * Se) / (S + 2Se) rtol = 1e-12
    end
end

# ---------------------------------------------------------------------------------------------
# Plan phase 17 (17a, 17e, 17g, 17h, 17i): Eq. (8) tone pressure, Eq. (42) generalized force.
# Verification against the written equations and analytic limits, not validation (NASA publishes no Ψ_G or p² numbers).
# ---------------------------------------------------------------------------------------------
function _rebuild(
    inp::PainInputs;
    structural = inp.structural,
    acoustic = inp.acoustic,
    amplitudes = inp.amplitudes,
    phases = inp.phases,
    ΔA = inp.ΔA,
    sidewall = inp.sidewall,
    endplates = inp.endplates,
    mech = inp.mech,
    η_n_bare = inp.η_n_bare,
    C_struc = inp.C_struc,
    q_max = inp.q_max,
    crossover_band_Hz = inp.crossover_band_Hz,
    ρ0 = inp.ρ0,
    c0 = inp.c0,
    ρ_ext = inp.ρ_ext,
    c_ext = inp.c_ext,
    ρ_int = inp.ρ_int,
    c_int = inp.c_int,
    L_c = inp.L_c,
    d = inp.d,
    prop = inp.prop,
    bands = inp.bands,
    η_r_band = inp.η_r_band,
    η_n_band = inp.η_n_band,
)
    return PainInputs(
        inp.fuse,
        prop,
        structural,
        acoustic,
        amplitudes,
        phases,
        inp.pts,
        ΔA;
        sidewall,
        endplates,
        mech,
        m_wall = inp.m_wall,
        η_n_bare,
        C_struc,
        q_max,
        allow_extrapolation = inp.allow_extrapolation,
        ρ0 = ρ0,
        c0 = c0,
        ρ_ext = ρ_ext,
        c_ext = c_ext,
        ρ_int = ρ_int,
        c_int = c_int,
        L_c = L_c,
        d = d,
        crossover_band_Hz,
        bands = bands,
        η_r_band = η_r_band,
        η_n_band = η_n_band,
    )
end

_run_if("Generalized force Ψ_G, Eq. (42) (17e, analytic limits)") do
    fuse = TEST_CYLINDER
    ΔA = (π * 0.508 / 18)^2
    # a mode uniform in θ: ψ = sin(Mπz/L) (symmetric, n = 0, C = 1)
    st = StructuralMode(1, 200.0, true, 1.0, 1, [1.0], [0], Float64[], Int[])
    pts = [(k = 1, ell = 1, z = 0.45, theta_deg = 80.0), (k = 2, ell = 1, z = 0.45, theta_deg = 100.0)]
    amps = fill(0.0, 2, 1, 1)
    phs = fill(0.0, 2, 1, 1)
    amps[1, 1, 1] = 3.0
    amps[2, 1, 1] = 3.0
    ψ = sin(π * 0.45 / 1.83)
    # in phase: S = 2Aψ, Ψ_G = (Δ⁴/2)(2Aψ)²  (closed form for uniform A and ψ)
    @test generalized_force(st, 1, amps, phs, pts, fuse; ΔA) ≈ ΔA^2 / 2 * (2 * 3.0 * ψ)^2 rtol = 1e-13
    # two equal points π apart cancel
    phs[2, 1, 1] = π
    @test generalized_force(st, 1, amps, phs, pts, fuse; ΔA) < 1e-24
    # a global phase shift leaves Ψ_G unchanged
    phs[2, 1, 1] = 0.7
    phs[1, 1, 1] = 0.2
    g0 = generalized_force(st, 1, amps, phs, pts, fuse; ΔA)
    @test generalized_force(st, 1, amps, phs .+ 1.234, pts, fuse; ΔA) ≈ g0 rtol = 1e-12
    # Eq. (42) equals the double sum of Eq. (41): (Δ⁴/2) Σ_m Σ_m' A A' ψ ψ' cos(φ − φ')
    dbl = ΔA^2 / 2 * sum(amps[i, 1, 1] * amps[j, 1, 1] * ψ^2 * cos(phs[i, 1, 1] - phs[j, 1, 1]) for i = 1:2, j = 1:2)
    @test g0 ≈ dbl rtol = 1e-12
    # doubling the amplitudes doubles the force amplitude √(2Ψ_G) (so Ψ_G ×4); doubling Δ² does the same
    @test generalized_force(st, 1, 2 .* amps, phs, pts, fuse; ΔA) ≈ 4g0 rtol = 1e-12
    @test generalized_force_amplitude(st, 1, 2 .* amps, phs, pts, fuse; ΔA) ≈
          2 * generalized_force_amplitude(st, 1, amps, phs, pts, fuse; ΔA) rtol = 1e-12
    @test generalized_force(st, 1, amps, phs, pts, fuse; ΔA = 2ΔA) ≈ 4g0 rtol = 1e-12
    @test generalized_force_amplitude(st, 1, amps, phs, pts, fuse; ΔA)^2 ≈ 2g0 rtol = 1e-12
    # an antisymmetric ψ against a symmetric loading (same A, φ at θ and 2π − θ) gives zero
    sta = StructuralMode(2, 200.0, false, 1.0, 1, [1.0], [1], Float64[], Int[])
    ptsa = [(k = 1, ell = 1, z = 0.45, theta_deg = 70.0), (k = 2, ell = 1, z = 0.45, theta_deg = 290.0)]
    @test generalized_force(sta, 1, fill(2.0, 2, 1, 1), zeros(2, 1, 1), ptsa, fuse; ΔA) < 1e-24
    # uniform ΔA against the grid geometry (Δ = πa/18 along the axis) and the smooth-ψ integral on the real grid
    g = grid_points(fuse, PropellerPlacement(0.965, 90.0, 0.9), GridSpec())
    zs = sort(unique(round.([p.z for p in g]; digits = 10)))
    @test all(≈(π * 0.508 / 18; rtol = 1e-9), diff(zs))
    Δ = π * 0.508 / 18
    st0 = StructuralMode(3, 200.0, true, 1.0, 1, [1.0], [0], Float64[], Int[])
    ring = [p for p in g if p.ell == 1]
    num = Δ * sum(sin(π * p.z / 1.83) for p in ring)
    ana = 1.83 / π * (cos(π * (minimum(zs) - Δ / 2) / 1.83) - cos(π * (maximum(zs) + Δ / 2) / 1.83))
    @test num ≈ ana rtol = 5e-3
end

_run_if("Resonance form of Eq. (8) (17g)") do
    # D = (ω0² − ω²)² + (η ω0²)² = ω0⁴ [(1 − ω²/ω0²)² + η²]
    D(ω, ω0, η) = (ω0^2 - ω^2)^2 + (η * ω0^2)^2
    ω0, η = 2π * 300, 0.05
    @test D(ω0, ω0, η) ≈ (η * ω0^2)^2                       # peak value on resonance
    @test D(ω0, ω0, η) ≈ ω0^4 * η^2
    # half-power width η ω0: |D| doubles at ω = ω0(1 ± η/2) to first order in η
    @test D(ω0 * (1 + η / 2), ω0, η) / D(ω0, ω0, η) ≈ 2 rtol = 2e-2
    # the finite limit ω_n → 0 of the cabin factor, used for the rigid-body mode: ω_H⁶/[(ω_n² − ω_H²)² + N²] → ω_H²
    ωH = 2π * 200
    @test ωH^6 / ((0.0 - ωH^2)^2 + 0.0^2) ≈ ωH^2 rtol = 1e-14
    # and the code includes that mode: a cabin made of the rigid-body mode alone gives a finite positive p²
    r0 = run_pain_pipeline(; source = :e11, n_harmonics = 3, bpf_Hz = 200.0, trim = :bare)
    rigid = [m for m in r0.acoustic.modes if m.index == 0]
    @test length(rigid) == 1
    inp_r = PainInputs(
        r0.fuse,
        r0.prop,
        r0.structural,
        Cyl2DResult(r0.acoustic.theta0_deg, rigid, "rigid", r0.acoustic.NY, r0.acoustic.h, r0.acoustic.c0),
        r0.ff.amplitudes,
        r0.ff.phases,
        r0.ff.pts,
        r0.inputs.ΔA;
        q0_coupled = true,
    )   # q = 0 driven (Phase 93)
    p_r = tone_mean_square_pressure(inp_r, 1, ωH; q_max = 0)
    @test isfinite(p_r) && p_r > 0
end

_run_if("Eq. (8) tone pressure: scaling laws and independent re-implementation (17a, 17h, 17i)") do
    r = run_pain_pipeline(; source = :e11, n_harmonics = 3, bpf_Hz = 200.0, blocking = R2, trim = :bare)
    inp = r.inputs
    ωH = 2π * 200.0
    p2 = tone_mean_square_pressure(inp, 1, ωH)
    @test p2 > 0 && isfinite(p2)
    # p² ∝ Ψ_G ∝ amplitude²; zero amplitude gives zero; the amplitudes enter only through Ψ_G
    @test tone_mean_square_pressure(_rebuild(inp; amplitudes = 2 .* inp.amplitudes), 1, ωH) ≈ 4p2 rtol = 1e-10
    @test tone_mean_square_pressure(_rebuild(inp; amplitudes = zero(inp.amplitudes)), 1, ωH) == 0.0
    # a global phase shift changes nothing
    @test tone_mean_square_pressure(_rebuild(inp; phases = inp.phases .+ 0.9), 1, ωH) ≈ p2 rtol = 1e-10
    # f̄' = 0 for every pair gives p² = 0: structural modes with all-zero coefficients
    zero_modes =
        StructuralModes([StructuralMode(1, 200.0, true, 1.0, 1, [0.0], [2], [0.0], [0])], 1.83, 0.508, 56.6, "zero")
    @test tone_mean_square_pressure(_rebuild(inp; structural = zero_modes), 1, ωH) == 0.0
    # units Pa²: the SPL of the baseline is a plausible tone level (finite, positive)
    @test 20 < 10log10(p2 / (20e-6)^2) < 160

    # cabin mode shape scaled by s (ε_n ∝ 1/s², φ ∝ s, Φ_G ∝ s²): p² unchanged, also with trim (Eq. 77 invariant)
    s_ = 0.7
    scale_ac(ac) = AcousticMode(
        ac.index,
        ac.f_Hz_unit,
        ac.symmetric,
        ac.gen_mass_unit * s_^2,
        ac.phi_boundary .* s_,
        ac.theta_boundary_deg,
        ac.eps_n / s_^2,
        ac.phi_floor .* s_,
        ac.x_floor_unit,
        ac.theta_lo_rad,
        ac.theta_hi_rad,
        ac.x_lo_unit,
        ac.x_hi_unit,
        ac.lambda_unit,
        ac.phi_nodes,
    )
    cy2 = Cyl2DResult(
        inp.acoustic.theta0_deg,
        scale_ac.(inp.acoustic.modes),
        inp.acoustic.notes,
        inp.acoustic.NY,
        inp.acoustic.h,
        inp.acoustic.c0,
    )
    @test tone_mean_square_pressure(_rebuild(inp; acoustic = cy2), 1, ωH) ≈ p2 rtol = 1e-9
    r3 = run_pain_pipeline(; source = :e11, n_harmonics = 3, bpf_Hz = 200.0, blocking = R2, trim = :phase3)
    cy3 = Cyl2DResult(
        r3.acoustic.theta0_deg,
        scale_ac.(r3.acoustic.modes),
        r3.acoustic.notes,
        r3.acoustic.NY,
        r3.acoustic.h,
        r3.acoustic.c0,
    )
    @test tone_mean_square_pressure(_rebuild(r3.inputs; acoustic = cy3), 1, ωH) ≈
          tone_mean_square_pressure(r3.inputs, 1, ωH) rtol = 1e-9
    # structural shape scaled by s with M_r ∝ s²: f̄'²Ψ_G/M_r² and η_r'' are invariant
    st = r.structural.modes[2]
    ac = r.acoustic.modes[3]
    sst = StructuralMode(
        st.index,
        st.f_Hz,
        st.symmetric,
        st.M_r * s_^2,
        st.M_axial,
        st.C_shell .* s_,
        st.n_shell,
        st.C_floor .* s_,
        st.n_floor,
    )
    fuse = inp.fuse
    f1 = coupling_factor(ac, st, fuse)
    f2 = coupling_factor(ac, sst, fuse)
    Ψ1 = generalized_force(st, 1, inp.amplitudes, inp.phases, inp.pts, fuse; ΔA = inp.ΔA)
    Ψ2 = generalized_force(sst, 1, inp.amplitudes, inp.phases, inp.pts, fuse; ΔA = inp.ΔA)
    @test f2^2 * Ψ2 / sst.M_r^2 ≈ f1^2 * Ψ1 / st.M_r^2 rtol = 1e-10
    V, A = cabin_volume(fuse), 1.83 * (2 * 0.508 * sin(deg2rad(56.6)) + 2 * 0.508 * (π - deg2rad(56.6)))
    @test structural_loss_coupled(1.0e4, 3000.0, 2π * st.f_Hz, f2, ac.eps_n, sst.M_r, V, A) ≈
          structural_loss_coupled(1.0e4, 3000.0, 2π * st.f_Hz, f1, ac.eps_n, st.M_r, V, A) rtol = 1e-10

    # Independent re-implementation of one tone (bare cabin): direct form of Eq. (8), not multiplied out, the coupling by
    # trapezoid quadrature of Eq. (52) over the piecewise-constant boundary values, Ψ_G from the double sum of Eq. (41).
    function direct_p2(inp, H, ωH)
        fuse = inp.fuse
        a, L = fuse.a, fuse.L
        θ0 = deg2rad(fuse.theta0_deg)
        Lp = 2a * sin(θ0)
        A = L * (Lp + 2a * (π - θ0))
        V = cabin_volume(fuse)
        ρ0, c0 = inp.ρ0, inp.c0
        τML = (ρ0 * c0 * A / (2ωH))^2        # (mA/4)² τ_ML
        qtop = axial_truncation(ωH, L, c0)
        tot = 0.0
        Ψcache = Dict{Int,Float64}()
        for q = 0:qtop, ac in inp.acoustic.modes
            ωn = 2π * cabin_frequency_3d(ac, a, L, q; c0)
            εn = cabin_eps_3d(ac, q)
            ηn = inp.η_n_bare
            for st in inp.structural.modes
                PAIN.axial_coupling(q, st.M_axial) == 0 && continue
                ac.symmetric == st.symmetric || continue
                # f̄' by midpoint quadrature
                hθ = (2π - 2θ0) / 20000
                θs = [θ0 + (i - 0.5) * hθ for i = 1:20000]
                φθ(θ) = (
                    j = findlast(≤(θ), ac.theta_lo_rad);
                    j === nothing ? ac.phi_boundary[1] : ac.phi_boundary[min(j, end)]
                )
                shell =
                    ac.symmetric == st.symmetric ? sum(a * PAIN.shell_circumferential(st, θ) * φθ(θ) for θ in θs) * hθ :
                    0.0
                hx = Lp / 20000
                xs = [-Lp / 2 + (i - 0.5) * hx for i = 1:20000]
                φx(x) = (
                    u = x / a;
                    j = findlast(≤(u), ac.x_lo_unit);
                    j === nothing ? ac.phi_floor[1] : ac.phi_floor[min(j, end)]
                )
                psix(x) = sum(
                    C * (st.symmetric ? cos(n * π * x / Lp) : sin(n * π * x / Lp)) for
                    (C, n) in zip(st.C_floor, st.n_floor)
                )
                flr = ac.symmetric == st.symmetric ? sum(psix(x) * φx(x) for x in xs) * hx : 0.0
                # floor term with a plus on the raw MRP plate coefficients (NASA's corrected program, 44f 2026-10-23)
                f = PAIN.axial_coupling(q, st.M_axial) * (shell + flr) / (Lp + 2a * (π - θ0))
                ωr = 2π * st.f_Hz
                ηr = structural_loss_total(st, ωr; a, L, m = inp.m_wall, C = inp.C_struc, ρ0, c0)
                ηrpp = ρ0 * c0^2 * A^2 * εn * f^2 / (st.M_r * V) * (ηn * ωn^2) / ((ωn^2 - ωr^2)^2 + (ηn * ωn^2)^2)
                Ψ = get!(Ψcache, st.index) do
                    acc = 0.0
                    for p in inp.pts, p2_ in inp.pts
                        acc +=
                            inp.amplitudes[p.k, p.ell, H] *
                            structural_shell_psi(st, p.z, p.theta_deg, L) *
                            inp.amplitudes[p2_.k, p2_.ell, H] *
                            structural_shell_psi(st, p2_.z, p2_.theta_deg, L) *
                            cos(inp.phases[p.k, p.ell, H] - inp.phases[p2_.k, p2_.ell, H])
                    end
                    acc * inp.ΔA^2 / 2
                end
                den = ((1 - ωH^2 / ωn^2)^2 + ηn^2) * ((1 - ωH^2 / ωr^2)^2 + (ηr + ηrpp)^2)
                tot += 4c0^2 / V^2 * τML * ωH^6 * εn / ωn^4 * f^2 * Ψ / (st.M_r^2 * ωr^4) / den
            end
        end
        return tot
    end
    # skip the rigid-body mode in the direct form (1/ωn⁴ is singular there); compare on the code with that mode removed
    nz = [m for m in inp.acoustic.modes if m.index != 0]
    inp_nz = _rebuild(
        inp;
        acoustic = Cyl2DResult(
            inp.acoustic.theta0_deg,
            nz,
            inp.acoustic.notes,
            inp.acoustic.NY,
            inp.acoustic.h,
            inp.acoustic.c0,
        ),
    )
    inp_nz = PAIN._cr3813_tone_form(inp_nz)            # direct_p2 is CR-3813's Eq. (8) as printed (Phase 93)
    @test direct_p2(inp_nz, 1, ωH) ≈ tone_mean_square_pressure(inp_nz, 1, ωH) rtol = 2e-3
    # q_max: more axial modes never lower the sum (all terms positive)
    @test tone_mean_square_pressure(inp, 1, ωH; q_max = 6) ≥ tone_mean_square_pressure(inp, 1, ωH; q_max = 0)
end

_run_if("PainInputs and the trim path (17a, 17b)") do
    rb = run_pain_pipeline(; source = :e11, n_harmonics = 3, bpf_Hz = 200.0, trim = :bare)
    rt = run_pain_pipeline(; source = :e11, n_harmonics = 3, bpf_Hz = 200.0, trim = :phase3)
    @test rb.trim === :bare && rt.trim === :phase3
    @test rb.inputs.sidewall === nothing && rt.inputs.sidewall !== nothing
    @test run_pain_pipeline(; source = :e11, n_harmonics = 3, bpf_Hz = 200.0).trim === :phase3   # :auto → Phase III for e11
    @test run_pain_pipeline(; use_synthetic = true, n_harmonics = 3).trim === :bare
    @test_throws ErrorException PainInputs(
        rb.fuse,
        rb.prop,
        rb.structural,
        rb.acoustic,
        rb.ff.amplitudes,
        rb.ff.phases,
        rb.ff.pts,
        0.01;
        sidewall = rt.inputs.sidewall,
    )      # sidewall without end plates
    # insulation range: a tone above Fig. A-2 (6300 Hz) errors unless extrapolation is allowed
    inp = rt.inputs
    @test_throws ErrorException tone_mean_square_pressure(inp, 1, 2π * 7000.0)
    inpx = PainInputs(
        inp.fuse,
        inp.prop,
        inp.structural,
        inp.acoustic,
        inp.amplitudes,
        inp.phases,
        inp.pts,
        inp.ΔA;
        sidewall = inp.sidewall,
        endplates = inp.endplates,
        mech = inp.mech,
        m_wall = inp.m_wall,
        allow_extrapolation = true,
    )
    @test isfinite(tone_mean_square_pressure(inpx, 1, 2π * 7000.0; q_max = 2))
    # broadband bands above the range are dropped, not extrapolated, by default
    @test !haskey(rt.spectrum.third_octave_SPL_dB, 8000.0)
    # broadband uses τ_t of Eq. (A.22): the stack's τ_t at 1.6 kHz is a number in (0, 1]
    τ = PAIN.sidewall_tau(inp, 2π * 1600)
    @test 0 < τ ≤ 1
end

_run_if("Phase 17 regression baselines (17k, frozen 2026-10-20)") do
    base = PAIN._read_csv_numeric(data_path("baselines", "phase17_baselines.csv"))
    names = [
        split(l, ",")[1] for
        l in readlines(data_path("baselines", "phase17_baselines.csv")) if
        !startswith(l, "#") && !startswith(l, "name") && !isempty(strip(l))
    ]
    @test length(names) == length(base[:value])
    got = Dict{String,Float64}()
    for trim in (:bare, :phase3)
        # frozen 2026-10-20 in the form of that date: printed Eq. (82), CR-3813 tone sum (Phase 93 pins it)
        r = run_pain_pipeline(;
            source = :e11,
            n_harmonics = 3,
            bpf_Hz = 200.0,
            blocking = R2,
            trim = trim,
            η_r_trimmed_area = false,
        )
        inp = r.inputs
        spl17 =
            interior_spl(PAIN._cr3813_tone_form(inp); bpf_Hz = 200.0, n_harmonics = 3, broadband = false).harmonic_SPL_dB
        for H = 1:3
            got["spl_$(trim)_H$H"] = spl17[H]
            trim === :bare && for (j, st) in enumerate(inp.structural.modes)
                got["psiG_H$(H)_mode$j"] =
                    generalized_force(st, H, inp.amplitudes, inp.phases, inp.pts, inp.fuse; ΔA = inp.ΔA)
            end
        end
        if trim === :phase3
            for f in (1250.0, 1600.0, 2000.0)
                got["band_$(Int(f))"] = r.spectrum.third_octave_SPL_dB[PAIN.nearest_third_octave(
                    f,
                    collect(keys(r.spectrum.third_octave_SPL_dB)),
                )]
            end
            for H = 1:3
                got["tau_t_H$H"] = PAIN.sidewall_tau(inp, 2π * 200H)
            end
        else
            got["max_abs_fprime"] =
                maximum(abs(coupling_factor(ac, st, inp.fuse)) for ac in inp.acoustic.modes, st in inp.structural.modes)
            for ac in inp.acoustic.modes[1:6], (j, st) in enumerate(inp.structural.modes[1:8])
                got["fprime_n$(ac.index)_r$j"] = coupling_factor(ac, st, inp.fuse)
            end
        end
    end
    for (n, v) in zip(names, base[:value])
        @test got[n] ≈ v rtol = 1e-6 atol = 1e-12
    end
end

_run_if("MRP raw Ritz: regression guard of a calibrated fit (not evidence)") do
    fuse = TEST_CYLINDER
    ritz = structural_modes(fuse; hybrid = false, n_keep = 48)
    n_spec, _ = match_ritz_to_table_d1(ritz; tol_frac = 0.05)
    # k_scale, edge_factor, floor_scale were fitted by fit_mrp_to_table_d1 to maximize this same
    # count, so this only guards the fit; it is not a test of the solver.
    @test n_spec ≥ 25
    hyb = structural_modes(fuse; hybrid = true, n_keep = 32)
    # hybrid copies Table D-1 frequencies by construction (n_keep=32, sorted by D-1 index)
    @test [m.f_Hz for m in hyb.modes] == [r[2] for r in TABLE_D1_FULL]
    @test all(m -> !isempty(m.C_shell) || !isempty(m.C_floor), hyb.modes)   # Ritz shapes attached
end
