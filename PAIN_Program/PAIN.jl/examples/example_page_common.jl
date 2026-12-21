# Shared by the example pages (atr72_500, q400, merlin_ivc): escaping, number format, source chips and links, and the
# page's style. Each example's write_page.jl includes this file.
using JSON3, Printf

esc(s) = replace(string(s), "&" => "&amp;", "<" => "&lt;", ">" => "&gt;", "\"" => "&quot;")
fmt(x::Real; d = 1) = @sprintf("%.*f", d, x)

cite(ns) = isempty(ns) ? "<span class=\"muted\">none</span>" : join(("<a href=\"#src$n\">[$n]</a>" for n in ns), " ")

function chip(src)
    cls = startswith(src, "Assumed") ? "chip-assumed" : src == "Printed" ? "chip-printed" : "chip-other"
    return "<span class=\"chip $cls\">$(esc(src))</span>"
end

"""The example pages' style sheet (light and dark)."""
const EXAMPLE_PAGE_CSS = """:root{color-scheme:light;--bg:#fcfcfb;--card:#ffffff;--ink:#0b0b0b;--ink2:#52514e;--muted:#8a8984;--line:#e4e3df;
--series:#2a78d6;--series2:#eb6834;--band:#e9e8e4;--avg:#8a8984;--chip-a:#fdecd9;--chip-a-ink:#8a4500;--chip-p:#e2efe4;--chip-p-ink:#1d5e2a;--chip-o:#e6eefb;--chip-o-ink:#1f4f8f}
@media (prefers-color-scheme:dark){:root:not([data-theme="light"]){color-scheme:dark;--bg:#1a1a19;--card:#222220;--ink:#f0efec;--ink2:#c3c2b7;--muted:#8f8e86;--line:#383835;
--series:#3987e5;--series2:#d95926;--band:#33332f;--avg:#8f8e86;--chip-a:#4a3012;--chip-a-ink:#f6c99a;--chip-p:#1f3a25;--chip-p-ink:#a9dcb3;--chip-o:#1d2f4a;--chip-o-ink:#a9c6f0}}
:root[data-theme="dark"]{color-scheme:dark;--bg:#1a1a19;--card:#222220;--ink:#f0efec;--ink2:#c3c2b7;--muted:#8f8e86;--line:#383835;
--series:#3987e5;--series2:#d95926;--band:#33332f;--avg:#8f8e86;--chip-a:#4a3012;--chip-a-ink:#f6c99a;--chip-p:#1f3a25;--chip-p-ink:#a9dcb3;--chip-o:#1d2f4a;--chip-o-ink:#a9c6f0}
*{box-sizing:border-box}
body{margin:0;background:var(--bg);color:var(--ink);font:15px/1.5 system-ui,-apple-system,"Segoe UI",sans-serif}
main{max-width:920px;margin:0 auto;padding:28px 16px 60px}
h1{font-size:26px;margin:0 0 4px}h2{font-size:18px;margin:36px 0 10px}
p{margin:8px 0;color:var(--ink2)} .lead{font-size:16px;color:var(--ink)}
.note{border-left:3px solid var(--muted);padding:8px 14px;background:var(--card);border-radius:0 6px 6px 0;margin:16px 0}
.tiles{display:grid;grid-template-columns:repeat(auto-fit,minmax(180px,1fr));gap:12px;margin:18px 0}
.tile{background:var(--card);border:1px solid var(--line);border-radius:8px;padding:12px 14px}
.tile .k{font-size:13px;color:var(--ink2)} .tile .v{font-size:24px;font-weight:600}
.scroll{overflow-x:auto;border:1px solid var(--line);border-radius:8px;background:var(--card)}
table{border-collapse:collapse;width:100%;font-size:14px}
th,td{padding:7px 10px;text-align:left;border-bottom:1px solid var(--line);white-space:nowrap}
th{color:var(--ink2);font-weight:600} td.num,th.num{text-align:right;font-variant-numeric:tabular-nums}
tr:last-child td{border-bottom:0}
td.wrap{white-space:normal;min-width:260px}
.chip{display:inline-block;padding:1px 8px;border-radius:10px;font-size:12px}
.chip-assumed{background:var(--chip-a);color:var(--chip-a-ink)}.chip-printed{background:var(--chip-p);color:var(--chip-p-ink)}.chip-other{background:var(--chip-o);color:var(--chip-o-ink)}
.chart{margin:16px 0;background:var(--card);border:1px solid var(--line);border-radius:8px;padding:12px}
.chart figcaption{font-weight:600;margin-bottom:6px}
svg{width:100%;height:auto;display:block}
.grid{stroke:var(--line);stroke-width:1}.tick{fill:var(--muted);font-size:12px}
.band{fill:var(--band)}.bandlabel{fill:var(--ink2);font-size:12px}
.avg{stroke:var(--avg);stroke-width:1.5;stroke-dasharray:4 3}
.rowlabel{fill:var(--ink2);font-size:13px}.val{fill:var(--ink);font-size:12px}
.dot{fill:var(--series);stroke:var(--card);stroke-width:2}.hit{fill:transparent}
.dot-ext{fill:var(--series2);stroke:var(--card);stroke-width:2}.meas{fill:var(--avg);opacity:.45}.cap{stroke:var(--avg);stroke-width:3}
.line1{fill:none;stroke:var(--series);stroke-width:2}.line2{fill:none;stroke:var(--series2);stroke-width:2}
.line1pt{fill:var(--series);stroke:var(--card);stroke-width:2}.line2pt{fill:var(--series2);stroke:var(--card);stroke-width:2}
.zero{stroke:var(--ink2);stroke-width:1}.small{font-size:13px}
.legend{display:flex;flex-wrap:wrap;gap:6px 16px;font-size:13px;color:var(--ink2);margin:4px 0 8px}
.legend span{display:inline-flex;align-items:center;gap:6px}.sw{display:inline-block;width:10px;height:10px;border-radius:50%}
.sw-ext{background:var(--series2)}.sw-cab{background:var(--series)}.sw-meas{background:var(--avg);opacity:.6;border-radius:2px;width:16px}
.pt:hover .dot{r:7}
code{font-size:13px} h3{font-size:15px;margin:20px 0 6px} .how li{color:var(--ink2);margin:4px 0}
.sources li{color:var(--ink2);margin:6px 0;overflow-wrap:anywhere} .muted{color:var(--muted)} a{color:var(--series)}
"""

"""The opening of an example page, through `<main>`."""
example_page_head(title) = """<!doctype html>
<html lang="en"><head><meta charset="utf-8"><meta name="viewport" content="width=device-width, initial-scale=1">
<title>$(esc(title))</title>
<style>
$(EXAMPLE_PAGE_CSS)</style></head><body><main>
"""

"""The inputs table: rows of (part, input, value, kind, source numbers)."""
function inputs_table(io, rows)
    print(
        io,
        "<div class=\"scroll\"><table><thead><tr><th>Part</th><th>Input</th><th>Value</th><th>Kind</th><th>Source</th></tr></thead><tbody>\n",
    )
    for (part, name, val, kind, ns) in rows
        print(
            io,
            "<tr><td>$(esc(part))</td><td>$(esc(name))</td><td class=\"wrap\">$(esc(val))</td><td>$(chip(kind))</td><td>$(cite(ns))</td></tr>\n",
        )
    end
    print(io, "</tbody></table></div>\n")
end

"""The numbered source list: (text, url) pairs, the url a string (empty for none) or a list of them."""
function sources_list(io, sources)
    print(io, "<h2 id=\"sources\">Sources</h2><ol class=\"sources\">")
    for (k, (txt, url)) in enumerate(sources)
        urls = url isa AbstractString ? (isempty(url) ? String[] : [url]) : url
        link = join((" <a href=\"$(esc(u))\">$(esc(u))</a>" for u in urls))
        print(io, "<li id=\"src$k\">$(esc(txt))$link</li>")
    end
    print(io, "</ol>\n")
end

"""Horizontal dot chart: one dot per study row, a grey band for the measured range and dashed lines at `avgs`.
`band_note` is the band's hover text."""
function dot_chart(rows, key, unit, band, avgs, title; band_note = "Measured cruise segments, both flights", band_label = "measured in cruise (all sources)", band_where = "all noise sources, one seat")
    W, rowh, left, right, top = 640, 30, 250, 24, 34
    H = top + rowh * length(rows) + 52
    vals = [r[key] for r in rows]
    lo = floor(min(minimum(vals), band[1]) / 5) * 5 - 5
    hi = ceil(max(maximum(vals), band[2]) / 5) * 5 + 5
    x(v) = left + (v - lo) / (hi - lo) * (W - left - right)
    io = IOBuffer()
    print(io, "<figure class=\"chart\"><figcaption>$(esc(title))</figcaption>")
    print(io, "<svg viewBox=\"0 0 $W $H\" role=\"img\" aria-label=\"$(esc(title))\">")
    # grid and axis
    for t = lo:5:hi
        print(io, "<line class=\"grid\" x1=\"$(x(t))\" x2=\"$(x(t))\" y1=\"$(top - 8)\" y2=\"$(H - 44)\"/>")
        print(io, "<text class=\"tick\" x=\"$(x(t))\" y=\"$(H - 28)\" text-anchor=\"middle\">$(Int(t))</text>")
    end
    # measured band
    print(
        io,
        "<rect class=\"band\" x=\"$(x(band[1]))\" y=\"$(top - 8)\" width=\"$(x(band[2]) - x(band[1]))\" height=\"$(rowh * length(rows) + 8)\"><title>$(esc(band_note)): $(fmt(band[1]))–$(fmt(band[2])) $unit ($(esc(band_where)))</title></rect>",
    )
    print(
        io,
        "<text class=\"bandlabel\" x=\"$((x(band[1]) + x(band[2])) / 2)\" y=\"$(top - 14)\" text-anchor=\"middle\">$(esc(band_label))</text>",
    )
    for a in avgs
        print(
            io,
            "<line class=\"avg\" x1=\"$(x(a))\" x2=\"$(x(a))\" y1=\"$(top - 8)\" y2=\"$(top + rowh * length(rows))\"/>",
        )
    end
    for (i, r) in enumerate(rows)
        y = top + rowh * (i - 0.5)
        v = r[key]
        print(
            io,
            "<text class=\"rowlabel\" x=\"$(left - 12)\" y=\"$(y + 4)\" text-anchor=\"end\">$(esc(r["label"]))</text>",
        )
        print(
            io,
            "<g class=\"pt\"><circle class=\"hit\" cx=\"$(x(v))\" cy=\"$y\" r=\"12\"/><circle class=\"dot\" cx=\"$(x(v))\" cy=\"$y\" r=\"5\"/>",
        )
        print(io, "<title>$(esc(r["label"])): $(fmt(v)) $unit (propeller tones, cabin average)</title></g>")
        print(io, "<text class=\"val\" x=\"$(x(v) + 10)\" y=\"$(y + 4)\">$(fmt(v))</text>")
    end
    print(io, "<text class=\"tick\" x=\"$((left + W - right) / 2)\" y=\"$(H - 6)\" text-anchor=\"middle\">$unit</text>")
    print(io, "</svg></figure>")
    return String(take!(io))
end
