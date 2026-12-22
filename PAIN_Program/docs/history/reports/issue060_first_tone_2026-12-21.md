# ISSUE-060: why the first tone of the ATR 72-500 and the Dash 8 Q400 is predicted high (2026-12-21)

Diagnostic runs, no verdict, nothing adopted, nothing fitted to the measured levels. Asked by the author on 2026-12-21:
"run those diagnostics" (the four causes of ISSUE-060). Every row below was fixed in the script before it ran. Both
propellers; the baseline row of each example (`examples/atr72_500`, `examples/q400`) with one input changed per row.

## 1. The propeller half: other blades and real airfoil data

The examples use a stand-in blade (HP_1650 scaled) with PAIN's built-in polar. Here each was replaced by NACA Report
1377's full-scale tapered and rectangular blades (Fig. 2: chord, thickness and blade angle along the radius), scaled to
the propeller's diameter, each with the XFOIL polar sets kept for that report (NACA 16-series and 4-digit sections,
`data/report1377/polars_*.json`). The blade pitch was solved again so each blade absorbs the same shaft power. Outside:
the blocked level on the skin at the first tone, at the propeller plane on the line nearest the propeller.

| Blade (first tone) | ATR outside | ATR cabin H1 | Q400 outside | Q400 cabin H1 |
|---|---:|---:|---:|---:|
| HP_1650 scaled, built-in polar (the examples) | 129.7 | 116.1 | 134.8 | 112.5 |
| R1377 tapered, NACA 16 XFOIL | 131.1 | 118.1 | 137.0 | 114.8 |
| R1377 tapered, NACA 4-digit XFOIL | 131.1 | 118.1 | 136.9 | 114.8 |
| R1377 rectangular, NACA 16 XFOIL | 130.5 | 117.2 | 136.4 | 114.2 |
| R1377 rectangular, NACA 4-digit XFOIL | 130.3 | 116.8 | 135.9 | 113.7 |

**Finding.** Every blade, with real section data, gives an outside level within 0.6-2.2 dB of the stand-in, and higher,
not lower: at a given shaft power the first tone outside is set mostly by the power, the diameter and the blade count,
not by the blade's detail. The assumed blade is not the cause of the excess. (All rows go through the same source model,
CCBlade and Formulation 1A; a systematic error of that model would not show here. For scale, NASA's printed field for
the Merlin IVC reaches 140.3 dB at its first tone.)

## 2. The damping of a lined cabin

With a lining, PAIN takes each cabin mode's damping from the lining's absorption alone (CR-3813 Eq. 77, per mode, at
the band centre holding the mode with a 100 Hz floor); nothing else in the cabin absorbs. What the model applies to the
cabin modes in the 1/3-octave band of each tone (computed with the model's own `acoustic_N_per_mode`):

| Cabin | First tone | Cabin volume | Modes in its band | Applied eta, median (range) | Second tone: modes, median eta |
|---|---:|---:|---:|---|---|
| ATR 72-500 | 98.4 Hz | 77.5 m3 | 13 | 0.015 (0.010-0.021) | 62, 0.009 |
| Dash 8 Q400 | 85.0 Hz | 77.4 m3 | 8 | 0.019 (0.011-0.023) | 41, 0.022 |
| Merlin IVC (run 10) | 104.5 Hz | 15.4 m3 | 2 | 0.016 (0.016-0.025) | 19, 0.059 |

A furnished airliner cabin is damped by much more than its wall lining. Two values based on published sources were used (neither is a
value for these aircraft, and neither is fitted to them):
- **Reverberation time.** Plaumann et al., "Inverse test based estimation of equivalent acoustic excitation based on
  aircraft cabin response measurements", HAW Hamburg (2025), p. 9: an A320 fuselage section's cabin with 150 mm of foam
  reverberates for about 0.15-0.2 s, "close to real A320CEO cabins but still slightly too low"
  (https://reposit.haw-hamburg.de/bitstream/20.500.12738/18300/1/U-025_Plaumann.pdf). No band is given, so applying it
  near 100 Hz is an extrapolation. Since a real cabin is "slightly" above 0.2 s, rows at 0.2 s and at 0.3 s (an assumed
  upper value, not a published one), eta = 2.2 / (f T60) at each mode's band centre (0.073-0.11
  at the first tones, 4-7 times what the lining gives), applied as a floor: a mode keeps the lining's damping where it
  is larger.
- **Occupied seats.** Absorption coefficient 0.4 at 125 Hz for occupied upholstered seating (Hall, Basic Acoustics,
  Table 15.1, via HyperPhysics, https://hyperphysics.gsu.edu/hbase/Acoustic/revmod.html), over the floor area, added to
  the lining's damping: eta = c0 A / (4 omega V) (0.028 ATR, 0.033 Q400 at the first tone). Auditorium seating, not
  aircraft seats.

| Row (both propellers, dB) | ATR H1 | ATR H2 | ATR dB(A) | Q400 H1 | Q400 H2 | Q400 dB(A) | Merlin H1 |
|---|---:|---:|---:|---:|---:|---:|---:|
| Lining only (as the examples and the case run) | 116.1 | 86.5 | 96.9 | 112.5 | 89.6 | 90.0 | 100.2 |
| At least eta 0.05 (PAIN's bare default) | 109.4 | 80.8 | 90.2 | 107.7 | 86.9 | 85.4 | 99.9 |
| Lining + occupied seats | 110.2 | 83.4 | 91.1 | 107.9 | 87.8 | 85.6 | |
| At least eta from T60 = 0.3 s | 107.5 | 81.9 | 88.3 | 105.8 | 87.2 | 83.6 | 99.7 |
| At least eta from T60 = 0.2 s | 105.3 | 80.4 | 86.1 | 103.7 | 85.9 | 81.6 | 99.4 |
| Measured | | | 77.7 / 77.8 (all sources, one seat) | about 100.3 (80 Hz band, suppression off, estimate) | | 83.2 (suppression on) | 101.2 |

(A first run, earlier the same day, replaced the lining's damping by these values instead of flooring it; its first-tone
results were within 0.1 dB of these, because the damping the model applies per mode is below these values at both
tones. Only the floored rows are kept here.)

**Finding.** The cabin damping is the largest single lever found. With the damping an assumed airliner-cabin reverberation
time of 0.2-0.3 s implies, the first tone falls 7-11 dB (ATR 8.6-10.8, Q400 6.7-8.8); the second tone falls too. The Q400's first
tone then lies 3.4-5.5 dB above the estimate with its noise suppression off; the ATR's level falls 8.6-10.8 dB(A) and
stays 8-11 dB(A) above its measurement. With the same damping (at least 0.05) the lined ATR cabin is only 2.4 dB above
the bare wall at the first tone (109.4 against 107.0 dB): the lining's resonance adds that much, the missing damping the
rest of the 9 dB found in the lining sweep of 2026-12-20.

**The Merlin.** Its lined cabin is as lightly damped at the first tone as the others (0.016), yet its prediction is
within about 1 dB of the measurement, and more damping changes it by 0.3-0.8 dB only. The reason is the cabin: it is
five times smaller, with 2 cabin modes in its first tone's band against 13 (ATR) and 8 (Q400), so its first tone sits
off resonance and the damping matters little. In the two large cabins many modes lie near the tone and their response
is set by the damping.

PAIN already has the input for this: cards 16-18 give the cabin loss factor per band (`eta_n_band` in a project file).
Note that it **replaces** the lining's Eq. 77 damping rather than adding to it; here the replacement and the floor gave
the same first tone, because the lining's damping is the smaller everywhere near the tones.

## 3. What the real aircraft have and the model does not (literature, not run)

- **Tuned vibration absorbers** on the frames, tuned to the first tone: about 10 dB of cabin noise reduction estimated
  for turboprops in structural-acoustic simulation, and up to 13 dB in an Airbus-related study; they act at the tone
  they are tuned to (searches 2026-12-21: ScienceDirect, "A vibration absorber with variable eigenfrequency for turboprop
  aircraft", https://www.sciencedirect.com/science/article/abs/pii/S1270963808000886; ICAS 2006 paper 763,
  http://www.icas.org/icas_archive/ICAS2006/PAPERS/763.PDF). Not read in full; indicative.
- **Propeller synchrophasing**: a few dB of cabin average on twins in flight (1.5 dB on a twin, 8 dB on a four-engined
  P-3C; up to 3 dB(A) in an INTERNOISE 2019 study, https://www.sea-acustica.es/INTERNOISE_2019/Fchrs/Proceedings/1759.pdf),
  more at single seats. Not read in full; indicative.
- **The Q400's NVS** is already allowed for by Bombardier's quoted reductions (NIOSH).

The Q400's noise and vibration suppression itself works through active tuned vibration absorbers on the frames
(Couture et al., Canadian Acoustics 28(3), 2000), so its quoted reductions already include them. Whether the ATR 72-500
measured by Lee et al. had absorbers is not stated. Together, absorbers and synchrophasing are of the size of the ATR's
remaining 8-10 dB(A).

## 4. The measurements

No change to the model. The ATR level is all sources at one aisle seat from a calibrated phone app; the Q400's was taken
with the suppression on, and the estimate with it off adds Bombardier's quoted reductions to bands read from a bar chart.

## What this says

1. Not mainly the lining's transmission (2026-12-20 sweep) and not the assumed blade (section 1).
2. Mainly the cabin damping at the first tone: a lined cabin in this model is damped only by its lining, a quarter to a
   seventh of what an assumed airliner-cabin reverberation time of 0.2-0.3 s implies near 100 Hz. It matters in the large cabins,
   where many modes lie near the tone, and hardly in the Merlin's small one.
3. The remainder on the ATR is of the size of the vibration absorbers and synchrophasing the model does not include.

Options for the author (none adopted): (a) leave the examples as they are and record this; (b) give the examples a
cabin loss factor per band from a published reverberation time through the existing cards 16-18 (which replace the
lining's damping), marked as an assumption from another aircraft; (c) look for a measured reverberation time of a
turboprop cabin near 100 Hz, which would replace the A320 value.

## The scripts

Run from `PAIN_Program/PAIN.jl` as `julia --project=. <script> examples/atr72_500/run_atr72_study.jl ATR` (the Q400's
runner with `Q400`; the second script also with `Merlin`). Each replaces internal functions for its own run only (the
blade-station polars; the cabin loss factor). The runners are kept here, not in the repository, as diagnostics are.

The first script (the blade rows of section 1; its damping rows replaced the lining's damping and are superseded by the
second script):

```julia
# ISSUE-060 diagnostic (2026-12-21; author: "run those diagnostics"): why the first propeller tone of the ATR 72-500
# and the Dash 8 Q400 is predicted about 12 dB high. Diagnostic only: nothing is adopted, nothing is fitted to the
# measured levels. Uses the example's own study functions (row_cfg, pitch_for_power, isa_air, c_weight_dB).
#   julia --project=<PAIN.jl> diag060.jl <path to run_*_study.jl> <label>
study, LABEL = ARGS[1], ARGS[2]
src = read(study, String)
include_string(Main, src[1:first(findfirst("results = Any[]", src))-1], study)
using Printf

const R1377 = normpath(joinpath(dirname(study), "..", "..", "..", "data", "report1377"))
const BASE0 = deepcopy(BASE)

# --- diagnostic hooks (this script only) ---------------------------------------------------------------------------
# 1. blade-station polars: when PS[] holds a PolarSet, every blade station takes its polar from it by t/c
const PS = Ref{Any}(nothing)
@eval PAIN function _station_afs(af, p, n::Int)
    if af === nothing && Main.PS[] !== nothing
        tc = Float64.(collect(_get(p, :station_t_over_c, nothing)))
        length(tc) == n || error("station_t_over_c has $(length(tc)) entries for $n stations")
        return station_polars(Main.PS[], tc)
    end
    af === nothing && return fill(_default_af, n)
    if af isa AbstractVector
        length(af) == n || error("af vector has $(length(af)) entries for $n blade stations")
        return collect(af)
    end
    if af isa PolarSet && length(af.sections) > 1
        tc = _get(p, :station_t_over_c, nothing)
        tc === nothing && error("multi-section polar set needs propeller.station_t_over_c (one t/c per blade station)")
        length(tc) == n || error("station_t_over_c has $(length(tc)) entries for $n blade stations")
        return station_polars(af, Float64.(collect(tc)))
    end
    af isa PolarSet && return fill(section_polar(af, 0.0), n)
    return fill(af, n)
end
# 2. extra cabin damping: when ETA_ADD[] holds f -> η, it is added to every cabin mode's η_n (on top of the lining's)
const ETA_ADD = Ref{Any}(nothing)
@eval PAIN function acoustic_N(
    inp::PainInputs,
    ac,
    q::Integer,
    f_Hz::Real,
    ωn::Real;
    ξ::Real = 0.0,
    ξ_e::Real = 0.0,
    V::Union{Nothing,Real} = nothing,
)
    extra = Main.ETA_ADD[] === nothing ? 0.0 : Main.ETA_ADD[](f_Hz) * ωn^2
    ov = loss_factor_override(inp, :η_n, f_Hz)
    if ov !== nothing
        return ov * ωn^2 + extra
    end
    if has_trim(inp)
        Vol = V === nothing ? cabin_volume(inp) : float(V)
        return acoustic_loss_modal(ac, q, 2π * f_Hz, ωn; a = inp.fuse.a, L = inp.L_c, V = Vol, c0 = inp.c_int, ξ, ξ_e).N +
               extra
    else
        return inp.η_n_bare * ωn^2 + extra
    end
end

# --- Report 1377 blades, scaled to this propeller's diameter --------------------------------------------------------
function r1377_blade(form)
    rows = [split(l, ",") for l in eachline(joinpath(R1377, "fig2_blade_form.csv")) if !startswith(l, "#")]
    hdr = rows[1]
    col(n) = findfirst(==(n), hdr)
    st = [r for r in rows[2:end] if r[col("blade")] == form && r[col("b_over_D")] != "-"]
    R = Float64(BASE0["propeller"]["tip_radius_m"])
    D = 2R
    rR = [parse(Float64, r[col("r_over_R")]) for r in st]
    tc = [parse(Float64, r[col("h_over_b")]) for r in st]
    return Dict(
        "radii_m" => rR .* R,
        "chord_m" => [parse(Float64, r[col("b_over_D")]) for r in st] .* D,
        "twist_deg" => [parse(Float64, r[col("beta_deg")]) for r in st],
        "station_t_over_c" => tc,
        "area_over_chord2" => PAIN.naca4_area_over_chord2.(tc),   # 4-digit thickness form, also used for 16-series
        "hub_radius_m" => (rR[1] - 0.01) * R,
    )
end

function set_blade!(form, family)
    for k in ("radii_m", "chord_m", "twist_deg", "area_over_chord2", "hub_radius_m", "station_t_over_c")
        haskey(BASE0["propeller"], k) ? (BASE["propeller"][k] = deepcopy(BASE0["propeller"][k])) :
        delete!(BASE["propeller"], k)
    end
    PS[] = nothing
    form === nothing && return
    merge!(BASE["propeller"], r1377_blade(form))
    PS[] = first(PAIN.load_polar_set(joinpath(R1377, "polars_$(form)_$(family).json")))
end

spl(p_peak) = 20log10(p_peak / sqrt(2) / 2e-5)

"""Both engines at `row`: cabin tones, dB(A), and the blocked level on the skin at the first tone."""
function diag_run(rw; η_n_band = nothing)
    pitch = pitch_for_power(rw; lo = -30.0, hi = 60.0)
    band_p2 = Dict{Float64,Float64}()
    H = Vector{Float64}[]
    ext = Float64[]
    local bpf, inp
    for rot in (1, -1)
        path, io = mktemp()
        cfg = row_cfg(rw, pitch, rot)
        write(io, JSON3.write(cfg))
        close(io)
        r = try
            run_pain_pipeline(; source = :aircraft, aircraft_json = path, blocking = PAIN.R2, n_harmonics = 5, η_n_band)
        finally
            rm(path; force = true)
        end
        sp = r.spectrum
        bpf = sp.bpf_Hz
        inp = r.inputs
        push!(H, sp.harmonic_SPL_dB)
        kp = cfg["settings"]["grid_k_p"]
        push!(ext, spl(r.inputs.amplitudes[kp, 1, 1]), spl(maximum(r.inputs.amplitudes[:, :, 1])))
        for (b, l) in sp.third_octave_SPL_dB
            isfinite(l) && (band_p2[b] = get(band_p2, b, 0.0) + 10^(l / 10))
        end
    end
    both = [10log10(10^(H[1][h] / 10) + 10^(H[2][h] / 10)) for h = 1:3]
    dBA = 10log10(sum(p2 * 10^(PAIN.a_weight_dB(b) / 10) for (b, p2) in band_p2))
    return (; pitch, both, dBA, ext_pp = ext[1], ext_max = ext[2], bpf, inp)
end

"""Band-average acoustic loss factor of the lined cabin at `f` (Eq. 78, the lining only)."""
function lining_eta(inp, f)
    ω = 2π * f
    ξ = PAIN.trim_conductance(inp.sidewall, ω, inp.m_wall; ρ0 = inp.ρ_int, c0 = inp.c_int, allow_extrapolation = true)
    ξe = PAIN.trim_conductance(inp.endplates, ω, Inf; ρ0 = inp.ρ_int, c0 = inp.c_int, allow_extrapolation = true)
    a, θ0, L = inp.fuse.a, deg2rad(inp.fuse.theta0_deg), inp.L_c
    V = PAIN.cabin_volume(inp)
    S = a * (2π - 2θ0) * L
    Se = a^2 * (π - θ0 + cos(θ0) * sin(θ0))
    return PAIN.acoustic_loss_average(ω; V, S, S_e = Se, ξ, ξ_e = ξe, c0 = inp.c_int)
end

say(label, r) = @printf(
    "DIAG | %s | %-40s | pitch %6.2f | H1..H3 %6.1f %6.1f %6.1f | dB(A) %5.1f | outside H1 at plane %6.1f, max %6.1f\n",
    LABEL,
    label,
    r.pitch,
    r.both...,
    r.dBA,
    r.ext_pp,
    r.ext_max
)
flush(stdout)

ROW0 = ROWS[1]
t0 = time()
base = diag_run(ROW0)
say("baseline (HP_1650 scaled, built-in polar)", base)
inp = base.inp
f1 = base.bpf
V = PAIN.cabin_volume(inp)
@printf("INFO | %s | tone 1 %.1f Hz | cabin volume %.1f m3 | lining band-average eta at tone 1 %.4f, at tone 2 %.4f\n",
    LABEL, f1, V, lining_eta(inp, f1), lining_eta(inp, 2f1))
if LABEL == "ATR"   # the Merlin's lined cabin, for comparison (once)
    mi = PAIN.r172428_flight10_inputs()
    fm = PAIN.FLIGHT10_BPF_Hz
    @printf("INFO | Merlin | tone 1 %.1f Hz | cabin volume %.1f m3 | lining band-average eta at tone 1 %.4f, at tone 2 %.4f | NASA field max H1 %.1f dB\n",
        fm, PAIN.cabin_volume(mi), lining_eta(mi, fm), lining_eta(mi, 2fm), spl(maximum(mi.amplitudes[:, :, 1])))
end
flush(stdout)

# --- damping rows ----------------------------------------------------------------------------------------------------
bands = PAIN.third_octave_centers()
say("lining kept, cabin eta 0.05 (PAIN bare default)", diag_run(ROW0; η_n_band = Dict(b => 0.05 for b in bands)))
for T60 in (0.2, 0.3)
    say("cabin eta from T60 $(T60) s (2.2/(f T60))", diag_run(ROW0; η_n_band = Dict(b => 2.2 / (b * T60) for b in bands)))
end
# occupied upholstered seating, absorption coefficient 0.4 at 125 Hz (Hall, Table 15.1, via HyperPhysics), over the
# floor area (2 a sin θ0 × L_c), added to the lining's damping: η = c0 A / (4 ω V)
let a = inp.fuse.a, θ0 = deg2rad(inp.fuse.theta0_deg)
    A = 0.4 * 2a * sin(θ0) * inp.L_c
    ETA_ADD[] = f -> inp.c_int * A / (4 * 2π * f * V)
    @printf("INFO | %s | seats: absorption area %.1f m2, added eta at tone 1 %.4f\n", LABEL, A, ETA_ADD[](f1))
    say("lining + occupied seats (alpha 0.4)", diag_run(ROW0))
    ETA_ADD[] = nothing
end

# --- blade rows ------------------------------------------------------------------------------------------------------
for (form, family) in (("tapered", "16"), ("tapered", "4d"), ("rectangular", "16"), ("rectangular", "4d"))
    set_blade!(form, family)
    say("R1377 $form blade, $(family == "16" ? "NACA 16" : "NACA 4-digit") XFOIL polars", diag_run(ROW0))
end
set_blade!(nothing, nothing)
@printf("DONE | %s | %.0f s\n", LABEL, time() - t0)
```

The second script (section 2: the damping rows with the lining's damping kept as a floor, the modes in each tone's
band, and the Merlin):

```julia
# ISSUE-060 diagnostic, damping rows corrected after review (2026-12-21; author: "run those diagnostics"): why the first propeller tone of the ATR 72-500
# and the Dash 8 Q400 is predicted about 12 dB high. Diagnostic only: nothing is adopted, nothing is fitted to the
# measured levels. Uses the example's own study functions (row_cfg, pitch_for_power, isa_air, c_weight_dB).
#   julia --project=<PAIN.jl> diag060.jl <path to run_*_study.jl> <label>
study, LABEL = ARGS[1], ARGS[2]
src = read(study, String)
include_string(Main, src[1:first(findfirst("results = Any[]", src))-1], study)
using Printf

const R1377 = normpath(joinpath(dirname(study), "..", "..", "..", "data", "report1377"))
const BASE0 = deepcopy(BASE)

# --- diagnostic hooks (this script only) ---------------------------------------------------------------------------
# 1. blade-station polars: when PS[] holds a PolarSet, every blade station takes its polar from it by t/c
const PS = Ref{Any}(nothing)
@eval PAIN function _station_afs(af, p, n::Int)
    if af === nothing && Main.PS[] !== nothing
        tc = Float64.(collect(_get(p, :station_t_over_c, nothing)))
        length(tc) == n || error("station_t_over_c has $(length(tc)) entries for $n stations")
        return station_polars(Main.PS[], tc)
    end
    af === nothing && return fill(_default_af, n)
    if af isa AbstractVector
        length(af) == n || error("af vector has $(length(af)) entries for $n blade stations")
        return collect(af)
    end
    if af isa PolarSet && length(af.sections) > 1
        tc = _get(p, :station_t_over_c, nothing)
        tc === nothing && error("multi-section polar set needs propeller.station_t_over_c (one t/c per blade station)")
        length(tc) == n || error("station_t_over_c has $(length(tc)) entries for $n blade stations")
        return station_polars(af, Float64.(collect(tc)))
    end
    af isa PolarSet && return fill(section_polar(af, 0.0), n)
    return fill(af, n)
end
# 2. cabin damping: ETA[] = (:add, f -> η) adds η to every cabin mode's η_n (on top of the lining's); (:floor, f -> η)
#    gives every mode at least η (the lining's own damping kept where it is larger)
const ETA = Ref{Any}(nothing)
@eval PAIN function acoustic_N(
    inp::PainInputs,
    ac,
    q::Integer,
    f_Hz::Real,
    ωn::Real;
    ξ::Real = 0.0,
    ξ_e::Real = 0.0,
    V::Union{Nothing,Real} = nothing,
)
    ov = loss_factor_override(inp, :η_n, f_Hz)
    N = if ov !== nothing
        ov * ωn^2
    elseif has_trim(inp)
        Vol = V === nothing ? cabin_volume(inp) : float(V)
        acoustic_loss_modal(ac, q, 2π * f_Hz, ωn; a = inp.fuse.a, L = inp.L_c, V = Vol, c0 = inp.c_int, ξ, ξ_e).N
    else
        inp.η_n_bare * ωn^2
    end
    Main.ETA[] === nothing && return N
    kind, η = Main.ETA[]
    return kind === :add ? N + η(f_Hz) * ωn^2 : max(N, η(f_Hz) * ωn^2)
end

# --- Report 1377 blades, scaled to this propeller's diameter --------------------------------------------------------
function r1377_blade(form)
    rows = [split(l, ",") for l in eachline(joinpath(R1377, "fig2_blade_form.csv")) if !startswith(l, "#")]
    hdr = rows[1]
    col(n) = findfirst(==(n), hdr)
    st = [r for r in rows[2:end] if r[col("blade")] == form && r[col("b_over_D")] != "-"]
    R = Float64(BASE0["propeller"]["tip_radius_m"])
    D = 2R
    rR = [parse(Float64, r[col("r_over_R")]) for r in st]
    tc = [parse(Float64, r[col("h_over_b")]) for r in st]
    return Dict(
        "radii_m" => rR .* R,
        "chord_m" => [parse(Float64, r[col("b_over_D")]) for r in st] .* D,
        "twist_deg" => [parse(Float64, r[col("beta_deg")]) for r in st],
        "station_t_over_c" => tc,
        "area_over_chord2" => PAIN.naca4_area_over_chord2.(tc),   # 4-digit thickness form, also used for 16-series
        "hub_radius_m" => (rR[1] - 0.01) * R,
    )
end

function set_blade!(form, family)
    for k in ("radii_m", "chord_m", "twist_deg", "area_over_chord2", "hub_radius_m", "station_t_over_c")
        haskey(BASE0["propeller"], k) ? (BASE["propeller"][k] = deepcopy(BASE0["propeller"][k])) :
        delete!(BASE["propeller"], k)
    end
    PS[] = nothing
    form === nothing && return
    merge!(BASE["propeller"], r1377_blade(form))
    PS[] = first(PAIN.load_polar_set(joinpath(R1377, "polars_$(form)_$(family).json")))
end

spl(p_peak) = 20log10(p_peak / sqrt(2) / 2e-5)

"""Both engines at `row`: cabin tones, dB(A), and the blocked level on the skin at the first tone."""
function diag_run(rw; η_n_band = nothing)
    pitch = pitch_for_power(rw; lo = -30.0, hi = 60.0)
    band_p2 = Dict{Float64,Float64}()
    H = Vector{Float64}[]
    ext = Float64[]
    local bpf, inp
    for rot in (1, -1)
        path, io = mktemp()
        cfg = row_cfg(rw, pitch, rot)
        write(io, JSON3.write(cfg))
        close(io)
        r = try
            run_pain_pipeline(; source = :aircraft, aircraft_json = path, blocking = PAIN.R2, n_harmonics = 5, η_n_band)
        finally
            rm(path; force = true)
        end
        sp = r.spectrum
        bpf = sp.bpf_Hz
        inp = r.inputs
        push!(H, sp.harmonic_SPL_dB)
        kp = cfg["settings"]["grid_k_p"]
        push!(ext, spl(r.inputs.amplitudes[kp, 1, 1]), spl(maximum(r.inputs.amplitudes[:, :, 1])))
        for (b, l) in sp.third_octave_SPL_dB
            isfinite(l) && (band_p2[b] = get(band_p2, b, 0.0) + 10^(l / 10))
        end
    end
    both = [10log10(10^(H[1][h] / 10) + 10^(H[2][h] / 10)) for h = 1:3]
    dBA = 10log10(sum(p2 * 10^(PAIN.a_weight_dB(b) / 10) for (b, p2) in band_p2))
    return (; pitch, both, dBA, ext_pp = ext[1], ext_max = ext[2], bpf, inp)
end

"""Band-average acoustic loss factor of the lined cabin at `f` (Eq. 78, the lining only)."""
function lining_eta(inp, f)
    ω = 2π * f
    ξ = PAIN.trim_conductance(inp.sidewall, ω, inp.m_wall; ρ0 = inp.ρ_int, c0 = inp.c_int, allow_extrapolation = true)
    ξe = PAIN.trim_conductance(inp.endplates, ω, Inf; ρ0 = inp.ρ_int, c0 = inp.c_int, allow_extrapolation = true)
    a, θ0, L = inp.fuse.a, deg2rad(inp.fuse.theta0_deg), inp.L_c
    V = PAIN.cabin_volume(inp)
    S = a * (2π - 2θ0) * L
    Se = a^2 * (π - θ0 + cos(θ0) * sin(θ0))
    return PAIN.acoustic_loss_average(ω; V, S, S_e = Se, ξ, ξ_e = ξe, c0 = inp.c_int)
end

say(label, r) = @printf(
    "DIAG | %s | %-40s | pitch %6.2f | H1..H3 %6.1f %6.1f %6.1f | dB(A) %5.1f | outside H1 at plane %6.1f, max %6.1f\n",
    LABEL,
    label,
    r.pitch,
    r.both...,
    r.dBA,
    r.ext_pp,
    r.ext_max
)

"""The cabin modes in the 1/3-octave band of `f` and the η_n the model applies to them (per mode, as in the run)."""
function modes_in_band(inp, f; qmax = 60)
    lo, hi = f / 2^(1 / 6), f * 2^(1 / 6)
    η = Float64[]
    for ac in inp.acoustic.modes, q = 0:qmax
        fn = PAIN.cabin_frequency_3d(ac, inp.fuse.a, inp.L_c, q; c0 = inp.c_int, c2d = inp.c_cyl2d)
        lo <= fn <= hi || continue
        ωn = 2π * fn
        push!(η, PAIN.acoustic_N_per_mode(inp, ac, q, ωn) / ωn^2)
    end
    sort!(η)
    return (; n = length(η), med = isempty(η) ? NaN : η[cld(length(η), 2)], lo = isempty(η) ? NaN : η[1], hi = isempty(η) ? NaN : η[end])
end

info(name, inp, f) = let m1 = modes_in_band(inp, f), m2 = modes_in_band(inp, 2f)
    @printf("INFO | %s | tone 1 %.1f Hz: %d cabin modes in its band, applied eta median %.4f (%.4f-%.4f) | tone 2: %d modes, median %.4f\n",
        name, f, m1.n, m1.med, m1.lo, m1.hi, m2.n, m2.med)
    flush(stdout)
end

bands_eta(T60) = f -> 2.2 / (f * T60)
DAMP = [
    ("at least eta 0.05 (PAIN bare default), lining kept", (:floor, f -> 0.05)),
    ("at least eta from T60 0.3 s, lining kept", (:floor, bands_eta(0.3))),
    ("at least eta from T60 0.2 s, lining kept", (:floor, bands_eta(0.2))),
]

if LABEL == "Merlin"
    function merlin_run()
        spl5(inp) = PAIN.interior_spl(inp; bpf_Hz = PAIN.FLIGHT10_BPF_Hz, n_harmonics = 3, broadband = false).harmonic_SPL_dB[1:3]
        d = spl5(PAIN.r172428_flight10_inputs())
        u = spl5(PAIN.r172428_flight10_inputs(; sweep = -1))
        return [10log10(10^(d[h] / 10) + 10^(u[h] / 10)) for h = 1:3]
    end
    sayM(label, b) = (@printf("DIAG | Merlin | %-48s | H1..H3 %6.1f %6.1f %6.1f\n", label, b...); flush(stdout))
    mi = PAIN.r172428_flight10_inputs()
    info("Merlin", mi, PAIN.FLIGHT10_BPF_Hz)
    sayM("lining only (as the case runs)", merlin_run())
    for (lab, e) in DAMP
        ETA[] = e
        sayM(lab, merlin_run())
    end
    ETA[] = nothing
else
    ROW0 = ROWS[1]
    t0 = time()
    base = diag_run(ROW0)
    say("baseline (lining only)", base)
    info(LABEL, base.inp, base.bpf)
    for (lab, e) in DAMP
        ETA[] = e
        say(lab, diag_run(ROW0))
    end
    let inp = base.inp, a = inp.fuse.a, θ0 = deg2rad(inp.fuse.theta0_deg), V = PAIN.cabin_volume(base.inp)
        A = 0.4 * 2a * sin(θ0) * inp.L_c
        ETA[] = (:add, f -> inp.c_int * A / (4 * 2π * f * V))
        say("lining + occupied seats (alpha 0.4)", diag_run(ROW0))
    end
    ETA[] = nothing
    @printf("DONE | %s | %.0f s\n", LABEL, time() - t0)
end
```

## 5. Applied (2026-12-21)

The author, after reading the options: "apply those changes". A search for option (c), a measured turboprop cabin,
found the reverberation time DLR measured in the fully equipped cabin of its Dornier Do728 ground test aircraft, a
regional airliner of about the ATR's and the Q400's cabin size, with dummies in most seats (M. Misol, "Full-scale
experiments on the reduction of propeller-induced aircraft interior noise with active trim panels", preprint for Applied
Acoustics, 2019, Table 2, https://elib.dlr.de/129910/1/misol2019_AA.pdf): T60 = 0.37, 0.41, 0.14, 0.19, 0.18, 0.21,
0.22 s at 125-500 Hz; below 200 Hz it depends strongly on position (p. 6). It is not a turboprop and not these
aircraft, but it is measured per band in a furnished cabin of this class, so it was used in place of the A320 value.

Both examples now give the cabin loss factor per band through PAIN's cards 16-18 (`cabin.eta_n_band`),
eta = 2.2 / (f T60), T60 held at its 125 Hz value below 125 Hz and at its 500 Hz value above 500 Hz (0.060 at 100 Hz,
0.048 at 125 Hz). PAIN takes cabin modes below 100 Hz at the 100 Hz value (its band floor, `eta_n_band_floor_Hz`), so the
entries below 100 Hz are not used by the tone calculation. The input replaces the lining's damping: a measured reverberation time includes everything that
absorbs, the lining too. It is marked in each project file and page as an assumption from another aircraft, chosen
after the diagnostics were seen; it is not fitted to either aircraft's measurement.

| Baseline | Before | After |
|---|---|---|
| ATR 72-500, tones dB(A) (measured 77.7 / 77.8, all sources) | 96.9 | 89.3 |
| ATR 72-500, H1 / H2 / H3 (dB) | 116.1 / 86.5 / 79.9 | 108.6 / 79.2 / 69.6 |
| Dash 8 Q400, tones dB(A) (measured 83.2, suppression on) | 90.0 | 84.7 |
| Dash 8 Q400, H1 / H2 / H3 (dB) (estimate with suppression off: about 100.3 / 93.0 / -) | 112.5 / 89.6 / 67.3 | 106.9 / 88.3 / 74.1 |

The Q400's third tone rose: near 250 Hz its own lining (80 mm of foam behind a light panel) absorbs more than the
Do728 cabin's measured total, and the input replaces it. The ATR's fell. The remaining excess of the first tone (about
6.6 dB on the Q400 against the estimate with its suppression off; the ATR 11.6 dB(A) above its measured total) is of the
size of the vibration absorbers and synchrophasing the model does not include (section 3).

## 6. How strong the evidence is, and a better ATR measurement (2026-12-21)

Asked by the author: how the ATR comparison separates the propeller from other sources ("so nothing is differentiating
it from other noise sources", "is this a logical decision sounds like a major assumption"). It does not: Lee et al. 2023
give overall levels from a phone app at one seat, every source together, with no known accuracy near 100 Hz. The bound
"the propeller tones cannot exceed the whole" holds whatever the other sources are, but only if the measured whole is
right at 100 Hz, which is not shown. So the ATR rows of sections 2 and 5, against that measurement, are weak evidence;
the damping conclusion rests on the diagnostics and on a pattern across three weak comparisons.

A better ATR measurement: B. Müller et al., "Measurement of noise and indoor climate on board a turboprop airplane
flight", ICAS 2022 (https://www.icas.org/icas_archive/ICAS2022/data/papers/ICAS2022_0115_paper.pdf), read in full. An
in-service ATR 72 in cruise at 17,000 ft; a B&K 2270 Class 1 meter in the aisle row by row, 76.5-82.6 dB(A) (Fig. 17);
a calibrated recording at seat 9D/F, cruise LAeq 81 dB(A), and its 1/12-octave cruise spectrum (Fig. 14) with the
propeller tone at 100 Hz (the authors: about 1000 rpm, 6 blades) at about 86 dB, read from the plot (about +/-3 dB),
about 25 dB above the broadband around it. Against it the example's first tone (108.6 dB with the cabin damping) is
about 23 dB high (22.6): more than vibration absorbers and synchrophasing are reported to remove. Recorded as ISSUE-061; the
ATR example and the Aircraft comparisons page now lead with this measurement and keep Lee et al. as context.

## 7. Do the examples need real airfoil data? (2026-12-21)

Asked by the author: whether the built-in polar (lift 2π·α capped at ±20°, drag 0.01 + 0.15·α²) is good enough, or
whether XFOIL tables with Viterna post-stall data are needed, and how much they change the noise. A diagnostic; no input
of the examples changed. Each example's first row was run three ways on its own blade (HP_1650 scaled): the built-in
polar, Report 1377's NACA 16 XFOIL set (`polars_tapered_16.json`) with the end values held, and the same set with the
Viterna extension (c/R at 0.75 R = 0.2045). Station t/c is read back from the case's `area_over_chord2` (0.059-0.098; the
set covers 0.068-0.142, and a thinner station takes the thinnest section). The pitch is solved again for the stated power
each time. The root station's share of the thrust is weighted as `CCBlade.thrusttorque` integrates (trapezoid over hub,
stations and tip, zero load at both ends); the check of the sum against `thrusttorque` is exact.

| Aircraft | Polar | Pitch (deg) | Largest angle of attack | Thrust (N) | Cabin H1 / H2 / H3 (dB, both engines) | dB(A) |
|---|---|---|---|---|---|---|
| ATR 72-500 | built-in (example) | 14.06 | 4.0 deg | 9,612 | 108.6 / 79.2 / 69.6 | 89.3 |
| ATR 72-500 | NACA 16, ends held | 9.79 | 3.1 deg | 9,929 | 108.5 / 79.2 / 69.6 | 89.3 |
| ATR 72-500 | NACA 16 + Viterna | 9.79 | 3.1 deg | 9,929 | 108.5 / 79.2 / 69.6 | 89.3 |
| Q400 | built-in (example) | 27.56 | 94.8 deg at r/R 0.19 (9.2 % of thrust) | 13,985 | 106.9 / 88.3 / 74.1 | 84.7 |
| Q400 | NACA 16, ends held | 22.76 | 92.4 deg at r/R 0.19 (7.6 %) | 14,153 | 107.1 / 88.7 / 74.4 | 85.0 |
| Q400 | NACA 16 + Viterna | 22.62 | 114.9 deg at r/R 0.19 (1.4 %) | 13,088 | 106.9 / 88.5 / 74.3 | 84.8 |

The Q400's root station (r/R 0.191, hub at 0.186), from `root_check.jl`:

| Polar | Blade angle (deg) | Inflow angle φ (deg) | Angle of attack (deg) | Axial induction a | Hub-loss F |
|---|---|---|---|---|---|
| built-in | 94.60 | -0.17 | 94.76 | -0.996 | 1.000 |
| NACA 16, ends held | 89.79 | -2.59 | 92.38 | -0.932 | 0.917 |
| NACA 16 + Viterna | 89.65 | -25.24 | 114.89 | -0.218 | 0.403 |

The R1377 tapered blade at the ATR's cruise, from `polar_check.jl`: with the built-in polar its outside first tone at
the propeller plane (the measure of section 1) is 131.3 dB (H2 120.9, H3 111.2; pitch 26.45 deg, angle of attack
1.9-5.0 deg), against 131.1 dB with the NACA 16 XFOIL set in section 1 (pitch 21.59 deg, -2.9 to 0.2 deg).

- **The airfoil data moves the cabin tones by at most 0.4 dB and the dB(A) total by at most 0.3 dB** in both examples, and
  the R1377 blade's outside first tone by 0.2 dB. The pitch absorbs the difference: it is solved for the stated power, so
  the torque is fixed and only the spread of the load along the blade changes. Cruise sections away from the root run at
  about 8 deg angle of attack or less, far from stall.
- **The Q400's root station has a non-physical solution.** There the blade-element solution has an axial induction of
  about -1, so no flow passes through the disc at that radius and the inflow angle is about 0; the angle of attack comes
  out at about 95 deg, where the blade angle less the geometric inflow angle (atan(V / Ωr) = 79.3 deg) would give about
  15 deg. The hub-loss factor is 1.0 there, but that follows from φ near 0 (the Prandtl factor tends to 1 as sin φ
  tends to 0), so it does not rule out the hub loss, which sits 0.005 R inboard of the station. The built-in polar holds its lift at
  the cap, so that station carries 9.2 % of the thrust; with Viterna data 1.4 %, and the thrust falls 6 %, but the first
  tone is unchanged (106.9 dB). Why the solver lands there is not established (ISSUE-062, held). The ATR's blade, at
  half the Q400's pitch, has no such station.
- **Report 1377's 11.5 dB** was the largest of 179 moves at a boom microphone 0.53 m from the tip; the median was 0.53 dB.
  The ATR page now gives both.

So the built-in polar is adequate for these examples' cabin tones; real airfoil data changes the thrust and the root
station, not the cabin's first tones here.

`polar_viterna.jl` (run from `PAIN.jl` with the study script and a label as arguments). As run it also printed a root
share weighted by each station's forward step (13.6 %, 11.4 %, 2.1 %), which is wrong (/code-review); that output is
removed here, and the table's shares are from `root_check.jl`:

```julia
# For the author's question (2026-12-21): how much does the airfoil data change the example's cabin tones?
# Runs the study's first row three ways on the example blade (HP_1650 scaled): the built-in polar, the Report 1377
# NACA 16 XFOIL set with the end values held, and the same set with the Viterna post-stall extension.
# Station t/c is read back from the case's area_over_chord2 (NACA 4-digit area rule, linear in t/c).
study, LABEL = ARGS[1], ARGS[2]
src = read(study, String)
include_string(Main, src[1:first(findfirst("results = Any[]", src))-1], study)
using Printf
const R1377 = normpath(joinpath(dirname(study), "..", "..", "..", "data", "report1377"))
const PS = Ref{Any}(nothing)
@eval PAIN function _station_afs(af, p, n::Int)
    if af === nothing && Main.PS[] !== nothing
        return station_polars(Main.PS[], Float64.(collect(_get(p, :station_t_over_c, nothing))))
    end
    return fill(_default_af, n)
end
pr = BASE["propeller"]
tc = Float64.(pr["area_over_chord2"]) ./ PAIN.naca4_area_over_chord2(1.0)
pr["station_t_over_c"] = tc
r = Float64.(pr["radii_m"]); c = Float64.(pr["chord_m"]); R = Float64(pr["tip_radius_m"])
i = searchsortedfirst(r, 0.75R); w = (0.75R - r[i-1]) / (r[i] - r[i-1])
cr75 = ((1 - w) * c[i-1] + w * c[i]) / R
@printf("INFO | %s | t/c %.3f to %.3f, c/R at 0.75R %.4f\n", LABEL, minimum(tc), maximum(tc), cr75)
row0 = ROWS[1]
function one(label)
    pitch = pitch_for_power(row0)
    s = PAIN._ccblade_setup(as_cfg(row_cfg(row0, pitch, 1)))
    a = rad2deg.([o.alpha for o in s.outs])
    j = argmax(abs.(a))
    res = run_row(row0)
    h = res["both_engines_harmonic_SPL_dB"]
    @printf("RUN | %s | %-28s | pitch %6.2f | max |alpha| %5.1f deg at r/R %.2f | thrust %6.0f N | H1 %5.1f H2 %5.1f H3 %5.1f dB | %5.1f dB(A)\n",
        LABEL, label, pitch, abs(a[j]), s.r[j] / s.Rtip, res["propeller"]["thrust_N_per_engine"],
        h[1], h[2], h[3], res["tones_dBA"])
    flush(stdout)
end
one("built-in polar")
PS[] = first(PAIN.load_polar_set(joinpath(R1377, "polars_tapered_16.json")))
one("NACA 16 XFOIL, ends held")
PS[] = first(PAIN.load_polar_set(joinpath(R1377, "polars_tapered_16.json"); cr75 = cr75))
one("NACA 16 XFOIL + Viterna")
```

`root_check.jl`: the same first 23 lines as `polar_viterna.jl` (to `@printf("INFO ...")`), then:

```julia
row0 = ROWS[1]
function one(label)
    pitch = pitch_for_power(row0)
    s = PAIN._ccblade_setup(as_cfg(row_cfg(row0, pitch, 1)))
    T, Q = PAIN.CCBlade.thrusttorque(s.rotor, s.sections, s.outs)
    rf = [s.rotor.Rhub; s.r; s.rotor.Rtip]; Np = [0.0; [o.Np for o in s.outs]; 0.0]
    tot = sum((rf[k+1]-rf[k])*(Np[k]+Np[k+1])/2 for k in 1:length(rf)-1)
    o = s.outs[1]
    @printf("ROOT | %s | %-26s | pitch %6.2f | r/R %.3f (hub %.3f) | beta %6.2f | phi %7.2f | alpha %7.2f | a %8.3f | ap %8.3f | F %.3f | share (trapz) %4.1f %% | T*B check %.0f vs %.0f\n",
        LABEL, label, pitch, s.r[1]/s.Rtip, s.rotor.Rhub/s.Rtip, rad2deg(o.alpha+o.phi), rad2deg(o.phi), rad2deg(o.alpha), o.a, o.ap, o.F,
        100*Np[2]*(rf[3]-rf[1])/2/tot, T, tot*s.rotor.B)
    # stations with alpha > 12 deg
    for (k, ok) in enumerate(s.outs)
        abs(rad2deg(ok.alpha)) > 12 && @printf("  stalled r/R %.3f alpha %.1f\n", s.r[k]/s.Rtip, rad2deg(ok.alpha))
    end
    flush(stdout)
end
one("built-in polar")
PS[] = first(PAIN.load_polar_set(joinpath(R1377, "polars_tapered_16.json")))
one("NACA 16 XFOIL, ends held")
PS[] = first(PAIN.load_polar_set(joinpath(R1377, "polars_tapered_16.json"); cr75 = cr75))
one("NACA 16 XFOIL + Viterna")
```

`polar_check.jl` (third argument 1 runs the level):

```julia
# For the author's question (2026-12-21): does the airfoil data (built-in polar vs XFOIL, Viterna post-stall) matter
# for the ATR 72-500 and Q400 in cruise? Prints each section's angle of attack, and the outside first-tone level of the
# R1377 tapered blade with the built-in polar (to set beside the NACA 16 XFOIL run of the ISSUE-060 diagnostic).
study, LABEL, RUNLEVEL = ARGS[1], ARGS[2], ARGS[3] == "1"
src = read(study, String)
include_string(Main, src[1:first(findfirst("results = Any[]", src))-1], study)
using Printf
const R1377 = normpath(joinpath(dirname(study), "..", "..", "..", "data", "report1377"))
const PS = Ref{Any}(nothing)
@eval PAIN function _station_afs(af, p, n::Int)
    if af === nothing && Main.PS[] !== nothing
        return station_polars(Main.PS[], Float64.(collect(_get(p, :station_t_over_c, nothing))))
    end
    return fill(_default_af, n)
end
row0 = ROWS[1]
function alphas(label)
    pitch = pitch_for_power(row0; lo = -30.0, hi = 60.0)
    s = PAIN._ccblade_setup(as_cfg(row_cfg(row0, pitch, 1)))
    a = rad2deg.([o.alpha for o in s.outs]); rR = s.r ./ s.Rtip
    @printf("ALPHA | %s | %-34s | pitch %6.2f | alpha %5.1f to %5.1f deg (r/R %.2f-%.2f); at 0.75R %5.1f | inboard r/R<0.5 max %5.1f\n",
        LABEL, label, pitch, minimum(a), maximum(a), rR[1], rR[end], a[argmin(abs.(rR .- 0.75))], maximum(a[rR .< 0.5]))
    return pitch
end
alphas("HP_1650, built-in polar (example)")
# R1377 tapered blade
rows = [split(l, ",") for l in eachline(joinpath(R1377, "fig2_blade_form.csv")) if !startswith(l, "#")]
hdr = rows[1]; col(n) = findfirst(==(n), hdr)
st = [r for r in rows[2:end] if r[col("blade")] == "tapered" && r[col("b_over_D")] != "-"]
R = Float64(BASE["propeller"]["tip_radius_m"]); rR = [parse(Float64, r[col("r_over_R")]) for r in st]
tc = [parse(Float64, r[col("h_over_b")]) for r in st]
merge!(BASE["propeller"], Dict("radii_m" => rR .* R, "chord_m" => [parse(Float64, r[col("b_over_D")]) for r in st] .* 2R,
    "twist_deg" => [parse(Float64, r[col("beta_deg")]) for r in st], "station_t_over_c" => tc,
    "area_over_chord2" => PAIN.naca4_area_over_chord2.(tc), "hub_radius_m" => (rR[1] - 0.01) * R))
alphas("R1377 tapered, built-in polar")
PS[] = first(PAIN.load_polar_set(joinpath(R1377, "polars_tapered_16.json")))
alphas("R1377 tapered, NACA 16 XFOIL")
if RUNLEVEL
    PS[] = nothing
    pitch = pitch_for_power(row0; lo = -30.0, hi = 60.0)
    path, io = mktemp(); cfg = row_cfg(row0, pitch, 1); write(io, JSON3.write(cfg)); close(io)
    r = run_pain_pipeline(; source = :aircraft, aircraft_json = path, blocking = PAIN.R2, n_harmonics = 3); rm(path)
    kp = cfg["settings"]["grid_k_p"]
    @printf("LEVEL | %s | R1377 tapered, built-in polar | outside H1 at plane %.1f dB, H2 %.1f, H3 %.1f\n", LABEL,
        [20log10(r.inputs.amplitudes[kp, 1, h] / sqrt(2) / 2e-5) for h = 1:3]...)
end
```

## 8. ISSUE-062 diagnosed: the hub loss at the station next to the hub (2026-12-21)

Asked by the author: "can you close these open items or diagnose". CCBlade 1.0.0 (`solve`) looks for the inflow angle
φ first in (0°, 90°], the propeller branch when the air comes from ahead and the blade turns, on a 10-point grid, and
moves to the other quadrants when that grid finds no sign change. At the Q400 example's root station (r/R 0.191, 1.2 cm
outside the hub at 0.186) a 20,001-point scan of the residual over (0°, 90°] finds **no root at all**, with the
built-in polar and with XFOIL + Viterna alike: it is not a coarse grid missing a root. CCBlade then returns a root in
(−90°, 0°), the one with almost no through-flow.

Why there is no root: across the bracket the Prandtl hub-loss factor F is 0.27-0.33 (the station is 0.005 R from the
hub), and the station's local solidity B c / (2π r) is 0.61. The swirl term kp = c_t σ' / (4 F sin φ cos φ) is then
1.3-20 across the bracket (built-in polar) and the momentum balance has no solution. With the hub loss removed (tip loss
only, or none) the same station has one root on the propeller branch: φ 86.8°, angle of attack 7.8°, axial induction
0.006, normal load 86 N/m against 7,736 N/m in the fallback (XFOIL + Viterna: φ 86.3°, α 3.4°, 105 N/m against
1,068 N/m). The F = 1.0 of the fallback root follows from its φ near 0, as /code-review noted; it said nothing about the
hub loss.

What is done: no change to the hub-loss model, which every validation case uses, and none to the Q400 example (section
7: the station's loads move the cabin tones by at most 0.2 dB). Every aircraft run now checks its blade stations
(`blade_station_check`, `src/propeller_ccblade.jl`): a station solved off the propeller branch, or past the built-in
polar's ±20° clamp, is listed with its share of the thrust in a warning, in the run's result (`blade_check`) and in the
window's notes and log. The run is unchanged. On the Q400 example it flags the one station (r/R 0.191, both kinds,
9.2 % of the thrust); on the Hartzell example blade it flags none (unit test). ISSUE-062 closed.

`root_scan.jl`: the same first 23 lines as `polar_viterna.jl`, then:

```julia
row0 = ROWS[1]
using CCBlade
function scan(label)
    pitch = pitch_for_power(row0)
    s = PAIN._ccblade_setup(as_cfg(row_cfg(row0, pitch, 1)))
    sec, op, rot = s.sections[1], s.ops[1], s.rotor
    xv = [sec.r, sec.chord, sec.theta, rot.Rhub, rot.Rtip, op.Vx, op.Vy, op.rho, op.pitch, op.mu, op.asound]
    pv = (sec.af, rot.B, rot.turbine, rot.re, rot.mach, rot.rotation, rot.tip)
    res(φ) = CCBlade.residual_and_outputs(φ, xv, pv)[1]
    σ = rot.B * sec.chord / (2π * sec.r)
    @printf("SOLIDITY | sigma' %.3f (B c / 2 pi r), c %.4f m, r %.4f m\n", σ, sec.chord, sec.r)
    for φd in (40.0, 60.0, 70.0, 75.0, 79.29, 85.0, 89.0)
        φ = deg2rad(φd); α = sec.theta - φ
        cl, cd = sec.af(α, 1e6, 0.3)
        cn = cl * cos(φ) - cd * sin(φ); ct = cl * sin(φ) + cd * cos(φ)
        F = CCBlade.tip_correction(rot.tip, sec.r, rot.Rhub, rot.Rtip, φ, rot.B)
        k = cn * σ / (4F * sin(φ)^2); kp = ct * σ / (4F * sin(φ) * cos(φ))
        @printf("   phi %6.2f alpha %6.2f cl %5.2f F %.3f k %8.3f kp %8.3f residual %9.4f\n", φd, rad2deg(α), cl, F, k, kp, res(φ))
    end
    φs = range(1e-6, pi/2; length = 20001)
    R = res.(φs)
    roots = Float64[]
    for k in 1:length(φs)-1
        (isfinite(R[k]) && isfinite(R[k+1]) && R[k] * R[k+1] < 0) && push!(roots, (φs[k] + φs[k+1]) / 2)
    end
    coarse = range(1e-6, pi/2; length = 10); Rc = res.(coarse)
    @printf("SCAN | %s | %s | theta %.2f deg | Vx %.1f Vy %.1f | geometric phi %.2f | coarse residual signs %s\n", LABEL, label, rad2deg(sec.theta),
        op.Vx, op.Vy, rad2deg(atan(op.Vx, op.Vy)), join(sign.(Rc) .|> Int, " "))
    for φ0 in roots
        φr, _ = CCBlade.FLOWMath.brent(res, φ0 - 1e-4, φ0 + 1e-4)
        o = CCBlade.residual_and_outputs(φr, xv, pv)[2]
        @printf("   root in q1: phi %7.3f deg alpha %7.3f a %8.4f ap %8.4f F %.3f Np %9.1f Tp %8.1f\n", rad2deg(φr), rad2deg(o.alpha), o.a, o.ap, o.F, o.Np, o.Tp)
    end
    for (nm, tc) in (("tip loss only", CCBlade.PrandtlTip()), ("no tip or hub loss", nothing))
        rot2 = CCBlade.Rotor(rot.Rhub, rot.Rtip, rot.B; tip = tc)
        pv2 = (sec.af, rot2.B, rot2.turbine, rot2.re, rot2.mach, rot2.rotation, rot2.tip)
        r2(φ) = CCBlade.residual_and_outputs(φ, xv, pv2)[1]
        R2 = r2.(φs); n = count(k -> isfinite(R2[k]) && isfinite(R2[k+1]) && R2[k] * R2[k+1] < 0, 1:length(φs)-1)
        o2 = CCBlade.solve(rot2, sec, op)
        @printf("   %-18s: q1 roots %d; CCBlade solution phi %7.3f alpha %7.3f a %7.4f ap %7.4f Np %8.1f Tp %8.1f\n", nm, n, rad2deg(o2.phi), rad2deg(o2.alpha), o2.a, o2.ap, o2.Np, o2.Tp)
    end
    o = s.outs[1]
    @printf("   CCBlade chose: phi %7.3f deg alpha %7.3f a %8.4f Np %9.1f Tp %8.1f\n", rad2deg(o.phi), rad2deg(o.alpha), o.a, o.Np, o.Tp)
    flush(stdout)
end
scan("built-in polar")
PS[] = first(PAIN.load_polar_set(joinpath(R1377, "polars_tapered_16.json"); cr75 = cr75))
scan("NACA 16 XFOIL + Viterna")
```

## 9. ISSUE-061 diagnostics: the ATR 72-500's first tone against the Class 1 measurement (2026-12-21)

Asked by the author as for section 8. ISSUE-061 named four possible causes: the power flown, the outside level, the
assumed structure, and the coupling in a long cabin. The power was already run (the study's rows); the others were run
now, one change from the study's baseline row each, with the cabin damping of section 5. Diagnostic: none of these is
adopted, and none was chosen to approach the measurement.

| Change from the baseline | Cabin H1 (dB, both engines) | Change | dB(A) |
|---|---|---|---|
| Baseline (the example) | 108.6 | | 89.3 |
| Shaft power 1,800 hp (study row) | 107.2 | -1.4 | 88.0 |
| Shaft power 1,500 hp (study row) | 105.7 | -2.9 | 86.5 |
| Shell surface mass x2 (10.68 kg/m²) | 104.5 | -4.1 | 85.3 |
| Frame bending stiffness x4 | 105.9 | -2.7 | 86.7 |
| Structural loss constant C 3 to 6 (Eq. 80) | 108.5 | -0.1 | 89.3 |
| Floor angle 60.9° (from the ATR's 1.91 m cabin height) | 109.9 | +1.3 | 90.7 |
| Cabin length halved (8.975 m) | 106.6 | -2.0 | 87.5 |

The outside first tone at the propeller plane is 129.7 dB in every row (the structure does not change the field), so the
noise reduction from that point to the cabin average is 24.5 dB for one engine at baseline and 22.8-27.5 dB across the
rows.

- **Not the power flown.** 30 % less power lowers the tone by 2.9 dB.
- **Not the outside level alone.** It would have to be about 23 dB too high. Other blades with real airfoil data put it
  within 0.6-2.2 dB of the stand-in (section 1), and it is lower than the Q400's (134.8 dB). But the source model itself
  is a median 6 dB above the measured near-field levels of NACA Report 1377's propellers in flight (ISSUE-048); if that
  held here, it would be about a quarter of the gap. A measured ATR fuselage pressure would settle it; none was found.
- **The assumed structure moves it by a few dB per change.** Twice the shell mass gives 4.1 dB, four times the frame
  stiffness 2.7 dB; its damping does not matter. The ATR's own structure is not published.
- **Not the length of the cabin.** Halving it lowers the tone by 2.0 dB.
- **What is left is not one input.** No single change in this table gives more than 4.1 dB; of the earlier ones the
  largest was the cabin damping, 7.5 dB (already applied), and no realistic lining closes the gap (2026-12-20 sweep). The gap can be made up only by stacking several assumptions with the
  treatments the model does not include (vibration absorbers on the frames, reported 10-13 dB, and synchrophasing, a few
  dB) and the one-seat measurement against a cabin average (a few dB). That is a sum of unknowns, not a cause found, and
  it cannot be settled without the ATR's structure, its power in cruise, or a measurement with the absorbers off.

ISSUE-061 closed: diagnosed, cause not established, inputs not found (as ISSUE-048 and 049). The ATR example keeps its
inputs; the gap is stated on its page, on the Aircraft comparisons page and on the Limitations page.

`diag061.jl` (run from `PAIN.jl` with the study script and the variant ids as arguments; two processes ran three
variants each):

```julia
# ISSUE-061 diagnostics (2026-12-21): the ATR 72-500 example's first tone (108.6 dB) against Müller et al.'s Class 1
# measurement (about 86 dB). Each variant changes one input of the study's baseline row; the cabin tones are for both
# engines (the study's run_row). Also prints the outside first tone on the skin at the propeller plane (one engine,
# line l = 1, as in report section 1) and the noise reduction NR = outside - cabin. Diagnostic only; nothing adopted.
# Run from PAIN.jl:  julia --project=. diag061.jl examples/atr72_500/run_atr72_study.jl <variant ids, comma separated>
study = ARGS[1]
want = split(ARGS[2], ",")
src = read(study, String)
include_string(Main, src[1:first(findfirst("results = Any[]", src))-1], study)
using Printf
row0 = ROWS[1]
const CAB0 = deepcopy(BASE["cabin"])
VARIANTS = [
    ("base", "Baseline (the example)", c -> nothing),
    ("mshell2", "Shell surface mass x2 (10.68 kg/m2)", c -> (c["m_shell_kg_m2"] *= 2)),
    ("frames4", "Frame bending stiffness x4", c -> (c["Dp_frames_Nm"] *= 4)),
    ("cstruc6", "Structural loss constant C 3 -> 6 (Eq. 80)", c -> (c["C_struc"] = 6.0)),
    ("theta61", "Floor angle 60.9 deg (ATR cabin height 1.91 m [2])", c -> (c["theta0_deg"] = 60.9)),
    ("halfL", "Cabin length halved (8.975 m)", c -> (c["L_m"] = 8.975; c["L_c_m"] = 8.975)),
]
for (id, label, f!) in VARIANTS
    id in want || continue
    BASE["cabin"] = deepcopy(CAB0)
    f!(BASE["cabin"])
    pitch = pitch_for_power(row0)
    cfg = row_cfg(row0, pitch, 1)
    path, io = mktemp(); write(io, JSON3.write(cfg)); close(io)
    r = run_pain_pipeline(; source = :aircraft, aircraft_json = path, blocking = PAIN.R2, n_harmonics = 3); rm(path)
    kp = cfg["settings"]["grid_k_p"]
    out = 20log10(r.inputs.amplitudes[kp, 1, 1] / sqrt(2) / 2e-5)
    res = run_row(row0)
    h = res["both_engines_harmonic_SPL_dB"]
    @printf("D061 | %-8s | %-52s | outside H1 %6.1f | cabin H1 %6.1f H2 %5.1f H3 %5.1f | NR(H1, one engine) %5.1f | %5.1f dB(A)\n",
        id, label, out, h[1], h[2], h[3], out - r.spectrum.harmonic_SPL_dB[1], res["tones_dBA"])
    flush(stdout)
end
```

## 10. The Q400's remainder (ISSUE-063, 2026-12-21)

From the example's results (`examples/q400/results.json`) and five diagnostic runs. Section 3 says the Q400's quoted NVS reductions
already include its vibration absorbers, so the remainder against the NVS-off estimate cannot also be put down to
absorbers, as section 5's "what remains" and the Aircraft comparisons page did.

| Q400 study row | First tone, both engines (dB) | Against the NVS-off estimate, 100.3 dB |
|---|---|---|
| Baseline | 106.9 | +6.6 |
| Propellers 0.3 m closer | 107.6 | +7.3 |
| Propeller plane 2.0 m into cabin | 106.8 | +6.5 |
| Propeller plane 4.5 m into cabin | 106.6 | +6.3 |
| Altitude 20,000 ft | 107.3 | +7.0 |
| Shaft power 3,000 hp | 104.3 | +4.0 |
| Hub level with the cabin axis | 107.8 | +7.5 |

Against the measurement as taken (NVS on, 80 Hz band at the front seat, about 89 dB) the baseline is 17.9 dB high; the
ATR's is 22.6 dB high against its Class 1 tone (section 6). Synchrophasing (a few dB, section 3), the study's spread,
the bar-chart reading (about +/-1 dB) and one seat against the cabin average can together make up the 6.6 dB; that is a
sum of unknowns, not a cause found.

The Q400's skin, stiffener spacing and trim are printed, but its stringer, frame and floor sections are those of
CR-172428 Table 13's smaller turboprop and its structural damping is PAIN's default. Run one at a time from the
baseline row (`diag063.jl`, as section 9's `diag061.jl`):

| Change from the baseline | Cabin first tone (dB) | Change (dB) | Against the estimate (dB) |
|---|---|---|---|
| Baseline | 106.9 | | +6.6 |
| Stringer bending stiffness x4 | 106.8 | -0.1 | +6.5 |
| Frame bending stiffness x4 | 107.0 | +0.1 | +6.7 |
| Stringer and frame stiffness x4 | 107.0 | +0.1 | +6.7 |
| Floor surface mass x2 | 104.5 | -2.4 | +4.2 |
| Structural loss constant C 3 -> 6 (Eq. 80) | 106.2 | -0.7 | +5.9 |

Frame stiffness moves the second and third tones (88.3 to 84.0 dB, 74.1 to 68.4 dB), not the first. The blade was varied in
section 1, before the damping change (it raised the first tone by 1.2-2.3 dB); the trim's foam data was not. ISSUE-063 closed: diagnosed, cause not established, inputs not found.

`diag063.jl` (run from `PAIN.jl` with the study script and the variant ids as arguments; two processes ran three
variants each):

```julia
# ISSUE-063 diagnostics (2026-12-21): the Dash 8 Q400 example's first tone (106.9 dB) against the measured 80 Hz band
# (about 89 dB, NVS on) and the NVS-off estimate (about 100.3 dB). Each variant changes one assumed structural input of
# the study's baseline row (the stringer, frame and floor values are another aircraft's, CR-172428 Table 13; the
# structural damping is PAIN's default). Diagnostic only; nothing adopted.
# Run from PAIN.jl:  julia --project=. diag063.jl examples/q400/run_q400_study.jl <variant ids, comma separated>
study = ARGS[1]
want = split(ARGS[2], ",")
src = read(study, String)
include_string(Main, src[1:first(findfirst("results = Any[]", src))-1], study)
using Printf
row0 = ROWS[1]
const CAB0 = deepcopy(BASE["cabin"])
VARIANTS = [
    ("base", "Baseline (the example)", c -> nothing),
    ("str4", "Stringer bending stiffness x4", c -> (c["Dp_stringers_Nm"] *= 4)),
    ("frames4", "Frame bending stiffness x4", c -> (c["Dp_frames_Nm"] *= 4)),
    ("both4", "Stringer and frame stiffness x4", c -> (c["Dp_stringers_Nm"] *= 4; c["Dp_frames_Nm"] *= 4)),
    ("floor2", "Floor surface mass x2", c -> (c["m_floor_kg_m2"] *= 2)),
    ("cstruc6", "Structural loss constant C 3 -> 6 (Eq. 80)", c -> (c["C_struc"] = 6.0)),
]
for (id, label, f!) in VARIANTS
    id in want || continue
    BASE["cabin"] = deepcopy(CAB0)
    f!(BASE["cabin"])
    pitch = pitch_for_power(row0)
    cfg = row_cfg(row0, pitch, 1)
    path, io = mktemp(); write(io, JSON3.write(cfg)); close(io)
    r = run_pain_pipeline(; source = :aircraft, aircraft_json = path, blocking = PAIN.R2, n_harmonics = 3); rm(path)
    kp = cfg["settings"]["grid_k_p"]
    out = 20log10(r.inputs.amplitudes[kp, 1, 1] / sqrt(2) / 2e-5)
    res = run_row(row0)
    h = res["both_engines_harmonic_SPL_dB"]
    @printf("D063 | %-8s | %-52s | outside H1 %6.1f | cabin H1 %6.1f H2 %5.1f H3 %5.1f | NR(H1, one engine) %5.1f | %5.1f dB(A)\n",
        id, label, out, h[1], h[2], h[3], out - r.spectrum.harmonic_SPL_dB[1], res["tones_dBA"])
    flush(stdout)
end
```

Output:

```
D063 | base     | Baseline (the example)                               | outside H1  134.8 | cabin H1  106.9 H2  88.3 H3  74.1 | NR(H1, one engine)  31.1 |  84.7 dB(A)
D063 | str4     | Stringer bending stiffness x4                        | outside H1  134.8 | cabin H1  106.8 H2  87.8 H3  73.8 | NR(H1, one engine)  31.1 |  84.7 dB(A)
D063 | frames4  | Frame bending stiffness x4                           | outside H1  134.8 | cabin H1  107.0 H2  84.0 H3  68.4 | NR(H1, one engine)  29.3 |  84.6 dB(A)
D063 | both4    | Stringer and frame stiffness x4                      | outside H1  134.8 | cabin H1  107.0 H2  84.0 H3  68.3 | NR(H1, one engine)  29.3 |  84.6 dB(A)
D063 | floor2   | Floor surface mass x2                                | outside H1  134.8 | cabin H1  104.5 H2  88.3 H3  76.2 | NR(H1, one engine)  31.3 |  82.8 dB(A)
D063 | cstruc6  | Structural loss constant C 3 -> 6 (Eq. 80)           | outside H1  134.8 | cabin H1  106.2 H2  88.3 H3  74.1 | NR(H1, one engine)  31.6 |  84.2 dB(A)
```
