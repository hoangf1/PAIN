#!/usr/bin/env julia
# ATR 72-500 cruise example and input study (2026-11-30). Not a validation case: no verdict.
# Runs atr72_500_cruise.json for both engines at each study row, sets the blade pitch for the stated
# shaft power, and writes results.json and index.html next to this file.
#   julia --project=../.. run_atr72_study.jl          (from this folder)
using Pkg
Pkg.activate(joinpath(@__DIR__, "..", ".."); io = devnull)
using PAIN, JSON3, CCBlade, Dates

const HERE = @__DIR__
const BASE = JSON3.read(read(joinpath(HERE, "atr72_500_cruise.json"), String), Dict{String,Any})
const HP = 745.6999

# Study rows, fixed 2026-11-30 before any run: each changes one assumed input from the baseline.
const ROWS = [
    (
        id = "baseline",
        label = "Baseline",
        rpm = 984.0,
        hp = 2132.0,
        alt_ft = 17000.0,
        z_p = 2.5,
        r_p = 4.2325,
        phi = 106.88,
    ),
    (
        id = "rpm1200",
        label = "Propeller speed 1200 rpm",
        rpm = 1200.0,
        hp = 2132.0,
        alt_ft = 17000.0,
        z_p = 2.5,
        r_p = 4.2325,
        phi = 106.88,
    ),
    (
        id = "p1800",
        label = "Shaft power 1800 hp",
        rpm = 984.0,
        hp = 1800.0,
        alt_ft = 17000.0,
        z_p = 2.5,
        r_p = 4.2325,
        phi = 106.88,
    ),
    (
        id = "p1500",
        label = "Shaft power 1500 hp",
        rpm = 984.0,
        hp = 1500.0,
        alt_ft = 17000.0,
        z_p = 2.5,
        r_p = 4.2325,
        phi = 106.88,
    ),
    (
        id = "alt25k",
        label = "Altitude 25000 ft",
        rpm = 984.0,
        hp = 2132.0,
        alt_ft = 25000.0,
        z_p = 2.5,
        r_p = 4.2325,
        phi = 106.88,
    ),
    (
        id = "zp1p5",
        label = "Propeller plane 1.5 m into cabin",
        rpm = 984.0,
        hp = 2132.0,
        alt_ft = 17000.0,
        z_p = 1.5,
        r_p = 4.2325,
        phi = 106.88,
    ),
    (
        id = "zp4p0",
        label = "Propeller plane 4.0 m into cabin",
        rpm = 984.0,
        hp = 2132.0,
        alt_ft = 17000.0,
        z_p = 4.0,
        r_p = 4.2325,
        phi = 106.88,
    ),
    (
        id = "phi90",
        label = "Hub level with the cabin axis",
        rpm = 984.0,
        hp = 2132.0,
        alt_ft = 17000.0,
        z_p = 2.5,
        r_p = 4.2325,
        phi = 90.0,
    ),
    (
        id = "rp_in",
        label = "Hub 0.15 m closer to the fuselage",
        rpm = 984.0,
        hp = 2132.0,
        alt_ft = 17000.0,
        z_p = 2.5,
        r_p = 4.0825,
        phi = 106.88,
    ),
    (
        id = "rp_out",
        label = "Hub 0.15 m farther away",
        rpm = 984.0,
        hp = 2132.0,
        alt_ft = 17000.0,
        z_p = 2.5,
        r_p = 4.3825,
        phi = 106.88,
    ),
]

# Measured in the paper (Lee et al. 2023, Tables 1, 2, 5): ATR 72-500 only, cruise and takeoff averages and the
# range of the cruise segments [1]. Context only.
const MEASURED = (
    cruise_avg = [(flight = 1, dBA = 77.7, dBC = 90.0), (flight = 2, dBA = 77.8, dBC = 92.1)],
    cruise_segments_dBA = (flight1 = (74.1, 77.6), flight2 = (72.8, 81.0)),
    cruise_segments_dBC = (flight1 = (87.0, 92.9), flight2 = (88.6, 95.2)),
    takeoff = [(flight = 1, dBA = 84.5, dBC = 100.6), (flight = 2, dBA = 84.9, dBC = 100.1)],
    # Müller et al., ICAS 2022 [12] (added 2026-12-21): an in-service ATR 72 in cruise at 17,000 ft, Class 1 B&K 2270 in
    # the aisle row by row (Fig. 17, flight 1) and a calibrated recording at seat 9D/F (flight 2): the propeller tone at
    # 100 Hz (6 blades, about 1000 rpm) in the 1/12-octave cruise spectrum (Fig. 14), read from the plot (about +/-3 dB).
    muller = (
        cruise_LAeq_row9 = 81.0,
        rows_dBA = (76.5, 82.6),
        tone1_Hz = 100.0,
        tone1_dB = 86.0,
    ),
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
        Dict("forward_speed_mps" => 511 / 3.6, "rho_kg_m3" => air.ρ, "c0_mps" => air.c, "mu_Pa_s" => air.mu)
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
    V = 511 / 3.6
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
            "helical_tip_mach" => round(sqrt(V^2 + (Ω * 1.965)^2) / air.c; digits = 3),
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
    "case_file" => "atr72_500_cruise.json",
    "note" => "Tones of both propellers, space average of the cabin (CR-3813 Eq. 8). No verdict: inputs assumed.",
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
