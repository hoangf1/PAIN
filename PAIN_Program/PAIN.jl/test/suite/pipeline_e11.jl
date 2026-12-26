# Testsets of test/runtests.jl, by subject (GitHub #10, 2026-12-26: moved here unchanged, in their order;
# the titles are the filters' names). Run through test/runtests.jl, which defines `_run_if` and the fixtures.

_run_if("Fig E-11 digitization path (SRC_TA)") do
    paths = default_e11_paths()
    @test isfile(paths.A)
    @test isfile(paths.B)
    @test isfile(paths.phases)
    δmax, δH = delta_dig_dB(paths.A, paths.B)
    @test δmax ≤ 1.0  # dual digitization agreement gate (CLAIMS / plan)
    fuse = TEST_CYLINDER
    prop = PropellerPlacement(0.508 + 0.05, 90.0, 0.90)
    ff = freefield_from_e11_csv(paths.A, paths.phases, fuse, prop; bpf_Hz = 200.0, n_harmonics = 3)
    @test ff.source === :e11_digitized
    @test size(ff.amplitudes, 3) == 3
    @test maximum(ff.amplitudes) > 0
    records = ValidationRecord[ValidationRecord(
        "SRC_TA",
        "V-EXP",
        "Fig.E-11 dual digitization",
        "δ_dig max |A-B|",
        "≤ 1.0 dB",
        δmax ≤ 1.0 ? "PASS" : "FAIL",
        "δmax=$(round(δmax; digits=2)) dB; H1=$(round(δH[1]; digits=2)) H2=$(round(δH[2]; digits=2)) H3=$(round(δH[3]; digits=2))",
    ),]
    out = joinpath(TEST_OUT, "e11_delta_dig.md")
    write_validation_record(out, records)
end

_run_if("End-to-end pipeline smoke") do
    r = run_pain_pipeline(; use_synthetic = true, n_harmonics = 3, bpf_Hz = 150.0)
    @test length(r.spectrum.harmonic_SPL_dB) == 3
    @test all(isfinite, r.spectrum.harmonic_SPL_dB)
    @test cabin_volume(r.fuse) > 0
end

_run_if("E-11 pipeline: T1/T2 recorded, not asserted (Eq. 8 chain, no tuning)") do
    r = run_pain_pipeline(; source = :e11, n_harmonics = 3, bpf_Hz = 200.0, blocking = R2)
    @test r.source === :e11
    @test r.trim === :phase3
    @test length(r.spectrum.harmonic_SPL_dB) == 3
    @test all(isfinite, r.spectrum.harmonic_SPL_dB)
    # Since phase 17a no parameter of the tone path is fitted to T1 or T2, so the outcome is a result, not a gate.
    i17_header = "Re-recorded 2026-10-21 after the amplitude-convention fix (I-17; sources cited); the earlier result was known."
    t1 = evaluate_T1(r.spectrum)
    write_validation_record(joinpath(TEST_OUT, "t1_tonal.md"), t1; header = i17_header)
    @test length(t1) == 3
    t2 = evaluate_T2(r.spectrum)
    write_validation_record(joinpath(TEST_OUT, "t2_third_octave.md"), t2; header = i17_header)
    @test !isempty(t2)
    @info "T1/T2 recorded (not asserted)" T1 = [rec.result for rec in t1] T2 = [rec.result for rec in t2]
end
