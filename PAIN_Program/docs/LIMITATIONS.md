# Limitations

What the tool does not do, what it has not been shown to do, and the open problems. Each entry
says what the limit is, the evidence, and what it means for a run. One section says the opposite: where a check showed
that something a user might expect to need is not needed (airfoil data from XFOIL). The cases and their verdicts are on
the Validation page (`VALIDATION.md`); what the method claims and does not claim is in `METHODOLOGY.md` §10–11.

## What it predicts

- **The propeller's tones only.** The tool gives the cabin level of each propeller harmonic and the dB(A) of those tones
  together. Engine, boundary-layer, air-conditioning and other noise are not computed, so a cabin's measured dB(A) is an
  upper bound on the tool's result, not something it should match.
- **The airborne path through the fuselage wall.** Vibration carried from the engine through the wing and the mounts is
  not computed.
- **A cylinder with a floor.** PAIN's cabin is a circular cylinder with a flat floor. Windows, a non-circular section and
  a rectangular cabin (the Commander 695A's) cannot be represented (`ROADMAP.md`, "Decided not to do").
- **No treatments that act on the tones.** Tuned vibration absorbers and propeller synchrophasing, fitted on airliners
  such as the ATR 72 and the Dash 8 Q400, are not modelled. Reported reductions are about 10–13 dB and a few dB.
- **Refraction and scattering are assumed.** The sound's bending by the fuselage boundary layer and its scattering by
  the fuselage are not checked against data; every result depends on them (`METHODOLOGY.md` §10–11).

## How far it has been shown right

- **18 cases carry a verdict: 13 met, 5 not met.** Against NASA's PAIN printouts 9 of 10 are met; against measurement 4
  of 8 (`VALIDATION.md`, run of 2026-12-23; every verdict runs the code as it ships since 2026-12-23). Of the 4 misses against measurement, two are made by PAIN's own printed
  prediction or a higher-fidelity method too; one is a property of PAIN's noise-reduction equation (Eq. 18 gives a
  negative noise reduction in some bands); one, the propeller's torque, comes about half from XFOIL's section drag, about
  25 % below the measured drag.
- **Being close to PAIN is not being right.** On NASA's test article the tool reproduces PAIN's printed cabin levels
  (9/9 within 2.0 dB; calibrated, since the cabin loss-factor rule was read from NASA's printout), and both miss the same measured levels (5/9 within 4 dB). A faithful recreation inherits PAIN's
  misses.
- **The structure model is not checked against measured modes.** The App. D solver reproduces NASA's printed mode list
  for the Merlin IVC (200 of 221 within the criterion), but neither NASA's model nor this one was compared with a
  measured fuselage; this is accepted as PAIN's level of fidelity.
- **No measured check above 2 kHz** for the test article's interior (NASA's Figs. E-9 and E-10 end near 2 kHz).
- **The lining model is not checked against laboratory coupons.** Its masses and insulation data come from NASA's
  report; several properties are assumed (`METHODOLOGY.md` §10).
- **The cabin-mode grid.** NASA's grid (NY = 10) is kept; its mode frequencies are within 4.9 % of a converged grid.

## The propeller source at turboprop size

- **Not a validated replacement for NASA's ANOPP.** The propeller source (blade loads from CCBlade, sound from
  Formulation 1A) meets its static checks (Report 996: 3 cases met) and the phase of Pereira's forward-flight test, but not
  Pereira's levels (10/14) or the thrust and torque of Report 996's propeller (27/32).
- **High in flight near the blade tips.** On NACA Report 1377's 3.40 m propellers in flight, the only near-field
  forward-flight data found with the blade printed at turboprop size, the code is a median 6 dB above the measured
  levels at a boom microphone 0.53 m from the tips; 43 of 179 levels are within ±3 dB. On the ground the same blades are
  a median 1.8 dB high (ISSUE-048; flight `history/reports/phase156_r1377_flight.md`, ground
  `history/reports/issue048_r1377_ground.md`). Where the outside level matters for a
  turboprop in flight, take it from measurement if there is one.
- **The wall's effect has no case for the rule the predictions use.** The rise in level as the skin reflects the sound
  (blocking) is predicted with R2, 0.8 times Eq. (43) (CR-172428 §5.3.2), which no measurement checks. Eq. (43) itself (R1)
  agrees with the measurement at a flat wall (Report 996 Fig. 10, 5 of 5 within 1.5 dB); R1 is not the shipped form, so
  that comparison carries no verdict since 2026-12-23, and R2, a fuselage form, would not meet it there (1 of 5). At a
  curved wall the measured rise is 0.7–4.9 dB, shown as information with no criterion (ISSUE-006,
  `history/reports/phase144_blocking_r2.md`).

  ![Eq. (43) R1 and R2 against the measured rise at a flat wall, Report 996 Fig. 10: measured 4.56–7.30 dB, R1 5.97–6.00 dB, R2 4.03–4.06 dB](validation_reports/figures/Blocking_Eq43/NACA996_FIG10_BLOCKING_FLAT_VS_MEAS.png)

## Real aircraft

- **Only the Merlin IVC carries a verdict.** NASA printed every input of its flight run. The ATR 72-500, Dash 8 Q400,
  Commander 695A and Dornier Do728 have unpublished inputs and carry none: they show what the tool predicts and how far it
  moves, not whether it is right (Aircraft comparisons page).
- **Assumed inputs.** The blade (another propeller's blade, scaled), the fuselage structure (the NASA test article's
  values unless a project gives its own: the run warns), the power flown, and the cabin damping (measured in a Dornier
  Do728 cabin, used for the ATR and Q400).
- **The ATR 72-500's first tone is about 23 dB above a Class 1 measurement of it** (ISSUE-061, diagnosed, cause not
  established). Not the lining, the blade, the airfoil data, other noise sources, the power flown or the cabin's length;
  each assumed structural input moves it a few dB (twice the shell mass 4.1 dB). No single input explains it. Settling
  it needs the ATR's structure, its power in cruise, or a measurement with the vibration absorbers off.
- **The Dash 8 Q400's first tone is about 18 dB above the measured band** (ISSUE-063, diagnosed, cause not
  established). Every published Q400 measurement was taken with its active noise and vibration suppression working.
  Adding back the reduction Bombardier quotes for it gives an estimate, not a measurement, about 7 dB under the
  prediction. That reduction already includes the suppression's vibration absorbers, so the Q400 is not closer than
  the ATR because it is better predicted, only because what its treatment removes is published. Run one at a time, the
  study's rows (power, altitude, the propeller's place) and the assumed stiffener, floor and damping values lower it by
  at most 2.6 dB each. Four real blades with XFOIL data raised it 1.2–2.3 dB (run before the cabin damping); only
  the trim's foam data was not varied.
- **Stations next to the hub can have no ordinary solution** (ISSUE-062). On the Q400 example's stand-in blade the
  hub-loss correction leaves the blade-element equations no propeller-branch solution at the station next to the hub; the
  solver's fallback has almost no air passing through the disc there, and the station carries 9.2 % of the thrust. It
  does not move the cabin tones (next section). Every aircraft run now lists such stations, and stations past the
  built-in polar's clamp, in a warning with their share of the thrust; the run itself is unchanged.
- **The skin grid is a fixed patch.** As in NASA's PAIN, the outside pressure is sampled on a patch around the
  propeller; every run reports what it covers and warns when the skin outside it may matter. The setting "Grow the
  grid until covered" (off by default) grows it at the same spacing until that check passes. On the ATR 72-500
  example a grid the check passes had converged: growing it to the cabin's end moved the tones by nothing and
  dB(A) by 0.1 dB; other aircraft were not checked this way.

## Airfoil data: when XFOIL is not needed

Running XFOIL for every new propeller is not needed for the cabin tones in cruise. A project run uses a built-in polar
for the blade's sections: lift 2π·α with no camber and drag 0.01 + 0.15·α², both held at their ±20° values (about 2.2
and 0.028) beyond that. These are the defaults of four settings (Settings › Source, "Default polar"); the evidence below is for
the defaults only. (A project cannot give its
own lift and drag tables: `propeller.airfoil_polar_files` is not read by a project run; only the validation cases and
diagnostic scripts use XFOIL tables.)

**Evidence (2026-12-21, diagnostic, no input changed).** The ATR 72-500 and Q400 examples' first rows were run with the
built-in polar, with NACA Report 1377's NACA 16 XFOIL tables, and with the same tables extended past stall (Viterna).
The blade pitch is solved again each time so the propeller absorbs the stated shaft power.

| Aircraft | Polar | Cabin tones H1 / H2 / H3 (dB) | Propeller tones, dB(A) |
|---|---|---|---|
| ATR 72-500 | built-in | 108.6 / 79.2 / 69.6 | 89.3 |
| ATR 72-500 | XFOIL, with or without Viterna | 108.5 / 79.2 / 69.6 | 89.3 |
| Dash 8 Q400 | built-in | 106.9 / 88.3 / 74.1 | 84.7 |
| Dash 8 Q400 | XFOIL | 107.1 / 88.7 / 74.4 | 85.0 |
| Dash 8 Q400 | XFOIL + Viterna | 106.9 / 88.5 / 74.3 | 84.8 |

The cabin tones move by at most 0.4 dB and the dB(A) by at most 0.3 dB. On a different blade (Report 1377's tapered
blade at the ATR's cruise) the outside first tone is 131.3 dB with the built-in polar and 131.1 dB with XFOIL. Changing
the blade itself moves the outside first tone more, 0.6–2.2 dB, but still little. Details and scripts:
`history/reports/issue060_first_tone_2026-12-21.md` sections 1 and 7.

**Why.** With the pitch solved for the power, the torque is fixed by the power; the polar only changes how the load
spreads along the blade. In cruise the sections away from the root run at about 8° angle of attack or less, where every
polar is close to straight. The exception is the Q400 example's root station (about 95°, see "Real aircraft"), and even
there real polars with a post-stall extension leave the cabin tones within 0.2 dB.

**When the airfoil data does matter.**

- **Thrust and blade loads.** XFOIL with Viterna changed the Q400's thrust by 6 %, and the solved pitch is not a real
  blade angle with the built-in polar (it has no camber). The loads case against measurement uses XFOIL.
- **Near the blade tips.** On Report 1377's propellers in flight, swapping one XFOIL airfoil family for another (NACA 16
  for 4-digit) moved the level at the boom microphone by a median 0.5 dB but by up to 11.5 dB at one level.
- **Sections near or past stall.** The built-in polar never stalls: past 20° it keeps its lift and its drag stays at
  about 0.028. At high power and low speed (take-off, ground running), or with a blade twisted for another speed,
  sections may stall, and a project run cannot take real polars with a post-stall extension. The run warns when a
  station is past the 20° clamp (a real section usually stalls before that), but cannot correct it; such a run is
  outside what this check covers.
- **Two aircraft, one cruise row each.** The check covers the ATR 72-500 and Q400 examples; another propeller or
  condition is not covered by it.

## Open issues

None. The last three, the ATR 72-500's and the Dash 8 Q400's first tones and the Q400 example's root blade station, were diagnosed and closed;
both aircraft's gaps stay limitations (see "Real aircraft"). The full list, open and closed, is `history/ISSUES.md`.
