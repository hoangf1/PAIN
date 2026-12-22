# Writes index.html (inputs and outputs of the Dash 8 Q400 example) from results.json and q400_cruise.json.
# Called by run_q400_study.jl; can also be run alone:  julia --project=../.. -e 'include("write_page.jl"); write_page("results.json", "index.html")'
include(joinpath(@__DIR__, "..", "example_page_common.jl"))

# Where each input comes from (fixed with the case file, 2026-12-20). Columns: part, input, value, kind, source numbers
# (the numbers of q400_cruise.json's 'sources').
const INPUT_ROWS = [
    ("Propeller", "Number of blades", "6 (Dowty R408)", "Printed", [3]),
    ("Propeller", "Diameter", "4.115 m", "Printed", [3]),
    ("Propeller", "Blade chord, twist, thickness along the radius", "HP_1650 blade scaled to 4.115 m", "Assumed", [8]),
    (
        "Propeller",
        "Airfoil sections (lift and drag)",
        "none: PAIN's built-in polar, lift 2π·α (no camber) and drag 0.01 + 0.15·α², both held at their ±20° values (the defaults)",
        "Assumed",
        Int[],
    ),
    ("Propeller", "Propeller speed", "850 rpm in cruise (1020 rpm for take-off)", "Third-party", [5, 3]),
    ("Propeller", "Shaft power per engine", "3,947 hp (max cruise power)", "Printed rating, assumed flown", [2]),
    ("Propeller", "Blade pitch", "set so the blade takes the shaft power", "Computed", Int[]),
    (
        "Propeller",
        "Rotation",
        "both the same way: the R408 turns clockwise viewed in the direction of flight, and both engines carry it; mirrored onto PAIN's one side as port +1, starboard −1",
        "Derived from printed",
        [3],
    ),
    ("Flight", "True airspeed", "185.3 m/s (Mach 0.60)", "Printed", [2, 4]),
    ("Flight", "Altitude", "25,000 ft (7,620 m), standard atmosphere", "Printed", [2, 4]),
    ("Cabin", "Cabin radius", "1.255 m (half the 2.51 m width)", "Third-party", [6]),
    ("Cabin", "Cabin length", "18.8 m", "Third-party", [6]),
    ("Cabin", "Hub distance from the fuselage axis", "4.5025 m = 1.345 + 1.1 + 2.0575", "Third-party", [6, 7, 3]),
    ("Cabin", "Hub angle from the bottom", "106.9° (above the axis, as the ATR)", "Assumed", Int[]),
    ("Cabin", "Propeller plane behind the cabin front", "3.0 m", "Assumed", Int[]),
    ("Cabin", "Cabin air", "0.897 kg/m³, 343.3 m/s (8,000 ft, 20 °C)", "Printed", [4]),
    (
        "Cabin",
        "Cabin damping",
        "loss factor per band from the reverberation time measured in a Do728 regional-airliner cabin (0.06 at 100 Hz)",
        "Assumed (another aircraft)",
        [10],
    ),
    ("Structure", "Skin", "1.6 mm aluminium, 4.35 kg/m²", "Printed", [4]),
    (
        "Structure",
        "Stringers, frames, floor",
        "small turboprop of NASA CR-172428 Table 13",
        "Assumed (another aircraft)",
        [9],
    ),
    (
        "Structure",
        "Sidewall trim",
        "0.08 m blanket + 0.765 kg/m² panel (PF-105 fibreglass data for the melamine foam)",
        "Printed, foam data assumed",
        [4],
    ),
    ("Structure", "Damping", "PAIN defaults (0.05, C = 3)", "Assumed", Int[]),
    ("Run", "Harmonics", "5, tones only", "Tool setting", Int[]),
    ("Run", "Grid", "40 stations × 19 lines", "Tool setting", Int[]),
]

const HOW_SET = [
    "Propeller speed: the type certificate gives 1020 rpm for take-off [3]; the cruise speed, about 850 rpm, comes from secondary sources [5]. It gives a blade passing frequency of 85 Hz, inside the 80 Hz band where NIOSH measured the cabin's loudest tone [1].",
    "Power, altitude and speed: NASA's Q400 cruise condition [4] is the printed maximum cruise altitude and speed [2]; the printed maximum cruise power [2] is taken as the power flown. The NIOSH flights' altitude and speed are not printed, so 20,000 ft and 3,000 hp are run as checks.",
    "Hub position: the propellers clear the fuselage by about 1.1 m [7] (a secondary source); with the 2.69 m fuselage [6] and the 2.0575 m tip radius this puts the hub 4.5025 m from the fuselage axis. 0.3 m closer is run as a check. The hub's height and the propeller plane's place along the cabin are not printed; the study runs the hub level with the axis and the plane at 2.0 and 4.5 m.",
    "Structure and trim: the Q400's skin, frame and stringer spacing and its trim come from NASA's description of a Q400 fuselage section [4]. The stringer and frame sections are not printed, so the stiffener and floor values are those of a smaller NASA turboprop [9]. The trim's foam is melamine; PAIN has NASA's PF-105 fibreglass tables only, which are used in its place.",
    "Blade and airfoils: the R408's blade is not published. A blade of another propeller scaled to the R408's size stands in for it [8], with PAIN's built-in polar (see the ATR 72-500 example for what this choice can do). At the cruise pitch the blade-element solution at the blade's innermost station (r/R 0.19) is not physical: the station is so close to the hub that the hub-loss correction leaves the equations no ordinary solution, and in the solver's fallback almost no air passes through the disc there, so the angle of attack comes out at about 95°, where the blade's geometry alone would give about 15°. The built-in polar keeps its lift at that angle, so the station carries about 9 % of the thrust (ISSUE-062; the run now warns about such stations). A check on 2026-12-21 with XFOIL tables and the Viterna post-stall extension cut that share to 1.4 % and moved the cabin tones by at most 0.2 dB and the dB(A) total by 0.1 dB (without the post-stall extension, by up to 0.4 and 0.3 dB), so the result does not rest on it.",
    "Cabin damping: with only a lining, PAIN damps the cabin by the lining's absorption alone, about 0.015-0.019 near the first tone, which made the first tone resonate (diagnostics of 2026-12-21). A furnished cabin is also damped by its seats, galleys and passengers. No reverberation time is published for this aircraft's cabin, so the one measured in a Dornier Do728 regional-airliner cabin [10] is used, per band, through PAIN's cabin loss-factor input (cards 16-18). It was chosen after those diagnostics were seen; it is not fitted to this aircraft's measurement. PAIN takes cabin modes below 100 Hz at the 100 Hz value (0.060 here).",
    "Noise suppression: every published Q400 cabin measurement was taken with the active noise and vibration suppression (NVS) working [1]. This tool has no such system, so the measurement is shown as measured and with Bombardier's quoted reductions added back, an estimate of the cabin with it off.",
]

"""The sources of q400_cruise.json as (text, urls) pairs: the "[n] " prefix dropped and every URL split off (with the
comma and space before it, and an emptied pair of brackets)."""
function q400_sources(C)
    out = Tuple{String,Vector{String}}[]
    for s in C.sources
        t = replace(String(s), r"^\[\d+\]\s*" => "")
        urls = [String(rstrip(m.match, ['.', ':', ';', ','])) for m in eachmatch(r"https?://[^\s,;)]+", t)]
        for u in urls
            t = replace(t, Regex(",?\\s*\\Q" * u * "\\E") => "")
        end
        t = replace(replace(t, r"\s*\(\)" => ""), r"\(\s+" => "(")
        push!(out, (String(strip(t, [' ', ','])), urls))
    end
    return out
end

function write_page(results_path, out_path)
    R = JSON3.read(read(results_path, String))
    C = JSON3.read(read(joinpath(dirname(results_path), "q400_cruise.json"), String))
    rows = R.rows
    base = rows[1]
    m = R.measured
    seatsA = [s.dBA for s in m.cruise_table1]
    front = only(s for s in m.cruise_table1 if s.seat == "front")
    lowest = minimum(r.tones_dBA for r in rows)
    highest = maximum(r.tones_dBA for r in rows)
    band(v, f) = (i = findfirst(x -> x.band_Hz == f, v); i === nothing ? nothing : v[i].dB)
    H = base.both_engines_harmonic_SPL_dB

    io = IOBuffer()
    print(
        io,
        example_page_head("Dash 8 Q400 Example") *
        """<h1>Dash 8 Q400 cruise: example case</h1>
<p class="lead">What PAIN predicts for the propeller tones in the cabin of a De Havilland Dash 8-400 (Q400) in cruise, with the inputs it was given and how much the answer moves when the unknown inputs change.</p>
<div class="note"><strong>Not a validation.</strong> The blade shape and airfoils, the propeller's exact place and the stiffener sections are not published, so they are assumed. The measured cabin levels <a href="#src1">[1]</a> were taken with the Q400's active noise and vibration suppression working, which this tool does not model, and they cover every noise source at one seat, while PAIN gives the propeller tones averaged over the cabin. They are shown for context only. No verdict is given. Written $(esc(R.written)); inputs fixed before the runs, except the cabin damping (2026-12-21), chosen after diagnostic runs had been compared with the measurements.</div>
<div class="tiles">
<div class="tile"><div class="k">Predicted tones, baseline (no suppression)</div><div class="v">$(fmt(base.tones_dBA)) dB(A)</div></div>
<div class="tile"><div class="k">Spread over the study</div><div class="v">$(fmt(lowest))–$(fmt(highest)) dB(A)</div></div>
<div class="tile"><div class="k">Measured, front seat (suppression on)</div><div class="v">$(fmt(front.dBA)) dB(A)</div></div>
<div class="tile"><div class="k">First tone: predicted / measured (suppression on)</div><div class="v">$(fmt(H[1])) / $(fmt(band(m.front_fig2_bands, 80))) dB</div></div>
<div class="tile"><div class="k">Blade passing frequency</div><div class="v">$(fmt(base.bpf_Hz)) Hz</div></div>
</div>

<h2>Inputs</h2>
<p>The baseline inputs, what kind of value each one is, and where it comes from (the numbers point to the source list at the end). <strong>Printed</strong>: printed for the Q400 by the maker, the type certificate, NASA or NIOSH. <strong>Third-party</strong>: from a web page or a secondary source, not checked against a De Havilland or Transport Canada document. <strong>Assumed</strong>: no source found for this aircraft; chosen before the runs (the cabin damping after them, see its line below). The full file is <code>q400_cruise.json</code> in this folder.</p>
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
        "<h2>Outputs</h2><p>Propeller tones of both engines, averaged over the cabin. Each row changes one assumed input from the baseline. The grey band is the range of NIOSH's three cruise seats (front, middle, back), the dashed line the front seat; all were measured with the noise suppression on.</p>",
    )
    off1 = band(m.nvs_off_estimate, 80)
    dlo, dhi = lowest - maximum(seatsA), highest - minimum(seatsA)
    print(
        io,
        "<div class=\"note\"><strong>What the numbers show.</strong> $(dlo < 0 ? "The study's predictions run from $(fmt(-dlo)) dB(A) below to $(fmt(dhi)) dB(A) above the measured cabin." : "The prediction is $(fmt(dlo))–$(fmt(dhi)) dB(A) above the measured cabin.") The first tone is $(round(Int, H[1] - band(m.front_fig2_bands, 80))) dB above the 80 Hz band that holds it ($(fmt(H[1])) against about $(fmt(band(m.front_fig2_bands, 80))) dB, front seat). Part of that is the noise suppression, which the tool does not have: Bombardier quotes 11.3 dB less at 80 Hz and 17.0 dB less at 160 Hz with it on. Even against the estimate with it off, the first tone is predicted about $(round(Int, H[1] - off1)) dB too high ($(fmt(H[1])) against about $(fmt(off1)) dB). The reduction added back already includes the suppression's vibration absorbers on the frames, so what remains is more than propeller synchrophasing alone (a few dB) is reported to remove; as on the ATR 72-500, its cause is not established (Aircraft comparisons page). The second is $(round(Int, band(m.nvs_off_estimate, 160) - H[2])) dB under its estimate, and the third under the measurement. The cabin is damped as a furnished regional-airliner cabin measured by DLR (see Cabin damping in the inputs); with the lining's damping alone, as before 2026-12-21, the first tone was 112.5 dB and the third 67.3 dB. That damping is the whole cabin's, measured in another aircraft; it replaces the lining's own, which near the third tone (250 Hz) absorbs more, so the third tone rose. This is not a verdict: too many inputs are assumed, and the estimate with the suppression off is not a measurement.</div>",
    )
    print(
        io,
        dot_chart(
            rows,
            "tones_dBA",
            "dB(A)",
            extrema(seatsA),
            [front.dBA],
            "Predicted propeller tones, dB(A)";
            band_note = "Measured in cruise, front, middle and back seats, suppression on",
            band_label = "measured in cruise (suppression on)",
            band_where = "all noise sources, three seats",
        ),
    )

    print(
        io,
        "<h2>Tones against the measurement</h2><p>Cabin-average level of each tone of the baseline (dB re 20 µPa), beside the front seat's 1/3-octave band holding that tone, read from NIOSH's Fig. 2 (about ±1 dB), and that band with Bombardier's quoted reduction added back.</p><div class=\"scroll\"><table><thead><tr><th>Harmonic</th><th class=\"num\">Frequency (Hz)</th><th class=\"num\">Port engine</th><th class=\"num\">Starboard engine</th><th class=\"num\">Both</th><th class=\"num\">Measured band, suppression on</th><th class=\"num\">Estimate, suppression off</th></tr></thead><tbody>\n",
    )
    bands = (80, 160, 250)
    for h in eachindex(H)
        on = h <= 3 ? band(m.front_fig2_bands, bands[h]) : nothing
        off = h <= 3 ? band(m.nvs_off_estimate, bands[h]) : nothing
        print(
            io,
            "<tr><td>$h</td><td class=\"num\">$(fmt(h * base.bpf_Hz))</td><td class=\"num\">$(fmt(base.engines[1].harmonic_SPL_dB[h]))</td><td class=\"num\">$(fmt(base.engines[2].harmonic_SPL_dB[h]))</td><td class=\"num\">$(fmt(H[h]))</td><td class=\"num\">$(on === nothing ? "–" : fmt(on) * " ($(bands[h]) Hz)")</td><td class=\"num\">$(off === nothing ? "–" : "≈ " * fmt(off))</td></tr>\n",
        )
    end
    print(io, "</tbody></table></div>\n")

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
        "<h2>Measured on the aircraft (context only)</h2><p>From <a href=\"#src1\">[1]</a>, Table 1: Horizon Air Q400s in May 2003, the median of 15-second samples over 5 minutes at each seat, the noise suppression working. Altitude, speed, power and propeller speed are not given.</p><div class=\"scroll\"><table><thead><tr><th>Seat, cruise</th><th class=\"num\">dB</th><th class=\"num\">dB(A)</th></tr></thead><tbody>\n",
    )
    for s in m.cruise_table1
        print(io, "<tr><td>$(esc(s.seat))</td><td class=\"num\">$(fmt(s.dB))</td><td class=\"num\">$(fmt(s.dBA))</td></tr>\n")
    end
    print(io, "</tbody></table></div>\n")

    print(
        io,
        """<h2>Why this is not a validation</h2>
<p>A verdict needs every input printed or measured, and a measurement of what the tool models. Here the blade shape, its airfoils, the stiffener sections and the propeller's exact place are missing, and the measured cabin had an active noise system working, which removes a large, frequency-dependent part of the tones. The study shows how far the prediction moves when one unknown input changes at a time: $(fmt(highest - lowest)) dB(A) from the lowest row to the highest, before counting the blade and the polar, which have no alternative to try.</p>
""",
    )
    sources_list(io, q400_sources(C))
    print(
        io,
        """<p>Rerun: <code>julia --project=../.. run_q400_study.jl</code> from this folder (writes <code>results.json</code> and this page).</p>
</main></body></html>
""",
    )
    write(out_path, String(take!(io)))
end
