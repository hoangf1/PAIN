# Testsets of test/runtests.jl, by subject (GitHub #10, 2026-12-26: moved here unchanged, in their order;
# the titles are the filters' names). Run through test/runtests.jl, which defines `_run_if` and the fixtures.

# ---------------------------------------------------------------------------------------------
# Plan phase 38a: CR-3813 §3.3 noise reduction (reverberant exterior), Eqs. (17)–(18).
# V-UNIT before any E-21/E-22 comparison; no parameter chosen from those figures.
# ---------------------------------------------------------------------------------------------
_run_if("Noise reduction Eqs. (17)–(18) (38a)") do
    cω = C_OMEGA_THIRD_OCTAVE
    @testset "helpers: closed form = band integral of resonance product" begin
        ω = 2π * 400
        ωn, ωr = 2π * 350.0, 2π * 450.0
        ηn, ηr = 0.05, 0.10
        closed = nr_band_integral_closed(ω, cω, ωn, ηn, ωr, ηr)
        quad = nr_band_integral_quad(ω, cω, ωn, ηn, ωr, ηr; N = 80_000)
        @test closed ≈ quad rtol = 1e-6
        # second pair nearer resonance
        closed2 = nr_band_integral_closed(ω, cω, 2π * 390, 0.08, 2π * 410, 0.12)
        quad2 = nr_band_integral_quad(ω, cω, 2π * 390, 0.08, 2π * 410, 0.12; N = 80_000)
        @test closed2 ≈ quad2 rtol = 1e-6
    end
    @testset "limits: η→0 finite; far from resonances small; uncoupled → 0" begin
        ω = 2π * 500
        ωn, ωr = 2π * 480.0, 2π * 520.0
        c = nr_band_integral_closed(ω, cω, ωn, 1e-12, ωr, 1e-12)
        @test isfinite(c)
        # far from both resonances → much smaller than near-resonance value
        far = nr_band_integral_closed(ω, cω, 2π * 50, 0.05, 2π * 80, 0.05)
        near = nr_band_integral_closed(ω, cω, ωn, 0.05, ωr, 0.05)
        @test abs(far) < 1e-3 * abs(near)
        # symmetry mismatch: coupling_factor → 0 ⇒ no contribution in the spectrum path
        inp = noise_reduction_test_article_inputs(; η_lining = 1.0)
        fuse = inp.fuse
        ac_s = first(m for m in inp.acoustic.modes if m.symmetric)
        st_a = first(m for m in inp.structural.modes if !m.symmetric)
        @test coupling_factor(ac_s, st_a, fuse; τ_t = 1.0, q = 0) == 0.0
    end
    @testset "η_r_cap=nothing leaves tone path unchanged" begin
        r = run_pain_pipeline(; source = :e11, n_harmonics = 3, bpf_Hz = 200.0, trim = :phase3)
        inp = r.inputs
        ωH = 2π * 200.0
        p0 = tone_mean_square_pressure(inp, 1, ωH)
        p1 = tone_mean_square_pressure(inp, 1, ωH; η_r_cap = nothing)
        @test p0 == p1
        # with a tight cap the pressure must change (cap is active)
        p_cap = tone_mean_square_pressure(inp, 1, ωH; η_r_cap = 0.15)
        @test p_cap != p0 || all(
            st -> begin
                ωr = 2π * st.f_Hz
                ηr = structural_loss_total(st, ωr; a = inp.fuse.a, L = inp.fuse.L, m = inp.m_wall, C = inp.C_struc)
                η′ = structural_loss_with_trim(ηr, ωr, inp.m_wall, trim_Cw(inp.sidewall, ωr))
                η′ ≤ 0.15 + 1e-15
            end,
            inp.structural.modes,
        )
    end
    @testset "Eq. (17)/(5) route equals Eq. (18) contribution" begin
        # One (n,r) pair: printed Eq. (17) → ⟨p_n²⟩ → ratio equals Eq. (18) term
        inp = noise_reduction_test_article_inputs(; η_lining = 1.0)
        fc = 315.0
        ω = 2π * fc
        p_bl2 = 1.0
        p_e2 = p_bl2 / 2
        fuse = inp.fuse
        a, L, ρ0, c0 = fuse.a, fuse.L, inp.ρ0, inp.c0
        A = coupling_area(fuse)
        V = cabin_volume(fuse)
        Abar = cylinder_surface_area(a, L)
        τ_t = PAIN.sidewall_tau(inp, ω)
        found = nothing
        for qq = 0:2, aac in inp.acoustic.modes, sst in inp.structural.modes
            ff = coupling_factor(aac, sst, fuse; τ_t, q = qq)
            if ff != 0 && cabin_frequency_3d(aac, a, L, qq; c0) > 0
                found = (aac, sst, qq, ff)
                break
            end
        end
        @test found !== nothing
        ac, st, q, f = found
        ωn = 2π * cabin_frequency_3d(ac, a, L, q; c0)
        ωr = 2π * st.f_Hz
        εn = cabin_eps_3d(ac, q)
        ext = true
        ξ = trim_conductance(inp.sidewall, ω, inp.m_wall; ρ0, c0, allow_extrapolation = ext)
        ξe = trim_conductance(inp.endplates, ω, Inf; ρ0, c0, allow_extrapolation = ext)
        N = acoustic_loss_modal(ac, q, ω, ωn; a, L, V, c0, ξ, ξ_e = ξe).N
        ηn = N / ωn^2
        ηr = structural_loss_total(st, ωr; a, L, m = inp.m_wall, C = inp.C_struc, ρ0, c0, Abar)
        ηrp = structural_loss_with_trim(
            ηr,
            ωr,
            inp.m_wall,
            trim_Cw(inp.sidewall, ωr; allow_extrapolation = ext);
            η_r_cap = 0.15,
        )
        ηrpp = structural_loss_coupled(N, ωn, ωr, f, εn, st.M_r, V, A; ρ0, c0)
        ηrt = ηrp + ηrpp
        j2 = structural_joint_acceptance(st, ω; a, L, c0)
        t = nr_brace(ω, cω, ωn, ηn, ωr, ηrt)
        mA4 = mass_law_factor(ρ0, c0, A, ω)
        pref17 = p_bl2 / (cω * ω) * (2π * Abar^2) / (ρ0 * V) * mA4
        curly = (2 / π) * ω^2 * ωn^2 / t.D_nr * t.brace
        Win = pref17 * εn * j2 * f^2 / st.M_r^2 * curly
        # Link printed Eq. (17) → Eq. (18): ⟨p_n²⟩ = W_in · ρ c² ω / (V ω_n²).
        # Tone Eq. 7 carries η_n/ω_n² so Eq. 5's η_n cancels; printed Eq. 17 omits that
        # free η_n and Eq. 18 matches that omission (38a report).
        p2_n = Win * ρ0 * c0^2 * ω / (V * ωn^2)
        ratio_from_17 = p2_n / p_e2
        pref18 = 8 / (cω * ω) * (Abar / V)^2 * mA4 * c0^2 * ω^3
        ratio_18 = pref18 * εn * j2 * f^2 / (st.M_r^2 * t.D_nr) * t.brace
        @test ratio_from_17 ≈ ratio_18 rtol = 1e-9
        @test isfinite(ηn) && ηn > 0
    end
    @testset "CR3813_FIGE21_E22_NR_VS_PAIN_AND_MEAS case runs; verdict follows the counts" begin
        @test validation_case_runnable("CR3813_FIGE21_E22_NR_VS_PAIN_AND_MEAS")
        r = run_validation_case("CR3813_FIGE21_E22_NR_VS_PAIN_AND_MEAS")
        @test !isempty(r.table)
        @test !isempty(r.series)
        @test r.verdict === :no_verdict && PAIN.underlying_verdict(r) in (:met, :not_met)   # diagnostic since Phase 135f
        n_nasa = r.inputs_echo.n_nasa
        n_nasa_ok = r.inputs_echo.n_nasa_ok
        n_e22 = r.inputs_echo.n_e22
        n_e22_ok = r.inputs_echo.n_e22_ok
        expect = (n_nasa_ok / max(n_nasa, 1) ≥ 0.75) && (n_e22_ok / max(n_e22, 1) ≥ 0.75)
        @test (PAIN.underlying_verdict(r) === :met) == expect
        @test occursin("crossover", r.reason)
        @test occursin("80", r.reason)
    end
end

# Plan phase 38b: CR-3813 §3.2 high-frequency tone Eqs. (11)–(16) and crossover.
# V-UNIT before any REPRO_18b :auto comparison; no parameter chosen from NASA tones.
# ---------------------------------------------------------------------------------------------
_run_if("High-frequency tones Eqs. (11)–(16) (38b)") do
    cω = C_OMEGA_THIRD_OCTAVE
    @testset "E[g] closed form = band integral (1e-8 relative)" begin
        ωH = 2π * 1000.0
        Δω = cω * ωH
        for η̄ in (0.02, 0.05, 0.10, 0.20)
            closed = expected_g_closed(ωH, η̄, Δω)
            quad = expected_g_quad(ωH, η̄, Δω; N = 200_000)
            @test closed ≈ quad rtol = 1e-8
        end
        # π-limit when η̄ ω_H ≪ Δω (atan(x)→π/2; x=Δω/(ηω_H)=2.32e7 at η=1e-8 → |rel|≪1e-6)
        η_small = 1e-8
        @test expected_g_closed(ωH, η_small, Δω) ≈ expected_g_pi(ωH, η_small, Δω) rtol = 1e-6
    end
    @testset "Eq. (13) Monte-Carlo mean → expected value (large N, small η)" begin
        # Dense band (N_n ≥ 10), seeded uniform draws of ω_n, ω_r. Tolerance from
        # sampling error: SE = σ/√N_mc; allow 5·SE relative to the closed-form mean.
        # Use a real blocked grid (e11) so Ψ_G indexing matches the points.
        r = run_pain_pipeline(; source = :e11, n_harmonics = 3, bpf_Hz = 200.0, trim = :bare)
        bare = PainInputs(
            r.inputs.fuse,
            r.inputs.prop,
            r.inputs.structural,
            r.inputs.acoustic,
            r.inputs.amplitudes,
            r.inputs.phases,
            r.inputs.pts,
            r.inputs.ΔA;
            η_n_bare = 0.01,
        )
        xover = acoustic_crossover_band(bare; rule = :ten_modes)
        # Prefer the ten-mode crossover band (has ≥10 acoustic modes); if no structural modes
        # there, step up through 1/3-oct centres until both counts are positive.
        fc = xover.fc_Hz
        band = modes_in_tone_band(bare, 2π * fc)
        for fc_try in third_octave_centers()
            fc_try < xover.fc_Hz && continue
            b_try = modes_in_tone_band(bare, 2π * fc_try)
            if length(b_try.ac_list) ≥ 10 && length(b_try.st_list) ≥ 1
                fc, band = fc_try, b_try
                break
            end
        end
        ωH = 2π * fc
        N_n, N_r = length(band.ac_list), length(band.st_list)
        @test N_n ≥ 10 && N_r ≥ 1
        H = 1
        losses = band_average_loss_factors(bare, ωH, band)
        η̄_n, η̄_r = losses.η̄_n, losses.η̄_r
        @test isfinite(η̄_n) && isfinite(η̄_r) && η̄_n > 0 && η̄_r > 0
        Egn = expected_g_closed(ωH, η̄_n, band.Δω)
        Egr = expected_g_closed(ωH, η̄_r, band.Δω)
        ρ0, c0 = bare.ρ0, bare.c0
        V = cabin_volume(bare.fuse)
        A = coupling_area(bare.fuse)
        τ_t = PAIN.sidewall_tau(bare, ωH)
        Q_H = 4 * (c0 / V)^2 * mass_law_factor(ρ0, c0, A, ωH) * ωH^6   # no τ_t; barred f̄'
        sum_nr = 0.0
        for mn in band.ac_list, mr in band.st_list
            f = coupling_factor(mn.ac, mr.st, bare.fuse; τ_t, q = mn.q)
            f == 0 && continue
            Ψ = generalized_force(mr.st, H, bare.amplitudes, bare.phases, bare.pts, bare.fuse; ΔA = bare.ΔA)
            sum_nr += mn.εn * f^2 * Ψ / mr.st.M_r^2
        end
        expect = (Q_H / ωH^8) * Egn * Egr * sum_nr
        # Seeded LCG (no Random.jl dep in the test env): u ← (a u + c) mod 2^64 → [0,1)
        rng_state = Ref(UInt64(38_002))
        next_u01() =
            (rng_state[] = 0x5851_f42d_4c95_7f2d * rng_state[] + 0x1405_7b7e_f767_814f; (rng_state[] >>> 11) * 0x1p-53)
        N_mc = 400
        lo, hi = band.lo, band.hi
        samples = Vector{Float64}(undef, N_mc)
        ωn = Vector{Float64}(undef, N_n)
        ωr = Vector{Float64}(undef, N_r)
        for k = 1:N_mc
            for i = 1:N_n
                ωn[i] = lo + (hi - lo) * next_u01()
            end
            for j = 1:N_r
                ωr[j] = lo + (hi - lo) * next_u01()
            end
            samples[k] = tone_eq13_sample(bare, H, ωH, ωn, ωr)
        end
        μ = sum(samples) / N_mc
        σ = sqrt(sum((s - μ)^2 for s in samples) / max(N_mc - 1, 1))
        se = σ / sqrt(N_mc)
        rel_tol = max(5 * se / max(abs(expect), 1e-30), 1e-3)
        @test μ ≈ expect rtol = rel_tol
    end
    @testset "default :eq8 reproduces current tone results exactly" begin
        r = run_pain_pipeline(; source = :e11, n_harmonics = 3, bpf_Hz = 200.0, trim = :phase3)
        inp = r.inputs
        for H = 1:3
            ωH = 2π * H * 200.0
            p8 = tone_mean_square_pressure(inp, H, ωH)
            pair = tone_mean_square_pressure_pair(inp, H, ωH; tone_model = :eq8)
            @test pair.p2 == p8
            @test pair.p2_eq8 == p8
            @test pair.model === :eq8
        end
        # interior_spl default matches the previous Eq. (8)-only spectrum
        spec_default = interior_spl(inp; bpf_Hz = 200.0, n_harmonics = 3, broadband = false)
        @test spec_default.tone_model === :eq8
        @test spec_default.harmonic_SPL_dB == spec_default.harmonic_SPL_eq8_dB
        for H = 1:3
            ωH = 2π * H * 200.0
            p8 = tone_mean_square_pressure(inp, H, ωH)
            @test spec_default.harmonic_SPL_dB[H] ≈ 10 * log10(p8 / (20e-6)^2 + 1e-30)
            @test r.spectrum.harmonic_SPL_dB[H] ≈ spec_default.harmonic_SPL_dB[H]
        end
        # stored baselines (phase 17) still match under default tone_model
        base = PAIN._read_csv_numeric(data_path("baselines", "phase17_baselines.csv"))
        names = [
            split(l, ",")[1] for
            l in readlines(data_path("baselines", "phase17_baselines.csv")) if
            !startswith(l, "#") && !startswith(l, "name") && !isempty(strip(l))
        ]
        got = Dict{String,Float64}()
        for trim in (:bare, :phase3)
            rr = run_pain_pipeline(;
                source = :e11,
                n_harmonics = 3,
                bpf_Hz = 200.0,
                blocking = R2,
                trim = trim,
                η_r_trimmed_area = false,
            )
            spl17 =
                interior_spl(PAIN._cr3813_tone_form(rr.inputs); bpf_Hz = 200.0, n_harmonics = 3, broadband = false).harmonic_SPL_dB
            for H = 1:3
                got["spl_$(trim)_H$H"] = spl17[H]   # baselines frozen in the 2026-10-20 form (Phase 93)
            end
        end
        for (n, v) in zip(names, base[:value])
            startswith(n, "spl_") || continue
            @test got[n] ≈ v rtol = 1e-6 atol = 1e-12
        end
    end
    @testset "crossover band ≥10 rule (test article + synthetic)" begin
        inp = noise_reduction_test_article_inputs(; η_lining = 0.5)
        xover = acoustic_crossover_band(inp; rule = :ten_modes)
        println("38b crossover (test article): fc=$(round(xover.fc_Hz; digits=1)) Hz, n_modes=$(xover.n_modes)")
        @test xover.n_modes ≥ 10
        @test isfinite(xover.fc_Hz)
        @test xover.rule === :ten_modes
        # every lower band has fewer than 10
        bands = third_octave_centers()
        for fc in bands
            fc ≥ xover.fc_Hz && break
            @test acoustic_modes_in_band(inp, fc) < 10
        end
        # 43a: default rule is Manual card 10 volume formula
        xvol = acoustic_crossover_band(inp)  # default :volume
        @test xvol.rule === :volume
        f_vol = volume_crossover_frequency_Hz(inp)
        @test xvol.f_Hz ≈ f_vol
        @test xvol.fc_Hz == containing_third_octave(f_vol, bands)
        println("43a volume crossover: f=$(round(f_vol; digits=1)) Hz → band $(xvol.fc_Hz) Hz")
        # synthetic resonance list: 10 modes clustered at 500 Hz → first band with ≥10 is ~500 Hz
        synth_f = [500.0 * (1 + 0.01 * (k - 5.5) / 5) for k = 1:10]
        synth_count(fc) = begin
            ω = 2π * fc
            lo, hi = ω * (1 - cω / 2), ω * (1 + cω / 2)
            count(f -> lo ≤ 2π * f ≤ hi, synth_f)
        end
        first_ge10 = nothing
        for fc in bands
            if synth_count(fc) ≥ 10
                first_ge10 = fc
                break
            end
        end
        @test first_ge10 !== nothing
        @test abs(first_ge10 - 500.0) / 500.0 < 0.05
        @test synth_count(first_ge10) ≥ 10
        for fc in bands
            fc ≥ first_ge10 && break
            @test synth_count(fc) < 10
        end
        # card-10 override
        over = PainInputs(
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
            crossover_band_Hz = 1000.0,
        )
        @test resolve_crossover_Hz(over) == 1000.0
    end
end

# Plan phase 38c: CR-3813 §3.3 HF broadband Eqs. (19)–(23) as printed.
# V-UNIT before any Fig. E-9 / E-21 comparison; no parameter chosen from those figures.
# ---------------------------------------------------------------------------------------------
_run_if("HF broadband Eqs. (19)–(23) (38c)") do
    @testset "Limits of Eqs. (20)–(23): closed-form stack" begin
        # Hand values (SI): A_t=2, A′=0, S=5, ᾱ=0.4, τ_t=0.25, τ_f=0.01, τ_R=0.02
        # → τ=0.03; Eq.23 (A′=0): ⟨p_e²⟩/⟨p_i²⟩ = ᾱ S/(τ_t τ A_t) = 2/(0.25·0.03·2) = 400/3
        A_t, A′, S = 2.0, 0.0, 5.0
        ᾱ, τ_t, τ_f, τ_R = 0.4, 0.25, 0.01, 0.02
        τ = τ_f + τ_R
        ratio = (ᾱ * S + (τ_f + τ_R * 1.0) * A′) / (τ_t * τ * A_t + τ * A′)
        @test ratio ≈ (0.4 * 5) / (0.25 * 0.03 * 2) atol = 1e-12
        @test ratio ≈ 400 / 3 atol = 1e-12
        NR = 10 * log10(ratio)
        @test NR ≈ 10 * log10(400 / 3) atol = 1e-12
        # Eq. (20) with a known sum: τ_f = (32/π) ρ² (Ā/m²) Σ[j²]²
        ρ, Ā, m, sum_j2sq = 1.225, 10.0, 3.23, 1.0e-6
        τ_f20 = (32 / π) * ρ^2 * (Ā / m^2) * sum_j2sq
        @test τ_f20 ≈ (32 / π) * (1.225)^2 * (10 / 3.23^2) * 1e-6 rtol = 1e-12
        # Bare limit A_t=0, τ_t=1: ratio = (ᾱ S + [τ_f+τ_R η̄_r/η_rad] A′)/(τ A′)
        A_t2, A′2 = 0.0, 2.0
        η̄_r, η_rad = 0.05, 0.02
        ratio_bare = (ᾱ * S + (τ_f + τ_R * (η̄_r / η_rad)) * A′2) / (1.0 * τ * A_t2 + τ * A′2)
        @test ratio_bare ≈ (0.4 * 5 + (0.01 + 0.02 * 2.5) * 2) / (0.03 * 2) rtol = 1e-12
    end
    @testset "Energy/reciprocity: η̄_r large → τ_R→0; p² positive finite 1–4 kHz" begin
        inp = noise_reduction_test_article_inputs(; η_lining = 0.5)
        # Artificial large structural loss via η_r_cap does not force τ_R→0; instead
        # check the analytic limit: η̄_r → ∞ ⇒ τ_R → 0, and with A′=0,
        # ⟨p_i²⟩ = (⟨p_bl²⟩/2) · τ_t τ_f A_t / (ᾱ S) ≥ 0.
        for fc in (1000.0, 1250.0, 1600.0, 2000.0, 2500.0, 3150.0, 4000.0)
            tc = hf_transmission_coeffs(inp, fc)
            @test tc.τ_f ≥ 0 && isfinite(tc.τ_f)
            @test tc.τ_R ≥ 0 && isfinite(tc.τ_R)
            @test tc.τ ≈ tc.τ_f + tc.τ_R
            # Large η̄_r limit of the printed τ_R formula
            τ_R_big =
                (2 * tc.band.n_r * π^2 * tc.c0 * tc.losses.η_rad_ext * tc.losses.η_rad_int) / (tc.ρ0 * tc.ω * 1e6) *
                (4 * tc.ρ0 * tc.c0 / tc.Abar)
            @test τ_R_big < 1e-6 || τ_R_big < 1e-3 * max(tc.τ_R, 1e-30)
            p2 = hf_broadband_band_p2(inp, fc, 1.0)
            @test p2 ≥ 0 && isfinite(p2)
            pr = hf_pressure_ratio(inp, fc)
            @test pr.ratio > 0 && isfinite(pr.ratio)
            @test pr.NR_dB > -Inf && isfinite(pr.NR_dB)
        end
    end
    @testset "default :surrogate reproduces current T2 results exactly" begin
        r = run_pain_pipeline(; source = :e11, n_harmonics = 5, bpf_Hz = 200.0, blocking = R2)
        inp = r.inputs
        spec_def = interior_spl(inp; bpf_Hz = 200.0, n_harmonics = 5, broadband = true)
        spec_surr = interior_spl(
            inp;
            bpf_Hz = 200.0,
            n_harmonics = 5,
            broadband = true,
            broadband_model = :surrogate,
            bb_j2_scale = 0.5,
        )
        @test spec_def.third_octave_SPL_dB == spec_surr.third_octave_SPL_dB
        # Match pipeline spectrum (also default :surrogate)
        for (b, v) in r.spectrum.third_octave_SPL_dB
            @test spec_def.third_octave_SPL_dB[b] ≈ v atol = 1e-12
        end
        # Surrogate T2 case numbers unchanged vs evaluate_T2 on default spectrum
        t2_pipe = evaluate_T2(r.spectrum)
        t2_def = evaluate_T2(spec_def)
        @test length(t2_pipe) == length(t2_def)
        for (a, b) in zip(t2_pipe, t2_def)
            @test a.result == b.result
            @test a.notes == b.notes
        end
    end
    # Phase 150e (2026-11-11): T2_EQ19 retired as a case (exterior broadband not measured above 1250 Hz)

end

# Plan phase 38e: Fig. E-15 total structural loss factor η_r′ (V-EXP info, no pass mark).
# ---------------------------------------------------------------------------------------------
_run_if("E-15 structural loss η_r′ (38e)") do
    @testset "CR3813_FIGE15_WALL_LOSS_VS_MEAS case runs; table non-empty" begin
        @test validation_case_runnable("CR3813_FIGE15_WALL_LOSS_VS_MEAS")
        res = run_validation_case("CR3813_FIGE15_WALL_LOSS_VS_MEAS")
        @test !isempty(res.table)
        @test !isempty(res.series)
        @test res.verdict === :no_verdict
        @test res.inputs_echo.η_T == 1.0
        @test res.inputs_echo.η_r_cap == 0.15
        @test occursin("η_r′", res.inputs_echo.quantity) || occursin("η_r'", res.inputs_echo.quantity)
        println("38e CR3813_FIGE15_WALL_LOSS_VS_MEAS: ", res.reason)
    end
end
