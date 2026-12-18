# ISSUE-055: the pictures of the program window for the website's user guide. Opens the window offscreen on the
# built-in project, saves a picture of every input tab, runs the project, runs one validation case,
# and saves the Cabin modes, Coverage, Validation and Printed outputs pages, then the 3D mode viewer (its own window, on
# the screen for a moment: `mode_viewer_cabin.png`, `mode_viewer.png`). Display only: nothing is compared, and the
# recorded figure of the case it runs is put back as it was. The project runs twice (once for the Run tab, once for
# Printed outputs).
#
#   julia --project=. scripts/run/capture_gui_guide.jl        (from PAIN_Program\PAIN.jl)
#
# Writes PAIN_Program/docs/figures/gui/*.png; rebuild the site afterwards (site/build_site.jl).
using Pkg
Pkg.activate(joinpath(@__DIR__, "..", ".."))
ENV["QT_QPA_PLATFORM"] = "offscreen"
# Qt's offscreen mode finds no fonts of its own on Windows and draws every letter as a box (2026-12-18): give it Windows'
Sys.iswindows() && !haskey(ENV, "QT_QPA_FONTDIR") && (ENV["QT_QPA_FONTDIR"] = joinpath(get(ENV, "WINDIR", "C:\\Windows"), "Fonts"))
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
# the 3D mode viewer: its self-check picks cabin mode 5 at q = 1 and wall mode 6 through its menus and saves both views
viewer = addenv(`$(Base.julia_cmd()) --project=$(normpath(joinpath(@__DIR__, "..", ".."))) $(PAIN.mode_window_script()) 3 0 1`,
                "PAIN_MODE_WINDOW_SMOKE" => joinpath(OUT, "mode_viewer.png"))
try
    run(viewer)
catch e
    @warn "the 3D mode viewer's pictures were not made (it needs a screen with OpenGL)" exception = e
end
shots = sort(filter(f -> endswith(f, ".png"), readdir(OUT)))
println(length(shots), " pictures in ", OUT, ":\n  ", join(shots, "\n  "))
