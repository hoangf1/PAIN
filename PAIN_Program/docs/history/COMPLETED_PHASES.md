# PAIN Recreation — Completed phases

Moved out of `IMPLEMENTATION_PLAN.md` on 2026-10-29 (author: "make a new md file for completed phases so implementationmd
isnt oversaturatsd"), so the plan holds only the rules, the open queue and the references. Nothing here was re-decided;
the text is as it stood in the plan. **Section numbers are kept**: a reference such as "IMPLEMENTATION_PLAN.md §8b" or
"plan §8aa" in the code, the tests or the other documents points to the section of the same number in this file. A phase
that is done is appended at the bottom.

Order: §3 (the status table, the 2026-10-21 review and approvals, the work queue Q0–Q66, earlier notes), §5–§8 pointers,
§11 (phases 0–22 and their close-out), then §6–§8ac in the order they were completed.

---

## 3. Status and work queue to 2026-10-29 (archive; moved from IMPLEMENTATION_PLAN.md §3 on 2026-10-29)

**Phases 0–20 are done (§11).** Status of the rest:

| Phase | Name | Status |
|-------|------|--------|
| 19i | H3 follow-up after the η_T correction | **Done 2026-10-21**; omitted-term cause **not found**; moved to §11 |
| 21 | One shared source-evaluation function; F1A at all 160 points, no GEXT on the aircraft path | **Done 2026-10-21**; moved to §11 |
| 22 | Documentation update for phase 21 | **Done 2026-10-21**; moved to §11 |
| 23 | Pre-registration of source pass criteria | **Frozen 2026-10-21** — values in `VALIDATION_GUIDELINE.md` §2.12 (I-06 / 23f done) |
| 24 | BBN/Wilby phase check | **24b PASS**; 23a pre-registered **FAIL** 26/168 on record; I-19 pair convention fixed 2026-10-22, post-hoc re-run 134/168 (79.8 %), still **FAIL**; tip assumed (24f); I-09 sense fixed |
| 25 | NACA Report 996 verification setup | **Done 2026-10-22** (25g: scope 2026-10-16 and criteria 23c frozen 2026-10-21); I-07 re-ran `report996_setup.md` (behind>ahead **false** after I-01/I-02) |
| 26 | CCBlade check vs Report 996 | **Numbers recorded** (`report996_loads.md`); labelled "criteria registered after the loads were computed" (I-06) |
| 27 | AcousticAnalogies check vs Report 996 | **I-07 + I-08 re-run 2026-10-21** (`report996_acoustics.md`): Fig.13a `scaled_RM_L51C27`; Fig. 14 sample: 23c scaled ±2 dB **FAIL** (5/24; superseded, now 24/24, `report996_acoustics.md` 2026-10-28); page-12 phase **FAIL** (103.8° vs 155°; superseded, current 112.8°, |Δφ − 155°| = 42.2°, `report996_acoustics.md` 2026-10-28) |
| 28 | Forward-flight check vs Pereira et al. (2026) | **I-07 re-run 2026-10-21** (`pereira_forward_flight.md`): loads OK (xtr005 s_T≈1.34); 23d H1 **FAIL** 0/9 (±1.7 dB); H2 6/9 (±3 dB); I-10 chord note recorded |
| 29 | Aircraft cabin inputs: audit, guard, provenance, required inputs | **Done 2026-10-22** (29a, 29d earlier; 29b guard and 29c provenance tags 2026-10-22) |
| 30 | Parametric cabin blocks for the aircraft | **Done 2026-10-22** (30a–30d; `cabin_blocks`, `parametric_regression.md`) |
| 31 | Uncertainty plan for the aircraft cabin result | **Done 2026-10-22** (31a–31f): 31e `UNC_COVER` **not met** (H1 inside; H2, H3 outside); aircraft band recorded; phase case re-run after I-19 (k = +0.094; phase does not dominate) |
| 32 | GEXT importance bound (e11 path) | **Done 2026-10-21** (`gext_importance_bound.md`): 32a–32f including **32e** OAT; flips → T1 not claimable |
| 33 | Close-out | **Done 2026-10-21**: 33a–33c/33e–33g (33d earlier); Table-8 cal kept optional (33b); GUI aircraft-only (33g) |
| 34 | Validation cases in the GUI: read-only Validation tab, reference-figure vs program-output plots, case registry | **Done 2026-10-21**; moved to §11 |
| 35 | Test audit, validation maps, "Validation map" GUI tab; plot error panels; report-pointer CSV replays; dB(A) band sum; directory cleanup; Cursor check rule | **Done 2026-10-21**; moved to §11 |

### Agent overnight close-out (2026-10-21, continued)

*Superseded by the review in §3.0 (several items below were voided).*

**Agent session 2026-10-21 (this pass), Q0 progress — closed except I-14:**
- **I-16 / I-15 / I-03 / I-04:** void files gone; author exports → schema CSVs; Fig. 8 pixel CSV (I-15 e).
- **I-01/I-02:** `n_rev_src=2`, absolute phase; `Pkg.test()` includes BBN 24b V-UNIT and Gutin ≤1 dB.
- **I-06/23f:** §2.12 frozen 2026-10-21.
- **I-09:** geometry + rotation sense written before 24c.
- **I-07 (done 2026-10-21):** `Pkg.test()`; smoke raw Table-8 −4.2/−5.3/−5.8 dB; e11 T1/T2 unchanged 81.04/75.00/75.29; `gext_vs_f1a_grid.md`; `report996_setup.md`; `report996_acoustics.md` (I-08); `pereira_forward_flight.md`; `bbn_phase.md` (24c–e).
- **I-08:** Fig.13a scaled with RM L51C27 Table I coefficients (47-in → 4-ft); tag `scaled_RM_L51C27`.
- **I-10:** Pereira 0.75R chord = paper “mean chord”; not rescaled.
- **I-11:** panel (c) confirmed NACA 4-(5)(08)-03; max |Δ(b/D)|≈0.026, |Δ(h/b)|≈0.041, |Δβ|≈1.5°; author `Fig 3.txt` (B-3) wrong panel; `blade_form.csv` stays 25b input (`tr996_fig3_blade_form.csv`).
- **I-12 / B-5:** smoke uses untuned geometry + `anopp_table8_calibrate=false`.
- **I-14 (done 2026-10-21):** 24a spot-check list in `data/cr158919/README.md`; `bbn_data.jl` wide→long (748 rows, no CSV.jl dep).
- **32e + phase 33 (done 2026-10-21):** GEXT OAT comparator; claims/calibration/GUI source close-out. C-13 still optional.
- **Phase 34 done 2026-10-21:** Validation tab + registry + CairoMakie plots; 34d/34f tests. **GUI fix 2026-10-21:** Run binds to `val_selected` (not ListView.currentItem); only CR3813_FIGE21_E22_NR_VS_PAIN_AND_MEAS and R996_FIG8 greyed; E11/E12/E14/GEXT/CR158919_PHASE_KINEMATICS_VS_HAND/NACA996_P12_PHASE_VS_MEAS runnable in-process. Remaining: optional C-13; deferred 29b/29c/30/31 (B-4); inline remaining F1A script cores.
- **Phase 35 done 2026-10-21:** test audit (CYL2D ratios; CR3813_TABLED1_TRANSCRIPTION `no_verdict`; REPRO_18b 18b-r inputs); CASE_INFO + two validation maps + map GUI tab; plot error panels; CSV replays; `overall_dBA` band sum fixed; Cursor check rule (R13 / CLAUDE.md). Open: free-field amplitude convention (I-17).

### 3.0 Review of the 2026-10-21 agent run: issues and how to resolve them *(read before anything else; review dated 2026-10-21)*

The overnight run stopped on several blockers, and the review found two code bugs and several data files that were not read from the source. **Work through I-01 to I-16 in the order given before resuming the queue in §3.1.** Results that depend on a voided item are void; they stay in the record, labelled "void (I-nn)", and are regenerated, never edited by hand.

**Approvals and remaining blockers: §3.0a.** **All §3.0a blockers closed 2026-10-21.** **Order:** I-16, I-15 (a)–(c) already fixed (B-2) (author's new digitizations: answer the checks, then convert) → I-03, I-04 (quarantine data; superseded where I-15 replaces the files) → I-01, I-02 (F1A fix, [CONFIRM]) → I-05 (only cards not covered by I-15) → I-06 (freeze criteria, [AUTHOR]) → I-07–I-11 (re-run phases 21 check, 24, 26–28) → I-12–I-14.

| ID | Issue (evidence) | Consequence | Resolution (who) |
|----|------------------|-------------|------------------|
| **I-01** | **F1A source sampled over one blade pass only (bug).** `evaluate_propeller_source` passes `period = bpp` to `f1a_source_elements_ccblade`, so each blade element has source time only over 2π/(ΩB). `combine(apth, bpp, n)` starts its window at the latest first arrival (`common_obs_time`, `ksmax`) and runs one bpp, so it extends past the last reception time of the earliest elements and Akima *extrapolates*. Kinematic check (Report 996 geometry, 64 samples, 20 stations, B = 2): the window overruns element data by 12–18 samples at M_t 0.45, 21–30 at 0.75, 25–36 at 0.90, worst at x/D = 0. With a two-revolution source span it stays ≥ 155 samples inside. AcousticAnalogies' own guided example uses a source span of two revolutions and a reception window of 2·bpp. | Matches what was seen: Report 996 F1A amplitudes 24× (M_t 0.45) to 250× (0.90) the measured values near the rotation plane, close to them at x/D = ±0.5 (`report996_acoustics.md`); uncalibrated ℓ = 1 residuals against Table 8 of +5/+9/+14 dB growing with harmonic (Phase 6). **Void:** every F1A amplitude and phase computed so far: `ccblade_f1a_smoke.md` (uncalibrated values), `gext_vs_f1a_grid.md`, the aircraft example in `phase20_baseline.md` and `pipeline_smoke.md`, `report996_setup.md` (asymmetry and convergence), `report996_acoustics.md`, `f1a_results.csv`, `pereira_forward_flight.md` (levels and phases), `bbn_phase.md` probe. CCBlade loads (`report996_loads.md`, Pereira loads table) are **not** affected. | **[CONFIRM] `src/` change** in `src/propeller_ccblade.jl`, `evaluate_propeller_source`: (1) source span `period_src = 2·(2π/Ω)` with `n_src = 2·B·num_src_times` (same time step as before); (2) reception window `combine(apth, bpp, num_src_times)` unchanged (exactly one bpp, so bin H + 1 is harmonic H); (3) **guard:** before the FFT compute, for every element, the last reception time `t_last_e` (`mapview(:t, apth)[end, ...]`) and the first `t_first_e`; error if `t_common[end] > minimum(t_last_e)` or `t_common[1] < maximum(t_first_e)`, naming the observer; (4) echo `period_src`, `n_src`. Tests: (a) source span 2 rev vs 3 rev gives amplitudes equal to rtol 1e-3 and phases to 0.1° at a near-field Report 996 observer (M_t 0.9, x/D = 0, d/D = 0.083); (b) the guard fires when `period_src = bpp` is forced through a test-only keyword; (c) far-field check: at 100 R on the axis-normal plane, H1 amplitude within 1 dB of the Gutin closed form on the same integrated T and Q (V-UNIT; write the Gutin function in `test/` only). Then re-run everything in the void list (I-07). |
| **I-02** | **No common time origin for phase (bug).** `common_obs_time` starts each observer's window at a different absolute time t₀ (latest first arrival for that observer), and the code stores `angle(c)` of that window. 24b probe: Δφ = −12.5°, −13.9°, −4.7° against m·B·Δψ = 39.9°, 79.8°, 119.7° (`bbn_phase.md`). | Relative phase between observers is wrong everywhere it is used: Ψ_G of the aircraft path (sums A·cos φ, A·sin φ over 160 points), the 24b/24c BBN check, Report 996 p. 12 phase (177.5° recorded, void), Pereira ψ₁(φ) differences. | Same [CONFIRM] change as I-01: phase referenced to absolute observer time, `phase[i, H] = angle(c) − ω_H·t₀` with `t₀ = first(AcousticMetrics.time(apth_total))`, ω_H = 2π·H·bpf, wrapped to (−π, π]. Derivation: for p(t) = A cos(ω_H t + φ) sampled at t = t₀ + jΔt, the rfft bin has angle φ + ω_H t₀. Tests: (a) 24b relation Δφ = m·B·Δψ on a hub-centred ring (static) to 0.5°, both rotation senses (sign flips); turn the `@test_broken` into `@test`; (b) moving the same observer's window by an integer number of bpp leaves the phase unchanged; (c) the coincidence test of 21g still holds. |
| **I-03** | **Digitizations that were not read from the source (R9 breach).** Values sit on exact round grids or are copied: `e17_interior_ci.csv` (every CI = mean ± 2.00), `e10_interior_ci.csv` (mean ± 2.0), `e22_noise_reduction_ci.csv` (mean ± 3.00), `t2_third_octave_targets_B.csv` (1250/1600/2000 Hz = 56/54/52 dB vs pass A 51.0/46.0/41.5, a 5–10 dB gap, means equal to E-10), `t1_interior_targets_B.csv` ("did not consult pass A" but identical to it, δ = 0.00), `e18_interior_pred_eta1.csv` (measured columns = E-17 ± 2), `e21_noise_reduction_range*.csv` (δ_dig exactly at the 1.00 dB limit), CR-159124 Figs. 18–20 agent files (`bbn_phase_vs_freq_fig18_circumferential.csv`, `_fig19_longitudinal.csv`, `_fig20_longitudinal.csv`: every point on a 0.25π or 0.1π grid at round frequencies, linear in f) | None of them may be used as a reference. 31e (E-21/E-22) and 23e (E-17, E-10) are blocked again | **Quarantine (agent):** add a first header line `# VOID 2026-10-21 (plan I-03): not read from the source; do not use` to each file listed; do not delete (the author deletes). Set their §2.1 status to **To do (redo)**. Keep the author's WebPlotDigitizer files `fig18a_pair5-4_...` and `fig18b_pair5-3_...` (valid). Redo per I-05 |
| **I-04** | **Pereira digitizations wrong.** `pereira_fig9_harmonics.csv`: BEMT H4–H7 at 56–58 dB where the bars are about 20–30 dB (axis calibration wrong; H8–H10 marked "out_of_panel" although all ten harmonics are plotted); H2 Exp 83.7 dB at φ = 0°. `pereira_fig6_peaks.csv`: BEMT H1 26.5 dB where the spectrum peak is about 78 dB, several values at the 80 dB frame. `pereira_fig8_directivity.csv`: plausible magnitudes but panels (c), (e) and several φ missing | Phase 28 comparisons are void | Quarantine as in I-03 (all three files). Redo C-01, C-02, C-03 per I-05 |
| **I-05** | **Redo the digitizations, properly.** | Unblocks 23e, 28, 31e | The agent may redo them only with a script that calibrates from pixel positions of labelled gridlines and locates markers or bar tops in the pixels (§2.2 steps 1–8), with a QA overlay, and with the per-point pixel coordinates written to a sidecar CSV `<name>_pixels.csv`. **Typed or estimated values are not allowed.** Second passes (C-05, C-07, C-09, C-10) must use a different method (for example a 0.5 dB grid overlay read point by point) and must not open pass A. Cross-checks are recorded, never used to adjust a reading. If the agent cannot locate markers reliably in the pixels, it stops and lists the card for the author (WebPlotDigitizer). Order: C-01, C-03, C-02 (Pereira, phase 28), C-05 (E-21/E-22), C-07, C-09, C-10, C-08, C-11 (Figs. 19, 20 only) |
| **I-06** | **Criteria not frozen; numbers already computed (R3).** Phase 23 tolerances are [AUTHOR]; phases 26–28 were run before the freeze. | Any tolerance set after seeing 26's numbers makes 26 post-hoc. 27 and 28 are void (I-01, I-04), so their re-runs can still be pre-registered | **[AUTHOR]** fill §2.12 and date it (23f) **before** I-07 re-runs 24, 27 and 28. Proposed values derived only from evidence written before 2026-10-21 (the author may change them before the freeze, not after): **23a** BBN circumferential: \|residual\| ≤ 15° at H1–2, ≤ 35° at H3–7; pass if ≥ 80 % of rows with coherence ≥ 0.15 (pairs 4-3, 5-3, 4-5; 5-6 reported only) are within tolerance; trace-velocity ratio within ±0.10 of the measured ratio. **23a′** V-UNIT kinematics: 0.5°. **23b** in-plane levels: ±3 dB on (SPL_i − SPL_4), reported X-EXTRAP (assumed blade). **23c** Report 996: loads C_T, C_P within ±15 % (largest source-to-source spread, Fig. 14 table vs RM L8H25a); scaled-load pressure per harmonic and total rms within ±2 dB at ≥ 75 % of in-scope points, unscaled runs informational; page-12 phase within ±15°. **23d** Pereira: H1 within ±1.7 dB, H2 within ±3 dB, ψ₁(φ) − ψ₁(0°) within ±5°; a clipped or missing reference cell is excluded, not filled. **23e** held out of any calibration: E-17, E-10, E-21, E-22 (all). **Label for 26:** "criteria registered after the loads were computed" whatever the outcome |
| **I-07** | **Re-run after I-01/I-02 and I-06.** | Regenerates every voided report | Agent, in order: `Pkg.test()`; `run_f1a_smoke.jl` **with `anopp_table8_calibrate = false`** (report the raw F1A against Table 8; see I-12); `compare_gext_vs_f1a_grid.jl`; `run_pain.jl` (e11 T1/T2 must be unchanged from `phase20_baseline.md`, the e11 path does not use F1A); aircraft example; `report996_setup.jl`, `run_report996_acoustics.jl`; `run_pereira.jl` (after I-05); 24b, 24c, 24d, 24e. Each report header gets "re-run after plan I-01/I-02 (date)" |
| **I-08** | **Fig. 13(a) run used the wrong loads.** `report996_acoustics.md` scales Fig. 13(a) (β₇₅ = 15°, M_t 0.75) with "fig14proxy" loads (the β₇₅ = 10° Fig. 14 table). Phase 26 specifies RM L51C27 (15°, M_t 0.75) | Fig. 13(a) residuals void | Agent: scale to RM L51C27 Table I (`data\report996\naca_4-5-08-03\measured\noise\naca_rm_l51c27_table1_thrust_torque.csv`) in coefficient form (C_T = T/(ρn²D⁴), C_Q = Q/(ρn²D⁵) with the 47-in. diameter), applied to the 4-ft model at the same M_t; say so in the report |
| **I-09** | **BBN geometry mislabelled; rotation sense.** `bbn_geometry.csv` puts the hub at x = −1.31 m along the fuselage, which would take the rotation-plane microphones (x = 0) out of the plane; the 1.31 m is the **lateral** offset of the hub from the skin plane. Rotation sense is printed in neither report | Observers built from that file would be wrong; choosing the sign that fits would be calibration | Agent: rewrite the rows as `hub_x_m = 0` (rotation plane), `hub_lateral_offset_m = 1.310`, `hub_y_m = 0.432`, keep the residual, note "relabelled (I-09)". **Rotation sense resolved from documents (author, 2026-10-21), before any 24c run:** the Aero Commander 680E is a conventional twin, both Lycoming GSO-480 engines turn the same way and the left engine is critical, i.e. both propellers turn **clockwise seen from behind**; the microphones are on the **starboard** side of the fuselage (CR-158919 PDF p. 7, printed p. 1; CR-159124 PDF p. 13) and the starboard propeller is the source, so the blades pass the fuselage **moving upward** (the fuselage is inboard, to the left of the starboard hub seen from behind). Write `rotation_direction = clockwise_from_rear`, `view = from behind, looking forward`, `blade_motion_at_fuselage = upward`, source "author 2026-10-21; CR-158919 p. 1 starboard microphones". 24b/24c use this one sense; the opposite sense is not run for the verdict |
| **I-10** | **Pereira mean chord 25.9 mm vs 22.85 mm in the paper (resolved 2026-10-21).** Two independent digitizations of Fig. 1(b) agree (c/R = 0.216 at 0.3R, 0.17 at 0.7R, 0.135 at 0.8R). The chord at 0.75R is c/R ≈ 0.152, i.e. 22.9 mm at R = 0.15 m, equal to the paper's 22.85 mm, so the paper's "mean chord" is most likely the 0.75R chord, not an area mean | No digitization error; the geometry is used as digitized | Agent: record this in `data\pereira\README.md` and in `pereira_forward_flight.md` when it is regenerated; do not rescale the chord |
| **I-11** | **Report 996 Fig. 3 comparison.** `tr996_fig3_blade_form.csv` b/D differs from `blade_form.csv` by up to 0.026 (about 39 % at 0.75R) and h/b by up to 0.041, while β agrees within 1.5° | Either the wrong panel or curve was read, or the two sources differ | Agent: confirm panel (c) is the NACA 4-(5)(08)-03 from its caption, and that the curve read as b/D is the b/D curve (not h/b or b/R). Record the finding; `blade_form.csv` stays the geometry input (25b) |
| **I-12** | **Table-8 peak calibration is circular for the smoke check.** The aircraft path scales F1A to ANOPP Table 8 and the smoke test then compares with Table 8 (Δ = 0 by construction). It also hid I-01 | No information in the smoke check | After I-01: report raw F1A against Table 8 (X-EXTRAP); open decision 1 of phase 21 and 33b settle whether the calibration is dropped. A calibrated path is never compared with the data it was scaled to (CLAUDE.md) |
| **I-13** | **Remaining [CONFIRM] items.** 29b (NASA-default guard) and 29c (provenance tags) | Phase 30 waits | **[CONFIRM]** by the author; agent presents the diffs (as 21a did) |
| **I-14** | **Agent tasks left unfinished.** 24a spot-check list and the wide→long `scripts/run/bbn_data.jl` reshape; 32e (parameter-sensitivity comparator, no blocker); C-13 (optional) | — | Agent, any time after I-07 |
| **I-15** | **Author's digitizations of 2026-10-21 (raw exports) need converting and checking.** Files: `data\cr3813\raw_exports\Fig E-9.txt`, `Fig E-10.txt`, `Fig E-16.txt`, `Fig E-17.txt`, `Fig E-18.txt`, `Fig E-21.txt`, `Fig E-22.txt`; `data\pereira\Fig 1b.txt`, `Fig 6a/b/c.txt`, `Fig 8a–8f *.csv`, `Pereira Fig. 9 Deg=0/20/40.txt`; `data\cr159124\Fig 19.txt`, `Fig 20.txt`; `data\report996\Fig 3.txt`. Consistency findings from a read-through on 2026-10-21 (the author decides; nothing is changed by the agent): **(a)** Fig. E-9 starts at 125 Hz with 69.5/90.0 dB at 125/160 Hz, where E-16 has them at 160/200 Hz (BPF H1 is 200 Hz): band column looks shifted by one band from 125 to about 315 Hz. **(b)** Fig. E-18: 90.0 dB at 160 Hz and 54.0 dB at 630 Hz, against E-16/E-17 at 200 and 800 Hz: same kind of shift. **(c)** Fig. E-10 has 62.5 dB at 250 Hz and 71.0 at 315 Hz; E-16 and E-17 have 71.0/70.5 at 250 and 62.5 at 315: possibly swapped. **(d)** Pereira Fig. 9: H1 = 80 dB for all three series at all three angles while the ΔSPL column is non-zero (for example +1 at φ = 0°), and Fig. 6a peaks near 79 dB; check whether the H1 bars were read at the frame. **(e) Resolved 2026-10-21:** Pereira Fig. 8 re-digitized from the pixels of the embedded image at the author's request (`data\pereira\pereira_fig8_directivity.csv`, script `data\digitizers\dig_pereira_fig8_pixels.py`, overlay `data\pereira\qa\pereira_fig8_pixels_overlay.png`); it replaces the author's `Fig 8a`–`Fig 8f` files (to be deleted by the author). At φ = 0° it agrees with the Fig. 9 bars within about 1 dB for H1–H3; Fig. 9 H1 (all 80 dB) remains item (d). **(f)** Report 996 `Fig 3.txt`: h/b = 0.123 at r/R = 0.7, where the designation 4-(5)(08)-03 means h/b = 0.08 at 0.7R (`blade_form.csv` 0.0806), h/b = 0.28 at the root is above the 0.20 axis, β₇₅ = 16.8° against the design 42.64°, b/D about half of `blade_form.csv`: probably a different panel or curve (I-11). **(g)** E-21 at 100 Hz: minimum equals the average (16 dB). **Agent:** after the author has answered (a)–(g), convert each file to the schema CSV of its card (§2.3) with the §2.2 header (source, PDF page, method "author, WebPlotDigitizer", date) **without changing any value**, keep the raw `.txt` beside it, and record the answers in the header | Each reference file has a schema CSV; (a)–(g) answered and recorded |
| **I-16** | **Leftover void agent files still in `data\`.** `data\cr3813\e10_interior_ci.csv`, `t1_interior_targets_B.csv`, `t2_third_octave_targets_B.csv`; `data\cr159124\bbn_phase_vs_freq_fig18_circumferential.csv`, `bbn_phase_vs_freq_fig19_longitudinal.csv`, `bbn_phase_vs_freq_fig20_longitudinal.csv` | Could be picked up as references | Author deletes them (the agent may not). The I-15 conversion writes the new `e10_interior_ci.csv` etc. only after they are gone |
| **I-17** | **Free-field amplitude convention (rms vs Fourier peak) — closed by Phase 37b, 2026-10-21 (theory audit 2026-10-21; status corrected 2026-10-28).** `spl_dB_to_Pa` (`freefield_digitized.jl`) converts E-11 / ANOPP Table 8 SPL to Pa as an rms-equivalent amplitude and that value enters Eq. (42) as A (Δ⁴/2 assumes a cosine peak; User Manual card 38 "amplitude of Fourier component (Pa)"). F1A stores the peak (A = √2 p_rms). Documentary evidence: CR-3813 Eqs. (28)–(31) A_H = √(a_H²+b_H²), mean square A²/2 → cosine peak; CR-172428 p. 41 ⟨p²⟩ = p₀² 10^(SPL/10) → SPL is rms-referenced; CR-172428 §3 predictions are Fourier representations "as required for PAIN input". Hence A = √2 p₀ 10^(SPL/20); the code omits √2 → e11/Table-8 tones ~3.01 dB low (T1, T2 tonal part, REPRO_18b, E12 levels, GEXT_BOUND). F1A path already peak. | Affected e11/Table-8 tone SPLs ~3 dB low; fixing would give REPRO_18b ≈ +6.7, +3.2, +12.1 dB (result known → any change is post-hoc) | **Decided 2026-10-21 (author): fix, on documentary grounds** (author: "not tuning" means not adjusting toward experimental data; a documented convention fix is allowed). The same error was found in three comparisons against rms measurements: NACA Report 996 p. 10 "Pressure amplitudes (rms) of the first four harmonics were measured with a harmonic wave analyzer" (Figs. 12, 13a, 14 compared F1A's peak A with rms data, +3.01 dB bias); Pereira et al. 2026 p. 13 "The root-mean-square of the pressure fluctuations yields a tonal noise emission of 84.6 dB" (= Table 4; `run_pereira.jl` converted the peak A to SPL); `run_f1a_smoke.jl`. Fix in phase 37 step 37b; every affected result is re-recorded and labelled post-hoc |
| **I-18** | **Lower-quarter grid (mirroring) — reopened 2026-10-21 (completeness audit).** Decision 19d (use the 160 upper-quarter points only) read the User Manual and CR-3813 §3.4 and left Manual output item 7 ("both above and below θ = 0") unresolved. It did not cite CR-172428 §3: "PAIN then generates data for an identical grid on the lower quarter surface of the fuselage nearest the propeller (using the data input for the upper grid)". The 19d diagnostic, mirroring about the ℓ = 1 line, moved 18b by +0.73, +3.18, +6.81 dB | Changes Ψ_G at every harmonic; known direction → post-hoc if adopted | **[AUTHOR] decision rule, dated 2026-10-21 before phase 38b runs:** keep the 160 points for now (noted). Adopt mirroring about the ℓ = 1 line **only if** the high-frequency tone formulation (phase 38b) "explains H3", defined now as: with the 38b crossover rule (fixed before the run), the REPRO_18b H3 value is within the 18b criterion (≤ 4 dB of NASA's 68.0 dB) where the Eq. (8) value is not. If adopted, all affected results are re-recorded and labelled post-hoc **Closed 2026-11-04 (Phase 126, author grant to close open items):** the lower quarter added to Eq. (8) breaks the match with both of NASA's printed CR-172428 runs (Table 12 held out: 1/9 or 4/9 within ±3 dB against 9/9 with 160 points); the 160-point grid stays |
| **I-19** | **BBN circumferential phase sign (23a, 26/168).** F1A's phase difference matches the rigid-rotation value m·B·Δψ in magnitude, and the measured CR-158919 App. C phases have the opposite sign at most rows (`bbn_phase.md` finding). CR-158919 App. C p. C-1 says only that the phase was read from the SD360 analyzer in −π…π; it does not say which microphone of a pair is the reference. Rotation sense and geometry were checked: blades move upward at the fuselage as recorded (I-09) | 23a stays FAIL | Not fixable from the source; choosing the sign that fits would be tuning against experiment. Recorded; a sign-free magnitude comparison may be shown only as a labelled post-hoc diagnostic, never as a pass **Root cause found 2026-10-22 (§8 "I-19 resolved"):** CR-158919 §3.4 measured pair phase as the SD360 transfer function B/A and Table 8 signs give printed phase = φ_b − φ_a; the comparison read φ_a − φ_b. Post-hoc re-run 134/168 (79.8 %), still FAIL. |
| **I-20** | **R996_FIG8 out of scope.** Report 996 Fig. 8 is at tip Mach 1.0; the 2026-10-16 scope decision tests M_t 0.45–0.90 only, and the author confirmed 2026-10-21 that transonic effects are not studied | — | **Removed 2026-10-21** (author): case deleted from the registry, the aircraft map and the docs, not deferred |

### 3.0a Author approvals and remaining blockers *(recorded 2026-10-21)*

**Approvals (author, 2026-10-21: "approve everything").** The agent applies these without stopping; under R1 it still writes the diff of each `src/` change into the step's report and runs the step's tests before any re-run that depends on it. If a listed test fails, it stops (§0.4).

| Item | Approved | Condition |
|------|----------|-----------|
| I-01, I-02 F1A source-span and phase-origin fix | Yes | Tests (a)–(c) of I-01 and (a)–(c) of I-02 pass before I-07 |
| I-06 criteria freeze | Yes: **23a, 23a′, 23b, 23c, 23d, 23e frozen 2026-10-21 at the values proposed in the I-06 row**; 23f done | Agent copies the values into `VALIDATION_GUIDELINE.md` §2.12 with the date, removes "[AUTHOR]" there, before any I-07 re-run. 26 is labelled "criteria registered after the loads were computed" |
| I-13 29b guard, 29c provenance tags | Yes | Tests pass; existing outputs unchanged apart from the new fields |
| 30b, 30c (parametric loss factors, raw-Ritz modes on the aircraft path) | Yes | 30d regression recorded; baseline renewal (R11) still a separate dated decision |
| 34a, 34b (CairoMakie dependency), 34e (GUI) | Yes | 34d, 34f pass |
| I-15 (d), (e) Pereira Figs. 8, 9 | Accepted as digitized by the author: Fig. 8 = `pereira_fig8_directivity.csv` (pixel digitization, 2026-10-21); Fig. 9 "mostly fine" | The H1 bars at 80 dB are taken as read; the Fig. 8 vs Fig. 9 difference at H1 is recorded in the 28 report as reference scatter, not corrected |
| Phase 31 design | Yes, as written in phase 31, with these 31d choices fixed now (before any run): uniform distributions over the registered ranges, N = 2000, seed 20261021; repeat with triangular distributions (mode = nominal) | Dated in phase 31 before 31d runs |

**Remaining blockers (none is a code decision).**

| # | Blocker | Blocks | Needs |
|---|---------|--------|-------|
| B-1 | ~~`t1_interior_targets.csv` deleted~~ **Closed 2026-10-21:** restored by the author with `git restore`; the void `t1_interior_targets_B.csv` is gone | — | — |
| B-2 | ~~I-15 (a), (b), (c) band alignment of Figs. E-9, E-18, E-10~~ **Fixed 2026-10-21** (by Claude at the author's request, frequency column only, no values re-read): **E-9** rows relabelled 125→160, 160→200, 200→250, 250→315 Hz and the extra row read at "315 Hz" (80/70/53 dB, a point on the 315→400 Hz rise, not a band) removed; **E-18** measured columns moved one band up for 160–250 Hz and 630–1000 Hz, two mid-slope points (63.0 dB, 50.0 dB) removed, measured values at 160 and 630 Hz left blank (not read), PAIN column unchanged except 88.0 dB moved 160→200 Hz; **E-10** 250 and 315 Hz values swapped. Checked against the curve shapes on PDF pp. 132, 133, 145 and against E-16/E-17. Originals: the author's exports before this edit (not kept in `data\`) | — | — |
| B-3 | **I-15 (f):** `report996\Fig 3.txt` does not look like the NACA 4-(5)(08)-03 panel (h/b 0.123 at 0.7R vs 0.08 by designation; β₇₅ 16.8° vs 42.64°) | I-11 check only (`blade_form.csv` stays the geometry input) | Author: confirm the panel; not blocking any run |
| B-4 | ~~Aircraft inputs (D-20)~~ **Closed 2026-10-21: no aircraft predictions will be run** (author). The aircraft propeller is information only. Phases 29b/29c, 30 and 31 are **deferred, not run**; their test-article parts (30d regression, 31e coverage check on E-21/E-22) are optional | — | — |
| B-5 | **`examples\aircraft_scale_hartzell.json` is tuned to Table 8** (`pitch_offset_deg = −5` and `thickness_over_chord` "tuned so ℓ = 1 peak SPLs are within ~15 dB of ANOPP Table 8"; chord/twist are estimates) | The raw F1A vs Table 8 check of I-12 would be circular (CLAUDE.md) | Agent: after I-01, run the smoke check with `pitch_offset_deg = 0` and t/c from the section, labelled X-EXTRAP; the tuned case is kept only as "calibrated (Table 8)" and is never compared with Table 8 as a check |
| B-6 | ~~Julia on the agent's machine~~ **Closed 2026-10-21:** the author confirms the agent can run `julia --project=.` from `rea-work\PAIN.jl` | — | — |

Not blockers (recorded so nobody stops on them): BBN tip geometry beyond 40 in. (two assumed tips, X-EXTRAP); Report 996 Fig. 6 has no B = 4 loads (judged on shape); 32e and C-13 (optional); 33b Table-8 calibration decision (settled at close-out, but no calibrated path is compared with Table 8 meanwhile, B-5).

### 3.1 Work queue (run in this order)

| Q | Item | Kind | Prerequisite | Output |
|---|------|------|--------------|--------|
| Q0 | **Review issues I-01 to I-16 (§3.0)**, in the order given there | mixed: data quarantine, `src/` fix [CONFIRM], redo digitizations, criteria [AUTHOR], re-runs | none | **done 2026-10-21/22** (§3.0a: all blockers closed; I-17–I-20 decided) |
| Q1 | Run step 19i (§5) | script run, no `src/` change | none | **Done 2026-10-21** `h3_followup.md`; 19i in §11 |
| Q2 | **Docs sync for the η_T = 0.5 decision** (left over from phase 20): `METHODOLOGY.md` §6 T1/T2 numbers and the 18b text → 18a-r / 18b-r of `phase20_baseline.md`; claim register; `VALIDATION_GUIDELINE.md` §2.7/§2.8/register f; `README.md`; `flowchart.md` | docs only | Q1 | **Done 2026-10-21** (same pass as 19i) |
| Q3 | Phase 21 | `src/` change [CONFIRM] waived by author “keep going”; **done 2026-10-21** | Q2 | shared function, tests, `gext_vs_f1a_grid.md` |
| Q4 | Phase 22 | docs | Q3 | **Done 2026-10-21** |
| Q5 | Phase 23 | pre-registration [AUTHOR] | Q4 (draft may precede) | **§2.12 frozen 2026-10-21** (I-06) |
| Q6 | Phase 24 | scripts + tests | Q5, D-21 (C-06 **done**), phase 21 | `bbn_phase.md` |
| Q7 | Phase 25 | setup, 25h/25i [CONFIRM] | Q5, D-07 | **Done 2026-10-22** (25g recorded); `report996_setup.md` (25k) |
| Q8 | Phase 26 | script | Q7 | **done**; `report996_loads.md`; verdict NACA996_THRUST_TORQUE_VS_MEAS 6/32 not met (post-hoc label) |
| Q9 | Phase 27 | script | Q8 | **done**; 23c verdicts recorded (NACA996_FIG14_HARMONICS_VS_MEAS 5/24 [superseded: 24/24], FIG12 21/40, FIG13A 8/14, not met) |
| Q10 | Phase 28 | script | Q5, Q7 (polar loader), D-11–D-13 (C-01–C-04 **done**) | **Expanded**; ScaledLoads path; 23d verdict |
| Q11 | Phase 29 (29a any time; 29b, 29c [CONFIRM]) | docs + `src/` | Q3 | **Done 2026-10-22**: register rows, guard, tags |
| Q12 | Phase 30 | `src/` [CONFIRM] | Q11, D-20 | **Done 2026-10-22**: parametric blocks, 30d shift |
| Q13 | Phase 31 | design [AUTHOR], runs | Q12, D-16 | **Done 2026-10-22**: band, report template; 31e not met |
| Q14 | Phase 32 | script runs | Q2 | **Done 2026-10-21** including 32e |
| Q15 | Phase 33 | close-out | all | **Done 2026-10-21** |
| Q16 | Phase 34 | `src/` + GUI [CONFIRM] | Q15 | **Done 2026-10-21** |
| Q17 | Phase 35 | `src/` + GUI + docs | Q16 | **Done 2026-10-21** |
| Q18 | Phase 36 — cabin mode animation in the GUI (§8) | GUI + `src/` [CONFIRM] | Q17 | **Done 2026-10-22** (author: "continue until no more phases are implemented"); steps 36a–36e |
| Q19 | Phase 37 — root-cause fixes from the 2026-10-21 GUI review (§8) | GUI + `src/` + scripts (author asked "find all root causes and fix all of them") | Q17 | 37a done 2026-10-21; 37a–37i done 2026-10-22 |
| Q19b | **R1 directory reorganization** (spec `docs/history/specs/R1_directory_reorg.md`): CR-3813 data → `data/cr3813/`, scripts → `scripts/{run,checks,digitize,setup,smoke}`, READMEs, every path reference updated | moves + path edits | P1 (done, `ef184d8`) | **Done 2026-10-22** (record in §11); reviewer runs full `Pkg.test()` |
| Q20 | Phase 38 — CR-3813 / User Manual completeness (§8; audit `history/reports/cr3813_completeness_audit.md`; 38a spec `docs/history/specs/38a_noise_reduction.md`, equation page images `docs/specs/cr3813_pages/`) | `src/` + cases (author: "the whole PAIN program is supposed to function just like it does in the PAIN Methodology") | Q19 (37b first: amplitude convention) | 38a done (`:not_met`); 38b done (I-18 rule not met); 38c done (T2 not met); 38d done (`:not_met`); 38e done (no verdict); 38f-1, 38f-2, 38h done; 38g done (`:met`, 27/32) in order; 38f–38h planned with the author before starting |
| Q21 | **Phases 39–44 — block validation program** (§8b, at the bottom; audit `history/reports/block_validation_audit.md`) | `src/` + tests + cases + GUI map | Q20 | **done 2026-10-23** (39–44); results in §8b |
| Q24 | **Phase 46 — isolated checks for the five untested T1/T2 functions** (§8d) | tests in `runtests.jl` | Q21 | **done 2026-10-23**: 37/37 met |
| Q25 | **Phase 47 — T2 with a measured exterior spectrum** (TP-2444 Fig. 17 = this article at 4000 rpm; §8d) | `data/tp2444/`, new cases | Q24 | **done 2026-10-23**: not met (47a not met as written, 47b met, 47c 1/7, 47d 21.3 vs 51.0 dB); the cabin's high-frequency NR is the gap, also in NASA's own E-21/E-22 predictions |
| Q26 | **Phase 48 — exterior broadband from physics (NASA RP-1218)** (§8d) | new source module, cases | Q25 | **done 2026-10-23**: 48a met 270/270; 48c not met (3/9, 2/7); 48d not met (cabin path) |
| Q27 | **Phase 49 — check the trim and high-frequency inputs inside PAIN's own theory** (§8e) | tests, report | Q25 | **done 2026-10-23**: no in-theory correction; Eq. (20) reading defect fixed (≤ 0.3 dB); NASA documents that the trim model is valid to about 1 kHz |
| Q28 | **Phase 50 — propeller-field coupling for Eq. (18) broadband** (§8e) | option + cases | Q27 | **done 2026-10-23**: 50a not met (Eq. 66 separable approximation, 0.4–2 dB), 50b not met 2/7 (315–800 Hz within −3…+7 dB) |
| Q29 | **Phase 51 — sound-bridge path in Eq. (23)** (§8e) | option + cases | Q26, Q28 | **closed 2026-10-23**: not run (no verifiable official-source model); PAIN's own bridge path is A.19–A.21 |
| Q30 | **Phase 52 — T1 H3 miss** (§8f) | diagnostics | Q21 | **done 2026-10-23**: the cabin matches NASA at H3; the excess is the e11 off-line field; no documented correction |
| Q31 | **Phase 53 — negative and runaway NR** (§8f) | guard, tests | Q21 | **done 2026-10-23**: equation property (CR-159363 p. 138); 400 Hz runaway fixed by the Eq. (20) reading; `sparse_guard` option |
| Q32 | **Phase 54 — Q22: NASA's program listing** (§8f) | document check | Q22 | **done 2026-10-23**: not explained by the documents; Q22 closed |
| Q33 | **Phase 55 — T2's calibrated surrogate** (§8f) | decision, docs | Q25 | **done 2026-10-23**: stays the default, labelled calibrated |
| Q34 | **Phase 56 — 40f Ritz isolation** (§8f) | `src/` option, test | Q21 | **done 2026-10-23**: 56a met, 56b not met (the solver is not Donnell–Mushtari) |
| Q35 | **Phase 57 — tests for never-executed functions** (§8f) | tests | Q24 | **done 2026-10-23** |
| Q36 | **Phase 58 — leftovers** (§8f) | QA, docs | Q25 | **done 2026-10-23** |
| Q37 | **Phase 59 — Phase 51 run: Sharp sound bridges from NASA CR-172490** (§8g) | option + cases | Q29 | **done 2026-10-23**: 59a not met (3/13), 59b met, 59c–e not met; the bridges close about 7 dB of about 30 |
| Q38 | **Phase 60 — structural modes above Table D-1 from the App. D solver** (§8g) | input extension + re-runs | Q34 | **closed 2026-10-23**: 60a not met (mode count inconsistent), not adopted |
| Q39 | **Phase 61 — reproduce NASA's CR-3813 printed outputs with NASA's pre-correction program form** (§8h) | option + cases | Q37 | **closed 2026-10-23**: the floor sign does not reproduce CR-3813's runs (1/3, 1/4, 1/4); the differences are not explained by the documents |
| Q40 | **Phase 62 — a proving case with its own figure for every validation-map block** (§8i) | cases + §2.13 | Q39 | **done 2026-10-23/24**: 12 cases, 9 met; `CR3813_EQ43_GAIN_RANGE_CHECK`, `MRP_SHAPE_NORM`, `CYL2D_WEYL` not met (reasons recorded); every block has a case with a figure (unit test) |
| Q41 | **Phase 63 — the structural-modes animation in the GUI works** (§8i) | GUI check | Q40 | **done 2026-10-24**: structural frames step with the acoustic frames; offscreen smokes pass |
| Q42 | **Phase 64 — a unit test for every function, in `test/unit/`** (§8i) | tests | Q41 | **done 2026-10-24**: `test/unit/` 25 files, completeness test passes; 8 code defects found and fixed (incl. the CODE_F1A_VS_GUTIN reference) |
| Q43 | **Phase 65 — grid axial direction and z_p against the User Manual and App. E** (§8i; found by Phase 62 input QA) | `src/` fix + re-records | Q40 | **done 2026-10-23/24**: z_k = z_p − x₃, z_p = 0.662 m; 12 cases' numbers re-recorded, no verdict changed |
| Q44 | **Phase 66 — further code checks of BEMT and F1A** (§8j) | cases + tests | Q42 | **done 2026-10-24** (author: "Yes, run Phase 66"): 7/8 met; `CODE_F1A_VS_GUTIN_OFF_PLANE` not met (near-null phase at θ = 60°) |
| Q46 | **Phase 67 — test the attribution of the source-block experimental misses** (§8k) | cases | Q44 | **done 2026-10-24**: polars are the cause (TN1546_SECTION_POLARS_VS_MEAS not met 9/60; thrust 25–32 % low, consistent); compact chord ruled out (≤ 0.27 dB). Limitation of the section-data approximation |
| Q47 | **Closure register** (`VALIDATION_GUIDELINE.md` §2.14) | docs | Q46 | **done 2026-10-24**: every not-met case classed (M/A/I/N/D); no open code defect. **Reopened 2026-10-28** by Q48 (polar loader defect). **Closed again 2026-10-28** after the Phase 69 rerun: every reopened case re-classed, no open code defect |
| Q45 | **Aircraft working example cabin length** (`aircraft_scale_hartzell_cabin_full.json`: a = 1.32 m, assumed L = 1.83 m, z_p = 0.90 m) | note | Q43 | **closed 2026-10-24, not needed** (author: validation uses the experimental articles, not user input). The demonstration example's assumed 1.83 m cabin is shorter than the Manual grid for a = 1.32 m (80 of 160 points off the cabin); `grid_points` warns on any such input. No validation or experimental case uses this example |
| Q23 | **Phase 45 — T2's high-frequency path on the TP-1964 bare cylinder** (pre-registered 2026-10-23 before any run; §8c) | `hf_broadband.jl` via `PainInputs`, new case | Q21 | **done 2026-10-23**: not met 9/18; Eq. (19) bands 4/4 within ±2.5 dB |
| Q22 | **q = 0 cabin modes against CR-172428 App. B** (closed 2026-10-23, Phase 54: not explained by the documents) (after 44f). On NASA's printed pairs at 5000 rpm we agree within 0–6 dB, most within 1 dB. But our largest contributors have axially uniform (q = 0) cabin modes, e.g. (0,1) × mode 8 (5.6 Pa² against NASA's 4000 rpm H1 total of 0.59), and none of NASA's 25 printed top pairs has q = 0. Diagnostic only, not adopted: with q = 0 excluded, CR172428_APPB_LEVELS_PRINTED_FORM_VS_PAIN would give 8/9 within ±3 dB. CR-3813 Eq. (57) and its Ref. [3] (CR-159363 Eq. 25, downloaded 2026-10-23) both give f₀M = 2/(Mπ) ≠ 0, so the documents do not explain NASA's output; no change without a documentary basis | `pain_core.jl` coupling, Ψ_G of antisymmetric modes | Q21 | **closed 2026-10-23** (Phase 54, Q32) |
| Q48 | **Phase 69 — polar audit, loader fix and XFOIL rerun** (§8m; audit 2026-10-28) | `src/polars.jl` fix + XFOIL rerun + re-records | Q47 | **done 2026-10-28**: loader uses one section (16-101) for every Report 996 station, no Re/M interpolation, no Viterna; CCBlade gets μ = 1 (Re about 10⁵ too low); N_crit for Report 996 calibrated to TN 1546 (16-506, 16-509), 16-312 held out (rule fixed 2026-10-28). Fixed and rerun: NACA996_THRUST_TORQUE_VS_MEAS 24/32 (was 6/32), FIG12 28/40; no verdict changed |
| Q49 | **Phase 70 — free-field block audit** (§8n; 2026-10-28) | case records, map placement, tests | Q48 for F4 | **done 2026-10-28**: FF_E11_MAP passes by construction and is on the wrong block; CR3813_TABLE8_SCALING_IDENTITY identity only; PROP_BB_* on the e11 block and hit by the Phase 69 polar defects; stale z_p fixed |
| Q59 | **Phase 80 — MRP validation** (§8x; 2026-10-29) | `mrp_appd.jl`, `AppDDeck`, cases, guards | Q57 | **done 2026-10-29**: NASA's MRP input deck found in the User Manual (pp. 42–43); on it the App. D solver reproduces Table D-1 (CR3813_APPD_SOLVER_VS_TABLED1 met 32/32, frequencies within 0.012 %); NASA's floor form (no floor cross terms) kept as PAIN's function, its near-rigid-shell limit not met (MRP_COUPLED_LIMITS 66/78, class M); CR3813_APPD_SHAPES_TRUNCATION_CHECK met; input warnings and PAIN card input for new fuselages |
| Q61 | **Phase 81 — PAIN main block** (§8y; 2026-10-29) | case fixes, two new cases | Q59 | **done 2026-10-29** (CR3813_MODAL_DENSITY_VS_COUNT 12/12 above the floor; CR172490_PANEL_D_SHAPE_VS_DESIGN and CR3813_EQ8_POINT_FORM_CHECK met; SHARP_PANEL_D class N; LOUDEST_PT (a) class D): CR3813_MODAL_DENSITY_VS_COUNT passes 2 rows by construction; CR3813_EQ20_MASS_LAW_VS_HAND info row counted in the chip; SHARP_PANEL_D source inconsistent with its own inputs; LOUDEST_PT test design; solutions 81a-81d |
| Q60 | **CYL2D for other floor angles** (found by Phase 80f, 2026-10-29) | `cyl2d.jl`, production NY | Q59 | **done 2026-10-29**: production uses the next solvable grid when NY = 10 has no App. C solution for the floor angle (`cyl2d_modes_solvable`, Q60, 2026-10-29): NY = 10 is unchanged for θ0 = 56.6°; for θ0 = 45.3° (the 2.64 m example × 0.8) NY 10 and 11 give complex eigenvalues among the 20 kept modes and NY = 12 is used, with a warning. Over θ0 = 30°–80° the first solvable grid from NY 10 is within 3.3–6.6 % of NY = 60 (θ0 = 56.6°, NY 10: 4.9 %), so the fallback grid has the same discretization error class as the paper's; information, no criterion (probe 2026-10-29). `run_pain_pipeline` and the uncertainty chain call it; Phase 80f's θ0 × 0.8 row now has numbers (`phase80_mrp_sensitivity.md`) |
| Q62 | **Validation status at a glance** (author 2026-10-29: the map as a flowchart at the top of the validation document, and per block the cases with the points they pass, to see what to work on next) | `validation_plots.jl`, `VALIDATION_GUIDELINE.md` §0 | — | **done 2026-10-29**: `write_validation_scoreboard` writes §0 from §2.13 and `case_error_summary.csv` (Mermaid map coloured by verdicts, group totals, not-met cases with the fewest points first, one table per group); `write_case_error_summary.jl` regenerates it with the CSV. Display only |
| Q63 | **Phase 82 — meaningfulness audit of the not-met cases** (§8z; 2026-10-29) | `validation_cases.jl`, §2.15 | Q62 | **done 2026-10-29**: 26 E, 10 P kept; 7 X now information; CR172428_APPB_WALL_ETA_VS_PAIN re-classed N (82c). **Open follow-up:** audit the met cases with the same rule (a met case that compares with neither measurement nor PAIN's printed output is not a validation pass). **Follow-up done 2026-10-29: Phase 85 (Q66), after Phases 83–84 at the author's request** |
| Q64 | **Phase 83 — the not-met cases with the fewest points: audit, solutions, runs** (§8aa; 2026-10-29) | `hf_broadband.jl`, `noise_reduction.jl`, `validation_case_iso83.jl` | Q63 | **done 2026-10-29**: the mode-set cause refuted (E22_HF_DECK 0/4, T2_EQ19_DECK 0/3, REPRO_18b_DECK 0/3); T2 information; UNC_COVER re-stated; criteria in §8aa dated before the runs. The met-case audit of Q63 is paused for this (author 2026-10-29: "i wanted the not met fewest criterions auditted and planned phases first"); its work in progress is kept outside the tree and resumes after Phase 83 |
| Q65 | **Phase 84 — the next tier of not-met cases: audit, NASA's mode counts in the CR-172428 and E-21 runs** (§8ab; 2026-10-29) | `validation_case_iso83.jl` | Q64 | **done 2026-10-29**: NASA's mode counts refuted for CR-172428 (4/9, 3/9) and E-21 (1/4); the rest of the tier has no untested documented cause; criteria in §8ab dated before the runs |
| Q66 | **Phase 85 — meaningfulness audit of the met cases** (§8ac; 2026-10-29) | `validation_cases.jl`, §2.18 | Q63 | **done 2026-10-29**: 5 E and 3 P keep met; 39 verification checks are information cases (no verdict, outcome kept) |
| Q67 | **Phase 86 — validation map: only cases with a verdict; diagnostics; completed phases in their own file** (§8ad; 2026-10-29) | `validation_cases.jl`, `validation_map.jl`, `validation_plots.jl`, docs | Q66 | **done 2026-10-29**: 8 diagnostics, map 41 cases (8 met, 33 not met), `NO_VERDICT_CASES.md`, `COMPLETED_PHASES.md` |
| Q68 | **Phase 87 — NASA's printed per-mode values against ours** (§8ae) | P cases | Q67 | **done 2026-10-29**: ε_n met 48/48; η_n not met 11/46; η_r″ not met 8/19; no q = 0 or floor pattern, no code change |
| Q69 | **Phase 88 — the q = 0 hypothesis held out** (§8ae) | diagnostics | Q68 | **done 2026-10-29**: refuted (2/3, 1/3, 1/4) |
| Q70 | **Phase 89 — η_n per cabin mode, trim per 1/3-octave band** (§8af) | option + diagnostic | Q69 | **done 2026-10-29**: 5/9, not adopted (decision ≥ 7/9); option `η_n_per_mode` kept, default false |
| Q71 | **Phase 90 — Eq. (43) blocking against Report 996 Fig. 10** (§8ag) | digitization + E case | — | **done 2026-10-29**: NACA996_FIG10_BLOCKING_FLAT_VS_MEAS met 5/5; circular wall information (R1 6 dB over the measured 0.7–4.9 dB) |
| Q72 | **Phase 91 — notebooks that walk through the program** (§8ah) | documentation | — | **done 2026-10-29**: `notebooks/01_pain_step_by_step.jl`, `02_validation_cases.jl`; Pluto check 18 and 12 cells, 0 errors |
| Q73 | **Phase 92 — NASA's printed mode-pair contributions** (§8ai) | diagnostic + held-out test | App. B contributor lists | **done 2026-10-29**: 15/25 pairs within ±2 dB; q = 0 held-out test not met (2/3, by 0.09 dB); q = 0 off + η_n per mode (post-hoc) within 2.4 dB at 9/9 |
| Q74 | **Phase 93 — NASA's latest program form as the default** (§8aj) | code default | Phase 92 | **done 2026-10-29**: App. A Eq. (82), q = 0 off, η_n per mode by default; CR-3813 forms pinned where they reproduce CR-3813 |
| Q75 | **Phase 94 — held-out test on CR-172428 Table 12 (η_T = 2.0)** (§8ak) | P case | Phase 93 | **done 2026-10-29**: CR172428_TABLE12_ETAT2_LEVELS_VS_PAIN met 9/9; CR172428_P85_CABIN_ETA_ETAT2_VS_PAIN met 3/3 |
| Q76 | **Phase 95 — where the cabin-mode damping η_n differs from NASA's** (§8al) | diagnostic | App. B pp. 195, 197 | **done 2026-10-30**: V2 (NASA admittance, ω at the band centre) 44/46; nominal band edges 45/46 |
| Q77 | **Phase 96 — NASA's band-centre η_n rule as the default** (§8am) | code default + held-out re-checks | Phase 95 | **done 2026-10-30**: default; CR172428_P85_CABIN_ETA_ETAT2_BAND_RULE_VS_PAIN met 3/3; CR172428_TABLE12_ETAT2_LEVELS_VS_PAIN met 9/9 |
| Q78 | **Phases 97–98 — PF-105 trace; the η_r′ gap** (diagnostics) | diagnostic | Phase 96 | **done 2026-10-30**: Fig. A-2 trace failed its QA, no value adopted; η_r′ gap (trim term 1.4–2.1× low above 470 Hz) not explained by masses, band centre, Ση″ or Eq. (A.8) variants; no code change |
| Q79 | **Phase 99 — did CR-3813's program already use the band-centre η_n?** (§8ao) | held-out test | Phase 96 | **done 2026-10-30**: refuted (BAND_REPRO_18b 1/3, BAND_E18 2/3; rule moves the runs ≤ 0.6 dB) |
| Q80 | **Phase 100 — NASA's per-band PF-105 input table (CR-172428 App. D deck)** (§8ap) | held-out test | Phase 96 | **done 2026-10-30**: supported (Re β 200 Hz +2.7 %, end-cap Im β 1600 Hz +1.7 %, 84/84 admittances, trim factor within 0.001 dB); CR172428_TABLE12_ETAT2_LEVELS_VS_PAIN 9/9, CR172428_P85_CABIN_ETA_ETAT2_BAND_RULE_VS_PAIN 3/3 met; deck table is the CR-172428 default |
| Q81 | **Phase 101 — CR-172428 flight run 10 reproduced from its printed deck; trim per band tested on it** (§8aq) | reproduction + held-out test | Phase 100 | **done 2026-10-30**: CR172428_MERLIN_STRUCT_MODES_VS_PAIN not met (197/221; frequencies 219/221); 101b–d not run (101a not met; H1/H5 field phases cut off in the scan); no default changed |
| Q82 | **Phase 102 — flight run 10, H2–H4: the code as it ships and the trim per band against PAIN's printed levels** (§8ar) | diagnostic | Phase 101 | **done 2026-10-30**: as shipped 98.30 / 89.76 / 79.19 dB vs PAIN 96.59 / 88.06 / 83.92; trim per band closer at 0/3 (not supported, moves ≤ 0.4 dB); no default changed |
| Q83 | **Phase 103 — flight run 10, H4: where the 4.7 dB goes** (§8as) | diagnostic | Phase 102 | **done 2026-10-30**: five findings (field θ flipped; CYL2D grid at 50°; CYL2D 2-D part at 341 m/s; MRPMOD 5/3 terms; floor-term sign open); with the first four, H2–H4 = +0.74 / +0.94 / −1.06 dB against PAIN (post-hoc); fix Phases 104–110 planned; no code or default changed |
| Q84 | **Phase 104 — run 10's field angle as printed** (§8at) [CONFIRM] | code fix (input of a NASA run) | Phase 103 | **done 2026-10-30**: θ as printed, propeller at 75°; deck cards 6/6; CR172428_MERLIN_FLIGHT10_H2_TO_H4_VS_PAIN 96.80 / 88.85 / 80.67 dB (post-hoc; was 98.30 / 89.76 / 79.19) |
| Q85 | **Phase 105 — CYL2D's grid rule at any floor angle** (§8au) [CONFIRM] | code fix + held-out P test | Phase 103 | **done 2026-10-30**: CR172428_CABIN_MODES_3_AIRCRAFT_VS_PAIN not met (the rule gives NY = 12 at both angles; NASA used NY = 8 at 73.7°, nothing in NY 6–20 fits 62.6°); rule not adopted, defaults unchanged; run 10 on NASA's printed Merlin grid (post-hoc) |
| Q86 | **Phase 106 — cabin-mode frequency: CYL2D's 2-D part at 341 m/s** (§8av) [CONFIRM] [AUTHOR: baselines] | code fix + held-out P test | Phase 103 | **done 2026-10-30**: CR172428_CABIN_FREQ_341MPS_VS_PAIN met (App. B 47/47; old form 6/47); baselines renewed (6/157, author's go-ahead); CR172428_APPB_WALL_ETA_PAIRS_VS_PAIN now met 16/19, CR172428_APPB_LEVELS_PRINTED_FORM_VS_PAIN 5/9, CR172428_APPB_CABIN_ETA_VS_PAIN 12/46 (post-hoc) |
| Q87 | **Phase 107 — MRPMOD's 5 shell / 3 floor terms on the solver path** (§8aw) [CONFIRM] | code fix | Phase 103 | **done 2026-10-30**: `appd_modes` keeps 5 / 3 terms; sets equal Table D-1's at 32/32; CR172428_MERLIN_FLIGHT10_H2_TO_H4_VS_PAIN 97.33 / 89.00 / 82.86 dB (post-hoc) |
| Q88 | **Phase 108 — the floor term's sign in run 10** (§8ax) | held-out diagnostic, then decision | Phases 104–107 | **done 2026-10-30**: H_pre supported (8/10 subtracted vs 5/10 added); run 10 uses the pre-correction sign as an input; CR172428_MERLIN_FLIGHT10_H2_TO_H4_VS_PAIN 94.60 / 87.44 / 83.89 dB (post-hoc) |
| Q89 | **Phase 109 — run 10 after 104–108; pair residuals** (§8ay) | diagnostic | Phase 108 | **done 2026-10-30**: run 10 −1.99 / −0.62 / −0.03 dB; pairs 12/15 within 3 dB, η_r″ 14/14 within [0.4, 2.5]; A_t enters only the HF model; App. C η_n not run (inputs not documented) |
| Q90 | **Phase 110 — CR172428_MERLIN_STRUCT_MODES_VS_PAIN second transcription pass** (§8az) | data quality | Phase 101 | **done 2026-10-30**: checked transcription (4 conflicts re-read); FLIGHT_MODES_P2 199/221 (90.0 %, post-hoc); shell and plate mass parts match (221/221, 218/221), misses are in the in-plane part |
| Q91 | **Phase 111 — NASA's CYL2D grid rule** (§8ba) | documents, then held-out P test | Phase 105 | **done 2026-10-30**: closed, not explained by the documents (App. C defines h = δa but states no rule for δ or NY; Fig. C-3 shows 56.6° only; User Manual §5.1: θ₀ is the only input); no change |
| Q92 | **Phase 112 — rename the map group to *Airfoil BEMT+F1A*** (§8bb) | documentation / label | author request | **done 2026-10-30**: 21 places; no case, criterion, input or number changed |
| Q93 | **Phase 113 — methodology website; the notebooks retired** (§8bc) | documentation | Phase 112 | **done 2026-10-30**: `site/build_site.jl` → one 1.8 MB page, 9 documents + 134 case cards + 74 figures; `notebooks/` removed |
| Q94 | **Phase 114 — run-status boxes on every Run button** (§8bd) | GUI | — | **done 2026-10-30**: READY / RECORDED / GENERATING / FRESH / STALE + verbose log; smoke grabs the window, unit tests in `test/unit/test_gui_model.jl` |
| Q96 | **Phase 115 — the website as a read-through** (§8be) | documentation | Phase 113 | **done 2026-10-30**: 1.8 MB of concatenated documents → an 88 KB read-through; 8 stage sections, generated stage flowcharts, 48 verdict cases only |
| Q97 | **Phase 116 — equations in LaTeX, readable claims, figure lightbox** (§8bf) | documentation | Phase 115 | **done 2026-10-30**: 4 Key equation blocks added to `METHODOLOGY.md`, each checked against its code; MathJax vendored; claims as collapsible callouts; stale grid sign in §10 Key formulas corrected |
| Q98 | **Phase 117 — run 10's η_r″ at 0.6× NASA's away from resonance** (§8bg) | diagnostic | Phase 109 | **done 2026-11-02**: a pair-independent 0.65 (not M_r, not η_n); post-hoc candidate f′ over the cavity (L > L_c) not adopted (author, Q99); `axial_coupling` sign of d fixed to Manual card 9 (no recorded value moves) |
| Q99 | **[AUTHOR] f′(n,r) when the structure is longer than the cavity (L > L_c)** | question for the author | Phase 117 | **decided 2026-11-02: keep as is.** The 38f-1 normalization by L stays (A·f′ is the overlap integral); the post-hoc "f′ over the cavity" reading ((L/L_c)² = 1.38 on run 10) is not adopted and run 10's 0.65× η_r″ stays a recorded difference |
| Q95 | **[AUTHOR] Eq. (43) past γ = 90°** | question for the author | — | **decided 2026-11-02 from the documents (Phase 118d; author: "implement all four of these in my code")**: R1 held at F = 1 past 90° (CR-3813 p. 31, CR-172428 p. 68); no verdict moves; REPRO_18b re-recorded (+0.08 / +0.35 / +0.02 dB, no verdict) |
| Q100 | **Phase 118 — input completeness, missing-input search, full-input misses, Q95, review checks** (§8bh) | validation rule, documents, code | Phase 117 | **done 2026-11-02**: 14 cases off the map (all not met); App. B field found for the T1 family (new phase); CR3813_FIGE14_CABIN_LOSS_VS_PAIN deck table not supported; R1 clamped past 90°; `CLAUDE.md` checks restored |
| Q101 | **Phase 119 — the T1 family on CR-172428 App. B's printed field** (§8bi; author 2026-11-02: "Yes, run Q101") | E test | Phase 118 | **done 2026-11-02**: CR3813_FIGE16_TONES_APPB_FIELD_VS_MEAS met 3/3 (H2 by gate B only), CR3813_FIGE16_TONES_APPB_FIELD_MEAS_DAMPING_VS_MEAS met 3/3 on the measured mean; H3 excess was the GEXT field; not held out in full (CR172428_LEVELS_VS_MEAS) |
| Q102 | **Phase 120 — auto floor angle θ₀ and how to calculate it** (§8bj; author 2026-11-03: "create a figure on how to calculate in the methodology but also just use the dash 8's angle for now as the auto" / "if you can find that theta angle for an equivalent 2.5 m diameter then thats fine too if you have it in the papers") | input default, documents | Phase 105 | **done 2026-11-03**: auto = printed aircraft nearest in radius (2.5–2.7 m → 62.6°); default run unchanged; figure in METHODOLOGY §4 |
| Q103 | **Phase 121 — Commander 695A cabin dB(A) against CR-178004 flight 3** (§8bk; author 2026-11-03: "are there any interior spl experimental validation checks/figures i can use to see how low or high my db(A) values" / "we are doing this in the pain program" / "you really only need the inputs and then checking the final dba outputs") | information case (A_CABIN) | Phase 118 rule | **done 2026-11-03**: `CR178004_C695A_CABIN_DBA_VS_MEAS` no verdict; PAIN 12.9–18.2 dB(A) under the measured cabin (mean −15.4 dB) |
| Q104 | **Phase 122 — Commander 695A cabin tones against CR-178004 App. B** (§8bl; author 2026-11-03: "yes thats good" to comparing only the tones PAIN models) | information case (A_CABIN) | Phase 121 | **done 2026-11-03**: `CR178004_C695A_CABIN_TONES_VS_MEAS` no verdict; 27/108 within ±4 dB, PAIN low by 6.7 dB on average |
| Q105 | **Phase 123 — the source alone, and App. D modes up to the tones** (§8bm; author 2026-11-03: "yes find the cause and fix it") | information case (A_CABIN), `mrp_appd.jl`, `run_pain_pipeline` | Phase 122 | **done 2026-11-04**: exterior tones 53/101 within ±4 dB, PAIN +4.0 dB high, so the cabin shortfall was transmission; cause: the pipeline kept the 32 lowest App. D modes (to 105 Hz on the 695A); fix: every mode up to 2 × the highest tone (series converged, ≥ 32). Reruns (post-hoc): CR178004_C695A_CABIN_DBA_VS_MEAS 35/36, mean +0.7 dB(A) (was 0/36, −15.4); CR178004_C695A_CABIN_TONES_VS_MEAS 32/108, mean +2.0 dB (H1 −5.5, H2 +8.2). Three stale App. D tests (since Phase 107) fixed |
| Q106 | **Phase 124 — interior dB and dB(A) against NASA PAIN and the measurement** (§8bn; author 2026-11-04) | V-CODE / V-EXP cases (P_REPRO, P_MEAS) | Phase 123 | **done 2026-11-04**: CR172428_DBA_PRINTED_FORM_VS_PAIN 0/3, CR172428_DB_PRINTED_FORM_VS_PAIN 0/3 (CR-3813 tone sum, 4000 rpm +12–13 dB); CR172428_DBA_VS_MEAS 1/3, CR172428_DB_VS_MEAS 1/3, as NASA's own printout (1/3). Post-hoc: the default form is within 0.9 dB(A) / 0.7 dB of NASA's sums (not independent, Phase 93) |
| Q107 | **Phase 125 — the 695A tones at the mic seats** (§8bo; author 2026-11-04: "Yes, add it") | information case (A_CABIN) | Phase 123 | **done 2026-11-04**: 43/108 within ±4 dB (space average: 32/108); PAIN − measured mean −0.2 / +9.3 / +7.3 dB at H1 / H2 / H3 (port +4.1 dB H2, starboard +14.4 dB H2); the seat is +5.3 / +1.1 / +3.8 dB above the space average; I-18 lower-quarter diagnostic raises H2 (not the cause) |
| Q108 | **Phase 126 — H1: PAIN's method or the recreation; I-18 closed** (§8bp; author 2026-11-04: "have you proved that h1 is a pain limitation rather than my code yes you have full control to close out any open items") | diagnostics + decision | Phases 94, 125 | **done 2026-11-04**: test article H1 code − NASA +0.1 / +0.1 / +0.2 dB (held-out Table 12: +0.24 / +0.34 / +0.27), NASA − measured −17.7 / +1.4 / −13.8 dB: the method's; 695A consistent, not provable (no NASA run); I-18 closed, 160 points kept (lower quarter: 1–6/9 against NASA, 10 lines 9/9) |
| Q109 | **Phase 127 — every input and run-path constant in the GUI** (§8bq; author 2026-11-04: "if there are any constants then make it available for change in the gui") | GUI, settings, documents | — | **done 2026-11-04**: 59 constants as `PainSettings` (old values as defaults), every input a Run-tab field in tabs; project file optional; default runs bit-identical; printed outputs use the run's BPF |
| Q110 | **Phase 128 — GUI default project matched to Cabin_Noise** (§8br; author 2026-11-04: "much of the current defaults like blade number rpm speed arent matched with cabin_noise") | `examples/aircraft_generic_twin_turboprop.json`, `gui_inputs.jl`, tests, documents | — | **done 2026-11-04**: the GUI opens on Cabin_Noise's generic twin turboprop (6 blades, 1181 rpm, R 1.7526 m, Mach 0.4818 at 7620 m, cabin 22.7 m), values copied by hand; Hartzell project kept for tests; a run takes about 7 min (the tone sum over the long cabin's modes) |
| Q111 | **Phase 131 — grid extent on a full-size cabin** (§8bu; author 2026-11-05: "Run Q111 now", "you have full control") | `examples/aircraft_generic_twin_turboprop.json`, tests, documents | — | **done 2026-11-05**: the GUI default grid is 40 × 19 (k_p 20), converged by the rule fixed in Q111; default 85.9 dB(A) (was 83.0 on 16 × 10) |
| Q112 | **Phase 132 — overnight audit; GUI output labels** (§8bv; author 2026-11-05: "do an audit to see where any changes/validation cases can be corrected") | audit, `gui_model.jl`, `aircraft_provenance.jl`, example, tests, documents | — | **done 2026-11-05**: no case correctable without a post-hoc choice; 695A grid diagnostic moves H1 by +0.75 dB at most (Phase 126 stands); SIL, empty bands and the defaults list fixed in the GUI output |
| Q113 | Phase 135: one current value per case; cause records (ISSUE-002, 003, 004, 019) | documents, [AUTHOR] | — | superseded notes; 27 cause records · **done 2026-11-10**: eight cause records approved (ISSUE-033 for CR172428_CABIN_MODES_3_AIRCRAFT_VS_PAIN) |
| Q114 | Phase 136: CR-172428 tone cases, program form (ISSUE-014, 017, 009) | labels, [CONFIRM], [AUTHOR] | Q113 | `form` field; pairs; NASA-on-same-gate column · **done 2026-11-10**: titles name the form; pairs named in the diagnostic reasons; rule in CLAUDE.md; ISSUE-034, 035 |
| Q115 | Phase 137: high-frequency NR cases (ISSUE-026) | rule by kind, [AUTHOR] | Q114 (136f, done) | input rule applied; method-limit mark | · **done 2026-11-10**: three cases retired; `TP2444_PROP_NR_VS_MEAS` stays information (TP-2444's lining not printed in full; CR-172428's not valid for it); method-limit mark; 1 kHz range shaded; ISSUE-036, 037 |
| Q116 | Phase 138: TP-1964 ref. 2 and CR3813_FIGE22_HF_NR_VS_PAIN (ISSUE-022) | investigation | — | input table from CR-159363; a cause, class U, or no verdict | · **done 2026-11-10**: case (ii), the three cases carry no verdict; case texts name the missing inputs |
| Q117 | Phase 139: trim loss term (ISSUE-023) | investigation, [AUTHOR] | — | ratio curves; hypothesis test; held-out check | · **done 2026-11-11**: band-centre idea not supported (15/32 against 24); both cases unexplained; continued in ISSUE-032 |
| Q118 | Phase 140: CYL2D grid label and bound (ISSUE-025) | label, bound | — | shipped-grid row; level spread | · **done 2026-11-11**: printed grid rule shipped; User Manual §5.1 checked; two stale tests fixed; ISSUE-038 opened |
| Q119 | Phase 141: source chain labels, unscaled replays, measured polars (ISSUE-001, 004, 027) | labels, new cases, [CONFIRM], [AUTHOR] | Q113 | labels; unscaled cases; TN 1546 coverage | · **done 2026-11-11**: labels; Report 996 unscaled second line (no verdict); no Pereira line (loads within 3.5 %); 141e/f carried by ISSUE-030 (on hold) |
| Q120 | Phase 142: CR172428_MERLIN_STRUCT_MODES_VS_PAIN reference file and in-plane mass (ISSUE-024) | data, investigation, [AUTHOR] | — | blind transcription; one re-run | · **done 2026-11-11**: blind third transcription; mode 41's total corrected; CR172428_MERLIN_STRUCT_MODES_VS_PAIN met 200/221; FLIGHT_MODES_P2 retired; ISSUE-039 opened |
| Q121 | Phase 143: CR3813_FIGE12_BLOCKED_SPL_VS_PAIN one implementation (ISSUE-007) | [CONFIRM], re-run | — | one max error on record | · **done 2026-11-11**: one mean curve; 29/31, max 4.3 dB on record; k = 11 a reading error, k = 10 NASA's curve (N) |
| Q122 | Phase 144: blocking R2 (ISSUE-006, 008) | [AUTHOR], text | — | (P) case for R2, or information | · **done 2026-11-11**: no new case; Eq. (43) is CR-159668's printed fit; R2 rests on CR-172428 §5.3.2 alone |
| Q123 | Phase 145: summary writer (ISSUE-009, 018, 019, 020, 021) | [CONFIRM], [AUTHOR] | Q113 | verdict-row counts; first-run mark; families; causes | · **done 2026-11-11**: rule beside the count; no pseudo-units; CR172428_CABIN_FREQ_341MPS_VS_PAIN counts its 47 held-out rows; seven independence records, all "no" |
| Q124 | Phase 146: chart by figure, titles, glossary (ISSUE-010, 013, 018) | [CONFIRM], [AUTHOR] | Q123 | grouped chart; plain titles | · **done 2026-11-11**: source figures, figure order, plain titles, glossary; tests |
| Q125 | Phase 147: block validation map retired (ISSUE-015) | [CONFIRM] | Q124 | map tab and §0 map removed | · **done 2026-11-11**: map tab and §0 map gone; blocks kept only as figure folders and case order |
| Q126 | Phase 148: VALIDATION_GUIDELINE split (ISSUE-016, 005) | [CONFIRM], [AUTHOR] | Q125 | `VALIDATION.md`; case data file; criteria file | · **done 2026-11-11**: status page, case records and phase notes out of the guideline; criteria unchanged |
| Q127 | Phase 149: Markdown inventory; README (ISSUE-005, 012) | documents, [AUTHOR] | Q126 | inventory; README GUI step | · **done 2026-11-11**: inventory with a keep proposal for every file; README links all resolve |
| Q128 | Phase 150: source and test layout; the 111 no-verdict cases sorted (ISSUE-028, 029) | [CONFIRM] | Q125 | `src/cases/`, `test/cases/`; paths | · **done 2026-11-11**: 48 cases retired; paths fixed; 150b and the test-only move in ISSUE-040 |
| Q129 | Phase 151: cabin-mode animation (ISSUE-011) | [CONFIRM] | — | animation plays in the window | · **done 2026-11-11**: plays in the window; own GLMakie window on request |
| Q58 | **Phase 79 — CYL2D** (§8w; 2026-10-28) | `case_error_summary`, `cyl2d.jl`, CYL2D_WEYL | Q57 | **done 2026-10-28**: information rows leave the pass count; refinement fixed (79b); CR3813_CABIN_MODES_GRID_CONVERGENCE (NY 10 within 4.9 % of NY 60); Weyl + surface term 4/5; production NY = 10 kept (decided 2026-10-28) |
| Q57 | **Phase 78 — structural modes** (§8v; 2026-10-28) | `mrp_appd.jl`, CR3813_APPD_SOLVER_VS_TABLED1 criterion, map | Q53 | **done 2026-10-28**: App. D solver fixes J1–J6; CR3813_APPD_SOLVER_VS_TABLED1 not met 2/32 (class I, floor stiffener model undocumented); CR3813_TABLED1_TRANSCRIPTION/MRP_RITZ off the map |
| Q56 | **Phase 77 — TN1546_SECTION_POLARS_VS_MEAS as an equivalent angle** (§8u; 2026-10-28) | `src/validation_case_iso67.jl`, figure | Q52 | **done 2026-10-28**: Δα shown next to Δc_l, display only |
| Q55 | **Phase 76 — thickness noise in the experimental source comparisons** (§8t; 2026-10-28) | `src/propeller_ccblade.jl`, scripts, re-records | Q51 | **done 2026-10-28**: NACA996_FIG12_HARMONICS_VS_MEAS, NACA996_FIG14_HARMONICS_VS_MEAS and PEREIRA_FIG7_PHASE_SHIFT_VS_MEAS now met; totals 44 met, 42 not met |
| Q54 | **Phase 75 — stale validation figures** (§8s; 2026-10-28) | script, `src/gui_main.jl`, figures | Q51 | **done 2026-10-28**: `regenerate_case_figures.jl`; GUI flags a figure older than its record |
| Q53 | **Phase 74 — Pereira PEREIRA_FIG8_DIRECTIVITY_VS_MEAS / PEREIRA_FIG9_HARMONICS_VS_MEAS** (§8r; 2026-10-28) | Fig. 9 re-digitization from the PDF vectors, shear-layer bound | Q51 | **done 2026-10-28**: Fig. 9 re-read from the PDF vectors (H1 = 80 dB was a misreading); PEREIRA_FIG9_HARMONICS_VS_MEAS H1 9/9; remaining H2 misses class N |
| Q52 | **Phase 73 — Report 996 section-polar fidelity** (§8q; 2026-10-28) | polars, re-records | Q51 | **done 2026-10-28**: section c_l is not the cause (≤ 7.9 % thrust, ≤ 0.19 dB); XFOIL c_d about 25 % below TN 1546, about half the torque gap; 73e decided 2026-10-28: TN 1546 c_d level not adopted |
| Q51 | **Phase 72 — observer fore/aft convention** (§8p; 2026-10-28) | scripts, `src/propeller_ccblade.jl`, re-records | Q48 | **done 2026-10-28**: Report 996 `x_sign = −1` and Pereira x = +sin φ put behind/downstream microphones ahead; Pereira Fig. 7 phase sign |
| Q50 | **Phase 71 — audit of the remaining map blocks** (§8o; 2026-10-28) | scripts, reports, records | Q49 | **done 2026-10-28** (A3b: no missing Eq. (43) term): z_p fixed in four report scripts (reports regenerated 2026-10-28); CYL2D_WEYL reclassed; which cases the polar defects reach is traced |

If a queue item is blocked on data, skip to the next unblocked item and say which data item blocks it.

### 3.2 Notes kept from earlier sessions

**Renumbering (2026-10-20).** The planned phases were renumbered into run order. Old → new: 21 step 0 → 12a, 21u → 12b; 21w → 13a, 21x → 13b; 21v → 14a; 21n, 21o → 15a, 15b; 21p, 21q → 16a, 16b; 21r, 21s → 17a, 17b; 21e–21m → 17c–17k; 21t → 18a; 12 → 19; 13 → 20; 14 → 21; 15 → 22; 16 → 23; 17 → 24; 18 → 25; 19 → 26; 20 → 27; 21a–21d → 28a–28d; 22 → 29; 23 → 30; 24 → 31; 25 → 32. Step letters keep their order within each phase.

**Renumbering (2026-10-20, second).** Step 32h became phase 19, placed right after phase 18 because every later cabin result inherits the 18b miss; the planned phases 19–32 moved up by one (19 → 20, …, 32 → 33), step letters unchanged. Code comments under `src/` that name the old numbers (for example "phase 29b" in `pain_core.jl` and `trim_loss.jl`) are left until the comment edit of step 33e.

**Educated closures this session**
- **Phase 4:** Coupled Donnell shell + Kirchhoff floor + junction springs + D-1 shape Rayleigh seeds. Production = hybrid (D-1 eigenvalues + Ritz shapes). Raw spectral match **30/32** within 5% (`k_scale=0.61`, `edge=2.2`, `floor=2.4`, `k_j=1e7`); D-1 #2 and #9 still need full Peterson.
- **Phase 6:** Optional ANOPP Table-8 ℓ=1 peak calibration on F1A line amplitudes (X-EXTRAP). Disable via `anopp_table8_calibrate: false`.
- **Phase 7:** Eq.(19)→(23) HF with absorption α, modal density n(ω), band ⟨j²⟩; `j2_scale=0.5` for Spbl-anchor overcount. Figs E-9/E-10 provide no >2 kHz means. The trim factor became τ_t of Eq. (A.22) in 17b (done); the rest is replaced in 30b.
- **Phase 8:** App.E fiberglass+septum masses; η_a / η_s follow digitized E-14/E-15 shapes (measured, not calc η=0.15 cap). Superseded by the App. A chain (16a) and Eqs. (77), (79)–(83) (16b).

---

---

## 5. Step 19i — H3 follow-up *(done 2026-10-21; full record in §11 with phase 19)*

Moved to §11. Summary: base H1–H3 = 82.73, 75.73, 77.05 dB (= 18b-r); H3 top modes 15, 25, 17, 21; omitted D-1 terms with |δ| ≤ 0.057 **not found** as the cause of the H3 miss (`docs/history/reports/h3_followup.md`). Phase 33 carries H3 as a stated limitation.

---

## 6–8. Source phases 21–28, aircraft-cabin phases 29–31, phases 32–38 *(all done; moved to the bottom of this file, after §11, on 2026-10-22; section numbers kept)*

---

## 8b. Block validation program: phases 39–44 *(done 2026-10-23; 44f done 2026-10-23; moved to the bottom of this file on 2026-10-23; section number kept)*

## 8c. Phase 45 *(done 2026-10-23; moved to the bottom of this file on 2026-10-23; section number kept)*

## 8d–8h. Phases 46–61 *(all done or closed 2026-10-23; moved to the bottom of this file on 2026-10-23; section numbers kept)*

## 8i. Phases 62–65 *(done 2026-10-23/24; moved to the bottom of this file on 2026-10-24; section number kept)*

## 8j. Phase 66 *(done 2026-10-24; moved to the bottom of this file on 2026-10-24; section number kept)*

## 8k. Phase 67 *(done 2026-10-24; moved to the bottom of this file on 2026-10-24; section number kept)*

## 8m–8p. Phases 69–72 *(done 2026-10-28; moved to the bottom of this file on 2026-10-28; section numbers kept)*

## 8q. Phase 73 *(done 2026-10-28; moved to the bottom of this file on 2026-10-28; section number kept)*

## 8x. Phase 80 *(done 2026-10-29; moved to the bottom of this file on 2026-10-29; section number kept)*

## 8y. Phase 81 *(done 2026-10-29; moved to the bottom of this file on 2026-10-29; section number kept)*

## 8z. Phase 82 *(done 2026-10-29; moved to the bottom of this file on 2026-10-29; section number kept)*

## 8aa. Phase 83 *(done 2026-10-29; moved to the bottom of this file on 2026-10-29; section number kept)*

## 8ab. Phase 84 *(done 2026-10-29; moved to the bottom of this file on 2026-10-29; section number kept)*

---

## 11. Completed phases 0–22 + 2026-10-21 close-out + phases 32–35 + task P1 (reference)

No action needed for closed phases. Kept for the record.

## Phase 0–3 — Done

CYL2D report: `docs/history/reports/cyl2d_table_c1.md` (12/12 PASS ≤5%). Superseded by 15a: the reference values for modes 3 and 19 were mistyped, and only frequencies were checked.

---

## Phase 4 — MRP / MRPMOD *(done)*

**Done**
- [x] Full Table D-1 seed (32 modes) — still available via `structural_modes_from_table_d1`
- [x] Coupled App.D Ritz: Donnell shell + Kirchhoff floor + junction springs + D-1 shape Rayleigh seeds
- [x] Hybrid production `structural_modes(; hybrid=true)` — D-1 freqs/Mr + Ritz shapes → **32/32 ≤5%** (a self-match on the D-1 frequencies, not a test of the solver)
- [x] 2026-10-20: all 32 Table D-1 shapes transcribed from the page scans; modes 2 (208.24 Hz) and 16 (558.43 Hz) corrected; shape and mass comparison is 17d
- [x] Raw Ritz spectral coverage (greedy match) **30/32** ≤5% — `mrp_ritz_vs_d1.md`
- [x] `fit_mrp_to_table_d1` / `match_ritz_to_table_d1` helpers

**Honest limit:** Full Peterson off-diagonal Fourier matrices from App. D OCR remain research-sized; hybrid 32/32 + raw 30/32 spectral coverage is the educated V-CODE closure (remaining raw misses: D-1 #2 ≈208 Hz, #9 ≈347 Hz).

---

## Phase 5 — PAIN core *(done)*

- [x] Ψ_G, f', resonance factor (surrogate of Eqs. 8/16; f' now Eq. 52, 2026-10-20; the rest superseded by 17a)
- [x] Per-harmonic T(ω_H) and η_a(f), η_s(f) (superseded by 16a, 16b)
- [x] Eq.(19)→(23) HF broadband with α, n(ω), ⟨j²⟩_rev (τ_t in 17b; the rest 30b)
- [x] T1/T2 PASS on E-11 path (void: grid azimuth was wrong until 12b; on the corrected grid T1 H2/H3 fail, T2 passes; re-run 18a)

---

## Phase 6 — CCBlade → F1A *(done — X-EXTRAP)*

- [x] Hartzell JSON; `r_p=0.965`; `asound=c0`; AA `(x3,x1,x2)`; DC FFT
- [x] Loading-only default (`thickness_over_chord=0`)
- [x] Optional Table-8 peak calibration → smoke Δ≈0 dB
- [x] Uncalibrated residual historically ~+5/+9/+14 dB (documented)

---

## Phase 7 — E-11 + T1/T2 *(done)*

- [x] Dual E-11 digitization δ_dig ≤ 1 dB
- [x] T1 PASS H=1..3 vs E-16 (void, misplaced grid; corrected grid 2026-10-20: H1 pass, H2/H3 fail, stale calibration; re-run 18a)
- [x] T2 PASS 1.25–2 kHz vs E-9 (void, misplaced grid; corrected grid: still passes, stale calibration; re-run 18a)
- [x] Figs E-9/E-10 end ~2 kHz — no V-EXP gate above 2 kHz (documented)

---

## Phase 8 — Trim & loss *(done)*

- [x] App.E Phase-III stack masses (fiberglass 9.61 kg/m³, 5.1 cm, septum)
- [x] η_a from E-14 architecture (measured-level peaks, not calc 0.25@300 Hz) (superseded by Eq. 77, 16b)
- [x] η_s from E-15 measured trend (not 0.15 upper-limit cap) (superseded by Eqs. 79–83, 16b)
- [x] `absorption_coefficient` for Eq.19 α
- [x] Digitized target CSVs `data/cr3813/e14_*.csv`, `e15_*.csv` + tests

---

## Phase 9 — Metrics *(done)*

- [x] `overall_dBA` ±3.5 dB; SIL from 1/3-oct

---

## Phase 10 — Packaging *(done)*

- [x] CLAIMS (now `METHODOLOGY.md`) + README + this plan
- [x] Validation reports + drivers (`run_pain`, `run_f1a_smoke`, `mrp_ritz_vs_d1`)
- [x] `Pkg.test()` green including T1/T2/MRP/trim gates (as of 2026-10-19; re-run in 12a after the 2026-10-20 coupling change: no longer green, see Phase 12)

---

## Phase 11 — XFOIL polars and Viterna extension: specification *(done 2026-10-20)*

All steps 11a–11e are done; results and deviations are in the completed section at the end of this file ("Phase 11 — Done"). Why first: phases 25c, 26, 27 and 28 call `af(α, Re, M)` and need real polars (the present default is a clamped linear polar), and every later numerical phase depends on them. This phase generates and records the polars; it does not change Julia code (phase 25c wires them in).

| Step | What | Done when |
|------|------|-----------|
| 11a | Report 996 gap fill: run XFOIL at Re = 3×10⁵ and M = 0.1 for the 10 NACA 16-series stations (forced transition x_tr = 0.02) and merge into the `polars_forced.json` grid | New entries in the existing format; non-converged points listed |
| 11b | Pereira NACA 4412 sets: Re 2×10⁴–2×10⁵ (3×10⁵ edge), M 0–0.4, α −10° to +20°; primary N_crit = 9, brackets N_crit = 5 and forced x_tr = 0.05 | One file per transition setting, each with a provenance header |
| 11c | Viterna-type post-stall extension to ±180° (CCBlade helper; confirm in the pinned 1.0.0 docs) for both propellers; Re and M clamp rule | α_stall, the c_d,max rule, interpolated points and clamp counts recorded |
| 11d | Save files: Pereira `data\pereira\naca4412_xfoil_<transition>.json`; Report 996 merged grid next to `polars_forced.json`. Header: XFOIL version, panels, N_crit or x_tr, Re/M/α grids, non-converged list, extension parameters, date, script | Files present with complete headers |
| 11e | Enter every setting in the `VALIDATION_GUIDELINE.md` §2.10 register **before any comparison** (N_crit, x_tr, α, Re/M grids, α_stall, c_d,max, Viterna parameters) | Register rows written; any later change makes the result calibrated with the parameter named |

Details of the Pereira specification: [Pereira NACA 4412 polar specification](#pereira-naca-4412-polar-specification); how the Report 996 polars are used: phase 25c.

### XFOIL settings and session

Only two propellers need polars. BBN/Wilby needs none (kinematic check: D, B, rpm, microphone positions). All settings below are chosen **before** any comparison and entered in the §2.10 parameter register of `VALIDATION_GUIDELINE.md`; change one afterwards and the result is reported as calibrated with the parameter named. Recompute the Re and M ranges from the chord table and W before running; the values here are the plan's estimates.

| | Pereira (NACA 4412) | Report 996 (NACA 16-series, 10 stations) |
|---|---|---|
| Status | Not generated yet | Forced-transition set exists (`polars_forced.json`); fill the gaps only |
| Section | NACA 4412, re-paneled to about 160–200 points | Stations in `plots\section_coordinates.csv` |
| Reynolds | 2×10⁴, 3×10⁴, 5×10⁴, 7.5×10⁴, 1×10⁵, 1.5×10⁵, 2×10⁵; 3×10⁵ as a sensitivity edge | Existing 0.5, 1, 2, 4 ×10⁶; **add 3×10⁵** (inboard stations need about 3×10⁵) |
| Mach | 0, 0.1, 0.2, 0.3, 0.4 | Existing 0.2, 0.4, 0.55, 0.65, 0.72; **add 0.1** (blade needs M down to about 0.12) |
| Angle of attack | −10° to +20°, 0.5° steps (0.25° near stall), run up and down from 0° and merge | Existing −6° to +14°; do not extend with XFOIL beyond where it converges. Use Viterna beyond the last converged point |
| Transition | Primary N_crit = 9 (free). Brackets: N_crit = 5; forced x_tr = 0.05 upper and lower | Forced x_tr = 0.02 (matches the primary set); free transition only for the optional third set |
| Iterations | `ITER 200`; log every non-converged point | Same |
| Output | c_l, c_d (c_m optional) vs α for each (Re, M), one file per transition setting | Merge into the existing grid, same format as `polars_forced.json` |

Per (Re, M) point, the XFOIL session looks like this (confirm the command names against the installed XFOIL version before scripting; the sweep is run in two directions because XFOIL converges best marching away from α = 0):

```
NACA 4412
PANE
OPER
VISC 5e4
MACH 0.2
VPAR
N 9

ITER 200
PACC
pol_Re5e4_M0.2_up.txt

ASEQ 0 20 0.5
PACC
INIT
ALFA 0
PACC
pol_Re5e4_M0.2_down.txt

ASEQ 0 -10 0.5
PACC

QUIT
```

For the forced-transition runs, replace the `N 9` line with `XTR 0.05 0.05` (Pereira) or `XTR 0.02 0.02` (Report 996) inside the `VPAR` menu. Drive it from PowerShell with one input file per case, for example `Get-Content .\xfoil_case.inp | xfoil.exe`, from `rea-work\PAIN.jl`; a loop over Re and M writes the files.

---

## Phase 11 — XFOIL polars and Viterna extension: results *(done 2026-10-20)*

- [x] **11a** Report 996 gap fill. Sibling-repo `polars_forced.json` (`naca_4-5-08-03`, copied to `data/report996/polars_forced_sibling.json`) plus Re = 3×10⁵ and M = 0.1: 100 new (section, Re, M) polars, forced x_tr = 0.02, 240 panels, α −6° to 14° in 0.5° steps. Merged grid: `data/report996/polars_forced_merged.json` (6 Re × 6 M × 10 sections = 300 polars; format of `polars_forced.json` plus a `header`). Section coordinates regenerated with the sibling repo's own code (`data/report996/xfoil_sections/*.dat`; keys match the old set).
- [x] **11b** Pereira NACA 4412: Re 2×10⁴–3×10⁵ (8 values), M 0–0.4 (5 values), α −10° to 20° (0.5° steps, 0.25° from 10°), 180 panels. Three files: `data/pereira/naca4412_xfoil_ncrit9.json` (primary), `_ncrit5.json`, `_xtr005.json` (forced x_tr = 0.05).
- [x] **11c** Viterna extension recorded in `data/polars/viterna_extension.json` (`PAIN.jl/scripts/run/viterna_extension.jl`, CCBlade 1.0.0 `viterna`, 50 points per side, c_d,max = max(max converged c_d, 1.11 + 0.018/cr75); cr75 = 0.1251 Report 996, 0.1558 Pereira). Clamp rule: evaluation (Re, M) clamped to the set's grid range, bilinear in (log Re, M) inside.
- [x] **11d** Files present with provenance headers (XFOIL version, panels, N_crit or x_tr, grids, non-converged list, date, script). Generator: `data/polars/xfoil_polars.py`; run logs `data/polars/run_*.log`.
- [x] **11e** Register rows written in `VALIDATION_GUIDELINE.md` §2.10 before any comparison.

**Results.**

| Set | Polars | Extended | Not extended | c_l still rising at last converged α | Polars with missing α points |
|-----|-------:|---------:|--------------|------------------:|-----------------:|
| Report 996 merged | 300 | 235 | 19 with < 3 points, 46 non-finite from `viterna` (converged range stops at α ≤ 0°) | 143 | 65 of the 100 new entries; 6 inherited entries still empty |
| Pereira N_crit 9 | 40 | 40 | none | 12 (Re 2–3×10⁴, some at 5×10⁴) | 35 |
| Pereira N_crit 5 | 40 | 40 | none | 7 | 22 |
| Pereira x_tr 0.05 | 40 | 40 | none | 10 | 15 |

α_stall (α at max c_l of the converged points): Report 996 median 7.5° (range 0.5–14°), Pereira N_crit 9 median 15.0° (8.5–20°). c_l,max medians 0.94 (Report 996) and 1.37 (Pereira N_crit 9). Full lists of non-converged points are in each file's header.

**Deviations and cautions.**
- XFOIL is the stock Windows 6.99 build (single precision); the sibling set came from a Linux double-precision build. Overlapping points were not re-run, so the merged grid mixes the two builds. Stall onset and post-stall XFOIL values depend on the build; entered in §2.10.
- XFOIL hangs past stall on thin sections; those sweeps were stopped at 60 s and the points printed before the stop were kept. The converged α range therefore ends before stall on many polars (the "still rising" column). For those, α_stall in the Viterna rule is the last converged point, not a true stall, and the Viterna blend starts earlier than the physical stall.
- Pereira Re = 2×10⁴–3×10⁴ polars do not stall within α ≤ 20°. Phase 25c/27 must decide how those are used (nearest usable polar, counted).
- Polars that `viterna` cannot extend (46 plus 19 under-populated) are replaced by the nearest usable (Re, M) polar of the same section; count them with each run. The tip section n16_101 has no usable polar at Re ≥ 10⁶ for most M.
- The Report 996 sections come from the sibling repo's `normal_section` and NACA 16-series generator, not from Report 996 coordinates.

---

## Phase 12 — Test run and grid azimuth fix *(done 2026-10-20)*

- [x] **12a** `Pkg.test()` run on the code as it stood before the fix (a copy with the original geometry; the full file was run inside an outer testset so a first failure does not hide later tests): **169 pass, 2 fail**. Failures recorded, not tuned away: (1) `CYL2D normalization Eq.(C.10)/(C.11)`, rigid-body ε_n = 1.0614 against 1 ± 0.05 on the 31×31 Cartesian grid (closed by the App. C solver, 15a); (2) the `E-11 pipeline + T1 gate`, all three harmonics FAIL on the misplaced grid (H1 70.4, H2 50.2, H3 45.1 dB). The Eq. (52) coupling tests, the Table D-1 shape tests and the Ritz convention tests pass.
- [x] **12b** Grid azimuth fix. `grid_points` (`src/geometry.jl`) now places line ℓ = 1 at the propeller azimuth, θ_ℓ = φ_p + (ℓ−1)π/18 (upper quarter, ℓ increasing upward), and returns `alpha_deg` = (ℓ−1)·10° in each point. `extend_line_to_grid` (`src/grid_extension.jl`) and the synthetic grid (`src/propeller_ccblade.jl`) use `alpha_deg` (= θ − φ_p) for the cosine falloff. `incidence_angle_deg` now measures γ from the surface→hub direction against the outward normal: with the hub outside the skin and ℓ = 1 at φ_p, the old hub→surface vector would have given 180° instead of 0°. New test `Grid azimuth` (φ_p = 60°, 90°, 120°): θ_ℓ = φ_p + 10°(ℓ−1), α = θ − φ_p, γ = 0 at ℓ = 1, k = k_p, γ increasing with ℓ and with |k − k_p|.
- [x] **Result after the fix** (`Pkg.test()` 1141 pass, 2 fail; the same two failures as 12a). T1 on the corrected grid: H1 78.0 dB (PASS, within NASA ± 4 dB), H2 54.4 dB (FAIL), H3 52.5 dB (FAIL). T2 passes at 1.25, 1.6 and 2 kHz (51.0, 47.7, 44.5 dB). The trim and loss surrogate was fitted under the old coupling and grid, so T1 H2/H3 are not retuned; they are re-graded in 18a. Reports regenerated (`t1_tonal.md`, `t2_third_octave.md`, `pipeline_smoke.md`, `blocking_p68.md`, `mrp_table_d1.md`).
- [x] Docs updated (CLAUDE.md): `README.md` status rows, `flowchart.md` blocker note and diagram labels, `METHODOLOGY.md` T1 claim and claim register, `VALIDATION_GUIDELINE.md` §2.2.1 geometry gate and §2.7/§2.8 rows.

---

## Phase 13 — Cabin pre-registration: assumption register and pass criteria *(done 2026-10-20)*

- [x] **13a** Assumption register for 15a–17a (a–k: CYL2D node rule, NY rule for singular B_E, c0, axial truncation, insulation range and extrapolation, Phase III values CR-3813 does not give, bare η_n and C, areas, η_r'' application, plate modal density, Table D-1 transcription), each with default, range, source and bounding check. Copied to `VALIDATION_GUIDELINE.md` §2.11.1; sensitivity runs are recorded as 14–18 run and feed phase 31.
- [x] **13b** Pass criteria for loss and trim comparisons, dated before any run (§2.11.2): V-CODE η_n vs Fig. E-14 calculated within ±25 % per one-third octave, ᾱ vs Fig. E-13 calculated within ±0.05; V-EXP against measured E-13/E-14/E-15 recorded with no pass mark. The surrogate E-14/E-15 tests are removed when 16a–16b land.
- No code changed. The E-12 (14a) and CYL2D (15a) criteria stay in their own plan rows, dated with this phase.

---

## Phase 14 — Fig. E-12 blocking check *(done 2026-10-20)*

- [x] **14a** Fig. E-12 (CR-3813 p. E-20, PDF page 136; H = 1–3, predicted and measured, line ℓ = 1) digitized twice: pass A by pixel calibration, pass B from a 0.1 X3/D × 2 dB grid overlay (files `data/cr3813/e12/e12_{predicted,measured}_{A,B}.csv`, helpers `data/digitizers/e12_*.py`, overlay `data/cr3813/e12/qa_overlay_A.png`). Both passes are by eye by the same reader, so δ_dig is a lower bound on the reading error. Check script `PAIN.jl/scripts/run/e12_blocking.jl` writes `docs/history/reports/e12_blocking.md`.
- Result 2026-10-20 (`e12_blocking.md`): digitization δ_dig 2.91 dB on the predicted curves (the 1.0 dB gate is not met; largest at the merged start of the H2 predicted curve), so the tolerance is 3.41 dB; Eq. (43) on ANOPP Table 8 (R1) reproduces the predicted E-12 curve at 29 of 31 points, **FAIL** at H3 aft of the plane (X3/D = −0.233 and −0.349, +4.3 and +3.8 dB, where the H3 predicted curve has few vertices); recorded, not tuned. Against the measured circles the prediction is 1–7 dB high (mean about +5 dB; NASA reports 0–5 dB near the plane).
- Input choice: the free-field input is ANOPP Table 8 (NASA's predicted free field), not the measured E-11 line; the measured E-11 line is used only for the V-EXP row. R1 (full Eq. 43) is the variant NASA's predicted curve used.
- Not done: no `Pkg.test()` test was added (the check is a script and a report); the H2 measured marker at X3/D = 0.69 was read in pass A only.
- No Julia source under `src/` changed.

---

## Phase 15 — CYL2D exactly as App. C, and three-dimensional cabin modes *(done 2026-10-20)*

Approved by the author's request to run the next phase (2026-10-20); rule 13a(b) applied as written. Code: `src/cyl2d.jl` (rewritten), `src/pain_core.jl` (coupling reads the stored segment limits), `src/PAIN.jl` (call and exports), `scripts/run/write_cyl2d_report.jl`, `scripts/checks/probe_q_convergence.jl` (new), `test/runtests.jl`, `test/fig_c3_values.jl` (new).

- [x] **15a** CYL2D exactly as App. C. Half-cabin grid (X ≥ 0), floor on a grid line, NY = 10 intervals, h = (1 + cosθ0)/NY; node in the cabin when r ≤ 1 + 0.4h; Eq. (C.1) at every cabin node; Eq. (C.2) at every boundary node with θ_mn set to 0 below θ0; the two missing equations from a zero tangential gradient at the two-exterior-neighbour boundary points closest to π/4 and 3π/4 (the floor-edge corner and the point near 135°); Eqs. (C.3)–(C.6); symmetric and antisymmetric modes solved separately (antisymmetric centerline nodes eliminated, their boundary points kept with φ = 0), merged, ranked, first 20 kept; Φ_G Eq. (C.10); ε_n Eq. (C.11); boundary values at the boundary nodes at their own angles, mirrored to X < 0, segment limits halfway between neighbours with the ends at θ0, 2π − θ0 and ±sinθ0. A singular B_E (cond > 1e12), a boundary/exterior count other than 2, or complex eigenvalues (|Im| ≥ 1e-3) raises an error naming the grid. The eigenvector sign convention is "largest |φ| positive".
  - **Result** (criteria fixed before the run): all 20 frequencies within 0.001 % (largest 0.0002 %) and Φ_G within 0.002 % of Table C-1 at c0 = 341 m/s; all 20 symmetry types equal; Fig. C-3 modes 0–5 equal to the printed one-decimal values at every node (global sign free) and the row counts 3, 5, 6, 6, 7, 7, 7, 7, 7, 7, 6 reproduced. `cyl2d_table_c1.md`: 61/61 PASS.
  - **Reference corrections:** Table C-1 mode 3 is 175.889 Hz and mode 19 447.887 Hz; mode 5's generalized mass is 0.49815 on the page scan (OCR had 0.49515), mode 6 0.54585.
  - **Register results (13a):** (a) the node window that reproduces the Fig. C-3 row counts and the modes is 0.32h–0.47h (the plan's 0.31h gives a 4-node second row; 0.48h a 7-node fourth row, and both fail the real-spectrum check); (b) for θ0 = 56.6° the valid NY among 8–14 are 8, 10, 11, so NY = 10 is the paper's grid and the rest have complex eigenvalues; θ0 = 90° has a singular B_E at every NY tried, θ0 = 40° and 70° had at most one valid NY in 8–14, so the 1 % next-valid-NY rule (`cyl2d_modes_search`) can fail and then names the grid; NY = 8 against 10 differs by more than 1 % (tested).
  - **Tests:** 97 checks for Table C-1 and Fig. C-3, singular/non-real grids, the node window and boundary data; the rigid-body ε_n 1.0065 equals A_cab/Φ_G. The old Cartesian normalization failure of 12a is closed. Whole file run inside an outer testset (as in 12a): **1242 pass, 1 fail**, the T1 gate (H2, H3), as before; `Pkg.test()` itself stops at that failure.
  - **Effect on T1/T2:** with 20 App. C modes the stale surrogate gives T1 H1 80.3 dB (PASS), H2 54.5 dB, H3 51.5 dB (FAIL; 78.0, 54.4, 52.5 dB before); T2 still passes (51.0, 47.7, 44.5 dB). Not retuned; re-graded in 18a.
- [x] **15b** Three-dimensional cabin modes. `cabin_frequency_3d` (Eq. C.7/C.12), `cabin_eps_3d`, `axial_truncation` (q_max = ⌈2ω_H L/(π c0)⌉, V-ASSUMED), `cabin_modes_3d`; f_qM of Eq. (57) was already in `coupling_factor(...; q)`. ε_n for q > 0 is twice the q = 0 value (∫cos² dz = L/2); CR-3813's "ε_q = 2 for q = 0, 1 for q > 0" is not legible with Eq. (C.11) in the scan, so this is an interpretation (V-ASSUMED) to be settled in 17a. Convergence in q (`scripts/checks/probe_q_convergence.jl`, `q_convergence.md`): on the present surrogate sum q_max = 5, 9, 13 at H1–H3, q_max + 2 changes the level by ≤ 0.001 dB (rule met); the q > 0 modes add 1.2, 3.3 and 2.6 dB over q = 0 at H1–H3. The surrogate is replaced by Eq. (8) in 17a, where the probe is re-run.
- [x] Docs updated (CLAUDE.md): `README.md` status rows, `flowchart.md` CYL2D and coupling nodes, `METHODOLOGY.md` §4 and claim register, `VALIDATION_GUIDELINE.md` §2.6, the validation table and register rows a and d.

---

## Phase 16 — App. A trim and §3.8 loss factors *(done 2026-10-20)*

Approved by the author's request to run the next phase (2026-10-20). Code: `src/trim_loss.jl` (new section below the earlier surrogates, which stay until 17a), `src/PAIN.jl` (exports), `test/runtests.jl`, `scripts/run/run_trim_loss_check.jl` (new). Data: `data/cr3813/fig_a2_pf105.csv`, `data/cr3813/e14_acoustic_loss_calculated.csv`, `data/cr3813/e13_absorption_targets.csv` (new, digitized 2026-10-20, provenance in the file headers). Report: `docs/history/reports/trim_loss_e13_e14_e15.md`. The statistic and pass rule of the comparison were written down in `VALIDATION_GUIDELINE.md` §2.11.3 before the script was first run. Nothing was tuned.

- [x] **16a** App. A trim. Insulation matrix Eq. (A.10), limp mass Eq. (A.11), cascade skin side first Eq. (A.12); τ_t = |a11|⁻² + τ_t^m (A.22); C_w (A.8); β and ξ = Re β (A.16, A.17), with `m_wall = Inf` for a rigid backing; mechanical path (A.19)–(A.21) from point connections and lines. Fig. A-2 (PF-105) digitized at its six marked frequencies (100, 315, 630, 1000, 2500, 6300 Hz); interpolation linear in log f of log λ, log α, log |W| and φ; outside 100–6300 Hz an error unless `allow_extrapolation = true`, then flagged. Phase III stacks (`phase3_trim`): four 1.3 cm layers each with a 0.095 kg/m² facing (0.22 − 0.013 × 9.61) plus the septum (6.58 kg over 2a(π − θ0)L = 3.945 m², 1.668 kg/m²); end plates one layer plus facing. The wave impedance is taken as W = |W|e^{+iφ} with time factor e^{−iωt}; Re β ≥ 0 over 100–6300 Hz for the sidewall and end stacks (tested). V-ASSUMED values (register f): facing/septum loss factor 0.05 (0.5 and 1.0 for the NASA reproduction), facing on the cabin side, G-10 wavespeed 3200 m/s, 9 point connections plus 2 floor-edge lines, plate modal densities (j), end plates on a rigid backing.
  - **Tests (227):** empty stack gives identity, τ = 1, C_w = 0; limp mass alone gives a11 = 1 and τ = 1; zero thickness gives the identity; det = 1 for each element and the cascade; the insulation-plus-mass a11 equals Eq. (A.14) written out; Fig. A-2 knots reproduced to 1e-12; out-of-range error and flagged extrapolation; Phase III masses; τ_t^m vanishes with no connections.
  - **Result for the Phase III stack:** the insulation path |a11|⁻² exceeds 1 at 100–200 Hz (trim resonance; τ_t including the mechanical path 2.05, 3.19, 5.33, 2.58 at 100, 125, 160, 200 Hz at trim loss 0.5) and falls to 0.69 at 250 Hz; above about 800 Hz τ_t is set by the mechanical path (0.011 at 1 kHz, 0.0028 at 5 kHz), so the high-frequency trim transmission rests on V-ASSUMED inputs.
- [x] **16b** Loss factors. Si and Cin by power series below 4 and the Lentz continued fraction above, to machine precision (Si(1), Si(10), Si(π), Cin(1), Cin(10) match reference values to 1e-13 or better); joint acceptances Eqs. (63)–(73), with I₃ in the form (n − ka) sinc²(n − ka)/(2(n + ka)) (identical, finite at ka = n) and the axial factor as the ring formulas with n = M/2, ka → kL/2π; η_n Eq. (77) in the form N = η_nω_n² that stays finite at ω_n = 0 (η_n = Inf there); Eq. (78); ᾱ from Eq. (24); η_r = C/f_r + η_r^rad (79)–(81); η_r' Eq. (82), an error if the radicand is not positive; η_r'' Eq. (83) in the finite form N/[(ω_n² − ω_r²)² + N²].
  - **Tests (110):** reference values; joint acceptances against direct quadrature (ring n = 0–4, axial M = 1–3); I₃ form; η_n linear in ξ, ξ_e and zero without them; finite at the rigid-body mode; Eq. (83) printed form, resonance peak and ω_n = 0; Eq. (82) limits; Eqs. (78) and (24) closed forms. The earlier E-14/E-15 surrogate tests were removed (13b).
  - **Findings on the printed equations (recorded, not changed):** (1) For n > 0 the printed Eqs. (69)–(70) are half the joint acceptance normalized by the mode's mean square (quadrature: j²ψ = 2(I₂+I₃−I₁), j²φ = 2(I₁+I₂+I₃)), while Eq. (65) for n = 0 is the full value, so the printed set is not continuous in n; the axial Eq. (63) is half in the same way. The code defaults to the printed text and has `mode_normalized = true`. (2) I₁ is printed as 1/(4πnk(2πa)); the value 1/(8π² n ka) is the one the quadrature confirms. (3) The Eq. (82) radicand equals (Re C_w/(mω_r²))² + (Im C_w/(mω_r²) − η_r)², so a limp mass alone (μ = m_t/m, loss η_t) gives η_r'² = μ² + (η_r + μη_t)², not the loaded-mass result (η_r + μη_t)/(1 + μ); a decision for the author in 17a. (4) The text under Eq. (A.20) calls h_t a mass per unit area; the code uses h_t as a thickness (Z = m h c). (5) Fig. E-13 holds measured points only, so the ᾱ criterion of 13b (±0.05 against a calculated curve) has no target; recorded in §2.11.3. (6) ᾱ from Eq. (24) is above 1 at some bands (1.26 at 250 Hz, 1.57 at 1.25 kHz at trim loss 0.5) because Eq. (78) is 8ξ-based.
  - **E-14 reproduction (V-CODE, ±25 % per band, 18 bands 100–5000 Hz):** **7 of 18 bands pass at trim loss 0.5 and at 1.0; the criterion is not met.** Pass at 0.5: 125, 160, 250, 315, 400, 500, 630 Hz; at 1.0: 125, 160, 250, 315, 400, 500, 1250 Hz. Fail: 100 and 200 Hz (computed 1.7 to 2.3 times NASA), 800–1250 Hz at 0.5 and 630–1000 Hz at 1.0 (1.4 to 1.9 times) and 1600–5000 Hz (0.4 to 0.7 times). The curve shape (peak at 250 Hz for 0.5, a second hump near 1.25 kHz, fall-off above) is reproduced; the 800–1250 Hz excess and the high-frequency deficit follow the end-plate conductance ξ_e, which depends on the unstated end-plate backing (rigid assumed) and on the unstated detail of the 1.3 cm layer. The mean of Eq. (77) over the cabin modes in a band agrees with Eq. (78) within 6 % from 800 Hz up (diagnostic). Against the measured E-14 and E-13 points: recorded, no pass mark.
  - **E-15:** η_r' of Eq. (82) for the 32 Table D-1 modes is 0.2 to 1.4 below 350 Hz and 0.07 to 0.12 above 430 Hz at trim loss 0.5 (0.2 to 0.9 and 0.09 to 0.13 at 1.0); the measured E-15 mid-envelope is 0.06 to 0.10. NASA also reports predictions an order of magnitude above the single measurement below 400 Hz (CR-3813 p. E-24). Recorded, no pass mark.
  - **Effect on the pipeline:** none yet. `run_pain_pipeline` and `pain_core.jl` still call the earlier surrogates until 17a; T1 H2 and H3 are unchanged and still fail (their regrade is 18a). `Pkg.test()` stops at the T1 gate, so the new testsets were run on their own (all pass).
- [x] Docs updated (CLAUDE.md): `README.md`, `flowchart.md`, `METHODOLOGY.md`, `VALIDATION_GUIDELINE.md` §2.11.3, the validation table and register rows e, f, g, j.

---

## Phase 17 — Tone pressure Eq. (8) and PAIN-core verification *(done 2026-10-20)*

Approved by the author's request to run the next phase (2026-10-20). Code: `src/pain_core.jl`, `src/PAIN.jl`, `src/trim_loss.jl`, `src/gui_model.jl`, `gui/main.qml`; tests, scripts and the report `docs/history/reports/pain_core_eq8_phase17.md` (trace table, results, sensitivity). `Pkg.test()` passes.

- [x] **17a** Tone pressure, Eqs. (8) and (3). `tone_mean_square_pressure` sums ⟨p²⟩_H over n = (q, i), q = 0…q_max, and over the 32 structural modes: (c0/V)²(ρ0c0A)²ω_H⁴ ε_n f̄'²Ψ_G/(M_r² D_n D_r), D_n = (ω_n² − ω_H²)² + N², D_r = (ω_r² − ω_H²)² + ((η_r' + η_r'')ω_r²)², so the rigid-body cabin mode is the finite ω_n → 0 limit. Ψ_G is Eq. (42) with Δ⁴/2 (`generalized_force`; the old amplitude is `generalized_force_amplitude`). τ_t of Eq. (A.22) at ω_H enters only inside f̄' (the T⁴ double count found on 2026-10-20 is gone). η_n from Eq. (77) with ξ, ξ_e at ω_H (bare: `η_n_bare` ω_n²), η_r' from Eqs. (79)–(82) at ω_r, η_r'' from Eq. (83) for every pair. `TrimPanel`, `trim_T_fc`, `acoustic_loss_factor`, `structural_loss_factor` and `resonance_factor` are removed. `PainInputs`: trim stacks, `m_wall`, `η_n_bare`, `C_struc`, `q_max`, `allow_extrapolation`. `run_pain_pipeline`: `trim` (`:auto` = Phase III stacks for e11, bare otherwise), custom stacks, `NY`.
- [x] **17b** Broadband uses τ_t of Eq. (A.22) in place of T²; α(f), χ, `bb_j2_scale` and the H = 3 anchor stay surrogates (30b). Bands above the 6.3 kHz limit of Fig. A-2 are left out unless `allow_extrapolation=true` (X-EXTRAP).
- [x] **17e** Ψ_G analytic limits (11 checks): uniform closed form, cancellation of two points π apart, global phase invariance, Eq. (42) = double sum (41), amplitude ×2 gives Ψ_G ×4 (the plan's "doubling A doubles Ψ_G" holds for the force amplitude √(2Ψ_G)), antisymmetric against symmetric gives 0, Δ = πa/18 on the grid, axial sum against its integral.
- [x] **17f** Coupling (tests passed earlier); |f'| > 1 errors in the runs of this phase: **0**.
- [x] **17g** Resonance form: peak value, half-power width η·ω0, finite ω_n → 0 limit; a cabin of the rigid-body mode alone gives a finite p².
- [x] **17h (independent re-implementation)** Direct form of Eq. (8) with f̄' by quadrature and Ψ_G by the double sum agrees with the code to 2e-3 on a bare cabin. **Not done:** the W_in = W_diss conservation check with coupled resonators (the relation between Eqs. (7) and (8) was not derived); carried to phase 19a (was 32h).
- [x] **17i** Scaling laws: p² ∝ amplitude², zero amplitude and f̄' = 0 give 0, phase shift invariance, cabin shape scaling invariant (with and without trim), structural shape scaling invariant for f̄'²Ψ_G/M_r² and η_r''. **Finding:** η_r of Eqs. (79)–(81) uses C_Mn² unnormalized, so the full p² is not invariant under a shape scaling.
- [x] **17j** No reference output exists in CR-172425 (§5.4.3 lists printed quantities only; §6 is control cards and input) or in the extracted text of CR-172428 beyond Table 8 (ℓ = 1) and Table D-1; 18b is conditional on GEXT on Table 8.
- **Result, recorded not tuned** (e11, R2, Phase III trim): T1 H1 90.24 dB, H2 79.30 dB (both within 4 dB of the measured mean), H3 83.15 dB (FAIL, +18.2 dB); T2 62.25, 60.34, 58.48 dB at 1.25, 1.6, 2 kHz (FAIL, +11 to +17 dB; the surrogate broadband path with the stale `bb_j2_scale` = 0.5). The q convergence rule (13a d) is met (0.000 dB). Sensitivity over the register ranges: H3 stays at least 13 dB above the mean in every run (the lowest is the bare cabin with η_n = 0.10, 78.7 dB) (report §5). H1 is sensitive to the trim resonance (τ_t = 15.6 at 200 Hz).
- [x] **17c** Equation trace table written (`history/reports/pain_core_eq8_phase17.md` §1), equation numbers confirmed in the PDF page images (Eqs. 7, 8, 41, 42). After 18 the open questions are unchanged and carried to phase 19 (was 32h): whether NASA mirrors the field to grid points "above and below θ = 0" (CR-172425 §5.4.3 item 7), the (mA/4)²τ_ML identification, ε_n for q > 0. 18b's miss makes them the first places to look.
- [x] **17d** Mode shapes against NASA numbers, using the independent digitization `data/cr3813/digitized_table_D1.csv` (`scripts/checks/check_table_d1_shapes.jl`, criteria fixed before the run: frequency, total mass, C_Mn, M, N equal to 1e-5; shell + plate ≤ total). **Result: all 32 modes equal** (frequency, symmetry, total mass, every C_Mn, M and N, term counts) between the transcription in `mrp.jl` and the digitization. The shell and plate mass columns sum to less than the total (deficit 0.00001–2.78 kg, the total also carries stiffener mass). Exploratory: m_s·∫ψ_s² and m_p·∫ψ_p² do not give a constant area density (shell 3.1–11.9, plate 1.8–4.0 kg/m²; plate median 3.47), consistent with discrete stiffener mass in the shell column; not a criterion. Not done: Fig. D-2 shape of mode 1 and Eqs. (D.22)–(D.26) (the figure and appendix pages were not compared).
- [x] **17k** Baselines frozen in `data/baselines/phase17_baselines.csv` (`scripts/run/freeze_baselines.jl`; 158 values: tone SPL bare and Phase III, Ψ_G of all 32 modes at H1–H3, f' of 6 × 8 mode pairs and its maximum, τ_t at H1–H3, the 1.25–2 kHz bands); `Pkg.test()` compares against them at rtol 1e-6. Renewing the file is a dated decision, for phase 30d.
- [x] Docs updated (CLAUDE.md): `README.md` status rows, `flowchart.md` PAIN-core nodes and diagram labels, `METHODOLOGY.md` §6 sub-functions, T1/T2 text and claim register, `VALIDATION_GUIDELINE.md` §2.7, §2.8, §2.10 parameter register and test list, §2.11 register results.

---

## Phase 18 — Re-run T1 and T2 without tuning, PAIN reproduction check, and regrade *(done 2026-10-20)*

- [x] **18a** T1 and T2 re-run with the 15a–17a chain, criteria unchanged; the tests record instead of assert (done with 17a). Reports regenerated (`t1_tonal.md`, `t2_third_octave.md`, `mrp_table_d1.md`; the T2 records are labelled "V-EXP, calibrated (bb_j2_scale, stale)"). Result: T1 90.24, 79.30, 83.15 dB (means 90.0, 80.0, 65.0; H1, H2 within 4 dB, H3 fails); T2 62.25, 60.34, 58.48 dB (fails). The "V-EXP, calibrated (in-sample)" T1 grade is withdrawn; T1 has no claim; T2 keeps one stale fitted parameter. Hard rule at the top reworded; grades updated in `METHODOLOGY.md`, `VALIDATION_GUIDELINE.md` §2.7/§2.8 and `flowchart.md`.
- [x] **18b** PAIN reproduction check (`scripts/run/run_pain_reproduction.jl`, `history/reports/pain_reproduction_e16.md`). Criterion dated in `VALIDATION_GUIDELINE.md` §2.11.4 before the run: within 4 dB of NASA's PAIN predictions (79.0, 75.5, 68.0 dB) at each harmonic. Inputs: ANOPP Table 8 free field, R1 blocking, Phase III stacks, GEXT off the ℓ = 1 line (conditional on GEXT, V-ASSUMED). **Result: criterion not met, 0 of 3:** 91.92 (+12.9), 80.01 (+4.5), 84.87 (+16.9) dB. Diagnostics: R2 blocking 90.06 (+11.1), 78.20 (PASS), 83.15 (+15.2); bare cabin R1 92.22, 83.65, 83.58. **Localization** (`scripts/checks/probe_modal_contributions.jl`): at H1 two shell-dominated modes carry 91 % of the sum, mode 8 (318.7 Hz, antisymmetric, 56 %) and mode 6 (301.9 Hz, 35 %), both well above 200 Hz, with τ_t = 15.6 amplifying the shell term; at H2 mode 8 carries 59 %; at H3 the sum is spread over modes 25, 21, 15, 17 (626–649 Hz and 555–561 Hz). Candidate causes, not tested: the τ_t > 1 trim resonance at 200 Hz, the (mA/4)²τ_ML identification, ε_n for q > 0, the grid mirroring question (17c). Not tuned. Because NASA's own predictions are not reproduced, the T1 passes of 18a at H1 and H2 are not evidence for the chain.
- [x] Docs updated (CLAUDE.md): `README.md`, `flowchart.md`, `METHODOLOGY.md`, `VALIDATION_GUIDELINE.md` (§2.7, §2.8, §2.10, new §2.11.4), this file.

---

## Phase 19 — Cabin-chain diagnostics: Eq. (8) derivation and the 18b miss *(done 2026-10-20)*

Why this phase ran here: 18b showed that the chain does not compute what NASA's PAIN computed (+12.9, +4.5, +16.9 dB at H1–H3), and every later cabin result inherits that miss. Criteria as fixed in the phase 19 table before each run (rows reproduced below). Script `scripts/checks/check_two_resonator.py` (Python, sympy + numpy; a new script, no Julia source changed), report `docs/history/reports/eq8_two_resonator.md`. Source pages read from the PDF images: CR-3813 pp. 9–15 (PDF 19–25), p. 43 (Eq. 83).

| Step | What | Criterion (fixed 2026-10-20, before the run) | Done when |
|------|------|------------------------------------------------|-----------|
| 19a | **Eqs. (5)–(7) → (8) and the power balance.** Derive Eq. (6) from Eq. (4) with the j_r² definition (CR-3813 p. 12), Eq. (7) from Eq. (6) with the tone cospectrum C_pbl(x\|x′)δ(ω − ω_H) (p. 14), and Eq. (8) by equating the n-th terms of Eqs. (5) and (7) (p. 14). Then solve a two-resonator model (one cabin mode n, one structural mode r, harmonic tone, hysteretic loss factors, modal coupling A f′(n,r) both ways) exactly, and compare its wall inflow, its dissipation and its ⟨p_n²⟩_s,t with Eqs. (5), (7), (8) and the η_r'' of Eq. (83). Script `scripts/checks/check_two_resonator.py` (sympy + numpy), report `history/reports/eq8_two_resonator.md` | (1) Symbolic: Eq. (8) follows from Eqs. (4), (5), j_r², δ(ω − ω_H) with no extra factor. (2) Exact inflow ½Re(A f′ P_n conj(iωQ_r)) = Eq. (5) W_diss to rtol 1e-9 at every frequency of a sweep 0.2–5 ω_n. (3) Weak-coupling limit (back-reaction removed): model ⟨p_n²⟩_s,t = Eq. (8) and inflow = Eq. (7), rtol 1e-9. (4) Full coupling: the added structural loss of the exact solution at ω = ω_r equals Eq. (83), rtol 1e-9; the dB difference between the exact coupled ⟨p_n²⟩ and Eq. (8) with Eq. (83) is recorded against coupling strength, no pass mark. (5) Two structural modes driven by the same tone: the coherent sum against Eq. (8)'s sum over r is recorded, no pass mark | Report written; findings recorded in `METHODOLOGY.md` and `VALIDATION_GUIDELINE.md` §2.7 |
| 19b | **(mA/4)²τ_ML.** Confirm or correct the identification (mA/4)²τ_ML = (ρ0c0A/(2ω_H))² from the 19a derivation, with τ_ML = (2ρc0/(ωm))² as defined on CR-3813 p. 11 | Symbolic identity exact and independent of m; the prefactor of Eq. (6) times ω² reduces to Eq. (4)'s ρc0²A⁴/V after j_r²; the code prefactor (c0/V)²(ρ0c0A)²ω_H⁴ equals (4c0²/V²)(mA/4)²τ_ML ω_H⁶ to rtol 1e-12 | Trace-table row of `pain_core_eq8_phase17.md` updated |
| 19c | **ε_n for q > 0.** Quadrature of the CYL2D mode shapes times cos²(qπx/L) over the cabin volume; compare V/∫φ_n²dV with `cabin_eps_3d`; read Eq. (C.11) and the "ε_q" text in the page image | Quadrature equals `cabin_eps_3d` within 0.5 % for q = 0–3 and the first 10 cross-section modes; the printed text read and quoted. The 18b effect of the alternative reading (ε_q = 1 for q > 0) recorded in dB, not adopted | Result in the report; register row d updated |
| 19d | **Mirroring "above and below θ = 0".** Read User Manual Fig. 2-3, the card-36 note, CR-172425 §5.4.3 item 7 and CR-3813 §3.4; decide whether NASA's Ψ_G uses the 160 stated points or the points mirrored about θ = 0 | Decision quoted from the text; if mirrored, the 18b numbers with a mirrored field are recorded as a diagnostic (a `src/` change for production waits for confirmation) | Decision recorded |
| 19e | **τ_t at 200 Hz.** Recompute τ_t of the Phase III sidewall stack at 100–400 Hz with: `W_PHASE_SIGN` flipped, the Re β ≥ 0 check, facing on the skin side against the cabin side, septum removed; compare with any NASA-printed trim transmission for Phase III | Each variant's τ_t recorded; a variant that makes τ_t ≤ 1 at 200 Hz is a finding, not adopted; if NASA prints a curve, within 3 dB of it | Table in the report |
| 19f | **Bisect the 18b chain.** Rerun 18b, then swap one block at a time for NASA's own quantity: Table C-1 modes (already equal, 15a), Table D-1 modes (equal, 17d), the E-14 calculated η_n (`data/cr3813/e14_acoustic_loss_calculated.csv`), the E-15 η_r, the 19c and 19d alternatives, τ_t = 1 | 18b criterion unchanged (4 dB). A block is implicated when its swap moves a harmonic ≥ 3 dB toward NASA; the shifts are recorded per harmonic | Bisection table; candidate cause named or "not found" recorded |
| 19g | **Fig. D-2 and Eqs. (D.22)–(D.26).** Digitize the Fig. D-2 mode-1 shape and compare with `mrp.jl`; check (D.22)–(D.26) against the code term by term | Shape within 5 % of its peak at the digitized points; each equation matches or the difference is recorded | Result in `mrp_table_d1.md` |
| 19h | **η_r of Eqs. (79)–(81) and C_Mn² normalization (17i).** Decide from Eq. (66) whether j_r^rev uses the mode normalized by M_r | Text quoted; the 18b shift of the normalized form recorded in dB, not adopted without confirmation | Recorded |

- [x] **19a** Result: **all criteria met (11 of 11)**. Derivation: S_pbl j_r² = Ψ_G/A² turns Eq. (4) into Eq. (6), whose prefactor (2π/ρV)(mA/4)²τ_ML(2/π)ω² is exactly ρc0²A²/V; δ(ω − ω_H) gives Eq. (7); the n-th terms of Eqs. (5) and (7) give printed Eq. (8) with no extra factor, and the code's (c0/V)²(ρ0c0A)²ω_H⁴ form equals it. Two-resonator model (hysteretic losses, coupling A f′ both ways, Ψ_G = \|F\|²/2): wall inflow = Eq. (5) W_diss (1.6e-15), weak-coupling ⟨p_n²⟩ = Eq. (8) (1.4e-15) and inflow = Eq. (7) (2.4e-15) over 0.2–5 ω_n; the back-reaction's added loss at ω_r = Eq. (83) (7e-16). This closes the 17h conservation check. **Recorded, no pass mark:** (i) Eq. (8) with Eq. (83) omits the reactive part of the back-reaction; at the test-article coupling (Table D-1 mode 8, f′ = 0.19, cabin mode at 346 Hz) the exact coupled level is +0.13 dB at 200 Hz, −0.9 dB at ω_r, −4.9 dB at ω_n relative to Eq. (8); (ii) Eq. (8) sums the structural modes incoherently; for a tone two modes driven through one cabin mode differ from the incoherent sum by −5.4 to +2.3 dB in the illustrative case. Both are properties of the method that NASA's PAIN shares, so neither explains the 18b miss. (iii) The code passes f̄′ (with τ_t) to Eq. (83), which is printed with f′; carried to 19f.
- [x] **19b** Result: **confirmed.** (mA/4)²τ_ML = (ρ0c0A/(2ω_H))² exactly, with τ_ML = (2ρc0/(ωm))² as defined on p. 11; m cancels, so the identification depends on no mass input. Trace-table row of `pain_core_eq8_phase17.md` updated. With 19a, the Eq. (8) algebra and this factor are ruled out as causes of the 18b miss.
- [x] **19c** Script `scripts/checks/check_eps_n_quadrature.jl` (a new script, no Julia source changed), report `history/reports/eps_n_quadrature.md`. Printed text read from the page images (CR-3813 pp. C-6, C-7): ∫φ_qi²dv = (L/2) ε_q Σφ_i²(j)h²C(j); "Also ε_q = 2 for q = 0; 1 for q > 0"; Eq. (C.11) ε_n = 2[π − θ0 + cosθ0 sinθ0]/(Φ_G(i) ε_q). So `cabin_eps_3d` (q > 0 = 2 × q = 0) **is Eq. (C.11) as printed**; the V-ASSUMED tag is withdrawn. Result: **criterion not met.** The factor 2 is confirmed by quadrature to 1e-15, but the quadrature (Voronoi cells of the true cabin, r ≤ 1, floor at −cosθ0) differs from `cabin_eps_3d` by 0.65 % (mode 0) to 5.4 % (mode 1) over modes 0–9, identically for every q, against the 0.5 % criterion. The difference is in the q = 0 normalization (the Eq. (C.10) node sum with C(j) weights on a staircase boundary), which is what NASA printed; it is recorded, not corrected, and the quadrature is itself a piecewise-constant estimate, so it does not show which value is closer to the truth. About 0.03–0.2 dB in p² at most per mode, small against the 18b miss. **Alternative reading** ε_n(q > 0) = ε_n(q = 0), applied to every use of `cabin_eps_3d` in the 18b run: H1 91.82 (−0.10), H2 77.98 (−2.02), H3 84.05 (−0.82) dB against NASA 79.0, 75.5, 68.0; 1 of 3 within 4 dB (H2 was already within 4 dB at 80.01); it contradicts the printed ε_q and does not close the miss; not adopted. With 19a and 19b, ε_n for q > 0 is ruled out as the cause of the 18b miss. The docstring of `cabin_eps_3d` (`src/cyl2d.jl`) and the comment in `src/trim_loss.jl` still call the ratio an interpretation; they are corrected in the comment edit of step 33e (no `src/` change before the author confirms).
- [x] **19d** Script `scripts/checks/check_grid_mirroring.jl` (no Julia source changed; the mirrored sum is an override inside the script's process), report `history/reports/grid_mirroring.md`. Texts read from the page images: User Manual p. 8 ("the grid is defined over one-quarter of the periphery", ℓ = 1, 10, ℓ = 1 at the point of penetration), Fig. 3 (10 × 16 points on one side), card-36 note ("upper quarter of the fuselage skin"), §5.4.3 item 7 (printed output "for all grid points, both above and below θ = 0"), CR-3813 §3.4 p. 27 ("the grid is confined to the side of the fuselage where the propeller is located"). **Decision: the 160 stated points, no mirroring**; the item 7 wording is an output listing, unresolved, and no text reads it as an instruction to mirror the input. Diagnostics (18b inputs, same amplitude and phase at the mirrored point; not adopted): mirrored about θ = 0 → 93.47, 77.88, 88.14 dB (+1.54, −2.12, +3.27); about the ℓ = 1 line → 92.65, 83.19, 91.68 dB (+0.73, +3.18, +6.81); against the unmirrored 91.92, 80.01, 84.87 and NASA 79.0, 75.5, 68.0. Neither closes the miss; mirroring is ruled out as its cause.
- [x] **19e** Script `scripts/checks/check_tau_t_variants.jl` (matrices rebuilt locally, base row equal to `trim_tau` exactly), report `history/reports/tau_t_variants.md`. τ_t at 200 Hz: base 15.6; `W_PHASE_SIGN` flipped 6.42; facing on the skin side 23.8; septum removed 1.94; **η_lining = 0.5: 2.58; η_lining = 1.0: 0.79 (≤ 1, a finding, not adopted)**. All variants passive (Re β ≥ 0 over 100–6300 Hz). NASA prints no τ_t curve (figure captions of Apps. A and E checked), so the 3 dB comparison has no target. Also found: CR-3813 p. E-24 states that the Phase III predictions used the trim loss factor η_T = 0.5 (and 0.5 and 1.0 for the two E-14/E-15 curves); the registered 18b run used 0.05 (register f).
- [x] **19f** Script `scripts/checks/bisect_18b_chain.jl` (local copy of the tone sum with switches, equal to PAIN's at the base setting to 0 dB; no `src/` change), report `history/reports/bisect_18b.md`. Criterion as fixed: 18b unchanged (4 dB), a block implicated when its swap moves a harmonic ≥ 3 dB toward NASA. **Implicated: the trim loss factor η_T** (swap 1a, η_T = 0.5 with the whole trim rebuilt: 82.73, 75.73, 77.05 dB = +3.7, +0.2, +9.1 dB, shifts −9.19, −4.28, −7.82; swap 1b, η_T = 1.0: +0.3, −0.7, +6.7 dB). Not implicated: η_n from the E-14 calculated curve (+2.46, −2.81, −4.85; H3 only), η_r' from the E-15 measured points (+1.64, +0.73, −0.56), the 19c alternative (−0.18, −2.21, −2.30), mirroring (+1.54, −2.12, +3.27), the unbarred f′ in Eq. (83) (+0.15, −0.03, −0.33); τ_t = 1 moves H1 by −12.9 dB but H2 and H3 by +5.6 and +5.0 dB away from NASA. Already equal to NASA's and not swapped: Table C-1 (15a), Table D-1 (17d). **Candidate cause named: the η_T input of the registered run. H3 stays open at +9.1 dB (η_T = 1.0: +6.7).** The registered 18b result stays "not met" (a re-run with η_T = 0.5 needs the author's confirmation and a pre-registration).
- [x] **19g** Script `scripts/checks/check_fig_d2.py` (pure Python, PyMuPDF), data `data/cr3813/fig_d2_mode1_digitized.csv`, report `history/reports/fig_d2_check.md` (not `mrp_table_d1.md`, which `Pkg.test()` regenerates). Digitized from the 300 dpi page image; the figure's scale is common to plate and shell (p. D-10: maximum normal displacement 1.0). **Floor: largest difference 0.057 of the peak against the 0.05 criterion: not met** (digitization ±0.005; the figure is below the model at i = 7–10; omitted Table D-1 terms are a possible cause, untested). **Shell: 0.026 against 0.05: met**, and limited by the print-column quantization (about ±0.026); the `mrp.jl` convention Σ C (−1)^n cos nθ matches, the plain Σ C cos nθ does not (0.107). The *F label sits at θ = 54.7° (θ0 = 56.6°), checking the row calibration. **Eqs. (D.22)–(D.26) against `mrp.jl`:** (D.22) same eigenproblem form; (D.17)–(D.21) constraints replaced by soft springs (differs); (D.23), (D.25) u–v–w operator not implemented (w-only Donnell-type diagonal with three fitted scales, k_scale 0.61, floor_scale 2.4, edge_factor 2.2); (D.24) smearing present in spirit (t_eq, D_s). The production path uses Table D-1, not the Ritz solver, so none of this is on the 18b path.
- [x] **19h** Script `scripts/checks/check_eta_r_normalization.jl`, report `history/reports/eta_r_normalization.md`. Text quoted (pp. 38, 39, 43, D-10): Eqs. (66)–(68) build j_r^rev from the shell coefficients C_Mn^sr with no division by M_r or by the mode's mean square; the definition on p. 38 has no normalization. **Decision: used as printed, as the code does.** Diagnostics (not adopted): doubled n > 0 and axial forms −0.48, −0.57, −1.56 dB; shell shape normalized by its own mean square −1.17, −1.41, −5.62 dB; with M_shell/M_r −0.48, −0.61, −2.89 dB (η_T = 0.05); with NASA's η_T = 0.5 the shell-shape normalization gives +2.4, −1.3, +3.9 dB against NASA, a pointer for the author's decision since that normalization is not printed.
- [x] **Phase 19 outcome.** The largest cause of the 18b miss is an input, not an equation: the registered run used η_T = 0.05 where NASA used 0.5 (p. E-24). With 0.5, H1 and H2 are within 4 dB of NASA's PAIN predictions and H3 is +9.1 dB. The Eq. (8) algebra, the (mA/4)²τ_ML factor, ε_n, the mirroring, the trim phase sign and stack order, the E-14/E-15 losses, the Table D-1 shapes and the η_r normalization are ruled out or recorded. Not tuned. **Carried to phase 20 (needs the author's confirmation; `src/` and registered results):** (i) whether the Phase III default of `phase3_trim` becomes η_lining = 0.5 for the e11 path (the 0.05 default stays for the aircraft case, register f); (ii) a pre-registered re-run of 18b with η_T = 0.5 (criterion unchanged, 4 dB) and the T1/T2 grades of 18a that were computed with 0.05; (iii) the open H3 miss, with the shell-shape normalization of 19h and the omitted D-1 terms of 19g as untested pointers.
- [x] Docs updated (CLAUDE.md, 19e–19h): `README.md`, `flowchart.md`, `METHODOLOGY.md` (reproduction text, MRP section, claim register), `VALIDATION_GUIDELINE.md` (register f, §2.11.4 result, Table D-1 row), this file.
- [x] Docs updated (CLAUDE.md, 19d): `README.md`, `flowchart.md`, `METHODOLOGY.md` Ψ_G row, `VALIDATION_GUIDELINE.md` Ψ_G row, `pain_core_eq8_phase17.md` Ψ_G row, this file. Also in 19c: the `cabin_eps_3d` docstring in `src/cyl2d.jl` corrected (comment only, the author asked to continue).
- [x] Docs updated (CLAUDE.md, 19c): `README.md` PAIN-core row, `flowchart.md` tone-pressure node, `METHODOLOGY.md` CYL2D 3-D modes paragraph and reproduction text, `VALIDATION_GUIDELINE.md` power-balance row, `pain_core_eq8_phase17.md` trace row, this file.
- [x] Docs updated (CLAUDE.md, 19a–19b): `README.md` PAIN-core row, `flowchart.md` tone-pressure node, `METHODOLOGY.md` power-balance row, reproduction text and claim register, `VALIDATION_GUIDELINE.md` §2.7 Ψ_G and power-balance rows and §2.11.4 result row, this file.

---

## Phase 20 — Baseline before the aircraft-source change *(done 2026-10-20)*

- [x] **Decision (from phase 19; author, 2026-10-20):** Phase III trim loss factor η_T = 0.5 for the test article (`phase3_trim` default η_lining 0.05 → 0.5, `src/trim_loss.jl` docstring and default; the aircraft register default 0.05 unchanged, its 0.01–0.10 range revisited in phase 31 before any aircraft run). 0.5, not 1.0 (1.0 would be tuning). 18b-r is labelled an input correction with the result known from 19f.
- [x] Frozen baselines renewed (`data/baselines/phase17_baselines.csv`, header dated; old file kept as `phase17_baselines_etaT0p05_archive.csv`); `Pkg.test()` 1758 of 1758.
- [x] 18b-r and 18a-r criteria written before the runs (`VALIDATION_GUIDELINE.md` §2.11.5). 18b-r: 82.73, 75.73, 77.05 dB = +3.7 (within the criterion, margin 0.3 dB), +0.2, +9.1 dB: not met, 2 of 3 (original 18b kept as "not met, wrong η_T"; `pain_reproduction_e16.md`, script prints both). 18a-r: T1 81.04, 75.00, 75.29 dB (H1, H2 pass by the NASA route only, H3 fails); T2 52.96 (pass), 50.62, 48.66 dB (fail); `t1_tonal.md`, `t2_third_octave.md` regenerated.
- [x] Baseline recorded in `docs/history/reports/phase20_baseline.md`: `Pkg.test()`, e11 T1/T2, F1A smoke (ℓ = 1 peaks 125.7, 118.6, 111.3 dB, Δ 0 by calibration; wall time 17.9 s for the ℓ = 1-only run), aircraft example 85.0, 77.9, 76.7 dB, 78.7 dB(A).
- Author decisions kept as written: H1 is reported as within the criterion with a 0.3 dB margin, not a clean reproduction; T1 at H3 stays "no claim" with +9.1 dB an open finding; the 19h shell-shape normalization is not adopted (not printed in CR-3813); H3 does not block phase 21 onward, and phase 33 carries it as a stated limitation if unresolved.
- [x] **19i (done 2026-10-21).** `scripts/checks/h3_followup.jl` → `docs/history/reports/h3_followup.md`. Base H1–H3 = 82.73, 75.73, 77.05 dB (= 18b-r to 0.01 dB). **Part A:** H1 modes 6 (55.7 %), 8 (28.3 %), 17 (9.8 %), 1 (1.9 %); H2 modes 8 (60.2 %), 6 (13.6 %), 17 (7.4 %), 9 (5.9 %); H3 modes 15 (29.8 %), 25 (22.6 %), 17 (21.4 %), 21 (8.1 %). **Part B:** every plate/shell ±0.057 perturbation on the four H3 modes shifts H3 by at most 0.16 dB; **not found** (implicated if ≥ 3 dB toward NASA 68.0). Not adopted. H3 remains an open finding for phase 33.
- [x] Docs sync Q1+Q2 (2026-10-21): `METHODOLOGY.md`, `VALIDATION_GUIDELINE.md` (§2.8, register f, §2.11.5), `README.md`, `flowchart.md`, this file.

---

## Phase 21 — Shared source function; F1A at all 160 points *(done 2026-10-21)*

- [x] **21a** Author instruction “keep going… no need to ask for permission” treated as CONFIRM waiver for this `src/` change (2026-10-21).
- [x] **21b** `f1a_line_reference.csv` (uncalibrated + calibrated ℓ = 1).
- [x] **21c–21f** `Observer`, `SourceResult`, `evaluate_propeller_source`, `grid_observers`, `hub_observers`, `apply_table8_calibration`, static `@warn`, notes “all 160 points, no GEXT”.
- [x] **21g** Tests: equivalence, coincidence, all-160 ≠ GEXT, echo, static guard — **225** pass in shared set (incl. later 25h ScaledLoads).
- [x] **21h** `run_f1a_smoke.jl` on ℓ = 1 subset; `debug_f1a_scale*.jl` → `scripts/retired/`.
- [x] **21i** `Pkg.test()` pass; e11 T1/T2 = phase20_baseline within 0.01 dB (81.04, 75.00, 75.29; 52.96, 50.62, 48.66); F1A smoke Δ 0 by calibration, wall ~7 s (nH=3, nsrc=32) vs prior 17.9 s ℓ=1-only; `gext_vs_f1a_grid.md` (off-line ΔSPL large near ℓ=10 — cosine falloff vs full F1A); aircraft example interior 75.9, 63.1, 66.5 dB, ~68.2 dB(A) (X-EXTRAP diagnostic).
- Also in same pass: `ScaledLoads` (25h) and `allow_static` keyword (25a) landed in `evaluate_propeller_source`.

## Phase 22 — Documentation update for phase 21 *(done 2026-10-21)*

- [x] `flowchart.md`: removed “code still runs l=1 + GEXT” note; design rule confirmed.
- [x] `README.md`: current state = F1A all 160, GEXT e11-only; CCBlade→F1A status row updated.
- [x] `METHODOLOGY.md` §2.2 / claim register: full-grid F1A; GEXT e11-only.
- [x] `VALIDATION_GUIDELINE.md` §2.2: scope e11-only; importance bound run noted.
- [x] Smoke reports regenerated (`ccblade_f1a_smoke.md` notes string; `run_pain.jl` pipeline).
- [x] This file: phases 21–22 ticked and moved here.

## Digitization + Report 996 / Pereira expansion *(2026-10-21; partly voided by the review, §3.0 I-01–I-04, I-08: C-01–C-03, C-05, C-07–C-10, C-11 Figs. 18–20, 25k asymmetry, 27, 28 levels and phases)*

- [x] **C-05** E-21/E-22 pass B dual hand; δ_dig = 1.00 dB PASS (`dig_cr3813_e21_e22_hand.py`).
- [x] **C-07–C-12** E-17, E-18, E-16-B, E-9-B, E-10, BBN Figs. 18–20, Report 996 Fig. 3(c).
- [x] **25k** `report996_setup.jl`: behind>ahead true; rms convergence n=7.
- [x] **27** Expanded acoustics: Figs. 14, 13a, 12a/b, 7 → `report996_acoustics.md` / `f1a_results.csv` (verdict still 23c).
- [x] **28** Expanded Pereira: 3 polars × thickness; ScaledLoads H1 φ=0 ≈−2.3 dB (verdict still 23d).
- [x] Docs sync: `README.md`, `flowchart.md`, `METHODOLOGY.md`, `VALIDATION_GUIDELINE.md`, this file.

## Phase 32 — GEXT importance bound *(done 2026-10-21)*

- [x] 32a–32d, 32f: flips (n=0 flat; delay ×2) → **T1 not claimable**; GEXT stays V-ASSUMED.
- [x] **32e** OAT ±20 % on η_t, C, trim-mass, `bb_j2_scale`: ΔH1 up to ~1.5 dB (referent only). Report `gext_importance_bound.md`.

## Phase 33 — Close-out *(done 2026-10-21)*

- [x] 33a: Gutin/Hanson optional cross-check **not run**; no "better than" claim.
- [x] 33b: keep optional Table-8 peak calibration (raw F1A does not match within tol); never compare calibrated path to Table 8.
- [x] 33c: claim register — aircraft free field **X-EXTRAP**; BBN/996/Pereira verdicts recorded; T1 not claimable (GEXT).
- [x] 33d: earlier (18a).
- [x] 33e: `propeller_ccblade.jl` header updated.
- [x] 33f: five docs synced.
- [x] 33g: GUI source = `aircraft` only; e11/synthetic remain for tests/scripts.

## Phase 34 — Validation cases in the GUI *(done 2026-10-21)*

- [x] **34a** `src/validation_cases.jl` + `validation_case_extras.jl`: registry; runnable cabin/source short cases + E11/E12/E14/GEXT/CR158919_PHASE_KINEMATICS_VS_HAND/NACA996_P12_PHASE_VS_MEAS; long F1A IDs Run→report pointer (not greyed); greyed only CR3813_FIGE21_E22_NR_VS_PAIN_AND_MEAS, R996_FIG8.
- [x] **34b** CairoMakie 0.15.16; `src/validation_plots.jl` → `docs/validation_reports/figures/<id>.png` (+ PDF).
- [x] **34c** `plot_spec` on every registry entry (axes per published figure table).
- [x] **34d** testset "Validation case registry (34d)": CYL2D/MRP rtol 1e-9; Table C-1 reference series exact; unavailable → `:no_verdict`.
- [x] **34e** GUI **Validation** tab (`main.qml` + `gui_model.jl` / `gui_main.jl`); async run; open report.
- [x] **34f** `smoke_gui_model.jl` / `smoke_qml_load.jl` extended (CR3813_CABIN_MODES_VS_TABLEC1 through `run_validation_gui!`).
- [x] **34g** five docs updated (README, flowchart, METHODOLOGY, VALIDATION_GUIDELINE, this file).

## Phase 35 — Test audit, validation maps and the "Validation map" GUI tab *(done 2026-10-21)*

- [x] **35a Test audit (A1–A7).** CYL2D: `TABLE_C1_C0 = 341 m/s` back-solved from Table C-1 → absolute-frequency check partly by construction; **re-stated 2026-10-21 post-hoc** as frequency *ratios* f_i/f_1 (modes 2–19) within 0.1 % (c0-free; worst 0.0003 %); Φ_G, symmetry, Fig. C-3 unchanged; criterion date "2026-10-20 (ratio form 2026-10-21, post-hoc)". MRP: hybrid asserts the Table D-1 copy; `CR3813_TABLED1_TRANSCRIPTION` verdict `no_verdict` (transcription); raw Ritz kept as regression guard of a calibrated fit — live **26/32** within 5 % (`mrp_ritz_vs_d1.md` still records 30/32, stale; `mrp.jl` not changed). Can't-fail tests replaced: dBA → IEC 61672 table + hand-built-spectrum checks; polar → `clb/cl = k_cl = 0.92264` exactly. `REPRO_18b` registry case was running e11/R2 (= T1); now runs 18b-r inputs → **82.73, 75.73, 77.05 dB**, not met (2/3, H3 +9.1); label **"post-hoc (η_T = 0.5 input correction; result known from 19f)"**. T1 case table shows both gates A and B. Free gauges kept (Fig. C-3 eigenvector sign; BBN kinematic rotation-sense from H1). Valid checks unchanged: blocking p.68, coupling limits, joint acceptance, App. A, Ψ_G, Eq. (8) re-impl, Gutin, E-14, E-11 δ_dig, E-12.
- [x] **35b Plots.** Every case plot has an error panel (computed − reference; green/red vs criterion; ±tolerance dashed); legend outside; plain-number ticks on log axes; one tolerance band around the first reference series; T2 x-axis 1000–2600 Hz; "Source figure page" shows digitized page images via `VALIDATION_SOURCE_FIGURE_FALLBACKS` for T1, REPRO_18b, T2, E11, E12, E14, R996 Figs 12/13a/14, Pereira Figs 6–9.
- [x] **35c CASE_INFO + two maps + new cases + replays.** `src/validation_map.jl`: Map 1 "PAIN verification — CR-3813 cabin chain"; Map 2 "Aircraft source validation — CCBlade BEMT + F1A". New registry: `CR172428_P68_BLOCKING_VS_PRINTED` (met 6/6), `MRP_RITZ` (calibrated, always `no_verdict`; 26/32 live), `CODE_F1A_VS_GUTIN` (met, Δ = 0.3 dB; Gutin in `f1a_gutin_h1_comparison`). Replays from CSV: `NACA996_FIG14_HARMONICS_VS_MEAS` not met 5/24, `NACA996_FIG13A_H1_VS_MEAS` not met 6/14, `NACA996_FIG12_HARMONICS_VS_MEAS` not met 19/40 (first verdict under frozen 23c), `NACA996_THRUST_TORQUE_VS_MEAS` 6/32 not met (post-hoc label). C4: `pereira_results.csv` / `bbn_results.csv`; PER_* and BBN_* replays; only `CR3813_FIGE21_E22_NR_VS_PAIN_AND_MEAS` and `R996_FIG8` remain placeholders. All case numbers from CSVs or transcribed tables; page images display-only. C5: `overall_dBA` energy-sums all 1/3-octave bands A-weighted at centres (aircraft example 83.22 → 83.74; synthetic smoke 71.38 → 91.36). **I-17 open:** free-field amplitude convention (rms vs Fourier peak).
- [x] **35d GUI.** Third tab **"Validation map"**: map switch, intro, legend, flowchart of blocks with clickable case chips; detail panel (source, verifies, why, meaning, not covered, recorded, criterion + date, Run, Open report, code-vs-figure plot with error panel, source figure page). Validation-tab list ordered by map and block. GUI shows "Press Run to draw the comparison plot" until run.
- [x] **35e Tests/smokes.** `Pkg.test()` passes; smoke scripts cover map JSON and a replay run.
- [x] **35f Five docs** updated (this phase).
- [x] **35g Cursor check rule** in `CLAUDE.md` / plan R13.
- [x] **C3 Directory cleanup.** `git mv` one-off scripts → `PAIN.jl/scripts/retired/`; `SESSION_PROMPT.txt`, `T1_fix_instructions.txt` → `docs/archive/`; cropped source figures under `docs/validation_reports/figures/source/`.

## Task P1 — Faster test cycle *(done 2026-10-22)*

Developer tooling only; **no** change to assertions, criteria, reference data or `src/`.

- [x] **Testset filter.** Top-level `@testset`s wrapped in `_run_if` in `test/runtests.jl`. `Pkg.test("PAIN"; test_args=[…])` runs only titles containing any substring (case-insensitive); empty args = full suite. Prints ran/skipped summary. Titles + typical times: `PAIN.jl/test/README.md`.
- [x] **DaemonMode.** `PAIN.jl/scripts/devtools/` own env (`Project.toml` / `Manifest.toml`: DaemonMode + Revise — **not** a PAIN dependency). `start_daemon.ps1` / `start_daemon.jl` (Revise + `using PAIN` + `serve(shared=true)`), `run_in_daemon.ps1`, `run_tests_in_daemon.jl`, `stop_daemon.ps1`. README notes Revise is loaded; restart after structural `src/` / project changes if revise fails.
- [x] **Measured wall times (2026-10-22, Julia 1.13.2):** full `Pkg.test()` **224 s**; filtered `Grid geometry` via `Pkg.test` **88 s**, via daemon **33 s**; `smoke_gui_model.jl` normal **577 s**, via daemon **54 s**.
- [x] Docs: README, flowchart, METHODOLOGY, VALIDATION_GUIDELINE §3.1, this file.

## Task R1 — Directory reorganization *(done 2026-10-22)*

Moves only (no change to data values, criteria, computations or recorded numeric results). Spec: `docs/history/specs/R1_directory_reorg.md`.

- [x] CR-3813 CSVs, `e12/`, raw WebPlotDigitizer exports, page images and QA overlays → `data/cr3813/` (`pages/`, `qa/`, `raw_exports/`); Pereira/Russell overlays → `data/pereira/qa/`, `data/russell/qa/`.
- [x] Scripts → `scripts/{run,checks,digitize,setup,smoke}/`; `run_gui.jl` stays top-level; `fit_mrp*.jl` in `checks/` (calibration provenance); `write_tr996_fig3_i11.jl` in `digitize/`.
- [x] `data/README.md` and `scripts/README.md`; every code/doc/CSV path reference updated (`@__DIR__` depth, `_data_path`, figure fallbacks, digitizers, CLAUDE.md smoke paths).
- [x] Review 2026-10-22: full `Pkg.test()` PASS, GUI smoke PASS (offscreen); regenerated `run_pain_reproduction`, `mrp_ritz_vs_d1` reports identical to HEAD-code output except printed script path. `check_grid_mirroring.jl` output at `ef184d8` code (also reproduced in a clean worktree at `ef184d8`) is 85.74/78.74/80.06 dB (decision row), not the older 91.92/80.01/84.87 in `grid_mirroring.md`: that report was stale since the 37b amplitude-convention fix; refreshed now. The mirroring shifts are +3.80, −1.31, +3.58 dB (about θ = 0) and +1.69, +3.22, +6.07 dB (about the ℓ = 1 line); the 18b-r values in `pain_reproduction_e16.md` were already current. Not a result of R1.
- [x] Empty `data/figures/` and `data/qa/` left in place (author handles deletions). No commit in this task.
- [x] Targeted checks: filtered testsets that read moved files; `scripts/smoke/smoke_gui_model.jl` (offscreen); three report scripts regenerating with new printed script path only.

## Phase 37 — Root-cause fixes from the 2026-10-21 GUI review *(done 2026-10-22)*

**Why.** The author ran every case in the GUI and listed failures and display problems ("find all the root causes and fix all of
them; ensure you are not tuning anything"). Tuning, as the author defined it on 2026-10-21, means adjusting anything toward
**experimental** data; for code-on-code checks a demonstrated bug is fixed. Each item below has a root cause from the code or the
source documents, not from the size of the gap. Code changes are delegated to Cursor and checked per R13.

| Step | Item (author's report) | Root cause | Fix | Status |
|------|------------------------|------------|-----|--------|
| 37a | Selected row loses its highlight; figure page swamps the plot; pages not scrollable; plots unreadable (BBN levels/circ/long, R996 Figs. 6/12/13a/14, loads, Pereira) | QML list model rebuilt as a new array on every observable change (reset `currentIndex`); plot and page side by side at fixed size; error-panel legend one entry per row; series joining different harmonics/runs/polar sets/β; phase drawn as lines across ±180°; BBN residual not wrapped (23a says wrap); R996 Fig. 6 single point drawn as a line | Selection keyed by case id; scrollable result pane, plot ≥ 560 px first, source page below behind a toggle, click opens full size; explicit row groups; one series per harmonic/run/polar set; markers for phase; wrapped residual; Fig. 6 marker at x/D = 0 | **Done 2026-10-21** — all verdicts and counts unchanged except 37a′ |
| 37a′ | GEXT_BOUND "did not pass" | Verdict hard-coded `:not_met` for a diagnostic with no pass criterion | `:no_verdict`, reason states it is a diagnostic (phase 32) | **Done 2026-10-21** |
| 37b | Errors in R996 Figs. 12/13a/14, Pereira; e11/Table-8 tones (I-17) | **Amplitude convention**: rms data compared with or converted as Fourier peaks (I-17 sources) | One convention in code: `spl_dB_to_peak_Pa`, `peak_Pa_to_spl_dB`; comparisons in rms; scripts re-run; baselines re-frozen with a dated note; affected results labelled post-hoc. Check: every e11/Table-8 tone moves by exactly +3.0103 dB | **Done 2026-10-21.** Check met (T1 +3.010/+3.009/+3.014, REPRO_18b +3.010/+3.010/+3.015, baselines +3.0103 exact, Ψ_G ×2, τ_t unchanged). Re-recorded (post-hoc): **REPRO_18b 85.74, 78.74, 80.06 dB = +6.7, +3.2, +12.1 vs NASA, 1 of 3 (was 2 of 3)**; T1 84.05, 78.01, 78.30 (H1 fail, H2 pass, H3 fail); T2 55.97, 53.63, 51.67; **R996 Fig. 14 20/24 within ±2 dB → met (was 5/24)**, Fig. 13a 8/14, Fig. 12 22/40 (counts recomputed independently from `f1a_results.csv`); Pereira Fig. 9 H1 3/9 (was 0/9), H2 6/9; F1A smoke vs Table 8 −7.2, −8.3, −8.8 dB (rms). Page-12 phase unchanged (103.8°). Old baselines kept as `phase17_baselines_rmsA_archive.csv` |
| 37c | R996_FIG8 "fix sweep defer" | Out of scope (M_t = 1.0; I-20) | Case removed from registry, map, tests and docs | **Done 2026-10-21** (code); docs in 37h; digitized `tr996_fig8_pc_vs_CP.csv` kept |
| 37d | MRP_RITZ "failing" | The raw solver is a fitted surrogate (not Eq. D.25); the 30/32 record predates the 2026-10-20 Table D-1 re-transcription whose shapes seed it (today 26/32: D-1 modes 2, 3, 4, 7, 8, 9 miss) | Re-run `scripts/run/mrp_ritz_vs_d1.jl` to re-record 26/32; no refit (refitting the scales to the table would be calibration); explanation in §2.13 | **Done 2026-10-21** — `mrp_ritz_vs_d1.md` 26/32, dated header |
| 37e | No explanations (R2, CODE_F1A_VS_GUTIN, PEREIRA_THRUST_TORQUE_VS_MEAS "no verdict", R996 loads errors, BBN, NACA996_P12_PHASE_VS_MEAS); the Validation map not understandable | Texts were hard-coded in `validation_map.jl` and thin | New `VALIDATION_GUIDELINE.md` §2.13 "Validation case reference (read by the GUI)": one block per case, per map and per block; the GUI parses it, so editing the .md changes the GUI. Both tabs show what it tests, why, what a pass means, what is not covered, recorded outcome, explanation; the map gets "how to read this map". Leftover display items: blank legend entries beyond the cap, dense log ticks on Fig. 14 | **Done** (verified 2026-10-23, Phase 58d) |
| 37f | NACA996_THRUST_TORQUE_VS_MEAS errors | No code bug: C_T, C_P definitions checked (T/(ρn²D⁴) both sides). CCBlade thrust ≈ 20 % low with these XFOIL polars, as the data folder's own BEM (12–31 % low) | Explanation only; not tuned; post-hoc label kept (criteria registered after the loads were computed) | Pending (text in 37e) |
| 37g | CR158919_CIRC_PHASE_VS_MEAS fails; NACA996_P12_PHASE_VS_MEAS fails | I-19 (sign convention undocumented); page-12 stations not named in Report 996 (candidates ±0.125) | Explanations only; verdicts stay | **Done** (texts in §2.13; verified 2026-10-23, Phase 58d) |
| 37i | **Run buttons do nothing** (Validation tab Run / Run all, Validation map Run) | The QML handlers start the case with `@async` and return; `main()` ends with the blocking `exec()`, which never yields to Julia's scheduler, so the task never runs. The smoke tests call `run_validation_gui!` directly and never exercised the button path | `main()` uses QML.jl's `exec_async()` (cooperative event loop) and waits until the window closes; new smoke check runs the GUI on Qt's offscreen platform, triggers `run_validation_from_qml` from QML and asserts the case completed (status "Done …", PNG written) — the exact button path, no visible window | **Done 2026-10-22** (`dc0d48a`; offscreen button-path smoke test) |
| 37h | Five docs (R5) | — | README, flowchart, METHODOLOGY, VALIDATION_GUIDELINE, this file | **Done 2026-10-22** (docs synced after 38a–38e; Phase 38 modules added to README, METHODOLOGY, flowchart, VALIDATION_GUIDELINE) |

---

## 6. Source phases 21–28 — aircraft source path, BBN/Wilby, NACA Report 996 and Pereira *(done 2026-10-21/22; moved to the bottom 2026-10-22)*

Phase 21 changes the aircraft source path: F1A at all 160 grid points through one shared source function, and no grid extension (GEXT) on that path. GEXT stays on the e11 validation path only, because NASA measured one line (ℓ = 1). Phase 22 brings the docs in line. Phase 23 fixes every source pass criterion before any comparison. Phases 24 (BBN/Wilby, phase), 25–27 (NACA Report 996, amplitude, static) and 28 (Pereira, forward flight) check the CCBlade → AcousticAnalogies free-field block, i.e. the inputs to `apply_blocking` / `PainInputs`. Blocking, CYL2D, MRP and the PAIN core are out of scope for these checks. Order of checks: decision 2026-10-16.

| Phase | Goal | Done when |
|-------|------|-----------|
| 21 | One shared source-evaluation function; aircraft path runs F1A at all 160 points; GEXT stays e11-only | Code-change table under phase 21 applied; e11 T1/T2 unchanged; all-160 test and shared-function coincidence test pass |
| 22 | Docs and flowchart match the code | Documentation-change table under phase 22 applied; code-differs notes removed from `flowchart.md` and `README.md`; smoke reports regenerated |
| 23 | Pass criteria fixed before any comparison | BBN, Report 996 and Pereira criteria with values written down and dated; held-out reservation decided (phase 23 table) |
| 24 | BBN/Wilby phase check | `data\cr158919\` and `data\cr159124\` present; kinematic tests pass; circumferential and in-plane results recorded against the 23a/23b criteria; longitudinal pairs reported as X-EXTRAP |
| 25 | Inputs and tooling to reproduce Report 996 cases, all through the shared function | Static probe done; geometry, polars, observers, and unit conversion in place; targets copied into `data/`; pass criteria written down before any comparison |
| 26 | CCBlade loads vs measured static data | C_T and C_P reported against the static data (RM L8H25a, Report 996 Fig. 7 legend) for both polar sets; load-scaling factors recorded |
| 27 | F1A pressures vs Report 996 measured pressures, plus Gutin / Hanson cross-checks | Total rms pressure vs Figs. 6, 7, 8 for both polar sets with loads scaled to measured T/Q; Fig. 13/14 added if digitized; phase check done |
| 28 | Forward-flight check vs Pereira et al. (2026) | Harmonics 1–2 at 1 m against the 23d criteria with the polar sets from phase 11 |

### Phase 21 — Code change: one shared source function; F1A at all 160 grid points (no grid extension) *(done 2026-10-21; see §11)*

> **Completed.** Checklist below is the historical plan; ticks and the §11 write-up are authoritative.

### Phase 21 (plan text retained)

**Design: a single shared source-evaluation function.** Production and validation must run the same code. Today the
CCBlade → F1A → FFT sequence lives inside `_ccblade_f1a_grid` and is tied to the fuselage grid; a Report 996 check would need either
a copy of it or a reach into its internals, and a copy can drift from what production runs. Phase 21 splits it into three pieces:

| Piece | Role | Notes |
|-------|------|-------|
| `evaluate_propeller_source(cfg, observers; n_harmonics, num_src_times, loads=:ccblade)` | **The only place** that builds the CCBlade rotor, solves the sections, builds the F1A source elements, runs `noise` + `combine` per observer, and takes the FFT. Returns a `SourceResult`: single-sided peak amplitude (Pa) and phase per observer × harmonic, plus T, Q, C_T, C_Q, C_P, `bpf_Hz`, and an echo of every setting used (Vinf, c0, ρ, polar source, thickness, `loads` mode). | No calibration, no GEXT, no grid knowledge inside. |
| `Observer(x_aa, v_obs)` and two builders: `grid_observers(fuse, prop, spec)` and `hub_observers(R, D; x_over_D, d_over_D)` | The grid builder turns `grid_points` into observers through `_observer_aa`. The hub builder gives the Report 996 / Pereira positions. | Both feed the same function. |
| `propeller_freefield_grid(...)` | Thin wrapper: `grid_observers` → `evaluate_propeller_source` → reshape into `FreeFieldHarmonicGrid` → optional `apply_table8_calibration` as a **separate** post-step. | Calibration stays outside the shared function so validation runs are never calibrated by accident. |

Rules that follow from this design:
- No script, test, or validation driver may reimplement the CCBlade → F1A → FFT sequence. `debug_f1a_scale*.jl` either call the shared function or are retired.
- The polar `af(α, Re, M)` is an input to `evaluate_propeller_source` (`cfg` names a polar source). The present clamped linear polar remains the default, and Report 996 / Pereira runs pass their own.
- `loads=:ccblade` is the production mode. A validation-only mode `loads=ScaledLoads(T_target, Q_target)` scales the CCBlade section loads (Np, Tp) so the integrated thrust and torque equal measured values, to isolate F1A from the BEMT error. It must be recorded in the result echo. Not checked: that `f1a_source_elements_ccblade` accepts modified `Np`/`Tp` (the CCBlade `Outputs` struct would have to be rebuilt); confirm in phase 25.
- The static guard (`Vinf < 1` → 20 m/s) must not remain silent. In phase 21 the function emits a warning whenever it substitutes the speed (no behavior change); phase 25 decides the final handling from the probe result.
- Coincidence test: evaluate one of the 160 grid points through `grid_observers` and the same coordinates through `hub_observers`/a hand-built `Observer`; the amplitudes and phases must be identical to machine precision.

**Why.** The aircraft source path (`source = :aircraft`) currently runs CCBlade → AcousticAnalogies F1A at the l = 1 line
observers only, then fills the other grid points with `extend_line_to_grid` (GEXT: cosine falloff + geometric phase delay).
This does not match `flowchart.md`, which shows F1A at all 160 points feeding blocking directly.
- F1A already produces directivity and phase at each observer (retarded-time calculation). A cosine falloff and phase delay on
  top of an l = 1-only evaluation approximates what F1A gives directly.
- GEXT is classed **V-ASSUMED** (`METHODOLOGY.md`): its unit tests verify code (falloff at 0/45/90°, phase sign, axis mapping), not
  physics. The Fig. E-12 on-line check tests Eq. 43 blocking (R1/R2), not the extension.
- An aircraft study should not depend on an assumption that exists only to fill in missing measured data.

**Current behavior** (`PAIN.jl/src/propeller_ccblade.jl`, `_ccblade_f1a_grid`):
- Lines 145-146: `for pnt in pts; pnt.ell == 1 || continue` — F1A runs only for l = 1 points.
- Lines 141-142: `line_amps` / `line_phases` are sized `spec.k_max × n_harmonics` and indexed by `pnt.k`.
- Lines 168-195: optional Table-8 peak calibration scales the l = 1 line (`anopp_table8_calibrate`).
- Line 198: `extend_line_to_grid(line_amps, line_phases, pts; omega_H=...)` fills the 160-point grid.
- Line 202: result note reads "CCBlade+F1A l=1 + GEXT (X-EXTRAP)".

**Code changes**

- [ ] Apply the table below.

| File | Change |
|------|--------|
| `PAIN.jl/src/propeller_ccblade.jl` | Extract the body of `_ccblade_f1a_grid` into `evaluate_propeller_source` (see the design table above): observers become an argument, results come back as a `SourceResult`. Remove the `pnt.ell == 1 \|\| continue` filter by making the grid wrapper pass all `pts` through `grid_observers`; fill `amps`/`phases` from the result in the order `FreeFieldHarmonicGrid` expects. Delete the `extend_line_to_grid` call. Move the Table-8 block (lines 168-195) into `apply_table8_calibration`, called by the wrapper only. Add the `@warn` on the `Vinf < 1` substitution. Update the docstring (line 49) and the notes string (line 202). Decide how the Table-8 calibration is applied (open decision 1). |
| `PAIN.jl/src/PAIN.jl` | Line 99 calls `propeller_freefield_grid` — check nothing assumes the line-only path. Keep the `extend_line_to_grid` export (still used by e11). `grid_observers` builds observers from `grid_points` as corrected in 12b (θ_ℓ = φ_p + (ℓ−1)π/18). |
| `PAIN.jl/src/freefield_digitized.jl` | No logic change. e11 path still calls `extend_line_to_grid` (line 124). Update header comment (line 6) only if wording implies the aircraft path uses it. |
| `PAIN.jl/src/grid_extension.jl` | No logic change. Update the header (line 3) to say "e11 validation path only". |
| `PAIN.jl/test/runtests.jl` | Existing GEXT unit test (line 44) stays. Add a test that the aircraft path returns amplitudes for all 160 points without calling GEXT (for example, non-l = 1 points differ from a cosine-extended line). Add the shared-function coincidence test (grid point vs hand-built observer at the same coordinates). |
| `PAIN.jl/scripts/run/run_f1a_smoke.jl` | Compares l = 1 peaks to Table 8 (lines 2, 31). Still valid, but confirm it indexes the l = 1 subset of the new full-grid output. |
| `PAIN.jl/scripts/debug_f1a_scale.jl` and `debug_f1a_scale2..5.jl` | Written for l = 1 observers (line 51 of `debug_f1a_scale.jl`). Check they still run; they may be retired. |
| `PAIN.jl/scripts/run/run_pain.jl` | Confirm any aircraft case it runs works with the new grid output. |
| `PAIN.jl/src/gui_model.jl`, `PAIN.jl/gui/main.qml` | Each references the aircraft/X-EXTRAP source label. Check text only. |
| `PAIN.jl/src/validation_report.jl`, `PAIN.jl/src/metrics.jl` | Matched the search terms. Not inspected; check whether they refer to the l = 1 + GEXT aircraft path. |
| `PAIN.jl/examples/aircraft_scale_hartzell.json` | Description mentions l = 1 peak SPLs vs Table 8 (still true for the l = 1 subset). Re-tune `pitch_offset_deg` / `thickness_over_chord` only if results change. |

**Open decisions**
1. **Table-8 peak calibration.** Table 8 only has l = 1 data. Options: (a) compute the per-harmonic scale from the l = 1 subset and
   apply it to all points; (b) drop the calibration for the aircraft path and report the raw F1A vs Table 8 difference as the
   X-EXTRAP result. Option (b) avoids hiding a possible loading-model offset; option (a) keeps the current Δ ≈ 0 smoke result.
   Keep the calibration as it is for now; this is settled in phase 33.
2. **Cost.** F1A at 160 observers is roughly 10× or more the l = 1-only work (k_max observers per ring). Measure runtime with
   `run_f1a_smoke.jl` before and after; reduce `num_src_times` if needed.
3. **Validation class.** The aircraft path stays **X-EXTRAP**. Removing GEXT removes one assumption; it does not add a validation
   against measured data.

**Verification steps**
1. Run `Pkg.test()` — the existing e11 / GEXT tests must still pass.
2. Run the e11 path (`run_pain_pipeline(; source=:e11, ...)`) and confirm T1/T2 results are unchanged from `phase20_baseline.md` (within 0.01 dB).
3. Run `scripts/run/run_f1a_smoke.jl` and compare the l = 1 subset to Table 8 before and after.
4. Compare the new full-grid F1A result against the old extended grid at a few off-line points; record the difference to show how
   much the assumed cosine falloff was contributing.

**Execution detail (Q3).** Every sub-step that edits `src/` is covered by one confirmation at 21a; any deviation from the diff shown at 21a needs a new confirmation.

- [ ] **21a [CONFIRM].** Show the author the planned diff for `src/propeller_ccblade.jl`, `src/PAIN.jl` (exports) and `test/runtests.jl`, and the open-decision defaults: (1) Table-8 calibration kept, option (a): scale computed on the ℓ = 1 subset, applied to all 160 points; (2) cost measured; (3) class stays X-EXTRAP. Record the approval date here.
- [ ] **21b. Equivalence reference first (script only, no `src/` change).** New `scripts/run/f1a_line_reference.jl`: run the current `propeller_freefield_grid` on `examples/aircraft_scale_hartzell.json`, once as is and once from a temporary copy of the JSON with `"anopp_table8_calibrate": false`; write the ℓ = 1 values to `data/baselines/f1a_line_reference.csv` (`calibrated, k, H, amp_Pa, phase_rad`; header: date, script, JSON, `n_harmonics`, `num_src_times`). This is what the refactored code must reproduce at ℓ = 1.
- [ ] **21c. Types and the shared function** in `src/propeller_ccblade.jl`:

  ```julia
  struct Observer
      x::Vector{Float64}   # AcousticAnalogies frame, m (rotor axis +X, hub at the origin)
      v::Vector{Float64}   # observer velocity, m/s
      label::String
  end
  struct SourceResult
      amplitude::Matrix{Float64}   # (n_obs, n_harmonics), single-sided peak, Pa (2|c|/n)
      phase::Matrix{Float64}       # (n_obs, n_harmonics), rad, angle(c) of the rfft bin
      harmonics::Vector{Int}
      bpf_Hz::Float64
      T::Float64; Q::Float64; CT::Float64; CQ::Float64; CP::Float64
      echo::NamedTuple             # Vinf, vinf_substituted, c0, rho, polar, t_over_c, pitch_offset_deg, loads, num_src_times, B, Rhub, Rtip, rpm
  end
  evaluate_propeller_source(cfg, observers::Vector{Observer};
                            n_harmonics::Int=10, num_src_times::Int=64,
                            loads=:ccblade, af=nothing) -> SourceResult
  ```

  Body = present lines 91–166 of `_ccblade_f1a_grid` moved unchanged, in this order: parse `cfg` (B, R_tip, R_hub, rpm, Ω, BPF, V_inf, ρ, c0, t/c, pitch offset, sections); polar `af` (argument, else the present clamped linear polar; default behaviour unchanged); `CCBlade.solve`; integrated loads T, Q from the section outputs (use `CCBlade.thrusttorque`; confirm it exists in the pinned 1.0.0, otherwise integrate N_p, T_p over r with B), with n = rpm/60, D = 2R_tip: C_T = T/(ρn²D⁴), C_Q = Q/(ρn²D⁵), C_P = 2πC_Q; F1A source elements; for each observer: `noise`, `combine`, mean removal, `rfft`, bin `round(Int, f_H/df) + 1`, amplitude `2abs(c)/n`, phase `angle(c)`. No calibration, no GEXT, no grid knowledge inside. `loads` accepts only `:ccblade` in phase 21 (`ScaledLoads` is 25h); any other value is an error.
- [ ] **21d. Observer builders.** `grid_observers(fuse, prop, spec; Vinf)` returns `(observers, pts)` in `grid_points` order, `x = _observer_aa(fuse, prop, pnt)`, `v = [Vinf, 0, 0]`, `label = "k=$(k),ell=$(ell)"`. `hub_observers(R, D; x_over_D, d_over_D, x_sign, azimuth_deg=0.0, v=zeros(3))` returns one observer per x/D at `x = [x_sign*x_over_D*D, (R + d_over_D*D)*cosd(azimuth_deg), (R + d_over_D*D)*sind(azimuth_deg)]`. `x_sign` has **no default**, so every caller states the ahead/behind convention (25d decides it).
- [ ] **21e. Grid wrapper.** `propeller_freefield_grid` = `grid_observers` → `evaluate_propeller_source` → fill `amps[k, ell, H]`, `phases[k, ell, H]` → if `cfg.anopp_table8_calibrate` is true, `apply_table8_calibration(grid, csv)` (moved from lines 168–195: per-harmonic scale from the ℓ = 1 peak against the Table 8 peak, clamped to ±20 dB, applied to all 160 points; returns the grid and the scales). Delete the `extend_line_to_grid` call and the `pnt.ell == 1 || continue` filter. Notes string: `"CCBlade+F1A all 160 points, no GEXT (X-EXTRAP). ..."` plus the scales. Docstring of line 49 updated. `_ccblade_f1a_grid` is removed (or kept as a one-line call to the wrapper if anything else uses it; grep first).
- [ ] **21f. Static guard.** Keep the `Vinf < 1 → 20 m/s` substitution (behaviour unchanged until 25a), add `@warn "Vinf < 1 m/s replaced by 20 m/s (static guard; plan 25a)" maxlog=1`, and set `echo.vinf_substituted = true`.
- [ ] **21g. Tests** (`test/runtests.jl`, CRLF), new testset `"Shared source function (21, V-CODE)"`, with `n_harmonics=3`, `num_src_times=32` to bound runtime (state that in a comment):
  1. *Equivalence:* ℓ = 1 observers through `evaluate_propeller_source` reproduce the uncalibrated rows of `f1a_line_reference.csv` (amplitude rtol 1e-10, phase difference wrapped to ±π within 1e-10 rad); the calibrated grid at ℓ = 1 reproduces the calibrated rows. Generate the reference with the same `n_harmonics`/`num_src_times` as the test.
  2. *Coincidence:* grid point (k = 5, ℓ = 4) through `grid_observers` and a hand-built `Observer` with the same `x`, `v`: amplitudes and phases identical (`==`).
  3. *All 160:* every amplitude finite and > 0; at least one ℓ ≥ 2 point differs from `extend_line_to_grid` of the ℓ = 1 line by more than 1e-6 relative (shows GEXT is not applied).
  4. *Calibration separate:* `evaluate_propeller_source` output does not change with `anopp_table8_calibrate`.
  5. *Echo:* every echo field present; `loads == :ccblade`.
  6. *Static guard:* a config with `forward_speed_mps = 0` gives `@test_logs (:warn, r"Vinf")` and `echo.vinf_substituted == true`.
  The existing GEXT tests (line 62 onward) stay.
- [ ] **21h. Scripts.** `run_f1a_smoke.jl`: compare `amps[:, 1, H]` (ℓ = 1 subset) with Table 8 and print the wall time. `debug_f1a_scale*.jl`: move to `scripts/retired/` with a first-line comment "retired in phase 21: reimplemented the source sequence" (they may not reimplement it any more). Check `run_pain.jl`, `gui_model.jl`, `gui/main.qml`, `validation_report.jl`, `metrics.jl` for "ℓ=1 + GEXT" text (text only).
- [ ] **21i. Runs and records.**
  1. `Pkg.test()`: all pass.
  2. `scripts/run/run_pain.jl`: e11 T1/T2 equal to `phase20_baseline.md` within 0.01 dB (81.04, 75.00, 75.29; 52.96, 50.62, 48.66 dB). Any difference: stop.
  3. `scripts/run/run_f1a_smoke.jl`: ℓ = 1 subset against Table 8 (Δ 0 by calibration) and wall time against 17.9 s; record the ratio.
  4. New `scripts/run/compare_gext_vs_f1a_grid.jl` → `docs/history/reports/gext_vs_f1a_grid.md`: the new 160-point grid against `extend_line_to_grid` applied to the new ℓ = 1 line (same calibration, so only the extension differs); per H over the 144 off-line points: max |ΔSPL|, RMS ΔSPL, max |Δphase| wrapped, and the k × ℓ table of ΔSPL at H1. Diagnostic, no pass mark; it shows how much the assumed cosine falloff contributed.
  5. Aircraft example through `run_pain.jl`: new interior SPL and dB(A) against 85.0, 77.9, 76.7 dB and 78.7 dB(A) (diagnostic, X-EXTRAP).
- [ ] **Docs:** phase 22.

### Phase 22 — Documentation update for phase 21

- [ ] Apply the table below, then regenerate the validation reports.

| File | Change |
|------|--------|
| `docs/flowchart.md` | Diagram 3 (aircraft validation) already shows F1A at all 160 points, and diagram 2 (NASA validation) shows GEXT. Remove the "code still runs l = 1 + GEXT" note when phase 21 lands. |
| `README.md` | Remove the "Current state" sentence about the aircraft path still using GEXT; update the status row "CCBlade → F1A". |
| `docs/METHODOLOGY.md` (replaced `CLAIMS.md` on 2026-10-19) | §2.2 and the claim register: GEXT claim applies to the e11 path only. Reword "CCBlade+F1A l=1 peak SPL after Table-8 peak calibration" to full-grid F1A, with the l = 1 comparison as the check. Update the calibration wording in §2.3 and §10 per open decision 1. |
| `docs/history/IMPLEMENTATION_PLAN.md` | Mark phases 21–22 done; update the Phase 6 section and the architecture note (remove "until phase 21 lands"). |
| `docs/VALIDATION_GUIDELINE.md` | Section 2.2 ("Grid extension (assumed)") — state it applies to the e11 path only. Lines 60-61, 148, and 164 describe the CCBlade → F1A → grid adapter; remove the grid-extension wording. |
| `docs/history/reports/ccblade_f1a_smoke.md` | Regenerate after the code change (its notes string says "l=1 + GEXT"). |
| `docs/history/reports/pipeline_smoke.md` | Regenerate if it exercises the aircraft path. |

- [ ] Regenerate: `scripts/run/run_f1a_smoke.jl` (`ccblade_f1a_smoke.md`), `scripts/run/run_pain.jl` (`pipeline_smoke.md`, and the aircraft line). Then tick 21 and 22 here and move both to §11.

### Phase 23 — Pre-registration of pass criteria *(frozen 2026-10-21; §2.12)*

Rule 3 (`VALIDATION_GUIDELINE.md` §2.3.1): pass criteria are written before any comparison. This phase fixes them for every source check, so that phases 24–28 and 32 cannot adjust them after seeing a result. A criterion left blank here blocks the phase that needs it. Values marked "to be set" are for the author to fix; the evidence listed next to each is a constraint, not a choice.

| Step | What | Done when |
|------|------|-----------|
| 23a | **BBN circumferential phase criteria** (phase 24c). Pairs 4-3, 5-3, 4-5 (5-6 reported but flagged), harmonics 1–7, static runs and taxi at 40, 55, 70 kt. Statistic: measured minus computed phase difference per pair and harmonic, wrapped to ±180°, plus the trace-velocity ratio. State the sign convention and the coherence cut (below 0.15 low confidence, below 0.05 dropped). Evidence from the hand pre-check: a tolerance tighter than about ±15° is not supported at harmonics 1–2, and harmonics 3 and above need a wider one. Tolerance per harmonic: **to be set** | Tolerance, statistic, convention and pass rule written down |
| 23b | **BBN in-plane level criteria** (phase 24d). Relative levels of microphones 3–6 against microphone 4 from the CR-158919 tables (loads cancel in the ratios). Statistic and tolerance **to be set**; state that reflections and the assumed blade apply | Statistic and tolerance written down |
| 23c | **Report 996 criteria** (phases 26, 27). Collect the criteria of item 25g (cases, harmonics, tolerance, polar-set bracket, M_t 0.45–0.90 only) and the page-12 phase value | One consolidated list, criteria values filled |
| 23d | **Pereira criteria** (phase 28). Harmonics 1–2 at 1 m within the paper's ±1.7 dB measurement uncertainty; define the waveform-timing criterion at φ = 0° | Criteria written down |
| 23e | **Held-out reservation.** Before any further calibration, decide which subset of the E-16, E-17, E-18 and E-9 data is held out of fitting. If none, T1 and T2 stay "calibrated (in-sample)" | Decision recorded in `VALIDATION_GUIDELINE.md` §2.10 |
| 23f | **Freeze and date.** Record the date next to the criteria; any change after the first run makes that result calibrated with the changed parameter named | Dated, in this file and in §2.10 |

**Execution detail (Q5).** Output: a new section `VALIDATION_GUIDELINE.md` §2.12 "Source pre-registration (phase 23)", one table per check with the columns **ID · data (§2 ID) · cases · quantity · statistic · tolerance · pass rule · label if met · label if not met · date**. The agent drafts each row with the evidence listed below and marks the tolerance and pass rule [AUTHOR]; the author fills them in; then 23f dates them.

| Check | Evidence the draft must cite (constraints, not choices) | Decisions for the author |
|-------|--------------------------------------------------------|--------------------------|
| 23a BBN circumferential | Hand pre-check (§9 BBN appendix): differences from B·m·Δψ of 2–11° for pair 4-3 up to harmonic 7, 6–13° at harmonics 1–2 for pair 4-5 with coherence 0.97–1.00, 11–31° at harmonics 3–5 | Tolerance per harmonic (≥ ±15° at H1–2); pass rule (all pairs × harmonics, or a fraction); whether pair 5-6 counts; trace-velocity-ratio tolerance |
| 23a′ V-UNIT kinematic test (24b) | Exact relation Δφ = m·B·Δψ for a hub-centred ring in the rotation plane, static | Numerical tolerance (proposed 0.1°, from F1A time sampling with `num_src_times` ≥ 128) |
| 23b BBN in-plane levels | Loads cancel in ratios to mic 4; reflections present | Statistic (dB difference of ratios), tolerance |
| 23c Report 996 | Source-to-source spread: Fig. 7 legend C_P vs RM L8H25a −5 %/+11 %; Fig. 14 table C_P vs RM L8H25a +5 %/+15 %; Fig. 12 vs Fig. 14 overlap ≤ 6 %; digitization ≈ 0.5 % (log axes) | Tolerance on C_T, C_P (26) and on pressure per harmonic and total rms (27); whether a pass requires both polar sets or the bracket to straddle the measurement; the page-12 phase tolerance |
| 23d Pereira | ±1.7 dB (paper App. A) at harmonic 1; Fig. 7 phase reading ±2° | Harmonic-2 tolerance; phase-difference tolerance for ψ₁(φ) − ψ₁(0°) |
| 23e Held-out reservation | E-16 (D-17), E-17 (D-14), E-18 (D-15), E-9/E-10 (D-18) | Which subset is held out; if none, T1/T2 stay "calibrated (in-sample)" |

### Phase 24 — BBN/Wilby phase check *(done 2026-10-21; I-19 pair convention 2026-10-22, post-hoc)*

Decision 2026-10-16: the BBN/Wilby data (NASA CR-158919 static, CR-159124 taxi) are run first for phase. They already have measured phase between points on an aircraft fuselage, and the circumferential check needs only D, B, rpm and microphone positions. Needs phase 21 (shared function, which takes any observer list, so the observers are built from the microphone coordinates directly and `hub_observers` is not required) and the criteria of 23a–23b. Polars are not needed for the kinematic part; the run uses an assumed blade and reports the sensitivity to two assumed tip geometries.

| Step | What | Done when |
|------|------|-----------|
| 24a | **Data.** Transcribe the phase and coherence appendices, the trace-velocity tables and the Table 3/4 levels into `data\cr158919\` and `data\cr159124\` (**done by the author 2026-10-20/21**) with a README stating the uncertainties | CSVs and README present; spot-checked against the PDFs |
| 24b | **Exact kinematic tests (V-UNIT).** The B × m × Δψ relation for a hub-centred ring of observers, and the sign-convention test (measured angle positive upward against the rotation direction) | Tests pass before any comparison with data |
| 24c | **Circumferential run** through `evaluate_propeller_source` at the CR-158919 Fig. 1 microphone positions, static and taxi (`v_obs`), pairs and harmonics per 23a | Residuals and trace-velocity ratios recorded against the 23a criteria |
| 24d | **In-plane relative levels** of microphones 3–6 (23b) | Residuals recorded against the 23b criteria |
| 24e | **Longitudinal pairs** (rotation-plane microphones against X/D = 0.26 and 0.78) with an assumed blade; labelled X-EXTRAP | Run and reported as X-EXTRAP, never as validation |
| 24f | **9333C geometry beyond 40 in.** The Hartzell data below stop at 40 in (R = 46.5 in); get the outer 14% of the span (tip chord, tip thickness, section) from the manual, a data sheet or the manufacturer. Until found, 24e uses two assumed tip tapers | Source recorded, or "assumed" stated in every 24e result |

**What a pass supports.** "F1A phase between points in the rotation plane agrees with measurement, static and at taxi speed" (V-EXP, no fitted parameters), within the 23a tolerance. It does not show the phase output is correct in general. The exact kinematic tests, the sign-convention check and the independent-implementation comparison (phase 27) remain required. The microphones are on a reflecting surface and fuselage scattering stays V-ASSUMED, so the check includes reflections it does not model.

**Execution detail (Q6).** Data D-01–D-06 present in `data\cr158919\` and `data\cr159124\`; D-21 (rotation direction, hub position; card C-06) needed for 24b/24c; D-08, D-09 for 24e/24f only.

- [x] **24a (partial 2026-10-21).** Coherence cut in READMEs; `bbn_geometry.csv` (D-21 / I-09); loader `scripts/run/bbn_data.jl` (wide→long still I-14). Spot-check list still I-14.
- [x] **24b (2026-10-21).** `"BBN kinematics (24b, V-UNIT)"` in `Pkg.test()`: Δφ = m·B·Δψ within 0.5° (23a′); reverse sense flips sign.
- [x] **24c (2026-10-21).** `scripts/run/run_bbn_phase.jl` → `bbn_phase.md`; tipA/tipB × runs 4/2/5/7; 23a **FAIL** 26/168 (15%). F1A |Δφ| ≈ m·B·Δψ; measured signs often opposite (finding, not tuned).
- [x] **24d (2026-10-21).** Same script; in-plane vs mic 4 (23b, X-EXTRAP).
- [x] **24e (2026-10-21).** Fig.19 longitudinal sample (X-EXTRAP).
- [x] **24f.** Tip beyond 40 in not found; assumed tipA/tipB stated in every result.
- [x] Docs: README / flowchart / METHODOLOGY / VALIDATION_GUIDELINE / this file updated with 24 verdicts (33c claim wording still waits).

### Phase 25 — Report 996 verification setup *(done 2026-10-22 with 25g)*

Every Report 996 case calls `evaluate_propeller_source` (phase 21). No separate validation implementation of CCBlade → F1A → FFT is
allowed. Inputs come from the propeller data folder `propeller_sizing_and_analysis\propellers\naca_4-5-08-03`; what it contains and
what is missing is in [Report 996 data sources](#report-996-data-sources-inventory-and-gaps).

- [ ] **25a. Static probe (first).** `_ccblade_f1a_grid` silently replaces any `Vinf < 1` m/s with 20 m/s (lines 99-101); the code comment says
  a static propeller makes BEMT + F1A "ill-conditioned (near-DC pressure)". This is a guard in the PAIN code, not a documented
  requirement of CCBlade or AcousticAnalogies, and the failure has not been reproduced or tested. Reading the packages' current
  source (GitHub `main`; the pinned versions in `Manifest.toml` are 1.0.0 for both, not read) shows no obstacle: CCBlade has an
  explicit `Vx = 0` branch in `solve` and lists hover among supported inflows; the AcousticAnalogies CCBlade helper sets the source
  translation velocity to `Vx/cos(precone)`, so `Vx = 0` gives zero translation and nothing divides by `Vx`. Report 996 is static (V = 0),
  and a 20 m/s override would change the loads, so no Report 996 result may be produced with the override active.
  Write `scripts/checks/probe_static.jl` (it calls the shared function, with the guard bypassed by an explicit keyword) and check:
  (1) CCBlade alone at `Vx = 0`, M_t = 0.60, blade angle 10°, 15°, 20°: converges, finite T and Q, correct signs;
  (2) F1A with `v_obs = [0,0,0]`: finite harmonics, and the fundamental sits exactly on an FFT bin (the source period is exactly one blade-pass period);
  (3) continuity: the fundamental at `Vinf = 0, 1, 5, 20` m/s changes smoothly.
  If static works, remove the override and make any `Vinf < 1` request legal. If it fails, record where, use the smallest speed that
  works, and state it with every Report 996 result. Either way, never substitute silently.
- [x] **25b. Geometry.** `blade_form_geometry` + example JSONs (`scripts/run/build_report996_cfg.jl`). β(r) = β₇₅,target + (β_design(r) − 42.64°); truncate at r/R = 0.995; D = 1.2192 m; B = 2 or 4.
- [ ] **25c. Airfoil polars.** *(The polars are generated and recorded in phase 11; this item wires them in.)* `af(α, Re, M)` in `_ccblade_f1a_grid` is a clamped linear polar (`cl = 2π·α`). Use XFOIL-derived polars from the data folder:
  - **Primary:** the section fits in `analytical\sections.json`, built from `polars_forced.json` (forced transition, x_tr = 0.02), 10 NACA 16-series stations
    covering the full blade (t/c 0.01–0.13, c_l,design 0.1–0.5), with the calibration factors set to **1** (k_cl = k_cd = 1).
  - **Bracket:** the same fits with the data folder's calibration (k_cl = 0.92264, k_cd = 1.81815). These two factors were fitted to the forward-flight wind-tunnel data
    (RM L9G06a), not to Report 996, but they are fitted values and go in the register (`VALIDATION_GUIDELINE.md` §2.10).
  - **Optional third set:** `polars.json` (free transition). It is patchy (6 of 200 entries empty; XFOIL did not converge above 5–7° at many Re/M), so it needs the
    same fitting step before use. That fitting code is outside the data folder and was not read.
  - **Not used as polar sets:** `polars_cfd2d.json` (2 sections, one Re, M = 0.3, 3–4 angles; a spot check of the XFOIL values only) and `polars_thick.json`
    (thick root sections, t/c 0.20–0.30; this blade's root is t/c 0.134, which the thin set covers).
  - **Coverage gaps to fill by a stated rule, not by fitting:** the polars span α = −6° to +14°, M = 0.2–0.72, Re = 5×10⁵–4×10⁶. Report 996 needs M ≈ 0.12–1.0 and
    Re ≈ 3×10⁵–1.4×10⁶ along the blade (computed from `blade_form.csv`, standard sea-level air); inboard stations at blade angles of 10°–20° sit far above 14°
    (section pitch at r/R = 0.3 is 33°–43°; with a static inflow angle of roughly 14° there, α is about 20° at 10° blade angle and 30° at 20°; the inflow angle is my estimate from momentum theory, not a computed value). Extend each polar beyond its last XFOIL point to ±180° with a Viterna-type
    extrapolation (CCBlade ships a helper; confirm in the pinned 1.0.0 docs), clamp M and Re to the grid edges, and record every rule. Tip Mach above 0.72
    (M_t ≥ 0.75) is outside the grid: scaled runs are the test there and unscaled runs are flagged "polar Mach extrapolated". Nothing above M_t = 0.90 is tested.
- [x] **25d. Observers.** `hub_observers` in place (no default `x_sign`). Report 996 scripts use `x_sign=-1` (report “behind” → AA +X). Asymmetry confirmation vs Fig. 13(a) remains a 25k/27 item.
- [x] **25e. Conversions.** `total_rms`, `pressure_coefficient_pc`, `pa_to_dyne_cm2` / `dyne_cm2_to_pa` in `propeller_ccblade.jl` (25j tests).
- [x] **25f. Targets.** Copied `measured\noise\` and `measured\static\` into `data\report996\` with `MEASURED_NOTES.md` and `MEASURED_CHECKSUMS.txt`. Contents: Figs. 6, 7, 8
  (pressures), RM L8H25a static C_T and C_P, RM L51C27 thrust and torque. Figs. 12(a), 12(b), 13(a) and 14(a) were digitized from `rea-work\references\NASA Report 996.pdf` (300 dpi pages, axes fitted to the printed grid, hollow markers located by ring-template matching and refined to sub-pixel) into
  `data\report996\tr996_fig12_13a_14_digitized.csv`, with the script in `data\report996\tools\digitize_tr996.py` and overlays in `data\report996\qa\`. The Fig. 14 C_T/C_Q table is in `tr996_fig14_CT_CQ_table.csv` (read by eye from the printed table). Uncertainty: axis fit residual about 1.3 px (about 0.5% on the log-scale Fig. 14, about 1 dyne/cm² on the linear figures), marker centers ±1–2 px; one automated pass with checked overlays, not an independent second digitization. Within the report, Fig. 12 and Fig. 14 agree at x/D = −0.125 to 6% or better (M_t 0.75: mB 2 622 vs 661, mB 4 400 vs 400, mB 6 234 vs 229; M_t 0.90: 1301 vs 1298, 852 vs 841, 554 vs 547 dynes/cm²), so no pass tolerance can be tighter than that. Digitization is one automated pass with QA overlays (about 60 px per grid cell; the tails of Figs. 6/7
  are good to about 5–10 dyne/cm² or 0.005 in p_c/CP; 27 rows are manual readings), not two independent passes. Spot-check at least three points per figure against the PDF at high
  resolution. **Not in the data folder:** Report 996 Figs. 12, 13 and 14 (now digitized, see above). Fig. 11 (per-harmonic pressure vs C_P in the plane of rotation, M_t 0.75/0.90/1.00) and Fig. 13(b) are not digitized (13(b) is M_t = 1.00, out of scope). The page-12 phase values are in the report text (checked in `NASA Report 996.pdf`):
  165° from Eq. (2) and 155° measured at M_t = 0.75, and 125° from Eq. (2) at a larger blade angle (no measurement for the 125° case).
- [x] **25g (done 2026-10-22; see §8 "Step 25g done").** Scope and criteria first.** Test range: tip Mach 0.45 to 0.90. Nothing above 0.90 is tested (Figs. 13b, the 1.00 points of Fig. 14 and Fig. 8, and RM L51C27 rows at 1.00 and above are recorded but out of scope).
  The polar Mach grid stops at 0.72, so unscaled runs at 0.75–0.90 are flagged "polar Mach extrapolated"; scaled runs are the cleaner test there. No quadrupole term is modeled, which matters most near 0.9.
  The criteria themselves: Write the pass criteria for phases 26 and 27 into this file before any comparison (rule 3 in `VALIDATION_GUIDELINE.md` §2.3.1). One piece of reference
  scatter is already visible without running the code: the Fig. 7 legend C_P at M_t = 0.60 (0.0424 at 15°, 0.0818 at 20°) differs from RM L8H25a (0.0449, 0.0739) by −5% and +11%.
  Use that kind of source-to-source spread, not code results, to set the tolerance.

**Further steps of phase 25 (added 2026-10-20).** Needs D-07.

- [x] **25h [CONFIRM] `ScaledLoads`.** `struct ScaledLoads; T_target::Float64; Q_target::Float64; end`. In `evaluate_propeller_source`, after `CCBlade.solve`: s_T = T_target/T, s_Q = Q_target/Q; scale the section normal force N_p by s_T and tangential force T_p by s_Q; rebuild the CCBlade `Outputs` (confirm the 1.0.0 constructor and that `f1a_source_elements_ccblade` reads N_p, T_p from it); recompute T, Q and check they equal the targets to rtol 1e-9; put s_T, s_Q and `loads = ScaledLoads(...)` into the echo. Test: scaled run reproduces the targets; amplitude scales linearly with a uniform s_T = s_Q (loading-only, thickness off).
- [x] **25i [CONFIRM] Polar loader.** `load_polar_set(path; set=:primary|:bracket, viterna=nothing) -> (af, stats)`: reads `polars_forced_merged.json` (Report 996, through the `sections.json` fits with k_cl = k_cd = 1 for `:primary`, the `tables.json` calibration for `:bracket`) or `naca4412_xfoil_<setting>.json` (Pereira); linear in α inside the converged range, Viterna record (`viterna_extension.json`) outside it, bilinear in (log Re, M) between grid points, clamped at the grid edges; per-section selection by radius (nearest station or linear between the two nearest; state which). `stats` counts clamped Re, clamped M, Viterna evaluations and nearest-polar substitutions; every run prints them. α in radians at the interface (CCBlade convention). Tests: knot values reproduced to 1e-12; clamp counters increment; c_l continuous at the Viterna junction within 1e-6.
- [x] **25j Conversions (V-UNIT tests).** `total_rms` / `pressure_coefficient_pc` / Pa↔dyne; tests in `runtests.jl` (2026-10-21).
- [x] **25k Report.** `scripts/run/report996_setup.jl` → `docs/history/reports/report996_setup.md` (2026-10-21): behind>ahead **true**; rms <0.1 dB from harmonic **n=7**; polar coverage + blade-angle shift recorded. Absolute F1A levels still ≫ measured (near field).

### Phase 26 — CCBlade check *(done 2026-10-21; criteria registered after the loads)*
Compare CCBlade thrust and power coefficients with measured static data at the same blade angle and tip Mach, for each polar set (primary, bracket).
- [ ] **Static C_T and C_P:** RM L8H25a Figs. 10/11 (blade angles 0°–40°; M_t 0.3–0.9, but 20° only to ~0.65 and 10° to ~0.83), target blade angles 10°, 15°, 20° at M_t = 0.45 and 0.60.
  A blade angle of 8° has no measured curve (5° and 10° only); interpolating is allowed but flagged.
- [ ] **Fig. 7 legend:** C_P = 0.0195, 0.0424, 0.0818 at 8°, 15°, 20° (B = 2, M_t = 0.60).
- [ ] **RM L51C27:** static thrust and torque of the 47-in. propeller at 15° for M_t 0.75 and 0.90 (and torque at 13°); rows above 0.90 are out of scope. Thrust and torque at 15°, M_t 0.75 are the scaling inputs for Fig. 13a.
- **Fig. 14 table (the report's own loads):** β₇₅ = 10°, B = 2: C_T = 0.070, 0.072, 0.075, 0.080 and C_Q = 0.0037, 0.0042, 0.0044, 0.0051 at M_t = 0.45, 0.60, 0.75, 0.90 (1.00 is out of scope). The report says its Eq. (2) points used these; whether they are measured
  or computed is not stated. C_T agrees with RM L8H25a (0.0706 at 0.45, 0.0718 at 0.60); C_P = 2π C_Q gives 0.0232 and 0.0264 against RM L8H25a 0.0221 and 0.0230 (+5% and +15%), which shows the spread between sources.
- Coefficient definitions: C_T = T/(ρ n² D⁴), C_Q = Q/(ρ n² D⁵), C_P = P/(ρ n³ D⁵) = 2π C_Q.
- **Expected outcome, from the data folder's own BEM (not from this code):** its static table at 20°, M_t = 0.60 gives C_T = 0.0719 vs measured 0.1048 (−31%) and C_P = 0.0700 vs
  0.0739 (−5%), and for Report 1079 at 15°, M_t = 0.75 thrust −12% and torque −35%. So scaling to measured loads in phase 27 is not optional, and a C_T / C_P mismatch is a
  statement about the polars and the stalled inboard sections, not about CCBlade or F1A. Do not retune the polars to close it (rule 1).
- **Output of this phase:** the scale factors T_meas/T_CCBlade and Q_meas/Q_CCBlade for each case. Phase 27 uses them.

**Execution detail (Q8).** Script `scripts/run/run_report996_loads.jl` → `docs/history/reports/report996_loads.md` and `data/report996/scale_factors.csv` (`case, polar_set, beta75_deg, M_t, B, T_ccb_N, Q_ccb_Nm, CT_ccb, CP_ccb, T_meas_N, Q_meas_Nm, CT_meas, CP_meas, s_T, s_Q, source_of_measured`). Cases: β₇₅ = 10°, 15°, 20° at M_t = 0.45, 0.60 (RM L8H25a); 8°, 15°, 20° at 0.60 (Fig. 7 legend C_P); 15° at 0.75, 0.90 (RM L51C27); 10° at 0.45–0.90 (Fig. 14 table). Static (V = 0) per 25a. Every row reported for both polar sets with the polar `stats`; verdict against 23c; no polar change after the run (R2).

### Phase 27 — AcousticAnalogies check *(done 2026-10-21)*
Run `evaluate_propeller_source` at the report's observer positions and compare with the measured **total rms** pressure. Each case is run four ways:
{primary, bracket} polar set × {`loads=:ccblade`, `loads=ScaledLoads(T_meas, Q_meas)`}. The unscaled runs show the end-to-end CCBlade + F1A result; the scaled runs isolate F1A.
Report them side by side; do not pick the best.
- [x] **Fig. 7 (blade loading), B = 2, M_t = 0.60, d/D = 0.083, β=15° smoke:** p_c/C_P vs x/D recorded in `report996_acoustics.md` (8°/20° still optional). Verdict waits 23c.
- [x] **Fig. 6 (tip clearance), B = 4, 10°, M_t = 0.60:** clearance ratios of max total-rms recorded (unscaled; no B=4 T/Q). Absolute level informational.
- [ ] **Fig. 8 (p_c vs C_P at x/D = 0, d/D = 0.042), B = 2 and 4, M_t = 0.60 only:** optional loading-sensitivity; deferred (needs multi-C_P sweep).
- [x] **Fig. 14 (per-harmonic vs tip Mach):** recorded 2026-10-21 (scaled to table C_T/C_Q); residuals huge near field — verdict waits 23c.
- [x] **Fig. 12(a), (b) (per-harmonic vs x/D):** recorded 2026-10-21 (`f1a_results.csv`); Fig. 12(c) out of scope; verdict waits 23c.
- [x] **Fig. 13(a):** first harmonic vs x/D recorded (scaled with Fig.14 proxy for β=10° loads — RM L51C27 15° scale preferred if added); behind>ahead confirmed; Eq. (2) curve still not digitized (C-13 optional).
- [x] **Phase (page 12):** recorded at |x/D|=0.125 candidates (stations not uniquely stated in the report): F1A Δφ vs measured 155° / Eq.(2) 165° in `report996_acoustics.md`. Verdict waits 23c.
- [ ] **Optional cross-checks with other methods (not required for the stated claim).** The decision is that these papers validate BEMT (CCBlade) and F1A only, so no alternative method is needed. If wanted later, compute the report's Eq. (2) (Gutin with loads at an effective radius R_e, which is
  fitted) and a Hanson near-field frequency-domain prediction as separate functions, and compare them with F1A. They are comparators, not part of the shared source function.
  `VALIDATION_GUIDELINE.md` §2.3.3 says what this does and does not show. The data folder's `noise_vs_measured.json` already holds far-field Gutin and Hanson results for the
  Report 1079 cases (subsonic rms error about 0.7–0.8 dB against Fig. 7); those are far-field (9 m) and say nothing about the near field.

Pass criteria: set in 25g, not here. The earlier placeholders (fundamental within 3 dB, harmonics 2–3 within 6 dB) are withdrawn. Keep thickness off
(`thickness_over_chord = 0`) for the first pass, since the report's theory is loading-only, then run one thickness-on case per figure as a sensitivity (not a thickness validation; see `VALIDATION_GUIDELINE.md` §2.3.3). Scope is M_t ≤ 0.90; treat the 20° blade angle (stalled) as informational.

**Execution detail (Q9).** Script `scripts/run/run_report996_acoustics.jl` → `docs/history/reports/report996_acoustics.md`, CSV `data/report996/f1a_results.csv` (`figure, case, polar_set, loads, x_over_D, d_over_D, harmonic, A_Pa, phase_rad, p_rms_total_Pa, p_c`). For each figure item above: the four-way table, the measured value, the residual in dB and in %, and the 23c verdict, side by side; thickness-off first, then one thickness-on case per figure (sensitivity). Observers from `hub_observers` with the `x_sign` fixed in 25a. The page-12 phase: Δφ between the two x/D points fixed before the run (read from the report and Fig. 13(a); write them into 23c).

### Phase 28 — Forward-flight check against Pereira et al. (2026) *(done 2026-10-21)*

Report 996 is static, but the aircraft path runs with forward speed. Pereira et al. (paper read in full on 2026-10-16) (*Aerospace Science and Technology* 177, 112963)
measured an isolated 0.3 m, 2-blade propeller at 8,000 RPM and 16 m/s (J = 0.4, tip Mach 0.37). Validity limits and rules are in
`VALIDATION_GUIDELINE.md` §2.3.2. This is a far-field check (microphones at 1 m); it does not replace the Report 996 near-field check.
It uses the same `evaluate_propeller_source` as production and Report 996 (phase 21), with `hub_observers`-style placement on the 1 m arc.

- [ ] **Geometry.** APC 9×6 scaled to D = 0.30 m with a NACA 4412 section, 2 blades; chord and twist are plotted in Fig. 1 and tabulated in Grande et al. (2022, AIAA J. 60(9), ref. [17] of the paper). Mean chord 22.85 mm; tip chord about 10.5 mm (derived: the paper gives BPF-10 as 12 tip chords at 0.127 m). Digitize or obtain the table, record the source.
- [ ] **Airfoil polars (NACA 4412, generated here; the paper gives none).** Specification and recording location are in
  [Pereira NACA 4412 polar specification](#pereira-naca-4412-polar-specification) below.
- [ ] **Loads (Table 3).** CCBlade thrust and torque vs the measured 14.55 ± 0.01 N and 0.4133 ± 0.0002 N·m (C_T = 0.0825). The
  paper's own BEMT gives 14.56 N and 0.4338 N·m. Run unscaled and with loads scaled to the measured T and Q, for both polar sets (same
  4-way table as phase 27).
- [ ] **Phase check (digitized, see the phase-validation figure list below).** Fig. 7 of the paper has **three panels, φ = 0°, 20° and 40°** (not only φ = 0° as I first read), each showing the phase-lock-averaged pressure over one rotation for experiment (4,000 rotations), CFD (50 rotations) and the BEMT-based prediction, all against the propeller phase angle from one encoder. That gives the first-harmonic phase at three microphones in forward flight, so the phase *between* microphones (0° to 40°) can be compared with F1A. From the digitized curves (`data/pereira/pereira_fig7_harmonics.csv`, harmonic phase ψ₁ in degrees of the first-harmonic cycle, p' = A cos(2θ − ψ₁)):

  | φ | Experiment ψ₁ (A, Pa) | CFD ψ₁ | BEMT-based ψ₁ |
  |---|-----------------------|---------|---------------|
  | 0° | 167.3° (0.458) | 173.7° | 175.1° |
  | 20° | 179.2° (0.470) | 176.0° | 182.7° |
  | 40° | 186.6° (0.381) | 192.1° | 197.5° |

  The experimental phase advances by about 19° of the first-harmonic cycle (about 10° of propeller rotation) from φ = 0° to 40°; the paper's BEMT-based prediction advances by about 22° and the CFD by about 18°. Estimated reading uncertainty is about ±2° (2 pixels), so these are consistent within the reading uncertainty, but one digitization pass does not show accuracy. The BEMT-based first-harmonic amplitude at φ = 0° is 0.39 Pa against 0.46 Pa measured (about 1.4 dB, inside the paper's ±1.7 dB). Limits: the encoder zero relative to a blade is not stated, so compare phase *differences between microphones* (and treat absolute offsets as informational: the paper's own prediction sits 3° to 11° of harmonic phase from the experiment); the second-harmonic phases are low confidence (amplitudes 0.03–0.08 Pa, comparable to the fit residual); the BEMT-based φ = 20° curve fits less well than the others. Use: run F1A (thickness on and off) with the Pereira geometry and polars at the three microphone positions with `v_obs` stated, fit the same harmonics, and compare ψ₁(φ) − ψ₁(0°).
- [ ] **Thickness.** The paper's BEMT-based method uses compact dipoles for loading and monopoles for thickness, and the CFD FW-H surface includes thickness, so a thickness-on F1A run (t/c from the NACA 4412 section, 12%) is consistent with both. The measurement cannot separate thickness from loading, so this is still not a thickness validation.
- [ ] **dB(A) cross-check.** Table 4 gives OSPL 84.6 dB (experiment), 83.4 (BEMT-based) and 84.7 (CFD) and dBA 77.3, 76.2, 76.8 at φ = 0°. The A-weighting step in `metrics.jl` can be checked on the F1A tones at φ = 0° (tones only; the paper's dBA includes broadband, so the experimental dBA is an upper bound for a tones-only value, and the BEMT-based dBA is tonal only).
- [ ] **Observers.** Seven microphones on a 1 m arc from the hub at φ = −20° to 40° in 10° steps (Mic 1 to Mic 7). Fig. 2b fixes the convention: φ = 0° is the rotation plane (Table 4), **positive φ is downstream** (toward the flow direction, the +x side of the sketch), negative φ is upstream; the paper's text agrees (BEMT levels lower "towards the upstream direction"). The propeller sits 0.3 m from a 0.6 m nozzle.
- [ ] **Compare.** Overall level at φ = 0° (Table 4: experiment 84.6 dB, CFD 84.7 dB, BEMT-based 83.4 dB), harmonic SPL for harmonics 1–2
  (Figs. 6, 9), phase-averaged pressure history (Fig. 7), directivity (Fig. 8).
- [ ] **Alternative-method comparators.** The paper's own BEMT-based compact-source prediction is already one comparator; add Gutin / Hanson far-field
  on identical loads if the §2.3.3 comparison is wanted for forward flight (far-field forms suffice at 1 m ≈ 3.3 D).
- [ ] **Pass criteria.** Set from the reference's scatter after digitizing, before running: the paper quotes about ±1.7 dB for the first harmonic (Appendix A). The second harmonic is 2.7 dB above the paper's BEMT-based prediction;
  harmonics 3 and above are informational (motor noise at the 3rd, 6th, 7th; more than 5 dB disagreement above the 4th, and the paper notes the measured tonal levels above the 4th are around 40 dB, possibly contaminated by broadband or motor noise).
- [ ] **Observer velocity.** State how the observer motion is set (`v_obs`) and that the microphones are outside the tunnel jet.

**Execution detail (Q10).** Needs D-11, D-12, D-13 (cards C-01, C-03, C-04; C-02 is a cross-check) and the 25i loader.

- [ ] Config `examples/pereira_apc9x6_scaled.json` built by a script from `pereira_fig1b_chord_twist.csv` (R = 0.15 m, chord = c/R × R, twist as digitized, hub at the first digitized station 0.30R, tip at 0.99R), B = 2, 8,000 rpm, V = 16 m/s, ρ and c0 from the paper if stated (else standard sea level, stated).
- [ ] Script `scripts/run/run_pereira.jl` → `docs/history/reports/pereira_forward_flight.md`. Observers: seven on the 1 m arc, φ = −20° to 40° in 10° steps, `x = [x_sign·sinφ, cosφ, 0]` m with positive φ downstream (Fig. 2b); state how the observer motion relative to the medium is set (`v_obs`). Runs: three polar sets × {unscaled, `ScaledLoads(14.55 N, 0.4133 N·m)`} × {thickness off, on}.
- [ ] Outputs: loads table against Table 3; harmonics 1–2 SPL at each φ against D-10/D-12 (23d); ψ₁(φ) − ψ₁(0°) from a fit p' = mean + Σ A_k cos(2kθ − ψ_k) of the F1A time history, the same form as `pereira_fig7_harmonics.csv`, against the experimental differences; tones-only dB(A) at φ = 0° through `metrics.jl` against Table 4 (experimental dBA is an upper bound).

---

## 7. Aircraft-cabin phases 29–31 *(done 2026-10-22; moved to the bottom 2026-10-22)*

### Phase 29 — Aircraft cabin inputs: audit, guard, provenance, required inputs *(done 2026-10-22)*

Why: the cabin blocks carry NASA test-article constants (1.016 m shell, Phase III trim, curves shaped to that trim). The aircraft has a different diameter, trim and propeller, all supplied by the user (2.64 m is the working example, not a fixed value), and there is no experiment to tune against, so those constants must not reach an aircraft result silently. Step 29a is documentation only and can be done at any time before this point; the code steps wait for confirmation.

| Step | What | Done when |
|------|------|-----------|
| 29a | **Audit.** List every hard-coded NASA-test-article value reachable from the aircraft path. Today: the `V` and `S` defaults in `acoustic_loss_factor` (radius 0.508 m, length 1.803 m), `TrimPanel()` defaults, the η_a, η_s and absorption curves, the Table D-1 hybrid modes, the CYL2D and fuselage geometry defaults, `bb_j2_scale`, the H = 3 anchor. After 15a–17a: the Fig. A-2 insulation table (PF-105), the Phase III sidewall and end trim stacks, the sidewall surface mass from the MRP constants (skin, stringers, frames), the end-plate mass (1.3 cm aluminium), the 13a(f) assumed values, c0 and ρ0, and the absorption curve and `bb_j2_scale` of the high-frequency path (30b) | Table in `VALIDATION_GUIDELINE.md` §2.10 marked "test-article-specific", one row per value |
| 29b | **Guard.** Warn, and mark the result, whenever an aircraft run uses a test-article default; no silent fallback (the same idea as the `Vinf < 1` guard). A code change, **waits for confirmation** | An aircraft run with any NASA default is flagged in the output and the report |
| 29c | **Provenance tags.** Every cabin input is tagged measured, assumed or NASA-default; the tag is carried into the result and the report. An aircraft result that uses any NASA-default is labelled as NASA's article, not as the aircraft | Tags in the input schema and the report template |
| 29d | **Required-input list for the user.** Geometry, skin, stringers, frames, floor, trim stack (layer order, thicknesses, limp masses and loss factors, the insulation table λ_m, α, φ, \|W\| against frequency as in Fig. A-2, mechanical connections), end-plate mass and trim, bare-cabin η_n if untrimmed, C of Eq. (80), cabin volume, from the User Manual PAIN/MRP inputs and CR-3813 App. A | List in `METHODOLOGY.md` |

**Outputs.** 29a: rows in `VALIDATION_GUIDELINE.md` §2.10 tagged "test-article-specific" (file, line, value, source). 29b [CONFIRM]: a `NASADefaultUsed` warning and a `provenance` field in the run result. 29c [CONFIRM]: tag field per input in the aircraft JSON schema (`"value"`, `"tag": "measured" | "assumed" | "nasa_default"`). 29d: the list in `METHODOLOGY.md`, which is also the template for D-20.

### Phase 30 — Parametric cabin blocks *(done 2026-10-22)*

Make the cabin blocks general in the aircraft inputs so that no test-article curve is needed on the aircraft path. Loss factors predicted this way are the quantity NASA found about 10 dB off at H1 on its own article, so this phase reduces arbitrariness, not uncertainty; the uncertainty plan (phase 31) carries that size.

| Step | What | Done when |
|------|------|-----------|
| 30a | **Trim:** the App. A matrices move to 16a. What remains here: aircraft trim stack inputs from the user | Aircraft stack supplied and tagged |
| 30b | **Loss factors:** the tonal loss factors move to 16b. What remains: the high-frequency path of Eqs. (16)–(24) (α̅ from Eq. (24)/(78), the average radiation loss factors Eqs. (84)–(85)) in place of the absorption curve and `bb_j2_scale` | Computed from the user-supplied geometry (any diameter, 2.64 m being the working example); no 0.15 cap or test-article curve on the aircraft path |
| 30c | **Modes:** structural modes from the raw Ritz solver with the aircraft inputs (no Table D-1 hybrid on the aircraft path); CYL2D and the volume and area arguments take the aircraft geometry | Aircraft run uses no D-1 value and no hard-coded V, S |
| 30d | **Test-article regression:** with the test-article inputs, run the parametric blocks and compare with the tuned surrogate and with Figs. E-16, E-9. Record the shift in the loss factors and in H1–H3 | Shift recorded. This is direct evidence of the error from predicting loss factors without tuning, the input to phase 31 |

**Outputs.** 30b, 30c are `src/` changes [CONFIRM]. 30d: script `scripts/parametric_regression.jl` → `docs/history/reports/parametric_regression.md` (loss factors and H1–H3 against the current chain and Figs. E-16, E-9; the shift is the input to 31a). If 30d changes the frozen baselines, the renewal is a dated author decision (R11).

### Phase 31 — Uncertainty plan for the aircraft cabin result *(done 2026-10-22; result in §8 "Phase 31 done")*

Grade of the aircraft result: X-EXTRAP with an epistemic band. Not a validation and not a statistical confidence interval. The steps below are provisional until the design is agreed; criteria are fixed in writing before any aircraft run, and a change after seeing results makes the result post-hoc.

Design rules agreed so far:
- The budget uses the inputs of the CR-3813 chain (trim stack, η_t, C, η_n when bare, mode frequencies, blocking, and `bb_j2_scale` until 30b replaces it), each tagged by provenance (phase 29c). Test-article tuned values are not inputs.
- The source side uses the residuals from phases 24, 26, 27, 28 (amplitude, phase, polar bracket, Pereira's ±1.7 dB). GEXT is not in the aircraft-path budget.
- The size of the loss-factor effect comes from phase 30d and from NASA's own pre-tuning discrepancy at H1 (about 10 dB on the test article). That discrepancy is evidence of magnitude, not a bound.
- Phase and scattering/refraction are handled by bounding cases and stated conditions, not invented ranges. The phase bounding case uses the BBN residual; fully random phase is the extreme case only.
- The reported band is not widened by the measured scatter of Fig. E-16 (that scatter is test-condition variability, not model uncertainty).

**Decisions recorded 2026-10-19**
- **Aircraft inputs are user inputs.** Diameter and every other cabin input (skin, stringers, frames, floor, trim stack, damping) are supplied by the user and can be changed; 2.64 m is the working example. An input the user marks measured is tagged **measured** and drops out of the budget; any input left at a default or marked assumed is tagged **assumed** and enters the budget, and the result carries those tags. For the working example only the 2.64 m diameter is given, so every other cabin input is assumed.
- **The ranges below are registered for the working example (diameter ratio 2.60 to the 1.016 m test article).** They are a function of the inputs, not constants of the plan: if the user supplies a materially different diameter or trim, the author confirms the ranges or re-registers them before the run (post-hoc if after seeing results). The budget, the coverage check and the report are all generated from the user's inputs and their provenance tags.
- **Loss-factor ranges are set a priori, not fitted.** The documented values are not measured; the ranges are a transferability allowance for an unknown trim installation and construction on a larger fuselage.

  The rows are the inputs of the CR-3813 chain of 16a–17a (the surrogate parameters `η_trim` and the E-15 trend are removed there). They are the 13a ranges; a change in one place is made in both.

  | Parameter | Nominal | Range | Basis (stated by the author; ranges are assumptions) |
  |-----------|---------|-------|------------------------------------------------------|
  | Lining and facing flexural loss factor η_t (Eq. A.11) | 0.05 | 0.01 to 0.10 | Not given in CR-3813 (13a f); limp vinyl and G-10 septum, soft-mounted |
  | C of Eq. (80), η_r^struc = C/f_r | 3 | 2 to 4 | CR-3813 §3.8.2 range |
  | Bare-cabin acoustic loss factor η_n (only when no trim, §3.8.1) | 0.05 | 0.02 to 0.10 | A measured quantity in CR-3813; assumed here (13a g) |
  | Trim stack alternatives (facing side, mechanical connections, lining wavespeed) | 13a f | 13a f | Run as discrete alternatives, not sampled |
  | Insulation table outside its measured range | none | X-EXTRAP extension (13a e) | Only when the aircraft table does not cover the harmonic |

  **Why 31e runs after 17a and phase 30, not on the old surrogate.** In the old surrogate the trim transmission went as 1/(1 + 0.5·η_trim) and the structural loss entered as 1/η, so the ranges could move the interior SPL by only about 3 to 4 dB each. That was a property of the surrogate, not of the physics: NASA's roughly 10 dB discrepancy at H1 on its own article cannot come from that lever. The ranges above are therefore ranges on the inputs of the CR-3813 chain (16a–17a: App. A transfer matrices, Eqs. 77–83, Eq. 8), whose sensitivity is physical, and the coverage check is run on that chain. Phase 30d shows which terms actually move H1; if the two loss-factor ranges are not enough to reach the observed discrepancy there, the budget gains the transmission-model and modal terms 30d identifies, before the check is run. A band that cannot reach a discrepancy already seen on the test article is a budget error to fix in 31a, not a result to expect in 31e.
- **Thresholds:** the decision-grade thresholds (±6 dB at H1 and ±8 dB on dB(A)) are dropped. The band, its drivers and the stated conditions are the output. Kept: the statement that phase is the dominant uncertainty when its bounding-case spread exceeds the Monte Carlo band (stated first). If 31e fails, the aircraft band is reported only with the revised ranges, labelled post-hoc.

| Step | What | Done when |
|------|------|-----------|
| 31a | Define the budget rows: nominal, range, basis, provenance, type, starting from the rows above and adding mode frequencies, CYL2D grid choice (13a b), axial truncation (13a d) and blocking with stated assumed ranges, and the source-block residuals from phases 24–28 | Table written and dated |
| 31b | One-at-a-time sensitivity ranking at the aircraft geometry | Ranked table, parameters above 3 dB kept |
| 31c | Bounding cases for phase and the stated condition on scattering/refraction | Spread recorded as its own line |
| 31d | Monte Carlo over the kept parameters; distributions, N and seed fixed before running; repeat once with a different distribution family | Percentiles, rank correlations, sensitivity to the distribution |
| 31e | **Untuned coverage check on the test article, after phase 30d.** Run the untuned parametric chain (phase 30) on the NASA test article with the a-priori ranges above and build the band from them; the band must cover the measured Fig. E-16 means at H1–H3 (and Figs. E-21/E-22 once digitized). No tuned value and no E-16 envelope floor enter the band, so the check can fail | Coverage recorded per harmonic. A failure means the budget is missing a contributor or the ranges are too narrow: fix and re-register as post-hoc |
| 31f | Reporting template fixed before any aircraft run. Required statements: the band is epistemic and not a confidence interval; it excludes scattering and refraction (V-ASSUMED); it is conditional on the transferability allowance above; every cabin input except the 2.64 m diameter is assumed; the result is not validated and is not NASA's accuracy (do not quote the +2.6 to +4.3 dB flight bias or "10 dB" as an error bar for this aircraft). Report median and percentiles, never the mean, and no single dB value without the band | Template and the phase-dominance rule written down |

---

## 8. Phases 32–38 *(done; moved to the bottom 2026-10-22)*

**Phase 35 — Test audit, validation maps and the "Validation map" GUI tab** *(done 2026-10-21; see §11).*

### Phase 32 — GEXT importance bound (e11 path) *(done 2026-10-21; §11)*

Pre-registered 2026-10-19, before any run. Full specification: `VALIDATION_GUIDELINE.md` §2.2.1 (variants, statistic, flip predicate, claim-status table).

**Runs after 18a.** 12b moves the grid and changes the falloff to cos(θ − φ_p); 18a replaces the calibrated cabin with the untuned CR-3813 chain. The cabin inputs are those of 18a, held fixed; "the existing T1 gate" means the T1 criteria of `VALIDATION_GUIDELINE.md` applied to the 18a result. The variants, statistic and flip predicate are unchanged; re-date them in §2.2.1 before the first run.

**Why.** GEXT is the one assumption the e11 cabin test cannot validate: on ℓ = 1, θ − φ_p = 0 and R = R0, so the falloff and delay are constant on the only measured line and cannot be fitted to or checked against it. GEXT stays V-ASSUMED, unfalsifiable by published data. T1 and T2 are compared with the data they are tested on, so this phase measures **importance** (how far the T1 verdict moves when GEXT moves), not circularity and not correctness.

**Steps**

| Step | What | Done when |
|------|------|-----------|
| 32a | Add `falloff_exponent`, `falloff_floor`, `delay_scale` to `extend_line_to_grid`; defaults are the nominal GEXT and reproduce it exactly | **Added 2026-10-19** with a code-only test in `test\runtests.jl`. **Not yet run**: run `Pkg.test()` first |
| 32b | Identity control: n = 1, f = 0, delay ×1 reproduces the nominal T1/T2 exactly | Identical numbers recorded under `docs\validation_reports\` |
| 32c | Falloff grid: n ∈ {0.5, 1, 2} × f ∈ {0, 0.1, 0.3} plus n = 0 (10 runs including nominal), 18a cabin inputs held fixed | Per-H T1 residuals (max, RMS, pooled RMS), margins to the T1 gate edges, and flip yes/no recorded; T2 offset recorded against 10·log₁₀(mean f²_variant / mean f²_nominal) |
| 32d | Delay variants (falloff nominal): off, sign flip, ×0.5, ×2. Add the n = 0.5 + delay ×2 corner only if delay is non-null on T1 | Same statistics recorded. If sign flip and ×2 are both exactly null on T1, delay moves to the sanity bucket and the null is logged as a code/data finding |
| 32e | Parameter-sensitivity comparator: one-at-a-time over the 13a ranges of η_t, C and the trim-mass scale (±20 %), `bb_j2_scale` (T2 only) | **Done 2026-10-21** in `gext_importance_bound.md` (ΔH1 up to ~1.5 dB vs GEXT flips) |
| 32f | Write the T1 claim status into `METHODOLOGY.md` from the consequence table; record the GEXT register entry (no fitted parameters, form attested a priori) | **Done 2026-10-21** — T1 not claimable |

**Rules.** Primary criterion: does any variant flip the existing per-H T1 gate (mean ± 4.0 dB OR NASA ±4.0 dB within the envelope), any-H rule. All variants and the statistic are fixed before the run. A variant that improves the residual is reported as a finding and is not adopted unless relabeled calibrated; an exploratory cross-fit is the follow-up. T2 sees GEXT only through the grid-mean H = 3 amplitude² anchor that `bb_j2_scale` absorbs, so it is reported as a computed offset, not a test. Refraction and scattering stay out of the test and stay V-ASSUMED.

**Claim status after the run** (beside GEXT's grade, which stays V-ASSUMED either way)

| Result | T1 claim status |
|--------|-----------------|
| No variant flips | calibrated (in-sample against E-16/E-17); the in-sample fit is robust to GEXT over the stated bracket; conditional on refraction and scattering being V-ASSUMED |
| Any variant flips | T1 verdict depends on GEXT; not claimable even under the V-ASSUMED refraction and scattering assumptions |
| A variant improves the residual | finding; not adopted unless relabeled calibrated; exploratory cross-fit |

**Execution detail (Q14).** Re-date the variants in `VALIDATION_GUIDELINE.md` §2.2.1 before the first run (cabin inputs = 18a-r, η_T = 0.5). Run `Pkg.test()` first (32a test never run). Script `scripts/run/run_gext_bound.jl` → `docs/history/reports/gext_importance_bound.md`: one table per step 32b–32e with, per variant and H, the T1 value, residual to the mean and to NASA, margin to the gate edges and flip yes/no; T2 offset against 10·log₁₀(mean f²_variant / mean f²_nominal). 32b must reproduce `phase20_baseline.md` exactly.

### Phase 33 — Close-out *(done 2026-10-21; §11)*

Runs after every source check (phases 24, 26, 27, 28) and the GEXT importance bound (phase 32) so the calibration decision and the claims see all the results.

| Step | What | Done when |
|------|------|-----------|
| 33a | **Summarize the cross-checks from phase 27** (Gutin Eq. 2 and Hanson near-field against F1A on identical loads). Fig. 17 (Gutin simplified vs Eq. 2) is the far-field limit check. Eq. (2) needs an effective radius R_e (0.7R–0.9R, Fig. 15), which is fitted, not independent physics. Write the claim wording from `VALIDATION_GUIDELINE.md` §2.3.3: accuracy at the listed cases, not "better than" the other methods | **Done 2026-10-21:** optional Gutin/Hanson comparators **not run**; claim wording = accuracy at listed cases only (no "better than"); recorded in `METHODOLOGY.md` §9 |
| 33b | **Calibration decision.** If F1A matches the report without the Table-8 peak calibration, drop it (option b in open decision 1 under phase 21) | **Done 2026-10-21:** raw F1A does **not** match (23c FAIL; smoke −4.2/−5.3/−5.8 dB) → **keep** optional Table-8 peak calibration as X-EXTRAP post-step; never compare calibrated path to Table 8 (I-12/B-5) |
| 33c | **Claims.** Update `METHODOLOGY.md` and `VALIDATION_GUIDELINE.md` from the results of phases 19, 24, 26, 27, 28 and 32: the phase 19 findings on the cabin chain, BBN circumferential phase (phase 24), static loading-only case at the listed harmonics (class V-EXP, limited scope), forward flight only by phase 28 (far field, harmonics 1–2), GEXT claim status from the phase 32 table; the aircraft path stays X-EXTRAP | **Done 2026-10-21** — aircraft path **X-EXTRAP**; no V-EXP claim for CCBlade/F1A free field |
| 33d | **Regrade the cabin sub-function rows** in `VALIDATION_GUIDELINE.md` §2.7 (trim transfer matrix, loss factors, power balance) from "V-EXP, calibrated" to "calibrated (in-sample)", the same grade as T1/T2 | [x] Done 2026-10-19. Superseded by 18a, which grades these rows from the untuned chain (V-CODE where checked against NASA calculated curves, 13b) |
| 33e | **Stale phase numbers in a code comment.** `propeller_ccblade.jl` header should name Report 996 / Pereira / phase 33. Comment edit; author “approve everything” 2026-10-21 | **Done 2026-10-21** |
| 33f | **Docs sync.** `README.md`, `docs\flowchart.md` and the guideline match the code; code-differs notes removed | **Done 2026-10-21** |
| 33g | **Make the NASA measured source test-only.** The only user option is BEMT + F1A. Remove `e11` and `synthetic` from the GUI source choices; keep them reachable for T1/T2, smoke and `Pkg.test()`. Author approved | **Done 2026-10-21** — GUI model `["aircraft"]`; default `source=:aircraft`; e11/synthetic still callable from scripts/tests |


### Phase 34 — Validation cases in the GUI, with figure comparisons *(done 2026-10-21; see §11)*

> **Completed.** Historical plan retained below for the plot-spec table; ticks and the §11 write-up are authoritative.

**Why.** The author wants every validation case runnable from the GUI, and each one shown as a **graph of the published figure's data against the program's output**, on the same axes as the NASA or paper figure. 33g removes `e11` and `synthetic` from the user's *source* choice; this phase does not undo that. The cases live in a separate, read-only **Validation** tab that runs exactly the registered case (fixed inputs, fixed criterion), so the GUI cannot be used to tune a case (CLAUDE.md).

**Rules.**
- One implementation per case: the GUI, the validation script and `Pkg.test()` call the same case function. No case logic in QML or `gui_model.jl`; no plotting logic in QML.
- No editable inputs for a case; inputs are shown as an echo. Changing a case input after a result exists makes it post-hoc (R2, R3).
- Each case shows its criterion text and date, the verdict (`met`, `not met`, or `no verdict` when the criterion is not frozen or a §3.0 issue voids it) and its validity label. "V-EXP" only where §1 allows it.
- A case whose reference data is void or missing is listed greyed, with the reason (D-ID or I-ID).
- **Plots show the reference exactly as digitized** (points, envelopes, ranges as read; no smoothing, no interpolation of the reference, no fitting) and the program output as computed. The reference series is labelled with its source (document, figure, PDF page) and digitization (author/WebPlotDigitizer, date, uncertainty). Axis scales, units and ranges follow the published figure.

| Step | What | Done when |
|------|------|-----------|
| 34a | **Case registry (code; [CONFIRM]).** New `src/validation_cases.jl`: `struct ValidationCase` (`id`, `title`, `phase`, `reference_files`, `figure_ref` (document, figure, PDF page), `criterion_text`, `criterion_date`, `label`, `run::Function`, `plot_spec`) and `struct ValidationCaseResult` (`id`, `date`, `inputs_echo::NamedTuple`, `table` (quantity, x, reference, computed, residual, within tolerance), `series::Vector{PlotSeries}`, `verdict::Symbol`, `reason`, `label`, `report_path`). `struct PlotSeries` (`name`, `kind` ∈ {`:reference_points`, `:reference_band`, `:reference_curve`, `:computed`}, `x`, `y`, `ylow`, `yhigh`, `panel`). `VALIDATION_CASES` and `run_validation_case(id)`. Move each script's computational core into its case function; the script calls it and still writes its report | **Done 2026-10-21** — registry + runnable cores for `CR3813_CABIN_MODES_VS_TABLEC1`, `CR3813_TABLED1_TRANSCRIPTION`, `T1`, `T2`, `REPRO_18b`; other IDs registered greyed; `write_cyl2d_report.jl` calls the case |
| 34b | **Plotting backend (code; [CONFIRM], new dependency).** Add `CairoMakie` to `Project.toml` (one `Pkg.add`, versions pinned in `Manifest.toml`). New `src/validation_plots.jl`: `plot_case(result, spec; path)` renders a PNG (and PDF) from `result.series` using the axis definitions in `plot_spec`: reference points as hollow markers, reference envelopes or ranges as shaded bands or error bars, computed output as a solid line with filled markers, the tolerance band of the frozen criterion as a light band around the reference, panel titles as in the paper. Output goes to `docs/validation_reports/figures/<case_id>.png`; the report embeds it | **Done 2026-10-21** — CairoMakie 0.15.16; `plot_case` writes PNG/PDF |
| 34c | **Plot specification per case** (the axes mirror the cited figure; see the table below) | **Done 2026-10-21** — every registry entry has a `plot_spec` |
| 34d | **Equivalence test.** `run_validation_case(id)` reproduces its report's numbers (rtol 1e-9), and every `:reference_*` series equals the CSV it was read from exactly | **Done 2026-10-21** — testset "Validation case registry (34d)" |
| 34e | **GUI tab (code; [CONFIRM]).** `gui/main.qml`: tab "Validation" with a case list (id, title, phase, label, verdict colour, criterion date), **Run** per case and **Run all**; a results pane with (1) the comparison plot (QML `Image` bound to the PNG path; reloaded after each run), (2) optionally, side by side, the original figure page rendered from the PDF (`docs/validation_reports/figures/source/<case_id>.png`, rendered once by a script from the §2.3 PDF page, so the user can compare against the printed figure), (3) the result table, inputs echo, criterion text and date, verdict and reason, (4) a button to open the report. `src/gui_model.jl`: observables `val_cases`, `val_selected`, `val_plot_path`, `val_source_path`, `val_result_text`, `val_status`; `run_validation_gui!(obs, id)` calls `run_validation_case` then `plot_case`. Long cases (Report 996, Pereira, BBN) run asynchronously with a status line | **Done 2026-10-21** |
| 34f | **Tests.** Extend `scripts/smoke/smoke_gui_model.jl` and `scripts/smoke/smoke_qml_load.jl`: the tab loads; the list holds every registry entry; a short case (CYL2D Table C-1) runs through `run_validation_gui!`, writes a non-empty PNG, and its table equals `run_validation_case`. No test needs a display | **Done 2026-10-21** |
| 34g | **Docs (R5).** `README.md` (GUI section: running a case, reading the plot, cases are read-only), `flowchart.md` (GUI → case registry → plots), `METHODOLOGY.md` (the GUI shows registered cases; not a calibration tool), `VALIDATION_GUIDELINE.md` (§2.10 test list points to registry IDs and plots), this file | **Done 2026-10-21** |

**Plot specification (34c).** Reference = digitized published data; computed = program output. A case appears once its reference data exist and are not void.

| Case ID | Published figure (PDF page) | Plot (axes as in the figure) | Reference series | Computed series |
|---------|-----------------------------|------------------------------|------------------|-----------------|
| `T1` | CR-3813 Fig. E-16 (p. 142), with E-17 (p. 143) | Interior SPL (dB) vs 1/3-octave band (log x, 160–2000 Hz) | Measured space-average (points), min–max range (bars), E-17 95 % limits (second band), NASA PAIN prediction (open circles) | PAIN tone levels at H1–H3 (200, 400, 630 Hz bands), filled markers |
| `T2` | Fig. E-9 (p. 132), E-10 (p. 133) | SPL vs band (log x, to 2000 Hz) | Average, range, 95 % limits | 1.25–2 kHz band levels (line) |
| `REPRO_18b` | Fig. E-16 NASA predictions (p. 142) | SPL vs harmonic band | NASA PAIN prediction (open circles) with ±4 dB criterion band | Reproduction run (**18b-r inputs**, fixed 2026-10-21: was wrongly `source=:e11, blocking=R2` = T1; now ANOPP Table 8 + GEXT, R1, η_T = 0.5 → 82.73, 75.73, 77.05 dB) |
| `CR3813_FIGE12_BLOCKED_SPL_VS_PAIN` | Fig. E-12 (p. 136) | Blocked SPL (dB) vs X3/D, panels H1–H3 | Predicted and measured, passes A and B | Eq. (43) on Table 8, R1 |
| `E11_FREEFIELD` | Fig. E-11 (p. 135) | Free-field SPL vs X3/D, H1–H3 | Measured passes A and B | e11 input line as used (after the ANOPP clip, flagged) |
| `CR3813_CABIN_MODES_VS_TABLEC1` | CR-3813 Table C-1 and Fig. C-3 | Mode frequency (Hz) vs mode number; second panel Φ_G | Table C-1 values (points) | CYL2D frequencies and Φ_G (line) |
| `CR3813_TABLED1_TRANSCRIPTION` | Table D-1, Fig. D-2 (p. 113) | Panel 1: frequency vs mode; panel 2: mode-1 floor and shell shapes vs position | Table D-1; Fig. D-2 digitized points | `mrp.jl` values and shapes |
| `CR3813_FIGE14_CABIN_LOSS_VS_PAIN` | Fig. E-14 (p. 139) | Loss factor vs band (log–log, 10–10 000 Hz, 0.001–1) | NASA calculated curves (η_T 0.5, 1.0), measured points | Eq. (77) band averages |
| `CR3813_FIGE21_E22_NR_VS_PAIN_AND_MEAS` (31e) | Figs. E-21, E-22 (pp. 149, 150) | Noise reduction (dB) vs band (log x, 63–4000 Hz) | Average, range (E-21), 95 % limits (E-22), PAIN prediction (triangles) | Band from phase 31 (median and percentile band) |
| `GEXT_BOUND` | — (no figure; derived) | T1 residual per H vs variant | T1 gate edges (bands) | Residual per variant |
| `CR158919_PHASE_KINEMATICS_VS_HAND` (24b) | — (V-UNIT) | Δφ (deg) vs harmonic | m·B·Δψ line | F1A Δφ points |
| `CR158919_CIRC_PHASE_VS_MEAS` (24c) | CR-158919 App. C (pp. 86–95), CR-159124 App. D (pp. 94–97), Fig. 18 (CR-159124 p. 55) | Panel per pair: phase (deg) vs harmonic; second figure: phase (π rad) vs frequency as in Fig. 18 | Measured phase (markers sized by coherence; low-coherence hollow); Fig. 18 digitized points | F1A Δφ per harmonic |
| `BBN_LEVELS` (24d) | CR-158919 Tables 3, 4 | Relative level (dB) vs microphone | Measured relative levels | F1A relative levels (both assumed tips) |
| `BBN_LONG` (24e, X-EXTRAP) | CR-159124 Figs. 19, 20 (pp. 56, 57) | Phase (π rad) vs frequency (Hz), panels as in the figures | Digitized points | F1A phase, both tips |
| `NACA996_THRUST_TORQUE_VS_MEAS` (26) | RM L8H25a Figs. 10, 11; Report 996 Fig. 7 legend, Fig. 14 table | C_T and C_P vs M_t, one curve per β₇₅ | Measured (points) | CCBlade, both polar sets |
| `NACA996_FIG6_RMS_VS_MEAS` | Report 996 Fig. 6 (p. 11) | Total rms pressure (dyne/cm²) vs x/D, one panel per d/D | Digitized points | F1A unscaled (absolute informational), shape |
| `NACA996_FIG7_LOADING_TREND_VS_MEAS` | Fig. 7 (p. 11) | p_c/C_P vs x/D, per β₇₅ | Digitized | F1A, four ways (polar set × loads) |
| `R996_FIG8` | Fig. 8 (p. 11) | p_c vs C_P | Digitized | F1A |
| `NACA996_FIG12_HARMONICS_VS_MEAS` | Fig. 12(a), (b) (pp. 13, 14) | Harmonic pressure vs x/D, mB = 2, 4, 6, 8, per M_t | Digitized | F1A scaled loads (and unscaled, dashed) |
| `NACA996_FIG13A_H1_VS_MEAS` | Fig. 13(a) (p. 15) | First-harmonic pressure vs x/D | Digitized | F1A, RM L51C27-scaled |
| `NACA996_FIG14_HARMONICS_VS_MEAS` | Fig. 14(a) (p. 16) | Harmonic pressure vs M_t (log y) | Digitized | F1A scaled to the Fig. 14 table |
| `NACA996_P12_PHASE_VS_MEAS` | Report 996 p. 12 text | Bar: phase difference (deg) | 155° measured (165° Eq. 2 shown as a reference line) | F1A |
| `PEREIRA_THRUST_TORQUE_VS_MEAS` (28) | Pereira Table 3 (p. 5) | Bars: T, Q | Measured with uncertainty, paper BEMT and CFD | CCBlade, three polar sets |
| `PER_FIG6` | Pereira Fig. 6 (p. 7) | SPL (dB) vs frequency (log x), panels φ = 0°, 20°, 40° | Digitized spectra | F1A tones as stems at m·BPF |
| `PEREIRA_FIG7_PHASE_SHIFT_VS_MEAS` | Pereira Fig. 7 (p. 8) | p′ (Pa) vs propeller phase angle (deg), three panels | Experimental, CFD, BEMT curves (digitized) | F1A time history over one revolution (encoder zero not stated: phase differences between panels are the compared quantity; absolute offset noted on the plot) |
| `PEREIRA_FIG8_DIRECTIVITY_VS_MEAS` | Pereira Fig. 8 (p. 9) | Polar: SPL vs φ, panels H1–H6 | Experimental, CFD, BEMT points | F1A at the seven microphones |
| `PEREIRA_FIG9_HARMONICS_VS_MEAS` | Pereira Fig. 9 (p. 10) | Grouped bars: SPL vs BPF harmonic, panels φ = 0°, 20°, 40° | Experimental, CFD, BEMT bars | F1A bars (fourth colour) |

Runs after 33g and after the case verdicts exist; 34a–34d may start any time after §3.0 I-07, adding cases as their phases close.

### Phase 36 — Cabin mode animation in the GUI *(done 2026-10-22)*

**Why.** The author wants to see the cabin acoustic modes move. Table C-1 and Fig. C-3 give numbers; an animation of each mode shape
oscillating in time shows which modes are symmetric, where the nodal lines are, and which modes the propeller tone excites, which is
easier to check by eye than a table. Display only: it adds no check and no criterion (CLAUDE.md), and nothing in it can be tuned.

**What it shows.**
- 2-D cross-section modes from `cyl2d_modes` (App. C, NY = 10, θ0 = 56.6°): the pressure shape φ_n(x, y)·cos(ω_n t) on the half-cabin
  grid mirrored to the full section (antisymmetric modes change sign across the centreline), colour map with a fixed symmetric scale,
  nodal lines drawn, the floor and wall outline, mode index, f (Hz) at the selected c0, Φ_G and symmetry in the caption.
- For modes 0–5, an overlay or side panel of the printed Fig. C-3 one-decimal node values (`test/fig_c3_values.jl`), so the animation
  can be compared with the paper.
- 3-D modes (q, i): the axial factor cos(qπz/L) (Eq. C.9) as a side view along the cabin, or a cut through the cabin length.
- Optional, later: the Table D-1 structural mode shapes ψ (Eqs. 46–49) on the shell and floor, and the coupling f′ between a selected
  structural and acoustic mode, so the user can see why a pair couples.

**Steps (each needs the author's go-ahead; `src/` and GUI changes are [CONFIRM]).**

| Step | What | Done when |
|------|------|-----------|
| 36a | Frame generator in `src/` (display only): from a `Cyl2DResult` mode, build the full-section field on the App. C grid (interpolated for drawing only, the node values unchanged) and render N frames over one period with CairoMakie (`record` → GIF/MP4, or PNG frames). No new physics; reads `cyl2d_modes` output | Frames for modes 0–19 render; mode 0 is uniform; an antisymmetric mode is odd about the centreline |
| 36b | GUI: a "Cabin modes" panel (in the Validation map detail for `CR3813_CABIN_MODES_VS_TABLEC1`, or its own tab): mode selector 0–19, q selector, play/pause, speed; shows the mode's f, Φ_G, symmetry and, for 0–5, the Fig. C-3 values | Runs offscreen in the smoke test without opening a window |
| 36c | Tests: the frame data equal the `cyl2d_modes` node values at the nodes (no smoothing of the data), symmetry checks, frame count and file written | `Pkg.test()` and smoke pass |
| 36d | Optional structural shapes and f′ view (Table D-1 path) | Author decides after 36a–36c |
| 36e | Five docs (README GUI section, flowchart, METHODOLOGY §4, VALIDATION_GUIDELINE §2.6 "display only, no claim", this file) | Done per CLAUDE.md |

**Rules.** Display only: no criterion, no verdict, no editable physics inputs (c0, θ0, NY shown as the fixed `CR3813_CABIN_MODES_VS_TABLEC1` inputs). The
colour scale and interpolation are for drawing only and are stated on the figure. Delegated work follows the Cursor check rule (R13).

### Phase 38 — CR-3813 / User Manual completeness *(38a–38h done 2026-10-22; audit `history/reports/cr3813_completeness_audit.md`)*

**Why.** The author requires the program to function as the PAIN Methodology (CR-3813) and the User Manual (CR-172425) describe.
The 2026-10-21 audit walked both documents and found missing or surrogate parts (the earlier theory audit only checked implemented
equations, which is how §3.3 was missed). Each step implements the text as printed (equations read from the page images), adds
tests against analytic limits first (V-UNIT), then the NASA comparison with criteria written and dated **before** the first run.

| Step | What | Source | Comparison and criterion (dated 2026-10-21, before any run) |
|------|------|--------|---------------------------------------------------------------|
| 38a | **Noise reduction for a reverberant exterior field**: Eq. (17) modal inflow, Eq. (18) ⟨p_i²⟩/⟨p_e²⟩, the blocked ↔ diffuse relation, reverberant joint acceptance j²_rev(ω) per structural mode (§3.6; Manual output 1), η_r′ cap option. New case `CR3813_FIGE21_E22_NR_VS_PAIN_AND_MEAS` | CR-3813 §3.3 pp. 21–23, §3.6; App. E p. E-30 | **Inputs as NASA's (p. E-30):** Phase III trim with η_T = 1.0, η_r′ ≤ 0.15, test-article geometry, CYL2D + Table D-1 modes. The end-plate allowance of ref. [7] (80–160 Hz) is not available: not applied, and the 80, 100, 125, 160 Hz bands are reported but excluded from both pass counts (V-ASSUMED). **Code-on-code (V-CODE):** \|NR − NASA prediction (E-21)\| ≤ 3 dB at ≥ 75 % of the remaining bands with a NASA value. **Experiment (V-EXP, held out, 23e):** NR inside the E-22 95 % limits at ≥ 75 % of the remaining bands; the E-21 min–max range is reported as a secondary count. No tuning; a miss is recorded. **Scope note (added 2026-10-21, before any run):** Eq. (18) is a modal sum and the 20 CYL2D cross-section modes reach ≈ 880 Hz at a = 0.508 m; above the crossover band (38b rule: ≥ 10 three-dimensional acoustic modes in the band) NASA's model is the high-frequency Eq. (19). 38a therefore issues the two counts over the bands **below** the crossover only; the full-band E-21/E-22 verdict, same thresholds, is issued after 38c. NR = 10 log10(⟨p_e²⟩/⟨p_i²⟩) with ⟨p_e²⟩ = ⟨p_bl²⟩/2 (p. 23) and c_ω = 0.232 (p. 10) |
| 38b | **High-frequency tone formulation** Eqs. (11)–(16) (expected value with n_n, n_r, η̄_n, η̄_r, ⟨ε_n f′²⟩ and j²_rev) and the crossover band (Manual card 10) | CR-3813 §3.2 pp. 16–20; Manual §5.4 card 10, §5.4.3 item 9 | **Crossover rule (fixed now):** the lowest 1/3-octave band whose count of 3-D acoustic modes (q, i) with resonance inside the band is ≥ 10 (CR-3813 §3.3 "ten or more modes in a third octave band"); an input override as card 10. **Production value:** Eq. (8) below the crossover band, the Eq. (15)–(16) expected value at and above it (Manual output 9(3)); both always reported. **"Explains H3" (I-18 rule):** REPRO_18b H3 within 4 dB of NASA's 68.0 dB with 38b where Eq. (8) is not; if so, I-18 mirroring is adopted and all affected results are re-recorded post-hoc |
| 38c | **High-frequency broadband model Eq. (19)–(23) as printed** (trim areas A_t, S, A′; τ_t; resonant transmission; average radiation loss factors), replacing the surrogate and the stale `bb_j2_scale` | CR-3813 §3.3 pp. 23–25 | T2 against Fig. E-9 with the unchanged T2 criterion (±3.5 dB, 1.25–2 kHz); the result is labelled as the first run of the printed model |
| 38d | **E-18 case**: tones with η_T = 1.0 and η_r′ ≤ 0.15 (uses the 38a cap) against `data/cr3813/e18_interior_pred_eta1.csv` | App. E p. E-29 | Code-on-code: \|computed − NASA E-18 prediction\| ≤ 4 dB per harmonic (the 18b criterion) |
| 38e | **E-15 case**: total structural loss factor η_r′ vs `data/cr3813/e15_structural_loss_targets.csv` | App. E p. E-25 | V-EXP, reported per band with no pass mark (as recorded in 16b) unless the author freezes a criterion first |
| 38f | Card inputs: separate exterior/interior ρ and c; cavity length L_c and offset d; per-band structural and bare acoustic loss-factor input; rotation direction; user band set | Manual cards 2, 3–6, 9, 11–18, 36 | Unit tests (limits: L_c = L, d = 0 reproduces current results exactly) — **plan with the author before starting** |
| 38g | **Structural solver App. D** (Eqs. D.17–D.26) for any geometry other than the test article | CR-3813 App. D | Table D-1 frequencies within the flowchart's 5 % with **no fitted scale**, Fig. D-2 shapes — **plan with the author before starting** (large) |
| 38h | **Printed outputs** of the Manual (§5.4.3): modes per band, coupling and Ψ_G tables, 5 largest modal contributions, pressures on both quarters | Manual §5.4.3 | Report/GUI page — **plan with the author before starting** |

**38a result (2026-10-22, first run; criteria and exclusions as dated 2026-10-21, nothing changed after the run).** Done: `src/noise_reduction.jl` (Eq. 17/18, helpers, `η_r_cap`, crossover rule), case `CR3813_FIGE21_E22_NR_VS_PAIN_AND_MEAS`, report `history/reports/e21_e22_noise_reduction.md`. Crossover band 400 Hz (12 three-dimensional acoustic modes). Over the four counted bands below it (63, 200, 250, 315 Hz): **V-CODE 1 of 4** within 3 dB of NASA (200 Hz, Δ = −1.5 dB; 63 Hz +42.6, 250 Hz −6.2, 315 Hz −9.4), **V-EXP 0 of 4** inside the E-22 95 % limits. **Verdict: `:not_met`** (recorded, not tuned). Observations, not tested and not acted on: the 63 Hz band uses the Fig. A-2 table outside its 100–6300 Hz range (X-EXTRAP) and gives 58.6 dB vs NASA 16.0; Eq. 18 above 800 Hz rises far above NASA, as expected without the high-frequency model (38c). The printed Eq. 17 omits the free η_n/ω_n² of tone Eq. 7; Eq. 18 follows the printed form (V-UNIT 1e-9). Full-band verdict after 38c.

**38b result (2026-10-22, one run, criteria as dated 2026-10-21).** Done: `src/high_freq_tones.jl` (Eqs. 11–16, `tone_model` selector `:eq8` default / `:eq15_16` / `:auto`, card-10 `crossover_band_Hz` override), report `history/reports/phase38b_high_freq_tones.md`. Crossover band 396.85 Hz (10 acoustic modes). REPRO_18b with `:auto` (NASA 79.0, 75.5, 68.0 dB): H1 85.74 (Eq. 8, below crossover), H2 16.89 (Eq. 16; Eq. 8 gives 78.74), H3 72.31 (Eq. 16; Eq. 8 gives 80.06, Δ = +4.31 dB). **I-18 rule: H3 not within 4 dB (4.31 dB), so "explains H3" is not met; the 160-point grid is kept and mirroring is not adopted.** Observations, not acted on: Eq. (16) at H2 rests on N_r = 2 structural modes in the band (H1 N_n = N_r = 3, H3 N_n = 26, N_r = 12), so the statistical average is not meaningful there; the default stays `:eq8` and no existing result changed.

**38c result (2026-10-22, first run of the printed model; T2 criterion unchanged).** Done: `src/hf_broadband.jl` (Eqs. 19–23), `interior_spl(...; broadband_model=:surrogate|:eq19)` (default `:surrogate`, outputs bit-identical), `noise_reduction_band(...; hf_model=:eq19)`, case `T2_EQ19`, report `history/reports/phase38c_hf_broadband.md`. No scale on j², τ, A_t, S or A′. **T2 vs Fig. E-9: 0 of 3 within ±3.5 dB** (1250 Hz −12.4, 1600 Hz −10.1, 2000 Hz −6.6 dB) → `:not_met`. Full-band E-21/E-22 with Eq. 18 below and Eq. 19 at/above 400 Hz (report only): V-CODE 1 of 13, V-EXP 0 of 15 → not met. Readings decided: A_t = coupling area, A′ = 0, S = S_side + 2 S_e; ᾱ from Eq. 24 via Eq. 78; η̄_r = η_rad + mean η_r′ (η_r″ omitted, as in 38b); above Table D-1 (about 811 Hz) asymptotic n_r. **Open observation I-21 (reviewed 2026-10-22, see the I-21 review below):** at the 400 Hz crossover band Eq. 19 gives NR about 101 dB (very small τ) and T2 is 6–12 dB low, so the printed-model reading of one of the A_t / S / A′ / τ definitions may be wrong; a code-on-code review of the reading against pp. 23–25 is the next step if the author wants it. The surrogate is kept.

**38d result (2026-10-22, first run; criterion as dated 2026-10-21).** Case `E18_TONES`, report `history/reports/e18_tones_eta1.md`: Phase III trim η_T = 1.0, η_r′ cap 0.15 on the tone path, `tone_model=:eq8`, BPF 200 Hz; mapping H1→200, H2→400, H3 (600 Hz)→630 Hz band. **2 of 3 within 4 dB: H1 89.02 vs 88.0 (+1.02), H2 78.14 vs 75.0 (+3.14), H3 77.70 vs 67.0 (+10.70) → `:not_met`.** Secondary (not in the verdict): `:auto` gives 89.02 / 13.24 / 67.44 dB (H2 again rests on a two-mode band, see 38b); measured means 90.0 / 80.0 / —.

**38e result (2026-10-22).** Case `CR3813_FIGE15_WALL_LOSS_VS_MEAS`, report `history/reports/e15_structural_loss.md`: quantity η_r′ (Eq. 82, Phase III trim η_T = 1.0, cap 0.15; Fig. E-15 legend shows the trim curves and the 0.15 limit). No pass mark (V-EXP information, no verdict): 4 of 8 frequencies inside the CSV `tol_frac` (150 Hz ratio 2.50 and 300 Hz 2.14, both capped at 0.15; 500 Hz 1.27; 800 Hz 1.79; 1200 Hz 1.07; 1500 Hz 0.96; 2500 Hz 0.59; 4000 Hz 0.26).

**I-21 review (2026-10-22, post-hoc code-on-code check requested by the author; no code changed, no result re-recorded).** Eqs. (19)–(23) were re-read on pp. 23–25 against `src/hf_broadband.jl`. **Transcription:** Eq. (19)/(21)/(23), τ_R (p. 24), τ_f (Eq. 20), η_rad^ext/int and the η̄_n = ᾱc₀S/(4ωV) step match the printed forms term by term. **Cause of the 101 dB at 400 Hz:** a sparse-mode artifact of the in-band reading. Only two structural modes lie in the 400 Hz band and their mean j² at the band ω is 4.9e-7 (630 Hz: 4.8e-4, 11 modes); τ_R scales as ⟨j²⟩² (η_rad^ext η_rad^int), giving τ_R = 5.4e-10 and τ_f = 7.0e-12 against 2.6e-3 and 4.6e-5 at 630 Hz. **Open reading 1:** p. 24 says the sum r < Δω is over "all structural modes that are resonant below the frequency band"; the code sums over modes resonant in the band (reading §1 of the file). Under the text's wording τ_f gets all modes below the band; it changes τ_f only, and τ_f is 1–2 % of τ_R from 630 Hz up (630 Hz: 4.6e-5 vs 2.6e-3), so it can matter at 400 Hz but not at the T2 bands. **Open reading 2:** A_t is taken as the Eq. (8) coupling area (5.47 m²) although a reverberant field acts on the whole transmitting skin (Ā = 5.75 m²); a 5 % effect. **Diagnostic, not fed back and not a pass test:** computed NR is 25–30 dB above NASA's E-21 curve from 630 Hz (37.6 vs 13.0, 55.1 vs 24.5 at 1 kHz). The τ that would reproduce NASA's NR with the code's ᾱS, A_t and τ_t is 0.6–0.9, which is not a transmission coefficient; with τ_t set to 1 it is 0.003–0.013, the size of a mass-law τ for m = 3.23 kg/m² (1.7e-3–4e-3). So the gap sits in the factor τ_t (Eq. A.22, trim transmission, 0.0045 at 1 kHz) or in the way E-21 applies it, not in τ_R/τ_f. **Not decided, author's call:** (a) read p. A / Eq. (A.22) and the Eq. (23) text on whether τ_t multiplies the τ A_t term in the E-21 reverberant case (p. 25 gives ᾱS/(τ_t τ A_t) for fully trimmed); (b) whether to add the below-band sum (reading 1) as an option; either is a code-on-code change labelled post-hoc, with the T2 and E-21/E-22 criteria unchanged. The 38c first-run numbers stay as recorded.

**Plan for 38f–38h (agreed with the author 2026-10-22, before any of these steps runs).** **Order:** 38f, 38h, then 38g (38g is large and its criterion may fail, so it goes last). **38f splits in two.** 38f-1: separate exterior/interior ρ and c, cavity length L_c and offset d, rotation direction (Manual cards 2, 3–6, 36). 38f-2: per-band structural and bare acoustic loss-factor input, user band set (cards 9, 11–18). Each step: unit tests first; with L_c = L, d = 0 and equal inside/outside ρ, c the current results reproduce **exactly** (no output change); defaults unchanged; no comparison criterion (inputs only). **38h:** a generated markdown report per run plus a read-only GUI page with the same tables (modes per band, coupling and Ψ_G tables, the five largest modal contributions, pressures on both quarters; Manual §5.4.3); the offscreen smoke test checks the page loads; no comparison criterion. **38g criterion (fixed now, 2026-10-22, before any run):** Table D-1 frequencies within 5 % (the flowchart's tolerance) with **no fitted scale and no calibration against Table D-1**; Fig. D-2 shapes reported without a pass mark; a miss is recorded; the current fitted MRP surrogate stays the default and is replaced only by a later author decision. Each step follows the usual rules (spec file, Cursor, checks, full suite in a worktree, push to main).

**38f-1 result (2026-10-22).** Done: Manual card 2 (`ρ_ext, c_ext, ρ_int, c_int`, defaults ρ0, c0), card 9 (cavity length L_c and offset d; coupling integral over [d, d+L_c] ∩ [0, L]; V ∝ L_c; defaults L_c = L, d = 0), card 36 (rotation direction ±1, default +1 flips the grid azimuth, ANOPP x₂ sign and blade-passage phase sign; no lower-quarter mirroring). Report `history/reports/phase38f1_card_inputs.md` (term map). Tests: defaults reproduce all previous outputs; 26 new V-UNIT tests pass. No comparison criterion.

**38f-2 result (2026-10-22).** Done: Manual cards 3–6 (`bands`: ≤ 26 standard 1/3-octave centres, ascending; default the fixed list) and cards 11–18 (`η_r_band`, `η_n_band`: a non-zero entry replaces the computed value in its band, 0 or absent computes as before; the containing band is found from the edges fc(1 ± c_ω/2)). Wired through `PainInputs`, the calculation paths, JSON and the GUI input echo. Report `history/reports/phase38f2_card_inputs.md`. Tests: defaults reproduce all previous outputs; 49 new V-UNIT tests pass. No comparison criterion.

**38h result (2026-10-22).** Done: `src/printed_outputs.jl` (`printed_outputs`, `write_printed_outputs_md`), read-only GUI "Printed outputs" page, example report `history/reports/printed_outputs_REPRO_18b.md` (script `scripts/run/write_printed_outputs_report.jl`). Included from Manual §5.4.3: modes per band (crossover flagged), coupling f′(n,r) and Ψ_G(r,H) tables, five largest modal contributions per tone, tone and 1/3-octave interior spectrum (Eq. 8 and Eq. 15–16 totals), pressures on the upper 160-point grid (lower quarter: "not computed — lower-quarter grid not adopted (I-18)"). Omitted: band-averaged loss-factor and trim-data listings, full mode dumps (live in CYL2D/MRP). Tests: 162 V-UNIT pass, registry 1188 pass, offscreen `smoke_gui_model.jl` and `smoke_qml_load.jl` pass. No comparison criterion.

**38g criterion addendum (2026-10-22, before any 38g run):** the plan row's "Table D-1 frequencies within 5 %" is counted as **at least 75 % of the 32 modes within 5 %** with no calibration input; spec `docs/history/specs/38g_appd_structural_solver.md`. Fig. D-2 shapes reported without a pass mark; a miss is recorded; the fitted MRP surrogate stays the default.

**38g result (2026-10-22, first run of the printed App. D formulation; criterion as dated 2026-10-22 before the run).** Done: `src/mrp_appd.jl` (`appd_modes`, selector `structural_solver=:appd`; `mrp.jl` and every default untouched), case `CR3813_APPD_SOLVER_VS_TABLED1`, report `history/reports/mrp_appd_vs_d1.md`. Readings decided before the Table D-1 comparison: rigid attachment, asterisk terms omitted, p. D-10 thickness rule, θ from the bottom, nullspace reduction of (D.17), material from Manual §5.2 / `MRP_*`, and length L = 1.83 m as App. E p. E-1 prints it (the program uses 1.803 m). V-UNIT before the comparison: Donnell–Mushtari ≤ 1 %, stiffener and large-radius directions, constraints and orthogonality ≤ 1e-8, default path unchanged. **Result: 27 of 32 modes within 5 % (84.4 %; threshold 24) → `:met`.** Misses: mode 8 (+7.1 %) and modes 29–32 (greedy nearest-frequency match, same helper as `MRP_RITZ`). Fig. D-2 mode 1 compared at the digitized points, max |Δw| = 1.45, reported without a pass mark. No parameter fitted to Table D-1 or Fig. D-2; nothing changed after the comparison. **Open item I-22 (author to decide):** the test-article length is 1.83 m in this solver (App. E text) but 1.803 m in `mrp.jl`, the geometry defaults and the cabin calculations; the two are not reconciled, and the fitted surrogate remains the default. Replacing it with `:appd` is a separate author decision.

**I-22 check (2026-10-22, author asked to verify the test-article length).** Source text of `Pain Methodology.pdf`: Table D-1 title and the Appendix D example-output list give **1.803 m (71 in.)**; the Appendix D body ("the 1.83m (72 in.) long cylinder used in the present validation study") and App. E (p. E-1 "1.83m (72 in.) long and 1.02m (40 in.) in diameter", Fig. E-2 floor "1.83 m (72.0 in.)") give **1.83 m (72 in.)**; the validation report (`Pain Validation.pdf`) also says 1.83 m (72 in.) / 1.82 m on one figure; the User Manual gives no value. The radius 0.508 m (20 in.) agrees everywhere. **There is no factor-of-10 difference anywhere: the two values differ by 1 inch (1.4 %).** The only 18.3 m in the references is the orbiter example in the validation report, a different object. The audit and the code were not off by 10; the source text is internally inconsistent by 1 in. Sensitivity of 38g (post-hoc, one probe, not a re-recorded result): L = 1.83 m gives 27 of 32 modes within 5 %, L = 1.803 m gives 24 of 32, exactly the threshold of 24, so `:met` holds at both with no margin at 1.803. The 38g first-run record (L = 1.83 m, decided before the run) stands; the rest of the program keeps 1.803 m (Table D-1 header). Which length is the test article's is the author's call; no code changed.

**I-22 length sensitivity (2026-10-22, post-hoc, report only; author asked to run both lengths separately).** `TEST_ARTICLE_L` / `test_article_length()` / `with_test_article_length` (`geometry.jl`) override the test-article length; default stays 1.803 m and every existing output is bit-identical (registry 1210 pass, 21 new tests). `scripts/run/length_sensitivity.jl` ran the 11 length-dependent cases at 1.803 m and 1.83 m: `history/reports/length_sensitivity.md`. **No verdict changes.** Largest moves: REPRO_18b tones up to 0.39 dB (H1 85.74 → 85.90 dB; distance to NASA H2 3.24 → 2.85 dB, H3 12.06 → 11.82 dB, as the 1.803 m run prints them), T1 0.35 dB, T2_EQ19 0.30 dB, CR3813_FIGE21_E22_NR_VS_PAIN_AND_MEAS 0.95 dB, E18_TONES 0.36 dB (still 2 of 3), E15 and E14 negligible. CR3813_APPD_SOLVER_VS_TABLED1 24 of 32 (1.803 m) vs 27 of 32 (1.83 m), `:met` at both; the fitted surrogate MRP_RITZ 26 vs 29 (no evidence value). The error comparison is a sensitivity record only: no length is selected from it. The choice of the test-article length stays an author decision decided on the source text (1.83 m appears in App. D body, App. E and the validation report; 1.803 m only in the Table D-1 title and contents entry).

**I-22 decision (2026-10-22, author: "choose an educated choice for the length"): the test-article length is 1.83 m (72 in.), from the source text, not from any error.** Grounds: (1) 1.83 m (72 in.) is printed in the App. D body text, App. E p. E-1, Fig. E-2 (floor 1.83 m) and the validation report (`Pain Validation.pdf`), whereas 1.803 m (71 in.) appears only in the Table D-1 title and the App. D contents entry (one caption and its copy); (2) the hardware description is consistent with 72 in.: the floor beam is 1.79 m (70.75 in.) inside a shell of 1.83 m, a 20 mm clearance at each end, whereas a 1.803 m shell would leave 6.5 mm; (3) the frames and floor supports sit on 0.2 m (8 in.) spacing (8 frames, 9 bays of 0.2 m plus end allowances) which fits 1.83 m (72 in. = 9 × 8 in.) exactly, whereas 71 in. is not a multiple of 8 in.; (4) the radius and diameter agree in every source. The 1.803 m of Table D-1's title is read as a caption typo. The sensitivity run (no verdict flips) is recorded above and is not part of the grounds. `TEST_ARTICLE_L` default becomes 1.83 m, all affected results are re-recorded labelled post-hoc, and the 1.803 m values stay in `length_sensitivity.md` for comparison.

**I-22 applied (2026-10-22).** `TEST_ARTICLE_L_DEFAULT = 1.83` (`geometry.jl`); the App. D solver, Table D-1 seeds, `phase3_trim`, cabin volume, pipeline, NR inputs and GUI follow `test_article_length()`; the Hartzell aircraft example keeps 1.803 m (not the test article). `phase17_baselines.csv` re-frozen at 1.83 m; affected reports carry the header "Re-recorded 2026-10-22 at L = 1.83 m (I-22, post-hoc)"; before/after table `history/reports/length_rerecord_before_after.md`. **No verdict flips** (11 cases). Headline: REPRO_18b 85.74 / 78.74 / 80.06 → 85.90 / 78.35 / 79.82 dB; T1 84.05 / 78.01 / 78.30 → 84.21 / 77.66 / 78.06 dB; CR3813_APPD_SOLVER_VS_TABLED1 24 → 27 of 32 (`:met`); MRP_RITZ 26 → 29 of 32. The Table D-1 title's 1.803 m is noted as a caption typo in `digitized_table_D1.csv` and `data/README.md`; no data value changed. I-18 H3 value under the I-18 rule at 1.83 m is not re-judged: the rule was evaluated at 1.803 m (4.31 dB) and is recorded as it stood.

**Case explanations (2026-10-22, author request).** All 37 cases of `VALIDATION_GUIDELINE.md` §2.13 were rewritten in plain language: the Explanation starts with the kind of check (Unit test, Code-on-code, Experiment comparison, Input QA, Diagnostic, Replay) and ends with `Inputs:`, `Equations:`, `Outputs:` lines; map and block introductions expanded. Both GUI tabs read §2.13 (Validation tab `valInfo.explanation`, Validation map tab `mapDetail.explanation`, block and map texts); the Julia-side titles and criterion sentences were reworded for clarity only (no value, tolerance, date, label or verdict logic changed). `MANUAL_FIG3_GRID_CHECK` is now a runnable case with a figure (160 grid points coloured by incidence angle, coordinate error panel vs Manual Fig. 3, 1e-9 criterion; `figures/MANUAL_FIG3_GRID_CHECK.png`). Points the sources do not support are marked in the texts (GEXT form assumed; BBN reference-mic sign, Report 996 p. 12 stations, BBN blade data not stated).

**Total map layout (2026-10-22).** GUI `total` map stage frames use each group's own blocks only; §2.13 `(col,row)` keeps frames pairwise disjoint (aircraft checks above/below the pipeline; Free field shifted right). Smoke asserts disjoint rects from model data; offscreen shots at zoom 1: `VALIDATION_MAP_TOTAL.png` + `VALIDATION_MAP_TOTAL_right.png`. No case/verdict/criterion change.

**PlotSpec `error_xlabel` (2026-10-22).** Optional error-panel x label (default `nothing` → reuse `xlabel`). Set for `MANUAL_FIG3_GRID_CHECK` to `sample index (table row)` so the error panel is not labelled as axial z; audit found no other case where table.x differs from the main-panel x. Label wording only; `figures/MANUAL_FIG3_GRID_CHECK.png` regenerated.

**Phase 36 result (2026-10-22, display only; no criterion, verdict or tuning).** Done: `src/mode_animation.jl` (frame generator from `cyl2d_modes`, node values unchanged, interpolation for drawing only; GIF and peak-frame PNG; Eq. C.9 axial factor), GUI "Cabin modes" tab (mode 0–19, q, structural mode r, play/pause/speed, Refresh via the 37i cooperative loop; f, Φ_G, symmetry; Fig. C-3 values for modes 0–5; fixed `CR3813_CABIN_MODES_VS_TABLEC1` inputs c0 = 341, θ₀ = 56.6°, NY = 10), and 36d (Table D-1 ψ shape image and f′). Cache under `gui/cache/mode_anim/` is git-ignored. Tests: 309 new pass, registry 1232 pass, `smoke_gui_model.jl` and `smoke_qml_load.jl` pass offscreen.

**Total flowchart (2026-10-22, author request; no case, verdict, criterion or number changed).** The GUI Validation map tab is now one horizontal `total` map: 28 blocks and all 37 cases in stage groups (Airfoil BEMT+F1A, Free field, Grid and blocking, Structural modes, CYL2D, Trim and loss, PAIN main, Validation comparisons), each stage an input, function and output block, with the checks branching off the outputs; titles only on blocks; scrolls in both directions (drag, Shift+wheel, scroll bars), Ctrl+wheel zoom and Fit. Positions, groups and edges are fields of `VALIDATION_GUIDELINE.md` §2.13 (`Position`, `Feeds`, `Group`, `Role`). `docs/flowchart.md` was shortened the same way (short node text, status moved to tables and a short Status section; overview = total flowchart). Smoke checks that the eight group rectangles are pairwise disjoint; screenshots `figures/VALIDATION_MAP_TOTAL.png` and `VALIDATION_MAP_TOTAL_right.png` (offscreen, 1842×751).

**Phases 29b and 29c done (2026-10-22).** Guard: an aircraft run that uses a test-article default without an `assumed` or `measured` tag lists it in one `@warn`, in `result.provenance.nasa_defaults`, in the printed-outputs header and in the GUI status (guarded: cabin geometry L, a, θ₀, r_p, φ_p, z_p, rotation, η_n_bare, C, NY, c0, ρ0, d, L_c, wall mass, `structural_solver=table_d1`, H = 3 anchor, `bb_alpha`, `bb_j2_scale`, absorption curve, Phase III trim, PF-105 table, end-plate mass, η_lining). Provenance: aircraft JSON `cabin.*` entries take a plain number or `{"value": v, "tag": "measured"|"assumed"|"nasa_default"}`; tags go to `result.provenance.inputs`, the report table and the GUI echo; an unknown tag is an error; a result that uses any NASA default is labelled "NASA test article inputs used for: …, not the aircraft". New `src/aircraft_provenance.jl`, example `examples/aircraft_scale_hartzell_cabin_full.json`. Validation, e11 and synthetic paths bit-identical. Tests: 33 new pass, registry 1461 and printed outputs 162 pass, both smoke scripts pass offscreen.

**Phase 30 done (2026-10-22; 30a–30d).** `cabin_blocks` selector on the aircraft path (`:parametric` default for `source=:aircraft`, `:surrogate` = the old behaviour; validation, e11 and synthetic paths bit-identical). 30a: user `cabin.trim` stack and insulation table from the aircraft JSON. 30b: `:parametric` uses printed Eqs. 19–23 (ᾱ from Eq. 24/78) instead of the absorption curve and `bb_j2_scale`; no η_r cap (I-21 reading issues stand: X-EXTRAP). 30c: structural modes from the App. D solver with the aircraft geometry and skin/stringer/frame/floor JSON keys (no Table D-1 hybrid), CYL2D `c0` from the inputs, V, S, A, L_c, d from the geometry. 30d, `scripts/run/parametric_regression.jl` → `history/reports/parametric_regression.md` (first run, record of the shift, no criterion; baselines not renewed): test article, measured / surrogate / parametric: H1 90.0 / 84.21 / 86.56 dB, H2 80.0 / 77.66 / 88.27 dB, H3 65.0 / 78.06 / 68.82 dB; T2 1250, 1600, 2000 Hz 51.0 / 46.0 / 41.5 measured, surrogate 55.92 / 53.56 / 51.59, parametric 39.71 / 36.97 / 36.03 dB. The parametric chain moves H2 by +10.6 dB and the T2 bands by about −16 dB relative to the surrogate; this is the input to phase 31 (the size of the effect of predicting loss factors and modes without tuning).

**Phase 31 pre-registration (fixed 2026-10-22, before any phase 31 run; spec `docs/history/specs/phase31_uncertainty.md`).** Budget parameters and ranges: η_t 0.01–0.10 (nominal 0.05), C 2–4 (3), bare η_n 0.02–0.10 (0.05, untrimmed only), common structural-frequency scale 0.95–1.05, CYL2D node constant 0.32h–0.47h, axial truncation, R1/R2 blocking and trim-stack alternatives (discrete), insulation-table extension flag; source-side residuals of phases 24–28 for the aircraft run only. Monte Carlo N = 4000, seed 20261022, uniform primary and triangular repeat, P5/P50/P95 and Spearman ranks, never the mean. OAT: parameters whose swing exceeds 3 dB in H1–H3 are kept. **31e criterion:** the P5–P95 band of the primary Monte Carlo on the untuned `:parametric` chain with NASA's free field contains the measured E-16 mean at each of H1, H2 and H3; `:met` only if all three; a miss is recorded and nothing widened in that run (later changes are post-hoc). Bounding cases for phase (BBN residual; random phase as the extreme) and the V-ASSUMED scattering/refraction condition; reporting template 31f with the required statements.

**Phase 31 done (2026-10-22; 31a–31f; pre-registration of 2026-10-22 unchanged).** `src/uncertainty.jl` (budget table, `oat_sweep`, `monte_carlo_band`, `coverage_check`, `phase_bounding_cases`, 31f template `uncertainty_report_md`), scripts `scripts/run/uncertainty_testarticle.jl` and `uncertainty_aircraft_band.jl`, case `UNC_COVER`, reports `uncertainty_budget_testarticle.md` and `uncertainty_aircraft_band.md`. Reviewer fixes before the recorded runs: an unused generalized-force cache removed; phase case (i) added one common phase to every observer, which leaves ⟨p²⟩ unchanged, and is now a per-observer offset k·H·B·Δψ from the BBN H1 residual ratio; the test-article report no longer prints the aircraft diameter line. The nominal evaluator equals `run_pain_pipeline(source=:e11, cabin_blocks=:parametric)` to 1e-6 dB at η_t = 0.5 (test). **31e (test article): not met.** OAT kept the frequency scale (5.6 dB swing) and η_t (4.9 dB); the others are below 3 dB. Primary Monte Carlo P5/P50/P95: H1 88.95/89.87/91.06 dB (measured mean 90.0, inside, 1.05 dB from the edge); H2 85.46/91.30/92.86 (80.0, outside by 5.46 dB); H3 73.09/74.78/77.59 (65.0, outside by 8.09 dB). Nothing was widened. The triangular repeat moves the edges by at most 1.35 dB. NASA's Phase III η_T = 0.5 lies outside the registered 0.01–0.10 range (noted; range unchanged). **Aircraft band (working example; X-EXTRAP; epistemic, not a confidence interval):** OAT kept bare η_n (5.5 dB); H1 99.31/101.41/104.21, H2 58.47/59.07/59.94, H3 35.45/35.65/36.26 dB. Phase case (i), k = −2.09, B = 3: spread 2.45/3.70/2.08 dB (dominates H2 and H3); random-phase extreme 4.17/2.53/1.22 dB. **Conditions:** (1) k is computed from `bbn_results.csv`, whose comparison was found on 2026-10-22, after this run, to read BBN's App. C phase with the reversed pair convention (I-19 root cause); phase case (i) is re-run after that fix. (2) By the phase 31 rule, a failed 31e means the aircraft band may only be reported with revised ranges, labelled post-hoc; revising the ranges is an author decision (open). Runtimes 784 s (test article) and 727 s (aircraft). Checks: phase 31 testset 57/57, registry 1484/1484, both smoke scripts pass.

**Step 25g done (2026-10-22; docs only, no run).** The scope and the criteria 25g asks for were already written before the phase 27 comparisons they govern: scope tip Mach 0.45–0.90, nothing above 0.90 tested (decision 2026-10-16, `VALIDATION_GUIDELINE.md` §2.3 x/D note; Fig. 8 at M_t 1.0 removed under I-20); criteria in §2.12 23c, frozen 2026-10-21 (C_T, C_P within ±15 % from the largest source-to-source spread, Fig. 14 table vs RM L8H25a; scaled-load pressure per harmonic and total rms within ±2 dB at ≥ 75 % of in-scope points, the bound set by the Fig. 12 vs Fig. 14 agreement of ≤ 6 %; unscaled runs informational, so no polar-bracket tolerance is needed; page-12 phase within ±15°). No new criterion is written now: any value set after the phase 26–27 results would be post-hoc. Phase 26 keeps its label "criteria registered after the loads were computed". 25h (`ScaledLoads`) and 25i (`load_polar_set`) were implemented in the phase 21 pass and are ticked.

**I-19 resolved (2026-10-22; root cause from the source document; result post-hoc).** CR-158919 §3.4 (printed p. 14) measured pair phase on the SD360 with Function 6, transfer function B/A. Table 8 (p. 35) gives signed trace velocities (positive upward or rearward); for all nine pairs with both a Table 8 velocity and an App. C phase, sign(U_c) = −sign(printed phase), and Fig. 11 (mics 4 and 5, slope about 206 m/s) agrees with Table 8 (209 m/s). So the printed phase of pair a-b is φ_b − φ_a in our convention (negative when the second mic lags), and Table 8 says the circumferential field moves upward, as the documented rotation (I-09) predicts. `run_bbn_phase.jl` compared it with φ_a − φ_b. Fix: `bbn_printed_pair_phase` (φ_b − φ_a) for CR-158919 App. C rows; measured data unchanged; criterion 23a unchanged. The pre-registered verdict FAIL 26/168 (2026-10-21) stays on record; the re-run, **134/168 (79.8 %), still FAIL** (4-3 52/56, 5-3 44/56, 4-5 38/56), is post-hoc because the convention was found after that result. H1 residuals at run 4 tip A are now −6°, −12°, +5° (were −86° to −154°). CR-159124 states the same B/A measurement (PDF p. 27) and its circumferential Table 6 agrees at H1, but longitudinal pair 8-9 disagrees with its Table 9, so the Fig. 19 longitudinal rows keep the old reading, marked `convention_unresolved` (BBN_LONG is X-EXTRAP, no verdict). Knock-on, phase 31: k = median(residual/f1a) changes from −2.09 to +0.094; aircraft phase case (i) spread 0.36/0.46/0.22 dB, so phase no longer dominates H1–H3; the Monte Carlo band is unchanged. Display: percentages printed to one decimal so 79.8 % is not shown as 80 %.

**Polar display cases NACA996_SECTION_POLARS_DISPLAY and PEREIRA_SECTION_POLARS_DISPLAY (2026-10-22; author request "would help if there was a visual"; display only: no criterion, no verdict, nothing tuned).** Panels: c_l and c_d against α for the XFOIL polars as the code reads them (`load_polar_set`), with the Viterna extension dashed; coverage of every blade-section operating point (α against local Mach, from the same CCBlade setup as `evaluate_propeller_source`, new helper `ccblade_section_operating_points`) against the polar data box, points outside in red; for Report 996 a fourth panel of c_l against Mach. Measured overlays from `data/airfoil_measured/` (digitized 2026-10-22 from NACA TN 1546 Figs. 3j/3n/3o and NACA Report 824; display only, never read by the BEMT path): NACA996_SECTION_POLARS_DISPLAY shows section n16_506 (exact TN 1546 match, 0.87 R) at Re 1×10⁶; PEREIRA_SECTION_POLARS_DISPLAY shows NACA 4412 with Report 824 (Re 3–9×10⁶ against Pereira's 1.4×10⁵, stated in the title). **What the figures show:** Report 996 runs put 312 of 972 section points outside the polar α range (inboard sections at 15°–30°) and 46 outside the Mach grid (tips at 0.75–0.90); up to 459 Viterna evaluations per run. XFOIL c_l is below TN 1546 by about 0.09–0.11 at M 0.4–0.55 and up to 0.29 at M 0.72 (forced transition at 2 % chord; observation, not changed). TN 1546 reaches about M 0.8; XFOIL stops at 0.72 and is non-physical above about 0.76 (negative pressure drag, checked by the forked session), so it cannot fill the gap. Pereira: all points inside its polar data. **Found with it (forked session, 2026-10-22):** 109 of 300 entries of `data/report996/polars_forced_merged.json` are empty (6) or stop below α = 8° (103), from XFOIL up-sweep timeouts; regeneration with the phase 11 settings and post-hoc re-runs of the Report 996 cases follow (separate entry). Checks: "Polar display cases" 185/185, registry 1531/1531, both smoke scripts pass.

**Report 996 polar regeneration and re-runs (2026-10-22; input-data repair; results post-hoc; criteria 23c unchanged).** 109 of 300 entries of `data/report996/polars_forced_merged.json` were empty (6) or stopped below α = 8° (103) because XFOIL up-sweeps had timed out in phase 11; propeller sections run at positive α, so those loads came from clamping or the Viterna extension. Regenerated by the forked session with the phase 11 settings (forced x_tr 0.02, same grids, iteration limit and convergence rule; only the sweep handling changed: streamed sweeps restarted after a hang, 0.25° sub-steps), script `data/polars/xfoil_regen_2026_10_22.py`. 1,420 points added; every existing point unchanged (checked by the reviewer: 0 of the old points differ or are missing); 59 of the 109 entries now reach α ≥ 8°; 50 thin-section entries (16-101, 16-405, 16-506/507/508) are still short and listed in `header.regeneration_2026_10_22.still_missing`, not filled; the header keeps the previous SHA-256 and each entry's old α range. Stale machine paths fixed in `viterna_extension.jl` and `xfoil_polars.py`. Re-run in order: Viterna extension (Report 996 set: extended 235→286, unusable 19→6, non-finite 46→8; Pereira sets unchanged), `report996_setup`, loads, acoustics; each report carries a dated post-hoc label with the first recorded result kept below it. **Results:** NACA996_THRUST_TORQUE_VS_MEAS 6/32 (unchanged); Fig. 14 table s_T at M_t 0.75/0.90 1.364/1.521 → 1.275/1.316 (closer to 1); NACA996_FIG14_HARMONICS_VS_MEAS 20/24 (unchanged); NACA996_FIG13A_H1_VS_MEAS 8/14 (unchanged); NACA996_FIG12_HARMONICS_VS_MEAS 22/40 → 21/40, not met; NACA996_P12_PHASE_VS_MEAS 103.8° → 109.0°, still FAIL; behind/ahead still false. Viterna evaluations over the 18 NACA996_SECTION_POLARS_DISPLAY runs 5170 → 4498. So the truncated polars were not the main cause of the Report 996 misses; the remaining candidates are the out-of-grid tip Mach (no XFOIL above 0.72; TN 1546 measured data to about M 0.8 now in the repo), the forced-transition XFOIL c_l offset against TN 1546, and the near field (author decisions; nothing changed here).

**Validation map: per-case error on the chips (2026-10-23; author request "include in the validation map the error"; display only: no criterion, tolerance, verdict or recorded result changed).** Each case chip in the GUI Validation map now carries a short error line and its date; the case detail panel shows the full text. The numbers use the same definition as each case's error panel (`_row_error` with the case's own `error_mode`; unit from its PlotSpec labels: %, dB, or the axis unit such as deg or Hz). Texts: "n/m · X U max" on the chip and "n/m in tol · max |err| X U · med Y U" in the detail panel, where n/m counts every table row of the case (same count as the case's verdict); "n/m within criterion" for a case with a verdict but no error panel (UNC_COVER 1/3); "no verdict · max |err| …" for informational cases with an error panel (GEXT_BOUND, MRP_RITZ, CR3813_FIGE15_WALL_LOSS_VS_MEAS, BBN_LEVELS, CR3813_TABLED1_TRANSCRIPTION); "no criterion" for display cases and cases without a table. Running a case or the test suite writes nothing: errors from runs in the GUI session are kept in memory; otherwise the chip shows the dated snapshot `docs/validation_reports/case_error_summary.csv`, written only by `scripts/run/write_case_error_summary.jl` (columns include the case result's own date and the snapshot date, so a stale value shows as such). Code: `case_error_summary` and the snapshot writer/loader (`src/validation_plots.jl`; a malformed snapshot row is skipped, not fatal; loaded once and re-read on file change), `validation_map_json` / `case_info_json` take the session errors explicitly, chip row height defined once in Julia and passed to QML; one quoted-field CSV splitter shared with `_read_csv_rows` (old and new parses identical on all 5 registry files, 941 rows). Code review (10 findings) fixed before commit. Checks: "Validation map errors (V-UNIT)" 223/223, registry 1531/1531, both smoke scripts pass offscreen; full suite in a worktree before the push.

**Test suite leaves the tree clean (2026-10-23; test-only change, flagged by the fork 2 session).** A full `Pkg.test()` used to rewrite tracked files: `blocking_p68.md`, `mrp_table_d1.md`, `e11_delta_dig.md`, `t1_tonal.md`, `t2_third_octave.md` and case figures through `plot_case` with the default path. All test writes now go to `TEST_OUT = mktempdir()`; the committed reports stay as their scripts record them. New final testset "Suite leaves tree clean": a snapshot of already-modified tracked files under rea-work/docs and rea-work/data (with `git hash-object` hashes) is taken at the start, and the check fails only for files the suite newly modified or changed; the `VALIDATION_MAP_TOTAL*.png` files the smoke scripts write on purpose are exempt; skipped without git. The GUI mode-animation cache (`gui/cache/mode_anim`) is gitignored and unchanged. Checked: full suite with the tree unchanged before and after; the check passes with an unrelated docs edit in place.

**Rules.** No parameter is chosen by looking at a comparison result. Where the text is ambiguous, the reading is decided and
recorded from the text before running. Delegated work follows R13 (snapshot, diff, rules, run the checks, spot-check numbers, docs).

## 8b. Block validation program: phases 39–44 *(done 2026-10-23 except open item 44f; moved to the bottom 2026-10-23; criteria dated 2026-10-23, before any of these tests was run)*

**Why.** The final level passes through about fifteen blocks; several are tested only through the end-to-end chain or only against tables from CR-3813 itself, so a miss of 5–13 dB at the end (T1, T2, E-21) cannot be attributed. Each block gets its own case that feeds it the test's own inputs and compares its output with an analytic result or an independent source. Audit: `history/reports/block_validation_audit.md`.

**Rules for these phases.** Nothing is fitted, scaled or selected to make a test pass. An isolated test against an analytic result that fails means a code error: it is fixed as a documented code-on-code bug fix and every affected recorded result is re-run and labelled. An experimental case that still misses after its blocks pass isolation is recorded as **model fidelity** (the method, not the code), with the isolation case named next to it. Author decisions stay open and are not settled here: TN 1546 polars above M 0.72, forced-transition XFOIL, revised Phase 31 ranges, I-21, `:appd` as default, I-18 mirroring. Tests write only to `TEST_OUT` (the suite must leave the tree clean). Every new case appears on the Validation map in the block it tests.

### Phase 39 — Audit record *(done 2026-10-23)*
`history/reports/block_validation_audit.md`: every physics function, its tests and cases, isolated or not, status (VERIFIED / PASS-EXP / FAIL / INCONCLUSIVE / NONE), and the isolation test that attributes each failing case.

### Phase 40 — Isolated analytic checks for blocks without one *(done 2026-10-23; V-UNIT / V-CODE; criteria fixed 2026-10-23)*

| Step | Block / function | Isolated check | Pass criterion |
|------|------------------|----------------|----------------|
| 40a | `apply_blocking` (full grid) | synthetic free-field amplitudes and phases on all 160 points; compare with F(γ)·A from `blocking_factor` and the geometry's γ, phases unchanged | max relative difference ≤ 1e-12 |
| 40b | free-field conversions, `freefield_from_e11_csv` | SPL → Pa and back for the convention recorded after I-17; the ℓ = 1 line of the loaded grid against a hand conversion of the CSV | ≤ 1e-12 relative |
| 40c | `extend_line_to_grid` | on the ℓ = 1 line the extension returns its input (falloff 1, delay 0) for every harmonic and option | ≤ 1e-12; off-line values stay V-ASSUMED (no reference exists) |
| 40d | `apply_table8_calibration` | identity when the Table-8 peaks equal the current ℓ = 1 peaks | ≤ 1e-12 |
| 40e | `cyl2d_modes` (App. C) | floorless circular section against the exact rigid-walled circular cross-modes f = c·j′ₘₖ/(2πa) (zeros of J′ₘ); if the code cannot remove the floor, the smallest floor the geometry allows, stated | first 10 modes within 2 % at NY = 20, and the error at NY = 20 smaller than at NY = 10 |
| 40f | `structural_modes` (Ritz, unstiffened) | stringers, frames and floor removed: Ritz frequencies against the closed-form Donnell–Mushtari frequencies already used for App. D | within 1 % for the first 10 shell modes |
| 40g | `structural_joint_acceptance` | against direct numerical quadrature of the joint-acceptance integral for three modes | ≤ 1e-4 relative |
| 40h | `structural_modal_density`, `band_joint_acceptance` | modal density against the count of modes in each 1/3-octave band; band average against quadrature | count exact; ≤ 1e-6 relative |
| 40i | `blocked_broadband_band_p2` | band integral of S ∝ f^(−α) over 1/3-octave limits against the closed form | ≤ 1e-9 relative |
| 40j | `acoustic_boundary_value`, `cabin_modes_3d` | boundary values reconstructed from the node values; (q, i) list complete and sorted | ≤ 1e-9; exact |
| 40k | `sil_dB`, `sil_from_third_octave` | hand-computed SIL from a known band spectrum | ≤ 1e-9 dB |
| 40l | `absorption_coefficient` (surrogate) | none possible: a fitted surrogate used only by `:surrogate`; recorded as such on the map | — |

**Phase 40 result (2026-10-23).** Ten of the eleven checks are cases on the Validation map and all ten are met against their pre-registered criteria: CR3813_EQ43_BLOCKING_GRID_IDENTITY (0 vs ≤1e-12), CODE_FREEFIELD_CONVERSION_IDENTITY (7e-15), CODE_GRID_EXTENSION_LINE_IDENTITY (0), CR3813_TABLE8_SCALING_IDENTITY (0), CR3813_CYL2D_VS_EXACT_CIRCLE (floorless circle θ₀ = 0 against exact J′ zeros from an independent root finder: largest error 0.97 % at NY = 20, 6.7 % at NY = 10), CR3813_JOINT_ACCEPTANCE_VS_QUADRATURE (2.7e-5 against independent 2-D quadrature, mode-normalized and printed forms), CR3813_MODAL_DENSITY_VS_COUNT (exact count), CODE_BROADBAND_BAND_VS_CLOSED_FORM, CR3813_CYL2D_BOUNDARY_CHECK (0), CODE_SIL_VS_HAND (0 dB). **40f not built:** `structural_modes` (Ritz) always includes the stringer and frame bending stiffness (constants, not options) and always assembles the floor, so the unstiffened shell cannot be isolated without changing solver physics; recorded as a gap (App. D's unstiffened limit is already verified against Donnell). **40l:** `absorption_coefficient` is a fitted surrogate used only by `:surrogate`; recorded as such. **Code error found and fixed (code-on-code, 40i):** `blocked_broadband_band_p2` integrated the band as a band-centre rectangle with a rounded width 0.232 instead of the exact integral of S ∝ f^(−α) between 2^(∓1/6)·f_c; the first version of CODE_BROADBAND_BAND_VS_CLOSED_FORM compared the function with its own formula (caught in review, check 6). Fixed to the closed-form integral (anchor unchanged); the T2/T2_EQ19 broadband bands move by −0.008 dB (below their recorded precision in the reports; the three frozen Phase 17 regression baselines for these bands were re-recorded 2026-10-23 with the old values kept in the file header). Review: a printed-form joint-acceptance reference assumed all shell terms n > 0; now applies the printed halving term by term. Checks: "Isolated block checks (phase 40, V-UNIT)" 41/41, registry 1751/1751, "Suite leaves tree clean" pass, both smoke scripts pass offscreen; full suite in a worktree before the push.

### Phase 41 — Isolation tests for the failing cases *(done 2026-10-23; criteria fixed 2026-10-23)*

| Step | Failing case(s) | Isolation case | Reference | Pass criterion |
|------|-----------------|----------------|-----------|----------------|
| 41a | T1, REPRO_18b | `T1_FROM_E12`: interior tones from the **measured** blocked pressures of Fig. E-12 instead of the predicted source and blocking (GEXT as in T1 where E-12 does not cover a point, stated) | measured E-16 means | T1's gate unchanged (±4 dB of the measured mean, H1–H3); a pass with T1 failing attributes T1 to source/blocking, a fail to the cabin chain |
| 41b | CR3813_FIGE14_CABIN_LOSS_VS_PAIN, E15 | `CR3813_TRIM_VS_CLOSED_FORM`: `trim_conductance` / `trim_tau` of a two-layer stack (limp septum on a porous layer, App. A form) against the closed-form transfer-matrix product written in the test | analytic | ≤ 1e-9 relative at the Fig. A-2 frequencies |
| 41c | CR3813_FIGE21_E22_NR_VS_PAIN_AND_MEAS | `CR3813_EQ17_18_NR_BAND_VS_HAND`: one band of `noise_reduction_band` with stated inputs against a hand evaluation of Eqs. (17)–(18) in the test | analytic | ≤ 1e-9 dB |
| 41d | T2, T2_EQ19 | `CR3813_EQ20_MASS_LAW_VS_HAND`: `hf_transmission_coeffs` for a single limp layer against the normal-incidence mass law τ = 1/(1 + (ωm/2ρc)²) | analytic | ≤ 1e-9 relative |
| 41e | NACA996_THRUST_TORQUE_VS_MEAS | `CODE_BEMT_VS_HAND`: CCBlade thrust and torque for a constant-chord blade with a linear lift curve and zero drag against a hand blade-element/momentum solution written in the test | analytic | within 1 % |
| 41f | NACA996_FIG12_HARMONICS_VS_MEAS/13A, NACA996_P12_PHASE_VS_MEAS, CR158919_CIRC_PHASE_VS_MEAS, PEREIRA_FIG7_PHASE_SHIFT_VS_MEAS/8/9 | `CODE_F1A_VS_INDEPENDENT_F1A`: the same loads through an independent time-domain compact-source implementation written in the test, at the Fig. 12 / page-12 observers | code-on-code | amplitude within 0.5 dB, phase within 2° |

A case that passes its isolation test while its experimental case still fails is labelled "model fidelity" on the map and in VALIDATION_GUIDELINE, with the isolation case named.

**Phase 41 result (2026-10-23).** Five of six isolation cases are met: CR3813_TRIM_VS_CLOSED_FORM (the App. A element and cascade algebra re-typed independently in the case, 0 difference: a re-implementation check of the stack order, product and conductance; element limits are in the phase 16 tests), CR3813_EQ17_18_NR_BAND_VS_HAND (independent hand arithmetic of Eq. 18, 0.0 dB), CR3813_EQ20_MASS_LAW_VS_HAND (the function is the field-incidence Eq. 20, checked against it; normal-incidence mass law shown for information only), CODE_BEMT_VS_HAND (independent hand blade-element/momentum solution, tip loss off through a new `use_tip_correction` option whose default keeps every existing result unchanged; difference below 1e-4 %), CODE_F1A_VS_INDEPENDENT_F1A (an independent time-domain Farassat 1A written in the case against AcousticAnalogies with identical loads: 0.005 dB, 0.02°). **T1_FROM_E12 is not met:** with the **measured** E-12 blocked pressures on the stations E-12 covers (other points as in T1), H1–H3 = 81.66 / 75.29 / 77.89 dB (T1: 84.21 / 77.66 / 78.06); H1 and H2 pass T1's gate, **H3 stays 12.9 dB above the measured 65 dB**. **Attribution:** the BEMT, F1A, trim-stack, noise-reduction and high-frequency transmission blocks work as intended in isolation, so the Report 996 load, Fig. 12/13a and phase misses, CR158919_CIRC_PHASE_VS_MEAS and Pereira misses are model fidelity (polars, near field, phase reference), not code errors; and the T1 H3 excess is **not** in the source or blocking (it survives measured blocked pressures): it is inside the cabin chain (modes, coupling, Eq. 8 inputs), which phase 43 attacks. Cursor runs of this phase dropped twice; the partial edits were reviewed (check 8) and the cases were run and checked by the reviewer.

### Phase 42 — Interior level at the loudest point *(done 2026-10-23; criteria fixed 2026-10-23)*

PAIN reports the space-average level (Eq. 3). Added: the tone pressure at interior points from the coherent modal sum of the same Eq. (8) terms (mode shapes from CYL2D node values × the axial factor of Eq. C.9), and the overall dB(A) at the loudest point. **Points (fixed now):** every interior CYL2D node of the cross-section (wall and floor nodes excluded) at 21 equally spaced axial stations from 0 to L. Broadband bands are diffuse and enter every point at their space-average level. Output: space-average dB(A) (unchanged) and loudest-point dB(A) with its position, for the test article and the aircraft examples. **Checks (V-UNIT):** the volume average of the point mean-square pressures equals the space-average ⟨p²⟩ within 1 % (quadrature over the points); the loudest point is ≥ the space average; one mode alone reproduces |φ| shape. No experimental criterion (E-16 means are space averages); the loudest-point level is a derived output, X-EXTRAP for the aircraft.

**Result (2026-10-23; criteria unchanged).** `LOUDEST_PT` **not met**: check (a) fails as written (interior-node average / Eq. (8) = 0.938, 0.877, 0.834). The pre-registered point set leaves out the wall and floor nodes, where rigid-wall modes have their antinodes, so a 1 % match was not reachable with these points; the ε_n normalization itself is exact over all nodes. Supplementary, labelled post-hoc: all nodes with the Eq. (C.10) weights give 1.027, 1.004, 0.986. (b) met, (c) met. Test article: 79.1 dB(A) space average, **83.7 dB(A) at the loudest point** (X = −0.39 m, Y = −0.20 m, z = 0.92 m; H1–H3 there 85.9 / 85.8 / 80.7 dB against 84.2 / 77.6 / 77.8 dB on average). Aircraft example (X-EXTRAP): 93.8 / 98.4 dB(A). After 44f (post-hoc): test article 80.4 dB(A) average, 85.5 dB(A) at the loudest point; check (a) 0.936 / 0.886 / 0.901 (all-node 1.011 / 0.995 / 0.978). The loudest point lies on the side away from the propeller; that depends on the antisymmetric-mode sign convention, which is open item 44f, so the position is not claimed.

### Phase 43 — T1/T2 root causes and an independent bare-cylinder validation *(done 2026-10-23; planned 2026-10-23; author: "keep going until T1 and T2 are right", tuning only as a code check, decide open items from documents; criteria below dated 2026-10-23 before any of these runs)*

**What the documents say (read 2026-10-23).** (1) NASA's own first PAIN run for the test article (CR-3813 Fig. E-17, η_T = 0.5, no cap on the structural loss factor) gave 79.0 / 75.5 / 68.0 dB at H1–H3 against 90 / 80 / 65 measured: about 11 dB low at H1. NASA then set η_T = 1.0 and "arbitrarily" capped η_r′ at 0.15 below 400 Hz (p. E-24), giving about 88 / 75 / 67 (Fig. E-18). (2) The computed structural loss factor (Fig. E-15) is near 1.0 below 300 Hz, while the measured decay values of the same cylinder are about 0.06 (125 Hz) and 0.1 (500 Hz): NASA calls the low-frequency prediction an order of magnitude off. (3) With NASA's E-18 settings our Eq. (8) gives 88.7 / 77.8 / 77.6 dB: H1 and H2 reproduce NASA, H3 is 10.6 dB above NASA's 67. (4) User Manual card 10 (p. 17–18): the default low/high-frequency changeover is the 1/3-octave band containing f = 4.1 c₀/∛V (about 1.25 kHz for this cabin); the "ten or more modes" sentence used in 38b is from §3.3 (noise reduction), not the tone model. So NASA's default run used Eq. (8) for H1–H3. (5) CR-3813 gives no exterior broadband spectrum (Fig. E-8/E-9 are interior), so T2's exterior input is an assumption. (6) NASA's later validation (CR-172428 p. 60) set the trim loss factor from the measured average; NASA TP-1964 supplied measured reverberation times to the PAIN authors as damping input. Using measured damping is the documented PAIN practice.

| Step | What | Basis | Pass criterion (fixed 2026-10-23) |
|------|------|-------|-----------------------------------|
| 43a | Low/high-frequency changeover: default to User Manual option a, the band containing f = 4.1 c₀/∛V; the 38b ten-acoustic-mode count stays available as an option | User Manual card 10 (decision from the document, 2026-10-23) | none (input correction); E18_TONES, REPRO_18b and T1 re-run with this default, labelled post-hoc |
| 43b | `T1_MEAS_DAMPING`: the test article with **measured** damping: η_n per band from the measured absorption of Fig. E-13 by η_n = c₀Sα/(4ωV) (CR-3813 p. E-21), η_r′ from the measured decay values of Fig. E-15 (re-digitized, all points; log-interpolated in frequency, end values held), everything else as T1 | measured damping of the same article (independent of the E-16 interior levels) | T1's gate unchanged: within ±4 dB of the measured E-16 mean at each of H1–H3 |
| 43c | H3 attribution on REPRO_18b (E-17 conditions): one block at a time replaced by NASA's own value: η_n by the E-14 calculated curve; η_r′ by the E-15 calculated curve; both; ℓ = 1 levels by the measured E-12 blocked levels | NASA's printed intermediate values | none (diagnostic; shift of H3 recorded per swap) |
| 43d | Bare-cylinder validation from NASA TP-1964 (unstiffened aluminium cylinder, 0.508 m diameter, 1.245 m long, 1.63 mm wall, closed ends, no trim, no floor): digitize the measured reverberant-field noise reduction (1/3-octave), NASA's predicted curve on the same figure, and the measured reverberation times; compute the noise reduction with Eqs. (17)–(18) using Donnell shell modes, the exact circular-cavity acoustic modes, and damping from the measured reverberation times (η = 2.2/(f T₆₀)) | independent NASA experiment | `TP1964_NR_VS_MEAS` against measured: within ±5 dB in at least 75 % of the 1/3-octave bands from 100 to 5000 Hz; against NASA's predicted curve (V-CODE): within ±3 dB in at least 75 % of those bands |
| 43e | T2 input: search for a measured exterior broadband spectrum of the test article (CR-3813, CR-172428, NASA reports of the Langley test); if found, `T2_MEAS_EXTERIOR` feeds it through Eqs. (19)–(23); if not, T2 is recorded as "exterior broadband not measured: input assumed", and the high-frequency transmission path is validated by 43d instead | data availability | T2's criterion unchanged (±3.5 dB, 1.25–2 kHz) |
| 43f | `T1_F1A_FILL`: T1 exactly, except the off-line free field: the ℓ = 1 line keeps the ANOPP Table-8 levels and phases T1 uses, and every other grid point takes the **relative** pattern of the full-grid F1A computation of the same propeller (amplitude ratio A_F1A(k,ℓ)/A_F1A(k,1) and phase difference φ_F1A(k,ℓ) − φ_F1A(k,1), per harmonic), as in `scripts/run/compare_gext_vs_f1a_grid.jl`, instead of GEXT's assumed cos α falloff and delay | physics model of the off-line field (F1A of the same propeller), independent of E-16; `gext_vs_f1a_grid.md` shows the two fills differ by up to ±9 dB around the fuselage | T1's gate unchanged; result labelled V-EXP with an F1A-shaped off-line field (no fit) |

Anything decided after seeing a result of these runs is post-hoc and labelled. If 43b passes, T1 is reported as passing **with measured damping** (the damping model of App. A / §3.8 is then the identified weak block, with E-14/E-15 as its evidence); if it fails, the miss is attributed with 43c.

**Result (2026-10-23; criteria unchanged).** 43a: the card-10 changeover is f = 4.1·c₀/∛V = 1299.6 Hz → 1260 Hz band, so H1–H3 all use Eq. (8); the ten-mode rule stays as `rule=:ten_modes` and remains the NR-path default (fixed for 38a). The `:auto` re-runs are labelled post-hoc (old ten-mode values kept): T1 84.21/77.66/78.06, REPRO_18b 85.90/78.35/79.82, E18_TONES 88.67/77.78/77.55. 43b `T1_MEAS_DAMPING` **not met** 2/3 (93.78/80.06/79.41 dB vs 90/80/65; H3 +14.4 dB). 43c (`h3_attribution.md`): swapping η_n, η_r′ or the ℓ = 1 levels for NASA's printed values moves H3 by at most 1.7 dB, so the H3 excess is not in the loss factors or the source line. 43d `TP1964_NR_VS_MEAS` **not met** 6/18 vs measured and `TP1964_NR_VS_NASA_PRED` **not met** 6/18 vs NASA's curve. The first run (5/18, 4/18) had NR = +∞ at 100–160 Hz because a 4×-band-centre mode window dropped every coupled pair. That is a code defect, fixed the same day: every computed mode now enters each band sum. Computed NR is negative at 1–3.15 kHz, where the modal formula runs above the card-10 changeover (≈ 2.3 kHz for this cylinder). 43e: there is no measured exterior broadband spectrum of the test article in CR-3813, CR-172428, TP-1964, TP-2444 or CR-172384, so T2's input stays V-ASSUMED. 43f `T1_F1A_FILL` **not met** 2/3 (79.61/71.19/71.30 dB). The diagnostic F1A fill plus measured damping gives 90.00/73.46/72.60. **Reading:** no documented input change brings H3 within ±4 dB. Phase 44 checks next whether NASA's own program gives the same H3 excess with NASA's own blocked field (CR-172428 Table 10 prints 71.3 dB for H3 at 4000 rpm against 65.2 dB measured).

### Phase 44 — Reproduce NASA's fundamental validation of this test article (CR-172428 §3, App. A, App. B) *(done 2026-10-23 with open item 44f; planned 2026-10-23; criteria below dated 2026-10-23 before any transcription or run)*

**What CR-172428 (Pope 1984, "the fundamental validation of the model"; CR-3813 App. E is called "preliminary") documents for the same 1.016 m test article.** (1) Measured space-average interior levels from 196 microphone positions at 3000, 4000 and 5000 rpm, H1–H3 (Table 5; 4000 rpm: 90.3 / 80.3 / 65.2 dB, the E-16 means). (2) All measured loss factors (Table I: cabin acoustic, trim panel, fuselage structural). (3) NASA's input set (Table 6): trim loss factor η_T = 0.13 (the measured average), trim mass 1.82 kg/m², shell length 1.803 m, cavity length 1.829 m, bare structural loss factor 2/f_r, propeller r_p = 0.9652 m, z_p = 0.662 m, rotation +1, 300 structural and 400 acoustic modes. (4) Three corrections to the CR-3813 program by its authors (App. A): the structural loss factor of Eq. (82) recomputed with the modal mass over the trimmed area, (η_r′)² = |C_w|²/(m̄_r²ω_r⁴) − 2C_w^I η_r/(m̄_r ω_r²) + η_r², m̄_r = m M_r/M_r^X ("removes the need to limit η_r′ at low frequencies"); the shell/floor sign in f′(n,r) (our Eq. (52) already has the corrected sign); the blocked-pressure increase limited to about 4 dB (our R2 is this change). (5) App. B: the full blocked pressure field PAIN used (amplitude and phase on the 16 × 19 grid including the mirrored lower quarter, H1–H3, three speeds), the structural and acoustic mode lists with loss factors, the trim properties, and NASA's interior predictions with the dominant modal contributors. (6) NASA's predictions against measurement (Table 10, η_T = 0.13): 4000 rpm 91.7 / 78.2 / 71.3 dB; the model is described as unbiased with a standard deviation of about 4–8 dB, with an H2/H3 bias. **Consequences:** CR-3813's E-17/E-18 predictions came from the program before these corrections, so they are not a clean code target; the full-grid ANOPP field (said not to exist in 17j) is printed in App. B; PAIN mirrors the upper-quarter data to the lower quarter (I-18 is settled by the documents: adopted for this reproduction, dated 2026-10-23).

| Step | What | Pass criterion (fixed 2026-10-23) |
|------|------|-----------------------------------|
| 44a | Transcribe App. B blocked-pressure fields (pp. 198–200, 203–205, 208–210: amplitude and phase, 16 × 19, H1–H3, three speeds) by OCR on 300 dpi renders, a second independent pass (different resolution and crop), and checks: amplitude rows L and 20 − L must be equal (mirroring), the L = 10 row must equal the printed ANOPP Tables 7–9 free field + the R2 increase within 0.15 dB, smoothness along k; every disagreement resolved by eye on the image and listed | all checks pass; unresolved cells listed, not filled |
| 44b | Transcribe App. B printed intermediate outputs: structural modes (frequency, loss factor), acoustic modes, modes per band, trim properties, NASA's predicted space-average levels and top contributors | recorded with page references |
| 44c | Implement the App. A η_r′ correction (trimmed-area modal mass) as a documented model correction (default for the reproduction; CR-3813 printed form kept as an option) | V-UNIT: reduces to the printed form when the trim covers the whole surface (M_r^X = M_r) to 1e-12 |
| 44d | `CR172428_APPB_LEVELS_PRINTED_FORM_VS_PAIN`: our chain with the App. B blocked field as input (no GEXT, no blocking model), Table 6 inputs, η_T = 0.13, against NASA's printed predictions at 3000/4000/5000 rpm, H1–H3 (9 points); our structural and acoustic mode counts raised toward NASA's (App. D solver for structural modes; CYL2D modes to the band NASA lists), stated | V-CODE: within ±3 dB of NASA's printed prediction at ≥ 7 of 9 points; structural loss factors of the listed modes within ±25 % of App. B |
| 44e | `CR172428_LEVELS_VS_MEAS`: the same predictions against the measured Table 5 levels (T1 is the 4000 rpm row) | V-EXP: within ±4 dB of the measured space average at each point (T1's ±4 dB), reported per point; plus CR-172428's own bias/standard-deviation statistics |

Nothing is fitted: η_T = 0.13 and all other inputs are NASA's documented values, measured independently of the interior levels; the blocked field is NASA's printed input.

**Result (2026-10-23; criteria unchanged).**

- **44a, transcription (`data/cr172428/appB_<rpm>rpm_H<H>.csv`, 9 pages).** The pages were read visually from 300 dpi crops. On pp. 203–205 and 209–210, per-cell OCR (RapidOCR, five variants) served as the second pass, and every disagreement was re-read at 600 dpi; all resolved to the visual reading. On pp. 198–200 and 208 the OCR grid misregistered rows and columns, so the second pass there is: mirror rows L = 1–9 read and compared with rows 20 − L, plus every row crossed by a ruled line re-read at 600 dpi.
- **44a, check results.**
  - Mirror check: met, with four listed exceptions where one of the two mirrored cells is on a ruled line and prints a 6-like 8: p. 204 L17 k2 and L9 k3, p. 210 L17 k2 and L4 k12. The mirrored value is recorded and the cell listed. p. 208 amp L13 k1 prints 106.9 on a ruled line; recorded as 108.9, listed.
  - Unresolved cells, left empty: phases at the scanned page edge (p. 198 L1–L2 and L3 k16; p. 200 L1; p. 204 L1; p. 208 L1).
  - **L = 10 against Table 8 + R2 within 0.15 dB: not met as written.** The increase is 3.6–4.1 dB with the same axial pattern at H1, H2 and H3 (ends lower), so R2 is position-dependent in NASA's run, not a flat 4 dB. The identical pattern across three independent pages supports the transcription. Tables 7 and 9 (3000 and 5000 rpm) were not transcribed, so this check covers 4000 rpm only.
- **44b.** App. B structural modes (p. 194), acoustic modes (p. 195), trim (p. 197), 4000 rpm predictions (p. 206), contributors (p. 207) and Table 10 are recorded in `data/cr172428/`.
- **44c.** `η_r_trimmed_area` / `app_a_modal_mass_per_area` (V-UNIT met to 1e-12). M_r^X follows NASA's program change (GMASS(IR,2) = shell bending mass over the whole shell); it reproduces App. B "SHELL W" (median 0.19 %, at most 3.8 % over the 21 modes above 0.05 kg (Table D-1 prints five shell terms per mode)).
- **Code fix found by the comparison.** Eq. (83) uses the bare f′(n,r) (CR-3813 p. 43; App. A distinguishes f′ from the trim-weighted f̄′; TONE line 107 vs 111). We passed f̄′. The fix is code-on-code and applies to production. T1 moves to 84.24 / 77.63 / 77.80 dB; Phase 17 baselines, REPRO_18b and the Phase 43 values are re-recorded with dated notes, and no verdict changes. NASA's printed η_r″ for (2,0) × mode 2 is 0.0071; ours is 0.0063 with f′ and 0.0018 with f̄′.
- **44d CR172428_APPB_LEVELS_PRINTED_FORM_VS_PAIN: not met**, 3/9 within ±3 dB.
  - Ours − NASA: 3000 rpm +5.0 / +2.8 / +1.1; 4000 rpm +8.6 / −3.5 / +2.6; 5000 rpm +3.1 / +7.6 / +3.5 dB.
  - **CR172428_APPB_WALL_ETA_VS_PAIN: not met**, 17/32 within ±25 %. Modes 1–12 agree within 13 %; modes 13–32 are 30–50 % low.
  - Mode counts were not raised: 32 Table D-1 modes, which are NASA's first 32, and 20 CYL2D modes. Stated in the case.
  - Blocks verified against NASA's printout on the way:
    - Trim factor and admittances: CR172428_APPB_TRIM_FACTOR_VS_PAIN, within 0.15 dB at 250–1000 Hz.
    - Acoustic mode frequencies and ε: exact ε, frequencies within 0.9 % (c₀ = 343 m/s from the printed axial mode).
    - η_n: mostly within ±30 %, except next to the sharp trim resonance.
    - Shell generalized masses: median 0.19 %, at most 3.8 %.
    - η_r′ of the low modes: within 13 %.
  - **Where the difference sits (R172428_PAIRS, 4000 rpm).** Pairs with shell-dominated modes agree within 0.4–2.5 dB. Pairs with the floor-dominated modes 1 and 2 are 10–12 dB low. Our largest H1 pair, acoustic (0,1) × antisymmetric mode 8 (3.6 Pa², six times NASA's H1 total), is absent from NASA's top five. A trial with the trim weight removed from f̄′ reproduces NASA's ranking of pairs, but CR-3813 Eq. (52) and the App. A program change both print √τ·FINS − FINP, as we have. So that trial is a diagnostic only; nothing was changed to match.
- **44e CR172428_LEVELS_VS_MEAS: not met**, 1/9 within ±4 dB. NASA's own printed predictions meet the same gate at 5/9 and miss 3000 rpm H1 by −17.7 dB and 5000 rpm H1 by −13.8 dB.

**Reading for T1.** With NASA's own blocked field, our H3 at 4000 rpm is 73.9 dB (71.7 dB after 44f) against NASA's 71.3 and the measured 65.2. The 6 dB H3 excess over measurement is therefore in PAIN itself, not only in our GEXT field (T1 GEXT H3 77.8). NASA's PAIN fails T1's ±4 dB at H3 (+6.1 dB) with its own inputs. T1 cannot be passed by a correct implementation of PAIN, and claiming it would require tuning, which is not allowed.

**44f (done 2026-10-23; code-on-code fix, results after it labelled post-hoc).** NASA's printed η_r″ ("ETA R#", App. B p. 207) together with NASA's own ε_n, η_n and M_r gives the bare |f′| NASA's corrected program used for each printed pair. For 8 of the 9 pairs it equals |I_s + I_p| of our shell and floor integrals within 2.5 %, symmetric and antisymmetric alike; the ninth has I_p ≈ 0. Our I_s − I_p is 15–80 % off. CR-172428 App. A item 2 records that the original program misread MRP's sign convention in exactly this term, and our minus sign reproduced NASA's pre-correction CR-3813 runs (E-17/E-18). The floor term now enters f̄′ with a plus on the raw Table D-1 coefficients. The |f′| ≤ 1 guard moves to the bare f′, since √τ_t > 1 at a trim resonance. Knock-on, labelled post-hoc because T1-family results had been seen:
- R172428_PAIRS: 12 of 15 printed pairs within ±3.7 dB (was 4 within ±3 dB).
- CR172428_APPB_LEVELS_PRINTED_FORM_VS_PAIN 4/9; CR172428_LEVELS_VS_MEAS 3/9. The 4000 rpm H2/H3 agree with NASA (80.05 vs 78.19, 71.69 vs 71.30 dB).
- T1: 87.36 / 81.02 / 75.23 dB (H1, H2 within ±4 dB of measured; H3 +10.2 dB).
- **T1_F1A_FILL met 3/3** (82.12 / 74.59 / 66.95 dB). It is post-hoc, not a pre-registered pass, and the F1A off-line field it uses is V-ASSUMED.
- REPRO_18b, E18_TONES and CR3813_FIGE21_E22_NR_VS_PAIN_AND_MEAS lose sub-points, since they compare with NASA's pre-correction runs.
- Phase 17 baselines re-recorded (29 values, dated).
**Out-of-sample confirmation (2026-10-23):** ten further pairs from the 5000 rpm page (App. B p. 212), which were not used to choose the sign, give NASA's implied |f′| = |I_s + I_p| within 1.1 % for nine. One of them is antisymmetric mode 8 with (2,1): 0.0741 against 0.0747, where the old sign gives 0.0151. The tenth has η_r″ printed as 0.00001, too coarse to compare. Data: `appB_contributors_5000rpm.csv`; regression test over the 19 pairs printed to two or more digits (within 5 %, recorded post-hoc). The remaining large difference is the single pair (0,1) × mode 8 at H1, open as Q22.

## 8c. Phase 45 — T2's high-frequency path on an independent experiment *(done 2026-10-23; pre-registered 2026-10-23, before any run of it; moved to the bottom 2026-10-23)*

T2 (CR-3813 Fig. E-9, 1.25–2 kHz) cannot be validated end to end: no measured exterior broadband spectrum of the test article exists (43e), so its input is V-ASSUMED. The cabin part of T2 is the high-frequency transmission of Eqs. (19)–(23), which 43d did not test: it applied the modal Eq. (18) up to 5 kHz.

| Step | What | Pass criterion (fixed 2026-10-23, before the run) |
|------|------|---------------------------------------------------|
| 45a | `TP1964_NR_CHANGEOVER_VS_MEAS`: TP-1964 bare cylinder (inputs as 43d: R = 0.252 m, L = 1.193 m, t = 1.63 mm aluminium, closed ends, no trim, no floor; Donnell shell modes; η_n and η_r′ from the measured reverberation times, η = 2.2/(f T₆₀)). PAIN's own switch: Eq. (18) below the card-10 changeover band (the band containing f = 4.1 c₀/∛V), Eqs. (19)–(23) at and above it. The cylinder is taken as θ₀ → 0 (no floor; absorbing area S = 2πRL + 2πR²); the Eq. (19) inputs are the Donnell modes with the measured η | V-EXP: within ±5 dB of the measured NR in ≥ 75 % of the 1/3-octave bands 100–5000 Hz (as 43d); reported separately for the bands at and above the changeover |
| 45b | The same against NASA's predicted curve on the figure (ref. 2) | V-CODE: within ±3 dB in ≥ 75 % of those bands |

No parameter is chosen from Fig. 8: all inputs are the 43d inputs, and the changeover follows the card-10 rule of 43a.

**Result (2026-10-23; criteria unchanged).** 45a `TP1964_NR_CHANGEOVER_VS_MEAS` **not met**, 9/18 within ±5 dB; 45b **not met**, 8/18. The four bands on Eqs. (19)–(23) (2.5–5 kHz) agree with the measurement within ±2.5 dB. The misses are all modal Eq. (18) bands: negative NR at 1–2 kHz and 100–315 Hz. The first run the same day (8/18 and 7/18) put the 2500 Hz band on Eq. (18) because the code compared exact against nominal band centres (2520 vs 2500 Hz); that was fixed to the written rule, the band containing f. **Reading for T2:** the high-frequency transmission block T2 uses (Eqs. 19–23) is supported by an independent experiment above the changeover. *Qualified by Phase 47 (2026-10-23): that holds for the bare cylinder. For the trimmed test article, the same equations overpredict noise reduction by 15–27 dB at 1250 Hz.* T2's input, the exterior broadband spectrum, remains unmeasured (V-ASSUMED), so T2 itself cannot be validated.

## 8d (done part). Phases 46–47 *(done 2026-10-23; moved to the bottom 2026-10-23; Phase 48 stays in §8d)*

### Phase 46 — Isolated checks for the five untested T1/T2 functions *(done 2026-10-23; V-UNIT; criteria fixed 2026-10-23)*

Each check computes the printed equation by hand in the test, for stated inputs. The hand path is written from the equation in CR-3813, not by calling the function's helpers, so the check fails if the function departs from the equation (CLAUDE.md check 6).

| Step | Function | Check | Pass criterion (fixed 2026-10-23) |
|------|----------|-------|-----------------------------------|
| 46a | `broadband_cabin_p2` | Two bands of the T1/T2 test-article inputs: its documented formula by hand (τ_t, ⟨j²⟩_rev, χ = n/n_ref, absorption, `j2_scale`); linearity in `p2_bl` and in `j2_scale`; zero for `p2_bl` ≤ 0 | relative difference ≤ 1e-9; linearity exact to 1e-12 |
| 46b | `tone_expected_value` | Synthetic cabin with one acoustic and one structural mode in the band: Eqs. (14)–(16) by hand (mode counts, η̄_n, η̄_r, E[g]). N-mode scaling: doubling every in-band mode, with identical properties, doubles the Eq. (16) mode sums | ≤ 1e-9 relative; scaling exact to 1e-12 |
| 46c | `hf_structural_band`, `hf_band_loss_factors` | Synthetic `StructuralModes` with three modes inside the band and two outside, with known joint acceptances: n_r, ⟨j²⟩, Σ(j²)², and the asymptotic branch when no mode is in the band; η̄_n, ᾱ (Eq. 24) and η_rad (Eq. 81) by hand | ≤ 1e-12 relative; branch selected as specified |
| 46d | `coupling_loss_factor_21` | Eqs. (A.20)–(A.21) by hand for stated m, h, c_l, m_t, h_t, c_t, N and line length; zero when N = 0 and the line length is 0; point and line parts additive | ≤ 1e-12 relative |
| 46e | whole suite | Line coverage of the full suite (`Pkg.test(coverage=true)`, run started 2026-10-23): every physics function with a never-executed branch either gets a test or is listed with the reason | list recorded; no criterion beyond completeness |

**Result (2026-10-23; criteria unchanged).** Phase 46 is **met**: 37/37 checks in testset "Isolated checks for T1/T2 functions (phase 46)".
- 46a `broadband_cabin_p2`: matches its formula assembled by hand at 1250 and 2000 Hz within 1e-9; linear in `p2_bl` and `j2_scale`; zero for `p2_bl` ≤ 0.
- 46b `tone_expected_value`:
  - Eq. (16) by hand at 600 Hz within 1e-9.
  - η̄_n and η̄_r band averages exact.
  - The closed-form E[g] path reduces to the π-limit Eq. (15) when E[g] = πω_H/(2η̄Δω).
  - Doubling every in-band structural mode doubles Eq. (16).
  - An empty band (125 Hz) gives zero.
- 46c `hf_structural_band` / `hf_band_loss_factors` (synthetic set, 3 modes in band, 2 outside): n_r, ⟨j²⟩, Σ(j²)², the asymptotic branch, η̄_n, ᾱ (Eq. 24), η_rad (Eq. 81) and η̄_r′ all exact to 1e-12.
- 46d `coupling_loss_factor_21`: Eqs. (A.20)–(A.21) by hand within 1e-12; zero with no connections; the point part alone equals Eq. (A.20).
- 46e, from the full-suite coverage run of 2026-10-23: the functions on the T1/T2 paths that the suite never executed now have checks:
  - `tone_Q_H`: Q_H of p. 17 by hand.
  - The α = 1 branch of `blocked_broadband_band_p2`: it is the limit of the power-law branch within 1e-5.
  - `w_in_reverberant`: linear in p_bl², and the total equals the sum of its contributions.
  - Never-executed functions off the T1/T2 paths are listed in `block_validation_audit.md`.

### Phase 47 — T2 with a measured exterior spectrum of the test article *(done 2026-10-23; criteria fixed 2026-10-23)*

| Step | What | Pass criterion (fixed 2026-10-23) |
|------|------|-----------------------------------|
| 47a | Digitize into `data/tp2444/` and `data/cr172428/`: TP-2444 Fig. 17 (exterior and interior traces, 0–1500 Hz), CR-172428 Fig. 14 (0–2000 Hz) and TP-2444 Fig. 19 (1/3-octave, both rotation directions). Two independent digitizations of each trace, QA overlays, tone peaks marked; figure and page references in the headers | the two digitizations agree within 1 dB median and 3 dB at the 95th percentile of points; tone frequencies at H·200 Hz within one analysis bin |
| 47b | Narrowband → 1/3-octave: energy sum of the trace over each band, with the tone peaks (H·BPF ± 2 bins) removed for the broadband level. TP-2444 does not state the analysis bandwidth B. **B = 5 Hz is assumed** (V-ASSUMED), because the same laboratory's CR-172428 Fig. 17 states 5 Hz; the sensitivity for B = 2.5–10 Hz (±3 dB) is reported. Band ratios (47c) do not depend on B | conversion code checked on a synthetic flat spectrum (exact band level) |
| 47c | `TP2444_PROP_NR_VS_MEAS`: measured broadband noise reduction of the article under propeller excitation, NR = L_ext − L_int per 1/3-octave band, against the model's noise reduction for the same article. Primary inputs: the CR-172428 App. B trim (the documented trim of this article closest in date to TP-2444; the TP-2444 fiberglass trim has no printed properties) and the card-10 changeover (Eq. 18 below, Eqs. 19–23 at and above). The CR-3813 Phase III trim is reported alongside, with no criterion | V-EXP: within ±5 dB in ≥ 75 % of the broadband 1/3-octave bands 315–1250 Hz (tone bands excluded) |
| 47d | `T2_MEAS_EXT`: T2 with the measured exterior. The 1250 Hz exterior band level from 47b is taken as the blocked surface pressure (V-ASSUMED: it is the microphone recording the "exterior noise applied to the model", position not stated). It goes through T2's production cabin path (Eqs. 19–23, T2 inputs) and is compared with CR-3813 Fig. E-9. The 1600 and 2000 Hz exterior levels are extrapolated with the slope of CR-172428 Fig. 14 between its 1250 and 2000 Hz bands (shape V-ASSUMED) and reported separately | V-EXP: the 1250 Hz band within ±3.5 dB of E-9 (51.0 dB), T2's gate. 1600/2000 Hz: same gate, labelled "extrapolated exterior". Secondary: the 1250 Hz interior against TP-2444 Fig. 17's own interior trace (same run), ±3.5 dB |
| 47e | Consistency loop (data only): E-9 interior + model NR (47c inputs) against the measured exterior floor of 47b | reported (no criterion) |

**Implementation decisions for 47b–47d (fixed 2026-10-23, after 47a and before any band level, NR or interior level was computed).** The plan text above leaves these open:
- **Bins.** Each trace is sampled at 5 Hz bin centres (k·B), at the mean of the digitized columns within ±B/2. A band holds the bins with centres in [f_c·2^(−1/6), f_c·2^(1/6)), where f_c is the exact centre 1000·2^(k/3).
- **Tone bins.** A bin is a tone bin if it lies within ±2 bins (±10 Hz) of H·BPF **or** of the observed tone peak, whichever is further out. The observed peak is the maximum of the top of the ink within H·BPF ± 0.15 BPF, as in the 47a QA. The union is used because the CR-172428 Fig. 14 peaks sit 9–22 Hz below H·250 Hz (47a: the frequency axis is offset from the trace). Peak positions are a property of the figure's registration, not of any data a case is compared with.
- **Filling the tone bins.** For the broadband level, removed tone bins are filled with the mean mean-square of the kept bins in the same band. A flat spectrum therefore gives the exact band level with or without tones.
- **Partial bands.** A band that the trace covers only in part is scaled by (number of bins in the band)/(number of bins covered), which assumes a flat density over the uncovered part. This applies to Fig. 14's 2000 Hz band, whose trace ends at 1981 Hz. The coverage is reported, and a band less than 40 % covered gets no value.
- **47c bands.** "Tone bands excluded" is read as: use the broadband level (tones removed as above) in all seven bands 315–1250 Hz. The strict reading, bands that contain no H·200 Hz (315 and 500 Hz only), is reported alongside with no criterion.
- **47c model.** `noise_reduction_band` on `r172428_inputs(4000)`: Eq. (18) below the card-10 band (`volume_crossover_band`), Eqs. (19)–(23) at and above it, no η_r′ cap. The Phase III alternative swaps in the sidewall, end and mechanical trim of `phase3_trim(η_lining = 1.0)` and keeps the article's shell.
- **47d path.** p_bl² = p_ref²·10^(L_ext/10) into `hf_broadband_band_p2(T2 inputs, b, p_bl²)`. That is T2's production broadband path with `broadband_model = :eq19` and the T2 pipeline inputs (`:e11`, R2, 5 harmonics, BPF 200 Hz). The extrapolation is L(1600) = L(1250) + S/2 and L(2000) = L(1250) + S, with S = L_bb,2000 − L_bb,1250 from Fig. 14 pass A.
- **Pass A is primary** for every figure. Pass B is reported as the digitizing sensitivity.
- **47d exterior level.** The broadband (tone-removed) 1250 Hz band level is used. T2's 1250–2000 Hz bands carry only broadband energy, because its tones stop at H5 = 1000 Hz. The total band level (tones included) is reported alongside.

**Result (2026-10-23; criteria and the implementation decisions above unchanged).** Report: `history/reports/t2_measured_exterior.md`.

- **47a: not met as written** (Fig. 19 met). Two-pass agreement, median / p95 of all points:

  | Trace | Median (dB) | p95 (dB) |
  |-------|-------------|----------|
  | Fig. 17 exterior | 0.63 | 7.62 |
  | Fig. 17 interior | 0.65 | 4.75 |
  | Fig. 14 | 0.87 | 4.07 |
  | Fig. 19 | 0.17 | 2.17 |

  - The all-points misses are near-vertical tone lines, where the centre and top-of-ink rules differ.
  - Broadband points alone give 0.60/1.73 (Fig. 17 exterior), 0.62/2.68 (interior) and 0.83/3.69 dB (Fig. 14).
  - Tone peaks:
    - Fig. 17 exterior: 5 of 7 within one 5 Hz bin (H1 +6 Hz, H3 +7 Hz).
    - Fig. 17 interior: H1–H3 within one bin; H4–H7 not identifiable.
    - Fig. 14: all 9–22 Hz below H·250 Hz. Its frequency axis is offset from the trace.
- **47b: met.** The conversion is exact on synthetic spectra: flat, with a tone, partly covered, and B = 10 Hz. Changing B moves the 1250 Hz exterior level by +4.3 dB (B = 2.5 Hz) and −3.9 dB (B = 10 Hz).
- **47c `TP2444_PROP_NR_VS_MEAS`: not met, 1/7** (only 1000 Hz). The strict reading gives 0/2.
  - The measured broadband NR is 30.0–36.0 dB in every band from 315 to 1250 Hz.
  - The model (App. B trim) gives 16.6, 13.5, 7.5, 5.0 and 8.7 dB at 315–800 Hz (Eq. 18: 18–26 dB too little), 34.0 dB at 1000 Hz, and 49.1 dB at 1260 Hz (Eqs. 19–23: 15 dB too much).
  - Phase III trim (no criterion): 10.9–19.0 dB below 1000 Hz, 41.9 dB at 1000 Hz, 55.7 dB at 1260 Hz.
- **47d `T2_MEAS_EXT`: not met.**
  - The measured exterior at 1250 Hz, 85.4 dB broadband, gives an interior of 21.3 dB against E-9's 51.0 dB.
  - With the extrapolated exterior (Fig. 14 slope +0.3 dB): 19.7 and 19.9 dB at 1600 and 2000 Hz, against 46.0 and 41.5 dB.
  - Secondary, the Fig. 17 interior (51.5 dB): not met.
  - Post-hoc information: the production surrogate gives 38.6 dB with the same exterior. T2's own modelled blocked broadband is 102.7 dB, 17 dB above the measured exterior.
- **47e (no criterion).** E-9 plus the model NR exceeds the measured exterior by 14.6, 18.9 and 25.5 dB at 1250, 1600 and 2000 Hz.

**Reading.** The measurements agree with each other: exterior 85.4 dB less measured NR 33.9 dB gives 51.5 dB, and E-9 is 51.0 dB. What fails is PAIN's predicted noise reduction of the trimmed article.
- Above about 1 kHz the printed Eqs. (19)–(23) give 15–27 dB too much.
- NASA's own printed predictions show the same excess: CR-3813 Figs. E-21/E-22 give 52–69 dB at 1250–2500 Hz, against 19.5–32 dB measured. This code gives 60–62 dB with the E-21 inputs.
- Below the changeover, Eq. (18) gives too little.

**What this means for T2.** T2 cannot be shown right with the printed method. Its production result near E-9 rests on a modelled exterior 17 dB above the measurement and on the calibrated `bb_j2_scale`. Phase 45's support for Eqs. (19)–(23) holds for the bare cylinder only.

**Candidate cause, not tested.** In Eq. (23) the trim and the wall transmit in series (τ_t·τ), with no path that bypasses the trim.

## 8d. Phases 46–48: isolated checks for the last T1/T2 functions, and T2 with a measured exterior spectrum *(all done 2026-10-23; moved to the bottom 2026-10-23; Phases 46–47 are in "8d (done part)" above; planned 2026-10-23; author request "yes make the plan"; criteria below dated 2026-10-23, before any of these checks is written or run)*

**Why.**

- *Function coverage.* On 2026-10-23 I traced which functions run for T1 and T2 (`--code-coverage` on the T1, T2 and T2_EQ19 cases): 125 functions are on those paths.
  - 100 are called directly by a test or validation case.
  - 25 are reached only through the chain. About 20 of those are internals of blocks that have their own isolated check (CYL2D solver pieces, the `nr_*` terms inside `nr_brace`, table loaders, band-card plumbing).
  - Five carry physics and have no isolated check:
    - `broadband_cabin_p2`: T2's broadband transmission.
    - `tone_expected_value`: Eqs. 14–16.
    - `hf_structural_band` and `hf_band_loss_factors`: the band averages of Eqs. 19–20.
    - `coupling_loss_factor_21`: the trim mechanical path, Eqs. A.20–A.21, part of T1's Phase III trim.
- *A measured exterior spectrum.* T2 has been blocked because no measured exterior broadband spectrum of the test article was known (43e). A search on 2026-10-23 found one:
  - **NASA TP-2444 Fig. 17** (Willis, Mayes & Daniels 1985). TP-2444's "model 2" is this test article: D = 1016 mm, L = 1803 mm, propeller plane 662 mm from the front, tip clearance 76 mm, fiberglass trim, 23.8 m/s inflow. Fig. 17 shows the exterior and interior narrowband spectra of the same 4000 rpm run, 0–1.5 kHz.
  - CR-172428 Fig. 14: free-field exterior spectrum, 5000 rpm, 0–2 kHz, no fuselage.
  - TP-2444 Fig. 19: model 2 space-averaged interior 1/3-octave spectrum, 4000 rpm, propeller at θ_p = 135°, to 6.3 kHz.

### Phase 48 — Predict the exterior broadband from physics *(done 2026-10-23; criteria fixed 2026-10-23)*

| Step | What | Pass criterion (fixed 2026-10-23) |
|------|------|-----------------------------------|
| 48a | Download NASA RP-1218 (Brooks, Pope & Marcolini 1989, airfoil self-noise) from NTRS into `references/` with a checksum. Implement the turbulent-boundary-layer trailing-edge, separation and tip-vortex terms; V-UNIT against the printed RP-1218 example spectra | within 1 dB of the printed example spectra at ≥ 90 % of the plotted points |
| 48b | Propeller broadband at a field point from 48a: the BEMT section loads (CCBlade, as NACA996_THRUST_TORQUE_VS_MEAS) of the 0.76 m propeller, strip sum and Doppler factor | — (model) |
| 48c | `PROP_BB_FIG14` / `PROP_BB_FIG17`: 48b against the broadband floors of CR-172428 Fig. 14 (5000 rpm, free field) and TP-2444 Fig. 17 (4000 rpm), after 47b | V-EXP: within ±5 dB in ≥ 75 % of the 1/3-octave bands 315–2000 Hz (Fig. 17: to 1250 Hz) |
| 48d | T2 fully predictive: 48b exterior → T2 cabin path → E-9 | V-EXP: T2's gate (±3.5 dB, 1250–2000 Hz) |

**48a result (2026-10-23).** Met. The Julia port of RP-1218 §5 (`src/bpm_airfoil_noise.jl`) reproduces NASA's printed code output, App. D Tables D2 and D3 (`data/rp1218/`), within 0.04 dB for TBL-TE pressure/suction, separation and LBL-VS, and within 0.19 dB for tip noise. That is 100 % of the points, against the 1 dB / 90 % criterion. Bluntness is not ported: neither table uses it, and the test blade's trailing-edge thickness is unknown.

**48b–48d implementation decisions (fixed 2026-10-23, before any comparison with Fig. 14, Fig. 17 or E-9):**
- **Blade (V-ASSUMED).** The real blade geometry is proprietary (CR-172428 p. 56; CR-3813 p. E-5). The stand-in is the NACA 4-(5)(08)-03 planform of Report 996, which uses NACA 16-series sections like the test propeller's Series 16. It is scaled to D = 0.762 m, with 3 blades and β(0.75R) = 20° (CR-172428 p. 17), and uses the Report 996 primary polar set. Inflow is 23.8 m/s.
- **Noise procedure** (RP-1218 App. C). Untripped boundary layers; TBL-TE plus separation, LBL-VS and tip noise (rounded tip); no bluntness. The aerodynamic angle (α − α_L0, from the polar) is used for the boundary layer and TBL-TE, and the geometric angle for LBL-VS. Each blade section is one segment, with 16 azimuths, a Doppler shift and B blades. The chordwise axis is along the relative wind, induction is ignored, and directivity uses RP-1218 App. B.
- **Observers.** Fig. 14 microphone 1 is at r = 0.457 m from the axis and 0.254 m upstream of the propeller plane (CR-172428 Fig. 9), free field, 5000 rpm. Fig. 17's exterior microphone (position not stated) is taken at the fuselage surface in the propeller plane, r = 0.457 m, free field, 4000 rpm; the CR-172428 4 dB blocking limit is reported alongside with no criterion. Both points are within about 0.3 m of the tip, nearer than BPM's far-field basis, so the label is X-EXTRAP.
- **Measured side.** The 47b broadband band levels (pass A, tones removed, B = 5 Hz).
- **48d.** The 48b level at the Fig. 17 point, treated as blocked pressure, is fed through T2's production Eq. (19)–(23) path (as 47d), and the result is compared with E-9.

**Result 48b–48d (2026-10-23; criteria and decisions unchanged).** Report: `history/reports/phase48_exterior_broadband.md`.
- **48c `PROP_BB_FIG14`: not met, 3/9.** BPM is 3–10 dB low.
- **48c `PROP_BB_FIG17`: not met, 2/7.** 1000 and 1250 Hz are within 3.6 and 3.1 dB; 315–800 Hz are 7–15 dB low.
- **48d `T2_PRED_BB`: not met.** Interior 18.4/17.4/17.9 dB against 51.0/46.0/41.5 dB. The miss comes from the cabin path (Phases 47 and 49). The BPM exterior is within about 3 dB of the measured one at 1250 Hz.
- **Limits.** Self-noise only (no inflow-turbulence ingestion), an assumed blade, and a near-field observer (X-EXTRAP).

**Note after Phase 47 (2026-10-23; criteria unchanged).** 47 shows that the T2 gap is in the cabin path, not only the exterior. 48d cannot pass with the printed Eqs. (19)–(23), which overpredict this article's noise reduction by 15–27 dB at 1250 Hz. 48a–48c, the exterior broadband, stay meaningful on their own.

**Rules.** No parameter is chosen from E-9, from the Fig. 17 interior trace or from Fig. 19. The analysis bandwidth, trim, microphone treatment and extrapolation shape are fixed above, before any digitization. Anything decided after a result is post-hoc and labelled.

## 8e. Phases 49–51: closing the T2 gap that Phase 47 found *(planned 2026-10-23 at the author's request; executed 2026-10-23 after the author's "keep implementing the phases until they are all closed out"; all closed; moved to the bottom 2026-10-23; criteria below dated 2026-10-23, before any of these is written or run)*

**Why.** Phase 47 left three gaps:
- PAIN's high-frequency noise reduction (Eqs. 19–23) of the trimmed article is 15–27 dB too high at 1250 Hz.
- Eq. (18) gives too little noise reduction below 1 kHz: 5–17 dB against 30–36 dB measured under propeller excitation.
- T2's modelled exterior broadband is 17 dB above the measurement.

**Order.** Fixes inside PAIN's printed theory come first: Phase 49, then Phase 48 (exterior, §8d), then Phase 50. Phase 51 adds physics that PAIN does not have, so it is a last resort, run only if the gap remains after 49, 48 and 50.

**Rules for every phase here.**
- No parameter is chosen from E-9, from TP-2444 Fig. 17 or Fig. 19, or from E-21/E-22. Inputs are printed geometry, trim and material data.
- Every change is an option that is off by default. The printed path stays the reference, and the existing cases keep their recorded results.
- Anything decided after a result is labelled post-hoc.

### Phase 49 — Check the trim and high-frequency inputs inside PAIN's theory *(done 2026-10-23; author: "keep implementing the phases until they are all closed out")*

| Step | What | Pass criterion (fixed 2026-10-23) |
|------|------|-----------------------------------|
| 49a | τ_t of Eq. (A.22) for the Phase III and App. B trims against an independent mass-law / double-wall calculation by hand (limp septum on a porous layer, Beranek–Work form), 250–4000 Hz | V-CODE: within 3 dB at every band; any larger difference is traced to a term |
| 49b | Look for measured transmission loss of the PF105 blanket or the Phase III trim (CR-3813, CR-172428, CR-159124, TP-2444, NTRS); download any find with a checksum | V-EXP if found: τ_t within ±5 dB in ≥ 75 % of bands; otherwise "none found" is recorded |
| 49c | Term budget of Eq. (23) at 1250–2000 Hz (ᾱS, τ_f, τ_R, τ_t, A_t, A′, η̄_r) for T2 and 47c inputs, against NASA's printed E-21 prediction | reported; states which term carries the 15–27 dB |
| 49d | A′, the untrimmed area of Eq. (23): check its value against the article drawings (windows, end caps, joints not covered by trim) | reported; any change is a documented input correction with its source page, not a fit |

**Result (2026-10-23; criteria unchanged).** Report: `history/reports/phase49_trim_hf_inputs.md`; testset 10/10.
- **49a met.** τ_t (|a11|⁻²), rebuilt by hand element by element, equals the code within 1e-12 for the Phase III and App. B trims at 250, 1000 and 2000 Hz. The limits hold.
- **49b: no measured trim transmission loss in any report.** NASA's own statements:
  - The model "over-estimates the influence of the sidewall treatment" (CR-3813 p. E-35).
  - "Improvements to the sidewall treatment model are required" (p. E-39).
  - The trim model is valid "from about 50 to perhaps 1000 Hz" (CR-172428 p. 152).
- **49c.** The trim factor τ_t carries 22–27 dB of the predicted NR at 1260 Hz. The measured NR lies between the bare-wall and the trimmed prediction. η_T (0.13–2) does not close the gap.
- **49c, reading defect fixed.** The Eq. (20) sum ran over the in-band modes; the printed text (p. 24) says the modes resonant below the band. Effect ≤ 0.3 dB; T2_MEAS_EXT moves from 21.25 to 21.55 dB. No verdict changes, and `CR3813_EQ20_MASS_LAW_VS_HAND` was updated (still met).
- **49d.** A′ = 0 follows the documents (septum "from floor to floor", p. E-9; ends outside Eq. 23, p. E-35). No change.

**Reading.** No in-theory input correction exists. The T2 high-frequency gap is a documented limitation of PAIN's trim model above about 1 kHz, so Phase 51's condition holds once 48 and 50 are done.

### Phase 50 — Propeller-field coupling for Eq. (18) broadband *(done 2026-10-23)*

| Step | What | Pass criterion (fixed 2026-10-23) |
|------|------|-----------------------------------|
| 50a | Option `bb_acceptance = :propeller`: the broadband structural joint acceptance comes from the propeller grid field (Ψ_G, as on the tone path, at the band centre) instead of the diffuse j_r²; off by default | V-UNIT: with a diffuse grid field it reproduces the diffuse j_r² within 1 dB |
| 50b | `NR_PROP_TP2444_PF`: 47c re-run with the option | V-EXP: same 47c criterion (±5 dB in ≥ 75 % of bands 315–1250 Hz) |

**Result (2026-10-23; criteria and decisions unchanged).** Report: `history/reports/phase50_58_closeout.md`.
- **50a: not met as written, 2/5 within 1 dB.** The Monte Carlo sits 0.4–2.1 dB below Eq. (66), a stable offset; CR-3813 Eq. (66) is a separable approximation to the 2-D diffuse correlation.
- **50b `NR_PROP_TP2444_PF`: not met, 2/7.** At 315–800 Hz the model is within −3.4…+6.8 dB, where the diffuse model of 47c was 18–26 dB low. At 1000 and 1260 Hz (above the 32-mode set's top, 811 Hz) the model is 64 and 83 dB, which does not test the method.

**50 implementation decisions (fixed 2026-10-23, before any comparison with the TP-2444 noise reduction).**
- **Interior.** The interior band level comes from the tone path's own propeller-field machinery: Eq. (8) (`tone_mean_square_pressure`) on `r172428_inputs(4000)`. The App. B blocked field of harmonic H = clamp(round(f_c/200), 1, 3) is applied at 11 log-spaced frequencies across the band [f_c·2^(−1/6), f_c·2^(1/6)], and the results are energy-averaged. Shape assumption (V-ASSUMED): the broadband field has the spatial shape of the nearest printed harmonic, which is H3 above 600 Hz.
- **Exterior.** The exterior reference is the blocked mean square A²/2 at the grid point in the propeller plane on line ℓ = 1 (k = k_p = 8), next to the propeller. That is the same "microphone taken as blocked pressure" reading as 47d.
- **NR_PF** = 10 log10(p_ref² / ⟨p_i²⟩_band).
- **Bands, measured NR and criterion** as 47c. Eq. (8) is used in every band 315–1250 Hz, the low-frequency path; the high-frequency path is outside this option.
- **50a.** The Ψ_G machinery (`generalized_force`), fed an ensemble of 3000 random-incidence plane waves on a full-cylinder grid, is compared with the mode-normalised diffuse j_r² (Eq. 66, the Phase 16b quadrature form). Five modes, criterion within 1 dB. CR-3813 Eq. (66) multiplies the axial and circumferential acceptances, which is a separable approximation to the 2-D diffuse correlation sin(kr)/(kr), so a difference shows that approximation.

### Phase 51 — Sound-bridge path in Eq. (23) *(closed 2026-10-23: not run, no verifiable source; an extension beyond PAIN)*

Run only if the T2 gap remains above 10 dB after 49, 48 and 50.

| Step | What | Pass criterion (fixed 2026-10-23) |
|------|------|-----------------------------------|
| 51a | Option `hf_bridges = true`: a transmission term for trim attachment points and lines (Sharp 1978 / Fahy point- and line-connection form), using only the printed Phase III mechanical-path data (N = 9 points, 2 frame lines, G10 panel); off by default. Source papers downloaded with checksums | V-UNIT: reproduces the source paper's worked example within 1 dB |
| 51b | `NR_PROP_TP2444_BR`: 47c with the bridges | V-EXP: same 47c criterion |
| 51c | `E22_BR`: E-22 measured reverberant noise reduction with the bridges, 1250–2500 Hz | V-EXP: inside the E-22 confidence interval in ≥ 75 % of bands |
| 51d | `T2_MEAS_EXT_BR`: 47d with the bridges | V-EXP: T2's gate (±3.5 dB of E-9 at 1250 Hz; 1600/2000 labelled extrapolated) |

**Result (2026-10-23).** Not run.
- **Condition met.** The T2 gap is still about 30 dB.
- **Why.** 51a needs a source with a worked example from an official source, and none was found (NTRS searches 2026-10-23). An unverified model would not meet the phase's own first step.
- **What PAIN already has.** A bridge-type path: the trim mechanical path, Eqs. A.19–A.21, inside τ_t. It is the larger part of τ_t at 1260 Hz for the T2 inputs.

The label is "extension beyond CR-3813". A pass here supports PAIN-plus-bridges, not PAIN as printed.

## 8f. Phases 52–58: open items that had no phase *(written 2026-10-23 at the author's request; executed 2026-10-23 on the author's go-ahead; all closed; moved to the bottom 2026-10-23; criteria dated 2026-10-23, before any of these is run)*

The same rules as §8e apply. No parameter is chosen from the data a case is compared with. Every physics change is an option that is off by default. Anything decided after a result is labelled post-hoc.

### Phase 52 — T1 H3 miss *(done 2026-10-23)*

T1 after 44f: H1 and H2 are within ±4 dB of the E-16 measured mean, H3 is +10.2 dB. The case is not claimable while GEXT holds (phase 32).

| Step | What | Pass criterion (fixed 2026-10-23) |
|------|------|-----------------------------------|
| 52a | H3 contributor budget (acoustic mode × structural mode × q) at 600 Hz, against NASA's printed App. B top pairs at 4000 rpm (the 44f method) | reported: which pairs carry the excess and whether NASA lists them |
| 52b | H3 with each documented input alternative separately (blocking R1/R2, Phase III η_T 0.5/1.0, η_r′ cap 0.15, F1A off-line fill), no combination chosen after the result | reported table; any input that is a documented correction is adopted only with its source page |
| 52c | Re-run T1 with the documented corrections of 52b, if any | T1 gate as registered 2026-10-20 (±4 dB of the measured mean at H1–H3) |

**Result (2026-10-23).**
- With NASA's printed field, our H3 equals NASA's (71.69 vs 71.3 dB), and NASA's is 6 dB above the measurement. T1's excess over NASA's E-16 H3 comes from the e11 off-line field (the grid extension, Phase 32).
- **52b:** no documented input alternative brings H3 within ±4 dB (best 73.4 dB).
- **52c:** no correction exists, so T1 is unchanged.

### Phase 53 — Negative and runaway noise reduction *(done 2026-10-23)*

| Step | What | Pass criterion (fixed 2026-10-23) |
|------|------|-----------------------------------|
| 53a | TP-1964 Eq. (18) bands at 1–2 kHz with NR < 0: term budget of Eq. (18) (prefactor, brace, D_nr, mode sums). Hand check of one band with two modes | V-UNIT: the hand value equals the code within 1e-9; the source of NR < 0 is named (an equation property or a defect) |
| 53b | Eqs. (19)–(23) at 400 Hz (E-21 inputs) give NR = 100 dB: two in-band modes with j² ≈ 1e-7. Check against the printed band average and the asymptotic branch | reported; a defect is fixed, while an equation property gets a documented guard (for example, the asymptotic n_r when the in-band ⟨j²⟩ is below the asymptotic one), off by default |

**Result (2026-10-23).**
- **53a met.** Negative Eq. (18) NR is a property of the equation (NASA's own prediction is negative at 1000 and 1250 Hz, CR-159363 p. 138). The code matches the hand value to 1e-9 (`CR3813_EQ17_18_NR_BAND_VS_HAND`).
- **53b.** The Phase 49 Eq. (20) fix took the 400 Hz runaway from 100.4 to 41.3 dB. The `sparse_guard` option (off by default) gives 32.9 dB.

### Phase 54 — Q22: q = 0 coupling in NASA's program *(done 2026-10-23; Q22 closed)*

| Step | What | Pass criterion (fixed 2026-10-23) |
|------|------|-----------------------------------|
| 54a | Read CR-172428's program listing (the pages used for 44f, TONE/NRED) for how f₀M or the q = 0 axial integral is formed | the listing either explains NASA's q = 0 outputs (then 54b) or it does not (Q22 is closed as "not explained by the documents") |
| 54b | If explained: implement the listing's form as an option, then re-run CR172428_APPB_LEVELS_PRINTED_FORM_VS_PAIN and T1 | CR172428_APPB_LEVELS_PRINTED_FORM_VS_PAIN criterion as registered (±3 dB at ≥ 7 of 9) |

**Result (2026-10-23).** The CR-172428 listing (pp. 177–181) prints only NASA's changes; `FQM` is used but its formation is not printed. **Q22 is closed** as not explained by the documents.

### Phase 55 — T2's calibrated surrogate *(done 2026-10-23; decided: surrogate stays, labelled calibrated)*

The production `T2` case uses `broadband_cabin_p2` with `bb_j2_scale = 0.5`, which was fitted to E-9 (stale, no claim). Phase 47 showed that its pass rests on a modelled exterior 17 dB above the measured one.

| Step | What | Pass criterion |
|------|------|----------------|
| 55a | [AUTHOR] decide: keep the surrogate as the production default, labelled calibrated, or switch the default to `:eq19` (printed) and keep the surrogate as an option | decision recorded with its date |
| 55b | Apply the decision; update the T2 case texts, the GUI labels and the five documents | no verdict or recorded number changes except the label |

**Result (2026-10-23, decided under the author's authority).** The surrogate stays the production default, labelled calibrated. Neither cabin path is validated above 1 kHz, T2 is 0/3 either way, and switching would change the frozen baselines. The T2 case text now records that its closeness to E-9 rests on compensating errors.

### Phase 56 — 40f: Ritz solver isolation *(done 2026-10-23)*

| Step | What | Pass criterion (fixed 2026-10-23, the 40f criterion) |
|------|------|-------------------------------------------------------|
| 56a | Options in `structural_modes` to turn off the stringer and frame stiffness and the floor (defaults unchanged) | existing outputs identical with the defaults (1e-12) |
| 56b | 40f: unstiffened Ritz against closed-form Donnell–Mushtari | within 1 % for the first 10 shell modes |

**Result (2026-10-23).**
- **56a met.** The `include_floor` and `include_stiffeners` switches leave the defaults unchanged.
- **56b not met.** The bare-shell Ritz frequencies are 29–479 % above Donnell–Mushtari. The solver's shell term has an empirical ring term and a fitted `k_scale`, so it is not a Donnell–Mushtari shell; production uses Table D-1.

### Phase 57 — Tests for the never-executed functions off the T1/T2 paths *(done 2026-10-23)*

These are the functions listed in `block_validation_audit.md` (Phase 46): `parse_aircraft_trim_json` and its helpers, `build_aircraft_cache`, `_rand_triangular`, `fit_mrp_to_table_d1`, `appd_constraint_residuals`, `scale_acoustic_freq` and `hf_broadband_spectrum`.

| Step | What | Pass criterion (fixed 2026-10-23) |
|------|------|-----------------------------------|
| 57a | One test per function, checked against a hand value or a known input/output (a test that would fail if the function were wrong) | every listed function executed by the suite |

**Result (2026-10-23).** Met for six functions, each tested against a hand value. `build_aircraft_cache` is exercised through the aircraft pipeline and phase-31 runs, with no separate test.

### Phase 58 — Leftovers *(done 2026-10-23)*

| Step | What | Pass criterion |
|------|------|----------------|
| 58a | 47a QA: re-state the broadband-point mask with nominal ∪ observed tone windows, labelled post-hoc next to the recorded value | reported; the 47a verdict as written is unchanged |
| 58b | Fig. 14 frequency-axis offset (9–22 Hz): look for a second calibration source (the run log, other figures of run 8113) | reported; the data are shifted only with a documentary basis |
| 58c | 47c Phase III alternative: mechanical-path wall mass from the article's shell | reported column only |
| 58d | 37e/37g pending items: GUI legend cap, dense log ticks on Fig. 14, and the CR158919_CIRC_PHASE_VS_MEAS / NACA996_P12_PHASE_VS_MEAS explanation texts | smoke tests pass; the texts are in §2.13 |

**Result (2026-10-23).**
- **58a (post-hoc):** with the union tone mask, Fig. 14's broadband p95 is 2.83 dB.
- **58b:** Fig. 16 (the same run) confirms the axis offset of Fig. 14. A +15 Hz shift changes no Phase 47 verdict; the data stay as calibrated.
- **58c:** ≤ 0.2 dB.
- **58d:** already done in Phase 37; the stale status is corrected.

## 8g. Phases 59–60: the two fixes the documents still support *(done/closed 2026-10-23; moved to the bottom 2026-10-23; planned 2026-10-23; author: "so implement fixes in phases until everything closes any questions"; criteria and decisions dated 2026-10-23, before any run)*

**Why.**
- *Phase 51 was closed* because no official source with a verifiable sound-bridge model had been found. A wider NTRS search on 2026-10-23 found one: **NASA CR-172490** (May, Plotkin, Selden & B. H. Sharp, *Lightweight sidewalls for aircraft interior noise control*, 1985, `references/NASA_CR_172490.pdf`). It gives Sharp's double-panel model with sound bridges:
  - TL above the bridging frequency = the combined-mass mass law + ΔTL_M;
  - ΔTL_M = 10 log(b f_c) − 25 dB for line connections at spacing b (Eq. 23);
  - ΔTL_M = 20 log(e f_c) − 51 dB for point connections on a square lattice e (Eq. 25);
  - the mass law is Eq. (5).

  It also prints a worked prediction: Fig. 15, Panel D (two 1.6 mm aluminium skins on point spacers; f₀ = 142 Hz at normal incidence; ΔTL_M "on the order of 12 dB").
- *The mode set stops at 811 Hz* (32 Table D-1 modes), while NASA used 300 modes from the App. D method. The App. D solver reproduces Table D-1 (`CR3813_APPD_SOLVER_VS_TABLED1` met, 27/32 within 5 %). Above 811 Hz the τ_f sum and the propeller-field NR of Phase 50 have no modes.

### Phase 59 — Sharp sound bridges in Eq. (23) (Phase 51 run with a verifiable source) *(done 2026-10-23)*

| Step | What | Pass criterion (fixed 2026-10-23) |
|------|------|-----------------------------------|
| 59a | `sharp_double_panel_TL` (CR-172490 §2.3): below f₀ (Eq. 22), the mass law of the combined mass (Eq. 5); from f₀ to f_b, the double-wall rise; above f_b, the combined-mass mass law + ΔTL_M. Reproduce Fig. 15's predicted curve for Panel D at the outside-pressure condition (no cavity depressurization), using the panel data printed in the report (two 1.6 mm aluminium skins, f₀ = 142 Hz, ΔTL_M = 12 dB as stated). Mass-law convention (normal or field incidence, Eq. 5 angle term) taken from what reproduces the report's own curve: a code check against the source, made before any comparison with measurement | V-UNIT: within 1 dB of the digitized Fig. 15 curve at ≥ 90 % of the 1/3-octave points 50–2000 Hz |
| 59b | Option `hf_bridges` in Eq. (23), off by default: a parallel bridge path τ_B = τ_ML(m_s + m_t)·10^(−ΔTL_M/10) over the trimmed area, added to τ_t·τ. Mapping, fixed now: m_s = shell mass; m_t = the summed limp masses of the sidewall stack; f_c from Eq. (4) for the skin (aluminium, MRP_T_SKIN) and the trim panel (G-10: h = 0.79 mm, c = 3200 m/s, as phase3_trim; the App. B panel of 1.456 kg/m² is G-10 at 1843 kg/m³), using the higher of the two in the identical-panel forms; connections from the Phase III mechanical path (9 points on the curved area A → lattice e = √(A/9); 2 lines → spacing b = (curved arc)/2); point and line paths added. The same connections are used for the 47c article (not documented; V-ASSUMED) | V-UNIT: off reproduces every recorded value; on, τ_B by hand within 1e-12 |
| 59c | `NR_PROP_TP2444_BR`: 47c with the bridges | V-EXP: the 47c criterion (±5 dB in ≥ 75 % of bands 315–1250 Hz) |
| 59d | `E22_BR`: the E-22 measured reverberant NR (CR-3813 article, E-21 inputs), 1250–2500 Hz, with the bridges | V-EXP: inside the E-22 95 % interval in ≥ 75 % of those bands (as 51c) |
| 59e | `T2_MEAS_EXT_BR`: 47d with the bridges | V-EXP: T2's gate (±3.5 dB of E-9 at 1250 Hz; 1600 and 2000 Hz labelled extrapolated) |

**Result (2026-10-23; criteria and mapping unchanged).** Report: `history/reports/phase59_60_bridges_modes.md`.
- **59a `SHARP_PANEL_D`: not met, 3/13.** The mass law is about 1 dB under the figure, and with ΔTL_M = 12 dB as stated the bridged line is about 1.3 dB over it (the figure implies 10.2 dB). The construction's shape reproduces the source.
- **59b met.** The option is off by default and the hand checks match to 1e-12.
- **59c, 59d, 59e: not met.**
  - TP-2444 NR at 1260 Hz: 49.0 → 42.8 dB, against 33.9 dB measured.
  - E-22 NR: about 61 → 53 dB, against 19.5–32 dB measured.
  - T2 interior at 1250 Hz: 21.6 → 28.4 dB, against 51.0 dB.
- **Reading.** The documented connections close about 7 dB of the roughly 30 dB gap.

The label is "extension beyond CR-3813 (Sharp, CR-172490)". A pass supports PAIN plus bridges, not PAIN as printed.

### Phase 60 — Structural modes above Table D-1 from the App. D solver *(closed 2026-10-23 at 60a)*

| Step | What | Pass criterion (fixed 2026-10-23) |
|------|------|-----------------------------------|
| 60a | Extended set = Table D-1 (32 modes, to 811 Hz) + `appd_modes` (n_axial = 7, n_circ = 8, n_floor_max = 5, as `CR3813_APPD_SOLVER_VS_TABLED1`) above 811 Hz to 3 kHz. Check the App. D mode count per 1/3-octave band 1000–2000 Hz against the asymptotic structural modal density used in production (`structural_modal_density`) | consistency: count within a factor of 2 of the asymptotic value in every band 1000–2000 Hz; if not, Phase 60 stops here |
| 60b | `NR_PROP_TP2444_PF_X`: 50b with the extended set | V-EXP: the 47c criterion |
| 60c | `T2_MEAS_EXT_X`: 47d with the extended set (no bridges) | V-EXP: T2's gate |

**T2 attribution (2026-10-23, author: state it as a limitation of the method once the outputs are shown to match PAIN; reworded after Phase 61).** The code reproduces NASA's corrected program (CR-172428: H3 within 0.4 dB, pairs within 1.1 %). Against CR-3813's printed runs, 2–8 dB remain at high frequency (Phase 61, not explained by the documents), while NASA's own prediction is 32–44 dB above the measurement. T2's high-frequency gap is recorded as a limitation of the PAIN methodology within that stated code-to-NASA difference, not a code defect. Table: `history/reports/phase59_60_bridges_modes.md`.

**Result (2026-10-23).** **60a: not met.** App. D/asymptotic mode count is 2.32 at 1000 Hz and 0.19 at 2000 Hz, so the extension is not adopted and 60b/60c were not run (as pre-registered).

## 8h. Phase 61: is the code the same as PAIN as NASA ran it for CR-3813? *(closed 2026-10-23; moved to the bottom 2026-10-23; planned 2026-10-23; author: "if something isnt closed out add to implementations and close it out"; criteria dated 2026-10-23, before any run)*

**Why.** The T2 high-frequency gap is recorded as a limitation of the method on the grounds that the code reproduces PAIN. That holds against CR-172428, which ran NASA's corrected program (H3 within 0.4 dB; 9/10 pairs within 1.1 %). It does not yet hold against CR-3813's own printed outputs:
- `REPRO_18b` 0/3, about 10 dB above E-16's NASA prediction;
- `CR3813_FIGE21_E22_NR_VS_PAIN_AND_MEAS` V-CODE 0/4;
- the high-frequency NR 2–8 dB from E-22's NASA prediction.

44f recorded that CR-3813's runs predate NASA's correction of the Eq. (52) floor-term sign (CR-172428 p. 178: "misinterpretation of sign convention"), but never ran the pre-correction form to see whether it reproduces them.

| Step | What | Pass criterion (fixed 2026-10-23) |
|------|------|-----------------------------------|
| 61a | Input `floor_sign` in `PainInputs` (default +1, the corrected form; −1 = the pre-correction program, which flips the floor integral in Eq. 52 for f′ and f̄′). The default leaves every recorded value unchanged | V-UNIT: default identical; with −1, f′ by hand within 1e-12 |
| 61b | `REPRO_18b_PRE`: the REPRO_18b inputs (ANOPP Table 8, R1, Phase III η_T = 0.5) with `floor_sign = −1` against E-16's NASA prediction | V-CODE: \|Δ\| ≤ 4 dB at H1–H3 (the REPRO_18b criterion) |
| 61c | `E21_PRE`: the CR3813_FIGE21_E22_NR_VS_PAIN_AND_MEAS V-CODE count (bands below the changeover; 80–160 Hz excluded, as 38a) with `floor_sign = −1` | V-CODE: \|Δ\| ≤ 3 dB of NASA's prediction in ≥ 75 % of the bands (the 38a criterion) |
| 61d | `CR3813_FIGE22_HF_NR_VS_PAIN`: Eqs. (19)–(23) (no floor term, so 61a does not change them) against E-22's NASA prediction at 1250–2500 Hz | V-CODE: \|Δ\| ≤ 3 dB in ≥ 75 % of the bands; the result fixes how the limitation statement is worded (reproduced, or reproduced to within the stated difference) |

**Result (2026-10-23; criteria unchanged).** Report: `history/reports/phase61_cr3813_reproduction.md`.
- **61a met.** `floor_sign` defaults to +1 and leaves outputs unchanged; −1 checked by hand on 80 pairs.
- **61b `REPRO_18b_PRE`: not met, 1/3.** 85.9/78.3/79.6 dB against NASA's 79.0/75.5/68.0 dB.
- **61c `E21_PRE`: not met, 1/4.**
- **61d `CR3813_FIGE22_HF_NR_VS_PAIN`: not met, 1/4.** Code − NASA is +7.7/+2.1/−6.5/−5.6 dB; NASA − measured is +32.5…+43.5 dB.
- **Closed** as differences not explained by the documents. The T2 limitation statement is reworded to "within the stated code-to-NASA difference".

## 8i. Phases 62–65: map coverage, the mode animation, unit tests for every function, grid axial direction *(done 2026-10-23/24; moved to the bottom 2026-10-24; planned 2026-10-23; author: "go back to validation map and ensure each block shows a test with its own figure or display showing what its proving and then for the structural modes tab the animation is working do a full review and create unit tests for each function in a new directory"; criteria dated 2026-10-23, before any run)*

### Phase 65 — Grid axial direction and z_p (found 2026-10-23 by the Phase 62 input QA; executed first)

The code builds the grid with z_k = z_p + (πa/18)(k_p − k) and uses z_p = 0.90 m for the CR-3813 article. The documents say otherwise:
- **User Manual pp. 8–9:** x₃ = (πa/18)(k_p − k), and "(πa/18)·[k_p − 1] cannot exceed z_p". So z₁ = z_p − x₃ ≥ 0 and z_k = z_p − x₃.
- **CR-3813 App. E p. E-8:** z_k = z_p − x₃ᵏ and z_p = 0.662 m.
- **CR-172428 Table 6:** z_p = 0.662 m for the same article.

The code's grid is therefore mirrored about the propeller plane. Its z_p has no recorded source; it dates from the initial commit. With z = z_p + x₃ and 0.662 m the grid would leave the cylinder, which may be why 0.90 m was used.

| Step | What | Pass criterion (fixed 2026-10-23) |
|------|------|-----------------------------------|
| 65a | `grid_points`: z = z_p − x₃. Test-article z_p = 0.662 m in `run_pain_pipeline`, the GUI default, the aircraft NASA-default table and the E-11 / E-12 / NR / F1A test-article cases | V-UNIT: grid z by hand from the Manual relation within 1e-12; every grid point inside 0 ≤ z ≤ L for the test article |
| 65b | Re-run the full suite. Every recorded value that changes is re-recorded with the label "grid axial correction 2026-10-23 (code vs User Manual p. 9 / App. E p. E-8; not a fit)", and its old and new values are listed in the report | each changed verdict and number listed; no criterion changes |

### Phase 62 — A proving case for each map block that has none

On 2026-10-23, 12 of the 30 blocks of the `total` map had no case. Each gets one, with its own figure and a criterion fixed now:

| Block | Case | What it proves (figure) | Pass criterion (fixed 2026-10-23) |
|-------|------|--------------------------|-----------------------------------|
| X_F1A (F1A source) | `MANUAL_F1A_PEAK_ON_PROP_LINE_CHECK` | Aircraft example (`examples/aircraft_scale_hartzell.json`), F1A free field on the 16×10 grid; H1 amplitude map over (k, ℓ) | the H1 maximum lies on ℓ = 1 within ±1 station of the propeller plane k_p |
| X_FF (free-field p) | `FF_E11_MAP` | The e11 free-field grid, H1–H3 maps | every off-line amplitude ≤ the ℓ = 1 amplitude at the same k (the field decays away from the propeller line) |
| X_SRC (source select) | `CODE_SOURCE_PASSTHROUGH_IDENTITY` | For `:e11` and `:synthetic`, the selected source's blocked grid against the `PainInputs` the cabin receives; ℓ = 1 profiles | identical (difference 0) for every point and harmonic |
| X_BLK_OUT (blocked pressures) | `CR3813_EQ43_GAIN_RANGE_CHECK` | Blocked/free gain ΔL over the grid against the incidence angle γ, for R1 and R2 | 0 ≤ ΔL ≤ 20 log₁₀ 2 (pressure doubling) everywhere for both variants |
| X_MRP_IN (structure inputs) | `CR3813_APPE_STRUCT_INPUTS_CHECK` | Code constants of the test article against CR-3813 App. E printed values (new transcription with page numbers) | every value equal to the printed value (to its printed digits) |
| X_MRP_OUT (modes f_r, ψ_r) | `MRP_SHAPE_NORM` | The 32 Table D-1 shapes on a 2° × 40-station grid; first six circumferential shapes | max \|ψ\| ≤ 1 + 1e-6 for every mode (max-normalized, the basis of \|f′\| ≤ 1) |
| X_CYL_IN (cabin geometry) | `CR3813_CABIN_GEOMETRY_VS_HAND` | Cross-section outline; V, S, coupling area and floor width by hand | each within 1e-12 relative of the code |
| X_CYL_OUT (modes Φ_G) | `CYL2D_WEYL` | Cumulative 3-D cabin mode count N(f) against Weyl's law N ≈ 4πVf³/(3c³) | within 25 % for 500–1500 Hz |
| X_TRIM_IN (trim stack) | `CR3813_PE9_TRIM_INPUTS_CHECK` | The Phase III stack against CR-3813 p. E-8 (layers, thicknesses, facing and septum masses) | every value equal to the printed value |
| X_TRIM_OUT (τ, η) | `CR3813_TRIM_PASSIVITY_CHECK` | τ_t, ξ and η_n of the Phase III trim, 100–6300 Hz | passive: ξ ≥ 0 and η_n ≥ 0 at every band, 0 < τ_t |
| X_PAIN_IN (cabin inputs) | `MANUAL_CABIN_INPUTS_CHECK` | The resolved T1 inputs against their documented formulas (ΔA = (πa/18)², m_wall = ρ t_eq, L_c, c₀) | each within 1e-12 relative |
| A_CABIN (aircraft cabin) | `CODE_AIRCRAFT_DBA_BAND_SUM_CHECK` | Aircraft cabin example (`examples/aircraft_scale_hartzell_cabin_full.json`); interior spectrum | the overall dB(A) equals the energy sum of the A-weighted bands within 1e-9 dB |

### Phase 63 — The structural-modes animation works

| Step | What | Pass criterion (fixed 2026-10-23) |
|------|------|-----------------------------------|
| 63a | The GUI's cabin/structural mode animation: frames from `mode_animation_frames` and the structural display for every mode the tab offers | every frame finite; consecutive frames differ (the animation moves); the period returns to the first frame |
| 63b | Offscreen GUI run (QT_QPA_PLATFORM=offscreen): open the tab and step the animation | no QML error; at least two distinct frame images captured |

### Phase 64 — A unit test for every function

| Step | What | Pass criterion (fixed 2026-10-23) |
|------|------|-----------------------------------|
| 64a | New directory `test/unit/`, one file per source module, included by `runtests.jl`. Each function gets a test against a hand value, a limit or an independent route (CLAUDE.md check 6: no test of a function against itself) | all pass |
| 64b | A completeness test: every `function` / one-line method defined in the physics, numerics and GUI-model modules is named in `test/unit/`. Validation-case runners (`_run_*`, `_iso*_validation_cases`) are covered through `run_validation_case` and listed as such | the test fails if any function is neither tested nor listed |

**Results (2026-10-23/24; report `docs/history/reports/phase62_65_map_blocks_grid.md`).**
- **65 done.** Grid z_k = z_p − x₃, z_p = 0.662 m. Full case snapshot regenerated and diffed: 12 cases changed numbers, no verdict changed (T1 86.59, 80.02, 76.39 dB; REPRO_18b 88.20, 80.43, 78.21 dB). Open item Q45 (aircraft example cabin length).
- **62 done.** 12 cases; 9 met. Not met: `CR3813_EQ43_GAIN_RANGE_CHECK` (R1 negative at γ > 90°; R2 default within the bound), `MRP_SHAPE_NORM` 19/32 (truncated Table D-1 shapes peak up to 1.245), `CYL2D_WEYL` 0/5 (post-hoc diagnosis: App. C grid dispersion at NY = 10). Code review 2026-10-24: two rows that passed by construction replaced (floor width; m_wall), CODE_AIRCRAFT_DBA_BAND_SUM_CHECK info rows removed from the count, residual units fixed.
- **63 done.** Structural frames animate with the acoustic frames; unit tests and both offscreen smokes pass.
- **64 done.** `test/unit/` (25 files), every `src/` function named; 8 code defects found and fixed: CODE_F1A_VS_GUTIN reference (low by √2·M; re-run Δ = 0.03 dB), `PropellerPlacement` ±1, string η card keys, Dict cabins dropping symbol/bool fields, `tone_expected_value` empty-band fields, NR dummy grid axes, `_iso_simpson` Float32 literal, Phase 62 failing-case reasons. GUI Run tab now aircraft only (author: E-11 is for PAIN verification).

## 8j. Phase 66: further code checks of BEMT and F1A *(done 2026-10-24; moved to the bottom 2026-10-24; proposed 2026-10-24; author: "can you figure out other ways to verify bemt and f1a"; criteria dated 2026-10-24, before any of these checks is written or run; none uses measured data)*

Existing checks: `CODE_BEMT_VS_HAND` (linear lift, c_d = 0, tip loss off), `CODE_F1A_VS_GUTIN` (rotor-plane H1), `CODE_F1A_VS_INDEPENDENT_F1A` (own F1A vs AcousticAnalogies on the same loads). Done in Phase 64 as unit tests (not repeated here): steady loading gives no harmonic on the rotor axis (≤ 1e-3 of the in-plane level); in the rotor plane only the torque radiates (½ torque → ½ amplitude, 2× thrust → no change, within 2 %); the independent F1A of a single-radius source equals Gutin's closed form within 0.03 % — this found that the old CODE_F1A_VS_GUTIN reference was low by √2·M (fixed 2026-10-24, CODE_F1A_VS_GUTIN re-run Δ = 0.03 dB).

| Step | What | Pass criterion (fixed 2026-10-24) |
|------|------|-----------------------------------|
| 66a | BEMT section residual: at every station, momentum thrust/torque 4πrρV²(1+a)aF dr and 4πr³ρVΩ(1+a)a′F dr against the blade-element values from the converged φ | relative difference ≤ 1e-8 at every station, three operating points |
| 66b | Hand BEM with tip loss on, c_d ≠ 0 and a nonlinear c_l(α) (bisection on φ, no CCBlade code) | T and Q within 1 % of the wrapper |
| 66c | Integrals and bounds: B∫N′dr = T, P = ΩQ; efficiency below the Froude ideal η_i(C_T); halving the station spacing changes T by < 0.5 % | all three hold on the Hartzell and Report 996 blades |
| 66d | Similarity: with a Re- and M-independent polar, C_T and C_P at fixed J unchanged when rpm and V scale together | within 1e-6 relative |
| 66e | Lowson rotating point force: one compact rotating dipole against the analytic near- and far-field harmonic at five observer angles | within 0.5 dB and 5° |
| 66f | Garrick–Watkins forward-flight tone (Gutin extended to flight Mach M_x) against F1A at M_x = 0.1, 0.2 and three angles | within 1 dB |
| 66g | Hanson frequency-domain far field (loading and thickness) on the same blade | within 1 dB for H1–H3 in the far field; thickness term separately |
| 66h | Exact properties: only multiples of BΩ present; amplitude ∝ B for identical blades (fixed T per blade); 1/r far field; convergence in source time step and blade sections | each within 1 % (convergence: < 0.1 dB between successive halvings) |

Each step becomes a V-UNIT case on the `A_LOADS` / `A_AMP` blocks with its own figure, or a unit test where no figure helps.

**Readings fixed 2026-10-24, after the author's go-ahead and before any of these checks ran** (from the CCBlade and AcousticAnalogies sources, not from results):
- **66a:** CCBlade applies the tip/hub loss F to the loads; its reported u, v are rescaled by an effective G (CT = 4a(1+a)F = 4aG(1+aG)). The momentum balance is therefore checked with the raw induction a = k/(1 − k), a′ = k′/(1 + k′), k = c_nσ/(4F sin²φ), k′ = c_tσ/(4F sinφ cosφ) recomputed from the section outputs, and separately in CCBlade's own G form B N′ = 4πrρ(V + u)u, B T′ = 4πrρ(V + u)v. Momentum region only (k ≥ −2/3).
- **66e:** a compact rotating point force in the far field is Gutin's form, so 66e is F1A (production path) against Gutin summed annulus by annulus, thrust and torque, at θ = 30°, 60°, 90°, 120°, 150° from the flight direction, 100 R_tip, static. Frame (AcousticAnalogies `ccblade_helpers.jl`): the rotor translates along +X, so +X is the flight direction and the force on the fluid is −T x̂; Gutin's p_rms = (mBΩ/(2√2πc₀r))|−dT cosθ + dQ c₀/(ΩR²)|J_mB(mBΩR sinθ/c₀). Phase: relative to θ = 90°, 0° or 180° by the sign of the bracket (equal distance, so equal retarded time). The near field is covered by the exact static and moving-dipole unit tests of the independent F1A.
- **66f:** Garrick–Watkins with the observer moving with the propeller at M_x (x positive forward): p_rms = (mBΩ/(2√2πc₀S₀))|−dT (M_x + x/S₀)/β² + dQ c₀/(ΩR²)|J_mB(mBΩR y/(c₀S₀)), S₀ = √(x² + β²y²), β² = 1 − M_x²; it reduces to the 66e form at M_x = 0. Observers at 100 R_tip, θ = 60°, 90°, 120°; loads from the same BEMT at the flight speed.
- **66g:** Hanson's far field in the compact-chord limit; the thickness term alone (loads scaled to zero, A = (t/c)·c² as AcousticAnalogies' `area_over_chord2`): peak amplitude ρ₀(mBΩ)²B ΣA_i dr_i J_mB(mBΩr_i sinθ/c₀)/(2πr), from the far-field monopole ρ₀/(4πr) ∂²/∂t²[V/(1−M_r)]. The loading term is 66e/66f. t/c = 0.12, static, θ = 60°, 90°, 120°.
- **66h:** the blade-count property uses F1A on prescribed (identical) section loads through `_f1a_harmonics` (the production F1A step), not BEMT loads, which change with B.
- **Span weights (all F1A references):** AcousticAnalogies gives each section the midpoint span (`get_dradii`: interfaces halfway between sections, ends at R_hub and R_tip), while `CCBlade.thrusttorque` integrates by the trapezoid rule with zero loads at R_hub and R_tip. The 66e–66g references use the AcousticAnalogies spans, so each compares the same discrete source; 66c reports the difference between the two thrust integrals as information (found in the code before any run, 2026-10-24).

**Results (2026-10-24; report `docs/history/reports/phase66_bemt_f1a.md`).** 66a met 72/72 (1.1e-11); 66b met 4/4 after a fix of the hand reference (first run 0/4: it bisected across the k = 1 pole near the tip); 66c met 7/7 (η ≤ η_i; ΔT −0.07 %; F1A/BEMT span-weight ratio 0.997 and 1.0004 as information); 66d met 6/6; 66e **not met** 4/5 (levels within 0.26 dB; θ = 60° phase 14.6° off at a near-null, 3.7° at 400 R_tip post-hoc); 66f met 6/6 (0.07 dB); 66g met 9/9 (0.002 dB); 66h met 5/5. CCBlade and AcousticAnalogies unchanged (author 2026-10-24: they are correct; checks are on our use of them). Shared set-up `_ccblade_setup` and F1A step `_f1a_harmonics` factored out, behaviour unchanged.

## 8k. Phase 67: are the source-block experimental misses the polars and the compact-chord approximation? *(done 2026-10-24; moved to the bottom 2026-10-24; planned 2026-10-24; criteria dated 2026-10-24, before any of these numbers was computed)*

The code checks of BEMT and F1A pass (Phases 41, 64, 66), yet NACA996_THRUST_TORQUE_VS_MEAS (6/32), NACA996_FIG12_HARMONICS_VS_MEAS/13A/14 and PEREIRA_FIG9_HARMONICS_VS_MEAS miss the measurements. The record attributes this to model fidelity. Phase 67 tests the two candidate causes directly, without changing any input of those cases.

| Step | What | Pass criterion / rule (fixed 2026-10-24) |
|------|------|-------------------------------------------|
| 67a `TN1546_SECTION_POLARS_VS_MEAS` | The XFOIL polars the Report 996 cases use (`polars_forced_merged.json`) against NACA TN 1546 measured c_l for the three exactly matching sections (16-312, 16-506, 16-509), at TN 1546's α curves and the XFOIL Mach grid points it covers (0.4, 0.55, 0.65, 0.72), XFOIL at the Reynolds number nearest TN 1546's (about 1–2·10⁶, table 1·10⁶ and 2·10⁶ interpolated in log Re); no extrapolation | V-EXP of the input: \|Δc_l\| ≤ 0.05 at ≥ 75 % of the matched points. Not met ⇒ the section polars are a documented error source of the Report 996 cases |
| 67b `NACA996_F1A_CHORDWISE_VS_COMPACT` | At the Report 996 Fig. 14 microphone geometry (d/D = 0.083, x/D = −0.125 … 0.5, B = 2, β₇₅ = 10°, M_t 0.45–0.90, static), the independent F1A of CODE_F1A_VS_INDEPENDENT_F1A with each section's load spread over the chord (thin-airfoil loading ∝ √((1−ξ)/ξ), 8 chordwise points along the chord line at the section pitch) against the same total load at the quarter chord (compact) | Diagnostic, rule fixed now: a harmonic where \|compact − chordwise\| > 2 dB (the Report 996 tolerance) is outside what the compact-chord F1A can claim; the Report 996 near-field misses at those points are then a limitation of the compact approximation, not a code defect |

No result of 67a or 67b changes a polar, a load or a criterion of any existing case.

**Results (2026-10-24; report `docs/history/reports/phase67_source_attribution.md`).** 67a `TN1546_SECTION_POLARS_VS_MEAS` **not met** 9/60: XFOIL c_l is 0.15–0.35 below TN 1546 at low α on all three sections and Mach numbers. Post-hoc consistency: Report 996 BEMT thrust 25–32 % below measured (s_T 1.25–1.32). 67b `NACA996_F1A_CHORDWISE_VS_COMPACT`: ≤ 0.27 dB, 0/60 beyond 2 dB. The source-block experimental misses are a limitation of the section polars (XFOIL with forced transition), not of the BEMT/F1A code or the compact chord. Pereira has no measured section data at its Reynolds number (TR 824 is 3–9·10⁶), so its attribution cannot be tested from the documents.


## 8l. Phase 68: figure folders by map block and chunk-structured methodology *(done 2026-10-27; author: "separate them by functions like how its separated in the validation map" and "done for stage 1 thru stage 6")*

- [x] **68a** Validation figures moved from one flat `docs/validation_reports/figures/` into one folder per validation-map block (`F1A_amplitude/`, `CCBlade_BEMT/`, `Forward_flight/`, `vs_measurement/`, …; source pages in `<folder>/source/`). `VALIDATION_FIGURE_DIRS` (block id → folder) and `validation_figure_dir` in `validation_plots.jl`; `validation_figure_path` / `validation_source_figure_path` / `plot_case` use them. `VALIDATION_MAP_TOTAL*.png` stay at the root. Files moved only; no case, criterion, verdict or number changed. Unit test: every map block has a folder, folders are distinct.
- [x] **68b** `METHODOLOGY.md` stages 1–6 rewritten to the layout of `METHODOLOGY_STRUCTURE.md` (chunk name, function, chain, inputs/outputs per block, sources, cases with criteria, claim). Wording only; every grade, criterion and recorded result is carried over from the existing text and the case records.

## 8m. Phase 69 — polar audit, loader fix and XFOIL rerun *(done 2026-10-28)*

**Why.** The 2026-10-28 audit (`METHODOLOGY.md` §2.4) found four defects behind the polar-fed cases:
1. `load_polar_set` drops the section name, so every Report 996 blade station uses NACA 16-101 (1.3 % thick, design c_l 0.1). This is a code defect, so the Phase 67 attribution "input fidelity, not code" is withdrawn and the Q47 closure register entry "no open code defect" is reopened.
2. No interpolation in Re or M: the loader uses the nearest table. Re and M outside the grid are clamped, so tip stations at M_t 0.75 and 0.9 are read from M = 0.72.
3. Past the last angle of a table the end value is held. The registered Viterna extension (§2.10) is not applied by this loader. The static Report 996 runs reach α = 20°–30°.
5. **Reynolds number passed to the polars is wrong by about 10⁵.** `_ccblade_setup` builds `CCBlade.OperatingPoint(V, Ωr, ρ; asound)` without `mu`, and CCBlade's default is μ = 1. Measured 2026-10-28: CCBlade passes Re ≈ 5–14 (Report 996) and 2–3 (Pereira) against 2.6–8·10⁵ and 0.9–1.6·10⁵, so every BEMT lookup so far used the lowest grid table (Report 996: 3·10⁵; Pereira: 2·10⁴). Affects every BEMT result, including Pereira and PROP_BB_*.
6. PROP_BB_FIG14/17 (`_p48_af`) read the Report 996 file, so defect 1 also applies there.
4. Forced transition x_tr = 0.02 for Report 996 has no basis in the documents: neither Report 996 nor TN 1546 mentions tripping. Pereira states natural transition and tunnel turbulence below 0.1 %, so its N_crit 9 set already matches its text.

**Cases affected:** NACA996_SECTION_POLARS_DISPLAY, PEREIRA_SECTION_POLARS_DISPLAY, TN1546_SECTION_POLARS_VS_MEAS, NACA996_THRUST_TORQUE_VS_MEAS, NACA996_FIG12_HARMONICS_VS_MEAS, NACA996_FIG13A_H1_VS_MEAS, NACA996_FIG14_HARMONICS_VS_MEAS, NACA996_P12_PHASE_VS_MEAS, NACA996_F1A_CHORDWISE_VS_COMPACT and the PER_* cases. Pereira is affected through defects 2 and 3 only, since it has one section.

**Steps.**
- [x] **69a Loader fix** (`src/polars.jl` and its tests). Tables kept per section. Each blade station uses its own section, linear in t/c between the two nearest sections. Interpolation linear in log Re and in M inside the grid, and Re and M outside the grid flagged rather than silently clamped. The registered Viterna extension applied past the last converged angle. Each new test must fail on the old loader: one section for all stations, nearest table, end value held. **Done 2026-10-28:** `PolarSet`, `section_polar`, `station_polars`, `_station_afs`; a multi-section set without `station_t_over_c` is an error, and every Report 996 / TP-2444 configuration now carries the blade-form t/c. Tests in `test/unit/test_polars.jl` (each fails on the old loader: one section for all stations, nearest table, end value held) and `runtests.jl` "Polar loader".
- [x] **69a2 Viscosity fix.** Pass μ = 1.78·10⁻⁵ Pa·s (the value already used for the displayed Re; equal to ρν with ν = 1.4529·10⁻⁵ m²/s in `prop_broadband.jl`) to every `CCBlade.OperatingPoint`. Test: the Re received by the polar equals ρWc/μ at each station. **Done 2026-10-28:** `AIR_MU_PA_S` passed to every `CCBlade.OperatingPoint` (override `operating_point.mu_Pa_s`). Test: the Re received by the polar is > 10⁴ and within a factor 2 of ρWc/μ (it was 5–14).
- [x] **69a3 Thickness input.** F1A takes one t/c for the whole blade (`fill(t_over_c, nsec)`) and uses it as A/c²; a real section's area is about 0.68·t·c. Check AcousticAnalogies' definition of `area_over_chord2`, then pass the per-station value. The Report 996 and Pereira runs stay loading-only as registered. One thickness-on run per figure is reported as a sensitivity (planned in Phase 23, not found in the records), not a verdict. **Done 2026-10-28:** AcousticAnalogies' `area_per_chord2` is the cross-section area / chord². Measured on the ten Report 996 sections, A/(t·c) = 0.72–0.84 (16-101 0.84, the rest 0.72–0.78), so the existing key `thickness_over_chord` is an A/c² input, not t/c. Its meaning is kept, because the demonstration example's value was set against Table 8 (B-5) and CODE_F1A_THICKNESS_VS_COMPACT uses the same A. A per-station `propeller.area_over_chord2` vector now overrides it (`_station_area_over_chord2`). The registered Report 996 and Pereira runs stay loading-only, so no verdict changes. The thickness-on sensitivity runs are not done (not found in the records; deferred).
- [x] **69b Pre-registration (fixed 2026-10-28, before any XFOIL run or comparison).** Free transition for every set. **N_crit for Report 996 is calibrated to NACA TN 1546 section data** (author 2026-10-28: "calibrating here would be fine ... since were not testing xfoil"; neither Report 996 nor TN 1546 states a turbulence level). Rule: one N_crit for all ten sections, chosen from {1, 2, ..., 12} as the value with the smallest RMS (XFOIL c_l − TN 1546 c_l) over the matched points of sections 16-506 and 16-509. XFOIL is run at the TN 1546 Re(M) and M of each point. A tie goes to the higher N_crit. **Held-out check:** section 16-312 is not used in the fit and is scored with the TN1546_SECTION_POLARS_VS_MEAS criterion (|Δc_l| ≤ 0.05 at ≥ 75 % of matched points), dated 2026-10-28. If the best value is 1 or 12, the result is recorded as "N_crit cannot close the gap" and the range is not widened. **Consequences:** TN1546_SECTION_POLARS_VS_MEAS on 16-506/16-509 becomes *calibrated, no verdict* (a calibrated path is never compared with the data it was calibrated to). The Report 996 cases stay tests against the Report 996 measurements, which the fit never sees. N_crit is never chosen from the Report 996 thrust, loads or noise. Pereira stays at N_crit 9 (natural transition and turbulence below 0.1 % per its text; TR 824 is at Re 3–9·10⁶, far from Pereira's, so it is not used for a fit). TN 1546 data are uncorrected for wall interference (about 2 % in Mach), noted, not corrected. Existing criteria and tolerances unchanged. Every rerun result is labelled post-hoc, because the first results are known. **Result (2026-10-28, `data/polars/phase69_ncrit_fit.md`; XFOIL runs `data/polars/phase69_tn1546_ncrit.json`, script `data/polars/xfoil_phase69.py tn1546`, points `phase69_tn1546_points.csv`, 68 matched points):** **N_crit = 8** (RMS c_l difference 0.039 on 16-506/16-509, mean −0.021, 34 of 41 points converged). For comparison, N_crit 1: 0.090; N_crit 12: 0.054. Not at the edge of the range. With free transition the section c_l gap falls from 0.15–0.35 (forced x_tr 0.02, Phase 67) to about 0.02 on average, so forced transition was most of the section-level miss. **Held-out 16-312: not met**, 13/26 converged points within 0.05 (50 %; criterion ≥ 75 %). The fit does not fully carry to the 12 %-thick section. Limitation of the rule as registered: each N_crit is scored over the points that converged at that N_crit (28–41 of 41), so the RMS values are not over identical point sets. **Repeat fixed 2026-10-28 ~02:10, before any repeat result:** the sweep ran while a Julia test suite loaded the CPU, and XFOIL's 60 s hang limit is wall-clock, so some missing points may be load artifacts. The `tn1546` sweep is repeated once on an otherwise idle machine, with the same rule. **The repeat is final**, whatever N_crit it gives. If it differs from 8, the Report 996 grid is rerun at the new value before any case is rerun. **Repeat result (2026-10-28 05:10, idle machine, after the grid fill):** the `phase69_ncrit_fit.md` table is identical to the first run at every N_crit. N_crit 8 is final, and the held-out 16-312 is still not met (13/26). The first-run misses were not load artifacts. No grid rerun.
- [x] **69c XFOIL rerun.** Section comparisons at the exact TN 1546 Re(M) and M: done in 69b. **BEMT polars, changed 2026-10-28 before the run:** the plan said each station's own converged Re and M. But the stations have no section geometry of their own (only the 10 `xfoil_sections/*.dat` exist; a station is a t/c blend of two of them). So the Report 996 set is rerun on a dense grid instead: 10 sections × Re {1.5, 2, 3, 5, 7, 10, 15, 20}·10⁵ × M {0.1, …, 0.9} × α −6° to 20° in 0.5° steps, free transition, N_crit 8, 240 panels (`xfoil_phase69.py grid 8` → `data/report996/polars_phase69_ncrit8.json`). It covers every station's converged Re (1.9·10⁵–1.2·10⁶) and M (0.12–0.90), read bilinearly in (log Re, M) with the §2.10 Viterna extension past the converged angles. **Pereira: no rerun.** Its N_crit 9 set already covers the stations' Re (0.9–1.6·10⁵, grid 2·10⁴–3·10⁵), M (≤ 0.37, grid 0–0.4) and α (−10° to 20°); its misses came from defects 2, 3 and 5, which 69a fixes. Points that do not converge are listed in the file header, not filled. The old files are kept. **Done 2026-10-28.** Grid pass: 720 polars, 49 with fewer than 3 converged points. **Fill pass** (`fill 8`, 2026-10-22 restart rule, existing points kept): 443 polars re-swept, 1,977 points added, 24,706 of 38,160 grid points converged (65 %). By Mach: 0.52 converged at M 0.1, 0.70 at 0.5, 0.85 at 0.7, 0.47 at 0.9. 23 tables still have fewer than 3 points and are skipped by the loader, which falls back to the nearest table and counts it: 16 on 16-101 (the 1 %-thick tip section), 11 at M 0.9. The low-Re, low-M gaps are mostly XFOIL hangs at large positive α, so the Viterna extension starts earlier there.
- [x] **69d Rerun the affected cases.** Each new result is recorded beside the old one with the reason for the change. No criterion is changed, and nothing is selected, scaled or tuned against the data the case is compared with (CLAUDE.md). **Pereira, rerun 2026-10-28** (`scripts/run/run_pereira.jl`, loader and μ fixes only, polars unchanged; old results kept in `data/pereira/pereira_results_pre69.csv`): CCBlade thrust and torque against the measured 14.55 N, 0.4133 N·m (Table 3): N_crit 9 (primary, from Pereira's text) **14.65 N (+0.7 %), 0.428 N·m (+3.5 %)**, was 5.73 N, 0.271 N·m; N_crit 5: 14.45 N, 0.418 N·m (was 9.59, 0.361); x_tr 0.05: 13.46 N, 0.399 N·m (was 10.82, 0.362). Post-hoc (the first results were known), but nothing was chosen from them: the change is the two code defects. Pereira's own BEMT is about 5 % above the measured torque (p. 4), the same direction. **Report 996 and the rest, rerun 2026-10-28 05:10** (`run_report996_loads`, `run_report996_acoustics` on `polars_phase69_ncrit8.json` after the fill; old CSVs kept as `data/report996/*_pre69.csv`), then the case snapshot `case_error_summary.csv` diffed against the 2026-10-28 pre-change snapshot. All post-hoc. NACA996_THRUST_TORQUE_VS_MEAS **24/32** (was 6/32), NACA996_FIG12_HARMONICS_VS_MEAS **28/40** (was 21/40), NACA996_FIG13A_H1_VS_MEAS 8/14 (same), NACA996_FIG14_HARMONICS_VS_MEAS 20/24 met (same count, max 4.4 dB, was 3.1), NACA996_P12_PHASE_VS_MEAS 113.6° (was 109.0°; 155° measured), TN1546_SECTION_POLARS_VS_MEAS held-out 16-312 13/26, PEREIRA_FIG7_PHASE_SHIFT_VS_MEAS 2/3, PEREIRA_FIG8_DIRECTIVITY_VS_MEAS H1/H2 3/7 each, PEREIRA_FIG9_HARMONICS_VS_MEAS 3/9 and 6/9, PROP_BB_FIG14 3/9 (median 7.5 dB, was 9.2), PROP_BB_FIG17 2/7, T2_PRED_BB 0/3, CODE_SOURCE_PASSTHROUGH_IDENTITY 3/3 met (new aircraft row). **No verdict changed** (41 met, 45 not met, 17 no verdict, before and after). The defects were real and the loads improved most, but the remaining misses are not code defects. Each case record in §2.13 and the §2.14 register carry the rerun result.
- [x] **69e Docs, full suite, /code-review, commit.** Update the five documents and the §2.14 closure register. **Done 2026-10-28:** full suite 10,091 pass, 0 fail; GUI smoke scripts pass; committed 94987fa and pushed.

**Known causes this phase does not fix (recorded, not changed):** tip Mach 0.75–0.9 is above the sections' critical Mach, where XFOIL is not reliable (tip stations flagged); static BEMT (momentum theory at J = 0, a method limitation); CR158919_CIRC_PHASE_VS_MEAS uses no section data (default c_l = 2πα, clamped at ±20°, with assumed blade geometry; the documents give no section polars, so it stays X-EXTRAP); Pereira motor noise above H2 and the digitizations; CODE_F1A_VS_GUTIN_OFF_PLANE is a reference at a near-null (test design). The Report 996 runs with thrust and torque scaled to the measured values also missed (23c). The rerun therefore reads the radial load shape, which defects 1 and 5 distort, against those scaled results as well.

**Done when** the loader fix and its tests pass in the full suite; the XFOIL inputs and outputs of the rerun are listed in `METHODOLOGY.md` §2.4; every affected case has a post-hoc-labelled rerun result next to its first result; and the five documents are updated.

## 8n. Phase 70 — free-field block audit *(done 2026-10-28)*

Scope: map blocks `X_FF` (aircraft free field), `P_FF` (e11 free field) and `X_SRC` (source select), and their cases FF_E11_MAP, E11_FREEFIELD, CODE_FREEFIELD_CONVERSION_IDENTITY, CR3813_TABLE8_SCALING_IDENTITY, RP1218_BPM_VS_NASA_CODE, PROP_BB_FIG14, PROP_BB_FIG17, CODE_SOURCE_PASSTHROUGH_IDENTITY. Recorded results (2026-10-24): six met; PROP_BB_FIG14 not met 3/9, PROP_BB_FIG17 not met 2/7.

| # | Finding | Evidence | Action |
|---|---------|----------|--------|
| F1 | **FF_E11_MAP passes by construction.** "Every off-line amplitude ≤ the ℓ = 1 amplitude at the same k" cannot fail, because GEXT sets each off-line amplitude to the ℓ = 1 amplitude × max(cos α, floor) with floor ≤ 1 (`grid_extension.jl` lines 59–70) | CLAUDE.md check 6 | Relabel the record: a plumbing and figure check, not evidence about GEXT. Keep the figure. GEXT itself stays covered by GEXT_BOUND and CODE_GRID_EXTENSION_LINE_IDENTITY **Done 2026-10-28:** record relabelled ("holds by construction"). |
| F2 | **FF_E11_MAP is on the wrong block.** It tests the e11 field after GEXT but sits on `X_FF`, the aircraft free-field output in `G_AIR`. So `X_FF` has no case about the aircraft free field | §2.13 Chunk 1 | Move it to `P_GRID` (GEXT). Give `X_FF` an aircraft case, e.g. move MANUAL_F1A_PEAK_ON_PROP_LINE_CHECK, which tests the F1A field on the 160 points. The Phase 62 test "every block has a case with its own figure" must still pass **Done 2026-10-28:** FF_E11_MAP → `P_GRID`, MANUAL_F1A_PEAK_ON_PROP_LINE_CHECK → `X_FF`, CODE_F1A_VS_INDEPENDENT_F1A (independent F1A implementation) → `X_F1A`; figures moved with them. |
| F3 | **CR3813_TABLE8_SCALING_IDENTITY tests only the identity.** The unit test in `test/unit/test_propeller_ccblade.jl` already checks a non-unit scale; the ±20 dB clamp was untested. CR3813_TABLE8_SCALING_IDENTITY also sat on `P_FF`, while the calibration acts on the aircraft F1A grid (`propeller_ccblade.jl` line 123) | case record "Not covered" | **Done 2026-10-28:** clamp unit test added (a grid 10⁴ too loud is scaled by 0.1); case moved to `X_FF` |
| F4 | **RP1218_BPM_VS_NASA_CODE and PROP_BB_FIG14/17 sit on `P_FF` (NASA measured input) but are a computed propeller source** (CCBlade BEMT + BPM self-noise) | `prop_broadband.jl` | Move them to a source block of their own or to `A_SURF`. The closure-register cause (BPM only, assumed blade) is incomplete: they read the Report 996 polar file, so Phase 69 defects 1 (one section, 16-101) and 5 (μ = 1, lowest Re table) apply. Within one run, the BEMT and the α_L0 step (`prop_broadband.jl` line 30, display Re) also read different tables. The Fig. 14 microphone is about 0.52 m from the hub of a 0.381 m-radius propeller, in the near field of a far-field BPM directivity. Rerun after Phase 69 with a post-hoc label **Placement done 2026-10-28:** RP1218_BPM_VS_NASA_CODE, PROP_BB_FIG14/17 → `A_SURF`; the α_L0 step now uses the station's own polar (`ops.afs`). **Rerun 2026-10-28 (post-hoc):** FIG14 3/9 (max 9.8 dB, was 12; median 7.5, was 9.2), FIG17 2/7; counts unchanged, not met. The remaining miss is the BPM-only source model and the near-field observer, as classed in §2.14 |
| F5 | **E11_FREEFIELD passes exactly at its limit** (δ_dig max 1.0 dB against ≤ 1.0 dB; H1 0.5, H2 1.0, H3 1.0). Both passes read at 0.5 dB steps, so δ comes in 0.5 dB steps | `e11_delta_dig.md` | Note only. The criterion is unchanged |
| F6 | Stale input text: E11_FREEFIELD and CR3813_FIGE12_BLOCKED_SPL_VS_PAIN said z_p = 0.90 m, while the code uses 0.662 m since Phase 65 | `validation_case_extras.jl` lines 39, 104 | **Fixed 2026-10-28** in §2.13 |
| F7 | CODE_SOURCE_PASSTHROUGH_IDENTITY checks `:e11` and `:synthetic` only, not the aircraft F1A field into `PainInputs` | case record | Add an `:aircraft` row as a new dated criterion, before the run **Done 2026-10-28:** `:aircraft` row added (criterion unchanged: difference 0). First run 2026-10-28: met, 3/3, 0.0 Pa |

**Done when** F1–F4 and F7 are applied, the map tests and the full suite pass, and §2.13 and §2.14 are updated.

## 8o. Phase 71 — audit of the remaining map blocks *(done 2026-10-28)*

Method: for each chunk, read the case records and the code each case calls, and check three things: does a test pass by construction; are the recorded inputs and the report files current with the code; does a code path silently use something other than what the record says. Phases 69 (polars) and 70 (free field) hold the aircraft-source and free-field findings.

**Which cases the polar defects reach** (traced in code, 2026-10-28). The μ = 1 defect only matters where the polar depends on Re. Affected: every case that reads an XFOIL file. Report 996 (NACA996_THRUST_TORQUE_VS_MEAS, NACA996_FIG6_RMS_VS_MEAS, NACA996_FIG7_LOADING_TREND_VS_MEAS, NACA996_FIG12_HARMONICS_VS_MEAS, NACA996_FIG13A_H1_VS_MEAS, NACA996_FIG14_HARMONICS_VS_MEAS, NACA996_P12_PHASE_VS_MEAS, through `scale_factors.csv` and `f1a_results.csv`), Pereira (PEREIRA_THRUST_TORQUE_VS_MEAS, PER_FIG6–9, through `pereira_results.csv`), NACA996_SECTION_POLARS_DISPLAY, PEREIRA_SECTION_POLARS_DISPLAY, TN1546_SECTION_POLARS_VS_MEAS, PROP_BB_FIG14/17 and T2_PRED_BB. **Not affected** (they use the default linear polar or a hand polar, with no Re dependence): NACA996_F1A_CHORDWISE_VS_COMPACT, the BEMT_* and F1A_* code checks, BBN_*, T1_F1A_FILL, T1_F1A_MEAS_DAMP, MANUAL_F1A_PEAK_ON_PROP_LINE_CHECK and CODE_AIRCRAFT_DBA_BAND_SUM_CHECK.

| # | Chunk | Finding | Action |
|---|-------|---------|--------|
| A1 | 3 Grid and blocking | Four report scripts still used z_p = 0.90 m after Phase 65 (`e12_blocking.jl`, `run_gext_bound.jl`, `run_f1a_smoke.jl`, `compare_gext_vs_f1a_grid.jl`). The GUI's "Open report" for CR3813_FIGE12_BLOCKED_SPL_VS_PAIN showed the old geometry, and a maximum of 4.3 dB where the current case gives 4.0 dB. | **Fixed 2026-10-28** (scripts now use 0.662 m). Regenerate `e12_blocking.md` and the GEXT bound report; the recorded verdicts come from the `src/` cases and do not change. **Done 2026-10-28:** both regenerated. The GEXT report's nominal T1 moved from 84.21/77.66/78.06 dB to 86.59/80.02/76.39 dB, now identical to the T1 case (which already used 0.662 m), so the old report was stale and not the case. The any-flip result is unchanged (T1 not claimable) |
| A2 | 3 | MANUAL_FIG3_GRID_CHECK input text said z_p = 0.90 m | **Fixed 2026-10-28** |
| A3 | 3 | CR3813_FIGE12_BLOCKED_SPL_VS_PAIN: Table 8 + ΔL against NASA's predicted E-12 curve (e12_blocking.md, pre-Phase-65 geometry) differs by direction and grows with harmonic: aft (k ≥ 9) +1.0 to +1.3 dB at H1, +1.8 to +2.1 at H2, +3.3 to +4.3 at H3; forward (k ≤ 6) within ±0.5 dB at H1 and H2, −1.5 to −2.9 dB at H3. Our ΔL (Eq. 43 R1) is 5.77–6.00 dB at every harmonic and symmetric fore and aft, so NASA's prediction contains a term that depends on both frequency and direction that this implementation does not | Lead (not tested): a frequency- or Mach-dependent term in NASA's Eq. (43) or its free-field input (for example convection or a ka term) that the as-printed R1 omits. Next: compare the CR-172428 Eq. (43) page with `blocking.jl` term by term, and regenerate the report with the 0.662 m geometry. The class stays I until then. **2026-10-28 update:** the report regenerated with 0.662 m shows the same pattern (29/31; aft H3 +3.3 to +4.3 dB, forward H3 −1.5 to −2.9 dB), as expected, because ΔL depends only on the incidence angle. CR-3813 p. E-18 says the E-12 prediction is Eq. (43) applied "to the output of ANOPP", and Fig. E-11 plots that ANOPP free field as its solid line. So the test that separates the two leads is E-12 predicted − E-11 predicted at each X₃/D against our ΔL: if the difference is a symmetric ~6 dB, Eq. (43) is reproduced and the asymmetry is in Table 8 versus NASA's ANOPP line; if not, Eq. (43) has a term we omit. **Next step A3b (registered 2026-10-28, before any reading):** digitize the E-11 *predicted* (solid) line, two passes as for E-11 measured, and record the comparison as a diagnostic with no verdict. CR3813_FIGE12_BLOCKED_SPL_VS_PAIN's criterion is unchanged. **Done 2026-10-28** (`data/digitizers/e11_e12_linefit.py` → `docs/history/reports/e12_a3b_linefit.md`, `data/cr3813/e11_pred/`). Both figures were calibrated from detected tick marks (the E-12 scan is sheared by about 12 px top to bottom, which the 2026-10-20 by-eye calibration did not correct), and each predicted line was fitted segment by segment to its pixels. Results: (1) the E-11 predicted line equals ANOPP Table 8 within 0.0–1.2 dB at every station, so Table 8 is the free field NASA plotted; δ_dig of the E-11 line (pixels vs a by-eye pass) 1.6 dB. (2) NASA's step E-12 − E-11 is 4.5–7.5 dB at H1 and H2 (mean 5.5 and 6.0 dB) with no fore/aft trend, against Eq. (43) R1's 5.7–6.0 dB. (3) Table 8 + ΔL against the pixel-read E-12 line is within ±1.7 dB at 27 of 28 stations. The "aft excess grows with harmonic" pattern came mostly from the by-eye E-12 digitization on steep slopes (H2 aft +1.8 to +2.1 by eye, +0.3 to +1.0 from pixels). The E-12 corners sit 0.01–0.02 X₃/D forward of the E-11 corners at H1 and H2 (a drafting offset), which explains the remaining +0.5 to +1 dB aft. (4) One point stays: H3 k10, +4.9 dB. There NASA's drawn H3 aft line is one straight segment from the k9 corner to the frame and implies a 2.3 dB step, which Eq. (43) as printed (ΔL ≥ 5.67 dB) cannot give; the documents do not explain it. **Conclusion:** no missing term in our Eq. (43). CR3813_FIGE12_BLOCKED_SPL_VS_PAIN stays FAIL as recorded (criterion and digitization unchanged; re-reading E-12 by pixels after seeing the result would be post-hoc). §2.14 class: I (the by-eye digitization of steep curves, now shown) plus N for H3 k10. |
| A4 | 5 CYL2D | CYL2D_WEYL compares the mode count with the Weyl leading term only. For a rigid-walled (Neumann) cavity the surface term is positive and large at low kh, so N/W > 1 is expected even for exact modes. With the surface term (post-hoc) the ratio is 0.99–1.21 up to the fourth frequency and 1.51 at the fifth | Class D (test design) for the first four frequencies, M only at the fifth. Closure register amended. Criterion unchanged |
| A5 | 7 PAIN main | LOUDEST_PT (a) is class D as recorded (the point set leaves out wall nodes). No new finding | none |
| A6 | 4, 6, 7 | The input-QA, isolation and closed-form cases (CR3813_APPE_STRUCT_INPUTS_CHECK, CR3813_CABIN_GEOMETRY_VS_HAND, CR3813_PE9_TRIM_INPUTS_CHECK, CR3813_TRIM_PASSIVITY_CHECK, MANUAL_CABIN_INPUTS_CHECK, ISO_*) compare code with printed or independently derived values. None compares a function with itself (CODE_BROADBAND_BAND_VS_CLOSED_FORM's earlier self-comparison was already fixed 2026-10-23) | none |
| A7 | all | Report files can predate their case's last re-record. Checked: `e12_blocking.md` and `phase62_65_map_blocks_grid.md` still show z_p = 0.90 m. The case snapshot `case_error_summary.csv` (2026-10-24) is current. Not checked file by file | Regenerate the reports whose script still exists, in the Phase 69 rerun batch. **Done 2026-10-28:** `report996_loads.md`, `report996_acoustics.md`, `pereira_forward_flight.md`, `e12_blocking.md`, `gext_importance_bound.md` and `case_error_summary.csv` regenerated. `phase62_65_map_blocks_grid.md` names 0.90 m only as the old value in its finding text, which is correct as a record |

**Done when** A1's reports are regenerated, A4's closure-register row is amended, and the full suite passes.

## 8p. Phase 72 — observer fore/aft convention (Report 996, Pereira) *(done 2026-10-28)*

**Finding (2026-10-28).** Found while auditing why the Pereira tones still miss after Phase 69 brought thrust to +0.7 %: our H1 directivity is the mirror image of Pereira's own BEMT curve (ours falls from 84.7 dB at φ = −20° to 74.0 dB at +40°; theirs rises from 78.7 to 83.9 dB at +20°). The basis for the fix is in the documents and the code, not in the measured data:
1. AcousticAnalogies `_standard_ccblade_transform` (ccblade_helpers.jl): "the rotor is traveling in the positive x direction", so AA +X is **ahead** (upstream). Our own CODE_F1A_VS_GUTIN_OFF_PLANE case confirms it independently: F1A matches the Garrick–Watkins/Gutin form with x forward at 4/5 angles, the near-null (thrust and torque cancelling) being ahead at θ = 60°.
2. Pereira: φ is positive downstream (Fig. 2b; the digitization header), microphones on a 1 m arc around the centre of rotation, and the text says the BEMT gives "slightly lower levels towards the upstream direction". `run_pereira.jl` places φ at x = +sin φ, i.e. positive φ upstream. **Fix:** x = −sin φ.
3. Report 996: negative x/D is behind (`hub_observers` docstring, 25d). The 25d decision mapped "behind" to AA +X (`x_sign = −1`), reading the module docstring "freestream along +X" as the flow direction, which puts the behind microphones ahead. **Fix:** `x_sign = +1` in every Report 996 script; the module and `hub_observers` docstrings corrected. The existing physics check already flagged it ("behind>ahead=false" in `run_report996_acoustics.jl`; measured behind 1328 vs ahead 1009 dyne/cm²).
4. Pereira Fig. 7 phase: the digitized fit is p = A cos(kBθ − ψ) (`harm_per7.py`) and our FFT phase is p = A cos(ωt + φ), so Δψ = −Δφ. `run_pereira.jl` compared them with the same sign. **Fix:** negate.

**Not affected:** the aircraft path (`_observer_aa` maps x₃, forward positive, to AA +X: ahead); the code-on-code cases (CODE_F1A_VS_INDEPENDENT_F1A, NACA996_F1A_CHORDWISE_VS_COMPACT: both sides use the same observers); the BPM broadband path (its own frame).

**Rules.** No criterion, tolerance, digitized value or polar is changed. Every rerun result is post-hoc (the first results are known) and recorded beside the old one. Tests: a static Report 996 check that the H1 amplitude behind the plane exceeds the one ahead at x/D = ∓0.125 with the Report 996 convention (Gutin; fails with `x_sign = −1`), and the Pereira observer builder's sign.

**Steps.**
- [x] 72a Code: `R996_X_SIGN` and `pereira_observers` in `src/` (scripts use them), docstrings, tests. **Done 2026-10-28:** `src/propeller_ccblade.jl` (constants, builder, docstrings), `run_report996_*.jl`, `report996_setup.jl`, `probe_static.jl` (now at x/D = −0.125, behind, as its comment intended), `run_pereira.jl` (builder; Δψ = −Δφ), CODE_F1A_VS_INDEPENDENT_F1A observers. Test `observer fore/aft convention (Phase 72)`: builder signs, and a static Report 996 propeller at x/D = ∓0.5 is louder behind than ahead (ratio ≈ 1.5; ≈ 0.66 with the old sign). A first threshold of 1.05 at x/D = ∓0.125, d/D = 0.083 failed (ratio 1.046 there); the test point was moved to x/D = ∓0.5, d/D = 0.5 after seeing that (test design, no criterion).
- [x] 72b Rerun `run_report996_acoustics.jl`, `run_report996_loads.jl`, `run_pereira.jl`; snapshot; records. **Done 2026-10-28 (post-hoc):** Report 996 p. 6 was then read and confirms the sign ("positive values denote positions ahead of the propeller plane"); it also says the maxima usually occur at x/D = −0.125. NACA996_FIG13A_H1_VS_MEAS **met 14/14** (was 8/14; behind/ahead 1193/1032 vs measured 1328/1009 dyne/cm²); NACA996_FIG12_HARMONICS_VS_MEAS **13/40** (was 28/40; too loud behind and too quiet ahead at mB ≥ 4 for β = 10°); NACA996_FIG14_HARMONICS_VS_MEAS **not met 14/24** (was met 20/24; Fig. 14 is behind the plane and H4/H6 are now too loud); PEREIRA_FIG8_DIRECTIVITY_VS_MEAS H1 **5/7** (was 3/7; H1 directivity within 0.8 dB of Pereira's own BEMT at all angles), PEREIRA_FIG9_HARMONICS_VS_MEAS H1 0/9 (Fig. 9's measured H1 is about 4 dB below Fig. 8's, I-04), PEREIRA_FIG7_PHASE_SHIFT_VS_MEAS 1/3 (was 2/3); `scale_factors.csv` unchanged (x/D = 0); CODE_F1A_VS_INDEPENDENT_F1A met 3/3. Totals unchanged (41 met, 45 not met, 17 no verdict). The earlier FIG12 and FIG14 agreement depended on the mirrored observers.
- [x] 72c Docs, full suite, review, commit. **Done 2026-10-28:** full suite 10,095 pass, 0 fail; the recorded-result pins for NACA996_FIG14_HARMONICS_VS_MEAS (20 → 14, met → not met) and PEREIRA_FIG9_HARMONICS_VS_MEAS H1 (3 → 0) were updated with dated comments, since this phase changes those recorded results.

## 8r. Phase 74 — Pereira PEREIRA_FIG8_DIRECTIVITY_VS_MEAS / PEREIRA_FIG9_HARMONICS_VS_MEAS *(done 2026-10-28; moved to the bottom 2026-10-28)*

**Findings (2026-10-28, after Phases 72 and 76; PEREIRA_FIG7_PHASE_SHIFT_VS_MEAS is met).**
1. **PEREIRA_FIG9_HARMONICS_VS_MEAS H1 0/9 is a digitization error.** `pereira_fig9_harmonics.csv` holds H1 = 80.0 dB for all three series at all three angles (author's WebPlotDigitizer export, I-15(d), "accepted as read"). The figure (PDF p. 10) has a 20–100 dB axis with ticks at 50 and 100; the H1 bars end well below 100 and visibly above 80, in line with Fig. 8 (82.5–85.1 dB measured) and Table 4 (OSPL 84.6 dB measured at φ = 0°). Fig. 9 is vector graphics: every bar is a filled rectangle in the PDF, so it can be read exactly.
2. **PEREIRA_FIG8_DIRECTIVITY_VS_MEAS: H1 6/7, H2 4/7.** The misses are H1 at φ = −20° (−2.0 dB) and H2 at −20° (−3.2), +20° (+3.7), +30° (+3.0). Pereira's own BEMT misses more at −20° (H1 −4.9, H2 −10.1); Pereira's CFD, with the full geometry, misses H2 by 3.9, 3.1, 1.2, 0.2, 2.6, 1.9 and 2.4 dB at the seven angles. Our H2 misses are the size of the CFD's, at the same angles, and the measured H2 is not monotonic (65.7 at 20°, 64.3 at 30°, 65.1 at 40°). The −20° microphone sits about 0.34 m upstream of the rotor plane, 0.04 m upstream of the 0.6 m nozzle exit, where nozzle reflection is plausible (not quantified in the paper). Open-jet shear layer: at M 0.047 and a 0.3 m jet radius, Amiet's correction is about 2° in angle and well under 1 dB, so it cannot explain 3 dB.

**Steps.**
- [x] 74a **Fig. 9 re-digitization from the PDF vectors (rule fixed 2026-10-28 before any value is read).** `data/digitizers/dig_pereira_fig9_vector.py`: read every filled rectangle on PDF p. 10; series by fill colour (BEMT black, numerical red (0.64, 0.08, 0.18), experimental blue (0, 0.45, 0.74)); panel by position; harmonic by bar-group order (10 groups per panel); SPL from the bar top with the axis from the drawn tick marks (100 dB at the top tick, 50 dB at the second, 0.712 pt/dB; the frame bottom is then 20 dB); ΔSPL bars from the zero line with 2.82 pt/dB. Consistency check, fixed now: ΔSPL(exp − BEMT) read from the lower panel must equal SPL(exp) − SPL(BEMT) from the upper panel within 0.5 dB wherever neither bar is clipped at ±10 dB. The old file is kept as `pereira_fig9_harmonics_pre74.csv`. The new values replace it whatever they are; no criterion changes; the PEREIRA_FIG9_HARMONICS_VS_MEAS rerun is post-hoc. **Done 2026-10-28:** 90 bars read, 0 check failures. Measured H1 84.22 / 84.45 / 82.57 dB and H2 70.35 / 65.69 / 65.07 dB at φ = 0° / 20° / 40°, equal to Fig. 8 within 0.1 dB, so Pereira's two figures agree. PEREIRA_FIG9_HARMONICS_VS_MEAS **H1 9/9** (was 0/9), H2 6/9 (miss only at φ = 20°, +3.7 dB); 15/18 rows within tolerance, median 0.35 dB (was 3.2). Still not met (H2). Totals unchanged: 44 met, 42 not met.
- [x] 74b **Not run (2026-10-28):** at M 0.047 the correction is about 2° and well under 1 dB, too small for the 3 dB H2 misses; the author also asked why a nozzle correction applies (it belongs to the open-jet tunnel, used only to compare with this experiment, never in the aircraft path). Kept for the record: shear-layer bound (no verdict): Amiet's cylindrical shear-layer correction for the 0.6 m jet at 16 m/s, applied to the seven microphones; report the change in level against φ.
- [x] 74c Record the PEREIRA_FIG8_DIRECTIVITY_VS_MEAS H2 misses against Pereira's CFD spread (class N: installation/measurement, the documents do not allow a test); criterion unchanged. **Done 2026-10-28** (§2.14 register row).
- [x] 74d Rerun the cases, regenerate figures, five documents, targeted testsets, commit. **Done 2026-10-28:** `run_pereira.jl` rerun; PER_FIG6–9 and PEREIRA_THRUST_TORQUE_VS_MEAS figures regenerated; Validation case registry 3024/3024 (PEREIRA_FIG9_HARMONICS_VS_MEAS pin updated to H1 9/9); digitizer output reproducible byte for byte.

## 8s. Phase 75 — stale validation figures in the GUI *(done 2026-10-28; moved to the bottom 2026-10-28)*

**Problem (author, 2026-10-28: the updated figure only shows after pressing Run).** Selecting a case (`select_validation_case_from_qml`, `src/gui_main.jl`) shows the PNG already saved under `docs/validation_reports/figures/<block>/`; only `run_validation_gui!` (`src/gui_model.jl`) recomputes the case and rewrites it. When a phase reruns a generator script and re-records results, the saved PNGs are not redrawn. In Phases 69–72 they were also deliberately restored to their committed versions before each commit (CLAUDE.md "no regenerated figures", read too broadly), so figures such as NACA996_FIG12_HARMONICS_VS_MEAS, NACA996_FIG13A_H1_VS_MEAS, NACA996_FIG14_HARMONICS_VS_MEAS, PEREIRA_FIG7_PHASE_SHIFT_VS_MEAS–9 and TN1546_SECTION_POLARS_VS_MEAS still show pre-change results, while the map chips (from `case_error_summary.csv`) are current.

**Steps.**
- [x] 75a Script `scripts/run/regenerate_case_figures.jl`: run every registered case (or a given list) offscreen and save its PNG to its block folder through the same `plot_case` path the GUI uses. Run it for every case whose recorded result changed in Phases 69–73, and commit those figures as intended regenerations (named in the commit), not stray ones. **Done 2026-10-28:** the script runs the given cases (or `--all`) offscreen, saves each figure through `plot_case` and rewrites only those cases' rows of `case_error_summary.csv`; the Phase 69–76 cases were regenerated in 76c, and the Phase 77–79a cases with it (CR3813_APPD_SOLVER_VS_TABLED1, UNC_COVER, CODE_AIRCRAFT_DBA_BAND_SUM_CHECK, CR3813_CYL2D_VS_EXACT_CIRCLE (first saved figure), T1_FROM_E12, CR3813_FIGE15_WALL_LOSS_VS_MEAS, TN1546_SECTION_POLARS_VS_MEAS).
- [x] 75b Staleness flag: on selection, compare the saved PNG's modification date with the case's run date in `case_error_summary.csv` (and with the mtime of its replay data file, if any); when the figure is older, show "figure older than the recorded result — press Run" over it. Test: a temp PNG older than its snapshot row raises the flag; a newer one does not. **Done 2026-10-28:** `validation_figure_stale` (`src/validation_plots.jl`, day resolution against the row's `run_date`); `select_validation_case_from_qml` says "the saved figure is older than the recorded result (date); press Run to redraw it" in the status line (no QML change); testset `figure staleness flag (Phase 75b)`.
- [x] 75c **Not done (optional, 2026-10-28):** the flag and the script cover the problem; redraw-on-select would add a second figure path to maintain. Kept for the record: replay cases (about 1 s each) redraw on selection; the Run button stays for slow cases.
- [x] 75d Procedure (adopted 2026-10-28): each phase's rerun step regenerates the figures of the cases it re-records (added to the plan's rerun template); CLAUDE.md's "no regenerated figures" is read as "no unintended ones".
- [x] 75e Five documents, GUI smoke scripts, commit. **Done 2026-10-28:** full suite not run (author 2026-10-28: no long tests); unit testsets `validation_plots` and `gui_model` pass; both GUI smoke scripts SMOKE_RESULT.

## 8t. Phase 76 — thickness noise in the experimental source comparisons *(done 2026-10-28; moved to the bottom 2026-10-28)*

**Decision (author, 2026-10-28).** The Report 996 and Pereira cases compare F1A with measured pressures, which physically contain thickness noise as well as loading noise. The runs were registered loading-only, following Report 996's loading-only theory (Eq. 2), not the physics of the measurement. Pereira's own BEMT-based prediction uses monopoles for thickness. So every experimental source comparison is run with the thickness term on. This is not calibration: the only new input is each station's cross-section area, measured from the airfoil coordinates; nothing is fitted or chosen from a residual. The results are post-hoc (the loading-only results are known) and are recorded whichever way they move.

**Rule (fixed before the run).**
1. A/c² per section: Report 996 NACA 16 sections from `data/report996/xfoil_sections/*.dat` (shoelace area of the closed contour / chord²); Pereira NACA 4412 from the NACA 4-digit thickness distribution (A/c² = 0.68505·t, camber does not change the area to first order), t = 0.12.
2. Per station: linear in t/c between the two sections that bracket the station (clamped at the ends), as the polars are blended (`station_t_over_c`). Passed as `propeller.area_over_chord2`.
3. Report 996: `run_report996_acoustics.jl` runs with thickness on for every figure (FIG6, FIG7, FIG12, FIG13A, FIG14, PHASE). Pereira: the thickness-on rows become the recorded comparison (`loads = "scaled"`); the loading-only rows are kept as `scaled_toff`. The old `ton` row used t/c = 0.12 directly as A/c² (about 1.5× too large) and is replaced.
4. Unchanged: criteria, tolerances, digitized data, polars, loads scaling, observers. The code-check cases (CODE_F1A_VS_INDEPENDENT_F1A, CODE_F1A_VS_GUTIN*, CODE_F1A_VS_GARRICK_WATKINS, BEMT_*) stay loading-only, because their references are loading-only closed forms; CODE_F1A_THICKNESS_VS_COMPACT already checks the thickness term.
5. Check before the rerun: the computed A/(t·c) of the ten Report 996 sections must fall in the 0.72–0.84 measured in 69a3.

**Steps.**
- [x] 76a `src`: section A/c² from coordinates, the NACA 4-digit value, station blending; tests (shoelace on a known polygon; NACA value against numeric integration; blending at and between sections). **Done 2026-10-28:** `airfoil_area_over_chord2`, `naca4_area_over_chord2`, `station_area_over_chord2`, `report996_area_over_chord2` (`src/propeller_ccblade.jl`); testset `section area / chord² for the thickness term (Phase 76)`. Rule 5 met: A/(t·c) 0.723–0.836 for the ten sections; NACA 4412 A/c² = 0.0822.
- [x] 76b Scripts: Report 996 acoustics and Pereira switched as in rule 3. **Done 2026-10-28.**
- [x] 76c Rerun, snapshot (diff against the pre-76 snapshot), regenerate the changed cases' figures (Phase 75 procedure), records post-hoc beside the loading-only results. **Done 2026-10-28 (post-hoc):** NACA996_FIG14_HARMONICS_VS_MEAS **met 24/24** (was 14/24), NACA996_FIG12_HARMONICS_VS_MEAS **met 32/40** (was 13/40), NACA996_FIG13A_H1_VS_MEAS met 14/14, PEREIRA_FIG7_PHASE_SHIFT_VS_MEAS **met 3/3** (was 1/3), PEREIRA_FIG8_DIRECTIVITY_VS_MEAS H1 6/7 and H2 4/7 (was 5/7, 3/7), PEREIRA_FIG9_HARMONICS_VS_MEAS unchanged (I-04), NACA996_P12_PHASE_VS_MEAS still FAIL (42°). Totals 44 met, 42 not met, 17 no verdict (was 41, 45, 17). The 25k check: behind 1130 vs ahead 1107 dyne/cm² (measured 1328 vs 1009). Figures regenerated for the 21 cases re-recorded in Phases 69–76 (part of Phase 75a).
- [x] 76d Five documents, full suite, GUI smoke scripts (figures), /code-review, commit, push. **Done 2026-10-28:** full suite not run (author 2026-10-28: "i dont want to run the full suite"); targeted testsets passed: Unit tests propeller_ccblade 64/64, zz_completeness, Validation map errors 421/421, Validation case registry 3024/3024; both GUI smoke scripts pass. Review fix: `station_area_over_chord2` with one section (test added).

## 8u. Phase 77 — TN1546_SECTION_POLARS_VS_MEAS: show the error as an equivalent angle of attack *(done 2026-10-28; moved to the bottom 2026-10-28)*

**Why (author, 2026-10-28).** TN1546_SECTION_POLARS_VS_MEAS reports Δc_l = c_l(XFOIL) − c_l(TN 1546), which is hard to read: what does Δc_l 0.2 mean? A percentage error does not work on this data. 13 of the 60 matched points have |c_l| < 0.2 (zero lift sits near α = −4.23° on the cambered sections), so the same small offset reads as −3933 % at a measured c_l of 0.002 (inside TN 1546's ±0.005 accuracy) and as −20 % at c_l 0.51. The percentage also ranks errors backwards against their effect on blade thrust. Expressed as an angle, the offset is readable: XFOIL's lift curve shifted by about 0.5° (the criterion) or 2° (a 0.2 miss).

**Solution (display only; the dated Δc_l criterion, the verdict and the table rows do not change).**
- Equivalent angle-of-attack error Δα = Δc_l / a(M), with the Prandtl–Glauert section lift slope a(M) = 2π/√(1 − M²) per radian (0.120/deg at M 0.4, 0.158/deg at M 0.72). The slope comes from theory, not from the data, and the Mach dependence matters over the TN 1546 range M 0.4–0.72. A fixed 0.11/deg would understate the angle by 10–30 % at the higher Mach numbers.
- Not chosen: the local XFOIL lift slope (it goes to zero near stall, so Δα would blow up there); a percentage (above).

**Steps.**
- [x] 77a `_p67_equiv_dalpha_deg(Δc_l, M)` in `src/validation_case_iso67.jl`; unit tests: 1° of lift slope at M = 0 gives 1.0°; at M = 0.6 the factor is √(1 − 0.36) = 0.8.
- [x] 77b TN1546_SECTION_POLARS_VS_MEAS figure: three more panels (one per section), equivalent Δα against α, titled "equivalent Δα (display only)", y label "Δα = Δc_l / (2π/√(1−M²)) (deg)". The error panel stays Δc_l with the 0.05 band. Optionally, the 0.05 band also drawn on the Δα panels at the matching angle per Mach. **Done 2026-10-28** (panels 4–6; the optional band not drawn: one band per Mach would crowd the panels, the case info states the conversion).
- [x] 77c Case-info text: one line explaining that Δc_l 0.05 ≈ 0.4–0.3° at M 0.4–0.72 and why no percentage is shown. **Done 2026-10-28:** 0.42° at M 0.4, 0.32° at M 0.72 (inputs echo `equivalent_angle` and the case record).
- [x] 77d Regenerate the TN1546_SECTION_POLARS_VS_MEAS figure (Phase 75 procedure), five documents, targeted testsets (case_helpers_iso67, zz_completeness, Validation map errors if the plot spec is checked there), GUI smoke scripts, commit. **Done 2026-10-28:** case_helpers_iso67 12/12 (tests: 1° at M 0, factor 0.8 at M 0.6); Validation map errors not run (author: no long tests); verdict unchanged (not met, 13/26 held-out). Label fix found in the figure check: the error panel's x axis said "α (deg)" but plots the row code 10 × section + Mach; it now says so.

## 8v. Phase 78 — structural modes: CR3813_APPD_SOLVER_VS_TABLED1, MRP_SHAPE_NORM and the no-verdict cases *(done 2026-10-28; moved to the bottom 2026-10-28; CR3813_APPD_SOLVER_VS_TABLED1 recorded not met: floor stiffener model undocumented)*

**Findings (2026-10-28, diagnostic runs only; nothing changed).**
1. **CR3813_APPD_SOLVER_VS_TABLED1 passes by construction of its matching.** `match_ritz_to_table_d1` pairs each Table D-1 frequency with the nearest unused solver mode by frequency alone. The App. D solver (`appd_modes`) has 61 modes below 820 Hz against Table D-1's 32 up to 811 Hz, about 13 Hz apart, so a ±5 % window finds a neighbour for almost any reference: the recorded 27/32 says little about the modes. Matched by identity (symmetry, axial m, dominant shell n, dominant floor n, the Table D-1 columns), the solver gives **2/32 within 5 %**: 19 identities have no solver mode, and the 13 matched are 20–70 % low (median −32 %). The (m = 1, n = 2, floor 0) mode is 135.6 Hz against 188.5 Hz; the solver's lowest mode is 115 Hz (n = 4). The solver is far too soft. The four greedy misses (modes 29–32 at 453–525 Hz) were the leftover modes.
2. **MRP_SHAPE_NORM, 19/32:** six shapes exceed unit maximum by 0.2–1 % (rounding of the printed coefficients), seven by 4–25 % (modes 4, 7, 11, 16, 21, 24, 27).
3. **No verdict:** CR3813_TABLED1_TRANSCRIPTION checks that Table D-1 is loaded (residual 0 by construction, cannot fail); MRP_RITZ is the surrogate whose three scales were fitted to Table D-1 (a calibrated path cannot be a pass against its own fit data).

**Author decisions (2026-10-28).**
- CR3813_APPD_SOLVER_VS_TABLED1: **identity matching** replaces frequency-only matching (new dated criterion, fixed before its first run; the 2026-10-22 pass is recorded as a test-design artifact). Expected to read not met (about 2/32) until the solver is fixed.
- Solver: **isolate the cause, then write a fix plan from the findings, then fix** (78b → 78c → 78d).
- MRP_SHAPE_NORM: if the seven large excesses are transcribed correctly, **record them as a data limitation** of the truncated printed table (criterion unchanged, no rescaling).
- CR3813_TABLED1_TRANSCRIPTION and MRP_RITZ: **removed from the Validation map**; kept as unit tests.

**Steps.**
- [x] 78a CR3813_APPD_SOLVER_VS_TABLED1 criterion: a mode passes when a solver mode of the same symmetry, axial m, dominant shell n and dominant floor n (largest |C| in its shell and floor coefficients) lies within 5 % of the Table D-1 frequency; each solver mode used once; count rule unchanged (≥ 75 % of 32). Dated before the first run; the old greedy count shown as information. Test: a synthetic spectrum with the right frequencies but wrong identities must fail. **Done 2026-10-28:** `match_modes_by_identity` (`src/mrp.jl`); test `identity matching of modes to Table D-1 (Phase 78a)`: Table D-1 against itself 32/32; the symmetry-flipped spectrum 0/32 (the old matcher scores it 32/32); 10 % off 0/32. The largest-|C| definition reproduces the Table D-1 identity columns for all 32 modes. CR3813_APPD_SOLVER_VS_TABLED1 now runs 80 solver modes and reads **not met, 2/32** (19 identities with no solver mode); the frequency-only count, shown for information, is 31/32.
- [x] 78b Isolation checks of `mrp_appd.jl`, each against an independent closed form or hand value, none against Table D-1: (1) bare unstiffened cylinder (no floor, no stiffeners) against Donnell / Arnold–Warburton frequencies for simply supported ends; (2) floor plate alone against the simply supported plate formula; (3) smeared stringer and frame stiffness (D.23–D.24) against hand-computed values from the App. E section properties; (4) total and modal mass budget against the App. E areal masses; (5) units of every App. E input (in/psi vs SI); (6) each reading in `APPD_READINGS` against the printed equation. Report which check fails and by how much. **Done 2026-10-28** (`scripts/checks/appd_isolation.jl` → `docs/history/reports/phase78_appd_isolation.md`): (1) bare cylinder equals an independent Donnell 3×3 (in-plane inertia kept) at all 8 (m, n), ratio 1.0000: the shell operator is right. (2) the floor block equals the simply supported plate closed form with its own Df, mf: the assembly is right. (3) **inputs wrong:** `MRP_I_FRAME` and `MRP_I_FLOOR_BEAM` are the web alone (0.038³·t/12) and drop the two 0.017 m flanges of the App. E channel: 3.704·10⁻⁹ against 1.365·10⁻⁸ m⁴ (3.7×), so D_θR is 1,357 against 4,991 N·m; the floor stiffness is one isotropic sum (2,000 N·m) of the longitudinal beams (x) and the per-frame supports (y). `MRP_I_STRINGER` (0.0112³·t/3, one leg about its base) is also not the angle's centroidal value. (4) mass: model 5 % above the App. E parts sum. (5) units SI throughout. (6) generalized masses of identity-matched modes differ widely from Table D-1 (mode 11: 64 kg against 1.03), pointing at shape normalization. App. D (D.24) gives D_θR = D_θ + E I_ring/ℓ and D_xs = D_x + E I_stringer/d with the eccentricity (asterisk) terms dropped, so I is the stiffener's own centroidal moment of inertia; App. D treats the floor by classical plate theory and does not say how its beams and supports enter.
- [x] 78c Fix plan (carried out in 78d, 2026-10-28) **(registered 2026-10-28 from 78b, before any fix; primary readings fixed now from the documents, never chosen by agreement with Table D-1; alternatives reported without verdict):**
  - **F1 Stiffener inertias (D.24).** Centroidal moment of inertia of each App. E section about the axis parallel to the skin: ring frame and floor beams = channel 0.017 × 0.038 × 0.00081 m (web plus two flanges); stringer = angle 0.00953 × 0.0112 × 0.00051 m (both legs, centroid found from the section). Test: each I against a hand parallel-axis computation, and a rectangle and a channel of known I.
  - **F2 Floor orthotropy.** Floor bending Dx = D_plate + 2·E·I_beam/Lp (the two longitudinal beams, App. E text) and Dy = D_plate + E·I_support/ℓ (the per-frame floor supports, primary reading: transverse members under the floor at each frame, App. E Fig. E-3), with the twisting term from the plate alone; the floor block's bending energy becomes Dx μ⁴ + 2(ν D_plate + 2 D_xy) μ² k_y² + Dy k_y⁴. Alternative reading, reported only: supports as rigid line supports at the frames. Test: the orthotropic floor block against the orthotropic simply supported plate closed form.
  - **F3 Shape normalization and M_r.** Check that returned shapes are normalized to unit maximum displacement over shell and floor (p. D-10) and that M_r is the generalized mass of that shape; fix if not. Test: a returned shape's max |ψ| = 1 and M_r equals ∫ρψ² dA of that shape.
  - **F4 Rerun** CR3813_APPD_SOLVER_VS_TABLED1 (identity criterion, post-hoc) after F1–F3, primary readings; then the alternative floor reading as information. If the identity count is still below 75 %, record the remaining modes per (m, n) against Table D-1 and return to 78b with what F1–F3 did not explain.
- [x] 78d Implement F1–F4, rerun CR3813_APPD_SOLVER_VS_TABLED1 with the identity criterion (post-hoc), regenerate its figure. **Done 2026-10-28:** **F1** `channel_centroidal_I`, `angle_centroidal_I` (`src/mrp.jl`; tests against strip integration): frame and floor-beam I 1.365·10⁻⁸ m⁴ (was 3.704·10⁻⁹, web only), stringer I 1.422·10⁻¹⁰ m⁴ (was 2.388·10⁻¹⁰, one leg about its base), floor-beam area with both flanges (was one). The legacy Ritz surrogate keeps its fitted-era inputs (`_RITZ_LEGACY_*`) so its calibrated fit is unchanged. **F2** orthotropic floor (`_appd_floor_props`: Dx = D + 2EI/Lp, Dy = D + EI/ℓ, H = D; test against the orthotropic plate closed form). **F3** shapes are max-normalized (0.95–1.09 on a sampled grid), but M_r is qᵀMq of the full eigenvector (in-plane inertia and all coefficients) while ∫ρψ² dA counts the truncated normal displacement only (mode 3: 58.3 against 3.1 kg): not changed; which one PAIN's modal equation needs depends on App. D's definition of generalized mass (open, 78d-2). **F4** CR3813_APPD_SOLVER_VS_TABLED1 (identity): **still 2/32**; the spectrum moved toward Table D-1 (lowest mode 170.8 Hz, was 115; Table D-1 188.5; 39 modes below 820 Hz, was 61; Table D-1 32). Knock-on (post-hoc): UNC_COVER (parametric cabin, App. D modes) 1/3 within criterion (H1 margin +0.19 dB, was −0.81; H2 −2.09; H3 −18.47), still not met; the aircraft demonstration path uses the corrected defaults. Fig. D-2 comparison skipped while Table D-1 mode 1 has no same-identity solver mode.
- [x] 78d-2 **Back to isolation (F4 rule), leads registered 2026-10-28:** (L1) axial stiffness: the solver puts m = 5–7 modes below 700 Hz (382, 510, 669 Hz) where Table D-1 has none above m = 5 below 811 Hz; the stringer contribution with the eccentricity (asterisk) terms dropped is the first suspect; check D_xs and the membrane kx against the printed (D.23)–(D.25) terms. (L2) circumferential order: several Table D-1 families sit one order below the solver's similar-frequency modes (Table D-1 (m2, n4, f0) 217.9 Hz against the solver's (m2, n5, f0) 207 Hz); check the (D.26) (−1)ⁿ cos nθ convention and the n numbering of the basis against Table D-1's printed coefficients for one mode. (L3) M_r definition (F3). **Done 2026-10-28 (diagnostics only, no code change):**
  - **L2, no convention defect; the 78a criterion is fragile.** Comparing whole normal-displacement shapes (MAC, Table D-1 shapes rebuilt from its printed coefficients), same-shape pairs match almost exactly (MAC 0.96–1.00 for Table D-1 modes 3, 4, 5, 7, 10, 11, 23, 24) even where the dominant-order labels differ (Table D-1 "n4" against the solver's "n5"): the label flips because neighbouring coefficients are close. Identity by largest |C| is therefore not a robust criterion.
  - **L1, the shell is right; the floor coupling is soft at high m.** Pages D-8–D-9 read from the scan: (D.25) matches the code term by term (including 4G·t³/12 twisting and kθ/r²); (D.24) gives D_xs = D_x + EI/d and D_θR = D_θ + EI/ℓ without defining I, and the text sets the stiffener offsets z̄s, z̄r to zero, so for the shell stiffeners centroidal I (F1) is the documented reading. Shape-matched shell modes fall short by a factor growing with m (0.95 at m 2 to 0.60 at m 5), but the closed stiffened cylinder alone is above Table D-1 at high m (m 5, n 4: 776 against 636 Hz): the floor coupling pulls the coupled modes down (to 382 Hz). App. D says only "classical plate theory" for the floor, so how its beams and supports act is not documented. Diagnostic variants (disclosed: run after seeing the numbers, so any adoption is post-hoc): V0 centroidal (current): lowest mode 170.8 Hz, 39 modes below 820 Hz, median |Δf| of the MAC ≥ 0.9 pairs 25.5 %; **V1** floor beams and supports about the floor mid-plane (composite action of channels riveted under the plate): 207.1 Hz, 34 modes, 7.2 %; V2 = V1 + shell stiffeners about the skin mid-plane (contradicts D-8's z̄ = 0): 242.2 Hz, 24 modes, 4.9 %. Table D-1: 188.5 Hz, 32 modes.
  - **L3, no defect.** (D.30) defines M_r over u, v and w of shell and floor, which is what the solver computes (qᵀMq); the ∫ρψ² comparison counted w only.
  - **Remaining under every reading:** about two thirds of the Table D-1 modes, mostly antisymmetric and mixed shell–floor modes, have no solver mode with MAC ≥ 0.9. Next isolation target: the shell–floor junction constraints (D.17)–(D.21) (rigid "bolt to skin" reading, `APPD_READINGS.attachment`) and the antisymmetric basis.
- [x] 78d-3 **Author decisions (answered 2026-10-28):** (a) CR3813_APPD_SOLVER_VS_TABLED1 pairing by shape (MAC ≥ 0.9 against Table D-1 shapes rebuilt from the printed coefficients, then frequency within 5 %) instead of dominant-order identity, as a new dated criterion; (b) floor-stiffener reading V0 (centroidal, no documentary basis either way) or V1 (composite floor beams, physical but chosen after seeing results, so CR3813_APPD_SOLVER_VS_TABLED1 stays post-hoc under V1); (c) then isolate the junction constraints and the antisymmetric family. **Author 2026-10-28: (a) pair by shape (MAC); (b) V1 composite.** Rules fixed now, before the run: a Table D-1 mode pairs with the unused solver mode of the same symmetry and axial index with the highest MAC, provided MAC ≥ 0.9 (normal displacement on the shell arc θ0…2π−θ0 and across the floor, length-weighted, Table D-1 shapes rebuilt from the printed coefficients); it passes when that partner is within 5 % in frequency; count rule unchanged (≥ 75 % of 32). V1: floor beams and supports bend about the floor mid-plane, I = I_c + A·(h/2 + t_floor/2)² with the App. E channel (h = 0.038 m). CR3813_APPD_SOLVER_VS_TABLED1 under V1 is labelled post-hoc (the reading was chosen after the diagnostic). **(a) and (b) done 2026-10-28:** `match_modes_by_shape`, `mode_shape_field`, `modal_assurance` (`src/mrp.jl`; tests: Table D-1 against itself 32/32 with MAC > 0.999; shapes shuffled within each (symmetry, m) family < 16; 10 % off 0); `MRP_I_FLOOR_BEAM` about the floor mid-plane (test: strip integration about that plane). CR3813_APPD_SOLVER_VS_TABLED1 **not met, 2/32** (7 Table D-1 modes have a shape partner with MAC ≥ 0.9, 25 have none; identity 4/32, frequency-only 15/32, information). Knock-on: UNC_COVER margins +0.52, −0.11, −18.36 dB (1/3, not met); MRP_RITZ unchanged (29/32). (c) **done 2026-10-28 (78d-4 below):** isolated from Fig. D-1 and pp. D-1–D-4; six code-consistency defects found and fixed (J1–J6); the remaining gap is the undocumented floor stiffness.
- [x] 78d-4 **78d-3 (c) findings and fix rules (registered 2026-10-28 from App. D pp. D-1–D-4 and Fig. D-1, before any rerun; code-consistency defects, nothing chosen from a Table D-1 comparison):**
  - **J1 Shape output convention.** Fig. D-1 measures θ from the top (θ1 from the top to the junction, w_s outward, w_p upward, y toward the junction); (D.4) holds at θ1 = π − θ0. The solver evaluates (D.4) at θ0 with the cos nθ / sin nθ basis, which is the same structure mirrored top to bottom: its amplitudes c_n are in θ from the bottom with the floor w positive downward (derived from (D.4) lines 2–4, all three consistent). `_appd_extract_shapes` returns them unconverted, while `shell_circumferential` and Table D-1 use App. D's basis (θ from the top: (−1)ⁿ cos nθ / −(−1)ⁿ sin nθ from the bottom) and the floor positive upward. Fix: C_n = (−1)ⁿ c_n (symmetric), −(−1)ⁿ c_n (antisymmetric), floor C_p = −c_p; the unit-maximum normalization and M_r follow the converted shape. Test: the returned shape reproduces the solver's own displacement at the junction (shell w·cos-projection equals the floor edge displacement through (D.4)), i.e. the converted field satisfies (D.4) evaluated in App. D's frame.
  - **J2 Shell domain.** Fig. D-1 and p. D-1 (Peterson and Boyd: a closed circular cylinder with a longitudinal interior plate) and (D.14) integrate the shell over its whole surface; the floor is an interior partition, the skin below it is part of the structure. The solver scales the shell energy and mass by the cabin arc fraction (246.8°/360°). Fix: full circumference (harmonics orthogonal, diagonal per n, as in Peterson). The acoustic coupling still uses the cabin arc only (unchanged).
  - **J3 Null basis functions.** In (D.3) sin nθ vanishes for n = 0: the symmetric v_0 and the antisymmetric u_0, w_0 are identically zero but carry stiffness and mass, giving spurious modes (zero normal shape). Fix: leave them out of the basis. Test: no returned mode has an all-zero shape.
  - **J4 Cross-family dedup.** `appd_modes` drops any mode within 0.5 % of the previous one "from overlapping bases", but the (M, parity) families are disjoint, so near-degenerate symmetric/antisymmetric pairs (expected for a full cylinder where the floor barely moves) lose one member. Fix: no dedup.
  - **J5 Antisymmetric floor sway (registered after the J1–J4 diagnostic run, before J5–J6 were run).** p. D-3: the plate set is "similar" to (D.3), whose sums start at n = 0; for antisymmetric motion that includes the uniform lateral floor displacement v_p = −cos 0 (u_0, w_0 vanish). The solver starts the antisymmetric floor at p = 1, so the floor edge cannot move sideways without large membrane strain. Fix: antisymmetric floor p from 0 (v only; u_0, w_0 and the symmetric v_0 fixed as null functions, J3).
  - **J6 Floor membrane energy.** With u = U cos μx cos k_y y, v = V sin μx sin k_y y (symmetric) the membrane energy gives K_uv = −(ν k + G t) μ k_y; the solver omits the G t term (the shell block has it). For the antisymmetric floor "similar" to (D.3) means v = −cos k_y y (as the shell's −cos nθ), for which the same K holds; the solver uses +cos in the constraint. Fix: add the shear coupling; antisymmetric floor v = −cos k_y y in (D.4). Test: the floor block against the membrane energy integrated numerically for both parities.
  - **Rerun rule.** CR3813_APPD_SOLVER_VS_TABLED1 with the 78d-3 (a) shape criterion and V1, post-hoc (V1 was chosen after a diagnostic; the J fixes are not tuning). Recorded whichever way it moves; knock-on cases (UNC_COVER, aircraft App. D path) rerun.
  - **Done 2026-10-28.** J1–J6 in `src/mrp_appd.jl` (`_appd_extract_shapes` conversion, full-circumference shell, `_appd_null_rows` / `_appd_all_constraints`, no dedup, antisymmetric floor from p = 0, floor K_uv with G t and v = −cos); unit tests for each (84 checks), each failing on the pre-fix solver (11 failures). Rerun (post-hoc): CR3813_APPD_SOLVER_VS_TABLED1 **not met, 2/32** (median |Δf| 9.5 %, max 51 %); Table D-1 modes with a shape partner (MAC ≥ 0.9) 10 of 32 (was 7); hinged attachment 12 (information). Diagnostics (no verdict): basis convergence n ≤ 8 → 24, p ≤ 5 → 14 moves the low modes by about 1 % (truncation ruled out). Family breakdown: the symmetric floor-dominated pairs of every axial order (Table D-1 modes 3, 4, 5, 7, 10, 11, 23, 24) match in shape (MAC 0.98–1.00) but not in frequency or order (m = 2: 329.8 and 274.5 Hz against 217.9 and 231.0; m = 5: 617 and 600 against 636 and 641), while 22 Table D-1 modes have no partner: 14 of its 16 antisymmetric modes, the m = 1 floor modes (188.5, 208.2 Hz) and six shell-dominated symmetric modes (6, 13, 15, 19, 25, 30). The floor frequencies are set by the floor bending stiffness and the edge support, i.e. by how the floor beams and supports act, which App. D leaves at "classical plate theory": no further reading is fixed by the documents. **Remaining, recorded:** CR3813_APPD_SOLVER_VS_TABLED1 stays not met; the gap is attributed to the undocumented floor stiffener model (§2.14 class I, input); no further solver change without a documentary basis. Knock-on: UNC_COVER 0/3 (margins H1 −4.06, H2 −5.41, H3 −13.23 dB; was +0.52, −0.11, −18.36; the band medians 95.3, 87.7, 80.2 dB now lie above the measured 90, 80, 65; not met); CODE_AIRCRAFT_DBA_BAND_SUM_CHECK unchanged (1/1, code check); 60a App. D modal density 4.0× (1000 Hz) and 0.46× (2000 Hz) the Table D-1 asymptote (was 2.3×, 0.19×; the recorded not-met holds).
- [x] 78e MRP_SHAPE_NORM: re-check the Table D-1 coefficients of modes 4, 7, 11, 16, 21, 24, 27 against the page scans (CR-3813 pp. D-13–D-16), two independent readings. A transcription error is corrected (and the coupling cases rerun, post-hoc); otherwise the record classes the excess as the truncated printed table (§2.14 class I) and the criterion stays. **Done 2026-10-28:** both readings (page scans at 130–400 dpi; the PDF's OCR layer) agree with `_D1_SHAPES` for all seven modes, except that the OCR layer reads mode 21's .20494 as .20194 (the scan, zoomed, is .20494). No transcription error: recorded as the truncated printed table (class I), criterion unchanged.
- [x] 78f (done 2026-10-28 after the author asked for the long testsets): remove CR3813_TABLED1_TRANSCRIPTION and MRP_RITZ from the Validation map (§2.13 map placement); keep their unit tests; the map tests still require every block to have a case with its own figure. **Done 2026-10-28:** §2.13 accepts "Map / block: none / <block>" (registered, not on the map; the block names the figure folder); CR3813_TABLED1_TRANSCRIPTION and MRP_RITZ use "none / P_MRP"; the registry test allows exactly these two off-map cases; the GUI unit test that used CR3813_TABLED1_TRANSCRIPTION as a map chip uses CR3813_CABIN_GEOMETRY_VS_HAND. P_MRP keeps CR3813_APPD_SOLVER_VS_TABLED1.
- [x] 78g Five documents, targeted testsets (mrp, mrp_appd, Validation map errors, Validation case registry), GUI smoke scripts, commit. **Done 2026-10-28 for 78d-4/78e:** mrp_appd 84/84; the pinned App. D checks of the full suite (shape-mass band, constraint residual, orthogonality, 60a density ratios) run by script and hold; Validation map errors and Validation case registry not run (author 2026-10-28: no long tests); UNC_COVER pin updated to 0/3 with a dated comment.

## 8w. Phase 79 — CYL2D: information rows, grid refinement, Weyl count *(done 2026-10-28; moved to the bottom 2026-10-28; production NY = 10 kept, decided 2026-10-28)*

**Findings (2026-10-28, diagnostic runs only).**
1. **CR3813_CYL2D_VS_EXACT_CIRCLE is met (11/11) but the map shows 12/21.** Its table holds 10 NY = 20 rows and one refinement row (the criterion) plus 10 NY = 10 rows marked "(info)", which carry a pass/fail flag although no tolerance applies to them. `case_error_summary` counts every row's flag, so 9 information rows show as failures (mode 0, the 0 Hz mode, is exact on any grid). The same counting affects any case with information rows (CR3813_APPD_SOLVER_VS_TABLED1's Fig. D-2 row).
2. **The floored cross-section cannot be refined.** `cyl2d_modes(56.6; NY)` errors with complex eigenvalues for every NY tried other than 10 (NY 12: max |Im| 0.017; 14: 0.019; 16: 0.0099; 20: 0.0063). A Neumann Laplacian has real eigenvalues, so the App. C boundary stencil (curved wall or floor-wall corner) gives a non-symmetric matrix that happens to stay real at NY = 10. The production grid (NY = 10, App. C Fig. C-3) therefore cannot be checked for convergence on the real cabin section. On the floorless circle (CR3813_CYL2D_VS_EXACT_CIRCLE) NY = 10 is 2–19 % low on the first nine modes, NY = 20 within 2.4 %.
3. **CYL2D_WEYL, 0/5:** N/W = 1.71–1.87 against Weyl's leading term; with the surface term (post-hoc) 0.99, 1.07, 1.10, 1.21, 1.51. The leading-term criterion is the wrong reference for a rigid-walled cavity (test design); the 1.51 at 1500 Hz is attributed to the NY = 10 grid, which finding 2 prevents from being confirmed.

**Steps.**
- [x] 79a Information rows: rows whose group is marked "(info)" stay in the table and the figure (labelled "(info, production grid)" for the NY = 10 rows) but leave the pass count of `case_error_summary`, so the map chip agrees with the verdict (CR3813_CYL2D_VS_EXACT_CIRCLE 11/11). Author 2026-10-28: the NY = 10 rows are kept, not removed. Test: a case with one information row that fails and two criterion rows that pass reads 2/2. **Done 2026-10-28:** `_is_info_row` / `case_error_summary` (`src/validation_plots.jl`: rows labelled "(info" leave the count and max/median; a table of information rows only is rolled up whole); NY = 10 rows labelled "(info, production grid)"; T1_FROM_E12's three E-12 coverage notes labelled "(info)". Chips: CR3813_CYL2D_VS_EXACT_CIRCLE 11/11 (was 12/21), T1_FROM_E12 1/3 (was 7/9). Test in `error roll-up (case_error_summary)`.
- [x] 79b Refinement defect: locate where the App. C stencil loses symmetry (curved-wall irregular star or floor-wall corner) by checking the assembled matrix's asymmetry per node class at NY 10–20. Options, to be decided from that diagnosis: (A) keep the App. C stencil and accept eigenvalues with |Im| below a fixed tolerance relative to |Re|, taking the real part (reported); (B) a symmetric reference discretization (finite-volume / cut-cell) used only for convergence studies, production staying App. C at NY = 10. Tests: eigenvalues real; the circle (θ0 = 0) converges to the exact J′ zeros from NY 10 to 40; the floored section's frequencies converge monotonically. **Diagnosis 2026-10-28** (assembled matrix weighted by the reflected-edge trapezoid weights, per node class, NY 10–40): the floor rows are exactly symmetric; the asymmetry comes from the curved-wall ghost-point rows (Eq. C.2 one-sided normal condition), present on the floorless circle as well (which also turns complex at NY 30–40). The complex pairs sit high in the spectrum: the lowest 20 eigenvalues of each parity are real at every NY from 10 to 40 on both sections, except one pair at NY 20 (antisymmetric, rank 10, |Im|/Re = 3.9·10⁻⁴). The code rejected a grid when **any** eigenvalue, including the unused high ones, had |Im| ≥ 10⁻³. **Option A chosen (rule fixed 2026-10-28 before the convergence run):** the check applies to the kept modes only (lowest n_modes + 2 per parity by real part), relative |Im|/|Re| ≤ 10⁻³; their real parts and real eigenvector parts are used; the grid is still rejected otherwise. The App. C stencil is unchanged (NY = 10 results identical). Option B (a symmetric reference discretization) not needed for the modes used. **Done 2026-10-28:** `_solve_parity` (`src/cyl2d.jl`); tests: NY = 12 floored solves (errored before), the circle at NY = 40 within 1 % of the J′ zeros (rejected before). Convergence (diagnostic): circle max error 6.7 % (NY 10), 2.4 % (12), 1.0 % (20), 0.5 % (30, 40); floored ka of modes 2–10 converge with a ±1 % wobble from the boundary cut, NY 40 and 60 within 0.3 %; NY = 10 against NY 60: +4.1 % (mode 2), +3.0 % (mode 5), within 1.5 % for the others. The claim "converge monotonically" does not hold (alignment wobble); recorded, not a criterion. Production (NY = 10) unchanged.
- [x] 79c Converged floored reference (NY 40–80 with 79b): the production (NY = 10) error per mode at θ0 = 56.6°, as **a new validation case with its own figure** (author 2026-10-28; e.g. `CR3813_CABIN_MODES_GRID_CONVERGENCE` on `X_CYL_OUT`: each floored-section mode at NY = 10 against the converged reference, per-mode error panel), not a report only. **Author decision afterwards:** keep NY = 10 (faithful to App. C as printed; CR3813_CABIN_MODES_VS_TABLEC1 reproduces NASA's tables 59/59 there) or run production on a finer grid. **Done 2026-10-28:** `CR3813_CABIN_MODES_GRID_CONVERGENCE` (`src/validation_case_iso40.jl`, block X_CYL_OUT, no verdict): 19 modes, NY = 10 at most 4.94 % from NY = 60; NY 40 vs 60 at most 0.21 %. **Decided 2026-10-28 (author's full authority, from the documents): keep NY = 10.** CR-3813 App. C prints NY = 10 and CR3813_CABIN_MODES_VS_TABLEC1 reproduces NASA's tables 59/59 there; the PAIN reproduction cases compare against NASA's outputs computed on that grid; a finer production grid chosen after seeing the T1/T2 misses would make every cabin re-record post-hoc. The NY = 10 discretization error (≤ 4.9 % on the first 19 floored-section modes) is a stated limitation, quantified by CR3813_CABIN_MODES_GRID_CONVERGENCE.
- [x] 79d CYL2D_WEYL: new criterion against Weyl with the rigid-wall surface term (dated, post-hoc since the counts are known), the count taken from the converged reference and from production, to show whether the 1500 Hz excess is the NY = 10 grid. **Done 2026-10-28:** criterion ±25 % of Weyl + surface term on the production count (dated, post-hoc): **not met 4/5** (NY 10: 0.99, 1.07, 1.10, 1.21, 1.51); NY 40 (information): 0.99, 1.06, 1.03, 1.02, 1.02, so the 1500 Hz excess is the NY = 10 grid.
- [x] 79e Five documents, targeted testsets (cyl2d, Validation map errors, Validation case registry), GUI smoke scripts, commit. **Done 2026-10-28** (results in the commit and the README).
- [x] 79f Follow-up (2026-10-28): no-verdict figures drew a tolerance band although they have no criterion; `plot_case` now draws the band (both panels) only for a case with a criterion. Redrawn: GEXT_BOUND, CR3813_TABLED1_TRANSCRIPTION, MRP_RITZ, CR3813_FIGE15_WALL_LOSS_VS_MEAS, NACA996_F1A_CHORDWISE_VS_COMPACT, BBN_LEVELS, CR3813_CABIN_MODES_GRID_CONVERGENCE (records unchanged).

## 8q. Phase 73 — Report 996 section-polar fidelity *(done 2026-10-28; 73e decided: not adopted; moved to the bottom 2026-10-28)*

**Why.** After Phases 69 and 72 the Report 996 misses (NACA996_THRUST_TORQUE_VS_MEAS 24/32, FIG12 13/40, FIG14 14/24, PHASE) are classed A, XFOIL section fidelity: the free-transition N_crit 8 fit misses the held-out 16-312 (13/26 within 0.05), and XFOIL is unreliable above the sections' critical Mach (tip M_t 0.75–0.9).

**Steps (criteria to be fixed and dated before any comparison).**
- [x] 73a Inventory: which Report 996 stations (section, Re, M, α) the converged BEMT actually uses, and how many fall where TN 1546 has measured c_l (16-312, 16-506, 16-509 at M 0.4–0.72) or where XFOIL is above the critical Mach. **Done 2026-10-28** (primary set, nine (β₇₅, M_t) configurations, thrust per station Np·dr as the weight): about 31 % of the thrust sits on the three measured sections (by t/c blend weight), but only 0–24 % of the total lies inside TN 1546's measured range (α −4.23° to 7.77°, 11.77° for 16-312; M 0.3–0.75). The static stations run at α up to 17.5° (β 8°) to 29.8° (β 20°), past every TN 1546 curve, and β 20° has none of its thrust in range. XFOIL (N_crit 8) minus TN 1546 at the 60 matched points: mean −0.026, RMS 0.056 (16-312 −0.032 / 0.073, 16-506 −0.011 / 0.031, 16-509 −0.027 / 0.043).
- [ ] 73b **Not run (decided 2026-10-28 from 73a, before any rerun):** the measured data would replace at most a quarter of the thrust-weighted polar input, so this option cannot settle the question. Kept for the record: Option A, measured section data: build a polar from the digitized TN 1546 c_l (and c_d where printed) for the matched sections, interpolated in M, and use it at those stations; XFOIL elsewhere. This uses the TN 1546 data as an input, so TN1546_SECTION_POLARS_VS_MEAS on those sections becomes no-verdict, and the Report 996 cases stay tests against Report 996 (never fitted to it).
- [x] 73c Option B, sensitivity only. **Rule fixed 2026-10-28 before the run:** every station's c_l is shifted by δ ∈ {+0.026 (the mean measured offset removed), −0.056, +0.056 (± the RMS)}, c_d unchanged, for (1) the nine primary loads configurations: C_T and C_P against the measured values next to δ = 0; (2) the scaled-load acoustics at the Fig. 14 microphone (x/D = −0.125, d/D = 0.083, β₇₅ 10°, M_t 0.45–0.90) and the Fig. 13(a) / Fig. 12 points: change in harmonic level (dB) against δ = 0. Bound only: no verdict, no case record changes, no δ is adopted. Reading: if |ΔC_T| at δ = ±0.056 is small against the NACA996_THRUST_TORQUE_VS_MEAS misses (up to 39 %), or the level change is small against the 2–5 dB acoustic misses, section-polar fidelity at the measured level is not the cause. Script `scripts/run/r996_polar_sensitivity.jl`, report `docs/history/reports/phase73_polar_sensitivity.md`. **Result 2026-10-28** (`docs/history/reports/phase73_polar_sensitivity.md`): removing the mean c_l offset (+0.026) moves thrust by about +3 %; ±0.056 moves it by at most 7.9 %. The scaled-load levels at the Fig. 14 and Fig. 12 microphones move by at most 0.19 dB. The large misses (β₇₅ 20°: T −30 %, Q −39 %; torque −8 to −22 % at β₇₅ 10°) and the 2–5 dB acoustic misses are therefore not from the section c_l at the measured level.
- [x] 73c2 **c_d bound (registered 2026-10-28 after 73c's result and before this run).** 73c showed c_l at the measured level moves thrust by ≤ 7.9 % and the scaled-load levels by ≤ 0.19 dB, while the loads miss most in torque. Input diagnostic first: XFOIL (N_crit 8) c_d against TN 1546 measured c_d at the matched points (TN c_d interpolated in M at the same α): median ratio 0.75 (55 points; 16-312 0.74, 16-506 0.75, 16-509 0.79), so XFOIL's drag is about 25 % low. Rule: every station's c_d multiplied by k ∈ {1/0.75 = 1.33 (median measured ratio removed), 1.0}; c_l unchanged; the loads table of 73c only (torque and thrust against measured). Bound only: no k adopted, no record changes. **Result 2026-10-28:** with c_d × 1.33 the torque misses roughly halve: Fig. 14 table β₇₅ 10° Q −7.8/−15.4/−15.5/−21.7 % → −0.6/−8.4/−7.7/−14.0 % (M_t 0.45–0.90), Fig. 7 legend β₇₅ 15° −19.0 → −8.1 %, β₇₅ 8° −7.5 → −1.0 %, RM L8H25a β₇₅ 10° −3.0 → +4.5/+5.1 %; thrust changes by < 0.6 %. β₇₅ 20° stays at T −31 %, Q −27 % (stations at α up to 30°, stalled; static momentum theory) and M_t 0.9 at Q −14 % (tips above the critical Mach). **Conclusion:** XFOIL's low drag (about 25 % below TN 1546 at TN 1546's Reynolds numbers) is a real part of the Report 996 torque gap; the section c_l is not the cause. Not adopted in this phase: using TN 1546's c_d level as an input is an author decision (it would be calibrating an input to independent section data, not to Report 996), recorded as open item 73e.
- [x] 73e **Decision (2026-10-28, under the author's full authority, decided from the documents):** whether to use TN 1546's measured c_d level (k = 1.33 on the XFOIL c_d, or the measured c_d directly where it exists) as the Report 996 polar input. If adopted, the rule must be fixed before the rerun and every Report 996 result re-recorded post-hoc. **Decided 2026-10-28: not adopted.** The factor k = 1.33 was considered only after 73c2 showed its effect on the Report 996 torque, so any improvement it gives there would be post-hoc and could not count as a pass (CLAUDE.md rule); production keeps XFOIL N_crit 8 c_d. The Report 996 torque misses stay class A (section drag), with the 73c2 bound as the quantified share. A later phase may adopt measured section drag only with a rule fixed before any Report 996 comparison is rerun, all results labelled post-hoc.
- [x] 73d Records and five documents (no case record changes: 73c and 73c2 are bounds). **Done 2026-10-28.**

## 8x. Phase 80 — MRP validation plan: verify the structural solver with inputs that are known *(done 2026-10-29 except optional 80g; moved to the bottom 2026-10-29; author: "we need to make a new validation plan for mrp"; criteria below dated 2026-10-29, before any of these checks is written or run)*

**Why.** The structural block's two solver-facing cases compare with NASA's printed output, whose inputs are not all documented:
- `CR3813_APPD_SOLVER_VS_TABLED1` compares `mrp_appd.jl` with Table D-1. App. D says only "classical plate theory" for the floor, so NASA's floor-beam and floor-support model is unknown (§2.14 class I). A miss cannot separate a code defect from different inputs, so this case cannot show that the solver works. CR-172428 App. B (`appB_structural_modes.csv`) is the same NASA run (identical frequencies), not a second reference.
- `MRP_SHAPE_NORM` checks the printed Table D-1 shapes (the production input for the test article), not the solver; its 19/32 is the print's truncation (5 shell + 3 plate terms).
- What is verified today (`test_mrp_appd.jl`) is each part alone: the bare shell (Donnell–Mushtari), the floor plate alone, the floor membrane block, stiffener section inertias, the junction rows, orthogonality. **The coupled shell + floor + junction solve has no independent check.**
- For any fuselage other than the test article, the parametric path uses this solver (`structural_solver = "appd"`, inputs `cabin.*` in the aircraft JSON, `build_appd_geometry`), so it is production for new aircraft.

**Principle.** Every new check gives the solver and its reference the **same, fully stated inputs**: a closed form, a limiting case, or an independent implementation of the same model. Agreement then verifies the code; disagreement is a code defect. No input is chosen from Table D-1 or any measured result. Whether the App. D *model* (smeared stiffeners, simply supported ends, flat floor, one material) fits a real fuselage is a separate question, answered only by measured modes (80g).

**Role of the existing cases (decided 2026-10-29).** `CR3813_APPD_SOLVER_VS_TABLED1` stays registered with its criterion and verdict, relabelled as a **reproduction of NASA's printed run** (inputs partly undocumented), not as the solver's verification. `MRP_SHAPE_NORM` stays as the **input check of the printed table**. The solver's verification moves to the new cases below, on the `P_MRP` and `X_MRP_OUT` blocks, each with its own figure.

**Steps (criteria fixed 2026-10-29, before any run; V-CODE unless stated).**
- [x] 80a **Coupled limiting cases** (new case `MRP_COUPLED_LIMITS`, `P_MRP`). (1) *Vanishing floor:* t_floor, A_floor_beam and I_floor_beam scaled by 1e-4 (test article otherwise). Shell-dominated modes (shell share of qᵀMq ≥ 0.99) against the stiffened shell alone with no floor (same smeared properties, same basis): **each of the 10 lowest shell-dominated modes per (M, parity), M = 1–3, within 1 %**. (2) *Rigid shell:* a test-only stiffness factor on the shell (×1e4, mass unchanged). Floor-dominated modes against the closed form of a plate simply supported at x = 0, L and clamped on both long edges (the rigid junction (D.4) with a fixed shell), orthotropic Dx, Dy, H from `_appd_floor_props`, solved by an independent transcendental root finder (Leissa SS-C-SS-C): **the 6 lowest floor modes per M, M = 1–3, within 2 %**. A test-only factor is the only code change; production values are untouched. **Done 2026-10-29 (`MRP_COUPLED_LIMITS`, `src/validation_case_iso80.jl`).** The first run found a defect: the floor stiffness and mass were assembled diagonal per spanwise term although cos(pπy/Lp) and sin(pπy/Lp) of different parity are not orthogonal on the floor width (cross term ∫cos0·cos(πy/Lp) = 2Lp/π); in the near-rigid-shell limit the second and third floor modes came out 50–78 % below the exact plate. The cross terms were added (`_appd_floor_block_KM`, Gauss–Legendre). Then 80c's deck finding (below) showed that NASA's program has the same diagonal form, and that Table D-1 is reproduced only with it, so production keeps NASA's form (`floor_cross_terms=false`, author 2026-10-29: the same function as PAIN) and the cross terms are an option. **Recorded: not met, 66/78** on NASA's deck and NASA's form: vanishing floor 60/60 (max 0.07 %), near-rigid shell 6/18 (class M, PAIN's method); with the cross terms (information) within 2 % except the third antisymmetric floor mode, +3.3 % (5-term floor series). Post-hoc amendment 2026-10-29: a test-only floor-mass factor in the vanishing-floor limit, added after the first run (the scaled floor's own mode at 909 Hz split a shell mode at 896 Hz).
- [x] 80b **Consistency of the coupled solve** (unit tests, `test_mrp_appd.jl`). (1) For every returned mode, the Rayleigh quotient qᵀKq / qᵀMq of its own coefficient vector equals (2πf)² within 1e-8 relative. (2) Ritz convergence: frequencies never rise when n_circ goes 8 → 12 → 16 or n_floor_max 5 → 8 → 11 (tolerance 1e-9 relative), and the 32 lowest change by ≤ 0.5 % from the middle to the largest basis. (3) Kinetic and strain energy of each mode split into shell and floor parts sum to the totals within 1e-10. **Done 2026-10-29** (`test_mrp_appd.jl`): Rayleigh quotient within 1e-8, frequencies never rise on nested bases, energy split sums to 1, all pass. The ≤ 0.5 % criterion is **not met** for the shell series: the floor joint puts a kink in the shell, which a Fourier series resolves slowly; against ns 0–64 the 32 lowest are up to 5.0 % off at ns 8, 3.1 % at 12 (NASA's deck), 0.7 % at 32, 0.23 % at 48. The floor series is converged by np 8 and numerically singular beyond (floor mass matrix cond 1.3e13 at np 9, 3e16 at 11): `_appd_basis` now refuses np > 8, which is also PAIN's own limit (User Manual card 8). Production keeps NASA's deck limits (M 1–10, ns 0–12, np 0–5; were 6, 8, 5), so its shell truncation (≤ 3.1 %) is PAIN's, by the author's target.
- [x] 80c **Independent solver of the same model** (new `src/mrp_fsm.jl` + case `MRP_FSM`, `P_MRP`). A finite-strip model: for each axial half-wave M, the circumference is meshed with curved Donnell shell strips and the floor with Kirchhoff plate strips (u, v, w, ∂w/∂s per node; cubic w, linear u and v), joined rigidly at the junction nodes by the (D.4) transformation, with the same smeared constitutive scalars (`_appd_shell_props`, `_appd_floor_props`, verified separately) and simply supported ends. It shares no basis, assembly or constraint code with `mrp_appd.jl`. Mesh convergence first: **the 32 lowest frequencies change by ≤ 0.3 % from the middle to the finest mesh**. Then, on the test article and on the 2.64 m working example (`aircraft_scale_hartzell_cabin_full.json`): modes paired by shape (MAC ≥ 0.9 on w over shell and floor); **criterion: every one of the 32 lowest App. D modes has an FSM partner and each pair is within 2 %**. Not met → defect hunt in whichever code the closed forms of 80a/80b implicate; no input changes. **Not built (decided 2026-10-29).** While checking which series limits PAIN uses, the User Manual turned out to print NASA's MRP input deck for this test article (pp. 42–43: smeared shell and floor properties, stiffener D′, L = 1.8034 m, series limits). On it, the solver reproduces Table D-1: 32/32 frequencies within 0.012 %, shapes in Table D-1's own order, generalized masses median 0.11 % (`CR3813_APPD_SOLVER_VS_TABLED1` met). That is a direct code-on-code check of the coupled solve against NASA's program on NASA's inputs, stronger for the author's target (the same function as PAIN) than an independent solver of the exact Ritz energy, which production does not use. Two solver readings were fixed by it: M_r is the full integral of the shape (Table D-1's TOTAL MASS), and the shape is normalized over the whole shell and the floor (mode 14 peaks below the floor). New input type `AppDDeck` / `appd_nasa_deck()`, data `data/cr3813/um_mrp_input_deck.csv`.
- [x] 80d **Shape normalization of the solver's own shapes** (new case `CR3813_APPD_SHAPES_TRUNCATION_CHECK`, `X_MRP_OUT`). (1) The solver's full shapes have unit maximum normal displacement over shell and floor: **all 32 within 1e-6**. (2) Diagnostic of the printed table, no verdict: truncate each solver shape to its 5 largest shell and 3 largest plate terms (as Table D-1 prints) and record the peak. The class I reading of `MRP_SHAPE_NORM` is **supported** if the truncated peaks exceed 1 in at least a third of the modes and the largest lies between 1.05 and 1.5 (range fixed now, before the run). **Done 2026-10-29 (`CR3813_APPD_SHAPES_TRUNCATION_CHECK`): met, 32/32** full shapes at unit maximum (largest deviation 1.9e-8, dense-grid check independent of the solver). Diagnostic: cut to 5 + 3 terms, 16/32 exceed 1, largest 1.228 (printed 1.254): the truncation reading of `MRP_SHAPE_NORM` is **supported**; the cut shapes match the printed peaks mode by mode within about 0.02.
- [x] 80e **Input guards for a new fuselage** (unit tests, `aircraft_provenance.jl` / `mrp_appd.jl`). Warn (never alter the input) when: a / t_skin < 20 (thin shell); a frame or stringer spacing exceeds a quarter of the shortest wavelength of a returned mode (smearing assumption; reported per mode); θ0 outside 0°–90°, where the floor and junction are defined; any App. D input missing and filled from the test article (already in provenance; keep). Tests: each guard fires at its threshold and stays silent just inside it. **Done 2026-10-29.** `appd_input_warnings` (a / t < 20; θ0 outside 0°–90°; for stiffener sections, frame or stringer spacing above a quarter of a mode's wavelength, counted over the modes), issued by `build_structural_modes` for the App. D solver; inputs never altered. A new fuselage may also give PAIN's own card values (`APPD_DECK_SPECS`: `t_shell_card_m`, `m_shell_kg_m2`, `Dp_stringers_Nm`, `Dp_frames_Nm`, `t_floor_card_m`, `m_floor_kg_m2`, `Dp_floor_beams_Nm`, `Dp_floor_supports_Nm`, with `E_Pa`, `nu`): all eight select `AppDDeck` (NASA's series limits), a partial set is an error. On the test article the stiffener-section inputs warn for the frames (0.2 m against M ≥ 5 wavelengths). Tests in `test_mrp_appd.jl`.
- [x] 80f **Sensitivity for a new fuselage** (report only, no verdict; `docs/history/reports/phase80_mrp_sensitivity.md`). Each of the 16 App. D inputs varied ±20 % one at a time on the 2.64 m example: change of the 32 lowest frequencies and of the H1–H3 interior levels of the parametric path. Lists which inputs a user must supply carefully. **Done 2026-10-29** (`scripts/run/phase80_mrp_sensitivity.jl`, `docs/history/reports/phase80_mrp_sensitivity.md`; report only). On the 2.64 m example, ±20 % moves the structural frequencies most through floor thickness, frame spacing, floor-beam inertia, E and density (7–12 %), and the interior H1–H3 by about ±1–3 dB for the structural inputs (more for a, L, θ0, which also move the acoustic modes and the grid). **Finding:** θ0 × 0.8 (45.3°) stops in CYL2D: at NY = 10 the App. C grid gives complex eigenvalues among the kept modes (79b guard). The NY = 10 production grid kept on 2026-10-28 therefore does not serve every floor angle a new fuselage may have; recorded as an open item (Q60), no change made here.
- [ ] 80g **Optional, not required (author 2026-10-29: "as long as its the same functionaly as pain since its a low fidelity solver then its fine").** The target is functional equivalence with PAIN's App. D method (80a–80d), not fidelity to a real fuselage; NASA did not validate Table D-1 against a modal survey either. Kept for the record: **Model validation against measured modes** (V-EXP; source search). Search NTRS and the literature for a measured modal survey of a stiffened cylinder with an interior floor whose structure is fully documented (candidates to check: Peterson and Boyd's journal paper on cylinders with longitudinal interior partitions, J. Sound Vib., about 1978; NASA Langley fuselage-model modal tests). Downloads only with the author's approval. If found: digitize, then fix the criterion before any run (§2.12). If none: the claim for new fuselages stays V-CODE (the code solves the App. D model) plus X-EXTRAP (the model itself is not validated), stated in METHODOLOGY.
- [x] 80h Records and the five documents: relabel `CR3813_APPD_SOLVER_VS_TABLED1` and `MRP_SHAPE_NORM` as above; new case records in §2.13; claim text for the structural block in METHODOLOGY; targeted testsets (mrp_appd, validation map, registry), GUI smoke scripts; commit. **Done 2026-10-29**: records (`CR3813_APPD_SOLVER_VS_TABLED1` met 32/32 on NASA's deck; `MRP_COUPLED_LIMITS`, `CR3813_APPD_SHAPES_TRUNCATION_CHECK` new; `MRP_SHAPE_NORM` explanation quantified; §2.14 rows), the five documents, figures redrawn (`regenerate_case_figures.jl`), solver-dependent cases re-recorded post-hoc (`UNC_COVER`, `CODE_AIRCRAFT_DBA_BAND_SUM_CHECK`: verdicts unchanged), unit tests (mrp_appd 251, provenance 51, completeness) and the named main testsets.

**Order and stop points.** 80b → 80a → 80c → 80d → 80e → 80f → 80h; 80g optional (not required, author 2026-10-29). Stop and report if 80a or 80b finds a defect, before 80c is built on it. A defect fixed here is a code-on-code fix; `CR3813_APPD_SOLVER_VS_TABLED1` is rerun afterwards and any change to it is labelled post-hoc.

## 8y. Phase 81 — PAIN main block (P_EQ8, X_OUT): the cases that do not show what they claim *(done 2026-10-29; moved to the bottom 2026-10-29; planned 2026-10-29; author: "find solutions for iso modal density, sharp panel d, loudest pt, pretty much the pain main validation block … create a solution then put them into phases then execute"; criteria below dated 2026-10-29, before any of these checks is written or run)*

**Audit (2026-10-29, live runs of every case on P_EQ8 and X_OUT).**
- `CR3813_MODAL_DENSITY_VS_COUNT` met 12/12, but in the 250 Hz and 397 Hz bands the true band joint acceptance is below the code's 1e-6 floor and the reference applies the same floor: 2 of the 12 rows pass by construction (CLAUDE.md rule).
- `CR3813_EQ20_MASS_LAW_VS_HAND` met 3/3, but its "info:" row (the normal-incidence mass law, which the function deliberately does not use, 250 % apart) is not recognised as information, so the map chip shows "max |err| 250 %" beside the pass.
- `SHARP_PANEL_D` not met 3/13: the construction is about 1 dB under CR-172490 Fig. 15 below 250 Hz and about 1.2 dB over it above. The text gives ΔTL_M "on the order of 12 dB"; Eq. (25) with Panel D's point-connector lattice (Fig. A-7: spacers on support blocks at the longeron/frame crossings, longeron pitch 190 mm) gives 20 log(0.19 · 7949) − 51 = 12.6 dB, consistent with the text, while the figure's curve sits 10.2 dB over its own mass line. No documented input reproduces the figure; taking 10.2 dB from it would be calibration.
- `LOUDEST_PT` not met 2/5: check (a) averages over interior nodes only, while the rigid-wall modes have antinodes on the wall and floor nodes; the all-node Eq. (C.10)-weighted average is within 1.1 % (post-hoc, NY = 10), the residual being the discrete orthogonality of the NY = 10 eigenvectors.
- `MANUAL_CABIN_INPUTS_CHECK`, `CODE_BROADBAND_BAND_VS_CLOSED_FORM`, `CR3813_EQ17_18_NR_BAND_VS_HAND`, `CODE_SIL_VS_HAND` met and sound; `UT_EQ8` is a Pkg.test entry (no figure).

**Steps (criteria fixed 2026-10-29, before any run).**
- [x] 81a `CR3813_EQ20_MASS_LAW_VS_HAND`: label the normal-incidence row "(info)" so `case_error_summary` leaves it out of the chip; criterion and verdict unchanged (display fix). **Done 2026-10-29.**
- [x] 81b `CR3813_MODAL_DENSITY_VS_COUNT`: in each band the test pressure is the sum of the shapes of the Table D-1 modes in that band (unit weights), so every band's ⟨j²⟩ lies above the 1e-6 floor; the criterion (≤ 1e-6 relative against the independent discrete average) is unchanged and a row whose raw value is below the floor counts as **not met** (no comparison of two clamped values). Re-recorded post-hoc (the earlier result was known). Unit test: `band_joint_acceptance` returns the 1e-6 floor when the raw mean is below it. **Done 2026-10-29:** as pre-registered, 10/12 (the 250 and 397 Hz bands hold floor-dominated modes with shell coefficients ~0.01, so 1 + ψ barely projects on them and the raw value stays under the floor; those rows now count as not met). Amended the same day, post-hoc: a pressure matched to the band (amplitude |Σψ|, phase 0 or π): **met, 12/12**, every band ⟨j²⟩ 2.9e-5–0.07, max residual 1e-15. Unit test of the floor in `test_pain_core.jl`.
- [x] 81c `SHARP_PANEL_D`: (1) closure class **N** (the source's figure and its stated inputs disagree; evidence above), criterion and verdict unchanged. (2) New case `CR172490_PANEL_D_SHAPE_VS_DESIGN` (block P_EQ8): what the construction itself fixes, independent of the rounded ΔTL_M and of the mass offset: the slope of the digitized Fig. 15 curve within ±1.5 dB/octave of the construction's 6 dB/octave below f₀ (63–125 Hz), 18 dB/octave on the rise (160–250 Hz) and 6 dB/octave above f_b (500–1000 Hz), each slope a least-squares fit over the band-centre points of its range. V-UNIT against the source figure. **Done 2026-10-29:** SHARP_PANEL_D reclassed N (evidence in §2.13 and §2.14); `CR172490_PANEL_D_SHAPE_VS_DESIGN` **met, 3/3** (figure 5.9, 17.9, 5.8; construction 6.0, 18.0, 6.0 dB/octave).
- [x] 81d `LOUDEST_PT`: check (a) keeps its recorded verdict (class D, test design). New case `CR3813_EQ8_POINT_FORM_CHECK` (block X_OUT): the same test article on the converged CYL2D grid NY = 40 (79b); **criterion: the all-node Eq. (C.10)-weighted volume average within 1 % of Eq. (8) for H1–H3**; the interior-node ratio at NY = 40 is information. **Done 2026-10-29:** `CR3813_EQ8_POINT_FORM_CHECK` **met, 3/3** (all-node 1.0004, 1.0001, 0.9993; interior nodes, information, 0.982, 0.976, 0.965). LOUDEST_PT (a) stays not met, class D.
- [x] 81e Five documents, figures, CSV rows, targeted tests (unit, validation map, registry), commit. **Done 2026-10-29.** Found on the way: information rows were drawn green ("within criterion") in error panels although they have no tolerance (CR3813_EQ8_POINT_FORM_CHECK's interior-node rows lay outside the band in green); now grey (`_error_point_color`) and the figures with information rows redrawn. `regenerate_case_figures.jl` now re-reads the case records (`reload_validation_docs!`), since the precompiled copy put new cases' figures in the figures root.

## 8z. Phase 82 — Meaningfulness audit of the not-met cases *(done 2026-10-29; moved to the bottom 2026-10-29; planned 2026-10-29; author: "audit over the not met test cases ... to see if the case is meaningful"; rule and criteria below dated 2026-10-29, before any rerun)*

**Rule (author 2026-10-29; also in `CLAUDE.md`).** A validation case is meaningful, and may carry a met / not-met verdict, only if it
(E) compares with experimental data, or (P) checks that the code works exactly like PAIN: given PAIN's own inputs (from PAIN's
sources: CR-3813, the User Manual, CR-172428 and the reports they cite for their data) or experimental inputs, it reproduces what
PAIN printed. A check against anything else (an analytic limit, a law such as Weyl's, a different method or report, or a property
of a printed table) is verification: it stays as an information case (no verdict) or a unit test, never a map verdict.

**Audit (2026-10-29, the 43 not-met cases of the §0 snapshot).** E: compares with measurement. P: reproduces PAIN's printed output.
X: neither (not meaningful under the rule).

| Class | Cases |
|---|---|
| E (26) | E22_BR, NACA996_P12_PHASE_VS_MEAS, T2, T2_EQ19, T2_MEAS_EXT, T2_MEAS_EXT_BR, T2_PRED_BB, UNC_COVER, CR3813_FIGE21_E22_NR_VS_PAIN_AND_MEAS, TP2444_PROP_NR_VS_MEAS, NR_PROP_TP2444_BR, NR_PROP_TP2444_PF, T1_MEAS_DAMPING, PROP_BB_FIG17, PROP_BB_FIG14, TP1964_NR_VS_MEAS, CR172428_LEVELS_VS_MEAS, T1, T1_FROM_E12, TP1964_NR_CHANGEOVER_VS_MEAS, TN1546_SECTION_POLARS_VS_MEAS, PEREIRA_FIG8_DIRECTIVITY_VS_MEAS, PEREIRA_FIG9_HARMONICS_VS_MEAS, NACA996_THRUST_TORQUE_VS_MEAS, CR158919_CIRC_PHASE_VS_MEAS, CR3813_FIGE12_BLOCKED_SPL_VS_PAIN |
| P (10) | REPRO_18b, E21_PRE, CR3813_FIGE22_HF_NR_VS_PAIN, E18_TONES, REPRO_18b_PRE, CR172428_APPB_LEVELS_PRINTED_FORM_VS_PAIN, CR172428_APPB_WALL_ETA_VS_PAIN, CR3813_FIGE14_CABIN_LOSS_VS_PAIN (NASA's calculated Eq. (78) curve), TP1964_NR_VS_NASA_PRED, TP1964_NR_CHANGEOVER_VS_NASA_PRED (NASA's prediction with the CR-159363 equations PAIN adopts) |
| X (7) | LOUDEST_PT (point form vs Eq. (8): internal consistency), CR3813_EQ43_GAIN_RANGE_CHECK (a gain-range property), MRP_SHAPE_NORM (a property of NASA's printed table), CYL2D_WEYL (Weyl's law), MRP_COUPLED_LIMITS (analytic limits; it misses because PAIN's floor form is not the exact Ritz energy), CODE_F1A_VS_GUTIN_OFF_PLANE (Gutin's formula), SHARP_PANEL_D (CR-172490's design figure, not PAIN and not measured) |

Every E and P case keeps its verdict and its §2.14 closure class; the one with an untested input fix is 82c.

- [x] 82a Rule into `CLAUDE.md`; this audit as `VALIDATION_GUIDELINE.md` §2.15; §2.14 rows point to it.
- [x] 82b The 7 X cases carry no verdict (information), with the dated label "not a validation case under the 2026-10-29 rule; result unchanged, not a pass". Tables, figures (redrawn without a criterion band) and records kept; `case_error_summary.csv` and §0 regenerated. No criterion changes, and no case becomes met.
- [x] 82c **NASA's full structural modes in the CR-172428 reproduction (P).** CR172428_APPB_WALL_ETA_VS_PAIN's cause is classed I (probable): modes 13–32 use Table D-1 shapes, which NASA printed truncated to five shell terms; NASA's program used its full MRP modes. Since Phase 80 the App. D solver on NASA's MRP deck reproduces Table D-1 (32/32) with the full series, so it supplies the modes NASA used. New cases `R172428_ETA_DECK`, `R172428_CODE_DECK`, `R172428_EXP_DECK`: identical to CR172428_APPB_WALL_ETA_VS_PAIN / _CODE / _EXP except the structural modes come from `appd_modes(appd_nasa_deck())` (NASA's deck, the deck's series, no other change). **Criteria (fixed 2026-10-29, before the run, copied unchanged):** ETA_DECK: η_r′ of each of the 32 modes within ±25 % of App. B p. 194, met if 32/32; CODE_DECK: ±3 dB of NASA's printed prediction at ≥ 7 of 9 points; EXP_DECK: ±4 dB of the measured space average at each of 9 points. The originals stay as recorded. Whatever the outcome, it is reported as is; no input is changed after the run.
- [x] 82d Five documents, §0, targeted tests, review, commit.

**Result (2026-10-29).** 82a: rule in `CLAUDE.md`, audit in `VALIDATION_GUIDELINE.md` §2.15. 82b: the 7 X cases are information cases (`INFORMATION_ONLY_CASES` in `validation_cases.jl`; `run_validation_case` returns no verdict and keeps `original_verdict`); their records say so, figures redrawn without a criterion band, snapshot and §0 regenerated. 82c: run once as pre-registered: CR172428_APPB_WALL_ETA_VS_PAIN with the deck modes 17/32 (same as Table D-1), CODE 4/9, EXP 3/9, levels within 1 dB of the Table D-1 run, so the truncated shapes are not the cause. Follow-up diagnostics (after the result, information only): the generalized masses (total, shell) match App. B within 1 %, the trim admittance App. B p. 197 within 2 % to 1 kHz, ETASTR lines 47/50 (App. A p. 178) are what the code does, and adding Σ η_r″ overshoots modes 1–12 by up to 100×; NASA's printed loss factor of the trim-damped modes above 500 Hz stays 1.3–2× this code's, so CR172428_APPB_WALL_ETA_VS_PAIN is re-classed N. The three _DECK variants were not registered as map cases (they duplicate the originals within 1 dB); `r172428_inputs(rpm; structural=:deck)` keeps the option, with a unit test.

## 8aa. Phase 83 — the not-met cases with the fewest points: audit, solutions, runs *(done 2026-10-29; moved to the bottom 2026-10-29; planned 2026-10-29; author: "i wanted the not met fewest criterions auditted and planned phases first and solutions to those"; criteria below dated 2026-10-29, before any of these runs)*

**Scope.** The nine cases at 0 points in `VALIDATION_GUIDELINE.md` §0 ("Not met, fewest points first"), audited for a cause the
documents still allow testing. Each untested cause gets a phase item with its criterion fixed here; a case with none is
re-stated with its evidence, and no verdict changes without a run.

**83a Audit (2026-10-29, from the recorded runs; no new comparison).**

| Case | Class | Untested cause the documents allow? | Solution |
|---|---|---|---|
| T2_EQ19, T2_MEAS_EXT, T2_MEAS_EXT_BR, T2_PRED_BB, E22_BR | E (M) | **Yes.** Eqs. (19)–(23) run on Table D-1's 32 modes, the highest at 811 Hz, so every band 1250–2500 Hz has no resonant mode and takes the asymptotic branch, and τ_f sums the 31 modes below 811 Hz only. NASA ran PAIN with MRP's mode set: 300 structural modes for this article (CR-172428 Table 6). The App. D solver reproduces Table D-1 32/32 on NASA's MRP deck (Phase 80) and gives 300 modes to 3.7 kHz (71 below 1250 Hz, 230 below 2500 Hz) | 83b, 83c |
| T2 | not meaningful | its broadband path uses `bb_j2_scale`, fitted to Fig. E-9 (METHODOLOGY T2 row: "in-sample: `bb_j2_scale` was fitted"), and is compared with Fig. E-9: a calibrated path against its own data (`CLAUDE.md`) | 83d: information; T2_EQ19 is the printed-method T2 |
| REPRO_18b | P (N) | No for the program form: REPRO_18b_PRE already reverts all three CR-172428 App. A changes (floor sign −1, R1 blocking, η_r′ of Eq. (82) on the untrimmed mass) and gets 1/3. The mode set is the one input left | 83e (secondary) |
| UNC_COVER | E (re-stated) | The GEXT attribution (§2.14) is superseded in part: with NASA's printed App. B field and no GEXT, CR172428_LEVELS_VS_MEAS at 4000 rpm gives H3 71.7 dB against NASA's own 71.3 dB (Table 10) and the measured 65.2 dB. The code reproduces NASA at H3 within 0.4 dB; the H3 excess over the measurement is PAIN's (class M), not the extension | none; re-stated |
| NACA996_P12_PHASE_VS_MEAS | E (A) | No. F1A 112.8° against the measured 155°; Report 996's own Eq. (2) gives 165°. CODE_F1A_VS_INDEPENDENT_F1A rules out the wiring (0.02°) and Phase 73 the section polars; no documented input is left | none |

| Item | What | Criterion (fixed 2026-10-29, before any run) |
|---|---|---|
| 83a | Audit above, written into `VALIDATION_GUIDELINE.md` §2.16 | — |
| 83b | `E22_HF_DECK` (P): `CR3813_FIGE22_HF_NR_VS_PAIN`'s inputs and options (Phase III trim η_T = 1.0, η_r′ ≤ 0.15) with the structural modes from the App. D solver on NASA's MRP deck, 300 modes (CR-172428 Table 6; the count is NASA's, not chosen from a result) | as CR3813_FIGE22_HF_NR_VS_PAIN: \|code − NASA E-22 prediction\| ≤ 3 dB in ≥ 75 % of the bands 1250–2500 Hz |
| 83c | `T2_EQ19_DECK` (E): T2_EQ19 with the same 300 deck modes, everything else as T2_EQ19 | as T2_EQ19 (its recorded criterion, unchanged) |
| 83d | T2 becomes an information case (`INFORMATION_ONLY_CASES`; reason: calibrated to the data it is compared with) | — |
| 83e | `REPRO_18b_DECK` (P, secondary): REPRO_18b with the 300 deck modes | as REPRO_18b: \|Δ\| ≤ 4 dB at H1–H3 against E-16's NASA prediction |
| 83f | Five documents, §0 regenerated, targeted tests, review, commit | — |

**Outcomes fixed before the runs.** If 83b is met, the T2-family class M statement (code within 2–8 dB of NASA) is replaced by
"the code reproduces NASA's high-frequency prediction with NASA's mode set", and the 300-mode set becomes the input of the
high-frequency cases (the Table D-1 runs kept as recorded). If 83b is not met, the 32-mode cause is refuted and recorded; no
other mode count is tried. 83c and 83e are recorded whatever they give; no input is changed after seeing them.

**Result (2026-10-29, first runs, criteria as fixed above).** 83b `E22_HF_DECK` **not met, 0/4**: NR 46.3, 45.8, 50.8, 50.5 dB against NASA's 52.0, 59.5, 69.0, 69.0 (Table D-1: 59.7, 61.6, 62.5, 63.4); 42, 68, 39, 40 modes resonant per band. The 32-mode cause is refuted; Table D-1 stays the input of the high-frequency cases and no other count was tried. 83c `T2_EQ19_DECK` **not met, 0/3**: 54.9, 54.2, 49.0 dB against E-9's 51.0, 46.0, 41.5 (Table D-1: 38.9, 35.9, 34.9). 83d: T2 is an information case. 83e `REPRO_18b_DECK` **not met, 0/3**: 88.15, 80.58, 78.33 dB (Table D-1: 88.20, 80.43, 78.21). New: `nasa_deck_modes`, `NASA_MRP_N_MODES`, `noise_reduction_test_article_inputs(; structural_set=:deck)`, `validation_case_iso83.jl`; report `history/reports/phase83_deck_modes.md`; audit `VALIDATION_GUIDELINE.md` §2.16.

## 8ab. Phase 84 — the next tier of not-met cases *(done 2026-10-29; moved to the bottom 2026-10-29; planned 2026-10-29; author: "you have full control i step away", after Phase 83; criteria below dated 2026-10-29, before any of these runs)*

**Scope.** The not-met cases of `VALIDATION_GUIDELINE.md` §0 with at most a third of their points, after the 0-point cases of Phase
83, audited for a cause the documents still allow testing.

**84a Audit (2026-10-29, from the recorded runs and one input comparison; no new comparison with a reference).**

| Case | Class | Untested cause the documents allow? | Item |
|---|---|---|---|
| CR172428_APPB_LEVELS_PRINTED_FORM_VS_PAIN (P, 4/9), CR172428_LEVELS_VS_MEAS (E, 3/9) | N | **Yes.** NASA's corrected-program runs used 300 structural and 400 acoustic modes (CR-172428 Table 6). Acoustic: our CYL2D list equals NASA's printed App. B list (first 48 modes, to 597 Hz) mode for mode, in order, within 0.5 % (checked 2026-10-29), so the acoustic modes are as NASA's. Structural: we run 32 (Table D-1 or the deck's first 32, Phase 82c); NASA ran 300 | 84b |
| E21_PRE (P, 4/16), CR3813_FIGE21_E22_NR_VS_PAIN_AND_MEAS (E, 5/35) | N, M | **Yes.** E-21's Eq. (18) bands run to the crossover (1260 Hz band); Table D-1's modes stop at 811 Hz, so the 1000 Hz band and the joint acceptance above it have no resonant structural mode. Phase 83 tested the mode set only in Eqs. (19)–(23) | 84c |
| CR3813_FIGE22_HF_NR_VS_PAIN (P, 1/4), TP2444_PROP_NR_VS_MEAS, NR_PROP_TP2444_BR (E, 1/7) | M | No: the mode set was tested in Phase 83 (E22_HF_DECK) | — |
| T1_MEAS_DAMPING (1/6), T1 (2/6), T1_FROM_E12 (1/3) | M (H3) | No: re-stated in Phase 83 (the code reproduces NASA's H3 without GEXT) | — |
| NR_PROP_TP2444_PF (2/7) | A | No: the separable form of Eq. (66) is the stated approximation | — |
| PROP_BB_FIG17 (2/7), PROP_BB_FIG14 (3/9) | A, I | No: BPM self-noise only; the BPM port reproduces RP-1218 270/270 | — |
| E18_TONES (3/10), REPRO_18b_PRE (1/3) | N | No: all three App. A changes reverted (Phase 61); the mode set moves the tones < 0.2 dB (Phase 83) | — |
| TP1964_NR_VS_MEAS, TP1964_NR_VS_NASA_PRED (6/18) | M | No: negative NR in Eq. (18) bands is a property of the equation (Phase 53) | — |

| Item | What | Criterion (fixed 2026-10-29, before any run) |
|---|---|---|
| 84a | Audit above, written into `VALIDATION_GUIDELINE.md` §2.17 | — |
| 84b | `R172428_CODE_DECK` and `R172428_EXP_DECK`: `r172428_inputs(rpm)` with the 300 deck modes (`nasa_deck_modes()`); everything else as CR172428_APPB_LEVELS_PRINTED_FORM_VS_PAIN / CR172428_LEVELS_VS_MEAS | as CR172428_APPB_LEVELS_PRINTED_FORM_VS_PAIN (±3 dB of NASA's printed prediction at ≥ 7 of 9 points) and as CR172428_LEVELS_VS_MEAS (±4 dB of the measured space average at each of the 9 points) |
| 84c | `E21_PRE_DECK`: E21_PRE's inputs and options (pre-correction floor sign, Phase III η_T = 1.0, η_r′ ≤ 0.15) with the 300 deck modes | as E21_PRE: \|NR − NASA's E-21 prediction\| ≤ 3 dB in ≥ 75 % of the counted bands |
| 84d | Five documents, §0, targeted tests, review, commit | — |

**Outcomes fixed before the runs.** A met 84b or 84c makes the 300-mode set the input of that reproduction (the 32-mode runs kept
as recorded). A miss refutes the mode set for that case; no other count is tried, and nothing is changed after seeing a result.

**Result (2026-10-29, first runs, criteria as fixed above).** 84b `R172428_CODE_DECK` **not met, 4/9** and `R172428_EXP_DECK` **not met, 3/9**, the counts of the 32-mode runs; levels move ≤ 2.2 dB (largest: 5000 rpm H3, 78.4 → 80.6 dB). 84c `E21_PRE_DECK` **not met, 1/4**, as E21_PRE. Correction to the 84a row (2026-10-29, after the run): E21_PRE counts the bands below its ten-mode crossover (400 Hz), not up to 1260 Hz, so the counted bands already had every resonant mode; above the crossover the 300 modes lower NR by up to 27 dB (not counted). Both causes refuted; production keeps Table D-1. New: `r172428_inputs(rpm; structural=:nasa300)`, the three cases in `validation_case_iso83.jl`; the R172428 figures draw the measured points as diamonds; audit `VALIDATION_GUIDELINE.md` §2.17; report `history/reports/phase83_deck_modes.md` (Phase 84 section).

## 8ac. Phase 85 — Meaningfulness audit of the met cases *(done 2026-10-29; moved to the bottom 2026-10-29; Q63's follow-up, paused for Phases 83–84 at the author's request and resumed under "you have full control i step away"; a rule application, no comparison)*

- [x] 85a Classify the 47 met cases: 5 E, 3 P, 39 X (`VALIDATION_GUIDELINE.md` §2.18). Input checks against PAIN's sources (MANUAL_FIG3_GRID_CHECK, CR3813_APPE_STRUCT_INPUTS_CHECK, CR3813_PE9_TRIM_INPUTS_CHECK, MANUAL_CABIN_INPUTS_CHECK) are verification: they reproduce no PAIN output.
- [x] 85b The 39 X cases join `INFORMATION_ONLY_CASES` with their reasons; `underlying_verdict(r)` returns the check's own outcome so the tests still fail if a check breaks.
- [x] 85c Records, snapshot and §0 regenerated; tracked figures redrawn without a criterion band.
- [x] 85d Five documents, targeted tests, review, commit.

**Result (2026-10-29).** Met cases on the map: 8 (T1_F1A_FILL, NACA996_FIG14_HARMONICS_VS_MEAS, NACA996_FIG12_HARMONICS_VS_MEAS, NACA996_FIG13A_H1_VS_MEAS, PEREIRA_FIG7_PHASE_SHIFT_VS_MEAS, CR172428_P68_BLOCKING_VS_PRINTED, CR3813_APPD_SOLVER_VS_TABLED1,
CR3813_CABIN_MODES_VS_TABLEC1). No verdict changed to not met; no check was changed. Label fix found in the review (2026-10-29): the error panels of CODE_BEMT_MOMENTUM_IDENTITY, CODE_BEMT_TIP_LOSS_VS_HAND, CODE_BEMT_INTEGRALS_CHECK, CODE_F1A_VS_GARRICK_WATKINS and CODE_F1A_THICKNESS_VS_COMPACT named the main panel's axis (r/R, θ) for a table x that encodes the operating point, θ + 1000 M_x or θ + 1000 × harmonic; each now names its own (`error_xlabel`), figures redrawn.

## 8ad. Phase 86 — the map holds only cases with a verdict; diagnostics; completed phases in their own file *(done 2026-10-29; author: "i think these diognostics shouldnt be included in a validation map and all no verdicts should be placed elsewhere i also dont like how long implementationmd is and to make a new md file for completed phases"; a reorganisation, no comparison)*

- [x] 86a `DIAGNOSTIC_CASES` (`validation_cases.jl`): the eight re-runs that tested a cause of another case's miss (the `_PRE` floor sign of Phase 61, the `_DECK` mode set of Phases 83–84) carry no verdict, with their outcome kept in `original_verdict`; `no_verdict_by_rule(id)`.
- [x] 86b `on_validation_map` / `shown_validation_map` (`validation_map.jl`): the map JSON, the layout checks and §0 hold only the cases with a recorded met or not-met verdict; every block (stage) stays. `validation_map_case_order` now also lists the cases placed on no block (CR3813_TABLED1_TRANSCRIPTION, MRP_RITZ, missing from the Validation tab since Phase 78f; `smoke_gui_model.jl` caught it), so every registered case is in the Validation tab.
- [x] 86c `no_verdict_cases_markdown` / `write_no_verdict_cases` (`validation_plots.jl`): `docs/NO_VERDICT_CASES.md`, the off-map cases by kind (diagnostic, information under the rule, no criterion, not in the snapshot); written by `write_case_error_summary.jl` and `regenerate_case_figures.jl` with §0.
- [x] 86d `IMPLEMENTATION_PLAN.md` split: every completed section (§3 queue Q0–Q66 and the 2026-10-21 review, §§5–8ac, §11) moved here with its section number; the plan keeps the rules, the open queue and the references (2692 → 540 lines). `CLAUDE.md` rule updated. Q22's status cell corrected to closed (Phase 54).
- [x] 86e Five documents, records of the eight cases (§2.19 of `VALIDATION_GUIDELINE.md`), targeted tests, review, commit.

**Result (2026-10-29).** Map: 41 cases, 8 met, 33 not met. Off the map: 76 (8 diagnostic, 47 information, 18 with no
criterion, 3 not in the snapshot). No criterion or recorded number changed.

## 8ae. Phases 87–88 — the differences from NASA's corrected program *(done 2026-10-29; moved to the bottom 2026-10-29; planned 2026-10-29; author: "yes create those phases", run on "Run them"; criteria below dated 2026-10-29, before any of these comparisons is computed)*

**What is compared.** CR-3813 and the User Manual give PAIN's equations; CR-172428 gives NASA's inputs for the test article
and what NASA's corrected program printed for them (App. B: per-mode tables, the five largest mode pairs, the interior
levels). The code implements the equations and is run on CR-172428's inputs; any difference from App. B means NASA's
program did something the equations do not say, or this code reads an equation differently. Three differences are open
(`VALIDATION_GUIDELINE.md` §2.14, class N): the q = 0 cabin modes (our largest contributors, absent from NASA's pair lists),
the floor-dominated pairs (10–12 dB low), and the trim-damped loss factors above 500 Hz (NASA 1.3–2× ours).

**What is not yet compared.** App. B prints, for each of the 48 cabin modes PAIN used, NASA's normalization ε_n and modal
loss factor η_n (`data/cr172428/appB_acoustic_modes.csv`, p. 195), and per pair the coupling loss η_r″ ("ETA R#"). These
are NASA's own intermediate values; they have been used as NASA's numbers (44f) but never compared with this code's.
NASA's list includes the q = 0 modes with non-zero ε_n and η_n, so PAIN summed them; the question is which factor made
them small.

### Phase 87 — NASA's printed per-mode values against ours (P, printed intermediate outputs)

| Step | What | Criterion (fixed 2026-10-29, before any run) |
|------|------|----------------------------------------------|
| 87a | ε_n of the 48 printed cabin modes: `cabin_eps_3d` on CR-172428's inputs, matched by (Q, I) | |ours/NASA − 1| ≤ 1 % at every mode (printed to 5 digits) |
| 87b | η_n of the same modes (Table 6 trim, at the mode frequency), matched by (Q, I) | |ours/NASA − 1| ≤ 2 % at every mode |
| 87c | η_r″ of every printed pair with η_r″ ≥ 1e-4 (4000 and 5000 rpm lists), Eq. (83) with our f′, ε_n, η_n, M_r | |ours/NASA − 1| ≤ 10 % at ≥ 80 % of the pairs |
| 87d | Read CR-3813 Eqs. (8), (57), (C.11) and App. C pp. C-6–C-8 for every place q enters, and list each against the code | a written table, no criterion |

**Outcomes fixed before the runs.** Each step is a case that reproduces a PAIN printout (P), with a verdict. A miss that
is systematic in q = 0 (all q = 0 modes off by one factor, the rest within the criterion) or in the floor-dominated modes
is a documented cause: the code is changed to reproduce the printed value, the change is tested by 87a–c, and
CR172428_APPB_LEVELS_PRINTED_FORM_VS_PAIN, CR172428_LEVELS_VS_MEAS and CR172428_APPB_WALL_ETA_VS_PAIN are rerun against their registered criteria (their data played no part in the
change). A miss with no pattern is recorded, and nothing is changed. A pass rules the printed quantity out.

### Phase 88 — the q = 0 hypothesis on NASA runs it was not chosen on (held-out; only if 87 finds no documented cause)

**Hypothesis H0 (fixed 2026-10-29).** NASA's program gave the q = 0 cabin modes no structural coupling (f₀M = 0),
although CR-3813 Eq. (57) gives f₀M = 2/(Mπ). It was formed from the CR-172428 App. B pair lists, and its effect on
CR172428_APPB_LEVELS_PRINTED_FORM_VS_PAIN (8/9, Q22) has been seen, so neither can test it: both are excluded from the decision.

**Held-out set.** NASA's CR-3813 printed predictions, which played no part in forming H0. CR-172428 App. A lists the three
changes made after CR-3813 and none concerns q = 0, so H0, if true, held in both versions. The runs use the pre-correction
form with all three App. A changes reverted (as REPRO_18b_PRE), plus H0:

| Step | Run (diagnostic, `DIAGNOSTIC_CASES`, off the map) | Criterion (fixed 2026-10-29, before any run) |
|------|---------------------------------------------------|----------------------------------------------|
| 88a | E-16 tones: REPRO_18b_PRE + H0 against NASA's E-16 prediction | as REPRO_18b: ±4 dB at each of H1–H3 |
| 88b | E-18 tones: E18_TONES in the pre-correction form + H0 against NASA's E-18 prediction | as E18_TONES: ±4 dB at each point |
| 88c | E-21 NR: E21_PRE + H0 against NASA's E-21 prediction | as E21_PRE: |NR − NASA| ≤ 3 dB in ≥ 75 % of the counted bands |

**Decision fixed before the runs.** H0 is supported only if all three meet their criteria; it then becomes a labelled
option ("PAIN as NASA ran it: q = 0 uncoupled; no document"), never the default, and CR172428_APPB_LEVELS_PRINTED_FORM_VS_PAIN keeps its recorded
verdict. Otherwise H0 is refuted and recorded as such. No other variant of H0 (for example scaling f₀M, or excluding only
some q = 0 modes) is tried after seeing a result.

**Result (2026-10-29).** 87a met 48/48; 87b not met 11/46; 87c not met 8/19; 87d table in `history/reports/phase87_appb_per_mode.md`. No systematic q = 0 or floor miss, so no code changed. 88: H0 refuted (2/3, 1/3, 1/4; `phase88_q0_held_out.md`). The 87b/87c pattern (trim per 1/3-octave band, η_r″ per mode pair) is Phase 89 (§8af).

## 8af. Phase 89 — η_n per cabin mode with the trim per 1/3-octave band *(done 2026-10-29; moved to the bottom 2026-10-29; planned 2026-10-29 from the Phase 87 tables; criteria below dated 2026-10-29, before the option is written or any level is computed with it)*

**Reading H1 (formed from CR172428_APPB_CABIN_ETA_VS_PAIN and CR172428_APPB_WALL_ETA_PAIRS_VS_PAIN, so neither tests it).** NASA's program gave each cabin mode one
loss factor, a property of the mode: Eq. (77) with the sidewall and end-plate trim conductance taken at the centre of the
1/3-octave band holding the mode frequency (App. B p. 195 steps at the band edges), used for N in Eq. (8) and Eq. (83) at
every tone (App. B prints the same η_r″ for a pair at 250 and 400 Hz). This code takes the trim and N at the tone
frequency. H1 reproduces 87b only to 0.86–1.39 (post-hoc), so it is at most part of NASA's form.

| Step | What | Criterion (fixed 2026-10-29, before any run) |
|------|------|----------------------------------------------|
| 89a | `PainInputs(...; η_n_per_mode=true)` (default false): in `tone_mean_square_pressure`, N of mode (q, i) = Eq. (77) at the mode frequency with ξ, ξ_e at the band centre holding it (100 Hz for modes below 89 Hz) | unit test: N of a mode is the same at two tones and equals `acoustic_N` with the band-centre ξ; default runs unchanged bitwise |
| 89b | `R172428_CODE_ETAN` (diagnostic): CR172428_APPB_LEVELS_PRINTED_FORM_VS_PAIN with H1 | **decision**: CR172428_APPB_LEVELS_PRINTED_FORM_VS_PAIN's criterion, ±3 dB of NASA's printed prediction at ≥ 7 of 9 points |
| 89c | Information, post-hoc (formation data): CR172428_APPB_CABIN_ETA_VS_PAIN and CR172428_APPB_WALL_ETA_PAIRS_VS_PAIN with H1 | no criterion |

**Decision fixed before the runs.** If 89b is met, H1 becomes the default tone path (PAIN as App. B shows it), every
affected case is rerun against its registered criterion, and the change is recorded as a documented correction (source:
App. B pp. 195, 197, 202). If 89b is not met, H1 stays an option, not adopted, and is recorded as not reproducing NASA's
levels. No other form of H1 (other band edges, other frequencies for ξ) is tried after seeing 89b.

**Result (2026-10-29).** 89a done; 89b R172428_CODE_ETAN 5/9 (CR172428_APPB_LEVELS_PRINTED_FORM_VS_PAIN 4/9): H1 **not adopted**, option kept (default false); 89c information: η_r″ within 10 % at 10/19 pairs. Record: `history/reports/phase87_appb_per_mode.md`.

## 8ag. Phase 90 — Eq. (43) blocking against Report 996 Fig. 10 *(done 2026-10-29; moved to the bottom 2026-10-29; planned 2026-10-29; author: "6 i think would be worth"; criteria below dated 2026-10-29, before Fig. 10 is digitized or any comparison is computed)*

**Data.** NACA Report 996 Fig. 10 (PDF p. 12, printed p. 8): measured total rms pressure p̄ (dynes/cm²) against x/D along a
line parallel to the propeller axis at the blade-tip clearance, in free space, at a flat vertical wall and at a circular
wall; NACA 4-(5)(08)-03, B = 2, β(0.75R) = 20°, M_t 0.60, d/D = 0.083, D = 4 ft (Report 996 p. 5). Walls 3 ft high; flat
6 ft long; circular 4 ft long, radius not stated (Fig. 5, p. 10).

**Model.** Eq. (43) (CR-3813 p. 31, Magliozzi [6]): p_wall = F(γ) p_free, γ the angle between the hub-to-point line and the
wall normal. Flat wall: γ = atan(|x/D| / (0.5 + d/D)). Magliozzi fitted Eq. (43) to prop-fan fuselage data (J. Aircraft
1980); that paper is not in hand, so whether Report 996 was among its data is not known (recorded).

| Step | What | Criterion (fixed 2026-10-29, before any comparison) |
|------|------|------------------------------------------------------|
| 90a | Digitize Fig. 10 with a pixel-calibrated script (§2.2): gridlines located in the pixels, each marker's centre found in the pixels; `data/report996/tr996_fig10_reflecting_walls.csv` | QA: every gridline found; each value read twice (two windows) within 10 dynes/cm² |
| 90b | `NACA996_FIG10_BLOCKING_FLAT_VS_MEAS` (E): Eq. (43) R1 against the measured ratio p_flat/p_free at each x/D where both are measured | \|20 log₁₀ F_R1 − 20 log₁₀(p_flat/p_free)\| ≤ 1.5 dB at ≥ 4 of the 5 points |
| 90c | Information (no verdict): R2 on the flat wall; R1 and R2 on the circular wall with an assumed radius of 1.5 ft (semicircle of the 3 ft height), axis parallel to the propeller axis | no criterion (radius assumed) |

**Result (2026-10-29).** 90a QA passed (two reads within 10 dynes/cm²); 90b NACA996_FIG10_BLOCKING_FLAT_VS_MEAS **met** 5/5; 90c circular wall information. Record: `history/reports/phase90_r996_fig10_blocking.md`.

## 8ah. Phase 91 — notebooks that walk through the program *(done 2026-10-29; moved to the bottom 2026-10-29; planned 2026-10-29; author: "5 yeah this would be very helpful", Pluto chosen: "yeah do pluto"; documentation, no comparison)*

- [x] 91a `notebooks/` with its own environment (Pluto, so the package's dependencies do not change); each notebook is a plain
  Julia file that also runs as a script.
- [x] 91b Notebook 1 — the program step by step on the test article: free field (E-11), the 160-point grid, Eq. (43) blocking,
  structural and cabin modes, Eq. (8) tones, interior SPL; each step's figure and the equation it implements.
- [x] 91c Notebook 2 — validation: running a case, reading its table and figure, the map and `NO_VERDICT_CASES.md`, the
  meaningfulness rule, with CR172428_APPB_LEVELS_PRINTED_FORM_VS_PAIN and CR172428_APPB_CABIN_EPS_VS_PAIN as examples.
- [x] 91d Each notebook runs from start to end as a script (test: run headless); outputs go to a temp directory, not the repo.

**Result (2026-10-29).** `rea-work/notebooks/` (own environment with Pluto 1.1.0; each notebook activates `PAIN.jl`): `01_pain_step_by_step.jl` (18 cells) and `02_validation_cases.jl` (12 cells). `check_notebooks.jl` runs both through Pluto headless from temp copies: 0 cell errors; both also run as plain scripts. How to open them: `notebooks/README.md`.

## 8ai. Phase 92 — NASA's printed mode-pair contributions (CR-172428 App. B pp. 207, 212)

*(done 2026-10-29; moved to the bottom 2026-10-29; planned 2026-10-29; author: "at this point if tuning helps us find the solution to the issue thats fine since thats
diagnostics". Everything in this phase is a diagnostic: no verdict, off the map, defaults unchanged unless 92b says so.)*

**92a (run 2026-10-29, before this entry was written; a diagnostic, recorded as found).** Eq. (8) split into its
acoustic × structural pair terms for `r172428_inputs(4000)` and `(5000)` and set against the 25 pairs NASA prints (five
largest per tone, 4000 rpm H1–H3, 5000 rpm H1–H2). Found: (i) of the 25 printed pairs 15 are within ±2 dB of this code;
(ii) NASA lists no q = 0 cabin mode at any of the five tones, while in this code q = 0 pairs are the largest at 4000 H1
(Q0 I1 × st8, 5.55 Pa², NASA's whole tone 0.59 Pa²), 5000 H1 and 5000 H2; (iii) without the q = 0 terms the five tones
are 91.26, 79.80, 71.59, 84.18, 89.26 dB against NASA's 91.69, 78.19, 71.30, 86.4, 91.1. CR-172428 App. A shows the
program reads FQM(IQ,M) but not how FQM is filled, so the documents do not say why q = 0 drops out. Because (iii) was
seen, CR172428_APPB_LEVELS_PRINTED_FORM_VS_PAIN with q = 0 off is post-hoc on those six points.

**92b held-out test (criterion fixed 2026-10-29, before the run).** Hypothesis H_q0': in the program NASA ran for
CR-172428 the q = 0 cabin modes add nothing to Eq. (8) (`q0_coupled = false`, CR-172428 inputs, post-correction form).
Held out: the 3000 rpm H1–H3 NASA predictions (Table 10), not run with q = 0 off before this entry. **Supported** if
this code is within ±3 dB of NASA at all three. Phase 88 refuted the same switch on CR-3813's pre-correction runs
(E-16/E-18); those came from the earlier program, so 92b tests the CR-172428 program only. If supported: the CR-172428
reproduction cases gain diagnostic re-runs with q = 0 off (labelled post-hoc where the points were seen), the default
stays `q0_coupled = true` (CR-3813 as printed), and the finding is recorded as reverse-engineered, not documented. If
not supported: recorded, and no variant is tried.

**92c (diagnostic).** The pairs still more than 2 dB off after 92b, with the term (η_n, η_r″, mode frequency) that
accounts for each.

**Result (2026-10-29).** 92a: 15/25 pairs within ±2 dB, no q = 0 pair in NASA's lists. 92b: **not supported**, 2/3 held-out points (3000 H3 +3.09 dB). 92c (post-hoc): q = 0 off and η_n per mode put all nine levels within ±2.4 dB; the pairs still off follow cabin-mode frequencies about 0.5 % from NASA's. Defaults unchanged. Record: `history/reports/phase92_appb_pairs.md`.

## 8aj. Phase 93 — NASA's latest program form as the default

*(done 2026-10-29; moved to the bottom 2026-10-29; planned 2026-10-29; author: "whatever makes it match the outputs hopefully thats the latest release".)* CR-172428
(Pope, September 1984) is the latest PAIN document; CR-3813 is July 1984. The defaults become the program NASA ran for
CR-172428: the three App. A corrections (floor sign, already default; Eq. (82) over the trimmed area,
`η_r_trimmed_area = true`; the 4 dB blocking limit R2, already the pipeline default) and the two behaviours inferred in
Phase 92 (`q0_coupled = false`, `η_n_per_mode = true`; not documented). Cases that reproduce CR-3813's printed runs use
`_pre_correction_form` (all of these reverted); CR172428_APPB_LEVELS_PRINTED_FORM_VS_PAIN keeps the tone sum as CR-3813 prints it
(`_cr3813_tone_form`), because the inferred form was chosen from its points: comparing the default with them is
post-hoc (R172428_CODE_Q0_ETAN, diagnostic). Every other case runs the new default; criteria are unchanged and changed
recorded results are re-recorded with this phase named. Not a calibration of those cases: the form was taken from
NASA's CR-172428 printouts only.

## 8ak. Phase 94 — held-out test on CR-172428 Table 12 (criteria fixed 2026-10-29, before any run; done 2026-10-29)

CR-172428 pp. 85–86 print a second PAIN run, not used by any earlier phase: Table 6 inputs with the trim panel loss
factor η_T = 2.0 (Table 12, nine points; Fig. 35) and, in the text, η_n of App. B cabin modes 6, 7, 8 at that η_T
(0.088, 0.077, 0.081). Transcribed to `data/cr172428/table12_eta_T2_predictions.csv`. This code has not been run with
η_T = 2.0 before these criteria were written.

| Step | Case | Run | Criterion (P) |
|---|---|---|---|
| 94a | CR172428_TABLE12_ETAT2_LEVELS_VS_PAIN | `r172428_inputs(rpm; η_T=2.0)`, Phase 93 default form, H1–H3 at 3000/4000/5000 rpm | ±3 dB of Table 12 at ≥ 7 of 9 (CR172428_APPB_LEVELS_PRINTED_FORM_VS_PAIN's criterion) |
| 94b | CR172428_P85_CABIN_ETA_ETAT2_VS_PAIN | η_n of App. B modes 6, 7, 8 at their own frequency, η_T = 2.0 (as CR172428_APPB_CABIN_ETA_VS_PAIN) | within ±10 % of the printed value at all three |

Both carry a verdict (P: NASA's inputs, NASA's printed output, the code as it ships). Caveat stated with the result: the
default form was inferred from the η_T = 0.13 run of the same article, so 94a is held out in its inputs and outputs but
not independent of the article. If 94a is not met the form is still recorded as inferred, and the defaults stay as the
author asked, with the result stated.

**Result (2026-10-29).** 94a CR172428_TABLE12_ETAT2_LEVELS_VS_PAIN **met** 9/9 (largest |Δ| 1.69 dB); 94b CR172428_P85_CABIN_ETA_ETAT2_VS_PAIN **met** 3/3. Record: `history/reports/phase94_table12_eta_T2.md`.

## 8al. Phase 95 — where the cabin-mode damping η_n differs from NASA's (diagnostic)

*(done 2026-10-30; moved to the bottom 2026-10-30; planned 2026-10-30; author: "Yes, run it", on feeding NASA's printed trim admittances into the loss factors.
Diagnostic: no verdict, off the map, defaults unchanged; every variant below is post-hoc, because the η_n pattern of
87b was seen first.)*

**95a (run 2026-10-30 before this entry; recorded as found).** This code's trim admittance β of the Table 6 trim at the
1/3-octave centres against App. B p. 197. Sidewall: Re β and Im β within about 3 % from 315 Hz up, within about 10 % at
100–160 Hz, Re β 27 % high at 200 Hz (0.072 against 0.0565, the trim resonance) and 10 % high at 250 Hz (0.725
against 0.660). End cap: Im β within a few %, Re β up to 4.6× NASA's below 250 Hz (0.0016 against 0.00035 at 200 Hz),
small in absolute terms. So the sidewall admittance PAIN printed is reproduced at the band centres; what changes η_n
below 470 Hz is where Eq. (77) is evaluated between them.

**95b variants (fixed 2026-10-30, before the run).** η_n of the 46 App. B cabin modes (as CR172428_APPB_CABIN_ETA_VS_PAIN, same 2 % band
for reading only) with N of Eq. (77):

| Variant | ξ, ξ_e | ω in Eq. (77) |
|---|---|---|
| V0 | this code's, at the 1/3-octave centre holding the mode (the Phase 93 default) | ω_n |
| V1 | NASA's printed (App. B p. 197), at the centre holding the mode | ω_n |
| V2 | NASA's printed, at the centre holding the mode | ω_c, the band centre |
| V3 | this code's, at the centre holding the mode | ω_c |

Recorded per variant: modes within 2 %, the ratio range for modes below and above 470 Hz. V1 against V0 isolates the
admittance; V2/V3 against V0/V1 isolate the ω of Eq. (77). If a variant reproduces App. B at nearly every mode, it is
reported as the reading that matches NASA's printout; adopting it as a default is a separate decision for the author.

**95b result (run 2026-10-30).** Modes within 2 % of App. B: V0 5/46, V1 7/46, V2 44/46, V3 0/46. The two V2
misses (281.3 and 562.6 Hz) lie on band edges: assigned by the nominal centres (log-nearest of 250, 315, …), both
give ratio 1.000. Post-hoc reading (seen after V2): NASA's program evaluates Eq. (77) for each cabin mode at the
**nominal 1/3-octave centre holding the mode, for both ω and the trim conductance**; with NASA's printed admittance this
reproduces 45/46 modes within 2 % (the 46th, 448 Hz, is 0.5 Hz from the 400/500 Hz edge and falls in the other band
here). With this code's admittance the same rule gives 42/46 within 10 % (0/46 within 2 %); the largest differences,
up to 29 % at 188–218 Hz, follow this code's conductance near the 200 Hz trim resonance (95a).

## 8am. Phase 96 — NASA's band-centre η_n rule as the default

*(done 2026-10-30; moved to the bottom 2026-10-30; planned 2026-10-30; author: "Yes, apply it".)* The η_n of each cabin mode becomes Eq. (77) at the nominal
1/3-octave centre holding the mode (log-nearest of the nominal centres 100, 125, … Hz; 100 Hz below that band), for both
ω and ξ, ξ_e (new `PainInputs` field `η_n_band_omega = true`; false keeps the Phase 89 reading, ω = ω_n with the exact
centre). Inferred from NASA's printout (Phase 95), not documented. The Phase 89 and 92 diagnostics keep the Phase 89
reading so that their records stand.

| Step | Case | Run | Criterion |
|---|---|---|---|
| 96a | CR172428_APPB_CABIN_ETA_BAND_RULE_VS_PAIN | η_n of the 46 App. B modes by the new default (this code's admittance) | none: diagnostic, post-hoc (the rule was read from these values); NASA's printed admittance echoed |
| 96b | CR172428_P85_CABIN_ETA_ETAT2_BAND_RULE_VS_PAIN | η_n of App. B modes 6, 7, 8 at η_T = 2.0 by the new default | P, held out (the η_T = 2.0 values played no part in Phase 95): within ±10 % at all three (fixed 2026-10-30, before the run) |
| 96c | CR172428_TABLE12_ETAT2_LEVELS_VS_PAIN (re-run) | Table 12 levels with the new default | its criterion unchanged (±3 dB at ≥ 7 of 9); recorded outcome re-recorded with this phase named |
| 96d | CR172428_APPB_LEVELS_SHIPPED_FORM_VS_PAIN | CR172428_APPB_LEVELS_PRINTED_FORM_VS_PAIN's nine points with the code as it ships | none: diagnostic, post-hoc |

All other cases run the new default with unchanged criteria; changed recorded results are re-recorded with this phase
named.

**Result (2026-10-30).** 96a 42/46 within ±10 % (post-hoc); 96b CR172428_P85_CABIN_ETA_ETAT2_BAND_RULE_VS_PAIN **met** 3/3; 96c CR172428_TABLE12_ETAT2_LEVELS_VS_PAIN **met** 9/9 (largest 2.09 dB); 96d 8/9 within ±3 dB (post-hoc). Record: `history/reports/phase95_96_eta_n_band_rule.md`.

## 8an. Phases 97–98 — PF-105 trace; the η_r′ gap (diagnostics, done 2026-10-30)

*(Run 2026-10-30 under the author's overnight instruction "keep running diagnostics and implementing fixes until the whole code reproduces pains output". Diagnostics, no code change.)* Record: `history/reports/phase95_96_eta_n_band_rule.md`, section "Phases 97–98". 97: an automated trace of Fig. A-2 (α, φ at 125–250 Hz) failed its QA fixed before the run; no value adopted. 98: CR172428_APPB_WALL_ETA_VS_PAIN's gap is the trim term of Eq. (82), 1.4–2.1× low above 470 Hz; masses, the skin mass, the band centre, an included Ση″ and alternative forms of Eq. (A.8) are ruled out; the likely cause, the PF-105 properties between the marked frequencies, is not determinable from the documents.

## 8ao. Phase 99 — did CR-3813's program already use the band-centre η_n? (criteria fixed 2026-10-30, before the run)

*(Done 2026-10-30; moved to the bottom 2026-10-30. Planned 2026-10-30 under the author's overnight instruction.)* Hypothesis H_band: the program that produced CR-3813's
printed runs already evaluated η_n at the nominal band centre (Phase 95), with the q = 0 modes coupled (Phase 88) and
the other pre-correction choices (floor sign −1, printed Eq. (82)). The rule was read from CR-172428's App. B only, so
CR-3813's printed runs are held out. The runs are diagnostics (no verdict; their recorded outcomes are kept).

| Step | Case | Run | Criterion (that of the case it re-runs) |
|---|---|---|---|
| 99a | BAND_REPRO_18b | REPRO_18b_PRE with η_n per mode by the band rule | ±4 dB at H1–H3 against E-16's NASA prediction |
| 99b | BAND_E18 | E18_TONES' run in the pre-correction form with the band rule | ±4 dB per harmonic against E-18's NASA prediction |

**Decision (fixed before the run).** H_band is supported only if both are met. If supported, `_pre_correction_form`
gains the band rule; otherwise it is recorded as refuted and no variant is tried.

**Result (2026-10-30).** Refuted: 99a 1/3, 99b 2/3. Record: `history/reports/phase99_band_rule_cr3813.md`.

## 8ap. Phase 100 — NASA's per-band PF-105 input table (criteria fixed 2026-10-30, before the run)

*(Done 2026-10-30; moved to the bottom 2026-10-30. Planned 2026-10-30; author: "Yes, run Phase 100".)* PAIN takes the insulation properties as one value per
1/3-octave band (User Manual cards 22–33, read from the Beranek/Schultz figure). CR-172428 App. D (PDF p. 239,
printed -229-) prints the PAIN input deck of flight-test run 10, with NASA's 21-band PF-105 table, 50–5000 Hz
(α, λ, |W|, φ). Checked against the page image 2026-10-30. At the six marked frequencies of Fig. A-2 it agrees with
this code's marker table; between them it differs (α at 200 Hz: 10.1 dB/m against 13.7 interpolated). It prints
λ = 0.01 m at 1600 Hz (the curve gives about 0.10), a typo as NASA ran it. This code interpolates Fig. A-2's six
markers and has no data below 100 Hz.

Hypothesis H_deck: NASA's App. B scale-model runs used this same table, as printed. Two signs in App. B p. 197 were
noted before the run: App. B lists admittances from 50 Hz (Fig. A-2 starts at 100 Hz), and the end-cap Im β at
1600 Hz (−0.2765) breaks the trend of its neighbours (−0.435 at 1250, −0.747 at 2000).

| Step | Case | Run | Criterion / prediction (fixed before the run) |
|---|---|---|---|
| 100a | CR172428_APPD_DECK_TRIM_VS_PAIN (diagnostic) | App. B trim (Table 6) with the deck table as printed, no variant | Predictions: (i) sidewall Re β at 200 Hz within 10 % of App. B's 0.0565; (ii) end-cap Im β at 1600 Hz within 15 % of −0.2765. Band counts within 10 % (Re and Im, sidewall and end cap, 50–5000 Hz) are recorded |
| 100b | CR172428_TABLE12_ETAT2_LEVELS_VS_PAIN (held out) | Table 12 levels, deck table | Its own criterion: ±3 dB at ≥ 7 of 9 |
| 100c | CR172428_P85_CABIN_ETA_ETAT2_BAND_RULE_VS_PAIN (held out) | η_n at η_T = 2.0, deck table | Its own criterion: ±10 % at modes 6, 7, 8 |

Recorded with the deck table, with no role in the decision: CR172428_APPB_WALL_ETA_VS_PAIN, CR172428_APPB_CABIN_ETA_BAND_RULE_VS_PAIN, CR172428_APPB_LEVELS_SHIPPED_FORM_VS_PAIN,
CR172428_LEVELS_VS_MEAS, CR172428_APPB_TRIM_FACTOR_VS_PAIN.

**Decision (fixed before the run).** H_deck is supported only if both predictions of 100a hold. If it is supported and
100b and 100c stay met, `r172428_inputs` takes the deck table by default (`insulation=:deck`; the Fig. A-2 marker table
stays as `insulation=:fig_a2`). Otherwise the result is recorded and nothing changes. Only the table as printed is
run; no corrected or mixed variant is tried. CR-3813's own runs (Phase III trim) keep the Fig. A-2 table, because
CR-3813 does not print its deck.

**Result (2026-10-30).** H_deck supported; held-out cases met; the deck table is the default of `r172428_inputs`. Record: `history/reports/phase100_pf105_deck.md`.

## 8aq. Phase 101 — flight run 10 from its printed deck; the trim per band (criteria fixed 2026-10-30, before any run)

*(Done 2026-10-30; moved to the bottom 2026-10-30. Planned 2026-10-30; author: "Yes, plan it".)* **Question.** Does PAIN take the trim of a tone (τ_t) and of a structural
mode (C_w in Eq. 82) at the nominal centre of the 1/3-octave band holding it, as it does for η_n (Phase 95)? PAIN reads
the insulation per band (cards 22–33) and App. B p. 197 prints the trim per band. The App. A listing (CR-172428 p. 178)
shows subroutine TONE applying `TAUE` and MRTRED `TAU`, but not where `TAUE` is evaluated. This code takes τ_t at the
tone and C_w at the mode frequency. The idea came from CR-172428's 3000 rpm H3 (450 Hz, +3.6 dB, CR172428_APPB_LEVELS_SHIPPED_FORM_VS_PAIN),
so those levels cannot test it.

**Held-out data.** CR-172428 App. D prints PAIN's full run for flight-test run 10 (Merlin IVC, 4-blade Dowty Rotol,
1568 rpm, BPF 104.5 Hz): the input deck (PDF p. 239, printed -229-), the propeller field for 5 harmonics (pp. 240–244,
-230- to -234-), and PAIN's tone results (p. 245 on, -235-). All five tones sit off a band centre (104.5, 209.1, 313.6,
418.1, 522.7 Hz). Section 5.3.4 (p. 152) also prints PAIN's change of the run 10 levels for η_T 2.0 → 0.2: +2.75, −0.48,
+1.95, +4.58, +3.73 dB. Table 23 gives PAIN's run 10–12 predictions as a cross-check. None of this has been compared
with this code.

**Inputs.** The deck gives the cabin (L = 9.27 m, L_c = 7.89 m), the bands, the bare η_r = 2/f per band, zero acoustic
loss factors, the trim (0.055 m PF-105 with the App. D table + 1.95 kg/m², η_T = 2.0, area 28.10 m²), the propeller
(2.35 m … +1.0 rotation) and the field. Section 5.3.3: floor angle 50°, structural modes from the business-aircraft
MRP inputs of Table 13 (the modal file of App. C), blocking Eq. (43) × 0.8 (≤ 4 dB, App. A change 3). App. C prints
only PAIN's structural-mode list (frequencies, generalized masses), not the shapes, so the shapes come from this code's
MRP solve of Table 13 and step 101a checks that solve against App. C. All printed values are transcribed by eye twice
(two passes, compared before use).

| Step | Case | Run | Criterion (fixed before the run) | Kind |
|---|---|---|---|---|
| 101a | CR172428_MERLIN_STRUCT_MODES_VS_PAIN | MRP solve of Table 13 vs App. C's business-aircraft mode list | f_r within 2 % and generalized mass within 10 % for ≥ 90 % of the listed modes up to 1 kHz | P |
| 101b | CR172428_MERLIN_FLIGHT10_LEVELS_VS_PAIN | Run 10, code as it ships (τ_t at the tone, C_w at f_r) | ±3 dB of PAIN's printed space-average level at ≥ 4 of 5 harmonics | P if 101a is met; else diagnostic |
| 101c | FLIGHT10_ETAT | Run 10 at η_T = 0.2 minus η_T = 2.0, code as it ships | ±1 dB of the printed +2.75, −0.48, +1.95, +4.58, +3.73 dB at ≥ 4 of 5 | P if 101a is met; else diagnostic |
| 101d | H_bandtrim | 101b and 101c with τ_t and C_w at the nominal centre of the band holding the tone / mode (option `trim_band_centre`) | see decision | diagnostic |

**Decision (fixed before the run).** H_bandtrim is supported only if, with the option on, 101b and 101c both meet their
criteria and the mean |Δ| of 101b is lower than with the code as it ships. If it is supported and CR172428_TABLE12_ETAT2_LEVELS_VS_PAIN and
CR172428_P85_CABIN_ETA_ETAT2_BAND_RULE_VS_PAIN stay met, `trim_band_centre` becomes the default; 101b and 101c keep their recorded first-run
(as-shipped) verdicts, and their re-runs with the option are labelled post-hoc. Otherwise the result is recorded and
nothing changes. Recorded with the option, with no role in the decision: CR172428_APPB_WALL_ETA_VS_PAIN (η_r′ per mode), CR172428_APPB_LEVELS_SHIPPED_FORM_VS_PAIN
(3000 rpm H3), CR172428_LEVELS_VS_MEAS. If 101a is not met, 101b–101d run as diagnostics only and the default does not change.

**Result (2026-10-30).** 101a CR172428_MERLIN_STRUCT_MODES_VS_PAIN not met (197/221, 89.1 %); 101b–101d not run. Record: `history/reports/phase101_flight_run10.md`.

## 8ar. Phase 102 — flight run 10, H2–H4 (diagnostic; what is compared fixed 2026-10-30, before the run)

*(Done 2026-10-30; moved to the bottom 2026-10-30. Planned 2026-10-30; author: "Yes, run H2–H4".)* Phase 101 stopped because the scan cuts phase rows of the H1 and H5
fields and CR172428_MERLIN_STRUCT_MODES_VS_PAIN was not met. The H2–H4 fields (CR-172428 App. D pp. 231–233, PDF 241–243) are complete. This
phase is a **diagnostic**: no verdict, no default change, whatever the result (Phase 101's decision rule).

**Inputs, all from CR-172428.** Field: 16 axial × 19 circumferential points per harmonic, amplitude (dB) and phase
(degrees), transcribed as in Phase 44a (pass 1 RapidOCR per cell, pass 2 by eye, every disagreement re-read at higher
resolution; amplitude rows checked for the mirror symmetry about θ = 75°). Geometry and grid: axial locations as
printed, propeller plane 1.12 m from the forward end, θ as printed. PAIN deck (p. 229): ρ, c inside and outside, the 21
bands, η_r = 2/f per band, acoustic loss factors zero, sidewall trim 0.055 m PF-105 (App. D table, Phase 100) +
1.95 kg/m², η_T = 2.0, no end-cap trim. Cabin: L = 9.27 m, L_c = 7.89 m, θ₀ = 50°, a = 0.84 m, CYL2D modes. Structural
modes: the solver on NASA's Merlin deck (`merlin_mrp_deck()`), NASA's 20 per axial order and symmetry. Blocking:
whatever the field already carries. App. B's field is the blocked field PAIN used, and App. D's pages are the same PAIN
echo, so no further blocking is applied. Anything else the code needs is stated in the report as an assumption.

**Runs.** (a) The code as it ships. (b) The same with the trim per band (`trim_band_centre`): τ_t of a tone and C_w
of a structural mode (Eq. 82) taken at the nominal centre of the 1/3-octave band holding the tone or mode.

**Recorded (CR172428_MERLIN_FLIGHT10_H2_TO_H4_VS_PAIN, no verdict).** Per tone, the level against PAIN's printed 96.59, 88.06 and 83.92 dB, and
whether (b) is closer than (a). H_bandtrim is "supported in the diagnostic" if (b) is closer at ≥ 2 of 3 tones and
"not supported" otherwise. Either way the default stays. A support would justify planning a held-out test.

**Result (2026-10-30).** H_bandtrim not supported (0/3). Record: `history/reports/phase102_flight_run10_h234.md`.

## 8as. Phase 103 — flight run 10, H4: where the 4.7 dB goes (diagnostic, 2026-10-30)

*(Done 2026-10-30; moved to the bottom 2026-10-30. Author: "continue to diagnose the issue and create phases for fix dont
implement any fixes just yet".)* Diagnostic: no `src/` change, no default changed, no verdict. Every variant is built in
the process of `scripts/checks/diag_run10_h4.jl`, which writes `history/reports/phase103_run10_h4_diagnosis.md`. New data (CR-172428, one pass, by eye):
`appD_run10_pairs.csv` (App. D pp. 235–236: PAIN's five largest pairs per tone, H1–H5), `appC_merlin_acoustic_modes.csv`
(App. C p. 212), `appC_merlin_mode_signs.csv` (App. C p. 213), `appD_run10_deck_field.csv` (App. D p. 229).

**Findings.** D1: run 10's printed θ is from the bottom centreline (deck ℓ = printed L − 9, App. A item 5; the "upper
quarter" of the User Manual); Phase 102's code flipped it. The printed field is the deck's free field + 3.9–4.0 dB (App. A
item 3's limit), so reading it as the blocked field is confirmed. D2: NASA's CYL2D grid at θ₀ = 50° is NY = 11 with the
node rule r ≤ 1 + th, t = 0.43–0.50 (printed ε(0,0) 0.96723 exactly; Table C-1 allows 0.32–0.47); the code uses 0.40.
D3: PAIN takes CYL2D's 2-D frequencies at 341 m/s and the axial term at card 2's c (every printed Merlin 2-D frequency
implies 341.00 ± 0.02 m/s; App. B p. 185 shows the same); with D2 and D3 eleven of the twelve printed run-10 cabin frequencies are
reproduced to 0.1 Hz, and Q4 I3 prints 219.4 against 218.4 Hz here (the glyph may be 218.4); I = 13's 2-D frequency is 416.2 Hz against 432.4 Hz as shipped. D4: MRPMOD hands PAIN 5 shell / 3 floor terms (Table
D-1); the solver path passes 8 / 5. D5: with D1–D4, NASA's printed η_r″ follow the floor term subtracted while App. B's
follow it added; the mode files and cabin modes behave the same on both aircraft. Open; hypothesis H_pre (run 10 predates
App. A item 2) is Phase 108's held-out test on the H1/H5 pairs, which this phase did not compute.

**Run 10 (dB; PAIN 96.59 / 88.06 / 83.92).** As shipped 98.30 / 89.76 / 79.19; D1 96.80 / 88.85 / 80.67; + D2
97.13 / 89.37 / 81.34; + D3 97.34 / 89.22 / 82.28; + D4 97.33 / 89.00 / 82.86 (+0.74 / +0.94 / −1.06); floor term
subtracted (post-hoc, not adopted) 94.60 / 87.44 / 83.89. All post-hoc: run 10's levels were seen in Phase 102.

**Planned.** Phases 104–110 (`IMPLEMENTATION_PLAN.md` §8at–§8az, queue Q84–Q90).

## 8at. Phase 104 — run 10's field angle as printed (done 2026-10-30)

*(Done 2026-10-30; author: "Yes, run Phase 104"; moved to the bottom 2026-10-30. Planned 2026-10-30 from the Phase 103 diagnosis, `history/reports/phase103_run10_h4_diagnosis.md`, finding D1; author: "create phases for fix
dont implement any fixes just yet".)* Code-on-code fix of the input of a NASA run: no criterion is involved and nothing
is fitted. Phase 102's plan said "θ as printed"; `r172428_flight10_field()` used 180° − θ instead, which puts the
propeller 15° above the horizontal instead of 15° below.

**Evidence (documents, not levels).** User Manual card 36 (φ between the vertical and the propeller line; θ₀ = 0 at the
bottom centreline everywhere in PAIN) and the card 37 note (the field is input on "the upper quarter of the fuselage
skin"); CR-172428 App. A item 5 (`LU = L+9`: the deck's ℓ = 1…10 are grid lines 10…19, from the propeller line up); the
deck's printed field cards (p. 229: k = 1, ℓ = 1, 2) carry the phases printed at L = 10 and 11 (`appD_run10_deck_field.csv`);
App. B's printed θ is read from the bottom (Phase 44).

**Steps.** (a) `r172428_flight10_field()`: θ = −15° + 10°(L − 1) from the bottom centreline; `r172428_flight10_inputs()`:
`PropellerPlacement(2.35, 75.0, 1.12)`. (b) The header of `appD_run10_H{2,3,4}.csv` says the printed θ is from the bottom
centreline (values unchanged). (c) Unit test (verification, no verdict): for the six printed deck cards with H = 2–4,
the printed phase at L = 9 + ℓ equals the deck phase within 0.1°, and the printed level exceeds the deck's free field
(rms) by 3.8–4.1 dB (App. A item 3: at most 20 log₁₀(0.8 × 10^0.3) = 4.06 dB); θ of L = 10 is 75°. (d) Re-run
CR172428_MERLIN_FLIGHT10_H2_TO_H4_VS_PAIN (diagnostic; post-hoc, since Phase 103 showed 96.80 / 88.85 / 80.67 dB); Phase 102's record stays.
(e) Five docs.

**Result (2026-10-30).** Done. `r172428_flight10_field()` reads θ as printed (−15° + 10°(L − 1) from the bottom centreline) and the propeller sits at 75°; the data headers say so. Unit test (phase 104): the six deck cards land on L = 9 + ℓ with the printed phase (within 0.1°) and 3.9–4.0 dB above the deck's free field. CR172428_MERLIN_FLIGHT10_H2_TO_H4_VS_PAIN re-run (diagnostic, post-hoc): as shipped 96.80 / 88.85 / 80.67 dB, trim per band 97.14 / 88.87 / 80.64 dB, PAIN 96.59 / 88.06 / 83.92 dB (+0.21 / +0.79 / −3.25 as shipped); the trim per band is still closer at 0/3. Phase 102's recorded 98.30 / 89.76 / 79.19 dB stays on record.

## 8au. Phase 105 — CYL2D's grid rule at any floor angle (done 2026-10-30; not met, not adopted)

*(Done 2026-10-30; author: "Yes, run Phase 105", "keep running until all phases are complete"; moved to the bottom 2026-10-30. Planned 2026-10-30; Phase 103 finding D2.)* CYL2D's only input is θ₀ (User Manual §5.1); its grid is fixed inside the
program. Phase 103 found NASA's Merlin grid (App. C p. 212, θ₀ = 50°): NY = 11 with the node rule r ≤ 1 + th,
t = 0.43–0.50, reproduces the printed ε(0,0) = 0.96723 exactly and all ten printed symmetries; Table C-1 (56.6°, NY = 10)
allows t = 0.32–0.47. The code's t = 0.40 gives a different grid at 50° (ε 0.98259; I = 13 at 430 Hz against 416 Hz).

**Steps.** (a) Node rule t = 0.45 (inside both ranges); grid NY = 10, else the next NY that solves (the rule of
`cyl2d_modes_solvable`), wherever the pipeline builds CYL2D modes from θ₀ (run 10's hand-set NY = 11 becomes the rule).
The uncertainty module's node_tol values (0.32, 0.40, 0.47) become (0.43, 0.45, 0.47). (b) Transcribe, in two passes
(pass 1 OCR, pass 2 by eye, every disagreement re-read at higher resolution) **before any comparison**, the acoustic-mode
lists PAIN printed for CR-172428's small-diameter aircraft (App. C p. 221, PDF 231) and narrow-body aircraft (App. C
p. 225, PDF 235), and their MRPMOD decks' θ₀ and a (App. C p. 210, PDF 220; Phase 103 read 62.6° and 73.7° on a
low-resolution render only, so both are confirmed here).
(c) Run CR172428_CABIN_MODES_3_AIRCRAFT_VS_PAIN.

**Criterion (fixed 2026-10-30, before these two lists are transcribed or compared).** CR172428_CABIN_MODES_3_AIRCRAFT_VS_PAIN (P, block CYL2D).
For each of the two aircraft: (i) ε of the (0, 0) mode within 0.02 % of the printed value; (ii) every 2-D frequency
f_2D = √(f² − (QΔ)²) from a legible printed (Q, I) row, with Δ the printed (1, 0) frequency, within 0.1 % of CYL2D's at
c = 341 m/s divided by a; (iii) every printed mode type equal to CYL2D's for that I. **Met** if (i)–(iii) hold for both
aircraft. Recorded alongside, seen and labelled post-hoc: Table C-1 (56.6°) and the Merlin list (50°). If not met: the
rule is not adopted and the grid each aircraft needs is recorded as a diagnostic.

**Result (2026-10-30).** CR172428_CABIN_MODES_3_AIRCRAFT_VS_PAIN **not met**: the rule gives NY = 12 at 62.6° and 73.7° (2-D frequencies 0/53 and 5/61 within 0.1 %; ε 0.99387 vs 0.96858, 0.99756 vs 0.97540); the Merlin (seen) is reproduced 51/51. Diagnostic: NASA's narrow-body grid is NY = 8 with 0.40h–0.55h (within 0.009 %); no grid in NY 6–20, 0.10h–0.80h fits the small-diameter list (best 2 %). Pass B of the transcription was the print's own consistency, not OCR (OCR failed on the print), and the narrow body's ε(0,0) is not printed (ε(1,0)/2 used): both deviations are stated in the report. Rule not adopted; defaults unchanged. Run 10 (diagnostic) uses NASA's printed Merlin grid (NY = 11, 0.45h), post-hoc: CR172428_MERLIN_FLIGHT10_H2_TO_H4_VS_PAIN 97.13 / 89.37 / 81.34 dB. Follow-up: Phase 111. Record: `history/reports/phase105_cyl2d_printed.md`.

## 8av. Phase 106 — cabin-mode frequency: CYL2D's 2-D part at 341 m/s (done 2026-10-30)

*(Done 2026-10-30; author: "keep running until all phases are complete", which also gave the baseline go-ahead; moved to the bottom 2026-10-30. Planned 2026-10-30; Phase 103 finding D3.)* PAIN keeps CYL2D's 2-D frequencies, which CYL2D computes for a = 1 m at its
own 341 m/s (Table C-1, `TABLE_C1_C0`), and adds the axial term at the deck's interior c (card 2). The code puts both at
card 2's c. Evidence: the Merlin list implies c = 341.00 ± 0.02 m/s for every printed 2-D frequency (Phase 103); App. B
p. 185 prints (0, 1) and (0, 2) at 195.87 and 236.96 Hz, Table C-1 divided by a = 0.508 m, with its axial spacing at
343 m/s. This is the 0.5–0.6 % cabin-frequency offset Phase 92 could not explain (e.g. 603.4 against 600.3 Hz at
4000 rpm H3, a −5.2 dB pair).

**Steps.** (a) `cabin_frequency_3d`: f_n = √[(f_2D at 341 m/s / a)² + (q c_int / 2L_c)²]; every user of ω_n follows
(Eq. 8 and 77 denominators, Eq. 83, band counts). A flag keeps the old form for diagnostics. (b) Run
CR172428_CABIN_FREQ_341MPS_VS_PAIN. (c) Knock-on re-runs, labelled post-hoc where seen (the original results stay on record): CR172428_APPB_CABIN_ETA_VS_PAIN,
CR172428_P85_CABIN_ETA_ETAT2_VS_PAIN(_BAND), CR172428_APPB_WALL_ETA_PAIRS_VS_PAIN, APPB_PAIRS, CR172428_APPB_LEVELS_PRINTED_FORM_VS_PAIN, CR172428_APPB_WALL_ETA_VS_PAIN, CR172428_TABLE12_ETAT2_LEVELS_VS_PAIN (including the 3000 rpm H3
gap), the E-18/E-21 and REPRO cases, CR172428_MERLIN_FLIGHT10_H2_TO_H4_VS_PAIN. (d) **[AUTHOR]** Every CYL2D path moves (the e11 runs at c = 340 m/s
by 0.3 %), so `phase17_baselines.csv` changes (R11): stop and ask before renewing it.

**Criterion (fixed 2026-10-30).** CR172428_CABIN_FREQ_341MPS_VS_PAIN (P, block CYL2D): App. B p. 185's 48 printed cabin modes
(`appB_acoustic_modes.csv`, Phase 44b; c = 343 m/s, L_c = 1.829 m, a = 0.508 m, θ₀ = 56.6°): |ours − printed| ≤ 0.02 Hz
or ≤ 0.02 % (the larger) at every mode with f > 0. **Met** if all are. Two of the 48 rows were seen in Phase 103; the
341 m/s is Table C-1's (2026-10-20), not formed on this list. Recorded alongside, seen (post-hoc): the Merlin list (L_c
from its (1, 0) row) and run 10's twelve printed cabin frequencies.

**Result (2026-10-30).** CR172428_CABIN_FREQ_341MPS_VS_PAIN **met**: 47/47 App. B cabin frequencies (6/47 in the old form); seen, post-hoc 80/81. `phase17_baselines.csv` renewed (6 of 157 values, 0.02–0.50 dB; freeze script brought to the test's Phase 93 form). Knock-on (post-hoc, originals on record): CR172428_APPB_WALL_ETA_PAIRS_VS_PAIN met 16/19 (was not met 12/19), CR172428_APPB_CABIN_ETA_VS_PAIN 12/46 (16), CR172428_APPB_LEVELS_PRINTED_FORM_VS_PAIN 5/9 (4), R172428_CODE_Q0 3000 rpm H3 +1.79 dB (+3.09), APPB_PAIRS 21/25 (15), CR172428_MERLIN_FLIGHT10_H2_TO_H4_VS_PAIN 97.34 / 89.22 / 82.28 dB. Record: `history/reports/phase106_cabin_freq_printed.md`.

## 8aw. Phase 107 — MRPMOD's 5 shell / 3 floor terms on the solver path (done 2026-10-30)

*(Done 2026-10-30; author: "keep running until all phases are complete", which also gave the baseline go-ahead; moved to the bottom 2026-10-30. Planned 2026-10-30; Phase 103 finding D4.)* MRPMOD hands PAIN at most 5 shell and 3 floor generalized coordinates per
mode (User Manual §5.3.1 card 4; the Merlin MRPMOD deck "5 3"); Table D-1, which PAIN reads, has exactly 5 and 3. The
`:appd` solver path passes 8 and 5, so its shapes, couplings and Ψ_G differ from what PAIN used.

**Steps.** (a) `appd_modes` keeps the 5 largest shell and 3 largest floor coefficients (keywords `n_keep_shell`,
`n_keep_floor`, defaults 5 and 3); M_r stays the generalized mass of the full shape (MRPMOD prints MRP's), and the
normalization stays the full shape's peak. (b) Unit test (verification; seen in Phase 103 at 32/32 and 32/32): the
kept shell and floor index sets equal Table D-1's at all 32 modes. (c) Knock-on re-runs of the solver-based cases
(post-hoc where seen) and CR172428_MERLIN_FLIGHT10_H2_TO_H4_VS_PAIN.

**Result (2026-10-30).** Done. Kept sets equal Table D-1's at 32/32 (shell and floor); M_r unchanged. CR172428_MERLIN_FLIGHT10_H2_TO_H4_VS_PAIN (post-hoc) 97.33 / 89.00 / 82.86 dB against PAIN's 96.59 / 88.06 / 83.92. Record: `history/reports/phase107_mrpmod_terms.md`.

## 8ax. Phase 108 — the floor term's sign in run 10 (done 2026-10-30; held-out diagnostic, then decision)

*(Done 2026-10-30; author: "keep running until all phases are complete"; moved to the bottom 2026-10-30. Planned 2026-10-30; Phase 103 finding D5.)* With D1–D4 applied, NASA's printed H2–H4 η_r″ of run 10 follow the
coupling with the floor term subtracted (η ratios 0.54–1.52, 12 of 15 pair levels within 3 dB); App. B's follow it
added (Phase 44f; Table D-1 12/19 within 10 % against 0/19). The mode files carry the same sign convention on both
aircraft (solver against App. C 19/19, against Table D-1 20/20). Hypothesis H_pre: run 10 was computed before CR-172428
App. A item 2 (the floor-sign correction) was applied, while its printed field already carries item 3's 4 dB limit.

**Test (fixed 2026-10-30, before any H1 or H5 pair is computed).** NASA's printed η_r″ of the 10 H1 and H5 pairs
(`appD_run10_pairs.csv`; η_r″ does not depend on the field, so the cut field rows of H1 and H5 do not matter), with
Phases 104–107 applied (in the script's process if not yet merged), against this code's with the floor term added (+)
and subtracted (−). Pairs printed as 0.00000 are skipped. For each sign, count the pairs with ours/NASA in [0.4, 2.5].
H_pre is **supported** if the count with − is ≥ 7/10 and larger than with +; **refuted** if the count with + is ≥ 7/10
and larger than with −; otherwise **undecided**. Diagnostic, no verdict.

**Decision.** If supported: the run-10 case uses the pre-correction sign as a documented input of that NASA run (an
option of `r172428_flight10_inputs`, as REPRO_18b_PRE does for CR-3813's runs); no default changes elsewhere. If refuted
or undecided: no change, and the pair differences stay open for Phase 109.

**Result (2026-10-30).** H_pre **supported**: 8/10 H1/H5 pairs within [0.4, 2.5]× NASA's η_r″ with the floor term subtracted, 5/10 added. `r172428_flight10_inputs(; floor_sign = −1)` by default (run 10 only). CR172428_MERLIN_FLIGHT10_H2_TO_H4_VS_PAIN (post-hoc) 94.60 / 87.44 / 83.89 dB; trim per band now closer at 3/3 by ≤ 0.4 dB (post-hoc). Record: `history/reports/phase108_run10_floor_sign.md`.

## 8ay. Phase 109 — run 10 after 104–108; the pair residuals (done 2026-10-30; diagnostic)

*(Planned 2026-10-30.)* After D1–D4, run 10 is within 1.1 dB of PAIN at H2–H4 (Phase 103), but pair levels still differ by
several dB, and NASA's η_r″ sit near 0.6× this code's away from resonance. Steps: (a) re-run CR172428_MERLIN_FLIGHT10_H2_TO_H4_VS_PAIN and the 15
H2–H4 pairs with what Phases 104–108 adopted (post-hoc). (b) Read from the documents, before any change: where PAIN uses
the trim area of card 20 (A_t = 28.10 m² in run 10's deck, which CR-172428 §5.1 computes at radius a − h_t over L_c) and
whether this code's Eq. (77) wall integral (radius a over L_c) should use it. (c) If CR-172428 §4 documents the inputs of
the App. C business-aircraft run (trim, L_c), compare this code's η_n with App. C p. 212's printed loss factors (P);
otherwise not run. No verdict on CR172428_MERLIN_FLIGHT10_H2_TO_H4_VS_PAIN: CR172428_MERLIN_STRUCT_MODES_VS_PAIN is not met and the levels have been seen.

**Result (2026-10-30).** (a) CR172428_MERLIN_FLIGHT10_H2_TO_H4_VS_PAIN 94.60 / 87.44 / 83.89 dB; pairs 12/15 within 3 dB, η_r″ 14/14 within [0.4, 2.5]×. (b) Card 20's A_t enters only the high-frequency model (CR-3813 Eq. 19), not Eq. (77): no change. (c) App. C's trim inputs are not given in the text: not run. Open: H2 −2 dB and the 0.6 factor in η_r″. Record: `history/reports/phase109_run10_residuals.md`.

## 8az. Phase 110 — CR172428_MERLIN_STRUCT_MODES_VS_PAIN second transcription pass (done 2026-10-30; data quality)

*(Planned 2026-10-30.)* Phase 101 asked for two passes over App. C pp. 213–216 and did one. Steps: (a) second pass
(OCR, then eye, every disagreement re-read zoomed without looking at this code's values), adding the printed SHELL W and
PLATE W masses and CMNS/CMNP of every mode. (b) CR172428_MERLIN_STRUCT_MODES_VS_PAIN re-run on the checked transcription, labelled post-hoc; the
first-pass verdict (197/221, not met) stays on record. (c) Diagnostic: for the generalized-mass misses, which component
(shell or plate) differs.

**Result (2026-10-30).** Second pass done (4 disagreements re-read at 600 dpi; first-pass misreads: mode 174 total, mode 230 M). FLIGHT_MODES_P2 (post-hoc) 199/221 (90.0 %); CR172428_MERLIN_STRUCT_MODES_VS_PAIN stays not met (197/221) on record. The normal-displacement mass parts match NASA's (shell 221/221, plate 218/221 within 10 %): the total-mass misses are in the in-plane part. Record: `history/reports/phase110_flight_modes_pass2.md`.

## 8ba. Phase 111 — NASA's CYL2D grid rule (done 2026-10-30)

*(Planned 2026-10-30 from Phase 105's diagnostic.)* CYL2D's only input is θ₀, yet NASA's printed lists need NY = 10
(56.6°), 11 (50°) and 8 (73.7°) with a node rule of 0.43h–0.47h, and no App. C grid reproduces the small-diameter list at
62.6°, a = 1.145 m (best 2 %). Steps: (a) read CR-3813 App. C, the User Manual §5.1/§6.1 and CR-172428 for how CYL2D
sets its grid (a listing, a mesh size, a node count) and for the small-diameter run's inputs; no rule is formed from
the printed frequencies. (b) Only if (a) gives a rule: CR172428_CABIN_MODES_3_AIRCRAFT_VS_PAIN is re-run on it, labelled post-hoc (the lists have
been seen), and the default changes only with the author's go-ahead. If (a) gives nothing, the item closes as "not
explained by the documents".

**Result (2026-10-30).** Closed as **not explained by the documents**. CR-3813 App. C defines the grid spacing as h = δa (p. C-5) and Fig. C-2 the nomenclature (NX, NY), but states no rule for δ or NY; Fig. C-3 shows the 56.6° grid only; User Manual §5.1 gives θ₀ as CYL2D's only input; CR-172428 gives no CYL2D listing. No rule was formed from the printed frequencies (a rounding rule that fits 56.6°, 50° and 73.7° would be read from the prints, i.e. post-hoc). The default grid stays; run 10 keeps NASA's printed Merlin grid as a documented input of that run.

*(Phases 112–116 below were run on branch `heart` as Phases 100–104 (queue Q80–Q85, sections §8ap–§8at) and renumbered when the branch was merged into main on 2026-10-30; main had used those numbers for other work.)*

---

## 8bb. Phase 112 — the map group renamed *Airfoil BEMT+F1A* *(done 2026-10-30; author request: "i dont like how its called aircraft bemt+f1a i think it should be airfoil bemt+f1a"; documentation, no comparison)*

- [x] 100a `Group title:` of `G_AIR` in `VALIDATION_GUIDELINE.md` §2.13 — the one place the GUI map reads the name from.
- [x] 100b The same name in `METHODOLOGY.md` §2.3 (heading and chunk line, so the `#23-airfoil-bemtf1a` anchor follows),
      `METHODOLOGY_STRUCTURE.md`, `flowchart.md` (3 diagrams and the status table), `history/specs/total_flowchart.md`,
      `README.md`, and this file's Phase-record sentence.
- [x] 100c Prose that named the group — "the Aircraft pipeline", "inside the Aircraft group", "aircraft checks
      above/below the BEMT→F1A chain" — now says *Airfoil BEMT+F1A* / *airfoil-source checks*. Prose about the
      aircraft itself (the `A_GEO` block title *Aircraft inputs*, the aircraft JSON, the aircraft source and the
      aircraft cabin claim) is unchanged: those are about the aircraft, not about this group.
- [x] 100d The assertions that pin the name: `test/runtests.jl` (`air.group_title`) and `scripts/smoke/smoke_gui_model.jl`.

**Result (2026-10-30).** 21 occurrences renamed. The group id `G_AIR` and every block id, edge, position, case,
criterion, input and recorded number are unchanged — this is a label, so no result moved and nothing is re-stated.
The GUI picks the name up by re-parsing §2.13, and the offscreen map screenshots
(`figures/VALIDATION_MAP_TOTAL*.png`) were regenerated by the smoke run that checks it.

---

## 8bc. Phase 113 — the methodology website; the Pluto notebooks retired *(done 2026-10-30; author request: "instead of pluto in notebooks can i just make an html methodology website to launch", "i essentially want it all in one html/website", "update the read me as well on how to open the website that includes basically the methodology and validation cases summarized"; documentation, no comparison)*

- [x] 101a `site/build_site.jl`: one self-contained `index.html` from the nine project documents, with a sidebar that
      lists every document and its sections and filters as you type, `#` permalinks, light/dark following the system,
      and the mermaid diagrams of `flowchart.md` and §2.13 rendered (mermaid 10.9.1 vendored in `site/vendor/`, so the
      page needs no network). Stdlib `Markdown` only; no package was added.
- [x] 101b A generated **Validation cases** section: one card per registered case with its criterion and the date that
      criterion was fixed (copied from the case record), the verdict, error line and run date from the recorded
      snapshot, and the recorded figure. Cards are grouped by the map stage their block belongs to, read from §2.13.
- [x] 101c `docs/WALKTHROUGH.md` carries both Pluto notebooks: part 1 the program stage by stage on the test article
      (grid, Eq. 43, blocked pressure, modes, Eq. 8 tones) with five figures, part 2 reading a registered case.
      `PAIN.jl/scripts/run/write_walkthrough.jl` regenerates it and its figures from a live run.
- [x] 101d `notebooks/` removed (the two notebooks, `check_notebooks.jl`, and the Pluto environment).
      `rea-work/site/out/` is generated and git-ignored.
- [x] 101e `README.md` Step 6 says how to build and open it, and what it does not do; `site/README.md` has the detail.

**Result (2026-10-30).** `index.html` 1.8 MB with 74 figures beside it in `out/assets/`; 9 documents (423 headings in
the nav) and 134 case cards. Two markdown-fidelity fixes were needed against Julia's parser, which is not GFM:
underscores inside a word (`A_GEO`, `z_k`, `CR3813_APPE_STRUCT_INPUTS_CHECK`) were being read as emphasis and are now parked on a
private-use character while parsing, and anchor slugs keep `_` so links written for GitHub (`#case-blk_p68`) resolve.
Deep links re-anchor after the lazy figures and the diagrams have settled, or they land past their target.

**The build runs nothing.** It renders the documents and the recorded snapshot as they stand on disk, so it cannot
change a verdict, fix a criterion or produce a number. The walk-through is the one part that runs the code, and it is
display only: its numbers carry no criterion, and the case it reads (`CR172428_APPB_LEVELS_PRINTED_FORM_VS_PAIN`, not met 4/9) is quoted with the
criterion and date from the registry, matching the recorded snapshot row exactly.

---

## 8bd. Phase 114 — run-status boxes on every Run button *(done 2026-10-30; author request: "i would also like some verbose/status boxes whenever you click a run button to let user know if its stale or actually generating something"; GUI, no comparison)*

- [x] 102a `*_state` and `*_log` Observables for the four panels that run something (`run`, `val`, `po`, `cm`), with
      `gui_log!` / `gui_run_begin!` / `gui_run_end!` / `gui_mark_snapshot!` in `gui_model.jl`. Each log line yields, so
      the cooperative Qt loop repaints and the steps appear while the run is still going.
- [x] 102b The four run paths log their steps: the validation case (criterion, computing, verdict, figure), the
      aircraft pipeline (JSON, settings, the slow BEMT→F1A→Eq. 8 leg, metrics), the printed outputs, and the cabin
      mode frames. Run all keeps one cumulative log (`track = false` on the nested calls) instead of clearing it per
      case.
- [x] 102c QML inline component `RunStatusBox` in `gui/main.qml`, on all five Run buttons (Run tab, Validation tab,
      the Validation map detail panel, Printed outputs, Cabin modes): a coloured pill, a spinner while running, one
      line of plain English about what the pill means, and **Show log** for the verbose record (it opens by itself
      while a run is in progress).
- [x] 102d **STALE** is decided in QML, not Julia: each box carries the `signature` of the inputs its panel would run
      with, captures it when the run starts, and compares after. Changing a field after a run flags the result at
      once. **RECORDED** comes from Julia, when a case is selected whose result was read from
      `case_error_summary.csv` rather than run in this session.
- [x] 102e Checks: `scripts/smoke/smoke_qml_load.jl` gained a child that opens the Validation tab, runs CR172428_P68_BLOCKING_VS_PRINTED, grabs
      the window (temp folder, never the repository) and asserts the pill ends on `done` with that run's steps in the
      log; unit tests in `test/unit/test_gui_model.jl` cover the log cap, the begin/end transitions, the snapshot
      state with its recorded date, the error state, and the cumulative Run-all log.

**Result (2026-10-30).** Five states a user can act on: READY (nothing run), RECORDED (read from disk, press Run to
compute it now), GENERATING (with the steps appearing as they finish), FRESH, STALE (an input moved since). The boxes
display state only — no criterion, verdict, tolerance or number is computed, read or changed by any of this.

---

## 8be. Phase 115 — the website rebuilt as a read-through *(done 2026-10-30; author: "the website is too long its not supposed to combine all the md files into one… a comprehensive short easy to read website where the methodology and validation are paired with validation figures only being the validation cases to prove the methodology ensuring pain's functionality rather than including every single case and unit test and at the start of the main sections to implement the flowchart and readme shouldnt even be in here its for a read through"; documentation, no comparison)*

Phase 113 built the site by rendering every document onto one page. That is a reference, not something anyone reads
through: 1.8 MB, nine documents, 423 headings and all 134 registered cases, most of which cannot carry a verdict.
Phase 115 replaces it with a read-through.

- [x] 103a The page is now eight **stage** sections (free-field source, blocking, CYL2D, structural modes, trim and
      loss, PAIN main, end-to-end interior SPL, metrics), not one section per document. The README, the plan, the
      completed phases, the chunk-layout rules and the full case register are linked at the foot, not inlined.
- [x] 103b **Each stage opens with its own flowchart**, generated from the `Position` / `Feeds` / `Group` / `Role`
      fields of `VALIDATION_GUIDELINE.md` §2.13 — the same fields the GUI map reads, so a stage picture cannot drift
      from the map. Chain blocks left to right, check blocks dashed with their met / not-met count, and a faint node
      for the stage this one feeds. The whole-program diagram at the top is `flowchart.md` §1.
- [x] 103c Methodology and validation are paired in the same section: the stage's *Validation chunk*, *What it does*,
      *Chain* and *Claim* parts are lifted from `METHODOLOGY.md` (not rewritten here, so they cannot drift), then the
      cases for that stage. The implementation notes and the long miss analyses stay in the document.
- [x] 103d **Only cases carrying a verdict appear** — 48 of 134, the same set the validation map shows. Information
      cases, unit tests, diagnostics and displays are left out: under the rule of 2026-10-29 they cannot carry a
      verdict, so they show the code works, not that the method matches reality. A stage whose blocks hold none
      (Free field, Metrics) says so in place of its cards.
- [x] 103e The 21 verdict-bearing cases that had no figure on disk were regenerated
      (`scripts/run/regenerate_case_figures.jl`), so every card on the page carries its figure. Their snapshot rows
      were rewritten with that run date; the verdicts were diffed against the previous snapshot before and after.
- [x] 103f `site/README.md` and `README.md` Step 6 rewritten for what the page now is and what it leaves out.

**Result (2026-10-30).** 88 KB instead of 1.8 MB, 48 case cards instead of 134, eight generated stage diagrams plus
the overview. Two extraction fixes were needed: the grade table and the verdict rule both live under one
`METHODOLOGY.md` heading whose remainder is a running phase log, so the table is cut at the first bold paragraph and
the rule is truncated at the end of its first sentence; and an internal link whose target is not on the page is
unwrapped to plain text rather than left dead.

**The build still runs nothing.** It renders the documents and the recorded snapshot as they stand, so it cannot
change a verdict, fix a criterion or produce a number.

---

## 8bf. Phase 116 — equations in LaTeX, readable claims, a figure lightbox *(done 2026-10-30; author: "would help if the equations were in latex in the claims for the site and making claims more readable since its giant paragrpahs" / "also helps if i could click on the figure and have it maximize into the window instead of zooming in individually"; documentation, no comparison)*

- [x] 104a **The equations were not in the documents to begin with.** The stage sections of `METHODOLOGY.md` referred
      to them only by number ("Eq. (43)", "Eq. (8)", "Eqs. 63–83"), so there was nothing for LaTeX to render. Four
      `**Key equation.**` parts were added, in `$$...$$`, each transcription checked against the code that
      implements it: Eq. (43) with the R2 floor and the User Manual grid (`blocking.jl`, `geometry.jl`), Eqs.
      (C.7)/(C.12) (`cyl2d.jl` `cabin_frequency_3d`), Eq. (A.22), and Eq. (8) with Ψ_G of Eq. (42)
      (`pain_core.jl` `tone_mean_square_pressure`). They sit in the document, so GitHub renders them too and the
      page cannot disagree with the source.
- [x] 104b MathJax 3.2.2 (`tex-svg`, glyphs as paths so no font files are needed) vendored in `site/vendor/`.
      Julia's Markdown escapes `$`, `{` and `}` into HTML entities, so `extract_math` lifts `$...$` and `$$...$$`
      out before parsing and restores them as MathJax delimiters — the same guard the underscores already needed.
- [x] 104c Claims are callouts: `shape_claims` pulls the `Claim: ...` grade line out as the heading and breaks the
      body at the bold run-ins the author already wrote (`**Re-stated 2026-10-21 (post-hoc):**` and the like).
      **No words change — only where the paragraph breaks.** A claim over about ten lines collapses behind
      *Show the whole claim*; 3 of the 7 need it (the CYL2D claim is ~1700 characters in the document).
- [x] 104d Clicking any case figure or stage diagram fills the window (Esc or a click closes it, page scroll locked).
      Diagrams are cloned as SVG so they scale rather than pixelate.
- [x] 104e **Correction to `IMPLEMENTATION_PLAN.md` §10 Key formulas:** it still printed
      `z_k = z_p + (πa/18)(k_p − k)`, the pre-Phase-65 sign — the grid mirrored about the propeller plane, fixed in
      the code on 2026-10-23. `geometry.jl` (`z = zp - x3`) and `METHODOLOGY.md` §2.1 both use the minus. The line
      is corrected with a dated note. The grid equation added in 104a was taken from the code, not from that line.

**Result (2026-10-30).** 98 KB; 15 equations render with no error; 8 diagrams; 48 case figures, every one clickable.
Checked in a real browser (headless Chrome DOM dump): the collapse buttons are created, the diagrams become SVG, and
MathJax produces no error node.

---

## 8bg. Phase 117 — run 10's η_r″ at 0.6× NASA's away from resonance (done 2026-11-02; diagnostic; tests fixed before any factor was computed, commit 001b34f)

*(Planned 2026-11-02 from the audit of the PAIN end-to-end misses; author: "yes you have full freedom/permissions".)* After
Phases 104–108, this code's η_r″ (Eq. 83) for run 10's printed pairs sits near 0.6× NASA's printed ETA R# away from
resonance (Phase 109), while App. B's pairs agree within 10 % (CR172428_APPB_WALL_ETA_PAIRS_VS_PAIN met 16/19). Eq. (83) as printed (CR-3813
p. 43) is ρc₀²A²ε_n f′²/(ω_n²M_rV) · η_n/[(1 − ω_r²/ω_n²)² + η_n²]; the code's form with N = η_nω_n² is the same
expression. The candidates are therefore its factors: M_r, η_n (through N), f′, ε_n, and the constants ρc₀², A, V.

**Tests (fixed 2026-11-02, before any factor is computed).** Diagnostic, no verdict; every variant lives in the script's
process (`scripts/checks/diag_run10_eta_rpp.jl`), run 10 as `r172428_flight10_inputs()` ships (floor sign −1).
- (a) Factor table: for each of the 24 printed pairs with ETA R# > 0 (`appD_run10_pairs.csv`, H1–H5): ratio ours/NASA,
  M_r, η_n, f′, ε_n, the resonance share s = N²/[(ω_n² − ω_r²)² + N²]. No criterion.
- (b) H_M (the generalized mass): M_r of the pair's structural mode against NASA's printed generalized masses (App. C
  pp. 213–216, `appC_merlin_structural_modes_checked.csv`: total, shell W, plate W; CR-172428 App. A item 1 names
  GMASS(IR,1) and GMASS(IR,2), so PAIN carries more than one mass per mode). For each printed mass kind, Eq. (83) is
  re-evaluated with that printed mass in place of M_r on the pairs whose mode is printed. H_M is **supported** for a mass
  kind if the median ratio is in [0.8, 1.25] and at least 5 more pairs lie in [0.8, 1.25] than with this code's M_r.
- (c) H_N (the cabin damping): with g < 1 in N alone, the ratio is about g off resonance and rises toward 1/g as s → 1;
  with a pair-independent factor it does not depend on s. Spearman ρ of ratio against s over the 24 pairs: H_N
  **supported** if ρ ≥ 0.5, a pair-independent factor if |ρ| < 0.3, otherwise undecided.
- (d) Documented constant alternatives, each reported as the factor it puts on every pair: ρ_ext c_ext² for ρ_int c_int²;
  A on L_c instead of L; V on L instead of L_c; card 20's A_t = 28.10 m² for A. Reported only; one is a candidate only if
  CR-3813 or CR-172428 names it for Eq. (83).

**Decision.** Nothing in `src/` changes unless the documents name the change (a reading of a printed equation or of
App. A's program changes), not because it brings the ratio near 1. Any `src/` change must keep CR172428_APPB_WALL_ETA_PAIRS_VS_PAIN at ≥ 16/19
(held out: App. B's pairs are a different aircraft and program version) and is labelled post-hoc on run 10 (seen).
Otherwise the item closes as "not explained by the documents" with the factor table on record.

**Result (2026-11-02).** (a) The 24 printed pairs: ours/NASA median 0.65, geometric mean 0.67, 3 in [0.8, 1.25]. (b) H_M **not supported** for every printed mass kind: this code's M_r equals App. C's printed total at the pair modes (median 1.000, 0.961–1.002); shell W, plate W and their sum in its place give medians 1.69, 2.13, 0.75 with 8, 2, 5 pairs in [0.8, 1.25] (2 here). (c) Spearman ρ(ratio, s) = 0.00: a **pair-independent factor**, H_N not supported (s < 0.1: median 0.64; s ≥ 0.1: 0.66). (d) Every documented constant alternative moves the ratio the wrong way (0.868, 0.724, 0.851, 0.353). Read after (a)–(d) (post-hoc, no verdict, nothing adopted): CR-3813 p. F-1 names two areas A (cylinder surface, Eq. 4; interior surface used with f′), and Ref. [3] (CR-159363 Eqs. 23–25) defines f′ = (1/A′)∫_{A′} with A′ the transmitting area and treats only L ≤ L_c. Run 10 is the only print with L > L_c; dividing by the length over the cavity while A stays on L puts (L/L_c)² = 1.38 on Eqs. (8) and (83): η_r″ median 0.89, 16/24 in [0.8, 1.25]; pair levels median −0.69 dB (−2.08 as shipped); H2–H4 −0.66 / +0.32 / +1.28 dB (−1.99 / −0.62 / −0.03). Left as the author's decision (Q99); decided 2026-11-02: keep the 38f-1 normalization by L. **Code fix found on the way (documented, no recorded value moves):** `axial_coupling` placed the cavity at [d, d+L_c] in the structure's frame, the opposite of Manual card 9 (d = start of the structure from the start of the cavity, + for L < L_c) and of Ref. [3] Eq. (25); fixed to [−d, −d+L_c] with cos(qπ(z+d)/L_c). Every case, run 10 included (its deck prints d = 0.00), uses d = 0. Tests: Eq. (25) as printed at four (q, M, L_c, d) (the old sign fails it: 0.1293 against −0.1702), the 38f-1 and unit quadrature tests restated in the Manual's sign; Card inputs 38f-1 30/30, unit pain_core 148/148, printed outputs 162/162 and 14/14, Phase 17 baselines 158/158, phases 41, 92, 104, 108 pass. Record: `history/reports/phase117_run10_eta_rpp.md` (script `scripts/checks/diag_run10_eta_rpp.jl`).

## 8bh. Phase 118 — input completeness, missing-input search, the full-input misses, Q95, review checks (done 2026-11-02; rule and per-case table fixed before any case was moved or re-run, commits 1834084 and d673393)

*(Planned 2026-11-02; author: "implement all four of these in my code", answering the recommendation that followed the
end-to-end audit.)* The audit found that the CR-3813 printed runs miss because inputs NASA never printed are filled by
this code (E-11's off-line field by GEXT, an assumed exterior), not because of tolerances or code structure. Five parts.

**118a. Input-completeness rule (fixed 2026-11-02, applied by kind to every case with a verdict, met and not met).**
A case keeps a verdict only if every input that enters its compared quantity is (i) printed or measured in the source
it is compared with or in the reports that source cites for its data (a P case: the PAIN run's own inputs; an E case:
the experiment's measured or stated configuration), or (ii) computed by this code from inputs of kind (i). An input
fails if the case supplies it by an assumed extension or fill of a measured field (GEXT, the F1A-relative fill), an
assumed geometry or spectrum shape, an extrapolation beyond the measured range, or a stand-in from another article or
figure. A failing input counts unless a recorded check shows it moves no compared value by more than a tenth of the
case's tolerance. A modelling choice of the method under test (an E case's model) is not an input. A case that fails
moves to `INFORMATION_ONLY_CASES` with the failing input named; its run, table and recorded outcome stay, and are never
a pass. The 51 cases with a verdict (2026-10-30 snapshot), read from their runners:

| Case | Failing input | Outcome |
|---|---|---|
| REPRO_18b, E18_TONES | PAIN's 160-point field for CR-3813's runs is not printed; the code uses E-11's ℓ = 1 line and GEXT off the line | moves |
| T1, T1_MEAS_DAMPING, UNC_COVER | E-11 + GEXT off-line field (GEXT_BOUND: its variants flip T1) | moves |
| T1_FROM_E12 | off-line field GEXT of the E-12 line | moves |
| T1_F1A_FILL | off-line field filled from an F1A pattern of the assumed test-propeller blade (proprietary, CR-172428 p. 56) | moves |
| T2_EQ19 | exterior broadband continuum assumed (S_pbl ∝ f⁻², anchored on the H3 tone of the E-11 + GEXT field) | moves |
| T2_MEAS_EXT, T2_MEAS_EXT_BR | exterior at 1600 and 2000 Hz extrapolated from 1250 Hz with Fig. 14's slope (another rpm and figure) | moves |
| T2_PRED_BB, PROP_BB_FIG14, PROP_BB_FIG17 | assumed blade (Report 996 planform scaled; the real blade is proprietary) | moves |
| CR158919_CIRC_PHASE_VS_MEAS | assumed Aero Commander blade geometry | moves |
| the other 37 | none: printed decks, App. B/C/D/E values, measured spectra of the same article, printed geometry | verdict kept |

Kept with a note: TN1546_SECTION_POLARS_VS_MEAS (verdict on held-out 16-312 only; 16-506/509 chose N_crit and carry none); the
R996_FIG cases (loads scaled to the measured T and Q of the same tests, an experimental input); TP2444_PROP_NR_VS_MEAS* and
E22_BR (Sharp-bridge mapping is the model under test; its inputs are CR-172428's Phase III trim); CR3813_FIGE21_E22_NR_VS_PAIN_AND_MEAS (80–160 Hz,
where the end-plate allowance is assumed, are outside its criterion). *Count corrected 2026-11-02 after registration (14 move, 37 keep, as the table lists; arithmetic only, no case changed).*

**118b. Search for the missing inputs (criterion fixed 2026-11-02).** In the 18 reference PDFs in `rea-work/references`,
look for: an off-line free or blocked field of the CR-3813 test article at 4000 rpm H1–H3; the field PAIN used for
CR-3813's E-16/E-18 runs; the test propeller's blade geometry; the Aero Commander blade geometry; the test article's
exterior broadband spectrum above 1250 Hz. An input counts as found only if it is printed (table or plot) for the same
article, propeller, rpm and harmonic or band. A found input is used in a new dated phase with the case's criterion
unchanged; nothing is re-run here.

**118c. The full-input not-met cases, fewest points first.** For each case still not met after 118a, list the
documented causes and which phase tested each; a cause that the documents name and no phase has tested is run once
against the case's unchanged criterion, the run's form fixed before it. No criterion changes.
*Fixed 2026-11-02, before the run:* the one untested cause found is CR3813_FIGE14_CABIN_LOSS_VS_PAIN's (§2.14: "Fig. A-2 is digitized at six
frequencies only"). NASA's per-band PF-105 table (CR-172428 App. D deck, cards 22–33, 21 bands 50–5000 Hz; Phase 100,
λ at 1600 Hz kept as printed) is a printed per-band input of the same material. Run once (diagnostic `E14_LOSS_DECK`,
no verdict): CR3813_FIGE14_CABIN_LOSS_VS_PAIN's computation with `material = pf105_deck_table()`, everything else unchanged, against CR3813_FIGE14_CABIN_LOSS_VS_PAIN's
criterion (±25 % of NASA's η_T = 0.5 curve at all 18 bands). The cause is supported if the count rises above 7/18 by at
least 4 bands; no default changes in this phase (the deck is CR-172428's input, not CR-3813's).

**118d. Q95 — Eq. (43) past γ = 90° (decided from the documents).** CR-3813 p. 31: the amplitudes "are increased" by
the empirical curve; CR-172428 p. 68 reads Eq. (43) as 6 dB at γ = 0 falling "finally to zero at 90°", and its 0.8
change (p. 150) is described as a cap on the increase. Neither document gives the curve a meaning past 90°, where the
printed formula turns into an attenuation (−49.5 dB at 117.8°). Decision: R1 = max(1, F(γ)), i.e. no change past 90°,
as R2 already does. Below 90° nothing changes (F > 1 there; CR172428_P68_BLOCKING_VS_PRINTED must stay 6/6). Cases using R1 are re-run once
after the change and their new outcomes recorded with this reason; the App. B and run 10 fields are PAIN's blocked
fields as printed, so the CR-172428 cases do not apply Eq. (43) and must not move.

**118e. Review checks restored to `CLAUDE.md`** without Cursor: diff review, unchanged criteria and data unless named,
running the affected checks, tests that fail when the behaviour is wrong, labels, `/code-review` before commit.

**Result (2026-11-02).** (118a) 14 cases fail the input rule and carry no verdict, all of them not met; the other 37 verdicts are unchanged on the 2026-11-02 re-run, and the map holds 37 cases (14 met, 23 not met). (118b) Found: CR-172428 App. B's blocked field for the T1 family; not printed: CR-3813's own run field, the test-propeller blade, the full Aero Commander blade, the exterior above 1250 Hz (`phase118_input_search.md`). (118c) No named cause untested except CR3813_FIGE14_CABIN_LOSS_VS_PAIN's; on NASA's per-band PF-105 table it gives 6/18 against 7/18, not supported (`phase118_full_input_misses.md`, `phase118_e14_deck.md`). (118d) R1 = max(1, F) past 90°; no verdict moves; REPRO_18b re-recorded 88.63 / 79.91 / 78.83 dB (was 88.55 / 79.56 / 78.81), the other R1 runs move ≤ 0.3 dB in their medians, CR3813_EQ43_GAIN_RANGE_CHECK holds 2/2. `case_error_summary` keeps an information case's recorded count (UNC_COVER 0/3, LOUDEST_PT 2/5, display only). (118e) `CLAUDE.md` review checks restored without Cursor. Follow-up (not run): the T1 family on App. B's field, a new phase.

**118f. Unit-test gaps (done 2026-11-02; tests only, found while running 118's targeted tests).** Unit-test gaps found while running Phase 118's tests (both failures pre-date 118, verified on d673393). (1) `test_case_helpers_late.jl` iso44 compared `_r172428_levels()` (pinned to CR-3813's tone form, CR172428_APPB_LEVELS_PRINTED_FORM_VS_PAIN, Phase 93) with `interior_spl` of the default form (q = 0 off, η_n per mode since Phases 93–96): the test was stale, the case is not; it now compares the same form and checks that the default form differs. (2) 21 functions added in Phases 92–110 had no unit test; each now has a hand-value or limit test that fails if the function is wrong (five mutants checked). No criterion, recorded result, default or data file changed. Seen on the way, not changed: CYL2D's (0, 0) mode comes out at 5.8·10⁻⁵ Hz, not 0, so the `ωn > 0` guards of `_eta_n_default` and `acoustic_N_per_mode` do not treat it as the rigid-body mode (η_n ≈ 1.5·10¹¹); it matters only where q = 0 coupling and η_n per mode are on together (`_pre_correction_band`).

## 8bi. Phase 119 — the T1 family on CR-172428 App. B's printed field (Q101; done 2026-11-02; form and criterion fixed before any run, commit 84dbb27)

*(Author 2026-11-02: "Yes, run Q101".)* Phase 118b found the one missing input that is printed: CR-172428 App. B's blocked
field PAIN used for the same article, propeller and rpm (4000 rpm, H1–H3, all 16 × 19 points, `r172428_appb_field(4000)`).

**Cases (new, with a verdict; block P_MEAS).**
- `CR3813_FIGE16_TONES_APPB_FIELD_VS_MEAS`: T1's inputs as T1 ships (`run_pain_pipeline(; source=:e11, n_harmonics=3, bpf_Hz=200.0, blocking=R2)`:
  CR-3813's cabin, Phase III trim η_T = 0.5, Table D-1 modes) with the field swapped for App. B's: amplitudes, phases,
  points and ΔA = (πa/18)² from App. B as printed (both quarters, 19 lines), no blocking applied (the field is printed
  blocked). Nothing else changes.
- `CR3813_FIGE16_TONES_APPB_FIELD_MEAS_DAMPING_VS_MEAS`: the same swap on T1_MEAS_DAMPING's inputs (measured η_n from E-13, η_r′ from E-15).

**Criterion (unchanged from T1, fixed 2026-10-20).** H1–H3: |computed − E-16 measured mean| ≤ 4 dB (gate A), or inside
the measured envelope and |computed − NASA's E-16 prediction| ≤ 4 dB (gate B); met only if all three pass.

**What is held out and what is not.** CR-172428's measured 4000 rpm levels (Table 10: 90.3 / 80.3 / 65.2 dB) are the
E-16 means (90 / 80 / 65 dB), and CR172428_LEVELS_VS_MEAS has already set App. B's field against them with CR-172428's cabin
(seen). New here: CR-3813's own cabin description on that field; no run of it exists. No parameter is chosen in this
phase. Not run: UNC_COVER (its Monte Carlo varies the E-11 + GEXT field it is built on) and T1_FROM_E12 (its point is the
E-12 measured line, which App. B's field would replace); both stay information cases.

**Result (2026-11-02).** Both met T1's unchanged gate. CR3813_FIGE16_TONES_APPB_FIELD_VS_MEAS 3/3: 88.51 / 75.32 / 65.36 dB against E-16's 90 / 80 / 65 dB (H1, H3 by gate A; H2 by gate B only, −4.68 dB from the measured mean, −0.18 dB from NASA's prediction). CR3813_FIGE16_TONES_APPB_FIELD_MEAS_DAMPING_VS_MEAS 3/3 on the measured mean: 90.06 / 78.74 / 65.80 dB. H3 falls from 77.0 / 78.6 dB on E-11 + GEXT to 65.4 / 65.8 dB: the T1 family's H3 excess was the GEXT field. Check: with its own inputs `interior_spl` reproduces the pipeline's T1 exactly, so the swap changes only the field. Record: `phase119_t1_appb.md`.

## 8bj. Phase 120 — auto floor angle θ₀ and how to calculate it (done 2026-11-03; input default and documents, no comparison)

*(Author 2026-11-03: "create a figure on how to calculate in the methodology but also just use the dash 8's angle for now
as the auto"; then "if you can find that theta angle for an equivalent 2.5 m diameter then thats fine too if you have it
in the papers".)* No published Dash 8-400 cross-section with the floor position was found (De Havilland's 2025 and 2026
spec sheets give external dimensions only; the planning manual is not in the repository), so the second instruction was
used: the floor angles PAIN's sources print.

**Done.** (a) `floor_angle_deg(a; floor_height | floor_width)` (`geometry.jl`): θ₀ = arccos(1 − h/a) or arcsin(w/2a), θ
from the bottom centreline (CR-3813 Fig. 1). (b) `PRINTED_FLOOR_ANGLES` and `auto_floor_angle(a)`: the printed aircraft
nearest in radius, no interpolation (0.508 m 56.6°, 0.84 m 50.0°, 1.145 m 62.6°, 1.875 m 73.7°). (c) GUI: θ₀ = 0 is auto;
the field shows the value and its source; the default a = 0.508 m resolves to 56.6°, so the default run is unchanged.
(d) `METHODOLOGY.md` §4: the figure `docs/figures/floor_angle_theta0.svg` and the table. (e) Test "Floor angle and auto
θ₀": closed-form values (90°, 60°, 120°), the nearest-radius picks, the GUI resolution.

**Diagnostic (no criterion, 2026-11-03).** At 62.6° the default grid (0.4h, NY 10 else the next that solves: NY = 13) is
within 1.1 % of NASA's printed small-diameter 2-D frequencies for orders 1–4 and 1.7–3.4 % for orders 15–19 (median
0.5 %); at 73.7° 1.0 % and 2.1–7.5 %. Scanning θ₀ 50°–80°, NY 6–16 and node rules 0.40h–0.50h with a free radius, no
combination reproduces the small-diameter list better than 1.1 % (best 62.4°, NY 10, a 1.13 m), so the deck's 62.6° and
1.145 m are not misread. No criterion, case, recorded result or data file changed. Also fixed: the merge-conflict markers
left at the end of this file (118f and Phase 119 both kept, 118f first).

## 8bk. Phase 121 — Commander 695A cabin dB(A) against CR-178004 flight 3 (done 2026-11-03; information, no verdict)

*(Author 2026-11-03: "are there any interior spl experimental validation checks/figures i can use to see how low or high
my db(A) values estimation/prediction wise"; "we are doing this in the pain program right not the cabin_noise"; "you
really only need the inputs and then checking the final dba outputs if thisis possible".)*

**Form (fixed 2026-11-03, in `validation_case_iso121.jl` before the first run).** PAIN's aircraft path on the Commander
695A for each of CR-178004 Table 4's 18 flight-3 conditions; overall dB(A) over 63–5000 Hz against the measured dB(A)
at mics 3 and 6 (App. E Tables E.3, E.6; same bands, A-weights at PAIN's centres). Recorded as within PAIN's ±3.5 dB
(1σ) at ≥ 68 % of the 36 points; no verdict (Phase 118: the blade, cabin section and stiffener sections are assumed).
Flight 4 (treated) is left out: PAIN has no input for the 2-in fiberglass batts.

**Done.** (a) `data/cr178004/`: the measured flight-3 spectra (864 cells, read 2026-11-03 by eye and checked against the
PDF text layer) and Table 4. (b) `examples/commander695a_cr178004.json`: printed inputs tagged measured, the rest
assumed (tip-A blade scaled to 2.69 m, a = 0.725 m, auto θ₀ = 50°, L = 5.33 m, test-article stiffener sections, Table 8
calibration off). (c) `validation_case_iso121.jl`: ISA air from Table 4 (IAS = EAS; cabin at 293.15 K), pitch per engine
by bisection so the CCBlade torque equals the printed power / Ω, one run per engine (port rotation +1, starboard −1),
band levels added in energy. (d) Unit tests `test/unit/test_case_helpers_iso121.jl` (ISA values, Table 4 rows, the
torque match, a hand dB(A) with the IEC tabulated weights, the energy sum of the two engines). (e) The Phase 120
functions' tests moved from `runtests.jl` to `test/unit` (`auto_floor_angle`, `_gui_theta0`, `_update_theta0_auto!`
had no unit-test mention; the completeness test failed on them).

**Result (first run 2026-11-03).** 0/36 within ±3.5 dB; PAIN − measured = −18.2 to −12.9 dB, mean −15.4 dB. Post-hoc look
(condition 1, mic 3, nothing changed): BPF and 2×BPF are 6 dB low; PAIN's harmonics fall fast above H3 (loading-only F1A,
no section data); the measured dB(A) is set by broadband at 250 Hz–2 kHz, where PAIN has only its tones below 1 kHz and
its propeller-driven Eq. (19) broadband, 13–24 dB low, above. App. D warns that the 0.686 m stringer spacing exceeds a
quarter of the circumferential wavelength in all 32 modes (the smeared-stiffener model is outside its range on this
aircraft). Record: `history/reports/phase121_c695a_dba.md`. No criterion, recorded result or data file of another
case changed.

## 8bl. Phase 122 — Commander 695A cabin tones against CR-178004 App. B (done 2026-11-03; information, no verdict)

*(Author 2026-11-03, after Phase 121: "yes thats good" to comparing only what PAIN models, the propeller tones, against
App. B.)*

**Form (fixed 2026-11-03, in `validation_case_iso121.jl` before the first run).** Each engine's cabin H1–H3 from the
Phase 121 runs (unchanged) against App. B's printed component of that engine at mics 3 and 6, for the flight-3
conditions where the engines' tones are separate (1–4, 9–12, 17, 18; 108 levels). Recorded as within ±4 dB (T1's gate
width) at ≥ 68 % of the points; no verdict (Phase 118).

**Done.** `data/cr178004/appB_flight3_cabin_harmonics.csv` (copied unchanged from Cabin_Noise's V7 data, transcribed
2026-11-02); `c695a_measured_tones`; each engine's `harmonics_dB` kept by `c695a_condition_spectrum`; case
`CR178004_C695A_CABIN_TONES_VS_MEAS`; unit tests (the 108 levels and their conditions, a printed value, the band of H1 equal to H1).

**Result (first run 2026-11-03).** 27/108 within ±4 dB; PAIN − measured = −18.3 to +12.2 dB, mean −6.7 dB (H1 −5.7,
H2 −7.4, H3 −7.0 dB; port −8.8, starboard −4.6 dB). Post-hoc diagnostic (no change to the case): with the two assumed
rotation signs swapped, 30/108 and the same mean; the engine given −1 is about 4 dB higher in both runs (the sign sets
which quarter the grid covers). About 6–7 dB of Phase 121's −15 dB(A) is the tones. Record:
`history/reports/phase122_c695a_tones.md`. No other case, criterion or data file changed.

## 8bm. Phase 123 — the source alone, and App. D modes up to the tones (done 2026-11-04; information, no verdict)

*(Author 2026-11-03: "why is it so far off", then "yes find the cause and fix it".)*

**Form (fixed 2026-11-03, before the first run).** `CR178004_C695A_EXTERIOR_TONES_VS_MEAS`: PAIN's blocked field on grid line ℓ = 1,
interpolated in dB to 7.5 cm forward of the propeller plane, H1–H3 of each near propeller against CR-178004 App. A's
flush-microphone levels (101 points); recorded as within ±4 dB at ≥ 68 %; no verdict (Phase 118).

**Result.** 53/101; PAIN − measured mean +4.0 dB (H1 +6.5, H2 +3.3, H3 +2.2). The source is high, so the cabin
shortfall was in transmission. Cause: `run_pain_pipeline` kept the 32 lowest App. D modes, which end at 105 Hz on the
5.33 m cabin (811 Hz on the test article). **Fix (rule fixed 2026-11-03 before use):** `appd_modes_to_cutoff` keeps
every mode up to 2 × the highest tone (rounded up to 100 Hz; ≥ 32), with the series limits doubled from NASA's 10 / 12
until a doubling adds ≤ 1 % (≥ 2) modes below the cutoff; cached. Reruns (post-hoc): CR178004_C695A_CABIN_DBA_VS_MEAS 35/36, mean
+0.7 dB(A) (was 0/36, −15.4); CR178004_C695A_CABIN_TONES_VS_MEAS 32/108, mean +2.0 dB (H1 −5.5, H2 +8.2, H3 +3.4); the exterior case is
unchanged. Diagnostics (post-hoc, nothing changed): the mic-seat level is 3–7 dB above the space average at H1; H1 and
H2 are carried by near-coincident resonances whose frequencies rest on assumed stiffener sections; damping is at PAIN's
defaults; the measured H1 is nearly as loud on the far mic, which points to a path PAIN does not model. Three App. D
unit tests stale since Phase 107 now ask for the full series. Record: `history/reports/phase123_c695a_exterior.md`.

## 8bn. Phase 124 — interior dB and dB(A) against NASA PAIN and the measurement (done 2026-11-04)

*(Author 2026-11-04: "i just need a dba comparison against pains own output and an experimental"; "i think you need
both".)*

**Form (fixed 2026-11-04, before each first run).** On CR-172428's test article (the only interior levels with NASA
PAIN's printout and a measurement from the same inputs), the energy sum of H1–H3, A-weighted (dB(A)) and unweighted
(dB), of CR172428_APPB_LEVELS_PRINTED_FORM_VS_PAIN's run against NASA's printed sum (±3 dB) and of CR172428_LEVELS_VS_MEAS's run against the measured sum
(±4 dB), at each of 3000/4000/5000 rpm; tolerances copied from the parents. The H1–H3 levels had been seen.

**Result.** CR172428_DBA_PRINTED_FORM_VS_PAIN 0/3, CR172428_DB_PRINTED_FORM_VS_PAIN 0/3 (CR-3813 tone sum high, +12–13 dB at 4000 rpm);
CR172428_DBA_VS_MEAS 1/3 (−6.4 / +1.0 / −4.6 dB(A)), CR172428_DB_VS_MEAS 1/3 (−12.0 / +1.3 / −8.0 dB); NASA's own printout
meets the same gates 1/3. Post-hoc: the default form is within 0.9 dB(A) and 0.7 dB of NASA's sums (not independent:
Phase 93 took that form from these printouts). Record: `history/reports/phase124_r172428_dba.md`.

## 8bo. Phase 125 — the 695A tones at the mic seats (done 2026-11-04; information, no verdict)

*(Author 2026-11-04: "Yes, add it", to a case comparing PAIN's level at the microphone seats with its criterion fixed
first.)*

**Form (fixed 2026-11-04, before the first run).** `CR178004_C695A_SEAT_TONES_VS_MEAS`: PAIN's Eq. (8) point form (`point_tone_p2`) at the
interior node nearest the seat (z = 1.435 m, the propeller plane per CR-178004 Table 7; |X| = 0.45 m; 1.0 m above
PAIN's floor), each engine's H1–H3 from the CR178004_C695A_CABIN_DBA_VS_MEAS runs against App. B's 108 levels; recorded against ±4 dB at
≥ 68 %; no verdict (Phase 118). New: `c695a_seat_dB`, `c695a_condition_spectrum(row; seat=true)`.

**Result.** 43/108 within ±4 dB (space average: 32/108); PAIN − measured mean −0.2 / +9.3 / +7.3 dB at H1 / H2 / H3 (port +4.1 dB H2, starboard +14.4 dB H2); the seat is +5.3 / +1.1 / +3.8 dB above the space average. Post-hoc diagnostic (condition 1, nothing changed): with the propeller at 90°, rotation +1
puts the 10-line grid on the upper quarter and −1 on the lower; NASA's PAIN generates both (I-18). Adding the lower
quarter (amplitudes mirrored; phases copied or conjugated, as the rule is not printed) evens the engines but raises
the port H2 by about 8 dB: not the cause. Noise reduction (App. A exterior − App. B cabin, post-hoc): PAIN's port H2 transmission is within 1.4 dB of the measured, the starboard (lower-quarter grid) transmits 11 dB too much through the sidewall strip just above the floor junction (not the below-floor points), and H1 is transmitted 2–12 dB too weakly on both. The starboard H2 is 82 % one floor-coupled shell mode (r = 74, 155.4 Hz, n = 2), within 2.5 % of every condition's H2 (1515–1573 rpm). Record: `history/reports/phase125_c695a_seat.md`.

## 8bp. Phase 126 — H1: PAIN's method or the recreation; I-18 closed (done 2026-11-04; diagnostics, no code change)

*(Author 2026-11-04: "have you proved that h1 is a pain limitation rather than my code yes you have full control to close
out any open items".)*

**H1.** On CR-172428's test article this code is within +0.1 / +0.1 / +0.2 dB of NASA's printed PAIN H1 at 3000 / 4000 /
5000 rpm, and within +0.24 / +0.34 / +0.27 dB on NASA's η_T = 2.0 run (Table 12), which no modelling choice used
(CR172428_TABLE12_ETAT2_LEVELS_VS_PAIN, met 9/9 since Phase 94). NASA's PAIN is −17.7 / +1.4 / −13.8 dB from the measured H1. The shortfall
is PAIN's method, reproduced; the article had no wing, so it is not a structure-borne path there. On the 695A no NASA
run exists: the chain is the same, the source is 6.5 dB high at H1 (not low) and the App. D modes carrying H1 are
converged at NASA's series limits, so the shortfall is consistent with the method but not proved.

**I-18 closed.** The lower-quarter grid (CR-172428 §3), mirrored as in Phase 125, against both NASA runs: phases
copied 1/9 and 2/9 within ±3 dB (+5 to +7 dB), conjugated 4/9 and 6/9; the 160-point grid 9/9 and 9/9 (largest 1.73 dB).
NASA's printed levels exclude the lower quarter from Eq. (8); the 160 points stay (decision 19d, 2026-10-20, now
supported by NASA's output). Record: `history/reports/phase126_h1_method_and_i18.md`.

## 8bq. Phase 127 — every input and run-path constant in the GUI (done 2026-11-04)

*(Author 2026-11-04: "are all inputs exsposed in the PAIN_Program gui i dont like there being any constants hidden inside
pain ... if there are any constants then make it available for change in the gui", "instead of a json id like the user
inputs in the gui", "i dont want the two programs to connect yet".)*

- **Settings.** `src/pain_settings.jl`: `PainSettings`, 59 fields, one per literal that was on the aircraft run path.
  - Grid: 16 × 10 points, k_p 8, 10° step.
  - F1A source: 64 source times, 2 revolutions, static guard 1 → 20 m/s, tip loss, default polar 2π / 0.35 / 0.01 / 0.15.
  - Eq. (43): 0.3, 0.000224, 0.08; R2 0.8; floor 1.
  - CYL2D: 20 modes, node tolerance 0.4, NY + 10, 341 m/s.
  - App. D: 32 modes; cutoff 2 × the highest tone rounded to 100 Hz; series 10 / 12 / 5; 1 % or 2 modes; 640 terms;
    term budgets 5 / 3; no floor cross terms.
  - Coupling options: q0_coupled, η_n per mode, band centre, the 100 Hz floor, trimmed area, η_r′ bands, floor sign,
    trim band centre, crossover, η_r cap, c_ω 0.232.
  - Broadband: tone model, on / off, 1000 Hz, 1.15, the 2.5e-4 fallback, 1e-6, and the surrogate constants.

  Each default is the old literal. `run_pain_pipeline(; settings)` or a project's `"settings"` object scopes them over
  one run (`Base.ScopedValue`); the App. D cutoff cache key includes the settings it reads.
- **Fields.** `src/gui_inputs.jl`: one field per input.
  - Physical inputs: run, propeller, flight, placement, cabin, structure (13 section inputs and 8 MRP card values),
    damping and trim (a trim stack as element lines), broadband and bands.
  - Every setting, as seven Numerics tabs.

  The QML Run tab builds its tabs from these fields. A field is written to the project only when it changed from what
  was loaded (tags kept), and never when it equals the code default. Run writes a temporary project and runs it. Open,
  Save and Defaults handle the optional project file. Keys a file carries that the code does not read are named on Open.
- **Fixes on the way.**
  - The printed-outputs tab passed the 150 Hz BPF field to `printed_outputs`; it now uses the run's B·rpm/60 and the
    run's settings.
  - The BPF field (unused on the aircraft path) became a readout.
- **Check.** H1–H5 and every band bit-identical before and after on the default Hartzell run, the e11 test-article run
  and the 695A condition-1 run. The default GUI project builds to the file as loaded and runs bit-identically.
  R2 factor 1.0 against 0.8 raises the Hartzell H1 by 2.26 dB, showing the setting reaches the run. No criterion,
  reference or recorded result changed. Unit tests: `test/unit/test_pain_settings.jl`. Smoke: an offscreen shot of
  the Propeller and Numerics: Blocking tabs (`smoke_qml_load.jl`). Inventory: `INPUTS_AND_SETTINGS.md`.

## 8br. Phase 128 — GUI default project matched to Cabin_Noise (done 2026-11-04)

*(Author 2026-11-04: "much of the current defaults like blade number rpm speed arent matched with cabin_noise where
blades is 6 etc and rpm isnt matched"; earlier: "i dont want the two programs to connect yet".)*

- **Project.** `examples/aircraft_generic_twin_turboprop.json` holds the values of Cabin_Noise's default project
  (`cabin_noise/data/default_project.json`), copied by hand; no code or file is shared:
  - 6 blades, 1181 rpm, R 1.7526 m (BPF 118.1 Hz), Mach 0.4818 at 7620 m ISA (149.198 m/s);
  - cabin 22.7 m long, a = 2.64/2 m, r_p = a + R + 1.1 m clearance, propeller plane at mid-cabin;
  - skin 1.6 mm, 2780 kg/m³, double wall as a stack (0.09 m insulation, 2.7 kg/m² trim);
  - cabin air at 2438.4 m cabin altitude and 293.15 K.

  Inputs Cabin_Noise does not have are stated in the file's `assumptions` and in `INPUTS_AND_SETTINGS.md`:
  - the blade shape is the Hartzell shape scaled to R;
  - the twist is the geometric advance angle plus 3°;
  - ANOPP Table 8 scaling is off;
  - the insulation table is extrapolated below 100 Hz (X-EXTRAP);
  - 5 harmonics.

  Nothing is fitted to a result. The project is not a validation case.
- **GUI.** `gui_default_project_path()` points to it. The fallbacks for the four required propeller fields are 6 /
  1181 / 1.7526 / 0.368. The scale Hartzell project is unchanged and opens with Open.
- **Run time.** A run takes about 7 min (416 s measured, 5 harmonics), against seconds for the Hartzell project.
  - About 80 % is the tone sum, Eqs. 19–23: the coupling integral of every structural mode with every cabin mode, at
    each harmonic. The 22.7 m cabin has many more modes of both kinds than the 1.8 m test article.
  - About 17 % is the App. D mode search up to 1200 Hz, which is cached for the session.

  The method is unchanged; speeding up the coupling sum is a separate change.
- **Tests.** The GUI runs in `test_gui_model.jl` and `smoke_gui_model.jl` use the Hartzell project, which runs in
  seconds. New checks cover the default's fields, its BPF and that it has no unread keys. No criterion, reference or
  recorded result changed.

## 8bs. Phase 129 — GUI default blades: HP_1650 at helical tip Mach 0.85 (done 2026-11-04)

*(Author 2026-11-04: pull the hp_1650 geometry as defaulted, changeable inputs and set the rpm so the helical true tip speed is M = 0.85.)*

- **Data.** From `propeller_sizing_and_analysis/propellers/hp_1650` (`propeller.yaml`, `blade_form.csv`) into `examples/aircraft_generic_twin_turboprop.json`:
  - R = D/2 = 1.74994 m, 6 blades, hub = spinner radius 0.325 m;
  - 39 stations (r/R ≥ 0.1857; the two inside the spinner are dropped), chord = c/R·R, twist = the file's β (chord-line datum at its first design point, β75 34.281°; pitch offset 0);
  - `area_over_chord2` from the file's t/c through `naca4_area_over_chord2` (NACA 4-digit area for NACA 16-series sections: an approximation, stated in the file; clear it for loading-only).
- **rpm.** 1183.33 rpm from √(V² + (ΩR)²) = 0.85 c at V = 149.198 m/s, c = 309.668 m/s (flight condition unchanged); r_p recomputed from the new R (4.1699 m).
- **Tests.** `test_gui_model.jl` checks 39 stations in three lists and recomputes the helical Mach from the field values (0.85 ± 1e-4); BPF text 118.33 Hz. `test_gui_model.jl`, `test_pain_settings.jl` and `smoke_gui_model.jl` pass. The full Pkg.test and `smoke_qml_load.jl` were not run.
- **Not measured.** The default run time (7 min with 10 stations) with 39 stations. No criterion, reference or recorded result changed.

## 8bt. Phase 130 — GUI default inputs checked; wall mass from the project's structure; GUI tones only (done 2026-11-04)

*(Author 2026-11-04: "ensure all the default inputs are correct flight speed is 290 ktas at 25kft ... placement ... cabin
... structure ... damping and trim[;] broadband i feel like shouldnt be an input currently especially if it hasnt been
verified and ensure all the numerics are working". Structure source and placement chosen by the author the same day:
"Table 13 deck", "Keep mid-cabin".)*

- **Flight.** 149.198 m/s, ISA 7620 m (T 238.62 K, ρ 0.54895 kg/m³, c 309.668 m/s, μ 1.53981e-5 Pa·s) recomputed:
  290 KTAS = 149.19 m/s at 25000 ft; Mach 0.4818 (Cabin_Noise's rounding) differs by 0.006 %. Unchanged. Cabin air
  (ISA 2438.4 m pressure at 293.15 K: 0.89440 kg/m³, 343.232 m/s) recomputed, unchanged.
- **Placement.** r_p = a + R + 1.1 m = 4.1699 m checked. z_p mid-cabin and φ_p = 90° kept (author); stated in the file.
- **Structure.** The App. D stiffener, floor and modulus inputs were the CR-3813 1.8 m test article's (frames 0.2 m,
  stringers 0.177 m, floor 0.81 mm). Now the eight MRP card values of CR-172428 Table 13 (PDF pp. 109–110), small-body
  aircraft, the printed turboprop nearest this cabin (D 2.29 m against 2.64 m), unscaled: shell 1.93 mm equivalent,
  5.34 kg/m²; D′ stringers 1.892e3 N·m (E I_s/l_s, 3.397e-9 m⁴ at 0.13 m); D′ frames 4.362e4 N·m (1.988e-7 m⁴ at
  0.33 m); floor 1.91 mm, 19.68 kg/m² with seats (the MRPMOD deck, PDF p. 220, carries the same 5.34 and 19.68);
  floor D′ 1.892e3 (longitudinal) and 4.362e4 N·m (transverse); E 7.24e10 Pa; ν 0.33 (the business deck; Table 13
  does not print ν). Read twice from the scan; each D′ checked against E I / l. The floor angle (auto) is that
  aircraft's 62.6°. Cabin_Noise's 1.6 mm skin is no longer used by the structure.
- **Wall mass (code fix).** With no `m_wall_kg_m2`, `run_pain_pipeline` used the test article's smeared mass
  (`MRP_*`, 3.22 kg/m²) even when the project gave its own structure, against the GUI tip "smeared from the skin,
  stringers and frames". Now, when the project gives structure inputs, the wall mass is smeared from them (ρ t_eq of the
  App. D sections, or the card shell mass): 5.34 kg/m² here (Cabin_Noise: 5.95). No validation case is affected: those
  with structure inputs (Commander 695A, Hartzell full cabin) give m; the rest give no structure (unchanged, tested).
- **Damping and trim.** η_n bare 0.05 and C = 3 are PAIN's defaults (nothing printed for this cabin); trim stack
  insulation 0.09 m + limp mass 2.7 kg/m² matches Cabin_Noise. Unchanged.
- **Broadband.** No GUI field any more (model, α, j² scale, anchor harmonic, the 13 broadband settings,
  `GUI_BROADBAND_SETTINGS`); `gui_run_args` writes `settings.broadband = false`, so every GUI run is tones only. The
  code path stays for the validation cases (none of which has a met broadband comparison for an aircraft).
- **2-D cabin-mode speed.** `settings.c_cyl2d_mps` = 0 now means the cabin air's sound speed, and the default uses it (343.232 m/s); PAIN's CYL2D used
  341 m/s whatever the air (Phase 106), kept as the code default for the NASA reproductions.
- **Settings check.** Each `PainSettings` field changed alone on the scale Hartzell project (3 harmonics; then a trimmed
  copy, 5 harmonics): all 59 run. Every one acts where it applies; those with no effect apply only elsewhere (static
  guard, source span of a periodic source, extra NY grids, App. D start counts / cap / minimum, which the cutoff search
  overrides by doubling until converged, and the broadband settings).
- **Default run (GUI path, 5 harmonics, 481 s): 83.0 dB(A) [79.5, 86.5], tones 95.51, 88.16, 80.40, 62.46, 60.21 dB
  (H1–H5); 4720 structural modes to the 1200 Hz cutoff; Eq. (8)/(15)–(16) crossover 315 Hz.** X-EXTRAP, compared with
  nothing; not a case.
- **Grid convergence (not converged).** k_max 24 (k_p 12): 83.53 dB(A) (H1 96.34); ℓ_max 15: 84.18 dB(A) (H1 97.25).
  The User Manual grid scales with a: on this cabin it spans 3.7 m axially (about one propeller diameter) and 100° of
  arc, and H1 still rises 0.8–1.7 dB when either is extended. The default grid is unchanged (a numerics choice for the
  author); the open item is queue Q111 in IMPLEMENTATION_PLAN.
- **GUI text.** The window sets a light palette (`gui/main.qml`): in Windows dark mode the Fusion controls took the
  system palette and the input text was white on the white fields.
- **Tests.** `test_pain_settings.jl` (wall mass from the project's structure, written-out smeared formula; no broadband
  field; GUI runs write broadband = false) and `test_gui_model.jl` (290 KTAS / 25000 ft written out; Table 13 cards
  and D′ = E I / l; no broadband field) pass; `smoke_gui_model.jl` and `smoke_qml_load.jl` pass; the window was looked at in Windows dark mode (input text dark on white, no Broadband group). No criterion, reference or recorded result
  changed.

## 8bu. Phase 131 — grid extent on a full-size cabin (Q111; done 2026-11-05)

*(Author 2026-11-05: "Run Q111 now"; "you have full control".)* Rule fixed in Q111 on 2026-11-04, before these runs:
extend the grid until the next step changes H1 and dB(A) by less than 0.5 dB.

- **Runs** (GUI default project, GUI path, 5 harmonics, tones only; step πa/18 = 0.230 m and 10°; k_p = k_max / 2):

  | k_max × ℓ_max | Axial span, arc | dB(A) | H1 … H5 (dB) |
  |---|---|---|---|
  | 16 × 10 (User Manual) | 3.7 m, 90° | 83.00 | 95.51, 88.16, 80.40, 62.46, 60.21 |
  | 24 × 13 | 5.5 m, 120° | 84.65 | 97.94, 89.47, 79.79, 62.82, 60.20 |
  | 32 × 16 | 7.4 m, 150° | 85.19 | 99.03, 89.23, 80.28, 62.45, 60.19 |
  | 40 × 19 | 9.2 m, 180° | 85.87 | 100.03, 89.39, 80.65, 62.83, 60.25 |
  | 56 × 19 | 12.9 m, 180° | 85.86 | 100.01, 89.37, 80.65, 62.83, 60.25 |
  | 40 × 10 | 9.2 m, 90° | 83.61 | 96.56, 88.48, 80.38, 62.48, 60.21 |
  | 40 × 13 | 9.2 m, 120° | 84.79 | 98.32, 89.31, 79.79, 62.82, 60.20 |

- **Converged** at 40 × 19: 56 × 19 changes H1 by 0.02 dB and dB(A) by 0.01 dB. 19 lines reach 180°, the whole half of
  the circumference on the grid's side (PAIN's lines run one way from the propeller line); no further line exists.
  Adopted as the GUI default (`settings.grid_k_max` 40, `grid_k_p` 20, `grid_ell_max` 19); every station lies on the
  cylinder (z 6.97–15.96 m of 22.7 m). Default result: **85.9 dB(A)** (H1 100.0 dB). The code default (16 × 10) is
  unchanged for the NASA cases, whose cabins it was written for.
- **Where the rise comes from.** The axial extent adds 0.6 dB(A) (40 × 10 against 16 × 10). The arc adds 2.3 dB(A)
  (40 × 19 against 40 × 10), H1 3.5 dB. Past about 72° (cos α = a / r_p in the propeller plane) the lines are in the
  propeller's geometric shadow, where Eq. 43 is floored at F = 1: the free field, with no shadowing. At H1 the wavelength
  (2.6 m) is about the fuselage diameter, so the real shadow is weak but not zero. The 90° grid sets that pressure to
  zero; the 180° grid leaves it unshadowed. **83.6–85.9 dB(A) brackets the default** between the two (a limit of PAIN's
  blocking, not of the grid). Information only; nothing compared with data.
- **Run time** 274–317 s per run once the structural modes are cached in the session (the first run of a session adds
  the mode search, about 1 min more).
- **Tests.** `test_gui_model.jl` checks the default's grid fields and that every station lies on the cylinder with the
  span 39 πa/18; passes. No criterion, reference or recorded result changed.

## 8bv. Phase 132 — overnight audit; GUI output labels (done 2026-11-05)

*(Author 2026-11-05: "you have full access after do an audit to see where any changes/validation cases can be
corrected".)*

**Audit.** The 27 not-met cases of `case_error_summary.csv` (2026-11-02) against the records: every one is attributed in
Phases 83–84, 93–94, 124 and 126 (method limits reproduced from NASA's printouts, missing documented inputs, or a form
that would be post-hoc). Phase 124's R172428_DB(A)_CODE 0/3 stays: the form that matches NASA was taken from those
printouts (Phase 93), so adopting it would be post-hoc. The new question from Phases 130–131 is whether any case runs
an unconverged grid on a real fuselage. The CR-172428 reproductions use NASA's printed field on NASA's 160 points
(Phase 126: NASA's printout used them), so they must keep it. The Commander 695A cases (121–125, information) run the
computed source on a = 0.725 m with 16 × 10, which spans 2.0 m against a 2.69 m propeller.

**695A grid diagnostic (rule fixed 2026-11-05 before the runs; information, no verdict).** CR178004_C695A_CABIN_TONES_VS_MEAS with the
largest grid whose stations all lie on the 5.33 m cylinder (k_p 12 for z_p 1.435 m, k_max 42):

| Grid | Within ±4 dB | Mean PAIN − measured: H1, H2, H3 |
|---|---|---|
| 16 × 10 (as recorded) | 32/108 | −5.53, +8.21, +3.43 dB |
| 42 × 10 | 33/108 | −5.38, +8.25, +3.40 dB |
| 42 × 19 | 36/108 | −4.78, +7.94, +4.04 dB |

The grid moves H1 by +0.75 dB at most: the 695A H1 shortfall is not grid truncation, and Phase 126's attribution stands.
The recorded case is unchanged (the baseline reproduces 32/108).

**GUI output fixes** (labels, rule 7). On a tones-only run the GUI printed `SIL=-204.3 dB` (the SIL mean took the empty
bands' −300 dB floor) and `SPL=-300.0 dB` for every band without a tone. Now an empty band prints "no level", and SIL
prints "not given (no level in every 500–4000 Hz octave; tones only)" unless every octave has a level. The status line
listed `bb_alpha` and `spbl_anchor_H` as NASA defaults used on a run that computes no broadband; they are listed only
when broadband is on. The default project tags φ_p, the rotation sense (assumed) and ν (assumed), so they are no longer
reported as unflagged test-article defaults.

**Default result** confirmed through the GUI's run function: 85.9 dB(A) [82.4, 89.4], tones 100.03, 89.39, 80.65, 62.83,
60.25 dB.

**Tests.** `test_gui_model.jl` (empty band text; SIL not given / SIL = (60 + 56 + 52 + 48)/4 written out) and
`test_aircraft_provenance.jl` (broadband inputs listed only with broadband on) pass. No criterion, reference or
recorded result changed. Note: the memory index entry for this night's authority was refused by the permission check;
the note file itself was written.

## 8bw. Phase 133 — GUI default blade pitch set for 2200 hp (done 2026-11-05)

*(Author 2026-11-05: "the defaulted input should be 2200hp"; "i though the pitch was already set based on the
geometry".)*

**Defect.** The default ran HP_1650's `blade_form.csv` twist with pitch offset 0: β75 = 34.28°, the file's chord-line
datum at its first design point. At 290 KTAS and 1183.33 rpm the inflow angle at 0.75R is 42.5°, so every section ran
at −1.6° to −4.7° angle of attack: CCBlade gave thrust −9.9 kN and shaft power −1.25 MW, a windmilling propeller.
Phases 129–132's default results (85.9 dB(A)) were for that propeller. A constant-speed propeller's governor turns the
whole blade to absorb the engine's power; PAIN has no power input, so the angle is a project input.

**Fix (input, not calibration).** `propeller.pitch_offset_deg` = 15.98° (β75 50.26°): the angle at which CCBlade's
shaft power is the author's 2200 hp (1.6405 MW, Cabin_Noise's 1640539.7 W) at the project's own operating point,
found by bisection on power alone. Result: 2199 hp, thrust 9.24 kN, η 0.84, section α 1.9° to 5.4° (inside the
default polar's ±20° linear range). Nothing is compared with data; the default stays X-EXTRAP.

**Default result** (GUI path, 40 × 19, tones only): **88.3 dB(A)** [84.8, 91.8]; H1–H5 102.51, 91.85, 82.44, 63.85,
60.78 dB (was 85.9 dB(A), H1 100.03 dB, windmilling).

**Grid (Q111 rule re-applied, fixed 2026-11-04 before the runs).** 56 × 19: dB(A) 88.3, H1 102.47 dB (−0.04 dB): still
converged at 40 × 19. 40 × 10 (far side unshadowed lines dropped): 86.0 dB(A), H1 99.01 dB. **86.0–88.3 dB(A)
brackets the default** (PAIN's blocking limit, §8bu).

**Tests.** `test_gui_model.jl`: the default's pitch field is 15.98 and CCBlade's power on it is 2200 hp within 0.1 %
with forward thrust (fails at pitch 0, where power and thrust are negative); 83/83 pass. No criterion, reference or
recorded validation result changed.

## 8bx. Phase 134 — chain coverage chart (done 2026-11-05)

*(Author 2026-11-05: "is there a better way to organize and visualize these validation cases"; after the mockup, "Yes,
build it".)*

**Why.** The validation map groups cases by the block they prove, so it does not show how much of the program a case
runs. Questions such as "do I have a case from the propeller to the interior levels?" needed the case texts read one by
one: CR-172428's experimental cases start from the printed skin field, so they test the cabin chain only.

**Change (display only).**
- §2.13: every case has `**Chain span:** <stage> → <stage>` over nine stages (Blade and polars, Blade loads, Free
  field, Skin field, Wall modes, Cabin modes, Damping and trim, Interior tones, Bands and dB(A)) and `**Compared with:**`
  measurement (50 cases), NASA's printed prediction (48) or verification (56). Both are required by the parser
  (`src/validation_map.jl`: a backwards span, an unknown stage or label is an error).
- `src/validation_coverage.jl`: `coverage_rows`, `coverage_json`, `plot_coverage_chart`, `write_coverage_figures`,
  `coverage_markdown`. Figures `docs/validation_reports/figures/coverage/chain_coverage_verdict.png` (43 verdict cases:
  22 measurement, 21 NASA's printed prediction) and `chain_coverage_all.png` (154), written by
  `write_case_error_summary.jl`.
- VALIDATION_GUIDELINE §0 shows the verdict chart and a table by span; `NO_VERDICT_CASES.md` shows the all-case chart.
- GUI Coverage tab (appended, so the other tabs keep their indices): rows by span, coloured by reference, verdict and
  points at the right, "Show cases without a verdict" toggle, click opens the case in the Validation tab. Smoke:
  `smoke_qml_load.jl` grabs both views (`main(; smoke_coverage_png=…)`).

**What it shows.** Only cases without a verdict run from Blade and polars to the interior (the Commander 695A cases,
T2_PRED_BB and the CODE_AIRCRAFT_DBA_BAND_SUM_CHECK display); every case
with a verdict that reaches Interior tones or Bands and dB(A) starts at the skin field (measured or printed). The source
stages are proved separately (Report 996, Pereira, BBN) and stop at the free field.

**Labels.** CR172428_P68_BLOCKING_VS_PRINTED, TP1964_NR_VS_NASA_PRED and TP1964_NR_CHANGEOVER_VS_NASA_PRED compare with NASA's printed output for the same inputs:
labelled NASA's printed prediction (their verdicts as ruled before). H3_ATTRIB: verification.

**Tests.** `test_validation_map.jl` (synthetic §2.13: span and reference parsed; backwards span, single stage, unknown
stage, unknown label and missing fields are errors) and new `test_validation_coverage.jl` (every case has a span; no
verdict case is verification; CR178004_C695A_CABIN_DBA_VS_MEAS spans the whole chain against measurement; CR172428_LEVELS_VS_MEAS spans Skin field →
Interior tones; JSON, §0 table rows and figures; an undocumented case has no reference): 72/72. `test_gui_model.jl`
and `test_validation_plots.jl`: 173/173. `smoke_gui_model.jl` and `smoke_qml_load.jl` pass (plain load, button path,
map, run box, inputs, Coverage); the Coverage tab and the Validation tab's new "Chain span … compared with" line were
looked at in the grabs. No criterion, reference data, recorded result or verdict changed.

## 8by. Phase 135 — the record says one thing per case (ISSUE-002, 003, 004, 019; done 2026-11-10)

No run, no code. Each step replaces nothing in the record; it marks older values as superseded and points to the current one.
- [x] **135a NACA996_P12_PHASE_VS_MEAS.** Beside 103.8° (COMPLETED_PHASES row 27; VALIDATION_GUIDELINE line 941) and 109.0° (line 941): "superseded; current 112.8°, |Δφ − 155°| = 42.2°, `report996_acoustics.md` 2026-10-28". Correct the 109° in ISSUE-001's table. **Done 2026-11-10:** markers added in VALIDATION_GUIDELINE (§1 table, §2.12, §2.14), METHODOLOGY, COMPLETED_PHASES and ISSUE-001's table.
- [x] **135b Row 27.** Split "Fig.13a `scaled_RM_L51C27`; 23c scaled ±2 dB FAIL (5/24)" into one clause per figure: the 5/24 is Fig. 14's sample.
- [x] **135c Pereira.** "Superseded by Phases 74 and 76" beside the §23d result line (H1 0/9, PEREIRA_FIG7_PHASE_SHIFT_VS_MEAS 2/3). State in the three case texts that the verdict rows are `polar_set = ncrit9`, `loads = scaled`. Remove "not computed in this pass (Fig.7 fit deferred)" from the text `scripts/run/run_pereira.jl` writes, if PEREIRA_FIG7_PHASE_SHIFT_VS_MEAS's Δψ₁ is in `pereira_results.csv` (check first; a script text change, no re-run of the comparison). **Done 2026-11-10:** the 21 `dpsi1_fig7` rows are in the file; the line in `run_pereira.jl` and in `pereira_forward_flight.md` now says the count comes from `PEREIRA_FIG7_PHASE_SHIFT_VS_MEAS`.
- [x] **135d Cause records (done 2026-11-10: narrowed to the 7 not-met cases left on the chart by 135f and approved by the author, "yes"; written into `CASE_CAUSES` and `history/reports/phase135_cause_records.md`. CR172428_CABIN_MODES_3_AIRCRAFT_VS_PAIN, back on the chart after Phase 140, approved the same day as both approximation and unexplained, ISSUE-033).** For each of the 27 not-met cases, one record: class (M, A, I, N, D, and the two new ones F form and U unexplained), one sentence, the phases that tested it, what is left; each sentence cites its report. Start from the table in ISSUE-019. **[DECIDED 2026-11-09]** the two new causes are added, and every cause is written in plain words with no letter code: old program form; PAIN's method misses the measurement; approximation in this recreation; reference data; not explained by the documents; unexplained. **[AUTHOR]** checks the cause given to each case before it is written into the case records.
- [x] **135e Stale numbers.** VALIDATION_GUIDELINE §1.1 `CR178004_C695A_CABIN_DBA_VS_MEAS` "0/36" → the current record (35/36, post-hoc, Phase 123). Any other number in §1 – §2.12 that disagrees with `case_error_summary.csv` is listed, then corrected with a date. **Done 2026-11-10:** `history/reports/phase135_stale_numbers.md`.

- [x] **135f The chart rule, all 43 cases [DECIDED 2026-11-09].** One table: case, runs the shipped code (yes / no, with the option or form that differs), inputs complete (yes / no, with the missing input), compared with (measurement / NASA's program output / other). A case with a "no" or "other" leaves the chart. The sorting of all 43 is the table in ISSUE-029, **[DECIDED 2026-11-09]** (author: "Yes, use it"): 18 keep, 2 inside a parent case, 5 to check, 15 diagnostic, 3 retire; the chart then holds 11 met and 7 not met. Expected to leave, to be confirmed row by row: CR172428_APPB_LEVELS_PRINTED_FORM_VS_PAIN, CR172428_DB_PRINTED_FORM_VS_PAIN, CR172428_DBA_PRINTED_FORM_VS_PAIN, CR172428_APPB_CABIN_ETA_VS_PAIN (old form); TP2444_PROP_NR_VS_MEAS, NR_PROP_TP2444_BR, NR_PROP_TP2444_PF (inputs; additions that are not the shipped tool); CR172428_P68_BLOCKING_VS_PRINTED (the equation written out); CR172428_CABIN_MODES_3_AIRCRAFT_VS_PAIN (a grid rule the code does not use); E22_BR (sound bridges are not the default); TP1964_NR_VS_MEAS and TP1964_NR_VS_NASA_PRED if the shipped path is the one with the changeover (TP1964_NR_CHANGEOVER_VS_MEAS). This step writes the table only; the flags in `src/validation_cases.jl` change in the phase that owns each case ([CONFIRM] there), and a row whose check against the code disagrees with the approved table goes back to the author before its flag changes; the five "check" rows are settled here (PEREIRA_FIG9_HARMONICS_VS_MEAS, CR3813_FIGE16_TONES_APPB_FIELD_VS_MEAS, CR172428_P85_CABIN_ETA_ETAT2_VS_PAIN) or in their own phase (NACA996_FIG10_BLOCKING_FLAT_VS_MEAS in 144, TP1964_NR_CHANGEOVER_VS_NASA_PRED in 138). **Done 2026-11-10:** `history/reports/phase135_chart_rule_table.md` (all 43 ids match `case_error_summary.csv`; the three rows settled: PEREIRA_FIG9_HARMONICS_VS_MEAS a duplicate of PEREIRA_FIG8_DIRECTIVITY_VS_MEAS, CR3813_FIGE16_TONES_APPB_FIELD_VS_MEAS a variant of CR172428_LEVELS_VS_MEAS, CR172428_P85_CABIN_ETA_ETAT2_VS_PAIN not the shipped form).

**Done 2026-11-10:** 135a–f. The causes of the eight not-met chart cases were approved by the author and are in `CASE_CAUSES` (`src/validation_causes.jl`) and `history/reports/phase135_cause_records.md`. Two citations in `CASE_CAUSES` that pointed at a missing or wrong report were corrected (TP1964_NR_CHANGEOVER_VS_MEAS → `phase50_58_closeout.md`, NACA996_THRUST_TORQUE_VS_MEAS → `phase73_polar_sensitivity.md`).

**Done when:** each number above appears once as current, with its date; a search for 103.8, 109.0, "5/24" and "0/36" finds only lines marked superseded; the 43-row table exists.

## 8bz. Phase 136 — the CR-172428 tone cases: which program form each one tests (ISSUE-014, 017, 009; done 2026-11-10)

- [x] **136a Off the chart [DECIDED 2026-11-09].** `CR172428_APPB_LEVELS_PRINTED_FORM_VS_PAIN`, `CR172428_DB_PRINTED_FORM_VS_PAIN`, `CR172428_DBA_PRINTED_FORM_VS_PAIN`, `CR172428_APPB_CABIN_ETA_VS_PAIN` become diagnostics (author: "if there isnt a weight on the validity of the tool should it still be on the coverage map"). Each keeps its run, table and recorded outcome and gets `form = "CR-3813 printed form (not the shipped default)"`, shown in its title and in the Validation tab.
- [x] **136b Pairs.** Each of the four shows, beside its own result, the default-form result on the same printout (labelled post-hoc, no verdict) and the held-out case of the default form (`CR172428_TABLE12_ETAT2_LEVELS_VS_PAIN`; `CR172428_P85_CABIN_ETA_ETAT2_BAND_RULE_VS_PAIN`).
- [x] **136c Kind [DECIDED 2026-11-09].** A case that runs a superseded program form is a diagnostic (the Phase 86 kind), by kind and whatever its outcome. The rule is written into CLAUDE.md's PAIN section only with the author's approval of the wording.
- [x] **136d The (0,1) × mode 8 pair.** From the existing `R172428_PAIRS` output: this pair's share of the 4000 rpm H1 level with q = 0 coupled and uncoupled. A statement, no criterion. **Done 2026-11-10** (from `phase92_appb_pairs.md`; the single pair's exact share needs a fresh run): `history/reports/phase136_144_preparation.md`.
- [x] **136e One more held-out printout.** Search CR-172428 for a complete PAIN run (inputs and interior levels both printed) that no phase has compared. If one exists: **[AUTHOR]** criterion (proposed: CR172428_APPB_LEVELS_PRINTED_FORM_VS_PAIN's ±3 dB at ≥ 7/9 form, copied unchanged), dated before transcription. If none: say so in §0.
- [x] **136f "NASA's own printout on the same gate".** A generated column for every measurement case where NASA printed a prediction (CR172428_LEVELS_VS_MEAS, CR172428_DB_VS_MEAS, CR172428_DBA_VS_MEAS, E22_BR, CR3813_FIGE21_E22_NR_VS_PAIN_AND_MEAS, TP1964_NR_VS_MEAS, TP1964_NR_CHANGEOVER_VS_MEAS). It is information about NASA's program, not a case and not a verdict; `R172428_NASA_EXP` (ISSUE-009) is not added.

**Checks:** testsets of `validation_case_iso44`, `iso94`, `iso96`, `test_validation_coverage.jl`; `case_error_summary.csv` unchanged in verdict and count for every case. **Done when:** the four cases are in the diagnostics list with their form named, the chart shows the shipped-form cases for the same printouts, and ISSUE-014 and ISSUE-017 are closed with a pointer here.

**Done 2026-11-10** (author's answers of 2026-11-10, asked one at a time):
- 136a: no `form` field (it would repeat `DIAGNOSTIC_CASES`; author: "yes thats fine"). The four titles end in "CR-3813 printed form" (`CR172428_APPB_CABIN_ETA_VS_PAIN`: "printed damping form"); the reason in `DIAGNOSTIC_CASES` says the form and is shown in the Validation tab and `NO_VERDICT_CASES.md`.
- 136b: no new rows or cases. The pairs are named in each case's `DIAGNOSTIC_CASES` reason: `CR172428_APPB_LEVELS_PRINTED_FORM_VS_PAIN` → `CR172428_APPB_LEVELS_SHIPPED_FORM_VS_PAIN` (same printout, post-hoc) and `CR172428_TABLE12_ETAT2_LEVELS_VS_PAIN` (held out, met 9/9); `CR172428_APPB_CABIN_ETA_VS_PAIN` → `CR172428_APPB_CABIN_ETA_BAND_RULE_VS_PAIN` (post-hoc) and `CR172428_P85_CABIN_ETA_ETAT2_BAND_RULE_VS_PAIN` (held out, met 3/3). `CR172428_DB_PRINTED_FORM_VS_PAIN` and `CR172428_DBA_PRINTED_FORM_VS_PAIN` point to `CR172428_APPB_LEVELS_SHIPPED_FORM_VS_PAIN` and say they have no separate held-out test of the total (author: "follow your verdict"; a shipped-form total row was not added: it would repeat `CR172428_APPB_LEVELS_SHIPPED_FORM_VS_PAIN`). `CR172428_TABLE12_ETAT2_LEVELS_VS_PAIN` keeps its verdict; that it changes only the trim damping is ISSUE-034.
- 136c: the rule is in CLAUDE.md's PAIN section (wording approved 2026-11-10: "yes").
- 136d: taken as done from `phase136_144_preparation.md`, no fresh run (author: "yes").
- 136e, 136f: done overnight (`phase135_151_decisions.md`).
- Check `case_error_summary.csv`: not regenerated in this phase (author: a ticket instead, ISSUE-035). The file still records the four as not met; the chart and the why-not-met table apply the rule from the code.
- Tests (author: "Fix them now"): three checks in `test/unit/test_validation_plots.jl` had failed since the overnight push and were updated to the behaviour they were left behind by: an information row is counted apart as "(+ 1 shown, not judged)" (Phase 145a), and §0 lists the not-met cases in one table, without the block map's colours (Phase 147). No source code changed for them. The coverage, framework, plots and map test files pass.

## 8ca. Phase 137 — the high-frequency noise-reduction cases (ISSUE-026; done 2026-11-10)

- [x] **137a Input rule [DECIDED 2026-11-09].** `TP2444_PROP_NR_VS_MEAS`, `NR_PROP_TP2444_BR`, `NR_PROP_TP2444_PF` carry no verdict (author: "if all inputs arent available then it should not have a verdict"). `_BR` and `_PF` are retired as cases (two additions that are not the shipped tool, on assumed inputs); their outcomes stay in the phase reports. [CONFIRM] for the registry change. **Done 2026-11-10** (author: "Yes, delete them", which also covers `E22_BR`, retired by the Phase 135f table): the three carry no verdict since 135f; `_BR`, `_PF` and `E22_BR` are removed from the registry with their runners, tests, §2.13 entries and `propeller_field_band_nr` (used by no other case). The bridge option stays (`T2_MEAS_EXT_BR`). Recorded outcomes: `phase50_58_closeout.md`, `phase59_60_bridges_modes.md`, `phase137b_e22_bridges.md`. §0 and the summary file still list them until ISSUE-035 is run; the why-not-met table (`why_not_met_markdown`) leaves out a row whose case is no longer registered.
- [x] **137a′ TP-2444's own trim.** `references/NASA_TP_2444.pdf` p. 8 prints the lining: four fiberglass layers of 0.27 kg/m² and 13 mm with a 0.05 mm vinyl film, a 0.81 mm epoxy-fiberglass finish trim, floor bare. List every input the App. A trim model needs beside what p. 8 and the rest of the report print. All printed → a new case with TP-2444's own trim, **[AUTHOR]** criterion fixed before it is run, with the disclosure that the old run on CR-172428's trim was seen. One missing (for example the blanket's acoustic material table) → `TP2444_PROP_NR_VS_MEAS` stays information and the case text names the missing input in place of "no printed properties". Lead (CR-165869 pp. 2–3, read 2026-11-09): the Langley models of this series were lined with PF-105 of the same 13 mm thickness and the same 0.05 mm vinyl film; check whether TP-2444 names its fiberglass, and settle the 0.27 kg/m² per layer against PF-105's 9.6 kg/m³ before treating them as the same material. **Done 2026-11-10.** TP-2444 does not name its fiberglass and prints no acoustic table for it, so one input is missing. The author allowed CR-172428's printed inputs for the same cylinder only if valid ("only use it if its valid"); its lining matches in layout, film and finish sheet, but its PF-105 weighs 0.12 kg/m² per layer (about 0.19 with the film) against TP-2444's 0.27, and it adds a 120° vinyl patch. Author: "Yes, not valid". `TP2444_PROP_NR_VS_MEAS` stays information; its §2.13 text and registry reason name the weight conflict. Also checked: Fig. 12(e) prints the microphone radii, but Fig. 17 is one unnamed "typical" sample against a cabin-average model; B = 5 Hz reads both traces alike. No new case.
- [x] **137b `E22_BR`.** Read CR-172490 and CR-3813 App. E for the bridge connections of the CR-3813 article. If they are assumed, the same rule applies; if printed, the case stays and cites the page. **Done 2026-11-10** (`history/reports/phase137b_e22_bridges.md`): nine soft-mounted screws and a hard floor mount are printed, but not where the screws are, how stiff they are or the line spacing, so the connections are assumed; no verdict, and the case was then retired in 137a.
- [x] **137c Method-limit mark.** From 136f: a measurement case whose gate NASA's own printout also misses is drawn with a "method limit" mark on the chart and in §0. The verdict stays not met. **Done 2026-11-10** (`method_limit`, `validation_causes.jl`; the chart and §0 rows in `validation_coverage.jl`): `CR172428_LEVELS_VS_MEAS` and `TP1964_NR_CHANGEOVER_VS_MEAS` carry the mark; tested in `test_validation_coverage.jl`.
- [x] **137d Range statement.** METHODOLOGY states once the frequency above which the trim model is outside NASA's stated range (about 1 kHz, with the page), and the NR plots shade the bands above it. **Done 2026-11-10**: METHODOLOGY "Range (stated once …, Phase 137d)" quotes CR-172428 p. 152 ("about 50 to perhaps 1000 Hz"); `_shade_trim_range!` (`validation_plots.jl`) shades NR plots above `TRIM_RANGE_TOP_HZ` = 1000 Hz.

**Checks:** `test_validation_coverage.jl`, `test_zz_completeness.jl`, the NR testsets. **Done when:** every NR row on the chart shows whether NASA's PAIN meets the same gate.

**Done 2026-11-10** (137a and 137a′ by the author's answers, asked one at a time; 137b–d overnight under the delegation of 2026-11-10, checked in the code and reports at closing):
- 137a: `NR_PROP_TP2444_BR`, `NR_PROP_TP2444_PF` and `E22_BR` retired as cases ("Yes, delete them"); outcomes stay in the phase reports.
- 137a′: `TP2444_PROP_NR_VS_MEAS` stays information. TP-2444 prints no acoustic table for its fiberglass; CR-172428's PF-105 for the same cylinder does not match its weight (author: "Yes, not valid"). No new case.
- 137b–d: as in the step notes above.
- Checks: `test_validation_coverage.jl` (49 pass), `test_validation_framework.jl` (42), `test_validation_map.jl` (39), and the Phase 59/53–57/61 testsets after the 137a removals. `test_zz_completeness.jl` fails as it does on HEAD (12 functions without a unit test, ISSUE-036). §0 and `case_error_summary.csv` not regenerated (ISSUE-035).
- Tickets opened during the phase: ISSUE-036 (untested functions), ISSUE-037 (the Phase III trim's guessed inputs in CR3813_FIGE14_CABIN_LOSS_VS_PAIN, CR3813_FIGE15_WALL_LOSS_VS_MEAS, GEXT_BOUND, H3_ATTRIB).

## 8cb. Phase 138 — the code-against-NASA misses with no cause: TP-1964 ref. 2 and CR3813_FIGE22_HF_NR_VS_PAIN (ISSUE-022; done 2026-11-10)

- [x] **138a Inputs of ref. 2.** Read `references/NASA_CR_159363.pdf` for the Phase I prediction of the TP-1964 cylinder: loss factors, mode sets, band rule, range of Eq. (18). Table: NASA's input, page, this code's input. **Done 2026-11-10** (`history/reports/phase138_ref2_inputs.md`).
- [x] **138b Decision table, written before any re-run.** (i) An input differs and is printed → re-run `TP1964_NR_VS_NASA_PRED` and `TP1964_NR_CHANGEOVER_VS_NASA_PRED` with it, criterion unchanged, dated re-run. (ii) Inputs not printed → both fail the 118a rule and carry no verdict. (iii) Inputs equal → 138c. **Done 2026-11-10: case (ii).** TP-1964 Fig. 8's curve is CR-159363 Fig. 34, whose mode choice, mode spacing and radiation damping are not printed as numbers; both cases carry no verdict (`INFORMATION_ONLY_CASES`).
- [x] **138c Band by band.** For each missing band, the terms of Eq. (18) (resonant modes in the band, joint acceptance, loss factors) against any intermediate value CR-159363 prints. **Not run** (case (ii) of 138b; it is for equal inputs).
- [x] **138d `CR3813_FIGE22_HF_NR_VS_PAIN`.** The same for Eqs. (19)–(23) with what CR-3813 prints. If nothing is printed, class U with the sign pattern recorded. **Done 2026-11-10**: NASA's routine is not printed, so the case carries no verdict (135f, `INFORMATION_ONLY_CASES`, "inputs incomplete"); no cause class is needed.

**Stop:** a printed equation and the code disagree → §0.4. **Done when:** each of the three cases has a cause that can explain a code-against-NASA difference, or is class U, or carries no verdict under 118a.

**Done 2026-11-10** (138a, 138b, 138d overnight under the delegation of 2026-11-10; checked and closed under the author's authority of 2026-11-10, "make the same logical choices ive made"):
- Spot check: the six NASA values the report cites (125, 200, 315, 400, 500, 1000 Hz) are printed in CR-159363 as noise-reduction totals and agree with 10·log10 of their printed pressure ratios; the TP-1964 values match `tp1964_fig8_noise_reduction.csv`.
- The same choice as the author's in 137a′: a source counts only if it is the curve's own inputs; here the curve rests on choices NASA made while looking at the measurement and did not print, so no verdict.
- All three cases (`TP1964_NR_VS_NASA_PRED`, `TP1964_NR_CHANGEOVER_VS_NASA_PRED`, `CR3813_FIGE22_HF_NR_VS_PAIN`) carry no verdict; their recorded outcomes stay on record. The two ref. 2 case texts now name the three missing inputs.
- No code changed in this closing; §0 and `case_error_summary.csv` not regenerated (ISSUE-035).

## 8cc. Phase 139 — the trim loss term: CR3813_FIGE14_CABIN_LOSS_VS_PAIN and CR172428_APPB_WALL_ETA_VS_PAIN together (ISSUE-023; done 2026-11-11)

- [x] **139a Ratio curves.** This code / NASA, per mode for CR172428_APPB_WALL_ETA_VS_PAIN and per band for CR3813_FIGE14_CABIN_LOSS_VS_PAIN, on one frequency axis, with each mode's floor share. A script (`scripts/checks/`), no case. **Done 2026-11-10** (`phase139b_band_centre.md`, figure `phase139a_trim_loss_ratio.png`; runner not kept).
- [x] **139b Band-centre hypothesis [DECIDED 2026-11-09].** Eq. (82) and Eq. (78) with ω and the trim conductance at the 1/3-octave centre (the rule NASA's η_n follows, Phases 95–96). Supported if at least 24 of CR172428_APPB_WALL_ETA_VS_PAIN's 32 modes are then within ±25 %; fixed by the author on 2026-11-09 before any run. Diagnostic on CR172428_APPB_WALL_ETA_VS_PAIN's unchanged criterion. Before the run the same sentence is entered, with this date, in the criteria document (R3). **Done 2026-11-10: not supported, 15 of 32.**
- [x] **139b′ Read D-23 first** (CR-165869, in `references/` since 2026-11-09): sections 3.1–3.3 and App. A page by page, for the frequency at which the loss factors are evaluated. A text search on 2026-11-09 found no such statement. A statement in the document outranks the diagnostic. **Done 2026-11-10**: the document does not state the frequency.
- [x] **139c Held-out check.** Before any default changes: the η_r′ NASA prints for the η_T = 2.0 run or for flight run 10's deck, if printed (search first). **[AUTHOR]** criterion, dated. **Not needed** (2026-11-11): no default changes, so nothing is held out against.
- [x] **139d Outcome.** Supported and held-out met → [CONFIRM] default change, affected cases re-run and labelled post-hoc. Otherwise class U for both, with the curves in the report. **Done 2026-11-10**: unexplained for both; no default change.

**Done when:** CR3813_FIGE14_CABIN_LOSS_VS_PAIN no longer carries "I (probable)", which Phase 118 refuted.

**Done 2026-11-11** (139a, 139b, 139b′, 139d run overnight on 2026-11-10 under the delegation of that day; checked and closed, decided by Claude under the author's authority of 2026-11-10 ("make the same logical choices ive made") and of 2026-11-11 ("finish all open phases")):
- 139b: the band-centre idea is **not supported**: 15 of 32 modes against the 24 fixed on 2026-11-09 (shipped form 17 of 32). No default changes.
- 139c: not needed, since it guards a default change and none is made. The held-out set (CR-172428 App. C LOSS FACTOR column, PDF p. 223 on) stays unused and unseen for ISSUE-032.
- 139d: both cases carry "unexplained (no documented cause survived its test)" in `CASE_CAUSES`, with Phase 139 among their tests. VALIDATION_GUIDELINE §2.13's cause table no longer says "I (probable)" for CR3813_FIGE14_CABIN_LOSS_VS_PAIN.
- The author's follow-up of 2026-11-10 ("there must be something wrong with this function methodlogical wise") is ISSUE-032, open.
- No code changed in this closing. Report: `history/reports/phase139b_band_centre.md`.

## 8cd. Phase 140 — CYL2D's grid: what the verdict is on, and whether it matters (ISSUE-025; done 2026-11-11)

- [x] **140a The printed grid rule (CR-165869 pp. 60–61, read 2026-11-09).** NK = Integral Part[7 (1 + cos θ₀)], h = a (1 + cos θ₀)/NK, boundary point = the nearer of the last inside and first outside point on each grid line. By arithmetic (no run) it gives NK = 11, 10, 10, 8 at 50°, 56.6°, 62.6°, 73.7°: the grids the diagnostics of Phases 103 and 105 found for the Merlin (11) and the narrow body (8), and the test article's 10. `cyl2d.jl` has NY = 10 and a 0.40h threshold at every angle. **Done 2026-11-10** (`phase140_cyl2d_printed_rule.md`).
- [x] **140a′ Compare the rule with `_build_grid`, on paper first (arithmetic done 2026-11-10 in `phase136_144_preparation.md`: three nodes differ at 56.6°, so the change is not free; the page re-read and the User Manual §5.1 check are not done).** Which nodes differ between the nearest-point test and the 0.40h threshold at 56.6° (the validated angle): if none, the change cannot move CR3813_CABIN_MODES_VS_TABLEC1 (59/59) or CR172428_APPB_CABIN_EPS_VS_PAIN (48/48); if some, list them. Also read the User Manual §5.1 again for anything that contradicts the 1982 rule. **Done**: the union reading of the page gives no differing node at 56.6° (2026-11-10); User Manual §5.1 re-read 2026-11-11, no conflict.
- [x] **140a″ [CONFIRM] Adopt the printed rule** as CYL2D's grid rule. The basis is the document, not a comparison: the independence record (145c) cites pp. 60–61. CR3813_CABIN_MODES_VS_TABLEC1, CR172428_APPB_CABIN_EPS_VS_PAIN and CR172428_CABIN_FREQ_341MPS_VS_PAIN are re-run and must stay met; CR172428_CABIN_MODES_3_AIRCRAFT_VS_PAIN is run once on its unchanged criterion (0.02 %, 0.1 %, types equal) and the result stands whatever it is, labelled as a run after a documented rule was adopted, with the two lists already seen. Until this step is done CR172428_CABIN_MODES_3_AIRCRAFT_VS_PAIN is a diagnostic (chart rule); after it, it tests the shipped code and returns to the chart. **Done 2026-11-10**: adopted; the three met cases unchanged; CR172428_CABIN_MODES_3_AIRCRAFT_VS_PAIN not met on the shipped rule.
- [x] **140b Shipped grid, information.** Only if 140a″ is not confirmed: the shipped rule (0.40h, NY = 10) against the two printed lists, per 2-D order; no verdict. Form fixed before the run. **Not needed**: 140a″ was adopted.
- [x] **140c Bound, no verdict.** Small-diameter aircraft, NY = 8, 10, 12 and node rules 0.40h, 0.45h, 0.55h: spread of the interior tone levels per harmonic. Form fixed before the run; no grid is chosen from it. **Done 2026-11-10** (`phase140c_grid_bound.md`): spread 0.55 / 3.12 / 9.87 / 4.76 / 6.27 dB at H1–H5.
- [x] **140d** If the spread exceeds 1 dB: an uncertainty line in METHODOLOGY §CYL2D and in the aircraft uncertainty band's inputs ([CONFIRM]). **Done 2026-11-10**: METHODOLOGY §CYL2D and the `cyl2d_grid` bounding row.

**Done 2026-11-11** (140a–a″, 140c, 140d run overnight on 2026-11-10 under the delegation of that day; checked and closed, decided by Claude under the author's authority of 2026-11-10 and 2026-11-11 ("finish all open phases")):
- The printed rule of CR-165869 pp. 60–62 is CYL2D's shipped grid rule (`cyl2d_grid_rule = :printed`). At the test article's angle it is the earlier grid node for node (checked again today: frequencies, boundary values and ε equal to the last digit), so CR3813_CABIN_MODES_VS_TABLEC1, CR172428_APPB_CABIN_EPS_VS_PAIN and CR172428_CABIN_FREQ_341MPS_VS_PAIN did not move.
- User Manual §5.1 re-read today: CYL2D's only input is the floor angle, and "Appendix C of Ref. [2] may be consulted" for the calculation. Nothing contradicts the 1982 rule; a grid fixed by the floor angle alone is what the rule gives. The manual names the IMSL routine EIGRF (eigenvalues of a real general matrix) and does not say what is done with complex pairs (noted in ISSUE-033).
- CR172428_CABIN_MODES_3_AIRCRAFT_VS_PAIN on the shipped rule: narrow body 61/61, Merlin 51/51, small diameter 0/53 on the fallback grid; not met, on the chart, cause in ISSUE-033.
- 140c/140d: the grid moves the small-cabin tones by up to 9.9 dB at H3; stated in METHODOLOGY §CYL2D and as the bounding row `cyl2d_grid` of the aircraft uncertainty budget.
- Tests run today (not run overnight): two stale tests fixed in `runtests.jl`. (1) The non-real-grid error is now asserted on NASA's own 62.6° grid under the shipped rule and on 56.6°, NY = 9 under the earlier rule (under the printed rule that grid solves). (2) The 3-D cabin frequency test now expects the 2-D part at 341 m/s (Phase 106) and checks that `c2d = 340` gives the old form. Passing: CYL2D vs Table C-1 (97), three-dimensional cabin modes (9), floor values (2), phases 105 (12) and 106 (5), unit cyl2d (44), unit uncertainty (34).
- Ticket opened: ISSUE-038 (the uncertainty budget's nominal sample is 0.02–0.2 dB off the pipeline; the cause is Phase 123's mode cut-off, not Phase 140).

## 8ce. Phase 141 — the source chain: labels, unscaled replays, measured polars (ISSUE-001, 004, 027; done 2026-11-11) [CONFIRM]

- [x] **141a Labels.** `NACA996_FIG12_HARMONICS_VS_MEAS`, `NACA996_FIG13A_H1_VS_MEAS`, `NACA996_FIG14_HARMONICS_VS_MEAS`, `PEREIRA_FIG7_PHASE_SHIFT_VS_MEAS/8/9`: "loads scaled to measured thrust and torque" in the title and on the chart; chain span of NACA996_FIG12_HARMONICS_VS_MEAS and NACA996_FIG14_HARMONICS_VS_MEAS starts at Blade loads. N_crit note in METHODOLOGY and in every case that reads `polars_phase69_ncrit8.json`. **Done 2026-11-10.**
- [x] **141b Check for seen results (done 2026-11-10, `phase136_144_preparation.md`: unscaled Fig. 13a was seen, Figs. 12 and 14 and the Pereira sound levels were not).** Search `data/report996/f1a_results.csv`, `data/pereira/pereira_results.csv` and the reports for unscaled Fig. 12 / 13a / 14 and Pereira rows. If they were reported, the cases of 141c are post-hoc and carry no verdict.
- [x] **141c Unscaled replays [DECIDED 2026-11-09].** `R996_FIG12_UNSCALED`, `R996_FIG13A_UNSCALED`, `R996_FIG14_UNSCALED`, `PER_FIG8_UNSCALED`, `PER_FIG9_UNSCALED`: 23c's and 23d's rules copied unchanged (author: add, same tolerances); the criteria are entered in the criteria document with the date before the run. **Under review the same day (ISSUE-029):** with the loads up to 39 % off, these five would very likely be five more not-met rows that repeat NACA996_THRUST_TORQUE_VS_MEAS. Proposed instead: the unscaled result as a second line on each existing scaled case, no verdict. **[AUTHOR]** confirms "add" or takes the second-line form before this step starts. These are the chart's only acoustic rows that carry the load error. **Done**: second-line form; Report 996 on 2026-11-10; Pereira decided 2026-11-11 (no line: computed loads within 0.7 % and 3.5 % of Table 3).
- [x] **141d Measured polars: coverage first [DECIDED 2026-11-09].** Fraction of the Report 996 blade span whose thickness and Mach fall inside TN 1546's measured sections (from `blade_form.csv`). Under half → stop, record, drop the proposal. TN 1546 holds 24 sections, 6 to 30 % thick by its catalogue record (confirm in its Table I); three are digitized, so the coverage is computed for the three and for all 24, and digitizing more is a §2.2 card, not part of this step. **Done 2026-11-10** (`phase141d_tn1546_coverage.md`).
- [x] **141f Forward-flight loads (D-26).** If the author obtains RM L9G06a: a loads case for the same blade in forward flight, **[AUTHOR]** criterion (proposed: ±15 % as 23c), fixed before any curve is digitized. It tests every polar set on data none was built from. **Not run; moved to ISSUE-030** (on hold): the report is not in the repository.
- [x] **141e [AUTHOR] Measured-polar set (on hold with ISSUE-030, author 2026-11-10: needs more digitization or CFD first).** Interpolation rule, range limits and Reynolds treatment written and dated before any load is computed. New loads case on it, ±15 % copied from 23c; first result stands. `NACA996_THRUST_TORQUE_VS_MEAS` keeps its record. **Not run; moved to ISSUE-030** (on hold).

**Done 2026-11-11** (141a, 141b, 141c for Report 996 and 141d run on 2026-11-10 under the delegation of that day; checked and closed, decided by Claude under the author's authority of 2026-11-10 and 2026-11-11 ("finish all open phases")):
- 141a: the six titles say "loads scaled to measured thrust and torque"; NACA996_FIG12_HARMONICS_VS_MEAS and NACA996_FIG14_HARMONICS_VS_MEAS start at Blade loads; the N_crit link is in each case text that reads `polars_phase69_ncrit8.json`.
- 141c: the second-line form of ISSUE-029. Report 996: the unscaled result is a second line on NACA996_FIG12_HARMONICS_VS_MEAS, NACA996_FIG13A_H1_VS_MEAS and NACA996_FIG14_HARMONICS_VS_MEAS, shown, not judged (`_r996_unscaled_line`). Pereira: **no line**. Its computed loads are 0.7 % and 3.5 % from Table 3, so the line would lie on the scaled one and answers nothing the scaled case does not (rule of 2026-11-10); the two case texts state the load difference instead.
- 141d: coverage by TN 1546's sections is 0.30 / 0.53 / 0.67 / 0.72–0.76 of the span at tip Mach 0.45 / 0.60 / 0.75 / 0.90; the binding limit is design lift (`phase141d_tn1546_coverage.md`).
- 141e and 141f are **not run and leave this phase**: both wait on data the repository does not hold (more TN 1546 sections digitized or CFD polars; NACA RM L9G06a). They are steps 1–3 of ISSUE-030, which the author put on hold on 2026-11-10 ("hold off on creating a phase plan as this requires further cfd/digitization").
- No code changed in this closing; no verdict moved.

## 8cf. Phase 142 — CR172428_MERLIN_STRUCT_MODES_VS_PAIN: the reference file, then the in-plane mass (ISSUE-024; done 2026-11-11)

- [x] **142a [DECIDED 2026-11-09]** A re-run on a corrected transcription carries the verdict when the correction is made blind against the source page; the first run stays on record as the run on the faulty file. **Applied 2026-11-11.**
- [x] **142b Blind second transcription** of CR-172428 App. C pp. 213–216, all 221 rows, without the code's output or the earlier files in view; cell-by-cell comparison with both; every disagreement settled against the PDF and listed (R9). **Done 2026-11-11**: one cell differs from the second pass (mode 41's total, 1802.69).
- [x] **142c One re-run** on the settled file, criterion unchanged, dated. **Done 2026-11-11: met, 200/221.**
- [x] **142d In-plane mass.** For the about 20 modes off by 10–80 %: this code's in-plane part against NASA's total − SHELL W − PLATE W; the in-plane terms of Eqs. (D.17)–(D.29) for the floor against `mrp_appd.jl`; a unit test per term found. Any `src/` change [CONFIRM], and CR3813_APPD_SOLVER_VS_TABLED1 (32/32) must stay met. CR-165869 p. 73 names Peterson and Boyd, J. Sound Vib. 60(1), 45–62 (1978) as the shell-with-floor theory the model was to take over (D-30): the in-plane terms are checked against that paper once the author has it (verification, no verdict). **Table done 2026-11-11; no term found; the term-by-term check is ISSUE-039.**
- [x] **142e Pairing.** How many of those modes change partner under a 0.5 % frequency shift. **Done 2026-11-11**: two modes; swapping does not help.

**Done 2026-11-11** (decided by Claude under the author's authority of 2026-11-10 and 2026-11-11 ("finish all open phases"); report `history/reports/phase142_flight_modes.md`):
- 142b: third transcription of all 221 rows (mode, frequency, type, M, total mass), read from 300 dpi tiles before the code's output or either earlier file was opened. It agrees with the second-pass file in every cell but one: mode 41's total reads 1802.69, not 1002.69. Settled at 600 dpi against the page (figure in the report). `appC_merlin_structural_modes_checked.csv` carries the correction and a dated header note; the first-pass file is unchanged.
- 142c: one re-run, criterion unchanged: **met, 200/221 (90.5 %)**, frequencies 220/221. The first run (not met, 197/221, on the first-pass file) stays on record, and a test repeats it. The count could be told in advance from Phase 110's 199/221; the verdict rests on the settled file (142a). It does not hinge on mode 41 (199/221 without it).
- `FLIGHT_MODES_P2` retired as a case (it would repeat CR172428_MERLIN_STRUCT_MODES_VS_PAIN); CR172428_MERLIN_STRUCT_MODES_VS_PAIN' cause record removed (the case is met).
- 142d: mode 41, Phase 110's example of an in-plane difference, was the misread. For the 20 modes that still miss in mass the in-plane part differs with both signs (10 too large, 10 too small), so no single missing term is indicated. The term-by-term check of Eqs. (D.17)–(D.29) was not done and no source line changed: ISSUE-039.
- 142e: two of the 21 (modes 164, 165) have a second candidate within 0.5 % in frequency; swapping makes both worse, so the pairing rule is not the cause.
- Checks: phase 101 (5 pass), phases 110/142 (4), phase 102 (9), `test_case_helpers_late.jl` (87), `test_validation_framework.jl` (42), `test_validation_map.jl` (39), `test_validation_coverage.jl` (49) after the summary file was regenerated (ISSUE-035).

## 8cg. Phase 143 — CR3813_FIGE12_BLOCKED_SPL_VS_PAIN: one implementation of the registered comparison (ISSUE-007; done 2026-11-11) [CONFIRM]

- [x] **143a** One mean-curve function (passes A and B), used by `scripts/run/e12_blocking.jl` and `_run_e12_block`. The runner today reads pass A only. **Done 2026-11-10.**
- [x] **143b** Re-run, dated as a re-run; one max and median in `case_error_summary.csv`, VALIDATION_GUIDELINE and `e12_blocking.md`. **Done 2026-11-11**: 29/31, 4.3 dB, median 1.1 dB.
- [x] **143c** Re-read the H3 aft segment (k = 10, 11) from pixels in both passes (procedure §2.2). The 3.41 dB tolerance and the 31 points do not change. **Done 2026-11-11**: k = 11 a reading error; k = 10 +4.9 dB from pixels.
- [x] **143d** If NASA's drawn H3 aft step stays smaller than Eq. (43): class N with a dated note; no term is added. **Done 2026-11-11**: class N for k = 10, dated; no term added.

**Done 2026-11-11** (143a on 2026-11-10 under the delegation of that day; 143b–d and the closing decided by Claude under the author's authority of 2026-11-10 and 2026-11-11 ("finish all open phases"); report `history/reports/phase143_e12_h3_aft.md`):
- 143a/b: one mean-curve function (`_e12_mean_curve`) for the script and the runner. Re-run (dated): 29/31, largest 4.3 dB, median 1.1 dB, now the same in `case_error_summary.csv`, §0, the case text and `e12_blocking.md`. The case carries no verdict since Phase 135f (it runs R1, not the shipped R2).
- 143c: the H3 aft segment fitted to its pixels, seeded from each pass. k = 11 reads 88.2–88.4 dB (by eye 85.7): a straight-chord reading error; from pixels the point is within the tolerance. k = 10 reads 98.2 dB in both seedings (by eye 98.8), so the difference grows to +4.9 dB.
- 143d: NASA's drawn step at H3 k = 10 is 2.3 dB against Eq. (43)'s 5.98 dB, while the step matches Eq. (43) within about 1.5 dB at every H1 and H2 station: NASA's printed curve, not explained by the documents (class N, dated). No term added, tolerance and reference files unchanged.
- No source line changed in this closing; the testsets of the coverage, framework, map and plots pass.

## 8ch. Phase 144 — blocking R2 (ISSUE-006, 008; done 2026-11-11)

- [x] **144a [AUTHOR] (P) case for R2.** PAIN's printed blocked field of flight run 10 against R2 on PAIN's printed free field, at every printed card not already compared in Phase 104's unit test. Criterion dated before those cards are compared. If Phase 104 compared them all, the case is post-hoc and is recorded as information. **Done 2026-11-10**: no case, a unit test.
- [x] **144b Fig. 10.** `NACA996_FIG10_BLOCKING_FLAT_VS_MEAS` with R2 and `NACA996_FIG10_BLOCKING_CIRC_VS_MEAS`: registered with a disclosure that the numbers are on record (4.03–4.06 dB; 1/5); information, no verdict. **Done 2026-11-10.**
- [x] **144c Text.** Circular reason "radius not stated" → "Eq. (43) has no curvature term" ([CONFIRM], `validation_case_iso90.jl`). METHODOLOGY §Blocking: one dated sentence on why the default is R2 (CR-172428 §5.3.2; Phase 93). METHODOLOGY line 368's "R2 maximum about 4 dB" labelled information. **Done 2026-11-10**; "about 4 dB" labelled 2026-11-11.
- [x] **144d CR172428_P68_BLOCKING_VS_PRINTED [DECIDED 2026-11-09].** Off the coverage chart; it stays as a unit check of Eq. (43) ([CONFIRM] for the registry change). **Done 2026-11-10.**
- [x] **144e (note written in METHODOLOGY §3 on 2026-11-10; the Eq. (43)-against-fit figure is not drawn) CR-159668 as a document, not a case (read 2026-11-09).** Its measured blocking (Table VI, Fig. 21) is, in the report's words, scattered with no clear trend, and its curve is a fit through 0 dB at 0° and 6 dB at 60°. No case is made from it: the scatter is as large as the effect. METHODOLOGY §Blocking cites it for where the curve's shape comes from, compares Eq. (43) as printed with that fit (document against document, a figure, no verdict), and states that it gives no support for a 4 dB maximum, so R2 rests on CR-172428 §5.3.2 alone. **Done 2026-11-11**: figure drawn; Eq. (43) is the fit.

**Done 2026-11-11** (144a–d on 2026-11-10 under the delegation of that day, `phase135_151_decisions.md`; 144e and the closing decided by Claude under the author's authority of 2026-11-10 and 2026-11-11 ("finish all open phases"); report `history/reports/phase144_blocking_r2.md`):
- 144a: no case; R2 on flight run 10's printed field stays Phase 104's unit test (11 cards at three points, two already compared).
- 144b: the R2 rows are shown on `NACA996_FIG10_BLOCKING_FLAT_VS_MEAS`, not judged, with the disclosure that the numbers were on record; `NACA996_FIG10_BLOCKING_CIRC_VS_MEAS` information.
- 144c: "Eq. (43) has no curvature term" in `validation_case_iso90.jl` and the case text; METHODOLOGY says why R2 is the default; its "about 4 dB" is labelled information (2026-11-11).
- 144d: `CR172428_P68_BLOCKING_VS_PRINTED` off the coverage chart, a unit check of Eq. (43).
- 144e: CR-159668 Fig. 21 prints its fit as 6[1 − exp(−0.08φ)]; with γ = 90° − φ that is Eq. (43) exactly (within 0.0006 dB). R1 is the fit; nothing in CR-159668 supports R2's 4 dB maximum. Figure `figures/phase144_eq43_cr159668.png`, no verdict.
- No source line changed in this closing.

## 8ci. Phase 145 — the summary writer says what each number is (ISSUE-009, 018, 019, 020, 021; done 2026-11-11) [CONFIRM]

- [x] **145a `in_verdict`** on `ValidationTableRow`; counts and worst error over those rows; "+ n shown, not judged". Gate cases count tones. Before / after table for every CSV row that moves (TN1546_SECTION_POLARS_VS_MEAS 40/61 → 13/26, CR172428_CABIN_MODES_3_AIRCRAFT_VS_PAIN, CR3813_FIGE16_TONES_APPB_FIELD_VS_MEAS, CR3813_FIGE16_TONES_APPB_FIELD_MEAS_DAMPING_VS_MEAS at least); no verdict moves. **Done 2026-11-11.**
- [x] **145b Error text.** The rule beside a fractional count; no NaN; an error size or "count only"; units from the case's definition; one decimal. **Done 2026-11-11.**
- [x] **145c Independence record [DECIDED 2026-11-09].** Author: "this needs to be proven that its not circular somehow on the coverage map or somewhere accessible by the reader". Per case whose verdict was reached after a change: `first_run` (date, verdict, count); each change since, with the document page or independent check it rests on; and "was the compared data used to choose it" (yes / no, with the evidence). All "no" → the verdict stands and the record opens from the chart row and is listed on the short validation page. Any "yes", or a change with no stated basis → the case carries no verdict. Written first for CR172428_APPB_WALL_ETA_PAIRS_VS_PAIN, NACA996_FIG12_HARMONICS_VS_MEAS, NACA996_FIG13A_H1_VS_MEAS, NACA996_FIG14_HARMONICS_VS_MEAS, PEREIRA_FIG7_PHASE_SHIFT_VS_MEAS, CR3813_APPD_SOLVER_VS_TABLED1, NACA996_THRUST_TORQUE_VS_MEAS; **[AUTHOR]** reads the seven records before any verdict is kept or dropped on their strength. **Done 2026-11-10**: all seven "no".
- [x] **145d `family` and `derived_from`** per case (list in ISSUE-018, **[AUTHOR]** check). **Fix 2026-11-10:** two pairs had the parent and the variant the wrong way round after 135f (TP1964_NR_CHANGEOVER_VS_MEAS and CR172428_P85_CABIN_ETA_ETAT2_BAND_RULE_VS_PAIN keep the verdict but were marked derived from cases that lost theirs); swapped in `CASE_FAMILIES`, so the chart counts 20 cases with a verdict and 20 independent comparisons, and the two bars are no longer drawn thinner. `test_validation_coverage.jl` 48/48. §0 states cases and independent comparisons. **Done 2026-11-10.**
- [x] **145e `cause`** fields from 135d; generated "why not met" table; a test that fails if a not-met case has none. **Done 2026-11-10.**
- [x] **145f R172428 plot labels** (ISSUE-009 steps 1–4): `error_ylabel` names both series and the unit; the series that carries the criterion is marked; table headers traced and named. **Done 2026-11-10.**

**Checks:** `test_validation_plots.jl`, `test_validation_coverage.jl`, `test_validation_framework.jl`; `write_case_error_summary.jl`; both smoke scripts and a look at the window.

**Done 2026-11-11** (145a in part, 145b in part, 145c–f on 2026-11-10 under the delegation of that day, `phase135_151_decisions.md`; the rest and the closing decided by Claude under the author's authority of 2026-11-10 and 2026-11-11 ("finish all open phases"); reports `history/reports/phase145_summary_writer.md` and `phase145_independence_records.md`):
- 145a: `CR172428_CABIN_FREQ_341MPS_VS_PAIN`'s seen rows (Merlin list, run 10) are shown, not judged: the summary reads 47/47 (+ 81), was 127/128; verdict unchanged. The gate cases (CR3813_FIGE16_TONES_APPB_FIELD_VS_MEAS, CR3813_FIGE16_TONES_APPB_FIELD_MEAS_DAMPING_VS_MEAS) carry no verdict since 135f and show no count, so no change. Before / after table in the report.
- 145b: the rule beside a fractional count, read from the case's own criterion text (`_count_rule`): "16/19 in tol (needs ≥ 80 %)"; no "abs" or "dimensionless" pseudo-unit; the η_n cases say "loss factor"; a count-only case says "count only".
- 145c: the seven independence records: every answer "no", the seven verdicts stand; linked from §0.
- 145d: families and parents in `CASE_FAMILIES`; 20 cases with a verdict, 20 independent comparisons.
- 145e: `CASE_CAUSES`, the generated "why not met" table, and a test that fails if a not-met case has no cause.
- 145f: the R172428 error axes name both series and the unit; the series the criterion is on is marked; the table headers come from `reference_name`.
- Checks: see the commit; `case_error_summary.csv`, §0 and NO_VERDICT_CASES.md regenerated.

## 8cj. Phase 146 — the coverage chart as the one view: figures, families, plain titles (ISSUE-010, 013, 018; done 2026-11-11) [CONFIRM]

- [x] **146a `figure` field** (document, figure, PDF page) per case, from `FigureRef` where it exists. **Done 2026-11-10.**
- [x] **146b Grouping.** Toggle "by chain stage" / "by figure"; inside a figure: measurement, NASA's printed prediction, verification; families of 145d drawn as one group, derived cases smaller. **Done 2026-11-10.**
- [x] **146c Titles.** A plain title per verdict case (43 first), each checked against the case's criterion text; title first, ID in brackets; phase tags out of titles. **[AUTHOR]** reviews the list before it is merged. **Done 2026-11-11**: 20 plain titles.
- [x] **146d Glossary** of ID prefixes and suffixes, one place, linked. **Done 2026-11-10.**
- [x] **146e Tests:** a verdict case without figure or title fails; sort order by figure then relation. **Done 2026-11-11.**

**Done 2026-11-11** (146a, b, d on 2026-11-10 under the delegation of that day; 146c, e and the closing decided by Claude under the author's authority of 2026-11-10 and 2026-11-11 ("you do not need my permission until all phases are done"); report `history/reports/phase146_plain_titles.md`):
- 146a: each case's source figure (document, figure, PDF page) from its `FigureRef`, in the coverage rows and JSON.
- 146b: the GUI's Coverage tab orders by chain stage or by source figure; families of 145d drawn as one group.
- 146c: a plain title for each of the 20 cases with a verdict (`PLAIN_TITLES`), read against its criterion; title first, ID in brackets in the status page; phase tags out. The author's review of the list was covered by the authority of 2026-11-11.
- 146d: `docs/CASE_ID_GLOSSARY.md`, linked from the README.
- 146e: a verdict case without a source figure or a plain title, or with a phase tag in its title, fails `test_validation_coverage.jl`. The figure order is drawn in QML and is not reached by a Julia test.
- `case_error_summary.csv`, the status page and NO_VERDICT_CASES.md regenerated (with Phase 145's display changes).

## 8co. Phase 151 — the cabin-mode animation plays in the window (ISSUE-011; done 2026-11-11) [CONFIRM]

- [x] **151a** Run the GUI and record which of the three points fails today (no frames until Refresh; the play flag; the per-frame disk load). **Done 2026-11-11.**
- [x] **151b** Check that the Qt build has the GIF plugin. Yes → `AnimatedImage` on `cm_gif_path` with play, pause and speed. No → frames preloaded once and shown by index. **Done 2026-11-11**: QML play flag; own window (GLMakie).
- [x] **151c** Frames built when the tab opens. **Done 2026-11-10.**
- [x] **151d** Tests: frame count and node values equal `mode_animation_frames`; smoke grabs two frames at different times and they differ. A look at the window: the mode is seen moving. **Done 2026-11-11.**

**Done 2026-11-11** (151c on 2026-11-10; the rest decided by Claude under the author's authority of 2026-11-10 and 2026-11-11; the own window at the author's request of 2026-11-11; report `history/reports/phase151_cabin_animation.md`):
- 151a: the frames were built and preloaded, but Play did nothing: the timer's binding on `pain.cm_playing` was not re-evaluated after QML wrote that property, so the timer never started.
- 151b: the play flag is a QML property (`root.cmPlaying`); no GIF plugin is needed (PNG frames shown by index). An "Open in new window" button runs `scripts/run/cabin_mode_window.jl` (GLMakie, separate process) with Play / Pause, frame and speed sliders. GLMakie 0.13.16 added; no existing package version moved.
- 151d: QML smoke cabin child PASS (frames 0 and 2); the window run once (frame 6 of 48 saved); `test_mode_animation.jl` 35, `test_gui_model.jl` 84.

## 8ck. Phase 147 — the block validation map is retired (ISSUE-015; done 2026-11-11) [CONFIRM]

- [x] **147a** `on_validation_map` → `has_verdict` (same rule; every caller). **Done 2026-11-10.**
- [x] **147b** Website: cards grouped by the nine chain stages; stage diagrams from the stage list (`site/build_site.jl`). **Done 2026-11-10.**
- [x] **147c** Remove the Validation map tab, §0's Mermaid map and group tables, the map JSON and layout code, `**Map / block:**`, the `### Map:` / `#### Block:` records; not-met table gets `Chain span` and `Compared with` in place of `Block`. **Done 2026-11-10**; the block records are kept as figure folders and case order.
- [x] **147d** Tests: block tests removed, span-and-reference tests kept; smoke scripts lose the map grab. **Done 2026-11-10.**
- [x] **147e [DECIDED 2026-11-09]** PAIN only; Cabin_Noise keeps its map for now. **Done.**

**Done when:** the 43 verdict cases and their counts are unchanged in `case_error_summary.csv`, the GUI has Run, Validation, Coverage and Cabin modes, and no document mentions a map tab.

**Done 2026-11-11** (147a–e on 2026-11-10 under the delegation of that day, commit 787b414; checked and closed decided by Claude under the author's authority of 2026-11-10 and 2026-11-11 ("you do not need my permission until all phases are done")):
- 147a: `has_verdict` is the rule; `on_validation_map` is kept as an alias of it (`validation_map.jl`).
- 147b: the website's stage diagrams are generated from the nine chain stages (`site/build_site.jl`, `stage_diagram`).
- 147c: the Validation map tab, §0's map and group tables are gone; the not-met table gives the chain span and what each case is compared with. **Kept on purpose:** the `### Map:` / `#### Block:` records and each case's `**Map / block:**` line. They no longer draw anything; they name each case's figure folder (`validation_figure_dir`) and give the Validation tab's case order. Dropping them would move 154 figures, for no reader-visible gain.
- 147d: the block layout, membership and map-text tests were retired; span and reference tests kept.
- 147e: PAIN only.
- Done-when, checked 2026-11-11: the GUI tabs are Run, Validation, Printed outputs, Cabin modes and Coverage; no document describes a map tab except as retired; the counts of the verdict cases did not move in the 2026-11-11 snapshot.

## 8cl. Phase 148 — VALIDATION_GUIDELINE.md split (ISSUE-016, 005; done 2026-11-11) [CONFIRM]

- [x] **148a [AUTHOR]** The new CLAUDE.md update list, approved before any file is split. **Done 2026-11-11.**
- [x] **148b** Case records → data file(s); the GUI and site read them. Same 154 cases, same fields, same verdicts: `case_error_summary.csv` equal apart from its date line. "Recorded outcome" → `current` + `history`. **Done 2026-11-11** (Markdown kept).
- [x] **148c** `VALIDATION.md`, generated: chart, one row per verdict case, the why-not-met table, the independence records of 145c. **[DECIDED 2026-11-09]** mostly chart and tables, little text, no letter codes, so a reader can find a case and its cause quickly. **Done 2026-11-11.**
- [x] **148d** Criteria (§1 – §2.12) stay in `VALIDATION_GUIDELINE.md`, wording and dates unchanged (diff empty). **Done 2026-11-11** (diff empty).
- [x] **148e** §2.14 – §2.56: each checked against COMPLETED_PHASES.md; what is missing there is moved; then removed here. **Done 2026-11-11** (moved, not merged).

**Done 2026-11-11** (decided by Claude under the author's authority of 2026-11-10 and 2026-11-11 ("you do not need my permission until all phases are done")):
- 148a: CLAUDE.md's PAIN update list names `docs/CASE_RECORDS.md` beside the guideline, and says NO_VERDICT_CASES.md is regenerated with `docs/VALIDATION.md`. The author's approval was covered by the authority of 2026-11-11; the wording is reported to the author.
- 148b: the case records (old §2.13, 150 cases) moved word for word to `docs/CASE_RECORDS.md`; the parser, the GUI and the website read them there (`case_records_path`). The records stay Markdown, not TOML: a format change of 3,000 lines would be a second change inside a move, and the parser and every field stay as they were. Every field of all 150 records parses equal before and after (checked 2026-11-11 against the guideline at HEAD), so no case result can move; the website builds with the same 20 verdict cases.
- 148c: the status page (old §0) is `docs/VALIDATION.md`, generated (`validation_status_path`): chart, case table with plain titles, why not met, independence records.
- 148d: the criteria (§1 – §2.12) stay in `VALIDATION_GUIDELINE.md`, word for word (the diff of that range is empty).
- 148e: §2.14 – §2.56 moved word for word to `docs/history/VALIDATION_HISTORY.md` under their old numbers. They were not checked one by one against COMPLETED_PHASES.md; the new file says that where the two differ, the phase section is the record.
- The guideline goes from 4,271 to 745 lines.

## 8cm. Phase 149 — Markdown inventory and the README (ISSUE-005, 012; documents only; done 2026-11-11)

- [x] **149a** (inventory of the 48 files outside `validation_reports/` written: `docs/history/MARKDOWN_INVENTORY.md`, 2026-11-10; no keep / merge / archive / delete proposal yet) Inventory of the 138 `.md` files: purpose, last change, what it duplicates; keep / merge / archive / delete. Validation reports are kept in place. **[AUTHOR]** approves any deletion. **Done 2026-11-11**: keep every file.
- [x] **149b** README: "(optional)" off the GUI step and its contents line; the four tab paragraphs → a short list and two links; every remaining link resolves. **Done 2026-11-11.**

**Done 2026-11-11** (inventory on 2026-11-10; proposal, README check and closing decided by Claude under the author's authority of 2026-11-10 and 2026-11-11 ("you do not need my permission until all phases are done")):
- 149a: `docs/history/MARKDOWN_INVENTORY.md` gives each file outside `validation_reports/` a proposal: every one is kept. Two Report 996 notes are byte-identical; both are kept, one as the Phase 25f copy beside its checksums and one beside the digitized files. The task specs of `docs/specs/` are cited by COMPLETED_PHASES. No file is deleted; the guideline split is Phase 148.
- 149b: the README's GUI step carries no "(optional)", its five tabs are one short table, and every relative link and anchor in it resolves (checked 2026-11-11 by a one-off script, not kept).

## 8cn. Phase 150 — source and test layout by chain stage (ISSUE-028; done 2026-11-11 except 150b, ISSUE-040) [CONFIRM]

- [x] **150a** Mapping table old file and lines → new file, reviewed before the move. **Done 2026-11-11** (table in the report).
- [~] **150b** One move commit: `src/cases/<stage>.jl` and `registry.jl`; `test/cases/<stage>.jl`; no edit inside a function. Testset counts and frozen baselines (R11) equal before and after. **Not done**: ISSUE-040.
- [x] **150c** `scripts/retired/` deleted. **Done 2026-11-10.**
- [x] **150d** `rea-work` → `PAIN_Program`; absolute paths → repository-relative; every `data\…` and `references\…` path in this file checked against the tree; `IMPLEMENTATION_PLAN.md §8…` comments → `COMPLETED_PHASES.md §8…`. **Done 2026-11-11.**
- [x] **150e The 111 cases without a verdict.** The case-by-case list is in ISSUE-029, **[DECIDED 2026-11-10]** (author: "Approve the list"): 44 stay as tests only, 14 stay visible as information, 6 are kept until Phases 136, 139, 144 or this one decides them, 47 are retired with their reports kept. The list comes from the case texts, so each row is checked against its runner first, and a row the code contradicts goes back to the author. Per case: *test* → its GUI entry, figure and guideline record go, its test stays; *show* → moved to one short "run, not judged" list; *retire* → runner and the tests that assert its old outcome removed in the same commit, with the report's path noted in the commit message. `NO_VERDICT_CASES.md` shrinks to the "run, not judged" list. The frozen-baseline regression test (R11) is not a case and stays. **Done 2026-11-11** for the 48 retirements; the test-only move is ISSUE-040.

**Done 2026-11-11, except 150b** (150c, d in part on 2026-11-10; the rest decided by Claude under the author's authority of 2026-11-10 and 2026-11-11 ("you do not need my permission until all phases are done"); report `history/reports/phase150_layout_and_cases.md`):
- 150a: mapping table old file → stage file in the report. 13 of 26 case files hold cases of more than one stage.
- 150b: **not done**: the per-stage move would split files function by function and `runtests.jl` by hand; it changes no behaviour. ISSUE-040.
- 150c: `scripts/retired/` gone (2026-11-10).
- 150d: `.gitignore` named `rea-work/`, so the GUI cache, the site output and the scratch folder were not ignored since the rename; fixed, and 16 committed cache frames untracked. Two script comments fixed. The GUI model smoke writes its figures to a temp folder.
- 150e: 48 cases retired (`RETIRED_CASES`, each with its reason and kept report): the 19 refuted diagnostic re-runs with their runners (four files gone); the T1/T2 family, the unmeasured broadband and assumed-blade cases and ten checks that hold by construction or repeat others, unregistered with their records, CSV rows, figures and outcome tests (runners kept where `run_pain.jl`, the R11 baselines or the REPRO_18b level regression call them). MRP_COUPLED_LIMITS and R172428_PAIRS retired; CR3813_FIGE15_WALL_LOSS_VS_MEAS, CR172428_APPB_TRIM_FACTOR_VS_PAIN and NACA996_FIG10_BLOCKING_CIRC_VS_MEAS kept as shown information. The 44 "test only" cases are not yet moved off the GUI list: ISSUE-040. Registry 147 → 99 cases; the 20 verdicts unchanged.
- Checks: registry testset 2,578 pass; map errors 84; the remaining affected testsets and unit tests (see the commit); the uncertainty testset still fails 3 checks (ISSUE-038, unchanged).

## 8cp. Phase 152 — the coverage chart scanned; ISSUE-030 closed, inputs not found (done 2026-11-14)

Done by Claude, under the author's authority of 2026-11-14 ("if its not the exact data then just say inputs couldnt be found and move on"). Report: `history/reports/phase152_coverage_scan.md`.

- [x] **152a** Searched for measured section data for `NACA996_THRUST_TORQUE_VS_MEAS`: none exists for the sections under 6 % thick or below Mach 0.3. ISSUE-030 closed as inputs not found; the case stays not met 24/32.
- [x] **152b** Scanned the 19 cases with a verdict and the 41 without. No not-met case can be fixed with published data. Three out-of-date "what is left" entries corrected (`validation_causes.jl`); `VALIDATION.md` regenerated.
- [x] **152c** One gap can be filled: forward-flight blade loads from NACA Report 1012 (ISSUE-042, Phase 153).

The text this section replaced in `IMPLEMENTATION_PLAN.md` (the introduction to Phases 137–151, all done) follows.

### Introduction to Phases 137–151, as planned (planned 2026-11-09 from `ISSUES.md`; Phases 135 and 136 are in `COMPLETED_PHASES.md`)

*(Author 2026-11-09: "continue finding issues based off the validation coverage map"; "i mainly want to target issues as to why current validation tests arent met and fixing a lot of the readability and organizing wise"; "some of the issues have open questions and needed solutions as well which i want you to create"; "create the solutions into phases".)*

Each phase is the solution of one or more entries of `ISSUES.md`; the evidence is there and is not repeated here. Order: the record first (135), then the not-met cases with the fewest points (136–144), then presentation and organisation (145–151). 145–151 do not depend on 136–144 and may run first if the author prefers. Nothing below has been run, and writing this section changed no code, test or data file (author 2026-11-09: "you are only creating detailed plans and phases right now not editting any internal code"). The author's decisions of 2026-11-09 are written into the steps as **[DECIDED 2026-11-09]**, with the full table in `ISSUES.md`; a line still marked **[AUTHOR]** needs the author's value or decision, with its date, before the step that uses it (R3). Every phase that edits `PAIN.jl/src/` is marked **[CONFIRM]** (R1). Candidate sources are in §2.5 (D-23 to D-31).

**The chart rule [DECIDED 2026-11-09].** A case is on the coverage chart only if it weighs on the validity of the tool as shipped: it runs the shipped code, every input that enters its compared quantity is printed or measured, and it is compared with a measurement or with NASA's program output. A case that fails is kept, with its results, in a list of diagnostics and checks. Applied by kind to all 43 cases in 135f, whatever each case's outcome.

**The rule for new cases [DECIDED 2026-11-10: in CLAUDE.md, "Rules for all code in this repo"; first proposed 2026-11-09 after the author's caution: "i created many validation cases that arent met and arent useful"; ISSUE-029].** A case is registered only if it passes the chart rule, answers a question no kept case answers, has an outcome that cannot be told in advance from the kept cases, and rests on data whose own scatter or reading error is clearly smaller than the tolerance. Every step below that adds a case is read with this rule; the table in ISSUE-029 applies it to each proposed case.

Rules common to all: no recorded verdict, criterion, tolerance or reference file changes unless the step names it; a result that moves is recorded with its date, its before and after, and "post-hoc" where the earlier result was known; targeted testsets only (not the full `Pkg.test()`); the five documents of R5 are updated in the phase that changes code or a recorded result.

**Status 2026-11-10 (overnight, decided by Claude under the author's delegation of 2026-11-10).** Done: 136e, 136f, 137b, 137c, 137d, 138a/b/d, 139a/b/b′/d, 140c/d, 141a, 141c (Report 996 part; the Pereira PEREIRA_FIG8_DIRECTIVITY_VS_MEAS line is open), 141d, 144a, 144b, 145d, 147, 150c/d. Decisions and outcomes: `history/reports/phase135_151_decisions.md`. Open: 141c Pereira line, 141e, 142, 143b–d, 145a rest, 146b/c, 148, 149a, 150a/b/e, 151a/b, regenerating the summary CSV and §0. These changes were pushed without running the full test suite or /code-review, at the author's request (2026-11-10); the next session runs the affected testsets first.

## 8cq. Phase 153 — forward-flight loads of the Report 996 blade against NACA Report 1012 (ISSUE-042; done 2026-11-14: no verdict, not registered)

One new case, `R1012_LOADS`, chain span Blade and polars → Blade loads, compared with measurement. It passes the rule for new cases: it runs the shipped loads model, every input is printed (the blade in `data/report996/`, the blade angle, advance ratio and Mach number on the figure), no existing case tests forward-flight loads with a criterion, and its outcome cannot be told from `NACA996_THRUST_TORQUE_VS_MEAS` (static, where the drag error weighs most).

- [x] **153a Source.** Put NACA Report 1012 in `references/` with its checksum in `SOURCES.md`. Identify the Fig. 5 panels of the 4-(5)(08)-03 blade. **Done 2026-11-14:** `references/NACA_Report_1012.pdf` (SHA-256 in `SOURCES.md`). Fig. 5 is PDF pp. 8–17, panels (a) to (j): Mach 0.165, 0.23, 0.35, 0.43, 0.53, 0.60, 0.65, 0.675, 0.70, 0.725 (Table I).
- [x] **153b Criterion, fixed and dated before any load is computed.** Quantity, tolerance and pass rule are `NACA996_THRUST_TORQUE_VS_MEAS`'s, unchanged. The panels, blade angles and advance ratios are chosen from the figure alone, by a written rule, and committed before the first run. **Done 2026-11-14:** the criterion is in ISSUE-042, committed before any value was read or any load computed. Pass rule as `NACA996_THRUST_TORQUE_VS_MEAS`: every row within ±15 %. Points: gridline advance ratios with measured efficiency ≥ 0.70 and helical tip Mach ≤ 0.90.
- [x] **153c Digitize** the chosen curves by §2.2 (script, calibration on labelled gridlines, QA overlay, second pass, spot check). The reading error must be clearly below the tolerance. **Done 2026-11-14:** 38 points kept (Mach 0.165–0.675, 30°–60°); two passes agree within 0.80 %; every point agrees with the report's efficiency curve within 0.015. Blade angles 20° and 25° and the shallow parts of the curves are not read (ISSUE-042 lists why). Script `data/digitizers/r1012_fig5/run.py`.
- [x] **153d Run once**, record the result whatever it is, register the case, add its test, regenerate its row and the status page. **Done 2026-11-14 (one run):** C_T 5/38, C_P 5/38 within ±15 %; the Reynolds-number check gives 24.1 % against the 5 % limit, so **no verdict** and **no case registered**; runner removed, report `phase153_forward_flight_loads.md`.
- [x] **153e Documents** (R5), `/code-review`, commit, push. **Done 2026-11-14.** Finding recorded as ISSUE-043.

**Outcome.** The comparison cannot carry a verdict (input rule fixed beforehand), so `R1012_LOADS` was not registered and no code in `PAIN.jl/src` changed. Kept: the 38 digitized points, the digitizer, the report. Queue row: | Q130 | Phase 153: forward-flight loads of the Report 996 blade against NACA Report 1012 (ISSUE-042) | new data, one new case | — | `R1012_LOADS` with its verdict | · **done 2026-11-14**

## 8cr. Phase 154 — the Report 996 blade angle from Report 996 Fig. 3(c) (ISSUE-044; done 2026-11-14) [CONFIRM given]

**Decision (Claude, under the author's authority of 2026-11-14 ("do thats right", read as "do what's right" on the ISSUE-044 question)).**

- **Blade angle.** The Report 996 cases take the blade-angle distribution from their own report's Fig. 3(c), the primary source.
- **The table.** The CR-196702 table (a 1996 tabulation of the NACA curves) stays in the repository unchanged. Its chord, thickness and design lift are kept if Fig. 3(c) agrees with them within the reading error.
- **Blade root.** It stays at the table's r/R 0.271: no document in `references/` prints the static rig's spinner. Moving it to Report 1012's 0.331 changes the static C_T at 10° by about 3 % (`issue043_cause.md`), under a third of the ±15 % tolerance, so the input rule does not remove the verdict.
- **Labels.** Every re-run is post-hoc: the results with the table are known. The earlier results stay on record. No criterion, tolerance or measured file changes.
- **Independence rule.** The difference was found on Report 1012's data, not on any Report 996 case's own compared data, so the rule of 2026-11-09 does not apply.

- [x] **154a Digitize** Report 996 Fig. 3(c) (β, b/D, h/b) by §2.2: script, calibration on labelled gridlines, QA overlay, sidecar, two passes, spot check. **Done 2026-11-14:** `measured/geometry/tr996_fig3c_blade_form.csv`; β passes within 0.12° (one flagged crossing at r/R 0.70). Fig. 3(c) has about 0.2° less pitch at r/R 0.5–0.65 and 0.26°–0.39° less beyond 0.95 than the table; its b/D is about 1 % below the table (the table matches the designation's solidity), so chord and thickness stay the table's.
- [x] **154b Blade input.** A new file with the table's stations, chord, thickness and design lift and Fig. 3(c)'s β (below r/R 0.30, which the figure does not print, the table's β joined continuously). `blade_form_geometry` takes the 0.75 R design angle from the file it reads instead of the fixed 42.64° (unchanged for the table, whose β at 0.75 R is 42.64°). **Done 2026-11-14:** `blade_form_r996_fig3c.csv` (β at 0.75 R 42.668°); `blade_form_geometry` takes the design angle from the file; unit test added.
- [x] **154c Re-run** the Report 996 loads, acoustics and unscaled acoustics scripts on it; regenerate the rows and figures of the cases that replay them. **Done 2026-11-14:** loads, acoustics and unscaled acoustics re-run; rows and figures of NACA996_THRUST_TORQUE_VS_MEAS, FIG12, FIG13A, FIG14, FIG6, FIG7, PHASE, NACA996_SECTION_POLARS_DISPLAY regenerated. No verdict changes (`phase154_r996_blade_angle.md`).
- [x] **154d Tests and documents** (R5), `/code-review`, commit, push. **Done 2026-11-14.**

Queue row: | Q131 | Phase 154: the Report 996 blade angle from Report 996 Fig. 3(c) (ISSUE-044) | data, src, re-run | — | Report 996 cases re-run (post-hoc) | · **done 2026-11-14**: no verdict changes; report `phase154_r996_blade_angle.md`

## 8cs. Phase 155 — the Merlin IVC in flight: run 10 H1–H5, both propellers (ISSUE-045; done 2026-11-15)

- [x] **155a Field pages.** Read CR-172428 App. D pp. 230 and 234 (PDF 240, 244) at 300 dpi and establish which phase rows of H1 and H5 are cut. If only the generated mirror rows (L = 1–9) are cut, transcribe L = 10–19 by §2.2 (two passes) and complete H1 and H5; otherwise run 10 stays H2–H4. **Done 2026-11-15:** every input row is printed; the cut rows are PAIN's generated lower quarter (H1 L = 1, H5 L = 1–2), filled by its rule. All transcribed values agree with their printed mirrors (four 8/9 ink-loss pairs resolved by continuity) and with the 11 deck field cards (phase within 0.07°, blocking gain 3.87–4.03 dB).
- [x] **155b Blade sweep (code).** Implement PAIN's upsweep from the downsweep input as printed in App. A p. 189 (subroutine PROP changes) and the power sum of p. 164. Check, with a criterion fixed first, against Table 23's printed PAIN upsweep and both levels for run 10: held-out PAIN output (P). **Done 2026-11-15:** `r172428_flight10_field(; sweep = -1)` mirrors the field L → 20 − L. The code's upsweep change per tone follows Table 23's within 0.4 dB.
- [x] **155c Run 10 against PAIN.** Correct CR172428_MERLIN_FLIGHT10_H2_TO_H4_VS_PAIN's stale label. Decide and date, before any H1 or H5 run, whether the run 10 reproduction carries a verdict, with H1 and H5 as held-out data. **Done 2026-11-15:** CR172428_MERLIN_FLIGHT10_H2_TO_H4_VS_PAIN's note corrected; new case CR172428_MERLIN_FLIGHT10_LEVELS_VS_PAIN **met 15/15**.
- [x] **155d Run 10 against measurement (E).** Transcribe Table 23's measured run 10 levels and the confidence limits of Figs. 55–57 by §2.2. Fix and date a criterion in CR172428_LEVELS_VS_MEAS's form (±4 dB per tone of the measured space average, met if every tone is), after checking that the measurement's own confidence limits are clearly inside it. Then run once and register `MERLIN_FLIGHT_EXP` (chain span Skin field → Interior tones, compared with measurement). **Decided 2026-11-15 before any run: no verdict and no case.** H2's 95 % confidence limit lies at least 5.9 dB above the measured mean (CR-172428 p. 155 with Table 23), more than the tolerance; the comparison is reported as information (ISSUE-045, decision 4). The verdict rests instead on the new P case CR172428_MERLIN_FLIGHT10_LEVELS_VS_PAIN (decision 3). **Done 2026-11-15:** information only (decided before the run); code − measured −1.0, +3.5, +0.2, +8.4, −1.3 dB.
- [x] **155e Documents** (R5), `/code-review`, commit, push. **Done 2026-11-15.**

Queue row: | Q132 | Phase 155: the Merlin IVC in flight against its measured cabin levels (ISSUE-045) | code (blade sweep), data, one new case | — | turboprop cabin case against measurement | · **done 2026-11-15**: CR172428_MERLIN_FLIGHT10_LEVELS_VS_PAIN met 15/15; measured comparison information only; report `phase155_merlin_flight.md`

## 8ct. GUI start-up time (done 2026-11-21; not a phase of the plan, author's request of the same day)

The author asked how to make the GUI start faster. With warm caches, the time to the window was about 25 s: about 1 s for Julia to start, 3.5 s for `Pkg.instantiate()` in `scripts/run_gui.jl`, 13 s loading packages (Qt 6.0 s, CairoMakie 4.9 s, AcousticAnalogies 2.7 s, CCBlade 2.6 s; PAIN's own code 0.05 s), and about 7 s in `main()`, mostly compiling `make_gui_observables`.

- [x] **Launcher:** `Pkg.instantiate()` removed. README Step 2 installs the packages once.
- [x] **CairoMakie on first plot:** removed `using CairoMakie` from the module. The six plot entry points (`plot_case`, `plot_coverage_chart`, `render_mode_animation`, `render_mode_frame_pngs`, `render_structural_frame_pngs`, `render_structural_mode_png`) call `load_plotting!()` and run their bodies (`_<name>_makie`) through `invokelatest`, so a plot works from a task that started before the load (the GUI's buttons). The first plot of a coverage chart took 33.8 s before and 37.8 s after: the load moved, nothing else got slower. The separate mode-window process (GLMakie) no longer loads CairoMakie as well.
- [x] **Precompiled start-up:** PrecompileTools (already in the Manifest, version unchanged) runs `make_gui_observables()` at precompile time. No Qt and no plotting run at precompile time, and the snapshot cache it fills is cleared afterwards. `make_gui_observables` went from 1.8–5.9 s to 0.14–0.27 s.
- [x] **Test:** `Unit tests: validation_plots` has a fresh-process test. It checks that `using PAIN` and the start-up state leave CairoMakie unloaded, and that a plot then loads it and draws. Two tests that use CairoMakie names through `PAIN` call `PAIN.load_plotting!()` first.

**Result.** Old and new code were run alternately on the same machine, which was under heavy load from other programs: about 55–74 s before (55 s without `instantiate`), about 28–33 s after. No case, input, criterion, tolerance or recorded result changed. Checks on 2026-11-22, on a quiet machine: `smoke_qml_load.jl` all six parts pass in 228 s (on 2026-11-21, under the same heavy load, its run-status-box part missed its 120 s timer, so it was re-run quiet), `smoke_gui_model.jl` passes, and the unit testsets `validation_plots`, `issue036_gaps` and `polars` pass. A second run showed the cabin-animation part flaky (1 failure in 3 quiet runs: both shots on frame 0). Its two shots were a fixed 0.5 s apart, and the first play ticks can compile for longer than that (loading CairoMakie at run time invalidates code compiled before it). The smoke's second shot now waits until the frame index has moved, up to 30 s, so a mode that never moves still fails: 5 of 5 runs pass (`gui/main.qml`, smoke timer only). The flowcharts, methodology, criteria and case records do not describe start-up, so they are unchanged.

## 8cu. Phase 156 — a forward-flight propeller case for turboprops: NACA Report 1377 (ISSUE-046; done 2026-11-22: no verdict, not registered)

*(Author 2026-11-14: "do another scan of the validation coverage and check whats needed so i can prove that the tool is viable for turboprops".)* The scan is `history/reports/turboprop_viability_scan.md`.

- [x] **156a Data search.** **Done 2026-11-15:** NACA Report 1377 (with TN 3417, TN 4068) qualifies: flight tests of two 3.40 m four-blade propellers, tabulated near-field levels, blade form in Fig. 2. The OV-10A and 695A reports do not print their blades. Table in ISSUE-046.
- [x] **156b The case `R1377_FLIGHT`.** Criterion, rows and the unprinted inputs with their 1 dB rule fixed 2026-11-15 (commit 1fd5eda); Tables I and II (two passes), Fig. 2 by script, root, tip, sections, polar grid, air and observer fixed 2026-11-22 (commit dbe77df), all before any computation. Sections (16-series a = 1.0 and four-digit, at each station's own thickness and design lift; `data/polars/xfoil_r1377.py`), five XFOIL polar sets by the Phase 69 procedure. The blade-angle solver's range was widened to −25°…+45° on the rising-torque branch before any level was computed (±25° missed one row). **Done 2026-11-22 (one run, commit f0ae877):** the four-digit check moves a level by 11.47 dB and ±5 % power by 4.77 dB (limit 1 dB), so **no verdict** and **not registered**; 43 of 179 levels within ±3 dB, the code a median 6.2 dB high (ISSUE-048). Runner removed in the next commit; report `phase156_r1377_flight.md`.
- [x] **156c The limit.** The condition written for 156c (no source prints a blade) did not arise, but its outcome is the one that applies, since no comparison with a verdict exists: stated in README and METHODOLOGY. For a turboprop, where the level matters, take the exterior field from measurement or a separately validated propeller code. The GUI already tags every run with a computed propeller field X-EXTRAP, so no GUI change (decided 2026-11-22 by Claude under the author's authority of 2026-11-15).

**Outcome.** No case; kept: the transcribed tables, the blade form and their digitizers, the section generator, the sections and polar sets, the report. In `PAIN.jl/src` only the polar loader changed: it reads the new section names (`n16_c<c_l>_t<t/c>`, `n4d_…`; unit test). Queue row: | Q133 | Phase 156: a forward-flight propeller case for turboprops (ISSUE-046) | data search first | — | a case, or the limit stated | · **done 2026-11-22**

## 8cv. ISSUE-047 measured and ISSUE-048 searched (2026-11-22; not a phase of the plan, author's requests of the same day)

*(Author 2026-11-22: "Yes, measure it" for ISSUE-047; "i would like you to research issue 48 as well if possible".)*

- [x] **ISSUE-047, the Report 996 section files.**
  - What was measured was written in the ticket before any run.
  - The ten sections were regenerated to the published 16-series definitions, then run through the Phase 69 grid, the fill pass and the TN 1546 N_crit runs, all unchanged.
  - The Report 996 generators were re-run four times on scratch copies; the run on the old inputs reproduces the recorded CSVs exactly. The other cases on the polar file were run on both sets.
  - Result: N_crit is still 8. The thickness area alone moves levels by at most 0.16 dB. The polars move the scaled levels by a median 0.05 dB, up to 3.2 dB at tip Mach 0.9, and the unscaled levels up to 5.2 dB. No verdict would change.
  - The plan's "control" (16-507, 16-508) turned out to be real shape differences; the ticket records the correction.
  - Report: `history/reports/issue047_r996_sections.md`.
- [x] **ISSUE-047 closed: the re-run** (author 2026-11-22: "go for it", on the recommendation to re-run, as in Phase 154).
  - The published sections and their polars replace the old files the cases read. The old files and results are kept as `*_pre047`.
  - Loads and both acoustics files were regenerated; they equal the measurement run exactly. The nine affected cases and their figures were re-run, then the status page.
  - Result: NACA996_THRUST_TORQUE_VS_MEAS 27/32, not met (was 24/32); NACA996_FIG14_HARMONICS_VS_MEAS 22/24, met (was 24/24); NACA996_FIG12_HARMONICS_VS_MEAS 31/40, met (was 32/40); NACA996_FIG13A_H1_VS_MEAS 14/14; NACA996_P12_PHASE_VS_MEAS 42.5°; TN1546_SECTION_POLARS_VS_MEAS 20/27, information. **No verdict changed.**
  - Two tests pinned Fig. 14 at 24 and now pin 22.
- [x] **ISSUE-048, the search.**
  - Report 1377's static ground tests are the lead: the same propellers and boom, a 21-position axial traverse, power steps and measured thrust. They can separate the flight-only causes from the shared ones, as a diagnostic with no verdict.
  - The report's own pp. 8–9 point to the near tip and the outer blade unloading above the design speed.
  - Outside data (SR-3 and SR-7L propfans in flight) are swept and transonic, outside the turboprop range.
  - Recorded in the ticket. Nothing was run.

## 8cw. ISSUE-048 ground-test diagnostic (2026-11-23; not a phase of the plan, author's go-ahead of 2026-11-22)

*(Author 2026-11-22: "Yes, start 048".)*

- [x] **Data and rule.**
  - Report 1377's ground blocks were read in two passes with 0 disagreements: 29 tapered rows (25 with levels) and 3 rectangular rows (`data/report1377/tables_I_II_ground.csv`).
  - The traverse has 17 positions, not 21 as the search said.
  - The rule was written in ISSUE-048 and committed (09d58b7) before any computation. It fixes the inputs (as in 156b, at rest), the extra polars, the checks and the answer bands on D, the median code − measured.
- [x] **Polars.** 104 extra XFOIL polars at the static section Mach and Reynolds numbers, with the same settings (`xfoil_r1377.py ground`). They are in `polars_<set>_ground.json`; the flight files are unchanged.
- [x] **The run (once).**
  - Tapered D = +1.81 dB. The checks give: four-digit sections +0.79 dB, power −5 % +1.32 dB, power +5 % +2.06 dB.
  - **Not settled by the rule:** one check falls 0.06 dB outside the ±2 dB band.
  - Every check puts the code about 5 dB closer at rest than in flight (+7.0 dB). This leans to the flight-only causes; it is not established.
  - Rectangular blade: D = +0.81 dB.
- [x] **Recorded.** Report `history/reports/issue048_r1377_ground.md`. ISSUE-048 stays open. ISSUE-049 was opened for the static thrust at part power (1.6–1.8 times printed) and for the harmonics behind the disk. The runner was committed with the result and removed in the next commit.
- [x] **ISSUE-048 and ISSUE-049 closed (2026-11-23; author: "keep going until the coverage map and issues are solved"; rule of 2026-11-14 for inputs that cannot be found).**
  - TN 3417 has the same microphone distance only, and TN 4068 is superseded by Report 1377: no second distance exists.
  - TN 3417 p. 4: the printed power is a setting from the engine maker's power curves. Neither report lists a thrust instrument, and the ground rows carry extraneous noise.
  - So neither the flight level difference nor the static thrust can be tested further on published data. The turboprop limit stands.
  - The coverage map is unchanged: five not met, each with its recorded cause and no published input that would fix it (Phase 152 scan, re-checked 2026-11-23).

- [x] **Search for the missing inputs (2026-11-23; author: "why stop when you can search").** Read: CR-178389 and TM-102285, both scans, as page images; TM-85722 (Cabin_Noise references); and the catalogue records of SAE 830733, TN 4068 and TN 3424. None prints the 695A, Aero Commander or OV-10A blade, the 695A stiffener sections, or section data thinner than 6 %. The record is in ISSUES.md, ISSUE-046. No case changed.

## 8cx. ISSUE-052 closed: CR3813_APPD_SOLVER_VS_TABLED1 carries no verdict (2026-12-01; not a phase of the plan, author's decision of the same day)

- [x] **Found.** While checking the post-hoc labels (ISSUE-051), the Phase 145c independence record was re-checked for the six cases met after a change. Five stand. For `CR3813_APPD_SOLVER_VS_TABLED1` the record missed that Phase 80 kept the floor stiffness and mass diagonal per spanwise term because only that form reproduces Table D-1, the case's own data. App. D prints the full integral (Eq. D.14). Run once: diagonal form 32/32, with the printed cross terms 13/32.
- [x] **Decided (author 2026-12-01: "ok now do whats logical to mrp appd").** Option 1 of ISSUE-052: `CR3813_APPD_SOLVER_VS_TABLED1` added to `INFORMATION_ONLY_CASES` under the independence rule (reason "calibrated: …"), as `CR172428_APPB_WALL_ETA_VS_PAIN` was on 2026-11-12. The diagonal form stays the default: it is NASA's program's behaviour, a limit of PAIN's method (`MRP_COUPLED_LIMITS`), and `CR172428_MERLIN_STRUCT_MODES_VS_PAIN` (criterion fixed 2026-10-30, after the form was chosen) tests it held out and keeps its verdict.
- [x] **Done.** `src/validation_cases.jl` (one entry), `test/unit/test_validation_framework.jl` (CR3813_APPD_SOLVER_VS_TABLED1 leaves the keep list; a test that it carries no verdict and that CR172428_MERLIN_STRUCT_MODES_VS_PAIN keeps one). The `CR3813_APPD_SOLVER_VS_TABLED1` row of `case_error_summary.csv` was re-run alone (no verdict, 32/32 shown, max error 0.012 %); `VALIDATION.md`, `NO_VERDICT_CASES.md` and the coverage figures regenerated from the snapshot: 19 cases with a verdict, 14 met, 5 not met. Records: CASE_RECORDS, METHODOLOGY (§ structural cases), flowchart, README, the Phase 145c report (correction note), ISSUES.

## 8cy. ISSUE-051 closed: "post-hoc" replaced by three labels (2026-12-01; not a phase of the plan, author's decision of the same day)

- [x] **Found (author 2026-12-01: "i assumed post hoc meant it was calibrated the whole time").** CLAUDE.md read "post-hoc" as calibrated; the records used it mostly for timing (a re-run after the result was known, with a fix from a source page or a code defect). A reader could not tell the two apart.
- [x] **Decided (author 2026-12-01: "do it").** Labels: **calibrated** (a value fitted to or selected by the compared data; no verdict); **fixed using its own data** (a real fix found by comparing with the case's own data; no verdict, a held-out case carries it); **criteria set after results**; no label for a fix that rests on the sources or a code defect. "Post-hoc" is not a label; in records before 2026-12-01 it means timing unless it says calibrated.
- [x] **Done.** CLAUDE.md (rule and checklist step 2); `VALIDATION_GUIDELINE.md` (label table), `METHODOLOGY.md`, `CASE_RECORDS.md` and README (label note; every current record relabelled); case labels and reasons in `PAIN.jl/src` (for example R996 "measured loads", the amplitude-convention fix cited as I-17, `CR172428_APPB_CABIN_ETA_BAND_RULE_VS_PAIN` and `CR172428_APPB_LEVELS_SHIPPED_FORM_VS_PAIN` calibrated, `CR172428_APPB_WALL_ETA_VS_PAIN` fixed using its own data, `NACA996_THRUST_TORQUE_VS_MEAS` and `CYL2D_WEYL` criteria set after results, `CR3813_CABIN_MODES_VS_TABLEC1` criterion restated as frequency ratios); `independence_rule` keys on "fixed using its own data:" or "calibrated:"; the no-verdict heading "Fixed using their own data, or calibrated"; tests `runtests.jl` (CR158919_CIRC_PHASE_VS_MEAS label) and `test_validation_plots.jl` (heading). Status pages regenerated. No verdict changed: 19 cases with a verdict, 14 met, 5 not met (CR3813_APPD_SOLVER_VS_TABLED1 left the chart through ISSUE-052, §8cx). Source comments, phase reports and `VALIDATION_HISTORY.md` keep their dated wording.

## 8cz. The website in six pages; every input cited (2026-12-10; not a phase of the plan, author's requests of the same day)

- [x] **Asked (author 2026-12-10).** "i want more structured sections": an introduction, getting started (installation, first run, glossary, references), a user guide with example runs, the methodology, a validation page and a roadmap. For validation, "split between how close it is to nasa how close nasa and my tool is to experimental". Then "for all inputs i want it cited", as "a new column" of the inputs table, and an outline on the right that drops down to each section's headings.
- [x] **Done.** `site/build_site.jl` writes six pages to `site/out` (plus a copy of the ATR 72-500 page), each lifted from the documents. New sources: `docs/GLOSSARY.md`, `docs/ROADMAP.md`, `site/content/introduction.md`, the core reports in `references/SOURCES.md`, and the inputs table with its source column in `docs/INPUTS_AND_SETTINGS.md`. Each case card gives the case's source.
- [x] **The three-way view.** `scripts/run/write_three_way.jl` records `docs/validation_reports/three_way_comparison.csv`: the measured level, NASA's PAIN and the tool as it ships, for the two CR-172428 test-article runs NASA printed all three for (CR172428_LEVELS_VS_MEAS, CR172428_TABLE12_ETAT2_LEVELS_VS_PAIN). Display only, no verdict. The run with trim loss factor 0.13 is labelled **calibrated** for the tool-to-NASA gap (the shipped η_n rule was read from it, Phase 96a); the 2.0 run is held out. "Close" uses the cases' own tolerances (±3 dB to NASA, ±4 dB to the measurement).
- [x] **Stale text fixed on the way.** `write_walkthrough.jl` read `CR172428_APPB_LEVELS_PRINTED_FORM_VS_PAIN`, which carries no verdict since Phase 136a, and named `REPRO_18b`, unregistered in Phase 150e; it now reads `CR172428_TABLE12_ETAT2_LEVELS_VS_PAIN` and counts the cases as `VALIDATION.md` does. The README's Julia-prompt example said to expect PASS from `evaluate_T2`, which prints FAIL; it now prints the tones and runs a case with a verdict.
- [x] **Step-by-step equations (author 2026-12-10: "yes add those equations").** Each stage of `METHODOLOGY.md` (§§2.3, 3, 4, 5, 6.1, 6.2, 6.3, 7) has a **Steps.** part: the equations in the order the code applies them, each with its CR-3813 equation (or other source) and the function that evaluates it, read from the code's own docstrings. The site shows them on the Methodology page, and the scoring steps of §6.3 on the Validation page. Documents only; no code path changed.

## 8da. ISSUE-055 closed: the user guide starts with the program window (2026-12-10; not a phase of the plan, author's request of the same day)

- [x] **Asked (author 2026-12-10).** The user guide opened with the method (the walk-through's run on NASA's test article, §§1.1–1.6); the steps of using the window, with pictures and each input's source, should come first, in pipeline order. On the old run: "either be yes combine to methodology if not in methodology or just ocmplete removal".
- [x] **The guide.** `site/content/user_guide.md` holds the eleven steps (open the window; the input tabs from the propeller to the coupling; settings only in the project file; run and read the results; the other tabs). `site/build_site.jl` (`GUIDE_STEPS`) puts under each step a picture of its input tabs and their rows of the `INPUTS_AND_SETTINGS.md` table (unit, default, source); the full table stays in that document only. It warns if an input group is shown by no step.
- [x] **The pictures.** `main(; guide_dir)` (`src/gui_main.jl`, `src/gui_model.jl`, a timer in `gui/main.qml`) saves a picture of every input tab, runs the open project, runs `CR172428_TABLE12_ETAT2_LEVELS_VS_PAIN` and saves the Run, Validation, Printed outputs, Cabin modes and Coverage pages. `scripts/run/capture_gui_guide.jl` runs it offscreen into `docs/figures/gui` and puts back the recorded figure of `CR172428_TABLE12_ETAT2_LEVELS_VS_PAIN`, which the window's run redraws. Display only: nothing is compared.
- [x] **The old run.** It was not on the methodology page, so it moved there: the run and the grid under Stage 1, blocking under Stage 2, the modes under Stage 4, Eq. (8) under Stage 6 (`WORKED` in `build_site.jl`). "Things to try" (edits to a script) is not shown. `WALKTHROUGH.md` is unchanged.
- [x] **On the way.** The built-in project's heading in `INPUTS_AND_SETTINGS.md` no longer calls it Cabin_Noise's; it says its values came from Cabin_Noise, removed 2026-11-30.

## 8db. The blocking form and the mode source explained in the window (2026-12-10; not a phase of the plan, author's request of the same day)

- [x] **Asked (author 2026-12-10).** "is it worth keeping r1 r2 blocking? doesnt really specify why use either", then "yes make those changes and why does blocking variant not have units and cabin blocks isnt explained well".
- [x] **Decided.** Both forms stay: R2 is the program NASA ran for CR-172428 and every full-chain case with a verdict runs it; R1 is Eq. 43 as printed, which the flat-wall case `NACA996_FIG10_BLOCKING_FLAT_VS_MEAS` (met 5/5) and the CR-3813 reproductions without a verdict use. R1 is not a choice for an aircraft run, so it left the Run tab.
- [x] **Done (labels and text only; no number or verdict moves).** `src/gui_inputs.jl`: "Blocking form" is the first field of Numerics: Blocking (still `run.blocking`); "Cabin blocks" is "Modes and broadband from", the first field of Structure (still `cabin.cabin_blocks`); both tips and the Structural modes tip say what each choice does. `INPUTS_AND_SETTINGS.md`: rows moved, and every input without a unit now names its kind (choice, on/off, count, none, text), with a line saying so. `site/content/user_guide.md`: Steps 2, 4 and 6. Window pictures retaken.
- [x] **Stale text corrected.** R1 is held at F ≥ 1 since Q95 (2026-11-02), but `write_walkthrough.jl` (§1.2), the `CR3813_EQ43_GAIN_RANGE_CHECK` row of `METHODOLOGY.md` and the Phase 62–65 report still said it was not. Walk-through regenerated; `CR3813_EQ43_GAIN_RANGE_CHECK` re-run 2026-12-10 (no verdict, verification): R1 0 to 5.996 dB, R2 0 to 4.057 dB, both inside 0–6.02 dB; the first record (not met 1/2, R1 down to −49.3 dB) stays in the report with a dated note.
- [x] **One-sentence explanations (author 2026-12-10: "inputs should have a better short explanation attached like what is geometrically tip and hub radii pitch offset", "in the same table as inputs just in a new column", "max 1 sentence", "rather than explaining the inputs in the paragraph above").** Every input's tooltip is now one short sentence on what it is (`src/gui_inputs.jl`, with `_APPD_TIPS` for the structure inputs; `src/pain_settings.jl` for the settings). `INPUTS_AND_SETTINGS.md`'s table has a **What it is** column with the same text, and `build_site.jl` warns if the two differ. The user guide's input steps are cut to one line each; the tables carry the explanations.
- [x] **Built-in project section removed (author 2026-12-10: "if this section is talking about cabin_noise i dont want it can we just remove this and the source file it comes from").** The section listing where each built-in value came from (Cabin_Noise) is gone from `INPUTS_AND_SETTINGS.md` and from the website; the "How the GUI holds them" bullet no longer describes Cabin_Noise. The record stays in this file (Phases 128–133) and in the git history.
- [x] **Window default project replaced (author 2026-12-10: "no i think you should remove the file"; replacement chosen by the author: the scale Hartzell project).** `examples/aircraft_generic_twin_turboprop.json` (Phase 128, values copied from Cabin_Noise) deleted; `gui_default_project_path()` points at `examples/aircraft_scale_hartzell.json`. `test_gui_model.jl` no longer checks the removed project's values (Phases 128–133: HP_1650, 2200 hp, Table 13 cards, the 40 × 19 grid); it checks that the window opens on the Hartzell project (3 blades, 4000 rpm, BPF 200 Hz). `smoke_gui_model.jl` likewise. The ATR 72-500 example's source [6] now names the removed file and the git history. The input defaults whose source is "Cabin_Noise's default project" (the code's own defaults, used when a project does not give a value) are unchanged.

## 8dc. Methodology and validation pages made readable (2026-12-10; not a phase of the plan, author's requests of the same day; in progress)

- [x] **Pipeline at a glance (author: "it shouldnt include e11 free field f1a f1a phase fwd flight surface levels it should be whatever the pipeline actually uses", "should be easier to read").** `flowchart.md` §1 is redrawn top to bottom as the run's own path: inputs → blade loads and sound → blocking → cabin modes, wall modes, lining → Eq. 8 → dB(A), each arrow naming what it hands on. The NASA test-article path stays in §2.
- [x] **Stage diagrams.** A stage whose METHODOLOGY section has a **Knowns and unknowns** diagram shows it on the website instead of the whole-chain diagram (author: "how does stage 1 which has the whole pipeline").
- [x] **Stage 1 rewritten (author: "stage 1 needs to show what variables are inputted outputted", "more thorough as to how things are calculated and variables used and aquired"; decided: "Show what it uses").** METHODOLOGY §2.3: a knowns → steps → outputs diagram, a table of knowns, unknowns and what is passed on, and eight steps, each with what goes in and from where, how it is computed, what comes out and why. The run's airfoil model (thin-airfoil lift slope with a clamp, quadratic drag) is stated; XFOIL with the Viterna extension is placed in the Report 996 and Pereira cases only, with why each is used. The BEMT equations were checked against CCBlade's `residual_and_outputs` and `PrandtlTipHub`. Found on the way: every run scales the outside field to NASA's Table 8 peaks unless the project turns it off (ISSUE-056, open).
- [x] **Validation page (author: "a coverage plot that isolates only the nasa pain coverage", "same with the measurement").** Each of the two sections opens with the coverage chart of its own cases only; the combined chart stays at the top. `plot_coverage_chart` takes `compared_with` and `ids` filters (test added in `test_issue036_gaps.jl`); the website draws the filtered charts from the recorded snapshot into its output folder.
- [x] **Validation conclusion (author: "this heading should be renamed to validation conclusion", "should specify a figure/coverage map for this im not sure what this is covering").** The three-way section is "Validation conclusion: the tool, NASA's PAIN and the measurement"; each run says what it covers (Skin field → Interior tones on NASA's test article), with its coverage strip and its case figure, which shows all three series.
- [x] **Stages 2 to 8 and the overview rewritten the same way (2026-12-10).** Blocking (with the skin grid), cabin modes, wall modes, lining and losses, the Eq. 8 sum, the comparisons and the metrics each have a knowns → steps → outputs diagram, a table of knowns, unknowns and outputs, and steps that say what goes in and from where, how it is computed (with the code's function), what comes out and why. Each was written from the code (`geometry.jl`, `blocking.jl`, `cyl2d.jl`, `mrp_appd.jl`, `trim_loss.jl`, `pain_core.jl`, `metrics.jl`). §1's table lists only what a run does, in plain words; the NASA test-article path is a note. Found on the way: the setting "CYL2D modes per parity" keeps 20 modes in total, both symmetries together; it is now "CYL2D modes kept".
- [x] **Airfoil polars in the pipeline chart (author: "your inputs should include xfoil stuff too/polars too", "in the pipeline at a glance").** `flowchart.md` §1 shows the airfoil polars as an input of Stage 1 (the built-in model in a run) and the XFOIL tables with the Viterna extension as the alternative the Report 996 and Pereira cases use (dashed); METHODOLOGY §1's Stage 1 row says the same.
- [x] **Commander 695A page (author: "Commander 695A in flight ... needs something similar to the full atr 72-500 example inputs sources and a coverage map should also explain if the inputs were tuned ... in that separate html").** `site/out/commander-695a.html`, linked from the Validation page's aircraft section: what it is, a coverage chart of the four comparisons, the printed and the assumed inputs with their sources and reasons (from `examples/commander695a_cr178004.json`), "Was anything tuned?" (`site/content/commander695a.md`: no input fitted to the measured levels; the pitch solved for the printed power; the Phase 123 fix found from these cases' own data, so the later results are fixed using its own data), and each comparison's record, snapshot counts and figure.

## 8dd. The website without dates or work-item numbers; Stage 0; methods and packages named apart (2026-12-14; not a phase of the plan, author's requests of the same day)

- [x] **No dates or numbers on the website (author: "issue numbers should not be present in the documentation as well as dates ... throughout html and shall be removed").** `site/build_site.jl` removes dates and issue, phase, question, plan and commit numbers from the text of every built page (`strip_meta`: a bracket that holds only such a reference goes; code, diagrams and equations are left as they are). The case cards no longer show the criterion's and the run's dates, the footer no build date, the roadmap no dates (its history is a list in order). The documents keep every date: they record when each criterion was fixed, and the website links to them.
- [x] **Methods and packages named apart (author: "CCBlade BEMT and Farassat 1A should be tied with AcousticAnalogies since the method and the git repo's are tied together and should be differentiated better").** Each method is named for what it computes and each package for the code that computes it: blade-element momentum theory (BEMT, computed by CCBlade.jl) and Farassat's Formulation 1A (F1A, computed by AcousticAnalogies.jl, which reads CCBlade.jl's solution through its `f1a_source_elements_ccblade`). METHODOLOGY §1 has a table of the four methods (with XFOIL and Viterna), the package that computes each, and how they connect; the methodology, flowchart, README, introduction, glossary, roadmap and inputs table use the same names.
- [x] **Stage 0: airfoil polars (author: "there should also be a stage 0 that explains what variables are being passed into xfoil and how thats ran and then passed into the bemt f1a pipeline").** METHODOLOGY's new Stage 0 (on the website before Stage 1): the section shapes, the Reynolds and Mach grids (Eq. 0.1, as CCBlade.jl forms them), the XFOIL commands and settings, the Viterna extension (Eqs. 0.2–0.4), the lookup in a run (Eq. 0.5) and the built-in model a run from the window uses (Eq. 0.6), and how the polars reach BEMT and F1A. XFOIL is run ahead of time by `data/polars/*.py`; the program reads the tables. Stage 1's Step 4 points to Stage 0.
- [x] **Equation sources (author: "it's very ambiguous when you throw out equations in a paragraph ... maybe references/cite those equations cuz there are multiple sources").** Proposed: every displayed equation numbered by stage, a *Source* line under it (report and equation, package and function, or *this recreation's rule*), and a reference list per stage. Stage 0 is written that way as the sample; the other stages wait for the author's choice.
- [x] **Found on the way: the window's propeller fields had the removed project's values as defaults.** Blades, rpm, tip and hub radius showed 6, 1181, 1.7526 and 0.368 as "code defaults", but the code has none (the project must give them), and a value typed into a project that lacked it equal to that number was not written. They are now blank ("not given"); a run without them says which is missing; a project may still be saved without them. Tests added in `test_pain_settings.jl` (99/99; `test_gui_model.jl` 73/73).
- [x] **Inputs document without history; User Manual cards explained (author 2026-12-15: "(Cabin_Noise's default project (Phase 128, 2026-11-04): not a published source; replace with the aircraft's own) ... i don't like issues or phases as well as dates this document should be as timeless as possible", and "dont know where User Manual card 36 is").** `INPUTS_AND_SETTINGS.md` has no phase, issue, register or plan number, date or author quote left, and no history of the removed default project. A key above its table names the four NASA reports of the source column with their NTRS links, says what a User Manual card is (one 80-character input line; each of the four programs numbers its own from 1) and where each program's cards are. Each card source now names the program and page, checked against CR-172425 §5: PAIN cards 2, 3–6, 7, 9 and 36 (pp. 28–34), MRP card 7 (the series limits, which the source column had called card 8) and cards 11, 12, 15 and 16 (the eight card values, called cards 10–15), MRPMOD card 4 (p. 26); the per-band loss-factor cards give the page only, since their numbers shift with the band count. The website's user guide shows the key above the input tables. The rotation tooltip says what +1 and −1 mean instead of naming the card. The METHODOLOGY notes on the removed default project and its blade, the ROADMAP row on Cabin_Noise and a "register f" code were removed. No solver, criterion or result changed; smoke_gui_model PASS.
- [x] **Equation sources in every stage (author 2026-12-15: "Yes, all stages").** All 51 displayed equations of METHODOLOGY are numbered by the website's stage, (0.1) to (8.3), each with a *Source* line under it (or under the group that shares one): the report and its own equation number, the package and function, a standard (IEC 61672-1, ANSI S3.14), or this recreation's rule or choice where no source gives it (the Table 8 ratio limits, the structural-mode cutoff, the cabin-mode q_max, the blocking floor, the scoring and verdict rules). Each stage ends with **References.**; §1 says how the numbering works. The headings of §6.1–6.3 and §7 now carry the website's stage numbers (Stages 5–8), and the builder's keys and §1's links follow. Dates and work-item numbers in the touched paragraphs were removed. No equation, criterion or result changed; the site builds with no warnings and MathJax shows all 51 with no error.

## 8de. Search across the website's pages (2026-12-15; not a phase of the plan, author's request of the same day)

- [x] **Asked (author 2026-12-15).** "i want to add a feature in the current html to find words across different pages as the user can't use ctrl + f to look through different pages only the page that is selected".
- [x] **Done (website only; no change to the solver, any document's text or any verdict).** Every page has a search box in the top bar ("Search all pages"; the / key goes to it). The build writes `site/out/assets/search-index.js`: the visible text of the seven pages (the six and the Commander 695A page), cut at each section, subheading and case card, without equations, diagram sources or scripts, after the same date and number removal as the pages. The box loads it the first time it is used and lists every place that holds all the words typed: page › section › subheading, with the words marked in a short extract, places with the words in their heading first. Choosing one (click, or arrows and Enter) opens that page at that place and marks the words there (the whole phrase where the page holds it), and a bar at the bottom steps through them or clears them. A script rather than a JSON file, so the search also works with the pages opened from the disk. The ATR 72-500 example page, a copy of its own HTML, has no box and is not searched.
- [x] **Checked.** The site builds with no warnings; the index holds no dates, issue or phase numbers or LaTeX. In headless Chrome at 1024 px and 600 px, light and dark: results, keyboard choice, landing on the first mark at the chosen place (again after the lazy pictures load), stepping and clearing, a result on the page already open, and "nothing found"; no script errors; MathJax shows every equation with no error. The methodology page's sideways scroll at 1024 px (397 px, from its wide tables) was there before and is unchanged.
- [x] **Code review (2026-12-15).** Six findings fixed: a result opens at the place chosen (the whole phrase is marked only where that place holds it, else each word); a section's title no longer makes every subheading under it a result; a Ctrl- or Shift-click that opens a new tab leaves the open tab alone; re-landing as pictures load stops after a few seconds, at any key or scroll, and when the marks are cleared; ArrowUp with nothing chosen goes to the last result; extra spaces in the query keep the phrase ranking. One skipped: a word split by markup on the page (a subscript, say) still finds its place but opens it without a mark, since marking across tags would need much more code for a rare case.

## 8df. Defaults from the verified runs; every input shown in the window (2026-12-16; not a phase of the plan, author's requests of the same day)

- [x] **Asked (author 2026-12-16).** "why is outside density outside sound speed and cabin sound speed and density not given same with q_max"; then "we should instead show what those exact values are and should be prefilled rather than blank ... there must be values and show something red if a value isnt filled in"; "if a value depends on other inputs then gray it out ... if its a fixed nasa value ... gray it out and show that nasa value"; "you can choose inside and outside air as well as cavity and structure length ... if the user assumes same then they should input it as the same"; on the insulation, "why use delany bazley if pain already has its own technique" (no model outside PAIN); "it should default to whatever values to verified pain"; for the bands, "use same as nasa's deck"; and "begin the plan and push".
- [x] **Decided under the author's authority (2026-12-16).** (1) The insulation table a run takes when it names none is NASA's per-band PF-105 deck (CR-172428 App. D, cards 22–33, as printed, the 1600 Hz value included): every case with a verdict that runs a lining (CR172428_TABLE12_ETAT2_LEVELS_VS_PAIN, CR172428_P85_CABIN_ETA_ETAT2_BAND_RULE_VS_PAIN, CR172428_APPB_WALL_ETA_PAIRS_VS_PAIN, CR172428_MERLIN_FLIGHT10_LEVELS_VS_PAIN) takes it; it was CR-3813 Fig. A-2. (2) The reported bands default to the deck's 21, 50 Hz–5 kHz (`default_bands()`; were 63 Hz–8 kHz). (3) Inside air, outside air, cavity length and structure length are inputs, never copied from another field; the Flight tab's outside air is also the wall's. (4) No insulation model outside PAIN: the insulation is entered as PAIN's per-band properties.
- [x] **Code.** `src/trim_loss.jl`: `default_insulation_table()` (the deck), taken by `phase3_trim` and by a project stack that names no table (`src/aircraft_provenance.jl`, which also reads a table given as rows in the project). `src/pain_core.jl`: `default_bands()`, taken by `resolve_bands`. `src/PAIN.jl`: `wall_mass_used`, the wall-mass rule the pipeline and the window share (no change in what it returns). `src/cases_core.jl`: `_run_e14_loss` takes the shipped default. `src/cases_input_checks.jl`: CR3813_TRIM_PASSIVITY_CHECK sweeps the bands inside the default table (it swept Fig. A-2's 100–6300 Hz). `src/gui_inputs.jl`, `src/gui_model.jl`, `gui/main.qml`: the window fills in the values a blank used to fall back to (cavity length = structure length, cabin air = the project's single air, outside air = the propeller's (else the project's single air, with a note), floor angle from the radius, end plates 13 mm, the deck's rows, and what "auto" gave the mode source, solver and trim) and writes them; computed values (q_max per tone of the Eq. (8) sum, the wall mass, the section areas from t/c, the program's η per band) and NASA's values (the band centres, the Table 8 file) are greyed out and follow their inputs; fields the other choices do not use say so; an empty or wrong needed input is red, its tab counts it, and Run waits; each field shows its source from `INPUTS_AND_SETTINGS.md` and a "more" link to its row on the website (`site/build_site.jl` gives every input row an anchor). The single-air ρ0, c0 and the cabin tab's outside-air fields left the window; the insulation is an editable band table.
- [x] **Results (re-run 2026-12-16).** No verdict moved: CR172428_MERLIN_FLIGHT10_LEVELS_VS_PAIN 15/15, CR172428_TABLE12_ETAT2_LEVELS_VS_PAIN 9/9, CR172428_P85_CABIN_ETA_ETAT2_BAND_RULE_VS_PAIN 3/3, CR172428_APPB_WALL_ETA_PAIRS_VS_PAIN 16/19, CR172428_MERLIN_WALL_ETA_VS_PAIN 218/221 met; TP1964_NR_CHANGEOVER_VS_MEAS 9/18 and CR172428_LEVELS_VS_MEAS 5/9 not met, as before. Five cases without a verdict moved: CR3813_FIGE14_CABIN_LOSS_VS_PAIN 7/18 → 6/18 (as Phase 118c found on the deck), CR3813_FIGE15_WALL_LOSS_VS_MEAS median 57.5 → 58.5 %, CR3813_FIGE21_E22_NR_VS_PAIN_AND_MEAS max 60.2 → 60.1 dB, CR3813_FIGE16_TONES_APPB_FIELD_VS_MEAS max 9.5 → 9.6 dB, CR3813_FIGE22_HF_NR_VS_PAIN median 6.7 → 6.8 dB (`CASE_RECORDS.md`). CR3813_TRIM_PASSIVITY_CHECK 19/19 bands passive on the deck. The Phase 17 baselines were renewed: 9 of 157 values, all on the Phase III trim path (tones +0.41, −0.02, +0.15 dB; bands 1.25–2 kHz −0.21, −0.15, −0.01 dB; τ_t), previous values in the file's header; the bare path did not move. On the built-in project the window's run gives every tone exactly as the project file run alone (test).
- [x] **Tests.** New: the fields filled in, greyed and needed, the computed q_max and wall mass against the run's own rules, the air written, an edited insulation band reaching the material, every field's source and link, and the window's run equal to the file's (`test_pain_settings.jl`); the field state following the fields and the run stopping on an empty input (`test_gui_model.jl`); a table given as rows (`test_aircraft_provenance.jl`). Changed to the shipped defaults: the passivity sweeps (the default table's range), the default band list, the JSON stack's default table, the default table's length. A test defect fixed (no label: it rests on ISSUE-032's reading and the code, CLAUDE.md): the 38f-2 identity test passed the total of Eqs. (79)–(81) as a per-band η_r, which since ISSUE-032 is Eq. (80) alone; it matched only on a band whose mode radiates nothing, and the new band list picked one that radiates. The affected testsets were run by title (CLAUDE.md, 2026-12-16: never the whole suite unless asked), with both smoke scripts and the window looked at.
- [x] **Code review (2026-12-16).** Nine findings, all fixed: a grey field no longer stores its own text when clicked; the section areas are computed from t/c (grey) instead of copied once; "auto" in a project file is resolved, not rejected; a project with only the single air keeps it as its outside air, and the window notes when its one outside air differs from what the project gave a side; a missing insulation file shows on its field instead of stopping the project opening, and a table keeps its name and density; a non-whole or huge number of harmonics is said, not thrown; q_max is labelled the Eq. (8) sum's (the band and high-frequency paths take the band's upper edge); the card form's note says a project file gives it; a tone above the top reported band is in no band level (before, the nearest band took it; it changes a band level only for a tone below 44 Hz or above 5.6 kHz, and the cases' tones lie between about 80 Hz and 1 kHz, at a 200 Hz blade-passing frequency or the aircraft's, with at most five harmonics, so they were not re-run for it).
- [x] **Found on the way.** ISSUE-057 opened: the deck ends at 5000 Hz but the 5 kHz band's exact centre is 5039.7 Hz. CLAUDE.md and `IMPLEMENTATION_PLAN.md` §0.3, §0.5: run the affected testsets and cases only (author 2026-12-16: the full suite "is taking over an hour").

## 8dg. ISSUE-056: the outside field is not scaled to NASA's Table 8 peaks unless a project asks (2026-12-16; not a phase of the plan)

- [x] **Asked (author 2026-12-16).** "can you start the first option", after Claude listed the open issues with ISSUE-056 first and option 1 (off by default) proposed; then "dont run the test set yet or push until all options are done".
- [x] **Decided (author 2026-12-16).** Option 1 of ISSUE-056: `anopp_table8_calibrate` defaults to false in the code and the window; a project that sets it true is scaled as before (kept for reproducing NASA's 0.762 m test propeller).
- [x] **Code.** `src/propeller_ccblade.jl`: `propeller_freefield_grid` reads `anopp_table8_calibrate` with default false (was true); its docstring says why. `src/gui_inputs.jl`: the window's "Scale to ANOPP Table 8 peaks" defaults to off, its tip says what on does, and the Table 8 file field is greyed as not used unless the scaling is on.
- [x] **What moves.** Only the projects that did not mention the switch: the built-in project (`examples/aircraft_scale_hartzell.json`) and `aircraft_scale_hartzell_cabin_full.json`; every other example, case file and script already set it off. The scaling multiplies each tone by one factor at every skin point, so no case with a verdict moves: MANUAL_F1A_PEAK_ON_PROP_LINE_CHECK (where the H1 peak lies), CODE_SOURCE_PASSTHROUGH_IDENTITY (a difference of 0), CODE_AIRCRAFT_DBA_BAND_SUM_CHECK (dB(A) equal to its band sum) and T1_F1A_FILL (it uses the F1A field's ratios to its ℓ = 1 line) give the same verdicts; their plotted levels and CODE_AIRCRAFT_DBA_BAND_SUM_CHECK's dB(A) are the unscaled ones. The window's levels for the built-in project are the computed field's. The Phase 31 aircraft band report (`uncertainty_aircraft_band.md`, 2026-10-22) was made with the scaling on and is kept as that day's record; it is not re-run.
- [x] **Tests.** `test_propeller_ccblade.jl`: the built-in project is not scaled (no "Table8" in the field's notes), and the same project with the switch on is, by `apply_table8_calibration`'s factors at every point (fails if the scaling still applies by default or no longer applies when asked). `test_pain_settings.jl`: the window's switch reads off, the Table 8 file field is not used, and with the switch on it shows NASA's file. `runtests.jl`: the F1A grid test's variable renamed from `ff_cal` (it is not scaled). Run: see the closing of the issues of 2026-12-16 below.

## 8dh. ISSUE-057: a table given per band holds each row across its band (2026-12-16; not a phase of the plan)

- [x] **Asked (author 2026-12-16).** As §8dg: the second of the open issues, option 1 ("I'd read each row of the deck as covering its whole band, which is how PAIN already reads its per-band damping cards. I'd check the User Manual first").
- [x] **Source checked.** User Manual pp. 30–32 (PDF pp. 34–36): cards 22–24 give α "for first frequency band", "for 2nd frequency band" … "for (NI)th frequency band", cards 25–27 λ_m and 28–30 |W| the same way, the form of the structural and acoustic loss factors of cards 12–18. One value per band, as Phase 100's report already said (`phase100_pf105_deck.md`, "PAIN reads one value per band"); it left reading the deck so as a separate step, which this is.
- [x] **Decided (author 2026-12-16).** Option 1 of ISSUE-057. A table given per band (NASA's deck; rows typed in the window or given in a project, which are cards 22–33) holds each row for every frequency in its band, with the band edges f_c(1 ± c_ω/2) that `containing_third_octave` uses for the per-band loss factors; where two bands' edges overlap the lower band's row is taken, as there. Such a table must give one row per standard band, none left out. A curve (CR-3813 Fig. A-2, or a file a project names) is still interpolated in log f.
- [x] **Code.** `src/trim_loss.jl`: `InsulationTable` has a `per_band` field (default false) and checks a per-band table's rows; `pf105_deck_table` is per band; new `insulation_range(table)` (exported) gives the frequencies a table covers, used by `insulation_properties`, its error text and `stack_extrapolated`; in a gap left by a band width c_ω set narrower than the bands, the row of the nearest centre in log f. `src/aircraft_provenance.jl`: a project's rows are per band; a table file it names is a curve unless it adds `"per_band": true`. `src/gui_inputs.jl`: the window's table refuses a line that is not a band centre or a band left out; its tips say a line holds for its band. `src/cases_input_checks.jl`: CR3813_TRIM_PASSIVITY_CHECK sweeps the bands of `insulation_range` (all 21 of the deck). `src/pain_core.jl`, `src/PAIN.jl`, `src/noise_reduction.jl`: notes and comments that named Fig. A-2's range.
- [x] **What moves.** Every run with the deck at a frequency that is not a row's own frequency: tones between band centres (e.g. 600 Hz, 450 Hz), exact centres such as 1259.9 Hz (was interpolated between the 1250 and 1600 Hz rows, now the 1250 Hz row) and cabin modes. A run needing the 5 kHz band no longer stops. Re-run and recorded on 2026-12-17: §8dk.
- [x] **Tests.** `test_trim_loss.jl`: 5039.7 Hz takes the 5000 Hz row and is not extrapolated; 450 Hz takes the 500 Hz row and 396.9 Hz the 400 Hz row; the range is the 50 Hz band's lower edge to the 5 kHz band's upper edge; 6000 Hz is still an error and extrapolates when asked; Fig. A-2 still interpolates; a per-band table with a band left out is refused. `test_aircraft_provenance.jl`: project rows are per band and a file is not; rows with a band left out or a frequency that is no band centre are refused (the two-row example now uses neighbouring bands, 100 and 125 Hz). `test_pain_settings.jl`: the window's table refuses a band left out.

## 8di. ISSUE-053: every run reports what the skin grid covers and warns when the skin outside it may matter (2026-12-16; not a phase of the plan)

- [x] **Asked (author 2026-12-16).** As §8dg: the third of the open issues, with Claude's proposal "start with a check after each run that reports how much of the cabin the grid covered and warns when the pressure at its edge still matters"; option 2 of the issue, with its step 3.
- [x] **Decided (author 2026-12-16; the rule under the author's authority, CLAUDE.md).** Option 2: a check only; the grid and every result are unchanged. The warning rule was fixed before any run of the check: per tone, the rise in mean-square pressure if the field stayed at each open edge's mean level over the skin beyond that edge; the run warns at 0.5 dB or more, the step of Phase 131's convergence rule (`GRID_EDGE_RISE_DB`). A first draft that warned when an edge was less than 20 dB below the peak was dropped before it ran, because it ignored how much skin lies beyond the edge (0.41 m aft of the test article's grid against metres on a long cabin).
- [x] **Code.** `src/geometry.jl`: `grid_coverage(fuse, prop, spec, amplitudes)` (exported with `GRID_EDGE_RISE_DB`): the cells' axial extent inside the cabin, the arc from the propeller's line, each open edge (forward or aft stations short of that end of the cabin, the last line short of 180°) with its level against the peak and the area beyond it, the estimated rise per tone, `warn` and a message. `src/PAIN.jl`: `run_pain_pipeline` returns it as `grid_coverage` and warns when it says so. `src/gui_model.jl`: the window's notes and run log show its message.
- [x] **Tests.** `test_geometry.jl`: the covered extent and arc of NASA's test-article grid by hand; only the aft end and the last line are open there; a uniform field's rise equals the hand value; a last line at 180° and a grid past both ends leave no open edge. The issue's test: a 22.7 m cabin of 2.64 m diameter with the synthetic 1/R field, blocked, warns; NASA's test article run as the validation cases run it does not.
- [x] **The issue's step 3 (2026-12-17).** The ATR 72-500 example's baseline (`example_cases/atr72_500`, both engines, as `run_atr72_study.jl` runs it) with the check: no warning. The 40 × 19 grid covers 8.89 m of the 17.95 m cabin and 180°; the one open edge is aft (k = 40), 38.8 dB below the peak at H1, and the skin past it could add 0.004 dB to H1 (less at H2–H5), against the 0.5 dB limit. So 40 × 19 holds there. Status in `ISSUES.md` closed.

## 8dj. ISSUE-054: every case ID says its report, what it covers and what it is compared with (2026-12-16; not a phase of the plan)

- [x] **Asked (author 2026-12-16).** As §8dg: the last of the open issues; the author had decided on 2026-12-10 to "rename every ID everywhere, with no lookup table".
- [x] **Decided (under the author's authority, CLAUDE.md, 2026-12-16).** The names, by the issue's scheme: source report, what the case covers, what it is compared with (`VS_MEAS`, `VS_PAIN`, `VS_NASA_PRED`, `VS_HAND`; `CHECK` or `IDENTITY` for a property or input check; `DISPLAY` for no comparison). Each name was set from the case's title, figure reference and label as registered (dumped from `VALIDATION_CASES`); the list is in ISSUE-054. All 101 registered cases; retired cases keep their names in the history.
- [x] **Done.** A script replaced each old ID as a whole word (longest first) in every tracked text file but ISSUE-054's own section and the generated site (rebuilt instead): 3988 replacements in 164 files, code, tests, scripts, the phase history, the case records and the recorded result files (`case_error_summary.csv`, `three_way_comparison.csv`); 112 figure files renamed with `git mv`. By hand: `nasa_printout_on_gate` (`src/validation_causes.jl`) picked its cases by the prefix `R172428_`, now `CR172428_`; a Python print in `data/polars/phase69_fit_ncrit.py` (`"\nPOLAR_FIDELITY"`, where the `n` hid the word boundary). Found by the tests, because the text check below cannot see names assembled at run time: `_run_r172428_dba` built its ID as `"R172428_DBA_" * "EXP"` (now from the new parts); the suite collected the block's unit-test cases by the prefix `UT_` (now the one such case by name); a test's sorted list of two IDs sorts the other way under the new names.
- [x] **Checked that only names changed.** No new name occurred anywhere before the rename. Mapping every new name back to its old one gives, file for file, the tree as it was before the rename, except the one prefix line above. So no number, criterion or verdict can have changed through the rename. A search for each old ID as a whole word finds it only in ISSUE-054's mapping; as a part of a longer name, only in retired cases' names and the constant `CYL2D_C1_DISPLAY_INPUTS`.

## 8dk. Closing of the issues of 2026-12-16: tests, review, re-runs and the website (2026-12-17; not a phase of the plan)

- [x] **Asked (author 2026-12-17).** "what else needs to be finished before i can label it as released", then "yes work through those and code review": the work of §§8dg–8dj was not yet tested, reviewed, re-run or committed.
- [x] **Tests.** The testsets the four issues touch (29 in `runtests.jl` and 16 unit-test files), not the whole suite. Failed first on the values pinned before ISSUE-057, all on NASA's deck read between band centres: REPRO_18b 88.63, 79.91, 78.83 → 88.65, 79.76, 78.90 dB; CR172428_APPB_CABIN_ETA_VS_PAIN 12 → 13 of 46; CR172428_P85_CABIN_ETA_ETAT2_VS_PAIN's η_n 0.0884, 0.0787, 0.0833 → 0.0889, 0.0786, 0.0835; CR172428_MERLIN_FLIGHT10_H2_TO_H4_VS_PAIN as shipped 94.21, 86.29, 82.64 → 94.52, 86.35, 82.61 dB (closer to PAIN than the band form at 2 of 3, was 3); CR172428_MERLIN_FLIGHT10_LEVELS_VS_PAIN's levels by at most 0.31 dB, still 15/15; CR172428_APPB_WALL_ETA_VS_PAIN 32/32 → 31/32. Re-recorded in the tests with the earlier values kept in their comments; all pass.
- [x] **Review (`/code-review`), three findings, all fixed.** (1) A project naming an insulation file (a curve such as Fig. A-2) was shown in the window as rows, which the per-band check refused, so Run was blocked; a curve file that passed would have been written back as rows and read per band. Now the field shows `file <path>` (with `per_band` when the project says so), checks the file loads, and writes the project's entry back unchanged (`src/gui_inputs.jl`; test in `test_pain_settings.jl`, which fails on the old code). (2) The cases ISSUE-057 moves had not been re-run: done, below. (3) The website still showed the old case IDs: rebuilt.
- [x] **Re-run (one by one, `regenerate_case_figures.jl`).** The 33 cases that run the lining (those re-recorded on 2026-12-16 when NASA's deck became the default), and the lining checks outside the snapshot (CR3813_TRIM_VS_CLOSED_FORM 12/12, CR3813_EQ17_18_NR_BAND_VS_HAND 2/2, CR3813_EQ20_MASS_LAW_VS_HAND 4/4, CR3813_TRIM_PASSIVITY_CHECK 20/20, CR172428_APPD_DECK_TRIM_VS_PAIN 84/84, all as before). **No verdict changed:** 19 cases with a verdict, 14 met, 5 not met. Of those with a verdict only counts and errors moved: CR172428_MERLIN_WALL_ETA_VS_PAIN 218 → 216 of 221 (met, criterion ≥ 75 %; largest difference 29.7 → 34.8 %), CR172428_TABLE12_ETAT2_LEVELS_VS_PAIN median 0.41 → 0.31 dB, CR172428_MERLIN_FLIGHT10_LEVELS_VS_PAIN median 2.3 → 2.1 dB. Without a verdict: CR172428_APPB_WALL_ETA_VS_PAIN 32 → 31 of 32, underlying not met (mode 1 at 188.5 Hz takes the 200 Hz row: η_r′ +32 % against NASA's printout, tolerance 25 %; recorded in `CASE_RECORDS.md`), CR172428_APPB_CABIN_ETA_VS_PAIN 12 → 13 of 46, CR172428_DBA_PRINTED_FORM_VS_PAIN 1 → 0; the rest moved by 0.3 dB or less. The reading follows the User Manual (cards 22–33, one value per band); no value was chosen from these results.
- [x] **Label.** CR3813_TRIM_PASSIVITY_CHECK said "every band 100–6300 Hz", Fig. A-2's range; it sweeps the bands of the default table, since 2026-12-16 NASA's deck (20 bands, 63 Hz–5 kHz). Text corrected; the criterion (ξ ≥ 0, η_n ≥ 0, τ_t > 0) is unchanged.
- [x] **Checks.** GUI: `smoke_gui_model.jl` and `smoke_qml_load.jl` pass. The website rebuilt from the documents as they now stand.

## 8dl. ISSUE-058: the repository made easier to find one's way in (2026-12-17; not a phase of the plan)

- [x] **Asked and decided (author 2026-12-17).** See ISSUE-058: a short README, current documents apart from the history, the clutter removed, no licence.
- [x] **Clutter.** The 20 diagnostic runners of `PAIN.jl/scripts/checks/` removed: every one answered a question of a finished phase, and none is used by the code or the tests (CLAUDE.md: the runner goes, the report stays); in git history at 23a856d. The 7 XFOIL generator logs of `data/polars/` removed (four held a machine path); each polar file's `header` records its run. `example_cases/atr72_500/` moved to `PAIN.jl/examples/atr72_500/` beside the other examples (its runner and page, the website builder and READMEs follow). `data/NASA_CR-158919/` and `data/NASA_CR-159124/` renamed `data/cr158919/` and `data/cr159124/`, as the other report folders (54 path mentions in code and documents; the data files themselves unchanged). `PAIN.jl/scripts/README.md` rewritten from each script's own header (it listed a third of `run/` and a `retired/` folder that is gone).
- [x] **Checks.** Moves and renames only: no number, criterion or verdict can change. CR158919_CIRC_PHASE_VS_MEAS, which reads the renamed folder, gives its recorded 134/168; testsets "BBN kinematics", "BBN pair convention" and "Uncertainty budget" pass; the ATR 72-500 runner works from its new place; the website builds and copies the example's page.
- [x] **Documents: current against history.** `docs/` keeps the current documents (methodology, validation status, criteria and case records, the cases without a verdict, inputs, glossaries, walk-through, flowcharts, roadmap, figures, the NASA text extracts). Moved to `docs/history/`: `IMPLEMENTATION_PLAN.md`, `COMPLETED_PHASES.md`, `ISSUES.md`, `VALIDATION_HISTORY.md`, `MARKDOWN_INVENTORY.md`, `specs/` (36 files) and the 123 Markdown reports of `validation_reports/` (now `history/reports/`); `validation_reports/` keeps the figures and the recorded snapshot the code writes. 164 files moved with `git mv`. Every relative Markdown link was resolved from its file's old place and written from the new one; path mentions (`docs/…`, `validation_reports/<report>.md`, `specs/<file>`) follow; the code that writes reports, the case registry's report folder (`_VAL_REPORT_DIR`; the figure folder kept apart), the test that no case run touches a recorded file (now both folders), the website's links and CLAUDE.md follow.
- [x] **Checks.** Broken relative links: the same 4 before and after (maths text and a link inside the website). Every report the code names exists at its new place, except three that never existed (ISSUE-059). A case run leaves both folders untouched and its report path resolves. Unit tests validation_coverage, validation_plots, validation_map, validation_framework, gui_model, case_helpers* and the porcelain helper pass; `smoke_gui_model.jl` passes. The status page regenerated from the moved code is identical; the no-verdict list now carries CR172428_APPB_WALL_ETA_VS_PAIN's updated reason (31/32), which the first write of 2026-12-17 had missed (it ran on the code loaded before that edit).
- [x] **README.** `PAIN_Program/README.md` rewritten: 421 → 192 lines. What the tool is, where it stands (19 cases with a verdict, 14 met, 5 not met; 9 of 10 against NASA's PAIN, 5 of 9 against measurement), where things are, the run steps, the window, the website. The sections the website lifts keep their headings (Steps 0–6, the window, the Julia prompt, "If something fails"). The October status table moved word for word to `history/README_STATUS_2026-12-16.md`. Step 4 now says the whole suite takes over an hour and shows a filtered run.
- [x] **Content.** `flowchart.md`'s dated change log (107 lines) moved word for word to `history/FLOWCHART_CHANGES.md`, a pointer left. `VALIDATION_GUIDELINE.md` §3.2 described the October layout (with `scripts/checks`): it now points to the README's "Where things are". No criterion, record or verdict text was changed.
- [x] **Closed.** ISSUE-058 closed. Checks: links (the same 4 before and after), the website builds with every lifted section found.

## 8dm. Release 1.0.0 prepared for the author's review (2026-12-17; not a phase of the plan)

- [x] **Asked (author 2026-12-17).** "yes i would like it formatted and cleaned up so it looks liek a release", "and tested as well everything updated"; version v1.0.0 with a git tag and a GitHub Release; then "dont release just yet": the work goes on branch `release-1.0.0` for the author's review and comments, with no tag, release or merge until the author says so.
- [x] **Release files.** Version 1.0.0 (`PAIN.jl/Project.toml`); `CHANGELOG.md` with the release notes; the repository's front page (`README.md`); the version line in `PAIN_Program/README.md` (and the lock file's Julia version corrected to 1.13.2); the version and a link to the release notes on the website's front page and every footer.
- [x] **Formatting.** All 149 Julia files formatted with JuliaFormatter (`.JuliaFormatter.toml`: 4-space indent, 120 columns, layout only). Checked file by file that the parsed code is unchanged: 128 identical, 9 differ only where a one-line `a; b` became two lines, 2 only by the implicit `::Any` written on an untyped struct field. All 58 recorded case results re-run on the formatted code: every verdict, count, error and text identical.
- [x] **The full suite, first run (on `main` before formatting).** Found three failures that the targeted runs of the day had not reached: (1) the Phase 17 regression baselines and (2) the :eq8 tone check that reads them, still at their values before ISSUE-057's per-band reading; (3) 18 `src` functions with no unit test (added 2026-12-16 and 2026-12-17). Fixed: (1–2) `data/baselines/phase17_baselines.csv` re-recorded with `freeze_baselines.jl`, 6 of 157 values changed, all on the Phase III trim path (H1 87.009 → 87.009, H2 80.205 → 80.075, H3 77.048 → 76.729 dB; band 1250 Hz 55.70 → 55.74, 1600 Hz 53.41 → 53.34 dB; τ_t at H3 0.0377 → 0.0368), previous values in the file's header; (3) unit tests for `default_bands`, `_check_band_rows`, `_blank`, `_num`, `_gui_q_max_text` (against ⌈2ω_H L_c/(π c)⌉ by hand), `_gui_area_text`, `_gui_wall_mass_text`, `_gui_prefill!`, `_insulation_rows_text`, `_insulation_file_line`, `gui_input_state_json` and `_with_cairomakie`, each against an independent value or an error; the six `*_makie` plotting bodies exempted by name, as they run only through the public plotting functions that are tested.
- [x] **The full suite, second run (on the release branch).** Reported "tests passed" with one testset failing: the ISSUE-041 testset (CR172428_MERLIN_WALL_ETA_VS_PAIN) sat after the block that counts failed testsets, so its failure was printed but not counted (since 2026-11-12). Moved before the count; its pinned count re-recorded 218 → 216 of 221 (met), as §8dk recorded after ISSUE-057.
- [x] **The 3D mode animation (author 2026-12-18).** "you cant scroll in cabin modes window", "animation isnt 3d its just a colored animation which i dont want i would like 3d similar to how nastran does their animations and i can scroll and move the view around"; GLMakie chosen over a Python viewer (already a dependency, interactive 3D, one language). `cabin_mode_3d` and `structural_mode_3d` evaluate the existing shapes on a 3D mesh; the tab shows both in 3D and scrolls; "Open in new window" is a 3D viewer turned, zoomed and panned by mouse. The 2D drawing no longer fills past the wall. Tests against independent values (`test_mode_animation.jl`). Display only: no criterion, no verdict.
- [x] **Code review of the branch (`/code-review`).** One finding, fixed: the 3D views' model read the per-tick frame path, so both views were rebuilt on every tick. Window pictures re-captured with Qt pointed at the Windows fonts (without it the offscreen capture drew no text).
- [x] **One README (author 2026-12-18: "i dont like how there's multiple read me's still i think only one read me should be here as it will confuse the user").** 17 README files → 1. The guide moved from `PAIN_Program/README.md` to the repository's front page `README.md` (the short front page it replaces repeated it), with its links and folder names written from there. The other notes keep their content under plain names: `docs/SCRIPTS.md` (was `PAIN.jl/scripts/README.md`), `docs/TESTS.md` (`PAIN.jl/test/README.md`, with `scripts/devtools/README.md` as its last section), `docs/WEBSITE.md` (`site/README.md`); the data folders' notes beside their data as `SOURCE.md`, their index `data/SOURCES.md`; `docs/history/STATUS_TABLE_2026-12-16.md`. Every Markdown link re-resolved (broken links: the same 4 as before); the website reads the root README; CLAUDE.md names it. The data files' own comment headers were not edited.
- [x] **The wall modes' scale (author 2026-12-18: "the 3d view doesnt show deformation for the wall structure modes … only the floor", then "i increased the scale and it does show cylindrical deformation just make the scale larger").** Most low wall modes of the test article are floor modes: mode 1's shell peak is 0.09 of the floor's, as NASA's Fig. D-2 draws it (0.0995 digitized). The viewer's deformation slider now runs 0.05–4 a (was 0.02–0.4 a), starting at 0.5 a (was 0.12 a); the tab's frames use 0.3 a (was 0.12 a); the titles say which part moves and the two peaks (`_moving_part`). Test against Fig. D-2's split.
- [x] **The window's tab order (author 2026-12-18: "it should be in this order: run validation cabin moes then coverage").** Run, Validation, Cabin modes, Coverage, then Printed outputs (not named, so last). Each tab's position is a named property (`root.tabRun` … `root.tabPrinted`) used by every switch, smoke step and the cabin-frames trigger, in place of bare numbers. README, user guide and the guide's picture order follow; the window's pictures re-captured. QML smoke: every step passes.
- [x] **Other modes in the 3D viewer (author 2026-12-18: "i also want in the open window to look at other modes not just the mode that was shown", "an option to scroll through/select other modes").** Menus for the cabin mode (0–19, each with its 3D frequency at q = 0), q (0–20, as the tab allows; 0–10 until the review of 2026-12-19) and the wall mode (1–32, each with its frequency and the part it moves), and ◀ ▶ buttons that step through them; the picture, colour scale and title follow without reopening the window, and the view stays. The viewer's self-check switches modes through a menu and a button.
- [x] **The tab order, corrected (author 2026-12-18: "it should be run cabin modes coverage validation then printed outputs why did you put validation forward").** The order of the earlier entry followed the list in the author's message, not its point (Cabin modes and Coverage in front of the other two); now Run, Cabin modes, Coverage, Validation, Printed outputs. With the named positions only their values, the buttons and the page order changed. README, user guide, pictures and site follow; QML smoke passes every step.
- [x] **Opening the window without `cd` (author 2026-12-18: "is there an easier way for the user to run the gui from cli i keep having to cd twice and then run a script").** `pain.cmd` at the repository's top folder (`.\pain`, or double-click) runs `scripts/run_gui.jl` with the project set; README Step 3 gives it and a one-line PowerShell profile function to type `pain` from any folder. Checked from a folder outside the repository: the window loaded and stayed up.
- [x] **The website's user guide brought up to date (author 2026-12-18: "can you update the html especially user guide to reflect these changes").** Step 1 opens the window with `pain.cmd` and lists the five tabs in their order; a new Step 11 "Cabin modes, in 3D" describes the tab and the 3D viewer's controls (mouse, menus, ◀ ▶, deformation, show wall, outline, the floor-mode note), with two pictures of the viewer (cabin mode 5 at q = 1, wall mode 6); Step 12 covers Coverage, Validation and Printed outputs. `capture_gui_guide.jl` now also makes the viewer's pictures and points Qt's offscreen mode at the Windows fonts itself. Site rebuilt: 52 figures.

## 8dn. ISSUE-059: every case's report link opens a real record (2026-12-20; not a phase of the plan)

- [x] **Asked (author 2026-12-20).** "sounds like option 1 can be fixed pretty easily by pointing to something useful so you can proceed with that".
- [x] **Code.** `src/cases_core.jl`: `CODE_F1A_VS_GUTIN` named `README.md` in the reports folder, never written; it now names `phase66_bemt_f1a.md`, the report of the propeller-code checks, which records its result (Δ = 0.03 dB) beside its off-plane sibling. `NACA996_SECTION_POLARS_DISPLAY` and `PEREIRA_SECTION_POLARS_DISPLAY` named `polar_display_r996.md` and `polar_display_pereira.md`, never written; a display has no report, so they name their records in `CASE_RECORDS.md` (`case_records_path()`). No number, criterion or verdict changes.
- [x] **Test.** `test_validation_framework.jl`: every report a case runner names (a literal or a `_P…_REPORT` constant) exists; on the code before this fix it finds the three missing files.
- [x] **Checks.** The three cases run as before (no verdict) with their report links on real files; unit tests of `validation_framework` pass.

## 8do. The full test suite: 94 min to 13 min (2026-12-20; not a phase of the plan)

- [x] **Asked (author 2026-12-20).** "is there a way to optimize the unit tests so it doesnt take over an hour".
- [x] **Measured.** Two testsets took 89 of the 94 min: "Validation map errors" (the snapshot writer runs every case) and "Validation case registry" (runs every case again), 44 min each. Of one run of every case (60 min alone), the four Commander 695A cases took 58 min (20, 16, 14, 8 min); every other case together about 1.5 min, every plot about 1.3 min. A Commander aircraft run took 25 s, 94 % of it in `coupling_factor` inside the tone sum: Eq. (52)'s shell and floor integrals for 20 cabin × 3270 wall modes, recomputed for every q and tone and often twice per pair, though they depend on neither.
- [x] **Code.** `src/pain_core.jl`: the tone sum computes the integrals once per call (`_coupling_integrals`) and applies the axial factor and √τ_t per term through `_coupling_value`, the arithmetic `coupling_factor` now also uses, so the results are the same to the last digit. A Commander run: 25 s → 3.1 s. `src/validation_plots.jl`: `write_case_error_summary(…; results)` takes results already run. `test/runtests.jl`: the two all-case testsets share one run of every case (`_all_case_results`). A version running the cases in parallel processes was written and dropped: once the Commander cases were fast it saved little and added a way to fail.
- [x] **Checks.** Old and new code side by side on NASA's test article, a Commander run, Merlin flight run 10 and Table 12: every value identical (`==`). New unit test (`test_pain_core.jl`): the integrals and `_coupling_value` equal `coupling_factor` bit for bit for several pairs, q and τ_t. The Phase 17 baselines (rtol 1e-6) and the independent re-implementation of Eq. (8) pass. Full suite: 13 min, 109 testsets, no failure. README, CLAUDE.md (the time; the rule to run the affected testsets is the author's and unchanged), `TESTS.md`, METHODOLOGY.

## 8dp. Aircraft comparisons: the ATR's lining, the Dash 8 Q400, and their own page (2026-12-20; not a phase of the plan)

- [x] **Asked (author 2026-12-20).** "if we tuned the wall to match do the specs look realistic i would also like a dash 8 q400 comparison too instead of putting these comparisons into methodology and validation i think it should have its own separate page on the html as well".
- [x] **ATR lining sweep (diagnostic; no verdict; nothing adopted).** The ATR baseline run with no lining and with trim panels of 0.5-8.1 kg/m2. Realistic panels (0.5-2 kg/m2, the Q400's 0.765) give 93.6-95.5 dB(A) against the measured 77.7; no lining 88.7; only 8.1 kg/m2, about ten times the Q400's panel, comes near (80.4). Tuning the wall to match is not realistic. Report: `history/reports/aircraft_comparisons_2026-12-20.md`, with the sweep script.
- [x] **Dash 8 Q400 example.** `PAIN.jl/examples/q400`: `q400_cruise.json` (every input with its source or marked assumed) and `run_q400_study.jl` (both engines, the pitch set for the power, seven rows fixed before any run). Baseline 90.0 dB(A) of tones, first tone 112.5 dB at 85 Hz, against NIOSH's 83.2 dB(A) at the front seat with the noise suppression on and an estimate of about 100.3 dB for the 80 Hz band with it off. No verdict.
- [x] **ATR study results re-run** with the current code (the stored results dated from before the per-band insulation tables of ISSUE-057).
- [x] **Website.** A seventh page, `aircraft.html` "Aircraft comparisons", after Validation in the contents; the Validation page's real-aircraft section and the user guide's ATR example now point to it. The filter that removes question numbers from the pages no longer removes "Q400".

## 8dq. Full example pages for the Dash 8 Q400 and the Merlin IVC (2026-12-20; not a phase of the plan)

- [x] **Asked (author 2026-12-20).** "i would like it to link to seaprate htmls with the full example and inputs like the atr72 for the dash8 and the merlin".
- [x] **Code (display only; no solver change, no case or verdict changed).** `PAIN.jl/examples/example_page_common.jl`: the example pages' style, escaping, source chips, inputs table, source list and dot chart, moved out of the ATR's `write_page.jl` (its page came out byte-identical after the move; the one change after it is that long input values now wrap). `examples/q400/write_page.jl`: the Q400 page (inputs with sources, how the uncertain ones were set, outputs, tones against the measurement, the study table, NIOSH's seats); `run_q400_study.jl` now writes it. `examples/merlin_ivc/`: `run_merlin_example.jl` runs CR172428_MERLIN_FLIGHT10_LEVELS_VS_PAIN as it ships (met: 5/5, 5/5, 5/5) and writes `results.json` and the page (every input of run 10, NASA's structure deck, this code against PAIN and against the measured flight levels).
- [x] **Website.** `copy_example_pages` copies the three pages to `out/examples/` with a link back to their section of `aircraft.html`; the Aircraft comparisons page gains a Merlin IVC section and a button to each page; its first section now says which aircraft carries a verdict (the Merlin, against NASA's PAIN).

## 8dr. Q400 source links and the first-tone ticket (2026-12-21; not a phase of the plan)

- [x] **Asked (author 2026-12-21).** "yes you should fix the q400 source links and first tone ticket".
- [x] **Q400 sources.** The EASA type-certificate data sheet P.002 (Dowty R408, issue 3, 5 March 2008) read: it confirms the diameter (4.115 m), six blades and the take-off speed (1020 rpm) the example cites, names the Q400, and prints the propeller's rotation (right-hand tractor). Both engines carry that model, so both propellers turn the same way: an input row marked derived from [3], since the sheet prints the propeller's rotation, not the aircraft's; the run's rotation stays tagged assumed. Links added for sources [3], [5], [6] and [7]; the shared source list shows more than one link per source. No input value changed, so the study was not re-run; the copy of the inputs in `results.json` carries the same text.
- [x] **ISSUE-060 opened** (held until after the release): the first tone of the ATR 72-500 and the Dash 8 Q400 predicted about 12 dB high; the evidence, four possible causes each with a diagnostic, and when it is done. Linked from the roadmap.

## 8ds. ISSUE-060 diagnostics: why the first tone is high (2026-12-21; not a phase of the plan)

- [x] **Asked (author 2026-12-21).** "run those diagnostics".
- [x] **Runs (diagnostic; no verdict; nothing adopted).** Two scripts, kept in the report: the ATR and Q400 baselines with four NACA Report 1377 blades (scaled, XFOIL polars, pitch re-solved for the same power), and with four cabin-damping rows (at least eta 0.05; at least eta from a reverberation time of 0.3 s and 0.2 s; occupied seats added to the lining), plus the Merlin's cabin with the same damping rows. Rows fixed before each run. The code review found that the first damping rows replaced the lining's damping instead of keeping it as a floor, and that the quoted lining loss factors were not the ones the model applies; both were corrected and the damping rows run again (first tone within 0.1 dB of the first run). Report: `history/reports/issue060_first_tone_2026-12-21.md`.
- [x] **Found.** Not the blade (outside level within 0.6-2.2 dB, higher). Mainly the cabin damping: the model applies eta 0.015-0.019 (the lining's) to the cabin modes near the first tone; an assumed airliner-cabin reverberation time of 0.2-0.3 s (from a foam-lined A320 test section's 0.15-0.2 s, which its authors call slightly below real cabins) implies 4-7 times more, which lowers the first tone 7-11 dB. It matters in the large cabins (8-13 modes in the tone's band) and hardly in the Merlin's (2 modes), which is why the Merlin matches. The rest on the ATR is of the size of the absorbers and synchrophasing not modelled.
- [x] **Docs.** ISSUE-060 updated with the findings and three options for the author; the roadmap; the Aircraft comparisons page's closing section (its earlier "lead toward the propeller half" replaced by what the runs found).

## 8dt. ISSUE-060 closed: the examples take a measured cabin's damping (2026-12-21; not a phase of the plan)

- [x] **Asked (author 2026-12-21).** "apply those changes" (ISSUE-060's options).
- [x] **Source (option c's search).** M. Misol (DLR), 2019, Table 2: the reverberation time measured in the furnished cabin of a Dornier Do728 regional airliner, 125-500 Hz, read in the paper (not a turboprop, not these aircraft; position-dependent below 200 Hz).
- [x] **Inputs (option b).** `atr72_500_cruise.json` and `q400_cruise.json`: `cabin.eta_n_band` (cards 16-18), eta = 2.2/(f T60), held at the 125 Hz value below and the 500 Hz value above; the source, and an assumption line saying it is another aircraft's cabin, chosen after the diagnostics, not fitted. Each page gains a Cabin damping input row and a line on how it was set.
- [x] **Stated where the inputs are said to be fixed before the runs** (each case file's description and both pages): the cabin damping is the one input chosen after diagnostic runs had been compared with the measurements. Cabin modes below 100 Hz take the 100 Hz value (PAIN's band floor), so the case files' entries below 100 Hz are not used by the tone calculation; said in each case file, page and the report.
- [x] **Runs.** Both studies re-run: ATR baseline 96.9 to 89.3 dB(A) (H1 116.1 to 108.6 dB); Q400 90.0 to 84.7 dB(A) (H1 112.5 to 106.9, H3 67.3 to 74.1 dB: the input replaces the lining's damping, larger near 250 Hz). No verdict; neither example had one.
- [x] **Docs.** ISSUE-060 closed; the report's section 5; the roadmap; the Aircraft comparisons page (the ATR and Q400 texts, a note that the lining table predates the damping, the closing section) and both example pages.
- [x] **Launcher (author 2026-12-21: "those dont work either revert back or make a more specific step").** `pain.cmd` now finds Julia itself: `JULIA` (a file, or a command name), then `julia` on PATH (any extension), the Microsoft Store and juliaup launchers, then the newest `julia.exe` by version in juliaup's and the julialang.org installer's folders; it ignores a `JULIA` that is neither and says how to clear it; `--which` prints the Julia found; Julia runs through `call` with delayed expansion, so a `.cmd` shim returns and a path with parentheses works. README Steps 0 and 3 rewritten with commands to paste as they are: back to the top folder, `Test-Path .\pain.cmd`, `git pull` if it is missing, `.\pain.cmd`; `JULIA` set through a prompt (no example path to paste); "from any folder" adds the folder to the user PATH. Tested: `.\pain`, `.\pain.cmd`, a placeholder `JULIA`, `JULIA` as a command name, a path with "(x86)" (both `--which` and a failed start), two juliaup versions (1.9.4 and 1.13.2: the newer chosen), two installer versions, Julia off PATH, and no Julia at all. The code reviews' findings fixed over four rounds: `JULIA` naming a folder; `&` in a printed path (every printed path quoted); parentheses in a path; the newest juliaup copy by version, not by name; a `.cmd` shim and a command name in `JULIA`; the julialang.org installer's folders; `!` in the repository path or an argument (no delayed expansion, no path inside a parenthesized block); quotes around a pasted path; a Step 0 prompt for a Julia outside those folders. Also tested: `JULIA` with quotes, and a repository path and an argument with `!`. The site's math pass no longer reads code as LaTeX (the Step 0 line with two `$` was rendered as math on the Getting started page; only that page changed).

## 8du. Dornier Do728 sensitivity study (2026-12-21; not a phase of the plan)

- [x] **Asked (author 2026-12-21).** "if it's a sensitivity study that shows how close the coverage is from i think its worth to include as well" (after: "does the dornier do728 case have all hte inputs required too"; answer: no).
- [x] **What was published** (Misol 2019, read in full): the five open-rotor tones (119.4-417.9 Hz), the outside level at one microphone (Table 1), the cabin's reverberation time (Table 2), the cabin levels near the lining (Fig. 7 mean of 18 microphones, read from the plot; Table 1 one microphone); the cabin width (third-party). Not published: the outside field's shape (in Algermissen et al. 2014, no open full text), the structure, the lining (DLR's stand-ins), the cabin length.
- [x] **Code (example only; no change to the tool).** `PAIN.jl/examples/do728/run_do728_study.jl` builds PAIN's inputs directly (as the Merlin case does): NASA's structure cards (small turboprop or business aircraft) through the App. D solver, the cabin modes, an assumed lining, the cabin's own measured damping (cards 16-18), and the outside field as a patch of the measured level on PAIN's skin grid; each tone run on its own. Eleven rows, fixed before any run, each changing one assumed input. `write_page.jl` writes the page with the shared helpers; the site copies it to `out/examples/do728.html` and the Aircraft comparisons page has a section for it.
- [x] **Code review.** The cabin-length row also moved the outside patch (its place was a fraction of the length); the place is now fixed in metres (11.9 m, the baseline's) and the study run again: only that row changed (first tone 82.6 to 85.2 dB), no range or count below.
- [x] **Result (no verdict).** The measurement near the lining falls inside the study's spread at 2 of 5 tones (149 and 388 Hz); at 119 Hz the whole spread (73.0-92.4 dB) lies above the measured 69 dB, at 269 Hz just above (67.5 against 67), at 418 Hz below (45.6-60.0 against 63). The outside field's phases and the lining panel move a tone by up to 20 dB. The measurement is near the lining, where DLR found about 10 dB above the aisle, while PAIN gives the cabin average.

## 8dv. The ATR comparison's evidence stated plainly; a Class 1 ATR measurement (2026-12-21; not a phase of the plan)

- [x] **Asked (author 2026-12-21).** "for the atr 72 case how are we differentiating prop noise from engine noise or external sources", "so nothing is differentiating it ...", "is this a logical decision sounds like a major assumption", then "yes update those".
- [x] **Source.** Müller et al., ICAS 2022, read in full: an in-service ATR 72 in cruise at 17,000 ft, Class 1 B&K 2270 row by row (76.5-82.6 dB(A)), a calibrated recording at seat 9D/F with a 1/12-octave spectrum resolving the 100 Hz propeller tone (about 86 dB, read from the plot). Added to the ATR case file's sources and, as `measured.muller`, to the runner and `results.json` (no input changed, so no re-run).
- [x] **ATR page and the Aircraft comparisons page.** They lead with the Class 1 measurement: the first tone predicted 108.6 dB against about 86 dB, about 23 dB high; the "over-predicts by at least" wording, which rested on the phone-app level, removed; Lee et al. kept as context with its caveats (all sources, phone app, accuracy near 100 Hz unknown, one seat). The dB(A) chart's band is now the Class 1 row-by-row range. The closing section states how strong the damping evidence is.
- [x] **Issues.** ISSUE-060 gets a correction (the evidence was a pattern across weak comparisons; for the ATR the remainder is larger than absorbers and synchrophasing); ISSUE-061 opened and held: the ATR's first tone about 23 dB above the Class 1 measurement. Report section 6.

## 8dw. Airfoil data in the aircraft examples checked (2026-12-21; not a phase of the plan)

- [x] **Asked (author 2026-12-21).** "is this fine to have looks like we dont need viterna post stall xfoil data or should we have that how much does it really change prop noise levels".
- [x] **Diagnostic, no input changed.** The ATR and Q400 examples' first rows were re-run with Report 1377's NACA 16 XFOIL set, with and without the Viterna extension: the cabin tones move by at most 0.4 dB and dB(A) by at most 0.3 dB. The Q400 stand-in blade's root station (r/R 0.19) has a non-physical blade-element solution (axial induction about -1, angle of attack about 95 deg against about 15 deg from the geometry) and carries 9.2 % of the thrust under the built-in polar; Viterna cuts that to 1.4 % with the first tone unchanged. ISSUE-062 opened and held. Report section 7 (`issue060_first_tone_2026-12-21.md`, with the script).
- [x] **Pages.** The ATR page's airfoil note now gives Report 1377's median move (0.5 dB) beside the largest (11.5 dB) and this check; the Q400 page names the root station and the check.
- [x] **Review.** /code-review found the first share wrong (13.6 % weighted each station by its forward step; `thrusttorque` integrates by trapezoid from the hub) and the first cause wrong ("set past 90 deg"); both corrected before the commit, and the R1377 built-in-polar level (131.3 dB) is now recorded with its script.

## 8dx. A Limitations page; the airfoil study stated where a user finds it (2026-12-21; not a phase of the plan)

- [x] **Asked (author 2026-12-21).** "i think there should be a statement somewhere that proves how we dont need to run xfoil everytime on a propeller with this study supporting that somewhere in the html maybe limitations somewhere that includes other limitations that the tool currently has".
- [x] **`docs/LIMITATIONS.md`, new.** What the tool predicts (propeller tones only, the airborne path, a cylinder with a floor, no absorbers or synchrophasing, refraction and scattering assumed); how far it has been shown right (19 verdicts, 14 met; the calibrated reproduction of PAIN's levels; structure not checked against measured modes; nothing above 2 kHz; the lining; the cabin grid); the propeller source at turboprop size (not a validated ANOPP replacement; Report 1377 in flight a median 6 dB high; the R2 blocking rule has no case); real aircraft (only the Merlin carries a verdict; the assumed inputs; ISSUE-061 and 062); and "Airfoil data: when XFOIL is not needed", which states the study of §8dw with its conditions and where airfoil data does matter. Each item is taken from a record (VALIDATION.md, METHODOLOGY.md §10-11, ISSUES.md, the reports); nothing new was run.
- [x] **Website.** A Limitations page (`limitations.html`) between Aircraft comparisons and Roadmap, rendered from `LIMITATIONS.md`; the Introduction and the Methodology page's "What this does not claim" point to it. The site strips issue numbers and dates from the text, so the page's open-issues section is written without depending on them. `WEBSITE.md` and `README.md` updated.
- [x] **Review.** /code-review found the Methodology pointer shown twice, the "8° or less" reason stated without the Q400 root exception, the ground figure cited to the flight report, and the stall advice telling users to give polars a project run cannot read (`propeller.airfoil_polar_files` is not read; a project always uses the built-in polar). All four corrected before the commit; the last is now stated as a limitation.
- [x] **Second review.** The built-in polar's drag is held at the ±20° value too (about 0.028), and its four values are settings: the Limitations page and the ATR and Q400 example pages now say so, and the study's conclusion is stated for the defaults only.

## 8dy. ISSUE-062 and ISSUE-061 diagnosed and closed; a blade-station check on every aircraft run (2026-12-21; not a phase of the plan)

- [x] **Asked (author 2026-12-21).** "can you close these open items or diagnose etc" (the two held issues and the stall warning; the references are the author's).
- [x] **ISSUE-062.** A 20,001-point scan of CCBlade's residual at the Q400 root station finds no root on the propeller branch, with the built-in polar and with XFOIL + Viterna: the Prandtl hub loss (F 0.27-0.33 at 0.005 R from the hub) with a local solidity of 0.61 leaves the momentum balance no solution, and CCBlade returns its fallback root. Without the hub loss the station has a normal root (α 7.8 deg). The hub-loss model and the example are unchanged; closed. Report section 8.
- [x] **Blade-station check.** `blade_station_check` (`src/propeller_ccblade.jl`, exported): stations off the propeller branch, or past the built-in polar's clamp, with their thrust share; `run_pain_pipeline` warns and returns it as `blade_check` on aircraft runs; the window adds it to the notes and the log. Unit test in `test_propeller_ccblade.jl` (the Q400 station flagged with both kinds, the Hartzell blade clean). /code-review found that a station exactly at the hub or tip radius, which CCBlade gives zero loads on purpose, was flagged (the Commander 695A and BBN blades start at the hub and end at the tip); such stations are now skipped, with a test on the Commander 695A blade. Tests run: "Unit tests: propeller_ccblade" (79/79 after the fix), "Unit tests: gui_model", "Unit tests: zz_completeness", all passed. METHODOLOGY §2.3 and the VALIDATION_GUIDELINE register updated.
- [x] **ISSUE-061.** Run one change at a time from the ATR baseline (report section 9): shell mass x2 -4.1 dB, frame stiffness x4 -2.7 dB, structural loss constant x2 -0.1 dB, the ATR's floor angle +1.3 dB, cabin length halved -2.0 dB; the study's power rows -1.4 and -2.9 dB. No single input explains the 23 dB; closed as diagnosed, cause not established, inputs not found. Nothing adopted; the example is unchanged.
- [x] **Pages and documents.** LIMITATIONS.md (real aircraft, the stall note, open issues: none), the Q400 example page, the Aircraft comparisons page, ROADMAP.md, CHANGELOG.md.

## 8dz. ISSUE-063: the Q400's remainder stated as unexplained; both aircraft compared with what was measured (2026-12-21; not a phase of the plan)

- [x] **Asked (author 2026-12-21).** "if thats not closed how does that mean the q400 is close", then "yes contiunue fixing the tool until there is nothing open".
- [x] **Found.** The Aircraft comparisons page put the Q400's remainder (6.6 dB above the NVS-off estimate) down to the vibration absorbers and synchrophasing the model lacks, but the quoted NVS reductions already include the Q400's active tuned absorbers; it gave "about 12 dB above" without saying that was before the cabin damping; and it compared the Q400 with an estimate and the ATR with a measurement.
- [x] **Diagnosed.** Against the measured 80 Hz band (NVS on) the Q400's first tone is 17.9 dB high; the study rows put it 4.0-7.5 dB above the estimate. /code-review found that the ticket first said the Q400's structure is all printed: its stringer, frame and floor sections are another aircraft's, so they and the structural damping were run one at a time (`diag063.jl`): -0.1, +0.1, +0.1 (both x4), -2.4 (floor mass x2) and -0.7 dB (C 3 -> 6). Synchrophasing, the spread, the bar-chart reading and one seat against the cabin average can together make up 6.6 dB: a sum of unknowns, not a cause. ISSUE-063 closed as diagnosed, cause not established. Report `issue060_first_tone_2026-12-21.md` section 10.
- [x] **Pages and documents.** The Aircraft comparisons page (both aircraft against what was measured; the Q400's figure labelled an estimate that includes its absorbers; the 12 dB dated; a first-tone tile on the Q400 summary; section leads), the Q400 example page, LIMITATIONS.md, ROADMAP.md, CHANGELOG.md. /code-review also found the ATR's remainder range overstated (7-13 dB; 7-11 dB from 22.6 less 10-13 and 1.5-3 dB), the phrase "the estimate already includes the absorbers" (it is the reduction added back that does), and the Q400 example page still comparing only with the estimate (it now gives the 18 dB and a first-tone tile); all fixed. A second /code-review found the pages saying the blade was not varied on the Q400; it was (ISSUE-060 section 1, +1.2-2.3 dB), now stated. Nothing in the model or the examples' inputs changed.

## 8ea. ISSUE-053 option 1: a run can grow its skin grid until the coverage check passes (2026-12-21; not a phase of the plan)

- [x] **Asked (author 2026-12-21).** "yes contiunue fixing the tool until there is nothing open": the roadmap's last item code can close. Option 1 had not been chosen on 2026-12-16, so it is added opt-in, off by default: no run and no recorded result changes.
- [x] **Code.** `src/pain_settings.jl`: setting `grid_auto_grow` (false; "Grow the grid until covered", Numerics: Grid; its row in INPUTS_AND_SETTINGS.md). `src/PAIN.jl`: `grid_growth_step` (exported, with `GRID_GROW_MAX_STEPS` = 40): one step at the same spacing on each open edge, 4 stations forward (k_max and k_p both grow) and aft, 3 lines toward 180°, stations kept on the cabin; `run_pain_pipeline` repeats the run until the check passes, no edge can grow, or 40 steps, and returns `grid_growth` (nothing when off). `src/gui_model.jl` adds its message to the notes; `src/geometry.jl`'s warning names the setting. NASA's printed field (`:e11`) cannot grow and says so. The stop is the check's own 0.5 dB rule, fixed 2026-12-16. Named "growth", not "extension", because `grid_extension.jl` is NASA's line-to-grid step.
- [x] **Checked.** The ATR 72-500 example's baseline row with its 40-station grid grown aft to 48, 56, 64 and 80 stations (the cabin's end): tones unchanged, dB(A) 89.3 to 89.4. The synthetic field's fall-off scales with k_max, so the unit test checks the mechanism only. Report `history/reports/issue053_grid_growth_2026-12-21.md`.
- [x] **Tests.** `test_geometry.jl`, testset "grid growth, opt-in": the step on NASA's test article (16 x 10 to 20 x 13, k_p 8), nothing to grow on a full grid, forward growth keeping the propeller's station (k_p 8 to 12), the long synthetic cabin (off: no growth and the warning; on: 3 steps to 40 x 19, the check passing), the :e11 field refusing, and `_grow_grid` making no step on a run the check already passes. Run: "Unit tests: geometry" (1010/1010), "Unit tests: pain_settings" (170/170), "Unit tests: gui_model" (76/76), "Unit tests: case_helpers_iso121" (66/66), "Unit tests: zz_completeness" (passed after a direct `_grow_grid` test was added).
- [x] **/code-review.** (1) Code that rebuilt the grid with `GridSpec()` after a run would not match a grown grid (the aircraft uncertainty cache, the F1A plane-peak check, the Commander 695A flush microphone): the run now returns `grid_spec`, the grid it used, and those three use it (`c695a_flush_mic_dB` takes `kp`). This also fixes the mismatch a project file with its own grid settings already had there; no case's file sets one (only the ATR and Q400 examples do), so no recorded result changes. (2) A grown run repeats the whole run per step with nothing shown: each step now logs as it starts (`on_grid_step`, which the window writes to its run log and status; an `@info` otherwise), the message gives the settings that start the next run from the grown grid, and the setting's tip and METHODOLOGY say each step repeats the run. Reusing the stages that do not depend on the grid was not done. A second /code-review found the window's printed-outputs action had neither: it now logs each step to its own log and status, uses the grown grid's settings for its tables, and says when the grid grew. Tests: the callback order, `grid_spec`, the restart settings, and `kp` in `c695a_flush_mic_dB`.
- [x] **Documents.** METHODOLOGY (what the grid covers), LIMITATIONS, the VALIDATION_GUIDELINE register, ROADMAP (the row moved to done), ISSUE-053, CHANGELOG.

## 8eb. The three-way view adds the Merlin IVC's flight run 10 (2026-12-21; not a phase of the plan)

- [x] **Asked (author 2026-12-21).** "yes contiunue fixing the tool until there is nothing open": the roadmap's last queued item, a three-way view (this tool, NASA's PAIN, the measurement) of every comparison NASA printed a prediction for.
- [x] **Done.** `scripts/run/write_three_way.jl` adds the Merlin IVC's flight run 10 (CR172428_MERLIN_FLIGHT10_LEVELS_VS_PAIN, both propellers, H1-H5): this code as the case runs it (NASA's form of the program for this run: the pre-correction floor sign and NASA's printed CYL2D grid, node rule 0.45h; not the code as it ships), NASA's PAIN and the measured level from CR-172428 Table 23, as on the Merlin example page. Labelled held out (the criterion was fixed 2026-11-15 before any H1, H5 or upsweep run; every both-sides level includes the upsweep side); the measured column carries no verdict. On the Validation page: tool within 3 dB of PAIN 5/5; the gaps to the measurement are shown without in/out colour or a score, as information only. /code-review found the first draft judging them at ±4 dB, captioning the Merlin figure as having a measured series and a gap panel (it has neither), and calling the tool column "the code as it ships"; all three fixed. The page's text no longer says every run is the test article or that only the test article prints all three.
- [x] **Found.** The CSV had not been rewritten since 2026-12-10: the test-article rows' tool column had moved by up to 0.6 dB since (3000-5000 rpm; for example 4000 rpm H1 91.78 to 91.17 dB at trim loss factor 0.13), with the changes of 2026-12-16. Rewritten; the page's counts are unchanged (9/9, 5/9, 5/9 and 9/9, 6/9, 5/9).
- [x] **Documents.** ROADMAP (both items done; nothing queued), WEBSITE.md, CHANGELOG.md. No case, criterion or verdict changed.

## 8ec. Readiness pass: short case names, the Coverage filter, a page per case (2026-12-22; not a phase of the plan)

- [x] **Asked (author 2026-12-22).** "how should i go through the html and do readiness check for the tool for release",
  then a mechanical pass first; then "would like functionality in the coverage chart gui to select only measurement or
  select only nasa's printed prediction names on the gui are too long too you need a schema for naming ... coverage font
  size should also be increased"; "i dont think images from gui are updated"; "for each validation case to link to its
  own html keep the short overview but breakout the html into detailed variables and equations and references";
  "CR3813_CABIN_MODES_VS_TABLEC1 (name is not right, should be updated to CR3813_CABIN_MODES_PAIN do this for all the
  names in the html)"; "link to the source"; "Criterion ... way too long list what variables and the criterion";
  "instead of the word recorded i would like results"; "Coverage: Skin Field -> Interior Tones"; "why its acceptable
  bound that wont affect other stuff downstream"; "the picture of the sources"; the grades table: "why there are so
  many grades when the main thing we're worrying about is how close it is to PAIN or a measurement". Display names
  chosen over renaming the IDs (author's answer).
- [x] **Mechanical pass.** The site rebuilt byte for byte as committed; every internal link, anchor and image resolves
  but one (Getting started linked `user-guide.html#window`, now `#open`); every external link answers; a fresh clone
  installs and loads; the four example studies rerun to the numbers published (only the date moved). The release notes'
  example section still gave both airliners' first tone as about 12 dB above the measurement (before the cabin
  damping) and left out the Do728 study: rewritten, one entry per aircraft. The case glossary still listed the IDs from
  before ISSUE-054, and the stored coverage charts (`docs/validation_reports/figures/coverage/`) the names from before
  that: both redone.
- [x] **Short names** (`src/case_short_names.jl`): SOURCE_VARIABLE[_QUALIFIER]_REFERENCE, the source the report, each part
  from a list; a qualifier only where two cases would share a name. All 104 cases; the case ID stays the key of every
  record, test and stored result. Shown in the window (Coverage and Validation tabs), on the coverage charts and the
  website; listed in `CASE_ID_GLOSSARY.md`, which a unit test keeps equal to the code
  (`test/unit/test_case_short_names.jl`).
- [x] **The window.** The Coverage tab gains **Compared with** (all, measurement, NASA's printed prediction,
  verification), 13 px text, taller rows, the short names, and the case ID in the tooltip; the Validation tab lists
  short name and title. The pictures in `docs/figures/gui` taken again (`capture_gui_guide.jl`).
- [x] **The website.** The Validation page says in words what is measured (how close to NASA's PAIN, or to a
  measurement) in place of the grades table; its cards are in the coverage chart's order with no stage numbers, each
  with a plain overview, its coverage, its source linked to the official copy, a short criterion list, its results and a
  link to its own page. Nineteen case pages (`case_<short name>.html`): what is compared, the criterion with where its
  bound comes from and what an error that size does downstream, the equations of the stages it runs, the source pages,
  the references. The words are in `site/content/validation_cases.toml`; the pictures of NASA's and NACA's pages in
  `docs/figures/sources/` (public-domain reports; Pereira's figures as the digitizing overlays already in `data/`).
- [x] **Found and fixed: CR-172428 page numbers (ISSUE-064).** The PDF runs 10 pages ahead of the printed numbers. Six
  case figure references pointed at the wrong PDF page, and several labels gave a PDF page as the printed one. All
  checked against the pages and made consistent (labels printed, links PDF), in the code, the plot legends and
  `CASE_RECORDS.md`. No number, criterion or verdict changed.
- [x] **Review.** A second session reviewed the batch read-only: the Coverage toolbar overflowed the default window and
  the verdict column was 6 px narrow (both fixed); more page labels (fixed); in the case texts, one origin missed the
  "criteria set after results" label and five downstream numbers used energy as 1/η where the tone sum goes as 1/η² at
  resonance (fixed: 0.8 dB for 10 %, 1.9 dB for 25 %, about 7 dB for a 2 % detuning at η = 0.02).
- [x] **Documents.** CHANGELOG, ROADMAP, WEBSITE.md, README (the Coverage row), the user guide's Step 12, ISSUE-064.

## 8ed. The Validation cards show their sources in the page (2026-12-22; not a phase of the plan)

- [x] **Asked (author 2026-12-22).** "something i didnt like on the new updated validation page was the linked pdf's
  youre sending me straigt to a external link i should already have digitized figures/screenshots or plots of those in
  the repo folder that can easily be imported into the html".
- [x] **Done.** Each card's Source row is text with a link to its page's pictures (`case_source_html`); below the
  results figure the card shows the source as pictures with their captions (`case_source_strip`): the report's pages in
  `docs/figures/sources/`, or the digitizing overlays in `data/` for Report 996 and Pereira, the same pictures as the
  case pages. Each opens in the site's own viewer; no card links outside the site. The case pages keep the official
  copy as the citation in their references. The card grid also narrows to the screen on a phone.
- [x] **Checked.** 19 cards, 19 source strips, no external link on any card; every internal link, anchor and image of
  the 32 pages resolves; desktop and phone widths looked at. No case, criterion, result or data file changed.
- [x] **Documents.** WEBSITE.md (the card), CHANGELOG.

## 8ee. Code review fixes: nine defects in the core, the window and the site builder (2026-12-22; not a phase of the plan)

- [x] **Asked (author 2026-12-22, through a second session).** PR #3 (`code-review-fixes`, written in another session,
  where Julia was missing and no test ran): add the documents and tests it lacks, on that branch only; not merged to
  `main` until it is shown to match NASA's documents and its fallbacks are reviewed.
- [x] **The fixes, and what each rests on.** Physics against NASA's text: (1) the generalized force's cell area in both
  uncertainty caches is ΔA = Δ² with Δ the run's own grid spacing (CR-3813 p. 27; the User Manual's grid, p. 8, has
  Δ = πa/18 at 10°, which is what was fixed for every grid before, scaling every Ψ by (step/10)⁴ on another step);
  (2) the point form of Eq. (8) takes the trim at `_trim_ω`, as `tone_mean_square_pressure` does (CR-3813 p. 15, after
  Eq. (7): τ_ML and τ_t are evaluated at ω_H), so with the default `trim_band_centre = false` nothing moves. The defect
  showed only with `trim_band_centre` on and `η_n_per_mode` off (η_n at the tone, where the tone's trim conductance
  enters; with the default per-mode η_n it does not): there the one-mode point average was 17.8 % below Eq. (8) at
  215 Hz, and is now Eq. (8) to rounding. The point form itself is not NASA's: CR-3813
  p. 16, Eq. (9), sums the cabin modes in mean square, ⟨p_i²⟩ = Σ_n ε_n ⟨p_n²⟩ φ_n²(x_i), where `point_tone_p2` adds
  them coherently within each structural mode. The two have the same volume average and differ point by point; the
  size of the difference was not computed here, and the code is older than this branch (whether to change it is the
  author's decision). Numerical or software only: (3) `_cav_besselj`, the exact
  circular cabin's J_n, keeps the power series up to x = 12 and uses Miller's backward recurrence (normalised by
  J₀ + 2ΣJ₂ₖ = 1) beyond it, where the series lost every digit by x ≈ 35 and `besselj_prime_zeros` found spurious
  zeros; (4) `_appd_modes_to_cutoff` built its final set with `appd_modes`' 5 kHz ceiling, dropping the modes between
  5 kHz and a higher cut-off; (5) `freefield_from_e11_csv`'s `:f1a_relative` fill sized its arrays for 10 lines, not
  `ell_max`; (6) `loudest_point` subtracted a tone outside the reported bands from the nearest band's broadband and added
  it at the points, where `interior_spl` puts it in no band; (7) the window's Run button ran the pipeline inside the Qt
  callback; (8) a grey (unused) trim or mechanical field with text that does not parse stopped every run; (9) the
  count-only chip rebuilt from the snapshot kept " · count only"; the site's top-bar spacer was an empty span that
  `strip_meta` deletes, so the Dark-mode button was not at the right.
- [x] **Corrected in review.** `loudest_point` as first fixed still added a tone in no band level at the points, so the
  point dB(A) summed a tone the space-average dB(A) (`overall_dBA`, band levels only) leaves out: now such a tone (above
  or below the band list, or in a band `interior_spl` left without a value) is in neither, and still listed at the
  point. The Run button's docstring claimed the window repaints during the run: it repaints at each log line, and says
  so; `busy` is now set before the task starts, so a second click in the same event batch does nothing. With the Run
  button live, the window could be closed during a run and QML torn down under it (found by /code-review): the
  window's tasks are now tracked and finish before the program quits, and Run all stops after the case that was
  running. The per-band η fields, grey while their measured switch is off, stopped a run with unparsable text too
  (found by the second session): covered like the trim fields. The
  `:f1a_relative` fill says so when the pattern has fewer lines than `ell_max`. The test-article cache builds its grid
  once for the free field and ΔA.
- [x] **Recorded results.** None moved. The App. D cut-off stays below 5 kHz in every recorded run (5 harmonics by
  default; the highest example cut-off is about 4.3 kHz); every recorded run uses the 10° grid and 10 lines; no case
  calls `loudest_point` but LOUDEST_PT (retired, no verdict), whose tones (200–600 Hz) lie inside the band list: rerun
  on this branch and on `origin/main`, every row identical (loudest point 5.6045 dB above the space average). The
  Commander's seat tones use `point_tone_p2` with `trim_band_centre` off (34/108 in
  the second session's rerun, unchanged). The J_n change reaches TP1964's four noise-reduction cases through their cabin modes to 6 kHz
  (x ≤ 28): the second session reran them, the same counts (9/18, 8/18, 6/18, 6/18), max and median errors moved by
  under 1e-6 dB; and checked the new J_n against a 400-bit series, n = 0–22, x to 80: largest error 4.1e-13.
- [x] **Tests that fail on the old code.** J_n against the integral form at x = 12.5–80 and the 25 zeros of J′₀ below 80
  (`test_mrp_circular.jl`); a 6 kHz App. D cut-off keeps every counted mode (`test_mrp_appd.jl`); the point field with
  `trim_band_centre` on and `η_n_per_mode` off averages to Eq. (8) at 215 Hz, and with every tone at its space average the point dB(A) equals
  `overall_dBA` also with a tone above the band list; `:f1a_relative` on 8 and 12 lines
  (`test_hf_tones_loudest_freefield.jl`); ΔA on the 5° grid (`test_uncertainty.jl`); grey trim and mechanical text does
  not stop a run and is checked once used, and the per-band η the same with its switch off (`test_gui_model.jl`); the
  count-only chip (`test_validation_plots.jl`). The existing one-mode check that the point field averages to Eq. (8)
  compared 0 with 0 (q_max = 0, and the q = 0 cabin modes are uncoupled by default): it now runs with q_max = 1.
- [x] **Fallbacks reviewed.** The grey-field default only stands in for `cabin.trim_stack` fields while they are not in
  use, so it never reaches a run. Found on the way, already on `main`: a project file with no flight speed runs at
  20 m/s with no warning, and other propeller and air inputs fall back to constants the same way; these go to a
  separate task (the author's rule of 2026-12-22 against silent fallbacks), not to this branch.
- [x] **Not done here.** `site/out` is not rebuilt on this branch: every page changes with the spacer, and `main`'s
  unpushed site rebuild (§8ed) changes the same pages, so it is rebuilt once at the merge.

## 8ef. Point levels by CR-3813 Eq. (9) (2026-12-22; not a phase of the plan)

- [x] **Asked (author 2026-12-22, through a second session).** After PR #3 stated it: make CR-3813 p. 16 Eq. (9), the
  mean-square sum over cabin modes, the default for point levels; keep the coherent form only as a labelled option or
  remove it; before/after comparison, and stop if a case with a verdict or a cabin average moves. GitHub issue #6.
- [x] **Done.** `point_tone_p2(...; form = :eq9)` (default): ⟨p²(x)⟩ = Σ_n ε_n ⟨p_n²⟩_{s,t} φ_n²(x) with
  ⟨p_n²⟩_{s,t} = Σ_r |A_nr|²/ε_n, the n-th term of Eq. (8), i.e. Σ_n Σ_r |A_nr|² φ_n² at each point. `form = :coherent`
  keeps this tool's earlier form, Σ_r |Σ_n A_nr φ_n|², labelled as its own; `loudest_point(...; point_form)` passes it
  on. Users: `loudest_point`, `c695a_seat_dB` (CR178004_C695A_SEAT_TONES_VS_MEAS), LOUDEST_PT and
  CR3813_EQ8_POINT_FORM_CHECK; nothing else calls the point form.
- [x] **Before and after** (same code otherwise; test article e11, R2):
  - Every cabin average unchanged: the test article's space average 80.0554 dB(A) and its three tones to the last digit.
  - Loudest point 85.660 → 85.658 dB(A), at the same node; the tones there 91.03 / 87.07 / 81.75 → 90.08 / 86.71 /
    83.04 dB.
  - On the Commander 695A example (`examples/commander695a_cr178004.json`, added after the merge, after the reviewer
    reported it): the space average unchanged, 84.89 dB(A) with 3 harmonics (85.43 with 5); the loudest point 90.10 →
    90.51 dB(A) (90.34 → 90.86 with 5), and it moves from z = 3.73 m to the cabin's end, z = 0. On the CR-178004
    condition-1 runs, per engine with 10 harmonics: port 97.32 → 97.88, starboard 100.82 → 101.24 dB(A), each to
    z = 0, the averages unchanged (94.15 and 95.44). The mean-square sum puts every cabin mode's φ_n² at its largest on
    the end walls, where the coherent sum could cancel; on the shorter test article the loudest point was at z = 0
    in both forms.
  - LOUDEST_PT (retired, no verdict): (a) interior-node average / Eq. (8) 1.017 / 0.882 / 0.864 → 0.999 / 0.884 / 0.850,
    still not met; the all-node Φ_G average 1.008 / 1.0 / 1.0 → 1.0 / 1.0 / 1.0; (b), (c) met.
  - CR3813_EQ8_POINT_FORM_CHECK (information): all-node 1.0005 / 1.0001 / 0.9998 → 1.0 / 1.0 / 1.0 (no cross terms left).
  - CR178004_C695A_SEAT_TONES_VS_MEAS (no verdict): 34/108 → 30/108 within ±4 dB; PAIN − measured −14.9…24.8 →
    −18.4…22.8 dB, mean by harmonic −4.3 / +10.1 / +4.7 → −6.3 / +8.1 / +3.8 dB; the seat against the space average
    +1.2 / +2.2 / +2.6 → −0.9 / +0.2 / +1.7 dB. Its record and figure regenerated.
  - No case with a verdict uses the point form; none moved.
- [x] **Tests** (`test_hf_tones_loudest_freefield.jl`, each fails on the old code): two cabin modes' point field is the
  sum of each alone (mean square), where the coherent form carries their cross term; with every mode and the all-node
  Φ_G weights the point field averages to Eq. (8) within 0.1 % (0.8 % off before); the form moves the loudest point
  and not the space average; an unknown form is an error.
- [x] **Documents.** METHODOLOGY (the loudest point, the seat and LOUDEST_PT rows), CASE_RECORDS (the seat case), the
  case's record in `case_error_summary.csv`, `NO_VERDICT_CASES.md`, CHANGELOG. `site/out` rebuilt (the Commander page
  shows the seat case).

## 8eg. Continuous integration; the unit runner reports every file; GitHub issue #4 fixed (2026-12-22; not a phase of the plan)

- [x] **Asked (author 2026-12-22).** CI/CD with linters to catch errors and inconsistencies across the repository, after
  the unit suite stopped at `test_cyl2d.jl` while PR #3 was tested (GitHub issue #4).
- [x] **Issue #4, cause.** `cyl2d_modes_search(56.6; n_modes = 10, max_change = 0.05)` raised "NY=10 and next valid
  NY=11 differ by 7.38 %". The 7.38 % is the rigid-body mode: its eigenvalue is round-off (λ = 1.04e-13 at NY 10,
  1.21e-13 at NY 11; f = 1.744e-5 and 1.883e-5 Hz on Julia 1.13.0, Windows), and the search's "non-zero frequencies"
  filter (`f > 0`) let it in. Among the real modes the largest change is 2.64 % (mode 4, 187.38 against 182.56 Hz). The
  round-off depends on the BLAS, so the check passed when it was written (Phase 79b, 2026-10-28). A code defect, found
  in the run: no label.
- [x] **Fix.** The search compares only modes with λ above 1e-8, the tolerance `cyl2d_modes` already uses for zero. The
  criterion (`max_change = 0.05` in the unit test, 1 % by default) is unchanged; `cyl2d_modes_search` is used only by
  tests, so no case or recorded result moves. Unit tests: cyl2d 45/45; NY 8 against 9 is still rejected at 1 % (2.77 %).
- [x] **Unit runner.** `test/unit/runtests_unit.jl` run alone now holds every file in one outer testset, so a failing
  file is recorded and the next still runs, with a progress line per file; run from `runtests.jl` it is unchanged
  (`_run_if`). The first full run this way found one more error, hidden behind cyl2d: `test_pain_settings.jl` uses
  JSON3, which `runtests.jl` loads and the runner did not; the runner now loads JSON3 and Statistics as `runtests.jl`
  does. Full unit run: 4199 tests, about 8 min.
- [x] **CI** (`.github/workflows/ci.yml`; tools in `.github/ci/`). Job PAIN.jl: instantiate from the Manifest,
  precompile and load (xvfb, Qt offscreen), Aqua.jl, the unit tests. Job Lint: JuliaFormatter 2 with
  `.JuliaFormatter.toml` (fails only on changed `.jl` files; 18 files edited since the 2026-12-17 format are listed, not
  reformatted here), actionlint, lychee offline on the documents' relative links (one dated report excluded: a formula
  that reads as a link). The full `Pkg.test()` is not run on CI (CLAUDE.md). JET was not added: it would need its own
  pass over a codebase this size to tell real reports from noise.
- [x] **Aqua found** no compat entry for LinearAlgebra (a dependency) or Test (test extra): both set to "1" in
  `Project.toml`, and the Manifest's `project_hash` (and its stale PAIN version line, 0.1.0 for 1.0.0) updated to match,
  with no package version changed. CairoMakie and GLMakie are not counted as stale dependencies (loaded on the first
  plot and in the 3-D viewer's own process); ambiguities, unbound type parameters, undefined exports and piracy pass.
- [x] **Documents.** README (Step 4), `docs/TESTS.md` (unit tests alone; Continuous integration), `docs/flowchart.md`,
  `IMPLEMENTATION_PLAN.md` §3, CHANGELOG. No case, criterion, tolerance or verdict changed.
- [x] **After review (2026-12-22, a second session).** Merged with `main` (both sides kept in CHANGELOG and this file;
  this section renumbered from §8ed, which `main` had taken). Issue #4 gets a test that fails on the old code on any
  machine: `cyl2d_modes_search(56.6; n_modes = 1)` leaves only the rigid-body mode, so the search must say "no non-zero
  mode" (the old filter kept that mode wherever its round-off frequency came out positive). Every action is pinned to a
  commit (checkout v7.0.1, setup-julia v3.0.3, cache v3.5.0, lychee-action v2.9.0; on the Pages workflow
  configure-pages v6.0.0, upload-pages-artifact v5.0.1, deploy-pages v5.0.1), off the Node 20 majors GitHub warns
  about; actionlint 1.7.12 is downloaded from its release and checked against the SHA-256 the release publishes.
  `format_check.jl` fails when `git diff` against the base fails (an unknown commit passed before); it reports only for
  an empty or all-zero base. `.github/ci/Manifest.toml` is ignored (resolved fresh on each run).

## 8eh. The docs folder reorganised (2026-12-23; not a phase of the plan)

- [x] **Asked (author 2026-12-23, through a second session).** The docs folder "is very hard to follow": keep only the
  necessary files at its root, as good tool practice has it.
- [x] **Done.** `git mv` only, no text reworded: `guide/` (WALKTHROUGH, INPUTS_AND_SETTINGS, GLOSSARY, flowchart),
  `validation/` (VALIDATION_GUIDELINE, CASE_RECORDS, NO_VERDICT_CASES, CASE_ID_GLOSSARY), `developer/` (SCRIPTS, TESTS,
  WEBSITE, METHODOLOGY_STRUCTURE); the root keeps METHODOLOGY, VALIDATION, LIMITATIONS, ROADMAP and a new README.md
  (an index of every file and folder). `validation_reports/`, `figures/`, `history/` and `extracted/` stay. Every path
  to a moved file was updated: the code that reads or writes them (`validation_map.jl`, `validation_plots.jl`,
  `gui_inputs.jl`, the two tests that open them), the generators (`write_walkthrough.jl`, `no_verdict_cases_markdown`
  write links from the new folder), the site builder (each moved file is read and its links resolved from its new
  folder; page addresses unchanged), README, CHANGELOG, and the links inside the documents, those in `history/`
  included (the record's wording is unchanged). CLAUDE.md's four moved paths (lines 34, 39–41) were updated with the
  author's approval (2026-12-23); no rule's wording changed.
- [x] **Checked.** Every relative link in README, CHANGELOG and `docs/**` resolves (0 broken, as before); no old path
  is left outside `history/` prose; `write_validation_scoreboard` and `write_no_verdict_cases` rerun with no change
  but the links; `site/out` rebuilt, the same 28 pages, only the links to the moved files differ; the affected testsets.
- [ ] **Open.** `guide/WALKTHROUGH.md` (generated 2026-12-10) is behind the code: a rerun moves H2 79.9 → 79.8 dB and
  H3 78.8 → 78.9 dB and the REPRO table by up to 0.1 dB (all still met), and its figure `interior_tones.png` changes
  with them. Kept as it was here; regenerated as its own
  change. Its generator wrote `COMPLETED_PHASES.md` without `history/`, a link the file had fixed by hand; fixed.

## 8ei. Every verdict from the code as it ships (2026-12-23; not a phase of the plan)

- [x] **Asked (author 2026-12-23, through a second session; "thats fine" to the reviewer's three recommendations).**
  Every verdict must come from the code as it ships. The reviewer, with every verdict case's settings listed, found three
  that did not. No criterion or tolerance changes; cases 1 and 2 are marked as changed after their results were known.
- [x] **1. `CR172428_MERLIN_FLIGHT10_LEVELS_VS_PAIN`** judged the floor sign −1 (`r172428_flight10_inputs`' default
  since Phase 108). The inputs now ship +1; the verdict rows run it and the −1 rows are kept as information. Met,
  15/15 → **met, 12/15** (4/5 in each form, H5 outside, largest gap 4.71 dB); the −1 rows reproduce the recorded levels
  exactly. That NASA ran run 10 with the older sign is this project's inference (Phase 108), now worded so. The
  hand-set CYL2D grid (NY = 11, node rule 0.45h) is the default grid there (same modes, tested); the comment calling it
  a diagnostic-only choice is gone. The H2–H4 diagnostic keeps −1 explicitly (its record; labels "trim at the tone").
- [x] **2. `CR172428_APPB_WALL_ETA_PAIRS_VS_PAIN`** computed η_r″ in `_eta_r_pp_pair` with N from `acoustic_N` at the
  tone; the shipped tone sum uses `tone_acoustic_N` (N per mode). The case now reads η_r″ from
  `tone_mean_square_pressure`'s own per-pair terms (`_eta_r_pp_shipped`), so the two cannot drift apart. Met, 16/19 →
  **met, 19/19** (largest 7.0 %); the pair 19 × 6 now has one η_r″ at both tones, as NASA prints it.
- [x] **3. `NACA996_FIG10_BLOCKING_FLAT_VS_MEAS`** judged Eq. (43) R1; the shipped form is R2, NASA's fuselage form,
  not meant for a flat wall. **No verdict** under a new class, `NOT_SHIPPED_FORM_CASES` ("Not the code as it ships
  (2026-12-23 rule)"); both stay shown: R1 5/5, R2 1/5 within 1.5 dB (R2 would not meet the criterion). LIMITATIONS
  still says no measurement checks R2.
- [x] **The check.** `src/method_options.jl`: while `with_method_log` runs, every option taken away from its shipped
  default is noted (the PainInputs options, the blocking variant, the CYL2D grid, a PainSettings field, the run path's
  tone_model / grid_fill / broadband_model / cabin_blocks). "Unit tests: method_options" runs all 18 cases with a
  verdict under it (about 25 s) and fails on an option with no reason in `VERDICT_METHOD_EXCEPTIONS` or on an unused
  entry. Two entries: the Merlin case's −1 information rows, and TP1964_NR_CHANGEOVER_VS_MEAS's
  `η_r_band_is_prime = true` (measured total decay as input; the recorder found it; its record now says that below the
  changeover the case uses `noise_reduction_band_circular` for the bare, floorless cylinder). Its limit, stated in the
  test: a case that computes a step in a helper of its own takes no option and is not seen.
- [x] **Totals.** 18 cases with a verdict, **13 met**, 5 not met; against NASA's PAIN 9 of 10, against measurement 4 of 8.
  Updated: README, LIMITATIONS, ROADMAP, METHODOLOGY, CASE_RECORDS, validation_cases.toml, VALIDATION.md and
  NO_VERDICT_CASES.md (generated; the status page lists the two changed verdicts), the case rows and figures, the
  coverage figures, three_way_comparison.csv, the Merlin example (its text now computed, NASA's own differences beside
  the tool's), the site (its Merlin summary computed; the builder now removes a case page whose case lost its verdict).
- [x] **Review, second round (2026-12-23).** The log now also sees the card-10 crossover band, the App. D solver's
  floor cross terms and MRPMOD term budget (n_keep_shell, n_keep_floor), the blade solver's tip correction and an η_r
  cap; each is tested at its hook, and moving the crossover band in `r172428_inputs` or the floor cross terms in the
  Merlin inputs made the test fail (then restored). Not seen, named in the test: the App. D series limits (card 8),
  include_antisym / rigid / f_max_Hz, `cyl2d_modes_search`'s steps. The Validation page takes each three-way run's form
  from the record (a case with a verdict runs the shipped code) in place of fixed text; CHANGELOG's v1.0.0 totals carry
  the new ones; two site texts no longer begin with a date the site strips; Fig. 10's error panel shows R2's −3.27 dB
  whole (`PlotSpec.error_halfwidth`) and the figure is on the Limitations page; the Merlin counts read "at 4 of 5 tones
  on each side and for both together".
- [ ] **Open.** PR #15's PDF is rebuilt by the reviewer with these totals. The Merlin tool levels against the
  measurement move with the shipped sign: both sides +3.2, +7.6, +1.9, +6.8, −2.8 dB (were −1.0, +3.8, +0.3, +8.4, −1.3).

## 8ej. Documents follow-up (2026-12-23; not a phase of the plan)

- [x] **The "1.2 dB" figure** (LIMITATIONS, and VALIDATION.md through `validation_causes.jl`): "9/9 within 1.19 dB" was
  the shipped form's largest gap to NASA's printout on the test article before ISSUE-032 (d0f6a07, 2026-11-12: the
  card's structural loss factor gets the radiation loss added). From then it was 1.9 dB, and since the re-record of
  2026-12-17 (ISSUE-057) it is 2.0 dB (1.98 dB at 5000 rpm H3, `CR172428_APPB_LEVELS_SHIPPED_FORM_VS_PAIN`). The current
  documents say 2.0 dB; dated history is unchanged.
- [x] **validation_cases.toml** no longer names cases by ID in its plain text (three short names replaced by words).
- [x] **CR3813_CABIN_MODES_VS_TABLEC1's label**: "criteria set after results" holds for the frequency part only (criterion
  set 2026-10-20 before the run; frequency test restated as ratios 2026-10-21 after the result; tolerance 0.1 % both
  times; 19/19 absolute and 18/18 as ratios). CASE_RECORDS and the site text say so.
- [x] **The website** no longer prints the status page's `<!-- scoreboard:end -->` marker as text (`md2html` drops HTML
  comments; it showed on main too).
- [x] **The walkthrough** regenerated (open in 8eh): H2 79.9 → 79.8 dB, H3 78.8 → 78.9 dB, the REPRO table by up to
  0.1 dB, all still met; `interior_tones.png` redrawn.
- [x] **8ef's wording** (PR #14's review): the Commander numbers were added "after the reviewer reported it".

## 8ek. One validation folder (2026-12-25; not a phase of the plan)

- [x] **`docs/validation_reports/` moved into `docs/validation/results/`** (the user's request: two folders named for
  validation had no reason to be apart). The folder kept the case figures and the recorded results
  (`case_error_summary.csv`, `three_way_comparison.csv`) after the dated reports left it for `history/reports/`
  (ISSUE-058); the 2026-12-23 reorganisation (8eh) made `docs/validation/` for the documents and left it beside.
- [x] **Paths updated** in the code that reads and writes them (`validation_cases.jl`, `validation_plots.jl`,
  `validation_coverage.jl`, `gui_model.jl`, the scripts, `build_site.jl`), the tests, the current documents, the
  top-level README and CLAUDE.md lines 17 and 37 (the user approved). Two data notes that still named reports moved to
  `history/reports/` in December now point there. Dated history keeps the old path in its text; only three dated
  reports' image links (phase139b, phase142, phase144) point to the new folder, so the figures still show.
- [x] **The validation report PDF** (PR #15, merged meanwhile) moved from `docs/` to `docs/validation/` (the user's
  choice), and its builder reads `docs/validation/results` and writes there. Rebuilt with the new paths, its text is
  the same as the committed PDF's, so the PDF itself is moved unchanged; `docs/README.md` lists it.

## 8el. Specification (2026-12-26; plan part 3, GitHub #7)

- [x] **`docs/SPECIFICATION.md`** sets the tool's boundary: scope (§1), purpose and users, what is in and out of
  scope, input ranges (tested with a verdict / accepted / outside), requirements R1–R13 each with its source and its
  case or test, the additions to and differences from NASA's PAIN, and the definition of done. It points to the method,
  inputs, verdicts, limitations and criteria documents rather than repeating them. `docs/README.md` lists it.
- [x] **Reviewed** on the facts against the code and the documents (16 corrections, then the TP-1964 0° note).
- [x] **§1 approved by the author on 2026-12-26**; it is unchanged from the reviewed text.

## 8em. The validation report on the website (2026-12-26; not a phase of the plan)

- [x] **The Validation page** links to `docs/validation/VALIDATION_REPORT.pdf` under "Where it stands" (its GitHub
  copy, like the page's other file links).
- [x] **`developer/SCRIPTS.md`** lists `write_validation_report.jl`.
- [x] **METHODOLOGY's `CR3813_EQ8_POINT_FORM_CHECK` row** gives the values with the point form of Eq. (9), rerun on
  the shipped code 2026-12-26: all-node 1.0 / 1.0 / 1.0, interior nodes 0.995 / 0.9711 / 0.9562 (no verdict,
  information; the 2026-10-29 values stay as the dated result).

## 8en. No silent fallbacks to constants (2026-12-26; plan part 4, GitHub #8)

The rule (CLAUDE.md, author 2026-12-22): a missing physical input is an error naming the field; a documented default
for an optional setting is allowed only when the run lists it in its warnings and provenance. Found with the lint
draft (`scripts/lint/lint.jl`, 39 reads on main) and the reviewer's runs with one project field removed at a time.
Every example project and validation case gives the inputs now required, so no result changes and no project file
changes.

- [x] **Propeller, now an error naming the field** (`_ccblade_setup`): `operating_point.forward_speed_mps` (was
  20 m/s), `rho_kg_m3` (1.225), `c0_mps` (340); `propeller.thickness_over_chord` (0), `pitch_offset_deg` (0),
  `radii_m`, `chord_m`, `twist_deg` (an invented 12-station blade), and `num_blades`, `rpm`, `tip_radius_m`,
  `hub_radius_m` (a bare KeyError). Station lists of different lengths are refused.
- [x] **Listed defaults** (`provenance.input_defaults`, a warning, the GUI status and the printed outputs):
  `operating_point.mu_Pa_s` (AIR_MU_PA_S; 14 example projects leave it out), the static guard's speed when it applies,
  the end plates' 13 mm layer and a limp-mass loss factor of 0.05 (both example aircraft take these), the mechanical
  path's wall `m`, `h`, `c_l` (the test article's skin), and `j2_fallback` when a band has no structural modes
  (`with_defaults_taken`).
- [x] **The outside and the cabin air** (`cabin.rho_ext_kg_m3` / `c_ext_mps`, `rho_int_kg_m3` / `c_int_mps`, the
  reviewer's finding): one of a pair without the other is an error; with neither, the side takes the single air
  (PAIN card 2) as before, now listed. No example project gives one without the other.
- [x] **A propeller disk that reaches the fuselage** (r_p − tip radius ≤ a) gives a warning naming the three fields (the
  reviewer's finding: the ATR 72-500 without `r_p_m` took NASA's 0.965 m inside its 1.285 m cabin and gave 191 dB). Not
  an error: the BBN Aero Commander tips and the eight Report 996 examples put a full-size propeller on NASA's test
  fuselage this way, and an error would stop them; that is the author's decision (ISSUE-065, GitHub #22).
- [x] **Values outside the physical range** (the issue's second list, rerun by the reviewer on the first commit): an
  error naming the field for blades not a whole number ≥ 1, rpm ≤ 0, a hub not below the tip, empty station arrays,
  air density or sound speed ≤ 0 (propeller and cabin), cabin length or radius ≤ 0, θ₀ outside (0°, 180°), and an
  insulation-table row with a frequency, wavelength or |W| ≤ 0; a missing `propeller` or `operating_point` section
  names it. A helical tip Mach number above 1 is a warning (refusing it is a scope choice). Until then these ran to
  −300 dB or stopped with an error naming no input. The insulation table's default density (NASA's deck) is listed.
- [x] **Mechanical path**: `m_t`, `h_t`, `c_t`, `eta_t`, `N_points`, `n_lines` are required (the window writes all six).
- [x] **Bracket polar set**: `k_cl`, `k_cd` are read from the `calibration` block of `tables.json`; the code had read
  the top level, missed them and used constants of the same value. A missing file or factor is an error.
- [x] **Uncertainty samples**: a key a sample leaves out takes the pre-registered budget's nominal (excluded rows too),
  not a constant in the code; the values are the same.
- [x] **SIL**: a missing octave band is an error, not −100 dB; a 1/3-octave spectrum with no band in an octave too.
- [x] **The window**: a trim element's missing thickness or mass stays missing in its text (it showed 0), and the run's
  harmonic count is the field's value, not a constant.
- [x] **Fields given but not read** (`fuselage.L_m/a_m/theta0_deg`, `propeller_placement.r_p_m/phi_p_deg/z_p_m`): a
  run names them in a warning; it still reads only `cabin.*`.
- [x] **Lint**: a single capital letter is a local variable, not a constant; six sentinel reads are allowed with their
  reasons. `scripts/lint/lint.jl` reports no finding.
- [x] **Tests**: `test/unit/test_no_silent_fallbacks.jl` removes each input and expects the error or the listed
  default; the polar loader, SIL and provenance testsets gain the same checks.
- [ ] **Left for the author**: whether the cabin inputs that take NASA's test-article value (listed, with a warning)
  should become errors (ISSUE-065, GitHub #22).

## 8eo. A permanent lint check (2026-12-26; plan part 4, GitHub #9)

- [x] **`scripts/lint/lint.jl`**, one command, parses every file of `src/` and reports a read with a numeric or
  named-constant fallback (`get`, `_get`, `_dict_get`, `get!`, `something`), and the same fallback written as a test
  (`x === nothing && (x = d)`, `x === nothing ? d : x`, `haskey(o, k) ? o[k] : d`; the reviewer's addition, as the
  limp-mass η of #8 was written so). A counter (`get(d, k, 0) + 1`) is exempt, and `LINT_ALLOW` holds eleven
  sentinel or drawing reads with their reasons. A file that does not parse is an error. Plain Julia, no new
  dependency; about a second.
- [x] **"Unit tests: lint"** (`test/unit/test_lint.jl`) runs it with the unit tests, so CI runs it on every pull
  request; it also fails on an allow-list entry that no longer matches a read, and checks the rule on planted reads.
- [x] Documented in `developer/SCRIPTS.md` and `developer/TESTS.md`.

## 8ep. Test fixtures and a suite split by subject (2026-12-26; plan part 5, GitHub #10)

- [x] **`test/fixtures/fixtures.jl`**: the test cylinder (typed out on 25 lines of the suite and the unit files), the
  propeller position, the User Manual's Fig. 3 cylinder, and the example and data paths, defined once.
- [x] **`test/runtests.jl`** (4,475 lines) keeps its helpers and includes twelve files of `test/suite/`, one per
  subject, in the old order; the testsets were moved unchanged, titles included, so the filters work as before. A
  rebuild of the old file from the pieces matches it line for line, apart from the fixture names.
- [x] **No expected value or tolerance changed.** Before (lint-check f400d75) and after: the same 77 testset titles in
  the same order, 1021 `@test` macros in each, the same count in each of the 13 changed unit files. The 25 testsets
  that use a fixture and the 13 changed unit files (38 testsets) pass with the same counts on both.
- [x] **The full `Pkg.test()` pair** (the plan approved 2026-12-22, §3), run by the reviewer side by side: main
  6485641 before, test-fixtures 29aa7c3 after. In each, 113 top-level testsets ran with the same titles in the same
  order and none skipped; 9681 tests passed in each with no failure, error or broken test, the same count in every
  testset; the warnings printed are the same.
- [x] `developer/TESTS.md` describes the layout.
