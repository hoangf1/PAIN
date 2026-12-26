# Unit tests: src/geometry.jl (Phase 64). Hand values from the User Manual pp. 8–9 grid relations.
@testset "test_article_length / override" begin
    L0 = PAIN.test_article_length()
    @test L0 == PAIN.TEST_ARTICLE_L_DEFAULT == 1.83
    @test !PAIN.test_article_length_overridden()
    @test PAIN.with_test_article_length(() -> PAIN.test_article_length(), 1.803) == 1.803
    @test PAIN.test_article_length() == L0 && !PAIN.test_article_length_overridden()   # restored
    @test PAIN.set_test_article_length!(1.9) == 1.9 && PAIN.test_article_length_overridden()
    @test PAIN.reset_test_article_length!() == 1.83 && !PAIN.test_article_length_overridden()
    @test_throws ErrorException PAIN.with_test_article_length(() -> error("x"), 1.7)
    @test PAIN.test_article_length() == 1.83                                         # restored after an error
end
@testset "PropellerPlacement" begin
    p = PAIN.PropellerPlacement(0.965, 90, 0.662)
    @test p.rotation_direction == 1 && p.z_p == 0.662
    @test PAIN.PropellerPlacement(1.0, 90.0, 0.5, -1).rotation_direction == -1
    @test_throws ErrorException PAIN.PropellerPlacement(1.0, 90.0, 0.5, 2)
end
@testset "grid_points" begin
    fuse = TEST_CYLINDER
    prop = PAIN.PropellerPlacement(0.965, 90.0, 0.662)
    pts = PAIN.grid_points(fuse, prop, PAIN.GridSpec())
    @test length(pts) == 160
    Δ = π * 0.508 / 18
    for p in pts
        α = (p.ell - 1) * π / 18
        @test p.x1 ≈ (0.965 - 0.508) + 0.508 * (1 - cos(α)) atol = 1e-12
        @test p.x2 ≈ -0.508 * sin(α) atol = 1e-12
        @test p.x3 ≈ Δ * (8 - p.k) atol = 1e-12
        @test p.z ≈ 0.662 - Δ * (8 - p.k) atol = 1e-12        # z_k = z_p − x₃ (Manual p. 9)
        @test p.theta_deg ≈ 90 + rad2deg(α) atol = 1e-10
        @test 0 ≤ p.z ≤ fuse.L                                 # the grid lies on the cylinder
    end
    @test_logs PAIN.grid_points(fuse, prop, PAIN.GridSpec())                          # on the cylinder: no warning
    # a grid longer than the cabin (a = 1.32 m: 15 × πa/18 = 3.45 m > L) warns with the count off the cylinder
    @test_logs (:warn, r"80 of 160 grid points lie off the cylinder") PAIN.grid_points(
        PAIN.FuselageGeometry(1.83, 1.32, 56.6),
        PAIN.PropellerPlacement(1.777, 90.0, 0.90),
    )
    pm = PAIN.grid_points(fuse, PAIN.PropellerPlacement(0.965, 90.0, 0.662, -1))
    @test pm[2].theta_deg ≈ 90 - 10 atol = 1e-10
    @test pm[2].x2 ≈ 0.508 * sind(10) atol = 1e-12
end
@testset "incidence_angle_deg" begin
    fuse = TEST_CYLINDER
    prop = PAIN.PropellerPlacement(0.965, 90.0, 0.662)
    @test PAIN.incidence_angle_deg(fuse, prop, 90.0, 0.662) ≈ 0 atol = 1e-6          # normal incidence below the hub
    # axial offset d on ℓ = 1: tan γ = d / (r_p − a)
    @test PAIN.incidence_angle_deg(fuse, prop, 90.0, 0.662 + 0.457) ≈ 45.0 atol = 1e-9
    @test PAIN.incidence_angle_deg(fuse, prop, 90.0, 0.2) ≈ PAIN.incidence_angle_deg(fuse, prop, 90.0, 1.124) atol =
        1e-9  # symmetric
end

# Phase 120 (2026-11-03): floor angle θ₀ from the floor height or width, and the auto value (printed aircraft nearest in radius)
@testset "floor angle and auto θ₀" begin
    # θ from the bottom centreline: a floor through the axis is 90°, a floor a/2 above the bottom is 60°
    @test floor_angle_deg(1.0; floor_height = 1.0) ≈ 90.0
    @test floor_angle_deg(1.0; floor_width = 2.0) ≈ 90.0
    @test floor_angle_deg(1.0; floor_height = 0.5) ≈ 60.0
    @test floor_angle_deg(2.0; floor_width = 2sqrt(3)) ≈ 60.0
    @test floor_angle_deg(1.0; floor_height = 1.5) ≈ 120.0
    @test_throws ErrorException floor_angle_deg(1.0)
    @test_throws ErrorException floor_angle_deg(1.0; floor_width = 2.5)
    @test auto_floor_angle(0.508).theta0_deg == 56.6
    @test auto_floor_angle(0.725).theta0_deg == 50.0     # Commander 695A (Phase 121): Merlin IVC, a = 0.84 m
    @test auto_floor_angle(1.25).theta0_deg == 62.6      # 2.5 m fuselage -> CR-172428 small diameter
    @test auto_floor_angle(1.345).theta0_deg == 62.6     # Dash 8-400 class, 2.69 m
    @test auto_floor_angle(1.6).theta0_deg == 73.7
end
@testset "grid coverage check (ISSUE-053, option 2)" begin
    # NASA's test article: 16 × 10 grid at πa/18 and 10°, k_p = 8, z_p = 0.662 m
    fuse = TEST_CYLINDER
    prop = PropellerPlacement(0.965, 90.0, 0.662)
    spec = GridSpec(16, 10, 8, 10.0)
    dz = π * 0.508 / 18
    # what is covered: z(k) = z_p − dz (k_p − k) ± dz/2, inside 0…L; 90° round
    A = zeros(16, 10, 2)
    A[8, 1, :] .= 1.0                     # pressure only at the peak: nothing outside to add
    c = grid_coverage(fuse, prop, spec, A)
    @test c.arc_deg == 90.0 && c.z_hi ≈ 0.662 + 8.5dz && c.z_lo == 0.0 && c.covered_m ≈ c.z_hi
    @test all(==(0.0), c.rise_dB) && !c.warn
    # the forward cell reaches the cabin's front (0.662 − 7.5 dz < 0): only the aft end and the last line are open
    @test [e.name for e in c.edges] == ["aft (k = 16)", "last line (ℓ = 10, 90°)"]
    # a uniform field: the rise is the skin beyond the open edges over the grid's area (hand value)
    U = grid_coverage(fuse, prop, spec, ones(16, 10, 1))
    aft = (1.83 - (0.662 + 8dz) - dz / 2) * 10dz
    line = deg2rad(180 - 90 - 5) * 0.508 * (0.662 + 8.5dz)
    @test U.edges[1].area_m2 ≈ aft && U.edges[2].area_m2 ≈ line && all(e -> e.level_dB == [0.0], U.edges)
    @test U.rise_dB[1] ≈ 10log10(1 + (aft + line) / (160dz^2)) && U.warn && occursin("ISSUE-053", U.message)
    # a last line at 180° and a grid past both ends of the cabin leave no open edge
    @test isempty(grid_coverage(fuse, prop, GridSpec(16, 19, 8, 10.0), ones(16, 19, 1)).edges[2:end]) &&
          grid_coverage(fuse, prop, GridSpec(16, 19, 8, 10.0), ones(16, 19, 1)).edges[1].name == "aft (k = 16)"
    full = grid_coverage(fuse, prop, GridSpec(30, 19, 8, 10.0), ones(30, 19, 1))
    @test isempty(full.edges) && !full.warn && full.covered_m ≈ 1.83 && occursin("no open edge", full.message)
    # The issue's test: a long, wide cabin whose field falls off slowly along it warns (a 22.7 m cabin of 2.64 m
    # diameter, the synthetic 1/R field, blocked as a run blocks it) ...
    lf = FuselageGeometry(22.7, 1.32, 56.6)
    lp = PropellerPlacement(2.2, 90.0, 6.0)
    sp = GridSpec(16, 10, 8, 10.0)
    bl = PAIN.apply_blocking(PAIN.synthetic_freefield_grid(lf, lp, sp; n_harmonics = 3), lf, lp)
    lc = grid_coverage(lf, lp, sp, bl.amplitudes)
    @test lc.warn && maximum(lc.rise_dB) ≥ GRID_EDGE_RISE_DB
    # ... and NASA's test article, run as the validation cases run it, does not
    r = run_pain_pipeline(; source = :e11, n_harmonics = 3, bpf_Hz = 200.0)
    @test !r.grid_coverage.warn && r.grid_coverage.covered_m < 1.83
end
@testset "grid growth, opt-in (ISSUE-053, option 1)" begin
    # one step on NASA's test article: the aft end and the last line are open; 4 stations aft (5.2 steps of room),
    # 3 lines (to 120°), none forward (the first cell reaches the cabin's front); the propeller keeps station 8
    fuse = TEST_CYLINDER
    prop = PropellerPlacement(0.965, 90.0, 0.662)
    s1 = grid_growth_step(
        PainSettings(),
        grid_coverage(fuse, prop, GridSpec(16, 10, 8, 10.0), ones(16, 10, 1)),
        fuse,
        prop,
    )
    @test (s1.grid_k_max, s1.grid_k_p, s1.grid_ell_max) == (20, 8, 13) && s1.grid_step_deg == 10.0 && !s1.grid_auto_grow
    # nothing left to grow: the grid past both ends and at 180°
    @test grid_growth_step(
        PainSettings(),
        grid_coverage(fuse, prop, GridSpec(30, 19, 8, 10.0), ones(30, 19, 1)),
        fuse,
        prop,
    ) === nothing
    # forward growth keeps the propeller's station: a long cabin with the propeller 6 m from its front
    lf = FuselageGeometry(22.7, 1.32, 56.6)
    lp = PropellerPlacement(2.2, 90.0, 6.0)
    s2 = grid_growth_step(PainSettings(), grid_coverage(lf, lp, GridSpec(16, 10, 8, 10.0), ones(16, 10, 1)), lf, lp)
    @test (s2.grid_k_max, s2.grid_k_p, s2.grid_ell_max) == (24, 12, 13)
    # the run: off (the default) is the run as before; on, the long cabin's warning is answered by extending the grid
    # (the synthetic field's fall-off scales with k_max, so this checks the mechanism, not convergence)
    kw = (; source = :synthetic, L = 22.7, a = 1.32, r_p = 2.2, z_p = 6.0, n_harmonics = 3)
    r0 = run_pain_pipeline(; kw...)
    @test r0.grid_growth === nothing && r0.grid_coverage.warn && r0.grid_spec == GridSpec(16, 10, 8, 10.0)
    seen = Tuple{Int,Int}[]
    r1 = run_pain_pipeline(;
        settings = PainSettings(grid_auto_grow = true),
        on_grid_step = (i, s) -> push!(seen, (i, s.grid_k_max)),
        kw...,
    )
    g = r1.grid_growth
    @test g.steps == 3 &&
          !r1.grid_coverage.warn &&
          (g.settings.grid_k_max, g.settings.grid_k_p, g.settings.grid_ell_max) == (40, 20, 19)
    @test seen == [(1, 24), (2, 32), (3, 40)]                   # each step reported before it runs
    @test r1.grid_spec == GridSpec(40, 19, 20, 10.0) && size(r1.inputs.amplitudes)[1:2] == (40, 19)   # the run's own grid
    @test occursin("Grid grown 3 times", g.message) &&
          occursin("the coverage check passes", g.message) &&
          occursin("grid_k_max = 40, grid_k_p = 20, grid_ell_max = 19", g.message)
    # given a run the check already passes on, _grow_grid makes no step and says why
    g0 = PAIN._grow_grid(r1, g.settings, kw).grid_growth
    @test g0.steps == 0 && g0.settings == g.settings && occursin("not grown (the coverage check passes)", g0.message)
    # NASA's printed field cannot be extended
    r2 = run_pain_pipeline(;
        settings = PainSettings(grid_auto_grow = true),
        source = :e11,
        n_harmonics = 3,
        bpf_Hz = 200.0,
    )
    @test r2.grid_growth.steps == 0 && occursin("printed 16 × 10", r2.grid_growth.message)
end
