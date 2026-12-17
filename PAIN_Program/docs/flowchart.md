# PAIN recreation flowcharts

| Diagram | What it shows |
|---------|---------------|
| [1. Overview](#1-overview) | Total flowchart: aircraft + e11 → grid → cabin → checks |
| [2. NASA validation (e11)](#2-nasa-validation-e11) | Measured free-field → GEXT → cabin → T1/T2 |
| [3. Aircraft validation](#3-aircraft-validation) | BEMT+F1A source and experiment checks |
| [4. Shared cabin model](#4-shared-cabin-model) | Blocking, modes, trim, PAIN main |
| [5. Coverage chart](#5-coverage-chart) | The chain stages each case runs (GUI Coverage tab) |

Colour key in diagrams: green = check exists and passes as stated; orange = planned / differs / calibrated; blue = calibrated surrogate; red = blocked / fail. **Status and evidence live in the tables under each diagram**, not inside nodes. Detail: `IMPLEMENTATION_PLAN.md`.

## Status

- **2026-12-16 (defaults and window inputs):** the insulation table a run takes when it names none is NASA's per-band PF-105 deck (`default_insulation_table()`, CR-172428 App. D; was CR-3813 Fig. A-2), in `phase3_trim` and a project stack alike, and the reported bands default to the deck's 21, 50 Hz–5 kHz (`default_bands()`; were 63 Hz–8 kHz). The wall mass rule is one function the pipeline and the window share (`wall_mass_used`). The window fills in, shows and writes every value a run uses (the outside air is the Flight tab's for the propeller and the wall alike), greys out computed and NASA values, and waits for empty inputs. The flow is unchanged; the trim and bands boxes take the new defaults.
- **2026-11-15 (Phase 155 closed):** run 10 field H1–H5 and the upsweep side (field mirrored about the propeller line, CR-172428 App. A item 5) in the CR-172428 flight case; flow unchanged.
- **2026-11-14 (turboprop scan):** Phases 155–156 planned; flow unchanged.
- **2026-12-14:** §1: the polar boxes are Stage 0 (the XFOIL box says its tables are made ahead of time); Stage 1 names the methods with their packages, BEMT (CCBlade.jl) and F1A (AcousticAnalogies.jl); §3 labels the same way.
- **2026-12-10 (window default):** no flowchart change; the window opens on the scale Hartzell project (the generic twin turboprop project was removed).
- **2026-12-10 (later):** no flowchart change; the window's blocking form moved to Numerics: Blocking and "Cabin blocks" became "Modes and broadband from" (Structure tab), labels only.
- **2026-12-10 (ISSUE-055 closed):** no flowchart change; the GUI gains a picture-taking hook for the website (`main(; guide_dir)`), and the website's user guide follows this chain tab by tab.
- **2026-12-01 (ISSUE-051 closed):** "post-hoc" replaced by the labels calibrated, fixed using its own data, and criteria set after results, in case labels and status pages; no verdict changed; flow unchanged.
- **2026-12-01 (ISSUE-052 closed):** CR3813_APPD_SOLVER_VS_TABLED1 carries no verdict (calibrated: the diagonal floor form was selected by matching Table D-1); the structural block keeps its verdict through CR172428_MERLIN_STRUCT_MODES_VS_PAIN; flow unchanged.
- **2026-11-23 (ISSUE-048 ground diagnostic; ISSUE-048 and 049 closed):** Report 1377 ground rows compared once at rest; no case, no code change in the chain (the XFOIL runner gained a ground mode); both tickets closed, inputs could not be found; flow unchanged.
- **2026-11-22 (ISSUE-047 closed):** Report 996 sections from the published NACA 16-series definitions, polars and cases re-run; flow unchanged.
- **2026-11-14 (Phase 154 closed):** Report 996 blade angle from its own Fig. 3(c); flow unchanged.
- **2026-11-22 (Phase 156 closed):** NACA Report 1377 flight data added and compared once; no case, no code change in the chain (the polar loader reads the new section names); flow unchanged.
- **2026-11-14 (ISSUE-043 closed):** cause of the forward-flight displacement found in two blade inputs; nothing changed; flow unchanged.
- **2026-11-14 (ISSUE-043 diagnostic):** loaded side of Report 1012 read and compared once; flow unchanged.
- **2026-11-14 (Phase 153 closed):** forward-flight loads data added and compared once; no case, no code change; flow unchanged.
- **2026-11-14 (Phase 152 closed):** search and scan only; flow unchanged.
- **2026-11-11 (ISSUE-036, 038 closed):** uncertainty cache on the pipeline's mode cut-off; flow unchanged.
- **2026-11-11 (ISSUE-034, 037 closed):** CR3813_FIGE14_CABIN_LOSS_VS_PAIN without a verdict (input rule); flow unchanged.
- **2026-11-11 (ISSUE-033 closed):** CYL2D runs on NASA's printed grid at every floor angle; flow unchanged.
- **2026-11-11 (ISSUE-031 closed):** published prediction on the gate shown on the chart; flow unchanged.
- **2026-11-11 (ISSUE-039 closed):** investigation only; flow unchanged.
- **2026-11-11 (ISSUE-032 closed):** card structural loss factor is η_r^struc; radiation added; flow unchanged.
- **2026-11-11 (ISSUE-041 closed):** new case CR172428_MERLIN_WALL_ETA_VS_PAIN; flow unchanged.
- **2026-11-11 (ISSUE-040 closed):** case list shortened, files renamed; flow unchanged.
- **2026-11-11 (Phase 150 closed):** 48 cases retired; flow unchanged.
- **2026-11-11 (Phase 149 closed):** documents only; flow unchanged.
- **2026-11-11 (Phase 148 closed):** documents split; flow unchanged.
- **2026-11-11 (Phase 147 closed):** map retired; flow unchanged.
- **2026-11-11 (Phase 151 closed):** display only; flow unchanged.
- **2026-11-11 (Phase 146 closed):** plain titles; flow unchanged.
- **2026-11-11 (Phase 145 closed):** summary text only; flow unchanged.
- **2026-11-11 (Phase 144 closed):** Eq. (43) traced to CR-159668's printed fit; flow unchanged.
- **2026-11-11 (Phase 143 closed):** CR3813_FIGE12_BLOCKED_SPL_VS_PAIN on one reference curve; flow unchanged.
- **2026-11-11 (Phase 142 closed):** `CR172428_MERLIN_STRUCT_MODES_VS_PAIN` met on the settled reference file; flow unchanged.
- **2026-11-11 (Phase 141 closed):** source-chain labels and the Report 996 unscaled second line; flow unchanged.
- **2026-11-11 (Phase 140 closed):** CYL2D grid from the printed rule (NK from the floor angle); the small-cabin grid spread is a stated uncertainty; flow unchanged.
- **2026-11-11 (Phase 139 closed):** the band-centre idea for the trim loss term is not supported; no default changes; flow unchanged.
- **2026-11-10 (Phase 138 closed):** the two TP-1964 ref. 2 cases and `CR3813_FIGE22_HF_NR_VS_PAIN` carry no verdict (inputs not printed); flow unchanged.
- **2026-11-10 (Phase 137 closed):** ISSUE-026 closed; flow unchanged.
- **2026-11-10 (Phase 137a′):** `TP2444_PROP_NR_VS_MEAS` stays information (TP-2444's lining has no printed acoustic table; CR-172428's PF-105 does not match its weight). Flow unchanged.
- **2026-11-10 (Phase 137a):** `NR_PROP_TP2444_BR`, `NR_PROP_TP2444_PF` and `E22_BR` retired as cases (additions not shipped, on assumed inputs); `propeller_field_band_nr` removed. Flow unchanged: the bridge option stays off by default.
- **2026-11-10 (Phase 147):** the block validation map is retired: the GUI tab, its canvas and §0's Mermaid map are gone; §5 below is now the coverage chart. Diagrams 1–4 are unchanged. Phase 140: CYL2D builds its grid by the rule NASA printed (CR-165869 pp. 60–62), grid size from the floor angle. Phase 143: the E-12 blocking reference is the mean of the two digitization passes.
- **2026-10-24:** Closure register (`VALIDATION_GUIDELINE.md` §2.14): every not-met case mapped to its cause class; no open code defect.
- **2026-10-24:** Phase 67: `TN1546_SECTION_POLARS_VS_MEAS` on A_GEO (XFOIL vs TN 1546 measured c_l, not met 9/60), `NACA996_F1A_CHORDWISE_VS_COMPACT` on A_AMP (compact vs chordwise loading ≤ 0.27 dB): the Report 996 source misses come from the section polars.
- **2026-10-24:** Phase 66 (A_LOADS / A_AMP): `CODE_BEMT_MOMENTUM_IDENTITY`, `CODE_BEMT_TIP_LOSS_VS_HAND`, `CODE_BEMT_INTEGRALS_CHECK`, `CODE_BEMT_SIMILARITY_IDENTITY` on A_LOADS; `CODE_F1A_VS_GUTIN_OFF_PLANE` (not met 4/5, near-null phase), `CODE_F1A_VS_GARRICK_WATKINS`, `CODE_F1A_THICKNESS_VS_COMPACT`, `CODE_F1A_PROPERTIES_CHECK` on A_AMP; the shared CCBlade set-up is `_ccblade_setup`, the F1A step `_f1a_harmonics`.
- **2026-10-24:** Phase 65: the 160-point grid runs z_k = z_p − x₃ from the propeller plane (User Manual pp. 8–9, App. E p. E-8), z_p = 0.662 m for the test article (was mirrored, z_p = 0.90 m). Phase 62: each map block has a proving case with its own figure (12 new: `MANUAL_F1A_PEAK_ON_PROP_LINE_CHECK` on X_F1A, `FF_E11_MAP` on X_FF, `CODE_SOURCE_PASSTHROUGH_IDENTITY` on X_SRC, `CR3813_EQ43_GAIN_RANGE_CHECK` on X_BLK_OUT, `CR3813_APPE_STRUCT_INPUTS_CHECK` on X_MRP_IN, `MRP_SHAPE_NORM` on X_MRP_OUT, `CR3813_CABIN_GEOMETRY_VS_HAND` on X_CYL_IN, `CYL2D_WEYL` on X_CYL_OUT, `CR3813_PE9_TRIM_INPUTS_CHECK` on X_TRIM_IN, `CR3813_TRIM_PASSIVITY_CHECK` on X_TRIM_OUT, `MANUAL_CABIN_INPUTS_CHECK` on X_PAIN_IN, `CODE_AIRCRAFT_DBA_BAND_SUM_CHECK` on A_CABIN). Phase 63: the structural mode animates in the Cabin modes tab. Phase 64: unit tests for every function (`test/unit/`); the CODE_F1A_VS_GUTIN reference is now the exact Gutin sum over the BEMT annuli (Δ = 0.03 dB). The GUI Run tab is the aircraft pipeline only; E-11 / synthetic inputs are PAIN verification (Validation tab).
- **2026-10-23:** Phase 61 (P_REPRO): NASA's pre-correction floor sign does not reproduce CR-3813's runs (`REPRO_18b_PRE` 1/3, `E21_PRE` 1/4, `CR3813_FIGE22_HF_NR_VS_PAIN` 1/4); not explained by the documents. T2's high-frequency gap is recorded as a limitation of PAIN's method (NASA's own E-22 output is 32–44 dB above measured; the code is within 2–8 dB of NASA). Phases 59–60 closed (Sharp bridges option on P_EQ8/P_MEAS: `SHARP_PANEL_D`, `NR_PROP_TP2444_BR`, `E22_BR`, `T2_MEAS_EXT_BR`; App. D mode extension not adopted). Phases 50–58 closed (`NR_PROP_TP2444_PF` on P_MEAS; `sparse_guard`, Ritz `include_floor`/`include_stiffeners` options; Q22 closed). Phase 48 (P_FF / P_MEAS): `RP1218_BPM_VS_NASA_CODE` met; `PROP_BB_FIG14`, `PROP_BB_FIG17`, `T2_PRED_BB` not met. Phase 49 (P_EQ8 / trim): Eq. (20) sums the modes below the band, as printed; no in-theory input correction for T2's high-frequency gap (NASA: the trim model is valid to about 1 kHz). Phase 47 (P_MEAS): `TP2444_PROP_NR_VS_MEAS` not met 1/7, `T2_MEAS_EXT` not met (21.3 vs 51.0 dB). The measured TP-2444 exterior through T2's cabin path shows that PAIN's high-frequency noise reduction is 15–27 dB too high for the trimmed article; NASA's own E-21/E-22 predictions show the same. Phase 46: isolated checks for the last untested T1/T2 functions (37/37). Phase 45 `TP1964_NR_CHANGEOVER_VS_MEAS` (T2's Eq. 19 path on TP-1964; P_MEAS). Phase 44f: Eq. (52) floor-term sign of NASA's corrected program (P_EQ8 coupling); T1_F1A_FILL met post-hoc. Phase 42 `LOUDEST_PT` (output stage: loudest-point dB(A) next to the space average). Phase 44 CR-172428 reproduction (`CR172428_APPB_LEVELS_PRINTED_FORM_VS_PAIN`, `CR172428_LEVELS_VS_MEAS`, `CR172428_APPB_WALL_ETA_VS_PAIN`, `CR172428_APPB_TRIM_FACTOR_VS_PAIN`, `R172428_PAIRS`): NASA's printed App. B field and Table 6 inputs through the cabin chain; App. A η_r′ option; Eq. (83) now uses the bare f′. Phase 43 T1/T2 root causes (`T1_MEAS_DAMPING`, `H3_ATTRIB`, `TP1964_NR_VS_MEAS` / `_REF2`, `T1_F1A_FILL`, `T1_F1A_MEAS_DAMP`); card-10 volume crossover default; bare-cylinder module `circular_cavity.jl`. Phase 41 isolation chips (`T1_FROM_E12`, `CR3813_TRIM_VS_CLOSED_FORM`, `CR3813_EQ17_18_NR_BAND_VS_HAND`, `CR3813_EQ20_MASS_LAW_VS_HAND`, `CODE_BEMT_VS_HAND`, `CODE_F1A_VS_INDEPENDENT_F1A`); five met, `T1_FROM_E12` not met (cabin chain). Phase 40 `ISO_*` all met except 40f. See `VALIDATION_GUIDELINE.md` §2.13.
- **2026-11-05 (Phase 134):** Each case states its chain span and what it is compared with; chain coverage chart in VALIDATION_GUIDELINE §0, NO_VERDICT_CASES.md and the GUI's Coverage tab. Flow unchanged.
- **2026-11-05 (Phase 133):** GUI default blade pitch set for 2200 hp (input). Flow unchanged.
- **2026-11-05 (Phase 132):** GUI output labels (empty bands, SIL, broadband defaults list); 695A grid diagnostic (information). Flow unchanged.
- **2026-11-05 (Phase 131):** GUI default grid 40 × 19 (converged on the 22.7 m cabin); code default 16 × 10 unchanged. Flow unchanged.
- **2026-11-04 (Phase 130):** GUI runs are tones only (no broadband inputs); with structure inputs and no wall mass, the wall mass is smeared from them, not from MRP_*; default structure = CR-172428 Table 13 small body. Flow otherwise unchanged.
- **2026-11-04 (Phase 129):** GUI default propeller = HP_1650 blades at helical tip Mach 0.85 (data only; flow unchanged).
- **2026-11-04 (Phase 128):** GUI default project: Cabin_Noise's generic twin turboprop (6 blades, 1181 rpm), values copied by hand (`examples/aircraft_generic_twin_turboprop.json`); the scale Hartzell project stays for tests. Flow unchanged.
- **2026-11-04 (Phase 127):** Inputs: every input and every run-path constant is a GUI field (Run tab, one tab per group; `PainSettings` holds the 59 constants at their old values). The project file is an optional Open / Save. Flow and default results unchanged (bit-identical). Inventory: `INPUTS_AND_SETTINGS.md`.
- **2026-11-04 (Phase 126):** H1 shortfall traced to PAIN's method on the CR-172428 article (code within 0.3 dB of NASA's held-out run); I-18 closed, the 160-point grid kept (NASA's output excludes the lower quarter). Flow unchanged.
- **2026-11-04 (Phase 125):** `A_CABIN`: the 695A tones at the mic seats from the Eq. (8) point form, as information (`CR178004_C695A_SEAT_TONES_VS_MEAS`). Flow unchanged.
- **2026-11-04 (Phase 124):** `P_REPRO` / `P_MEAS`: the test article's interior tonal dB and dB(A) against NASA PAIN's printout and the measurement (`R172428_DBA_*`, `R172428_DB_*`). Flow unchanged.
- **2026-11-04 (Phase 123):** `P_MRP` on the aircraft path: computed App. D modes are kept up to 2 × the highest tone (series converged, at least 32), not the 32 lowest. `A_CABIN`: the 695A exterior tones as information (`CR178004_C695A_EXTERIOR_TONES_VS_MEAS`).
- **2026-11-03 (Phase 122):** `A_CABIN`: the Commander 695A cabin tones against CR-178004 App. B, as information (`CR178004_C695A_CABIN_TONES_VS_MEAS`). Flow unchanged.
- **2026-11-03 (Phase 121):** `A_CABIN`: first aircraft interior measurement compared, as information (`CR178004_C695A_CABIN_DBA_VS_MEAS`, Commander 695A, CR-178004 flight 3; no verdict, assumed blade and cabin section). Flow unchanged.
- **2026-11-03 (Phase 120):** `X_CYL_IN`: θ₀ may be 0 = auto in the GUI, resolved by `auto_floor_angle(a)` (the printed aircraft nearest in radius) before `P_CYL`; `floor_angle_deg` computes θ₀ from the floor height or width. Flow unchanged.
- **2026-11-02 (Phase 119):** `t1_appb_inputs(inp)` swaps CR-172428 App. B's printed blocked field (4000 rpm, 16 × 19 points) into T1's `PainInputs`; cases CR3813_FIGE16_TONES_APPB_FIELD_VS_MEAS and CR3813_FIGE16_TONES_APPB_FIELD_MEAS_DAMPING_VS_MEAS (`validation_case_iso119.jl`, block P_MEAS). Flow unchanged.
- **2026-11-02 (Phase 118):** `blocking_factor(γ; variant=R1)` returns max(1, F(γ)): F = 1 past γ = 90° (Q95). 14 cases with an unprinted input join `INFORMATION_ONLY_CASES` ("inputs incomplete") and are listed apart in `NO_VERDICT_CASES.md`; `case_error_summary` keeps an information case's recorded count. `_run_e14_loss(; material)`; diagnostic script `scripts/checks/diag_e14_deck.jl`. Flow unchanged.
- **2026-11-02 (Phase 118f):** unit tests only (iso44 test restated on CR-3813's tone form; tests for 21 helpers of Phases 92–110); flow unchanged.
- **2026-11-02 (Phase 117):** `axial_coupling` places the cavity at [−d, −d+L_c] in the structure's frame (Manual card 9: d = start of the structure from the start of the cavity); was [d, d+L_c]. Every recorded case has d = 0; flow unchanged. Diagnostic script `scripts/checks/diag_run10_eta_rpp.jl`. Q99 (2026-11-02): f′ stays normalized by L for L > L_c (author kept as is).
- **2026-10-30 (Phase 110):** `_run_flight_modes(; file, id)` reads columns by header; `_mode_mass_parts` (shell / plate parts of M_r); case FLIGHT_MODES_P2; flow unchanged.
- **2026-10-30 (Phase 108):** `r172428_flight10_inputs(; floor_sign=-1)` (run 10's pre-correction sign); case FLIGHT10_FLOOR_SIGN (`validation_case_iso108.jl`); flow unchanged.
- **2026-10-30 (Phase 107):** `appd_modes(...; n_keep_shell=5, n_keep_floor=3)` (MRPMOD's budget; was 8 / 5).
- **2026-10-30 (Phase 106):** `cabin_frequency_3d(...; c2d=CYL2D_C0)`: 2-D part at 341 m/s, axial at card 2's c; `PainInputs.c_cyl2d`; every ω_n user follows; case CR172428_CABIN_FREQ_341MPS_VS_PAIN (`validation_case_iso106.jl`).
- **2026-10-30 (Phase 105):** CYL2D default unchanged (rule not met); `r172428_flight10_inputs()` builds CYL2D on NASA's printed Merlin grid (NY = 11, node rule 0.45h); new case CR172428_CABIN_MODES_3_AIRCRAFT_VS_PAIN (`validation_case_iso105.jl`).
- **2026-10-30 (Phase 104):** `r172428_flight10_field()` θ = −15° + 10°(L − 1) from the bottom centreline; `r172428_flight10_inputs()` propeller at 75°; flow unchanged.
- **2026-10-30 (Phase 103, diagnostic):** flow unchanged. Planned changes from Phase 103 are made (Phases 104, 106, 107) or tested and not adopted (105).
- **2026-10-30 (Phase 102):** `PainInputs.trim_band_centre` (default false): τ_t, the at-tone ξ, ξ_e and C_w of Eq. (82) at the nominal band centre (`_trim_ω`); `r172428_flight10_inputs()`; flow unchanged by default.
- **2026-10-30 (Phase 101):** new input file for the Merlin IVC MRP deck (`merlin_mrp_deck()`); no change to the flow.
- **2026-10-30 (Phase 100):** trim insulation input of the CR-172428 runs: NASA's per-band PF-105 deck table (`pf105_deck_table()`, `r172428_inputs(...; insulation=:deck)`); no change to the flow.
- **2026-10-30 (Phase 99):** no change (held-out test refuted).
- **2026-10-30 (Phases 97–98):** diagnostics only, no change.
- **2026-10-30 (Phases 95–96):** no box changes; η_n per cabin mode is taken at the nominal 1/3-octave centre holding the mode (`nominal_band_centre`, `η_n_band_omega`).
- **2026-10-29 (Phases 93–94):** the PAIN core defaults to the CR-172428 program form (App. A Eq. (82), q = 0 uncoupled, η_n per cabin mode in the tone paths via `tone_acoustic_N`; the noise-reduction path keeps η_n at the band centre); no box changes. New P cases CR172428_TABLE12_ETAT2_LEVELS_VS_PAIN and CR172428_P85_CABIN_ETA_ETAT2_VS_PAIN.
- **2026-10-29 (Phase 92):** no flowchart change; `tone_mean_square_pressure` can return its per-pair terms (`terms`), and four diagnostic cases (APPB_PAIRS…, R172428_CODE_Q0…) sit off the map.
- **2026-10-30 (Phases 112–114):** the stage group *Aircraft BEMT+F1A* is renamed **Airfoil BEMT+F1A** in every diagram and in `VALIDATION_GUIDELINE.md` §2.13 (`Group title:` of `G_AIR`), which is where the GUI map reads it; the group id `G_AIR` and every block, edge, case and number are unchanged. Diagram 1 is rendered on the methodology website (`site/build_site.jl`), which also generates one flowchart per
  stage directly from `VALIDATION_GUIDELINE.md` §2.13 (Phase 115), so those cannot drift from the GUI map.
- **2026-10-29 (Phase 91):** no flowchart change; the walk-through (`WALKTHROUGH.md` §1, Phase 113) follows the chain of this file stage by stage.
- **2026-10-29 (Phase 90):** no flowchart change; the Blocking Eq. 43 block gains a measured case, NACA996_FIG10_BLOCKING_FLAT_VS_MEAS.
- **2026-10-29 (Phases 87–89):** no flowchart change. New P cases on the map: CR172428_APPB_CABIN_EPS_VS_PAIN (CYL2D), CR172428_APPB_CABIN_ETA_VS_PAIN (Trim and loss), CR172428_APPB_WALL_ETA_PAIRS_VS_PAIN (Coupling / Eq. 8); options `q0_coupled` and `η_n_per_mode` (diagnostics only, defaults unchanged).
- **2026-10-29 (Phase 86):** no flowchart change. The validation map shows only cases with a verdict; diagnostics and other no-verdict cases are listed in `NO_VERDICT_CASES.md`.
- **2026-10-29 (Phase 85):** no flowchart change. 39 met verification checks carry no verdict on the map (`INFORMATION_ONLY_CASES`); 8 met cases remain (§2.18). Phase 66 error-panel x labels corrected (display only).
- **2026-10-29 (Phase 84):** no flowchart change. New cases R172428_CODE_DECK, E21_PRE_DECK (`P_REPRO`) and R172428_EXP_DECK (`P_MEAS`) rerun the CR-172428 reproduction and E-21 on NASA's 300 modes (all not met).
- **2026-10-29 (Phase 83):** no flowchart change. New cases E22_HF_DECK, REPRO_18b_DECK (`P_REPRO`) and T2_EQ19_DECK (`P_MEAS`) run the high-frequency path and the reproduction on NASA's 300 MRP-deck modes (all not met); T2 (`P_MEAS`) carries no verdict.
- **2026-10-29 (Phase 82):** no flowchart change. Seven cases that compare with neither measurement nor PAIN's printed output carry no verdict on the map (`INFORMATION_ONLY_CASES`): LOUDEST_PT (`X_OUT`), CR3813_EQ43_GAIN_RANGE_CHECK (`X_BLK_OUT`), MRP_SHAPE_NORM and MRP_COUPLED_LIMITS (`X_MRP_OUT`, `P_MRP`), CYL2D_WEYL (`X_CYL_OUT`), CODE_F1A_VS_GUTIN_OFF_PLANE (`A_AMP`), SHARP_PANEL_D (`P_EQ8`).
- **2026-10-29 (Q60, Q62):** no flowchart change. `P_CYL` runs on the next solvable App. C grid when NY = 10 has no solution for the floor angle (`cyl2d_modes_solvable`). `VALIDATION_GUIDELINE.md` §0 draws the §5 map as a Mermaid chart coloured by case verdicts, with per-block case tables.
- **2026-10-29:** no flowchart change. Phase 81: new cases `CR172490_PANEL_D_SHAPE_VS_DESIGN` (`P_EQ8`) and `CR3813_EQ8_POINT_FORM_CHECK` (`X_OUT`); CR3813_MODAL_DENSITY_VS_COUNT and CR3813_EQ20_MASS_LAW_VS_HAND case fixes; information rows grey in error panels.
- **2026-10-29 (later):** no flowchart change. Phase 80 done: the structural block (`P_MRP`) can read NASA's MRP input deck (`AppDDeck`) as well as stiffener sections (`AppDGeometry`); new cases `MRP_COUPLED_LIMITS` (`P_MRP`) and `CR3813_APPD_SHAPES_TRUNCATION_CHECK` (`X_MRP_OUT`); CR3813_APPD_SOLVER_VS_TABLED1 met 32/32 on the deck.
- **2026-10-29:** no flowchart change. Phase 80 planned (MRP validation with inputs known on both sides); new structural cases will sit on the existing `P_MRP` and `X_MRP_OUT` blocks.
- **2026-10-28 (last):** no flowchart change. Decisions: production CYL2D stays NY = 10 (79c); the TN 1546 c_d level is not adopted (73e). No-verdict figures draw no tolerance band (they have no criterion); seven no-verdict figures redrawn.
- **2026-10-28 (later):** Phase 78d-4: App. D solver consistency fixes (shape convention, full-circumference shell, null n = 0 functions, no dedup, floor sway and membrane coupling); CR3813_APPD_SOLVER_VS_TABLED1 still 2/32 (floor stiffener model undocumented); UNC_COVER 0/3. 78e: MRP_SHAPE_NORM excess is in the printed table. Phase 79a: information rows leave the map chip counts. Phase 77: TN1546_SECTION_POLARS_VS_MEAS shows the offset also as an equivalent angle. Phase 75: `regenerate_case_figures.jl` and a stale-figure note on case selection. Phase 79b: CYL2D grids refine (only the kept App. C modes must be real); NY = 10 production unchanged. Phase 79c/79d: CR3813_CABIN_MODES_GRID_CONVERGENCE on X_CYL_OUT (NY 10 within 4.9 % of NY 60); CYL2D_WEYL against Weyl + surface term (4/5; converged grid within 6 %). Phase 78f: CR3813_TABLED1_TRANSCRIPTION, MRP_RITZ off the map.
- **2026-10-28:** audit: polar path defects (plan Phase 69: one section at every Report 996 station, μ = 1 in CCBlade, no Re/M interpolation, no stall) and free-field block findings (Phase 70); map rows no longer overlap; `VALIDATION_GUIDELINE.md` §2.13 case records grouped by map chunk. Phase 69 fixes in the BEMT polar path (`load_polar_set` → `PolarSet` with per-station `section_polar`; `_ccblade_setup` passes μ = `AIR_MU_PA_S`) and the Report 996 polar input is now `polars_phase69_ncrit8.json` (free transition, N_crit 8); the affected cases are rerun (post-hoc, no verdict changed). Blocking (Eq. 43) unchanged: the A3b diagnostic found no missing term. Phase 72: AcousticAnalogies +X is ahead of the propeller; the Report 996 and Pereira observer builders (`R996_X_SIGN`, `pereira_observers`) now follow their documents. Phase 73: sensitivity script `scripts/run/r996_polar_sensitivity.jl` (no pipeline change). Phase 75 (planned): Validation tab figure regeneration and a stale-figure flag. Phase 76: F1A thickness term on for the Report 996 and Pereira comparisons (`area_over_chord2` from the section coordinates). Phase 74: Pereira Fig. 9 reference re-read from the PDF vectors (data only). Phase 78: CR3813_APPD_SOLVER_VS_TABLED1 identity matching (`match_modes_by_identity`); App. D stiffener inputs corrected (78d); CR3813_APPD_SOLVER_VS_TABLED1 pairs by shape (MAC, 78d-3), 2/32; junction constraints next.
- **2026-10-22:** GUI Validation map is one horizontal `total` flowchart (aircraft + e11 + cabin + checks); titles only on blocks; stage frames pairwise disjoint (aircraft checks above/below pipeline). See §5 and `VALIDATION_GUIDELINE.md` §2.13.
- **Phases 38d–38e / 38c / 38h / 38g / 36:** E18_TONES, CR3813_FIGE15_WALL_LOSS_VS_MEAS, HF broadband, printed outputs, CR3813_APPD_SOLVER_VS_TABLED1, cabin mode animation — see `IMPLEMENTATION_PLAN.md`.
- **L = 1.83 m (I-22, post-hoc):** `test_article_length()` default; re-records in `length_rerecord_before_after.md`; no verdict flips.
- **Grid azimuth (12b):** ℓ = 1 at propeller azimuth; pre-2026-10-20 e11 results void.
- **Test tooling (P1):** `Pkg.test` `test_args` substrings; DaemonMode optional under `scripts/devtools/`. Tests write only to a temp dir; a final check fails if the suite modifies tracked docs/data (2026-10-23).
- **Layout (R1):** CR-3813 data under `data/cr3813/`; scripts under `PAIN.jl/scripts/{run,checks,digitize,setup,smoke}/`.

## 1. Overview

What a run of the program does, in order, with what each stage hands to the next: only the path the program runs; the
NASA test-article path the validation cases use is §2. The numbers are the methodology's stages; each package is named
after the method it computes.

```mermaid
flowchart TB
  IN["Your inputs<br/>propeller, flight, placement, fuselage, structure, lining"]
  POL["0 · Airfoil polars c_l(α), c_d(α)<br/>a run: the built-in model<br/>(lift slope 2π, stall clamp, drag rise)"]
  XF["0 · XFOIL tables + Viterna extension<br/>c_l, c_d against α, Reynolds, Mach<br/>made ahead of time<br/>(Report 996 and Pereira cases only)"]
  S1["1 · Blade loads and radiated sound<br/>BEMT (CCBlade.jl), then F1A (AcousticAnalogies.jl)"]
  S2["2 · Blocking, Eq. 43<br/>the skin raises the incoming pressure"]
  S3["3 · Cabin acoustic modes<br/>CYL2D, App. C"]
  S4["4 · Wall vibration modes<br/>App. D"]
  S5["5 · Lining and losses<br/>App. A, Eqs. 77–83"]
  S6["6 · Coupling and sum, Eq. 8"]
  S8["8 · dB(A) and speech interference level"]
  IN --> S1
  POL -->|"lift and drag of each blade section"| S1
  XF -.->|"in place of the built-in model"| S1
  style XF stroke-dasharray: 4 3
  S1 -->|"tone pressure at each skin point: amplitude, phase"| S2
  S2 -->|"pressure on the skin"| S6
  IN --> S3 -->|"cabin modes: frequency, shape"| S6
  IN --> S4 -->|"wall modes: frequency, shape, mass"| S6
  IN --> S5 -->|"transmission, loss factors"| S6
  S6 -->|"level of each tone in the cabin"| S8
```

Stage 7 of the methodology is not a step of a run: it is the whole chain compared with NASA's printout and with
measurement (the validation cases).

## 2. NASA validation (e11)

Purpose: cabin model vs NASA published results. No BEMT + F1A.

```mermaid
flowchart LR
  S["e11 free field"]

  subgraph EXT["Grid extension"]
    direction TB
    E1["Fill 160 points"]
    E2["Code check"]
    E3["GEXT bound"]
  end

  CAB["Shared cabin"]

  subgraph VAL["Interior SPL"]
    direction TB
    V1["Tonal T1"]
    V2["Broadband T2"]
    V3["Band diagnostic"]
  end

  S --> E1
  E1 --> CAB
  E1 -.-> E2
  E1 -.-> E3
  CAB --> V1 & V2
  V1 -.-> V3
  V2 -.-> V3

  style S fill:#e8ffe8
  style CAB fill:#fff4e8
  style V1 fill:#fff4e8
  style V2 fill:#fff4e8
  style E2 fill:#fff4e8
  style E3 fill:#fff4e8
  style V3 fill:#fff4e8
```

| Block | Status / evidence | Where |
|-------|-------------------|-------|
| e11 free field | δ_dig ≤ 1 dB | E11_FREEFIELD; `e11_delta_dig.md` |
| Fill 160 points | V-ASSUMED GEXT | `grid_extension.jl` |
| Code check | Grid formulas | MANUAL_FIG3_GRID_CHECK |
| GEXT bound | Variants flip T1 → not claimable | GEXT_BOUND; phase 32 |
| Shared cabin | Untuned CR-3813 chain | Diagram 4 |
| Tonal T1 | Calibrated / GEXT-bound | T1; REPRO_18b; E18_TONES |
| Broadband T2 | Surrogate + Eq. 19 | T2; T2_EQ19; CR3813_FIGE21_E22_NR_VS_PAIN_AND_MEAS; E15 |
| Band diagnostic | E-7 bands | (diagnostic) |
| Fig E-12 | 29/31 within 3.41 dB | CR3813_FIGE12_BLOCKED_SPL_VS_PAIN; `e12_blocking.md` |

## 3. Aircraft validation

Purpose: free-field source vs BBN, Report 996, Pereira. Cabin result is extrapolation.

```mermaid
flowchart LR
  IN["XFOIL polars"]

  subgraph FWD["Airfoil BEMT+F1A"]
    direction TB
    A1["aircraft.json"]
    A2["BEMT (CCBlade.jl)"]
    A3["F1A free-field p (AcousticAnalogies.jl)"]
    A1 -->|geo| A2
    A2 -->|L, D| A3
  end

  subgraph CHK["Checks"]
    direction TB
    C1["BBN phase"]
    C2["Report 996"]
    C3["Pereira"]
    C4["Unit tests"]
  end

  CAB["Shared cabin"]
  APP["dB(A), SIL"]
  ST["Source status"]

  IN -.-> A1
  A3 --> CAB
  A3 -.-> C1 & C2 & C3 & C4
  CAB --> APP
  C1 & C2 & C3 -.-> ST
  ST -.-> APP

  style C1 fill:#ffe8e8
  style C2 fill:#fff4e8
  style C3 fill:#fff4e8
  style C4 fill:#e8ffe8
  style ST fill:#ffe8e8
  style APP fill:#f3e5f5
```

| Block | Status / evidence | Where |
|-------|-------------------|-------|
| Polars | Viterna fixed pre-comparison; truncated entries regenerated 2026-10-22; display of curves + measured overlay + coverage (`NACA996_SECTION_POLARS_DISPLAY` panel 4: one colour per α) | UT_POLAR, NACA996_SECTION_POLARS_DISPLAY, PEREIRA_SECTION_POLARS_DISPLAY |
| BEMT (CCBlade.jl) | T, Q / C_T, C_P | NACA996_THRUST_TORQUE_VS_MEAS, PEREIRA_THRUST_TORQUE_VS_MEAS |
| F1A free-field p | Shared `evaluate_propeller_source` | `propeller_ccblade.jl` |
| BBN phase | Common time base; I-19 pair φ_b−φ_a (post-hoc) | CR158919_PHASE_KINEMATICS_VS_HAND, CR158919_CIRC_PHASE_VS_MEAS, BBN_LONG |
| Report 996 | Amplitude matrix; A_rms convention | R996_FIG*; CODE_F1A_VS_GUTIN |
| Pereira | Forward flight | PER_FIG6–9 |
| Unit tests | V-CODE | CODE_F1A_VS_GUTIN, CR158919_PHASE_KINEMATICS_VS_HAND |
| Shared cabin / dB(A) | X-EXTRAP | A_CABIN; Run tab |
| Open author | I-17 amplitude | `VALIDATION_GUIDELINE.md` |
| Aircraft cabin guard / tags | 29b/29c done 2026-10-22 | `aircraft_provenance.jl`; §2.10 guard column |
| Parametric cabin blocks | 30a–30d done 2026-10-22 | `cabin_blocks=:parametric` (aircraft default); App. D + Eq.19; `parametric_regression.md` |
| Uncertainty (epistemic band) | 31a–31f done 2026-10-22 | `UNC_COVER` `:not_met` (H2/H3); aircraft H1–H3 band; after I-19 k≈0.09, phase (i) does not dominate; not a CI |

## 4. Shared cabin model

Both paths feed the same blocks (IN → FUNC → OUT → VERIFY).

```mermaid
flowchart LR
  GRID["Free-field grid"]

  subgraph BLK["Blocking Eq. 43"]
    direction TB
    B_IN["Free-field + γ"]
    B_FUNC["F(γ)"]
    B_OUT["Blocked pressures"]
    B_VAL["p.68 check"]
    B_VAL2["Fig E-12"]
    B_IN --> B_FUNC --> B_OUT
    B_OUT -.-> B_VAL
    B_OUT -.-> B_VAL2
  end

  subgraph MRP["Structural modes"]
    direction TB
    M_IN["Geometry, materials"]
    M_FUNC["Ritz / App. D"]
    M_OUT["f_r, ψ_r"]
    M_VAL["Table D-1"]
    M_IN --> M_FUNC --> M_OUT
    M_OUT -.-> M_VAL
  end

  subgraph CYL["CYL2D"]
    direction TB
    C_IN["θ0, L_c, a"]
    C_FUNC["App. C"]
    C_OUT["ω_n, Φ_G"]
    C_VAL["Table C-1"]
    C_IN --> C_FUNC --> C_OUT
    C_OUT -.-> C_VAL
  end

  subgraph PAIN["PAIN main"]
    direction TB
    P_IN["Modes + blocked + trim"]
    F2["Coupling f′"]
    F3["Ψ_G"]
    F4["Trim"]
    F5["Loss factors"]
    F6["Tone pressure Eq. 8"]
    F7["HF broadband"]
    P_OUT["Interior SPL"]
    P_IN --> F2 --> F3 --> F6
    P_IN --> F4 --> F5 --> F6
    F5 --> F7
    F6 --> P_OUT
    F7 --> P_OUT
  end

  GRID --> B_IN
  B_OUT --> P_IN
  M_OUT --> P_IN
  C_OUT --> P_IN

  style F2 fill:#fff4e8
  style F3 fill:#fff4e8
  style F4 fill:#dbe9ff
  style F5 fill:#dbe9ff
  style F6 fill:#fff4e8
  style F7 fill:#fff4e8
  style B_VAL fill:#e8ffe8
  style B_VAL2 fill:#fff4e8
  style C_VAL fill:#fff4e8
  style M_VAL fill:#fff4e8
  style GRID fill:#ffe8e8
```

| Block | Status / evidence | Where |
|-------|-------------------|-------|
| Free-field grid | Upper quarter; ℓ = 1 at φ_p | MANUAL_FIG3_GRID_CHECK; 12b |
| Blocking F(γ) | ≤ 0.06 dB on p.68 | CR172428_P68_BLOCKING_VS_PRINTED |
| Fig E-12 | 29/31; 2 H3 aft fail | CR3813_FIGE12_BLOCKED_SPL_VS_PAIN |
| Structural modes | App. D solver on NASA's decks: Merlin IVC list met (CR172428_MERLIN_STRUCT_MODES_VS_PAIN, held out); Table D-1 32/32 shown without a verdict (calibrated: floor form selected by matching it, ISSUE-052); D-1 seed and calibrated Ritz off the map | CR172428_MERLIN_STRUCT_MODES_VS_PAIN, CR3813_APPD_SOLVER_VS_TABLED1 |
| CYL2D | Ratios / Φ_G / symmetry | CR3813_CABIN_MODES_VS_TABLEC1 |
| Trim / loss | App. A; E-14 / E-15 | UT_TRIM, CR3813_FIGE14_CABIN_LOSS_VS_PAIN, CR3813_FIGE15_WALL_LOSS_VS_MEAS |
| Coupling / Ψ_G / Eq. 8 | Default tone path | UT_EQ8; 17a–17f |
| HF broadband | Surrogate default; Eq. 19 | 38b–38c; T2_EQ19 |
| SRC_TA amplitude | I-17 open (√2) | `VALIDATION_GUIDELINE.md` §2.1 |

## 5. Coverage chart

The GUI's Coverage tab and `VALIDATION_GUIDELINE.md` §0 draw one row per case over the nine program stages it runs, from its `Chain span` and `Compared with` fields in §2.13 (`src/validation_coverage.jl`). By default only the cases with a verdict are shown.

```mermaid
flowchart LR
  S1["Blade and polars"] --> S2["Blade loads"] --> S3["Free field"] --> S4["Skin field"] --> S5["Wall modes"] --> S6["Cabin modes"] --> S7["Damping and trim"] --> S8["Interior tones"] --> S9["Bands and dB(A)"]
```

| Colour | Compared with |
|---|---|
| green | measurement |
| purple | NASA's printed prediction |
| grey | verification |

A case without a verdict is drawn pale (only with "Show cases without a verdict").

The block map that stood here (one `total` flowchart of blocks with case chips) was retired in Phase 147 (2026-11-10, ISSUE-015).
