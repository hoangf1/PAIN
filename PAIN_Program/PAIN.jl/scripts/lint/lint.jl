# One command for the lint rules of `lint_rules.jl`, over all of src/:
#   julia PAIN_Program/PAIN.jl/scripts/lint/lint.jl
# Exits 1 and lists each finding when there is one. Draft: the testset ("Unit tests: lint") that runs the same check
# comes with the no-silent-fallbacks work (issues #8 and #9).
include(joinpath(@__DIR__, "lint_rules.jl"))
hits = lint_numeric_defaults(joinpath(@__DIR__, "..", "..", "src"))
if isempty(hits)
    println("lint: no findings")
else
    println("lint: $(length(hits)) reads turn a missing input into a constant without saying so (NUMERIC_DEFAULT):")
    println(lint_report(hits))
    exit(1)
end
