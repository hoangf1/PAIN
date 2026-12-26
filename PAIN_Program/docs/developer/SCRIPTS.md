# scripts/

Run every script from `PAIN.jl` with `julia --project=.`. The program window: `julia --project=. scripts/run_gui.jl`.

## run/: write recorded results and reports

| Script | What it writes |
|---|---|
| `regenerate_case_figures.jl <ID> …` | Re-runs the named cases, saves their figures and updates their rows of `case_error_summary.csv`, the status page and the no-verdict list. The way to re-run a case a change touches. |
| `write_case_error_summary.jl` | Runs every case: the full snapshot, the status page, the no-verdict list and the coverage figures (slow). |
| `write_three_way.jl` | `three_way_comparison.csv`: this tool, NASA's PAIN and the measurement, where NASA printed both. |
| `write_walkthrough.jl` | `docs/guide/WALKTHROUGH.md` and its figures. |
| `write_validation_report.jl [--out FILE.pdf]` | `docs/validation/VALIDATION_REPORT.pdf`: the validation results for a reader who does not know the program, from the recorded files (it runs no case; printed by the installed Chrome or Edge). |
| `capture_gui_guide.jl` | The pictures of the program window for the website's user guide (offscreen, a few minutes). |
| `cabin_mode_window.jl` | One cabin mode, animated in a window of its own. |
| `run_pain.jl`, `run_pain_reproduction.jl` | The end-to-end run on NASA's test article; the reproduction of NASA's Fig. E-16 predictions. |
| `run_f1a_smoke.jl`, `f1a_line_reference.jl`, `compare_gext_vs_f1a_grid.jl`, `run_gext_bound.jl` | The propeller source against ANOPP Table 8; the grid-extension checks. |
| `e12_blocking.jl`, `run_trim_loss_check.jl` | Fig. E-12 blocking; the trim and loss factors against Figs. E-13 to E-15. |
| `mrp_ritz_vs_d1.jl`, `write_cyl2d_report.jl`, `phase80_mrp_sensitivity.jl` | Structural and cabin modes against Tables D-1 and C-1; the App. D input sensitivity. |
| `report996_setup.jl`, `build_report996_cfg.jl`, `run_report996_loads.jl`, `run_report996_acoustics.jl`, `run_report996_unscaled.jl`, `r996_polar_sensitivity.jl` | NACA Report 996: setup, loads, tones, the unscaled line, the polar sensitivity. |
| `run_pereira.jl`, `run_bbn_phase.jl`, `bbn_data.jl` | Pereira forward flight; the BBN/Wilby phase data. |
| `uncertainty_testarticle.jl`, `uncertainty_aircraft_band.jl`, `parametric_regression.jl` | The uncertainty budget; the parametric cabin blocks. |
| `write_printed_outputs_report.jl` | The User Manual's printed outputs (§5.4.3) for the reproduction run. |
| `freeze_baselines.jl`, `viterna_extension.jl` | `data/baselines/`; the post-stall polar extension. |

## Other folders

- `digitize/`: page rendering and transcription helpers for the NASA figures.
- `setup/`: environment helpers (package and Poppler installs).
- `smoke/`: `smoke_gui_model.jl`, `smoke_qml_load.jl`, the window checks run after a change to the GUI code (offscreen).
- `devtools/`: an optional persistent Julia for faster test runs (notes in `TESTS.md`).
- `lint/`: `lint.jl` checks all of `src/` for a read that turns a missing input into a constant (`get`, `_get`,
  `_dict_get`, `get!` or `something` with a number or an all-capitals constant as its fallback, or the same written
  as `x === nothing ? 0.05 : x`, `x === nothing && (x = 0.05)` or `haskey(o, k) ? o[k] : 0.05`); `lint_rules.jl`
  holds the rule and the allow-list, each entry with its reason. The unit testset "Unit tests: lint" runs the same
  check, so CI runs it (GitHub #9).

One-off diagnostic runners are removed once their question is answered; the report stays (CLAUDE.md). Those of
`checks/` were removed on 2026-12-17 (ISSUE-058). They are in git history: `git show 23a856d:PAIN_Program/PAIN.jl/scripts/checks/<name>`.
