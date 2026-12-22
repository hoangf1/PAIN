# Case ID glossary

How a validation case is named. Every case has two names:

- a **short name**, shown in the program window, on the coverage charts and on the website, for example
  `CR3813_CABIN_MODES_PAIN`; and
- a **case ID**, the key of its record in [`CASE_RECORDS.md`](CASE_RECORDS.md), of its tests and of its stored results,
  for example `CR3813_CABIN_MODES_VS_TABLEC1`. The window shows it when you hover over a case; each case page on the
  website shows it.

Both name the same case; only the short name is meant to be read at a glance.

## Short names (2026-12-22)

The form is `SOURCE_VARIABLE[_QUALIFIER]_REFERENCE`: the report the compared values come from, what is compared, and
what it is compared with. A qualifier is added only where two cases would otherwise share a name. For example
`CR172428_INT_SPL_MEAS` is the cabin tone levels of CR-172428's test article against the measurement, and
`CR172428_INT_SPL_FLIGHT_PAIN` the same levels for the Merlin IVC in flight against what NASA's PAIN printed. Every part
comes from the lists below, which the code holds (`src/case_short_names.jl`); a unit test keeps this page equal to them.

### Source: where the compared values come from

| Part | Meaning |
|---|---|
| `CR3813` | NASA CR-3813: PAIN's theory, NASA's test article and its program's printed results (1984) |
| `CR172428` | NASA CR-172428: PAIN's validation on the test article and in flight (Merlin IVC), with printed runs (1984) |
| `CR178004` | NASA CR-178004: the Commander 695A's flight measurements |
| `CR158919` | NASA CR-158919 (Bolt Beranek and Newman): fuselage pressure phase |
| `CR172490` | NASA CR-172490: Sharp's sound-bridge construction |
| `TP1964` | NASA TP-1964: noise reduction of a bare cylinder |
| `TP2444` | NASA TP-2444: noise reduction of a model fuselage with a propeller |
| `RP1218` | NASA RP-1218: airfoil self-noise (Brooks, Pope and Marcolini) |
| `MANUAL` | PAIN's User Manual |
| `NACA996` | NACA Report 996 (with RM L8H25a): a static propeller's near field |
| `TN1546` | NACA TN 1546: measured section lift |
| `PEREIRA` | Pereira's forward-flight propeller measurements |
| `CODE` | a check of this code with no report behind it |

### Variable: what is compared

| Part | Meaning |
|---|---|
| `CT_CP` | propeller thrust and power coefficients |
| `POLAR` | blade section lift and drag |
| `BEMT` | blade loads by blade-element momentum theory |
| `F1A` | the propeller's tones by Farassat's Formulation 1A |
| `BPM` | airfoil self-noise |
| `BROADBAND` | a broadband level in one band |
| `FREEFIELD` | the free field handed to the cabin |
| `SOURCE` | the source chosen for the cabin |
| `GRID` | the skin grid |
| `SIL` | the speech interference level |
| `EXT_SPL` | tone levels outside the fuselage |
| `EXT_H1` | the first tone's level outside the fuselage |
| `EXT_RMS` | the total rms pressure outside the fuselage |
| `EXT_PHASE` | the tones' phase outside the fuselage |
| `LOAD_TREND` | the blade-loading trend of the outside pressure |
| `SKIN_SPL` | tone levels on the fuselage skin, with the blocking |
| `SKIN_PHASE` | the tones' phase between microphones on the fuselage |
| `BLOCK` | the blocking: the rise of the pressure at a wall above the free field |
| `NR` | noise reduction: the outside level minus the inside level |
| `INT_SPL` | tone levels in the cabin |
| `INT_DB` | the cabin's overall tonal level, unweighted |
| `INT_DBA` | the cabin's overall level, A-weighted |
| `WALL_MODES` | the wall's structural mode frequencies |
| `WALL_SHAPES` | the wall's structural mode shapes |
| `WALL_ETA` | the wall's structural loss factors |
| `WALL_JA` | the wall's joint acceptance |
| `WALL_DENSITY` | the wall's modal density |
| `WALL_INPUT` | the wall's structural inputs |
| `PAIR_ETA` | the loss factors of structure–cabin mode pairs |
| `CABIN_MODES` | the cabin's acoustic mode frequencies |
| `CABIN_BOUNDARY` | the cabin's acoustic mode values on its boundary |
| `CABIN_EPS` | the cabin-mode factor ε_n |
| `CABIN_ETA` | the cabin-mode loss factors η_n |
| `CABIN_LOSS` | the cabin's band-average acoustic loss factor |
| `CABIN_GEOM` | the cabin's geometry |
| `CABIN_INPUT` | the cabin's inputs |
| `TRIM` | the sidewall trim's transmission and admittance |
| `TRIM_INPUT` | the trim's inputs |
| `BRIDGE` | a sound bridge (Sharp's construction) |

### Qualifier: only where two cases would otherwise share a name

| Part | Meaning |
|---|---|
| `DAMP` | with the damping measured on the test article |
| `SEAT` | at the microphone seats |
| `FLIGHT` | in flight: NASA's Merlin IVC, CR-172428 flight run 10 (for F1A, a propeller in forward flight) |
| `H2H4` | the second to fourth tones only |
| `PRE` | NASA's printed form of the program, before CR-172428's corrections |
| `SHIP` | the code as it ships |
| `ETAT2` | NASA's run with trim loss factor η_T = 2.0 |
| `BAND` | by the band-centre rule; for NR, one band |
| `HARM` | by harmonic |
| `MTIP` | against tip Mach number |
| `CIRC` | at a circular wall |
| `GRID` | on the full skin grid |
| `GAIN` | its gain range |
| `LF` | with the low-frequency equations only (no changeover) |
| `MASSLAW` | by the mass law |
| `341` | with the 2-D part at 341 m/s |
| `3AC` | of three CR-172428 aircraft |
| `DECK` | from NASA's per-band table |
| `INTEGRAL` | its integrals |
| `MOMENTUM` | momentum equal to blade element |
| `SIMILAR` | similarity at fixed advance ratio |
| `TIPLOSS` | with tip loss |
| `THICK` | its thickness noise |
| `GUTIN` | against Gutin's far field |
| `OFF` | off the rotor plane |
| `INDEP` | against an independent implementation |

### Reference: what it is compared with

| Part | Meaning |
|---|---|
| `MEAS` | a measurement |
| `PAIN` | what NASA's PAIN program printed |
| `PRED` | another NASA prediction |
| `PRINT` | other values NASA printed |
| `HAND` | a hand calculation, a closed form or an exact solution |
| `CHECK` | a property, an identity or an input check |
| `SHOW` | nothing: a display |

### Every case

| Short name | Case ID |
|---|---|
| `CODE_BEMT_HAND` | `CODE_BEMT_VS_HAND` |
| `CODE_BEMT_INTEGRAL_CHECK` | `CODE_BEMT_INTEGRALS_CHECK` |
| `CODE_BEMT_MOMENTUM_CHECK` | `CODE_BEMT_MOMENTUM_IDENTITY` |
| `CODE_BEMT_SIMILAR_CHECK` | `CODE_BEMT_SIMILARITY_IDENTITY` |
| `CODE_BEMT_TIPLOSS_HAND` | `CODE_BEMT_TIP_LOSS_VS_HAND` |
| `CODE_BROADBAND_HAND` | `CODE_BROADBAND_BAND_VS_CLOSED_FORM` |
| `CODE_F1A_CHECK` | `CODE_F1A_PROPERTIES_CHECK` |
| `CODE_F1A_FLIGHT_HAND` | `CODE_F1A_VS_GARRICK_WATKINS` |
| `CODE_F1A_GUTIN_HAND` | `CODE_F1A_VS_GUTIN` |
| `CODE_F1A_GUTIN_OFF_HAND` | `CODE_F1A_VS_GUTIN_OFF_PLANE` |
| `CODE_F1A_INDEP_CHECK` | `CODE_F1A_VS_INDEPENDENT_F1A` |
| `CODE_F1A_THICK_HAND` | `CODE_F1A_THICKNESS_VS_COMPACT` |
| `CODE_FREEFIELD_CHECK` | `CODE_FREEFIELD_CONVERSION_IDENTITY` |
| `CODE_GRID_CHECK` | `CODE_GRID_EXTENSION_LINE_IDENTITY` |
| `CODE_INT_DBA_CHECK` | `CODE_AIRCRAFT_DBA_BAND_SUM_CHECK` |
| `CODE_INT_SPL_CHECK` | `UT_EQ8` |
| `CODE_POLAR_CHECK` | `UT_POLAR` |
| `CODE_SIL_HAND` | `CODE_SIL_VS_HAND` |
| `CODE_SOURCE_CHECK` | `CODE_SOURCE_PASSTHROUGH_IDENTITY` |
| `CODE_TRIM_CHECK` | `UT_TRIM` |
| `CR158919_SKIN_PHASE_HAND` | `CR158919_PHASE_KINEMATICS_VS_HAND` |
| `CR158919_SKIN_PHASE_MEAS` | `CR158919_CIRC_PHASE_VS_MEAS` |
| `CR172428_BLOCK_PRINT` | `CR172428_P68_BLOCKING_VS_PRINTED` |
| `CR172428_CABIN_EPS_PAIN` | `CR172428_APPB_CABIN_EPS_VS_PAIN` |
| `CR172428_CABIN_ETA_BAND_PAIN` | `CR172428_APPB_CABIN_ETA_BAND_RULE_VS_PAIN` |
| `CR172428_CABIN_ETA_ETAT2_BAND_PAIN` | `CR172428_P85_CABIN_ETA_ETAT2_BAND_RULE_VS_PAIN` |
| `CR172428_CABIN_ETA_ETAT2_PAIN` | `CR172428_P85_CABIN_ETA_ETAT2_VS_PAIN` |
| `CR172428_CABIN_ETA_PAIN` | `CR172428_APPB_CABIN_ETA_VS_PAIN` |
| `CR172428_CABIN_MODES_341_PAIN` | `CR172428_CABIN_FREQ_341MPS_VS_PAIN` |
| `CR172428_CABIN_MODES_3AC_PAIN` | `CR172428_CABIN_MODES_3_AIRCRAFT_VS_PAIN` |
| `CR172428_INT_DBA_MEAS` | `CR172428_DBA_VS_MEAS` |
| `CR172428_INT_DBA_PAIN` | `CR172428_DBA_PRINTED_FORM_VS_PAIN` |
| `CR172428_INT_DB_MEAS` | `CR172428_DB_VS_MEAS` |
| `CR172428_INT_DB_PAIN` | `CR172428_DB_PRINTED_FORM_VS_PAIN` |
| `CR172428_INT_SPL_ETAT2_PAIN` | `CR172428_TABLE12_ETAT2_LEVELS_VS_PAIN` |
| `CR172428_INT_SPL_FLIGHT_H2H4_PAIN` | `CR172428_MERLIN_FLIGHT10_H2_TO_H4_VS_PAIN` |
| `CR172428_INT_SPL_FLIGHT_PAIN` | `CR172428_MERLIN_FLIGHT10_LEVELS_VS_PAIN` |
| `CR172428_INT_SPL_MEAS` | `CR172428_LEVELS_VS_MEAS` |
| `CR172428_INT_SPL_PRE_PAIN` | `CR172428_APPB_LEVELS_PRINTED_FORM_VS_PAIN` |
| `CR172428_INT_SPL_SHIP_PAIN` | `CR172428_APPB_LEVELS_SHIPPED_FORM_VS_PAIN` |
| `CR172428_PAIR_ETA_PAIN` | `CR172428_APPB_WALL_ETA_PAIRS_VS_PAIN` |
| `CR172428_TRIM_DECK_PAIN` | `CR172428_APPD_DECK_TRIM_VS_PAIN` |
| `CR172428_TRIM_PAIN` | `CR172428_APPB_TRIM_FACTOR_VS_PAIN` |
| `CR172428_WALL_ETA_FLIGHT_PAIN` | `CR172428_MERLIN_WALL_ETA_VS_PAIN` |
| `CR172428_WALL_ETA_PAIN` | `CR172428_APPB_WALL_ETA_VS_PAIN` |
| `CR172428_WALL_MODES_PAIN` | `CR172428_MERLIN_STRUCT_MODES_VS_PAIN` |
| `CR172490_BRIDGE_PRINT` | `CR172490_PANEL_D_SHAPE_VS_DESIGN` |
| `CR178004_EXT_SPL_MEAS` | `CR178004_C695A_EXTERIOR_TONES_VS_MEAS` |
| `CR178004_INT_DBA_MEAS` | `CR178004_C695A_CABIN_DBA_VS_MEAS` |
| `CR178004_INT_SPL_MEAS` | `CR178004_C695A_CABIN_TONES_VS_MEAS` |
| `CR178004_INT_SPL_SEAT_MEAS` | `CR178004_C695A_SEAT_TONES_VS_MEAS` |
| `CR3813_BLOCK_GAIN_CHECK` | `CR3813_EQ43_GAIN_RANGE_CHECK` |
| `CR3813_BLOCK_GRID_CHECK` | `CR3813_EQ43_BLOCKING_GRID_IDENTITY` |
| `CR3813_CABIN_BOUNDARY_CHECK` | `CR3813_CYL2D_BOUNDARY_CHECK` |
| `CR3813_CABIN_GEOM_HAND` | `CR3813_CABIN_GEOMETRY_VS_HAND` |
| `CR3813_CABIN_LOSS_PAIN` | `CR3813_FIGE14_CABIN_LOSS_VS_PAIN` |
| `CR3813_CABIN_MODES_CHECK` | `CR3813_CABIN_MODES_GRID_CONVERGENCE` |
| `CR3813_CABIN_MODES_HAND` | `CR3813_CYL2D_VS_EXACT_CIRCLE` |
| `CR3813_CABIN_MODES_PAIN` | `CR3813_CABIN_MODES_VS_TABLEC1` |
| `CR3813_INT_SPL_CHECK` | `CR3813_EQ8_POINT_FORM_CHECK` |
| `CR3813_INT_SPL_DAMP_MEAS` | `CR3813_FIGE16_TONES_APPB_FIELD_MEAS_DAMPING_VS_MEAS` |
| `CR3813_INT_SPL_MEAS` | `CR3813_FIGE16_TONES_APPB_FIELD_VS_MEAS` |
| `CR3813_NR_BAND_HAND` | `CR3813_EQ17_18_NR_BAND_VS_HAND` |
| `CR3813_NR_MASSLAW_HAND` | `CR3813_EQ20_MASS_LAW_VS_HAND` |
| `CR3813_NR_MEAS` | `CR3813_FIGE21_E22_NR_VS_PAIN_AND_MEAS` |
| `CR3813_NR_PAIN` | `CR3813_FIGE22_HF_NR_VS_PAIN` |
| `CR3813_SKIN_SPL_CHECK` | `CR3813_TABLE8_SCALING_IDENTITY` |
| `CR3813_SKIN_SPL_PAIN` | `CR3813_FIGE12_BLOCKED_SPL_VS_PAIN` |
| `CR3813_TRIM_CHECK` | `CR3813_TRIM_PASSIVITY_CHECK` |
| `CR3813_TRIM_HAND` | `CR3813_TRIM_VS_CLOSED_FORM` |
| `CR3813_TRIM_INPUT_CHECK` | `CR3813_PE9_TRIM_INPUTS_CHECK` |
| `CR3813_WALL_DENSITY_CHECK` | `CR3813_MODAL_DENSITY_VS_COUNT` |
| `CR3813_WALL_ETA_MEAS` | `CR3813_FIGE15_WALL_LOSS_VS_MEAS` |
| `CR3813_WALL_INPUT_CHECK` | `CR3813_APPE_STRUCT_INPUTS_CHECK` |
| `CR3813_WALL_JA_HAND` | `CR3813_JOINT_ACCEPTANCE_VS_QUADRATURE` |
| `CR3813_WALL_MODES_CHECK` | `CR3813_TABLED1_TRANSCRIPTION` |
| `CR3813_WALL_MODES_PAIN` | `CR3813_APPD_SOLVER_VS_TABLED1` |
| `CR3813_WALL_SHAPES_CHECK` | `CR3813_APPD_SHAPES_TRUNCATION_CHECK` |
| `MANUAL_CABIN_INPUT_CHECK` | `MANUAL_CABIN_INPUTS_CHECK` |
| `MANUAL_F1A_CHECK` | `MANUAL_F1A_PEAK_ON_PROP_LINE_CHECK` |
| `MANUAL_GRID_CHECK` | `MANUAL_FIG3_GRID_CHECK` |
| `NACA996_BLOCK_CIRC_MEAS` | `NACA996_FIG10_BLOCKING_CIRC_VS_MEAS` |
| `NACA996_BLOCK_MEAS` | `NACA996_FIG10_BLOCKING_FLAT_VS_MEAS` |
| `NACA996_CT_CP_MEAS` | `NACA996_THRUST_TORQUE_VS_MEAS` |
| `NACA996_EXT_H1_MEAS` | `NACA996_FIG13A_H1_VS_MEAS` |
| `NACA996_EXT_PHASE_MEAS` | `NACA996_P12_PHASE_VS_MEAS` |
| `NACA996_EXT_RMS_MEAS` | `NACA996_FIG6_RMS_VS_MEAS` |
| `NACA996_EXT_SPL_MEAS` | `NACA996_FIG12_HARMONICS_VS_MEAS` |
| `NACA996_EXT_SPL_MTIP_MEAS` | `NACA996_FIG14_HARMONICS_VS_MEAS` |
| `NACA996_F1A_CHECK` | `NACA996_F1A_CHORDWISE_VS_COMPACT` |
| `NACA996_LOAD_TREND_MEAS` | `NACA996_FIG7_LOADING_TREND_VS_MEAS` |
| `NACA996_POLAR_SHOW` | `NACA996_SECTION_POLARS_DISPLAY` |
| `PEREIRA_CT_CP_MEAS` | `PEREIRA_THRUST_TORQUE_VS_MEAS` |
| `PEREIRA_EXT_PHASE_MEAS` | `PEREIRA_FIG7_PHASE_SHIFT_VS_MEAS` |
| `PEREIRA_EXT_SPL_HARM_MEAS` | `PEREIRA_FIG9_HARMONICS_VS_MEAS` |
| `PEREIRA_EXT_SPL_MEAS` | `PEREIRA_FIG8_DIRECTIVITY_VS_MEAS` |
| `PEREIRA_POLAR_SHOW` | `PEREIRA_SECTION_POLARS_DISPLAY` |
| `RP1218_BPM_PRED` | `RP1218_BPM_VS_NASA_CODE` |
| `TN1546_POLAR_MEAS` | `TN1546_SECTION_POLARS_VS_MEAS` |
| `TP1964_NR_LF_MEAS` | `TP1964_NR_VS_MEAS` |
| `TP1964_NR_LF_PRED` | `TP1964_NR_VS_NASA_PRED` |
| `TP1964_NR_MEAS` | `TP1964_NR_CHANGEOVER_VS_MEAS` |
| `TP1964_NR_PRED` | `TP1964_NR_CHANGEOVER_VS_NASA_PRED` |
| `TP2444_NR_MEAS` | `TP2444_PROP_NR_VS_MEAS` |
## Case IDs

The case ID (2026-12-16, ISSUE-054) names the source report, what the case covers, then what it is compared with:

| Part | Meaning |
|---|---|
| First part | The source report: `CR3813`, `CR172428`, `CR178004`, `CR158919`, `CR172490`, `TP1964`, `TP2444`, `NACA996` (NACA Report 996), `PEREIRA`, `RP1218`, `TN1546`, `MANUAL` (PAIN's User Manual), `CODE` (a check with no report), `UT` (a unit test shown in the window) |
| Middle | What the case covers, often with the figure, table or page of the report (`FIGE16`, `TABLEC1`, `APPB` for CR-172428 Appendix B, `P85` for page 85) |
| `VS_MEAS` | Against a measurement |
| `VS_PAIN` | Against what NASA's PAIN program printed |
| `VS_NASA_PRED`, `VS_NASA_CODE`, `VS_PRINTED` | Against another NASA prediction, another NASA program's output, or other printed values |
| `VS_HAND`, `VS_CLOSED_FORM`, `VS_EXACT_CIRCLE`, `VS_QUADRATURE`, `VS_COMPACT` | Against a hand calculation, a closed form, an exact solution or an independent numerical one |
| `CHECK`, `IDENTITY`, `TRANSCRIPTION`, `GRID_CONVERGENCE` | A property, an identity, an input or transcription check, a convergence check |
| `DISPLAY` | No comparison: a display |
| Other `VS_…` | Names what it is compared with directly: `VS_TABLEC1`, `VS_TABLED1` (tables NASA's program printed), `VS_PAIN_AND_MEAS`, `VS_DESIGN`, `VS_GUTIN`, `VS_GARRICK_WATKINS`, `VS_INDEPENDENT_F1A`, `VS_COUNT` |

Commits before 2026-12-16 use older IDs; ISSUE-054 in `history/ISSUES.md` maps them to these.
