#!/usr/bin/env julia
# Dornier Do728 ground test (DLR, Misol 2019): a sensitivity study, not a validation case; no verdict (2026-12-21;
# author: "if it's a sensitivity study that shows how close the coverage is ... i think its worth to include as well").
# DLR excited the fuselage of its Do728 test aircraft with a loudspeaker array imitating an open rotor's tones and
# measured the cabin. Most of PAIN's inputs are not published for it, so this study runs PAIN with the published values
# where they exist (the tone frequencies, the outside level per tone, the cabin's measured reverberation time, the cabin
# width) and assumed values elsewhere, and changes one assumed input per row to show how far the prediction moves
# against the measured cabin levels. Every row was fixed on 2026-12-21 before any run.
#   julia --project=../.. run_do728_study.jl          (from this folder)
using Pkg
Pkg.activate(joinpath(@__DIR__, "..", ".."); io = devnull)
using PAIN, JSON3, Dates, Random

const HERE = @__DIR__

# --- published (Misol 2019 [1]) -------------------------------------------------------------------------------------
const TONES_HZ = [119.4, 149.2, 268.6, 388.0, 417.9]            # Table 1: the first five CROR frequencies
const OUT_DB = [109.0, 110.0, 108.0, 93.0, 106.0]               # Table 1: outside, one microphone between array and skin
const IN_DB_TABLE1 = [69.0, 72.0, 62.0, 48.0, 62.0]             # Table 1: inside, one microphone about 1 m from the lining
const IN_DB_FIG7 = [69.0, 73.0, 67.0, 45.0, 63.0]               # Fig. 7: mean of 18 microphones 0.4-1.2 m from the lining,
                                                                # control off, tone peaks read from the plot (about ±1 dB)
const T60 = Dict(125 => 0.37, 160 => 0.41, 200 => 0.14, 250 => 0.19, 315 => 0.18, 400 => 0.21, 500 => 0.22)   # Table 2

# --- the cabin's loss factor from its own measured reverberation time (eta = 2.2 / (f T60)) -------------------------
const BANDS = [50, 63, 80, 100, 125, 160, 200, 250, 315, 400, 500, 630, 800, 1000]
t60(f) = f <= 125 ? T60[125] : f >= 500 ? T60[500] : T60[f]
const ETA_MEASURED = Dict(Float64(f) => 2.2 / (f * t60(f)) for f in BANDS)

# --- structure card sets (NASA CR-172428), both assumed for the Do728 ------------------------------------------------
const SMALL_BODY = (t = 0.00193, m = 5.34, Ds = 1892.0, Df = 43620.0, tf = 0.00191, mf = 19.68, Db = 1892.0, Dsup = 43620.0)  # Table 13
const MERLIN = (t = 0.00164, m = 4.54, Ds = 2712.0, Df = 17560.0, tf = 0.00151, mf = 13.66, Db = 1.57e5, Dsup = 7.48e4)        # App. C

const BASE = (
    a = 1.625,                 # half the 3.25 m cabin width [2]
    L = 17.0,                  # assumed cabin length (not published)
    theta0 = 56.6,             # PAIN's default floor angle (assumed)
    struct_cards = :small_body,
    panel = 2.0,               # lining panel, kg/m2 (DLR's stand-in glass-fibre linings [1]; mass assumed)
    blanket = 0.05,            # m (assumed)
    damping = :measured,       # this cabin's measured reverberation time [1]
    patch_axial = 1.2,         # m: the array's 8 columns (assumed spacing)
    patch_circ = 2.1,          # m: its 14 rows (assumed spacing)
    patch_theta = 100.0,       # deg from the bottom: the window band (assumed)
    patch_z = 11.9,            # m from the cabin's front: the array's place along the cabin (aft cabin, Fig. 1; assumed;
                               # 70 % of the 17 m cabin). Fixed in metres, so the cabin-length row changes the length only
    phase = :in_phase,
)

row(id, label; kw...) = (; id, label, p = merge(BASE, NamedTuple(kw)))
const ROWS = [
    row("baseline", "Baseline"),
    row("lining_damping", "Cabin damped by the lining alone"; damping = :lining),
    row("merlin_cards", "Structure: NASA's business-aircraft deck"; struct_cards = :merlin),
    row("panel1", "Lining panel 1.0 kg/m²"; panel = 1.0),
    row("panel4", "Lining panel 4.0 kg/m²"; panel = 4.0),
    row("random_phase", "Outside field: random phases"; phase = :random),
    row("patch_small", "Outside field: half the patch size"; patch_axial = 0.6, patch_circ = 1.05),
    row("patch_large", "Outside field: twice the patch size"; patch_axial = 2.4, patch_circ = 4.2),
    row("patch_mid", "Outside field at mid-cabin"; patch_z = 8.5),
    row("short_cabin", "Cabin length 14 m"; L = 14.0),
    row("wide", "Fuselage radius 1.70 m (3.40 m)"; a = 1.70),
]

peak(dB) = sqrt(2) * 2e-5 * 10^(dB / 20)

const STRUCT_CACHE = Dict{Any,Any}()
function structural(p)
    key = (p.a, p.L, p.theta0, p.struct_cards)
    get!(STRUCT_CACHE, key) do
        c = p.struct_cards === :merlin ? MERLIN : SMALL_BODY
        fuse = PAIN.FuselageGeometry(p.L, p.a, p.theta0)
        E, ν = 7.24e10, 0.33
        deck = PAIN.AppDDeck(p.L, p.a, p.theta0, E, ν, c.t, c.m, c.Ds, c.Df, E, ν, c.tf, c.mf, c.Db, c.Dsup, 10, 12, 5)
        st = PAIN.pain_settings()
        PAIN.build_structural_modes(
            fuse;
            structural_solver = :appd,
            n_keep = st.n_struct_modes,
            appd_geometry = deck,
            f_cut_Hz = PAIN.appd_cut_frequency(1, maximum(TONES_HZ); settings = st),
        )
    end
end

"""The outside field: a patch of the published level per tone on the skin grid (spacing π a / 18 both ways)."""
function patch_field(p, H::Int; rng)
    Δ = π * p.a / 18
    nk = max(1, round(Int, p.patch_axial / Δ))
    nl = max(1, round(Int, p.patch_circ / Δ))
    zc = p.patch_z
    zs = [zc + (k - (nk + 1) / 2) * Δ for k = 1:nk]
    ths = [p.patch_theta + (l - (nl + 1) / 2) * 10.0 for l = 1:nl]
    amps = fill(peak(OUT_DB[H]), nk, nl, 1)
    phases = p.phase === :random ? 2π .* rand(rng, nk, nl, 1) : zeros(nk, nl, 1)
    pts = [
        (; k, ell = l, x1 = NaN, x2 = NaN, x3 = NaN, theta_deg = ths[l], alpha_deg = 0.0, z = zs[k]) for k = 1:nk for
        l = 1:nl
    ]
    return amps, phases, pts, Δ^2, (; nk, nl, zc)
end

function run_row(r)
    p = r.p
    fuse = PAIN.FuselageGeometry(p.L, p.a, p.theta0)
    sm = structural(p)
    ac = PAIN.cyl2d_modes_solvable(p.theta0; n_modes = PAIN.pain_settings().cyl2d_n_modes, c0 = 343.0)
    c = p.struct_cards === :merlin ? MERLIN : SMALL_BODY
    side = PAIN.TrimStack(
        PAIN.TrimElement[PAIN.InsulationLayer(p.blanket, PAIN.pf105_deck_table()), PAIN.LimpMass(p.panel, 0.05)],
        "Do728 sidewall lining (assumed)",
    )
    ends = PAIN.TrimStack(
        PAIN.TrimElement[PAIN.InsulationLayer(0.0, PAIN.pf105_deck_table()), PAIN.LimpMass(0.0, 1.0)],
        "no end-cap trim",
    )
    rng = MersenneTwister(1)
    levels = Float64[]
    local geo
    for H in eachindex(TONES_HZ)
        amps, phases, pts, ΔA, geo = patch_field(p, H; rng)
        prop = PAIN.PropellerPlacement(p.a + 0.14, p.patch_theta, geo.zc, 1)   # the array 0.14 m from the skin [1]
        inp = PAIN.PainInputs(
            fuse,
            prop,
            sm,
            ac,
            amps,
            phases,
            pts,
            ΔA;
            sidewall = side,
            endplates = ends,
            m_wall = c.m,
            L_c = p.L,
            ρ_ext = 1.204,
            c_ext = 343.0,
            ρ_int = 1.204,
            c_int = 343.0,
            allow_extrapolation = true,
            η_n_band = p.damping === :measured ? ETA_MEASURED : nothing,
        )
        push!(levels, PAIN.interior_spl(inp; bpf_Hz = TONES_HZ[H], n_harmonics = 1, broadband = false).harmonic_SPL_dB[1])
    end
    return Dict(
        "id" => r.id,
        "label" => r.label,
        "inputs" => Dict(string(k) => (v isa Symbol ? string(v) : v) for (k, v) in pairs(p)),
        "grid" => Dict("stations" => geo.nk, "lines" => geo.nl, "patch_centre_z_m" => round(geo.zc; digits = 2)),
        "cabin_avg_dB" => round.(levels; digits = 1),
        "total_dB" => round(10log10(sum(10 .^ (levels ./ 10))); digits = 1),
    )
end

results = Any[]
for r in ROWS
    t0 = time()
    res = run_row(r)
    push!(results, res)
    println(rpad(r.label, 44), " tones ", res["cabin_avg_dB"], "  total ", res["total_dB"], " dB  (", round(time() - t0), " s)")
end
meas_total(v) = round(10log10(sum(10 .^ (v ./ 10))); digits = 1)
out = Dict(
    "written" => string(Dates.today()),
    "note" => "Sensitivity study, no verdict: PAIN's cabin space average per tone against levels measured 0.4-1.2 m from the lining; most inputs assumed.",
    "tones_Hz" => TONES_HZ,
    "outside_dB" => OUT_DB,
    "measured_table1_dB" => IN_DB_TABLE1,
    "measured_fig7_mean_dB" => IN_DB_FIG7,
    "measured_totals_dB" => Dict("table1" => meas_total(IN_DB_TABLE1), "fig7" => meas_total(IN_DB_FIG7)),
    "t60_s" => Dict(string(k) => v for (k, v) in T60),
    "eta_measured" => Dict(string(Int(k)) => round(v; digits = 4) for (k, v) in ETA_MEASURED),
    "rows" => results,
)
open(joinpath(HERE, "results.json"), "w") do io
    JSON3.pretty(io, out)
end
include(joinpath(HERE, "write_page.jl"))
write_page(joinpath(HERE, "results.json"), joinpath(HERE, "index.html"))
println("wrote results.json and index.html")
