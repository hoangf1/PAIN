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

**18 cases carry a verdict: 13 met, 5 not met** (since 2026-12-23, when every verdict was made to run the code as it
ships; 19 and 14 at release).

- **Against NASA's PAIN** (NASA's inputs, compared with what its program printed): **9 of 10 met.** The one miss, the
  cabin modes of two more aircraft, is a common 0.30–0.31 % frequency offset that the printed inputs do not explain.
- **Against measurement: 4 of 8 met** (5 of 9 at release; the flat-wall blocking check left, see below). Of the four misses, two are missed by the published prediction as well (NASA's
  PAIN for the test article's cabin levels, Pereira's CFD for the forward-flight directivity), one is a property of
  PAIN's noise-reduction equation (Eq. 18), and one (propeller torque) comes about half from XFOIL's section drag.

The 43 cases without a verdict (hand checks, identities, diagnostics, displays) are listed with their reasons in
`PAIN_Program/docs/validation/NO_VERDICT_CASES.md`. Each case's record is in `PAIN_Program/docs/validation/CASE_RECORDS.md`.

### Example aircraft

On the website's Aircraft comparisons page, each with a page of its inputs, where each comes from, the study rows and
the outputs. Only the Merlin IVC carries a verdict; the others show what the tool predicts for a real aircraft and how far
the answer moves with the inputs that are not published.

- **Merlin IVC**, NASA's flight run 10 (`PAIN.jl/examples/merlin_ivc`): every input printed by NASA, so it carries a
  verdict against NASA's PAIN (met); the measured flight levels are information.
- **ATR 72-500 in cruise** (`PAIN.jl/examples/atr72_500`): no verdict; the blade, the structure and the power flown are
  assumed. Baseline 89.3 dB(A) (86.5–94.7 over the study). Against a Class 1 measurement at one seat (Müller et al.,
  ICAS 2022) the first tone is predicted about 23 dB high (108.6 against 86.0 dB); diagnosed one input at a time, cause
  not established (ISSUE-061).
- **Dash 8 Q400 in cruise** (`PAIN.jl/examples/q400`): no verdict; the blade, the propeller's exact place and the
  stiffener and floor sections (another aircraft's) are assumed. Baseline 84.7 dB(A) (82.2–85.7 over the study),
  against 83.2 dB(A) measured at the front seat, all sources, with the Q400's active noise and vibration suppression
  working, which the tool does not model. The first tone is about 18 dB above the measured 80 Hz band (106.9 against
  89.0 dB); about 7 dB above an estimate with the suppression off, whose quoted reduction already includes the
  vibration absorbers. Diagnosed with the study rows and five structural runs, cause not established (ISSUE-063).
- Both take a cabin damping measured in a Dornier Do728 cabin (an assumption from another aircraft, chosen after
  diagnostic runs; ISSUE-060). XFOIL airfoil data in place of the built-in polar move their tones by at most 0.4 dB.
- **Dornier Do728 ground test** (`PAIN.jl/examples/do728`): a sensitivity study, no verdict. DLR's loudspeaker array in
  place of a propeller, with the published tones, outside level, reverberation time and cabin width, and the rest
  assumed, one changed per row; the measurement near the lining falls inside the study's spread at 2 of 5 tones.
- **Commander 695A** (against its flight measurements, NASA CR-178004): no verdict; the blade, the cabin cross-section
  and the stiffener sections are not printed, and its rectangular cabin is outside PAIN's cylinder with a floor.

### Known limits

- The cabin is PAIN's cylinder with a floor: no windows, no rectangular cabins.
- The skin grid is NASA's fixed patch around the propeller. Every run reports how much of the cabin it covers and warns
  when the skin outside it may matter; the grid settings extend it by hand, or the setting "Grow the grid until
  covered" repeats the run with a larger grid until the check passes.
- The first propeller tone is predicted 18–23 dB above what was measured on the two airliners (ATR 72-500, Dash 8
  Q400); the cause is not established.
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
- **Three-way view adds the Merlin IVC** (Validation page): this tool (the code as it ships since 2026-12-23; until then
  NASA's form of the program for that run), NASA's
  PAIN and the measured level (information only) for its flight run 10, beside CR-172428's test article; the test-article rows were rewritten with the code as it ships
  (they had moved by up to 0.6 dB since 2026-12-10; the page's counts are unchanged).

- **Short case names and a page per case** (readiness pass): every case has a short name, the report, what it
  compares and what it is compared with (for example `CR3813_CABIN_MODES_PAIN`), in the window, on the coverage charts
  and on the website; the long case ID stays the record key (`CASE_ID_GLOSSARY.md`). The window's Coverage tab can show
  only the cases against measurement, NASA's printed prediction or verification, with larger text; its pictures in the
  user guide are new. On the website each case with a verdict has its own page: what is compared, the criterion and
  why that bound (and what an error that size does further down the chain), the equations of the stages it runs, the
  report's own pages, the references. Six CR-172428 page links opened the wrong page (ISSUE-064, fixed). Each card shows the source's own
  pages (or the digitized figure) in the page instead of linking out to the report.
- **Code review fixes** (nine defects; no recorded result moved): the Bessel function J_n of the exact circular cabin
  past x = 12 (the series lost every digit by x ≈ 35); a cut-off above 5 kHz in the App. D mode set; the generalized
  force's cell area on a grid step other than 10° in the uncertainty runs; an outside field filled from F1A on a grid of
  other than 10 lines; the loudest point's dB(A) with a tone outside the reported bands, and its point levels with
  `trim_band_centre` on and `η_n_per_mode` off; the window's Run button now paints "Running…" first and keeps the window live between log lines, and a run
  still going when the window closes finishes before the program quits; a grey (unused) trim, mechanical or per-band η
  field no longer stops a run; a count-only chip; the website's Dark-mode button sits at the right again.
- **Point levels by NASA's Eq. (9):** the level at a point in the cabin (the loudest point, the Commander's mic seats)
  now sums the cabin modes in mean square, as CR-3813 Eq. (9) prints it; this code had added them coherently, a form
  of its own now kept only as an option. Every cabin average is unchanged. The Commander seat tones (no verdict) move
  from 34 to 30 of 108 within ±4 dB.
- **Documents reorganised:** `PAIN_Program/docs/` keeps at its root only METHODOLOGY, VALIDATION, LIMITATIONS,
  ROADMAP and a new README that says what each file and folder is for; the guides moved to `guide/`, the validation
  criteria and records to `validation/`, the notes on scripts, tests and the website to `developer/`. No text, number
  or verdict changed; the website keeps its page addresses.
- **Every verdict from the code as it ships** (2026-12-23): three cases ran a form the tool does not ship. The Merlin
  flight run now judges the shipped floor sign (met, 12/15; was 15/15 with the older sign, kept as information), the
  App. B pair loss factors come from the program's own tone sum (met, 19/19; was 16/19), and the flat-wall blocking
  check (Eq. 43 R1, not the shipped form) carries no verdict. 18 cases with a verdict: 13 met. A unit test now fails if
  a case with a verdict takes a method option away from its default without a recorded reason.
- **Continuous integration** (`.github/workflows/ci.yml`, 2026-12-22): every pull request and push to `main` loads and
  precompiles PAIN.jl, runs Aqua.jl and the unit tests, checks the layout of changed Julia files (JuliaFormatter),
  lints the workflows and checks the documents' relative links. The unit tests now run every file and list each
  failure, where they stopped at the first failing file; the one failure there, the CYL2D grid search comparing the
  rigid-body mode's round-off frequencies (GitHub issue #4), is fixed, and the runner loads JSON3 as `runtests.jl`
  does. No case, criterion or result changed.

### Requirements

Julia 1.13 (the lock file was made with 1.13.2). Windows is the tested platform; the commands are the same elsewhere.
Install and first run: `README.md` (the repository's front page).
