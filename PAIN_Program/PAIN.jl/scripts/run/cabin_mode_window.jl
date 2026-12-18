#!/usr/bin/env julia
# The 3D mode viewer (author 2026-12-18: "i would like 3d similar to how nastran does their animations and i can scroll
# and move the view around"; replaces the 2D window of Phase 151). One cabin acoustic mode and one structural (wall)
# mode of NASA's test article, animated on the 3D cabin with a rainbow fringe. Display only: the shapes are
# `cabin_mode_3d` and `structural_mode_3d` (CYL2D nodes, Table D-1 ψ); no criterion, no verdict.
#
#   julia --project=. scripts/run/cabin_mode_window.jl MODE [Q] [R]     (cabin mode 0–19, axial order q, wall mode 1–32)
#
# Mouse: left-drag rotates, scroll zooms, right-drag pans. Started by the window's "Open in new window" button.
# `PAIN_MODE_WINDOW_SMOKE=path.png` saves one frame after a few steps and closes (used by the smoke test).
using GLMakie, PAIN

mode = length(ARGS) ≥ 1 ? parse(Int, ARGS[1]) : 1
q = length(ARGS) ≥ 2 ? parse(Int, ARGS[2]) : 0
r = length(ARGS) ≥ 3 ? parse(Int, ARGS[3]) : 1
const NFRAMES = 48
const FRINGE = :turbo

cy = PAIN.cyl2d_c1_for_display()
m3 = PAIN.cabin_mode_3d(cy, mode; q)
fuse = FuselageGeometry(PAIN.test_article_length(), 0.508, cy.theta0_deg)
st = PAIN.structural_modes_from_table_d1(; L = fuse.L, a = fuse.a, theta0_deg = fuse.theta0_deg).modes[clamp(r, 1, 32)]
s3 = PAIN.structural_mode_3d(st, fuse)

fig = Figure(size = (1180, 840))
ls = LScene(fig[1, 1]; show_axis = false)
phase = Observable(1.0)                     # cos(2πk/n) of the frame shown
show_cabin = Observable(true)               # which mode the scene shows
show_wall = Observable(true)                # the cabin mode's wall (off: see inside)
amp = Observable(0.5)                       # the wall mode's peak displacement, in cabin radii (larger since 2026-12-18)
show_ghost = Observable(true)               # the wall mode's undeformed outline

# the cabin mode: every boundary surface coloured by the pressure
for (name, s) in pairs(m3.surfaces)
    vis = name === :wall ? lift((c, w) -> c && w, show_cabin, show_wall) : show_cabin
    surface!(
        ls,
        s.X,
        s.Y,
        s.Z;
        color = lift(c -> c .* s.P, phase),
        colormap = FRINGE,
        colorrange = (-m3.clim, m3.clim),
        shading = NoShading,                # the fringe's own colours, as a fringe plot shows them
        visible = vis,
    )
end
# the wall mode: the deformed shell and floor, coloured by |displacement|, over the undeformed outline
scale = lift(A -> A * s3.a / s3.peak, amp)
for s in (s3.wall, s3.floor)
    wireframe!(
        ls,
        s.X[1:4:end, 1:4:end],
        s.Y[1:4:end, 1:4:end],
        s.Z[1:4:end, 1:4:end];
        color = :gray55,
        linewidth = 0.5,
        visible = lift((c, g) -> !c && g, show_cabin, show_ghost),
    )
    Yd = lift((c, k) -> s.Y .+ k * c .* s.ψ .* s.dY, phase, scale)
    Zd = lift((c, k) -> s.Z .+ k * c .* s.ψ .* s.dZ, phase, scale)
    surface!(
        ls,
        s.X,
        Yd,
        Zd;
        color = lift(c -> abs.(c .* s.ψ ./ s3.peak), phase),
        colormap = FRINGE,
        colorrange = (0, 1),
        visible = lift(!, show_cabin),
    )
end

title = lift(show_cabin) do c
    c ?
    "Cabin mode $(m3.mode), axial order q = $(m3.q): $(round(m3.f_Hz; digits = 1)) Hz  ($(m3.symmetric ? "symmetric" : "antisymmetric"))" :
    "Wall mode $(s3.index): $(round(s3.f_Hz; digits = 1)) Hz, $(s3.part) (peak |ψ| shell $(round(s3.shell_peak; digits = 2)), floor $(round(s3.floor_peak; digits = 2)); displacement exaggerated)"
end
Label(fig[0, 1:2], title; fontsize = 16, font = :bold, tellwidth = false)
Colorbar(
    fig[1, 2];
    colormap = FRINGE,
    limits = lift(c -> c ? (-m3.clim, m3.clim) : (0.0, 1.0), show_cabin),
    label = lift(c -> c ? "pressure (relative)" : "|displacement| / peak", show_cabin),
)

controls = fig[2, 1:2] = GridLayout(tellwidth = false)
menu = Menu(controls[1, 1]; options = ["Cabin (acoustic) mode", "Wall (structural) mode"], width = 220)
on(s -> (show_cabin[] = s == "Cabin (acoustic) mode"), menu.selection)
play = Button(controls[1, 2]; label = "Pause")
sl = Slider(controls[1, 3]; range = 1:NFRAMES, startvalue = 1, width = 300)
Label(controls[1, 4], lift(i -> "frame $i / $NFRAMES", sl.value))
Label(controls[2, 2], "speed")
speed = Slider(controls[2, 3]; range = 0.25:0.25:4.0, startvalue = 1.0, width = 300)
Label(controls[2, 4], lift(s -> "$(s)×", speed.value))
Label(controls[3, 2], "deformation")
defo = Slider(controls[3, 3]; range = 0.05:0.05:4.0, startvalue = 0.5, width = 300)
Label(controls[3, 4], lift(v -> "$(round(v; digits = 2)) a (wall mode)", defo.value))
tw = Toggle(controls[2, 5]; active = true)
Label(controls[2, 6], "show wall (cabin mode)")
tg = Toggle(controls[3, 5]; active = true)
Label(controls[3, 6], "undeformed outline (wall mode)")
Label(
    fig[3, 1:2],
    "Mouse: left-drag rotates, scroll zooms, right-drag pans. " * m3.note * "; " * s3.note * ".";
    fontsize = 11,
    color = :gray40,
    tellwidth = false,
)
connect!(amp, defo.value)
connect!(show_wall, tw.active)
connect!(show_ghost, tg.active)
on(i -> (phase[] = cos(2π * (i - 1) / NFRAMES)), sl.value)
playing = Ref(true)
on(play.clicks) do _
    playing[] = !playing[]
    play.label = playing[] ? "Pause" : "Play"
end

screen = display(fig)
# open on a three-quarter view from above, looking at the middle of the cabin
update_cam!(ls.scene, Vec3f(-1.3, -2.6, 1.6), Vec3f(m3.L / 2, 0, -0.1), Vec3f(0, 0, 1))
smoke = get(ENV, "PAIN_MODE_WINDOW_SMOKE", "")
steps = 0
while isopen(screen)
    if playing[]
        set_close_to!(sl, mod1(sl.value[] + 1, NFRAMES))
        global steps += 1
    end
    if !isempty(smoke) && steps ≥ 5
        save(replace(smoke, r"\.png$" => "_cabin.png"), fig)   # the cabin mode first
        menu.i_selected[] = 2          # then the wall mode
        sleep(0.5)
        save(smoke, fig)
        println("MODE_WINDOW saved ", smoke, " at frame ", sl.value[])
        close(screen)
        break
    end
    sleep(0.06 / speed.value[])
end
