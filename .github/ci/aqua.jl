# Aqua.jl quality checks of the PAIN package, run by .github/workflows/ci.yml from PAIN_Program/PAIN.jl with this folder's
# environment stacked on the load path (JULIA_LOAD_PATH="@:<repo>/.github/ci:@stdlib"), so PAIN's own Manifest is used.
using Aqua, PAIN, Test

Aqua.test_all(
    PAIN;
    # CairoMakie is loaded on the first plot (PAIN.load_plotting!) and GLMakie only in the separate 3-D mode viewer
    # process (mode_animation.jl), so neither is loaded by `using PAIN`; both are real dependencies.
    stale_deps = (ignore = [:CairoMakie, :GLMakie],),
    # precompiles a throw-away package depending on PAIN in a subprocess (several minutes more); not run
    persistent_tasks = false,
)
