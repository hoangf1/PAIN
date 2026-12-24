# Walk-through: the program, and how to read a validation case

*Generated 2026-12-10 by `PAIN.jl/scripts/run/write_walkthrough.jl`. Display only: every number below is what the
code produces on the inputs named here, with no criterion attached. The checks that do carry a criterion are the
registered cases of [`CASE_RECORDS.md`](../validation/CASE_RECORDS.md).*

This page replaces the two Pluto notebooks of Phase 91 (retired 2026-10-30). It walks the pipeline stage by stage on
NASA's fuselage test article — the article CR-3813 App. E and CR-172428 describe — and then reads one registered case
end to end. To change an input and watch the stages move, use the GUI (`scripts/run_gui.jl`), which runs the same
functions; to change them in a script, copy the call in part 1 below.

## Part 1 — the program, stage by stage

The source here is ANOPP's printed free field (CR-3813 Table 8), the input of NASA's own run of this article (CR-3813 Fig. E-16); the user
source is BEMT + F1A ([`METHODOLOGY.md`](../METHODOLOGY.md) §2.3). The run:

```julia
trim = phase3_trim(; η_lining = 0.5)
res  = run_pain_pipeline(; source = :e11, e11_amp_csv = PAIN.default_e11_paths().anopp_spl,
                           n_harmonics = 3, bpf_Hz = 200.0, blocking = R1,
                           sidewall_trim_stack = trim.sidewall, end_trim_stack = trim.ends, mech = trim.mech)
```

`bpf_Hz` is the blade-passage frequency (200 Hz for the test article at 4000 rpm with 3 blades). `blocking`
is `R1`, Eq. (43) as printed, or `R2`, CR-172428's revision (0.8 × R1, never below free field). `η_T` is the trim's
loss factor (Phase III trim; 0.5 is NASA's value for E-16). This run gives
160 grid points, 32 structural modes and
20 cabin cross-section modes.

### 1.1 The grid (User Manual Fig. 3)

PAIN samples the exterior pressure at 160 points on the upper quarter of the fuselage near the propeller: 16 axial
stations k by 10 circumferential lines ℓ. `z` is the axial position, θ the angle from the bottom of the fuselage; the
dashed line is the propeller plane.

![The 160-point grid](../figures/walkthrough/grid_160.png)

### 1.2 Blocking, Eq. (43)

The fuselage reflects the incoming sound, so the pressure on the skin is higher than in free space. PAIN multiplies the
free-field amplitude by F(γ) = 10^(0.3 − 0.000224 e^(0.08γ)), with γ the angle between the line from the propeller hub
and the skin normal (CR-3813 p. 31). At normal incidence F = 2 (+6 dB); at γ = 90° F = 1. The right panel shows where
this grid's 160 points fall on that curve: γ runs from 0.0° to 117.8° here, and
64 of the 160 points sit past 90°, where the printed Eq. (43) keeps falling below F = 1 and would
lower the pressure rather than raise it. The code holds F at 1 there for both forms (CR-3813 p. 31, CR-172428 p. 68;
decided 2026-11-02, Q95), so blocking never takes the pressure below the free field.

![Eq. (43) and the grid's incidence angles](../figures/walkthrough/blocking_eq43.png)

### 1.3 Blocked pressure on the grid

What PAIN hands to the cabin chain: the free field times F(γ), in dB re 20 μPa (rms). One panel per harmonic; rows are
axial stations, columns circumferential lines.

![Blocked pressure per harmonic](../figures/walkthrough/blocked_pressure.png)

### 1.4 Modes

**Structural modes** come from NASA's Table D-1 (MRP's output for the test article, CR-3813 App. D): frequency,
generalized mass M_r, and the number of axial half-waves M. **Cabin modes** come from CYL2D (App. C): each
cross-section mode i combined with q axial half-waves, f² = f_i² + (q c₀ / 2L_c)². The first twelve structural modes:

| structural mode | f (Hz) | M_r (kg) | M |
|---|---|---|---|
| 1 | 188.5 | 1.139 | 1 |
| 2 | 208.2 | 1.126 | 1 |
| 3 | 217.9 | 1.062 | 2 |
| 4 | 231.0 | 1.054 | 2 |
| 5 | 293.2 | 1.055 | 3 |
| 6 | 301.9 | 3.356 | 1 |
| 7 | 303.7 | 1.040 | 3 |
| 8 | 318.7 | 5.336 | 1 |
| 9 | 346.7 | 3.076 | 1 |
| 10 | 434.3 | 1.053 | 4 |
| 11 | 441.8 | 1.033 | 4 |
| 12 | 470.5 | 2.275 | 2 |

![Structural and cabin mode frequencies](../figures/walkthrough/mode_frequencies.png)

A tone that lands near a structural *and* a cabin mode that couple well is transmitted strongly; that is what Eq. (8)
sums.

### 1.5 Tones inside the cabin, Eq. (8)

Eq. (8) sums, over every structural mode r and cabin mode n, the power the skin's mode r feeds into the cabin's mode n:
the generalized force of the blocked pressure on mode r (Eq. 42), the coupling f′(n, r) between the two shapes
(Eq. 52), and both modes' resonance and damping. The result is the space-averaged mean-square pressure in the cabin.

![Interior tones](../figures/walkthrough/interior_tones.png)

Interior tones from this run: H1 88.6 dB, H2 79.9 dB, H3 78.8 dB. NASA's printed prediction for the same case (Fig. E-16) is 79.0, 75.5,
68.0 dB. The difference carries no verdict: away from the one line NASA measured, the field of that run is not printed
(the grid extension fills it), so the case that compared the two, `REPRO_18b`, was unregistered in Phase 150e. The test
article's comparisons with a verdict are CR-172428's runs; Part 2 reads one.

### 1.6 Things to try

* `blocking = R2` instead of `R1`: R2 is 0.8 × R1 and never below free field, so every blocked level drops and the
  tones follow.
* `η_lining = 1.0` (the trim of Fig. E-18's case): the trim absorbs more, so the higher harmonics fall while H1,
  controlled by a different mode pair, can rise.
* A different `n_harmonics` or `bpf_Hz`: the tone lines in §1.4 move across the mode set, which is what makes a tone
  loud or quiet.

## Part 2 — reading a validation case

Every check of this recreation is a registered *case*: fixed inputs, a reference, and a criterion written down, with
its date, before the case was first run.

**What carries a verdict.** A case may be *met* or *not met* only if it runs the code as it ships, every input it
compares on is printed or measured, and it compares with a measurement (E) or with what NASA's program printed for
NASA's own inputs (P) (rules of 2026-10-29 and 2026-11-09, `CLAUDE.md`). Everything else — hand checks, identities,
other methods, diagnostics — runs and is recorded but carries no verdict. The coverage chart shows only the cases with
a verdict; the rest are in [`NO_VERDICT_CASES.md`](../validation/NO_VERDICT_CASES.md).

From the recorded snapshot: **18** cases with a verdict (13 met, 5 not
met) and 43 without one.

### 2.1 Run one

`CR172428_TABLE12_ETAT2_LEVELS_VS_PAIN` runs the code as it ships on NASA's own inputs for the test article, with the trim panel's loss factor
at 2.0 (CR-172428 Table 6 and p. 85), and compares with what NASA's program printed for that run (Table 12) — a P
case. No default of the code was read from this run, so it is held out.

```julia
case   = VALIDATION_CASES["CR172428_TABLE12_ETAT2_LEVELS_VS_PAIN"]
result = run_validation_case("CR172428_TABLE12_ETAT2_LEVELS_VS_PAIN")
```

**CR-172428 η_T = 2.0 run: default form vs NASA's Table 12 (94a)**

*Criterion (2026-10-29):* ±3 dB of NASA's Table 12 prediction at ≥ 7 of 9 points (fixed 2026-10-29, before any run).

*Verdict:* **met** — 9/9 within ±3 dB of NASA's η_T = 2.0 prediction; ours [62.34, 66.61, 58.16, 91.53, 74.21, 67.69, 93.14, 90.16, 72.87] dB vs NASA [62.1, 65.5, 56.9, 91.2, 73.8, 67.4, 92.9, 89.6, 74.0]

### 2.2 Its table

One row per compared point: the reference value, this code's value, the difference, and whether it is within the
criterion.

| point | reference | this code | difference | within |
|---|---|---|---|---|
| 3000 rpm H1 | 62.1 | 62.34 | +0.24 | yes |
| 3000 rpm H2 | 65.5 | 66.61 | +1.11 | yes |
| 3000 rpm H3 | 56.9 | 58.16 | +1.26 | yes |
| 4000 rpm H1 | 91.2 | 91.53 | +0.329 | yes |
| 4000 rpm H2 | 73.8 | 74.21 | +0.412 | yes |
| 4000 rpm H3 | 67.4 | 67.69 | +0.294 | yes |
| 5000 rpm H1 | 92.9 | 93.14 | +0.236 | yes |
| 5000 rpm H2 | 89.6 | 90.16 | +0.556 | yes |
| 5000 rpm H3 | 74 | 72.87 | -1.13 | yes |

The same case's recorded figure, and every other case's, is on the **Validation** page of the website
(`site/build_site.jl`), and on disk under `docs/validation_reports/figures/`.

### 2.3 A diagnostic

A diagnostic re-runs a case with one thing changed, to test a possible cause of its miss. It carries no verdict, but
its outcome is kept: `underlying_verdict` returns it. `CR172428_APPB_LEVELS_PRINTED_FORM_VS_PAIN` runs the same test article in the program form
CR-3813 prints, which is not the form that ships, so it carries no verdict (Phase 136a). Diagnostics are listed, with
what each one refuted, in
[`NO_VERDICT_CASES.md`](../validation/NO_VERDICT_CASES.md).

### 2.4 Where to read more

* [`CASE_RECORDS.md`](../validation/CASE_RECORDS.md) — the record of every case: what it tests, why, and its
  recorded outcome.
* [`VALIDATION_GUIDELINE.md`](../validation/VALIDATION_GUIDELINE.md) §2.14 — why each not-met case misses (classes M, A, I, N, D).
* [`COMPLETED_PHASES.md`](../history/COMPLETED_PHASES.md) — how each check was planned, with its criteria dated before the run.
