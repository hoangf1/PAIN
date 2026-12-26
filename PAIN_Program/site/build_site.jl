#!/usr/bin/env julia
# The methodology website (Phase 113; a read-through since Phase 115; six pages since 2026-12-10).
#
# Six linked pages, each lifting named sections from the repository's Markdown, so no text is written twice:
#   index.html            Introduction: start here (site/content/introduction.md), the table of contents
#   getting-started.html  the root README.md's steps, docs/guide/GLOSSARY.md + CASE_ID_GLOSSARY.md, references/SOURCES.md
#   user-guide.html       the window step by step (site/content/user_guide.md, pictures in docs/figures/gui, each
#                         tab's rows of docs/guide/INPUTS_AND_SETTINGS.md), the ATR 72-500 example, WALKTHROUGH.md part 2
#   methodology.html      the pipeline stage by stage (docs/METHODOLOGY.md, flowchart.md, stage diagrams), with
#                         WALKTHROUGH.md part 1's run on NASA's test article under the stages it shows
#   validation.html       the cases with a verdict, split into against NASA's PAIN and against measurement; the
#                         three-way view (docs/validation/results/three_way_comparison.csv); docs/VALIDATION.md; a
#                         link to the validation report (docs/validation/VALIDATION_REPORT.pdf)
#   case_<short>.html     one page per case with a verdict (2026-12-22): site/content/validation_cases.toml (the
#                         words), the Methodology's equations, docs/figures/sources (the report's pages), the record
#   roadmap.html          docs/ROADMAP.md
# and a copy of PAIN.jl/examples/atr72_500/index.html under examples/, and assets/search-index.js: the text of every page,
# for the search box in the top bar (the browser's own find sees only the page that is open).
#
# Read-only on the repository: it renders what the documents and the recorded snapshots already say. It runs no
# validation case and writes only under the output directory.
#
#   julia --project=PAIN_Program/PAIN.jl PAIN_Program/site/build_site.jl              # build and open in the browser
#   julia --project=PAIN_Program/PAIN.jl PAIN_Program/site/build_site.jl --no-open    # build only
#   julia --project=PAIN_Program/PAIN.jl PAIN_Program/site/build_site.jl --out DIR    # build somewhere else
ENV["QT_QPA_PLATFORM"] = get(ENV, "QT_QPA_PLATFORM", "offscreen")

using Pkg
Pkg.activate(joinpath(@__DIR__, "..", "PAIN.jl"); io = devnull)
using PAIN, Markdown, Dates, JSON3, Printf, TOML

const SITE_DIR = @__DIR__
const REA = normpath(joinpath(SITE_DIR, ".."))
const DOCS = joinpath(REA, "docs")
const VENDOR = joinpath(SITE_DIR, "vendor")
const METHOD_MD = joinpath(DOCS, "METHODOLOGY.md")
const GUIDE_DOCS = joinpath(DOCS, "guide")             # walkthrough, inputs, glossary, flowchart (2026-12-23)
const VALIDATION_DOCS = joinpath(DOCS, "validation")   # guideline, case records, no-verdict cases, case IDs
const FLOW_MD = joinpath(GUIDE_DOCS, "flowchart.md")

# ---- arguments ------------------------------------------------------------------------------------------------
function parse_args(args)
    out = joinpath(SITE_DIR, "out")   # kept in git, so the built page is in the repository
    open_browser = true
    i = 1
    while i <= length(args)
        a = args[i]
        if a == "--no-open"
            open_browser = false
        elseif a == "--out"
            i += 1
            i <= length(args) || error("--out needs a directory")
            out = abspath(args[i])
        elseif startswith(a, "--out=")
            out = abspath(split(a, "=", limit = 2)[2])
        else
            error("unknown argument: $a (use --no-open, --out DIR)")
        end
        i += 1
    end
    return (out = out, open_browser = open_browser)
end

# ---- markdown helpers -----------------------------------------------------------------------------------------
esc(s) = replace(String(s), "&" => "&amp;", "<" => "&lt;", ">" => "&gt;", "\"" => "&quot;")

# ---- no dates or work-item numbers in the pages -----------------------------------------------------------------
# The author: the pages are for readers of the tool, so they carry no dates and no issue, phase, question, plan or
# commit numbers. The documents keep them: there they record when each criterion was fixed and what changed. This
# pass removes them from the text of a built page; tags, code, preformatted blocks (the diagrams), equations,
# scripts and styles are left as they are.
const _MD_DATE = raw"\d{4}-\d{2}-\d{2}(?:/\d{2})?"
const _MD_DATES = "$(_MD_DATE)(?:(?:\\s*,\\s*|\\s+and\\s+|\\s+or\\s+|\\s*/\\s*|\\s*–\\s*)$(_MD_DATE))*"
const _MD_ITEMS = join(
    [
        raw"ISSUE-\d+(?:\s*(?:,|and)\s*\d{3}(?!\d))*",
        raw"(?:plan\s+)?[Pp]hases?\s+\d+[a-z]*(?:-\d+)?(?:\s*(?:[–-]|,|and)\s*\d+[a-z]*(?:-\d+)?)*(?!\.\d|°|\d)(?:['’]s\b)?",
        raw"\bQ(?!400\b)\d+\b",   # not the Dash 8 Q400
        raw"\bplan\s+(?:§\s?\w+|I-\d+|\d+[a-z]*\b)",
        raw"\bcommits?\s+[0-9a-f]{7}\b",
        raw"\b(?=[0-9a-f]*[a-f])(?=[0-9a-f]*\d)[0-9a-f]{7}\b",   # a bare commit hash
        raw"\bI-\d+\b",
    ],
    "|",
)
const _MD_TOKEN = Regex("$(_MD_DATES)|$(_MD_ITEMS)")
const _MD_FILLER = Set(split("""fixed dated rule rules checked decided author author's the of on in and at by since from
    note stated once rewritten re-stated restated see commit commits registered pre-registered downloaded digitized
    closed corrected status built recorded run re-run rerun re-recorded generated as a an with request plan criterion
    until added later adds option label item committed written approved wording made issue phase phases tolerance"""))

"""Outside brackets, and inside a bracket piece that is kept: a date goes with the word that introduces it, and a
work-item number goes."""
function _strip_inline(s::AbstractString)
    s = replace(s, Regex("(?:\\s+(?:on|of|from|since|dated|until|by))?\\s+$(_MD_DATES)") => "")
    s = replace(s, Regex("$(_MD_DATES)\\s*:?\\s*") => "")
    return replace(s, Regex("(?:\\s+(?:in|since|from|after|until))?\\s*(?:$(_MD_ITEMS))") => "")
end

function _strip_meta_text(s::AbstractString)
    s = replace(s, Regex("\\s*\\(author\\s+$(_MD_DATES)[^()]*\\)") => "")
    s = replace(s, r",?\s+at the author's request" => "")
    s = replace(s, Regex("(?:;\\s*)?\\bcriterion dated\\s+$(_MD_DATES)") => "")
    s = replace(s, Regex("\\bagainst the form fixed\\s+$(_MD_DATES)") => "against that form")
    s = replace(
        s,
        Regex(
            "\\b(fixed|dated|registered|pre-registered|written|set|committed|stated)((?:\\s+and\\s+committed)?)" *
            "\\s+(?:on\\s+)?$(_MD_DATES)(?:\\s*,?\\s*(?:\\(?commit\\s+[0-9a-f]{7}\\)?))?\\s*,?\\s+(before|after)\\b",
        ) => s"\1\2 \3",
    )
    s = replace(s, r"\s*\(\d{2,3}[a-z]{1,2}(?:-\d)?\)" => "", r"\bFrozen \d{2}[a-z]:\s*" => "")
    # parentheticals, innermost first: drop the pieces that are only a date or a number, and the whole if nothing is left
    while (m = match(r"(\s*)\(([^()]*)\)", s)) !== nothing
        inner = m.captures[2]
        rep = if occursin(_MD_TOKEN, inner)
            parts = split(inner, r"(?<=[;,])\s+")
            kept = String[]
            for p in parts
                if occursin(_MD_TOKEN, p)
                    rest = strip(_strip_inline(" " * p))
                    words = [
                        lowercase(w.match) for
                        w in eachmatch(r"[A-Za-z][A-Za-z'’-]*", replace(rest, r"\x01\d+\x02" => " "))
                    ]
                    if !occursin('\x05', rest) && (isempty(words) || all(in(_MD_FILLER), words))
                        # a dropped piece keeps its tags (empty pairs are removed later), so no tag is left open
                        tags = join(t.match for t in eachmatch(r"\x01\d+\x02", rest))
                        isempty(tags) || push!(kept, tags)
                        continue
                    end
                    # "(…, Phase 118: the blade …)": the colon now follows the piece before
                    startswith(rest, ':') && !isempty(kept) && (kept[end] = rstrip(kept[end], [',', ';', ' ']))
                    p = rest
                end
                push!(kept, p)
            end
            body = rstrip(join(kept, " "), [',', ';', ' ', ':'])
            isempty(body) ? "" : m.captures[1] * "\x03" * body * "\x04"
        else
            m.captures[1] * "\x03" * inner * "\x04"
        end
        s = s[1:prevind(s, m.offset)] * rep * s[(m.offset+ncodeunits(m.match)):end]
    end
    s = replace(s, '\x03' => '(', '\x04' => ')')
    return _tidy(_strip_inline(s))
end

_tidy(s) = replace(
    s,
    r"\(\s+" => "(",
    r"\s+\)" => ")",
    r"\(\s*[,;:]?\s*\)" => "",
    r"\(\s*[,;:]\s*" => "(",
    r"\bsee\s*(?=[,;.)])" => "",
    r"\s*[,;]\s*\)" => ")",
    r"\s+([,;.:])(?=\s|$|\x01)" => s"\1",
    r"([,;])\s*[,;]" => s"\1",
    r"  +" => " ",
)

"""A built page with its dates and work-item numbers removed from the text (`_strip_meta_text`). Every tag (held as
`\\x01n\\x02`), and the contents of code, preformatted blocks, scripts, styles and equations (held as `\\x05n\\x06`), are
set aside first and put back after; a tag pair left empty by the pass is removed with it."""
function strip_meta(html::AbstractString)
    keep = String[]
    hold(a, b) = m -> (push!(keep, m); "$(a)$(length(keep))$(b)")
    content(s) = replace(
        replace(s, r"<(script|style|pre|code)\b.*?</\1>"s => hold('\x05', '\x06')),
        r"\\\(.*?\\\)"s => hold('\x05', '\x06'),
        r"\$\$.*?\$\$"s => hold('\x05', '\x06'),
        r"\\\[.*?\\\]"s => hold('\x05', '\x06'),
    )
    back(s) = replace(s, r"[\x01\x05](\d+)[\x02\x06]" => m -> keep[parse(Int, m[2:(end-1)])])
    s = replace(content(html), r"<[^>]*>" => hold('\x01', '\x02'))
    # the Markdown renderer writes brackets and apostrophes as character codes; in text they are plain characters
    s = replace(s, "&#40;" => "(", "&#41;" => ")", "&#39;" => "'", "&#37;" => "%", "&#43;" => "+", "&#61;" => "=")
    s = replace(s, r"&[#\w]+;" => hold('\x01', '\x02'))   # any other entity is set aside, so its ";" is not punctuation
    s = back(_strip_meta_text(s))
    # tag pairs the pass left empty, then the brackets and punctuation they leave
    s = content(replace(s, r"<(a|b|i|em|strong|span)\b[^>]*>\s*</\1>" => ""))
    s = replace(replace(s, r"<[^>]*>" => hold('\x01', '\x02')), r"&[#\w]+;" => hold('\x01', '\x02'))
    return back(_tidy(s))
end

"""Strip inline markdown so a heading can be slugged and shown in the nav."""
function plain_heading(s::AbstractString)
    t = String(s)
    t = replace(t, r"\[([^\]]*)\]\([^)]*\)" => s"\1")
    t = replace(t, "`" => "")
    t = replace(t, r"\*\*|\*" => "")   # not `_`: headings name identifiers such as CR172428_P68_BLOCKING_VS_PRINTED
    return strip(t)
end

function slugify(s::AbstractString)
    t = lowercase(plain_heading(s))
    t = replace(t, r"[^\p{L}\p{N}\s\-_]" => "")
    t = replace(t, r"\s+" => "-")
    return strip(t, '-')
end

"""
Underscores inside a word (`A_GEO`, `z_k`) are emphasis to Julia's Markdown parser but plain text on GitHub, where
these documents are written. Park them on a private-use character while parsing and restore them afterwards.
"""
const US = ''
protect_underscores(md::AbstractString) = replace(String(md), r"(?<=\w)_(?=\w)" => US)
restore_underscores(h::AbstractString) = replace(String(h), US => '_')

"""
Julia's Markdown turns `\$`, `{`, `}`, `(` and `)` into HTML entities, which would destroy any LaTeX passing
through it. Lift `\$\$...\$\$` and `\$...\$` out of the source before parsing, then put them back into the
finished HTML as MathJax's own delimiters. A `\$` that never closes on the same line is left alone, so prices and
stray dollars are safe.
"""
function extract_math(md::AbstractString)
    # Code is not math: fenced blocks and inline code spans are passed through as they are (2026-12-21: a PowerShell line
    # with two `$` in README Step 0 was rendered as LaTeX on the Getting started page).
    found = String[]
    parts = String[]
    last = 1
    s = String(md)
    for m in eachmatch(r"```.*?```|`[^`\n]*`"s, s)
        push!(parts, _extract_math_text(s[last:prevind(s, m.offset)], found))
        push!(parts, m.match)
        last = m.offset + ncodeunits(m.match)
    end
    push!(parts, _extract_math_text(s[last:end], found))
    return join(parts), found
end

function _extract_math_text(text::AbstractString, found::Vector{String})
    text = String(text)
    text = replace(text, r"\$\$(.+?)\$\$"s => function (m)
        tex = String(match(r"\$\$(.+?)\$\$"s, m).captures[1])
        push!(found, "\\[" * tex * "\\]")
        return "@@MATH$(length(found) - 1)@@"
    end)
    text = replace(
        text,
        r"(?<!\\)\$([^\$\n]+?)(?<!\\)\$" => function (m)
            tex = String(match(r"(?<!\\)\$([^\$\n]+?)(?<!\\)\$", m).captures[1])
            push!(found, "\\(" * tex * "\\)")
            return "@@MATH$(length(found) - 1)@@"
        end,
    )
    return text
end

function restore_math(html::AbstractString, found::Vector{String})
    out = String(html)
    for (i, tex) in enumerate(found)
        out = replace(out, "@@MATH$(i - 1)@@" => "<span class=\"math\">" * tex * "</span>")
    end
    return out
end

"""
A line that is only an HTML comment (the status page's generated-section markers) is not text: Julia's Markdown would
print it escaped, so it is dropped. Only such a line outside a code fence goes; a comment inside code, or within a line
of text, is kept.
"""
function drop_comment_lines(s::AbstractString)
    out = String[]
    fence = false
    for l in split(s, '\n')
        occursin(r"^\s*(```|~~~)", l) && (fence = !fence)
        !fence && occursin(r"^\s*<!--.*-->\s*\r?$", l) && continue
        push!(out, l)
    end
    return join(out, '\n')
end

"""Markdown fragment -> HTML, with the underscore and LaTeX guards a fragment needs."""
function md2html(s::AbstractString)
    text, math = extract_math(drop_comment_lines(String(s)))
    html = restore_underscores(Markdown.html(Markdown.parse(protect_underscores(text))))
    return restore_math(html, math)
end

"""
A claim is one wall of text in the document. Break it at the bold run-ins the author already wrote
(`**Re-stated 2026-10-21 (post-hoc):**` and the like) and label the `Claim:` lead, so the page can show it as a
callout the reader can collapse. The words are untouched; only where the paragraph breaks changes.
"""
function shape_claims(html::AbstractString)
    return replace(
        html,
        r"<p><strong>(Claim[^<]*)</strong>(.*?)</p>"s => function (m)
            mm = match(r"<p><strong>(Claim[^<]*)</strong>(.*?)</p>"s, m)
            lead = String(mm.captures[1])
            body = replace(String(mm.captures[2]), "<strong>" => "</p><p><strong>")
            return "<div class=\"claim\"><p class=\"claim-lead\">$(lead)</p>" *
                   "<div class=\"claim-body\"><p>$(body)</p></div></div>"
        end,
    )
end

"""Split a document into sections keyed by their plain heading text, each body ending at the next heading."""
function doc_sections(md::AbstractString)
    out = Dict{String,String}()
    cur = ""
    buf = String[]
    in_fence = false
    for line in split(md, '\n')
        occursin(r"^\s*```", line) && (in_fence = !in_fence)
        m = in_fence ? nothing : match(r"^(#{1,6})\s+(.+?)\s*#*\s*$", line)
        if m === nothing
            push!(buf, String(line))
        else
            isempty(cur) || (out[cur] = join(buf, "\n"))
            cur = plain_heading(m.captures[2])
            empty!(buf)
        end
    end
    isempty(cur) || (out[cur] = join(buf, "\n"))
    return out
end

"""
The parts of a section body that begin `**Marker...**`, keeping only the markers asked for and the document's own
order. Everything else in the section (implementation notes, the long miss analyses) stays in METHODOLOGY.md.
"""
function extract_parts(body::AbstractString, markers)
    chunks = String[]
    cur = String[]
    keep = false
    in_fence = false
    for line in split(body, '\n')
        occursin(r"^\s*```", line) && (in_fence = !in_fence)
        m = in_fence ? nothing : match(r"^\*\*([^*]+)\*\*", line)
        if m !== nothing
            keep && !isempty(cur) && push!(chunks, join(cur, "\n"))
            cur = String[]
            head = lowercase(strip(String(m.captures[1])))
            keep = any(k -> startswith(head, lowercase(k)), markers)
        end
        keep && push!(cur, String(line))
    end
    keep && !isempty(cur) && push!(chunks, join(cur, "\n"))
    return join(chunks, "\n\n")
end

"""The nth fenced mermaid block of a document (1-based)."""
function mermaid_block(md::AbstractString, n::Integer)
    found = 0
    lines = split(md, '\n')
    i = 1
    while i <= length(lines)
        if occursin(r"^\s*```+\s*mermaid\s*$", lines[i])
            found += 1
            j = i + 1
            buf = String[]
            while j <= length(lines) && !occursin(r"^\s*```+\s*$", lines[j])
                push!(buf, String(lines[j]))
                j += 1
            end
            found == n && return join(buf, "\n")
            i = j + 1
        else
            i += 1
        end
    end
    return ""
end

# ---- assets ---------------------------------------------------------------------------------------------------
function asset!(state, src::AbstractString)
    key = abspath(src)
    haskey(state.assets, key) && return state.assets[key]
    isfile(key) || return ""
    name = replace(relpath(key, REA), r"[\\/]" => "_")
    dest = joinpath(state.outdir, "assets", "img", name)
    mkpath(dirname(dest))
    cp(key, dest; force = true)
    rel = "assets/img/" * name
    state.assets[key] = rel
    return rel
end

"""The checkout's GitHub address and root, read from git, or `nothing` when it has no GitHub remote."""
const REPO_WEB = let
    url = try
        readchomp(`git -C $REA config --get remote.origin.url`)
    catch
        ""
    end
    root = try
        normpath(readchomp(`git -C $REA rev-parse --show-toplevel`))
    catch
        ""
    end
    m = match(r"github\.com[:/](.+?)(?:\.git)?/?$", url)
    (m === nothing || isempty(root)) ? nothing : (base = "https://github.com/$(m.captures[1])/blob/HEAD/", root = root)
end

# The release shown on every page: the package version, and the release notes at the repository root.
const PAIN_VERSION = string(pkgversion(PAIN))
# The one README, at the repository's root (2026-12-18); the sections lifted from it resolve their links from there
const REPO_ROOT = normpath(joinpath(REA, ".."))
const README_MD = joinpath(REPO_ROOT, "README.md")
const NOTES_HREF = REPO_WEB === nothing ? "../../../CHANGELOG.md" : REPO_WEB.base * "CHANGELOG.md"

"""Where a reader who has only the page opens a repository file: its GitHub copy when there is a GitHub remote
(GitHub renders the Markdown), else its path relative to the page."""
function file_href(state, abs::AbstractString)
    REPO_WEB === nothing && return replace(relpath(abs, state.outdir), "\\" => "/")
    return REPO_WEB.base * replace(relpath(abs, REPO_WEB.root), "\\" => "/")
end

"""A link to a file under `PAIN_Program`, for the page's own tables."""
doc_link(
    state,
    rel::AbstractString,
    text::AbstractString = rel,
) = "<a href=\"$(esc(file_href(state, joinpath(REA, rel))))\" class=\"filelink\" target=\"_blank\" rel=\"noopener\">$(esc(text))</a>"

"""Links and images inside prose lifted from a document: images are copied next to the page, links to repository
files point at their GitHub copies (or their paths when there is no GitHub remote)."""
function fix_refs(state, html::AbstractString; base::AbstractString = DOCS)
    html = replace(
        html,
        r"<img src=\"([^\"]*)\"" => function (m)
            src = match(r"<img src=\"([^\"]*)\"", m).captures[1]
            (startswith(src, "http://") || startswith(src, "https://")) && return m
            rel = asset!(state, normpath(joinpath(base, String(src))))
            return isempty(rel) ? m : "<img loading=\"lazy\" src=\"$(esc(rel))\""
        end,
    )
    return replace(
        html,
        r"href=\"([^\"]*)\"" => function (m)
            href = match(r"href=\"([^\"]*)\"", m).captures[1]
            if startswith(href, "http://") || startswith(href, "https://") || startswith(href, "mailto:")
                return "href=\"$(esc(href))\" target=\"_blank\" rel=\"noopener\""
            elseif startswith(href, "#")
                return "href=\"$(esc(href))\" data-internal=\"1\""   # resolved or unwrapped at the end
            end
            file = first(split(href, '#'))
            any(p -> p.file == file, PAGES) && return "href=\"$(esc(href))\""   # another page of the site (ISSUE-055)
            abs = normpath(joinpath(base, String(file)))
            if isfile(abs)
                return "href=\"$(esc(file_href(state, abs)))\" class=\"filelink\" target=\"_blank\" rel=\"noopener\""
            end
            return "href=\"$(esc(href))\" class=\"deadlink\" title=\"not reachable from the site folder\""
        end,
    )
end

"""Internal links whose target is not on this page become plain text; the rest keep working."""
function resolve_internal(html::AbstractString, ids::Set{String})
    return replace(
        html,
        r"<a href=\"#([^\"]*)\" data-internal=\"1\">(.*?)</a>"s => function (m)
            mm = match(r"<a href=\"#([^\"]*)\" data-internal=\"1\">(.*?)</a>"s, m)
            target, text = mm.captures[1], mm.captures[2]
            return target in ids ? "<a href=\"#$(target)\">$(text)</a>" : text
        end,
    )
end

# ---- the stage diagrams, generated from the chain stages (Phase 147b, 2026-11-10) ---------------------------------
_mlabel(s) = replace(String(s), "\"" => "'")

"""
One mermaid flowchart for a site stage: the program's nine chain stages (`PAIN.CHAIN_STAGES`, the stages of the
coverage chart) left to right, the ones this site stage covers highlighted, each labelled with how many of this site
stage's verdict cases end there (met · not met). Built from the `**Chain span:**` fields of §2.13, as the chart is.
"""
function stage_diagram(chain::Vector{Int}, cases, rec)
    isempty(chain) && return ""
    io = IOBuffer()
    write(io, "flowchart LR\n")
    ns = length(PAIN.CHAIN_STAGES)
    for k = 1:ns
        label = _mlabel(PAIN.CHAIN_STAGES[k])
        if k in chain
            ending = [c for (c, _) in cases if PAIN.CASE_INFO[c].span_to == k]
            met = count(c -> rec[c].verdict == "met", ending)
            isempty(ending) || (label *= "<br/><small>$(met) met · $(length(ending) - met) not met</small>")
        end
        print(io, "  S", k, "[\"", label, "\"]\n")   # print, not write: write(io, k) puts k's 8 raw bytes
    end
    write(io, "  ", join(("S$k" for k = 1:ns), " --> "), "\n")
    for k = 1:ns
        print(io, "  class S", k, k in chain ? " here" : " ext", "\n")
    end
    # Text colour set here, not left to the theme: the dark theme's light text is unreadable on this light fill.
    write(io, "  classDef here fill:#eef4fd,stroke:#5b8fd6,color:#1b2430\n")
    write(io, "  classDef ext fill:#f2f4f7,stroke:#aab3bf,color:#5b6b7c,stroke-dasharray:3 3\n")
    return String(take!(io))
end

diagram_html(src, caption) =
    isempty(src) ? "" :
    "<figure class=\"diagram\"><pre class=\"mermaid\">$(esc(src))</pre>" *
    "<figcaption>$(esc(caption))</figcaption></figure>"


# ---- more markdown helpers (the six pages, 2026-12-10) -----------------------------------------------------------
"""
The text under a heading (matched on its plain text) up to the next heading of the same or a higher level, so its
subsections come with it. `keep_heading` keeps the heading line itself.
"""
function md_block(md::AbstractString, heading::AbstractString; keep_heading::Bool = false)
    buf = String[]
    level = 0
    in_fence = false
    for line in split(replace(String(md), "\r\n" => "\n"), '\n')   # a Windows checkout has CRLF line ends
        fence = occursin(r"^\s*```", line)
        m = (in_fence || fence) ? nothing : match(r"^(#{1,6})\s+(.+?)\s*#*\s*$", line)
        fence && (in_fence = !in_fence)
        if level == 0
            if m !== nothing && plain_heading(m.captures[2]) == heading
                level = length(m.captures[1])
                keep_heading && push!(buf, String(line))
            end
        elseif m !== nothing && length(m.captures[1]) <= level
            break
        else
            push!(buf, String(line))
        end
    end
    level == 0 && @warn "heading not found" heading
    return join(buf, "\n")
end

"""Every Markdown heading moved `by` levels down (`##` → `###` for by = 1), outside code fences."""
function demote(md::AbstractString, by::Integer)
    out = String[]
    in_fence = false
    for line in split(String(md), '\n')
        if occursin(r"^\s*```", line)
            in_fence = !in_fence
        elseif !in_fence
            m = match(r"^(#{1,6})(\s+.*)$", line)
            m === nothing || (line = repeat("#", min(6, length(m.captures[1]) + by)) * m.captures[2])
        end
        push!(out, String(line))
    end
    return join(out, "\n")
end

"""A document's text before its first `##` heading (its title line dropped), and its `##` sections in order."""
function h2_sections(md::AbstractString)
    pre = String[]
    secs = Tuple{String,Vector{String}}[]
    in_fence = false
    for line in split(String(md), '\n')
        occursin(r"^\s*```", line) && (in_fence = !in_fence)
        m = in_fence ? nothing : match(r"^##\s+(.+?)\s*$", line)
        if m !== nothing
            push!(secs, (plain_heading(m.captures[1]), String[]))
        elseif isempty(secs)
            startswith(line, "# ") || push!(pre, String(line))
        else
            push!(last(secs)[2], String(line))
        end
    end
    return (preamble = join(pre, "\n"), sections = [(t, join(b, "\n")) for (t, b) in secs])
end

md_inline(s) = replace(md2html(s), r"^\s*<p>" => "", r"</p>\s*$" => "")

"""Markdown → HTML with its links and images fixed; `base` is the folder its relative links start from."""
render_md(state, md; base = DOCS, shift = 0) = fix_refs(state, md2html(shift == 0 ? md : demote(md, shift)); base)

"""One CSV line split into fields, honouring double quotes."""
function csv_fields(line::AbstractString)
    out = String[]
    buf = IOBuffer()
    q = false
    chars = collect(line)
    i = 1
    while i <= length(chars)
        c = chars[i]
        if q
            if c == '"' && i < length(chars) && chars[i+1] == '"'
                write(buf, '"')
                i += 1
            elseif c == '"'
                q = false
            else
                write(buf, c)
            end
        elseif c == '"'
            q = true
        elseif c == ','
            push!(out, String(take!(buf)))
        else
            write(buf, c)
        end
        i += 1
    end
    push!(out, String(take!(buf)))
    return out
end

# ---- the stages of the pipeline ------------------------------------------------------------------------------------
"""
A stage of the pipeline: the chain stages it covers (indices into `PAIN.CHAIN_STAGES`), the METHODOLOGY sections its
prose comes from, and which bold parts of those sections to show. Everything else in those sections stays in the
document. A case is counted under the stage of the last chain stage it reaches; a case that runs from the skin field
or earlier to the interior tones or later is counted under "end to end" (`site_stage_of`).
"""
struct Stage
    id::String
    title::String
    lead::String
    chain::Vector{Int}                # chain stages (PAIN.CHAIN_STAGES) whose cases end here
    prose::Vector{Pair{String,Vector{String}}}   # METHODOLOGY heading => bold markers to keep
end

const PARTS = [
    "Validation chunk",
    "What it does",
    "Knowns",
    "Key equation",
    "Step",
    "How it reaches",
    "References",
    "Chain",
    "Claim",
]   # "Knowns": inputs, unknowns, outputs (2026-12-10)   # "Step": the step-by-step equations (2026-12-10)

const STAGES = Stage[
    Stage(
        "polars",
        "Stage 0 — Airfoil polars (XFOIL)",
        "The lift and drag of each blade section: what goes into XFOIL, how it is run, and how its tables reach the blade solver.",
        [1],
        ["Stage 0: airfoil polars (XFOIL and the Viterna extension)" => PARTS],
    ),
    Stage(
        "source",
        "Stage 1 — The free-field source",
        "Where the sound starts: blade loads to the pressure at 160 points on the fuselage skin.",
        [2, 3],
        ["2.3 Airfoil BEMT+F1A" => PARTS, "2.2 NASA measured data (validation test only)" => PARTS],
    ),
    Stage(
        "blocking",
        "Stage 2 — Blocking, Eq. (43)",
        "The fuselage reflects the incoming sound, so the skin pressure is above the free field.",
        [4],
        ["3. Stage 2: blocking (Eq. 43)" => PARTS],
    ),
    Stage(
        "cyl2d",
        "Stage 3 — Cabin acoustic modes (CYL2D)",
        "The cross-section eigenproblem that gives the cabin its acoustic modes.",
        [6],
        ["4. Stage 3: cabin acoustic modes (CYL2D)" => PARTS],
    ),
    Stage(
        "mrp",
        "Stage 4 — Structural modes (MRP)",
        "The shell-and-floor modes the exterior pressure drives.",
        [5],
        ["5. Stage 4: structural modes (MRP)" => PARTS],
    ),
    Stage(
        "trim",
        "Stage 5 — Trim and loss",
        "What the sidewall treatment transmits and what the structure and cabin absorb.",
        [7],
        ["6.1 Stage 5: trim and loss" => PARTS],
    ),
    Stage(
        "painmain",
        "Stage 6 — PAIN main",
        "Coupling the two mode sets and summing the tones: Eq. (8).",
        [8],
        ["6.2 Stage 6: PAIN main (coupling, Eq. 8, broadband)" => PARTS],
    ),
    Stage(
        "endtoend",
        "Stage 7 — Interior SPL, end to end",
        "The whole chain run against what NASA printed and what was measured. This is where PAIN's functionality stands or falls.",
        [4, 5, 6, 7, 8, 9],
        ["6.3 Stage 7: end-to-end comparisons" => PARTS],
    ),
    Stage(
        "metrics",
        "Stage 8 — Metrics",
        "A-weighting and SIL on the interior spectrum.",
        [9],
        ["7. Stage 8: metrics" => PARTS],
    ),
]

"""The stage a case is counted under: "endtoend" for a case that runs from the skin field or earlier to the interior
tones or later, otherwise the stage of the last chain stage it reaches."""
function site_stage_of(cid)
    info = PAIN.CASE_INFO[cid]
    info.span_from <= 4 && info.span_to >= 8 && return "endtoend"
    return only(st.id for st in STAGES if st.id != "endtoend" && info.span_to in st.chain)
end

stage_title(id) = only(st.title for st in STAGES if st.id == id)

"""Verdict-bearing cases, in the coverage chart's order."""
verdict_cases(rec) = [c for c in PAIN.validation_map_case_order() if PAIN.has_verdict(c; rec)]

compared_with(cid) = PAIN.reference_label(PAIN.CASE_INFO[cid].reference)

const VS_NASA = "NASA's printed prediction"
const VS_MEAS = "measurement"

"""Verdict-bearing cases of a stage, each with its chain span and what it is compared with."""
function stage_cases(st, rec)
    out = Tuple{String,String}[]
    for cid in verdict_cases(rec)
        site_stage_of(cid) == st.id || continue
        info = PAIN.CASE_INFO[cid]
        span = PAIN.CHAIN_STAGES[info.span_from] * " → " * PAIN.CHAIN_STAGES[info.span_to]
        push!(out, (cid, span * " · " * compared_with(cid)))
    end
    return out
end

# ---- the cases with a verdict: a card on the Validation page and a page of their own (2026-12-22) -------------------
# Author 2026-12-22: each case links to its own page with its variables, equations and references; the card keeps a
# short overview in plain words, its coverage, a short list of what is compared and the bound, and its results. The
# words are in site/content/validation_cases.toml; the numbers, criteria and verdicts come from the record as before.
const CASE_TEXT = TOML.parsefile(joinpath(SITE_DIR, "content", "validation_cases.toml"))
const SOURCE_FIGS = joinpath(DOCS, "figures", "sources")

case_page_file(cid) = "case_" * PAIN.case_short_name(cid) * ".html"
case_span(cid) = (i = PAIN.CASE_INFO[cid]; PAIN.CHAIN_STAGES[i.span_from] * " → " * PAIN.CHAIN_STAGES[i.span_to])
case_fig_ref(cid) = (
    f = PAIN.VALIDATION_CASES[cid].figure_ref;
    f.document * ", " * f.figure * (f.pdf_page === nothing ? "" : " (PDF p. $(f.pdf_page))")
)

"""The case's source as text; a case with a page of its own links to that page's pictures of the source. Nothing on a
card leaves the site (author 2026-12-22: "youre sending me straigt to a external link i should already have digitized
figures/screenshots or plots of those in the repo folder that can easily be imported into the html")."""
function case_source_html(cid)
    txt = esc(case_fig_ref(cid))
    haskey(CASE_TEXT, cid) || return txt
    return txt * " · <a href=\"$(esc(case_page_file(cid)))#sources\">see the source pages</a>"
end

"""The case's source pictures (the report's pages, or the digitizing overlays) as a strip of small figures for its card;
each opens in the site's own viewer."""
function case_source_strip(state, cid)
    ct = get(CASE_TEXT, cid, nothing)
    ct === nothing && return ""
    figs = String[]
    for (f, cap) in ct["sources"]
        a = source_asset!(state, f)
        isempty(a) && error("source picture not found for $(cid): $(f)")
        push!(
            figs,
            "<figure><img loading=\"lazy\" src=\"$(esc(a))\" alt=\"$(esc(cap))\"><figcaption>$(esc(cap))</figcaption></figure>",
        )
    end
    return "<p class=\"src-head\">Source</p><div class=\"src-strip\">" * join(figs) * "</div>"
end

"""The case's short criterion list (quantity: bound) and its pass rule, or the record's text for a case without one."""
function case_criterion_html(cid)
    ct = get(CASE_TEXT, cid, nothing)
    ct === nothing && return esc(PAIN.VALIDATION_CASES[cid].criterion_text)
    return "<ul class=\"crit\">" *
           join(["<li>$(esc(q)): <b>$(esc(b))</b></li>" for (q, b) in ct["criterion"]]) *
           "</ul><span class=\"dim\">$(esc(ct["pass"]))</span>"
end

"""A case's card; a case with a page of its own (a verdict and text in validation_cases.toml) links to it, another
shows `tag` in its place."""
function case_card(state, cid, rec; tag = "")
    v = String(rec[cid].verdict)
    fig = asset!(state, PAIN.validation_figure_path(cid))
    chip = v == "no_verdict" ? "no verdict" : replace(v, "_" => " ")
    ct = get(CASE_TEXT, cid, nothing)
    short = PAIN.case_short_name(cid)
    return """
    <article class="card" id="case-$(esc(cid))">
      <div class="card-head">
        <code class="case-id">$(esc(short))</code>
        <span class="chip chip-$(esc(v))">$(esc(chip))</span>
        $(ct === nothing ? "<span class=\"grade\">$(esc(tag))</span>" : "<a class=\"details\" href=\"$(esc(case_page_file(cid)))\">Details →</a>")
      </div>
      <h4 class="case-title">$(esc(PAIN.case_plain_title(cid)))</h4>
      $(ct === nothing ? "" : "<p class=\"case-overview\">$(esc(ct["overview"]))</p>")
      <dl class="case-fields">
        <dt>Coverage</dt><dd>$(esc(case_span(cid)))</dd>
        <dt>Source</dt><dd>$(case_source_html(cid))</dd>
        <dt>Criterion</dt><dd>$(case_criterion_html(cid))</dd>
        <dt>Results</dt><dd>$(esc(rec[cid].text))</dd>
      </dl>
      $(isempty(fig) ? "" : "<figure class=\"case-fig\"><img loading=\"lazy\" src=\"$(esc(fig))\" alt=\"results of $(esc(short))\"></figure>")
      $(case_source_strip(state, cid))
      <p class="case-id-long">Case ID <code>$(esc(cid))</code></p>
    </article>
    """
end

"""A link to a case's own page, coloured by its verdict, with its short name."""
case_chip(cid, rec) =
    "<a class=\"chip chip-$(esc(String(rec[cid].verdict))) chiplink\" href=\"$(esc(case_page_file(cid)))\" " *
    "title=\"$(esc(PAIN.case_plain_title(cid)))\">$(esc(PAIN.case_short_name(cid)))</a>"

# ---- the pages -----------------------------------------------------------------------------------------------------
struct Page
    id::String
    file::String
    title::String
    blurb::String
end

const PAGES = Page[
    Page("intro", "index.html", "Introduction", "What PAIN is, what this recreation is, and where it stands."),
    Page(
        "start",
        "getting-started.html",
        "Getting started",
        "Install it, run it for the first time, the words it uses, and every source.",
    ),
    Page(
        "guide",
        "user-guide.html",
        "User guide",
        "The program window step by step, every input with its source, and example runs.",
    ),
    Page(
        "method",
        "methodology.html",
        "Methodology",
        "The pipeline stage by stage: what each stage does, its equations and what it claims.",
    ),
    Page(
        "valid",
        "validation.html",
        "Validation",
        "How close the tool is to NASA's PAIN, and how close both are to measurement.",
    ),
    Page(
        "aircraft",
        "aircraft.html",
        "Aircraft comparisons",
        "Real aircraft (ATR 72-500, Dash 8 Q400, Merlin IVC, Commander 695A, Dornier Do728) against their cabin measurements.",
    ),
    Page(
        "limits",
        "limitations.html",
        "Limitations",
        "What the tool does not do or has not shown, the open problems, and when airfoil data is not needed.",
    ),
    Page("roadmap", "roadmap.html", "Roadmap", "Where the tool is headed, what was decided against, and why."),
]

page(id) = only(p for p in PAGES if p.id == id)

"""
A section of a page: its anchor, its title in the outline, its subheadings and its HTML. Every `<h3>` in it gets an
anchor (section id + its slug) so the outline on the right can drop down to it.
"""
function section(id, title, html; lead = "")
    subs = Tuple{String,String}[]
    used = Set{String}()
    html = replace(
        String(html),
        r"<h3([^>]*)>(.*?)</h3>"s => function (m)
            mm = match(r"<h3([^>]*)>(.*?)</h3>"s, m)
            attrs, inner = String(mm.captures[1]), String(mm.captures[2])
            text = strip(replace(inner, r"<[^>]+>" => ""))
            hm = match(r"id=\"([^\"]+)\"", attrs)
            if hm === nothing
                base = id * "-" * slugify(replace(text, r"&[a-z#0-9]+;" => ""))
                hid, k = base, 2
                while hid in used
                    hid = base * "-$(k)"
                    k += 1
                end
                attrs *= " id=\"$(hid)\""
            else
                hid = String(hm.captures[1])
            end
            push!(used, hid)
            push!(subs, (hid, text))
            return "<h3$(attrs)>$(inner)</h3>"
        end,
    )
    return (
        id = id,
        title = title,
        subs = subs,
        html = """
<section class="stage" id="$(esc(id))">
  <header class="stage-head"><h2 class="stage-title">$(esc(title))</h2>$(isempty(lead) ? "" : "<p class=\"stage-lead\">$(lead)</p>")</header>
  $(html)
</section>
""",
    )
end

page_head(title, sub) = "<h1 class=\"page-title\">$(esc(title))</h1><div class=\"page-sub\">$(sub)</div>"

function scores(rec)
    vc = verdict_cases(rec)
    f(group) = (
        cs = [c for c in vc if compared_with(c) == group];
        (n = length(cs), met = count(c -> rec[c].verdict == "met", cs))
    )
    return (nasa = f(VS_NASA), meas = f(VS_MEAS), n = length(vc), met = count(c -> rec[c].verdict == "met", vc))
end

tile(
    k,
    v,
    sub = "",
) = "<div class=\"tile\"><div class=\"k\">$(k)</div><div class=\"v\">$(v)</div>$(isempty(sub) ? "" : "<div class=\"s\">$(sub)</div>")</div>"

# ---- Getting started -------------------------------------------------------------------------------------------------
function page_getting_started(state)
    readme = read(README_MD, String)
    step(h) = md_block(readme, h; keep_heading = true)
    clone = REPO_WEB === nothing ? "" : replace(REPO_WEB.base, r"/blob/HEAD/$" => "")
    secs = []
    get_code = """<p>Get the code first: on <a href="$(esc(clone))" target="_blank" rel="noopener">GitHub</a>, <b>Code →
      Download ZIP</b> (then unzip it), or <code>git clone $(esc(clone)).git</code>. Open PowerShell in the folder it
      made, then follow the steps.</p>"""
    push!(
        secs,
        section(
            "install",
            "Installation",
            (isempty(clone) ? "" : get_code) * render_md(
                state,
                join(
                    step.([
                        "Step 0 - Check that Julia is installed",
                        "Step 1 - Go to the project folder",
                        "Step 2 - Install the Julia packages (first time only)",
                    ]),
                    "\n\n",
                );
                base = REPO_ROOT,
            ),
            lead = "Julia, the packages, and a check that they work. Windows PowerShell; the commands are the same elsewhere.",
        ),
    )
    # The program window first (author 2026-12-10: "steps to open the gui should be one of the main commands ...
    # prioritized over the smoke tests"); the tests and smoke checks follow as optional checks.
    push!(
        secs,
        section(
            "first-run",
            "First run",
            render_md(state, step("Step 3 - Open the program window (GUI)"); base = REPO_ROOT) *
            "<p>What each tab of the window does is in <a href=\"user-guide.html#open\">the user guide</a>.</p>" *
            render_md(
                state,
                "### From the Julia prompt\n\n" * md_block(readme, "Using PAIN from the Julia prompt (optional)");
                base = REPO_ROOT,
            ) *
            "<h3>Optional checks</h3><p>To confirm the installation works before using it, or after changing the code.</p>" *
            render_md(
                state,
                join(
                    step.([
                        "Step 4 - Run the tests (optional check)",
                        "Step 5 - Run the full pipeline and validation checks (optional check)",
                        "Step 6 - Run the BEMT + F1A smoke test (optional check)",
                    ]),
                    "\n\n",
                );
                base = REPO_ROOT,
                shift = 1,
            ),
            lead = "Open the program window, or use it from the Julia prompt; the checks are optional.",
        ),
    )

    gl = h2_sections(read(joinpath(GUIDE_DOCS, "GLOSSARY.md"), String))
    ids = h2_sections(read(joinpath(VALIDATION_DOCS, "CASE_ID_GLOSSARY.md"), String))
    glhtml =
        join(["<h3>$(esc(t))</h3>" * render_md(state, b; base = GUIDE_DOCS) for (t, b) in gl.sections], "\n") *
        "<h3>Case IDs</h3>" *
        render_md(state, ids.preamble; base = VALIDATION_DOCS) *
        join(["<h4>$(esc(t))</h4>" * render_md(state, b; base = VALIDATION_DOCS) for (t, b) in ids.sections], "\n")
    push!(secs, section("glossary", "Glossary", glhtml, lead = "Plain definitions of the words the pages use."))

    push!(
        secs,
        section(
            "references",
            "References",
            references_html(state),
            lead = "Every report the recreation rests on, with a link to its official copy.",
        ),
    )
    push!(
        secs,
        section(
            "troubleshoot",
            "If something fails",
            render_md(state, md_block(readme, "If something fails"); base = REPO_ROOT),
        ),
    )
    return secs
end

function references_html(state)
    src = read(joinpath(REA, "references", "SOURCES.md"), String)
    rows = Tuple{String,String,String}[]
    for line in split(src, '\n')
        startswith(line, "| `") || continue
        cells = strip.(split(strip(line), "|"))[2:(end-1)]
        length(cells) >= 3 || continue
        push!(rows, (strip(cells[1], '`'), String(cells[2]), String(cells[3])))
    end
    host(u) =
        occursin("ntrs.nasa.gov", u) ? "NASA Technical Reports Server" :
        occursin("doi.org", u) ? "the publisher (DOI)" : replace(u, r"^https?://([^/]+).*" => s"\1")
    link(u) =
        startswith(u, "http") ? "<a href=\"$(esc(u))\" target=\"_blank\" rel=\"noopener\">$(esc(host(u)))</a>" : esc(u)
    body = join(["<tr><td>$(md_inline(r))</td><td>$(link(u))</td></tr>" for (_, r, u) in rows], "\n")
    return """
    <p>The first three are PAIN itself: its method (CR-3813), its user manual (CR-172425) and NASA's own validation
    (CR-172428). The rest are the measurements and methods the checks and the aircraft comparisons compare with. The
    copies are kept on the author's machine, not in the public repository; each is linked to its official copy here, and
    the list with file names and checksums is
    $(doc_link(state, "references/SOURCES.md")).</p>
    <table class="refs"><tr><th>Report</th><th>Official copy</th></tr>
    $(body)
    </table>
    <p class="dim">The aircraft examples have their own sources, listed on their pages: the
    <a href="examples/atr72_500.html#sources">ATR 72-500</a>, the <a href="examples/q400.html#sources">Dash 8 Q400</a> and the
    <a href="examples/merlin_ivc.html#sources">Merlin IVC</a>.</p>
    """
end

# ---- User guide ------------------------------------------------------------------------------------------------------
function atr_summary(state; full::Bool)
    dir = joinpath(REA, "PAIN.jl", "examples", "atr72_500")
    R = JSON3.read(read(joinpath(dir, "results.json"), String))
    base = R.rows[1]
    lo, hi = extrema(r.tones_dBA for r in R.rows)
    mu = R.measured.muller
    H1 = base.both_engines_harmonic_SPL_dB[1]
    f1(x) = @sprintf("%.1f", x)
    tiles =
        "<div class=\"tiles\">" *
        tile("Predicted propeller tones, baseline", "$(f1(base.tones_dBA)) dB(A)") *
        tile("Spread when one assumed input changes", "$(f1(lo))–$(f1(hi)) dB(A)") *
        tile(
            "First tone: predicted / measured",
            "$(f1(H1)) / $(f1(mu.tone1_dB)) dB",
            "cabin average / one seat, Class 1",
        ) *
        tile("Blade passing frequency", "$(f1(base.bpf_Hz)) Hz") *
        "</div>"
    lead = """<p>An ATR 72-500 in cruise, both engines: what the tool predicts for the propeller tones in the cabin, from
      the maker's printed data where it exists and assumed values where it does not. <b>It is not a validation:</b>
      the blade shape, the fuselage structure and the power flown are not published, so there is no verdict. Two
      measurements are set beside it: one with a Class 1 meter and a recording that resolves the propeller's first tone
      (Müller et al., ICAS 2022), and one of overall levels from a phone app (Lee et al. 2023), context only.</p>"""
    why = """<p>The Class 1 measurement, at one seat in cruise at 17,000 ft, puts the propeller's first tone at about
      $(f1(mu.tone1_dB)) dB, well clear of the broadband noise around it, so other sources hardly affect it. The prediction
      for that tone is $(f1(H1)) dB, about $(round(Int, H1 - mu.tone1_dB)) dB higher; one seat against the cabin average
      and a level read from a plot (about ±3 dB) do not cover that gap. No realistic lining closes it (below); the cabin's
      damping, now from a furnished regional-airliner cabin measured by DLR, took 7.5 dB off it; what remains is more than
      vibration absorbers and synchrophasing are reported to remove, and its cause is open. The full example page shows
      the run, the study table and both measurements.</p>"""
    run = """<p>To run it again: in PowerShell, from <code>PAIN_Program\\PAIN.jl\\examples\\atr72_500</code>,
      <code>julia --project=../.. run_atr72_study.jl</code>. It reads <code>atr72_500_cruise.json</code> and
      writes <code>results.json</code> and the page.</p>"""
    open_link = "<p><a class=\"button\" href=\"examples/atr72_500.html\">Open the full ATR 72-500 example: inputs, sources, outputs and the diagnostic</a></p>"
    return lead * tiles * why * (full ? run : "") * open_link
end

# ---- Aircraft comparisons (author 2026-12-20: "instead of putting these comparisons into methodology and validation i
# think it should have its own separate page") ----------------------------------------------------------------------------
const AIRCRAFT_REPORT = joinpath(DOCS, "history", "reports", "aircraft_comparisons_2026-12-20.md")

function q400_summary(state)
    dir = joinpath(REA, "PAIN.jl", "examples", "q400")
    R = JSON3.read(read(joinpath(dir, "results.json"), String))
    C = JSON3.read(read(joinpath(dir, "q400_cruise.json"), String))
    base = R.rows[1]
    lo, hi = extrema(r.tones_dBA for r in R.rows)
    f1(x) = @sprintf("%.1f", x)
    M = R.measured
    front = only(x for x in M.cruise_table1 if x.seat == "front")
    band(v, f) = (i = findfirst(x -> x.band_Hz == f, v); i === nothing ? nothing : v[i].dB)
    H = base.both_engines_harmonic_SPL_dB
    tiles =
        "<div class=\"tiles\">" *
        tile("Predicted propeller tones, baseline", "$(f1(base.tones_dBA)) dB(A)", "no noise suppression") *
        tile("Spread when one assumed input changes", "$(f1(lo))–$(f1(hi)) dB(A)") *
        tile("Measured, front seat, cruise", "$(f1(front.dBA)) dB(A)", "all sources, suppression working") *
        tile(
            "First tone: predicted / measured",
            "$(f1(H[1])) / $(f1(band(M.front_fig2_bands, 80))) dB",
            "cabin average / front seat, 80 Hz band, suppression working",
        ) *
        tile("Blade passing frequency", "$(f1(base.bpf_Hz)) Hz") *
        "</div>"
    rows = join(
        [
            begin
                b = (80, 160, 250)[h]
                on = band(M.front_fig2_bands, b)
                off = band(M.nvs_off_estimate, b)
                "<tr><td>$(h == 1 ? "First" : h == 2 ? "Second" : "Third") ($(round(Int, h * base.bpf_Hz)) Hz)</td>" *
                "<td>$(f1(H[h]))</td><td>$(on === nothing ? "–" : f1(on))</td><td>$(off === nothing ? "–" : "≈ " * f1(off))</td></tr>"
            end for h = 1:3
        ],
        "\n",
    )
    table = """<table><tr><th>Tone</th><th>Predicted, both engines (dB)</th><th>Measured, suppression on (dB)</th>
      <th>Estimate with it off (dB)</th></tr>$(rows)</table>
      <p class="dim">Measured: NIOSH HETA 2002-0354-2931 (Horizon Air, May 2003), front seat in cruise, the 1/3-octave bands
      holding the tones read from its Fig. 2 (about ±1 dB). "Off": those bands plus the reductions Bombardier gives for its
      noise and vibration suppression, 11.3 dB at 80 Hz and 17.0 dB at 160 Hz (quoted by NIOSH) — an estimate.</p>"""
    lead = """<p>A Dash 8-400 (Q400) in cruise, both engines, from the published data: the R408 propeller's size and blade
      count, the cruise power, altitude and speed, and the fuselage's skin, frame and stringer spacing and trim as NASA prints
      them after a study of a Q400 fuselage section. <b>It is not a validation:</b> the blade shape, the propeller's exact
      place, the stiffener and floor sections (another aircraft's are used) and the seat are not published, and every published cabin measurement was taken with the Q400's active noise and
      vibration suppression working, which this tool does not model.</p>"""
    off1 = band(M.nvs_off_estimate, 80)
    H1min = minimum(r.both_engines_harmonic_SPL_dB[1] for r in R.rows)
    why = """<p>The first tone is predicted about $(round(Int, H[1] - band(M.front_fig2_bands, 80))) dB above the band that
      holds it in the measurement, which was taken with the suppression working. Against the estimate with the
      suppression off it is about $(round(Int, H[1] - off1)) dB above, but that estimate is not a measurement: it adds
      Bombardier's quoted reductions, which already include the suppression's vibration absorbers on the frames. The
      second tone is about $(round(Int, band(M.nvs_off_estimate, 160) - H[2])) dB under its estimate; the third is under
      the measurement. The assumed inputs move the propeller tones by at most $(f1(hi - lo)) dB(A), and even the lowest
      first tone in the study is $(f1(H1min - off1)) dB above the estimate. What remains is more than propeller
      synchrophasing alone (a few dB) is reported to remove; as on the ATR, its cause is not established. The cabin is
      damped as a furnished regional-airliner cabin measured by DLR; with the lining's damping alone the first tone was
      112.5 dB (below, "What they say together").</p>"""
    open_link = "<p><a class=\"button\" href=\"examples/q400.html\">Open the full Dash 8 Q400 example: inputs, sources, outputs and the study table</a></p>"
    return lead * tiles * table * why * open_link
end

function merlin_summary(state)
    R = JSON3.read(read(joinpath(REA, "PAIN.jl", "examples", "merlin_ivc", "results.json"), String))
    f1(x) = @sprintf("%.1f", x)
    c, p = R.code.both, R.pain.both
    meas = collect(Float64, R.measured)
    dp = c .- p
    dm = c .- meas
    verdict = R.verdict == "met" ? "Met" : R.verdict == "not_met" ? "Not met" : "No verdict"
    counts = join(["$k $(R.within_counts[k])/5" for k in ("downsweep", "upsweep", "both sides")], ", ")
    every = all(abs(x) <= 3 for x in vcat(R.code.downsweep .- R.pain.downsweep, R.code.upsweep .- R.pain.upsweep, dp))
    tiles =
        "<div class=\"tiles\">" *
        tile("Against NASA's PAIN, same inputs", verdict, "$(counts) within ±3 dB") *
        tile("This code − PAIN, both propellers", "$(f1(minimum(dp)))…$(f1(maximum(dp))) dB") *
        tile("This code − measured", "$(f1(minimum(dm)))…$(f1(maximum(dm))) dB", "information only") *
        tile("Blade passing frequency", "$(f1(R.bpf_Hz)) Hz") *
        "</div>"
    rows = join(
        [
            "<tr><td>$k ($(round(Int, k * R.bpf_Hz)) Hz)</td><td>$(f1(c[k]))</td><td>$(f1(p[k]))</td><td>$(f1(meas[k]))</td></tr>"
            for k in eachindex(c)
        ],
        "\n",
    )
    table = "<table><tr><th>Tone</th><th>This code (dB)</th><th>NASA's PAIN (dB)</th><th>Measured in flight (dB)</th></tr>$(rows)</table>"
    lead = """<p>NASA's flight run 10 of a Merlin IVC twin turboprop, both propellers, from NASA's own printed inputs: the
      structure, the trim, the cabin, and the propeller's pressure on the fuselage, which NASA computed with its ANOPP
      program. Every input is printed, so <b>this one carries a verdict</b>, against NASA's printed prediction; it checks
      the cabin half of the tool, not the propeller half. The measured flight levels are information only.</p>"""
    sg(v) = join([(x > 0 ? "+" : "") * f1(x) for x in v], ", ")
    ks = unique(Int(R.within_counts[k]) for k in ("downsweep", "upsweep", "both sides"))
    where =
        every ? "at every tone" :
        length(ks) == 1 ? "at $(only(ks)) of 5 tones on each side and for both together" : "in $(counts) tones"
    why = """<p>With the tool as it ships, it reproduces NASA's prediction within 3 dB $(where): this code − PAIN, tones 1–5, $(sg(dp)) dB. Against the measurement (information): this code
      $(sg(dm)) dB, NASA's own prediction $(sg(p .- meas)) dB. Nothing was adjusted to bring either closer.</p>"""
    open_link = "<p><a class=\"button\" href=\"examples/merlin_ivc.html\">Open the full Merlin IVC page: every input, NASA's structure deck and all three comparisons</a></p>"
    return lead * tiles * table * why * open_link
end

function do728_summary(state)
    R = JSON3.read(read(joinpath(REA, "PAIN.jl", "examples", "do728", "results.json"), String))
    f1(x) = @sprintf("%.1f", x)
    n = length(R.tones_Hz)
    meas = collect(Float64, R.measured_fig7_mean_dB)
    lo = [minimum(r.cabin_avg_dB[h] for r in R.rows) for h = 1:n]
    hi = [maximum(r.cabin_avg_dB[h] for r in R.rows) for h = 1:n]
    inside = count(h -> lo[h] <= meas[h] <= hi[h], 1:n)
    rows = join(
        [
            "<tr><td>$(round(Int, R.tones_Hz[h])) Hz</td><td>$(f1(R.rows[1].cabin_avg_dB[h]))</td><td>$(f1(lo[h]))–$(f1(hi[h]))</td><td>$(f1(meas[h]))</td></tr>"
            for h = 1:n
        ],
        "\n",
    )
    table = "<table><tr><th>Tone</th><th>Baseline, cabin average (dB)</th><th>Spread over the study (dB)</th><th>Measured near the lining (dB)</th></tr>$(rows)</table>"
    lead = """<p>DLR excited the fuselage of its Dornier Do728 test aircraft (on the ground, cabin fully equipped) with a
      loudspeaker array playing an open rotor's first five tones, and measured the cabin. Published: the tones, the outside
      level at one point, the cabin's reverberation time and width, and the levels near the lining. Not published: the
      outside field's shape, the structure, the lining, the cabin length. <b>A sensitivity study, no verdict:</b> PAIN is
      run with the published values and assumed ones, changing one assumed input per row.</p>"""
    why = """<p>The measurement falls inside the study's spread at $(inside) of $(n) tones. The spread is wide because so much
      is unknown, and the measurement is near the lining (DLR found about 10 dB more there than near the aisle), while PAIN
      gives the cabin's average. It shows how much the unpublished inputs matter, not whether the tool is right.</p>"""
    open_link = "<p><a class=\"button\" href=\"examples/do728.html\">Open the full Do728 study: inputs, sources, every row and the measurements</a></p>"
    return lead * table * why * open_link
end

function page_aircraft(state, rec)
    rep = read(AIRCRAFT_REPORT, String)
    secs = []
    push!(
        secs,
        section(
            "why",
            "Which carry a verdict",
            """<p>Each aircraft is run through the tool and set beside what was measured in its cabin. A verdict needs
              every input printed or measured. The <b>Merlin IVC</b> has that: NASA printed every input of its flight run,
              including the propeller's pressure on the fuselage, and what its own program predicted, so it carries a
              verdict against NASA's program. The <b>ATR 72-500</b>, the <b>Dash 8 Q400</b> and the <b>Commander 695A</b>
              do not: some inputs (the blade's shape above all) are not published and are assumed. The <b>Dornier Do728</b>
              ground test is a sensitivity study: most of its inputs are unknown, so it shows how far the prediction moves
              with them. They show what the tool predicts for a real aircraft and where it differs, not whether it is
              right. Every case with a verdict
              is on the <a href="validation.html">Validation</a> page.</p>""",
            lead = "Real aircraft against their cabin measurements.",
        ),
    )
    push!(
        secs,
        section(
            "atr",
            "ATR 72-500 in cruise",
            atr_summary(state; full = true) *
            "<h3>What lining would match the measurement?</h3>" *
            "<p class=\"dim\">Run on 2026-12-20, before the cabin damping was added (the cabin then damped by the lining " *
            "alone), so these levels are higher than the example's now; what they show, that no realistic lining closes " *
            "the gap, still holds.</p>" *
            render_md(state, md_block(rep, "1. ATR 72-500: what lining would match the measurement"); shift = 1),
            lead = "The first tone, measured with a Class 1 meter, is predicted about 23 dB too high.",
        ),
    )
    push!(
        secs,
        section(
            "q400",
            "Dash 8 Q400 in cruise",
            q400_summary(state),
            lead = "The first tone is predicted about 18 dB above the measured band; the measured cabin had active noise suppression, and against an estimate with it off the gap is about 7 dB.",
        ),
    )
    push!(
        secs,
        section(
            "merlin",
            "Merlin IVC in flight (NASA flight run 10)",
            merlin_summary(state),
            lead = "Every input printed by NASA: a verdict against NASA's program.",
        ),
    )
    push!(
        secs,
        section(
            "do728",
            "Dornier Do728 ground test (sensitivity study)",
            do728_summary(state),
            lead = "A loudspeaker array in place of a propeller; most inputs assumed.",
        ),
    )
    c695 = [
        c for c in ("CR178004_C695A_CABIN_DBA_VS_MEAS", "CR178004_C695A_CABIN_TONES_VS_MEAS") if
        haskey(rec, c) && haskey(PAIN.VALIDATION_CASES, c)
    ]
    push!(
        secs,
        section(
            "c695a",
            "Commander 695A in flight",
            "<p>The tool run end to end against NASA's flight measurements of a Commander 695A (CR-178004). No verdict: the " *
            "blade, the cabin cross-section and the stiffener sections are not printed, so they are assumed, and the cabin is " *
            "rectangular, which PAIN's cylinder with a floor cannot represent.</p>" *
            (
                isempty(c695) ? "" :
                "<div class=\"cards\">" *
                join([case_card(state, c, rec; tag = "aircraft · no verdict") for c in c695], "\n") *
                "</div>"
            ) *
            "<p><a class=\"button\" href=\"commander-695a.html\">Open the full Commander 695A page: inputs, sources, what was assumed, and all four comparisons</a></p>",
            lead = "NASA's flight measurements of a twin turboprop.",
        ),
    )
    push!(
        secs,
        section(
            "together",
            "What they say together",
            """<p>As first run, with the cabin damped by its lining alone, the first propeller tone on both the ATR 72-500
              and the Q400 was predicted well above the measurement (on the Q400 about 12 dB above its estimate with the
              suppression off), the second was close, and the higher tones were under. Diagnostic runs (no verdict, nothing
              adopted) looked for the cause:</p>
              <ul>
              <li><b>Not the lining's transmission.</b> No realistic ATR lining closes the gap; only a panel about ten times
              heavier than the Q400's real one does.</li>
              <li><b>Not the assumed blade.</b> Four full-scale blades from NACA Report 1377, scaled and given real XFOIL
              airfoil data, put the outside level within 0.6–2.2 dB of the stand-in blade, and higher: at a given power the
              first tone outside depends little on the blade's detail.</li>
              <li><b>Partly the cabin's damping.</b> With a lining, this model damps the cabin only by the lining's
              absorption, a loss factor of about 0.015–0.019 for the cabin modes near the first tone. A reverberation time
              of 0.2–0.3 s implies 4–7 times more (assumed: a foam-lined A320 test section measured 0.15–0.2 s, which its
              authors call slightly below real A320 cabins; 0.3 s is an assumed upper value). With that damping the first tone falls
              7–11 dB: the Q400 then lies 3–6 dB above its estimate with the suppression off, and the ATR 8–11 dB(A) above
              its phone-app measurement. At the time this was taken to be the size of the vibration absorbers and propeller
              synchrophasing the model does not include; it is not (see "Applied", below).</li>
              <li><b>Why the Merlin matches.</b> Its lined cabin is as lightly damped, but it is five times smaller: only 2
              cabin modes lie in its first tone's band (13 in the ATR's, 8 in the Q400's), so the tone is off resonance and
              more damping changes it by under 1 dB.</li>
              </ul>
              <p><b>How strong this evidence is.</b> The damping change rests on the diagnostics (with only a lining, the model
              damps a cabin far less than a furnished one is damped) and on a pattern across measurements that are each weak:
              the ATR's phone-app levels (no source separation, unknown accuracy near 100 Hz), the Q400's estimate with its
              suppression off (built from quoted reductions), and the Do728 study (mostly assumed inputs). No single one would
              carry it. The ATR's Class 1 measurement, found afterwards, resolves the first tone and is the strongest of them;
              it shows the first tone still about 23 dB high after the change. Run one input at a time, the power flown, the
              assumed structure, the floor angle and the cabin's length each move it by at most 4.1 dB, so the cause of the
              rest is not established: it needs the ATR's structure, its cruise power, or a measurement with the vibration
              absorbers off.</p>
              <p><b>Applied to the ATR and Q400 examples (2026-12-21).</b> No reverberation time is published for either
              cabin, so both now take the one DLR measured, per band, in the furnished cabin of a Dornier Do728 regional
              airliner (Misol 2019), through PAIN's cabin loss-factor input (cards 16–18), marked as an assumption from
              another aircraft and chosen after the diagnostics. The ATR's baseline fell from 96.9 to 89.3 dB(A), its first
              tone from 116.1 to 108.6 dB; the Q400's from 90.0 to 84.7 dB(A), its first tone from 112.5 to 106.9 dB. That
              input replaces the lining's own damping, so where the lining absorbs more than the measured cabin, as near the
              Q400's third tone, that tone rose (67.3 to 74.1 dB).</p>
              <p><b>What remains, compared the same way on both.</b> Against what was measured, the first tone is about
              23 dB high on the ATR (its Class 1 tone) and about 18 dB high on the Q400 (the 80 Hz band at the front seat,
              with the suppression working). The Q400 alone has a published figure for what its suppression removes; added
              back, it leaves about 7 dB. That figure already includes the Q400's vibration absorbers on the frames, so what
              is left is more than synchrophasing alone (a few dB) is reported to remove, though not more than
              synchrophasing, the study's spread and the assumed structure (at most 2.6 dB down each), the reading of a bar chart (about ±1 dB) and one
              seat against the cabin average add up to: a sum of unknowns, not a cause found. No such figure is published
              for the ATR, nor whether the aircraft measured had absorbers; if it had, the 10–13 dB reported for tuned
              absorbers in general and 1.5–3 dB for synchrophasing would leave about 7–11 dB. Neither aircraft's remainder has an established
              cause; the ATR's was run one input at a time (at most 4.1 dB each).</p>
              <p>The records: $(doc_link(state, "docs/history/reports/aircraft_comparisons_2026-12-20.md", "the aircraft comparisons report")) and
              $(doc_link(state, "docs/history/reports/issue060_first_tone_2026-12-21.md", "the first-tone diagnostics"))</p>""",
            lead = "The first tone is too high on both; too little cabin damping explained part of it (now applied), and on both the cause of the rest is not established.",
        ),
    )
    return secs
end

# ISSUE-055 (2026-12-10): the guide opens with the window, step by step in pipeline order. Each step of
# site/content/user_guide.md gets the window's pictures (docs/figures/gui, made by
# PAIN.jl/scripts/run/capture_gui_guide.jl) and the rows of its input tabs from INPUTS_AND_SETTINGS.md's table.
const GUI_FIGS = joinpath(DOCS, "figures", "gui")
const GUIDE_STEPS = Dict(   # step number => (input tabs whose picture and rows it shows, other pictures)
    1 => (String[], ["window"]),
    2 => (["Run"], String[]),
    3 => (["Propeller", "Flight", "Placement", "Numerics: Source"], String[]),
    4 => (["Numerics: Grid", "Numerics: Blocking"], String[]),
    5 => (["Cabin", "Numerics: Cabin modes"], String[]),
    6 => (["Structure", "Numerics: Structural modes"], String[]),
    7 => (["Damping and trim", "Bands"], String[]),
    8 => (["Numerics: Coupling", "Numerics: Tones"], String[]),
    9 => (["Broadband (not a window field)"], String[]),
    10 => (String[], ["run"]),
    11 => (String[], ["cabin_modes", "mode_viewer_cabin", "mode_viewer"]),
    12 => (String[], ["coverage", "validation", "printed_outputs"]),
)
const GUI_CAPTIONS = Dict(
    "window" => "The window as it opens: the Run tab, the inputs on the left, the results on the right.",
    "run" => "After Run on the built-in project.",
    "validation" => "The Validation tab after running CR172428_TABLE12_ETAT2_LEVELS_VS_PAIN.",
    "printed_outputs" => "The Printed outputs tab: NASA's printed tables beside this code's numbers.",
    "cabin_modes" => "The Cabin modes tab: the cabin and wall modes in 3D.",
    "mode_viewer_cabin" => "Open in new window: the 3D viewer on cabin mode 5 at q = 1, coloured by pressure.",
    "mode_viewer" => "The same viewer on wall mode 6, picked from its menu: the shell and floor deformed (exaggerated), coloured by displacement.",
    "coverage" => "The Coverage tab: the cases with a verdict.",
)
gui_slug(s) = strip(replace(lowercase(String(s)), r"[^a-z0-9]+" => "_"), '_')

function gui_fig(state, name, caption; small = false)
    rel = asset!(state, joinpath(GUI_FIGS, name * ".png"))
    isempty(rel) && (@warn "window picture missing; run PAIN.jl/scripts/run/capture_gui_guide.jl" name; return "")
    return "<figure class=\"case-fig gui-fig$(small ? " small" : "")\"><img loading=\"lazy\" src=\"$(esc(rel))\" " *
           "alt=\"$(esc(caption))\"><figcaption>$(esc(caption))</figcaption></figure>"
end

"""The rows of INPUTS_AND_SETTINGS.md's table of every input, by group (the first column dropped), each with the anchor
the window's "more" link opens (`PAIN.gui_input_anchor`, "" for a row that is not a window field). Warns when a row's
"What it is" differs from the window's tooltip for that input, which it repeats."""
function input_rows_by_group(inp)
    tips = Dict(s.group * "|" * s.label => s.tip for s in PAIN.gui_input_specs())
    anchors = Dict(s.group * "|" * s.label => PAIN.gui_input_anchor(s.key) for s in PAIN.gui_input_specs())
    for s in PAIN.PAIN_SETTING_SPECS
        s.key in PAIN.GUI_BROADBAND_SETTINGS && (tips["Broadband (not a window field)|"*s.label] = s.tip)
    end
    rows = Dict{String,Vector{Pair{String,String}}}()
    blk = md_block(inp, "Every input and its source")
    i = findfirst("\n| Group |", blk)       # the table of every input; the reports' table above it is skipped
    for l in split(i === nothing ? blk : blk[first(i):end], '\n')
        m = match(r"^\|\s*([^|]+?)\s*(\|.*)$", l)
        (m === nothing || m.captures[1] == "Group" || startswith(m.captures[1], "---")) && continue
        g = String(m.captures[1])
        cells = strip.(split(l, " | "))
        tip = get(tips, g * "|" * cells[2], nothing)
        (tip === nothing || replace(cells[3], "\\|" => "|") != tip) &&
            @warn "INPUTS_AND_SETTINGS.md's explanation differs from the window's tooltip" g cells[2]
        push!(get!(rows, g, Pair{String,String}[]), get(anchors, g * "|" * cells[2], "") => String(m.captures[2]))
    end
    unseen = setdiff(values(anchors), (first(r) for rs in values(rows) for r in rs))
    isempty(unseen) || @warn "window fields without a row in INPUTS_AND_SETTINGS.md" unseen
    return rows
end

"""Give each body row of a rendered table the id of its input (in order), so a link can land on it."""
function anchor_rows(html::AbstractString, ids::Vector{String})
    out = IOBuffer()
    i = 0
    pos = 1
    for m in eachmatch(r"<tr>", html)
        write(out, html[pos:prevind(html, m.offset)])
        pos = m.offset + length("<tr>")
        i += 1                                      # the first <tr> is the header
        id = i >= 2 && i - 1 <= length(ids) ? ids[i-1] : ""
        write(out, isempty(id) ? "<tr>" : "<tr id=\"$(id)\">")
    end
    write(out, html[pos:end])
    return String(take!(out))
end

function guide_step_extras(state, n, rows)
    groups, pics = get(GUIDE_STEPS, n, (String[], String[]))
    out = IOBuffer()
    for g in groups
        haskey(rows, g) || (@warn "no input rows for group" g; continue)
        pic = startswith(g, "Broadband") ? "" : gui_fig(state, "inputs_" * gui_slug(g), "The $(g) tab"; small = true)
        tbl =
            "| Input | What it is | Unit | Default | Source of the default |\n|---|---|---|---|---|\n" *
            join(last.(rows[g]), "\n")
        write(
            out,
            "<div class=\"gui-step\">",
            pic,
            "<div class=\"gui-table\">",
            anchor_rows(render_md(state, tbl; base = GUIDE_DOCS), first.(rows[g])),
            "</div></div>",
        )
    end
    for p in pics
        write(out, gui_fig(state, p, get(GUI_CAPTIONS, p, p)))
    end
    return String(take!(out))
end

"""The key to the source column, lifted from INPUTS_AND_SETTINGS.md: the reports it names, with links, and what a User
Manual "card" is (from "**The reports named in the sources.**" to the table of every input)."""
function sources_key(state, inp)
    blk = md_block(inp, "Every input and its source")
    i = findfirst("**The reports named in the sources.**", blk)
    j = findfirst("\n| Group |", blk)
    (i === nothing || j === nothing) &&
        (@warn "INPUTS_AND_SETTINGS.md: the key to the sources was not found"; return "")
    return "<h3>The reports named in the source column</h3>" *
           render_md(state, strip(blk[nextind(blk, last(i)):first(j)]); base = GUIDE_DOCS)
end

function page_user_guide(state)
    guide = read(joinpath(SITE_DIR, "content", "user_guide.md"), String)
    readme = read(README_MD, String)
    inp = read(joinpath(GUIDE_DOCS, "INPUTS_AND_SETTINGS.md"), String)
    rows = input_rows_by_group(inp)
    used = Set{String}()
    secs = []
    ids = [
        "open" => "Open the window",
        "inputs" => "Enter the inputs, stage by stage",
        "results" => "Run and read the results",
    ]
    leads = Dict(
        "open" => "Open the program window and choose what to run.",
        "inputs" => "Every input tab in pipeline order, with each input's unit, default and source.",
        "results" => "Run the project and read what each tab shows.",
    )
    gs = Dict(h2_sections(guide).sections)
    for (id, title) in ids
        body = get(gs, title, "")
        isempty(body) && (@warn "user guide section not found" title; continue)
        chunks = split(body, r"\n(?=### )")
        html = IOBuffer()
        for ch in chunks
            write(html, render_md(state, ch))
            m = match(r"^### Step (\d+)\b", ch)
            if m === nothing
                id == "inputs" && write(html, sources_key(state, inp))
                continue
            end
            n = parse(Int, m.captures[1])
            foreach(g -> push!(used, g), first(get(GUIDE_STEPS, n, (String[], String[]))))
            write(html, guide_step_extras(state, n, rows))
        end
        if id == "results"
            win = md_block(readme, "The program window")   # its pill table, lifted as it is
            i = first(findfirst("| Pill |", win))
            write(
                html,
                "<h3>The run-status box</h3>",
                render_md(state, win[i:prevind(win, first(findnext("\n\n", win, i)))]; base = REPO_ROOT),
            )
        end
        push!(secs, section(id, title, "<div class=\"prose\">" * String(take!(html)) * "</div>"; lead = leads[id]))
    end
    missing_groups = setdiff(keys(rows), used)
    isempty(missing_groups) || @warn "input groups not shown in the user guide" missing_groups
    push!(
        secs,
        section(
            "atr",
            "Example: real aircraft",
            "<p>Real aircraft run end to end, with every input's source, are on the <a href=\"aircraft.html\">Aircraft " *
            "comparisons</a> page: the ATR 72-500, the Dash 8 Q400, the Merlin IVC and the Commander 695A, each with a page of its " *
            "inputs and sources.</p>",
            lead = "On the Aircraft comparisons page.",
        ),
    )
    wt = read(joinpath(GUIDE_DOCS, "WALKTHROUGH.md"), String)
    push!(
        secs,
        section(
            "reading-a-case",
            "Reading a validation case",
            render_md(state, md_block(wt, "Part 2 — reading a validation case"); base = GUIDE_DOCS),
            lead = "How a registered check is run, and how to read its table.",
        ),
    )
    return secs
end

# ---- Commander 695A page (2026-12-10, author: "needs something similar to the full atr 72-500 example inputs sources
# and a coverage map should also explain if the inputs were tuned") ----------------------------------------------------
const C695_CASES = [
    "CR178004_C695A_CABIN_DBA_VS_MEAS",
    "CR178004_C695A_CABIN_TONES_VS_MEAS",
    "CR178004_C695A_SEAT_TONES_VS_MEAS",
    "CR178004_C695A_EXTERIOR_TONES_VS_MEAS",
]
const C695_PAGE = Page(
    "c695",
    "commander-695a.html",
    "Commander 695A in flight",
    "A real aircraft run end to end: inputs and their sources, what was assumed, and the results.",
)
const C695_PRINTED = [   # key of the case file's printed_inputs => (what it is, unit)
    "num_blades" => ("Blades", ""),
    "propeller_diameter_m" => ("Propeller diameter", "m"),
    "tip_clearance_m" => ("Tip clearance from the fuselage", "m"),
    "skin_thickness_m" => ("Skin thickness", "m"),
    "frame_spacing_m" => ("Frame spacing", "m"),
    "longeron_waterlines_in" => ("Longeron waterlines", "in"),
    "propeller_plane_station_in" => ("Propeller plane station", "in"),
    "cabin_front_station_in" => ("Cabin front station", "in"),
    "rotation" => ("Rotation", ""),
]
const C695_ASSUMED = [   # key of the case file's assumptions => what it is
    "blade" => "Blade shape (chord, twist) and airfoil",
    "cross_section" => "Cabin cross-section",
    "theta0_deg" => "Floor angle",
    "L_m" => "Barrel and cabin length",
    "r_p_m" => "Hub distance from the fuselage axis",
    "phi_p_deg" => "Hub angle around the fuselage",
    "z_p_m" => "Propeller plane from the cabin front",
    "rotation_direction" => "Rotation sign in PAIN's convention",
    "d_stringer_m" => "Stringer spacing",
    "stiffener_sections" => "Stiffener sections and material",
    "m_wall_kg_m2" => "Wall mass per area",
    "eta_n_bare" => "Cabin loss factor",
    "n_harmonics" => "Tones computed",
    "two_engines" => "Two engines",
]

function page_commander695a(state, rec)
    md = read(joinpath(SITE_DIR, "content", "commander695a.md"), String)
    cfg = JSON3.read(read(joinpath(REA, "PAIN.jl", "examples", "commander695a_cr178004.json"), String))
    secs = []
    cases = [c for c in C695_CASES if haskey(rec, c)]
    isempty(cases) && error("no Commander 695A case in the recorded snapshot")
    f1(x) = @sprintf("%.1f", x)
    tiles =
        "<div class=\"tiles\">" *
        join([
            begin
                r = rec[c]
                tile(
                    esc(PAIN.case_plain_title(c)),
                    "$(r.n_within) of $(r.n_rows)",
                    "within the form's tolerance · median gap $(f1(r.median_abs)) $(esc(r.unit))",
                )
            end for c in cases
        ]) *
        "</div>"
    push!(
        secs,
        section(
            "about",
            "What it is",
            render_md(state, md_block(md, "What it is")) *
            tiles *
            "<p class=\"dim\">Counts from the recorded snapshot; no verdict.</p>";
            lead = "A real aircraft run end to end, with no verdict.",
        ),
    )

    png = joinpath(state.outdir, "assets", "img", "chain_coverage_c695.png")
    mkpath(dirname(png))
    PAIN.plot_coverage_chart(png; rec, verdict_only = false, ids = cases)
    push!(
        secs,
        section(
            "coverage",
            "What it covers",
            "<p>Each bar spans the part of the program a comparison runs: the cabin dB(A) and the cabin tones run the whole " *
            "chain from the blade, the outside tones stop at the skin. All four are compared with measurement and carry no " *
            "verdict (drawn pale).</p><figure class=\"case-fig wide\"><img loading=\"lazy\" src=\"assets/img/chain_coverage_c695.png\" " *
            "alt=\"coverage of the four Commander 695A comparisons\"><figcaption>The four comparisons on the program's chain.</figcaption></figure>";
            lead = "The part of the program each comparison runs.",
        ),
    )

    pr = cfg.printed_inputs
    prow = join(
        [
            "| $(lab) | $(esc(string(haskey(pr, Symbol(k)) ? (pr[Symbol(k)] isa AbstractVector ? join(pr[Symbol(k)], ", ") : pr[Symbol(k)]) : "—"))) | $(u) | CR-178004 secs. 2.1–2.4 |"
            for (k, (lab, u)) in C695_PRINTED
        ],
        "\n",
    )
    cond = "| Altitude, airspeed, outside air temperature, cabin altitude, rpm and shaft power of each engine | per condition | — | CR-178004 Table 4 (18 conditions of flight 3) |"
    printed = "| Input | Value | Unit | Source |\n|---|---|---|---|\n" * prow * "\n" * cond
    asm = cfg.assumptions
    arow = join(
        [
            "| $(lab) | $(replace(string(asm[Symbol(k)]), "|" => "\\|")) |" for
            (k, lab) in C695_ASSUMED if haskey(asm, Symbol(k))
        ],
        "\n",
    )
    assumed = "| Input | What was assumed, and why |\n|---|---|\n" * arow
    push!(
        secs,
        section(
            "inputs",
            "Inputs and their sources",
            "<h3>Printed for this aircraft</h3>" *
            render_md(state, printed) *
            "<h3>Assumed (not printed for the 695A)</h3>" *
            render_md(state, assumed) *
            "<p>The case file, with every value tagged measured or assumed: $(doc_link(state, "PAIN.jl/examples/commander695a_cr178004.json")).</p>";
            lead = "What is printed in CR-178004, and what had to be assumed.",
        ),
    )

    push!(
        secs,
        section(
            "tuning",
            "Was anything tuned?",
            render_md(state, md_block(md, "Was anything tuned?"));
            lead = "How each input was chosen, and the one fix made after a result was seen.",
        ),
    )

    io = IOBuffer()
    for c in cases
        info = PAIN.CASE_INFO[c]
        r = rec[c]
        fig = asset!(state, PAIN.validation_figure_path(c))
        print(
            io,
            "<h3>",
            esc(PAIN.case_plain_title(c)),
            " <span class=\"dim\">(",
            esc(c),
            ")</span></h3>",
            render_md(
                state,
                "**What it compares.** " *
                info.verifies *
                "\n\n**The form, fixed before the first run.** " *
                info.meaning *
                "\n\n**Recorded.** " *
                info.recorded,
            ),
            "<p class=\"scoreline\">Snapshot: <b>$(r.n_within)/$(r.n_rows)</b> within the form's tolerance · ",
            "median gap $(f1(r.median_abs)) $(esc(r.unit)) · largest $(f1(r.max_abs)) $(esc(r.unit)) · no verdict</p>",
            isempty(fig) ? "" :
            "<figure class=\"case-fig\"><img loading=\"lazy\" src=\"$(esc(fig))\" alt=\"$(esc(c)) recorded figure\"><figcaption>The recorded figure of $(esc(c)).</figcaption></figure>",
        )
    end
    push!(
        secs,
        section("results", "Results", String(take!(io)); lead = "The four comparisons, each with its recorded figure."),
    )
    push!(secs, section("sources", "Sources", render_md(state, md_block(md, "Sources"))))
    return secs
end

# ---- Methodology -----------------------------------------------------------------------------------------------------
# ISSUE-055 (2026-12-10): WALKTHROUGH.md part 1 (the run on NASA's test article, stage by stage) is shown under the
# stages it illustrates, not on the user guide; its "Things to try" (script edits) is not shown.
const WORKED = Dict(
    "source" => ["", "1.1 The grid (User Manual Fig. 3)"],   # "" = the run itself, before the first subsection
    "blocking" => ["1.2 Blocking, Eq. (43)", "1.3 Blocked pressure on the grid"],
    "mrp" => ["1.4 Modes"],
    "painmain" => ["1.5 Tones inside the cabin, Eq. (8)"],
)

function worked_example(state, id, wt)
    haskey(WORKED, id) || return ""
    part1 = md_block(wt, "Part 1 — the program, stage by stage")
    out = IOBuffer()
    for h in WORKED[id]
        md = isempty(h) ? first(split(part1, r"\n(?=### )")) : md_block(part1, h)
        md = replace(
            md,
            "Part 2 reads one." => "the user guide reads one ([Reading a validation case](user-guide.html#reading-a-case)).",
        )
        title = isempty(h) ? "The run" : replace(h, r"^\d+\.\d+\s+" => "")
        write(out, "<h3>On NASA's test article: $(esc(title))</h3>", render_md(state, md; base = GUIDE_DOCS))
    end
    return String(take!(out))
end

function render_stage(state, st::Stage, rec, method, wt)
    cases = stage_cases(st, rec)
    prose = IOBuffer()
    for (heading, markers) in st.prose
        body = get(method, heading, "")
        isempty(body) && (@warn "METHODOLOGY section not found" heading; continue)
        part = extract_parts(body, markers)
        isempty(strip(part)) && continue
        write(prose, shape_claims(fix_refs(state, md2html(part))))
    end
    # A ```mermaid block in the prose (the stage's knowns → steps → outputs) is drawn as a diagram; a stage with one
    # does not get the whole-chain diagram, which showed every stage (author 2026-12-10)
    prose_html = replace(
        String(take!(prose)),
        r"<pre><code class=\"language-mermaid\">(.*?)</code></pre>"s =>
            s"<figure class=\"diagram\"><pre class=\"mermaid\">\1</pre><figcaption>knowns → steps → what is passed on</figcaption></figure>",
    )
    diag =
        occursin("class=\"mermaid\"", prose_html) ? "" :
        diagram_html(
            stage_diagram(st.chain, cases, rec),
            "generated from CASE_RECORDS.md — the chain spans the coverage chart reads",
        )
    evidence = if isempty(cases)
        """<p class="note">No case ending at this stage carries a verdict. The checks here compare with another method,
        an identity or a property of a printed table, so they are verification, not validation. The evidence for this
        stage is in the cases that run through it to a later stage.</p>"""
    else
        by(group) = [c for (c, _) in cases if compared_with(c) == group]
        line(group, label) = (
            cs = by(group);
            isempty(cs) ? "" :
            "<p class=\"evidence\"><b>$(label):</b> " * join([case_chip(c, rec) for c in cs], " ") * "</p>"
        )
        "<div class=\"note\"><p class=\"evidence-head\">The cases with a verdict on this stage</p>" *
        line(VS_NASA, "Against NASA's PAIN") *
        line(VS_MEAS, "Against measurement") *
        "<p class=\"dim\">Each opens its card, criterion and figure on the Validation page.</p></div>"
    end
    met = count(c -> rec[c[1]].verdict == "met", cases)
    score =
        isempty(cases) ? "" :
        """<p class="scoreline"><b>$(length(cases))</b> case$(length(cases) == 1 ? "" : "s") with a verdict ·
<span class="ok">$(met) met</span> · <span class="miss">$(length(cases) - met) not met</span></p>"""
    return section(
        st.id,
        st.title,
        diag * "<div class=\"prose\">$(prose_html)$(worked_example(state, st.id, wt))</div>" * evidence;
        lead = esc(st.lead) * score,
    )
end

function page_methodology(state, rec, method, flow)
    secs = []
    glance = fix_refs(state, md2html(get(method, "1. The pipeline at a glance", "")))
    push!(
        secs,
        section(
            "pipeline",
            "The pipeline at a glance",
            diagram_html(mermaid_block(flow, 1), "the whole program (flowchart.md §1)") *
            "<div class=\"prose\">$(glance)</div>",
            lead = "Propeller noise at the skin → blocking → cabin and structural modes → interior SPL.",
        ),
    )
    wt = read(joinpath(GUIDE_DOCS, "WALKTHROUGH.md"), String)
    for st in STAGES
        push!(secs, render_stage(state, st, rec, method, wt))
    end
    closing = fix_refs(state, md2html(get(method, "10. What this recreation does not claim", "")))
    conditions = fix_refs(state, md2html(get(method, "11. Conditions that apply to every claim", "")))
    push!(
        secs,
        section(
            "limits",
            "What this does not claim",
            "<div class=\"prose\"><p>The tool's current limitations, with the evidence for each, are on the " *
            "<a href=\"limitations.html\">Limitations</a> page.</p>$(closing)" *
            "<h3>Conditions that apply to every claim</h3>$(conditions)</div>",
            lead = "The limits that travel with every result.",
        ),
    )
    return secs
end

# ---- Validation ------------------------------------------------------------------------------------------------------
const TOL_NASA = 3.0   # the ±3 dB of CR172428_APPB_LEVELS_PRINTED_FORM_VS_PAIN and CR172428_TABLE12_ETAT2_LEVELS_VS_PAIN (fixed 2026-10-23, 2026-10-29)
const TOL_MEAS = 4.0   # the ±4 dB of CR172428_LEVELS_VS_MEAS (fixed 2026-10-23)

function three_way_html(state)
    p = joinpath(DOCS, "validation", "results", "three_way_comparison.csv")
    isfile(p) || (@warn "three_way_comparison.csv missing; run scripts/run/write_three_way.jl"; return "")
    lines = [l for l in readlines(p) if !startswith(l, "#") && !isempty(strip(l))]
    hdr = csv_fields(lines[1])
    rows = [Dict(zip(hdr, csv_fields(l))) for l in lines[2:end]]
    io = IOBuffer()
    num(x) = parse(Float64, x)
    sg(x) = @sprintf("%+.1f", x)
    for run in unique(r["run"] for r in rows)
        rr = [r for r in rows if r["run"] == run]
        r1 = rr[1]
        cal = startswith(r1["note"], "calibrated")
        # the Merlin IVC (added 2026-12-21): its measured levels carry no verdict (CASE_RECORDS: NASA's 95 % limits are
        # too wide for ±4 dB), so its gaps to them are not judged here
        merlin = startswith(String(r1["case"]), "CR172428_MERLIN")
        # which form the tool ran, from the record: a case with a verdict runs the code as it ships ("Unit tests:
        # method_options" fails otherwise); the run's own note says what else holds
        shipped = PAIN.has_verdict(String(r1["case"]))
        n_tn = n_nm = n_tm = 0
        trs = String[]
        for r in rr
            m, n, t = num(r["measured_dB"]), num(r["nasa_dB"]), num(r["tool_dB"])
            tn, nm, tm = t - n, n - m, t - m
            n_tn += abs(tn) <= TOL_NASA
            n_nm += abs(nm) <= TOL_MEAS
            n_tm += abs(tm) <= TOL_MEAS
            where =
                abs(tn) > TOL_NASA ? ("differs", "The tool differs from PAIN") :
                merlin ? ("info", "Information only: the measurement carries no verdict here") :
                (abs(nm) <= TOL_MEAS && abs(tm) <= TOL_MEAS) ? ("both", "Both match the measurement") :
                (abs(nm) > TOL_MEAS && abs(tm) > TOL_MEAS) ? ("pain", "PAIN misses; the tool reproduces the miss") :
                ("edge", "At the edge: one within $(Int(TOL_MEAS)) dB, the other not")
            cls(x, tol) = abs(x) <= tol ? "in" : "out"
            mcls(x) = merlin ? "" : cls(x, TOL_MEAS)   # no in/out against a measurement that carries no verdict
            push!(
                trs,
                """<tr><td>$(esc(r["point"]))</td><td class="num">$(@sprintf("%.0f", num(r["f_Hz"])))</td>
       <td class="num">$(@sprintf("%.1f", m))</td><td class="num">$(@sprintf("%.1f", n))</td><td class="num">$(@sprintf("%.1f", t))</td>
       <td class="num $(cls(tn, TOL_NASA))">$(sg(tn))</td><td class="num $(mcls(nm))">$(sg(nm))</td>
       <td class="num $(mcls(tm))">$(sg(tm))</td><td class="where where-$(where[1])">$(where[2])</td></tr>""",
            )
        end
        k = length(rr)
        # 2026-12-10 (author): say what the run covers, with its coverage strip and its case figure (all three series)
        cid = String(r1["case"])
        info = PAIN.CASE_INFO[cid]
        strip_png = joinpath(state.outdir, "assets", "img", "chain_coverage_$(cid).png")
        mkpath(dirname(strip_png))
        PAIN.plot_coverage_chart(strip_png; verdict_only = false, ids = [cid])
        fig = asset!(state, PAIN.validation_figure_path(cid))
        rpms = unique(first(split(r["point"], " rpm")) for r in rr)
        covers = """<p><b>What it covers.</b> The cabin half of the program, $(esc(PAIN.CHAIN_STAGES[info.span_from])) →
          $(esc(PAIN.CHAIN_STAGES[info.span_to])): it starts from the outside pressure on the skin that NASA gave its
          program and ends at the level of each tone in the cabin, $(merlin ?
          "for NASA's flight run 10 of a Merlin IVC twin turboprop (CR-172428 App. D; 4-blade propellers at 1568 rpm), both propellers, $(k) tones. The measured level is NASA's, from the cabin in flight; the comparison with it carries no verdict." :
          "for NASA's test article (a 1.83 m aluminium cylinder of radius 0.508 m with a floor, CR-3813 App. E) at $(join(rpms, ", ")) rpm, $(k) points. The two test-article runs differ only in the trim panel's loss factor NASA gave PAIN.")</p>
          <figure class="case-fig wide"><img loading="lazy" src="assets/img/chain_coverage_$(esc(cid)).png" alt="part of the program $(esc(cid)) covers"><figcaption>The part of the program this run covers.</figcaption></figure>
          $(isempty(fig) ? "" : merlin ?
          "<figure class=\"case-fig\"><img loading=\"lazy\" src=\"$(esc(fig))\" alt=\"this tool against NASA's PAIN, both sides, downsweep and upsweep\"><figcaption>This tool against NASA's PAIN for both sides, the downsweep side and the upsweep side (the case's recorded figure; it has no measured series).</figcaption></figure>" :
          "<figure class=\"case-fig\"><img loading=\"lazy\" src=\"$(esc(fig))\" alt=\"the measured level, NASA's PAIN and this tool at each point\"><figcaption>The measured level, NASA's PAIN and this tool at each point (the case's recorded figure; its lower panel is the gap the case's own criterion judges).</figcaption></figure>")"""
        print(
            io,
            """
  <h3>$(esc(r1["title"]))</h3>
  $(covers)
  <p class="dim">Data: $(esc(r1["source"])). Tool run: case $(case_chip_plain(r1["case"])), $(shipped ? "the code as it ships (every case with a verdict runs it; the tests check this)" : "see the note below").</p>
  <p class="$(cal ? "flag" : "held")"><b>$(cal ? "Calibrated" : "Held out")</b> — $(esc(replace(r1["note"], r"^(calibrated|held out): " => "")))</p>
  <div class="scroll"><table class="threeway">
  <tr><th>Point</th><th>Hz</th><th>Measured</th><th>NASA's PAIN</th><th>This tool</th><th>Tool − NASA</th><th>NASA − measured</th><th>Tool − measured</th><th>Where the gap lies</th></tr>
  $(join(trs, "\n"))
  </table></div>
  <p class="scoreline">Tool within $(Int(TOL_NASA)) dB of NASA's PAIN at <b>$(n_tn)/$(k)</b> · $(merlin ?
    "the gaps to the measurement are information only" :
    "NASA's PAIN within $(Int(TOL_MEAS)) dB of the measurement at <b>$(n_nm)/$(k)</b> · the tool within $(Int(TOL_MEAS)) dB of the measurement at <b>$(n_tm)/$(k)</b>")</p>
  """,
        )
    end
    return """
    <p>Being close to NASA's PAIN shows that the tool does what PAIN does; it does not show the tool is right. Where
    NASA printed its prediction and the measurement for the same points, the three are shown side by side, with the
    gaps between each pair. Levels are in dB.</p>
    <ul class="howto">
      <li><b>The tool is close to PAIN and both miss the measurement:</b> the miss belongs to PAIN's method or its
        inputs, not to the recreation.</li>
      <li><b>The tool differs from PAIN:</b> a difference in the recreation. It is explained before anything is said
        about the measurement.</li>
      <li><b>The tool is closer to the measurement than PAIN is:</b> a difference from PAIN, not an improvement, until
        it is understood.</li>
    </ul>
    <p class="dim">"Close" uses the tolerances the cases already fixed: ±$(Int(TOL_NASA)) dB to NASA's printout
    (CR172428_TABLE12_ETAT2_LEVELS_VS_PAIN, 2026-10-29) and ±$(Int(TOL_MEAS)) dB to the measurement (CR172428_LEVELS_VS_MEAS, 2026-10-23). This view
    gives no verdict of its own. The two test-article runs compare with the same measured levels: only NASA's input,
    the trim panel's loss factor, changes; the third is the Merlin IVC in flight. NASA's reports print all three, with
    the inputs to run them, for these runs only; where a source prints no
    PAIN prediction, as for the propeller and aircraft data, the source of a miss cannot be separated this way.
    Recorded by <code>scripts/run/write_three_way.jl</code>.</p>
    $(String(take!(io)))
    """
end

case_chip_plain(cid) = "<a href=\"#case-$(esc(cid))\"><code>$(esc(cid))</code></a>"

function page_validation(state, rec, method)
    secs = []
    sc = scores(rec)
    vmd = read(joinpath(DOCS, "VALIDATION.md"), String)

    # what counts as proof: the verdict rule of METHODOLOGY "Grades used for every claim" (its grades table is no longer
    # shown here, author 2026-12-22: the question is how close the tool is to NASA's PAIN or to a measurement)
    grades_body = get(method, "Grades used for every claim", "")
    rule = ""
    for line in split(grades_body, '\n')
        if isempty(rule) && startswith(line, "**Which checks carry a verdict")
            cut = findfirst("information cases or unit tests.", line)
            rule = cut === nothing ? String(line) : String(line[1:cut[end]])
        end
    end
    isempty(rule) && @warn "verdict rule not found in METHODOLOGY.md"
    # the grade codes stay in the Methodology; this page says it in words (author 2026-12-22)
    rule = replace(rule, r"\s*\(V-[A-Z]+(?:[^()]*)\)" => "")
    push!(
        secs,
        section(
            "proof",
            "What counts as proof",
            """
<div class="note">$(md2html(rule))
<p>Only those cases carry a verdict. The identities, hand checks, independent re-implementations, diagnostics
and displays verify that the code does what it says; they cannot show that the method matches reality, so they
are listed apart, in $(doc_link(state, "docs/validation/NO_VERDICT_CASES.md")).</p></div>
<p>Every case with a verdict asks one of two questions: <b>how close is the tool to what NASA's PAIN printed</b>,
given the same inputs, or <b>how close is it to what was measured</b>. Each states before its run what it compares and
how close counts as met, except where it is labelled criteria set after results; its own page says where that bound comes from and what an error of that size does further
down the chain.</p>
<p>A result is labelled when it is weaker than that: <b>calibrated</b> (a value fitted to or chosen by the compared
data; never a pass), <b>fixed using its own data</b> (no verdict; a held-out case carries it) or <b>criteria set after
results</b>. Definitions are in the <a href="getting-started.html#glossary">glossary</a>.</p>
<h3>How a comparison is scored</h3>
<div class="prose">$(fix_refs(state, md2html(extract_parts(get(method, "6.3 Stage 7: end-to-end comparisons", ""), ["Step"]))))</div>
""",
        ),
    )

    cov = asset!(state, joinpath(DOCS, "validation", "results", "figures", "coverage", "chain_coverage_verdict.png"))
    push!(
        secs,
        section(
            "status",
            "Where it stands",
            """
<div class="tiles">
  $(tile("Against NASA's PAIN", "$(sc.nasa.met) of $(sc.nasa.n) met", "does it do what PAIN does?"))
  $(tile("Against measurement", "$(sc.meas.met) of $(sc.meas.n) met", "is it right?"))
  $(tile("Real aircraft", "no verdict", "inputs not published"))
</div>
<p>Each bar spans the part of the program a case runs, coloured by what it is compared with.</p>
$(isempty(cov) ? "" : "<figure class=\"case-fig wide\"><img loading=\"lazy\" src=\"$(esc(cov))\" alt=\"chain coverage of the cases with a verdict\"><figcaption>The coverage chart: the $(sc.n) cases with a verdict.</figcaption></figure>")
<p>The same results as one document to read or print, in plain words with one or two pages per case:
$(doc_link(state, "docs/validation/VALIDATION_REPORT.pdf", "the validation report (PDF)")).</p>
""",
        ),
    )

    for (id, group, title, lead) in (
        (
            "nasa",
            VS_NASA,
            "Against NASA's PAIN",
            "Given NASA's own inputs, does the tool print what NASA's program printed? This tests the recreation, not the method.",
        ),
        (
            "measured",
            VS_MEAS,
            "Against measurement",
            "Does the tool match what was measured? This tests the method and the recreation together.",
        ),
    )
        # 2026-12-22 (author): the cards in the coverage chart's order, top to bottom, with no stage numbers
        cs =
            [r.id for r in PAIN.coverage_rows(; rec, verdict_only = true) if PAIN.reference_label(r.reference) == group]
        met = count(c -> rec[c].verdict == "met", cs)
        io = IOBuffer()
        # 2026-12-10 (author): each section opens with the coverage chart of its own cases only, drawn from the
        # recorded snapshot into the output folder
        png = joinpath(state.outdir, "assets", "img", "chain_coverage_$(id).png")
        mkpath(dirname(png))
        PAIN.plot_coverage_chart(png; rec, verdict_only = true, compared_with = group)
        print(
            io,
            "<figure class=\"case-fig wide\"><img loading=\"lazy\" src=\"assets/img/chain_coverage_$(id).png\" ",
            "alt=\"coverage of the cases compared with $(esc(group))\"><figcaption>Coverage of the $(length(cs)) cases compared ",
            "with $(esc(group)) only.</figcaption></figure>",
        )
        print(
            io,
            "<p class=\"dim\">The cards below are in the chart's order, top to bottom; each opens its own page ",
            "with its variables, equations, sources and why its bound was chosen.</p><div class=\"cards\">",
        )
        foreach(c -> print(io, case_card(state, c, rec)), cs)
        print(io, "</div>")
        push!(
            secs,
            section(
                id,
                title,
                String(take!(io));
                lead = esc(lead) *
                       """<span class="scoreline"> <b>$(length(cs))</b> cases · <span class="ok">$(met) met</span> · <span class="miss">$(length(cs) - met) not met</span></span>""",
            ),
        )
    end

    push!(
        secs,
        section(
            "three-way",
            "Validation conclusion: the tool, NASA's PAIN and the measurement",
            three_way_html(state),
            lead = "Is a miss the recreation's or PAIN's?",
        ),
    )
    push!(
        secs,
        section("misses", "Why each case is not met", render_md(state, md_block(vmd, "Why each case is not met"))),
    )
    push!(
        secs,
        section(
            "after-change",
            "Verdicts reached after a change",
            render_md(state, md_block(vmd, "Verdicts reached after a change")) *
            "<p>The record: $(doc_link(state, "docs/history/reports/phase145_independence_records.md", "the independence records"))</p>",
        ),
    )

    push!(
        secs,
        section(
            "aircraft",
            "Real aircraft, without a verdict",
            "<p>The ATR 72-500, the Dash 8 Q400 and the Commander 695A, run end to end against their cabin measurements, " *
            "are on their own page, <a href=\"aircraft.html\">Aircraft comparisons</a>, with the Merlin IVC's flight run " *
            "(which carries a verdict and is also among the cases above).</p>",
            lead = "On the Aircraft comparisons page.",
        ),
    )

    push!(
        secs,
        section(
            "more",
            "The full record",
            """
<table>
  <tr><th>For</th><th>Read</th></tr>
  <tr><td>Every case record and its criterion</td><td>$(doc_link(state, "docs/validation/CASE_RECORDS.md"))</td></tr>
  <tr><td>The cases with no verdict, and why each carries none</td><td>$(doc_link(state, "docs/validation/NO_VERDICT_CASES.md"))</td></tr>
  <tr><td>The status page these numbers come from</td><td>$(doc_link(state, "docs/VALIDATION.md"))</td></tr>
  <tr><td>The criteria, and the rules for setting them</td><td>$(doc_link(state, "docs/validation/VALIDATION_GUIDELINE.md"))</td></tr>
  <tr><td>How each check was planned, with its criteria dated before the run</td><td>$(doc_link(state, "docs/history/COMPLETED_PHASES.md"))</td></tr>
</table>""",
        ),
    )
    return secs
end

# ---- A case's own page (2026-12-22) ------------------------------------------------------------------------------
case_page(cid) = Page("case-" * PAIN.case_short_name(cid), case_page_file(cid), PAIN.case_short_name(cid), "")

"""A source picture: a file in docs/figures/sources, or a path under PAIN_Program (an existing digitizing overlay)."""
source_asset!(state, rel) =
    asset!(state, isfile(joinpath(SOURCE_FIGS, rel)) ? joinpath(SOURCE_FIGS, rel) : joinpath(REA, rel))

"""The Methodology's key equation and step-by-step equations of each stage the case runs through, headed by the chain
stages it covers."""
function case_equations_html(state, cid, method)
    i = PAIN.CASE_INFO[cid]
    span = i.span_from:i.span_to
    io = IOBuffer()
    for st in STAGES
        st.id == "endtoend" && continue
        any(in(span), st.chain) || continue
        for (heading, _) in st.prose
            part = extract_parts(get(method, heading, ""), ["Key equation", "Step"])
            isempty(strip(part)) && continue
            names = join([PAIN.CHAIN_STAGES[k] for k in st.chain if k in span], ", ")
            print(io, "<h3>", esc(names), "</h3><div class=\"prose\">", fix_refs(state, md2html(part)), "</div>")
        end
    end
    s = String(take!(io))
    return isempty(s) ? "<p>No key equation is written for these stages in the Methodology.</p>" : s
end

function case_page_sections(state, cid, rec, method)
    ct = CASE_TEXT[cid]
    c = PAIN.VALIDATION_CASES[cid]
    i = PAIN.CASE_INFO[cid]
    v = String(rec[cid].verdict)
    fig = asset!(state, PAIN.validation_figure_path(cid))
    secs = []
    push!(
        secs,
        section(
            "overview",
            "Overview",
            """
<div class="tiles">
  $(tile("Verdict", "<span class=\"chip chip-$(esc(v))\">$(esc(replace(v, "_" => " ")))</span>"))
  $(tile("Compared with", esc(compared_with(cid) == VS_NASA ? "NASA's PAIN (its printed prediction)" : "measurement")))
  $(tile("Coverage", esc(case_span(cid))))
</div>
<p><b>Results:</b> $(esc(rec[cid].text))</p>
<p>$(esc(ct["overview"]))</p>
$(diagram_html(stage_diagram(collect(i.span_from:i.span_to), Tuple{String,String}[], rec), "the part of the program chain this case runs, from the stage its given input enters at to the stage it compares"))
$(isempty(fig) ? "" : "<figure class=\"case-fig wide\"><img loading=\"lazy\" src=\"$(esc(fig))\" alt=\"results\"><figcaption>The recorded results.</figcaption></figure>")
<p class="dim">Case ID <code>$(esc(cid))</code> · its card on the <a href="validation.html#case-$(esc(cid))">Validation page</a>.</p>""",
        ),
    )
    push!(
        secs,
        section(
            "variables",
            "What is compared",
            "<table><tr><th>Quantity</th><th>Meaning</th></tr>" *
            join(["<tr><td><code>$(esc(s))</code></td><td>$(esc(m))</td></tr>" for (s, m) in ct["variables"]]) *
            "</table>",
        ),
    )
    push!(
        secs,
        section(
            "criterion",
            "Criterion, and why this bound",
            """
<table><tr><th>Quantity</th><th>Bound</th></tr>
$(join(["<tr><td>$(esc(q))</td><td><b>$(esc(b))</b></td></tr>" for (q, b) in ct["criterion"]]))
</table>
<p>$(esc(ct["pass"]))</p>
<h3>Where the bound comes from</h3>
<p>$(esc(ct["origin"]))</p>
<h3>What an error this size does further down the chain</h3>
<p>$(esc(ct["downstream"]))</p>
<p class="dim">An explanation added after the results: it changes no criterion and no verdict.</p>
<h3>The criterion as recorded</h3>
<p>$(esc(c.criterion_text))</p>""",
        ),
    )
    push!(
        secs,
        section(
            "equations",
            "Equations",
            case_equations_html(state, cid, method);
            lead = "The equations of each stage this case runs through, step by step, from the Methodology.",
        ),
    )
    pics = join([
        (
            a = source_asset!(state, f);
            isempty(a) ? "" :
            "<figure class=\"case-fig src-fig\"><img loading=\"lazy\" src=\"$(esc(a))\" alt=\"$(esc(cap))\"><figcaption>$(esc(cap))</figcaption></figure>"
        ) for (f, cap) in ct["sources"]
    ],)
    push!(secs, section("sources", "The source", pics))
    rep = ct["report"]
    push!(
        secs,
        section(
            "references",
            "References",
            """
<table>
  <tr><td>Source</td><td>$(esc(case_fig_ref(cid)))</td></tr>
  <tr><td>Report</td><td>$(esc(rep[1])): <a href="$(esc(rep[2]))" target="_blank" rel="noopener">official copy</a></td></tr>
  <tr><td>As the record states it</td><td>$(md_inline(i.source))</td></tr>
  <tr><td>Case record</td><td>$(doc_link(state, "docs/validation/CASE_RECORDS.md", "CASE_RECORDS.md")), case <code>$(esc(cid))</code></td></tr>
  <tr><td>Names</td><td>$(doc_link(state, "docs/validation/CASE_ID_GLOSSARY.md", "how a case is named"))</td></tr>
</table>""",
        ),
    )
    return secs
end

# ---- Roadmap ---------------------------------------------------------------------------------------------------------
function page_roadmap(state)
    rm = h2_sections(read(joinpath(DOCS, "ROADMAP.md"), String))
    slug(t) = slugify(replace(t, r"\(.*\)" => ""))
    return (
        [section(slug(t), t, "<div class=\"prose wide\">" * render_md(state, b) * "</div>") for (t, b) in rm.sections],
        render_md(state, rm.preamble),
    )
end

function page_limitations(state)
    lm = h2_sections(read(joinpath(DOCS, "LIMITATIONS.md"), String))
    return (
        [
            section(slugify(t), t, "<div class=\"prose wide\">" * render_md(state, b) * "</div>") for
            (t, b) in lm.sections
        ],
        render_md(state, lm.preamble),
    )
end

# ---- Introduction ----------------------------------------------------------------------------------------------------
function page_intro(state, rec, others)
    intro = read(joinpath(SITE_DIR, "content", "introduction.md"), String)
    sc = scores(rec)
    status = """
      <h3>Where it stands</h3>
      <div class="tiles">
        $(tile("Against NASA's PAIN", "$(sc.nasa.met) of $(sc.nasa.n) met", "does it do what PAIN does?"))
        $(tile("Against measurement", "$(sc.meas.met) of $(sc.meas.n) met", "is it right?"))
      </div>
      <p class="dim">Version $(PAIN_VERSION) · <a href="$(NOTES_HREF)">release notes</a></p>
      <p>Each case is run with the code as it ships, on inputs that are all printed or measured. The cases, their
      figures and why each miss happens are on the <a href="validation.html">Validation</a> page; what the tool does
      not do or has not shown is on the <a href="limitations.html">Limitations</a> page.</p>"""
    cards = join(
        ["""<a class="pagecard" href="$(p.file)"><span class="pc-title">$(esc(p.title))</span>
<span class="pc-blurb">$(esc(p.blurb))</span>
<span class="pc-secs">$(join([esc(s.title) for s in secs], " · "))</span></a>""" for (p, secs) in others],
        "\n",
    )
    return [
        section(
            "start",
            "Start here",
            "<div class=\"prose\">" * render_md(state, intro; shift = 1) * "</div>" * status,
        ),
        section("contents", "Table of contents", "<div class=\"pagecards\">$(cards)</div>"),
        section(
            "documents",
            "The documents behind it",
            """
<p>Every page here is built from documents in the repository; nothing on it is computed when the site is
built. The documents:</p>
<table>
  <tr><th>For</th><th>Read</th></tr>
  <tr><td>The full methodology, with implementation notes</td><td>$(doc_link(state, "docs/METHODOLOGY.md"))</td></tr>
  <tr><td>Every case record and its criterion</td><td>$(doc_link(state, "docs/validation/CASE_RECORDS.md"))</td></tr>
  <tr><td>All the diagrams</td><td>$(doc_link(state, "docs/guide/flowchart.md"))</td></tr>
  <tr><td>The program run stage by stage</td><td>$(doc_link(state, "docs/guide/WALKTHROUGH.md"))</td></tr>
  <tr><td>Installing and running the program</td><td>$(doc_link(state, "../README.md", "README.md"))</td></tr>
  <tr><td>The work queue and the finished phases</td><td>$(doc_link(state, "docs/history/IMPLEMENTATION_PLAN.md")) · $(doc_link(state, "docs/history/COMPLETED_PHASES.md"))</td></tr>
</table>""",
        ),
    ]
end

# ---- page furniture ---------------------------------------------------------------------------------------------
const CSS = raw"""
:root{
  --bg:#ffffff; --fg:#1b2430; --dim:#5e6c7c; --line:#e1e7ed; --soft:#f6f9fb; --soft2:#edf2f7;
  --accent:#1f6feb; --met:#1a7f52; --miss:#b4301f; --code:#f2f5f8; --sidebar:280px; --bar:54px;
}
:root[data-theme="dark"]{
  --bg:#11161c; --fg:#e6edf3; --dim:#9fb0c0; --line:#263039; --soft:#171d24; --soft2:#1d252e;
  --accent:#6ea8ff; --met:#49c08a; --miss:#f08a7a; --code:#1a212a;
}
*{box-sizing:border-box}
html{scroll-behavior:smooth}
body{margin:0;background:var(--bg);color:var(--fg);
  font:16px/1.7 -apple-system,BlinkMacSystemFont,"Segoe UI",Roboto,Helvetica,Arial,sans-serif}
a{color:var(--accent);text-decoration:none} a:hover{text-decoration:underline}
code{background:var(--code);padding:.1em .35em;border-radius:4px;font-size:.88em;
  font-family:"Cascadia Mono",Consolas,monospace}
pre{background:var(--code);padding:.8rem 1rem;border-radius:8px;overflow:auto;font-size:.85em}

#topbar{position:sticky;top:0;z-index:50;display:flex;align-items:center;gap:1rem;min-height:var(--bar);
  padding:.4rem clamp(.8rem,2vw,1.4rem);background:var(--bg);border-bottom:1px solid var(--line)}
#topbar .brand{font-weight:700;font-size:1.02rem;color:var(--fg);white-space:nowrap}
#topbar .spacer{flex:1}
#navbtn{padding:.4rem .7rem;font-size:.85rem;font-weight:600;border:1px solid var(--line);border-radius:6px;
  background:var(--bg);color:var(--fg);cursor:pointer;font-family:inherit;white-space:nowrap}
#navbtn:hover{border-color:var(--accent);color:var(--accent)}
:root[data-nav="hidden"] #outline{display:none}
#shell{display:flex;min-height:calc(100vh - var(--bar))}
#outline{width:var(--sidebar);flex:0 0 var(--sidebar);border-right:1px solid var(--line);background:var(--soft);
  position:sticky;top:var(--bar);height:calc(100vh - var(--bar));overflow-y:auto;padding:1.2rem 1rem 3rem}
.side-title{margin:0;font-size:.76rem;text-transform:uppercase;letter-spacing:.06em;color:var(--dim)}
#content{flex:1;min-width:0;padding:2.5rem clamp(1rem,4vw,3rem) 6rem}   /* fills the window (author 2026-12-10) */
.brand{font-weight:700;font-size:1.05rem;margin:0 0 .15rem}
.brand small{display:block;font-weight:400;font-size:.76rem;color:var(--dim)}
#navlist{list-style:none;margin:.5rem 0 0;padding:0;font-size:.9rem}
#navlist a{display:block;padding:.3rem .55rem;border-radius:6px;color:var(--fg)}
#navlist a:hover{background:var(--soft2);text-decoration:none}
#navlist a.active{background:var(--accent);color:#fff}
#navlist details > summary{list-style:none;display:flex;align-items:center;cursor:pointer}
#navlist details > summary::-webkit-details-marker{display:none}
#navlist details > summary::before{content:"\25B8";flex:0 0 1rem;font-size:.75rem;color:var(--dim);
  transition:transform .15s;text-align:center}
#navlist details[open] > summary::before{transform:rotate(90deg)}
#navlist details > summary > a{flex:1}
#navlist ul.sub{list-style:none;margin:.1rem 0 .4rem 1rem;padding:0 0 0 .4rem;border-left:1px solid var(--line);
  font-size:.84rem}
#navlist ul.sub a{padding:.2rem .5rem;color:var(--dim)}
#navlist ul.sub a.active{color:#fff}
#navlist ul.secs{list-style:none;margin:.1rem 0 .5rem .6rem;padding:0;font-size:.86rem}
#navlist ul.secs > li > a{margin-left:1rem}
#navlist li.pg > details > summary > a{font-weight:700}
#navlist li.pg.here > details > summary > a{color:var(--accent)}
#navlist li.pg{margin:.1rem 0}
#content h3{scroll-margin-top:calc(var(--bar) + 1rem)}
#content img{max-width:100%;height:auto}
#content code{overflow-wrap:anywhere}
.prose img{cursor:zoom-in;border-radius:6px}
#themebtn{padding:.4rem .7rem;font-size:.85rem;font-weight:600;border:1px solid var(--line);white-space:nowrap;
  border-radius:6px;background:var(--bg);color:var(--fg);cursor:pointer;font-family:inherit}
#themebtn:hover{border-color:var(--accent);color:var(--accent)}

/* search across the pages: the box in the top bar, its list of places, and the marks on the page opened */
#find{position:relative;flex:1 1 16rem;max-width:30rem;min-width:10rem}
#findbox{width:100%;padding:.4rem .7rem;font:inherit;font-size:.88rem;line-height:1.4;border:1px solid var(--line);
  border-radius:6px;background:var(--soft);color:var(--fg)}
#findbox:focus{outline:2px solid var(--accent);outline-offset:-1px;background:var(--bg)}
#findres{position:absolute;top:calc(100% + .35rem);left:0;width:min(40rem,calc(100vw - 2rem));max-height:70vh;
  overflow-y:auto;background:var(--bg);border:1px solid var(--line);border-radius:10px;padding:.3rem;z-index:60;
  box-shadow:0 10px 30px rgba(0,0,0,.2)}
#findres[hidden]{display:none}
.find-sum{padding:.35rem .6rem;font-size:.8rem;color:var(--dim)}
a.find-hit{display:block;padding:.45rem .6rem;border-radius:6px;color:var(--fg)}
a.find-hit:hover,a.find-hit.sel{background:var(--soft2);text-decoration:none}
.find-where{display:block;font-size:.78rem;font-weight:650;color:var(--accent)}
.find-snip{display:block;font-size:.84rem;line-height:1.5;overflow-wrap:anywhere}
mark{background:#ffe58a;color:#1b2430;border-radius:2px;padding:0 .05em}
mark.findhit.cur{background:#ffa94d;box-shadow:0 0 0 2px #ffa94d}
#findbar{position:fixed;right:1rem;bottom:1rem;z-index:70;display:flex;align-items:center;gap:.4rem;
  background:var(--bg);border:1px solid var(--line);border-radius:10px;padding:.4rem .6rem;font-size:.84rem;
  box-shadow:0 6px 20px rgba(0,0,0,.18);max-width:calc(100vw - 2rem)}
#findbar[hidden]{display:none}
#findcount{overflow:hidden;text-overflow:ellipsis;white-space:nowrap}
#findbar button{padding:.2rem .55rem;font:inherit;border:1px solid var(--line);border-radius:6px;background:var(--bg);
  color:var(--fg);cursor:pointer}
#findbar button:hover{border-color:var(--accent);color:var(--accent)}

h1.page-title{font-size:2.1rem;letter-spacing:-.02em;margin:0 0 .3rem}
.page-sub{color:var(--dim);margin:0 0 2rem;font-size:1.02rem}
.stage{border-top:1px solid var(--line);padding-top:2.2rem;margin-top:3rem;scroll-margin-top:calc(var(--bar) + 1rem)}
.page-sub + .stage{border-top:0;margin-top:1rem;padding-top:0}
.stage-title{font-size:1.5rem;letter-spacing:-.01em;margin:0 0 .25rem}
.stage-lead{color:var(--dim);margin:.1rem 0 .5rem}
.scoreline{font-size:.86rem;color:var(--dim);margin:.3rem 0 0}
.scoreline .ok{color:var(--met);font-weight:600} .scoreline .miss{color:var(--miss);font-weight:600}
.prose p{margin:.75rem 0}
.prose ul{margin:.6rem 0;padding-left:1.3rem}
.prose h1,.prose h2,.prose h3{font-size:1.05rem;margin:1.4rem 0 .4rem}
.intro{}
.note{background:var(--soft);border-left:3px solid var(--accent);padding:.75rem 1rem;border-radius:0 8px 8px 0;
  font-size:.93rem}
table{border-collapse:collapse;margin:1rem 0;font-size:.88rem;display:block;overflow-x:auto;max-width:100%}
th,td{border:1px solid var(--line);padding:.4rem .6rem;text-align:left;vertical-align:top}
th{background:var(--soft2);font-weight:650}
tr:nth-child(even) td{background:var(--soft)}
a.deadlink{color:var(--dim);text-decoration:underline dotted;cursor:help}
a.filelink::after{content:"\2197";font-size:.7em;vertical-align:super;opacity:.6}

.diagram{margin:1.4rem 0;padding:1rem;border:1px solid var(--line);border-radius:10px;background:var(--soft);
  overflow-x:auto}
.diagram figcaption{color:var(--dim);font-size:.74rem;margin-top:.5rem}
.diagram pre.mermaid{background:none;padding:0;text-align:center}

.cards{display:grid;grid-template-columns:repeat(auto-fill,minmax(min(340px,100%),1fr));gap:1rem;margin:1.5rem 0 0}
.card{min-width:0}
.card{border:1px solid var(--line);border-radius:12px;padding:.85rem 1rem;background:var(--soft);
  scroll-margin-top:calc(var(--bar) + 1rem)}
.card-head{display:flex;align-items:center;gap:.5rem;flex-wrap:wrap}
.case-id{background:var(--bg);border:1px solid var(--line);font-size:.8rem}
.grade{color:var(--dim);font-size:.73rem;margin-left:auto}
a.details{margin-left:auto;font-size:.8rem;font-weight:600}
.case-overview{margin:.2rem 0 .6rem;font-size:.9rem}
ul.crit{margin:.1rem 0 .25rem 1.1rem;padding:0} ul.crit li{margin:0}
.case-id-long{color:var(--dim);font-size:.72rem;margin:.4rem 0 0}
.src-fig{text-align:center} .src-fig img{max-width:min(100%,720px)}
.src-head{margin:.6rem 0 .3rem;font-size:.75rem;font-weight:700;color:var(--dim)}
.src-strip{display:grid;grid-template-columns:repeat(auto-fit,minmax(180px,1fr));gap:.5rem}
.src-strip figure{margin:0;background:#fff;border:1px solid var(--line);border-radius:8px;padding:.3rem;cursor:zoom-in}
#content .src-strip img{display:block;width:100%;height:300px;object-fit:contain}
.src-strip figcaption{font-size:.68rem;line-height:1.3;color:#3b4652;margin-top:.25rem}
.case-title{font-size:.95rem;margin:.45rem 0 .5rem;line-height:1.45;font-weight:600}
.chip{font-size:.7rem;font-weight:650;padding:.1rem .5rem;border-radius:999px;border:1px solid currentColor}
.chip-met{color:var(--met)} .chip-not_met{color:var(--miss)} .chip-no_verdict{color:var(--dim)}
a.chiplink{display:inline-block;margin:.1rem 0;font-family:"Cascadia Mono",Consolas,monospace;font-weight:600}
a.chiplink:hover{text-decoration:none;background:var(--soft2)}
.evidence-head{margin:0 0 .3rem;font-weight:700} .evidence{margin:.3rem 0}
.tiles{display:grid;grid-template-columns:repeat(auto-fit,minmax(190px,1fr));gap:.8rem;margin:1rem 0}
.tile{border:1px solid var(--line);border-radius:10px;padding:.7rem .9rem;background:var(--soft)}
.tile .k{font-size:.8rem;color:var(--dim)} .tile .v{font-size:1.35rem;font-weight:700;line-height:1.3}
.tile .s{font-size:.78rem;color:var(--dim)}
.pagecards{display:grid;grid-template-columns:repeat(auto-fill,minmax(260px,1fr));gap:.9rem;margin:1rem 0}
a.pagecard{display:flex;flex-direction:column;gap:.3rem;border:1px solid var(--line);border-radius:12px;
  padding:.9rem 1rem;background:var(--soft);color:var(--fg)}
a.pagecard:hover{border-color:var(--accent);text-decoration:none}
.pc-title{font-weight:700;font-size:1.05rem;color:var(--accent)} .pc-blurb{font-size:.92rem}
.pc-secs{font-size:.78rem;color:var(--dim)}
a.button{display:inline-block;padding:.5rem .9rem;border-radius:8px;border:1px solid var(--accent);font-weight:600}
a.button:hover{background:var(--accent);color:#fff;text-decoration:none}
.scroll{overflow-x:auto}
table.threeway{display:table;font-size:.84rem}
table.threeway td.num{text-align:right;font-variant-numeric:tabular-nums;white-space:nowrap}
table.threeway td.in{color:var(--met)} table.threeway td.out{color:var(--miss);font-weight:600}
td.where{font-size:.8rem} td.where-pain{color:var(--miss)} td.where-differs{color:var(--miss);font-weight:700}
td.where-both{color:var(--met)} td.where-info{color:var(--dim)}
p.flag{border-left:3px solid var(--miss);padding:.4rem .8rem;background:var(--soft)}
p.held{border-left:3px solid var(--met);padding:.4rem .8rem;background:var(--soft)}
ul.howto li{margin:.3rem 0}
table.refs{display:table}
.case-fig.wide img{max-width:100%}
#content .gui-fig img{width:auto;max-width:100%}
#content .gui-fig.small img{max-width:min(100%,420px)}
.gui-step{display:flex;flex-wrap:wrap;gap:1.25rem;align-items:flex-start;margin:.75rem 0 1.25rem}
.gui-step>.gui-fig{flex:0 1 420px;margin:0}
.gui-step>.gui-table{flex:1 1 460px;min-width:0;overflow-x:auto}
.gui-table tr:target td{background:rgba(255,196,0,.22)}
.gui-table tr[id]{scroll-margin-top:72px}
.prose.wide{max-width:none}
.foot{margin-top:4rem;border-top:1px solid var(--line);padding-top:1rem;font-size:.82rem}
.case-fields{margin:0;font-size:.82rem;display:grid;grid-template-columns:auto 1fr;gap:.2rem .7rem}
.case-fields dt{color:var(--dim);white-space:nowrap}
.case-fields dd{margin:0}
.case-fig{margin:.75rem 0 0}
.case-fig img{width:100%;border:1px solid var(--line);border-radius:8px;background:#fff;cursor:zoom-in}
.case-fig img:hover{border-color:var(--accent)}

/* claims: a callout, broken at the author's own run-ins, collapsed when long */
.claim{border:1px solid var(--line);border-left:3px solid var(--accent);border-radius:0 10px 10px 0;
  background:var(--soft);padding:.8rem 1rem;margin:1.2rem 0}
.claim-lead{margin:0 0 .4rem;font-weight:700;font-size:.95rem;letter-spacing:.01em}
.claim-body{position:relative}
.claim-body p{margin:.55rem 0}
.claim-body p:first-child{margin-top:0}
.claim-body.collapsed{max-height:10.5em;overflow:hidden}
.claim-body.collapsed::after{content:"";position:absolute;left:0;right:0;bottom:0;height:3.2em;
  background:linear-gradient(to bottom,transparent,var(--soft))}
.claim-more{margin-top:.5rem;font-size:.82rem;background:none;border:0;padding:0;color:var(--accent);
  cursor:pointer;font-family:inherit}
.claim-more:hover{text-decoration:underline}

/* equations */
.math{overflow-x:auto;max-width:100%}
mjx-container[display="true"]{margin:.8rem 0 !important;overflow-x:auto;overflow-y:hidden;max-width:100%;min-width:0 !important}

/* lightbox */
.diagram svg{cursor:zoom-in}
#lightbox{position:fixed;inset:0;z-index:999;background:rgba(10,14,20,.92);display:flex;align-items:center;
  justify-content:center;padding:2.5rem;cursor:zoom-out}
#lightbox[hidden]{display:none}
#lb-stage{max-width:96vw;max-height:88vh;display:flex;align-items:center;justify-content:center}
#lb-stage img{max-width:96vw;max-height:88vh;object-fit:contain;background:#fff;border-radius:6px}
#lb-stage svg{max-width:96vw;max-height:88vh;height:auto;background:var(--bg);border-radius:6px;padding:1rem}
#lb-cap{position:absolute;bottom:1rem;left:0;right:0;text-align:center;color:#dfe6ee;font-size:.82rem;
  padding:0 2rem}
#lb-close{position:absolute;top:1rem;right:1.2rem;background:none;border:0;color:#dfe6ee;font-size:2rem;
  line-height:1;cursor:pointer;padding:.2rem .5rem}
#lb-close:hover{color:#fff}
.dim{color:var(--dim)}
.sources{font-size:.9rem}

@media (max-width:900px){
  #topbar{position:static;flex-wrap:wrap}
  #shell{display:block}
  #outline{position:static;width:auto;height:auto;border-right:0;border-bottom:1px solid var(--line)}
  #content{padding:1.2rem 1rem 4rem}
  #find{order:5;flex-basis:100%;max-width:none}
}
@media print{#outline,#topbar,#findbar{display:none}}
"""

# Runs in <head>, before anything is drawn, so a dark-mode reader never sees the light page flash first. A choice
# made with the button wins; without one the page follows the computer's light/dark setting.
const THEME_HEAD_JS = raw"""
(function(){
  var t=null;
  try{t=localStorage.getItem("pain-site-theme")}catch(e){}
  if(t!=="dark"&&t!=="light"){
    t=(window.matchMedia&&window.matchMedia("(prefers-color-scheme: dark)").matches)?"dark":"light";
  }
  document.documentElement.setAttribute("data-theme",t);
  var n=null; try{n=localStorage.getItem("pain-site-nav")}catch(e){}
  if(n==="hidden") document.documentElement.setAttribute("data-nav","hidden");
})();
"""

const JS = raw"""
(function(){
  var root=document.documentElement, btn=document.getElementById("themebtn");
  function isDark(){return root.getAttribute("data-theme")==="dark";}
  // The button names the mode it switches to.
  function label(){
    btn.textContent=isDark()?"☀ Light mode":"☾ Dark mode";
    btn.setAttribute("aria-pressed",isDark()?"true":"false");
  }
  // The diagrams are drawn once per theme: keep each one's source so it can be redrawn in the other colours.
  var diagrams=[].slice.call(document.querySelectorAll("pre.mermaid"));
  diagrams.forEach(function(p){p.setAttribute("data-src",p.textContent);});
  function drawDiagrams(){
    if(!window.mermaid) return Promise.resolve();
    diagrams.forEach(function(p){
      p.removeAttribute("data-processed"); p.textContent=p.getAttribute("data-src");
    });
    window.mermaid.initialize({startOnLoad:false,theme:isDark()?"dark":"default",securityLevel:"loose",
                               flowchart:{useMaxWidth:true}});
    return window.mermaid.run({nodes:diagrams}).catch(function(e){console.error(e);});
  }
  function setTheme(t,remember){
    root.setAttribute("data-theme",t);
    if(remember){try{localStorage.setItem("pain-site-theme",t)}catch(e){}}
    label(); drawDiagrams();
  }
  label();
  btn.onclick=function(){setTheme(isDark()?"light":"dark",true);};
  // Without a choice of their own, the page follows the computer when its setting changes.
  if(window.matchMedia){
    var mq=window.matchMedia("(prefers-color-scheme: dark)");
    var follow=function(e){
      var saved=null; try{saved=localStorage.getItem("pain-site-theme")}catch(x){}
      if(!saved) setTheme(e.matches?"dark":"light",false);
    };
    if(mq.addEventListener) mq.addEventListener("change",follow); else if(mq.addListener) mq.addListener(follow);
  }

  var navbtn=document.getElementById("navbtn");
  function navLabel(){
    var hidden=root.getAttribute("data-nav")==="hidden";
    navbtn.textContent=hidden?"☰ Show contents":"☰ Hide contents";
    navbtn.setAttribute("aria-expanded",hidden?"false":"true");
  }
  navLabel();
  navbtn.onclick=function(){
    var hide=root.getAttribute("data-nav")!=="hidden";
    if(hide) root.setAttribute("data-nav","hidden"); else root.removeAttribute("data-nav");
    try{localStorage.setItem("pain-site-nav",hide?"hidden":"shown")}catch(e){}
    navLabel();
  };

  var links={},targets=[];
  [].slice.call(document.querySelectorAll("#navlist li.here a")).forEach(function(a){
    var h=a.getAttribute("href"); if(h.charAt(0)!=="#"||h.length<2) return;
    var id=h.slice(1); links[id]=a;
    var el=document.getElementById(id); if(el) targets.push(el);
  });
  var current=null;
  var obs=new IntersectionObserver(function(es){
    es.forEach(function(en){
      if(!en.isIntersecting) return;
      var a=links[en.target.id]; if(!a||a===current) return;
      if(current) current.classList.remove("active");
      a.classList.add("active"); current=a;
      var d=a.closest("details"); if(d&&!d.open) d.open=true;
    });
  },{rootMargin:"0px 0px -75% 0px",threshold:0});
  targets.forEach(function(t){obs.observe(t);});

  // Figures load lazily and diagrams render asynchronously, so the page grows after the browser has jumped to
  // #hash. Land on the target again once both have settled.
  function reanchor(){
    if(stick&&Date.now()>stickUntil) stick=false;
    if(stick&&cur>=0){pageHits[cur].scrollIntoView({behavior:"instant",block:"center"}); return;}   // a search result
    if(!location.hash) return;
    var el=document.getElementById(decodeURIComponent(location.hash.slice(1)));
    if(el) el.scrollIntoView({behavior:"auto",block:"start"});
  }
  window.addEventListener("load",function(){setTimeout(reanchor,0);});
  window.addEventListener("hashchange",function(){stick=false; setTimeout(reanchor,0);});

  // Long claims collapse; the button only appears when there is something hidden.
  [].slice.call(document.querySelectorAll(".claim-body")).forEach(function(b){
    if(b.scrollHeight<=b.clientHeight+8 && b.scrollHeight<190) return;
    b.classList.add("collapsed");
    var btn=document.createElement("button");
    btn.className="claim-more"; btn.type="button"; btn.textContent="Show the whole claim";
    btn.onclick=function(){
      var open=b.classList.toggle("collapsed");
      btn.textContent=open?"Show the whole claim":"Show less";
    };
    b.parentNode.appendChild(btn);
  });

  // Search across every page. The index (assets/search-index.js, written by the build) is loaded the first time the
  // box is used. A result opens its page at its section and marks the words there; the bar at the bottom steps
  // through them.
  var box=document.getElementById("findbox"), res=document.getElementById("findres"),
      bar=document.getElementById("findbar"), count=document.getElementById("findcount"),
      index=null, loading=false, hits=[], sel=-1, pageHits=[], cur=-1, query="", stick=false, stickUntil=0, nextFrom=0;
  function escHtml(s){return s.replace(/[&<>"]/g,function(c){return {"&":"&amp;","<":"&lt;",">":"&gt;",'"':"&quot;"}[c];});}
  function terms(q){return q.toLowerCase().split(/\s+/).filter(function(w){return w.length>0;});}
  function occurrences(low,w){var n=0,i=low.indexOf(w); while(i>=0&&n<20){n++; i=low.indexOf(w,i+w.length);} return n;}
  // s with every occurrence of the words marked (of the whole phrase, where s holds it), cut to about n characters
  // around the first one.
  function snippet(s,words,n){
    var low=s.toLowerCase(), spans=[], phrase=words.join(" ");
    if(words.length>1&&low.indexOf(phrase)>=0) words=[phrase];
    words.forEach(function(w){var i=low.indexOf(w); while(i>=0){spans.push([i,i+w.length]); i=low.indexOf(w,i+w.length);}});
    spans.sort(function(a,b){return a[0]-b[0];});
    var from=0, to=s.length;
    if(s.length>n){
      var c=spans.length?spans[0][0]:0;
      from=Math.max(0,c-Math.round(n*0.3)); to=Math.min(s.length,from+n);
      if(from>0){var a=s.indexOf(" ",from); if(a>=0&&a<c) from=a+1;}
      if(to<s.length){var b=s.lastIndexOf(" ",to); if(b>c) to=b;}
    }
    var out="", at=from;
    spans.forEach(function(sp){
      var a=Math.max(sp[0],at), b=Math.min(sp[1],to); if(b<=a) return;
      out+=escHtml(s.slice(at,a))+"<mark>"+escHtml(s.slice(a,b))+"</mark>"; at=b;
    });
    return (from>0?"… ":"")+out+escHtml(s.slice(at,to))+(to<s.length?" …":"");
  }
  // Every place that holds all the words, those with the words in their heading first, then the most occurrences.
  function search(q){
    var words=terms(q), phrase=words.join(" "), found=[];
    index.forEach(function(e){
      if(e.low===undefined){e.low=e.t.toLowerCase(); e.lowh=(e.h||e.s).toLowerCase();}
      var score=0;
      for(var k=0;k<words.length;k++){
        var inH=e.lowh.indexOf(words[k])>=0, n=occurrences(e.low,words[k]);
        if(!inH&&!n) return;
        score+=(inH?25:0)+n;
      }
      if(words.length>1&&e.low.indexOf(phrase)>=0) score+=30;
      found.push({e:e,score:score});
    });
    found.sort(function(a,b){return b.score-a.score;});
    return found;
  }
  function plural(n,one,many){return n+" "+(n===1?one:many);}
  function show(){
    var q=box.value.trim();
    if(q.length<2){res.hidden=true; hits=[]; return;}
    var found=search(q), pages={};
    found.forEach(function(f){pages[f.e.f]=1;});
    hits=found.slice(0,60); sel=-1; box.removeAttribute("aria-activedescendant");
    var sum=found.length?plural(found.length,"place","places")+" on "+plural(Object.keys(pages).length,"page","pages")+
            (found.length>hits.length?", the first "+hits.length+" shown":"")
          :"Nothing found for “"+escHtml(q)+"”.";
    res.innerHTML='<div class="find-sum">'+sum+'</div>'+hits.map(function(f,i){
      var e=f.e, where=[e.p,e.s,e.h].filter(function(x){return x;}).join(" › ");
      return '<a class="find-hit" role="option" id="find-'+i+'" href="'+escHtml(e.f+(e.a?"#"+e.a:""))+'">'+
             '<span class="find-where">'+escHtml(where)+'</span><span class="find-snip">'+snippet(e.t,terms(q),190)+'</span></a>';
    }).join("");
    res.hidden=false;
  }
  function withIndex(then){
    if(index){then(); return;}
    if(window.PAIN_SEARCH_INDEX){index=window.PAIN_SEARCH_INDEX; then(); return;}
    if(loading) return;
    loading=true;
    var s=document.createElement("script"); s.src="assets/search-index.js"; s.charset="utf-8";
    s.onload=function(){loading=false; index=window.PAIN_SEARCH_INDEX||[]; show();};
    s.onerror=function(){
      loading=false; res.hidden=false;
      res.innerHTML='<div class="find-sum">The search could not load assets/search-index.js. Rebuild the site.</div>';
    };
    document.head.appendChild(s);
  }
  box.addEventListener("input",function(){withIndex(show);});
  box.addEventListener("focus",function(){withIndex(show);});
  box.addEventListener("keydown",function(e){
    if((e.key==="ArrowDown"||e.key==="ArrowUp")&&!res.hidden&&hits.length){
      e.preventDefault();
      var down=e.key==="ArrowDown";
      sel=sel<0?(down?0:hits.length-1):(sel+(down?1:hits.length-1))%hits.length;
      [].slice.call(res.querySelectorAll("a.find-hit")).forEach(function(a,i){a.classList.toggle("sel",i===sel);});
      document.getElementById("find-"+sel).scrollIntoView({block:"nearest"});
      box.setAttribute("aria-activedescendant","find-"+sel);
    } else if(e.key==="Enter"){
      var a=!res.hidden&&document.getElementById("find-"+Math.max(sel,0));
      if(a){e.preventDefault(); a.click();}
    } else if(e.key==="Escape"){
      res.hidden=true; box.blur();
    }
  });
  document.addEventListener("click",function(e){if(!(e.target.closest&&e.target.closest("#find"))) res.hidden=true;});
  document.addEventListener("keydown",function(e){
    var t=e.target, typing=t.tagName==="INPUT"||t.tagName==="TEXTAREA"||t.isContentEditable;
    if(e.key==="/"&&!typing&&!e.ctrlKey&&!e.metaKey&&!e.altKey){e.preventDefault(); box.focus(); box.select();}
    else if(e.key==="Escape"&&!typing&&!bar.hidden&&lb.hidden) clearMarks();
  });

  // The marks on the page that is open.
  function clearMarks(){
    pageHits.forEach(function(m){
      var p=m.parentNode; if(!p) return;
      p.replaceChild(document.createTextNode(m.textContent),m); p.normalize();
    });
    pageHits=[]; cur=-1; bar.hidden=true; stick=false;
  }
  function markPage(q,t){
    clearMarks(); query=q;
    var words=terms(q).map(function(w){return w.replace(/[.*+?^${}()|[\]\\]/g,"\\$&");});
    if(!words.length) return;
    // The whole phrase where the place chosen holds it; otherwise each word.
    if(words.length>1){markWith(new RegExp(words.join("\\s+"),"gi")); if(!inPlace(t).length) clearMarks();}
    if(!pageHits.length) markWith(new RegExp(words.sort(function(a,b){return b.length-a.length;}).join("|"),"gi"));
  }
  function markWith(re){
    var nodes=[], walk=document.createTreeWalker(document.getElementById("content"),NodeFilter.SHOW_TEXT,{acceptNode:function(n){
      return n.parentNode.closest("script,style,svg,mjx-container,.math,pre.mermaid,.foot")?NodeFilter.FILTER_REJECT:NodeFilter.FILTER_ACCEPT;
    }});
    while(walk.nextNode()) nodes.push(walk.currentNode);
    nodes.forEach(function(n){
      var s=n.nodeValue, m, at=0; re.lastIndex=0;
      if(!re.test(s)) return;
      re.lastIndex=0;
      var frag=document.createDocumentFragment();
      while((m=re.exec(s))){
        frag.appendChild(document.createTextNode(s.slice(at,m.index)));
        var mk=document.createElement("mark"); mk.className="findhit"; mk.textContent=m[0];
        frag.appendChild(mk); pageHits.push(mk); at=m.index+m[0].length;
      }
      frag.appendChild(document.createTextNode(s.slice(at)));
      n.parentNode.replaceChild(frag,n);
    });
  }
  // Open what hides a mark: a collapsed claim, a closed drop-down.
  function reveal(mk){
    var c=mk.closest(".claim-body.collapsed");
    if(c){c.classList.remove("collapsed"); var b=c.parentNode.querySelector(".claim-more"); if(b) b.textContent="Show less";}
    for(var d=mk.closest("details"); d; d=d.parentNode.closest("details")) d.open=true;
  }
  function goTo(k,smooth){
    if(!pageHits.length){bar.hidden=true; return;}
    if(cur>=0) pageHits[cur].classList.remove("cur");
    cur=(k+pageHits.length)%pageHits.length;
    var mk=pageHits[cur]; reveal(mk); mk.classList.add("cur");
    mk.scrollIntoView({behavior:smooth?"smooth":"instant",block:"center"});
    count.textContent=(cur+1)+" of "+pageHits.length+" on this page for “"+query+"”";
    bar.hidden=false;
  }
  // The marks in the place a result names: from its anchor to the next place's (the index cuts the text the same way).
  function inPlace(t){
    if(!t) return pageHits.slice();
    var F=Node.DOCUMENT_POSITION_FOLLOWING, next=null,
        places=document.querySelectorAll("section.stage[id], #content h3[id], article.card[id]");
    for(var i=0;i<places.length;i++) if(places[i]!==t&&(t.compareDocumentPosition(places[i])&F)){next=places[i]; break;}
    return pageHits.filter(function(m){return (t.compareDocumentPosition(m)&F)&&(!next||(m.compareDocumentPosition(next)&F));});
  }
  // The first mark at or after a place on the page.
  function firstFrom(el){
    for(var i=0;i<pageHits.length;i++)
      if(el.compareDocumentPosition(pageHits[i])&Node.DOCUMENT_POSITION_FOLLOWING) return i;
    return 0;
  }
  function land(q,hash){
    var t=(hash&&document.getElementById(hash))||null;
    markPage(q,t);
    stick=true; stickUntil=Date.now()+4000;
    var here=inPlace(t);
    if(here.length){goTo(pageHits.indexOf(here[0])); return;}
    // The words are on the page but not marked in the place itself (split by a tag, say): open the place, and let the
    // bar step from there.
    if(t) t.scrollIntoView({behavior:"instant",block:"start"});
    if(pageHits.length){
      nextFrom=t?firstFrom(t):0;
      count.textContent=pageHits.length+" on this page for “"+q+"”"; bar.hidden=false;
    }
  }
  // Pictures load lazily and move the text under them: land again as each one arrives, for a few seconds and only
  // until the reader moves the page.
  [].slice.call(document.querySelectorAll("#content img")).forEach(function(im){
    im.addEventListener("load",function(){if(stick) reanchor();});
  });
  ["wheel","touchstart","mousedown"].forEach(function(t){
    window.addEventListener(t,function(e){if(!(e.target.closest&&e.target.closest("#find,#findbar"))) stick=false;},{passive:true});
  });
  window.addEventListener("keydown",function(e){if(e.target!==box) stick=false;});
  document.getElementById("findnext").onclick=function(){stick=false; goTo(cur<0?nextFrom:cur+1,true);};
  document.getElementById("findprev").onclick=function(){stick=false; goTo(cur<0?nextFrom-1:cur-1,true);};
  document.getElementById("findclear").onclick=clearMarks;
  var herePage=location.pathname.split("/").pop()||"index.html";
  res.addEventListener("click",function(e){
    var a=e.target.closest("a.find-hit"); if(!a) return;
    if(e.button!==0||e.ctrlKey||e.metaKey||e.shiftKey||e.altKey) return;   // a new tab or window: leave this one
    var q=box.value.trim(), href=a.getAttribute("href"), at=href.indexOf("#"),
        file=at<0?href:href.slice(0,at), hash=at<0?"":href.slice(at+1);
    res.hidden=true;
    if(file===herePage){
      e.preventDefault(); box.blur();
      if(hash&&location.hash!=="#"+hash) history.pushState(null,"","#"+hash);
      land(q,hash);
    } else {
      try{sessionStorage.setItem("pain-site-find",q)}catch(x){}
    }
  });
  var pending=null;
  try{pending=sessionStorage.getItem("pain-site-find"); sessionStorage.removeItem("pain-site-find");}catch(x){}
  if(pending){box.value=pending; land(pending,decodeURIComponent(location.hash.slice(1)));}

  // Click a figure or a diagram to fill the window with it.
  var lb=document.getElementById("lightbox"),
      stage=document.getElementById("lb-stage"),
      cap=document.getElementById("lb-cap");
  function openLb(node,caption){
    stage.innerHTML=""; stage.appendChild(node);
    cap.textContent=caption||"";
    lb.hidden=false; document.body.style.overflow="hidden";
  }
  function closeLb(){lb.hidden=true; stage.innerHTML=""; document.body.style.overflow="";}
  lb.addEventListener("click",closeLb);
  document.getElementById("lb-close").addEventListener("click",closeLb);
  document.addEventListener("keydown",function(e){if(e.key==="Escape"&&!lb.hidden) closeLb();});
  document.addEventListener("click",function(e){
    var img=e.target.closest&&e.target.closest(".case-fig img, .prose img, .src-strip img");
    if(img){
      var c=img.closest("figure"), t=c&&c.querySelector("figcaption");
      var big=new Image(); big.src=img.currentSrc||img.src; big.alt=img.alt||"";
      openLb(big, t?t.textContent:img.alt);
      return;
    }
    var fig=e.target.closest&&e.target.closest(".diagram");
    if(fig&&fig.querySelector("svg")){
      var clone=fig.querySelector("svg").cloneNode(true);
      clone.removeAttribute("style"); clone.setAttribute("width","100%");
      var fc=fig.querySelector("figcaption");
      openLb(clone, fc?fc.textContent:"");
    }
  });

  // Equations change the page's height as they are drawn: land on a search result again once they are.
  if(window.MathJax&&window.MathJax.startup&&window.MathJax.startup.promise)
    window.MathJax.startup.promise.then(function(){if(stick) reanchor();});
  if(window.mermaid){
    drawDiagrams().then(reanchor);
  } else {
    [].slice.call(document.querySelectorAll("pre.mermaid")).forEach(function(p){
      p.insertAdjacentHTML("beforebegin",
        '<p class="dim">Diagram not rendered: assets/mermaid.min.js is missing. Its source follows.</p>');
    });
  }
})();
"""

# ---- search across the pages -------------------------------------------------------------------------------------
# The browser's own find looks only through the page that is open. The build writes the text of every page, cut at
# its sections, subheadings and case cards, to assets/search-index.js; the search box in the top bar loads it the
# first time it is used and lists every place the words appear, on any page. A script rather than a JSON file, so the
# search also works when the pages are opened straight from the disk (a browser will not fetch a file for a file://
# page, but it will load a script).

const HTML_ENTITIES = Dict(
    "amp" => "&",
    "lt" => "<",
    "gt" => ">",
    "quot" => "\"",
    "apos" => "'",
    "nbsp" => " ",
    "times" => "×",
    "rarr" => "→",
    "larr" => "←",
    "mdash" => "—",
    "ndash" => "–",
    "hellip" => "…",
)

function unescape_html(s::AbstractString)
    return replace(
        String(s),
        r"&(#x[0-9a-fA-F]+|#[0-9]+|[a-zA-Z]+);" => function (m)
            k = m[2:(end-1)]
            startswith(k, "#x") && return string(Char(parse(Int, k[3:end]; base = 16)))
            startswith(k, "#") && return string(Char(parse(Int, k[2:end])))
            return get(HTML_ENTITIES, k, m)
        end,
    )
end

"""The words of an HTML fragment as a reader sees them: no tags, scripts or diagram sources, and no equations (LaTeX
is not something a reader types)."""
function visible_text(html::AbstractString)
    t = replace(String(html), r"<(script|style)\b.*?</\1>"s => " ")
    t = replace(t, r"<pre class=\"mermaid\".*?</pre>"s => " ")
    t = replace(t, r"<span class=\"math\">.*?</span>"s => " ")
    t = replace(t, r"</?(a|b|i|em|strong|code|span|sub|sup|small|abbr|kbd|u|s)\b[^>]*>" => "")   # inline: no gap
    t = replace(t, r"<[^>]+>" => " ")
    return String(strip(replace(unescape_html(t), r"\s+" => " ")))
end

"""
The places of a built page a search can land on, each with its text up to the next place: the top of the page, each
section, each subheading and each case card. Each entry: f (the page's file), a (the anchor), p (the page's title),
s (the section's title), h (the subheading or card) and t (the text).
"""
function search_entries(file::AbstractString, title::AbstractString, page_html::AbstractString)
    i = findfirst("<main id=\"content\">", page_html)
    j = findfirst("<footer class=\"foot", page_html)
    (i === nothing || j === nothing) && error("search index: $(file) has no main content")
    main = page_html[nextind(page_html, last(i)):prevind(page_html, first(j))]
    cuts = [(firstindex(main), "", :top)]
    for m in eachmatch(
        r"<section class=\"stage\" id=\"([^\"]+)\"|<h3\b[^>]*?\sid=\"([^\"]+)\"|<article class=\"card\" id=\"([^\"]+)\"",
        main,
    )
        kind = m.captures[1] !== nothing ? :section : m.captures[2] !== nothing ? :head : :card
        push!(cuts, (m.offset, String(something(m.captures...)), kind))
    end
    entries = Dict{String,String}[]
    sec = ""
    for (k, (from, anchor, kind)) in enumerate(cuts)
        seg = main[from:(k<length(cuts) ? prevind(main, cuts[k+1][1]) : lastindex(main))]
        head = ""
        if kind === :section
            hm = match(r"<h2 class=\"stage-title\">(.*?)</h2>"s, seg)
            sec = hm === nothing ? "" : visible_text(hm.captures[1])
        elseif kind === :head
            hm = match(r"<h3[^>]*>(.*?)</h3>"s, seg)
            head = hm === nothing ? "" : visible_text(hm.captures[1])
        elseif kind === :card
            hm = match(r"<h4 class=\"case-title\">(.*?)</h4>"s, seg)
            head = replace(anchor, r"^case-" => "") * (hm === nothing ? "" : ": " * visible_text(hm.captures[1]))
        end
        text = visible_text(seg)
        isempty(text) ||
            push!(entries, Dict("f" => file, "a" => anchor, "p" => title, "s" => sec, "h" => head, "t" => text))
    end
    return entries
end

write_search_index(outdir, entries) =
    write(joinpath(outdir, "assets", "search-index.js"), "window.PAIN_SEARCH_INDEX=" * JSON3.write(entries) * ";\n")

# ---- build ------------------------------------------------------------------------------------------------------
"""
The page around a body. One contents panel on the left lists every page; the page being read is open to its sections,
and each section with subheadings opens to them, every level a drop-down. The top bar holds only the site name, the
button that hides or shows the panel, the search across every page, and the light/dark switch (2026-12-10: the page
tabs on top repeated the panel).
"""
function shell(pg::Page, secs, body, scripts, tree)
    function sec_item(s, base)
        href(h) = base * "#" * h
        isempty(s.subs) && return "<li><a href=\"$(esc(href(s.id)))\">$(esc(s.title))</a></li>"
        return "<li><details><summary><a href=\"$(esc(href(s.id)))\">$(esc(s.title))</a></summary><ul class=\"sub\">" *
               join(["<li><a href=\"$(esc(href(h)))\">$(t)</a></li>" for (h, t) in s.subs]) *
               "</ul></details></li>"
    end
    page_item(p, ss) = (
        here = p.id == pg.id;
        "<li class=\"pg$(here ? " here" : "")\"><details$(here ? " open" : "")><summary><a href=\"$(here ? "#" : p.file)\"" *
        "$(here ? " aria-current=\"page\"" : "")>$(esc(p.title))</a></summary><ul class=\"secs\">" *
        join([sec_item(s, here ? "" : p.file) for s in ss]) *
        "</ul></details></li>"
    )
    nav = join([page_item(p, ss) for (p, ss) in tree], "\n")
    return """
    <!doctype html>
    <html lang="en" data-theme="light">
    <head>
    <meta charset="utf-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>$(esc(pg.title)) — PAIN recreation</title>
    <script>$(THEME_HEAD_JS)</script>
    <style>$(CSS)</style>
    </head>
    <body>
    <header id="topbar">
      <button id="navbtn" type="button" aria-controls="outline" aria-expanded="true" title="Hide or show the contents">☰ Contents</button>
      <a class="brand" href="index.html">PAIN recreated</a>
      <div id="find" role="search">
        <input id="findbox" type="search" placeholder="Search all pages" autocomplete="off" spellcheck="false"
               aria-label="Search all pages" aria-controls="findres" title="Search every page of the site (press / to come here)">
        <div id="findres" role="listbox" aria-label="Places found" hidden></div>
      </div>
      <div class="spacer"></div>
      <button id="themebtn" type="button" aria-label="Switch between light and dark mode">Dark mode</button>
    </header>
    <div id="shell">
      <nav id="outline" aria-label="Contents">
        <ul id="navlist">
    $(nav)
        </ul>
      </nav>
      <main id="content">
    $(body)
      <footer class="foot dim">PAIN recreation v$(PAIN_VERSION) · <a href="$(NOTES_HREF)">release notes</a>. Built by <code>site/build_site.jl</code> from the
      documents in the repository. Nothing on this page was computed by the build: the verdicts and figures are the
      recorded snapshot, and the text is lifted from the documents.</footer>
      </main>
    </div>
    <div id="lightbox" hidden>
      <button id="lb-close" type="button" aria-label="close">&times;</button>
      <div id="lb-stage"></div>
      <div id="lb-cap"></div>
    </div>
    <div id="findbar" role="status" hidden>
      <output id="findcount"></output>   <!-- not an empty span: strip_meta drops those -->
      <button id="findprev" type="button" aria-label="previous place on this page">↑</button>
      <button id="findnext" type="button" aria-label="next place on this page">↓</button>
      <button id="findclear" type="button" aria-label="clear the marks">✕</button>
    </div>
    $(scripts)
    <script>$(JS)</script>
    </body>
    </html>
    """
end

# The example pages (each written by its folder's runner) copied next to the site, so they open in the browser, follow
# the site's light/dark choice, and link back to their section of the Aircraft comparisons page.
const EXAMPLE_PAGES = [   # (folder under PAIN.jl/examples, file under out/examples, section of aircraft.html)
    ("atr72_500", "atr72_500.html", "atr"),
    ("q400", "q400.html", "q400"),
    ("merlin_ivc", "merlin_ivc.html", "merlin"),
    ("do728", "do728.html", "do728"),
]

function copy_example_pages(outdir)
    mkpath(joinpath(outdir, "examples"))
    for (folder, file, anchor) in EXAMPLE_PAGES
        src = joinpath(REA, "PAIN.jl", "examples", folder, "index.html")
        isfile(src) || (@warn "example page missing" src; continue)
        html = read(src, String)
        html = replace(
            html,
            "<meta charset=\"utf-8\">" => "<meta charset=\"utf-8\"><script>$(THEME_HEAD_JS)</script>";
            count = 1,
        )
        html = replace(
            html,
            "<main>" => "<main><p><a href=\"../aircraft.html#$(anchor)\">← Back to Aircraft comparisons</a></p>";
            count = 1,
        )
        write(joinpath(outdir, "examples", file), html)
    end
end

function build(opts)
    outdir = opts.out
    # A rebuild starts from empty assets, so a figure the pages no longer show does not stay in the repository.
    isfile(joinpath(outdir, "index.html")) &&
        isdir(joinpath(outdir, "assets")) &&
        rm(joinpath(outdir, "assets"); recursive = true)
    mkpath(joinpath(outdir, "assets", "img"))
    state = (outdir = outdir, assets = Dict{String,String}())

    PAIN.reload_validation_docs!()
    rec = PAIN.recorded_case_errors()
    method = doc_sections(read(METHOD_MD, String))
    flow = read(FLOW_MD, String)

    scripts = ""
    vend = joinpath(VENDOR, "mathjax-tex-svg.js")
    if isfile(vend)
        cp(vend, joinpath(outdir, "assets", "mathjax-tex-svg.js"); force = true)
        scripts *= "<script>window.MathJax={options:{renderActions:{addMenu:[]}},svg:{fontCache:'global'}};</script><script id=\"MathJax-script\" src=\"assets/mathjax-tex-svg.js\"></script>\n"
    else
        @warn "vendor/mathjax-tex-svg.js missing; equations will show their LaTeX" path=vend
    end
    vend = joinpath(VENDOR, "mermaid.min.js")
    if isfile(vend)
        cp(vend, joinpath(outdir, "assets", "mermaid.min.js"); force = true)
        scripts *= "<script src=\"assets/mermaid.min.js\"></script>\n"
    else
        @warn "vendor/mermaid.min.js missing; diagrams will show their source" path=vend
    end

    sc = scores(rec)
    rm_secs, rm_pre = page_roadmap(state)
    lm_secs, lm_pre = page_limitations(state)
    built = Dict(
        "start" => (
            page_getting_started(state),
            "Install the program, run it for the first time, and look up a word or a source.",
        ),
        "guide" => (page_user_guide(state), "Example runs, from the inputs to what comes out."),
        "method" => (
            page_methodology(state, rec, method, flow),
            "The pipeline stage by stage: what each stage does, its key equation, and what it claims.",
        ),
        "valid" => (
            page_validation(state, rec, method),
            "$(sc.n) cases carry a verdict: against NASA's PAIN $(sc.nasa.met) of $(sc.nasa.n) met, against measurement $(sc.meas.met) of $(sc.meas.n) met.",
        ),
        "aircraft" => (
            page_aircraft(state, rec),
            "Real aircraft against their cabin measurements: what the tool predicts, where it differs, and which carry a verdict.",
        ),
        "limits" => (lm_secs, lm_pre),
        "roadmap" => (rm_secs, rm_pre),
    )
    others = [(page(id), built[id][1]) for id in ("start", "guide", "method", "valid", "aircraft", "limits", "roadmap")]
    built["intro"] = (
        page_intro(state, rec, others),
        "A Julia recreation of NASA's Propeller Aircraft Interior Noise program, checked against NASA's own printouts and against measurements.",
    )

    tree = [(p, built[p.id][1]) for p in PAGES]
    found = Dict{String,String}[]   # the search index: every page's text, written once all pages are built
    for pg in PAGES
        secs, sub = built[pg.id]
        body = page_head(pg.id == "intro" ? "PAIN, recreated" : pg.title, sub) * join([s.html for s in secs], "\n")
        ids = Set{String}(m.captures[1] for m in eachmatch(r"id=\"([^\"]+)\"", body))
        body = resolve_internal(body, ids)
        html = strip_meta(shell(pg, secs, body, scripts, tree))
        write(joinpath(outdir, pg.file), html)
        append!(found, search_entries(pg.file, pg.title, html))
        println("  ", rpad(pg.file, 22), length(secs), " sections")
    end
    c695 = page_commander695a(state, rec)   # its own page, linked from the Validation page (2026-12-10)
    body = page_head(C695_PAGE.title, C695_PAGE.blurb) * join([s.html for s in c695], "\n")
    body = resolve_internal(body, Set{String}(m.captures[1] for m in eachmatch(r"id=\"([^\"]+)\"", body)))
    html = strip_meta(shell(C695_PAGE, c695, body, scripts, vcat(tree, [(C695_PAGE, c695)])))
    write(joinpath(outdir, C695_PAGE.file), html)
    append!(found, search_entries(C695_PAGE.file, C695_PAGE.title, html))
    println("  ", rpad(C695_PAGE.file, 22), length(c695), " sections")
    for cid in verdict_cases(rec)   # 2026-12-22: each case with a verdict on its own page
        haskey(CASE_TEXT, cid) || error("site/content/validation_cases.toml has no text for $(cid)")
        cpg = case_page(cid)
        csecs = case_page_sections(state, cid, rec, method)
        body = page_head(cpg.title, esc(PAIN.case_plain_title(cid))) * join([s.html for s in csecs], "\n")
        body = resolve_internal(body, Set{String}(m.captures[1] for m in eachmatch(r"id=\"([^\"]+)\"", body)))
        html = strip_meta(shell(cpg, csecs, body, scripts, vcat(tree, [(cpg, csecs)])))
        write(joinpath(outdir, cpg.file), html)
        append!(found, search_entries(cpg.file, cpg.title, html))
    end
    println("  ", rpad("case pages", 22), length(verdict_cases(rec)))
    # a case that no longer carries a verdict loses its page (2026-12-23: NACA996_FIG10_BLOCKING_FLAT_VS_MEAS), so a stale
    # page with an old verdict is not published
    keep = Set(case_page_file(c) for c in verdict_cases(rec))
    for f in readdir(outdir)
        startswith(f, "case_") &&
            endswith(f, ".html") &&
            !(f in keep) &&
            (rm(joinpath(outdir, f)); println("  removed stale ", f))
    end
    write_search_index(outdir, found)
    println("  ", rpad("search index", 22), length(found), " places to search")
    copy_example_pages(outdir)
    index = joinpath(outdir, "index.html")
    println(
        "wrote ",
        length(PAGES),
        " pages to ",
        outdir,
        " (",
        length(state.assets),
        " figures, ",
        sc.n,
        " cases with a verdict)",
    )
    return index
end

function open_in_browser(path::AbstractString)
    try
        if Sys.iswindows()
            run(`cmd /c start "" $(replace(path, "/" => "\\"))`)
        elseif Sys.isapple()
            run(`open $path`)
        else
            run(`xdg-open $path`)
        end
    catch err
        @warn "could not open a browser; open the file by hand" path err
    end
    return nothing
end

function main(args)
    opts = parse_args(args)
    println("building the methodology website into ", opts.out)
    index = build(opts)
    opts.open_browser && open_in_browser(index)
    return index
end

main(ARGS)
