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
