# Roadmap

Where the tool is headed and why. This is a living record: when a direction is decided, it is added here with its date.
The work queue that agents follow is `IMPLEMENTATION_PLAN.md` §3, and the record of each finished phase is
`COMPLETED_PHASES.md`; this page says where the tool is going, not how each step was done.

## Where it stands (2026-12-10)

- **Against NASA's PAIN:** 9 of the 10 cases that compare with what NASA's program printed are met. The one not met is
  the cabin modes of two more aircraft (`CYL2D_PRINTED`): every frequency is 0.30–0.31 % low, one common factor that an
  input NASA did not print would give.
- **Against measurement:** 5 of the 9 cases that compare with measured data are met. Of the 4 not met, two are misses
  that PAIN's own printed prediction (or a higher-fidelity method) makes too, one is a property of PAIN's
  noise-reduction equation, and one (propeller loads) comes partly from the blade-section drag this recreation computes (about half the torque gap).
- **Real aircraft:** the Commander 695A and the ATR 72-500 run end to end, with no verdict, because inputs such as the
  blade shape and the fuselage structure are not published.
- No phase or issue is open.

## Next, and why

| Item | Why | State |
|---|---|---|
| Check that the skin grid covers enough of a long cabin (ISSUE-053) | PAIN samples the outside pressure on a fixed patch around the propeller, as NASA did; a long cabin needs that patch extended at the same spacing until the result stops changing, which is now done by hand | Open (2026-12-10) |
| A three-way view of every comparison that NASA printed a prediction for | Being close to NASA's PAIN does not show the tool is right; putting the tool, NASA's PAIN and the measurement side by side shows whether a miss is the recreation's or PAIN's | On the Validation page for CR-172428's test article (2026-12-10); other sources are added when they print all three |

## Open questions for the author

| Question | What it would give | What it would not |
|---|---|---|
| A finite-element model of NASA's test cylinder (for example in an open-source code) | A second model to locate where a miss arises, as a diagnostic | A verdict: agreement between two models is verification, not validation |

## Decided not to do, and why

| Decision | Date | Why |
|---|---|---|
| No cabin windows in PAIN | 2026-12-07 | PAIN's cabin is a cylinder with a floor; windows are stated as a limitation only |
| No more search for the Commander 695 blade data | 2026-11-30 | The author found the data impossible to get |
| The CRJ 900 data of Lee et al. (2023) are not used | 2026-11-30 | It is a turbofan aircraft; PAIN is for propeller tones |
| The Cabin_Noise tool removed | 2026-11-30 | At the author's request; it is in the git history before that date |
| A statistical energy model (pyva) is set aside after discussion | 2026-12-10 | It applies above the fuselage ring frequency (about 600 Hz), far above the tones that carry PAIN's prediction (98–295 Hz for the ATR), and a comparison with another model is verification only |
| The Commander 695A flight data are not used as a case with a verdict | 2026-10-30 | Its cabin is rectangular, which PAIN's cylinder with a floor cannot represent, and only one outside point per side was measured |
| No maker's propeller geometry (Hartzell) | 2026-10-29 | Proprietary, and aircraft predictions are outside what a verdict can cover |
| No tuning to make a case pass | standing rule | A value fitted to the data it is compared with makes the result calibrated, never a pass |

## History

| Date | Milestone |
|---|---|
| 2026-10-20 | Blocking, cabin modes, structural modes, trim and Eq. (8) run end to end on NASA's test article |
| 2026-10-21 | The propeller source (CCBlade blade loads and F1A sound) at all 160 skin points |
| 2026-10-23 | NASA's own validation of the test article (CR-172428) reproduced; every block checked on its own |
| 2026-10-29 | The verdict rule: only a comparison with measurement or with what NASA's program printed can pass or fail |
| 2026-10-30 | The walk-through and the first methodology website; NASA's flight aircraft decks run |
| 2026-11-03 | The Commander 695A run end to end against its flight measurements (no verdict) |
| 2026-11-10 | The coverage chart; a program form that does not ship carries no verdict |
| 2026-11-15 | NASA's printed flight run 10 (Merlin IVC, both propellers) reproduced |
| 2026-11-30 | The ATR 72-500 example case |
| 2026-12-01 | Result labels: calibrated, fixed using its own data, criteria set after results |
| 2026-12-10 | The website published on GitHub Pages and split into six pages; every input cited; each stage's equations step by step, each with its source |
