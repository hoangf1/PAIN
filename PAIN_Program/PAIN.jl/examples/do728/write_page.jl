# Writes index.html (the Dornier Do728 sensitivity study) from results.json.
# Called by run_do728_study.jl; can also be run alone:  julia --project=../.. -e 'include("write_page.jl"); write_page("results.json", "index.html")'
include(joinpath(@__DIR__, "..", "example_page_common.jl"))

const INPUT_ROWS = [
    ("Excitation", "Tone frequencies", "119.4, 149.2, 268.6, 388.0, 417.9 Hz (an open rotor's first five)", "Printed", [1]),
    ("Excitation", "Outside level per tone", "109, 110, 108, 93, 106 dB at one microphone between the array and the skin", "Printed", [1]),
    (
        "Excitation",
        "Shape of the outside field",
        "a patch of that level, in phase, 1.2 m along the cabin × 2.1 m around it, centred 100° from the bottom",
        "Assumed",
        [1, 5],
    ),
    ("Excitation", "Place of the array along the cabin", "11.9 m from the cabin's front (aft cabin)", "Assumed", [1]),
    ("Cabin", "Cabin radius", "1.625 m (half the 3.25 m cabin width)", "Third-party", [2]),
    ("Cabin", "Cabin length", "17 m", "Assumed", Int[]),
    ("Cabin", "Floor angle", "56.6° (PAIN's default)", "Assumed", Int[]),
    ("Cabin", "Cabin damping", "loss factor per band from this cabin's measured reverberation time (0.06 at 100 Hz)", "Printed", [1]),
    ("Cabin", "Air inside and outside", "1.204 kg/m³, 343 m/s (a hangar)", "Assumed", Int[]),
    ("Structure", "Skin, stringers, frames, floor", "NASA's small-turboprop cards (CR-172428 Table 13)", "Assumed (another aircraft)", [3]),
    ("Structure", "Lining", "0.05 m blanket behind a 2.0 kg/m² panel (DLR's stand-in glass-fibre linings)", "Assumed", [1]),
    ("Run", "Tones", "each tone run on its own, one at a time", "Tool setting", Int[]),
]

const SOURCES = [
    (
        "M. Misol (DLR), “Full-scale experiments on the reduction of propeller-induced aircraft interior noise with active trim panels”, preprint submitted to Applied Acoustics, 2019. The Do728 ground test: Table 1 (tone frequencies, outside and inside levels), Table 2 (the cabin's reverberation time), Fig. 1 (where the linings and array are), Fig. 7 (the mean cabin spectrum of 18 microphones), Table 5 (each microphone's level).",
        "https://elib.dlr.de/129910/1/misol2019_AA.pdf",
    ),
    ("Airport Technology, 728JET page (third-party): cabin width 3.25 m.", "https://www.airport-technology.com/projects/728jet/"),
    ("NASA CR-172428, Table 13: the structure cards of a small turboprop fuselage (as in the ATR 72-500 example).", ""),
    ("NASA CR-172428, App. C pp. 204–205: the Merlin IVC's structure deck (the business-aircraft row).", ""),
    (
        "S. Algermissen, S. Meyer, C. Appel, H.P. Monner, “Experimental synthesis of sound pressure fields for active structural acoustic control testing”, J. Intelligent Material Systems and Structures 25(7), 2014: how the array's field was made. Not read (no open full text); the field's shape is therefore assumed.",
        "https://doi.org/10.1177/1045389X13493361",
    ),
]

const HOW_SET = [
    "What was measured: DLR placed a 14 × 8 loudspeaker array 0.14 m from the fuselage of its Do728 test aircraft (on the ground, cabin fully equipped, dummies in most seats) and played the first five tones of an open rotor. Outside, one microphone between the array and the skin; inside, 18 microphones 0.4–1.2 m from the lining [1]. PAIN gives the space average of the whole cabin instead: the measured levels near the lining are higher than a cabin average would be (DLR found about 10 dB more near the lining than near the aisle [1]).",
    "The outside field's shape is not published (it is in a paper with no open full text [5]). It is taken as a patch of the measured level, in phase, over the array's assumed size; rows change its phases, its size and its place.",
    "The structure and the lining of the Do728 are not published; the linings were DLR's stand-ins [1]. NASA's card values for other aircraft stand in, and the lining is assumed; rows change them.",
    "The cabin's damping is its own: the reverberation time DLR measured in it, per band [1]. One row runs the cabin damped by the lining alone, as PAIN does without that input.",
    "Each row was fixed before any run (2026-12-21).",
]

"""Per tone: the range over the study rows (bar), the baseline (dot), and the two measurements."""
function tones_chart(R, title)
    W, rowh, left, right, top = 640, 46, 130, 24, 40
    n = length(R.tones_Hz)
    H = top + rowh * n + 52
    allv = vcat([collect(Float64, r.cabin_avg_dB) for r in R.rows]..., collect(Float64, R.measured_fig7_mean_dB), collect(Float64, R.measured_table1_dB))
    lo = floor((minimum(allv) - 3) / 10) * 10
    hi = ceil((maximum(allv) + 3) / 10) * 10
    x(v) = left + (v - lo) / (hi - lo) * (W - left - right)
    io = IOBuffer()
    print(io, "<figure class=\"chart\"><figcaption>$(esc(title))</figcaption>")
    print(
        io,
        "<div class=\"legend\"><span><i class=\"sw sw-meas\"></i>range over the study rows</span><span><i class=\"sw sw-cab\"></i>baseline (cabin average)</span><span><i class=\"sw sw-ext\"></i>measured, mean of 18 microphones near the lining</span></div>",
    )
    print(io, "<svg viewBox=\"0 0 $W $H\" role=\"img\" aria-label=\"$(esc(title))\">")
    for t = lo:10:hi
        print(io, "<line class=\"grid\" x1=\"$(x(t))\" x2=\"$(x(t))\" y1=\"$(top - 8)\" y2=\"$(H - 44)\"/>")
        print(io, "<text class=\"tick\" x=\"$(x(t))\" y=\"$(H - 28)\" text-anchor=\"middle\">$(Int(t))</text>")
    end
    for h = 1:n
        y = top + rowh * (h - 0.5)
        vals = [r.cabin_avg_dB[h] for r in R.rows]
        a, b = extrema(vals)
        base = R.rows[1].cabin_avg_dB[h]
        m = R.measured_fig7_mean_dB[h]
        print(io, "<text class=\"rowlabel\" x=\"$(left - 12)\" y=\"$(y + 4)\" text-anchor=\"end\">$(fmt(R.tones_Hz[h])) Hz</text>")
        print(io, "<rect class=\"meas\" x=\"$(x(a))\" y=\"$(y - 7)\" width=\"$(max(2, x(b) - x(a)))\" height=\"14\"><title>study rows: $(fmt(a))–$(fmt(b)) dB</title></rect>")
        print(io, "<circle class=\"dot-ext\" cx=\"$(x(m))\" cy=\"$y\" r=\"5\"><title>measured near the lining: $(fmt(m)) dB</title></circle>")
        print(io, "<circle class=\"dot\" cx=\"$(x(base))\" cy=\"$y\" r=\"5\"><title>baseline: $(fmt(base)) dB</title></circle>")
    end
    print(io, "<text class=\"tick\" x=\"$((left + W - right) / 2)\" y=\"$(H - 6)\" text-anchor=\"middle\">level, dB re 20 µPa</text>")
    print(io, "</svg></figure>")
    return String(take!(io))
end

function write_page(results_path, out_path)
    R = JSON3.read(read(results_path, String))
    rows = R.rows
    base = rows[1]
    n = length(R.tones_Hz)
    meas = collect(Float64, R.measured_fig7_mean_dB)
    lo = [minimum(r.cabin_avg_dB[h] for r in rows) for h = 1:n]
    hi = [maximum(r.cabin_avg_dB[h] for r in rows) for h = 1:n]
    inside = count(h -> lo[h] <= meas[h] <= hi[h], 1:n)
    tot = [r.total_dB for r in rows]
    io = IOBuffer()
    print(
        io,
        example_page_head("Dornier Do728 Sensitivity Study") *
        """<h1>Dornier Do728 ground test: a sensitivity study</h1>
<p class="lead">How far PAIN's prediction for the cabin of DLR's Do728 test aircraft moves when the inputs that were not published change, and whether the measured cabin levels fall inside that spread.</p>
<div class="note"><strong>Not a validation, and not a prediction of this aircraft.</strong> The fuselage was excited by a loudspeaker array imitating an open rotor, not by a propeller. Published: the tone frequencies, the outside level at one point, the cabin's reverberation time, its width and the cabin levels <a href="#src1">[1]</a>. Not published: the outside field's shape, the structure, the lining, the cabin length. Those are assumed, and the study changes them one at a time. The measured levels are near the lining, PAIN's are the whole cabin's average. No verdict. Written $(esc(R.written)); every row fixed before any run.</div>
<div class="tiles">
<div class="tile"><div class="k">Tones whose measurement falls inside the study's spread</div><div class="v">$(inside) of $(n)</div></div>
<div class="tile"><div class="k">All five tones together, over the rows</div><div class="v">$(fmt(minimum(tot)))–$(fmt(maximum(tot))) dB</div></div>
<div class="tile"><div class="k">Measured near the lining, all five</div><div class="v">$(fmt(R.measured_totals_dB.fig7)) dB</div><div class="k">mean of 18 microphones</div></div>
<div class="tile"><div class="k">Outside, all five</div><div class="v">$(fmt(10log10(sum(10 .^ (collect(Float64, R.outside_dB) ./ 10))))) dB</div></div>
</div>

<h2>Inputs</h2>
<p>The baseline inputs and where each comes from. <strong>Printed</strong>: published for this test. <strong>Third-party</strong>: from a web page. <strong>Assumed</strong>: not published; chosen before the runs.</p>
""",
    )
    inputs_table(io, INPUT_ROWS)
    print(io, "<h3>How the study was set up</h3><ul class=\"how\">")
    for line in HOW_SET
        print(io, "<li>$(esc(line))</li>")
    end
    print(io, "</ul>\n<h2>Outputs</h2>")
    print(io, tones_chart(R, "Cabin level per tone: the study's spread against the measurement"))
    print(
        io,
        "<div class=\"note\"><strong>What the numbers show.</strong> The measured level near the lining falls inside the spread of the study rows at $(inside) of the $(n) tones. " *
        "The spread is wide (up to $(fmt(maximum(hi .- lo))) dB at one tone) because the outside field's shape, the structure and the lining are unknown; " *
        "the measurement is near the lining, where DLR found levels about 10 dB above those near the aisle, so a cabin average would lie below it. " *
        "This shows how much the unpublished inputs matter, not whether the tool is right.</div>",
    )
    print(
        io,
        "<h2>Study table</h2><p>Cabin space average per tone (dB re 20 µPa); each row changes one assumed input from the baseline.</p><div class=\"scroll\"><table><thead><tr><th>Row</th>" *
        join(["<th class=\"num\">$(fmt(f; d=0)) Hz</th>" for f in R.tones_Hz]) *
        "<th class=\"num\">All five</th></tr></thead><tbody>\n",
    )
    for r in rows
        print(io, "<tr><td>$(esc(r.label))</td>" * join(["<td class=\"num\">$(fmt(v))</td>" for v in r.cabin_avg_dB]) * "<td class=\"num\">$(fmt(r.total_dB))</td></tr>\n")
    end
    print(io, "<tr><td><strong>Measured, mean of 18 microphones near the lining (Fig. 7)</strong></td>" * join(["<td class=\"num\">$(fmt(v))</td>" for v in R.measured_fig7_mean_dB]) * "<td class=\"num\">$(fmt(R.measured_totals_dB.fig7))</td></tr>\n")
    print(io, "<tr><td>Measured, one microphone about 1 m from the lining (Table 1)</td>" * join(["<td class=\"num\">$(fmt(v))</td>" for v in R.measured_table1_dB]) * "<td class=\"num\">$(fmt(R.measured_totals_dB.table1))</td></tr>\n")
    print(io, "<tr><td>Outside, one microphone (Table 1)</td>" * join(["<td class=\"num\">$(fmt(v))</td>" for v in R.outside_dB]) * "<td class=\"num\"></td></tr>\n")
    print(io, "</tbody></table></div>\n")
    print(
        io,
        """<h2>Why this carries no verdict</h2>
<p>A verdict needs every input printed or measured and a measurement of what the tool computes. Here the outside field's shape, the structure, the lining and the cabin length are not published, and the cabin levels were measured near the lining rather than averaged over the cabin. What the study can show is the size of the spread the unknown inputs give, and whether the measurement lies within it.</p>
""",
    )
    sources_list(io, SOURCES)
    print(
        io,
        """<p>Rerun: <code>julia --project=../.. run_do728_study.jl</code> from this folder (writes <code>results.json</code> and this page).</p>
</main></body></html>
""",
    )
    write(out_path, String(take!(io)))
end
