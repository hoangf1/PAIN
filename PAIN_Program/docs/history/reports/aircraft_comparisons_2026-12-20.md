# Aircraft comparisons: the ATR 72-500's lining, and the Dash 8 Q400 (2026-12-20)

Diagnostic and example runs, no verdict, nothing adopted. Asked by the author on 2026-12-20: "then why is my prediction
so high for the atr72", "if we tuned the wall to match do the specs look realistic", and "i would also like a dash 8
q400 comparison too". Results are tones only, both propellers, the space average of the cabin (CR-3813 Eq. 8).

## 1. ATR 72-500: what lining would match the measurement

The ATR example (`PAIN.jl/examples/atr72_500`) assumes a 0.09 m blanket behind a 2.7 kg/m2 trim panel; the ATR's real
lining is not published. The baseline (984 rpm, 2,132 hp, 17,000 ft, both engines) was run with other linings, every
other input as in the example. Measured: 77.7 / 77.8 dB(A) cruise averages (Lee et al. 2023).

| Lining | Cabin dB(A) | H1, H2, H3 (dB) |
|---|---:|---|
| none (bare wall) | 88.7 | 107.0, 91.7, 80.6 |
| panel 0.5 kg/m2, blanket 0.09 m | 95.5 | 114.6, 92.7, 73.6 |
| panel 0.765 kg/m2, blanket 0.08 m (the Q400's, ISVR TM 983 via NASA) | 95.5 | 114.5, 94.9, 75.5 |
| panel 1.0 kg/m2, blanket 0.09 m | 94.1 | 113.3, 80.9, 77.1 |
| panel 1.5 kg/m2, blanket 0.09 m | 93.6 | 112.8, 84.4, 77.9 |
| panel 2.0 kg/m2, blanket 0.09 m | 94.1 | 113.3, 85.9, 78.6 |
| panel 2.7 kg/m2, blanket 0.09 m (the example) | 96.9 | 116.1, 86.5, 80.0 |
| panel 4.0 kg/m2, blanket 0.09 m | 98.2 | 117.5, 86.4, 81.9 |
| panel 8.1 kg/m2, blanket 0.09 m | 80.4 | 93.2, 86.0, 83.7 |

**Findings.**
- Tuning the wall to match is not realistic. Only the 8.1 kg/m2 panel comes near the measurement (80.4 against
  77.7 dB(A)); that is about ten times the Q400's published panel (0.765 kg/m2) and well above aircraft trim panels
  (about 0.5-2 kg/m2), some 550 kg more on the ATR's sidewall. Within the realistic range the prediction stays
  16-18 dB(A) high, and 11 dB(A) high with no lining at all. The excess is not mainly in the assumed lining.
- In this model every realistic lining makes the first tone louder than the bare wall, by 6-10 dB. A lead for after
  the release (not a conclusion): with a lining the cabin's damping comes only from the lining's absorption (the
  diagnostic of 2026-12-01: raising eta_n changes nothing then), and fibreglass absorbs little near 100 Hz, while a real
  cabin is also damped by its seats and passengers.
- The first tone dominates throughout; the second and third are near or under the measured total.

## 2. Dash 8 Q400

A new example, `PAIN.jl/examples/q400` (inputs and sources in `q400_cruise.json`): the R408's 4.115 m diameter and
6 blades (EASA TCDS), 850 rpm cruise (secondary), 3,947 shp maximum cruise power, 25,000 ft and 185.3 m/s (De Havilland,
NASA); the Q400's skin (1.6 mm, 4.35 kg/m2) and trim (0.765 kg/m2 panel, 80 mm of foam) as NASA prints them after ISVR
TM 983; cabin 18.8 m x 2.51 m wide; tip clearance 1.1 m (secondary). Assumed: the blade (HP_1650, scaled), its
polar, the propeller plane's place, the stiffener cards, and PF-105 data in place of the melamine foam.

Measured (NIOSH HETA 2002-0354-2931, Horizon Air, 2003), cruise, front seat, with the noise and vibration suppression
(NVS) working: 83.2 dB(A), 90.9 dB; the 80, 160 and 250 Hz bands about 89, 76 and 80.5 dB (read from Fig. 2).
Bombardier's NVS reductions (quoted by NIOSH): 11.3 dB at 80 Hz, 17.0 dB at 160 Hz, so about 100.3 and 93.0 dB with
it off (an estimate).

| Row | Cabin dB(A) | H1, H2, H3 (dB) |
|---|---:|---|
| baseline | 90.0 | 112.5, 89.6, 67.3 |
| propellers 0.3 m closer | 90.8 | 113.3, 91.0, 68.8 |
| propeller plane 2.0 m into the cabin | 90.0 | 112.4, 89.6, 67.4 |
| propeller plane 4.5 m into the cabin | 89.7 | 112.1, 89.7, 67.3 |
| 20,000 ft | 90.4 | 112.9, 89.7, 66.7 |
| 3,000 hp | 87.5 | 109.9, 87.3, 65.4 |
| hub level with the cabin axis | 91.0 | 113.5, 90.4, 66.9 |

**Findings.** The first tone (85 Hz) is about 12 dB above the NVS-off estimate (112.5 against about 100.3 dB); the
second is about 3 dB under it (89.6 against 93.0); the third is under the NVS-on measurement. The assumed inputs move
the result by 3 dB at most. With the Q400's published trim (not an assumed one) the over-prediction of the first tone is
about the same as on the ATR. In this model any realistic lining raises the first tone above the bare wall (section
1), so the lining's part in the excess is open; that a realistic lining cannot close the gap still holds.

## 3. The sweep script

Run from `PAIN_Program/PAIN.jl` as `julia --project=. atr_lining_sweep.jl examples/atr72_500/run_atr72_study.jl`
(the runner is kept here, not in the repository, as a diagnostic is):

```julia
# Diagnostic (author 2026-12-20: "if we tuned the wall to match do the specs look realistic"): the ATR 72-500 baseline
# with different assumed sidewall linings. Nothing is adopted; prints only. Uses the study's own functions.
study = ARGS[1]
src = read(study, String)
include_string(Main, src[1:first(findfirst("results = Any[]", src))-1], study)
const BASE0 = deepcopy(BASE)
lining(panel, blanket) = Any[Dict("type" => "insulation", "thickness_m" => blanket), Dict("type" => "limp_mass", "m_kg_m2" => panel)]
cases = [
    ("bare wall (no lining)", nothing),
    ("panel 0.5 kg/m2, blanket 0.09 m", lining(0.5, 0.09)),
    ("panel 0.765 kg/m2, blanket 0.08 m (the Q400's, per ISVR/NASA)", lining(0.765, 0.08)),
    ("panel 1.0 kg/m2, blanket 0.09 m", lining(1.0, 0.09)),
    ("panel 1.5 kg/m2, blanket 0.09 m", lining(1.5, 0.09)),
    ("panel 2.0 kg/m2, blanket 0.09 m", lining(2.0, 0.09)),
    ("panel 2.7 kg/m2, blanket 0.09 m (the example)", lining(2.7, 0.09)),
    ("panel 4.0 kg/m2, blanket 0.09 m", lining(4.0, 0.09)),
    ("panel 8.1 kg/m2, blanket 0.09 m (the Dec diagnostic's what-if)", lining(8.1, 0.09)),
]
for (label, els) in cases
    copy!(BASE, deepcopy(BASE0))
    if els === nothing
        delete!(BASE["cabin"], "trim_stack"); BASE["cabin"]["trim"] = "bare"
    else
        BASE["cabin"]["trim_stack"]["sidewall"]["elements"] = els
    end
    t = @elapsed r = run_row(ROWS[1])
    println("SWEEP | ", rpad(label, 62), " | dB(A) ", r["tones_dBA"], " | H1..H3 ", r["both_engines_harmonic_SPL_dB"][1:3], " | ", round(t), " s")
    flush(stdout)
end
```
