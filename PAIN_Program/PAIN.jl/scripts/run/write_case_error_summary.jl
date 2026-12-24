#!/usr/bin/env julia
# Display-only error snapshot of every case (coverage chart, §0). Runs every registered case and writes
# docs/validation_reports/case_error_summary.csv, then the status page docs/VALIDATION.md (Phase 148c)
# and docs/validation/NO_VERDICT_CASES.md from it. Does not change criteria or verdicts.
# Never open a GUI window.
ENV["QT_QPA_PLATFORM"] = get(ENV, "QT_QPA_PLATFORM", "offscreen")

using Pkg
Pkg.activate(joinpath(@__DIR__, "..", ".."))
using PAIN

path = write_case_error_summary()
println("wrote ", path)
println("wrote ", write_validation_scoreboard())   # the status page docs/VALIDATION.md (Phase 148c)
println("wrote ", write_no_verdict_cases())       # docs/validation/NO_VERDICT_CASES.md: the cases without a verdict
println("wrote ", join(write_coverage_figures(), ", "))   # Phase 134: the chain coverage figures §0 and that file show
rec = recorded_case_errors(path)
println("cases=", length(rec))
for id in (
    "NACA996_THRUST_TORQUE_VS_MEAS",
    "NACA996_FIG14_HARMONICS_VS_MEAS",
    "CR172428_LEVELS_VS_MEAS",
    "CR158919_CIRC_PHASE_VS_MEAS",
    "NACA996_SECTION_POLARS_DISPLAY",
)
    haskey(rec, id) || continue
    s = rec[id]
    println(id, ": ", s.text)
end
