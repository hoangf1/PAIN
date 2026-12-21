# Writes index.html (inputs and outputs of the ATR 72-500 example) from results.json.
# Called by run_atr72_study.jl; can also be run alone:  julia --project=../.. -e 'include("write_page.jl"); write_page("results.json", "index.html")'
include(joinpath(@__DIR__, "..", "example_page_common.jl"))

# Where each input comes from (fixed with the case file, 2026-11-30). Columns: part, input, value, kind, source numbers.
const INPUT_ROWS = [
    ("Propeller", "Number of blades", "6", "Printed", [2]),
    ("Propeller", "Diameter", "3.93 m", "Printed", [2]),
    ("Propeller", "Blade chord, twist, thickness along the radius", "HP_1650 blade scaled to 3.93 m", "Assumed", [6]),
    (
        "Propeller",
        "Airfoil sections (lift and drag)",
        "none: PAIN's built-in polar, lift 2π·α (no camber) and drag 0.01 + 0.15·α², both held at their ±20° values (the defaults)",
        "Assumed",
        Int[],
    ),
    ("Propeller", "Propeller speed", "984 rpm (82 % NP in cruise; 100 % NP = 1200 rpm)", "Third-party", [8, 9]),
    ("Propeller", "Shaft power per engine", "2,132 hp (max cruise rating)", "Printed rating, assumed flown", [2]),
    ("Propeller", "Blade pitch", "set so the blade takes the shaft power", "Computed", Int[]),
    ("Flight", "True airspeed", "511 km/h (141.9 m/s)", "Printed", [1, 2]),
    ("Flight", "Altitude", "17,000 ft, standard atmosphere (the cruise altitude of [12]'s ATR 72 flights)", "Printed (another flight)", [10, 12]),
    ("Cabin", "Cabin radius", "1.285 m (half the 2.570 m width)", "Printed", [2]),
    ("Cabin", "Cabin length", "17.95 m", "Third-party", [3]),
    ("Cabin", "Hub to the side of the fuselage axis", "4.05 m (half of 8.10 m)", "Printed", [2]),
    (
        "Cabin",
        "Hub distance from the fuselage axis",
        "4.2325 m = 1.4325 + 0.835 + 1.965",
        "Printed + third-party",
        [2, 4],
    ),
    ("Cabin", "Hub angle from the bottom", "106.9° (hub 1.23 m above the axis)", "Computed", [2, 4]),
    ("Cabin", "Propeller plane behind the cabin front", "2.5 m", "Assumed", Int[]),
    ("Cabin", "Cabin air", "8,000 ft pressure, 20 °C", "Assumed", Int[]),
    ("Cabin", "Floor angle", "56.6° (PAIN's default, the NASA test article)", "Assumed", Int[]),
    (
        "Cabin",
        "Cabin damping",
        "loss factor per band from the reverberation time measured in a Do728 regional-airliner cabin (0.06 at 100 Hz)",
        "Assumed (another aircraft)",
        [11],
    ),
    (
        "Structure",
        "Skin, stringers, frames, floor",
        "small turboprop of NASA CR-172428 Table 13",
        "Assumed (another aircraft)",
        [5],
    ),
    ("Structure", "Sidewall trim", "0.09 m blanket + 2.7 kg/m² panel", "Assumed", [6]),
    ("Structure", "Damping", "PAIN defaults (0.05, C = 3)", "Assumed", [7]),
    ("Run", "Harmonics", "5, tones only", "Tool setting", Int[]),
    ("Run", "Grid", "40 stations × 19 lines", "Tool setting", Int[]),
]

# Numbered sources, as in the case file's 'sources'.
const SOURCES = [
    (
        "H.M. Lee, S. Garg, K.M. Lim, H.P. Lee, “Comparison of cabin noise of turboprop and turbofan aircrafts”, Applied Acoustics 214 (2023) 109651. Gives the cruise speed and the measured cabin levels (Tables 1, 2, 5).",
        "https://doi.org/10.1016/j.apacoust.2023.109651",
    ),
    (
        "ATR, ATR 72-500 fact sheet, pp. 20–21 (maker). Gives the propeller, the power ratings, the max cruise speed, the 8.10 m between propeller axes, the 0.835 m tip clearance, and the cabin width and height.",
        "https://www.atr-aircraft.com/wp-content/uploads/2020/07/72-500.pdf",
    ),
    (
        "RocketRoute, ATR 72-212 aircraft page (third party). Gives the main cabin length, 17.95 m.",
        "https://rocketroute.com/aircraft/atr-72-212",
    ),
    (
        "Brainscape flashcards (third party, low quality). Gives the fuselage outside width, 2.865 m.",
        "https://www.brainscape.com/flashcards/4648054/packs/6867476",
    ),
    (
        "NASA CR-172428, Table 13 (PDF pp. 109–110). The structure card of a small turboprop fuselage 2.29 m across: not the ATR.",
        "",
    ),
    (
        "PAIN's former window project aircraft_generic_twin_turboprop.json (removed 2026-12-10; in the git history). The HP_1650 blade and the sidewall trim: not the ATR's.",
        "",
    ),
    ("NASA CR-3813 (PAIN's theory manual). PAIN's default damping.", ""),
    (
        "ATR 72-600 Propellers type course, ATA 61 (training material, copy on Scribd). States 100 % NP = 1200 rpm, and 82 % NP for climb and cruise (100 % for takeoff and max continuous).",
        "https://www.scribd.com/document/810984971/Atr72-600-Propellers-Type-Course-Ata-61",
    ),
    (
        "ATR 72 power plant training notes (copy on PDFCoffee). The same 100 % NP = 1200 rpm and 82 % NP in cruise.",
        "https://pdfcoffee.com/atr72-power-plant-pdf-free.html",
    ),
    (
        "Microsoft Flight Simulator forum, “How do you determine the cruise altitude of ATR 72 based on weight?” (pilots' posts, anecdotal): typical cruise 14,000–16,000 ft, rarely above FL190; ceiling 25,000 ft.",
        "https://forums.flightsimulator.com/t/how-do-you-determine-the-cruise-altitude-of-atr-72-based-on-weight/593149",
    ),
    (
        "M. Misol (DLR), “Full-scale experiments on the reduction of propeller-induced aircraft interior noise with active trim panels”, preprint submitted to Applied Acoustics, 2019. Table 2: the reverberation time measured in the fully equipped cabin of a Dornier Do728 regional airliner (ground test aircraft, dummies in most seats), 125–500 Hz.",
        "https://elib.dlr.de/129910/1/misol2019_AA.pdf",
    ),
    (
        "B. Müller, A. Lindner, V. Norrefeldt, Y. Song, N. Mansfield, P. Vink, “Measurement of noise and indoor climate on board a turboprop airplane flight”, ICAS 2022. An in-service ATR 72 in cruise at 17,000 ft: B&K 2270 Class 1 spot measurements row by row (Fig. 17), a calibrated recording at seat 9D/F with a 1/12-octave cruise spectrum (Fig. 14).",
        "https://www.icas.org/icas_archive/ICAS2022/data/papers/ICAS2022_0115_paper.pdf",
    ),
]

const HOW_SET = [
    "Propeller speed: ATR training material [8, 9] gives 100 % NP = 1200 rpm and 82 % NP in climb and cruise, so cruise is 984 rpm (blade passing frequency 98.4 Hz). These are training copies, not the flight manual (the EASA type-certificate data sheet EASA.A.084 was read: it is the noise sheet and prints no rpm). 1200 rpm, the takeoff setting, is run as a check.",
    "Power: the fact sheet [2] prints a max cruise rating of 2,132 SHP and a max cruise speed of 510 km/h. The flights in [1] cruised at 511 km/h, so the max cruise rating is taken as the power flown; 1,800 and 1,500 hp are run as checks.",
    "Hub position: the fact sheet's front view [2] prints 8.10 m between the propeller axes and 0.835 m from the blade tip to the fuselage. With the 2.865 m outside width [4], this puts the hub 4.2325 m from the fuselage axis and 1.23 m above it.",
    "Blade and structure: the 568F blade and the ATR fuselage structure are not published. A blade of the same size and the structure of a smaller NASA turboprop stand in for them.",
    "Airfoil sections: no lift and drag tables are given to the blade-element solver (CCBlade). It uses PAIN's built-in polar: lift rises as 2π times the angle of attack with no camber, drag is 0.01 + 0.15 α², and both stop changing at 20° (the default values of four settings). Because the pitch is solved to absorb the stated power, the total torque is set by the power, but the polar still decides how the load spreads along the blade and how it splits between thrust and torque. How much this matters: on NACA Report 1377's 3.40 m propellers in flight, changing only the airfoil family moved a compared level by a median 0.5 dB, the largest move being 11.5 dB at one level (METHODOLOGY §2.3, ISSUE-048). For this example, a check on 2026-12-21 gave the blade XFOIL tables (Report 1377's NACA 16 sections, with and without the Viterna post-stall extension): the cabin tones moved by at most 0.1 dB and the dB(A) total not at all, since the sections run below 4° angle of attack, far from stall. Thickness noise uses the stand-in blade's thickness. NASA's own PAIN took no polars: it read the propeller's pressure on the fuselage from a separate program (ANOPP), which NASA gave the blade's chord, angle and airfoil coordinates along the radius (CR-3813 App. E); this recreation replaces ANOPP with CCBlade and F1A, which need lift and drag tables.",
    "Altitude: not printed for [1]'s flights. Pilots' posts [10] give 14,000–16,000 ft as typical and rarely above FL190; 17,000 ft was chosen, and [12]'s ATR 72 flights, found later, cruised at 17,000 ft. 25,000 ft (the ceiling) is run as a check.",
    "The place of the propeller plane in the cabin is not printed; it is run at three values.",
    "Cabin damping: with only a lining, PAIN damps the cabin by the lining's absorption alone, about 0.015-0.019 near the first tone, which made the first tone resonate (diagnostics of 2026-12-21). A furnished cabin is also damped by its seats, galleys and passengers. No reverberation time is published for this aircraft's cabin, so the one measured in a Dornier Do728 regional-airliner cabin [11] is used, per band, through PAIN's cabin loss-factor input (cards 16-18). It was chosen after those diagnostics were seen; it is not fitted to this aircraft's measurement. PAIN takes cabin modes below 100 Hz at the 100 Hz value (0.060 here).",
    "Flight condition (mission profile): PAIN computes one steady flight condition at a time. The paper [1] labels its recordings taxiing, takeoff, cruising or landing, but gives no altitude, propeller speed or power for any of them, and one cruise speed only. So only cruise is run here. Takeoff and landing have no flight condition to run, and taxiing on the ground is outside PAIN's in-flight model. The measured cruise segments range from 72.8 to 81.0 dB(A), so the conditions inside 'cruising' probably varied as well.",
]

"""
Tone comparison: one row per harmonic. Grey bar = measured cabin range (lower bound read from the paper's Fig. 1,
upper bound from the measured overall dB(C)); orange dot = level outside the fuselage at the propeller plane (one
propeller); blue dot = predicted cabin average (both propellers).
"""
function tone_chart(tones, title)
    W, rowh, left, right, top = 640, 60, 120, 24, 58
    H = top + rowh * length(tones) + 52
    vals = vcat([[t.exterior_dB, t.cabin_dB, t.meas_high, something(t.meas_low, t.meas_high)] for t in tones]...)
    lo = floor((minimum(vals) - 5) / 10) * 10
    hi = ceil((maximum(vals) + 3) / 10) * 10
    x(v) = left + (v - lo) / (hi - lo) * (W - left - right)
    io = IOBuffer()
    print(io, "<figure class=\"chart\"><figcaption>$(esc(title))</figcaption>")
    print(
        io,
        "<div class=\"legend\"><span><i class=\"sw sw-ext\"></i>Outside the fuselage, propeller plane (one propeller)</span>",
        "<span><i class=\"sw sw-cab\"></i>Predicted cabin average (both propellers)</span>",
        "<span><i class=\"sw sw-meas\"></i>Measured cabin, possible range</span></div>",
    )
    print(io, "<svg viewBox=\"0 0 $W $H\" role=\"img\" aria-label=\"$(esc(title))\">")
    for t = lo:10:hi
        print(io, "<line class=\"grid\" x1=\"$(x(t))\" x2=\"$(x(t))\" y1=\"$(top - 12)\" y2=\"$(H - 44)\"/>")
        print(io, "<text class=\"tick\" x=\"$(x(t))\" y=\"$(H - 28)\" text-anchor=\"middle\">$(Int(t))</text>")
    end
    for (i, t) in enumerate(tones)
        y = top + rowh * (i - 0.5)
        print(
            io,
            "<text class=\"rowlabel\" x=\"$(left - 12)\" y=\"$(y + 4)\" text-anchor=\"end\">Tone $(t.H), $(round(Int, t.f_Hz)) Hz</text>",
        )
        mlo = t.meas_low === nothing ? t.meas_high - 0.01 : t.meas_low
        if t.meas_low === nothing
            print(
                io,
                "<g class=\"pt\"><line class=\"cap\" x1=\"$(x(t.meas_high))\" x2=\"$(x(t.meas_high))\" y1=\"$(y - 9)\" y2=\"$(y + 9)\"/>",
                "<title>Tone $(t.H) measured: at most $(fmt(t.meas_high)) dB (the measured total); no lower bound readable</title></g>",
            )
            print(
                io,
                "<text class=\"val\" x=\"$(x(t.meas_high))\" y=\"$(y - 13)\" text-anchor=\"middle\">≤ $(fmt(t.meas_high))</text>",
            )
        else
            print(
                io,
                "<g class=\"pt\"><rect class=\"meas\" x=\"$(x(mlo))\" y=\"$(y - 7)\" width=\"$(x(t.meas_high) - x(mlo))\" height=\"14\" rx=\"3\"/>",
                "<title>Tone $(t.H) measured: between about $(fmt(mlo)) and $(fmt(t.meas_high)) dB</title></g>",
            )
            print(
                io,
                "<text class=\"val\" x=\"$((x(mlo) + x(t.meas_high)) / 2)\" y=\"$(y - 13)\" text-anchor=\"middle\">$(fmt(mlo))–$(fmt(t.meas_high))</text>",
            )
        end
        for (cls, v, what) in
            (("dot-ext", t.exterior_dB, "outside the fuselage"), ("dot", t.cabin_dB, "predicted cabin average"))
            print(
                io,
                "<g class=\"pt\"><circle class=\"hit\" cx=\"$(x(v))\" cy=\"$y\" r=\"12\"/><circle class=\"$cls\" cx=\"$(x(v))\" cy=\"$y\" r=\"5\"/>",
                "<title>Tone $(t.H), $what: $(fmt(v)) dB</title></g>",
            )
            print(io, "<text class=\"val\" x=\"$(x(v))\" y=\"$(y + 22)\" text-anchor=\"middle\">$(fmt(v))</text>")
        end
    end
    print(
        io,
        "<text class=\"tick\" x=\"$((left + W - right) / 2)\" y=\"$(H - 6)\" text-anchor=\"middle\">dB re 20 µPa (unweighted)</text>",
    )
    print(io, "</svg></figure>")
    return String(take!(io))
end

"""Lining transmission against frequency (log axis), two panel masses; dashed lines at the propeller tones."""
function trim_chart(T, bpf, title)
    W, H, left, right, top, bot = 640, 300, 56, 24, 40, 50
    fs = Float64.(T.f_Hz)
    series = (
        ("2.7 kg/m² panel (the example)", Float64.(T.panel_2p7_dB), "line1"),
        ("8.1 kg/m² panel (what-if)", Float64.(T.panel_8p1_dB), "line2"),
    )
    ys = vcat(series[1][2], series[2][2])
    lo, hi = floor(minimum(ys) / 10) * 10, ceil(maximum(ys) / 10) * 10
    x(f) = left + (log10(f) - log10(fs[1])) / (log10(fs[end]) - log10(fs[1])) * (W - left - right)
    y(v) = top + (hi - v) / (hi - lo) * (H - top - bot)
    io = IOBuffer()
    print(io, "<figure class=\"chart\"><figcaption>$(esc(title))</figcaption>")
    print(
        io,
        "<div class=\"legend\"><span><i class=\"sw sw-cab\"></i>$(esc(series[1][1]))</span><span><i class=\"sw sw-ext\"></i>$(esc(series[2][1]))</span></div>",
    )
    print(io, "<svg viewBox=\"0 0 $W $H\" role=\"img\" aria-label=\"$(esc(title))\">")
    for v = lo:10:hi
        print(io, "<line class=\"grid\" x1=\"$left\" x2=\"$(W - right)\" y1=\"$(y(v))\" y2=\"$(y(v))\"/>")
        print(
            io,
            "<text class=\"tick\" x=\"$(left - 6)\" y=\"$(y(v) + 4)\" text-anchor=\"end\">$(v > 0 ? "+" : "")$(Int(v))</text>",
        )
    end
    print(io, "<line class=\"zero\" x1=\"$left\" x2=\"$(W - right)\" y1=\"$(y(0))\" y2=\"$(y(0))\"/>")
    for f in (50, 100, 200, 400)
        print(io, "<text class=\"tick\" x=\"$(x(f))\" y=\"$(H - bot + 18)\" text-anchor=\"middle\">$f</text>")
    end
    for k = 1:3
        f = k * bpf
        print(io, "<line class=\"avg\" x1=\"$(x(f))\" x2=\"$(x(f))\" y1=\"$top\" y2=\"$(H - bot)\"/>")
        print(io, "<text class=\"bandlabel\" x=\"$(x(f) + 4)\" y=\"$(top + 12)\">tone $k</text>")
    end
    for (name, v, cls) in series
        pts = join(("$(x(f)),$(y(d))" for (f, d) in zip(fs, v)), " ")
        print(io, "<polyline class=\"$cls\" points=\"$pts\"/>")
        for (f, d) in zip(fs, v)
            print(
                io,
                "<g class=\"pt\"><circle class=\"hit\" cx=\"$(x(f))\" cy=\"$(y(d))\" r=\"10\"/><circle class=\"$(cls)pt\" cx=\"$(x(f))\" cy=\"$(y(d))\" r=\"4\"/><title>$(esc(name)), $(fmt(f)) Hz: $(d > 0 ? "+" : "")$(fmt(d)) dB</title></g>",
            )
        end
    end
    print(
        io,
        "<text class=\"tick\" x=\"$((left + W - right) / 2)\" y=\"$(H - 8)\" text-anchor=\"middle\">Frequency (Hz)</text>",
    )
    print(
        io,
        "<text class=\"tick\" x=\"14\" y=\"$((top + H - bot) / 2)\" text-anchor=\"middle\" transform=\"rotate(-90 14 $((top + H - bot) / 2))\">dB through the lining (+ = amplifies)</text>",
    )
    print(io, "</svg></figure>")
    return String(take!(io))
end

"""The 'why so high' section, from diagnostic_gap.json (empty string when the file is absent)."""
function gap_section(diag_path, base)
    isfile(diag_path) || return ""
    D = JSON3.read(read(diag_path, String))
    b = D.rows[1]
    tones = [
        (;
            H = k,
            f_Hz = k * base.bpf_Hz,
            exterior_dB = b.ext_pp[k],
            cabin_dB = b.cabin[k],   # the diagnostic's own run: one propeller, the code of its date
            meas_low = (k <= length(D.measured_tone_low) ? D.measured_tone_low[k] : nothing),
            meas_high = D.measured_tone_high[k],
        ) for k = 1:length(b.ext_pp)
    ]
    ref = D.c695a_reference
    io = IOBuffer()
    print(io, "<h2>Why the prediction is so high</h2>")
    print(
        io,
        "<p>A diagnostic run ($(esc(D.written)); nothing in the example was changed) splits the prediction into the noise outside the fuselage and the loss through the wall into the cabin. It was made with the code of that date, before the insulation tables were read band by band, so its levels are those of one propeller with that code and do not match the rows above (the baseline's first tone is now $(fmt(base.both_engines_harmonic_SPL_dB[1])) dB, both propellers). A later sweep of the lining (2026-12-20) found that no realistic lining brings the prediction near the measurement: the lining is not the main cause.</p>",
    )
    print(io, tone_chart(tones, "Tone levels of the diagnostic run (one propeller): outside, predicted inside, measured inside"))
    print(
        io,
        "<p>The measured range comes from the paper <a href=\"#src1\">[1]</a>. Its cabin spectrum (Fig. 1, cruise segment 17) shows the strongest tones at about 98 and 197 Hz, the propeller's first two tones at 984 rpm; their peaks reach the top of the plot, 70 dB(C), so each is at least about 70 dB (the plot's bandwidth is not given, so this is a reading, not a measurement). No tone can be louder than the measured total of that segment, 89.4 dB(C), which sets the upper end. For tone 3 only that upper end is known.</p>",
    )
    print(
        io,
        "<div class=\"scroll\"><table><thead><tr><th>Run (one propeller)</th><th class=\"num\">Outside, tone 1/2/3 (dB)</th><th class=\"num\">Cabin, tone 1/2/3 (dB)</th><th class=\"num\">Wall loss, tone 1/2/3 (dB)</th></tr></thead><tbody>\n",
    )
    j3(v) = join((fmt(x) for x in v), " / ")
    for r in D.rows
        print(
            io,
            "<tr><td>$(esc(r.label))</td><td class=\"num\">$(j3(r.ext_pp))</td><td class=\"num\">$(j3(r.cabin))</td><td class=\"num\">$(j3(r.loss))</td></tr>\n",
        )
    end
    print(
        io,
        "<tr><td>Commander 695A, bare cabin, measured (NASA CR-178004, condition 1 port; smaller propeller)</td><td class=\"num\">$(fmt(ref.exterior_H1)) / – / –</td><td class=\"num\">$(fmt(ref.cabin_H1)) / – / –</td><td class=\"num\">$(fmt(ref.loss_H1)) / – / –</td></tr>\n",
    )
    print(io, "</tbody></table></div>\n")
    print(io, trim_chart(D.trim_tau, base.bpf_Hz, "The assumed lining resonates at the first tone"))
    print(io, "<p class=\"small\">$(esc(D.trim_tau.stack)).</p>")
    print(io, "<ul class=\"how\">")
    for line in D.findings
        print(io, "<li>$(esc(line))</li>")
    end
    print(io, "</ul>")
    return String(take!(io))
end

function write_page(results_path, out_path)
    R = JSON3.read(read(results_path, String))
    rows = R.rows
    base = rows[1]
    m = R.measured
    seg = m.cruise_segments_dBA
    bandA = (min(seg.flight1[1], seg.flight2[1]), max(seg.flight1[2], seg.flight2[2]))
    segC = m.cruise_segments_dBC
    bandC = (min(segC.flight1[1], segC.flight2[1]), max(segC.flight1[2], segC.flight2[2]))
    avgA = [a.dBA for a in m.cruise_avg]
    avgC = [a.dBC for a in m.cruise_avg]
    lowest = minimum(r.tones_dBA for r in rows)
    highest = maximum(r.tones_dBA for r in rows)

    io = IOBuffer()
    print(
        io,
        example_page_head("ATR 72-500 Example") * """<h1>ATR 72-500 cruise: example case</h1>
<p class="lead">What PAIN predicts for the propeller tones in the cabin of an ATR 72-500 in cruise, with the inputs it was given and how much the answer moves when the unknown inputs change.</p>
<div class="note"><strong>Not a validation.</strong> The blade shape and airfoils, the fuselage structure and the power flown are not published, so they are assumed. Two measurements of an ATR 72 in cruise are set beside it. One <a href="#src12">[12]</a> resolves the propeller's first tone with a Class 1 meter and a calibrated recording; the other <a href="#src1">[1]</a> gives only overall levels from a phone app, every source together, and is context only. Both are at one seat, while PAIN gives the cabin average. No verdict is given. Written $(esc(R.written)); inputs fixed before the runs, except the cabin damping (2026-12-21), chosen after diagnostic runs had been compared with the measurements.</div>
<div class="tiles">
<div class="tile"><div class="k">Predicted tones, baseline</div><div class="v">$(fmt(base.tones_dBA)) dB(A)</div></div>
<div class="tile"><div class="k">Spread over the study</div><div class="v">$(fmt(lowest))–$(fmt(highest)) dB(A)</div></div>
<div class="tile"><div class="k">First tone: predicted (cabin average) / measured (seat 9D/F)</div><div class="v">$(fmt(base.both_engines_harmonic_SPL_dB[1])) / $(fmt(m.muller.tone1_dB)) dB</div></div>
<div class="tile"><div class="k">Blade passing frequency</div><div class="v">$(fmt(base.bpf_Hz)) Hz</div></div>
</div>

<h2>Inputs</h2>
<p>The baseline inputs, what kind of value each one is, and where it comes from (the numbers point to the source list at the end). <strong>Printed</strong>: printed for the ATR 72-500 by the maker or the paper. <strong>Third-party</strong>: from a web page, not checked against an ATR or EASA document. <strong>Assumed</strong>: no source found for this aircraft; chosen before the runs (the cabin damping after them, see its line below). The full file is <code>atr72_500_cruise.json</code> in this folder.</p>
""",
    )
    inputs_table(io, INPUT_ROWS)
    print(io, "<h3>How the uncertain inputs were set</h3><ul class=\"how\">")
    for line in HOW_SET
        print(io, "<li>$(esc(line))</li>")
    end
    print(io, "</ul>\n")

    print(
        io,
        "<h2>Outputs</h2><p>Propeller tones of both engines, averaged over the cabin. Each row changes one assumed input from the baseline. In the dB(A) chart the grey band is the Class 1 measurement row by row along the cabin <a href=\"#src12\">[12]</a> and the dashed line its seat 9D/F level; in the dB(C) chart, the phone-app cruise segments and averages <a href=\"#src1\">[1]</a>. Both measurements include every noise source.</p>",
    )
    gapA = lowest - maximum(avgA)
    print(
        io,
        "<div class=\"note\"><strong>What the numbers show.</strong> The better of the two measurements <a href=\"#src12\">[12]</a> (a Class 1 meter and a calibrated recording, 17,000 ft, a 6-blade propeller near 1000 rpm) resolves the propeller's first tone: about $(fmt(m.muller.tone1_dB)) dB at $(fmt(m.muller.tone1_Hz; d=0)) Hz at seat 9D/F, standing about 25 dB above the broadband noise around it, so other sources hardly affect it. The prediction for that tone is $(fmt(base.both_engines_harmonic_SPL_dB[1])) dB, about $(round(Int, base.both_engines_harmonic_SPL_dB[1] - m.muller.tone1_dB)) dB above it. One seat is not the cabin average (standing waves can put a seat several dB above or below it) and the level is read from a plot (about ±3 dB), but neither covers that gap; nor does the power flown, which is not published. The propeller tones alone ($(fmt(base.tones_dBA)) dB(A)) are also above that cabin's whole level, 76.5–82.6 dB(A) row by row. The other measurement <a href=\"#src1\">[1]</a> gives overall levels only, from a phone app whose accuracy near 100 Hz is not known, so it cannot separate the propeller from other sources and is context only. " *
        "Diagnostics looked for the cause: no realistic lining closes the gap (2026-12-20); the blade is not the cause; the cabin was too lightly damped, and is now damped as a furnished regional-airliner cabin measured by DLR (see Cabin damping in the inputs; before that change the first tone was 116.1 dB). What remains is more than vibration absorbers and propeller synchrophasing are reported to remove; its cause is open. This is not a verdict: the blade, the structure and the power flown are assumed.</div>",
    )
    print(
        io,
        dot_chart(
            rows,
            "tones_dBA",
            "dB(A)",
            Tuple(m.muller.rows_dBA),
            [m.muller.cruise_LAeq_row9],
            "Predicted propeller tones, dB(A)";
            band_note = "Measured in cruise with a Class 1 meter, row by row [12]",
            band_label = "measured, Class 1, all sources",
            band_where = "all noise sources, row by row along the aisle",
        ),
    )
    print(
        io,
        dot_chart(
            rows,
            "tones_dBC",
            "dB(C)",
            bandC,
            avgC,
            "Predicted propeller tones, dB(C)";
            band_note = "Measured cruise segments, phone app, both flights [1]",
            band_label = "measured, phone app, all sources",
        ),
    )

    print(io, gap_section(joinpath(dirname(results_path), "diagnostic_gap.json"), base))
    print(
        io,
        "<h2>Study table</h2><div class=\"scroll\"><table><thead><tr><th>Case</th><th class=\"num\">rpm</th><th class=\"num\">Power (hp)</th><th class=\"num\">Altitude (ft)</th><th class=\"num\">Plane (m)</th><th class=\"num\">Hub (m)</th><th class=\"num\">Pitch (deg)</th><th class=\"num\">Thrust (kN)</th><th class=\"num\">Tip Mach</th><th class=\"num\">Tones dB</th><th class=\"num\">dB(A)</th><th class=\"num\">dB(C)</th></tr></thead><tbody>\n",
    )
    for r in rows
        i, p = r.inputs, r.propeller
        print(
            io,
            "<tr><td>$(esc(r.label))</td><td class=\"num\">$(Int(i.rpm))</td><td class=\"num\">$(Int(i.shaft_power_hp))</td><td class=\"num\">$(Int(i.altitude_ft))</td><td class=\"num\">$(fmt(i.z_p_m))</td><td class=\"num\">$(fmt(i.r_p_m; d=2))</td><td class=\"num\">$(fmt(p.pitch_offset_deg; d=2))</td><td class=\"num\">$(fmt(p.thrust_N_per_engine / 1000; d=2))</td><td class=\"num\">$(fmt(p.helical_tip_mach; d=3))</td><td class=\"num\">$(fmt(r.tones_dB))</td><td class=\"num\">$(fmt(r.tones_dBA))</td><td class=\"num\">$(fmt(r.tones_dBC))</td></tr>\n",
        )
    end
    print(io, "</tbody></table></div>\n")

    print(
        io,
        "<h2>Baseline tones by harmonic</h2><p>Cabin-average level of each tone (dB re 20 µPa).</p><div class=\"scroll\"><table><thead><tr><th>Harmonic</th><th class=\"num\">Frequency (Hz)</th><th class=\"num\">Port engine</th><th class=\"num\">Starboard engine</th><th class=\"num\">Both</th></tr></thead><tbody>\n",
    )
    for H in eachindex(base.both_engines_harmonic_SPL_dB)
        print(
            io,
            "<tr><td>$H</td><td class=\"num\">$(fmt(H * base.bpf_Hz))</td><td class=\"num\">$(fmt(base.engines[1].harmonic_SPL_dB[H]))</td><td class=\"num\">$(fmt(base.engines[2].harmonic_SPL_dB[H]))</td><td class=\"num\">$(fmt(base.both_engines_harmonic_SPL_dB[H]))</td></tr>\n",
        )
    end
    print(io, "</tbody></table></div>\n")

    print(
        io,
        "<h2>Measured on the aircraft</h2><h3>Class 1, with the propeller tone resolved</h3><p>From <a href=\"#src12\">[12]</a>: an in-service ATR 72 in cruise at 17,000 ft. A B&amp;K 2270 Class 1 meter in the aisle, row by row (flight 1, Fig. 17), and a calibrated recording at seat 9D/F (flight 2): cruise LAeq $(fmt(m.muller.cruise_LAeq_row9)) dB(A); the propeller tone at $(fmt(m.muller.tone1_Hz; d=0)) Hz in the 1/12-octave cruise spectrum (Fig. 14) about $(fmt(m.muller.tone1_dB)) dB, read from the plot (about ±3 dB). The power and the exact propeller speed are not given; the authors attribute the 100 Hz tone to about 1000 rpm.</p><div class=\"scroll\"><table><thead><tr><th>Quantity</th><th class=\"num\">Measured</th><th class=\"num\">Predicted, baseline</th></tr></thead><tbody><tr><td>First propeller tone (dB)</td><td class=\"num\">$(fmt(m.muller.tone1_dB)) (seat 9D/F)</td><td class=\"num\">$(fmt(base.both_engines_harmonic_SPL_dB[1])) (cabin average)</td></tr><tr><td>Cabin level, dB(A)</td><td class=\"num\">$(fmt(m.muller.rows_dBA[1]))–$(fmt(m.muller.rows_dBA[2])) (rows, all sources)</td><td class=\"num\">$(fmt(base.tones_dBA)) (propeller tones only)</td></tr></tbody></table></div><h3>Phone app, overall levels only (context)</h3><p>From <a href=\"#src1\">[1]</a>, Tables 1, 2 and 5: a phone app calibrated against a type 1 meter, at the aisle seat of the front section. The row, altitude, power and propeller speed are not given.</p><div class=\"scroll\"><table><thead><tr><th>Flight</th><th class=\"num\">Cruise dB(A)</th><th class=\"num\">Cruise dB(C)</th><th class=\"num\">Takeoff dB(A)</th><th class=\"num\">Takeoff dB(C)</th></tr></thead><tbody>\n",
    )
    for k = 1:2
        print(
            io,
            "<tr><td>$k</td><td class=\"num\">$(fmt(m.cruise_avg[k].dBA))</td><td class=\"num\">$(fmt(m.cruise_avg[k].dBC))</td><td class=\"num\">$(fmt(m.takeoff[k].dBA))</td><td class=\"num\">$(fmt(m.takeoff[k].dBC))</td></tr>\n",
        )
    end
    print(io, "</tbody></table></div>\n")

    print(
        io,
        """<h2>Why this is not a validation</h2>
<p>A verdict needs every input printed or measured. Here the blade shape, its airfoils, the structure and the power actually flown are missing (the propeller speed comes from training copies and agrees with [12]'s tone; the altitude agrees with [12]), and the one tone-resolved measurement is at one seat, read from a plot. The study shows how far the prediction moves when one unknown input changes at a time: $(fmt(highest - lowest)) dB(A) from the lowest row to the highest, before counting the blade, the polar and the structure, which have no alternative to try. So these measurements cannot give a verdict; the Class 1 tone shows the first tone is predicted far too high with these inputs.</p>
<h2 id="sources">Sources</h2><ol class="sources">""",
    )
    for (k, (txt, url)) in enumerate(SOURCES)
        link = isempty(url) ? "" : " <a href=\"$(esc(url))\">$(esc(url))</a>"
        print(io, "<li id=\"src$k\">$(esc(txt))$link</li>")
    end
    print(
        io,
        """</ol>
<p>Rerun: <code>julia --project=../.. run_atr72_study.jl</code> from this folder (writes <code>results.json</code> and this page).</p>
</main></body></html>
""",
    )
    write(out_path, String(take!(io)))
end
