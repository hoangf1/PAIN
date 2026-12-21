# Writes index.html (inputs and outputs of the ATR 72-500 example) from results.json.
# Called by run_atr72_study.jl; can also be run alone:  julia --project=../.. -e 'include("write_page.jl"); write_page("results.json", "index.html")'
using JSON3, Printf

esc(s) = replace(string(s), "&" => "&amp;", "<" => "&lt;", ">" => "&gt;", "\"" => "&quot;")
fmt(x::Real; d = 1) = @sprintf("%.*f", d, x)

# Where each input comes from (fixed with the case file, 2026-11-30). Columns: part, input, value, kind, source numbers.
const INPUT_ROWS = [
    ("Propeller", "Number of blades", "6", "Printed", [2]),
    ("Propeller", "Diameter", "3.93 m", "Printed", [2]),
    ("Propeller", "Blade chord, twist, thickness along the radius", "HP_1650 blade scaled to 3.93 m", "Assumed", [6]),
    (
        "Propeller",
        "Airfoil sections (lift and drag)",
        "none: PAIN's built-in polar, lift 2π·α (no camber, capped at ±20°), drag 0.01 + 0.15·α²",
        "Assumed",
        Int[],
    ),
    ("Propeller", "Propeller speed", "984 rpm (82 % NP in cruise; 100 % NP = 1200 rpm)", "Third-party", [8, 9]),
    ("Propeller", "Shaft power per engine", "2,132 hp (max cruise rating)", "Printed rating, assumed flown", [2]),
    ("Propeller", "Blade pitch", "set so the blade takes the shaft power", "Computed", Int[]),
    ("Flight", "True airspeed", "511 km/h (141.9 m/s)", "Printed", [1, 2]),
    ("Flight", "Altitude", "17,000 ft, standard atmosphere", "Assumed", [10]),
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
]

const HOW_SET = [
    "Propeller speed: ATR training material [8, 9] gives 100 % NP = 1200 rpm and 82 % NP in climb and cruise, so cruise is 984 rpm (blade passing frequency 98.4 Hz). These are training copies, not the flight manual (the EASA type-certificate data sheet EASA.A.084 was read: it is the noise sheet and prints no rpm). 1200 rpm, the takeoff setting, is run as a check.",
    "Power: the fact sheet [2] prints a max cruise rating of 2,132 SHP and a max cruise speed of 510 km/h. The flights in [1] cruised at 511 km/h, so the max cruise rating is taken as the power flown; 1,800 and 1,500 hp are run as checks.",
    "Hub position: the fact sheet's front view [2] prints 8.10 m between the propeller axes and 0.835 m from the blade tip to the fuselage. With the 2.865 m outside width [4], this puts the hub 4.2325 m from the fuselage axis and 1.23 m above it.",
    "Blade and structure: the 568F blade and the ATR fuselage structure are not published. A blade of the same size and the structure of a smaller NASA turboprop stand in for them.",
    "Airfoil sections: no lift and drag tables are given to the blade-element solver (CCBlade). It uses PAIN's built-in polar: lift rises as 2π times the angle of attack with no camber and stops rising at 20°, and drag is 0.01 + 0.15 α². Because the pitch is solved to absorb the stated power, the total torque is set by the power, but the polar still decides how the load spreads along the blade and how it splits between thrust and torque. This matters: on NACA Report 1377's 3.40 m propellers in flight, changing only the airfoil family moved a tone level by up to 11.5 dB (METHODOLOGY §2.3, ISSUE-048). Thickness noise uses the stand-in blade's thickness. NASA's own PAIN took no polars: it read the propeller's pressure on the fuselage from a separate program (ANOPP), which NASA gave the blade's chord, angle and airfoil coordinates along the radius (CR-3813 App. E); this recreation replaces ANOPP with CCBlade and F1A, which need lift and drag tables.",
    "Altitude: not printed for the measured flights. Pilots' posts [10] give 14,000–16,000 ft as typical and rarely above FL190; 17,000 ft is used and 25,000 ft (the ceiling) is run as a check.",
    "The place of the propeller plane in the cabin is not printed; it is run at three values.",
    "Flight condition (mission profile): PAIN computes one steady flight condition at a time. The paper [1] labels its recordings taxiing, takeoff, cruising or landing, but gives no altitude, propeller speed or power for any of them, and one cruise speed only. So only cruise is run here. Takeoff and landing have no flight condition to run, and taxiing on the ground is outside PAIN's in-flight model. The measured cruise segments range from 72.8 to 81.0 dB(A), so the conditions inside 'cruising' probably varied as well.",
]

cite(ns) = isempty(ns) ? "<span class=\"muted\">none</span>" : join(("<a href=\"#src$n\">[$n]</a>" for n in ns), " ")

function chip(src)
    cls = startswith(src, "Assumed") ? "chip-assumed" : src == "Printed" ? "chip-printed" : "chip-other"
    return "<span class=\"chip $cls\">$(esc(src))</span>"
end

"""Horizontal dot chart: one dot per study row, a grey band for the measured cruise segment range."""
function dot_chart(rows, key, unit, band, avgs, title)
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
        "<rect class=\"band\" x=\"$(x(band[1]))\" y=\"$(top - 8)\" width=\"$(x(band[2]) - x(band[1]))\" height=\"$(rowh * length(rows) + 8)\"><title>Measured cruise segments, both flights: $(fmt(band[1]))–$(fmt(band[2])) $unit (all noise sources, one seat)</title></rect>",
    )
    print(
        io,
        "<text class=\"bandlabel\" x=\"$((x(band[1]) + x(band[2])) / 2)\" y=\"$(top - 14)\" text-anchor=\"middle\">measured in cruise (all sources)</text>",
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
        """<!doctype html>
<html lang="en"><head><meta charset="utf-8"><meta name="viewport" content="width=device-width, initial-scale=1">
<title>ATR 72-500 Example</title>
<style>
:root{color-scheme:light;--bg:#fcfcfb;--card:#ffffff;--ink:#0b0b0b;--ink2:#52514e;--muted:#8a8984;--line:#e4e3df;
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
</style></head><body><main>
<h1>ATR 72-500 cruise: example case</h1>
<p class="lead">What PAIN predicts for the propeller tones in the cabin of an ATR 72-500 in cruise, with the inputs it was given and how much the answer moves when the unknown inputs change.</p>
<div class="note"><strong>Not a validation.</strong> The blade shape and airfoils, the fuselage structure, the altitude, the power flown and the seat are not published, so they are assumed. The measured cabin levels <a href="#src1">[1]</a> are shown for context only: they cover every noise source at one seat, while PAIN gives the propeller tones averaged over the cabin. No verdict is given. Written $(esc(R.written)); inputs fixed before the runs.</div>
<div class="tiles">
<div class="tile"><div class="k">Predicted tones, baseline</div><div class="v">$(fmt(base.tones_dBA)) dB(A)</div></div>
<div class="tile"><div class="k">Spread over the study</div><div class="v">$(fmt(lowest))–$(fmt(highest)) dB(A)</div></div>
<div class="tile"><div class="k">Measured, cruise average</div><div class="v">$(fmt(avgA[1])) / $(fmt(avgA[2])) dB(A)</div></div>
<div class="tile"><div class="k">Blade passing frequency</div><div class="v">$(fmt(base.bpf_Hz)) Hz</div></div>
</div>

<h2>Inputs</h2>
<p>The baseline inputs, what kind of value each one is, and where it comes from (the numbers point to the source list at the end). <strong>Printed</strong>: printed for the ATR 72-500 by the maker or the paper. <strong>Third-party</strong>: from a web page, not checked against an ATR or EASA document. <strong>Assumed</strong>: no source found; chosen before the runs. The full file is <code>atr72_500_cruise.json</code> in this folder.</p>
<div class="scroll"><table><thead><tr><th>Part</th><th>Input</th><th>Value</th><th>Kind</th><th>Source</th></tr></thead><tbody>
""",
    )
    for (part, name, val, kind, ns) in INPUT_ROWS
        print(
            io,
            "<tr><td>$(esc(part))</td><td>$(esc(name))</td><td>$(esc(val))</td><td>$(chip(kind))</td><td>$(cite(ns))</td></tr>\n",
        )
    end
    print(io, "</tbody></table></div>\n<h3>How the uncertain inputs were set</h3><ul class=\"how\">")
    for line in HOW_SET
        print(io, "<li>$(esc(line))</li>")
    end
    print(io, "</ul>\n")

    print(
        io,
        "<h2>Outputs</h2><p>Propeller tones of both engines, averaged over the cabin. Each row changes one assumed input from the baseline. The grey band is the range of the measured cruise segments; the dashed lines are the two flights' cruise averages.</p>",
    )
    gapA = lowest - maximum(avgA)
    print(
        io,
        "<div class=\"note\"><strong>What the numbers show.</strong> In every row the predicted propeller tones alone are $(fmt(gapA))–$(fmt(highest - minimum(avgA))) dB(A) above the measured cruise level of all noise sources together. A part cannot be louder than the whole, so with these inputs the run over-predicts this cabin by at least $(fmt(gapA)) dB(A). Most of it is the first tone (98 Hz). The assumed sidewall lining resonates at that frequency (the diagnostic below), but a sweep of the lining (2026-12-20) found no realistic panel that brings the level near the measurement: 93.6–95.5 dB(A) for panels of 0.5–2 kg/m², 88.7 with no lining. The lining is not the main cause. This is not a verdict: too many inputs are assumed to say which part is wrong.</div>",
    )
    print(io, dot_chart(rows, "tones_dBA", "dB(A)", bandA, avgA, "Predicted propeller tones, dB(A)"))
    print(io, dot_chart(rows, "tones_dBC", "dB(C)", bandC, avgC, "Predicted propeller tones, dB(C)"))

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
        "<h2>Measured on the aircraft (context only)</h2><p>From <a href=\"#src1\">[1]</a>, Tables 1, 2 and 5: a phone app calibrated against a type 1 meter, at the aisle seat of the front section. The row, altitude, power and propeller speed are not given.</p><div class=\"scroll\"><table><thead><tr><th>Flight</th><th class=\"num\">Cruise dB(A)</th><th class=\"num\">Cruise dB(C)</th><th class=\"num\">Takeoff dB(A)</th><th class=\"num\">Takeoff dB(C)</th></tr></thead><tbody>\n",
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
<p>A verdict needs every input printed or measured. Here the blade shape, its airfoils, the structure, the altitude, the power actually flown and the seat are missing (the propeller speed comes from training copies, not the flight manual), and the measured level includes noise PAIN does not model (engine, airflow, air conditioning). The study shows how far the prediction moves when one unknown input changes at a time: $(fmt(highest - lowest)) dB(A) from the lowest row to the highest, before counting the blade, the polar and the structure, which have no alternative to try. So this paper cannot show whether the tool is right or wrong for this aircraft.</p>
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
