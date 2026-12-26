# Writes index.html (inputs and outputs of the Merlin IVC flight run 10) from results.json.
# Called by run_merlin_example.jl; can also be run alone:  julia --project=../.. -e 'include("write_page.jl"); write_page("results.json", "index.html")'
include(joinpath(@__DIR__, "..", "example_page_common.jl"))

# Every input is NASA's (CR-172428 App. C and D) unless its kind says otherwise. Columns: part, input, value, kind, sources.
const INPUT_ROWS = [
    ("Aircraft", "Aircraft and flight", "Swearingen Merlin IVC twin turboprop, flight-test run 10", "Printed", [1]),
    ("Propeller", "Propeller speed, blades", "1568 rpm, 4 blades (blade passing frequency 104.5 Hz)", "Printed", [1]),
    (
        "Propeller",
        "Pressure on the fuselage",
        "NASA's printed field (App. D pp. 230–234), 16 stations × 19 lines, tones 1–5; computed by NASA's ANOPP",
        "Printed",
        [1],
    ),
    (
        "Propeller",
        "Second propeller",
        "turns the same way: the upsweep side is the field mirrored about the propeller line (App. A item 5); the two are power-summed",
        "Printed",
        [1],
    ),
    (
        "Propeller",
        "Hub position",
        "2.35 m from the axis, 75° from the bottom, 1.12 m into the cabin (card 36)",
        "Printed",
        [1],
    ),
    ("Flight", "Outside air", "1.1012 kg/m³, 334.08 m/s", "Printed", [1]),
    ("Cabin", "Fuselage", "radius 0.84 m, length 9.27 m; cabin length 7.89 m", "Printed", [1]),
    ("Cabin", "Floor angle", "50°", "Printed", [1]),
    ("Cabin", "Cabin air", "1.204 kg/m³, 343.0 m/s", "Printed", [1]),
    ("Structure", "Skin, stringers, frames, floor", "NASA's Merlin structure deck (table below)", "Printed", [1]),
    (
        "Structure",
        "Sidewall trim",
        "0.055 m PF-105 fibreglass + 1.95 kg/m² panel (loss factor 2.0); no end-cap trim",
        "Printed",
        [1],
    ),
    ("Structure", "Bare-wall damping", "η = 2/f per 1/3-octave band", "Printed", [1]),
    (
        "Modes",
        "Structural modes",
        "the lowest 400 of NASA's deck (NASA kept 20 per axial order and symmetry)",
        "Tool setting",
        Int[],
    ),
    (
        "Modes",
        "Cabin modes",
        "20 two-dimensional modes on the default grid, which at this floor angle is NASA's printed Merlin grid (NY = 11) and reproduces App. C p. 212",
        "Tool setting",
        [1],
    ),
    (
        "Modes",
        "Floor term sign",
        "+1, the sign of NASA's corrected program (CR-172428 App. A item 2), as the tool ships. Run 10's printed loss factors follow the older sign −1 more closely, from which this project infers that NASA ran this flight before the correction; the levels with −1 are shown below as information",
        "Tool setting",
        [1],
    ),
]

const SOURCES = [
    (
        "Pope: Propeller aircraft interior noise model utilization study and validation, NASA CR-172428, September 1984. NASA's own runs of PAIN, with their printed inputs and outputs: the Merlin's structure deck (App. C), run 10's deck, field and levels (App. D), and the predicted and measured flight levels (Table 23).",
        "https://ntrs.nasa.gov/citations/19870002143",
    ),
    (
        "Pope, Wilby, Wilby: Propeller aircraft interior noise model, NASA CR-3813, July 1984. PAIN's method.",
        "https://ntrs.nasa.gov/citations/19840021618",
    ),
]

"""Per tone: this code, NASA's PAIN and the measurement, on one dB axis."""
function tone_rows_chart(f, code, pain, meas, title)
    W, rowh, left, right, top = 640, 40, 120, 24, 40
    n = length(code)
    H = top + rowh * n + 52
    vals = vcat(code, pain, meas)
    lo = floor((minimum(vals) - 3) / 10) * 10
    hi = ceil((maximum(vals) + 3) / 10) * 10
    x(v) = left + (v - lo) / (hi - lo) * (W - left - right)
    io = IOBuffer()
    print(io, "<figure class=\"chart\"><figcaption>$(esc(title))</figcaption>")
    print(
        io,
        "<div class=\"legend\"><span><i class=\"sw sw-cab\"></i>this code</span><span><i class=\"sw sw-ext\"></i>NASA's PAIN (printed)</span><span><i class=\"sw sw-meas\"></i>measured in flight</span></div>",
    )
    print(io, "<svg viewBox=\"0 0 $W $H\" role=\"img\" aria-label=\"$(esc(title))\">")
    for t = lo:10:hi
        print(io, "<line class=\"grid\" x1=\"$(x(t))\" x2=\"$(x(t))\" y1=\"$(top - 8)\" y2=\"$(H - 44)\"/>")
        print(io, "<text class=\"tick\" x=\"$(x(t))\" y=\"$(H - 28)\" text-anchor=\"middle\">$(Int(t))</text>")
    end
    for k = 1:n
        y = top + rowh * (k - 0.5)
        print(
            io,
            "<text class=\"rowlabel\" x=\"$(left - 12)\" y=\"$(y + 4)\" text-anchor=\"end\">tone $k, $(fmt(f[k]; d=0)) Hz</text>",
        )
        print(
            io,
            "<rect class=\"meas\" x=\"$(x(meas[k]) - 2)\" y=\"$(y - 10)\" width=\"4\" height=\"20\"><title>measured: $(fmt(meas[k])) dB</title></rect>",
        )
        print(
            io,
            "<circle class=\"dot-ext\" cx=\"$(x(pain[k]))\" cy=\"$y\" r=\"5\"><title>NASA's PAIN: $(fmt(pain[k])) dB</title></circle>",
        )
        print(
            io,
            "<circle class=\"dot\" cx=\"$(x(code[k]))\" cy=\"$y\" r=\"5\"><title>this code: $(fmt(code[k])) dB</title></circle>",
        )
    end
    print(
        io,
        "<text class=\"tick\" x=\"$((left + W - right) / 2)\" y=\"$(H - 6)\" text-anchor=\"middle\">cabin space-average level, dB re 20 µPa</text>",
    )
    print(io, "</svg></figure>")
    return String(take!(io))
end

function write_page(results_path, out_path)
    R = JSON3.read(read(results_path, String))
    c, p = R.code, R.pain
    n = length(c.both)
    f = [R.bpf_Hz * k for k = 1:n]
    meas = collect(Float64, R.measured)
    d_pain = c.both .- p.both
    d_meas = c.both .- meas
    d_nasa_meas = p.both .- meas
    m1 = R.code_floor_sign_minus1
    d_m1 = m1.both .- p.both
    lst(v) = join([(x > 0 ? "+" : "") * fmt(x) for x in v], ", ")
    verdict = R.verdict == "met" ? "Met" : R.verdict == "not_met" ? "Not met" : "No verdict"
    every = all(abs(x) <= 3 for x in vcat(c.downsweep .- p.downsweep, c.upsweep .- p.upsweep, d_pain))
    counts = join(["$k $(R.within_counts[k])/5" for k in ("downsweep", "upsweep", "both sides")], ", ")
    ks = unique(Int(R.within_counts[k]) for k in ("downsweep", "upsweep", "both sides"))
    where =
        every ? "at every tone, on both sides and their sum" :
        length(ks) == 1 ? "at $(only(ks)) of 5 tones on each side and for both together" : "in $(counts) tones"

    io = IOBuffer()
    print(
        io,
        example_page_head("Merlin IVC Flight Run 10") * """<h1>Merlin IVC in flight: NASA's flight run 10</h1>
                                                <p class="lead">A twin turboprop in flight, both propellers, run through this tool from NASA's own printed inputs, and set beside NASA's printed prediction and the cabin levels NASA measured in flight.</p>
                                                <div class="note"><strong>A validation case, against NASA's PAIN.</strong> Unlike the ATR 72-500 and Dash 8 Q400 examples, every input here is printed by NASA <a href="#src1">[1]</a>: the structure, the trim, the cabin and the propeller's pressure on the fuselage, which NASA computed with its ANOPP program. So this checks the cabin half of the tool (from the pressure on the skin to the sound in the cabin), not the propeller half. The verdict is against NASA's printed prediction: $(esc(R.criterion)) (fixed $(esc(R.criterion_fixed)), before the held-out rows were run). The measured flight levels are information only: NASA's own confidence limits on them are too wide to carry a verdict. Written $(esc(R.written)).</div>
                                                <div class="tiles">
                                                <div class="tile"><div class="k">Against NASA's PAIN</div><div class="v">$(verdict)</div><div class="k">$(esc(counts)) within ±3 dB</div></div>
                                                <div class="tile"><div class="k">This code − PAIN, both propellers</div><div class="v">$(fmt(minimum(d_pain)))…$(fmt(maximum(d_pain))) dB</div></div>
                                                <div class="tile"><div class="k">This code − measured</div><div class="v">$(fmt(minimum(d_meas)))…$(fmt(maximum(d_meas))) dB</div></div>
                                                <div class="tile"><div class="k">Blade passing frequency</div><div class="v">$(fmt(R.bpf_Hz)) Hz</div></div>
                                                </div>

                                                <h2>Inputs</h2>
                                                <p>What each input is and where it comes from. <strong>Printed</strong>: printed by NASA for this flight. <strong>Fixed using its own data</strong>: a choice made by matching another part of NASA's printout for this aircraft, then checked on values not used to make it. <strong>Tool setting</strong>: a setting of this tool. The inputs are built by <code>r172428_flight10_inputs</code> in <code>src/cases_flight_run10.jl</code>; the data files are in <code>data/cr172428</code>.</p>
                                                """,
    )
    inputs_table(io, INPUT_ROWS)
    print(
        io,
        "<h3>NASA's structure deck for the Merlin IVC</h3><p>CR-172428 App. C pp. 204–205 (card numbers of PAIN's structure program). The shell's thickness and mass include the stiffeners smeared over the skin; D′ is a stiffener's bending stiffness over its spacing.</p><div class=\"scroll\"><table><thead><tr><th>Part</th><th>Quantity</th><th class=\"num\">Value</th><th>Unit</th><th class=\"num\">Card</th></tr></thead><tbody>\n",
    )
    for d in R.deck
        print(
            io,
            "<tr><td>$(esc(d.part))</td><td>$(esc(d.quantity))</td><td class=\"num\">$(esc(d.value))</td><td>$(esc(d.unit))</td><td class=\"num\">$(esc(d.card))</td></tr>\n",
        )
    end
    print(io, "</tbody></table></div>\n")

    print(io, "<h2>Outputs</h2><p>Cabin space-average level of each propeller tone, both propellers together.</p>")
    print(io, tone_rows_chart(f, c.both, p.both, meas, "Both propellers: this code, NASA's PAIN and the measurement"))
    print(
        io,
        "<h3>Against NASA's PAIN (the verdict)</h3><p>The downsweep side is NASA's run as printed (App. D p. 237); the upsweep side and the sum are from Table 23. A row is within if this code is within ±3 dB of PAIN.</p><div class=\"scroll\"><table><thead><tr><th>Tone</th><th class=\"num\">Hz</th><th class=\"num\">Code down</th><th class=\"num\">PAIN down</th><th class=\"num\">Code up</th><th class=\"num\">PAIN up</th><th class=\"num\">Code both</th><th class=\"num\">PAIN both</th><th class=\"num\">Code − PAIN, both</th></tr></thead><tbody>\n",
    )
    for k = 1:n
        print(
            io,
            "<tr><td>$k</td><td class=\"num\">$(fmt(f[k]))</td><td class=\"num\">$(fmt(c.downsweep[k]; d=2))</td><td class=\"num\">$(fmt(p.downsweep[k]; d=2))</td><td class=\"num\">$(fmt(c.upsweep[k]; d=2))</td><td class=\"num\">$(fmt(p.upsweep[k]))</td><td class=\"num\">$(fmt(c.both[k]; d=2))</td><td class=\"num\">$(fmt(p.both[k]))</td><td class=\"num\">$(fmt(d_pain[k]; d=2))</td></tr>\n",
        )
    end
    print(io, "</tbody></table></div>\n<p class=\"small\">$(esc(R.reason)).</p>\n")
    print(
        io,
        "<h3>Against the measured flight levels (information, no verdict)</h3><p>NASA's measured space average for run 10 (Table 23); for tones 1 and 2 the print gives a second measured estimate in brackets.</p><div class=\"scroll\"><table><thead><tr><th>Tone</th><th class=\"num\">Measured</th><th class=\"num\">Second estimate</th><th class=\"num\">Code both</th><th class=\"num\">Code − measured</th><th class=\"num\">PAIN − measured</th></tr></thead><tbody>\n",
    )
    for k = 1:n
        alt = R.measured_alt[k]
        print(
            io,
            "<tr><td>$k</td><td class=\"num\">$(fmt(meas[k]))</td><td class=\"num\">$(alt === nothing ? "–" : fmt(alt))</td><td class=\"num\">$(fmt(c.both[k]))</td><td class=\"num\">$(fmt(d_meas[k]; d=1))</td><td class=\"num\">$(fmt(p.both[k] - meas[k]))</td></tr>\n",
        )
    end
    print(io, "</tbody></table></div>\n")
    print(
        io,
        """<div class="note"><strong>What the numbers show.</strong> From NASA's printed inputs, with the tool as it ships, the tool reproduces NASA's printed prediction within 3 dB $(where). Both propellers, tones 1–5, this code − PAIN: $(lst(d_pain)) dB. Against the measurement, this code − measured: $(lst(d_meas)) dB, beside NASA's own prediction − measured: $(lst(d_nasa_meas)) dB. The measured levels are uncertain by several dB, so neither difference is evidence of accuracy. With the floor-term sign −1, the older sign this project infers NASA used for this flight (information; the verdict's form until 2026-12-23), this code − PAIN is $(lst(d_m1)) dB; nothing was adjusted to bring either form closer.</div>
<h2>Why this one carries a verdict</h2>
<p>Every input is printed for this flight, including the pressure on the fuselage, and NASA printed what PAIN predicted from them. So the tool can be checked against NASA's program on the same inputs, which is what the verdict is. Its limit: the propeller half (the blade and its tones outside) is NASA's printed field, not computed by this tool, so this case does not check that half on a turboprop.</p>
""",
    )
    sources_list(io, SOURCES)
    print(
        io,
        """<p>Rerun: <code>julia --project=../.. run_merlin_example.jl</code> from this folder (runs the case as it ships and writes <code>results.json</code> and this page). The case's record is <code>$(esc(R.case))</code> in <code>docs/validation/CASE_RECORDS.md</code>.</p>
</main></body></html>
""",
    )
    write(out_path, String(take!(io)))
end
