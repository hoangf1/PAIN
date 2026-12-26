using Test
using PAIN
using JSON3
using Statistics

# the shared setups (GitHub #10)
include(joinpath(@__DIR__, "fixtures", "fixtures.jl"))

# §2.13 lives in a .md outside the package compile graph; refresh CASE_INFO / maps
# so guideline edits are visible without relying on a stale precompile snapshot.
reload_validation_docs!()

# Top-level testset filter (task P1). Empty ARGS → run everything.
# Pkg.test("PAIN"; test_args=["CYL2D"]) puts substrings in ARGS (case-insensitive match on title).
# Helpers are defined once so DaemonMode can re-include this file with shared=true.
# All test-generated reports/figures go under TEST_OUT so Pkg.test() leaves the git tree clean.
if !isdefined(@__MODULE__, :_run_if)
    const _TEST_FILTER = String[]
    const _TESTSETS_RAN = String[]
    const _TESTSETS_SKIPPED = String[]
    const _TESTSETS_FAILED = String[]   # a failing testset no longer stops the suite (2026-10-23); listed and re-thrown at the end
    const TEST_OUT = mktempdir()

    # Every case on the case list, run once per session and shared by the two testsets that need them all (2026-12-20:
    # each ran every case itself, about 44 min apiece).
    const _CASE_RESULTS = Dict{String,Any}()
    function _all_case_results()
        isempty(_CASE_RESULTS) || return _CASE_RESULTS
        # filled only once every case has run: a case that throws leaves it empty, so the next caller runs them again
        # and reports the case's own error, not a missing key (review 2026-12-20)
        done = Dict{String,Any}(id => run_validation_case(id) for id in VALIDATION_CASE_ORDER)
        merge!(_CASE_RESULTS, done)
        return _CASE_RESULTS
    end
    # Pre-existing dirty tracked docs/data paths (repo-relative → content hash) at suite start.
    const _DOCS_DATA_BASELINE = Dict{String,String}()
    const _DOCS_DATA_REPO = Ref{String}("")

    function _want_testset(title::AbstractString)
        isempty(_TEST_FILTER) && return true
        t = lowercase(title)
        return any(occursin(f, t) for f in _TEST_FILTER)
    end

    """Run `f` inside `@testset title` when ARGS is empty or title contains any filter substring.
    Do-block form `_run_if("title") do … end` passes `f` first."""
    function _run_if(f::Function, title::AbstractString)
        if _want_testset(title)
            push!(_TESTSETS_RAN, title)
            t0 = time()
            try
                @testset "$title" begin
                    f()
                end
            catch e
                e isa Test.TestSetException || rethrow()
                push!(_TESTSETS_FAILED, title)
            end
            dt = time() - t0
            println("RAN: ", title, " (", round(dt; digits = 2), " s)")
        else
            push!(_TESTSETS_SKIPPED, title)
            println("SKIPPED: ", title)
        end
        return nothing
    end

    """Parse `git status --porcelain` lines into tracked docs/data paths (repo-relative, `/`).
    Skips untracked (`??`). Paths are relative to the git top level, so the project's are under `PAIN_Program/`
    (Phase 150d, 2026-11-10: the guard matched only the old `rea-work/` prefix and so never saw a change)."""
    function _parse_docs_data_porcelain(raw::AbstractString)
        dirty = String[]
        for line in split(raw, '\n'; keepempty = false)
            length(line) < 4 && continue
            line[1:2] == "??" && continue  # ignore untracked
            path = strip(line[3:end])
            if startswith(path, "\"") && endswith(path, "\"")
                path = path[2:(end-1)]
            end
            occursin(" -> ", path) && (path = split(path, " -> "; limit = 2)[2])
            path = replace(path, '\\' => '/')
            under = any(pre -> startswith(path, pre), ("PAIN_Program/docs/", "PAIN_Program/data/", "docs/", "data/"))
            under && push!(dirty, path)
        end
        return dirty
    end

    function _docs_data_abspath(repo::AbstractString, rel::AbstractString)
        return normpath(joinpath(repo, split(rel, '/')...))
    end

    # Content hash via git (SHA-1 blob id); avoids needing SHA.jl in the test env.
    function _file_content_hash(path::AbstractString)
        isfile(path) || return ""
        return readchomp(`git hash-object -- $path`)
    end
end

empty!(_TEST_FILTER)
append!(_TEST_FILTER, lowercase.(String.(ARGS)))
empty!(_TESTSETS_RAN)
empty!(_TESTSETS_SKIPPED)
empty!(_CASE_RESULTS)   # a re-run in the same session (DaemonMode) runs the cases again, on the code as it now is

# Snapshot already-dirty docs/data so mid-task edits are not blamed on the suite.
empty!(_DOCS_DATA_BASELINE)
_DOCS_DATA_REPO[] = ""
let rea = abspath(joinpath(@__DIR__, "..", ".."))  # PAIN_Program
    if Sys.which("git") !== nothing
        inside = try
            readchomp(`git -C $rea rev-parse --is-inside-work-tree`) == "true"
        catch
            false
        end
        if inside
            repo = abspath(readchomp(`git -C $rea rev-parse --show-toplevel`))
            _DOCS_DATA_REPO[] = repo
            raw = read(`git -C $repo status --porcelain -- $rea`, String)
            for p in _parse_docs_data_porcelain(raw)
                _DOCS_DATA_BASELINE[p] = _file_content_hash(_docs_data_abspath(repo, p))
            end
        end
    end
end

# The testsets, by subject (GitHub #10): each file in test/suite/ in this order, so shared state and filters are as before
for f in (
    "source_grid_blocking.jl",
    "cabin_modes.jl",
    "pipeline_e11.jl",
    "trim_loss_tone.jl",
    "source_polars.jl",
    "noise_reduction_hf.jl",
    "cards_outputs.jl",
    "aircraft_path.jl",
    "validation_registry.jl",
    "isolation.jl",
    "reproductions.jl",
    "phases_late.jl",
)
    include(joinpath(@__DIR__, "suite", f))
end

_run_if("Suite leaves tree clean") do
    rea = abspath(joinpath(@__DIR__, "..", ".."))  # PAIN_Program
    if Sys.which("git") === nothing
        @info "Suite leaves tree clean: skipped (git unavailable)"
        return
    end
    inside = try
        readchomp(`git -C $rea rev-parse --is-inside-work-tree`) == "true"
    catch
        false
    end
    if !inside
        @info "Suite leaves tree clean: skipped (package dir not inside a git work tree)"
        return
    end
    repo = abspath(readchomp(`git -C $rea rev-parse --show-toplevel`))
    raw = read(`git -C $repo status --porcelain -- $rea`, String)
    # Flag only paths the suite newly dirtied or further changed vs start-of-run snapshot.
    dirty = String[]
    for path in _parse_docs_data_porcelain(raw)
        h = _file_content_hash(_docs_data_abspath(repo, path))
        baseline = get(_DOCS_DATA_BASELINE, path, nothing)
        if baseline === nothing || baseline != h
            push!(dirty, path)
        end
    end
    @test isempty(dirty)
    isempty(dirty) || @info "Tracked docs/data files modified by suite" dirty
end

println()
println("=== Testset filter summary ===")
if isempty(_TEST_FILTER)
    println("Filter: (none — all testsets)")
else
    println("Filter: ", join(ARGS, ", "))
end
# Phase 64: one unit-test file per source module (test/unit), each its own top-level testset
include(joinpath(@__DIR__, "unit", "runtests_unit.jl"))

println("Ran (", length(_TESTSETS_RAN), "):")
for t in _TESTSETS_RAN
    println("  + ", t)
end
println("Skipped (", length(_TESTSETS_SKIPPED), "):")
for t in _TESTSETS_SKIPPED
    println("  - ", t)
end
if !isempty(_TESTSETS_FAILED)
    println("FAILED (", length(_TESTSETS_FAILED), "):")
    for t in _TESTSETS_FAILED
        println("  ! ", t)
    end
    error("$(length(_TESTSETS_FAILED)) testset(s) failed: " * join(_TESTSETS_FAILED, "; "))
end
