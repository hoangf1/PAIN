# Testsets of test/runtests.jl, by subject (GitHub #10, 2026-12-26: moved here unchanged, in their order;
# the titles are the filters' names). Run through test/runtests.jl, which defines `_run_if` and the fixtures.

_run_if("Metrics dBA / SIL") do
    # IEC 61672 A-weighting table values (independent of overall_dBA band)
    @test a_weight_dB(1000.0) ≈ 0.0 atol=0.1
    @test a_weight_dB(100.0) ≈ -19.1 atol=0.1
    @test a_weight_dB(200.0) ≈ -10.9 atol=0.1
    @test a_weight_dB(4000.0) ≈ 1.0 atol=0.1
    # empty bands → tones-only at exact harmonic frequencies
    spec1 = InteriorSpectrum(1000.0, [94.0], Dict{Float64,Float64}(), "hand-built")
    dBA1, _, _ = overall_dBA(spec1)
    @test dBA1 ≈ 94.0 atol=0.1
    spec2 = InteriorSpectrum(500.0, [94.0, 94.0], Dict{Float64,Float64}(), "hand-built")
    dBA2, _, _ = overall_dBA(spec2)
    expected2 = 10 * log10(10^((94 + a_weight_dB(500.0)) / 10) + 10^((94 + a_weight_dB(1000.0)) / 10))
    @test dBA2 ≈ expected2 atol=1e-9
    # non-empty bands → energy sum over bands (tones not double-counted)
    spec3 = InteriorSpectrum(1000.0, [99.0], Dict(1000.0 => 94.0), "hand-built bands")
    dBA3, _, _ = overall_dBA(spec3)
    @test dBA3 ≈ 94.0 atol=0.1
    spec4 = InteriorSpectrum(500.0, Float64[], Dict(500.0 => 94.0, 1000.0 => 94.0), "hand-built bands")
    dBA4, _, _ = overall_dBA(spec4)
    expected4 = 10 * log10(10^((94 + a_weight_dB(500.0)) / 10) + 10^((94 + a_weight_dB(1000.0)) / 10))
    @test dBA4 ≈ expected4 atol=1e-9
    r = run_pain_pipeline(; use_synthetic = true, n_harmonics = 5, bpf_Hz = 150.0)
    @test isfinite(sil_from_third_octave(r.spectrum.third_octave_SPL_dB))
    # band overall ≥ tones-only (band-centre vs exact-f weighting) within 0.5 dB,
    # and equals an independent band energy sum
    pref2 = (20e-6)^2
    p2_tones = 0.0
    for (H, spl) in enumerate(r.spectrum.harmonic_SPL_dB)
        f = H * r.spectrum.bpf_Hz
        p2_tones += pref2 * 10^((spl + a_weight_dB(f)) / 10)
    end
    tones_only = 10 * log10(p2_tones / pref2 + 1e-30)
    p2_bands = 0.0
    for (fc, spl) in r.spectrum.third_octave_SPL_dB
        (isfinite(fc) && isfinite(spl)) || continue
        p2_bands += pref2 * 10^((spl + a_weight_dB(fc)) / 10)
    end
    bands_only = 10 * log10(p2_bands / pref2 + 1e-30)
    dBA_r, _, _ = overall_dBA(r.spectrum)
    @test dBA_r ≥ tones_only - 0.5
    @test dBA_r ≈ bands_only atol=1e-9
end

_run_if("Shared source function (21, V-CODE)") do
    # n_harmonics=3, num_src_times=32 to bound runtime.
    # Pre-I-01 f1a_line_reference.csv is void (I-01); equivalence vs that file removed.
    json = example_path("aircraft_scale_hartzell.json")
    fuse = TEST_CYLINDER
    prop = PropellerPlacement(0.965, 90.0, 0.90)
    spec = GridSpec()
    nH, nsrc = 3, 32
    cfg = PAIN._load_aircraft_json(json)
    Vinf = Float64(PAIN._get(cfg.operating_point, :forward_speed_mps, 20.0))
    observers, pts = grid_observers(fuse, prop, spec; Vinf = Vinf)
    src = evaluate_propeller_source(cfg, observers; n_harmonics = nH, num_src_times = nsrc)
    # --- Echo (includes I-01 period_src / n_src) ---
    e = src.echo
    for k in (
        :Vinf,
        :vinf_substituted,
        :c0,
        :rho,
        :polar,
        :t_over_c,
        :pitch_offset_deg,
        :loads,
        :s_T,
        :s_Q,
        :num_src_times,
        :B,
        :Rhub,
        :Rtip,
        :rpm,
        :allow_static,
        :period_src,
        :n_src,
        :n_rev_src,
        :force_short_source,
    )
        @test haskey(e, k)
    end
    @test e.loads === :ccblade
    @test e.s_T == 1.0 && e.s_Q == 1.0
    @test e.n_rev_src == 2
    @test e.n_src == 2 * e.B * nsrc
    @test e.force_short_source == false

    # --- Coincidence: grid point (k=5, ell=4) vs hand-built Observer (I-02 test c) ---
    p54 = first(p for p in pts if p.k == 5 && p.ell == 4)
    i54 = findfirst(p -> p.k == 5 && p.ell == 4, pts)
    hand = [Observer(PAIN._observer_aa(fuse, prop, p54), [Vinf, 0.0, 0.0], "hand")]
    src_hand = evaluate_propeller_source(cfg, hand; n_harmonics = nH, num_src_times = nsrc)
    @test src.amplitude[i54, :] == src_hand.amplitude[1, :]
    @test src.phase[i54, :] == src_hand.phase[1, :]
    # --- All 160: finite > 0; differs from GEXT of ell=1 line ---
    ff_all = propeller_freefield_grid(json, fuse, prop, spec; n_harmonics = nH, num_src_times = nsrc)
    @test all(isfinite, ff_all.amplitudes)
    @test all(>(0), ff_all.amplitudes)
    line_a = ff_all.amplitudes[:, 1, :]
    line_p = ff_all.phases[:, 1, :]
    ωH = [2π * H * ff_all.bpf_Hz for H = 1:nH]
    gext_a, _ = extend_line_to_grid(line_a, line_p, pts; omega_H = ωH)
    rel = abs.(ff_all.amplitudes .- gext_a) ./ max.(ff_all.amplitudes, 1e-30)
    @test maximum(rel[:, 2:end, :]) > 1e-6
    # --- Static guard ---
    tmp = joinpath(tempdir(), "pain_static_guard.json")
    txt = read(json, String)
    txt2 = replace(txt, r"\"forward_speed_mps\"\s*:\s*[0-9.]+" => "\"forward_speed_mps\": 0.0")
    write(tmp, txt2)
    cfg0 = PAIN._load_aircraft_json(tmp)
    obs0, _ = grid_observers(fuse, prop, spec; Vinf = 20.0)
    src0 = @test_logs (:warn, r"Vinf") evaluate_propeller_source(cfg0, obs0; n_harmonics = 1, num_src_times = 16)
    @test src0.echo.vinf_substituted == true
    src0b = evaluate_propeller_source(cfg0, obs0; n_harmonics = 1, num_src_times = 16, allow_static = true)
    @test src0b.echo.vinf_substituted == false
    @test src0b.echo.Vinf == 0.0
    # --- ScaledLoads (25h): targets reproduced; uniform scale → amplitude × scale ---
    obs1 = observers[1:1]
    src_base = evaluate_propeller_source(cfg, obs1; n_harmonics = 1, num_src_times = 16)
    sl = ScaledLoads(2 * src_base.T, 2 * src_base.Q)
    src_sc = evaluate_propeller_source(cfg, obs1; n_harmonics = 1, num_src_times = 16, loads = sl)
    @test src_sc.T ≈ sl.T_target rtol=1e-9
    @test src_sc.Q ≈ sl.Q_target rtol=1e-9
    @test src_sc.echo.s_T ≈ 2.0 rtol=1e-9
    @test src_sc.echo.s_Q ≈ 2.0 rtol=1e-9
    @test src_sc.amplitude[1, 1] ≈ 2 * src_base.amplitude[1, 1] rtol=1e-6
    rm(tmp; force = true)
end

_run_if("F1A source span and phase origin (I-01/I-02)") do
    # Report 996-like near-field observer (plan I-01): M_t high, x/D=0, d/D=0.083.
    json = example_path("aircraft_scale_hartzell.json")
    cfg = PAIN._load_aircraft_json(json)
    Rtip = Float64(cfg.propeller.tip_radius_m)
    D = 2 * Rtip
    obs_nf = [Observer([0.0, 0.083 * D, 0.0], zeros(3), "nf_xD0")]
    nsrc = 32
    src2 = evaluate_propeller_source(
        cfg,
        obs_nf;
        n_harmonics = 3,
        num_src_times = nsrc,
        allow_static = true,
        n_rev_src = 2,
    )
    src3 = evaluate_propeller_source(
        cfg,
        obs_nf;
        n_harmonics = 3,
        num_src_times = nsrc,
        allow_static = true,
        n_rev_src = 3,
    )
    # I-01 (a): 2 rev vs 3 rev — amplitudes rtol 1e-3, phases within 0.1°
    @test all(isapprox.(src2.amplitude, src3.amplitude; rtol = 1e-3))
    for H = 1:3
        dph = rad2deg(mod(src2.phase[1, H] - src3.phase[1, H] + π, 2π) - π)
        @test abs(dph) < 0.1
    end
    # I-01 (b): force_short_source (old one-bpp span) → guard fires
    @test_throws ErrorException evaluate_propeller_source(
        cfg,
        obs_nf;
        n_harmonics = 1,
        num_src_times = nsrc,
        allow_static = true,
        force_short_source = true,
    )
    # I-02 (b): shifting the observer does not change relative kinematics here;
    # window start varies per observer, but absolute-referenced phase is stable under
    # an integer blade-pass re-sample: compare two identical observers.
    src_a = evaluate_propeller_source(cfg, obs_nf; n_harmonics = 2, num_src_times = 64, allow_static = true)
    src_b = evaluate_propeller_source(cfg, obs_nf; n_harmonics = 2, num_src_times = 64, allow_static = true)
    @test src_a.phase ≈ src_b.phase atol=1e-12

    # I-01 (c): far-field Gutin closed form on same T, Q (shared with CODE_F1A_VS_GUTIN case).
    cmp = f1a_gutin_h1_comparison(; aircraft_json = json)
    @test abs(cmp.delta_dB) ≤ 1.0
    @test cmp.ok
end

_run_if("BBN kinematics (24b, V-UNIT)") do
    # I-02 (a): after absolute phase reference, Δφ = m·B·Δψ on a hub-centred ring (static)
    # within 0.5° (frozen 23a′). Both rotation senses: sign of Δφ flips.
    json = example_path("bbn_aerocommander_tipA.json")
    cfg = PAIN._load_aircraft_json(json)
    R = 1.18
    seps = [13.3, 11.8, 10.4]
    ψ = cumsum([0.0; seps])
    r_obs = R + 0.15
    B = Int(cfg.propeller.num_blades)
    function ring_phases(sense::Int)
        # sense = +1: positive_x_rotation as in f1a_source_elements_ccblade(..., true)
        # Observer angles ψ increase in the same sense as blade rotation for +1.
        obs = [Observer([0.0, r_obs * cosd(sense * a), r_obs * sind(sense * a)], zeros(3), "ψ=$(sense*a)") for a in ψ]
        evaluate_propeller_source(cfg, obs; n_harmonics = 3, num_src_times = 64, allow_static = true)
    end
    src = ring_phases(+1)
    @test size(src.phase) == (4, 3)
    @test all(isfinite, src.phase)
    @test all(isfinite, src.amplitude)
    # Consecutive observers: Δφ = ± m·B·Δψ (sign from rotation vs azimuth convention).
    # Pick the sign from H1 of the first pair; then require that sign for all.
    dφ11 = rad2deg(mod(src.phase[2, 1] - src.phase[1, 1] + π, 2π) - π)
    sense_sign = sign(dφ11) == 0 ? 1.0 : sign(dφ11)
    for (i, Δψ) in enumerate(seps)
        for H = 1:3
            dφ = rad2deg(mod(src.phase[i+1, H] - src.phase[i, H] + π, 2π) - π)
            expect = sense_sign * H * B * Δψ
            expect = mod(expect + 180, 360) - 180
            @test abs(dφ - expect) ≤ 0.5
        end
    end
    src_rev = ring_phases(-1)
    for (i, Δψ) in enumerate(seps)
        dφ_fwd = rad2deg(mod(src.phase[i+1, 1] - src.phase[i, 1] + π, 2π) - π)
        dφ_rev = rad2deg(mod(src_rev.phase[i+1, 1] - src_rev.phase[i, 1] + π, 2π) - π)
        @test abs(dφ_fwd + dφ_rev) ≤ 1.0  # opposite observer sense → opposite Δφ
    end
end

_run_if("BBN pair convention (I-19)") do
    # Printed App. C convention: φ_b − φ_a; mic b lagging a by 30° → −30°.
    @test bbn_printed_pair_phase(0.0, -30.0) ≈ -30.0 atol=1e-12
    @test bbn_printed_pair_phase(10.0, -20.0) ≈ -30.0 atol=1e-12
    # Rigid rotating field, blades upward at fuselage (same tipA / sense as CR158919_PHASE_KINEMATICS_VS_HAND):
    # pair 4-3 printed-convention phase at H1 is negative (upper mic lags), matching
    # Table 8 positive (upward) U_c ⇒ negative printed phase.
    json = example_path("bbn_aerocommander_tipA.json")
    cfg = PAIN._load_aircraft_json(json)
    geom = (hub_x = 0.0, hub_y = 0.432, hub_lat = 1.31)
    # Fig. 1: mic 3 y=0.584 (upper), mic 4 y=0.279 (lower); pair 4-3 = lower–upper
    mics = Dict(3 => (x = 0.0, y = 0.584), 4 => (x = 0.0, y = 0.279))
    obs = Observer[]
    idx = Dict{Int,Int}()
    for loc in (3, 4)
        m = mics[loc]
        push!(obs, Observer([m.x - geom.hub_x, geom.hub_lat, m.y - geom.hub_y], zeros(3), "mic$loc"))
        idx[loc] = length(obs)
    end
    src = evaluate_propeller_source(cfg, obs; n_harmonics = 1, num_src_times = 64, allow_static = true)
    φ_printed = bbn_printed_pair_phase(rad2deg(src.phase[idx[4], 1]), rad2deg(src.phase[idx[3], 1]))
    @test φ_printed < 0
end

_run_if("Polar loader (25i, V-CODE)") do
    path = data_path("report996", "polars_forced_merged.json")
    @test isfile(path)
    ps, st = load_polar_set(path; set = :primary)
    @test length(ps.sections) == 10 && issorted(ps.t_over_c)
    @test_throws ErrorException ps(0.0, 5e5, 0.2)          # Report 996 has ten sections: a thickness is required
    # knot near α=0 at some Re,M — finite
    cl, cd = section_polar(ps, 0.07)(0.0, 5e5, 0.2)
    @test isfinite(cl) && isfinite(cd)
    # thin and thick sections differ (the old loader gave every station 16-101)
    @test section_polar(ps, 0.13)(deg2rad(2.0), 1e6, 0.4)[1] != section_polar(ps, 0.05)(deg2rad(2.0), 1e6, 0.4)[1]
    psb, stb = load_polar_set(path; set = :bracket, calibration = PAIN.R996_BRACKET_CALIBRATION)
    clb, cdb = section_polar(psb, 0.07)(0.0, 5e5, 0.2)
    # bracket multiplies primary cl by k_cl from the calibration block of tables.json (0.92264); same (α,Re,M) knot
    @test clb / cl ≈ 0.92264 rtol=1e-9
    # GitHub #8: the factors come from a named tables.json; without one, or without a factor, the set is refused
    @test_throws ErrorException load_polar_set(path; set = :bracket)
    cal = joinpath(TEST_OUT, "tables_no_kcd.json")
    write(cal, """{"calibration": {"k_cl": 0.9}}""")
    err = try
        load_polar_set(path; set = :bracket, calibration = cal)
        ""
    catch e
        sprint(showerror, e)
    end
    @test occursin("k_cd", err)
    @test stb.clamped_Re >= 0
    # a Report 996 run without station thicknesses is refused
    cfg = PAIN._r996_cfg(; beta75 = 15.0, Mt = 0.6, B = 2)
    bare = (; cfg..., propeller = Base.structdiff(cfg.propeller, NamedTuple{(:station_t_over_c,)}))
    @test_throws ErrorException ccblade_section_operating_points(bare; af = ps, allow_static = true)
    @test length(ccblade_section_operating_points(cfg; af = ps, allow_static = true).afs) ==
          length(cfg.propeller.radii_m)
end

_run_if("Polar display cases") do
    # No TN 1546 / TR 824 match for n16_507; chosen R996 section and NACA 4412 are non-empty.
    @test isempty(measured_polar_series("n16_507"))
    @test !isempty(measured_polar_series("n16_506"))
    @test !isempty(measured_polar_series("naca4412"))

    # interp_no_extrap never extrapolates.
    @test interp_no_extrap([0.4, 0.55, 0.65], [1.0, 2.0, 3.0], 0.5) ≈ 1.0 + (2.0 - 1.0) * (0.5 - 0.4) / (0.55 - 0.4)
    @test interp_no_extrap([0.4, 0.55], [1.0, 2.0], 0.3) === nothing
    @test interp_no_extrap([0.4, 0.55], [1.0, 2.0], 0.72) === nothing
    @test interp_no_extrap([0.4, 0.55], [1.0, 2.0], 0.4) ≈ 1.0
    @test interp_no_extrap([0.4, 0.55], [1.0, 2.0], 0.55) ≈ 2.0

    # Every overlaid TN 1546 Mach lies within that curve's sample range.
    for m in measured_polar_series("n16_506")
        m.kind === :cl_cd_at_M || continue
        # Rebuild curve extents from the companion :cl_vs_M entries.
        for α in m.alpha_cl
            curves = filter(x -> x.kind === :cl_vs_M && x.alpha_deg == α, measured_polar_series("n16_506"))
            @test !isempty(curves)
            c = first(curves)
            @test c.mach_lo - 1e-12 <= m.Mach <= c.mach_hi + 1e-12
            @test interp_no_extrap(c.mach, c.cl, m.Mach) !== nothing
        end
    end

    for id in ("NACA996_SECTION_POLARS_DISPLAY", "PEREIRA_SECTION_POLARS_DISPLAY")
        @test haskey(VALIDATION_CASES, id)
        @test CASE_INFO[id].category === :display
        @test CASE_INFO[id].kind === :runnable
        r = run_validation_case(id)
        @test r.verdict === :no_verdict
        panels = unique(s.panel for s in r.series)
        @test length(panels) >= 3
        @test count(s -> s.panel == 1, r.series) >= 1
        @test count(s -> s.panel == 2, r.series) >= 1
        @test count(s -> s.panel == 3, r.series) >= 1
        if id == "NACA996_SECTION_POLARS_DISPLAY"
            @test any(s -> s.panel == 4, r.series)
            @test r.inputs_echo.section == "n16_506"
            @test any(row -> startswith(row.quantity, "c_l XFOIL−TN1546"), r.table)
        end
        if id == "PEREIRA_SECTION_POLARS_DISPLAY"
            @test any(s -> s.panel == 4, r.series)
        end
        cache = PAIN._POLAR_DISPLAY_CACHE[id]
        @test !isempty(cache.measured)
        cov = polar_coverage_recount(
            cache.points;
            M_lo = cache.M_lo,
            M_hi = cache.M_hi,
            α_lo = cache.alpha_lo,
            α_hi = cache.alpha_hi,
        )
        # Per-run table n_out_M / n_out_α sum to the global recount.
        sum_M = sum(row.n_out_M for row in cache.run_rows)
        sum_α = sum(row.n_out_α for row in cache.run_rows)
        @test sum_M == cov.n_out_M
        @test sum_α == cov.n_out_α
        for row in cache.run_rows
            @test row.clamped_Re >= 0
            @test row.clamped_M >= 0
            @test row.viterna_evals >= 0
            @test row.nearest_polar >= 0
        end
        # Empty per-panel overrides leave other cases' PlotSpec behaviour unchanged.
        spec = VALIDATION_CASES[id].plot_spec
        @test !isempty(spec.panel_xlabels)
        png = plot_case(r, spec; path = joinpath(TEST_OUT, "$(r.id).png"))
        @test isfile(png)
        @test filesize(png) > 0
    end
    # Registry PlotSpecs without per-panel overrides still construct and default to empty.
    spec0 = PlotSpec(; xlabel = "x", ylabel = "y")
    @test isempty(spec0.panel_xlabels)
    @test isempty(spec0.panel_ylabels)
    @test isempty(spec0.panel_xlims)
    @test isempty(spec0.panel_ylims)
end

_run_if("Report 996 conversions + blade form (25b/25j, V-UNIT)") do
    # total_rms: two equal peak amplitudes A → √(A²) = A
    @test total_rms([2.0, 2.0]) ≈ 2.0 rtol=1e-12
    @test total_rms([√2]) ≈ 1.0 rtol=1e-12
    # p_c identity: p_c = π² p_rms / (ρ M_t² a²)
    ρ, Mt, a = 1.225, 0.60, 340.3
    p_rms = 10.0  # Pa
    pc = pressure_coefficient_pc(p_rms; ρ = ρ, M_t = Mt, a = a)
    @test pc ≈ (π^2) * p_rms / (ρ * Mt^2 * a^2) rtol=1e-12
    @test pa_to_dyne_cm2(1.0) == 10.0
    @test dyne_cm2_to_pa(10.0) == 1.0
    bf = data_path("report996", "naca_4-5-08-03", "blade_form.csv")
    @test isfile(bf)
    g = blade_form_geometry(bf; D = 1.2192, beta75_target_deg = 15.0)
    @test length(g.radii_m) == length(g.chord_m) == length(g.twist_deg)
    @test g.radii_m[1] / g.R ≈ 0.271 rtol=1e-3
    @test maximum(g.radii_m) / g.R ≤ 0.995 + 1e-9
    # β at nearest 0.75R station ≈ target (design 42.64 → shift)
    i75 = argmin(abs.(g.radii_m ./ g.R .- 0.75))
    @test g.twist_deg[i75] ≈ 15.0 atol=0.6
    obs = hub_observers(g.R, g.D; x_over_D = [-0.125, 0.125], d_over_D = 0.083, x_sign = -1.0)
    @test length(obs) == 2
    # x_sign=-1: listed x/D=-0.125 (behind in report coords) → AA +X
    @test obs[1].x[1] ≈ (-1.0) * (-0.125) * g.D rtol=1e-12
end
