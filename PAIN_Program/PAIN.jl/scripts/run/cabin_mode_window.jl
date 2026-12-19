#!/usr/bin/env julia
# The 3D mode viewer (author 2026-12-18: "i would like 3d similar to how nastran does their animations and i can scroll
# and move the view around"; replaces the 2D window of Phase 151). The cabin acoustic modes and the structural (wall)
# modes of NASA's test article, animated on the 3D cabin with a rainbow fringe; menus pick the cabin mode, its axial
# order q and the wall mode, ◀ ▶ step through them (author 2026-12-18: "i also want in the open window to look at other
# modes", "an option to scroll through/select other modes"). Display only:
# the shapes are `cabin_mode_3d` and `structural_mode_3d` (CYL2D nodes, Table D-1 ψ); no criterion, no verdict.
#
#   julia --project=. scripts/run/cabin_mode_window.jl MODE [Q] [R]     (the modes it opens on: cabin 0–19, q, wall 1–32)
#
# Mouse: left-drag rotates, scroll zooms, right-drag pans. Started by the window's "Open in new window" button.
# `PAIN_MODE_WINDOW_SMOKE=path.png` plays a few steps, switches modes through the menus, saves the cabin view
# (path_cabin.png) and the wall view (path.png) and closes (used by the smoke test).
using GLMakie, PAIN

const NFRAMES = 48
const FRINGE = :turbo
const QMAX = 20                              # as the Cabin modes tab allows (review 2026-12-19)
mode0 = length(ARGS) ≥ 1 ? clamp(parse(Int, ARGS[1]), 0, 19) : 1
q0 = length(ARGS) ≥ 2 ? clamp(parse(Int, ARGS[2]), 0, QMAX) : 0
r0 = length(ARGS) ≥ 3 ? clamp(parse(Int, ARGS[3]), 1, 32) : 1

cy = PAIN.cyl2d_c1_for_display()
fuse = FuselageGeometry(PAIN.test_article_length(), 0.508, cy.theta0_deg)
# every wall mode once (their menu says which part each moves); the cabin modes on demand, kept once built
walls = [
    PAIN.structural_mode_3d(st, fuse) for
    st in PAIN.structural_modes_from_table_d1(; L = fuse.L, a = fuse.a, theta0_deg = fuse.theta0_deg).modes
]
cabins = Dict{Tuple{Int,Int},Any}()
cabin(n, q) = get!(() -> PAIN.cabin_mode_3d(cy, n; q, L = fuse.L, a = fuse.a), cabins, (n, q))

M3 = Observable(cabin(mode0, q0))           # the cabin mode shown
S3 = Observable(walls[r0])                  # the wall mode shown
phase = Observable(1.0)                     # cos(2πk/n) of the frame shown
show_cabin = Observable(true)               # which of the two the scene shows
show_wall = Observable(true)                # the cabin mode's wall (off: see inside)
amp = Observable(0.5)                       # the wall mode's peak displacement, in cabin radii
show_ghost = Observable(true)               # the wall mode's undeformed outline

fig = Figure(size = (1240, 900))
ls = LScene(fig[1, 1]; show_axis = false)

# the cabin mode: every boundary surface coloured by the pressure (the mesh is the same for every mode)
for name in (:wall, :floor, :cap0, :capL)
    s0 = getfield(M3[].surfaces, name)
    vis = name === :wall ? lift((c, w) -> c && w, show_cabin, show_wall) : show_cabin
    surface!(
        ls,
        s0.X,
        s0.Y,
        s0.Z;
        color = lift((m, c) -> c .* getfield(m.surfaces, name).P, M3, phase),
        colormap = FRINGE,
        colorrange = lift(m -> (-m.clim, m.clim), M3),
        shading = NoShading,                # the fringe's own colours, as a fringe plot shows them
        visible = vis,
    )
end
# the wall mode: the deformed shell and floor, coloured by |displacement|, over the undeformed outline
for part in (:wall, :floor)
    s0 = getfield(S3[], part)
    wireframe!(
        ls,
        s0.X[1:4:end, 1:4:end],
        s0.Y[1:4:end, 1:4:end],
        s0.Z[1:4:end, 1:4:end];
        color = :gray55,
        linewidth = 0.5,
        visible = lift((c, g) -> !c && g, show_cabin, show_ghost),
    )
    shift(s, c, A, d) = (p = getfield(s, part); A * s.a / s.peak * c .* p.ψ .* getfield(p, d))
    surface!(
        ls,
        s0.X,
        lift((s, c, A) -> s0.Y .+ shift(s, c, A, :dY), S3, phase, amp),
        lift((s, c, A) -> s0.Z .+ shift(s, c, A, :dZ), S3, phase, amp);
        color = lift((s, c) -> abs.(c .* getfield(s, part).ψ ./ s.peak), S3, phase),
        colormap = FRINGE,
        colorrange = (0, 1),
        visible = lift(!, show_cabin),
    )
end

title = lift(show_cabin, M3, S3) do c, m, s
    c ?
    "Cabin mode $(m.mode), axial order q = $(m.q): $(round(m.f_Hz; digits = 1)) Hz  ($(m.symmetric ? "symmetric" : "antisymmetric"))" :
    "Wall mode $(s.index): $(round(s.f_Hz; digits = 1)) Hz, $(s.part) (peak |ψ| shell $(round(s.shell_peak; digits = 2)), floor $(round(s.floor_peak; digits = 2)); displacement exaggerated)"
end
Label(fig[0, 1:2], title; fontsize = 16, font = :bold, tellwidth = false)
Colorbar(
    fig[1, 2];
    colormap = FRINGE,
    limits = lift((c, m) -> c ? (-m.clim, m.clim) : (0.0, 1.0), show_cabin, M3),
    label = lift(c -> c ? "pressure (relative)" : "|displacement| / peak", show_cabin),
)

# the menus: what is shown, and which modes
pick = fig[2, 1:2] = GridLayout(tellwidth = false)
cabin_opts =
    ["$n: $(round(PAIN.cabin_frequency_3d(cy.modes[n+1], fuse.a, fuse.L, 0; c0 = cy.c0); digits = 1)) Hz" for n = 0:19]
wall_opts = ["$(s.index): $(round(s.f_Hz; digits = 1)) Hz, $(s.part)" for s in walls]
Label(pick[1, 1], "show")
menu = Menu(pick[1, 2]; options = ["Cabin (acoustic) mode", "Wall (structural) mode"], width = 200)
Label(pick[1, 3], "cabin mode")
cabin_prev = Button(pick[1, 4]; label = "◀", width = 32)
menu_cabin = Menu(pick[1, 5]; options = cabin_opts, default = cabin_opts[mode0+1], width = 140)
cabin_next = Button(pick[1, 6]; label = "▶", width = 32)
Label(pick[1, 7], "q")
menu_q = Menu(pick[1, 8]; options = string.(0:QMAX), default = string(q0), width = 60)
Label(pick[1, 9], "wall mode")
wall_prev = Button(pick[1, 10]; label = "◀", width = 32)
menu_wall = Menu(pick[1, 11]; options = wall_opts, default = wall_opts[r0], width = 230)
wall_next = Button(pick[1, 12]; label = "▶", width = 32)
# ◀ ▶ step through the modes one at a time (author 2026-12-18: "an option to scroll through/select other modes")
step!(m, d) = (m.i_selected[] = mod1(m.i_selected[] + d, length(m.options[])))
on(_ -> step!(menu_cabin, -1), cabin_prev.clicks)
on(_ -> step!(menu_cabin, +1), cabin_next.clicks)
on(_ -> step!(menu_wall, -1), wall_prev.clicks)
on(_ -> step!(menu_wall, +1), wall_next.clicks)
on(s -> (show_cabin[] = s == "Cabin (acoustic) mode"), menu.selection)
picked_cabin() = (parse(Int, first(split(menu_cabin.selection[], ":"))), parse(Int, menu_q.selection[]))
for m in (menu_cabin, menu_q)
    on(m.selection) do _
        M3[] = cabin(picked_cabin()...)
        menu.i_selected[] = 1               # show what was just picked
    end
end
on(menu_wall.selection) do sel
    S3[] = walls[parse(Int, first(split(sel, ":")))]
    menu.i_selected[] = 2
end

# playing, speed, deformation, and what to draw
controls = fig[3, 1:2] = GridLayout(tellwidth = false)
play = Button(controls[1, 1]; label = "Pause")
sl = Slider(controls[1, 2]; range = 1:NFRAMES, startvalue = 1, width = 300)
Label(controls[1, 3], lift(i -> "frame $i / $NFRAMES", sl.value))
Label(controls[2, 1], "speed")
speed = Slider(controls[2, 2]; range = 0.25:0.25:4.0, startvalue = 1.0, width = 300)
Label(controls[2, 3], lift(s -> "$(s)×", speed.value))
Label(controls[3, 1], "deformation")
defo = Slider(controls[3, 2]; range = 0.05:0.05:4.0, startvalue = 0.5, width = 300)
Label(controls[3, 3], lift(v -> "$(round(v; digits = 2)) a (wall mode)", defo.value))
tw = Toggle(controls[2, 4]; active = true)
Label(controls[2, 5], "show wall (cabin mode)")
tg = Toggle(controls[3, 4]; active = true)
Label(controls[3, 5], "undeformed outline (wall mode)")
Label(
    fig[4, 1:2],
    "Mouse: left-drag rotates, scroll zooms, right-drag pans. " * M3[].note * "; " * S3[].note * ".";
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
update_cam!(ls.scene, Vec3f(-1.3, -2.6, 1.6), Vec3f(fuse.L / 2, 0, -0.1), Vec3f(0, 0, 1))
smoke = get(ENV, "PAIN_MODE_WINDOW_SMOKE", "")
steps = 0
while isopen(screen)
    if playing[]
        set_close_to!(sl, mod1(sl.value[] + 1, NFRAMES))
        global steps += 1
    end
    if !isempty(smoke) && steps ≥ 5
        # the menus and buttons switch the modes: cabin mode 5 at q = 1 (▶ from 4), then wall mode 6
        menu_cabin.i_selected[] = 5
        cabin_next.clicks[] += 1
        menu_q.i_selected[] = 2
        sleep(0.5)
        save(replace(smoke, r"\.png$" => "_cabin.png"), fig)
        println("MODE_WINDOW cabin: ", title[])
        menu_wall.i_selected[] = 6
        sleep(0.5)
        save(smoke, fig)
        println("MODE_WINDOW wall: ", title[])
        println("MODE_WINDOW saved ", smoke, " at frame ", sl.value[])
        close(screen)
        break
    end
    sleep(0.06 / speed.value[])
end
