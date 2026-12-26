# Lint rules for src/ (author 2026-12-22: "tool shall not silently have static fallbacks to constants"; CLAUDE.md, "No
# silent fallbacks to constants"). Plain Julia, no package: every file under src/ is parsed and its syntax tree walked,
# so a new file is covered with no setup and the result cannot change with a tool's version.
#
# Rule NUMERIC_DEFAULT: `get(x, key, d)`, `_get(x, key, d)`, `_dict_get(x, key, d)`, `get!(x, key, d)` or
# `something(x, d)` whose fallback `d` is a number or a named constant (an all-capitals name such as `AIR_MU_PA_S`).
# Such a read turns a missing input into a constant without saying so. A counter (`get(d, k, 0) + 1`, the call being the
# left operand of `+`) is not an input and is not reported. The same fallback written as a test is found too:
# `x === nothing && (x = d)`, `x === nothing ? d : x` (or `isnothing(x)`, or `x !== nothing ? x : d`) and
# `haskey(o, k) ? o[k] : d` (the reviewer's addition, 2026-12-26: the limp-mass η of GitHub #8 was written the first
# way). Anything else that is not an input goes in LINT_ALLOW with its reason.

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
    ("validation_plots.jl", "tol") => "a case with no tolerance draws no tolerance band (drawing only)",
    ("cases_cr172428_test_article.jl", "j") => "a NASA-printed mode term this run does not have contributes no energy",
    ("mode_animation.jl", "frames.fig_c3") => "the figure's column count: one when there is no Fig. C-3 panel",
    ("pain_core.jl", "inp.sidewall") => "a bare cabin has no trim: its transmission τ_t is 1 (Eq. A.22), not a default",
    ("trim_loss.jl", "mech") => "no mechanical path transmits nothing through it: τ_t^m = 0 (Eq. A.22)",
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

# `x === nothing` or `isnothing(x)` → (x, true); `x !== nothing` → (x, false); anything else → nothing
function _lint_nothing_test(c)
    c isa Expr && c.head === :call || return nothing
    if length(c.args) == 3 && c.args[1] in (:(===), :(!==)) && c.args[3] === :nothing
        return (c.args[2], c.args[1] === :(===))
    elseif length(c.args) == 2 && c.args[1] === :isnothing
        return (c.args[2], true)
    end
    return nothing
end

"""The fallback written as a test (`x === nothing && (x = d)`, `x === nothing ? d : x`, `haskey(o, k) ? o[k] : d`)
with a numeric or named-constant `d`, or nothing."""
function _lint_guard(ex)
    ex isa Expr || return nothing
    if ex.head === :&& && length(ex.args) == 2
        t = _lint_nothing_test(ex.args[1])
        b = ex.args[2]
        if t !== nothing && t[2] && b isa Expr && b.head === :(=) && _lint_fallback(b.args[2])
            return (f = :nothing_guard, key = string(t[1]), fallback = string(b.args[2]))
        end
    elseif ex.head === :if && length(ex.args) == 3
        c = ex.args[1]
        t = _lint_nothing_test(c)
        if t !== nothing
            d = t[2] ? ex.args[2] : ex.args[3]
            _lint_fallback(d) && return (f = :nothing_guard, key = string(t[1]), fallback = string(d))
        elseif c isa Expr && c.head === :call && length(c.args) == 3 && c.args[1] === :haskey
            _lint_fallback(ex.args[3]) && return (f = :haskey, key = string(c.args[3]), fallback = string(ex.args[3]))
        end
    end
    return nothing
end

function _lint_walk!(out, ex, file, line, parent)
    if ex isa LineNumberNode
        return ex.line
    end
    ex isa Expr || return line
    g = _lint_guard(ex)
    g === nothing || push!(out, (; file, line, g...))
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
