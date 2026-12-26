# Testsets of test/runtests.jl, by subject (GitHub #10, 2026-12-26: moved here unchanged, in their order;
# the titles are the filters' names). Run through test/runtests.jl, which defines `_run_if` and the fixtures.

_run_if("Blocking Eq.43 vs CR-172428 p.68 (V-UNIT)") do
    tol = 0.06
    records = ValidationRecord[]
    for (γ, expected_dB) in PAIN.BLOCKING_P68_CHECKPOINTS
        got = delta_L_blocking_dB(γ; variant = R1)
        err = abs(got - expected_dB)
        @test err ≤ tol
        push!(
            records,
            ValidationRecord(
                "BLK",
                "V-UNIT",
                "Pain Validation.pdf / NASA-CR-172428 p.68; Eq.(43) CR-3813",
                "ΔL(γ=$(γ) deg) = 20 log10 F",
                "≤ 0.06 dB",
                err ≤ tol ? "PASS" : "FAIL",
                "got=$(round(got; digits=4)) dB expected=$(expected_dB) dB err=$(round(err; digits=4))",
            ),
        )
    end
    dL0_R2 = delta_L_blocking_dB(0.0; variant = R2)
    @test 3.9 ≤ dL0_R2 ≤ 4.2
    push!(
        records,
        ValidationRecord(
            "BLK",
            "V-UNIT",
            "Pain Validation.pdf §5.3.2 (RHS×0.8 → max ≈4 dB)",
            "ΔL_R2(γ=0 deg)",
            "3.9–4.2 dB",
            "PASS",
            "got=$(round(dL0_R2; digits=4)) dB",
        ),
    )
    @test blocked_amplitude(2.5, 0.0; variant = R1) ≈ blocking_factor(0.0) * 2.5
    out = joinpath(TEST_OUT, "blocking_p68.md")
    write_validation_record(out, records)
end

_run_if("Grid geometry 160 points (User Manual Fig.3)") do
    fuse = MANUAL_FIG3_CYLINDER
    prop = PropellerPlacement(0.381 + 0.05, 90.0, 0.84)
    pts = grid_points(fuse, prop, GridSpec())
    @test length(pts) == 160
end

_run_if("Grid azimuth: ℓ = 1 at the propeller azimuth, upper quarter (12b, V-CODE)") do
    fuse = MANUAL_FIG3_CYLINDER
    for φp in (60.0, 90.0, 120.0)
        prop = PropellerPlacement(0.381 + 0.05, φp, 0.84)
        pts = grid_points(fuse, prop, GridSpec())
        p1 = first(p for p in pts if p.ell == 1 && p.k == 8)
        # line ℓ = 1 at θ = φ_p, α = 0; hub in the plane of the skin normal gives γ = 0 at k = k_p
        @test p1.theta_deg ≈ φp atol=1e-12
        @test p1.alpha_deg ≈ 0.0 atol=1e-12
        @test incidence_angle_deg(fuse, prop, p1.theta_deg, p1.z) ≈ 0.0 atol=1e-6
        # ℓ increases upward: θ_ℓ = φ_p + (ℓ−1)·10°, α = θ − φ_p
        for p in pts
            @test p.theta_deg ≈ φp + 10.0 * (p.ell - 1) atol=1e-9
            @test p.alpha_deg ≈ p.theta_deg - φp atol=1e-9
        end
        # incidence grows away from the propeller plane and away from line ℓ = 1
        γ(ℓ, k) =
            (p = first(q for q in pts if q.ell == ℓ && q.k == k); incidence_angle_deg(fuse, prop, p.theta_deg, p.z))
        @test γ(1, 8) < γ(1, 12) && γ(1, 8) < γ(5, 8) < γ(10, 8)
    end
end

_run_if("Grid extension unit checks (V-ASSUMED code-only)") do
    fuse = MANUAL_FIG3_CYLINDER
    prop = PropellerPlacement(0.5, 90.0, 0.84)
    pts = grid_points(fuse, prop)
    amps, phases = extend_line_to_grid(ones(16, 3), zeros(16, 3), pts)
    @test amps[8, 1, 1] ≈ 1.0 atol=1e-12
    @test amps[8, 10, 1] ≈ 0.0 atol=1e-12
    @test 0 < amps[8, 5, 1] < 1
end

_run_if("GEXT importance-bound options (code checks, not physics)") do
    fuse = MANUAL_FIG3_CYLINDER
    prop = PropellerPlacement(0.5, 90.0, 0.84)
    pts = grid_points(fuse, prop)
    la, lp = ones(16, 3), fill(0.3, 16, 3)
    ωH = [2π * H * 100.0 for H = 1:3]
    a0, p0 = extend_line_to_grid(la, lp, pts; omega_H = ωH)
    # identity control: explicit nominal options reproduce the default exactly
    a1, p1 =
        extend_line_to_grid(la, lp, pts; omega_H = ωH, falloff_exponent = 1.0, falloff_floor = 0.0, delay_scale = 1.0)
    @test a1 == a0 && p1 == p0
    # flat falloff (n = 0) and floor
    af, _ = extend_line_to_grid(la, lp, pts; omega_H = ωH, falloff_exponent = 0.0)
    @test all(af .== 1.0)
    afl, _ = extend_line_to_grid(la, lp, pts; omega_H = ωH, falloff_floor = 0.1)
    @test minimum(afl) >= 0.1 - 1e-12 && afl[8, 10, 1] ≈ 0.1
    a2, _ = extend_line_to_grid(la, lp, pts; omega_H = ωH, falloff_exponent = 2.0)
    @test a2[8, 5, 1] < a0[8, 5, 1]
    # delay: ℓ = 1 untouched; off removes it; sign flip mirrors it about ϕ0
    _, poff = extend_line_to_grid(la, lp, pts; omega_H = ωH, delay_scale = 0.0)
    _, pneg = extend_line_to_grid(la, lp, pts; omega_H = ωH, delay_scale = -1.0)
    @test p0[8, 1, 1] ≈ 0.3 atol=1e-12
    @test all(poff .≈ 0.3)
    @test (pneg .- 0.3) ≈ -(p0 .- 0.3) atol=1e-9
    @test_throws ArgumentError extend_line_to_grid(la, lp, pts; falloff_exponent = -1.0)
    @test_throws ArgumentError extend_line_to_grid(la, lp, pts; falloff_floor = 1.5)
end
