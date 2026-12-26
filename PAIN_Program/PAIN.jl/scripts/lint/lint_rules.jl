# Lint rules for src/ (author 2026-12-22: "tool shall not silently have static fallbacks to constants"; CLAUDE.md, "No
# silent fallbacks to constants"). Plain Julia, no package: every file under src/ is parsed and its syntax tree walked,
# so a new file is covered with no setup and the result cannot change with a tool's version.
#
# Rule NUMERIC_DEFAULT: `get(x, key, d)`, `_get(x, key, d)`, `_dict_get(x, key, d)`, `get!(x, key, d)` or
# `something(x, d)` whose fallback `d` is a number or a named constant (an all-capitals name such as `AIR_MU_PA_S`).
# Such a read turns a missing input into a constant without saying so. A counter (`get(d, k, 0) + 1`, the call being the
# left operand of `+`) is not an input and is not reported. Anything else that is not an input goes in LINT_ALLOW with
# its reason.

const LINT_FALLBACK_FUNCS = (:get, :_get, :_dict_get, :get!, :something)

"""Allowed reads: (file, the key argument as written) => reason. A key of "*" allows every read in that file."""
const LINT_ALLOW = Dict{Tuple{String,String},String}(
    ("cases_core.jl", "φ") => "the figure panel of a table row; 0 = the row is not drawn",
    ("cases_core.jl", "pair") => "the figure panel of a table row; 0 = the row is not drawn",
    ("loudest_point.jl", "fc") => "the tones' energy in a band; a band with no tone holds none",
    ("noise_reduction.jl", "i") => "the band's index in the band list; 0 = not in the list (a label, not an input)",
    (
        "pain_core.jl",
        "fc",
    ) => "a measured per-band η: a band the table does not give returns nothing, and the model η is used",
    ("validation_plots.jl", "min_half") => "a figure's smallest half-width; none asked = no floor (drawing only)",
)

# An all-capitals name of two or more characters (`AIR_MU_PA_S`); a single capital letter is a local variable (`R`).
_lint_isconst(x) = x isa Symbol && occursin(r"^[A-Z][A-Z0-9_]+$", String(x))
_lint_isnum(x) = x isa Number && !(x isa Bool)
_lint_isnum(x::Expr) = x.head === :call && length(x.args) == 2 && x.args[1] === :- && x.args[2] isa Number
_lint_fallback(x) = _lint_isnum(x) || _lint_isconst(x)

function _lint_call(ex)
    ex isa Expr && ex.head === :call || return nothing
    f = ex.args[1]
    f isa Symbol && f in LINT_FALLBACK_FUNCS || return nothing
    args = filter(a -> !(a isa Expr && a.head in (:parameters, :kw)), ex.args[2:end])
    n = f === :something ? 2 : 3
    length(args) == n || return nothing
    _lint_fallback(args[end]) || return nothing
    return (f = f, key = f === :something ? string(args[1]) : string(args[2]), fallback = string(args[end]))
end

function _lint_walk!(out, ex, file, line, parent)
    if ex isa LineNumberNode
        return ex.line
    end
    ex isa Expr || return line
    hit = _lint_call(ex)
    if hit !== nothing
        counter = parent isa Expr && parent.head === :call && parent.args[1] === :+ && parent.args[2] === ex
        counter || push!(out, (; file, line, hit...))
    end
    for a in ex.args
        line = _lint_walk!(out, a, file, line, ex)
    end
    return line
end

"""True when the parsed tree holds a syntax error (`Meta.parseall` returns an `:error` or `:incomplete` node, not an
exception), so an unparsable file is never passed as clean."""
_lint_has_error(ex) = ex isa Expr && (ex.head in (:error, :incomplete) || any(_lint_has_error, ex.args))

"""
    lint_numeric_defaults(src_dir) -> Vector{NamedTuple}

Every NUMERIC_DEFAULT read in `src_dir` (all `.jl` files below it) not in `allow` (`LINT_ALLOW`): (file, line, f, key,
fallback). With `allow = Dict()` every read is returned, as the test of a stale allow-list entry needs.
"""
function lint_numeric_defaults(src_dir::AbstractString; allow::AbstractDict = LINT_ALLOW)
    out = NamedTuple[]
    for (root, _, files) in walkdir(src_dir), fn in sort(files)
        endswith(fn, ".jl") || continue
        path = joinpath(root, fn)
        rel = replace(relpath(path, src_dir), '\\' => '/')
        ast = Meta.parseall(read(path, String); filename = rel)
        _lint_has_error(ast) && error("lint: $rel does not parse, so it cannot be checked")
        _lint_walk!(out, ast, rel, 0, nothing)
    end
    return filter(h -> !haskey(allow, (h.file, h.key)) && !haskey(allow, (h.file, "*")), out)
end

lint_report(hits) = join(("$(h.file):$(h.line): $(h.f)(…, $(h.key), $(h.fallback))" for h in hits), "\n")
