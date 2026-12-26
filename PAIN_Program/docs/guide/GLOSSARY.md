# Glossary

Plain definitions of the terms the documents and the website use (2026-12-10). What the parts of a validation case's
ID mean is in [`CASE_ID_GLOSSARY.md`](../validation/CASE_ID_GLOSSARY.md); equation numbers are those of NASA CR-3813 unless another
report is named.

## Sound and levels

| Term | Meaning |
|---|---|
| Tone, harmonic (H1, H2, H3 …) | A propeller makes most of its noise at single frequencies: the blade passing frequency (H1) and its whole multiples (H2 = twice it, H3 = three times). |
| Blade passing frequency | How often a blade passes a fixed point: number of blades × rpm / 60, in Hz. |
| Broadband noise | Noise spread over all frequencies rather than at the tones. |
| dB (sound pressure level) | 20 log₁₀ of the root-mean-square pressure over 20 μPa. A 6 dB rise doubles the pressure. |
| dB(A), A-weighting | A level with each frequency weighted the way the ear hears it: low frequencies count less. |
| 1/3-octave band | A frequency band one third of an octave wide; levels are often given per band. |
| SIL (speech interference level) | The average of the levels in the speech bands; it says how hard it is to talk. |
| Space average | A level averaged over the whole cabin, which is what PAIN predicts, as opposed to the level at one seat. |
| Noise reduction | The level outside the fuselage minus the level inside, in dB. |
| Crossover frequency | Where PAIN changes from summing single modes (Eq. 8) to its high-frequency method (Eqs. 19–23): the band holding at least 10 cabin modes (400 Hz for the test article). |

## The propeller (the source)

| Term | Meaning |
|---|---|
| Free field | The sound of the propeller alone, with no fuselage in the way. |
| BEMT (blade element momentum theory) | Splits the blade into strips and finds the lift and drag on each from the flow it meets; gives the blade loads, thrust and power. Here it is computed by the CCBlade.jl package. |
| Polar | A blade section's lift and drag against its angle to the flow. This recreation makes them with XFOIL or takes measured ones. |
| F1A (Farassat's formulation 1A) | Computes the sound a moving blade radiates from its loads and its thickness. Here it is computed by the AcousticAnalogies.jl package, which reads CCBlade.jl's solution directly. |
| ANOPP | NASA's Aircraft Noise Prediction Program; CR-3813 prints its free field for the test article (Table 8). |

## The fuselage and cabin

| Term | Meaning |
|---|---|
| Skin grid (160 points) | Where PAIN samples the outside pressure: 16 stations along the fuselage by 10 lines around it, on the quarter nearest the propeller. |
| Blocking (Eq. 43) | The fuselage reflects sound, so the pressure on its skin is higher than the free field, up to twice (+6 dB) where the sound hits it straight on. R1 is Eq. (43) as printed; R2 is CR-172428's revision (0.8 × R1, never below the free field). |
| Skin field, blocked pressure | The pressure on the skin after blocking: what drives the wall. |
| Grid extension | Fills the 160 points from one measured line by an assumed fall-off; used only on NASA's measured test-article field. |
| Structural modes (MRP) | The ways the fuselage wall (skin, stringers, frames and floor) vibrates, each at its own frequency. NASA's program for them is MRP. |
| Cabin acoustic modes (CYL2D) | The standing sound waves of the cabin, each at its own frequency. NASA's program for the cross-section is CYL2D. |
| Generalized force (Eq. 42) | How strongly the skin pressure pushes one structural mode. |
| Coupling, f′ (Eq. 52) | How well the shape of one structural mode matches the shape of one cabin mode: how much the wall's motion drives that cabin mode. |
| ε_n | The normalization factor of a cabin mode: one over the mean square of its shape over the cabin (Eq. C.11). |
| Loss factor (η) | The share of a mode's energy lost per cycle. η_r is for a structural mode, η_n for a cabin mode, η_T for the trim panel. |
| Trim, lining, sidewall treatment | The insulation blanket and inner panel on the wall. They cut what the wall passes into the cabin, and they absorb sound inside it. |
| Test article | NASA's laboratory fuselage of CR-3813 and CR-172428: a stiffened aluminium cylinder 1.02 m across, with a floor. |
| Commander 695A, Merlin IVC | Twin turboprop aircraft whose cabin noise NASA measured in flight (CR-178004; CR-172428). |

## Checks and verdicts

| Term | Meaning |
|---|---|
| Validation case | A registered check: fixed inputs, a reference, and a criterion written down, with its date, before the case was first run. |
| Criterion | The pass rule of a case, such as "within ±3 dB at 7 of the 9 points". |
| Verdict: met / not met | Whether a case meets its criterion. Only a case that runs the code as it ships, has every input printed or measured, and compares with a measurement or with what NASA's program printed can carry one. |
| Against NASA's PAIN | A comparison with what NASA's own program printed for the same inputs: it tests whether this recreation does what PAIN does. |
| Against measurement | A comparison with measured data: it tests whether the result is right. |
| No verdict | A case that runs and is recorded but cannot pass or fail: an input is assumed, it runs a form of the program that does not ship, or it compares with something other than a measurement or NASA's program. |
| Verification | A check against an equation, a hand calculation or another method: it shows the code does what it says, not that the method matches reality. |
| Diagnostic | A run with one thing changed, to test a possible cause of a miss. It carries no verdict. |
| Calibrated | A result in which some value was fitted to, or chosen by, the data it is compared with. It is never a pass. |
| Fixed using its own data | A real fix that was found by comparing with the case's own data. The case carries no verdict; a case held out from the fix must carry it. |
| Criteria set after results | A criterion written after the result was seen. |
| Chain span | The part of the program a case runs: from the stage where its given input enters to the stage of the quantity it compares. |
