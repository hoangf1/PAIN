# Commander 695A in flight

Read by `site/build_site.jl` for the website's Commander 695A page (2026-12-10, author: "Commander 695A in flight ...
needs something similar to the full atr 72-500 example inputs sources and a coverage map should also explain if the
inputs were tuned"). The inputs table, the coverage chart, the results and the figures are built from the case file
(`PAIN.jl/examples/commander695a_cr178004.json`), `docs/CASE_RECORDS.md` and the recorded snapshot.

## What it is

The tool run end to end on a real aircraft: a Gulfstream Commander 695A twin turboprop in flight, against NASA's flight
measurements of it (NASA CR-178004, Wilby, McDaniel and Wilby 1985, flight 3: bare cabin, no sidewall treatment). Four
comparisons run the same model at Table 4's 18 flight conditions: the cabin's overall dB(A), the propeller tones in the
cabin (as a cabin average and at the microphone seats), and the tones on the outside of the fuselage.

**No verdict.** The blade shape, the cabin's cross-section and the stiffener sections of the 695A are not printed, so
they are assumed, and the real cabin is close to rectangular, which PAIN's cylinder with a floor cannot represent. Under
the rule that a verdict needs every compared input printed or measured (Phase 118), these comparisons carry none; they
show how the tool behaves on an aircraft it was not built around.

## Was anything tuned?

**No input was fitted to the measured levels.** Each comparison's form (what is compared, the tolerance, how many points
must be within it) was fixed and dated before its first run (2026-11-03 and 2026-11-04). In detail:

- **Printed inputs** are used as printed: the blade count, diameter, tip clearance, skin thickness, frame spacing,
  the propeller plane's position, the rotation, and each condition's altitude, airspeed, outside air temperature, cabin
  altitude, rpm and shaft power (CR-178004 secs. 2.1–2.4, Table 4).
- **The blade pitch is solved, not fitted:** for each engine and condition, the pitch is set so the blade's computed
  shaft power equals the power CR-178004 prints. That matches a printed input; it does not look at any sound level.
- **Assumed inputs** were chosen before the first run, each for a stated reason (the table below): a published blade of
  another Aero Commander scaled to the printed diameter, a circular section of the printed cabin height, the floor angle
  of the printed aircraft nearest in radius, NASA's test-article stiffener sections, PAIN's default cabin loss factor.
  None was changed after a result was seen.
- **No scaling to NASA's Table 8:** the case file turns it off (`anopp_table8_calibrate = false`, ISSUE-056).
- **One fix after the first run.** The first runs (2026-11-03) were 15 dB low in the cabin while the outside tones
  were 4 dB high, so the loss was in the wall. The cause was a code defect: only the 32 lowest wall modes were kept,
  and on this 5.33 m cabin they end at 105 Hz, below most tones. The fix keeps every mode up to twice the highest tone
  (Phase 123) and applies to every run; it rests on the convergence of the mode series, not on a fitted value. Because
  it was found from these comparisons' own data, the later results are **fixed using its own data** (labels of
  2026-12-01): they cannot vouch for themselves, which is one more reason they carry no verdict.
- **Disclosure.** A different program had been run against the same measurements before these forms were written; no
  input of this tool was chosen from it.

## Sources

- NASA CR-178004: J. F. Wilby, C. D. McDaniel, E. G. Wilby, *In-flight acoustic measurements on a light twin-engined
  turboprop airplane*, 1985. Table 4 (flight 3 conditions), App. A (outside tones), App. B (cabin tones per engine),
  App. E (cabin 1/3-octave spectra), Tables 7 and 8 (microphone positions), secs. 2.1–2.4 (the aircraft).
- NASA TM-85722 (cabin height 1.45 m and length 5.33 m, through this project's plan).
- NASA CR-3813 (PAIN's method; the test-article stiffener sections) and CR-172428 (the floor angle of the Merlin IVC).
- The blade: `PAIN.jl/examples/bbn_aerocommander_tipA.json`, an Aero Commander blade (radius 1.18 m) itself assumed
  from an unverified reading of a Hartzell manual.
