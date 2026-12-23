# Roadmap

Where the tool is headed and why. This is a living record: when a direction is decided, it is added here.
The work queue that agents follow is `IMPLEMENTATION_PLAN.md` §3, and the record of each finished phase is
`COMPLETED_PHASES.md`; this page says where the tool is going, not how each step was done.

## Where it stands

- **Against NASA's PAIN:** 9 of the 10 cases that compare with what NASA's program printed are met. The one not met is
  the cabin modes of two more aircraft (`CR172428_CABIN_MODES_3_AIRCRAFT_VS_PAIN`): every frequency is 0.30–0.31 % low, one common factor that an
  input NASA did not print would give.
- **Against measurement:** 5 of the 9 cases that compare with measured data are met. Of the 4 not met, two are misses
  that PAIN's own printed prediction (or a higher-fidelity method) makes too, one is a property of PAIN's
  noise-reduction equation, and one (propeller loads) comes partly from the blade-section drag this recreation computes (about half the torque gap).
- **Real aircraft:** the Commander 695A, the ATR 72-500 and the Dash 8 Q400 run end to end, with no verdict, because
  inputs such as the blade shape and the fuselage structure are not published. On both turboprop airliners the first
  tone is predicted well above the measurement, and a realistic lining does not close the gap (2026-12-20, report
  `history/reports/aircraft_comparisons_2026-12-20.md`). Diagnostics of 2026-12-21 (ISSUE-060,
  `history/reports/issue060_first_tone_2026-12-21.md`): not the assumed blade; mainly the cabin damping, which with a
  lining comes from the lining alone (a quarter to a seventh of what an assumed airliner-cabin reverberation time of 0.2-0.3 s
  implies near 100 Hz, and it matters in large cabins with many modes near the tone); the rest of the size of the absorbers and
  synchrophasing not modelled (later found not to hold on either: ISSUE-061 and 063). Applied the same day: both examples take the cabin damping DLR measured in a Dornier
  Do728 regional-airliner cabin (ATR 96.9 to 89.3 dB(A), Q400 90.0 to 84.7 dB(A)). A Class 1 measurement of an ATR 72
  then showed its first tone still about 23 dB high (ISSUE-061). Diagnosed one input at a time (2026-12-21): power,
  structure, floor angle and cabin length move it by at most 4.1 dB each; cause not established, inputs not found.
  The Q400's remaining 7 dB, against an estimate with its suppression off, was then found to count its vibration
  absorbers twice: the quoted reduction already includes them. It is about 18 dB above the measured band; cause not
  established (ISSUE-063).
  The same day every aircraft run began to flag blade stations solved off the propeller branch or past the built-in
  polar's clamp (ISSUE-062, the Q400 stand-in blade's station next to the hub).
- Done on 2026-12-22: every case has a short name (report, quantity, comparison, e.g. `CR3813_CABIN_MODES_PAIN`)
  shown in the window, on the coverage charts and on the website; the window's Coverage tab can show only the cases
  against measurement, NASA's printed prediction or verification; each case with a verdict has its own page on the
  website (variables, equations, the source pages, why its bound was chosen and what an error that size does
  downstream).
- Done on 2026-12-21: a run can grow its skin grid at the same spacing until the coverage check passes (setting
  "Grow the grid until covered", off by default; ISSUE-053 option 1). On the ATR 72-500 example the grid the check
  passes had converged (to the cabin's end: tones unchanged, dB(A) +0.1).
- Done on 2026-12-21: the Validation page's three-way view (this tool, NASA's PAIN, the measurement) covers every run
  NASA printed all three for with its inputs: CR-172428's test article (two runs) and the Merlin IVC's flight run 10.
  Other sources print no PAIN prediction, or not the inputs to run it.
- Done on 2026-12-16: the outside field is no longer scaled to NASA's Table 8 peaks unless a project asks for it;
  NASA's insulation deck is read one value per band, as PAIN reads it; every run reports what the skin grid covers and
  warns when the skin outside it may matter; every case ID names its report and what it is compared with.

## Next, and why

Three milestones (author 2026-12-22), in this order, each part on its own branch and merged only with the author's
OK; no dates. They are tracked on GitHub as milestones with one issue or PR per item.

| Milestone | Items | Why |
|---|---|---|
| **M1 Trustworthy inputs** | The code review fixes (PR #3, merged 2026-12-22); point levels by CR-3813 Eq. (9) (#6); a program specification (#7); no silent fallbacks to constants (#8); a permanent lint check for numeric-default reads (#9); automatic checks on GitHub with Aqua and the unit tests, and the CYL2D grid check fix (PR #5, #4) | Every input either given or a default the run lists, the point form NASA prints, and a written boundary for what the tool is for |
| **M2 Maintainable tests** | Shared test setups and a suite split by subject (#10) | The same tests, values and tolerances, easier to change |
| **M3 Stakeholder release** | A validation report (PDF) for managers (#11) | One document from the recorded results; starts only when M1 and M2 are met |

Ongoing, not blocking the release: why the ATR 72 and Q400 first tones lie about 23 and 18 dB above their
measurements (ISSUE-061, ISSUE-063). It needs data that is not published, so it cannot hold the release.

## Open questions for the author

| Question | What it would give | What it would not |
|---|---|---|
| A finite-element model of NASA's test cylinder (for example in an open-source code) | A second model to locate where a miss arises, as a diagnostic | A verdict: agreement between two models is verification, not validation |

## Decided not to do, and why

| Decision | Why |
|---|---|
| No cabin windows in PAIN | PAIN's cabin is a cylinder with a floor; windows are stated as a limitation only |
| No more search for the Commander 695 blade data | The author found the data impossible to get |
| The CRJ 900 data of Lee et al. (2023) are not used | It is a turbofan aircraft; PAIN is for propeller tones |
| A statistical energy model (pyva) is set aside after discussion | It applies above the fuselage ring frequency (about 600 Hz), far above the tones that carry PAIN's prediction (98–295 Hz for the ATR), and a comparison with another model is verification only |
| The Commander 695A flight data are not used as a case with a verdict | Its cabin is rectangular, which PAIN's cylinder with a floor cannot represent, and only one outside point per side was measured |
| No maker's propeller geometry (Hartzell) | Proprietary, and aircraft predictions are outside what a verdict can cover |
| No tuning to make a case pass | A value fitted to the data it is compared with makes the result calibrated, never a pass |

## History

In the order it was done:

- Blocking, cabin modes, structural modes, trim and Eq. (8) run end to end on NASA's test article
- The propeller source (blade loads by BEMT in CCBlade.jl, the sound by F1A in AcousticAnalogies.jl) at all 160 skin points
- NASA's own validation of the test article (CR-172428) reproduced; every block checked on its own
- The verdict rule: only a comparison with measurement or with what NASA's program printed can pass or fail
- The walk-through and the first methodology website; NASA's flight aircraft decks run
- The Commander 695A run end to end against its flight measurements (no verdict)
- The coverage chart; a program form that does not ship carries no verdict
- NASA's printed flight run 10 (Merlin IVC, both propellers) reproduced
- The ATR 72-500 example case
- The Dash 8 Q400 example and the Aircraft comparisons page (2026-12-20)
- The Dornier Do728 sensitivity study (2026-12-21)
- Result labels: calibrated, fixed using its own data, criteria set after results
- The website published on GitHub Pages and split into six pages; every input cited; each stage's equations step by step, each with its source
