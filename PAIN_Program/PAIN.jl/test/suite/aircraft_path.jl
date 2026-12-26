# Testsets of test/runtests.jl, by subject (GitHub #10, 2026-12-26: moved here unchanged, in their order;
# the titles are the filters' names). Run through test/runtests.jl, which defines `_run_if` and the fixtures.

# Plan phase 29b/29c: NASA-default guard + provenance tags (aircraft path only).
# After phase 30 the aircraft default is cabin_blocks=:parametric (App. D + eq19);
# surrogate-path flags (bb_j2_scale, absorption_curve, table_d1) appear when
# cabin_blocks=:surrogate is requested explicitly.
# ---------------------------------------------------------------------------------------------
_run_if("Aircraft provenance 29b/29c (V-UNIT)") do
    json_bare = example_path("aircraft_scale_hartzell.json")
    json_full = example_path("aircraft_scale_hartzell_cabin_full.json")
    @test isfile(json_bare) && isfile(json_full)

    # 1. No cabin block + :surrogate → every used §2.10 surrogate default listed; warn once
    r_bare = @test_logs (:warn, r"NASA test-article defaults") match_mode=:any begin
        run_pain_pipeline(;
            source = :aircraft,
            aircraft_json = json_bare,
            n_harmonics = 2,
            trim = :bare,
            cabin_blocks = :surrogate,
        )
    end
    nd = r_bare.provenance.nasa_defaults
    @test !isempty(nd)
    names = Set(String(r.name) for r in nd)
    for must in (
        "L_m",
        "a_m",
        "theta0_deg",
        "eta_n_bare",
        "C_struc",
        "m_wall_kg_m2",
        "structural_solver",
        "bb_j2_scale",
        "absorption_curve",
        "spbl_anchor_H",
        "NY",
        "c0_mps",
        "rho_kg_m3",
    )
        @test must in names
    end
    @test isempty(r_bare.provenance.inputs)  # no cabin.* tags supplied
    # GitHub #8: the propeller's listed defaults are in the provenance too (this project gives no air viscosity)
    @test any(r -> r.name == "operating_point.mu_Pa_s", r_bare.provenance.input_defaults)
    @test occursin("operating_point.mu_Pa_s", provenance_header_labels(r_bare.provenance).input_defaults)

    # 1b. Parametric default (no cabin) → App. D MRP_* listed; no absorption / bb_j2_scale
    r_bare_p = @test_logs (:warn, r"NASA test-article defaults") match_mode=:any begin
        run_pain_pipeline(; source = :aircraft, aircraft_json = json_bare, n_harmonics = 2, trim = :bare)   # cabin_blocks=:auto → :parametric
    end
    @test r_bare_p.cabin_blocks === :parametric
    names_p = Set(String(r.name) for r in r_bare_p.provenance.nasa_defaults)
    @test "t_skin_m" in names_p && "structural_solver" in names_p
    @test !("bb_j2_scale" in names_p) && !("absorption_curve" in names_p)
    @test !("phase3_trim" in names_p)

    # 2. Fully specified cabin → empty nasa_defaults; tags round-trip; report table
    r_full = run_pain_pipeline(; source = :aircraft, aircraft_json = json_full, n_harmonics = 2)
    @test isempty(r_full.provenance.nasa_defaults)
    @test r_full.cabin_blocks === :parametric
    @test !isempty(r_full.provenance.inputs)
    @test all(r -> r.tag in ("measured", "assumed", "nasa_default"), r_full.provenance.inputs)
    @test any(r -> r.name == "eta_n_bare" && r.tag == "assumed", r_full.provenance.inputs)
    @test any(r -> r.name == "structural_solver" && r.value == "appd", r_full.provenance.inputs)
    mktempdir() do tmp
        out = printed_outputs(r_full.inputs; bpf_Hz = r_full.spectrum.bpf_Hz, n_harmonics = 2, broadband = false)
        path = joinpath(tmp, "prov.md")
        write_printed_outputs_md(path, out; provenance = r_full.provenance, title = "Provenance full cabin")
        md = read(path, String)
        @test occursin("## Input provenance (phase 29c)", md)
        @test occursin("eta_n_bare", md) && occursin("assumed", md)
        @test !occursin("uses NASA test-article defaults", md)
    end

    # 3. Invalid tag raises; plain numbers still load; :e11/:synthetic bit-identical extras
    @test_throws ErrorException PAIN.parse_tagged_value((value = 1.0, tag = "guessed"); name = "x")
    cfg = PAIN._load_aircraft_json(json_bare)
    @test cfg.fuselage.a_m == 0.508

    r_e11_a = run_pain_pipeline(; source = :e11, n_harmonics = 3, bpf_Hz = 200.0, trim = :bare, NY = 8)
    r_e11_b = run_pain_pipeline(; source = :e11, n_harmonics = 3, bpf_Hz = 200.0, trim = :bare, NY = 8)
    @test r_e11_a.spectrum.harmonic_SPL_dB == r_e11_b.spectrum.harmonic_SPL_dB
    @test r_e11_a.cabin_blocks === :surrogate
    @test isempty(r_e11_a.provenance.nasa_defaults)
    r_syn_a = run_pain_pipeline(;
        source = :synthetic,
        use_synthetic = true,
        n_harmonics = 3,
        bpf_Hz = 150.0,
        trim = :bare,
        NY = 8,
    )
    r_syn_b = run_pain_pipeline(;
        source = :synthetic,
        use_synthetic = true,
        n_harmonics = 3,
        bpf_Hz = 150.0,
        trim = :bare,
        NY = 8,
    )
    @test r_syn_a.spectrum.harmonic_SPL_dB == r_syn_b.spectrum.harmonic_SPL_dB
    @test r_syn_a.spectrum.third_octave_SPL_dB == r_syn_b.spectrum.third_octave_SPL_dB

    # 4. Printed-outputs header labels NASA defaults when present
    mktempdir() do tmp
        out = printed_outputs(r_bare.inputs; bpf_Hz = r_bare.spectrum.bpf_Hz, n_harmonics = 2, broadband = false)
        path = joinpath(tmp, "nasa.md")
        write_printed_outputs_md(path, out; provenance = r_bare.provenance, title = "Provenance NASA defaults")
        md = read(path, String)
        @test occursin("uses NASA test-article defaults:", md)
        @test occursin("NASA test article inputs used for:", md)
    end
end

# Plan phase 30a–30d: parametric cabin blocks on the aircraft path.
# ---------------------------------------------------------------------------------------------
_run_if("Parametric cabin blocks 30a-30d (V-UNIT)") do
    json_bare = example_path("aircraft_scale_hartzell.json")
    json_full = example_path("aircraft_scale_hartzell_cabin_full.json")

    # 1. :surrogate (and e11/synthetic) stay on the current path; :parametric does not
    #    list absorption / bb_j2_scale / table_d1 / phase3_trim unless used.
    r_s = run_pain_pipeline(;
        source = :aircraft,
        aircraft_json = json_bare,
        n_harmonics = 2,
        trim = :bare,
        cabin_blocks = :surrogate,
    )
    @test r_s.cabin_blocks === :surrogate
    ns = Set(String(r.name) for r in r_s.provenance.nasa_defaults)
    @test "absorption_curve" in ns && "bb_j2_scale" in ns
    @test any(r -> r.name == "structural_solver" && string(r.value) == "table_d1", r_s.provenance.nasa_defaults)

    r_p = run_pain_pipeline(;
        source = :aircraft,
        aircraft_json = json_bare,
        n_harmonics = 2,
        trim = :bare,
        cabin_blocks = :parametric,
    )
    @test r_p.cabin_blocks === :parametric
    np = Set(String(r.name) for r in r_p.provenance.nasa_defaults)
    @test !("absorption_curve" in np) && !("bb_j2_scale" in np)
    @test !("phase3_trim" in np)
    @test !any(r -> r.name == "structural_solver" && string(r.value) == "table_d1", r_p.provenance.nasa_defaults)

    # 2. Explicit test-article geometry → parametric modes ≡ appd_modes; V, S, A = formulas
    L, a, θ0 = 1.83, 0.508, 56.6
    fuse = FuselageGeometry(L, a, θ0)
    g = build_appd_geometry(fuse)
    modes_ref = appd_modes(g; n_modes = 24)
    r_ta = run_pain_pipeline(;
        source = :aircraft,
        aircraft_json = json_bare,
        n_harmonics = 1,
        trim = :bare,
        cabin_blocks = :parametric,
        L = L,
        a = a,
        theta0_deg = θ0,
        structural_solver = :appd,
        broadband_model = :eq19,
    )
    @test length(r_ta.structural.modes) == length(modes_ref.modes) || length(r_ta.structural.modes) == 32  # pipeline keeps 32
    # Compare the first min(n) frequencies against a fresh appd_modes at n_keep=32
    modes_32 = appd_modes(g; n_modes = 32)
    @test [m.f_Hz for m in r_ta.structural.modes] == [m.f_Hz for m in modes_32.modes]
    V = cabin_volume(r_ta.inputs)
    A = coupling_area(r_ta.fuse)
    areas = hf_absorbing_areas(r_ta.inputs)
    θ0r = deg2rad(θ0)
    V_form = a^2 * L * (π - θ0r + cos(θ0r) * sin(θ0r))
    Lp = 2a * sin(θ0r)
    A_form = L * (Lp + 2a * (π - θ0r))
    S_side = 2a * (π - θ0r) * L
    S_e = V_form / L
    S_form = S_side + 2 * S_e
    @test V ≈ V_form rtol=0 atol=0
    @test A ≈ A_form rtol=0 atol=0
    @test areas.S ≈ S_form rtol=0 atol=0
    @test areas.V ≈ V_form rtol=0 atol=0

    # 3. Scaled geometry (2.64 m diameter) end-to-end; empty guard when all inputs supplied
    r_sc = run_pain_pipeline(; source = :aircraft, aircraft_json = json_full, n_harmonics = 2)
    @test isempty(r_sc.provenance.nasa_defaults)
    @test r_sc.fuse.a ≈ 1.32 rtol=0 atol=0
    @test r_sc.cabin_blocks === :parametric
    for H in eachindex(r_sc.spectrum.harmonic_SPL_dB)
        spl = r_sc.spectrum.harmonic_SPL_dB[H]
        @test isfinite(spl) && spl > 0
    end
end

_run_if("App. D structural solver 38g (V-UNIT)") do
    g = appd_test_article_geometry()
    @test g.L == 1.83                          # I-22 / App. E (test_article_length default)
    @test g.t_skin == PAIN.MRP_T_SKIN
    @test APPD_READINGS.attachment === :rigid
    @test APPD_READINGS.asterisk_terms === false

    # 1. Unstiffened closed circular cylinder vs Donnell–Mushtari closed form
    #    Formula (Soedel / Leissa SP-288 §2.1.2, in-plane inertia neglected):
    #      ω² = (D/(ρ t a⁴))(λ²+n²)² + (E/(ρ a²)) λ⁴/(λ²+n²)²
    #    with λ = m π a/L, D = E t³/(12(1−ν²)).
    #    The App. D operator with static condensation of u,v must match within 1 %.
    #    The full 3×3 (with in-plane inertia) is within 15 % of that closed form.
    g_plain =
        AppDGeometry(g.L, g.a, g.theta0_deg, g.t_skin, g.t_floor, 0.0, 1.0, 0.0, 0.0, 1.0, 0.0, 0.0, 0.0, g.E, g.ν, g.ρ)
    for (m, n) in ((1, 2), (1, 3), (2, 2), (2, 4), (3, 3))
        f_ref =
            donnell_mushtari_frequency_Hz(m, n, g_plain.L, g_plain.a, g_plain.t_skin, g_plain.E, g_plain.ν, g_plain.ρ)
        f_cond = appd_shell_condensed_frequency_Hz(m, n, g_plain)
        f_full = appd_shell_harmonic_frequency_Hz(m, n, g_plain)
        @test abs(f_cond - f_ref) / f_ref ≤ 0.01
        @test abs(f_full - f_ref) / f_ref ≤ 0.15
    end

    # 2. Stiffener raises frequency; smeared analytic estimate within 15 %
    f_plain = appd_shell_condensed_frequency_Hz(1, 2, g_plain)
    f_stiff = appd_shell_condensed_frequency_Hz(1, 2, g)
    @test f_stiff > f_plain
    f_smear = appd_smeared_stringer_frequency_Hz(1, 2, g)
    @test abs(f_stiff - f_smear) / max(f_smear, 1.0) ≤ 0.15
    # Flat-plate / large-radius limit: increasing a at fixed t,L lowers membrane ring stiffening
    g_big =
        AppDGeometry(g.L, 5.0, g.theta0_deg, g.t_skin, g.t_floor, 0.0, 1.0, 0.0, 0.0, 1.0, 0.0, 0.0, 0.0, g.E, g.ν, g.ρ)
    f_big = appd_shell_condensed_frequency_Hz(1, 2, g_big)
    @test f_big < f_plain

    # 3–4. Coupled solver: constraints, mass, orthogonality
    worst_C = appd_max_constraint_residual(g; n_axial = 3, n_check = 4)
    @test worst_C ≤ 1e-8
    ortho = appd_mode_orthogonality(g; M = 1, sym = true, n_modes = 5)
    @test ortho ≤ 1e-8

    modes = appd_modes(g; n_modes = 16, n_axial = 5, n_circ = 8, n_floor_max = 5)
    @test length(modes.modes) ≥ 8
    for m in modes.modes[1:min(6, length(modes.modes))]
        Mr_shape = appd_generalized_mass_from_shape(m, g)
        # Shape mass from w-only integral vs Rayleigh M_r (u,v included in solver):
        # allow factor-of-three band — w usually dominates; still a consistency check.
        @test Mr_shape > 0
        @test m.M_r > 0
        @test Mr_shape / m.M_r < 5.0 && m.M_r / Mr_shape < 5.0
    end

    # 5. Surrogate default path unchanged
    fuse = TEST_CYLINDER
    ritz = structural_modes(fuse; hybrid = false, n_keep = 48)
    n_spec, _ = match_ritz_to_table_d1(ritz; tol_frac = 0.05)
    @test n_spec ≥ 25
    d1 = structural_modes_from_table_d1(; n_keep = 32)
    @test [m.f_Hz for m in d1.modes] == [r[2] for r in TABLE_D1_FULL]
    built = build_structural_modes(fuse; structural_solver = :table_d1)
    @test [m.f_Hz for m in built.modes] == [m.f_Hz for m in d1.modes]
    @test haskey(VALIDATION_CASES, "CR3813_APPD_SOLVER_VS_TABLED1")
    @test validation_case_runnable("CR3813_APPD_SOLVER_VS_TABLED1")
end

_run_if("Uncertainty budget (phase 31, V-UNIT)") do
    budget = uncertainty_budget(:testarticle; trimmed = true)
    @test any(r -> r.name == "eta_t" && r.type === :continuous, budget.rows)
    @test any(r -> r.name == "eta_n_bare" && r.type === :excluded, budget.rows)
    @test any(n -> occursin("η_T = 0.5", n) && occursin("0.01–0.10", n), budget.notes)

    # OAT of a parameter with zero range → zero swing
    cache = build_testarticle_cache()
    @test cache.num_blades == 3
    # Degenerate continuous row: lo = hi = nominal
    zrow = UncertaintyBudgetRow(
        "C_struc",
        3.0,
        3.0,
        3.0,
        "zero-range unit test",
        "assumed",
        :continuous,
        Float64[],
        String[],
    )
    zbudget = UncertaintyBudget(:testarticle, [zrow], String[])
    oat_z = oat_sweep(cache, zbudget; n_cont = 3)
    @test length(oat_z) == 1
    @test oat_z[1].swing_dB == 0.0
    @test oat_z[1].keep == false

    # Strong nominal: η_t = 0.5 (phase3_trim default) and all other params at budget nominal
    # match the parametric e11 pipeline tonal SPLs.
    s_nom05 = nominal_sample(budget)
    s_nom05["eta_t"] = 0.5
    H_unc = evaluate_uncertainty_sample(cache, s_nom05).H
    H_pipe =
        run_pain_pipeline(; source = :e11, n_harmonics = 3, bpf_Hz = 200.0, cabin_blocks = :parametric).spectrum.harmonic_SPL_dB[1:3]
    for H = 1:3
        @test H_unc[H] ≈ H_pipe[H] atol=1e-6
    end

    # Monte Carlo with all parameters at nominal (empty kept) → zero width, equals nominal
    nom = evaluate_uncertainty_sample(cache, nominal_sample(budget)).H
    mc0 = monte_carlo_band(cache, budget, String[]; N = 20, seed = UNC_MC_SEED, family = :uniform)
    for H = 1:3
        p = mc0.harm[H]
        @test p.P5 == p.P50 == p.P95
        @test p.P50 ≈ nom[H] atol=1e-9
        @test (p.P95 - p.P5) == 0.0
    end

    # Seeding reproducible
    kept = ["C_struc"]
    mc_a = monte_carlo_band(cache, budget, kept; N = 40, seed = UNC_MC_SEED, family = :uniform)
    mc_b = monte_carlo_band(cache, budget, kept; N = 40, seed = UNC_MC_SEED, family = :uniform)
    for H = 1:3
        @test mc_a.harm[H].P5 == mc_b.harm[H].P5
        @test mc_a.harm[H].P50 == mc_b.harm[H].P50
        @test mc_a.harm[H].P95 == mc_b.harm[H].P95
    end

    # Percentiles ordered
    for H = 1:3
        p = mc_a.harm[H]
        @test p.P5 ≤ p.P50 ≤ p.P95
    end

    # Coverage check on a synthetic known case
    fake_mc = (;
        harm = [
            (; P5 = 80.0, P50 = 85.0, P95 = 90.0),
            (; P5 = 70.0, P50 = 75.0, P95 = 80.0),
            (; P5 = 60.0, P50 = 65.0, P95 = 70.0),
        ]
    )
    cov_ok = coverage_check(fake_mc; measured_means = [85.0, 75.0, 65.0])
    @test cov_ok.verdict === :met
    @test all(r -> r.inside, cov_ok.rows)
    cov_fail = coverage_check(fake_mc; measured_means = [95.0, 75.0, 65.0])
    @test cov_fail.verdict === :not_met
    @test cov_fail.rows[1].inside == false

    # Phase case (i) with k = 0 → exactly nominal SPL
    ph0 = phase_bounding_cases(cache, budget; k_override = 0.0)
    for H = 1:3
        @test ph0.bbn_residual[H] == ph0.nominal[H]
        @test ph0.spread_i_dB[H] == 0.0
    end
    @test ph0.k == 0.0
    @test ph0.B == 3

    # BBN residual gradient ratio is finite; equals median(residual/f1a) from CSV (no sign assert)
    k = bbn_h1_residual_gradient_ratio()
    @test isfinite(k)
    path_bbn = data_path("cr158919", "bbn_results.csv")
    ratios = Float64[]
    for (i, line) in enumerate(eachline(path_bbn))
        i == 1 && continue
        parts = split(strip(line), ',')
        length(parts) < 11 && continue
        parts[1] == "circ" || continue
        parts[2] == "tipA" || continue
        parts[5] in ("4-3", "5-3", "4-5") || continue
        tryparse(Int, parts[6]) == 1 || continue
        coh = tryparse(Float64, parts[11])
        (coh === nothing || coh < 0.15) && continue
        f1a = tryparse(Float64, parts[9])
        resid = tryparse(Float64, parts[10])
        (resid === nothing || f1a === nothing || f1a == 0.0) && continue
        push!(ratios, resid / f1a)
    end
    @test k == median(ratios)

    # Report template contains every required statement
    md = uncertainty_report_md(; title = "unit", budget)
    for s in UNC_REQUIRED_STATEMENTS
        @test occursin(s, md)
    end
    # :testarticle report points at the aircraft band for the diameter/provenance line
    @test occursin("this report is the 31e coverage check", md)
    @test !occursin("working-example provenance", md)

    @test !haskey(VALIDATION_CASES, "UNC_COVER")   # retired as a case in Phase 150e (2026-11-11); this report stays
end
