# Phase 36 — cabin mode animation (display only).
# No criterion, no verdict, no tuning. Interpolation is for drawing only; node values unchanged.

# CR-3813 Fig. C-3 printed one-decimal node values (modes 0–5), same transcription as
# test/fig_c3_values.jl — for the animation overlay only (display, not a check).
const FIG_C3_PRINTED_ROWS = [
    # mode 0
    [
        [1.0, 1.0, 1.0],
        [1.0, 1.0, 1.0, 1.0, 1.0],
        fill(1.0, 6),
        fill(1.0, 6),
        fill(1.0, 7),
        fill(1.0, 7),
        fill(1.0, 7),
        fill(1.0, 7),
        fill(1.0, 7),
        fill(1.0, 7),
        fill(1.0, 6),
    ],
    # mode 1
    [
        [-0.0, 0.2, 0.3],
        [-0.0, 0.2, 0.3, 0.5, 0.6],
        [0.0, 0.2, 0.4, 0.5, 0.7, 0.8],
        [0.0, 0.2, 0.4, 0.6, 0.7, 0.8],
        [0.0, 0.2, 0.5, 0.6, 0.8, 0.9, 0.9],
        [0.0, 0.2, 0.5, 0.7, 0.8, 0.9, 1.0],
        [-0.0, 0.3, 0.5, 0.7, 0.9, 0.9, 1.0],
        [-0.0, 0.3, 0.5, 0.7, 0.9, 1.0, 1.0],
        [-0.0, 0.3, 0.5, 0.7, 0.9, 1.0, 1.0],
        [-0.0, 0.3, 0.5, 0.7, 0.9, 1.0, 1.0],
        [-0.0, 0.3, 0.5, 0.7, 0.9, 0.9],
    ],
    # mode 2
    [
        [1.0, 1.0, 0.9],
        [1.0, 0.9, 0.9, 0.8, 0.7],
        [0.8, 0.8, 0.8, 0.7, 0.6, 0.5],
        [0.7, 0.6, 0.6, 0.5, 0.4, 0.3],
        [0.4, 0.4, 0.4, 0.3, 0.3, 0.2, 0.1],
        [0.2, 0.2, 0.1, 0.1, 0.0, -0.0, -0.1],
        [-0.1, -0.1, -0.1, -0.1, -0.2, -0.2, -0.2],
        [-0.3, -0.3, -0.3, -0.4, -0.4, -0.4, -0.4],
        fill(-0.5, 7),
        fill(-0.6, 7),
        fill(-0.7, 6),
    ],
    # mode 3
    [
        [-0.0, 0.3, 0.6],
        [-0.0, 0.4, 0.7, 0.9, 1.0],
        [0.0, 0.4, 0.7, 0.9, 1.0, 1.0],
        [0.0, 0.3, 0.6, 0.8, 0.9, 0.8],
        [-0.0, 0.2, 0.5, 0.6, 0.7, 0.6, 0.6],
        [-0.0, 0.1, 0.3, 0.3, 0.4, 0.3, 0.3],
        [0.0, 0.0, 0.0, 0.0, 0.0, 0.0, -0.0],
        [0.0, -0.1, -0.2, -0.3, -0.3, -0.3, -0.3],
        [-0.0, -0.2, -0.4, -0.5, -0.6, -0.6, -0.6],
        [0.0, -0.2, -0.5, -0.7, -0.8, -0.8, -0.8],
        [0.0, -0.3, -0.5, -0.7, -0.8, -0.9],
    ],
    # mode 4
    [
        [0.6, 0.6, 0.4],
        [0.6, 0.5, 0.3, 0.1, -0.2],
        [0.5, 0.4, 0.2, -0.1, -0.4, -0.6],
        [0.5, 0.4, 0.1, -0.2, -0.5, -0.7],
        [0.4, 0.3, 0.1, -0.3, -0.6, -0.9, -1.0],
        [0.5, 0.4, 0.1, -0.3, -0.6, -0.9, -1.0],
        [0.6, 0.5, 0.2, -0.2, -0.6, -0.9, -1.0],
        [0.7, 0.6, 0.3, -0.1, -0.5, -0.7, -0.8],
        [0.8, 0.7, 0.5, 0.1, -0.3, -0.6, -0.7],
        [1.0, 0.9, 0.6, 0.2, -0.2, -0.4, -0.5],
        [1.0, 0.9, 0.6, 0.2, -0.1, -0.3],
    ],
    # mode 5
    [
        [1.0, 0.9, 0.7],
        [0.9, 0.8, 0.6, 0.3, 0.0],
        [0.5, 0.5, 0.3, 0.1, -0.1, -0.3],
        [0.1, 0.1, -0.0, -0.2, -0.3, -0.4],
        [-0.3, -0.3, -0.3, -0.4, -0.4, -0.4, -0.4],
        [-0.6, -0.5, -0.5, -0.4, -0.4, -0.3, -0.3],
        [-0.6, -0.6, -0.5, -0.3, -0.2, -0.1, -0.0],
        [-0.5, -0.5, -0.3, -0.1, 0.1, 0.3, 0.3],
        [-0.3, -0.3, -0.1, 0.2, 0.5, 0.6, 0.6],
        [-0.2, -0.1, 0.1, 0.4, 0.7, 0.8, 0.8],
        [-0.1, -0.0, 0.2, 0.5, 0.8, 0.9],
    ],
]

"""Fixed CR3813_CABIN_MODES_VS_TABLEC1 display inputs (not editable in the Cabin modes panel)."""
const CYL2D_C1_DISPLAY_INPUTS = (theta0_deg = 56.6, NY = 10, c0 = TABLE_C1_C0)

"""
    axial_factor(q, L) -> Function

Eq. (C.9) axial factor: cos(q π z / L). Display only.
"""
axial_factor(q::Integer, L::Real) = z -> cos(q * π * float(z) / float(L))

"""Half-cabin φ at (m,n); missing keys → NaN (outside cabin / antisymmetric centreline drop)."""
function _phi_half(mode::AcousticMode, m::Int, n::Int)
    haskey(mode.phi_nodes, (m, n)) && return mode.phi_nodes[(m, n)]
    return NaN
end

"""Full-section φ at integer indices (m signed, n ≥ 0); antisymmetric flips sign for m < 0."""
function _phi_full(mode::AcousticMode, m::Int, n::Int)
    s = (m < 0 && !mode.symmetric) ? -1.0 : 1.0
    v = _phi_half(mode, abs(m), n)
    return isnan(v) ? NaN : s * v
end

"""
Build the App. C node field on the full cabin section (mirrored). Returns
(x_nodes, y_nodes, φ_nodes_matrix, mask, m_range, n_range) on the integer grid.
Node values are exactly `mode.phi_nodes` (mirrored); no smoothing.
"""
function _full_section_nodes(res::Cyl2DResult, mode::AcousticMode)
    θ0 = deg2rad(res.theta0_deg)
    g = _build_grid(θ0, res.NY)
    h, yfloor = g.h, g.yfloor
    Mmax = size(g.incab, 1) - 1
    ms = collect((-Mmax):Mmax)
    ns = collect(0:res.NY)
    nx, ny = length(ms), length(ns)
    φ = fill(NaN, nx, ny)
    mask = falses(nx, ny)
    x = [m * h for m in ms]
    y = [yfloor + n * h for n in ns]
    for (ix, m) in enumerate(ms), (iy, n) in enumerate(ns)
        v = _phi_full(mode, m, n)
        if !isnan(v)
            φ[ix, iy] = v
            mask[ix, iy] = true
        elseif abs(m) <= Mmax && g.incab[abs(m)+1, n+1]
            # antisymmetric centreline interior: φ = 0
            if m == 0 && !mode.symmetric
                φ[ix, iy] = 0.0
                mask[ix, iy] = true
            end
        end
    end
    return (; x, y, φ, mask, ms, ns, h, yfloor, θ0, Mmax)
end

"""
Bilinear sample of the node field for drawing only. Outside the cabin → NaN.
`grid` is the number of samples along each axis of the bounding box (default denser than NY).
"""
function _interpolate_drawing_field(nodes; grid::Int = 81)
    x0, x1 = extrema(nodes.x)
    y0, y1 = extrema(nodes.y)
    xs = range(x0, x1; length = grid)
    ys = range(y0, y1; length = grid)
    φd = fill(NaN, grid, grid)
    h = nodes.h
    yfloor = nodes.yfloor
    for (ix, xv) in enumerate(xs), (iy, yv) in enumerate(ys)
        # outside the cabin (past the wall or below the floor): nothing drawn (2026-12-18: the nearest-node fill below
        # spilled the field past the wall in steps)
        (xv^2 + yv^2 > 1 + 1e-9 || yv < yfloor - 1e-9) && continue
        # map to fractional (m, n)
        mf = xv / h
        nf = (yv - yfloor) / h
        m0 = floor(Int, mf)
        n0 = floor(Int, nf)
        # sample four corners from full-section node matrix
        function at(m::Int, n::Int)
            (n < 0 || n > nodes.ns[end]) && return NaN
            ixn = findfirst(==(m), nodes.ms)
            iyn = findfirst(==(n), nodes.ns)
            (ixn === nothing || iyn === nothing) && return NaN
            nodes.mask[ixn, iyn] || return NaN
            return nodes.φ[ixn, iyn]
        end
        v00 = at(m0, n0)
        v10 = at(m0 + 1, n0)
        v01 = at(m0, n0 + 1)
        v11 = at(m0 + 1, n0 + 1)
        if any(isnan, (v00, v10, v01, v11))
            # nearest valid node (drawing only)
            best = NaN
            bd = Inf
            for m = m0:(m0+1), n = n0:(n0+1)
                v = at(m, n)
                isnan(v) && continue
                d = (mf - m)^2 + (nf - n)^2
                if d < bd
                    bd = d
                    best = v
                end
            end
            φd[ix, iy] = best
        else
            tx = mf - m0
            ty = nf - n0
            φd[ix, iy] = (1 - tx) * (1 - ty) * v00 + tx * (1 - ty) * v10 + (1 - tx) * ty * v01 + tx * ty * v11
        end
    end
    return collect(xs), collect(ys), φd
end

"""Nodal-line mask on a drawing field: |φ| ≤ tol × peak (display contour seed)."""
function _nodal_mask(φ::AbstractMatrix; tol::Float64 = 0.05)
    peak = maximum(abs, filter(!isnan, vec(φ)); init = 0.0)
    peak == 0 && return isnan.(φ) .| falses(size(φ)...)
    return .!isnan.(φ) .& (abs.(φ) .≤ tol * peak)
end

"""
    mode_animation_frames(res, mode; nframes=24, grid=81) -> NamedTuple

Display-only frames: full cabin section φ_n(x,y)·cos(2π k/nframes).
Half-cabin App. C nodes are mirrored (antisymmetric modes change sign across the
centreline). `grid` is the drawing interpolation density; node values are unchanged.
Modes 0–19.
"""
function mode_animation_frames(res::Cyl2DResult, mode::Integer; nframes::Int = 24, grid::Int = 81)
    (0 ≤ mode ≤ 19) || error("mode must be 0–19, got $mode")
    length(res.modes) > mode || error("Cyl2DResult has $(length(res.modes)) modes; need mode $mode")
    nframes ≥ 1 || error("nframes must be ≥ 1")
    m = res.modes[mode+1]
    nodes = _full_section_nodes(res, m)
    x, y, φ0 = _interpolate_drawing_field(nodes; grid = grid)
    peak = maximum(abs, filter(!isnan, vec(φ0)); init = 0.0)
    clim = peak > 0 ? peak : 1.0
    nodal = _nodal_mask(φ0)
    frames = Vector{Matrix{Float64}}(undef, nframes)
    for k = 0:(nframes-1)
        c = cos(2π * k / nframes)
        frames[k+1] = φ0 .* c
    end
    fig_c3 = (0 ≤ mode ≤ 5) ? FIG_C3_PRINTED_ROWS[mode+1] : nothing
    return (
        x = x,
        y = y,
        frames = frames,
        φ0 = φ0,
        clim = clim,
        colour_limits = (-clim, clim),
        nodal_mask = nodal,
        mode = mode,
        f_Hz = m.f_Hz_unit,
        Φ_G = m.gen_mass_unit,
        symmetric = m.symmetric,
        c0 = res.c0,
        theta0_deg = res.theta0_deg,
        NY = res.NY,
        h = res.h,
        nframes = nframes,
        nodes = nodes,
        fig_c3 = fig_c3,
        note = "display only — interpolated for drawing; node values unchanged",
    )
end

"""Floor and wall outline polylines for the unit-radius cabin (a = 1)."""
function _cabin_outline(θ0::Float64; nθ::Int = 180)
    # θ from bottom centreline (cyl2d): wall (sin θ, −cos θ) for θ ∈ [θ0, 2π−θ0].
    θw = range(θ0, 2π - θ0; length = nθ)
    xw = [sin(θ) for θ in θw]
    yw = [-cos(θ) for θ in θw]
    xf = [-sin(θ0), sin(θ0)]
    yf = [-cos(θ0), -cos(θ0)]
    return (; wall_x = xw, wall_y = yw, floor_x = xf, floor_y = yf)
end

function _fig_c3_text(rows)
    rows === nothing && return "(Fig. C-3 overlay only for modes 0–5)"
    lines = String["Fig. C-3 printed (one decimal; crown→floor):"]
    for (r, row) in enumerate(rows)
        n = 11 - r
        push!(lines, "n=$n: " * join(string.(row), " "))
    end
    return join(lines, "\n")
end

"""
    render_mode_animation(path, frames; format=:gif, axial_q=0, L=test_article_length())

Write a GIF (CairoMakie `record`) and a PNG of the peak frame (cos = 1).
Caption: mode index, f, Φ_G, symmetry, display-only note. Modes 0–5 include Fig. C-3 panel.
Optional axial side view: cos(q π z / L) (Eq. C.9).
Returns `(gif_path, png_path)`.
"""
render_mode_animation(path::AbstractString, frames; kw...) =
    _with_cairomakie(_render_mode_animation_makie, path, frames; kw...)
function _render_mode_animation_makie(
    path::AbstractString,
    frames;
    format::Symbol = :gif,
    axial_q::Integer = 0,
    L::Real = test_article_length(),
    framerate::Int = 12,
)
    format === :gif || error("only format=:gif is supported (got $format)")
    out = abspath(path)
    dir = dirname(out)
    isdir(dir) || mkpath(dir)
    base, _ = splitext(out)
    gif_path = endswith(lowercase(out), ".gif") ? out : base * ".gif"
    png_path = base * "_peak.png"

    outline = _cabin_outline(deg2rad(frames.theta0_deg))
    clim = frames.clim
    sym = frames.symmetric ? "symmetric" : "antisymmetric"
    caption =
        "mode $(frames.mode)  f=$(round(frames.f_Hz; digits=3)) Hz  Φ_G=$(round(frames.Φ_G; digits=5))  $sym\n" *
        "$(frames.note)"

    # Peak frame PNG (k=0 → cos=1)
    ncol = frames.fig_c3 === nothing ? 1 : 2
    fig_png = Figure(size = (ncol == 1 ? (720, 640) : (980, 640)); fontsize = 12)
    ax = Axis(
        fig_png[1, 1];
        aspect = DataAspect(),
        xlabel = "x (a = 1)",
        ylabel = "y (a = 1)",
        title = "Cabin mode $(frames.mode) — peak frame",
    )
    heatmap!(
        ax,
        frames.x,
        frames.y,
        frames.frames[1];
        colormap = :balance,
        colorrange = (-clim, clim),
        nan_color = :transparent,
    )
    contour!(ax, frames.x, frames.y, frames.φ0; levels = [0.0], color = :black, linewidth = 1.2)
    lines!(ax, outline.wall_x, outline.wall_y; color = :black, linewidth = 2)
    lines!(ax, outline.floor_x, outline.floor_y; color = :black, linewidth = 2)
    if frames.fig_c3 !== nothing
        Label(
            fig_png[1, 2],
            _fig_c3_text(frames.fig_c3);
            tellwidth = false,
            fontsize = 10,
            halign = :left,
            valign = :top,
            justification = :left,
            padding = (8, 8, 8, 8),
        )
    end
    zs = range(0, float(L); length = 200)
    af = axial_factor(Int(axial_q), L).(zs)
    axa = Axis(
        fig_png[2, 1:ncol];
        xlabel = "z (m)",
        ylabel = "cos(qπz/L)",
        title = "Eq. (C.9) axial factor q=$(Int(axial_q)), L=$(round(float(L); digits=3)) m",
        height = 120,
    )
    lines!(axa, collect(zs), collect(af); color = :steelblue, linewidth = 2)
    Label(fig_png[3, 1:ncol], caption; tellwidth = false, fontsize = 11)
    save(png_path, fig_png)

    # GIF via record (Observable so each frame updates the heatmap)
    fig = Figure(size = (640, 520); fontsize = 12)
    axg = Axis(
        fig[1, 1];
        aspect = DataAspect(),
        xlabel = "x (a = 1)",
        ylabel = "y (a = 1)",
        title = "Cabin mode $(frames.mode) (display only)",
    )
    φ_obs = Observable(frames.frames[1])
    heatmap!(axg, frames.x, frames.y, φ_obs; colormap = :balance, colorrange = (-clim, clim), nan_color = :transparent)
    contour!(axg, frames.x, frames.y, frames.φ0; levels = [0.0], color = :black, linewidth = 1.0)
    lines!(axg, outline.wall_x, outline.wall_y; color = :black, linewidth = 2)
    lines!(axg, outline.floor_x, outline.floor_y; color = :black, linewidth = 2)
    Label(fig[2, 1], caption; tellwidth = false, fontsize = 10)
    record(fig, gif_path, 1:frames.nframes; framerate = framerate) do i
        φ_obs[] = frames.frames[i]
    end
    return (gif_path = gif_path, png_path = png_path)
end

"""Write each animation frame as a PNG; returns vector of paths (for GUI play)."""
render_mode_frame_pngs(dir::AbstractString, frames; kw...) =
    _with_cairomakie(_render_mode_frame_pngs_makie, dir, frames; kw...)
function _render_mode_frame_pngs_makie(dir::AbstractString, frames; prefix::AbstractString = "frame")
    isdir(dir) || mkpath(dir)
    outline = _cabin_outline(deg2rad(frames.theta0_deg))
    clim = frames.clim
    paths = String[]
    for i = 1:frames.nframes
        p = joinpath(dir, "$(prefix)_$(lpad(i, 3, '0')).png")
        fig = Figure(size = (560, 480); fontsize = 11)
        ax = Axis(fig[1, 1]; aspect = DataAspect(), title = "mode $(frames.mode)  frame $i/$(frames.nframes)")
        heatmap!(
            ax,
            frames.x,
            frames.y,
            frames.frames[i];
            colormap = :balance,
            colorrange = (-clim, clim),
            nan_color = :transparent,
        )
        contour!(ax, frames.x, frames.y, frames.φ0; levels = [0.0], color = :black, linewidth = 1.0)
        lines!(ax, outline.wall_x, outline.wall_y; color = :black, linewidth = 2)
        lines!(ax, outline.floor_x, outline.floor_y; color = :black, linewidth = 2)
        save(p, fig)
        push!(paths, abspath(p))
    end
    return paths
end

# --- optional 36d: structural shape + f′ (display only) --------------------------------

"""
    structural_mode_display(st, fuse; nz=40, nθ=72) -> NamedTuple

Table D-1 / Eqs. (46–49) ψ on shell and floor for display. No criterion.
"""
function structural_mode_display(st::StructuralMode, fuse::FuselageGeometry; nz::Int = 40, nθ::Int = 72, nx::Int = 41)
    L, a = fuse.L, fuse.a
    θ0 = deg2rad(fuse.theta0_deg)
    Lp = 2a * sin(θ0)
    zs = range(0, L; length = nz)
    θs = range(rad2deg(θ0), rad2deg(2π - θ0); length = nθ)
    shell = [structural_shell_psi(st, z, θ, L) for θ in θs, z in zs]
    xs = range(-Lp / 2, Lp / 2; length = nx)
    floor = [structural_floor_psi(st, z, x, L, Lp) for x in xs, z in zs]
    return (;
        z = collect(zs),
        theta_deg = collect(θs),
        x_floor = collect(xs),
        shell_ψ = shell,
        floor_ψ = floor,
        index = st.index,
        f_Hz = st.f_Hz,
        symmetric = st.symmetric,
    )
end

"""
    coupling_display(ac, st, fuse; q=0, τ_t=1.0) -> NamedTuple

f′ between a selected structural and acoustic mode (Eq. 52 path). Display only.
"""
function coupling_display(
    ac::AcousticMode,
    st::StructuralMode,
    fuse::FuselageGeometry;
    q::Integer = 0,
    τ_t::Float64 = 1.0,
)
    f = coupling_factor(ac, st, fuse; τ_t = τ_t, q = Int(q))
    return (;
        f_prime = f,
        q = Int(q),
        acoustic_index = ac.index,
        structural_index = st.index,
        acoustic_f_Hz = ac.f_Hz_unit,
        structural_f_Hz = st.f_Hz,
    )
end

"""
    structural_mode_frames(st, fuse; nframes=24, z_frac=0.5, nθ=181, nx=41, amp=0.12) -> NamedTuple

Animation of a structural mode (Phase 63, display only): the cross-section at z = z_frac·L
deformed by ψ cos(2πk/n) for k = 0…n−1 (shell radially, floor vertically; peak displacement `amp`·a),
plus the shell ψ field scaled by the same cos. The period returns to frame 1.
"""
function structural_mode_frames(
    st::StructuralMode,
    fuse::FuselageGeometry;
    nframes::Int = 24,
    z_frac::Real = 0.5,
    nθ::Int = 181,
    nx::Int = 41,
    amp::Real = 0.12,
)
    nframes ≥ 2 || error("nframes must be ≥ 2")
    disp = structural_mode_display(st, fuse)
    L, a = fuse.L, fuse.a
    θ0 = deg2rad(fuse.theta0_deg)
    Lp = 2a * sin(θ0)
    z = z_frac * L
    θs = collect(range(θ0, 2π - θ0; length = nθ))
    xs = collect(range(-Lp / 2, Lp / 2; length = nx))
    ψs = [structural_shell_psi(st, z, rad2deg(θ), L) for θ in θs]
    ψf = [structural_floor_psi(st, z, x, L, Lp) for x in xs]
    peak =
        max(maximum(abs, ψs; init = 0.0), maximum(abs, ψf; init = 0.0), maximum(abs, disp.shell_ψ; init = 0.0), 1e-12)
    s = amp * a / peak
    floor_y = -a * cos(θ0)
    ring = Vector{NTuple{4,Vector{Float64}}}(undef, nframes)
    fields = Vector{Matrix{Float64}}(undef, nframes)
    for k = 0:(nframes-1)
        c = cos(2π * k / nframes)
        r = a .+ s .* c .* ψs
        # θ from the bottom centreline: (x, y) = (r sin θ, −r cos θ) as `_cabin_outline`
        ring[k+1] = (r .* sin.(θs), -r .* cos.(θs), xs, floor_y .+ s .* c .* ψf)
        fields[k+1] = disp.shell_ψ .* c
    end
    return (;
        ring,
        fields,
        z = disp.z,
        theta_deg = disp.theta_deg,
        clim = peak,
        nframes,
        z_cut = z,
        a,
        θ0,
        index = st.index,
        f_Hz = st.f_Hz,
        symmetric = st.symmetric,
    )
end

"""Write each structural animation frame as a PNG (cross-section ring + shell ψ field); returns the paths."""
render_structural_frame_pngs(dir::AbstractString, fr; kw...) =
    _with_cairomakie(_render_structural_frame_pngs_makie, dir, fr; kw...)
function _render_structural_frame_pngs_makie(dir::AbstractString, fr; prefix::AbstractString = "s")
    isdir(dir) || mkpath(dir)
    paths = String[]
    a, θ0 = fr.a, fr.θ0
    θr = range(θ0, 2π - θ0; length = 181)
    for i = 1:fr.nframes
        p = joinpath(dir, "$(prefix)_$(lpad(i, 3, '0')).png")
        fig = Figure(size = (720, 380); fontsize = 11)
        ax1 = Axis(
            fig[1, 1];
            aspect = DataAspect(),
            title = "mode $(fr.index): cross-section at z = $(round(fr.z_cut; digits=2)) m",
        )
        lines!(ax1, a .* sin.(θr), -a .* cos.(θr); color = (:gray, 0.6), linestyle = :dash)
        lines!(ax1, [-a * sin(θ0), a * sin(θ0)], fill(-a * cos(θ0), 2); color = (:gray, 0.6), linestyle = :dash)
        xr, yr, xf, yf = fr.ring[i]
        lines!(ax1, xr, yr; color = :steelblue, linewidth = 2.5)
        lines!(ax1, xf, yf; color = :firebrick, linewidth = 2.5)
        lim = 1.25a
        limits!(ax1, -lim, lim, -lim, lim)
        ax2 = Axis(fig[1, 2]; xlabel = "z (m)", ylabel = "θ (deg)", title = "shell ψ  frame $i/$(fr.nframes)")
        heatmap!(ax2, fr.z, fr.theta_deg, fr.fields[i]'; colormap = :balance, colorrange = (-fr.clim, fr.clim))
        Label(
            fig[2, :],
            "display only — Table D-1 shape, f = $(round(fr.f_Hz; digits=2)) Hz; deformation exaggerated";
            tellwidth = false,
            fontsize = 10,
        )
        save(p, fig)
        push!(paths, abspath(p))
    end
    return paths
end

"""Render structural shell/floor ψ to a PNG (display only)."""
render_structural_mode_png(path::AbstractString, disp) = _with_cairomakie(_render_structural_mode_png_makie, path, disp)
function _render_structural_mode_png_makie(path::AbstractString, disp)
    fig = Figure(size = (720, 420); fontsize = 12)
    ax1 = Axis(fig[1, 1]; xlabel = "z (m)", ylabel = "θ (deg)", title = "shell ψ (Eqs. 46–47) mode $(disp.index)")
    heatmap!(ax1, disp.z, disp.theta_deg, disp.shell_ψ'; colormap = :balance)
    ax2 = Axis(fig[1, 2]; xlabel = "z (m)", ylabel = "x floor (m)", title = "floor ψ (Eqs. 48–49)")
    heatmap!(ax2, disp.z, disp.x_floor, disp.floor_ψ'; colormap = :balance)
    Label(
        fig[2, :],
        "display only — Table D-1 shapes; f=$(round(disp.f_Hz; digits=2)) Hz";
        tellwidth = false,
        fontsize = 11,
    )
    dir = dirname(abspath(path))
    isdir(dir) || mkpath(dir)
    save(path, fig)
    return abspath(path)
end

"""Script of the 3D mode viewer (2026-12-18; a 2D window from Phase 151 before): GLMakie, rotate / zoom / pan."""
mode_window_script() = normpath(joinpath(@__DIR__, "..", "scripts", "run", "cabin_mode_window.jl"))

"""The command that opens cabin mode `mode` (axial order `q`) in its own window, in a separate Julia process so the GUI
does not wait on it."""
mode_window_cmd(
    mode::Integer,
    q::Integer = 0,
    r::Integer = 1,
) = `$(Base.julia_cmd()) --project=$(normpath(joinpath(@__DIR__, ".."))) $(mode_window_script()) $(mode) $(q) $(r)`

"""Open cabin mode `mode` in its own window (display only). The process's output goes to `log` (by default
`mode_window.log` in the mode cache), so a failure to open a window (no OpenGL, for example) is on record (code review
2026-11-12). Returns the started process."""
open_mode_window(
    mode::Integer,
    q::Integer = 0,
    r::Integer = 1;
    log::AbstractString = joinpath(mode_animation_cache_dir(), "mode_window.log"),
) = run(pipeline(mode_window_cmd(mode, q, r); stdout = log, stderr = log); wait = false)

"""Cache directory for Cabin modes panel PNGs/GIFs (not under validation figure paths)."""
function mode_animation_cache_dir()
    d = joinpath(@__DIR__, "..", "gui", "cache", "mode_anim")
    isdir(d) || mkpath(d)
    return abspath(d)
end

"""
CYL2D result for the Cabin modes panel: fixed CR3813_CABIN_MODES_VS_TABLEC1 inputs (θ0, NY, c0).
"""
function cyl2d_c1_for_display(; n_modes::Int = 20)
    inp = CYL2D_C1_DISPLAY_INPUTS
    return cyl2d_modes(inp.theta0_deg; n_modes = n_modes, NY = inp.NY, c0 = inp.c0)
end

# --- 3D mode shapes (author 2026-12-18: "i would like 3d similar to how nastran does their animations and i can scroll
# and move the view around"). Display only: the shapes are the ones above (CYL2D nodes; Table D-1 ψ), evaluated on a
# 3D mesh of the cabin. No criterion, no verdict. ----------------------------------------------------------------------

"""
    _phi_point(nodes, xu, yu) -> Float64

The CYL2D node field at one point of the unit-radius section (x across, y up, the centre at the origin): bilinear
between the four surrounding nodes, else the nearest node inside the cabin within two cells (a point on the wall lies
between nodes, some outside). NaN outside the cabin. Drawing only; node values unchanged.
"""
function _phi_point(nodes, xu::Real, yu::Real)
    (xu^2 + yu^2 > 1 + 1e-9 || yu < nodes.yfloor - 1e-9) && return NaN
    h = nodes.h
    mf, nf = xu / h, (yu - nodes.yfloor) / h
    m0, n0 = floor(Int, mf), floor(Int, nf)
    at(m, n) = begin
        (abs(m) > nodes.Mmax || n < 0 || n > nodes.ns[end]) && return NaN
        ix, iy = m + nodes.Mmax + 1, n + 1
        nodes.mask[ix, iy] ? nodes.φ[ix, iy] : NaN
    end
    v = (at(m0, n0), at(m0 + 1, n0), at(m0, n0 + 1), at(m0 + 1, n0 + 1))
    if !any(isnan, v)
        tx, ty = mf - m0, nf - n0
        return (1 - tx) * (1 - ty) * v[1] + tx * (1 - ty) * v[2] + (1 - tx) * ty * v[3] + tx * ty * v[4]
    end
    best, bd = NaN, Inf
    for m = (m0-1):(m0+2), n = (n0-1):(n0+2)
        w = at(m, n)
        isnan(w) && continue
        d = (mf - m)^2 + (nf - n)^2
        d < bd && ((best, bd) = (w, d))
    end
    return best
end

"""
The cabin section's outline as one closed curve on the unit radius, from the floor's right end round the wall to its
left end and back along the floor: `n` points (x, y). Used to mesh the end caps as a fan from an inside point.
"""
function _section_outline(θ0::Float64, n::Int)
    nw = max(8, round(Int, n * (2π - 2θ0) / (2π - 2θ0 + 2sin(θ0))))
    nf = max(2, n - nw)
    θw = range(θ0, 2π - θ0; length = nw)
    wall = [(sin(θ), -cos(θ)) for θ in θw]
    xf = range(-sin(θ0), sin(θ0); length = nf + 1)[2:end]          # the floor, left to right, back to the start
    floor = [(x, -cos(θ0)) for x in xf]
    return vcat(wall, floor)
end

"""
    cabin_mode_3d(res, mode; q=0, L=test_article_length(), a=0.508, nx=48, nθ=96, nr=14) -> NamedTuple

Cabin acoustic mode `mode` (0–19) of `res` with axial order `q` on a 3D mesh of the cabin, at size a × L: pressure
p(x, y, z) = φ(y/a, z/a) cos(qπx/L) (Eq. C.9) on the wall, the floor and both end caps. Each surface is
`(X, Y, Z, P)` (matrices), x along the cabin, y across, z up. `f_Hz` is the 3D frequency (`cabin_frequency_3d`,
c0 of the display inputs). Display only.
"""
function cabin_mode_3d(
    res::Cyl2DResult,
    mode::Integer;
    q::Integer = 0,
    L::Real = test_article_length(),
    a::Real = 0.508,
    nx::Int = 48,
    nθ::Int = 96,
    nr::Int = 14,
)
    (0 ≤ mode ≤ 19) || error("mode must be 0–19, got $mode")
    q ≥ 0 || error("q must be ≥ 0, got $q")
    m = res.modes[mode+1]
    nodes = _full_section_nodes(res, m)
    θ0 = deg2rad(res.theta0_deg)
    L, a = float(L), float(a)
    xs = collect(range(0, L; length = nx))
    ax = axial_factor(Int(q), L).(xs)
    # wall: θ from the bottom centreline, (y, z) = a (sin θ, −cos θ)
    θs = collect(range(θ0, 2π - θ0; length = nθ))
    φw = [_phi_point(nodes, sin(θ), -cos(θ)) for θ in θs]
    wall = (
        X = [x for x in xs, θ in θs],
        Y = [a * sin(θ) for x in xs, θ in θs],
        Z = [-a * cos(θ) for x in xs, θ in θs],
        P = [c * p for c in ax, p in φw],
    )
    # floor: z = −a cos θ0, y across
    ys = collect(range(-sin(θ0), sin(θ0); length = max(8, nθ ÷ 3)))
    φf = [_phi_point(nodes, y, -cos(θ0)) for y in ys]
    floor = (
        X = [x for x in xs, y in ys],
        Y = [a * y for x in xs, y in ys],
        Z = [-a * cos(θ0) for x in xs, y in ys],
        P = [c * p for c in ax, p in φf],
    )
    # end caps: a fan from an inside point to the outline
    ol = _section_outline(θ0, nθ)
    cx, cy = 0.0, (1 - cos(θ0)) / 2                                # midway between the floor and the crown
    us = range(0, 1; length = nr)
    pts = [(cx + u * (p[1] - cx), cy + u * (p[2] - cy)) for u in us, p in ol]
    φc = [_phi_point(nodes, p[1], p[2]) for p in pts]
    cap(x, c) = (X = fill(x, size(pts)), Y = [a * p[1] for p in pts], Z = [a * p[2] for p in pts], P = c .* φc)
    surfaces = (; wall, floor, cap0 = cap(0.0, ax[1]), capL = cap(L, ax[end]))
    peak = maximum(s -> maximum(abs, filter(!isnan, vec(s.P)); init = 0.0), surfaces)
    return (;
        surfaces,
        clim = peak > 0 ? peak : 1.0,
        mode = Int(mode),
        q = Int(q),
        L,
        a,
        theta0_deg = res.theta0_deg,
        f_Hz = cabin_frequency_3d(m, a, L, Int(q); c0 = res.c0),
        symmetric = m.symmetric,
        note = "display only: the CYL2D mode times cos(qπx/L) (Eq. C.9) on the cabin's wall, floor and end caps",
    )
end

"""
    structural_mode_3d(st, fuse; nx=48, nθ=96, nf=24) -> NamedTuple

Structural mode `st` on a 3D mesh of the fuselage: the shell's normal displacement ψ (Eqs. 46–47, Table D-1) on the
wall and the floor's (Eqs. 48–49). `wall` and `floor` hold the undeformed `(X, Y, Z)`, the displacement ψ and the unit
direction it acts in `(dY, dZ)` (radial on the wall, vertical on the floor), so a frame is X, Y + s·c·ψ·dY,
Z + s·c·ψ·dZ. `peak` is the largest |ψ|. Display only.
"""
function structural_mode_3d(st::StructuralMode, fuse::FuselageGeometry; nx::Int = 48, nθ::Int = 96, nf::Int = 24)
    L, a = fuse.L, fuse.a
    θ0 = deg2rad(fuse.theta0_deg)
    Lp = 2a * sin(θ0)
    xs = collect(range(0, L; length = nx))
    θs = collect(range(θ0, 2π - θ0; length = nθ))
    wall = (
        X = [x for x in xs, θ in θs],
        Y = [a * sin(θ) for x in xs, θ in θs],
        Z = [-a * cos(θ) for x in xs, θ in θs],
        ψ = [structural_shell_psi(st, x, rad2deg(θ), L) for x in xs, θ in θs],
        dY = [sin(θ) for x in xs, θ in θs],
        dZ = [-cos(θ) for x in xs, θ in θs],
    )
    ys = collect(range(-Lp / 2, Lp / 2; length = nf))
    floor = (
        X = [x for x in xs, y in ys],
        Y = [y for x in xs, y in ys],
        Z = [-a * cos(θ0) for x in xs, y in ys],
        ψ = [structural_floor_psi(st, x, y, L, Lp) for x in xs, y in ys],
        dY = zeros(nx, nf),
        dZ = ones(nx, nf),
    )
    shell_peak, floor_peak = maximum(abs, wall.ψ; init = 0.0), maximum(abs, floor.ψ; init = 0.0)
    peak = max(shell_peak, floor_peak, 1e-12)
    return (;
        wall,
        floor,
        peak,
        shell_peak,
        floor_peak,
        part = _moving_part(shell_peak, floor_peak),
        index = st.index,
        f_Hz = st.f_Hz,
        symmetric = st.symmetric,
        L,
        a,
        theta0_deg = fuse.theta0_deg,
        note = "display only: Table D-1 shape on the shell and floor; displacement exaggerated",
    )
end

"""
Which part of the fuselage a structural mode moves, from the peaks of its shell and floor ψ (Table D-1 shapes share
one scale, CR-3813 p. D-10): "mostly floor" or "mostly shell" when one peak is under a third of the other, else
"shell and floor". Most low modes of NASA's test article are floor modes (Fig. D-2, mode 1: floor 1.0, shell 0.1).
"""
_moving_part(shell_peak::Real, floor_peak::Real) =
    shell_peak < floor_peak / 3 ? "mostly floor" : floor_peak < shell_peak / 3 ? "mostly shell" : "shell and floor"

"""Positions of a deformed surface at phase factor `c` with peak displacement `amp`·a (display only)."""
_deformed(s, c::Real, scale::Real) = (s.X, s.Y .+ scale * c .* s.ψ .* s.dY, s.Z .+ scale * c .* s.ψ .* s.dZ)

const _FRINGE = :turbo   # a rainbow fringe, as Nastran / Patran show results

"""
    render_mode3d_frame_pngs(dir, m3, s3; nframes=24, amp=0.3, azimuth=-0.6π, elevation=0.18π) -> (cabin, wall)

The Cabin modes tab's frames in 3D, from one fixed view: the cabin mode `m3` (`cabin_mode_3d`) coloured by pressure,
and the structural mode `s3` (`structural_mode_3d`) deformed by ψ cos(2πk/n) with peak displacement `amp`·a and
coloured by |displacement| over the undeformed outline. Returns the two lists of PNG paths. Display only.
"""
render_mode3d_frame_pngs(dir::AbstractString, m3, s3; kw...) =
    _with_cairomakie(_render_mode3d_frame_pngs_makie, dir, m3, s3; kw...)
function _render_mode3d_frame_pngs_makie(
    dir::AbstractString,
    m3,
    s3;
    nframes::Int = 24,
    amp::Real = 0.3,
    azimuth::Real = -0.6π,
    elevation::Real = 0.18π,
)
    isdir(dir) || mkpath(dir)
    cabin, wallp = String[], String[]
    scale = amp * s3.a / s3.peak
    lim = 1.25 * max(m3.a, s3.a)
    for k = 0:(nframes-1)
        c = cos(2π * k / nframes)
        # the cabin mode: every boundary surface coloured by p, the near half of the wall left out to see inside
        fig = Figure(size = (640, 480); fontsize = 11)
        ax = Axis3(
            fig[1, 1];
            aspect = :data,
            azimuth,
            elevation,
            xlabel = "x (m)",
            ylabel = "y (m)",
            zlabel = "z (m)",
            title = "Cabin mode $(m3.mode), q = $(m3.q): $(round(m3.f_Hz; digits=1)) Hz  ($(k+1)/$(nframes))",
        )
        for (name, s) in pairs(m3.surfaces)
            X, Y, Z, P = s.X, s.Y, s.Z, s.P
            if name === :wall   # the half nearer the viewer (y < 0) is not drawn, so the floor and caps show
                keep = [j for j = 1:size(Y, 2) if Y[1, j] ≥ -1e-9]
                X, Y, Z, P = X[:, keep], Y[:, keep], Z[:, keep], P[:, keep]
            end
            surface!(
                ax,
                X,
                Y,
                Z;
                color = c .* P,
                colormap = _FRINGE,
                colorrange = (-m3.clim, m3.clim),
                shading = NoShading,
            )
        end
        limits!(ax, (0, m3.L), (-lim, lim), (-lim, lim))
        Colorbar(fig[1, 2]; colormap = _FRINGE, limits = (-m3.clim, m3.clim), label = "pressure (relative)")
        p = joinpath(dir, "c3d_$(lpad(k + 1, 3, '0')).png")
        save(p, fig)
        push!(cabin, abspath(p))
        # the structural mode: the deformed shell and floor over the undeformed outline
        fig = Figure(size = (640, 480); fontsize = 11)
        ax = Axis3(
            fig[1, 1];
            aspect = :data,
            azimuth,
            elevation,
            xlabel = "x (m)",
            ylabel = "y (m)",
            zlabel = "z (m)",
            title = "Wall mode $(s3.index): $(round(s3.f_Hz; digits=1)) Hz, $(s3.part)  ($(k+1)/$(nframes))\n" *
                    "peak |ψ|: shell $(round(s3.shell_peak; digits=2)), floor $(round(s3.floor_peak; digits=2))",
        )
        for s in (s3.wall, s3.floor)
            wireframe!(ax, s.X[1:4:end, 1:4:end], s.Y[1:4:end, 1:4:end], s.Z[1:4:end, 1:4:end]; color = (:gray, 0.35))
            X, Y, Z = _deformed(s, c, scale)
            surface!(ax, X, Y, Z; color = abs.(c .* s.ψ ./ s3.peak), colormap = _FRINGE, colorrange = (0, 1))
        end
        # the box holds the deformed shell: its crown reaches (1 + amp)·a where the shell moves most (review 2026-12-19)
        limw = max(lim, 1.05 * (1 + amp) * s3.a)
        limits!(ax, (0, s3.L), (-limw, limw), (-limw, limw))
        Colorbar(fig[1, 2]; colormap = _FRINGE, limits = (0, 1), label = "|displacement| / peak")
        p = joinpath(dir, "s3d_$(lpad(k + 1, 3, '0')).png")
        save(p, fig)
        push!(wallp, abspath(p))
    end
    return (cabin = cabin, wall = wallp)
end
