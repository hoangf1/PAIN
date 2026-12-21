# Changelog

## Unreleased

- **Aircraft comparisons page** on the website (author 2026-12-20: "it should have its own separate page"): the ATR
  72-500, the Dash 8 Q400 and the Commander 695A against their cabin measurements, no verdict. The Validation page and
  the user guide point to it.
- **Dash 8 Q400 example** (`PAIN.jl/examples/q400`): the published propeller size, cruise power, altitude, speed,
  skin and trim; the blade assumed. Set beside NIOSH's cabin measurement, taken with the noise suppression on.
- **Full example pages** for the Dash 8 Q400 and the Merlin IVC (NASA flight run 10, `PAIN.jl/examples/merlin_ivc`),
  like the ATR 72-500's: every input with its source, the outputs and the comparisons. Linked from the Aircraft
  comparisons page; the three pages share `examples/example_page_common.jl`.
- **ATR 72-500 lining sweep** (diagnostic, nothing adopted): no realistic lining brings the prediction to the
  measurement. The ATR study's stored results re-run with the current code.
- The test suite runs in 13 min instead of 94; ISSUE-059 (every case's report link opens a real record).

## v1.0.0 (2026-12-19)

The first release. A Julia reimplementation of NASA's Propeller Aircraft Interior Noise (PAIN) program, from the
propeller to the sound level in the cabin, with its validation record.

### What it does

- **The source:** blade loads by blade-element momentum theory (CCBlade.jl), and the propeller's tones at the fuselage
  skin by Farassat's Formulation 1A (AcousticAnalogies.jl), from the blade geometry and section polars (XFOIL, with
  measured polars where they exist).
- **The cabin**, as NASA's CR-3813 and CR-172428 print it: the fuselage's blocking (Eq. 43), the cabin's acoustic modes
  (CYL2D), the wall's structural modes (App. D), the lining's trim and loss factors (App. A, §3.8), and the tone levels
  in the cabin (Eq. 8), with the high-frequency tones and broadband of Eqs. 11–23.
- **A program window** (Qt), opened with `pain.cmd` from the repository's top folder: tabs Run (every input as a field
  with its unit, default and source; project files), Cabin modes, Coverage (the stages each check runs), Validation
  (the cases with their plots and verdicts) and Printed outputs (NASA's printed tables beside this code's numbers).
- **3D mode animation:** a cabin acoustic mode and a wall structural mode on the 3D cabin, with a rainbow fringe as
  Nastran shows results; a separate viewer that can be turned, zoomed and panned with the mouse, with menus and ◀ ▶
  buttons to pick or step through every cabin mode (with its axial order q) and wall mode.
- **A website** ([hoangf1.github.io/PAIN](https://hoangf1.github.io/PAIN/)): the method stage by stage with each
  equation's source, the validation, a user guide to the window, the roadmap.

### Validation

A case carries a met / not-met verdict only if it runs the code as shipped, every input it uses is printed or
measured, and it is compared with a measurement or with what NASA's program printed. No value is fitted to the data it
is compared with; a result that was is labelled calibrated and never counts as a pass. Criteria are fixed and dated
before each comparison.

**19 cases carry a verdict: 14 met, 5 not met.**

- **Against NASA's PAIN** (NASA's inputs, compared with what its program printed): **9 of 10 met.** The one miss, the
  cabin modes of two more aircraft, is a common 0.30–0.31 % frequency offset that the printed inputs do not explain.
- **Against measurement: 5 of 9 met.** Of the four misses, two are missed by the published prediction as well (NASA's
  PAIN for the test article's cabin levels, Pereira's CFD for the forward-flight directivity), one is a property of
  PAIN's noise-reduction equation (Eq. 18), and one (propeller torque) comes about half from XFOIL's section drag.

The 42 cases without a verdict (hand checks, identities, diagnostics, displays) are listed with their reasons in
`PAIN_Program/docs/NO_VERDICT_CASES.md`. Each case's record is in `PAIN_Program/docs/CASE_RECORDS.md`.

### Example aircraft

The Commander 695A (against its flight measurements, NASA CR-178004) and the ATR 72-500 run end to end. Neither
carries a verdict: their blade shape and fuselage structure are not published, so those inputs are assumed.

### Known limits

- The cabin is PAIN's cylinder with a floor: no windows, no rectangular cabins.
- The skin grid is NASA's fixed patch around the propeller. Every run reports how much of the cabin it covers and warns
  when the skin outside it may matter; extending it is by hand (the grid settings).
- The source has no experimental validation at turboprop size and tip Mach with the blade printed: no such data
  were found.
- Three cases name a report file that was never written (ISSUE-059); their window link goes nowhere. No number or
  verdict is affected.

### Changes in the last days before release

- The outside field is no longer scaled to NASA's Table 8 peaks unless a project asks for it (ISSUE-056).
- NASA's insulation deck is read one row per band, as PAIN reads its cards 22–33 (ISSUE-057). No verdict changed.
- Every run reports what the skin grid covers (ISSUE-053).
- Every case ID names its report, what it covers and what it is compared with (ISSUE-054).
- The repository reorganized: current documents in `docs/`, the project's record in `docs/history/`, one README at the
  repository's front page, the other notes under plain names (ISSUE-058).
- The window's tabs reordered (Run, Cabin modes, Coverage, Validation, Printed outputs); `pain.cmd` opens it without
  `cd`; the 3D viewer picks any mode; all Julia code formatted with JuliaFormatter (layout only).

### Requirements

Julia 1.13 (the lock file was made with 1.13.2). Windows is the tested platform; the commands are the same elsewhere.
Install and first run: `README.md` (the repository's front page).
