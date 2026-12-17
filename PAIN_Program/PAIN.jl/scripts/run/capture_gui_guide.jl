# ISSUE-055: the pictures of the program window for the website's user guide. Opens the window offscreen on the
# built-in project, saves a picture of every input tab, runs the project, runs one validation case,
# and saves the Validation, Printed outputs, Cabin modes and Coverage pages. Display only: nothing is compared, and the
# recorded figure of the case it runs is put back as it was. The project runs twice (once for the Run tab, once for
# Printed outputs).
#
#   julia --project=. scripts/run/capture_gui_guide.jl        (from PAIN_Program\PAIN.jl)
#
# Writes PAIN_Program/docs/figures/gui/*.png; rebuild the site afterwards (site/build_site.jl).
using Pkg
Pkg.activate(joinpath(@__DIR__, "..", ".."))
ENV["QT_QPA_PLATFORM"] = "offscreen"
using PAIN

const OUT = normpath(joinpath(@__DIR__, "..", "..", "..", "docs", "figures", "gui"))
isdir(OUT) && foreach(f -> endswith(f, ".png") && rm(joinpath(OUT, f)), readdir(OUT))
# Running CR172428_TABLE12_ETAT2_LEVELS_VS_PAIN in the window redraws its recorded figure; put the recorded files back afterwards.
fig = PAIN.validation_figure_path("CR172428_TABLE12_ETAT2_LEVELS_VS_PAIN")
kept = Dict(f => read(f) for f in (fig, replace(fig, r"\.png$" => ".pdf")) if isfile(f))
try
    main(; guide_dir = OUT)
finally
    foreach(((f, b),) -> write(f, b), kept)
end
shots = sort(filter(f -> endswith(f, ".png"), readdir(OUT)))
println(length(shots), " pictures in ", OUT, ":\n  ", join(shots, "\n  "))
