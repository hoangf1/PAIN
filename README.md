# PAIN recreation

**Version 1.0.0** (2026-12-19) · [release notes](CHANGELOG.md)

A Julia reimplementation of NASA's **Propeller Aircraft Interior Noise (PAIN)** program: the propeller's noise at the
fuselage skin, the fuselage's blocking, the cabin's acoustic modes and the wall's structural modes, and the sound level
in the cabin.

The source is computed, not measured: blade loads by blade-element momentum theory (CCBlade.jl) and the sound at the
skin by Farassat's Formulation 1A (AcousticAnalogies.jl). The cabin side follows NASA's CR-3813 and CR-172428 as
printed, with no value fitted to the data it is compared with.

**Website:** [hoangf1.github.io/PAIN](https://hoangf1.github.io/PAIN/), with the method stage by stage, the
validation, a user guide to the window, and the roadmap.

## Where it stands

18 validation cases carry a verdict: **13 met, 5 not met** (status page: [VALIDATION.md](PAIN_Program/docs/VALIDATION.md)).

- **Against NASA's PAIN** (same inputs, compared with what NASA's program printed): 9 of 10 met.
- **Against measurement:** 4 of 8 met. Two of the four misses are missed by the published prediction as well (NASA's for the test article's cabin levels, Pereira's for the forward-flight directivity).
- **Real aircraft** (Commander 695A, ATR 72-500, Dash 8 Q400) run end to end, with no verdict, because their blade (and
  for some the structure) is not published. They have their own page on the website, "Aircraft comparisons".

A case carries a verdict only if it runs the shipped code, every input it uses is printed or measured, and it is
compared with a measurement or with NASA's program output. The other cases (hand checks, identities, diagnostics,
displays) are listed in [NO_VERDICT_CASES.md](PAIN_Program/docs/validation/NO_VERDICT_CASES.md). A result fitted to the data it is
compared with is labelled **calibrated** and never counts as a pass ([criteria](PAIN_Program/docs/validation/VALIDATION_GUIDELINE.md) §1).

## Where things are

| Folder | What is in it |
|---|---|
| `PAIN_Program/PAIN.jl/` | The Julia package: `src/`, `test/`, `gui/` (the window), `examples/` (project files; the ATR 72-500, Dash 8 Q400, Merlin IVC and Dornier Do728 example pages), `scripts/` ([what each does](PAIN_Program/docs/developer/SCRIPTS.md)) |
| `PAIN_Program/docs/` | The current documents (below; [what each file and folder is for](PAIN_Program/docs/README.md)), the notes on the [scripts](PAIN_Program/docs/developer/SCRIPTS.md), [tests](PAIN_Program/docs/developer/TESTS.md) and [website](PAIN_Program/docs/developer/WEBSITE.md), `figures/`, `validation_reports/` (each case's figure and the recorded results, `case_error_summary.csv`) |
| `PAIN_Program/docs/history/` | The project's record: the plan, the completed phases, the issues, the validation history, the task specs and the dated reports |
| `PAIN_Program/data/` | NASA's digitized and transcribed data, one folder per report, each with a `SOURCE.md` saying where it came from ([index](PAIN_Program/data/SOURCES.md)) |
| `PAIN_Program/references/` | The source reports ([where each came from](PAIN_Program/references/SOURCES.md)) |
| `PAIN_Program/site/` | The website: its builder and the built pages (`site/out`) |

The current documents in `PAIN_Program/docs/`:

| Document | What it holds |
|---|---|
| [METHODOLOGY.md](PAIN_Program/docs/METHODOLOGY.md) | The method, stage by stage, each equation with its source |
| [VALIDATION.md](PAIN_Program/docs/VALIDATION.md) | The status page: every case with a verdict and why each miss is a miss (generated) |
| [VALIDATION_GUIDELINE.md](PAIN_Program/docs/validation/VALIDATION_GUIDELINE.md) | The criteria and the rules a verdict follows |
| [CASE_RECORDS.md](PAIN_Program/docs/validation/CASE_RECORDS.md) | One record per case: what it tests, its source, its criterion, its recorded outcome |
| [NO_VERDICT_CASES.md](PAIN_Program/docs/validation/NO_VERDICT_CASES.md) | The cases without a verdict, and why (generated) |
| [INPUTS_AND_SETTINGS.md](PAIN_Program/docs/guide/INPUTS_AND_SETTINGS.md) | Every input of a run, its unit, default and source |
| [WALKTHROUGH.md](PAIN_Program/docs/guide/WALKTHROUGH.md) | A guided run through the program and through one validation case |
| [flowchart.md](PAIN_Program/docs/guide/flowchart.md) | The program's flowcharts |
| [GLOSSARY.md](PAIN_Program/docs/guide/GLOSSARY.md), [CASE_ID_GLOSSARY.md](PAIN_Program/docs/validation/CASE_ID_GLOSSARY.md) | Terms, and how a case ID is built |
| [LIMITATIONS.md](PAIN_Program/docs/LIMITATIONS.md) | What the tool does not do or has not shown, the open problems, and when airfoil data (XFOIL) is not needed |
| [ROADMAP.md](PAIN_Program/docs/ROADMAP.md) | Where the tool is going, and what was decided not to do |

## Running it (Windows PowerShell)

Open **PowerShell** (not the Julia prompt) and run the commands one block at a time, waiting for each to finish. Lines
starting with `#` are comments.

### Step 0 - Check that Julia is installed

```powershell
Get-Command julia
```

If it prints `julia.exe` and a path, go to Step 1. If it says `The term 'julia' is not recognized`, install Julia, then
close PowerShell, open a new one and check again:

```powershell
winget install julia -s msstore
```

If Julia is installed but still not found after opening a new PowerShell, these two lines point PowerShell at the
newest `julia.exe` that juliaup or the julialang.org installer put in their folders (paste them as they are; they are
for this window only). `$j` should print a path.

```powershell
$j = (Get-ChildItem "$env:USERPROFILE\.julia\juliaup\julia-*\bin\julia.exe", "$env:LOCALAPPDATA\Programs\Julia-*\bin\julia.exe" -ErrorAction SilentlyContinue | Sort-Object { [version](($_.Directory.Parent.Name -replace '^[Jj]ulia-', '') -replace '\+.*$', '') } | Select-Object -Last 1).FullName; $j
function julia { & $j @args }
```

If `$j` printed nothing, Julia is somewhere else: these two lines ask for the full path of your `julia.exe` instead (type
or paste it when asked; quotes around it are fine):

```powershell
$j = (Read-Host "Full path of julia.exe").Trim('"')
function julia { & $j @args }
```

`julia --version` should print a version. The lock file was made with Julia 1.13.2; another version works but may
re-resolve packages.

### Step 1 - Go to the project folder

```powershell
cd PAIN_Program\PAIN.jl
```

Every command below runs from here: `PAIN.jl` holds the project's `Project.toml`.

### Step 2 - Install the Julia packages (first time only)

```powershell
julia --project=. -e "using Pkg; Pkg.instantiate()"
```

This downloads and compiles many packages (Qt for the window among them): several minutes, with internet. It is done
when the prompt returns without an `ERROR`. Run it again after a pull that changes `Manifest.toml`.

### Step 3 - Open the program window (GUI)

Steps 1 and 2 left you in `PAIN_Program\PAIN.jl`. Go back to the repository's top folder (the one with `README.md` and
`pain.cmd`), check the launcher is there, and open the window:

```powershell
cd ..\..
Test-Path .\pain.cmd
.\pain.cmd
```

`Test-Path` should print `True`. If it prints `False`, your copy is older than the launcher: run `git pull` and try
again. `pain.cmd` finds Julia by itself: on PATH, the Microsoft Store or juliaup install, or the newest `julia.exe` in
juliaup's or the julialang.org installer's folders. To see which one it uses without opening the window, run
`.\pain.cmd --which`. Double-clicking `pain.cmd` in Explorer does the same.

If your `julia.exe` is somewhere else, tell the launcher once where it is: paste this line, type (or paste) the full
path of your `julia.exe` when it asks, press Enter, then open a new PowerShell.

```powershell
setx JULIA (Read-Host "Full path of julia.exe").Trim('"')
```

If `JULIA` was set to a path that does not exist (an earlier version of this guide showed one), clear it once; the
launcher ignores such a value and says so, but it is better gone:

```powershell
[Environment]::SetEnvironmentVariable('JULIA', $null, 'User')
```

**To open it from any folder by typing `pain`** (optional): run this once, from the repository's top folder. It adds
that folder to your user PATH; then close PowerShell, open a new one, and type `pain` anywhere.

```powershell
[Environment]::SetEnvironmentVariable('Path', [Environment]::GetEnvironmentVariable('Path', 'User') + ";$PWD", 'User')
```

Without the launcher, the same from `PAIN_Program\PAIN.jl` is `julia --project=. scripts/run_gui.jl`.

The main way to use the program: every input as a field, a Run button, the validation cases, NASA's printed tables and
the coverage chart. It opens in about 15–30 s; the first plot of a session takes about 5 s more.

### Step 4 - Run the tests (optional check)

The whole suite takes about 13 minutes. Run the testsets you need by a part of their title (case-insensitive):

```powershell
julia --project=. -e "using Pkg; Pkg.test(test_args=[`"CYL2D`", `"Unit tests: trim_loss`"])"
```

An empty list runs everything. The titles and their times are in [TESTS.md](PAIN_Program/docs/developer/TESTS.md). The
tests write only to a temporary folder, so the git tree stays clean.

The unit tests alone (about 8 minutes; every file runs, and the failures are listed at the end):

```powershell
julia --project=. -e "using Test, PAIN; include(`"test/unit/runtests_unit.jl`")"
```

GitHub runs these, with a load and precompile check, Aqua.jl and lint checks, on every pull request and push to `main`
(`.github/workflows/ci.yml`; [TESTS.md](PAIN_Program/docs/developer/TESTS.md#continuous-integration)).

### Step 5 - Run the full pipeline and validation checks (optional check)

```powershell
julia --project=. scripts/run/run_pain.jl
```

Runs NASA's test article end to end and prints the tone levels and a PASS/FAIL summary; its reports go to
`PAIN_Program\docs\history\reports\`. It ends with an error if a check fails: read the summary above that line.

### Step 6 - Run the BEMT + F1A smoke test (optional check)

```powershell
julia --project=. scripts/run/run_f1a_smoke.jl
```

Compares the computed propeller noise on one line of the skin grid with ANOPP's Table 8.

## The program window

Five tabs. A validation case has fixed inputs and a fixed criterion: the window runs it, it does not tune it.

| Tab | What it does |
|---|---|
| Run | Every input as a field, in groups (propeller, flight, placement, cabin, structure, damping, bands, numerical constants); **Open** / **Save** a project file, **Defaults** for the built-in project. Each field shows the value the run uses, its source and a **more** link to its row on the website. Inputs are white; values computed from other inputs, and NASA's values fixed in the code, are grey; an empty or wrong input is red and **Run** waits for it. |
| Cabin modes | A cabin acoustic mode (with its axial order q) and a wall structural mode, animated in 3D on NASA's test article: the cabin coloured by pressure, the wall deformed and coloured by displacement. **Open in new window** opens both in a 3D viewer: drag to rotate, scroll to zoom, right-drag to pan; its menus pick any cabin mode (with q) or wall mode, and ◀ ▶ step through them. Display only. |
| Coverage | One row per case over the program stages it runs, coloured by what it is compared with, each by its short name (report, quantity, comparison, e.g. `CR3813_CABIN_MODES_PAIN`). **Compared with** shows only the cases against measurement, NASA's printed prediction or verification. Click a row to open the case. |
| Validation | Pick a case and **Run** it (or **Run all**): the comparison plot with its error panel, the criterion and the verdict. |
| Printed outputs | NASA's printed tables beside this code's numbers. |

Every Run button has a status pill above its results:

| Pill | What it means |
|---|---|
| **READY** | Nothing has been run in this session yet. |
| **RECORDED** | Read from disk, recorded earlier; the log gives the date and result. |
| **GENERATING** | The run is happening; each step appears in the log as it finishes. |
| **FRESH** | Computed in this session from the inputs now on screen. |
| **STALE** | Computed in this session, but an input has changed since: press Run again. |
| **ERROR** | The run stopped; the reason is the last line of the log. |

**Show log** opens the record of the run: a line per stage, with the criterion, the verdict, the figure and the time.

## Using PAIN from the Julia prompt (optional)

From `PAIN.jl`, `julia --project=.` opens the Julia prompt (`julia>`). Paste these lines there, not in PowerShell;
`exit()` leaves.

```julia
using PAIN
r = run_pain_pipeline(; source=:e11, n_harmonics=3, bpf_Hz=200.0, blocking=R2)   # NASA's test article
r.spectrum.harmonic_SPL_dB                        # the cabin's tone levels H1-H3, in dB
res = run_validation_case("CR172428_TABLE12_ETAT2_LEVELS_VS_PAIN")        # a case with a verdict
res.verdict, res.reason                           # met, and the points within its criterion
```

## The website

Built from these documents and the recorded results, it runs nothing, so it cannot change a verdict. From the
repository root:

```powershell
julia --project=PAIN_Program/PAIN.jl PAIN_Program/site/build_site.jl
```

It writes `PAIN_Program/site/out/` and opens it in the browser (`--no-open` to skip that). Commit `site/out`: GitHub
Pages publishes it on push. Details: [WEBSITE.md](PAIN_Program/docs/developer/WEBSITE.md).

## If something fails

| What you see | What to do |
|--------------|------------|
| `The term 'julia' is not recognized` | Go back to Step 0. |
| `Project.toml` not found, or a package is missing | You are in the wrong folder: Step 1. Or the packages changed: Step 2. |
| Error while installing `QML` / Qt | Copy the first `ERROR` line and report it. The install must finish for the other commands. |
| `run_pain.jl` ends with "one or more validation gates failed" | The pipeline ran, but a check did not pass. Read the PASS/FAIL summary above that line. |
