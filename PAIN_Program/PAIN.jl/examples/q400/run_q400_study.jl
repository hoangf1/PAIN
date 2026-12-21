#!/usr/bin/env julia
# Dash 8-400 (Q400) cruise example and input study (2026-12-20). Not a validation case: no verdict.
# Runs q400_cruise.json for both engines at each study row, sets the blade pitch for the stated shaft power,
# and writes results.json and index.html next to this file. The measured levels (NIOSH) were taken with the active noise and
# vibration suppression working, which this model does not include.
#   julia --project=../.. run_q400_study.jl          (from this folder)
using Pkg
Pkg.activate(joinpath(@__DIR__, "..", ".."); io = devnull)
using PAIN, JSON3, CCBlade, Dates

const HERE = @__DIR__
const BASE = JSON3.read(read(joinpath(HERE, "q400_cruise.json"), String), Dict{String,Any})
const HP = 745.6999
const V_TAS = 185.3          # NASA's Q400 cruise (Table 2 of the LCTR2 report), the printed maximum cruise speed
const R_TIP = 2.0575         # half the R408's 4.115 m

# Study rows, fixed 2026-12-20 before any run: each changes one assumed input from the baseline.
row(id, label; rpm = 850.0, hp = 3947.0, alt_ft = 25000.0, z_p = 3.0, r_p = 4.5025, phi = 106.88) =
    (; id, label, rpm, hp, alt_ft, z_p, r_p, phi)
const ROWS = [
    row("baseline", "Baseline"),
    row("rp_in", "Propellers 0.3 m closer"; r_p = 4.2025),
    row("zp2p0", "Propeller plane 2.0 m into cabin"; z_p = 2.0),
    row("zp4p5", "Propeller plane 4.5 m into cabin"; z_p = 4.5),
    row("alt20k", "Altitude 20000 ft"; alt_ft = 20000.0),
    row("p3000", "Shaft power 3000 hp"; hp = 3000.0),
    row("phi90", "Hub level with the cabin axis"; phi = 90.0),
]

# Measured (NIOSH HETA 2002-0354-2931, Horizon Air, May 2003): Q400 in cruise, NVS operational. Table 1: median of
# 15-s samples over 5 min. Fig. 2: the front seat's 1/3-octave levels at the tone bands, read from the bar chart
# (about +/-1 dB). nvs_off: the front-seat tone bands plus Bombardier's NVS reductions quoted on p. 6 (an estimate).
const MEASURED = (
    cruise_table1 = [
        (seat = "front", dB = 90.9, dBA = 83.2),
        (seat = "middle", dB = 93.8, dBA = 82.7),
        (seat = "back", dB = 97.0, dBA = 82.5),
    ],
    front_fig2_bands = [(band_Hz = 80, dB = 89.0), (band_Hz = 160, dB = 76.0), (band_Hz = 250, dB = 80.5)],
    nvs_reduction = [(band_Hz = 80, dB = 11.3), (band_Hz = 160, dB = 17.0)],
    nvs_off_estimate = [(band_Hz = 80, dB = 100.3), (band_Hz = 160, dB = 93.0)],
)

"""ISA outside air at `alt_ft`: density, sound speed and viscosity (Sutherland)."""
function isa_air(alt_ft)
    h = 0.3048 * alt_ft
    T = 288.15 - 0.0065h
    p = 101325.0 * (1 - 2.25577e-5 * h)^5.25588
    mu = 1.716e-5 * (T / 273.15)^1.5 * (273.15 + 110.4) / (T + 110.4)
    return (; T, ρ = p / (287.05T), c = sqrt(1.4 * 287.05 * T), mu)
end

"""C weighting (IEC 61672-1) in dB."""
function c_weight_dB(f)
    f2 = float(f)^2
    return 20log10(12194.0^2 * f2 / ((f2 + 20.6^2) * (f2 + 12194.0^2))) + 0.062
end

function row_cfg(row, pitch, rot)
    d = deepcopy(BASE)
    air = isa_air(row.alt_ft)
    d["propeller"]["rpm"] = row.rpm
    d["propeller"]["pitch_offset_deg"] = pitch
    d["operating_point"] =
        Dict("forward_speed_mps" => V_TAS, "rho_kg_m3" => air.ρ, "c0_mps" => air.c, "mu_Pa_s" => air.mu)
    cab = d["cabin"]
    cab["rho_ext_kg_m3"] = air.ρ
    cab["c_ext_mps"] = air.c
    cab["z_p_m"] = row.z_p
    cab["r_p_m"] = row.r_p
    cab["phi_p_deg"] = Dict("value" => row.phi, "tag" => "assumed")
    cab["rotation_direction"] = Dict("value" => rot, "tag" => "assumed")
    # propeller-plane station: the most forward stations must stay on the cabin (User Manual p. 9)
    step = π * cab["a_m"] / 18
    d["settings"]["grid_k_p"] = floor(Int, row.z_p / step + 1e-9) + 1
    return d
end

as_cfg(d) = JSON3.read(JSON3.write(d))

function thrust_torque(row, pitch)
    s = PAIN._ccblade_setup(as_cfg(row_cfg(row, pitch, 1)))
    return CCBlade.thrusttorque(s.rotor, s.sections, s.outs)
end

"""Blade pitch (deg) at which the CCBlade torque equals the shaft power / Ω (bisection)."""
function pitch_for_power(row; lo = -30.0, hi = 40.0)
    Qt = row.hp * HP / (row.rpm * 2π / 60)
    f(x) = thrust_torque(row, x)[2] - Qt
    flo, fhi = f(lo), f(hi)
    flo * fhi < 0 || error("pitch_for_power: $(row.hp) hp is outside the torque range of pitch [$lo, $hi]")
    for _ = 1:60
        m = (lo + hi) / 2
        fm = f(m)
        (fm < 0) == (flo < 0) ? (lo = m; flo = fm) : (hi = m)
        hi - lo < 1e-4 && break
    end
    return (lo + hi) / 2
end

function run_row(row)
    pitch = pitch_for_power(row)
    T, Q = thrust_torque(row, pitch)
    Ω = row.rpm * 2π / 60
    V = V_TAS
    band_p2 = Dict{Float64,Float64}()
    engines = Any[]
    local bpf
    for (side, rot) in (("port", 1), ("starboard", -1))
        path, io = mktemp()
        write(io, JSON3.write(row_cfg(row, pitch, rot)))
        close(io)
        r = try
            run_pain_pipeline(; source = :aircraft, aircraft_json = path, blocking = PAIN.R2, n_harmonics = 5)
        finally
            rm(path; force = true)
        end
        sp = r.spectrum
        bpf = sp.bpf_Hz
        for (b, l) in sp.third_octave_SPL_dB
            isfinite(l) && (band_p2[b] = get(band_p2, b, 0.0) + 10^(l / 10))
        end
        push!(
            engines,
            Dict(
                "side" => side,
                "harmonic_SPL_dB" => round.(sp.harmonic_SPL_dB; digits = 1),
                "dBA" => round(overall_dBA(sp)[1]; digits = 1),
            ),
        )
    end
    bands = sort(collect(band_p2))
    dBA = 10log10(sum(p2 * 10^(PAIN.a_weight_dB(b) / 10) for (b, p2) in bands))
    dBC = 10log10(sum(p2 * 10^(c_weight_dB(b) / 10) for (b, p2) in bands))
    dB = 10log10(sum(p2 for (_, p2) in bands))
    # tone level of both engines together, per harmonic (energy sum)
    nH = length(engines[1]["harmonic_SPL_dB"])
    both = [round(10log10(sum(10^(e["harmonic_SPL_dB"][H] / 10) for e in engines)); digits = 1) for H = 1:nH]
    air = isa_air(row.alt_ft)
    return Dict(
        "id" => row.id,
        "label" => row.label,
        "inputs" => Dict(
            "rpm" => row.rpm,
            "shaft_power_hp" => row.hp,
            "altitude_ft" => row.alt_ft,
            "true_airspeed_mps" => round(V; digits = 2),
            "outside_rho_kg_m3" => round(air.ρ; digits = 4),
            "outside_c_mps" => round(air.c; digits = 2),
            "z_p_m" => row.z_p,
            "r_p_m" => row.r_p,
            "phi_p_deg" => row.phi,
            "grid_k_p" => row_cfg(row, 0.0, 1)["settings"]["grid_k_p"],
        ),
        "propeller" => Dict(
            "pitch_offset_deg" => round(pitch; digits = 3),
            "thrust_N_per_engine" => round(T; digits = 0),
            "power_hp_check" => round(Q * Ω / HP; digits = 0),
            "efficiency" => round(T * V / (Q * Ω); digits = 3),
            "helical_tip_mach" => round(sqrt(V^2 + (Ω * R_TIP)^2) / air.c; digits = 3),
        ),
        "bpf_Hz" => round(bpf; digits = 2),
        "engines" => engines,
        "both_engines_harmonic_SPL_dB" => both,
        "third_octave_SPL_dB" =>
            [Dict("band_Hz" => b, "SPL_dB" => round(10log10(p2); digits = 1)) for (b, p2) in bands],
        "tones_dB" => round(dB; digits = 1),
        "tones_dBA" => round(dBA; digits = 1),
        "tones_dBC" => round(dBC; digits = 1),
    )
end

results = Any[]
for row in ROWS
    t0 = time()
    r = run_row(row)
    push!(results, r)
    println(
        rpad(row.label, 36),
        "  pitch ",
        r["propeller"]["pitch_offset_deg"],
        " deg  H1..H5 ",
        r["both_engines_harmonic_SPL_dB"],
        "  dB(A) ",
        r["tones_dBA"],
        "  dB(C) ",
        r["tones_dBC"],
        "  (",
        round(time() - t0; digits = 0),
        " s)",
    )
end

out = Dict(
    "written" => string(Dates.today()),
    "case_file" => "q400_cruise.json",
    "note" => "Tones of both propellers, space average of the cabin (CR-3813 Eq. 8). No verdict: inputs assumed; the measurement had the NVS on.",
    "base" => BASE,
    "rows" => results,
    "measured" => MEASURED,
)
open(joinpath(HERE, "results.json"), "w") do io
    JSON3.pretty(io, out)
end
include(joinpath(HERE, "write_page.jl"))
write_page(joinpath(HERE, "results.json"), joinpath(HERE, "index.html"))
println("wrote results.json and index.html")
