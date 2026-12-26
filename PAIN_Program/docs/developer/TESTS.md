# PAIN.jl tests

`runtests.jl` is the `Pkg.test()` entry point. Top-level testsets can be filtered; nested testsets always run with their parent.

**Layout (GitHub #10, 2026-12-26).** `runtests.jl` holds the helpers (`_run_if`, the filter, the shared case results,
the tree-clean guard), includes the testsets from `test/suite/` in a fixed order, then the unit tests. Each file in
`suite/` is one subject; the testsets in it are as they were in `runtests.jl`, titles unchanged, so the filters work as
before. `test/fixtures/fixtures.jl` holds the shared setups: `TEST_CYLINDER` (CR-3813's test cylinder, 1.83 m,
0.508 m, 56.6°), `TEST_PROPELLER` (0.965 m, 90°, 0.90 m, +1), `MANUAL_FIG3_CYLINDER` (the User Manual's Fig. 3 grid
example), and `example_path(...)`, `data_path(...)`, `TEST_DIR`, `EXAMPLES_DIR`, `DATA_DIR`. A new test uses these
rather than typing them out.

| `suite/` file | Subject |
|---|---|
| `source_grid_blocking.jl` | Eq. (43) blocking, the skin grid, the grid extension |
| `cabin_modes.jl` | Fig. C-3, the three-dimensional cabin modes, Table D-1, the mode animation, CYL2D, the coupling |
| `pipeline_e11.jl` | the Fig. E-11 path and the end-to-end pipeline |
| `trim_loss_tone.jl` | trim, the loss factors, Ψ_G, Eq. (8), PainInputs, the frozen baselines, MRP |
| `source_polars.jl` | dB(A) and SIL, the propeller source, BBN, the polars, Report 996 |
| `noise_reduction_hf.jl` | Eqs. (17)–(23) and the E-15 structural loss |
| `cards_outputs.jl` | the card inputs and the printed outputs |
| `aircraft_path.jl` | provenance, the parametric blocks, the App. D solver, the uncertainty budget |
| `validation_registry.jl` | the validation map, the case registry, the length override, the git-status helper |
| `isolation.jl` | the isolated block checks of phases 40–46 |
| `reproductions.jl` | the CR-3813 and CR-172428 reproductions of phases 61–155 |
| `phases_late.jl` | phases 44–60 and ISSUE-041 |

## Filter

```powershell
# all testsets (default)
julia --project=. -e "using Pkg; Pkg.test()"

# only top-level titles containing any substring (case-insensitive)
julia --project=. -e "using Pkg; Pkg.test(`"PAIN`"; test_args=[`"CYL2D`", `"Validation case registry`"])"
```

Empty `test_args` / `ARGS` → unchanged full suite. The runner prints which testsets ran and which were skipped.

Persistent Julia (optional): see the section below.

## Top-level testsets and typical times

**2026-12-20:** the full `Pkg.test()` takes about 13 min (all 109 testsets; 94 min on 2026-12-19). The two testsets
that need every case ("Validation map errors", "Validation case registry") share one run of each case
(`_all_case_results` in `runtests.jl`), and the tone sum computes the coupling integrals once per call; the slowest
testset is now "Validation map errors", about 7 min. The table below is the measurement of 2026-10-22.

Measured once on 2026-10-22 (Windows, Julia 1.13.2, full `Pkg.test()` wall **224 s** including package load). Times are per-testset body only (`RAN:` lines), not cold-start.

| Typical s | Title |
|----------:|-------|
| 0.94 | Blocking Eq.43 vs CR-172428 p.68 (V-UNIT) |
| 0.00 | Grid geometry 160 points (User Manual Fig.3) |
| 0.08 | Grid azimuth: ℓ = 1 at the propeller azimuth, upper quarter (12b, V-CODE) |
| 0.00 | Grid extension unit checks (V-ASSUMED code-only) |
| 0.37 | GEXT importance-bound options (code checks, not physics) |
| 2.62 | CYL2D vs Table C-1 and Fig. C-3 (App. C scheme, V-CODE, criteria fixed 2026-10-20; frequency check re-stated as ratios 2026-10-21) |
| 0.01 | Three-dimensional cabin modes (Eqs. C.7, C.9, C.12) |
| 0.03 | Table D-1 shapes, all 32 modes (transcription checks, V-CODE) |
| 0.13 | CYL2D floor values |
| 0.01 | Coupling f'(n,r) Eq.(52) (V-CODE, analytic limits) |
| 0.03 | Table D-1 seed load (transcription check; residual 0 by construction) |
| 0.01 | Fig E-11 digitization path (SRC_TA) |
| 0.18 | End-to-end pipeline smoke |
| 1.52 | E-11 pipeline: T1/T2 recorded, not asserted (Eq. 8 chain, no tuning) |
| 0.00 | Trim / loss helpers |
| 0.34 | App. A trim transfer matrices (16a) |
| 0.12 | Loss factors, Eqs. (62)–(83) (16b) |
| ~3 | Noise reduction Eqs. (17)–(18) (38a) |
| ~3 | High-frequency tones Eqs. (11)–(16) (38b) |
| 0.01 | Generalized force Ψ_G, Eq. (42) (17e, analytic limits) |
| 0.07 | Resonance form of Eq. (8) (17g) |
| 8.69 | Eq. (8) tone pressure: scaling laws and independent re-implementation (17a, 17h, 17i) |
| 0.22 | PainInputs and the trim path (17a, 17b) |
| 0.31 | Phase 17 regression baselines (17k, frozen 2026-10-20) |
| 0.29 | MRP raw Ritz: regression guard of a calibrated fit (not evidence) |
| 0.10 | Metrics dBA / SIL |
| 12.02 | Shared source function (21, V-CODE) |
| 0.30 | F1A source span and phase origin (I-01/I-02) |
| 0.11 | BBN kinematics (24b, V-UNIT) |
| 1.49 | Polar loader (25i, V-CODE) |
| 0.32 | Report 996 conversions + blade form (25b/25j, V-UNIT) |
| 98.9 | Validation case registry (34d) |

Fast filters for a smoke check: `Grid geometry`, `CYL2D floor`, `Trim / loss helpers`. The registry testset dominates wall time.

## Unit tests alone

```powershell
julia --project=. -e "using Test, PAIN; include(`"test/unit/runtests_unit.jl`")"
```

One outer testset holds a testset per `test/unit/test_<module>.jl` file, so a file that fails or throws is recorded and
every later file still runs; the summary lists each file and the run fails at the end if any did (2026-12-22; before,
each file was its own top-level testset and the first failing one stopped the run, GitHub issue #4). From `runtests.jl`
the same files run as the `Unit tests: <module>` testsets of the filter above.

## Continuous integration

`.github/workflows/ci.yml` (2026-12-22) runs on every pull request and every push to `main`, on Ubuntu with Julia 1.13
(the Manifest's version):

| Job | Step | Fails when |
|-----|------|------------|
| PAIN.jl | `Pkg.instantiate()` from the Manifest, `Pkg.precompile()`, `using PAIN` (under xvfb, Qt offscreen) | the package does not install, precompile or load |
| PAIN.jl | Aqua.jl (`.github/ci/aqua.jl`): method ambiguities, unbound type parameters, undefined exports, stale dependencies, compat bounds, type piracy | any check fails. CairoMakie and GLMakie are not counted as stale (loaded on the first plot and in the 3-D viewer's own process); the persistent-tasks check is not run (it precompiles a throw-away package) |
| PAIN.jl | the unit tests, as above | any unit test fails or errors; among them "Unit tests: lint" (`test/unit/test_lint.jl`), which fails on a read in `src/` that turns a missing input into a constant (`scripts/lint/lint_rules.jl`, GitHub #9) or on an allow-list entry that no longer matches a read |
| Lint | JuliaFormatter 2 with `.JuliaFormatter.toml` (`.github/ci/format_check.jl`) | a `.jl` file changed by the pull request or push is not formatted. Files not formatted that the change did not touch are listed only (18 on 2026-12-22, edited since the 2026-12-17 format) |
| Lint | actionlint on `.github/workflows` | a workflow has an error |
| Lint | lychee, offline: relative links in `README.md`, `CHANGELOG.md` and `PAIN_Program/docs/**/*.md` | a link points at a file that does not exist (web links are not fetched) |

The full `Pkg.test()` suite (about 13 min, every validation case) is not run there: run it locally when it is needed.
The CI tools (Aqua, JuliaFormatter) are in `.github/ci/Project.toml`, not in PAIN's dependencies.

## PAIN.jl developer tools (DaemonMode)

Faster edit–check loop without changing test behaviour or adding DaemonMode to the PAIN package.

### Setup (once)

```powershell
cd <PAIN.jl root>
julia scripts\devtools\instantiate.jl
```

This creates `Manifest.toml` in this folder only. **Do not** add DaemonMode or Revise to `PAIN.jl/Project.toml`.

### Persistent Julia daemon

```powershell
.\scripts\devtools\start_daemon.ps1
## wait until scripts\devtools\daemon.out.log mentions DaemonMode.serve
.\scripts\devtools\run_in_daemon.ps1 scripts\smoke\smoke_gui_model.jl
.\scripts\devtools\run_in_daemon.ps1 scripts\devtools\run_tests_in_daemon.jl CYL2D
.\scripts\devtools\stop_daemon.ps1
```

| Script | Role |
|--------|------|
| `start_daemon.ps1` / `start_daemon.jl` | `julia --project=scripts/devtools`, load Revise + DaemonMode, activate PAIN, `using PAIN`, then `serve(shared=true)` |
| `run_in_daemon.ps1 <script.jl> [args…]` | Client: `DaemonMode.runargs()` |
| `run_tests_in_daemon.jl` | `include(test/runtests.jl)` with filter ARGS |
| `stop_daemon.ps1` | `sendExitCode()` (+ kill PID file if needed) |

`QT_QPA_PLATFORM=offscreen` is set so nothing opens a GUI window.

### Revise and `src/` edits

Revise **is** loaded in the daemon (`using Revise` before `using PAIN`). DaemonMode calls `Revise.revise()` before each client run when Revise is present.

- **Tracked:** changes under `PAIN.jl/src/` that Revise can revise (typical method/function body edits).
- **Restart the daemon** after adding/removing exported names, changing `Project.toml` / `Manifest.toml`, or if Revise reports it could not revise a file.
- If a change does not appear to take effect, stop and start the daemon.

### Testset filter (also works without the daemon)

```powershell
julia --project=. -e "using Pkg; Pkg.test(`"PAIN`"; test_args=[`"CYL2D`", `"Validation case registry`"])"
.\scripts\devtools\run_in_daemon.ps1 scripts\devtools\run_tests_in_daemon.jl CYL2D "Validation case registry"
```

Empty `test_args` / ARGS → all top-level testsets (unchanged). Substrings match titles case-insensitively. See the start of this file for titles and typical times.

`run_in_daemon.ps1` escapes spaces in test filters as `<|>` before DaemonMode’s space-joined wire format; `run_tests_in_daemon.jl` decodes them.
