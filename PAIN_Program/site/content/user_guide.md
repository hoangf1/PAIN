# User guide: the program window, step by step

Read by `site/build_site.jl` for the website's user guide. Each `###` step gets the window's
pictures and its inputs' table (what it is, unit, default, source) from `build_site.jl` (`GUIDE_STEPS`); the pictures are made by
`PAIN.jl/scripts/run/capture_gui_guide.jl`, the table rows come from `docs/guide/INPUTS_AND_SETTINGS.md`.

## Open the window

### Step 1 — Open the program window

In PowerShell, in the repository's top folder (the one with `README.md` and `pain.cmd`), type `.\pain.cmd`, or
double-click `pain.cmd` in Explorer. It finds Julia by itself. If PowerShell says the name is not recognized, your copy
predates the launcher: run `git pull` first. How to open it from any folder by typing `pain` is in
[Getting started, Step 3](getting-started.html#first-run). The window takes 15–30 s to open. It
opens on the **Run** tab with the built-in project loaded: a model of NASA's 0.762 m test propeller on NASA's test
fuselage. The left panel holds every input, in tabs that follow the pipeline from the propeller to the cabin; the right
panel shows the results of the last run.

Five tabs run along the top, in this order: **Run** (Steps 2–10), **Cabin modes** (Step 11), and **Coverage**,
**Validation** and **Printed outputs** (Step 12).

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

### Step 11 — Cabin modes, in 3D

The **Cabin modes** tab shows two modes of NASA's test article, animated together: a cabin acoustic mode on the 3D
cabin, its wall, floor and end caps coloured by pressure, the near half of the wall left out so the inside shows; and a
wall structural mode, the shell and floor drawn deformed (exaggerated) over their undeformed outline and coloured by
displacement. Pick the cabin mode (0–19), its axial order **q** (the number of half-waves along the cabin, Eq. C.9)
and the wall mode **Struct r** (1–32), then **Refresh**; **Play** animates them. The page scrolls; NASA's printed
node values of Fig. C-3 are at the bottom for modes 0–5. Display only: no criterion, no verdict.

**Open in new window** opens both in a 3D viewer of their own, which takes about a minute to appear the first time.
Drag with the left mouse button to turn the view, scroll to zoom, drag with the right button to move it. The menus pick
what is shown (the cabin or the wall mode), the cabin mode, q and the wall mode, each listed with its frequency; **◀**
and **▶** step to the previous or next mode, and the view keeps its angle. **Pause** / **Play**, the frame slider and
**speed** run the animation; **deformation** sets how far the wall mode is exaggerated (0.05 to 4 cabin radii);
**show wall** hides the cabin mode's wall to see inside, and **undeformed outline** the wall mode's outline. The wall
menu says which part each mode moves: most of the low modes of the test article move the floor much more than the
shell (mode 1: the shell 0.09 of the floor, as NASA's Fig. D-2 draws it), so raise **deformation** to see the shell,
or pick a mode marked "shell and floor" (6, 8, 9, 12).

### Step 12 — Coverage, Validation and Printed outputs

**Coverage** shows each check over the stages of the program it runs, coloured by what it is compared with; **Compared
with** shows only the checks against measurement, only those against NASA's printed prediction, or only the
verification ones. Each check is named report, then what it compares, then what it is compared with, for example
`CR3813_CABIN_MODES_PAIN` (the names are listed in `CASE_ID_GLOSSARY.md`); hover over a row for its case ID and title,
click it to open the case. **Validation** runs one registered check, or all of them, and shows the comparison, its fixed
criterion and the verdict; the picture shows `CR172428_INT_SPL_ETAT2_PAIN`, NASA's test article against NASA's printed
prediction. **Printed outputs**, the last tab, puts NASA's printed tables beside this code's numbers.
