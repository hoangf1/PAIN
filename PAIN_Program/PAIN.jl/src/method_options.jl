# Which method options a run sets away from the shipped default (author 2026-12-23: "every verdict must come from the code
# as it ships"). While `with_method_log` runs a function, each place that takes such an option notes the value it got when
# that value is not the default; outside it nothing is noted and nothing costs more than one test of a Ref. The test
# "Unit tests: method_options" runs every case with a verdict this way and fails on an option with no recorded reason
# (`VERDICT_METHOD_EXCEPTIONS`).

const _METHOD_LOG = Ref{Union{Nothing,Set{Pair{Symbol,Any}}}}(nothing)

"""Note that the running code took method option `name` with the non-default `value` (only inside `with_method_log`)."""
_note_method!(name::Symbol, value) = (_METHOD_LOG[] === nothing || push!(_METHOD_LOG[], name => value); nothing)

"""
    with_method_log(f) -> (result, options)

Run `f()` and return its result with the set of `name => value` method options it took away from their shipped defaults.
Not reentrant: an inner call shares the outer log.
"""
function with_method_log(f)
    outer = _METHOD_LOG[]
    log = outer === nothing ? Set{Pair{Symbol,Any}}() : outer
    _METHOD_LOG[] = log
    try
        return (f(), copy(log))
    finally
        _METHOD_LOG[] = outer
    end
end

# The documented defaults a run takes deep inside the chain, where no input is read (CLAUDE.md, "No silent fallbacks to
# constants"; GitHub #8): each place that takes one notes it, and `run_pain_pipeline` lists them in its warnings and
# provenance (`input_defaults`).
# The log is the running task's own (`task_local_storage`), so two runs at once (the window's tasks) keep apart.
const _DEFAULTS_KEY = :PAIN_defaults_taken

_defaults_log() = get(task_local_storage(), _DEFAULTS_KEY, nothing)

# the defaults already announced outside a log, by name (each is warned once per session)
const _DEFAULTS_ANNOUNCED = Set{String}()

"""Note that the running code took the documented default `value` for `name`: kept in the log of `with_defaults_taken`;
outside one, announced in a warning (once per place), so it is never taken in silence."""
function _note_default!(name::AbstractString, value, source::AbstractString)
    log = _defaults_log()
    if log === nothing
        name in _DEFAULTS_ANNOUNCED ||
            (push!(_DEFAULTS_ANNOUNCED, String(name)); @warn "Run uses input default: $name = $value ($source)")
        return nothing
    end
    any(r -> r.name == name, log) && return nothing
    push!(log, (name = String(name), value = value, source = String(source)))
    return nothing
end

"""
    with_defaults_taken(f) -> (result, rows)

Run `f()` and return its result with the (name, value, source) rows of the documented defaults it took. Inside an outer
call the rows go to the outer log too; the result holds only those this call added.
"""
function with_defaults_taken(f)
    outer = _defaults_log()
    if outer !== nothing
        n0 = length(outer)
        return (f(), outer[(n0+1):end])
    end
    log = NamedTuple[]
    res = task_local_storage(_DEFAULTS_KEY, log) do
        f()
    end
    return (res, copy(log))
end
