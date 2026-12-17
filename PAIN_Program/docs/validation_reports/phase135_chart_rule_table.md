# Phase 135f: the chart rule applied to the 43 cases that carry a verdict

Written 2026-11-10. The rule (author, 2026-11-09): a case is on the coverage chart only if it runs the shipped code, every input that enters its compared quantity is printed or measured, and it is compared with a measurement or with NASA's program output. The sorting is the one the author approved on 2026-11-09 (ISSUE-029, "Yes, use it"). The verdict and counts below are read from `case_error_summary.csv` (generated 2026-11-02); all 43 case names exist there and their verdicts agree with ISSUE-029. The columns "shipped code" and "inputs complete" come from the case texts in VALIDATION_GUIDELINE §2.13 and the phase reports; they have not been re-derived from the runners. A row that the code contradicts goes back to the author before any flag changes. The flags in `src/validation_cases.jl` change in the phase that owns each case.

Totals: 18 stay on the chart (11 met, 7 not met), 2 move inside a parent case, 5 are checked first, 15 become diagnostics, 3 are retired.

| Case | Now (summary) | Runs the shipped code | Inputs complete | Compared with | Outcome |
|---|---|---|---|---|---|
| NACA996_THRUST_TORQUE_VS_MEAS | not met 24/32 | yes | yes (blade and polars printed) | measurement | keep |
| NACA996_FIG12_HARMONICS_VS_MEAS | met 32/40 | yes | yes | measurement | keep, needs independence record |
| NACA996_FIG13A_H1_VS_MEAS | met 14/14 | yes | yes | measurement | keep, needs independence record |
| NACA996_FIG14_HARMONICS_VS_MEAS | met 24/24 | yes | yes | measurement | keep, needs independence record |
| PEREIRA_FIG7_PHASE_SHIFT_VS_MEAS | met 3/3 | yes | yes | measurement | keep |
| PEREIRA_FIG8_DIRECTIVITY_VS_MEAS | not met 10/14 | yes | yes | measurement | keep |
| PEREIRA_FIG9_HARMONICS_VS_MEAS | not met 15/18 | yes | yes | measurement | check: probable duplicate of PEREIRA_FIG8_DIRECTIVITY_VS_MEAS (settled here, see below) |
| TN1546_SECTION_POLARS_VS_MEAS | not met 40/61 (verdict rows 13/26) | yes | yes | measurement | diagnostic: tests an input, not the tool |
| NACA996_P12_PHASE_VS_MEAS | not met 0/1 | yes | no: the two measurement stations are not stated | measurement | diagnostic |
| NACA996_FIG10_BLOCKING_FLAT_VS_MEAS | met 5/5 | no: runs R1 blocking, the default is R2 | yes | measurement | check in Phase 144 |
| CR3813_FIGE12_BLOCKED_SPL_VS_PAIN | not met 29/31 | no: R1 blocking | yes | hand-read curve (spread 2.91 dB against 3.41 dB tolerance) | diagnostic |
| CR172428_P68_BLOCKING_VS_PRINTED | met 6/6 | yes | yes | the equation written out | unit check (decided) |
| CR172428_LEVELS_VS_MEAS | not met 5/9 | yes | yes | measurement | keep |
| CR172428_DB_VS_MEAS | not met 1/3 | yes | yes | measurement | row of CR172428_LEVELS_VS_MEAS |
| CR172428_DBA_VS_MEAS | not met 1/3 | yes | yes | measurement | row of CR172428_LEVELS_VS_MEAS |
| CR172428_TABLE12_ETAT2_LEVELS_VS_PAIN | met 9/9 | yes | yes | NASA's program output | keep |
| CR3813_FIGE16_TONES_APPB_FIELD_VS_MEAS | met 4/6 rows | yes | yes | measurement and NASA's prediction | check: same field as CR172428_LEVELS_VS_MEAS (settled here, see below) |
| CR3813_FIGE16_TONES_APPB_FIELD_MEAS_DAMPING_VS_MEAS | met 5/6 rows | no: measured damping in place of the tool's model | yes | measurement | diagnostic |
| CR172428_APPB_LEVELS_PRINTED_FORM_VS_PAIN | not met 5/9 | no: old program form | yes | NASA's program output | diagnostic (decided) |
| CR172428_DB_PRINTED_FORM_VS_PAIN | not met 0/3 | no: old program form | yes | NASA's program output | diagnostic (decided) |
| CR172428_DBA_PRINTED_FORM_VS_PAIN | not met 0/3 | no: old program form | yes | NASA's program output | diagnostic (decided) |
| TP1964_NR_CHANGEOVER_VS_MEAS | not met 9/18 | yes | yes | measurement | keep |
| TP1964_NR_VS_MEAS | not met 6/18 | no: without the changeover | yes | measurement | diagnostic |
| TP1964_NR_VS_NASA_PRED | not met 6/18 | no: without the changeover | not established (NASA's inputs) | NASA's program output | diagnostic |
| TP1964_NR_CHANGEOVER_VS_NASA_PRED | not met 8/18 | yes | not established (NASA's inputs) | NASA's program output | check in Phase 138 |
| CR3813_FIGE21_E22_NR_VS_PAIN_AND_MEAS | not met 5/35 | no | yes | NASA's output before its corrections | diagnostic |
| CR3813_FIGE22_HF_NR_VS_PAIN | not met 1/4 | yes | no: NASA's routine is not printed | NASA's program output | diagnostic |
| E22_BR | not met 0/4 | no: sound bridges are not the default | no: assumed | measurement | retire |
| NR_PROP_TP2444_BR | not met 1/7 | no: an addition | no: assumed | measurement | retire |
| NR_PROP_TP2444_PF | not met 1/7 | no: an addition | no: assumed | measurement | retire |
| TP2444_PROP_NR_VS_MEAS | not met 1/7 | yes | no: wrong trim (TP-2444 prints its own) | measurement | diagnostic until Phase 137a′ |
| CR3813_APPD_SOLVER_VS_TABLED1 | met 32/32 | yes | yes | NASA's program output | keep, needs independence record |
| CR172428_MERLIN_STRUCT_MODES_VS_PAIN | not met 197/221 | yes | reference file is partial | measurement | keep, re-run in Phase 142 |
| CR3813_CABIN_MODES_VS_TABLEC1 | met 59/59 | yes | yes | NASA's printed modes | keep |
| CR172428_APPB_CABIN_EPS_VS_PAIN | met 48/48 | yes | yes | NASA's printed modes | keep |
| CR172428_CABIN_FREQ_341MPS_VS_PAIN | met 127/128 | yes | yes | NASA's printed modes | keep |
| CR172428_CABIN_MODES_3_AIRCRAFT_VS_PAIN | not met 57/168 | no: a grid rule the code does not use | yes | NASA's printed modes | diagnostic now; back after Phase 140 |
| CR172428_APPB_CABIN_ETA_VS_PAIN | not met 12/46 | no: old program form | yes | NASA's program output | diagnostic (decided) |
| CR172428_P85_CABIN_ETA_ETAT2_VS_PAIN | met 3/3 | not established (may be the form before the band-centre rule) | yes | NASA's program output | check (settled here, see below) |
| CR172428_P85_CABIN_ETA_ETAT2_BAND_RULE_VS_PAIN | met 3/3 | yes | yes | NASA's program output | keep |
| CR172428_APPB_WALL_ETA_PAIRS_VS_PAIN | met 16/19 | yes | yes | NASA's program output | keep, needs independence record |
| CR172428_APPB_WALL_ETA_VS_PAIN | not met 17/32 | yes | yes | NASA's program output | keep |
| CR3813_FIGE14_CABIN_LOSS_VS_PAIN | not met 7/18 | yes | yes | NASA's calculated curve | keep for now (Phase 139) |

## The three rows this step settles (read 2026-11-10; no run, no code changed)

- **PEREIRA_FIG9_HARMONICS_VS_MEAS: yes, a duplicate.** In `pereira_results.csv` the six Fig. 9 reference values (H1 and H2 at 0°, 20°, 40°) differ from the Fig. 8 values at the same angles by 0.01 to 0.15 dB (largest +0.15 dB at 20°, H1). The tolerances are 1.7 and 3 dB. The same measurement, so the case is a row of PEREIRA_FIG8_DIRECTIVITY_VS_MEAS, not a bar. The flag changes in Phase 141 ([CONFIRM]).
- **CR3813_FIGE16_TONES_APPB_FIELD_VS_MEAS: yes, the same measurement and field.** The runner's own label reads "field and measurement seen together in CR172428_LEVELS_VS_MEAS"; it runs the shipped pipeline on the printed field at 4000 rpm with the T1 gate (±4 dB of the measured mean, or inside the envelope and ±4 dB of NASA's prediction). A variant of CR172428_LEVELS_VS_MEAS's 4000 rpm points, so by the rule on new cases it is a row of that case. `CR3813_FIGE16_TONES_APPB_FIELD_MEAS_DAMPING_VS_MEAS` is already a diagnostic.
- **CR172428_P85_CABIN_ETA_ETAT2_VS_PAIN: not the shipped form.** The verdict rows use η_n with the trim evaluated at the mode frequency (the form of Phase 93); the band-centre value that the shipped tone sum uses is printed in the same text as "information". The shipped rule is the verdict of `CR172428_P85_CABIN_ETA_ETAT2_BAND_RULE_VS_PAIN`. So `CR172428_P85_CABIN_ETA_ETAT2_VS_PAIN` becomes a diagnostic.

Effect on the chart: the sorting of ISSUE-029 had 18 bars. With PEREIRA_FIG9_HARMONICS_VS_MEAS and CR3813_FIGE16_TONES_APPB_FIELD_VS_MEAS gone to rows and CR172428_P85_CABIN_ETA_ETAT2_VS_PAIN a diagnostic, the counts are unchanged (those three were among the "check" rows, not the 18). The 18 bars stay 11 met and 7 not met; the diagnostics become 16, the cases inside a parent become 4 (the two dB rows, PEREIRA_FIG9_HARMONICS_VS_MEAS, CR3813_FIGE16_TONES_APPB_FIELD_VS_MEAS) and the "check" rows fall from 5 to 2 (NACA996_FIG10_BLOCKING_FLAT_VS_MEAS in Phase 144, TP1964_NR_CHANGEOVER_VS_NASA_PRED in Phase 138): 18 + 4 + 2 + 16 + 3 = 43.

**Open:** the flag changes themselves (`src/validation_cases.jl`), which wait for [CONFIRM] in the phase that owns each case.
