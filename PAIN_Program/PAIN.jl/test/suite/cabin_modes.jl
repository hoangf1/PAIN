# Testsets of test/runtests.jl, by subject (GitHub #10, 2026-12-26: moved here unchanged, in their order;
# the titles are the filters' names). Run through test/runtests.jl, which defines `_run_if` and the fixtures.

include(joinpath(TEST_DIR, "fig_c3_values.jl"))

_run_if(
    "CYL2D vs Table C-1 and Fig. C-3 (App. C scheme, V-CODE, criteria fixed 2026-10-20; frequency check re-stated as ratios 2026-10-21)",
) do
    cy = cyl2d_modes(56.6; n_modes = 20, NY = 10, c0 = TABLE_C1_C0)
    @test length(cy.modes) == 20
    @test issorted([m.f_Hz_unit for m in cy.modes])
    # rigid-body mode at 0 Hz (< 0.01 Hz); frequency ratios vs first non-rigid mode (index 2).
    # c0 = 341 m/s is back-solved from Table C-1 (one fitted scale), so absolute frequencies match by
    # construction; ratios carry no fitted parameter (re-stated 2026-10-21 after the result was known).
    @test abs(cy.modes[1].f_Hz_unit) < 0.01
    for i = 3:20
        @test cy.modes[i].f_Hz_unit / cy.modes[2].f_Hz_unit ≈ TABLE_C1_FREQ_HZ[i] / TABLE_C1_FREQ_HZ[2] rtol=1e-3
    end
    for i = 1:20
        @test cy.modes[i].gen_mass_unit ≈ TABLE_C1_GENMASS[i] rtol=1e-3
        @test cy.modes[i].symmetric == TABLE_C1_SYMMETRIC[i]
        @test cy.modes[i].index == i - 1
    end
    # Fig. C-3 modes 0–5 equal the printed one-decimal values (global eigenvector sign free)
    @test isempty(fig_c3_mismatches(cy))
    # Fig. C-3 row counts, crown to floor
    @test [count(k -> k[2] == n, keys(cy.modes[1].phi_nodes)) for n = 10:-1:0] == [3, 5, 6, 6, 7, 7, 7, 7, 7, 7, 6]
    # normalization: max |φ| = 1; ε_n of Eq. (C.11) is 1 for the uniform mode up to the grid error
    @test all(m -> maximum(abs, values(m.phi_nodes)) ≈ 1.0, cy.modes)
    @test cy.modes[1].eps_n ≈ (π - deg2rad(56.6) + cos(deg2rad(56.6)) * sin(deg2rad(56.6))) / TABLE_C1_GENMASS[1] rtol=1e-3
    # the node rule r ≤ 1 + 0.4h: the whole window 0.32h–0.47h gives the same modes (assumption 13a(a))
    for tol in (0.32, 0.47)
        c2 = cyl2d_modes(56.6; n_modes = 20, NY = 10, c0 = TABLE_C1_C0, node_tol = tol)
        @test all(i -> c2.modes[i].f_Hz_unit ≈ cy.modes[i].f_Hz_unit, 1:20)
    end
    # boundary data: wall points θ0..2π−θ0 ascending and mirrored; floor points ±sinθ0; limits cover them exactly
    m2 = cy.modes[3]
    θ0 = deg2rad(56.6)
    @test issorted(m2.theta_boundary_deg) && issorted(m2.x_floor_unit)
    @test m2.theta_lo_rad[1] ≈ θ0 && m2.theta_hi_rad[end] ≈ 2π - θ0
    @test m2.x_lo_unit[1] ≈ -sin(θ0) && m2.x_hi_unit[end] ≈ sin(θ0)
    @test all(m2.theta_lo_rad[2:end] .≈ m2.theta_hi_rad[1:(end-1)])
    # antisymmetric mode 1: boundary values are odd about the centerline, centerline zero
    m1 = cy.modes[2]
    @test m1.phi_boundary ≈ -reverse(m1.phi_boundary) atol=1e-12
    @test all(m1.phi_nodes[(0, n)] == 0.0 for n = 0:10)
    # a singular or non-real grid is an error that names the grid (no pseudo-inverse)
    @test_throws ErrorException cyl2d_modes(90.0; NY = 10)
    @test_throws ErrorException cyl2d_modes(56.6; NY = 9, rule = :threshold)   # the earlier node rule (0.40h)
    # ISSUE-033 (2026-11-12): NASA's own 62.6° grid (NK = 10) is solved on the real parts, as NASA's program printed modes for
    # it; the same grid under the earlier node rule, and any grid that is not NASA's for its angle, still fails the check
    @test cyl2d_modes(62.6; NY = 10).NY == 10 && cyl2d_modes(62.6).NY == 10
    @test_throws ErrorException cyl2d_modes(62.6; NY = 10, rule = :threshold)
    # search for another θ0: the next valid NY must agree within the stated change or the call errors
    @test_throws ErrorException cyl2d_modes_search(56.6; NY0 = 8)   # NY = 8 and 10 differ by more than 1 %
end

_run_if("Three-dimensional cabin modes (Eqs. C.7, C.9, C.12)") do
    cy = cyl2d_modes(56.6; n_modes = 20, NY = 10, c0 = 340.0)
    a, L = 0.508, 1.83
    m = cy.modes[2]
    # the 2-D part is at CYL2D's own 341 m/s since Phase 106 (m.f_Hz_unit is at the 340 m/s asked for above)
    f2d = m.f_Hz_unit / a * PAIN.CYL2D_C0 / 340.0
    @test PAIN.CYL2D_C0 == 341.0
    @test cabin_frequency_3d(m, a, L, 0; c0 = 340.0) ≈ f2d rtol=1e-12
    @test cabin_frequency_3d(m, a, L, 2; c0 = 340.0) ≈ sqrt(f2d^2 + (340.0 * 2 / (2L))^2) rtol=1e-12
    @test cabin_frequency_3d(m, a, L, 0; c0 = 340.0, c2d = 340.0) ≈ m.f_Hz_unit / a rtol=1e-12
    @test cabin_eps_3d(m, 0) == m.eps_n
    @test cabin_eps_3d(m, 3) == 2 * m.eps_n
    @test axial_truncation(2π * 1000.0, L, 340.0) == ceil(Int, 2 * 2π * 1000.0 * L / (π * 340.0))
    modes3 = cabin_modes_3d(cy, a, L, 3; c0 = 340.0)
    @test length(modes3) == 20 * 4
    @test issorted([x.f_Hz for x in modes3])
end

_run_if("Table D-1 shapes, all 32 modes (transcription checks, V-CODE)") do
    @test length(PAIN._D1_SHAPES) == 32
    for (i, row) in enumerate(TABLE_D1_FULL)
        sh = PAIN._D1_SHAPES[i]
        @test length(sh.C_shell) == 5 && length(sh.C_floor) == 3
        @test length(sh.n_shell) == 5 && length(sh.n_floor) == 3
        sym = row[3]
        # antisymmetric modes have no n = 0 plate term (Eq. 49)
        sym || @test all(≥(1), sh.n_floor)
    end
    @test PAIN._D1_SHAPES[1].C_shell[1] ≈ -0.06640
    @test PAIN._D1_SHAPES[2].C_floor[1] ≈ 1.42371
    @test TABLE_D1_FULL[2][2] ≈ 208.24
    @test TABLE_D1_FULL[16][2] ≈ 558.43
    @test PAIN._D1_SHAPES[32].C_shell[1] ≈ 0.44856
    # Eq. (46): ψ_s(z=L/2, θ=0) for n = 1, C = 1, symmetric is −1 (the (−1)^n factor)
    m1 = StructuralMode(1, 100.0, true, 1.0, 1, [1.0], [1], Float64[], Int[])
    @test structural_shell_psi(m1, 0.5, 0.0, 1.0) ≈ -1.0
    # Eq. (47): antisymmetric carries the leading minus: −sin(π/2)(−1)^1 sin(π/2) = +1 at θ = 90°
    m2 = StructuralMode(2, 100.0, false, 1.0, 1, [1.0], [1], Float64[], Int[])
    @test structural_shell_psi(m2, 0.5, 90.0, 1.0) ≈ 1.0
end

_run_if("Cabin mode animation (phase 36)") do
    cy = cyl2d_modes(56.6; n_modes = 20, NY = 10, c0 = TABLE_C1_C0)
    nframes = 12
    # Mode 0 uniform; node field equals cyl2d_modes (no smoothing)
    fr0 = mode_animation_frames(cy, 0; nframes = nframes, grid = 41)
    @test fr0.nframes == nframes
    @test length(fr0.frames) == nframes
    @test fr0.colour_limits[1] == -fr0.colour_limits[2]
    @test fr0.clim ≈ fr0.colour_limits[2]
    nodes0 = fr0.nodes
    for (ix, m) in enumerate(nodes0.ms), (iy, n) in enumerate(nodes0.ns)
        nodes0.mask[ix, iy] || continue
        haskey(cy.modes[1].phi_nodes, (abs(m), n)) || continue
        expected = cy.modes[1].phi_nodes[(abs(m), n)]  # mode 0 symmetric
        @test nodes0.φ[ix, iy] ≈ expected atol=1e-12
    end
    cabin_vals = [nodes0.φ[ix, iy] for ix in eachindex(nodes0.ms), iy in eachindex(nodes0.ns) if nodes0.mask[ix, iy]]
    @test !isempty(cabin_vals)
    @test maximum(abs, cabin_vals) ≈ 1.0 atol=1e-9
    @test all(isapprox(v, first(cabin_vals); atol = 1e-9) for v in cabin_vals)

    # Antisymmetric mode odd about the centreline (Table C-1 mode 1)
    fr1 = mode_animation_frames(cy, 1; nframes = nframes, grid = 41)
    @test fr1.symmetric == false
    n1 = fr1.nodes
    for (ix, m) in enumerate(n1.ms)
        m > 0 || continue
        ixm = findfirst(==(-m), n1.ms)
        ixm === nothing && continue
        for iy in eachindex(n1.ns)
            (n1.mask[ix, iy] && n1.mask[ixm, iy]) || continue
            @test n1.φ[ixm, iy] ≈ -n1.φ[ix, iy] atol=1e-12
        end
    end
    ix0 = findfirst(==(0), n1.ms)
    if ix0 !== nothing
        for iy in eachindex(n1.ns)
            n1.mask[ix0, iy] || continue
            @test abs(n1.φ[ix0, iy]) < 1e-12
        end
    end
    # Frame k: φ · cos(2π k/nframes); colour limits fixed
    for k = 0:(nframes-1)
        c = cos(2π * k / nframes)
        @test maximum(abs, filter(!isnan, vec(fr1.frames[k+1])); init = 0.0) ≤ fr1.clim + 1e-12
        # at a drawing cell that is finite in φ0, frame = φ0 * c
        for I in eachindex(fr1.φ0)
            isnan(fr1.φ0[I]) && continue
            @test fr1.frames[k+1][I] ≈ fr1.φ0[I] * c atol=1e-12
            break
        end
    end
    # Node values unchanged vs cyl2d_modes
    for ((m, n), v) in cy.modes[2].phi_nodes
        ix = findfirst(==(m), n1.ms)
        iy = findfirst(==(n), n1.ns)
        ix === nothing && continue
        @test n1.φ[ix, iy] ≈ v atol=1e-12
    end

    # Output files written
    cache = mktempdir()
    out = joinpath(cache, "mode1.gif")
    paths = render_mode_animation(out, fr1; format = :gif, axial_q = 1)
    @test isfile(paths.gif_path) && filesize(paths.gif_path) > 0
    @test isfile(paths.png_path) && filesize(paths.png_path) > 0
    @test axial_factor(1, 1.83)(0.0) ≈ 1.0
    @test axial_factor(1, 1.83)(1.83) ≈ -1.0 atol=1e-12

    # GUI fill path (offscreen Observables; no window)
    obs = make_gui_observables()
    obs["cm_mode"][] = 2.0
    obs["cm_q"][] = 0.0
    obs["cm_nframes"][] = 8.0
    obs["cm_struct_mode"][] = 1.0
    fr = fill_cabin_modes_gui!(obs)
    @test fr !== nothing
    @test startswith(String(obs["cm_status"][]), "Done")
    @test !isempty(String(obs["cm_f"][]))
    @test !isempty(String(obs["cm_Phi_G"][]))
    @test occursin("symmetric", String(obs["cm_symmetry"][])) || occursin("antisymmetric", String(obs["cm_symmetry"][]))
    @test isfile(String(obs["cm_frame_path"][]))
    @test isfile(String(obs["cm_peak_path"][]))
    @test !isempty(String(obs["cm_f_prime"][]))
    @test isfile(String(obs["cm_struct_path"][]))
    @test String(obs["cm_c0"][]) == string(TABLE_C1_C0)
    @test String(obs["cm_theta0"][]) == "56.6"
    @test String(obs["cm_NY"][]) == "10"
end

_run_if("CYL2D floor values") do
    cy = cyl2d_modes(56.6; n_modes = 6, NY = 10)
    @test all(m -> length(m.phi_floor) == length(m.x_floor_unit) == 11, cy.modes)
    @test all(m -> all(abs.(m.phi_floor) .≤ 1 + 1e-12), cy.modes)
end

_run_if("Coupling f'(n,r) Eq.(52) (V-CODE, analytic limits)") do
    θ0d = 56.6
    θ0 = deg2rad(θ0d)
    a, L = 0.508, 1.83
    fuse = FuselageGeometry(L, a, θ0d)
    Lp = 2a * sin(θ0)
    den = Lp + 2a * (π - θ0)
    θd = collect(range(θ0d, 360 - θ0d; length = 721))
    xf = collect(range(-sin(θ0), sin(θ0); length = 201))
    ac_unif = AcousticMode(1, 100.0, true, 1.0, ones(length(θd)), θd, 1.0, ones(201), xf)
    ac_cos = AcousticMode(2, 100.0, true, 1.0, cos.(deg2rad.(θd)), θd, 1.0, ones(201), xf)
    ac_anti = AcousticMode(3, 100.0, false, 1.0, sin.(deg2rad.(θd)), θd, 1.0, sin.(π * xf ./ (2sin(θ0))), xf)
    shell0 = StructuralMode(1, 200.0, true, 1.0, 1, [1.0], [0], Float64[], Int[])
    shell1 = StructuralMode(2, 200.0, true, 1.0, 1, [1.0], [1], Float64[], Int[])
    floor0 = StructuralMode(3, 200.0, true, 1.0, 1, Float64[], Int[], [1.0], [0])
    # shell n = 0, φ = 1: f' = (2/π) a(2π−2θ0)/(Lp + 2a(π−θ0))
    @test coupling_factor(ac_unif, shell0, fuse) ≈ (2 / π) * a * (2π - 2θ0) / den atol=1e-6
    # floor n = 0, φ = 1: f' = +(2/π) Lp/(Lp + 2a(π−θ0)) on the raw MRP plate coefficients (NASA's corrected
    # program, 44f 2026-10-23; CR-3813's printed minus assumed ψ_p upward)
    @test coupling_factor(ac_unif, floor0, fuse) ≈ (2 / π) * Lp / den atol=1e-6
    # shell n = 1 (ψ = −cosθ sin), φ = cosθ: f' = −(2/π) a[(π−θ0) − sin(2θ0)/2]/den
    @test coupling_factor(ac_cos, shell1, fuse) ≈ -(2 / π) * a * ((π - θ0) - sin(2θ0) / 2) / den atol=2e-3
    # trim: √τ_t scales the shell term only; the floor term is unchanged
    @test coupling_factor(ac_unif, shell0, fuse; τ_t = 0.25) ≈ 0.5 * coupling_factor(ac_unif, shell0, fuse) atol=1e-12
    @test coupling_factor(ac_unif, floor0, fuse; τ_t = 0.25) ≈ coupling_factor(ac_unif, floor0, fuse) atol=1e-12
    # symmetric against antisymmetric is zero (CR-3813 §3.5)
    @test coupling_factor(ac_anti, shell1, fuse) == 0.0
    # q = M gives zero axial coupling (Eq. 57); M = 2 against q = 0 also zero
    @test axial_coupling(1, 1) == 0.0
    @test axial_coupling(0, 2) ≈ 0.0 atol=1e-15
    @test axial_coupling(0, 1) ≈ 2 / π
    # the f' bound: no error and |f'| ≤ 1 for every Table D-1 mode against every CYL2D mode
    cy = cyl2d_modes(θ0d; n_modes = 20, NY = 10)
    sm = structural_modes_from_table_d1(; n_keep = 32)
    fm = maximum(abs(coupling_factor(ac, st, fuse)) for ac in cy.modes, st in sm.modes)
    @test fm ≤ 1.0
    # an out-of-range value raises an error instead of being clamped
    big = StructuralMode(9, 200.0, true, 1.0, 1, [50.0], [0], Float64[], Int[])
    @test_throws ErrorException coupling_factor(ac_unif, big, fuse)
end

_run_if("Table D-1 seed load (transcription check; residual 0 by construction)") do
    s = structural_modes_from_table_d1(; n_keep = 32)
    @test s.modes[1].f_Hz ≈ 188.52 atol=0.1
    @test s.modes[32].f_Hz ≈ 811.04 atol=0.1
    @test length(s.modes) == 32
    records = validate_mrp_table_d1(s; tol_frac = 0.001, label = "transcription (by construction)")
    @test all(r -> r.result == "PASS", records)
    out = joinpath(TEST_OUT, "mrp_table_d1.md")
    write_validation_record(out, records)
end
