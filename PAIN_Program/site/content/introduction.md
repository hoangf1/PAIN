## What PAIN is

**PAIN** (Propeller Aircraft Interior Noise) is the program NASA's Langley Research Center had written in the 1980s
to predict the propeller noise inside the cabin of a turboprop aircraft. Its method is NASA CR-3813 (1984), its
user manual is NASA CR-172425 (1985), and NASA's own check of it against laboratory and flight measurements is
NASA CR-172428 (1984). The original program is not available to this project; the reports are.

PAIN follows the sound from the propeller to the passenger: the propeller's tones at the fuselage skin, the rise in
pressure as the skin reflects them, how the wall vibrates and how the cabin's air resonates, how the two exchange
energy, and what the lining absorbs. The result is the level of each propeller tone averaged over the cabin, and the
cabin's dB(A).

## What this recreation is

A reimplementation of PAIN in Julia, written from those reports. The propeller source is new: blade loads from
blade-element momentum theory (computed by the CCBlade.jl package) and the radiated sound from Farassat's Formulation 1A
(computed by the AcousticAnalogies.jl package, which reads CCBlade.jl's solution directly), so any propeller can be run, not
only the field NASA measured. Everything after the source follows the printed equations, with the corrections NASA
made in CR-172428. It runs from a script, from the Julia prompt, or from a window with every input as a field.

## How it is checked

Two questions are kept apart. **Does it do what PAIN does?** The tool is given NASA's own inputs and compared with
what NASA's program printed. **Is it right?** The tool is compared with measurements. Being close to PAIN answers the
first question only: where PAIN itself misses a measurement, a faithful recreation misses it too. So where NASA
printed both its prediction and the measurement, the three are put side by side, to show whether a miss belongs to
the recreation or to PAIN's method.

Every criterion is written down, with its date, before the first run, and nothing is fitted to the data a case is
compared with.
