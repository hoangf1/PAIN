# ISSUE-053 option 1: growing the skin grid until the coverage check passes (2026-12-21)

Asked by the author on 2026-12-21: "yes contiunue fixing the tool until there is nothing open". The roadmap's last item
that code can close was option 1 of ISSUE-053, which the author had not chosen on 2026-12-16 (option 2, the check,
was). It is added as an opt-in setting, off by default, so no run and no recorded result changes.

## What it does

With the setting `grid_auto_grow` on ("Grow the grid until covered", Settings > Numerics: Grid), a run whose grid
coverage check warns (`grid_coverage`, 0.5 dB, fixed 2026-12-16) is repeated with the grid one step larger at the same
spacing: 4 stations forward (the propeller keeps its station: `grid_k_max` and `grid_k_p` both grow) and aft, and 3
lines round toward 180°, each only on an open edge (`grid_growth_step`). Stations stay on the cabin (0 <= z <= L,
User Manual p. 9). It stops when the check passes, when no open edge can grow (an end less than one step beyond the
grid stays open), or after `GRID_GROW_MAX_STEPS` = 40 steps (a bound on run time, not a rule). The result is the last
run; `grid_growth` gives the steps, the grid's settings and the check's last message, and the window adds it to the
notes. NASA's printed 16 x 10 field (`source = :e11`) cannot grow and says so. The stop is the check's own rule, so no
criterion was set after seeing results.

## Does a grid the check passes give a converged result?

The check estimates what the skin outside could add from the edges' mean-square level; the force on a mode sums the
pressures with their phases, so it is worth checking that a grid the check passes has stopped changing the result.

**The ATR 72-500 example** (17.95 m cabin; the example's 40 x 19 grid covers 8.8 m of it, and the check passes),
baseline row, the grid grown aft at the same spacing to the cabin's end (`diag_grid.jl`):

| Stations | Cabin H1 (dB) | H2 (dB) | H3 (dB) | Tones (dB(A)) |
|---|---|---|---|---|
| 40 (the example) | 108.6 | 79.2 | 69.6 | 89.3 |
| 48 | 108.6 | 79.2 | 69.6 | 89.4 |
| 56 | 108.6 | 79.2 | 69.6 | 89.4 |
| 64 | 108.6 | 79.2 | 69.6 | 89.4 |
| 80 (to the cabin's end) | 108.6 | 79.2 | 69.6 | 89.4 |

The tones do not move; the A-weighted sum moves 0.1 dB. On this real propeller field a grid the check passes is
converged, as ISSUE-053's step 3 found from the check alone. The Q400 example was not run this way.

**The synthetic field** used by the unit test (a 22.7 m cabin of 2.64 m diameter) is not a convergence test: its
fall-off along the fuselage is exp(-0.8 |k - k_p| / k_max), so the field itself changes when the grid grows, and the
levels swing by several dB from step to step (`gx_steps.jl`, below). The unit test checks only the mechanism (three
steps, to 40 x 19 with the propeller at station 20, the check then passing).

## The scripts

`diag_grid.jl` (run from `PAIN.jl` with the study script and the station counts; two processes):

```julia
# Grid convergence check (2026-12-21): the ATR 72-500 / Q400 example's baseline row with the skin grid extended aft
# at the same spacing. Diagnostic only; nothing adopted.
# Run from PAIN.jl:  julia --project=. diag_grid.jl <study script> <k_max values, comma separated>
study = ARGS[1]
want = parse.(Int, split(ARGS[2], ","))
src = read(study, String)
include_string(Main, src[1:first(findfirst("results = Any[]", src))-1], study)
using Printf
row0 = ROWS[1]
for kmax in want
    BASE["settings"]["grid_k_max"] = kmax
    t = @elapsed res = run_row(row0)
    h = res["both_engines_harmonic_SPL_dB"]
    @printf("DGRID | k_max %3d | cabin H1 %6.2f H2 %6.2f H3 %6.2f | %6.2f dB(A) | %.0f s\n", kmax, h[1], h[2], h[3], res["tones_dBA"], t)
    flush(stdout)
end
```

Output:

```
DGRID | k_max  40 | cabin H1 108.60 H2  79.20 H3  69.60 |  89.30 dB(A) | 448 s
DGRID | k_max  48 | cabin H1 108.60 H2  79.20 H3  69.60 |  89.40 dB(A) | 478 s
DGRID | k_max  56 | cabin H1 108.60 H2  79.20 H3  69.60 |  89.40 dB(A) | 218 s
DGRID | k_max  64 | cabin H1 108.60 H2  79.20 H3  69.60 |  89.40 dB(A) | 247 s
DGRID | k_max  80 | cabin H1 108.60 H2  79.20 H3  69.60 |  89.40 dB(A) | 272 s
```

`gx_steps.jl` (run from `PAIN.jl`):

```julia
using PAIN, Printf
kw = (; source = :synthetic, L = 22.7, a = 1.32, r_p = 2.2, z_p = 6.0, n_harmonics = 3)
s = PainSettings()
for i = 0:8
    r = run_pain_pipeline(; settings = s, kw...)
    h = r.spectrum.harmonic_SPL_dB
    @printf("GX step %d  grid %3d x %2d kp %3d  H1 %6.1f H2 %6.1f H3 %6.1f  warn %s  rise %s\n", i, s.grid_k_max, s.grid_ell_max, s.grid_k_p, h..., r.grid_coverage.warn, string(round.(r.grid_coverage.rise_dB; digits=2)))
    s2 = grid_extension_step(s, r.grid_coverage, r.fuse, r.prop)
    s2 === nothing && (println("GX no growth"); break)
    global s = s2
end
```

Output:

```
GX step 0  grid  16 x 10 kp   8  H1   66.6 H2   65.6 H3   46.1  warn true  rise [3.29, 3.29, 3.29]
GX step 1  grid  24 x 13 kp  12  H1   68.5 H2   64.7 H3   41.8  warn true  rise [1.4, 1.4, 1.4]
GX step 2  grid  32 x 16 kp  16  H1   58.8 H2   62.9 H3   39.6  warn true  rise [0.66, 0.66, 0.66]
GX step 3  grid  40 x 19 kp  20  H1   53.0 H2   61.4 H3   29.1  warn false  rise [0.34, 0.34, 0.34]
GX step 4  grid  48 x 19 kp  24  H1   59.6 H2   58.7 H3   29.1  warn false  rise [0.19, 0.19, 0.19]
GX step 5  grid  55 x 19 kp  27  H1   59.8 H2   57.2 H3   29.0  warn false  rise [0.11, 0.11, 0.11]
GX step 6  grid  59 x 19 kp  27  H1   54.8 H2   53.9 H3   29.2  warn false  rise [0.07, 0.07, 0.07]
GX step 7  grid  63 x 19 kp  27  H1   51.1 H2   54.6 H3   27.1  warn false  rise [0.05, 0.05, 0.05]
GX step 8  grid  67 x 19 kp  27  H1   56.2 H2   49.2 H3   24.4  warn false  rise [0.03, 0.03, 0.03]
```
