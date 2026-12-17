# MANUAL_FIG3_GRID_CHECK — skin grid vs User Manual Fig. 3

**Date:** 2026-10-22  
**Label:** Unit test with visualization  
**Criterion:** computed `x1`, `x2`, `x3`, and `θ` at sample `(k, ℓ)` points match User Manual Fig. 3 formulas within `1e-9`.

Runnable case `_run_ut_grid` in `validation_case_extras.jl`. Figure: `docs/validation_reports/figures/MANUAL_FIG3_GRID_CHECK.png` (160 points on the unrolled cylinder, coloured by incidence angle γ; propeller plane and ℓ = 1 marked; error panel labelled sample index, not axial z). Existing Pkg.test suites "Grid geometry" and "Grid azimuth" are unchanged.
