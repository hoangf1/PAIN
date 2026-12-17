# PAIN recreation

**Version 1.0.0** (2026-12-17) · [Release notes](CHANGELOG.md) · [Website](https://hoangf1.github.io/PAIN/)

A Julia reimplementation of NASA's **Propeller Aircraft Interior Noise (PAIN)** program: the propeller's noise at the
fuselage skin, the fuselage's blocking, the cabin's acoustic modes and the wall's structural modes, and the sound level
in the cabin. The propeller source is computed from the blade (CCBlade.jl and AcousticAnalogies.jl); the cabin follows
NASA's CR-3813 and CR-172428 as printed, with nothing fitted to the data it is compared with.

## Where it stands

| Compared with | Cases with a verdict | Met |
|---|---:|---:|
| What NASA's PAIN printed, on NASA's inputs | 10 | 9 |
| Measurement | 9 | 5 |
| **All** | **19** | **14** |

Why each miss is a miss: [the validation status page](PAIN_Program/docs/VALIDATION.md).

## Get started

1. Install Julia 1.13 and clone this repository.
2. In PowerShell, from `PAIN_Program\PAIN.jl`: `julia --project=. -e "using Pkg; Pkg.instantiate()"` (first time only).
3. Open the program window: `julia --project=. scripts/run_gui.jl`.

The full steps, the window and the Julia prompt: [PAIN_Program/README.md](PAIN_Program/README.md).

## Read more

- [The website](https://hoangf1.github.io/PAIN/): the method stage by stage with each equation's source, the
  validation, a user guide to the window, the roadmap.
- [Methodology](PAIN_Program/docs/METHODOLOGY.md) · [Validation criteria](PAIN_Program/docs/VALIDATION_GUIDELINE.md) ·
  [Case records](PAIN_Program/docs/CASE_RECORDS.md) · [Inputs and their sources](PAIN_Program/docs/INPUTS_AND_SETTINGS.md) ·
  [Roadmap](PAIN_Program/docs/ROADMAP.md)
