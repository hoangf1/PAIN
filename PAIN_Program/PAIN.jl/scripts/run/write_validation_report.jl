#!/usr/bin/env julia
# Writes docs/validation/VALIDATION_REPORT.pdf: the validation results for a reader who does not know the program (plain words
# first, one or two pages per case with a verdict, aircraft without a verdict apart).
#
# It runs no case. Every result comes from the recorded files listed under "where everything is"; the words are in
# site/content/validation_report.toml and validation_cases.toml. A missing file, figure, value or piece of evidence
# stops the build, and so does a page whose content does not fit. Printed by the Chrome or Edge already installed
# (set PAIN_BROWSER to use another Chromium browser).
#
#   julia --project=. scripts/run/write_validation_report.jl [--out FILE.pdf] [--keep-html FILE.html]
using Pkg
Pkg.activate(joinpath(@__DIR__, "..", ".."))
using PAIN, Dates, Printf
using PAIN: JSON3
const TOML = Base.require(Base.PkgId(Base.UUID("fa267f1f-6049-4f14-aa54-33bafae1ed76"), "TOML"))

# ---- where everything is --------------------------------------------------------------------------------------------
const PROGRAM = normpath(joinpath(@__DIR__, "..", "..", ".."))
const DOCS = joinpath(PROGRAM, "docs")
const REPORTS = joinpath(DOCS, "validation", "results")
const SOURCE_FIGS = joinpath(DOCS, "figures", "sources")
const CONTENT = joinpath(PROGRAM, "site", "content")
const EXAMPLES = joinpath(PROGRAM, "PAIN.jl", "examples")
const RECORDED = joinpath(REPORTS, "case_error_summary.csv")
const THREE_WAY = joinpath(REPORTS, "three_way_comparison.csv")
const OUT = joinpath(DOCS, "validation", "VALIDATION_REPORT.pdf")

must(path) = isfile(path) ? path : error("the report needs $(path), which does not exist")

"""A document by its name or its path under docs/. A bare name is looked up in docs/ and its folders except history/, so
a document can move to another folder; none or several of that name is an error."""
function document(name)
    occursin('/', name) && return must(joinpath(DOCS, name))
    hits = String[]
    for (dir, _, files) in walkdir(DOCS)
        startswith(relpath(dir, DOCS), "history") && continue
        name in files && push!(hits, joinpath(dir, name))
    end
    length(hits) == 1 || error("expected one $(name) under docs/, found $(length(hits))")
    return only(hits)
end

const TXT = TOML.parsefile(must(joinpath(CONTENT, "validation_report.toml")))
const CASES = TOML.parsefile(must(joinpath(CONTENT, "validation_cases.toml")))

# ---- text helpers ---------------------------------------------------------------------------------------------------
esc(s) = replace(string(s), "&" => "&amp;", "<" => "&lt;", ">" => "&gt;", "\"" => "&quot;")
f1(x) = (s = @sprintf("%.1f", x); s == "-0.0" ? "0.0" : replace(s, "-" => "−"))
sg(x) = (s = @sprintf("%+.1f", x); s in ("-0.0", "+0.0") ? "0.0" : replace(s, "-" => "−"))
squash(s) = replace(s, r"\s+" => " ")
"""Escaped text with the reports' symbols (C_T, η_r, ε_n) set with subscripts."""
sym(s) = replace(esc(s), r"\b(C|M|f|ε|η|Φ)_(\w+)" => s"\1<sub>\2</sub>")

const DOC_TEXT = Dict{String,String}()
doc_text(name) = get!(() -> squash(read(document(name), String)), DOC_TEXT, name)

"""Fill the `{placeholders}` of `s` from `vals`; one without a value stops the build."""
function fill_in(s, vals)
    out = replace(s, r"\{(\w+)\}" => m -> begin
        k = Symbol(m[2:(end-1)])
        haskey(vals, k) || error("no value for {$(k)} in: $(s)")
        string(vals[k])
    end)
    return out
end

"""The text `key` of a block of validation_report.toml, filled from `vals`, after checking that every `evidence` line is
still in its document and that every number typed in the text stands in one of them."""
function checked(block, key, vals = Dict{Symbol,Any}())
    ev = [fill_in(e, vals) for e in block["evidence"]]
    for e in ev
        occursin(squash(e), doc_text(block["doc"])) ||
            error("$(block["doc"]) no longer says \"$(e)\"; the report's text rests on it")
    end
    typed = replace(block[key], r"\{\w+\}" => "", "Q400" => "", "Dash 8" => "", "ATR 72" => "")
    for m in eachmatch(r"\d+(?:\.\d+)?", typed)
        any(e -> occursin(Regex("(?<![\\d.])" * replace(m.match, "." => "\\.") * "(?![\\d]|\\.\\d)"), e), ev) ||
            error("the number $(m.match) in \"$(block[key])\" is in no evidence line")
    end
    return fill_in(block[key], vals)
end

"""A case's text without the pointers into the project's own documents, which mean nothing to this report's reader."""
function plain(s)
    s = replace(
        s,
        r"\s*\((?:[^()]|\([^()]*\))*(?:VALIDATION_GUIDELINE|[A-Z0-9]+(?:_[A-Z0-9]+){2,})(?:[^()]|\([^()]*\))*\)" => "",
    )
    m = match(r"VALIDATION_GUIDELINE|§2\.|[A-Z0-9]+(?:_[A-Z0-9]+){2,}", s)
    m === nothing || error("internal reference \"$(m.match)\" left in: $(s)")
    return s
end

# ---- the recorded results -------------------------------------------------------------------------------------------
must(RECORDED)
PAIN.reload_validation_docs!()
const REC = PAIN.recorded_case_errors()
isempty(REC) && error("$(RECORDED) could not be read")   # recorded_case_errors gives an empty table then

is_nasa(c) = PAIN.reference_label(PAIN.CASE_INFO[c].reference) == "NASA's printed prediction"
is_met(c) = REC[c].verdict == "met"
late(c) = haskey(TXT["late"], c)   # its pass rule or its computation was set or changed after the result was known

const VERDICT = [c for c in PAIN.validation_map_case_order() if PAIN.has_verdict(c; rec = REC)]
const NASA = filter(is_nasa, VERDICT)
const MEAS = filter(!is_nasa, VERDICT)
for c in VERDICT
    REC[c].verdict in ("met", "not_met") || error("$(c) has the verdict $(REC[c].verdict)")
    PAIN.reference_label(PAIN.CASE_INFO[c].reference) in ("NASA's printed prediction", "measurement") ||
        error("$(c): unknown reference")
    haskey(TXT["names"], c) || error("validation_report.toml has no name for $(c)")
    haskey(CASES, c) || error("validation_cases.toml has no text for $(c)")
    is_met(c) == haskey(TXT["why"], c) &&
        error("$(c) is $(REC[c].verdict), but validation_report.toml says otherwise under [why]")
end
let marked = [c for c in VERDICT if occursin(r"criteria set after results"i, CASES[c]["pass"])],
    changed = [x.id for x in PAIN.VERDICT_FORM_CHANGES]

    Set(keys(TXT["late"])) == union(Set(marked), Set(changed)) ||
        error("[late] in validation_report.toml does not list the cases the records mark: $(union(marked, changed))")
end
for block in ("names", "why", "note", "pass", "route", "plot"), c in keys(TXT[block])
    c in VERDICT || error("validation_report.toml has a text for $(c) under [$(block)], which carries no verdict")
end
for block in ("why", "note", "plot"), (c, b) in TXT[block]
    b["doc"] == "CASE_RECORDS.md" || haskey(b, "written_for") || continue
    now = "$(REC[c].n_within)/$(REC[c].n_rows)"
    get(b, "written_for", "") == now ||
        error("[$(block).$(c)] was written for $(get(b, "written_for", "no named result")), the result is $(now)")
end
name_of(c) = TXT["names"][c]
span_of(c) = (
    i = PAIN.CASE_INFO[c];
    a = PAIN.CHAIN_STAGES[i.span_from];
    b = PAIN.CHAIN_STAGES[i.span_to];
    a == b ? a : a * " → " * b
)
const LAST_RUN = maximum(r.run_date for r in values(REC))

quantity(x, unit) =
    (x isa Real && isfinite(x)) ? strip(string(x) * (unit == "deg" ? "°" : unit == "loss factor" ? "" : " " * unit)) :
    error("a recorded difference is missing")
function values_of(c)
    r = REC[c]
    return Dict{Symbol,Any}(
        :n => r.n_within,
        :N => r.n_rows,
        :miss => r.n_rows - r.n_within,
        :max => quantity(r.max_abs, r.unit),
        :med => quantity(r.median_abs, r.unit),
    )
end

"""The published prediction's own score on a missed case's test ("12 of 14"), from VALIDATION.md's table of misses."""
function published_score(c)
    m = match(Regex("\\| `$(c)` \\| \\d+/\\d+ \\| (\\d+)/(\\d+),"), doc_text("VALIDATION.md"))
    m === nothing && error("VALIDATION.md gives no published score for $(c)")
    parse(Int, m[2]) == REC[c].n_rows || error("the published score of $(c) counts other points than the case")
    return "$(m[1]) of $(m[2])"
end

function csv_rows(path)
    lines = [l for l in readlines(must(path)) if !startswith(l, "#") && !isempty(strip(l))]
    split_line(l) = [
        replace(strip(m.match, ','), r"^\"|\"$" => "", "\"\"" => "\"") for
        m in eachmatch(r"(?:^|,)(?:\"(?:[^\"]|\"\")*\"|[^,]*)", l)
    ]
    head = split_line(lines[1])
    return map(lines[2:end]) do l
        v = split_line(l)
        length(v) == length(head) || error("$(path): a row has $(length(v)) fields, not $(length(head))")
        Dict(zip(head, v))
    end
end

"""Measured, NASA's and this tool's level at each point of a run NASA printed all three for."""
function three_way(case)
    rows = [r for r in csv_rows(THREE_WAY) if r["case"] == case]
    isempty(rows) && error("$(THREE_WAY) has no rows for $(case)")
    num(r, k) = parse(Float64, r[k])
    return [
        (
            point = r["point"],
            hz = num(r, "f_Hz"),
            meas = num(r, "measured_dB"),
            nasa = num(r, "nasa_dB"),
            tool = num(r, "tool_dB"),
        ) for r in rows
    ]
end

results_of(folder) = JSON3.read(read(must(joinpath(EXAMPLES, folder, "results.json")), String))

# ---- page parts -----------------------------------------------------------------------------------------------------
file_url(path) = "file:///" * replace(replace(abspath(must(path)), "\\" => "/"), " " => "%20", "#" => "%23")
figure(
    path,
    caption;
    class = "",
) = "<figure class=\"$(class)\"><img src=\"$(esc(file_url(path)))\" alt=\"\">$(isempty(caption) ? "" : "<figcaption>$(sym(caption))</figcaption>")</figure>"
chip(v) =
    v == "met" ? "<span class=\"chip met\">✓ Met</span>" :
    v == "not_met" ? "<span class=\"chip miss\">✕ Not met</span>" :
    v == "no_verdict" ? "<span class=\"chip none\">No verdict</span>" : error("unknown verdict $(v)")
table(head, rows; class = "") =
    "<table class=\"$(class)\"><tr>" *
    join("<th>$(h)</th>" for h in head) *
    "</tr>" *
    join("<tr>" * join("<td>$(x)</td>" for x in r) * "</tr>" for r in rows) *
    "</table>"
source_picture(rel) = must(isfile(joinpath(SOURCE_FIGS, rel)) ? joinpath(SOURCE_FIGS, rel) : joinpath(PROGRAM, rel))

"""Width and height of a PNG, from its header."""
function png_size(path)
    b = open(io -> read(io, 24), must(path))
    b[1:4] == UInt8[0x89, 0x50, 0x4e, 0x47] || error("$(path) is not a PNG")
    return (Int(ntoh(reinterpret(UInt32, b[17:20])[1])), Int(ntoh(reinterpret(UInt32, b[21:24])[1])))
end
is_tall(path) = ((w, h) = png_size(path); h > 0.8w)

# ---- the pages ------------------------------------------------------------------------------------------------------
struct Sheet
    kicker::String
    title::String
    body::String
end

function front_page()
    big(cs, title, question) = """<div class="score"><div class="score-title">$(title)</div>
      <div class="score-n">$(count(is_met, cs)) <small>of $(length(cs)) met</small></div><p>$(question)</p></div>"""
    n_late = count(late, VERDICT)
    late_txt =
        n_late == 0 ? "" :
        " In $(n_late) of the $(length(VERDICT)) checks, something was set or changed after the result was known; the list marks these and says what."
    return Sheet(
        "",
        "",
        """
<div class="cover-head"><div class="brand">PAIN, recreated</div><h1>Validation report</h1>
<p class="lead">PAIN is NASA's 1980s program for predicting propeller noise inside an aircraft cabin. This tool
recreates it in a modern language. This report shows how well the recreation agrees with NASA's own printed results
and with measurements.</p></div>
<div class="hero"><div class="hero-n">$(count(is_met, VERDICT)) of $(length(VERDICT))</div>
<div>checks met. $(count(!is_met, VERDICT)) are not met, and this report says why for each.</div></div>
<div class="scores">$(big(NASA, "Against NASA's program", "Given NASA's inputs, does the tool give NASA's answers? This tests the recreation."))
$(big(MEAS, "Against measurements", "Does the tool match what was measured? This tests NASA's method and the recreation together."))</div>
<h2>What this means</h2>
<ul><li><b>The recreation follows NASA's program closely.</b> $(count(is_met, NASA)) of the $(length(NASA)) comparisons with NASA's
printed results are met.</li>
<li><b>Agreement with measurements is mixed.</b> $(count(is_met, MEAS)) of $(length(MEAS)) are met. On NASA's test cylinder, NASA's own
program misses the measurement at the same points.</li>
<li><b>Results for a real airliner are estimates.</b> Makers do not publish everything the tool needs, so the ATR 72,
Dash 8 Q400 and Commander 695A are shown without a verdict.</li></ul>
<h2>How a check is judged</h2>
<p>Each check compares the tool with a published number, using a pass rule: how close each point must be, and how many
points must be that close.$(late_txt)</p>
<p class="foot-note">Results recorded up to $(Dates.format(Date(LAST_RUN), "d U yyyy")) · PAIN $(pkgversion(PAIN)) · Built from the
recorded results by one command</p>""",
    )
end

function pipeline_page()
    box(n, t, d) = "<div class=\"step\"><div class=\"step-n\">$(n)</div><div><b>$(t)</b><p>$(d)</p></div></div>"
    stages = PAIN.CHAIN_STAGES
    count_at(is) = count(c -> PAIN.CASE_INFO[c].span_to in is, VERDICT)
    checks(is) = (k = count_at(is); "$(k == 0 ? "No" : k) $(k == 1 ? "check ends" : "checks end") here")
    at(names...) = [something(findfirst(==(n), stages), 0) for n in names]
    groups = (
        at("Blade and polars", "Blade loads"),
        at("Free field"),
        at("Skin field"),
        at("Wall modes", "Cabin modes", "Damping and trim"),
        at("Interior tones", "Bands and dB(A)"),
    )
    all(all(>(0), g) for g in groups) && sort(reduce(vcat, groups)) == 1:length(stages) ||
        error("the program's stages have changed; redraw the report's diagram")
    row(n, t, d, g) = box(n, t, d * " <span class=\"dim\">$(checks(g)).</span>")
    return Sheet(
        "How it works",
        "From the propeller to the passenger",
        """
<p class="lead">The tool follows the sound along its path. Each step hands its result to the next, so each can be checked on its own
and the whole chain can be checked at the end.</p>
<div class="inputs"><b>What goes in:</b> the propeller, the flight condition, where the propeller sits, the fuselage
structure and the cabin lining.</div>
<div class="flow">
$(row(1, "The propeller blades", "How hard each part of the blade pushes on the air, and the power it takes.", groups[1]))
$(row(2, "The sound outside", "The tones the blades send out: a hum at the rate the blades pass, and its multiples.", groups[2]))
$(row(3, "The sound on the fuselage skin", "Sound is louder at a wall than in open air, because the wall reflects it.", groups[3]))
$(row(4, "The fuselage and the cabin", "The wall and the cabin air each vibrate in patterns, called modes. The lining and the structure absorb part of the energy.", groups[4]))
$(row(5, "The sound in the cabin", "The level of each tone, averaged over the cabin, and the total in dB(A), which weights sound as the ear does.", groups[5]))
</div>
<h2>Words used in this report</h2>
<table class="words">
<tr><td><b>Tone</b></td><td>One pitch of the propeller's hum. The first tone is at the rate the blades pass; the second is at twice that, and so on.</td></tr>
<tr><td><b>dB</b></td><td>Decibel, the unit of sound level. A 3 dB change is a doubling or halving of the sound energy.</td></tr>
<tr><td><b>Mode</b></td><td>A pattern in which the wall or the cabin air naturally vibrates, each at its own frequency.</td></tr>
<tr><td><b>Loss factor</b></td><td>How quickly a vibration dies away. A larger number means it dies away faster.</td></tr>
<tr><td><b>Test cylinder</b></td><td>The aluminium cylinder with a floor that NASA used to test PAIN in the laboratory. NASA calls it the test article.</td></tr>
<tr><td><b>Trim</b></td><td>The cabin lining: the insulation and the panel the passenger sees.</td></tr>
</table>""",
    )
end

function list_page(page_of)
    rows(cs) = join(
        """<tr><td class="num">$(page_of[c])</td><td><b>$(esc(name_of(c)))$(late(c) ? "\u00a0*" : "")</b></td><td class="dim">$(esc(span_of(c)))</td>
        <td class="num">$(REC[c].n_within) of $(REC[c].n_rows)</td><td>$(chip(REC[c].verdict))</td></tr>""" for
        c in cs
    )
    said = unique(TXT["late"][c] for c in vcat(NASA, MEAS) if late(c))
    pages(t) = [page_of[c] for c in vcat(NASA, MEAS) if late(c) && TXT["late"][c] == t]
    late_list =
        isempty(said) ? "" :
        "<p class=\"dim\">* Set or changed after the result was known:</p><ul class=\"dim\">" *
        join(
            "<li>$(length(pages(t)) == 1 ? "page" : "pages") $(join(pages(t), " and ")): $(esc(t))</li>" for t in said
        ) *
        "</ul>"
    head(t, cs) = "<tr class=\"group\"><td colspan=\"5\">$(t): $(count(is_met, cs)) of $(length(cs)) met</td></tr>"
    return Sheet(
        "At a glance",
        "All $(length(VERDICT)) checks",
        """
<table class="list"><tr><th>Page</th><th>What is checked</th><th>Part of the program</th><th>Points within the bound</th><th>Result</th></tr>
$(head("Against NASA's program", NASA))$(rows(NASA))
$(head("Against measurements", MEAS))$(rows(MEAS))</table>
<p class="dim">A check can be met with some points outside the bound, when its pass rule asks for a share of the points.
Each check's page gives its rule. </p>$(late_list)""",
    )
end

"""Three levels per tone as a dot plot: open ring measured, square NASA's program, filled dot this tool."""
function dot_plot(rows)
    W, H, L, R, T, B = 700, 270, 52, 10, 12, 44
    vals = reduce(vcat, [[r.meas, r.nasa, r.tool] for r in rows])
    lo, hi = 10 * floor(minimum(vals) / 10), 10 * ceil(maximum(vals) / 10)
    y(v) = T + (hi - v) / (hi - lo) * (H - T - B)
    dx = (W - L - R) / length(rows)
    io = IOBuffer()
    print(io, "<svg class=\"plot\" viewBox=\"0 0 $W $H\">")
    for v = lo:10:hi
        print(
            io,
            "<line x1=\"$L\" x2=\"$(W-R)\" y1=\"$(y(v))\" y2=\"$(y(v))\" stroke=\"#e2e2e2\"/><text x=\"$(L-8)\" y=\"$(y(v)+4)\" text-anchor=\"end\">$(Int(v))</text>",
        )
    end
    print(
        io,
        "<text transform=\"translate(12 $((T+H-B)/2)) rotate(-90)\" text-anchor=\"middle\">cabin level, dB</text>",
    )
    for (k, r) in enumerate(rows)
        x = L + dx * (k - 0.5)
        xs, xn, xt = x - 26, x, x + 26
        print(
            io,
            "<circle cx=\"$xs\" cy=\"$(y(r.meas))\" r=\"6\" fill=\"#fff\" stroke=\"#191919\" stroke-width=\"2\"/>",
        )
        print(io, "<rect x=\"$(xn-6)\" y=\"$(y(r.nasa)-6)\" width=\"12\" height=\"12\" fill=\"#f47230\"/>")
        print(io, "<circle cx=\"$xt\" cy=\"$(y(r.tool))\" r=\"6.5\" fill=\"#257de0\"/>")
        print(
            io,
            "<text x=\"$x\" y=\"$(H-24)\" text-anchor=\"middle\">Tone $k</text><text x=\"$x\" y=\"$(H-8)\" text-anchor=\"middle\" class=\"sub\">$(round(Int, r.hz)) Hz</text>",
        )
    end
    print(
        io,
        "</svg><p class=\"legend\"><i class=\"ring\"></i> Measured in flight <i class=\"sq\"></i> NASA's program <i class=\"dot\"></i> This tool</p>",
    )
    return String(take!(io))
end

const MERLIN_LEVELS = "CR172428_MERLIN_FLIGHT10_LEVELS_VS_PAIN"

function merlin_page(page_of)
    rows = three_way(MERLIN_LEVELS)
    R = results_of("merlin_ivc")
    for (k, r) in enumerate(rows)   # the two records of this run must agree
        isapprox(r.meas, R.measured[k]; atol = 0.051) &&
        isapprox(r.nasa, R.pain.both[k]; atol = 0.051) &&
        isapprox(r.tool, R.code.both[k]; atol = 0.051) ||
            error("three_way_comparison.csv and examples/merlin_ivc/results.json differ at tone $(k)")
    end
    merlin = [c for c in VERDICT if occursin("MERLIN", c)]
    dn = [r.tool - r.nasa for r in rows]
    round.(dn; digits = 1) .|> sign == [1, 1, 0, -1, -1] || error(
        "the tool is no longer above NASA's program at the two lowest Merlin tones, equal at the third and below at the others; rewrite the sentence",
    )
    t = table(
        ["Tone", "Measured", "NASA's program", "This tool", "Tool − NASA", "NASA − measured", "Tool − measured"],
        [
            [
                "$(k) ($(round(Int, r.hz)) Hz)",
                f1(r.meas),
                f1(r.nasa),
                f1(r.tool),
                sg(r.tool - r.nasa),
                sg(r.nasa - r.meas),
                sg(r.tool - r.meas),
            ] for (k, r) in enumerate(rows)
        ];
        class = "nums",
    )
    note = only(unique(r["note"] for r in csv_rows(THREE_WAY) if r["case"] == MERLIN_LEVELS))
    occursin("The tool runs the code as it ships", note) ||
        error("the Merlin run's note has changed; check the sentence on the tool's normal setting")
    return Sheet(
        "A real turboprop",
        "Merlin IVC in flight",
        """
<p class="lead">The Merlin IVC is a twin-turboprop business aircraft that NASA flew and ran through PAIN. NASA printed every input,
its program's prediction and the measured cabin levels, so it is the one real aircraft where all three can be compared.</p>
$(dot_plot(rows))
<p class="dim">Average cabin level of each propeller tone, both propellers. The scale does not start at zero.</p>
$(t)
<div class="two"><div><h2>Against NASA's program</h2>
$(table(["Check", "Points", "Result"], [["$(esc(name_of(c))) (p. $(page_of[c]))", "$(REC[c].n_within) of $(REC[c].n_rows)", chip(REC[c].verdict)] for c in merlin]; class = "slim"))
<p>The tool is up to $(f1(maximum(dn))) dB above NASA's program at the two lowest tones, equal at the third, and up to $(f1(-minimum(dn))) dB below at the two highest. Page $(page_of[MERLIN_LEVELS]) says what is known about the difference. Nothing was adjusted to remove it.</p></div>
<div><h2>Against the measurement</h2><p>$(chip("no_verdict"))</p><p>$(esc(checked(TXT["merlin"], "no_verdict")))</p></div></div>
<p class="dim">The outside sound is NASA's own printed input here, so this run checks the cabin half of the tool and not the propeller half.
The tool runs in its normal setting.</p>""",
    )
end

function limits_page()
    items = join(
        "<div class=\"limit\"><b>$(esc(l["title"]))</b><p>$(esc(checked(l, "text")))</p></div>" for l in TXT["limits"]
    )
    return Sheet(
        "Read this before using a result",
        "Limitations",
        """
<p class="lead">What the tool does not do, and what has not been shown.</p><div class="limits">$(items)</div>
<p class="dim">The full list, with the evidence for each, is in the project's Limitations document.</p>""",
    )
end

"""The result in words: points within the bound, typical and largest difference, points shown but not judged."""
function result_words(c)
    v = values_of(c)
    shown = match(r"\(\+ (\d+) shown, not judged\)", REC[c].text)
    s = "$(v[:n]) of $(v[:N]) points are within the bound. The typical (median) difference is $(v[:med]) and the largest is $(v[:max])."
    REC[c].unit == "loss factor" && (s = replace(s, "difference is" => "difference in loss factor is"))
    shown === nothing || (s *= " Another $(shown[1]) points are shown but not judged.")
    return s
end

function case_sheets(c)
    ct = CASES[c]
    fig = must(PAIN.validation_figure_path(c))
    tall = is_tall(fig)
    vals = values_of(c)
    if haskey(TXT["why"], c)
        w = TXT["why"][c]
        occursin("{alt}", w["text"]) && (vals[:alt] = published_score(c))
        get(w, "half", false) && 2 * vals[:miss] != vals[:N] && error("$(c): no longer half of the points miss")
        extra = "<h3>Why it is not met</h3><p>$(esc(checked(w, "text", vals)))</p>"
    elseif haskey(TXT["note"], c)
        extra = "<h3>About the misses</h3><p>$(esc(checked(TXT["note"][c], "text", vals)))</p>"
    else
        extra = ""
    end
    src_file, src_cap = ct["sources"][1]
    kicker = (is_nasa(c) ? "Against NASA's program" : "Against a measurement") * " · " * span_of(c)
    pass = haskey(TXT["pass"], c) ? checked(TXT["pass"][c], "text") : plain(ct["pass"])
    rule =
        "<ul>" * join("<li>$(sym(q)): <b>$(sym(b))</b></li>" for (q, b) in ct["criterion"]) * "</ul><p>$(sym(pass))</p>"
    route = haskey(TXT["route"], c) ? " " * esc(checked(TXT["route"][c], "text")) : ""
    head = "<p class=\"verdict\">$(chip(REC[c].verdict)) <span>$(esc(result_words(c)))</span></p><p>$(sym(plain(ct["overview"])))$(route)</p>"
    words = """<h3>Pass rule</h3>$(rule)<h3>Where the bound comes from</h3><p>$(sym(plain(ct["origin"])))</p>$(extra)"""
    # beside a wide plot the scanned page prints too small to read: say so, and where to read it
    small = tall ? "" : ". Shown small, only to point to the page; the last page links to the report"
    src = figure(source_picture(src_file), "Source: " * src_cap * small; class = "source")
    cap =
        "The recorded result. The last panel shows the difference at each point: green is within the pass rule's bound and red is outside. " *
        (haskey(TXT["plot"], c) ? checked(TXT["plot"][c], "text") : "A shaded band, where drawn, is the bound.") *
        " A panel marked \"clipped\" cuts off its largest differences."
    id = "<p class=\"case-id\">Case $(esc(c))</p>"
    if tall
        return [
            Sheet(
                kicker,
                name_of(c),
                head *
                "<div class=\"split big\">$(src)<div>$(words)</div></div><p class=\"dim\">The result plot is on the next page.</p>" *
                id,
            ),
            Sheet(kicker, name_of(c) * ": results", figure(fig, cap; class = "full")),
        ]
    end
    return [
        Sheet(
            kicker,
            name_of(c),
            head * figure(fig, cap; class = "result") * "<div class=\"split\">$(src)<div>$(words)</div></div>" * id,
        ),
    ]
end

const TEST_LEVELS = "CR172428_LEVELS_VS_MEAS"

function three_way_page()
    tol_n, tol_m = 3.0, 4.0
    occursin("±3 dB", CASES["CR172428_TABLE12_ETAT2_LEVELS_VS_PAIN"]["criterion"][1][2]) &&
    occursin("±4 dB", CASES[TEST_LEVELS]["criterion"][1][2]) ||
        error("the bounds of the cabin-level cases have changed")
    within(x, tol) = abs(x) <= tol + 1e-9
    function block(case, title, remark)
        rows = three_way(case)
        cell(x, tol) = "<span class=\"$(within(x, tol) ? "in" : "out")\">$(sg(x))</span>"
        t = table(
            [
                "Speed and tone",
                "Measured",
                "NASA's program",
                "This tool",
                "Tool − NASA",
                "NASA − measured",
                "Tool − measured",
            ],
            [
                [
                    replace(r.point, " H" => ", tone "),
                    f1(r.meas),
                    f1(r.nasa),
                    f1(r.tool),
                    cell(r.tool - r.nasa, tol_n),
                    cell(r.nasa - r.meas, tol_m),
                    cell(r.tool - r.meas, tol_m),
                ] for r in rows
            ];
            class = "nums",
        )
        n(f, tol) = count(r -> within(f(r), tol), rows)
        k = length(rows)
        return rows,
        """<h2>$(title)</h2><p>$(remark)</p>$(t)
<p>Tool within 3 dB of NASA's program at <b>$(n(r -> r.tool - r.nasa, tol_n)) of $(k)</b> points · NASA's program within 4 dB of the measurement at
<b>$(n(r -> r.nasa - r.meas, tol_m)) of $(k)</b> · tool within 4 dB of the measurement at <b>$(n(r -> r.tool - r.meas, tol_m)) of $(k)</b></p>"""
    end
    a, ha = block(
        TEST_LEVELS,
        "First run: lightly damped lining",
        "One of the tool's damping rules was read from NASA's printout of this run, so the closeness to NASA here is not evidence. The gaps to the measurement still are.",
    )
    b, hb = block(
        "CR172428_TABLE12_ETAT2_LEVELS_VS_PAIN",
        "Second run: heavily damped lining",
        "Nothing in the tool was taken from this run, so the closeness to NASA here is a real test.",
    )
    misses(rows, k) = [r.point for r in rows if !within(getfield(r, k) - r.meas, tol_m)]
    miss_n, miss_t = misses(a, :nasa), misses(a, :tool)
    miss_n == miss_t && length(miss_t) == REC[TEST_LEVELS].n_rows - REC[TEST_LEVELS].n_within ||
        error("the tool and NASA's program no longer miss at the same points; rewrite the report's sentences on it")
    issubset(misses(b, :nasa), misses(b, :tool)) ||
        error("NASA's program misses a point of the second run that the tool meets; rewrite the sentence")
    more = [r for r in b if r.point in setdiff(misses(b, :tool), misses(b, :nasa))]
    second =
        isempty(more) ? "The same holds in the second run." :
        "In the second run it also misses " *
        join(
            [
                "$(replace(r.point, " H" => ", tone ")) ($(sg(r.tool - r.meas)) dB, where NASA's program is at $(sg(r.nasa - r.meas)) dB)"
                for r in more
            ],
            " and ",
        ) *
        "."
    return Sheet(
        "Is a miss the tool's or NASA's?",
        "The tool, NASA's program and the measurement",
        """
<p class="lead">For its test cylinder NASA printed both its prediction and the measurement, so the source of a miss can be seen.
In the first run the tool misses the measurement at the same points as NASA's program. $(second)</p>
$(ha)$(hb)<p class="dim">Average cabin levels in dB. <span class="in">Green</span>: within the bound (3 dB to NASA's program, 4 dB to the measurement).
<span class="out">Red, underlined</span>: outside it.</p>""",
    )
end

aircraft_intro(t) = "<p class=\"verdict\">$(chip("no_verdict")) <span>$(t)</span></p>"

function study_table(R)
    rows = [[esc(r.label), f1(r.tones_dBA), f1(r.both_engines_harmonic_SPL_dB[1])] for r in R.rows]
    return table(
        ["Change from the baseline, one at a time", "All tones, dB(A)", "First tone, dB"],
        rows;
        class = "nums slim first-wide",
    )
end

function atr_page()
    R = results_of("atr72_500")
    base, mu = R.rows[1], R.measured.muller
    base.label == "Baseline" || error("the ATR study's first row is not its baseline")
    H1 = base.both_engines_harmonic_SPL_dB[1]
    v = Dict{Symbol,Any}(:gap => round(Int, H1 - mu.tone1_dB))
    b = TXT["atr"]
    lo, hi = extrema(r.tones_dBA for r in R.rows)
    return Sheet(
        "Real aircraft · no verdict",
        "ATR 72-500 in cruise",
        aircraft_intro(
            "A prediction with assumed inputs. It shows what the tool gives for an airliner and not whether the tool is right.",
        ) * """
<h2>What is missing</h2><p>$(esc(checked(b, "missing", v)))</p>
<h2>Prediction and measurement</h2>
$(table(["", "Predicted, cabin average", "Measured, one seat"], [["First tone ($(round(Int, base.bpf_Hz)) Hz)", f1(H1) * " dB", f1(mu.tone1_dB) * " dB"], ["All propeller tones", f1(base.tones_dBA) * " dB(A)", "not measured apart from other noise"]]; class = "nums first-wide"))
<p>$(esc(checked(b, "gap", v)))</p>
<h2>How much the assumed inputs matter</h2><p>Changing one input at a time moves the total between $(f1(lo)) and $(f1(hi)) dB(A).</p>$(study_table(R))
<p class="dim">Measured: Müller et al., ICAS 2022, a Class 1 sound level meter at one seat, with the tone's level read from a plot.</p>""",
    )
end

function q400_page()
    R = results_of("q400")
    base = R.rows[1]
    base.label == "Baseline" || error("the Q400 study's first row is not its baseline")
    band(v, f) = (
        hit = [x.dB for x in v if x.band_Hz == f];
        length(hit) == 1 ? hit[1] : error("no single $(f) Hz band in the Q400 measurement")
    )
    H = base.both_engines_harmonic_SPL_dB
    on, off = R.measured.front_fig2_bands, R.measured.nvs_off_estimate
    v = Dict{Symbol,Any}(:gap => round(Int, H[1] - band(on, 80)), :gap_off => round(Int, H[1] - band(off, 80)))
    b = TXT["q400"]
    lo, hi = extrema(r.tones_dBA for r in R.rows)
    hz(k) = "$(round(Int, k * base.bpf_Hz)) Hz"
    return Sheet(
        "Real aircraft · no verdict",
        "Dash 8 Q400 in cruise",
        aircraft_intro(
            "A prediction with assumed inputs. It shows what the tool gives for an airliner and not whether the tool is right.",
        ) * """
<h2>What is missing</h2><p>$(esc(checked(b, "missing", v)))</p>
<h2>Prediction and measurement</h2>
$(table(["", "Predicted, cabin average", "Measured, suppression on", "Estimate, suppression off"], [
    ["First tone ($(hz(1)))", f1(H[1]) * " dB", f1(band(on, 80)) * " dB", f1(band(off, 80)) * " dB"],
    ["Second tone ($(hz(2)))", f1(H[2]) * " dB", f1(band(on, 160)) * " dB", f1(band(off, 160)) * " dB"],
    ["Third tone ($(hz(3)))", f1(H[3]) * " dB", f1(band(on, 250)) * " dB", "not published"]]; class = "nums first-wide"))
<p>$(esc(checked(b, "gap", v)))</p>
<h2>How much the assumed inputs matter</h2><p>Changing one input at a time moves the total between $(f1(lo)) and $(f1(hi)) dB(A).</p>$(study_table(R))
<p class="dim">Measured: NIOSH HETA 2002-0354-2931, front seat, the one-third-octave band holding each tone, read from a chart.</p>""",
    )
end

function c695_page()
    b = TXT["c695"]
    cs = [
        "CR178004_C695A_CABIN_DBA_VS_MEAS" => "Overall cabin level",
        "CR178004_C695A_CABIN_TONES_VS_MEAS" => "Cabin tones, cabin average",
        "CR178004_C695A_SEAT_TONES_VS_MEAS" => "Cabin tones at the microphone seats",
        "CR178004_C695A_EXTERIOR_TONES_VS_MEAS" => "Tones outside, on the fuselage",
    ]
    for (c, _) in cs
        REC[c].verdict == "no_verdict" || error("$(c) now has a verdict; it does not belong in this section")
    end
    return Sheet(
        "Real aircraft · no verdict",
        "Commander 695A in flight",
        aircraft_intro(
            "NASA measured this twin turboprop in flight (CR-178004), but did not print every input the tool needs.",
        ) * """
<h2>What is missing</h2><p>$(esc(checked(b, "missing")))</p>
<h2>Prediction and measurement</h2>
$(table(["Compared", "Points", "Typical difference", "Largest difference"], [[t, string(REC[c].n_rows), quantity(REC[c].median_abs, REC[c].unit), quantity(REC[c].max_abs, REC[c].unit)] for (c, t) in cs]; class = "nums first-wide"))
<p>$(esc(checked(b, "gap")))</p>
$(figure(PAIN.validation_figure_path(cs[1][1]), "Overall cabin level at each flight condition: predicted and measured."; class = "result"))""",
    )
end

function sources_page()
    seen, rows = Set{String}(), Vector{Vector{String}}()
    for c in VERDICT
        label, link = CASES[c]["report"]
        key = replace(label, r" \(with .*\)$" => "")
        key in seen && continue
        push!(seen, key)
        push!(rows, [esc(label), "<a href=\"$(esc(link))\">$(esc(link))</a>"])
    end
    return Sheet(
        "Where to look next",
        "Sources and records",
        """
<h2>The published reports the checks compare with</h2>$(table(["Report", "Official copy"], rows))
<h2>The project's own records</h2>
<table class="words"><tr><td><b>Validation status</b></td><td>VALIDATION.md: every verdict and its points.</td></tr>
<tr><td><b>Case records</b></td><td>CASE_RECORDS.md: each check's inputs, rule and history, under the case name printed at the foot of its page here.</td></tr>
<tr><td><b>Checks without a verdict</b></td><td>NO_VERDICT_CASES.md: what they are and why they are not counted.</td></tr>
<tr><td><b>Recorded results</b></td><td>case_error_summary.csv: the numbers this report prints.</td></tr>
<tr><td><b>Method</b></td><td>METHODOLOGY.md: the equations of each step.</td></tr></table>""",
    )
end

const CSS = raw"""
@page { size: 8.5in 11in; margin: 0 }
* { box-sizing: border-box }
html { -webkit-print-color-adjust: exact; print-color-adjust: exact }
body { margin: 0; font: 10pt/1.42 "Segoe UI", Arial, sans-serif; color: #191919 }
.page { position: relative; width: 8.5in; height: 11in; padding: .55in .65in .6in; overflow: hidden; break-after: page }
.page:last-child { break-after: auto }
.inner { height: 9.72in }
.foot { position: absolute; left: .65in; right: .65in; bottom: .3in; font-size: 8pt; color: #666; display: flex; justify-content: space-between; border-top: 1px solid #ddd; padding-top: 4px }
.kicker { font-size: 8.5pt; color: #1f5fa8; font-weight: 600; margin: 0 0 2px }
h1 { font-size: 21pt; line-height: 1.15; margin: 0 0 8px; font-weight: 650 }
h2 { font-size: 12pt; margin: 13px 0 4px } h3 { font-size: 10pt; margin: 9px 0 2px }
p { margin: 0 0 7px } ul { margin: 0 0 6px; padding-left: 18px } li { margin-bottom: 3px }
.lead { font-size: 11pt } .dim { color: #5a5a5a; font-size: 8.8pt }
.brand { font-size: 11pt; color: #1f5fa8; font-weight: 600; margin-top: .25in }
.cover-head h1 { font-size: 32pt; margin: 2px 0 12px }
.hero { display: flex; align-items: center; gap: 20px; background: #14365f; color: #fff; padding: 18px 24px; border-radius: 6px; margin: 14px 0; font-size: 12.5pt }
.hero-n { font-size: 34pt; font-weight: 650; white-space: nowrap }
.scores { display: flex; gap: 14px } .score { flex: 1; border: 1px solid #cfd8e3; border-radius: 6px; padding: 12px 16px }
.score-title { font-weight: 600 } .score-n { font-size: 25pt; font-weight: 650 } .score-n small { font-size: 12pt; font-weight: 400 } .score p { margin: 0 }
.foot-note { color: #5a5a5a; margin-top: 16px; font-size: 9pt }
.inputs { background: #eef3f9; border-radius: 6px; padding: 9px 14px; margin-bottom: 8px }
.step { display: flex; gap: 14px; border: 1px solid #cfd8e3; border-radius: 6px; padding: 8px 14px; position: relative; margin-bottom: 20px }
.step:not(:last-child)::after { content: "▼"; position: absolute; left: 50%; bottom: -19px; color: #1f5fa8; font-size: 10pt }
.step p { margin: 0 } .step-n { font-size: 18pt; font-weight: 650; color: #1f5fa8; width: 22px }
table { border-collapse: collapse; width: 100%; margin: 4px 0 8px; font-size: 9pt }
th { text-align: left; font-weight: 600; border-bottom: 1.5px solid #191919; padding: 3px 7px; vertical-align: bottom }
td { border-bottom: 1px solid #e2e2e2; padding: 3.5px 7px; vertical-align: top }
.nums th:not(:first-child), .nums td:not(:first-child) { text-align: right; font-variant-numeric: tabular-nums } .num { text-align: right; white-space: nowrap }
.first-wide td:first-child { width: 42% } .words td:first-child { width: 24% }
.list td { padding: 5px 7px } .list .group td { background: #eef3f9; font-weight: 600; border: 0 }
.chip { display: inline-block; border-radius: 4px; padding: 1px 8px; font-weight: 600; font-size: 9pt; white-space: nowrap }
.met { background: #e2f3e4; color: #0b5d1e } .miss { background: #fde6e4; color: #9b1c14 } .none { background: #e9e9e9; color: #444 }
.verdict { display: flex; gap: 12px; align-items: baseline; font-size: 10.5pt }
.in { color: #0b5d1e } .out { color: #9b1c14; font-weight: 600; text-decoration: underline }
figure { margin: 0 } figcaption { font-size: 8.3pt; color: #5a5a5a; margin-top: 3px } img { display: block; max-width: 100% }
.result { margin: 4px 0 8px } .result img { width: 6.1in; margin: 0 auto }
.full img { width: 100%; max-height: 8.55in; object-fit: contain }
.split { display: grid; grid-template-columns: 2.55in 1fr; gap: 18px } .split.big { grid-template-columns: 3.7in 1fr; margin-top: 8px }
.source img { max-height: 2.85in; border: 1px solid #ddd } .big .source img { max-height: 6in }
.case-id { position: absolute; left: .65in; bottom: .5in; font-size: 7.5pt; color: #777; margin: 0 }
.two { display: grid; grid-template-columns: 1fr 1fr; gap: 24px }
.limits { display: grid; grid-template-columns: 1fr 1fr; gap: 12px } .limit { border: 1px solid #cfd8e3; border-radius: 6px; padding: 10px 14px } .limit p { margin: 3px 0 0 }
.plot { width: 100%; font: 12px "Segoe UI", Arial, sans-serif; fill: #333 } .plot .sub { fill: #666; font-size: 11px }
.legend { font-size: 9pt; margin: 0 0 4px } .legend i { display: inline-block; width: 11px; height: 11px; margin: 0 4px -1px 14px }
.legend .ring { border: 2px solid #191919; border-radius: 50% } .legend .sq { background: #f47230 } .legend .dot { background: #257de0; border-radius: 50% }
a { color: #1f5fa8; text-decoration: none; overflow-wrap: anywhere }
"""

# Every page's content must end above its footer (and above the case name), and every picture must have loaded.
const CHECK_JS = raw"""
addEventListener('load', () => { const bad = [];
  document.querySelectorAll('.page').forEach((p, i) => { const box = p.querySelector('.inner'), b = box.getBoundingClientRect(), id = p.querySelector('.case-id');
    const floor = id ? id.getBoundingClientRect().top : b.bottom;
    box.querySelectorAll('*').forEach(e => { if (e.closest('.case-id') || e.closest('svg') && e.tagName !== 'svg') return; const r = e.getBoundingClientRect();
      if (r.bottom > floor + 1 || r.right > b.right + 1) bad.push('page ' + (i + 1) + ' <' + e.tagName + '> by ' + Math.round(Math.max(r.bottom - floor, r.right - b.right)) + ' px'); });
    p.querySelectorAll('img').forEach(m => { if (!m.naturalWidth) bad.push('page ' + (i + 1) + ' picture ' + m.src); }); });
  document.documentElement.setAttribute('data-check', bad.length ? 'BAD ' + bad.join('; ') : 'OK'); });
"""

function report_html()
    # the case pages come after the five front pages; each case's first page number, for the list and the cross-references
    first_case = 6
    sheets_of = Dict(c => (s = case_sheets(c); c == TEST_LEVELS ? vcat(s, [three_way_page()]) : s) for c in VERDICT)
    page_of = Dict{String,Int}()
    n = first_case
    for c in vcat(NASA, MEAS)
        page_of[c] = n
        n += length(sheets_of[c])
    end
    sheets = vcat(front_page(), pipeline_page(), list_page(page_of), merlin_page(page_of), limits_page())
    length(sheets) == first_case - 1 || error("the case pages no longer start on page $(first_case)")
    foreach(c -> append!(sheets, sheets_of[c]), vcat(NASA, MEAS))
    append!(sheets, [atr_page(), q400_page(), c695_page(), sources_page()])
    pages = map(enumerate(sheets)) do (k, s)
        head = isempty(s.title) ? "" : "<p class=\"kicker\">$(esc(s.kicker))</p><h1>$(esc(s.title))</h1>"
        body = replace(s.body, r"(?<=\d) (?=(?:dB|%|Hz|kHz)(?![A-Za-z]))" => "\u00a0")   # a number stays with its unit
        "<section class=\"page\"><div class=\"inner\">$(head)$(body)</div><div class=\"foot\"><span>PAIN validation report</span><span>$(k) of $(length(sheets))</span></div></section>"
    end
    return length(sheets),
    "<!DOCTYPE html><html lang=\"en\"><head><meta charset=\"utf-8\"><title>PAIN validation report</title><style>$(CSS)</style><script>$(CHECK_JS)</script></head><body>$(join(pages, "\n"))</body></html>"
end

# ---- printing -------------------------------------------------------------------------------------------------------
function browser()
    own = get(ENV, "PAIN_BROWSER", "")
    isempty(own) || return must(own)
    for v in ("PROGRAMFILES", "PROGRAMFILES(X86)", "LOCALAPPDATA"),
        p in (("Google", "Chrome", "Application", "chrome.exe"), ("Microsoft", "Edge", "Application", "msedge.exe"))

        haskey(ENV, v) && (f = joinpath(ENV[v], p...); isfile(f)) && return f
    end
    for name in ("google-chrome", "chromium", "chromium-browser", "microsoft-edge")
        f = Sys.which(name)
        f === nothing || return f
    end
    error("no Chrome or Edge found; set PAIN_BROWSER to a Chromium browser's program file")
end

function main(args)
    opt(name, default) = (
        i = findfirst(==(name), args);
        i === nothing ? default : i < length(args) ? abspath(args[i+1]) : error("$(name) needs a file name")
    )
    out, keep = opt("--out", OUT), opt("--keep-html", "")
    n, html = report_html()
    mktempdir() do dir
        page = joinpath(dir, "report.html")
        write(page, html)
        isempty(keep) || write(keep, html)
        flags = [
            "--headless=new",
            "--disable-gpu",
            "--no-first-run",
            "--user-data-dir=" * joinpath(dir, "profile"),
            "--virtual-time-budget=20000",
        ]
        dom = read(
            pipeline(`$(browser()) $flags --window-size=816,1056 --dump-dom $(file_url(page))`; stderr = devnull),
            String,
        )
        m = match(r"data-check=\"([^\"]*)\"", dom)
        m === nothing && error("the browser did not run the page check")
        m[1] == "OK" || error("the report's layout: " * m[1])
        pdf = joinpath(dir, "report.pdf")
        run(
            pipeline(
                `$(browser()) $flags --no-pdf-header-footer --print-to-pdf=$pdf $(file_url(page))`;
                stdout = devnull,
                stderr = devnull,
            ),
        )
        must(pdf)
        printed = length(collect(eachmatch(r"/Type\s*/Page(?![a-zA-Z])", String(read(pdf)))))
        printed == n || error("the PDF has $(printed) pages, not $(n)")
        cp(pdf, out; force = true)
    end
    println("wrote ", out, " (", n, " pages; ", count(is_met, VERDICT), " of ", length(VERDICT), " cases met)")
    return out
end

main(ARGS)
