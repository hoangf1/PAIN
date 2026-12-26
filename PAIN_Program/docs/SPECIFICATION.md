# PAIN specification

**Approved 2026-12-26 (GitHub #7).** The author approved §1 (scope) on 2026-12-26. It restates the author's decision
of 2026-12-22: *recreate NASA's PAIN for propeller tones; anything beyond it is listed as an addition.*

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
  shipped code, gives a verdict (author 2026-12-23). Each criterion is fixed before the result is known; one written or
  restated after it carries the label *criteria set after results*, and a value fitted to the compared data makes the
  result *calibrated*, never a pass (`VALIDATION_GUIDELINE.md`).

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
| The band noise reduction: Eq. (18) below the changeover band, Eqs. (19)–(23) at and above it, Eq. (24) the band average | Refraction by the boundary layer and scattering by the fuselage beyond Eq. (43): assumed, not checked (`METHODOLOGY.md` §10–11) |
| The space-average level per tone, the point levels of Eq. (9), and the tones' dB(A) | Tuned vibration absorbers, synchrophasing, active noise control |
| NASA's measured loss-factor and insulation cards as inputs | A maker's proprietary propeller geometry (`ROADMAP.md`) |

## 4. Input ranges

For each key input: the range a case with a verdict has run, the range the code accepts, and what a run does outside
it. "Not checked" means the code has no guard: the run goes ahead and its result is outside what any case covers.
The outcomes outside the range are from project runs with one value changed (2026-12-25); GitHub #8 (2026-12-26)
turned the errors that named no input, and the runs that gave a meaningless level, into errors naming the field.

| Input | Tested with a verdict | Accepted by the code | Outside the accepted range |
|---|---|---|---|
| Cabin radius a | 0.508 m (NASA's test article) and 0.84 m (the Merlin IVC: run 10 and its mode and loss-factor cases); cabin modes only at 1.145 m and 1.875 m (CR-172428 App. C, not met); TP-1964's bare cylinder | above 0 | error naming `cabin.a_m` (until 2026-12-26: a = −0.5 m ran and reported −300 dB; a = 0 stopped with a LAPACK error) |
| Floor angle θ₀ | 56.6° (test article) and 50° (Merlin IVC run 10); cabin modes only at 62.6° (whose frequencies miss) and 73.7° (CR-172428 App. C); 0°, no floor (TP-1964, by a separate bare-cylinder routine, not the project path) | given as θ₀ (the usual way): between 0° and 180°; given as a floor width or height: width in (0, 2a], height in (0, 2a) | outside (0°, 180°): error naming `cabin.theta0_deg` (until 2026-12-26: −20° ran and reported −300 dB, 0° and 180° stopped with errors naming no input). Inside it, 120° stops at "no solvable App. C grid". Width or height: error naming the input |
| CYL2D grid NY | NASA's rule NY = 7(1 + cos θ₀) | any; a grid with no solution is replaced by the next of up to 10 finer grids | warning naming the grid used; error when none solves |
| Rotation sense | the printed runs' values | ±1 | error naming the input |
| Floor term sign | +1 (shipped; CR-172428 App. A item 2) | ±1 | error naming the input |
| Bands | NASA's 21 bands, 50 Hz–5 kHz | 1 to 26 standard 1/3-octave centres, strictly ascending (User Manual cards 3–6) | error naming the band |
| Loss factors per band (η_r, η_n) | CR-172428's printed cards | non-negative, at standard band centres | error naming the band |
| Insulation table | NASA's PF-105 deck (CR-172428 App. D) | rows of five numbers, at least two increasing frequencies, one row per band; frequency, wavelength and \|W\| above 0 | the window: error naming the line; a project file: error naming the row and the value (frequency, wavelength or \|W\| not above 0; until 2026-12-26 a log10 error that named no input) |
| MRP card values | the Merlin IVC's printed cards | all eight or none | error listing the eight |
| Propeller: blades, rpm, tip and hub radius, station arrays | Report 996's static propeller (tip radius 0.6096 m); Pereira's (2 blades, 8000 rpm, tip radius 0.15 m). The Merlin IVC's run starts from NASA's printed field, so it does not test the source | a whole number of blades ≥ 1, rpm > 0, 0 ≤ hub < tip, the station arrays given, not empty and of one length | error naming the field (GitHub #8; until then blades = 0, rpm ≤ 0 and hub > tip stopped with errors naming no input, a station array of another length was cut or stopped the run, and with no arrays an invented blade was used with no warning) |
| Tip Mach number | Report 996 Fig. 14(a), up to tip Mach 0.9 (its two misses are there) | any | a warning above helical tip Mach 1 (refusing it is a scope choice) |
| Flight speed | static (Report 996) and 16 m/s (Pereira's wind tunnel) | given (a missing speed is an error naming it); below 1 m/s, or negative, it is replaced by 20 m/s (static guard) | the replacement is listed in every run's warnings and `provenance.input_defaults` |
| Blade section angle with the built-in polar | none: the source cases with a verdict use XFOIL polars | any | each station past the clamp, or solved off the propeller branch, is listed in a warning with its share of the thrust |
| Skin grid extent | the User Manual grid (16 × 10 at πa/18) | any | a warning when the skin outside the grid could add 0.5 dB or more to a tone; "Grow the grid until covered" grows it |
| Tone frequency | cabin tones to 750 Hz (test article, 3 blades at 5000 rpm, H3) and about 523 Hz (Merlin IVC, H5); band noise reduction to the 5 kHz band (TP-1964) | any | not checked |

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
| R7 | The level at a point in the cabin sums the cabin modes in mean square | CR-3813 Eq. 9 | `CR3813_EQ8_POINT_FORM_CHECK` (a check, no verdict); `Unit tests: hf_tones_loudest_freefield` | no case with a verdict (`CR178004_C695A_SEAT_TONES_VS_MEAS` is information only); the check's all-node average equals Eq. (8) at H1–H3 (1.0, 1.0, 1.0; rerun 2026-12-25 with Eq. 9) |
| R8 | The band noise reduction uses Eq. (18) below the changeover band and Eqs. (19)–(23) at and above it | CR-3813 Eqs. 18–24; User Manual PAIN card 10 | `TP1964_NR_CHANGEOVER_VS_MEAS`; `Unit tests: noise_reduction` | not met (Eq. 18 gives a negative noise reduction in some bands; the Eq. 19 bands agree within 2.5 dB) |
| R9 | The tones' dB(A) is computed from the tone levels | IEC 61672-1 A-weighting; CR-172428's printed dB(A) | `Metrics dBA / SIL` | tests pass |
| R10 | The bands, the per-band loss factors and the insulation deck are read as NASA's cards are | User Manual cards 3–6, 22–33 | `Card inputs 38f-2 (bands, η_r/η_n per band)` | tests pass |
| R11 | A missing physical input is an error that names the field; a documented default for an optional setting is used only if the run lists it in its warnings and provenance | the author's rule of 2026-12-22 (CLAUDE.md) | `Unit tests: no_silent_fallbacks` (GitHub #8); `Unit tests: lint` (#9) | tests pass. The cabin inputs that take NASA's test-article value are listed, not errors: the author's decision is open (GitHub #22) |
| R12 | Every verdict comes from the code as it ships; a case that runs another form carries no verdict, or gives its recorded reason (`VERDICT_METHOD_EXCEPTIONS`: the Merlin's information rows, TP-1964's measured loss factors) | the author's rule of 2026-12-23 | `Unit tests: method_options` (every verdict case run under the method log) | tests pass |
| R13 | The source of each default is stated, and a run that uses NASA's test-article values for an aircraft says so | this recreation (provenance) | `Unit tests: aircraft_provenance` | tests pass |

## 6. Additions and differences from NASA

**Additions** (not in NASA's PAIN):

| Addition | Why | Where it is described |
|---|---|---|
| The propeller source: blade loads by BEMT (CCBlade.jl) and the sound by Formulation 1A (AcousticAnalogies.jl), where NASA took the outside field from ANOPP or a measurement | A run needs an outside field computed from the blade, and ANOPP is not part of this recreation | `METHODOLOGY.md` §2.3; source cases in `VALIDATION.md` (not a validated replacement for ANOPP) |
| The built-in polar for blade sections with no airfoil data (lift 2π·α, drag 0.01 + 0.15·α², held past ±20°) | A project run needs section data; XFOIL is not needed for cruise tones | `LIMITATIONS.md`, "Airfoil data" |
| The static guard (below 1 m/s, 20 m/s is used) | this recreation's choice for a standing propeller (plan 25a) | `INPUTS_AND_SETTINGS.md` |
| The loudest point and its dB(A) | A passenger hears the worst seat; Eq. (9) gives the point values | `METHODOLOGY.md` §7 |
| The speech interference level of the tones (ANSI S3.14) | A measure of the cabin besides dB(A); not found in NASA's three reports | `METHODOLOGY.md` §7 |
| The coherent point form (an option; the shipped form is Eq. 9) | This tool's form before 2026-12-22, kept for comparison | `loudest_point.jl` |
| Sound bridges in Eq. (23) (an option) | Sharp's bridge model, an extension beyond CR-3813 | `sharp_bridges.jl` |
| The skin-grid coverage check, and "Grow the grid until covered" (off by default) | NASA's fixed patch may miss skin that matters on a full-size cabin | `LIMITATIONS.md`, "Real aircraft" |
| Warnings for blade stations off the propeller branch or past the polar's clamp | Such a station's loads are not a real solution | ISSUE-062 |
| The rule for the axial cabin modes, ⌈2ω_H L_c/(π c)⌉ per tone | This recreation's rule, held by the convergence rule of `VALIDATION_GUIDELINE.md` register d | `INPUTS_AND_SETTINGS.md` |
| Options off by default: q = 0 cabin modes coupled, floor cross terms, trim at the band centre, the Ritz estimate of the wall modes (`mrp.jl`), the surrogate path, scaling to ANOPP Table 8, the high-frequency tone form of Eqs. (15)–(16) (tone model auto) | To reproduce or study a form other than the shipped one; none carries a verdict | `INPUTS_AND_SETTINGS.md`, "Settings" |
| The uncertainty band | Spread of a result over the assumed inputs | `METHODOLOGY.md` §8.1 (Phase 31) |
| The program window, the 3D mode animation, the website and the validation report | Using and showing the tool | `guide/` |

**Differences** from NASA's printed program, each with its label:

| Difference | Label |
|---|---|
| A cabin mode's lining loss factor per mode, worked out at its band centre | calibrated: the rule was read from CR-172428 App. B; its held-out check is `CR172428_TABLE12_ETAT2_LEVELS_VS_PAIN` |
| The floor term sign +1 (CR-172428 App. A item 2), where run 10's printout follows −1 | this project's inference that the printout uses −1 (Phase 108); the −1 rows are information only |
| The 2-D part of the cabin-mode frequencies at 341 m/s | CYL2D's own value (CR-3813 Table C-1) |
| The tones stay on Eq. (8) at every frequency (tone model eq8), where the User Manual (§3 item 8, PAIN card 10) switches them to the high-frequency form at an estimated band when the card is 0 | this recreation's choice; the switch is the auto option |
| On NASA's own CYL2D grid, eigenvalues that come out nearly real are taken as real, and when a grid has no solution up to 10 finer grids are tried | this recreation's choice (ISSUE-033, Q60); each is named in a warning |
| An η_r cap (0 = none) is an option, off; NASA used 0.15 for CR-3813 Figs. E-18 and E-21 | off by default: this recreation's choice |

## 7. Definition of done for the release

The release is done when every item below holds. No tag or GitHub Release is made unless the author asks.

1. M1, M2 and M3 of `ROADMAP.md` are met, each part merged with the author's OK.
2. Every requirement's case or test runs and gives the status recorded for it, and R11 is no longer open.
3. Every verdict in `VALIDATION.md` comes from the code as it ships, and the affected testsets pass.
4. The documents, the website and the validation report agree with the recorded results.
5. A change to the scope, an input range or a requirement changes this page first.
