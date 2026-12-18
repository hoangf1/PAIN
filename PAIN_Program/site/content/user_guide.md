# User guide: the program window, step by step

Read by `site/build_site.jl` for the website's user guide. Each `###` step gets the window's
pictures and its inputs' table (what it is, unit, default, source) from `build_site.jl` (`GUIDE_STEPS`); the pictures are made by
`PAIN.jl/scripts/run/capture_gui_guide.jl`, the table rows come from `docs/INPUTS_AND_SETTINGS.md`.

## Open the window

### Step 1 — Open the program window

Open the window as in [Getting started, Step 3](getting-started.html#first-run). It opens on the **Run** tab with the
built-in project loaded: a model of NASA's 0.762 m test propeller on NASA's test fuselage. The left panel holds every input,
in tabs that follow the pipeline from the propeller to the cabin; the right panel shows the results of the last run. Five tabs run along the
top; what each does is listed under Step 11.

Three buttons above the inputs handle the project file: **Open** reads a project (`.json`), **Save** writes the
inputs on screen to one, **Defaults** reloads the built-in project. The file is optional: every input is a field.

### Step 2 — Choose how many tones

The **Run** tab sets the number of tones; the blade-passing frequency is shown under the inputs, above **Run**.

## Enter the inputs, stage by stage

The input tabs in the order the program uses them. Each table gives every input of the tab: what it is, its unit (or
its kind, when it has none: choice, on/off, count, none), the code's default and where that default comes from. The
**Numerics** tabs hold settings of the method, not properties of the aircraft; most runs leave them alone.

### Step 3 — The propeller and how it flies (the source)

The propeller's size, speed and blade shape, the flight condition, and where the propeller sits on the fuselage.

### Step 4 — Where the sound meets the skin (grid and blocking)

The patch of skin where the outside pressure is sampled (NASA's 16 × 10 by default; a long cabin needs more), and how much the skin raises that pressure (Eq. 43).

### Step 5 — The cabin

The fuselage's size, the floor, the air inside and outside, and how the cabin's acoustic modes are found.

### Step 6 — The structure

Where the wall's vibration modes come from, the skin, stringers, frames and floor, and how the modes are found.

### Step 7 — Damping and the lining

How fast the cabin and the wall lose energy, and the sidewall lining.

### Step 8 — Coupling the two and summing the tones

How the wall modes and the cabin modes are coupled and summed into each tone's level (Eq. 8). The defaults are the
program NASA ran for CR-172428.

### Step 9 — Settings that are not in the window

The broadband noise between the tones is off in the window, which runs tones only; its settings are read from a
project file's `"settings"`.

## Run and read the results

### Step 10 — Press Run and read the results

**Run** (under the inputs) runs the whole pipeline on the inputs on screen. On the built-in project it takes
seconds; a full-size cabin takes minutes. The box at the top of the right panel says what you are
looking at (READY, GENERATING, FRESH, or STALE once an input changes after the run); **Show log** opens the record of
each stage. Below it are the cabin's dB(A) with a ±3.5 dB band (the spread the code attaches to an extrapolated result, not an accuracy), the speech interference level (given only when
every octave from 500 to 4000 Hz has a level), the level of each tone and the 1/3-octave spectrum. The tag at the top
right reads **X-EXTRAP** for a computed propeller: the run is outside what has been compared with data, so it is a
prediction, not a validated level.

### Step 11 — The other tabs

**Cabin modes** animates a cabin acoustic mode and a wall structural mode in 3D; **Open in new window** shows them in a
viewer you can turn, zoom and pan, and pick or step through the other modes. **Coverage** shows each check over the
stages of the program it runs, coloured by what it is compared with. **Validation** runs one registered check, or all
of them, and shows the comparison, its fixed criterion and the verdict; the picture shows
`CR172428_TABLE12_ETAT2_LEVELS_VS_PAIN`, NASA's test article against NASA's printed prediction. **Printed outputs**,
the last tab, puts NASA's printed tables beside this code's numbers.
