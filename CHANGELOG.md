# Changelog

## v1.0.0 (on `main` since 2026-12-19; not tagged)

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
  equation's source, the validation, a user guide to the window, real aircraft against their cabin measurements, the
  roadmap.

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

On the website's Aircraft comparisons page, each with a page of its inputs, sources and outputs:

- **Merlin IVC**, NASA's flight run 10 (`PAIN.jl/examples/merlin_ivc`): every input printed by NASA, so it carries a
  verdict against NASA's PAIN (met); the measured flight levels are information.
- **ATR 72-500** (`PAIN.jl/examples/atr72_500`) and **Dash 8 Q400** (`PAIN.jl/examples/q400`): no verdict, because the
  blade shape (and for the ATR the structure) is not published. Both predict the first propeller tone about 12 dB
  above the measurement; a sweep of the ATR's lining found no realistic lining that closes the gap (diagnostic,
  nothing adopted; `docs/history/reports/aircraft_comparisons_2026-12-20.md`).
- **Commander 695A** (against its flight measurements, NASA CR-178004): no verdict, for the same reason.

### Known limits

- The cabin is PAIN's cylinder with a floor: no windows, no rectangular cabins.
- The skin grid is NASA's fixed patch around the propeller. Every run reports how much of the cabin it covers and warns
  when the skin outside it may matter; extending it is by hand (the grid settings).
- The source has no experimental validation at turboprop size and tip Mach with the blade printed: no such data
  were found.

### Changes in the last days before release

- The outside field is no longer scaled to NASA's Table 8 peaks unless a project asks for it (ISSUE-056).
- NASA's insulation deck is read one row per band, as PAIN reads its cards 22–33 (ISSUE-057). No verdict changed.
- Every run reports what the skin grid covers (ISSUE-053).
- Every case ID names its report, what it covers and what it is compared with (ISSUE-054).
- The repository reorganized: current documents in `docs/`, the project's record in `docs/history/`, one README at the
  repository's front page, the other notes under plain names (ISSUE-058).
- The window's tabs reordered (Run, Cabin modes, Coverage, Validation, Printed outputs); `pain.cmd` opens it without
  `cd`; the 3D viewer picks any mode; all Julia code formatted with JuliaFormatter (layout only).
- Every case's report link opens a real record (ISSUE-059).
- The full test suite runs in 13 min instead of 94 (the coupling integrals computed once per tone sum; same numbers).
- The Aircraft comparisons page, the Dash 8 Q400 and Merlin IVC example pages, and the ATR lining sweep (2026-12-20).
- Why the ATR and Q400 first tone was high (ISSUE-060): not the blade; mainly the cabin damping of a lined cabin. Both
  examples now take a cabin damping measured in a Dornier Do728 regional-airliner cabin (an assumption from another
  aircraft): ATR 96.9 to 89.3 dB(A), Q400 90.0 to 84.7 dB(A).
- `pain.cmd` finds Julia by itself; README Steps 0 and 3 give commands to paste as they are.
- **Dornier Do728 sensitivity study** (`PAIN.jl/examples/do728`, no verdict): DLR's ground test with a loudspeaker array
  in place of a propeller; the published values (tones, outside level, the cabin's reverberation time and width) and
  assumed ones, one changed per row. The measurement near the lining falls inside the spread at 2 of 5 tones.
- **ATR 72 against a Class 1 measurement** (Müller et al., ICAS 2022): the first tone is predicted about 23 dB above the
  measured tone; the phone-app comparison is kept as context only (ISSUE-061). Diagnosed one input at a time: no
  single input explains it (at most 4.1 dB each); cause not established, inputs not found.
- **Blade-station check:** every aircraft run lists the blade stations solved off the propeller branch or past the
  built-in polar's ±20° clamp, with their share of the thrust, in a warning, in the result (`blade_check`) and in the
  window's notes (ISSUE-062). The run itself is unchanged.
- **Airfoil data checked:** XFOIL tables with or without Viterna post-stall data move the ATR and Q400 examples' cabin
  tones by at most 0.4 dB; a Limitations page on the website states this and the tool's other limits.
- **Q400 compared with what was measured:** its first tone is about 18 dB above the measured band (suppression on);
  against an estimate with the suppression off it is 7 dB, and the reduction added back already includes its vibration absorbers, so the pages no
  longer put the rest down to absorbers and synchrophasing on either aircraft (ISSUE-063, cause not established).
- **Grow the grid until covered** (setting `grid_auto_grow`, off by default): a run whose grid coverage check warns is
  repeated with the skin grid larger at the same spacing until the check passes (ISSUE-053 option 1). On the ATR
  72-500 example, growing the grid to the cabin's end left the tones unchanged.
- **Three-way view adds the Merlin IVC** (Validation page): this tool (in NASA's form of the program for that run), NASA's
  PAIN and the measured level (information only) for its flight run 10, beside CR-172428's test article; the test-article rows were rewritten with the code as it ships
  (they had moved by up to 0.6 dB since 2026-12-10; the page's counts are unchanged).

### Requirements

Julia 1.13 (the lock file was made with 1.13.2). Windows is the tested platform; the commands are the same elsewhere.
Install and first run: `README.md` (the repository's front page).
