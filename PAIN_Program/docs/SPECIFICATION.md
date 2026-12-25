# PAIN specification

**Draft (2026-12-25; GitHub #7).** The author approves §1 (scope) before this document merges. Until then the scope
in force is the author's decision of 2026-12-22: *recreate NASA's PAIN for propeller tones; anything beyond it is
listed as an addition.*

This page sets the tool's boundary. The details stay where they are: the method in `METHODOLOGY.md`, every input and
default in `guide/INPUTS_AND_SETTINGS.md`, the verdicts in `VALIDATION.md`, what is not shown in `LIMITATIONS.md`, and
the criteria in `validation/VALIDATION_GUIDELINE.md`. New work fits this specification, or changes it first.

## 1. Scope

The tool recreates NASA's Propeller Aircraft Interior Noise (PAIN) program, as CR-3813 describes it, the User Manual
(CR-172425) gives its inputs and CR-172428 runs it: the level of each propeller tone in the cabin of a propeller
aircraft, from the sound outside the fuselage through the wall and its lining into the cabin's air, and those tones'
dB(A).

- **NASA's method by default.** Each stage follows NASA's equations and printed forms. Where this recreation departs
  from them, or adds something NASA's program did not have, §6 lists it as an addition or a difference.
- **Propeller tones only.** Other noise sources (engine, boundary layer, air conditioning) and the structure-borne path
  are outside the scope (§3).
- **Verdicts on the code as it ships.** Only a comparison with a measurement or with NASA's program output, run with the
  shipped code and fixed before the result is known, gives a verdict (`VALIDATION_GUIDELINE.md`; author 2026-12-23).

## 2. Purpose and users

| Who | Uses it for |
|---|---|
| The author | Running NASA's method on a propeller aircraft: what each tone does in the cabin, which input moves it and by how much, and how the lining and the structure change it |
| A reader of the validation report or the website | Seeing how far the recreation agrees with NASA's program and with measurements, case by case |

**Not to be used for:**

- An aircraft's certified or guaranteed cabin level. Real aircraft carry no verdict (only the Merlin IVC's flight run
  does), and the tool computes the propeller's tones only, so a measured cabin dB(A) is an upper bound on its result.
- Designing tuned vibration absorbers or synchrophasing. Neither is modelled.
- A cabin that is not a circular cylinder with a flat floor (windows, an oval or a rectangular section).
- The outside level near the blade tips of a turboprop in flight. The propeller source is a median 6 dB high there
  (NACA Report 1377); take it from a measurement where there is one.
- A turbofan aircraft.

## 3. In scope and out of scope

| In scope (NASA's PAIN) | Out of scope |
|---|---|
| Propeller tones at the blade-passing frequency and its multiples (default the first five) | Broadband noise in a window run: the code path stays for the validation cases, with no met comparison (`INPUTS_AND_SETTINGS.md`, "No broadband inputs") |
| The airborne path: the outside pressure on the skin, the blocking rise (Eq. 43, R2 form), the wall's modes (App. D), the cabin's acoustic modes (CYL2D, App. C), the lining (App. A) and the loss factors (Eqs. 77–83), coupled and summed by Eq. (8) | Structure-borne noise through the wing and the engine mounts |
| A circular cylinder with a flat floor, stiffened by stringers and frames, with or without a sidewall lining | Windows, non-circular sections, a rectangular cabin (`ROADMAP.md`, "Decided not to do") |
| The high-frequency forms of Eqs. (18)–(24) above the changeover band | Refraction by the boundary layer and scattering by the fuselage beyond Eq. (43): assumed, not checked (`METHODOLOGY.md` §10–11) |
| The space-average level per tone, the point levels of Eq. (9), and the dB(A) and speech interference level of the tones | Tuned vibration absorbers, synchrophasing, active noise control |
| NASA's measured loss-factor and insulation cards as inputs | A maker's proprietary propeller geometry (`ROADMAP.md`) |

## 4. Input ranges

For each key input: the range a case with a verdict has run, the range the code accepts, and what a run does outside
it. "Not checked" means the code has no guard: the run goes ahead and its result is outside what any case covers.
Filling the "not checked" rows with an error or a listed warning is the work of GitHub #8 (no silent fallbacks), which
this table comes before.

| Input | Tested with a verdict | Accepted by the code | Outside the accepted range |
|---|---|---|---|
| Cabin radius a | NASA's test article (0.508 m); the Merlin IVC (CR-172428 run 10); the two aircraft of CR-172428 App. C | any positive value | not checked |
| Floor angle θ₀ | 56.6° (test article), 62.6° and 73.7° (CR-172428 App. C) | a floor width in (0, 2a] or height in (0, 2a), when given that way | error naming the input |
| CYL2D grid NY | NASA's rule NY = 7(1 + cos θ₀) | any; a grid with no solution is replaced by the next of up to 10 finer grids | warning naming the grid used; error when none solves |
| Rotation sense | the printed runs' values | ±1 | error naming the input |
| Floor term sign | +1 (shipped; CR-172428 App. A item 2) | ±1 | error naming the input |
| Bands | NASA's 21 bands, 50 Hz–5 kHz | 1 to 26 standard 1/3-octave centres, strictly ascending (User Manual cards 3–6) | error naming the band |
| Loss factors per band (η_r, η_n) | CR-172428's printed cards | non-negative, at standard band centres | error naming the band |
| Insulation table | NASA's PF-105 deck (CR-172428 App. D) | rows of five numbers, at least two increasing frequencies, positive values | error naming the line |
| MRP card values | the Merlin IVC's printed cards | all eight or none | error listing the eight |
| Propeller: blades, rpm, tip and hub radius, station arrays | Report 996's static propeller and Pereira's propeller in forward flight (source cases); the Merlin IVC's printed field (cabin cases) | any; the station arrays must have equal lengths | not checked (lengths: error) |
| Tip Mach number | Report 996 Fig. 14(a), up to tip Mach 0.9 (its two misses are there) | any | not checked |
| Flight speed | static (Report 996) and Pereira's wind tunnel | any; below 1 m/s it is replaced by 20 m/s (static guard) | a warning names the replacement |
| Blade section angle | within the built-in polar's ±20° clamp in the checked cruise rows | any | each station past the clamp, or solved off the propeller branch, is listed in a warning with its share of the thrust |
| Skin grid extent | User Manual grid (16 × 10 at πa/18) and the built-in project's 40 × 19 | any | a warning when the skin outside the grid could add 0.5 dB or more to a tone; "Grow the grid until covered" grows it |
| Tone frequency | cabin tones against measurement below about 2 kHz (CR-172428 Figs. E-9 and E-10 end there); noise reduction to the 5 kHz band (TP-1964) | any | not checked |

## 5. Requirements

Each requirement is testable, names the NASA equation or rule it follows, and names its case or test. "Met" and "not
met" are the recorded verdicts of `VALIDATION.md` (run of 2026-12-23); a test is a testset of `PAIN.jl/test`.

| No. | Requirement | NASA source | Case or test | Status |
|---|---|---|---|---|
| R1 | The outside pressure on the skin is raised by the blocking factor, R2 form (0.8 times Eq. 43, never below the free field) | CR-3813 Eq. 43; CR-172428 §5.3.2 | `Blocking Eq.43 vs CR-172428 p.68`; `Unit tests: blocking` | tests pass; the shipped R2 form has no case against measurement (`LIMITATIONS.md`) |
| R2 | The cabin's acoustic modes are found by CYL2D's finite-difference solve of the floored section, with half-waves along the cabin | CR-3813 App. C; CR-165869 pp. 60–62 | `CR3813_CABIN_MODES_VS_TABLEC1`, `CR172428_CABIN_FREQ_341MPS_VS_PAIN`, `CR172428_APPB_CABIN_EPS_VS_PAIN`; `CR172428_CABIN_MODES_3_AIRCRAFT_VS_PAIN` | 3 met, 1 not met (every frequency 0.30–0.31 % low) |
| R3 | The wall's modes are found by the App. D Rayleigh–Ritz solve of the stiffened shell and floor | CR-3813 App. D | `CR172428_MERLIN_STRUCT_MODES_VS_PAIN`; `Unit tests: mrp_appd` | met |
| R4 | Each wall and cabin mode's loss factor follows Eqs. 77–83, with the lining's part over the lined area | CR-3813 Eqs. 77–83 | `CR172428_MERLIN_WALL_ETA_VS_PAIN`, `CR172428_P85_CABIN_ETA_ETAT2_BAND_RULE_VS_PAIN`, `CR172428_APPB_WALL_ETA_PAIRS_VS_PAIN`; `Unit tests: trim_loss` | 3 met |
| R5 | The lining's transmission follows the App. A layer model, with NASA's insulation deck unless a project gives its own | CR-3813 App. A; CR-172428 App. D | `Unit tests: trim_loss` | tests pass; not checked against laboratory coupons (`LIMITATIONS.md`) |
| R6 | Each tone's space-average cabin level is Eq. (8)'s sum over every wall-mode and cabin-mode pair | CR-3813 Eq. 8 | `CR172428_TABLE12_ETAT2_LEVELS_VS_PAIN`, `CR172428_MERLIN_FLIGHT10_LEVELS_VS_PAIN`; `CR172428_LEVELS_VS_MEAS` | 2 met against NASA's program; 1 not met against measurement, where NASA's printout misses the same way |
| R7 | The level at a point in the cabin sums the cabin modes in mean square | CR-3813 Eq. 9 | `CR3813_EQ8_POINT_FORM_CHECK`, `LOUDEST_PT`; `Unit tests: hf_tones_loudest_freefield` | a derived output with no case against measurement: the point-form check is met (2026-10-29), `LOUDEST_PT` (a) is not met with interior nodes only (`METHODOLOGY.md` §9) |
| R8 | Above the changeover band the high-frequency forms are used | CR-3813 Eqs. 18–24 | `TP1964_NR_CHANGEOVER_VS_MEAS`; `Unit tests: noise_reduction` | not met (Eq. 18 gives a negative noise reduction in some bands; the Eq. 19 bands agree within 2.5 dB) |
| R9 | The tones' dB(A) and speech interference level are computed from the tone levels | ANSI A-weighting; CR-172428's printed dB(A) | `Metrics dBA / SIL` | tests pass |
| R10 | The bands, the per-band loss factors and the insulation deck are read as NASA's cards are | User Manual cards 3–6, 22–33 | `Card inputs 38f-2 (bands, η_r/η_n per band)` | tests pass |
| R11 | A missing physical input is an error that names the field; a documented default for an optional setting is used only if the run lists it in its warnings and provenance | the author's rule of 2026-12-22 (CLAUDE.md) | GitHub #8 and #9 (lint) | open: fallbacks remain, for example the fallback blade when a project gives no blade arrays (`INPUTS_AND_SETTINGS.md`, "Fixed, with the reason") |
| R12 | Every verdict comes from the code as it ships; a case that runs another form carries no verdict | the author's rule of 2026-12-23 | `Unit tests: method_options` (every verdict case run under the method log) | tests pass |
| R13 | The source of each default is stated, and a run that uses NASA's test-article values for an aircraft says so | this recreation (provenance) | `Unit tests: aircraft_provenance` | tests pass |

## 6. Additions and differences from NASA

**Additions** (not in NASA's PAIN):

| Addition | Why | Where it is described |
|---|---|---|
| The propeller source: blade loads by BEMT (CCBlade.jl) and the sound by Formulation 1A (AcousticAnalogies.jl), where NASA took the outside field from ANOPP or a measurement | A run needs an outside field computed from the blade, and ANOPP is not part of this recreation | `METHODOLOGY.md` §2.3; source cases in `VALIDATION.md` (not a validated replacement for ANOPP) |
| The built-in polar for blade sections with no airfoil data (lift 2π·α, drag 0.01 + 0.15·α², held past ±20°) | A project run needs section data; XFOIL is not needed for cruise tones | `LIMITATIONS.md`, "Airfoil data" |
| The static guard (below 1 m/s, 20 m/s is used) | this recreation's choice for a standing propeller (plan 25a) | `INPUTS_AND_SETTINGS.md` |
| The loudest point and its dB(A) | A passenger hears the worst seat; Eq. (9) gives the point values | `METHODOLOGY.md` §7 |
| The skin-grid coverage check, and "Grow the grid until covered" (off by default) | NASA's fixed patch may miss skin that matters on a full-size cabin | `LIMITATIONS.md`, "Real aircraft" |
| Warnings for blade stations off the propeller branch or past the polar's clamp | Such a station's loads are not a real solution | ISSUE-062 |
| The rule for the axial cabin modes, ⌈2ω_H L_c/(π c)⌉ per tone | NASA's program takes the count as an input | `INPUTS_AND_SETTINGS.md` |
| Options off by default: q = 0 cabin modes coupled, floor cross terms, trim at the band centre, an η_r cap, the Ritz solver, the surrogate path, scaling to ANOPP Table 8 | To reproduce or study a form other than the shipped one; none carries a verdict | `INPUTS_AND_SETTINGS.md`, "Settings" |
| The uncertainty band | Spread of a result over the assumed inputs | `METHODOLOGY.md` §8.1 (Phase 31) |
| The program window, the 3D mode animation, the website and the validation report | Using and showing the tool | `guide/` |

**Differences** from NASA's printed program, each with its label:

| Difference | Label |
|---|---|
| A cabin mode's lining loss factor per mode, worked out at its band centre | calibrated: the rule was read from CR-172428 App. B; its held-out check is `CR172428_TABLE12_ETAT2_LEVELS_VS_PAIN` |
| The floor term sign +1 (CR-172428 App. A item 2), where run 10's printout follows −1 | this project's inference that the printout uses −1 (Phase 108); the −1 rows are information only |
| The 2-D part of the cabin-mode frequencies at 341 m/s | CYL2D's own value (CR-3813 Table C-1) |

## 7. Definition of done for the release

The release is done when every item below holds. No tag or GitHub Release is made unless the author asks.

1. M1, M2 and M3 of `ROADMAP.md` are met, each part merged with the author's OK.
2. Every requirement's case or test runs and gives the status recorded for it, and R11 is no longer open.
3. Every verdict in `VALIDATION.md` comes from the code as it ships, and the affected testsets pass.
4. The documents, the website and the validation report agree with the recorded results.
5. A change to the scope, an input range or a requirement changes this page first.
