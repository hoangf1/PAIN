# Phase 64: unit tests, one file per source module (`test_<module>.jl`). Included by test/runtests.jl
# as one top-level testset per file; can also be run alone:
#   julia --project=. -e 'using Test, PAIN; include("test/unit/runtests_unit.jl")'
using Test, PAIN, LinearAlgebra, Random
using JSON3, Statistics   # as test/runtests.jl, which the files are also run from (test_pain_settings.jl uses JSON3)
const _UNIT_DIR = @__DIR__
# the shared setups (GitHub #10); runtests.jl has included them already
isdefined(Main, :TEST_CYLINDER) || include(joinpath(@__DIR__, "..", "fixtures", "fixtures.jl"))
# every file a unit test writes goes here (the suite's temp output dir when run from runtests.jl)
const UNIT_OUT = isdefined(Main, :TEST_OUT) ? Main.TEST_OUT : mktempdir()
const _UNIT_FILES = sort(filter(n -> startswith(n, "test_") && endswith(n, ".jl"), readdir(_UNIT_DIR)))
if isdefined(Main, :_run_if)
    # from runtests.jl: `_run_if` records a failing file and goes on to the next
    for f in _UNIT_FILES
        Main._run_if("Unit tests: $(f[6:end-3])") do
            include(joinpath(_UNIT_DIR, f))
        end
    end
else
    # alone (and on CI): one outer testset, so a failing or erroring file is recorded and every later file still runs;
    # the summary lists each file and the run fails at the end (GitHub issue #4, 2026-12-22: a top-level testset per
    # file threw at the first failing file, cyl2d, and no file after it ran)
    @testset "Unit tests" begin
        for f in _UNIT_FILES
            println("Unit tests: ", f[6:(end-3)])   # progress; the results are in the summary at the end
            flush(stdout)
            @testset "Unit tests: $(f[6:end-3])" begin
                include(joinpath(_UNIT_DIR, f))
            end
        end
    end
end
