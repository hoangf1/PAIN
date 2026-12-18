# Unit tests: src/mode_animation.jl (Phase 64; Phase 63 structural frames). Display only: the tests
# check that frames carry the node values unchanged, are periodic, and that renders are written.
@testset "acoustic mode frames" begin
    @test PAIN.axial_factor(2, 2.0)(0.5) ≈ cos(π / 2) atol = 1e-15
    res = PAIN.cyl2d_c1_for_display()
    @test res.c0 == PAIN.TABLE_C1_C0 && res.NY == 10 && length(res.modes) == 20
    ma = first(m for m in res.modes if !m.symmetric)
    k = first(kk for kk in keys(ma.phi_nodes) if kk[1] > 0)
    @test PAIN._phi_half(ma, k...) == ma.phi_nodes[k] && isnan(PAIN._phi_half(ma, 999, 0))
    @test PAIN._phi_full(ma, -k[1], k[2]) == -ma.phi_nodes[k]
    nodes = PAIN._full_section_nodes(res, ma)
    ix = findfirst(==(k[1]), nodes.ms)
    iy = findfirst(==(k[2]), nodes.ns)
    @test nodes.φ[ix, iy] == ma.phi_nodes[k] && nodes.mask[ix, iy]                  # node values unchanged
    i0 = findfirst(==(0), nodes.ms)
    @test all(nodes.φ[i0, j] == 0 for j in eachindex(nodes.ns) if nodes.mask[i0, j])  # antisymmetric centreline
    xs, ys, φd = PAIN._interpolate_drawing_field(nodes; grid = 21)
    @test length(xs) == 21 && size(φd) == (21, 21)
    @test maximum(abs, filter(!isnan, φd)) ≤ maximum(abs, filter(!isnan, nodes.φ)) + 1e-12   # bilinear: no overshoot
    nm = PAIN._nodal_mask([1.0 0.01; NaN -0.5])
    @test nm == Bool[0 1; 0 0]
    fr = PAIN.mode_animation_frames(res, 3; nframes = 8, grid = 21)
    v = .!isnan.(fr.φ0)
    @test fr.frames[1][v] ≈ fr.φ0[v]
    @test fr.frames[5][v] ≈ -fr.φ0[v]                                                 # half period: sign flip
    @test fr.fig_c3 == PAIN.FIG_C3_PRINTED_ROWS[4] &&
          PAIN.mode_animation_frames(res, 9; nframes = 2, grid = 11).fig_c3 === nothing
    @test_throws ErrorException PAIN.mode_animation_frames(res, 20)
    @test_throws ErrorException PAIN.mode_animation_frames(res, 1; nframes = 0)
    o = PAIN._cabin_outline(deg2rad(56.6); nθ = 5)
    @test o.wall_x[1] ≈ sind(56.6) && o.wall_y[3] ≈ 1 && o.floor_y == fill(-cosd(56.6), 2)
    @test startswith(PAIN._fig_c3_text(PAIN.FIG_C3_PRINTED_ROWS[1]), "Fig. C-3 printed") &&
          occursin("modes 0–5", PAIN._fig_c3_text(nothing))
    d = joinpath(UNIT_OUT, "unit_anim")
    mkpath(d)
    ps = PAIN.render_mode_frame_pngs(d, PAIN.mode_animation_frames(res, 2; nframes = 2, grid = 11))
    @test length(ps) == 2 && all(p -> filesize(p) > 0, ps)
    g = PAIN.render_mode_animation(joinpath(d, "m2.gif"), PAIN.mode_animation_frames(res, 2; nframes = 2, grid = 11))
    @test all(p -> isfile(p) && filesize(p) > 0, g)
    rm(d; recursive = true)
end
@testset "structural mode display and frames (Phase 63)" begin
    fuse = PAIN.FuselageGeometry(1.83, 0.508, 56.6)
    st = PAIN.structural_modes_from_table_d1().modes[3]
    disp = PAIN.structural_mode_display(st, fuse; nz = 5, nθ = 7, nx = 3)
    @test disp.shell_ψ[4, 3] ≈ PAIN.structural_shell_psi(st, disp.z[3], disp.theta_deg[4], fuse.L)
    @test disp.floor_ψ[2, 3] ≈ PAIN.structural_floor_psi(st, disp.z[3], 0.0, fuse.L, 2 * 0.508 * sind(56.6)) atol =
        1e-12
    ac = PAIN.cyl2d_modes(56.6).modes[4]
    cd = PAIN.coupling_display(ac, st, fuse)
    @test cd.f_prime == PAIN.coupling_factor(ac, st, fuse) && cd.structural_index == st.index
    fr = PAIN.structural_mode_frames(st, fuse; nframes = 12)
    @test fr.ring[1] != fr.ring[4]                                                    # frames move
    @test all(fr.ring[k][2] ≈ fr.ring[12-k+2][2] for k = 2:12)                   # cos(2πk/n) = cos(2π(n−k)/n)
    # quarter period: undeformed cross-section (cos = 0)
    x4, y4, _, yf4 = fr.ring[4]
    θs = range(deg2rad(56.6), 2π - deg2rad(56.6); length = 181)
    @test x4 ≈ 0.508 .* sin.(θs) atol = 1e-12
    @test yf4 ≈ fill(-0.508 * cosd(56.6), length(yf4)) atol = 1e-12
    @test maximum(abs, hypot.(fr.ring[1][1], fr.ring[1][2]) .- 0.508) ≤ 0.12 * 0.508 + 1e-12   # amplitude cap
    @test fr.fields[7] ≈ -fr.fields[1]
    @test_throws ErrorException PAIN.structural_mode_frames(st, fuse; nframes = 1)
    d = joinpath(UNIT_OUT, "unit_struct")
    mkpath(d)
    ps = PAIN.render_structural_frame_pngs(d, PAIN.structural_mode_frames(st, fuse; nframes = 2))
    @test length(ps) == 2 && all(p -> filesize(p) > 0, ps) && read(ps[1]) != read(ps[2])
    p1 = PAIN.render_structural_mode_png(joinpath(d, "disp.png"), disp)
    @test filesize(p1) > 0
    rm(d; recursive = true)
    @test isdir(PAIN.mode_animation_cache_dir())
end
@testset "own-window player command (Phase 151, 2026-11-11; 3D with the wall mode 2026-12-18)" begin
    c = PAIN.mode_window_cmd(7, 2)
    @test isfile(PAIN.mode_window_script()) && endswith(PAIN.mode_window_script(), "cabin_mode_window.jl")
    @test c.exec[(end-3):end] == [PAIN.mode_window_script(), "7", "2", "1"]     # the script, mode, axial order, wall mode
    @test PAIN.mode_window_cmd(7, 2, 5).exec[end] == "5"
    @test any(startswith(a, "--project=") && isfile(joinpath(a[11:end], "Project.toml")) for a in c.exec)
    @test occursin("using GLMakie", read(PAIN.mode_window_script(), String))
end

# 2026-12-18 (author: "i would like 3d similar to how nastran does their animations"): the 3D shapes and frames
@testset "3D mode shapes: cabin and wall, against independent values" begin
    cy = PAIN.cyl2d_c1_for_display()
    a, L = 0.508, PAIN.test_article_length()
    θ0 = deg2rad(cy.theta0_deg)
    # mode 0 is the uniform mode (Fig. C-3 prints 1.0 at every node): every surface reads 1 at q = 0
    u = PAIN.cabin_mode_3d(cy, 0; q = 0, nx = 8, nθ = 24, nr = 6)
    @test all(s -> all(abs.(s.P) .≈ 1), u.surfaces)
    # the geometry: the wall on radius a, the floor at −a cos θ0, the caps at the cabin's ends
    m3 = PAIN.cabin_mode_3d(cy, 3; q = 1, nx = 9, nθ = 31, nr = 7)
    w = m3.surfaces.wall
    @test all(hypot.(w.Y, w.Z) .≈ a) && all(m3.surfaces.floor.Z .≈ -a * cos(θ0))
    @test all(m3.surfaces.cap0.X .== 0) && all(m3.surfaces.capL.X .≈ L)
    @test all(hypot.(m3.surfaces.cap0.Y, m3.surfaces.cap0.Z) .≤ a + 1e-9) &&
          all(m3.surfaces.cap0.Z .≥ -a * cos(θ0) - 1e-9)
    # Eq. (C.9): the far cap is the near cap times cos(qπ) = −1 at q = 1; at mid-length the wall is zero
    @test m3.surfaces.capL.P ≈ -m3.surfaces.cap0.P
    @test maximum(abs, w.P[5, :]) < 1e-12                                  # x = L/2 of 9 stations: cos(π/2) = 0
    @test m3.f_Hz ≈ PAIN.cabin_frequency_3d(cy.modes[4], a, L, 1; c0 = cy.c0)
    @test !any(isnan, w.P) && !any(s -> any(isnan, s.P), m3.surfaces)
    # the point evaluator: a node's own value at the node, nothing outside the cabin
    nodes = PAIN._full_section_nodes(cy, cy.modes[4])
    ix, iy = findfirst(nodes.mask).I
    @test PAIN._phi_point(nodes, nodes.x[ix], nodes.y[iy]) ≈ nodes.φ[ix, iy]
    @test isnan(PAIN._phi_point(nodes, 0.0, 1.01)) && isnan(PAIN._phi_point(nodes, 0.0, -cos(θ0) - 0.01))
    @test_throws ErrorException PAIN.cabin_mode_3d(cy, 20)
    @test_throws ErrorException PAIN.cabin_mode_3d(cy, 1; q = -1)
    # the outline the caps are meshed to: closed round the wall and back along the floor, on the unit radius
    ol = PAIN._section_outline(θ0, 40)
    @test all(p -> hypot(p...) ≤ 1 + 1e-12 && p[2] ≥ -cos(θ0) - 1e-12, ol) && length(ol) == 40
    # the 2D drawing no longer fills past the wall or below the floor
    fr = PAIN.mode_animation_frames(cy, 3; nframes = 2, grid = 41)
    @test all(
        !isnan(fr.φ0[i, j]) ? hypot(fr.x[i], fr.y[j]) ≤ 1 + 1e-9 && fr.y[j] ≥ -cos(θ0) - 1e-9 : true for
        i in eachindex(fr.x), j in eachindex(fr.y)
    )
    # the wall mode: ψ is Table D-1's shape at the same points; the displacement acts along the unit normal
    fuse = FuselageGeometry(L, a, cy.theta0_deg)
    st = PAIN.structural_modes_from_table_d1(; L = fuse.L, a = fuse.a, theta0_deg = fuse.theta0_deg).modes[2]
    s3 = PAIN.structural_mode_3d(st, fuse; nx = 9, nθ = 31, nf = 7)
    @test s3.wall.ψ[3, 5] ≈
          PAIN.structural_shell_psi(st, s3.wall.X[3, 5], rad2deg(atan(s3.wall.Y[3, 5], -s3.wall.Z[3, 5])), L)
    @test s3.floor.ψ[4, 2] ≈ PAIN.structural_floor_psi(st, s3.floor.X[4, 2], s3.floor.Y[4, 2], L, 2a * sin(θ0))
    @test all(hypot.(s3.wall.dY, s3.wall.dZ) .≈ 1) && s3.peak ≈ max(maximum(abs, s3.wall.ψ), maximum(abs, s3.floor.ψ))
    # which part moves: wall mode 1 is a floor mode, as NASA's Fig. D-2 draws it (floor 1.0, shell 0.0995 digitized)
    s1 = PAIN.structural_mode_3d(
        PAIN.structural_modes_from_table_d1(; L = fuse.L, a = fuse.a, theta0_deg = fuse.theta0_deg).modes[1],
        fuse,
    )
    @test s1.part == "mostly floor" && s1.floor_peak > 0.9 && 0.05 < s1.shell_peak < 0.15
    @test s3.shell_peak ≈ maximum(abs, s3.wall.ψ) && s3.floor_peak ≈ maximum(abs, s3.floor.ψ)
    @test PAIN._moving_part(1.0, 0.2) == "mostly shell" && PAIN._moving_part(0.6, 1.0) == "shell and floor"
    X, Y, Z = PAIN._deformed(s3.wall, 1.0, 0.1)
    @test hypot.(Y, Z) .- a ≈ 0.1 .* s3.wall.ψ                              # radial by ψ × scale
    @test PAIN._deformed(s3.floor, 0.0, 0.1)[3] == s3.floor.Z               # a quarter period: undeformed
    # the tab's frames: one per phase for each mode, and the picture moves
    d = joinpath(UNIT_OUT, "unit_mode3d")
    f3 = PAIN.render_mode3d_frame_pngs(d, m3, s3; nframes = 2)
    @test length(f3.cabin) == 2 && length(f3.wall) == 2 && all(filesize.(vcat(f3.cabin, f3.wall)) .> 0)
    @test read(f3.cabin[1]) != read(f3.cabin[2]) && read(f3.wall[1]) != read(f3.wall[2])
    rm(d; recursive = true)
end
