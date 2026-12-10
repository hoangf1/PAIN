# User guide: the program window, step by step

Read by `site/build_site.jl` for the website's user guide (ISSUE-055, 2026-12-10). Each `###` step gets the window's
pictures and its inputs' table (unit, default, source) from `build_site.jl` (`GUIDE_STEPS`); the pictures are made by
`PAIN.jl/scripts/run/capture_gui_guide.jl`, the table rows come from `docs/INPUTS_AND_SETTINGS.md`.

## Open the window

### Step 1 — Open the program window

Open the window as in [Getting started, Step 3](getting-started.html#first-run). It opens on the **Run** tab with the
built-in project loaded: a generic twin turboprop, described further down this page. The left panel holds every input,
in tabs that follow the pipeline from the propeller to the cabin; the right panel shows the results of the last run. Five tabs run along the
top; what each does is listed under Step 11.

Three buttons above the inputs handle the project file: **Open** reads a project (`.json`), **Save** writes the
inputs on screen to one, **Defaults** reloads the built-in project. The file is optional: every input is a field.

### Step 2 — Choose what to run

The **Run** input tab sets three things that apply to the whole run: which blocking equation to use (R2, CR-172428's
revision, or R1, CR-3813's Eq. 43 as printed), how many propeller tones (harmonics of the blade-passing frequency) to
compute, and where the cabin and structural modes come from (**Cabin blocks**: *auto* computes them from the inputs,
*surrogate* uses NASA's printed Table D-1 for its test article). The blade-passing frequency these inputs give is shown
under the inputs, above **Run**.

## Enter the inputs, stage by stage

The input tabs follow the program's stages. Each step below shows the tab as it opens on the built-in project and
lists its inputs, with the unit, the code's default and where that default comes from. A tab whose name starts with
**Numerics** holds settings of the method (grid sizes, constants, options), not properties of the aircraft; most
runs leave them alone.

### Step 3 — The propeller and how it flies (the source)

**Propeller** sets the blades, the shaft speed, the tip radius and the blade shape (stations, chords, twist, airfoil
area). **Flight** sets the flight speed and the air at the propeller. **Placement** puts the propeller relative to the
fuselage: the hub's distance from the fuselage axis, its angle around it, the station of the propeller plane and the
direction of rotation.
**Numerics: Source** sets how finely the blade loads (CCBlade) and the radiated sound (Farassat 1A) are computed.

### Step 4 — Where the sound meets the skin (grid and blocking)

**Numerics: Grid** sets the patch of skin where the outside pressure is sampled: the number of stations along the
fuselage and lines around it, and the station of the propeller plane. The default is NASA's 16 × 10; a long cabin
needs more (ISSUE-053). **Numerics: Blocking** holds the constants of Eq. (43), the rise in pressure as the skin
reflects the sound.

### Step 5 — The cabin

**Cabin** sets the fuselage's length and radius, the floor angle, the cabin's length and where it starts, the air
inside and outside, and the grid and the highest axial order of the cabin's acoustic modes (CYL2D). **Numerics: Cabin
modes** holds the rest of how those modes are computed: how many per symmetry, the grid rule and its tolerance.

### Step 6 — The structure

**Structure** sets the shell and the floor: how many structural modes, the wall's mass, the skin thickness, the
stiffness of the stringers and frames, and the floor's beams. **Numerics: Structural modes** sets how those modes
are computed (CR-3813 App. D): how many are kept and up to what frequency.

### Step 7 — Damping and the lining

**Damping and trim** sets the losses: the bare cabin's loss factor, the structure's damping constant (Eq. 80) and
the lining. **Trim** picks the lining: *auto* (bare), *phase3* (NASA's treatment of CR-3813) or *stack*, the layers
listed below it, from outside to inside, with an optional path through the frames to the trim (Eqs. A.23 to A.26). **Bands** sets the loss factors per 1/3-octave band
and whether the insulation table may be extrapolated below 100 Hz.

### Step 8 — Coupling the two and summing the tones

**Numerics: Coupling** holds the options of the sum that couples every structural mode with every cabin mode
(Eq. 8): whether the cabin modes that are uniform along the cabin take part, how the cabin's loss factor is read, the
floor term's sign, and the band width. The defaults are the program NASA ran for CR-172428 (Phases 93 to 96).
**Numerics: Tones** picks the tone model: Eq. 8, the high-frequency average of Eqs. 15 and 16, or *auto*, Eq. 8 below
the crossover.

### Step 9 — Settings that are not in the window

The broadband part (the noise between the tones) is off in the window, which runs tones only. Its settings are read
from the project file's `"settings"` and are listed here so every input has its source.

## Run and read the results

### Step 10 — Press Run and read the results

**Run** (under the inputs) runs the whole pipeline on the inputs on screen. The built-in project's 22.7 m cabin takes
about five minutes; NASA's test article takes seconds. The box at the top of the right panel says what you are
looking at (READY, GENERATING, FRESH, or STALE once an input changes after the run); **Show log** opens the record of
each stage. Below it are the cabin's dB(A) with a ±3.5 dB band (Phase 31's spread, not an accuracy), the speech interference level (given only when
every octave from 500 to 4000 Hz has a level), the level of each tone and the 1/3-octave spectrum. The tag at the top
right reads **X-EXTRAP** for a computed propeller: the run is outside what has been compared with data, so it is a
prediction, not a validated level.

### Step 11 — The other tabs

**Validation** runs one registered check, or all of them, and shows the comparison, its fixed criterion and the
verdict; the picture shows `R172428_ETAT2`, NASA's test article against NASA's printed prediction. **Printed
outputs** puts NASA's printed tables beside this code's numbers. **Cabin modes** animates the cabin's acoustic modes.
**Coverage** shows each check over the stages of the program it runs, coloured by what it is compared with.
