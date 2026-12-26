# PAIN inputs and settings

Every input of an aircraft run and every constant on its path: where it is set, its default, where that default comes
from, and what stays fixed and why. No constant is hidden: each one can be changed in the program window or in a
project file.

## How the GUI holds them

- **Run tab, Inputs panel.** One tab per group (left list), one field per input. Every field shows the value the run
  uses, its unit, a tooltip with its meaning, and under it the source of that value (this table's last column) with a
  "more" link to its row on the website; "default X" in orange marks an input that differs from the code default.
- **Three kinds of field.** An *input* is white and typed. A value *computed* from other inputs (q_max, the wall mass,
  the section areas from t/c, the program's η per band) or *NASA's value* fixed in the code (the band centres, the Table 8 file) is greyed out and
  cannot be typed over; it changes on screen when an input it follows changes. A field the other choices do not use
  (the stack's fields with another trim, the eight MRP card values with the stiffener inputs) is greyed out and says so.
  A computed or NASA field that a project file gives is an input. An input a run uses that is empty or does not parse is
  red, its tab shows how many, and Run waits until each holds a value.
- **Project file (optional).** Open fills the fields from a file in the aircraft JSON format, Save writes them, Defaults
  returns to the built-in project (`examples/aircraft_scale_hartzell.json`). Run does not need a
  file: it writes the fields to a temporary project and runs it.
- **Built-in project.** The window opens on the scale Hartzell project
  (`examples/aircraft_scale_hartzell.json`): a model of NASA's 0.762 m test propeller, with an estimated blade, on NASA's
  test fuselage. It runs in seconds, is compared with nothing and has no verdict.
- **No hidden fallback.** Where a project leaves out an input whose blank once meant "fall back", the window fills in
  the value the code took for it, and writes it: the cavity length is the structure length, the cabin air is the
  project's single air ρ0, c0, the outside air is the propeller's, the floor angle is the printed aircraft's nearest in
  radius, the end plates are 13 mm of insulation, the insulation table is
  NASA's deck, and the mode source, structural solver and trim are what "auto" gave an aircraft run. The Flight tab's
  outside air is also the wall's outside air (PAIN card 2), and the cabin air is also the single air the cabin modes
  take. Other fields are written only when they differ from what was loaded, and a value equal to the code default is
  not added; a loaded value keeps its provenance tag (measured / assumed / nasa_default) until it is edited. On the
  built-in project the window's run gives every tone exactly as the project file run on its own (a test checks it).
- **Settings in a run.** `PainSettings` (src/pain_settings.jl) holds the run-path constants; `run_pain_pipeline(;
  settings)` or the project's `"settings"` object (only the fields that differ) applies them to one run through a scoped
  value. Validation cases and tests use `PainSettings()`, the defaults.

## Every input and its source

One row per input of the window and the project file, in the window's order, with the broadband settings that are not
window fields at the end. **What it is** is one sentence on the input, the same text as its tooltip in the window. **Unit** is the input's unit, or what kind of input it is when it has none: *choice* (one of a list, such as a form
of an equation), *on/off*, *count* (a whole number), *none* (a number without a unit) or *text*. **Default** is the
code's value when a project does not give one (the built-in project
sets some of them for itself). **Source of the default** says where that value comes from: a report with its equation,
page or card; *this recreation's choice*; or *no source recorded*.
*Blank* means the code has no default and the project must give the value. The inputs of the ATR 72-500 example are cited on its own page, and
each validation case's inputs in its record (`CASE_RECORDS.md`, **Source**).

**The reports named in the sources.** CR-3813 is NASA's description of the method, CR-172425 the User Manual of NASA's
program, CR-172428 NASA's own runs of it against measurements, and CR-165869 the earlier report on the trim, stiffened
shell and floored cabin. All four are free on the NASA Technical Reports Server, and copies are in `references/`:

| Name in the table | Report | Link |
|---|---|---|
| CR-3813 | Pope, Wilby, Wilby: *Propeller aircraft interior noise model*, NASA CR-3813, 1984 | [NTRS 19840021618](https://ntrs.nasa.gov/citations/19840021618) |
| User Manual | Wilby, Pope: *Propeller aircraft interior noise model: user's manual for computer program*, NASA CR-172425, 1985 | [NTRS 19870008969](https://ntrs.nasa.gov/citations/19870008969) |
| CR-172428 | Pope: *Propeller aircraft interior noise model utilization study and validation*, NASA CR-172428, 1984 | [NTRS 19870002143](https://ntrs.nasa.gov/citations/19870002143) |
| CR-165869 | Pope, Wilby: *Analytical prediction of the interior noise for cylindrical models of aircraft fuselages ...*, NASA CR-165869, 1982 | [NTRS 19820015078](https://ntrs.nasa.gov/citations/19820015078) |

**What a User Manual "card" is.** NASA's program was a set of four Fortran programs that read their inputs from punched
cards, one line of up to 80 characters each. Section 5 of the User Manual lists every card of every program in order,
and each program numbers its cards from 1: CYL2D (the cabin's acoustic modes, p. 18), MRP (the structure's modes,
pp. 19–24), MRPMOD (which picks the modes' main terms, p. 26) and PAIN (the noise itself, pp. 28–35). So "PAIN card 36"
is the 36th input line of the main program, on pp. 33–34: the propeller's position, blade count, rpm and turning
direction. The page numbers below are the report's own, printed at the foot of each page. The card numbers of PAIN's
per-band cards shift with the number of bands (the manual's note on p. 29), so those rows give the page only.

| Group | Input | What it is | Unit | Default | Source of the default |
|---|---|---|---|---|---|
| Run | Harmonics | How many tones to compute: the blade-passing frequency and its multiples. | count | 5 | this recreation's choice: the first five tones |
| Propeller | Blades B | Number of blades on the propeller. | count | blank | the aircraft's own (no default) |
| Propeller | Shaft speed | Propeller turns per minute. | rpm | blank | the aircraft's own (no default) |
| Propeller | Tip radius | Distance from the spin axis to the blade tip (half the diameter). | m | blank | the aircraft's own (no default) |
| Propeller | Hub radius | Distance from the spin axis to where the blade starts. | m | blank | the aircraft's own (no default) |
| Propeller | Pitch offset | Angle added to every station's twist, turning the whole blade to take a bigger or smaller bite of air. | deg | 0.0 | this recreation's choice: no offset; set it so the blade takes the stated power |
| Propeller | Thickness / chord | Blade thickness over its width, for the thickness noise (0 leaves it out). | none | 0.0 | this recreation's choice: 0 = loading noise only (F1A thickness term off) |
| Propeller | Station radii | Distances from the spin axis where the blade shape is given, hub to tip. | m | blank | the aircraft's blade drawing (no default) |
| Propeller | Station chords | Blade width, leading to trailing edge, at each station. | m | blank | the aircraft's blade drawing (no default) |
| Propeller | Station twist | Angle of the blade section to the plane of rotation at each station. | deg | blank | the aircraft's blade drawing (no default) |
| Propeller | Station area / chord² | Blade section area over chord squared at each station, for the thickness noise. | none | computed: t/c at every station | the blade's section shapes; when a project gives none, the thickness / chord at every station, computed and greyed out |
| Flight | Flight speed | Aircraft speed through the air. | m/s | 20.0 | this recreation's choice: the static-guard speed (plan 25a) |
| Flight | Outside air density | Density of the outside air at altitude, at the propeller and on the outside of the fuselage wall. | kg/m³ | 1.225 | standard sea-level air, 1.225 kg/m³; also PAIN card 2's outside density (User Manual p. 28) |
| Flight | Outside sound speed | Speed of sound in the outside air at altitude, at the propeller and on the outside of the fuselage wall. | m/s | 340.0 | standard sea-level air, about 340 m/s; also PAIN card 2's outside sound speed (User Manual p. 28) |
| Flight | Air viscosity | Viscosity of the outside air, for the blade sections' Reynolds number. | Pa·s | 1.78e-5 | sea-level air as the code takes it: ρν with ν = 1.4529e-5 m²/s |
| Flight | Scale to ANOPP Table 8 peaks | Off: the field computed for this propeller. On: the first five tones are scaled to NASA's measured peaks for its 0.762 m test propeller; only for that propeller. | on/off | false | CR-3813 Table 8 (ANOPP's free field for the test article); off by default since 2026-12-16 (author, ISSUE-056): for any other propeller the scaled levels are NASA's, not a prediction |
| Flight | Table 8 file | File of the peak levels to scale to. | text | data/cr3813/anopp_table8_spl_dB.csv | CR-3813 Table 8; NASA's value, greyed out unless a project names its own file |
| Placement | Hub distance from axis r_p | Distance from the fuselage centreline to the propeller's spin axis. | m | 0.965 | User Manual grid (a + 0.457 m); CR-3813 test article (App. E p. E-8; User Manual §5.2) |
| Placement | Hub azimuth φ_p | Angle around the fuselage from the bottom centreline to the hub (90° = level with the axis). | deg | 90.0 | CR-3813 test article (App. E p. E-8; User Manual §5.2): hub level with the fuselage axis |
| Placement | Propeller plane station z_p | Distance from the front of the cabin to the propeller's plane of rotation. | m | 0.662 | CR-3813 App. E p. E-8; CR-172428 Table 6 |
| Placement | Rotation sense | Which way the propeller turns: +1 counter-clockwise about the fuselage axis z as drawn in the User Manual's Fig. 3, −1 clockwise. | choice | 1 | User Manual, PAIN card 36, columns 51–60 (p. 34) |
| Cabin | Structure length L | Length of the fuselage barrel modelled as a cylinder. | m | 1.83 | CR-3813 App. D body and App. E (1.83 m) |
| Cabin | Radius a | Fuselage radius. | m | 0.508 | CR-3813 test article (App. E p. E-8; User Manual §5.2) |
| Cabin | Floor angle θ0 | Angle from the bottom centreline to where the floor meets the wall (larger = higher floor). | deg | from the radius | filled in when a project gives none: the printed aircraft nearest in radius, the test article's 56.6° (User Manual sample input, p. 39) and CR-172428 App. C |
| Cabin | Cavity length L_c | Length of the cabin's air space (the structure length again if they are the same). | m | L | User Manual, PAIN card 9 (p. 29); filled in with the structure length when a project gives none |
| Cabin | Cavity offset d | How far after the start of the cabin air space the structure starts. | m | 0.0 | User Manual, PAIN card 9 (p. 29) |
| Cabin | Cabin air density | Density of the air inside the cabin. | kg/m³ | 1.225 | User Manual, PAIN card 2 (p. 28); filled in with a project's single air ρ0 when it gives no cabin air, else standard sea-level air |
| Cabin | Cabin sound speed | Speed of sound in the air inside the cabin. | m/s | 340.0 | User Manual, PAIN card 2 (p. 28); filled in with a project's single air c0 when it gives no cabin air, else standard sea-level air |
| Cabin | CYL2D grid NY | Fineness of the cross-section grid for the cabin's acoustic modes (0 = NASA's rule). | count | 0 | CR-165869 p. 60: NY = 7(1 + cos θ0), with θ0 the floor angle (User Manual, PAIN card 7, p. 29) |
| Cabin | Axial cabin modes q_max | Most half-waves along the cabin for its acoustic modes, one value per tone. | count | computed | this recreation's rule ⌈2ω_H L_c/(π c_int)⌉ for each tone, held by the convergence rule of `VALIDATION_GUIDELINE.md` register d; computed, greyed out unless a project gives one |
| Structure | Modes and broadband from | Where the wall modes and broadband come from: parametric = computed from this tab, surrogate = NASA's test article only. | choice | parametric | this recreation's choice: for a computed propeller, the modes computed from the structure (CR-3813 App. D) and the broadband by Eqs. 19–23; surrogate is NASA's test article (Table D-1) |
| Structure | Structural modes | Where the wall modes come from: appd = computed from this tab, table_d1 = NASA's test-article table, ritz = a Ritz estimate. | choice | appd | CR-3813 App. D (the program's solver); Table D-1 is NASA's printed output; filled in with table_d1 for a surrogate project |
| Structure | Wall mass per area | Mass of one square metre of wall with its stiffeners. | kg/m² | computed | smeared from the structure inputs (skin + stringers + frames), or the Phase III trim's test-article wall (CR-3813 App. E); computed, greyed out unless a project gives one |
| Structure | Skin thickness | Thickness of the fuselage skin. | m | 0.00081 | CR-3813 test article (App. E p. E-8; User Manual §5.2) |
| Structure | Floor thickness | Thickness of the floor panel. | m | 0.00081 | CR-3813 test article (App. E p. E-8; User Manual §5.2) |
| Structure | Stringer area | Cross-section area of one stringer (the stiffeners along the fuselage). | m² | 1.057e-5 | CR-3813 test article (App. E p. E-8; User Manual §5.2) |
| Structure | Stringer spacing | Distance between stringers, around the fuselage. | m | 0.1773 | CR-3813 test article (App. E p. E-8; User Manual §5.2) |
| Structure | Stringer inertia | Bending stiffness of a stringer's cross-section (second moment of area). | m⁴ | 1.422e-10 | CR-3813 test article (App. E p. E-8; User Manual §5.2) |
| Structure | Frame area | Cross-section area of one frame (the rings around the fuselage). | m² | 5.832e-5 | CR-3813 test article (App. E p. E-8; User Manual §5.2) |
| Structure | Frame spacing | Distance between frames, along the fuselage. | m | 0.2 | CR-3813 test article (App. E p. E-8; User Manual §5.2) |
| Structure | Frame inertia | Bending stiffness of a frame's cross-section (second moment of area). | m⁴ | 1.365e-8 | CR-3813 test article (App. E p. E-8; User Manual §5.2) |
| Structure | Floor beam area | Cross-section area of one floor beam. | m² | 5.832e-5 | CR-3813 test article (App. E p. E-8; User Manual §5.2) |
| Structure | Floor beam inertia | Bending stiffness of a floor beam's cross-section (second moment of area). | m⁴ | 3.561e-8 | CR-3813 test article (App. E p. E-8; User Manual §5.2) |
| Structure | Young's modulus E | Stiffness of the structure's material (Young's modulus). | Pa | 7.31e10 | CR-3813 test article (App. E p. E-8; User Manual §5.2) |
| Structure | Poisson's ratio ν | Poisson's ratio of the structure's material. | none | 0.33 | CR-3813 test article (App. E p. E-8; User Manual §5.2) |
| Structure | Structure density | Density of the structure's material. | kg/m³ | 2780.0 | CR-3813 test article (App. E p. E-8; User Manual §5.2) |
| Structure | Card: shell thickness | NASA's input form: the shell's equivalent thickness (give all eight card values or none). | m | blank | User Manual, MRP cards 11, 12, 15 and 16 (pp. 21–22; no default: give all eight, or none) |
| Structure | Card: shell mass | NASA's input form: the shell's mass per square metre with stiffeners. | kg/m² | blank | User Manual, MRP cards 11, 12, 15 and 16 (pp. 21–22; no default: give all eight, or none) |
| Structure | Card: D′ stringers | NASA's input form: the stringers' bending stiffness spread over the shell. | N·m | blank | User Manual, MRP cards 11, 12, 15 and 16 (pp. 21–22; no default: give all eight, or none) |
| Structure | Card: D′ frames | NASA's input form: the frames' bending stiffness spread over the shell. | N·m | blank | User Manual, MRP cards 11, 12, 15 and 16 (pp. 21–22; no default: give all eight, or none) |
| Structure | Card: floor thickness | NASA's input form: the floor's equivalent thickness. | m | blank | User Manual, MRP cards 11, 12, 15 and 16 (pp. 21–22; no default: give all eight, or none) |
| Structure | Card: floor mass | NASA's input form: the floor's mass per square metre. | kg/m² | blank | User Manual, MRP cards 11, 12, 15 and 16 (pp. 21–22; no default: give all eight, or none) |
| Structure | Card: D′ floor beams | NASA's input form: the floor's lengthwise beams' stiffness spread over the floor. | N·m | blank | User Manual, MRP cards 11, 12, 15 and 16 (pp. 21–22; no default: give all eight, or none) |
| Structure | Card: D′ floor supports | NASA's input form: the floor's crosswise supports' stiffness spread over the floor. | N·m | blank | User Manual, MRP cards 11, 12, 15 and 16 (pp. 21–22; no default: give all eight, or none) |
| Damping and trim | Cabin loss factor η_n (bare) | How fast sound dies away in the cabin with no lining (loss factor). | none | 0.05 | this recreation's choice: a value assumed for every aircraft (listed with the other assumed values in `VALIDATION_GUIDELINE.md`); no report prints one |
| Damping and trim | Structural damping C (Eq. 80) | How fast the wall's vibration dies away; its loss factor is C over the mode frequency. | none | 3.0 | CR-3813 Eq. 80 (C between 2 and 4); 3 is the middle of that range |
| Damping and trim | Trim | The sidewall lining: bare, NASA's Phase III treatment, or the layers listed below. | choice | bare | this recreation's choice: bare wall on the aircraft path; phase3 = CR-3813 App. E p. E-8 |
| Damping and trim | Stack: insulation per band | The insulation's measured properties, one 1/3-octave band per line, none left out (PAIN's cards 22–33): band centre [Hz], wavelength [m], attenuation [dB/m], phase of W [deg], \|W\| [rayl]. A line holds for its whole band. Or one line "file <path>": a table in a file, read between its points as a curve (such as CR-3813 Fig. A-2), or per band with "file <path> per_band". | table | NASA's deck, 21 bands | CR-172428 App. D, PAIN cards 22–33 (PF-105 fibreglass, 50 Hz–5 kHz, as printed): the table of every verified run with a lining; read one value per band as the User Manual gives the cards (pp. 31–32; ISSUE-057, 2026-12-16) |
| Damping and trim | Stack: sidewall elements | Lining layers from the skin inward, one per line: insulation thickness or limp-mass sheet. | text | insulation 0.0508 / limp_mass 0.095 0.05 | after CR-3813 App. E p. E-8 (four 13 mm layers, 0.095 kg/m² facing); loss factor 0.05 assumed |
| Damping and trim | Stack: end plate elements | Lining layers on the cabin's end walls, one per line: insulation thickness or limp-mass sheet. | text | insulation 0.013 | after CR-3813 App. E p. E-8 (one 13 mm layer); filled in when a project gives none |
| Damping and trim | Stack: mechanical path | Also carry sound from the frames into the trim panel through its mounts. | on/off | false | CR-3813 Eqs. A.23–A.26; off unless asked for |
| Damping and trim | Mechanical: trim mass | Mass of one square metre of the trim panel. | kg/m² | 0.1 | no source recorded: the code's placeholder value |
| Damping and trim | Mechanical: trim thickness | Thickness of the trim panel. | m | 0.00079 | CR-3813 App. E p. E-8 (G-10 panel thickness) |
| Damping and trim | Mechanical: trim wave speed | Speed of waves in the trim panel's material. | m/s | 3200.0 | assumed: CR-3813 does not give the G-10 wave speed |
| Damping and trim | Mechanical: trim loss factor | How fast the trim panel's vibration dies away (loss factor). | none | 0.05 | no source recorded: the code's placeholder value |
| Damping and trim | Mechanical: point mounts | Number of point mounts holding the trim panel. | count | 0 | assumed: CR-3813 does not give the connections (NASA's Phase III treatment uses 9) |
| Damping and trim | Mechanical: line mounts | Number of mounting lines along the cabin. | none | 0.0 | assumed: CR-3813 does not give the connections (NASA's Phase III treatment uses 2) |
| Bands | Extrapolate the insulation table | Continue the insulation's properties outside the bands its table covers (the 50 Hz to 5 kHz bands for NASA's deck, 44 Hz to 5.6 kHz). | on/off | false | this recreation's choice: off; NASA's deck covers its 21 bands, 44 Hz–5.6 kHz |
| Bands | Band centres | Centres of the 1/3-octave bands to report. | Hz | 50 Hz–5 kHz | User Manual, PAIN cards 3–6 (pp. 28–29); NASA's value: the 21 bands of NASA's insulation deck (CR-172428 App. D), greyed out unless a project gives its own |
| Bands | Measured η_r per band | Use measured wall loss factors per band instead of the program's. | on/off | false | off: the program's η_r, CR-3813 Eqs. 79–82 |
| Bands | η_r per band | Measured wall loss factor per band, as "band: value" pairs. | none | computed | User Manual, PAIN's structural loss-factor cards (p. 30); computed by CR-3813 Eqs. 79–82 unless measured is on |
| Bands | Measured η_n per band | Use measured cabin loss factors per band instead of the program's. | on/off | false | off: the program's η_n, CR-3813 Eq. 77 |
| Bands | η_n per band | Measured cabin loss factor per band, as "band: value" pairs. | none | computed | User Manual, PAIN's acoustic loss-factor cards (p. 30); computed by CR-3813 Eq. 77 unless measured is on |
| Numerics: Grid | Axial stations k_max | Number of grid stations along the fuselage. | count | 16 | User Manual §3 and Fig. 3 |
| Numerics: Grid | Circumferential lines ℓ_max | Number of grid lines around the fuselage, on the side nearest the propeller. | count | 10 | User Manual §3 and Fig. 3 |
| Numerics: Grid | Propeller-plane station k_p | Which station along the fuselage sits in the propeller plane. | count | 8 | User Manual §3 and Fig. 3 |
| Numerics: Grid | Grid step | Angle between grid lines; the spacing along the fuselage is the radius times the same angle. | deg | 10.0 | User Manual §3 (πa/18) |
| Numerics: Grid | Grow the grid until covered | Off: the grid is as set. On: when the grid coverage check warns, the run is repeated with the grid larger at the same spacing (forward, aft and round toward 180°) until the check passes or the grid reaches the cabin's ends and 180°. Each step repeats the whole run. | on/off | false | This recreation (ISSUE-053 option 1, 2026-12-21); its stop is the check's 0.5 dB rule, fixed 2026-12-16 |
| Numerics: Source | Source times per blade passage | Time points per blade passage at which the sound is computed. | count | 64 | this recreation's choice |
| Numerics: Source | Source span | Propeller turns computed before the sound is read. | rev | 2 | this recreation's choice |
| Numerics: Source | Static guard: V below | Flight speeds below this count as standing still and are replaced. | m/s | 1.0 | this recreation's choice (plan 25a) |
| Numerics: Source | Static guard: V used | Speed used instead of a speed below the limit. | m/s | 20.0 | this recreation's choice (plan 25a) |
| Numerics: Source | Prandtl tip/hub loss | Reduce the blade loads near the tip and hub, where air leaks around the blade. | on/off | true | Prandtl's tip and hub loss, as CCBlade.jl applies it (Ning 2014) |
| Numerics: Source | Default polar: lift slope | Lift gained per radian of angle of attack, for sections with no airfoil data. | 1/rad | 6.283 | thin-airfoil theory (2π per radian) |
| Numerics: Source | Default polar: α clamp | Largest angle of attack before the simple airfoil model holds its lift. | rad | 0.35 | this recreation's choice: a stall stand-in, about 20° |
| Numerics: Source | Default polar: c_d0 | Blade section drag at zero lift, for sections with no airfoil data. | none | 0.01 | this recreation's choice: a typical section drag, no source |
| Numerics: Source | Default polar: c_d2 | How fast drag grows with angle of attack. | 1/rad² | 0.15 | this recreation's choice: a typical drag rise, no source |
| Numerics: Blocking | Blocking form | Form of the blocking rise: R2 (default) is NASA's fuselage form, at most +4.1 dB; R1 is Eq. 43 as printed, only to reproduce CR-3813's runs. | choice | R2 | CR-172428 §5.3.2 (R2, the form NASA ran for CR-172428: a fuselage scatters less than a flat wall); CR-3813 Eq. 43 as printed (R1, for reproducing CR-3813's runs) |
| Numerics: Blocking | Eq. 43 constant c1 | First constant of the blocking curve (0.3 gives a doubling head-on). | none | 0.3 | CR-3813 Eq. 43 |
| Numerics: Blocking | Eq. 43 constant c2 | Second constant of the blocking curve. | none | 0.000224 | CR-3813 Eq. 43 |
| Numerics: Blocking | Eq. 43 constant c3 | Third constant of the blocking curve, per degree. | 1/deg | 0.08 | CR-3813 Eq. 43 |
| Numerics: Blocking | R2 amplitude factor | Factor R2 multiplies the blocking rise by. | none | 0.8 | CR-172428 §5.3.2 |
| Numerics: Blocking | Minimum F | Lowest blocking factor allowed (1 = never below the free field). | none | 1.0 | CR-172428 §5.3.2 (never below the free field; Q95) |
| Numerics: Cabin modes | CYL2D modes kept | How many cross-section acoustic modes are kept: the lowest, both symmetries together. | count | 20 | this recreation's choice |
| Numerics: Cabin modes | CYL2D grid rule | How the cross-section grid meets the curved wall (printed = NASA's rule). | choice | printed | CR-165869 pp. 60–62 |
| Numerics: Cabin modes | CYL2D node tolerance | For the threshold rule: how near the wall a node counts as on it. | cell | 0.4 | this recreation's choice: used only by the threshold rule |
| Numerics: Cabin modes | CYL2D: extra NY tried | How many finer grids to try if the chosen one has no solution. | count | 10 | this recreation's choice (Q60) |
| Numerics: Cabin modes | Speed of 2-D mode part | Speed of sound for the cross-section part of each cabin-mode frequency (0 = the cabin air's). | m/s | 341.0 | CR-3813 App. C, Table C-1 (CYL2D's 341 m/s) |
| Numerics: Structural modes | Structural modes kept (min) | Fewest wall modes kept. | count | 32 | CR-3813 Table D-1 (32 modes) |
| Numerics: Structural modes | App. D cutoff / highest tone | Wall modes are kept up to this multiple of the highest tone. | none | 2.0 | this recreation's choice |
| Numerics: Structural modes | App. D cutoff rounding | That limit is rounded up to a multiple of this. | Hz | 100.0 | this recreation's choice |
| Numerics: Structural modes | App. D axial terms M | Starting number of half-waves along the fuselage in the wall-mode series. | count | 10 | User Manual, MRP card 7: the series limits (pp. 19–20) |
| Numerics: Structural modes | App. D shell terms n | Starting number of waves around the shell in the wall-mode series. | count | 12 | User Manual, MRP card 7: the series limits (pp. 19–20) |
| Numerics: Structural modes | App. D floor terms | Number of floor terms in the wall-mode series. | count | 5 | User Manual, MRP card 7: the series limits (pp. 19–20) |
| Numerics: Structural modes | App. D convergence fraction | The series grows until doubling it adds less than this fraction of the modes. | none | 0.01 | this recreation's choice |
| Numerics: Structural modes | App. D convergence minimum | …or fewer than this many modes. | modes | 2 | this recreation's choice |
| Numerics: Structural modes | App. D series limit cap | Most series terms allowed before stopping with an error. | count | 640 | this recreation's choice: a guard |
| Numerics: Structural modes | Shell terms kept per mode | Shell terms kept to describe each wall mode's shape. | count | 5 | User Manual, MRPMOD card 4 (at most 5 shell and 3 floor terms, p. 26) |
| Numerics: Structural modes | Floor terms kept per mode | Floor terms kept to describe each wall mode's shape. | count | 3 | User Manual, MRPMOD card 4 (at most 5 shell and 3 floor terms, p. 26) |
| Numerics: Structural modes | Floor cross terms | Keep the floor's cross terms between its symmetric and antisymmetric parts (off = NASA's program). | on/off | false | CR-3813 Table D-1, reproduced with them off |
| Numerics: Coupling | Couple q = 0 cabin modes | Let cabin modes uniform along the cabin take part in the tone sum (off = NASA's CR-172428 program). | on/off | false | CR-172428's printed output |
| Numerics: Coupling | η_n per cabin mode | Give each cabin mode its own lining loss. | on/off | true | inferred from CR-172428 App. B |
| Numerics: Coupling | η_n at the band centre | Work out a cabin mode's lining loss at the centre of its 1/3-octave band. | on/off | true | read from CR-172428 App. B values (calibrated on that run; the held-out check is CR172428_TABLE12_ETAT2_LEVELS_VS_PAIN) |
| Numerics: Coupling | Lowest η_n band | Cabin modes below this band use this band's lining properties. | Hz | 100.0 | CR-3813 Fig. A-2 starts at 100 Hz |
| Numerics: Coupling | η_r over the trimmed area | Spread the lining's damping of the wall over the lined area only. | on/off | true | CR-3813 Eq. 82 |
| Numerics: Coupling | Per-band η_r is η_r′ | Read per-band wall loss factors as the structure's own part only. | on/off | false | this recreation's choice: a per-band value is the total η_r |
| Numerics: Coupling | Floor term sign | Sign of the floor's part in each wall mode's shape. | ±1 | 1.0 | CR-172428 App. A item 2 |
| Numerics: Coupling | Trim at the band centre | Work out the lining's effect at the band centre instead of at the tone. | on/off | false | this recreation's choice: an option, off |
| Numerics: Coupling | Crossover band (0 = Eq. 24) | Band from which the high-frequency forms are used (0 = Eq. 24). | Hz | 0.0 | CR-3813 Eq. 24 |
| Numerics: Coupling | η_r cap (0 = none) | Largest wall loss factor allowed (0 = no limit). | none | 0.0 | this recreation's choice: none (NASA used 0.15 for Figs. E-18 and E-21) |
| Numerics: Coupling | Band width c_ω | Width of a 1/3-octave band as a fraction of its centre. | Δω/ω | 0.232 | CR-3813 p. 10 |
| Numerics: Tones | Tone model | How a tone's cabin level is summed: mode by mode (Eq. 8), a high-frequency average, or auto. | choice | eq8 | CR-3813 Eq. 8 |
| Broadband (not a window field) | High-frequency broadband | Add broadband noise between the tones. | on/off | true | CR-3813 Eqs. 19–23 |
| Broadband (not a window field) | Broadband from | Lowest band given broadband noise. | Hz | 1000.0 | this recreation's choice |
| Broadband (not a window field) | Broadband above last tone × | Bands up to this multiple of the highest tone get no broadband noise. | none | 1.15 | this recreation's choice |
| Broadband (not a window field) | ⟨j²⟩ with no mode | How well the outside pressure drives the wall in a band with no wall mode. | none | 0.00025 | this recreation's choice: no source |
| Broadband (not a window field) | ⟨j²⟩ lower limit | Smallest joint acceptance allowed in the surrogate. | none | 1.0e-6 | this recreation's choice: no source |
| Broadband (not a window field) | Surrogate band width | Band width used to count modes in the surrogate. | Δf/f | 0.2316 | a 1/3-octave band width (2^(1/6) − 2^(−1/6)) |
| Broadband (not a window field) | Surrogate density coefficient | Coefficient of the modes-per-band estimate. | modes/(Hz m²) | 0.015 | this recreation's choice: surrogate, no source |
| Broadband (not a window field) | Surrogate density f_ref | Reference frequency of that estimate. | Hz | 500.0 | this recreation's choice: surrogate, no source |
| Broadband (not a window field) | Surrogate minimum Δf | Narrowest band width used in counting modes. | Hz | 1.0 | this recreation's choice: a guard |
| Broadband (not a window field) | Surrogate n_ref modes | Reference number of modes per band. | none | 3.0 | this recreation's choice: surrogate, no source |
| Broadband (not a window field) | Surrogate n_ref band | Centre of the band that reference applies to. | Hz | 1500.0 | this recreation's choice: surrogate, no source |
| Broadband (not a window field) | Surrogate χ minimum | Lowest allowed ratio of the mode count to its reference. | none | 0.25 | this recreation's choice: surrogate, no source |
| Broadband (not a window field) | Surrogate χ maximum | Highest allowed ratio of the mode count to its reference. | none | 4.0 | this recreation's choice: surrogate, no source |

## Physical inputs (GUI groups → project keys)

| Group | Fields | Project keys |
|---|---|---|
| Run | harmonics | `run.n_harmonics` |
| Propeller | blades, rpm, tip and hub radius, pitch offset, t/c, station radii, chords, twist, area/chord² | `propeller.*` |
| Flight | speed, air density and sound speed at the propeller, viscosity, ANOPP Table 8 scaling on/off and its file | `operating_point.*`, `anopp_table8_calibrate`, `anopp_table8_csv` |
| Placement | r_p, φ_p, z_p, rotation sense | `cabin.r_p_m`, `phi_p_deg`, `z_p_m`, `rotation_direction` |
| Cabin | L, a, θ0 (auto = printed aircraft nearest in radius), L_c, d, ρ0, c0, outside and cabin ρ and c, NY, q_max | `cabin.*` |
| Structure | modes and broadband from (auto / parametric / surrogate), solver (auto / appd / table_d1 / ritz), wall mass, the 13 App. D section inputs, the 8 MRP card values | `cabin.*` |
| Damping and trim | η_n bare, C (Eq. 80), trim (auto / bare / phase3 / stack), stack: insulation table, sidewall and end-plate elements (one per line), mechanical path (6 values) | `cabin.eta_n_bare`, `C_struc`, `trim`, `trim_stack.*` |
| Bands | extrapolation, band centres, η_r and η_n per band | `cabin.allow_extrapolation`; the band cards at the top level: `bands_Hz`, `eta_r_band`, `eta_n_band` |

**No broadband inputs.** The interior broadband path (Eqs. 19–23 or the surrogate, from an f^−α
exterior spectrum anchored to a tone) has no met comparison with data, so the GUI has no broadband field (model, α, j²
scale, anchor harmonic and the 13 broadband settings) and every GUI run is tones only: `gui_run_args` writes
`settings.broadband = false`. A project file's broadband keys are not read by a GUI run. The code path stays for the
validation cases.

The band cards are written at the top level, where the code reads them first; a file that carries them as `bands` or
under `cabin` is still read, and a blank field removes them from every place. η per band takes "band: value" pairs
(`1000: 0.02, 1250: 0.03`) or a list with one value per band centre.

The blade-passing frequency is shown as a readout, B·rpm/60, and the printed-outputs tab uses the run's value.

Keys some example files carry that the code does not read are named when the file is opened: `grid`, `harmonics`,
`acoustic_analogies`, `fuselage.L_m/a_m/theta0_deg`, `propeller_placement.r_p_m/phi_p_deg/z_p_m`,
`propeller.diameter_m`, `propeller.airfoil_polar_files` (the aircraft path uses the default polar; a measured polar set
is a Validation-tab option), `operating_point.altitude_m/pitch_deg`. Their run-path counterparts are the fields above.
A run also warns, naming each one, when a project gives `fuselage.L_m/a_m/theta0_deg` or
`propeller_placement.r_p_m/phi_p_deg/z_p_m`: the run takes these from `cabin.*` only.

**An input a project file leaves out (GitHub #8; CLAUDE.md, "No silent fallbacks to constants").** The window fills
every field before a run; a project file run on its own does not, and then:

- **An error naming the field:** `propeller.num_blades`, `rpm`, `tip_radius_m`, `hub_radius_m`, `pitch_offset_deg`,
  `thickness_over_chord`, `radii_m`, `chord_m`, `twist_deg` (the 12-station blade once invented for a project without
  stations is gone), and `operating_point.forward_speed_mps`, `rho_kg_m3`, `c0_mps`. In a mechanical path
  (`trim_stack.mechanical`): `m_t`, `h_t`, `c_t`, `eta_t`, `N_points`, `n_lines`. The bracket polar set's `k_cl` and
  `k_cd`, read from the `calibration` block of the `tables.json` the caller names. One air value of a pair without
  the other (`cabin.rho_ext_kg_m3` and `c_ext_mps`; `rho_int_kg_m3` and `c_int_mps`).
- **An error naming the field for a value outside the physical range:** `propeller.num_blades` (a whole number ≥ 1),
  `rpm` (> 0), `hub_radius_m` (≥ 0 and below `tip_radius_m`), empty station arrays, `operating_point.rho_kg_m3` and
  `c0_mps` (> 0); `cabin.L_m` and `a_m` (> 0), `theta0_deg` (between 0° and 180°), every cabin air density and sound
  speed (> 0). A project without a `propeller` or `operating_point` section is an error naming the section.
- **A warning:** a helical tip Mach number above 1 (no case covers it).
- **A warning naming the fields:** a propeller disk that reaches the fuselage (`cabin.r_p_m` minus
  `propeller.tip_radius_m` not more than `cabin.a_m`). Ten propeller-only examples put a full-size propeller on NASA's
  test fuselage this way; whether it becomes an error is open (GitHub #22).
- **A default the run lists** in its warnings and in `provenance.input_defaults` (shown with the run's status and in
  the printed outputs): `operating_point.mu_Pa_s` (1.78e-5 Pa·s); the end plates (one 13 mm insulation layer) and a
  limp-mass element's loss factor (0.05); the mechanical path's wall `m`, `h`, `c_l` (NASA's test-article skin); the
  static guard's speed when it replaces a speed below the limit; the outside or cabin air, when a project gives neither
  value of its pair, as the single air (PAIN card 2); the `j2_fallback` setting when a band has no
  structural modes. The cabin inputs that take NASA's test-article value are listed as before
  (`provenance.nasa_defaults`).

## Settings (GUI groups "Numerics: …", project `"settings"`)

Each default is the value the code uses when the setting is not given. One field in these groups is not a setting: **Blocking form** (R2 or R1), shown
first in "Numerics: Blocking" and stored as `run.blocking`. It sits with the numerics because R1 is for reproducing
CR-3813's printed runs, not a choice to make for an aircraft.

**Checked.** Each setting was changed alone on the scale Hartzell project (3 harmonics, then a
trimmed copy, 5 harmonics): every one runs, and every one changes the tones where it applies. Those that changed
nothing apply only elsewhere: the static guard (speed below 1 m/s), the source span (a steady propeller is periodic),
the extra NY grids (only when NY has no solution), the App. D start counts, cap and minimum (the cutoff search doubles
the series until the mode count converges, so it ends at the same set) and the broadband settings (tones). On a
full-size cabin the grid scales with a (axial extent 16·πa/18 = 3.7 m for a = 1.32 m, about one propeller diameter);
it is not converged there, so the built-in project uses 40 × 19. After every run the program reports what the grid
covers and warns when the skin outside it could add 0.5 dB or more to a tone (ISSUE-053, `METHODOLOGY.md` Stage 1).

| Group | Settings (default) |
|---|---|
| Grid | k_max 16, ℓ_max 10, k_p 8, step 10° (ΔA = (a·step)²) — User Manual §3 |
| Source | source times 64, source span 2 rev, static guard below 1 m/s → 20 m/s, Prandtl tip/hub loss on, default polar: lift slope 2π, α clamp 0.35 rad, c_d0 0.01, c_d2 0.15 |
| Blocking | Eq. 43 constants 0.3, 0.000224, 0.08; R2 factor 0.8; minimum F 1 |
| Cabin modes | CYL2D modes kept 20 (both symmetries together), node tolerance 0.4, extra NY tried 10, 2-D mode speed 341 m/s |
| Structural modes | modes kept 32, App. D cutoff 2 × highest tone rounded up to 100 Hz, series start M 10 / n 12 / floor 5, convergence 1 % or 2 modes, cap 640 terms, terms kept per mode shell 5 / floor 3, floor cross terms off |
| Coupling | q = 0 coupled off, η_n per mode on, η_n at band centre on, lowest η_n band 100 Hz, η_r over trimmed area on, per-band η_r is η_r′ off, floor sign +1, trim at band centre off, crossover band 0 (= Eq. 24), η_r cap 0 (= none), c_ω 0.232 |
| Tones | tone model eq8 |
| Broadband (not window fields) | broadband on from 1000 Hz and above 1.15 × the last tone, ⟨j²⟩ with no mode 2.5e-4, ⟨j²⟩ lower limit 1e-6, surrogate: band width 0.2316, density 0.015 aL f/500 Hz, minimum Δf 1 Hz, n_ref 3 modes at 1500 Hz, χ 0.25–4 |

## Fixed, with the reason

| What | Why it is not an input |
|---|---|
| p_ref = 20 µPa, the A-weighting curve, the nominal and exact 1/3-octave centres | Definitions of the scale: changing them relabels the result, not the physics. |
| NASA's printed tables (Table D-1, Table C-1, the PF-105 tables of CR-172428 App. D and CR-3813 Fig. A-2, ANOPP Table 8) | Data from the reports; they are selected by the solver, trim and Table 8 fields; the insulation deck's rows can be typed over in the stack's table. |
| The Phase III trim description (`phase3_trim`) | The printed CR-3813 test-article treatment, used only with trim = phase3; any other treatment is a stack. |
| Numerical guards (1e-30 in log10, 1e-12 and 1e-9 divisors, the ±1e-8 eigenvalue snap) | Keep a log or a division finite; they do not set a result. |
| Validation-case inputs and criteria | Fixed and dated before each comparison (CLAUDE.md); the Validation tab is read-only. |

No setting is fitted or selected against a comparison.
