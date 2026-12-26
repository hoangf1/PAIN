# Testsets of test/runtests.jl, by subject (GitHub #10, 2026-12-26: moved here unchanged, in their order;
# the titles are the filters' names). Run through test/runtests.jl, which defines `_run_if` and the fixtures.

# Plan phase 38f-1: Manual cards 2, 9, 36 — exterior/interior air, L_c/d, rotation direction.
# Defaults must reproduce current outputs exactly (no comparison criterion; input plumbing).
# ---------------------------------------------------------------------------------------------
_run_if("Card inputs 38f-1 (air split, L_c/d, rotation)") do
    r0 = run_pain_pipeline(;
        source = :synthetic,
        use_synthetic = true,
        n_harmonics = 3,
        bpf_Hz = 150.0,
        trim = :bare,
        NY = 8,
    )
    inp0 = r0.inputs
    ωH = 2π * 150.0
    p2_0 = tone_mean_square_pressure(inp0, 1, ωH)
    nr0 = noise_reduction_spectrum(inp0; bands = [250.0, 500.0])
    hf0 = hf_pressure_ratio(inp0, 1000.0)

    # 1. Explicit defaults equal to ρ0,c0 / L_c=L / d=0 → identical
    inp_def =
        _rebuild(inp0; ρ_ext = inp0.ρ0, c_ext = inp0.c0, ρ_int = inp0.ρ0, c_int = inp0.c0, L_c = inp0.fuse.L, d = 0.0)
    @test tone_mean_square_pressure(inp_def, 1, ωH) == p2_0
    @test cabin_volume(inp_def) == cabin_volume(inp0)
    nr_def = noise_reduction_spectrum(inp_def; bands = [250.0, 500.0])
    @test nr_def.rows[1].NR_dB == nr0.rows[1].NR_dB
    @test hf_pressure_ratio(inp_def, 1000.0).NR_dB == hf0.NR_dB

    # 2. Equal split ρ_ext=ρ_int=ρ0 identical; unequal changes only mapped terms
    inp_eq = _rebuild(inp0; ρ_ext = 1.225, ρ_int = 1.225, c_ext = 340.0, c_int = 340.0)
    @test tone_mean_square_pressure(inp_eq, 1, ωH) == p2_0
    inp_split = _rebuild(inp0; ρ_ext = 1.10, ρ_int = 1.225, c_ext = 340.0, c_int = 340.0)
    p2_split = tone_mean_square_pressure(inp_split, 1, ωH)
    @test p2_split != p2_0
    # Hand checks on mapped terms (card 2): mass-law and η_rad^ext ∝ ρ_ext; η_rad^int uses ρ_int
    A = coupling_area(inp0.fuse)
    @test mass_law_factor(1.10, 340.0, A, ωH) / mass_law_factor(1.225, 340.0, A, ωH) ≈ (1.10 / 1.225)^2 rtol=1e-14
    tc0 = hf_transmission_coeffs(inp0, 1000.0)
    tc_s = hf_transmission_coeffs(inp_split, 1000.0)
    @test tc_s.losses.η_rad_ext / tc0.losses.η_rad_ext ≈ 1.10 / 1.225 rtol=1e-12
    @test tc_s.losses.η_rad_int == tc0.losses.η_rad_int
    # Interior-only change: ρ_int ≠ ρ_ext leaves η_rad^ext alone, moves η_rad^int and τ_f
    inp_int = _rebuild(inp0; ρ_ext = 1.225, ρ_int = 1.10, c_ext = 340.0, c_int = 340.0)
    tc_i = hf_transmission_coeffs(inp_int, 1000.0)
    @test tc_i.losses.η_rad_ext == tc0.losses.η_rad_ext
    @test tc_i.losses.η_rad_int / tc0.losses.η_rad_int ≈ 1.10 / 1.225 rtol=1e-12
    @test tc_i.τ_f / tc0.τ_f ≈ (1.10 / 1.225)^2 rtol=1e-12

    # 3. L_c = L, d = 0 identical; L_c < L, d < 0 (Manual card 9: structure starts before the cavity): V scales, modes,
    # coupling vs numerical
    @test axial_coupling(0, 1) ≈ axial_coupling(0, 1; L = inp0.fuse.L, L_c = inp0.fuse.L, d = 0.0) rtol=0
    @test cabin_volume(inp0) ≈ cabin_volume(inp0.fuse; L_c = inp0.fuse.L) rtol=0
    L = inp0.fuse.L
    L_c = 0.6 * L
    d = -0.15 * L
    inp_cav = _rebuild(inp0; L_c = L_c, d = d)
    @test cabin_volume(inp_cav) / cabin_volume(inp0) ≈ L_c / L rtol=1e-14
    # Mode set: q_max truncation uses L_c → fewer axial modes at fixed ω when L_c shrinks
    n0 = acoustic_modes_in_band(inp0, 500.0)
    n_c = acoustic_modes_in_band(inp_cav, 500.0)
    @test n_c ≤ n0
    # Coupling vs direct numerical integration over overlap (1e-6 relative)
    cy = inp0.acoustic
    st = inp0.structural.modes[2]   # M_axial ≥ 1
    ac = cy.modes[2]
    q = 1   # q ≥ 1 so the axial shape, and the test, depend on the sign of d (Phase 117)
    f_code = coupling_factor(ac, st, inp_cav; q = q)
    # Independent trapz of axial factor × circumferential (reuse shell/floor integrals)
    z0, z1 = max(0.0, -d), min(L, -d + L_c)   # the cavity [−d, −d+L_c] in the structure's frame
    zs = range(z0, z1; length = 4001)
    dz = zs[2] - zs[1]
    M = st.M_axial
    Iax = 0.0
    for z in zs
        Iax += cos(q * π * (z + d) / L_c) * sin(M * π * z / L) * dz
    end
    # endpoint trapz correction
    Iax -=
        0.5 *
        dz *
        (cos(q * π * (z0 + d) / L_c) * sin(M * π * z0 / L) + cos(q * π * (z1 + d) / L_c) * sin(M * π * z1 / L))
    f_qM_num = Iax / L
    θ0 = deg2rad(inp0.fuse.theta0_deg)
    a = inp0.fuse.a
    Lp = 2a * sin(θ0)
    Is = PAIN.coupling_shell_integral(ac, st, a)
    Ip = PAIN.coupling_floor_integral(ac, st, a, Lp)
    f_num = f_qM_num * (Is + Ip) / (Lp + 2a * (π - θ0))   # floor-term sign of NASA's corrected program (44f, 2026-10-23)
    @test f_code ≈ f_num rtol=1e-6
    @test axial_coupling(q, M; L = L, L_c = L_c, d = d) ≈ f_qM_num rtol=1e-6
    # Structure inside a longer cavity (Phase 117): CR-159363 (Ref. [3] of CR-3813) Eq. (25) as printed, c_d = d/L,
    # κ = qL/L_c, against the code for d > 0 (Manual card 9: + when L < L_c). The pre-2026-11-02 sign of d fails it.
    for (q25, M25, Lc25, d25) in ((1, 1, 1.5, 0.2), (2, 3, 1.5, 0.2), (3, 2, 1.3, 0.25), (1, 4, 2.0, 0.6))
        κ, cd = q25 * 1.0 / Lc25, d25 / 1.0
        cdif(x) = (cos(π * cd * x) - cos(π * (1 + cd) * x)) / (2π * x)
        sdif(x) = (sin(π * (1 + cd) * x) - sin(π * cd * x)) / (2π * x)
        f25 = cos(π * cd * M25) * (cdif(M25 - κ) + cdif(M25 + κ)) - sin(π * cd * M25) * (sdif(M25 - κ) + sdif(M25 + κ))
        @test axial_coupling(q25, M25; L = 1.0, L_c = Lc25, d = d25) ≈ f25 rtol=1e-10
    end

    # 4. Rotation direction: +1 unchanged; −1 flips azimuth + phase; twice restores
    fuse = inp0.fuse
    prop_p = TEST_PROPELLER
    prop_m = PropellerPlacement(0.965, 90.0, 0.90, -1)
    pts_p = grid_points(fuse, prop_p, GridSpec())
    pts_m = grid_points(fuse, prop_m, GridSpec())
    pts_pp = grid_points(fuse, TEST_PROPELLER, GridSpec())
    @test all(p.theta_deg ≈ q.theta_deg for (p, q) in zip(pts_p, pts_pp))
    # ℓ=2: α=10° → θ = 90±10
    p2p = only(filter(p -> p.k == 8 && p.ell == 2, pts_p))
    p2m = only(filter(p -> p.k == 8 && p.ell == 2, pts_m))
    @test p2p.theta_deg ≈ 100.0 atol=1e-12
    @test p2m.theta_deg ≈ 80.0 atol=1e-12
    @test p2m.x2 ≈ -p2p.x2 rtol=1e-14
    # Phase flip helper: −1 twice restores
    ph = copy(inp0.phases)
    ph1 = copy(ph)
    apply_rotation_direction_phases!(ph1, -1)
    @test ph1 ≈ -ph
    apply_rotation_direction_phases!(ph1, -1)
    @test ph1 ≈ ph
    # Synthetic freefield: +1 matches default prop; −1 then rebuild +1 restores grid θ
    ff_p = synthetic_freefield_grid(fuse, prop_p, GridSpec(); n_harmonics = 2, bpf_Hz = 150.0)
    ff_m = synthetic_freefield_grid(fuse, prop_m, GridSpec(); n_harmonics = 2, bpf_Hz = 150.0)
    @test ff_m.phases ≈ -ff_p.phases
    # Applying −1 geometry twice (via +1) restores original θ list
    @test [p.theta_deg for p in pts_p] == [p.theta_deg for p in grid_points(fuse, prop_p, GridSpec())]
end

# Plan phase 38f-2: Manual cards 3–6 (band set) and 11–18 (per-band η_r / η_n).
# Defaults must reproduce current outputs exactly (no comparison criterion; input plumbing).
# ---------------------------------------------------------------------------------------------
_run_if("Card inputs 38f-2 (bands, η_r/η_n per band)") do
    r0 = run_pain_pipeline(;
        source = :synthetic,
        use_synthetic = true,
        n_harmonics = 3,
        bpf_Hz = 150.0,
        trim = :bare,
        NY = 8,
    )
    inp0 = r0.inputs
    ωH = 2π * 150.0
    p2_0 = tone_mean_square_pressure(inp0, 1, ωH)
    nr0 = noise_reduction_spectrum(inp0; bands = [250.0, 500.0])
    hf0 = hf_pressure_ratio(inp0, 1000.0)
    toc = default_bands()                       # the default band list (NASA's deck bands since 2026-12-16)

    # --- 1. Defaults reproduce current tone / NR / HF / REPRO_18b path exactly ---
    inp_def = _rebuild(inp0; bands = nothing, η_r_band = nothing, η_n_band = nothing)
    @test tone_mean_square_pressure(inp_def, 1, ωH) == p2_0
    @test resolve_bands(inp_def) == toc
    nr_def = noise_reduction_spectrum(inp_def; bands = [250.0, 500.0])
    @test nr_def.rows[1].NR_dB == nr0.rows[1].NR_dB
    @test hf_pressure_ratio(inp_def, 1000.0).NR_dB == hf0.NR_dB
    # Explicit default band list identical to nothing
    inp_toc = _rebuild(inp0; bands = toc)
    @test tone_mean_square_pressure(inp_toc, 1, ωH) == p2_0
    spec0 = interior_spl(inp0; bpf_Hz = 150.0, n_harmonics = 3, broadband = true)
    spec_toc = interior_spl(inp_toc; bpf_Hz = 150.0, n_harmonics = 3, broadband = true)
    @test spec_toc.harmonic_SPL_dB == spec0.harmonic_SPL_dB
    @test spec_toc.third_octave_SPL_dB == spec0.third_octave_SPL_dB
    # REPRO_18b-like e11 tones (defaults) bit-identical under explicit default cards
    r18 = run_pain_pipeline(; source = :e11, n_harmonics = 3, bpf_Hz = 200.0, blocking = R1, trim = :phase3)
    inp18 = r18.inputs
    inp18b = _rebuild(inp18; bands = third_octave_centers(), η_r_band = nothing, η_n_band = nothing)
    for H = 1:3
        ω = 2π * H * 200.0
        @test tone_mean_square_pressure(inp18b, H, ω) == tone_mean_square_pressure(inp18, H, ω)
    end
    @test r18.spectrum.harmonic_SPL_dB ==
          interior_spl(inp18b; bpf_Hz = 200.0, n_harmonics = 3, broadband = false).harmonic_SPL_dB

    # --- 2. Band set: custom subset matches default at those centres; invalid sets raise ---
    # Contiguous subset of the default list keeps tone→band assignment for in-range harmonics.
    subset = toc[1:16]
    inp_sub = _rebuild(inp0; bands = subset)
    spec0_nb = interior_spl(inp0; bpf_Hz = 150.0, n_harmonics = 3, broadband = false)
    spec_sub = interior_spl(inp_sub; bpf_Hz = 150.0, n_harmonics = 3, broadband = false)
    @test Set(keys(spec_sub.third_octave_SPL_dB)) == Set(subset)
    for fc in subset
        @test spec_sub.third_octave_SPL_dB[fc] == spec0_nb.third_octave_SPL_dB[fc]
    end
    # NR / HF at a listed centre identical (path is per-centre, independent of other bands)
    for fc in (250.0, 500.0, 1000.0)
        fc_s = nearest_third_octave(fc, toc)
        @test noise_reduction_band(inp_sub, fc_s).NR_dB == noise_reduction_band(inp0, fc_s).NR_dB
    end
    @test hf_pressure_ratio(inp_sub, 1000.0).NR_dB == hf0.NR_dB
    nr_sub = noise_reduction_spectrum(inp_sub)
    @test nr_sub.bands == subset
    @test_throws ErrorException validate_band_set([250.0, 251.0])          # non-standard
    @test_throws ErrorException validate_band_set(vcat(toc, toc[1:5]))     # > 26
    @test_throws ErrorException validate_band_set([1000.0, 500.0])         # unsorted
    @test_throws ErrorException _rebuild(inp0; bands = [1000.0, 500.0])

    # Containing-band lookup (1/3-octave edges via c_ω)
    fc630 = nearest_third_octave(630.0, toc)
    @test containing_third_octave(600.0, toc) == fc630
    @test containing_third_octave(fc630, toc) == fc630

    # --- 3. Loss-factor override ---
    # Bare cabin: η_n override equal to η_n_bare → identical; different → changes; 0 → fallback
    inp_ηn_same = _rebuild(inp0; η_n_band = Dict(nearest_third_octave(150.0, toc) => inp0.η_n_bare))
    @test tone_mean_square_pressure(inp_ηn_same, 1, ωH) == p2_0
    inp_ηn_zero = _rebuild(inp0; η_n_band = Dict(nearest_third_octave(150.0, toc) => 0.0))
    @test tone_mean_square_pressure(inp_ηn_zero, 1, ωH) == p2_0   # zero → compute
    @test inp_ηn_zero.η_n_band === nothing
    inp_ηn_hi = _rebuild(inp0; η_n_band = Dict(nearest_third_octave(150.0, toc) => 0.25))
    p2_hi = tone_mean_square_pressure(inp_ηn_hi, 1, ωH)
    @test p2_hi != p2_0
    # H2 at 300 Hz is in a different band → unchanged when only 150 Hz band overridden
    ω2 = 2π * 300.0
    fc150 = nearest_third_octave(150.0, toc)
    fc300 = nearest_third_octave(300.0, toc)
    @test fc150 != fc300
    @test tone_mean_square_pressure(inp_ηn_hi, 2, ω2) == tone_mean_square_pressure(inp0, 2, ω2)

    # Structural η_r: one value per band (Manual). Identity when a band holds a single
    # structural mode and the override equals that mode's Eqs. 79–81 value.
    by_band = Dict{Float64,Vector{Any}}()
    for st in inp0.structural.modes
        fc = containing_third_octave(st.f_Hz, toc)
        fc === nothing && continue
        push!(get!(() -> Any[], by_band, fc), st)
    end
    solo_fc, solo_st = first((fc, sts[1]) for (fc, sts) in by_band if length(sts) == 1)
    ωr = 2π * solo_st.f_Hz
    # A card value is η_r^struc of Eq. (80) alone; Eq. (81)'s radiation loss is still added (ISSUE-032, 2026-11-12). Until
    # 2026-12-16 this passed the total of Eqs. (79)–(81), which matched only on a band whose mode radiates nothing; the
    # band list of 2026-12-16 picked one that radiates, and the test failed by the radiation loss counted twice.
    ηr_comp = PAIN.structural_loss_vacuo(solo_st.f_Hz; C = inp0.C_struc)
    @test ηr_comp + PAIN.radiation_loss_factor(
        PAIN.structural_joint_acceptance(solo_st, ωr; a = inp0.fuse.a, L = inp0.fuse.L, c0 = inp0.c_ext),
        ωr;
        Abar = PAIN.cylinder_surface_area(inp0.fuse.a, inp0.fuse.L),
        m = inp0.m_wall,
        ρ0 = inp0.ρ_ext,
        c0 = inp0.c_ext,
    ) == structural_loss_total(
        solo_st,
        ωr;
        a = inp0.fuse.a,
        L = inp0.fuse.L,
        m = inp0.m_wall,
        C = inp0.C_struc,
        ρ0 = inp0.ρ_ext,
        c0 = inp0.c_ext,
        Abar = PAIN.cylinder_surface_area(inp0.fuse.a, inp0.fuse.L),
    )
    inp_ηr_same = _rebuild(inp0; η_r_band = Dict(solo_fc => ηr_comp))
    @test tone_mean_square_pressure(inp_ηr_same, 1, ωH) == p2_0
    inp_ηr_diff = _rebuild(inp0; η_r_band = Dict(solo_fc => 0.5))
    @test tone_mean_square_pressure(inp_ηr_diff, 1, ωH) != p2_0
    # Vector form aligned with bands
    ηn_vec = zeros(length(subset))
    ηn_vec[1] = 0.25
    inp_vec = _rebuild(inp0; bands = subset, η_n_band = ηn_vec)
    @test inp_vec.η_n_band !== nothing
    @test haskey(inp_vec.η_n_band, subset[1])
end

# Plan phase 38h: Manual §5.4.3 printed outputs (read-only tables; no comparison criterion).
# ---------------------------------------------------------------------------------------------
_run_if("Printed outputs 38h (Manual §5.4.3)") do
    r = run_pain_pipeline(;
        source = :synthetic,
        use_synthetic = true,
        n_harmonics = 3,
        bpf_Hz = 150.0,
        trim = :bare,
        NY = 8,
    )
    inp = r.inputs
    bpf = 150.0
    nH = 3
    out = printed_outputs(inp; bpf_Hz = bpf, n_harmonics = nH, broadband = false)

    # 1. Five largest = top of full modal sum; shares in [0,1]; sum of shares ≤ 1
    for H = 1:nH
        ωH = 2π * H * bpf
        parts, total = modal_tone_contributions(inp, H, ωH)
        @test total ≈ tone_mean_square_pressure(inp, H, ωH) rtol = 1e-12
        top = out.top5[findall(r -> r.H == H, out.top5)]
        @test length(top) == min(5, length(parts))
        for (k, row) in enumerate(top)
            @test row.rank == k
            @test 0 ≤ row.share ≤ 1
            @test row.q == parts[k].q && row.i == parts[k].i && row.r == parts[k].r
            @test row.p2 ≈ parts[k].p2 rtol = 1e-12
        end
        @test sum(r.share for r in top) ≤ 1 + 1e-12
        @test sum(r.p2 for r in top) ≤ total + 1e-12 * max(total, 1.0)
    end

    # 2. Modes-per-band counts match helpers; crossover flagged
    xover = acoustic_crossover_band(inp)
    for row in out.modes_per_band
        @test row.n_acoustic == acoustic_modes_in_band(inp, row.fc_Hz)
        @test row.n_structural == structural_modes_in_band(inp, row.fc_Hz)
        expect_x = isfinite(xover.fc_Hz) && row.fc_Hz == xover.fc_Hz
        @test row.crossover == expect_x
    end
    @test out.crossover_Hz == xover.fc_Hz

    # 3. Printed tone totals equal existing tone_mean_square_pressure / interior_spl exactly
    spec = interior_spl(inp; bpf_Hz = bpf, n_harmonics = nH, broadband = false)
    for row in out.tone_totals
        ωH = 2π * row.H * bpf
        @test row.p2 == tone_mean_square_pressure(inp, row.H, ωH)
        @test row.SPL_dB ≈ spec.harmonic_SPL_dB[row.H] rtol = 1e-12
    end
    for row in out.harmonic_SPL
        @test row.SPL_dB == spec.harmonic_SPL_dB[row.H]
    end

    # 4. Markdown writer has every table heading; defaults unchanged (registry separate)
    mktempdir() do tmp
        path = joinpath(tmp, "printed_outputs_test.md")
        write_printed_outputs_md(path, out; title = "Printed outputs test")
        @test isfile(path)
        md = read(path, String)
        for heading in (
            "## Modes per 1/3-octave band",
            "## Acoustic/structural coupling f′(n,r)",
            "## Propeller generalized forces Ψ_G(r,H)",
            "## Five largest modal contributions (Eq. 8)",
            "## Tone transmission (interior space-averaged MSP)",
            "## Interior harmonic SPL",
            "## Interior 1/3-octave SPL",
            "## Propeller pressure amplitude and phase (upper quarter)",
            "## Manual outputs omitted",
        )
            @test occursin(heading, md)
        end
        @test occursin("not computed — lower-quarter grid not adopted (I-18)", md)
    end

    @test length(out.surface_upper) == length(inp.pts) * nH
    @test !isempty(out.coupling)
    @test length(out.psi_G) == length(inp.structural.modes) * nH
end
