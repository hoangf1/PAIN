# JuliaFormatter check (.JuliaFormatter.toml at the repository root), run by .github/workflows/ci.yml from the root:
#   julia --project=.github/ci .github/ci/format_check.jl [BASE_SHA]
# Fails if a .jl file changed since BASE_SHA is not formatted. Other files that are not formatted are listed only, so
# layout drift from before this check does not block a change that did not touch them. Nothing is written.
using JuliaFormatter

function changed_jl(base::AbstractString)
    (isempty(base) || all(==('0'), base)) && return nothing    # no base (new branch, manual run): report only
    # any other base must resolve: an unknown commit is an error, not a pass (it would let every file through)
    out = try
        readchomp(`git diff --name-only --diff-filter=ACMR $base HEAD -- '*.jl'`)
    catch e
        println("::error::git diff against the base commit $base failed: $(sprint(showerror, e))")
        exit(1)
    end
    return Set(normpath.(filter(!isempty, split(out, '\n'))))
end

all_jl = String[]
for (root, dirs, files) in walkdir(".")
    filter!(d -> d != ".git", dirs)
    append!(all_jl, normpath.(joinpath.(root, filter(endswith(".jl"), files))))
end
# Each file is checked as git stores it, with LF line endings, in a scratch folder holding the repository's
# .JuliaFormatter.toml: a Windows checkout's CRLF copy can pass where CI's LF copy fails (2026-12-23: a whitespace-only
# line inside a multi-line string, which the formatter empties only when the line has no CR).
const SCRATCH = mktempdir()
cp(".JuliaFormatter.toml", joinpath(SCRATCH, ".JuliaFormatter.toml"))
function formatted_as_stored(f)
    t = joinpath(SCRATCH, "check.jl")
    write(t, replace(read(f, String), "\r\n" => "\n"))
    return format_file(t; overwrite = false)
end
unformatted = sort!(filter(f -> !formatted_as_stored(f), all_jl))
changed = changed_jl(isempty(ARGS) ? "" : ARGS[1])

blocking = changed === nothing ? String[] : filter(in(changed), unformatted)
others = setdiff(unformatted, blocking)
println("JuliaFormatter $(pkgversion(JuliaFormatter)): $(length(all_jl)) files, $(length(unformatted)) not formatted")
if !isempty(others)
    println("\nNot formatted, not changed here (reported only):")
    foreach(f -> println("  ", f), others)
end
if !isempty(blocking)
    println("\nChanged and not formatted (fix: julia -e 'using JuliaFormatter; format(\"<file>\")'):")
    foreach(f -> println("  ", f), blocking)
    foreach(f -> println("::error file=$(replace(f, '\\' => '/'))::not formatted with .JuliaFormatter.toml"), blocking)
    exit(1)
end
println(changed === nothing ? "\nNo base commit: report only." : "\nEvery changed .jl file is formatted.")
