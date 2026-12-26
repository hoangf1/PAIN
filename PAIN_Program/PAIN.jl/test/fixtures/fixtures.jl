# Shared test setups (GitHub #10): the setups many testsets typed out, defined once. Included by test/runtests.jl and
# by test/unit/runtests_unit.jl when that runs alone. The objects are immutable, so sharing one is the same as building
# one per test.
if !isdefined(@__MODULE__, :TEST_CYLINDER)
    # The test folder (test/), for files the suite reads beside it.
    const TEST_DIR = normpath(joinpath(@__DIR__, ".."))
    const PKG_DIR = normpath(joinpath(TEST_DIR, ".."))
    const EXAMPLES_DIR = joinpath(PKG_DIR, "examples")
    const DATA_DIR = normpath(joinpath(PKG_DIR, "..", "data"))

    # A file of the example projects (examples/).
    example_path(parts::AbstractString...) = joinpath(EXAMPLES_DIR, parts...)
    # A file of the project's data (PAIN_Program/data/).
    data_path(parts::AbstractString...) = joinpath(DATA_DIR, parts...)

    # CR-3813's test cylinder: L = 1.83 m, a = 0.508 m, floor angle 56.6°.
    const TEST_CYLINDER = FuselageGeometry(1.83, 0.508, 56.6)
    # The propeller position on the test cylinder: r_p = 0.965 m, φ_p = 90°, z_p = 0.90 m, rotation +1.
    const TEST_PROPELLER = PropellerPlacement(0.965, 90.0, 0.90, 1)
    # The User Manual's Fig. 3 grid example: L = 1.676 m, a = 0.381 m, floor angle 50°.
    const MANUAL_FIG3_CYLINDER = FuselageGeometry(1.676, 0.381, 50.0)
end
