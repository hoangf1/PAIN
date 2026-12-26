# Unit tests: the lint of scripts/lint (GitHub #9). It scans all of src/ by itself, so a new file is covered with no
# setup; running it with the unit tests puts it in CI. The rules: scripts/lint/lint_rules.jl.

# a module of its own, so the rules' names do not reach the other test files
_LINT_MOD = Module(:PAINLintRules)
Base.include(_LINT_MOD, joinpath(pkgdir(PAIN), "scripts", "lint", "lint_rules.jl"))
_lint(dir; kw...) = Base.invokelatest(_LINT_MOD.lint_numeric_defaults, dir; kw...)
const _LINT_SRC = joinpath(pkgdir(PAIN), "src")

@testset "src has no NUMERIC_DEFAULT read" begin
    t = @elapsed hits = _lint(_LINT_SRC)
    isempty(hits) || @info "lint findings (a missing input turned into a constant):\n" *
          Base.invokelatest(_LINT_MOD.lint_report, hits)
    @test isempty(hits)
    @test t < 30   # a second or so; the bound only catches a runaway scan, also on a slow CI machine
end

@testset "every allow-list entry still matches a read" begin
    raw = _lint(_LINT_SRC; allow = Dict{Tuple{String,String},String}())
    for (k, why) in _LINT_MOD.LINT_ALLOW
        @test !isempty(why)
        @test k[2] == "*" ? any(h -> h.file == k[1], raw) : any(h -> (h.file, h.key) == k, raw)
    end
end

@testset "the rule on planted reads" begin
    dir = mktempdir(UNIT_OUT)
    write(
        joinpath(dir, "planted.jl"),
        """
        f(d) = get(d, :rho, 1.225)               # found: a number
        g(o) = _get(o, :mu, AIR_MU_PA_S)         # found: a named constant
        h(d) = something(d, -1.0)                # found: a negative number
        k(d) = get(d, :n, 0) + 1                 # a counter: not found
        m(d, R) = get(d, :R0, R)                 # a local variable: not found
        n(d) = get(d, :x, nothing)               # no constant: not found
        p(η) = (η === nothing && (η = 0.05); η)  # found: the fallback written as a test
        q(x) = x === nothing ? 340.0 : x         # found
        s(x) = isnothing(x) ? C0_DEFAULT : x     # found: a named constant
        u(x) = x !== nothing ? x : -1.0          # found
        w(o) = haskey(o, :c) ? o[:c] : 1.225     # found
        z(x) = x === nothing ? y : x             # a variable: not found
        """,
    )
    hits = _lint(dir)
    @test sort([h.key for h in hits]) == sort([":mu", ":rho", "d", "η", "x", "x", "x", ":c"])
    @test all(h -> h.file == "planted.jl", hits)
    # a file that does not parse is an error, never a clean pass
    write(joinpath(dir, "broken.jl"), "f(x = \n")
    @test_throws ErrorException _lint(dir)
end
