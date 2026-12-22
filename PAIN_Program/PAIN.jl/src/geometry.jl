# Test-article cylinder length [m]. I-22 decision 2026-10-22: default is 1.83 m (72 in.)
# from App. D body / App. E / validation report. Table D-1 title prints 1.803 m (71 in.)
# — read as a caption typo (see digitized_table_D1.csv header / data/SOURCES.md). Override
# `TEST_ARTICLE_L` remains for sensitivity; no length is selected from any error.
const TEST_ARTICLE_L_DEFAULT = 1.83
const TEST_ARTICLE_L = Ref(TEST_ARTICLE_L_DEFAULT)
const _TEST_ARTICLE_L_OVERRIDE = Ref(false)

"""Current test-article length [m] (default 1.83)."""
test_article_length() = TEST_ARTICLE_L[]

"""True when `set_test_article_length!` has been called and not yet reset."""
test_article_length_overridden() = _TEST_ARTICLE_L_OVERRIDE[]

"""Set the test-article length override. Restore with `reset_test_article_length!`."""
function set_test_article_length!(L::Real)
    TEST_ARTICLE_L[] = float(L)
    _TEST_ARTICLE_L_OVERRIDE[] = true
    return TEST_ARTICLE_L[]
end

"""Restore the default test-article length (1.83 m) and clear the override flag."""
function reset_test_article_length!()
    TEST_ARTICLE_L[] = TEST_ARTICLE_L_DEFAULT
    _TEST_ARTICLE_L_OVERRIDE[] = false
    return TEST_ARTICLE_L[]
end

"""Run `f()` with test-article length `L`, restoring the prior value afterwards (even on error)."""
function with_test_article_length(f::Function, L::Real)
    old_L = TEST_ARTICLE_L[]
    old_set = _TEST_ARTICLE_L_OVERRIDE[]
    try
        set_test_article_length!(L)
        return f()
    finally
        TEST_ARTICLE_L[] = old_L
        _TEST_ARTICLE_L_OVERRIDE[] = old_set
    end
end

"""Fuselage cylinder + floor angle (User Manual / CR-3813 Fig. 1)."""
struct FuselageGeometry
    L::Float64          # cylinder length [m]
    a::Float64          # radius [m]
    theta0_deg::Float64 # floor angle θ₀ [deg]
end

"""
    floor_angle_deg(a; floor_width=nothing, floor_height=nothing) -> θ₀ [deg]

Floor angle θ₀ from the cabin cross-section (CR-3813 Fig. 1; θ from the bottom centreline to the floor–shell junction):
floor width w = 2a sin θ₀ (the chord the code uses, `Lp = 2a sin θ0`), floor height above the lowest point of the shell
h = a(1 − cos θ₀). Give one of the two. A floor above the axis (h > a) gives θ₀ > 90°, which needs `floor_height`.
"""
function floor_angle_deg(a::Real; floor_width = nothing, floor_height = nothing)
    (floor_width === nothing) == (floor_height === nothing) &&
        error("floor_angle_deg: give floor_width or floor_height")
    if floor_width !== nothing
        0 < floor_width ≤ 2a || error("floor_angle_deg: floor width $floor_width m outside (0, 2a = $(2a) m]")
        return asind(floor_width / (2a))
    end
    0 < floor_height < 2a || error("floor_angle_deg: floor height $floor_height m outside (0, 2a = $(2a) m)")
    return acosd(1 - floor_height / a)
end

"""
Floor angles PAIN's sources print, with each aircraft's radius: (a [m], θ₀ [deg], source). `auto_floor_angle` picks one;
it is a similar aircraft's value, not the analysed aircraft's own.
"""
const PRINTED_FLOOR_ANGLES = (
    (0.508, 56.6, "CR-3813 test article (User Manual MRPMOD deck)"),
    (0.84, 50.0, "CR-172428 App. C Merlin IVC"),
    (1.145, 62.6, "CR-172428 App. C small diameter"),
    (1.875, 73.7, "CR-172428 App. C narrow body"),
)

"""
    auto_floor_angle(a) -> (; theta0_deg, a_source, source)

θ₀ of the printed aircraft whose radius is nearest `a` (no interpolation): the GUI's 'auto' floor angle when no
cross-section of the analysed aircraft is at hand. A 2.5–2.7 m fuselage (Dash 8-400 class) gets the small-diameter
aircraft's 62.6°.
"""
function auto_floor_angle(a::Real)
    _, k = findmin(abs(r[1] - a) for r in PRINTED_FLOOR_ANGLES)
    r = PRINTED_FLOOR_ANGLES[k]
    return (; theta0_deg = r[2], a_source = r[1], source = r[3])
end

"""Propeller hub placement relative to fuselage (User Manual Fig. 2 / card 36)."""
struct PropellerPlacement
    r_p::Float64   # radial distance hub→fuselage axis [m]
    phi_p_deg::Float64  # angular position from bottom [deg]
    z_p::Float64   # axial hub position [m]
    # Manual card 36 cols 51–60: +1 = CCW in +z (Fig. 3, current default);
    # −1 = CW in +z. Flips azimuth sense of the skin grid (θ_ℓ = φ_p ± α) and
    # the blade-passage phase sign; does **not** mirror onto the lower quarter.
    rotation_direction::Int
    # inner constructor: the ±1 check also applies when every argument already has the field type
    # (found by the Phase 64 unit tests; the default constructor used to bypass it)
    function PropellerPlacement(r_p::Real, phi_p_deg::Real, z_p::Real, rotation_direction::Integer)
        rd = Int(rotation_direction)
        abs(rd) == 1 || error("PropellerPlacement: rotation_direction must be ±1 (Manual card 36), got $rd")
        return new(float(r_p), float(phi_p_deg), float(z_p), rd)
    end
end

PropellerPlacement(r_p::Real, phi_p_deg::Real, z_p::Real) = PropellerPlacement(r_p, phi_p_deg, z_p, 1)

"""
PAIN/ANOPP fuselage-skin grid (User Manual Fig. 3).

Default `k_max = 16`, `ell_max = 10` → 160 points.
`k_p` is the axial index where x₁ pierces the skin (line ℓ = 1). `step_deg` is the angle between lines (10°); the axial
step is a·step (πa/18). `GridSpec()` takes all four from `pain_settings()` (Phase 127).
"""
struct GridSpec
    k_max::Int
    ell_max::Int
    k_p::Int
    step_deg::Float64
end

GridSpec(k_max::Integer, ell_max::Integer, k_p::Integer) = GridSpec(k_max, ell_max, k_p, 10.0)

function GridSpec()
    s = pain_settings()
    return GridSpec(s.grid_k_max, s.grid_ell_max, s.grid_k_p, s.grid_step_deg)
end

"""180° / step: 18 for the User Manual's 10° grid (kept as a divisor so the default is the printed π/18 exactly)."""
grid_divisor(spec::GridSpec) = 180 / spec.step_deg

"""
    grid_points(fuse, prop, spec) -> Vector of NamedTuples

Return fuselage-skin grid points in a right-handed frame with cylinder
axis along z, θ = 0 at bottom centerline (CR-3813). z is the axial station from the forward end of the
cabin cylinder — the fuselage x (station) axis in aircraft body coordinates; z_p is the propeller-plane station.

ANOPP-style coordinates from User Manual §3:
  x₁ = (r_p − a) + a (1 − cos[(ℓ−1)π/18])
  x₂ = −a sin[(ℓ−1)π/18]
  x₃ = (π a / 18) (k_p − k),  z = z_p − x₃ (axial distance from the forward end; k < k_p forward of the propeller)

Line ℓ = 1 lies at the propeller azimuth. With `rotation_direction = +1` (Manual card 36,
Fig. 3): θ_ℓ = φ_p + (ℓ−1)π/18, ℓ increasing toward the top of the upper quarter.
With `rotation_direction = −1` (CW in +z): θ_ℓ = φ_p − (ℓ−1)π/18 and the ANOPP
circumferential coordinate x₂ flips sign — same upper-quarter grid, opposite azimuth
sense; not a lower-quarter mirror. `alpha_deg = (ℓ−1)·10°` is the unsigned angle from
line ℓ = 1 (falloff / GEXT); signed azimuth uses `rotation_direction`.
"""
function grid_points(fuse::FuselageGeometry, prop::PropellerPlacement, spec::GridSpec = GridSpec())
    a = fuse.a
    rp = prop.r_p
    zp = prop.z_p
    phi_p = deg2rad(prop.phi_p_deg)
    sense = prop.rotation_direction   # ±1
    pts = NamedTuple{
        (:k, :ell, :x1, :x2, :x3, :theta_deg, :alpha_deg, :z),
        Tuple{Int,Int,Float64,Float64,Float64,Float64,Float64,Float64},
    }[]
    nd = grid_divisor(spec)
    for k = 1:spec.k_max
        for ell = 1:spec.ell_max
            alpha = (ell - 1) * π / nd
            x1 = (rp - a) + a * (1 - cos(alpha))
            x2 = -sense * a * sin(alpha)
            x3 = (π * a / nd) * (spec.k_p - k)
            # θ from bottom centerline; ℓ = 1 at φ_p; sense flips azimuth of ℓ > 1
            theta = phi_p + sense * alpha
            z = zp - x3          # User Manual pp. 8–9 / CR-3813 p. E-8: z_k = z_p − x₃ (z from the forward end; Phase 65)
            push!(pts, (; k, ell, x1, x2, x3, theta_deg = rad2deg(theta), alpha_deg = rad2deg(alpha), z))
        end
    end
    # User Manual p. 9: "(πa/18)·[k_p − 1] cannot exceed z_p" — every grid station should lie on the cylinder.
    # A warning, not an error, because the aircraft working example (a = 1.32 m, assumed L = 1.83 m) does not
    # fit (open item, plan Q45); the stations off the cylinder are counted so the run says so.
    n_off = count(p -> p.z < -1e-9 || p.z > fuse.L + 1e-9, pts)
    n_off > 0 &&
        @warn "grid_points: $n_off of $(length(pts)) grid points lie off the cylinder 0 ≤ z ≤ L = $(fuse.L) m " *
              "(z from $(round(minimum(p.z for p in pts); digits=3)) to $(round(maximum(p.z for p in pts); digits=3)) m); " *
              "the User Manual (p. 9) needs (πa/18)(k_p − 1) ≤ z_p and the aft stations within L"
    return pts
end

"""
The rise in dB the skin outside the grid may add, by the estimate of `grid_coverage`, before a run warns: 0.5 dB, the
step of Phase 131's convergence rule for the grid (2026-11-05). This recreation's rule for ISSUE-053 (option 2), fixed
2026-12-16 before any run of the check.
"""
const GRID_EDGE_RISE_DB = 0.5

"""
    grid_coverage(fuse, prop, spec, amplitudes; rise_dB=GRID_EDGE_RISE_DB) -> NamedTuple

What the skin grid covers, and an estimate of what the skin outside it could add (ISSUE-053, option 2). PAIN sums the
force on each mode (Eq. 42) over the grid only, so skin outside it carries no pressure.

Reported:
- `z_lo`, `z_hi`, `covered_m`, `L`: the axial extent of the grid's cells (stations ± half a step), inside 0…L;
- `arc_deg`: from the propeller's line (ℓ = 1) round to the last line, at most 180° (90° for 10 lines);
- `edges`: each open edge, one with skin beyond it: forward (k = 1) and aft (k = k_max) unless the grid reaches that
  end of the cabin, and the last line (ℓ = ℓ_max) unless it is at 180°. For each: `level_dB[H]`, the edge's largest
  amplitude against the grid's largest, and `area_m2`, the skin beyond it (the uncovered length times the grid's width
  for the ends; the uncovered arc times the grid's length for the last line);
- `rise_dB[H]`: per tone, 10 log10(1 + Σ_edges ⟨A²⟩_edge · area / Σ_grid A² ΔA): the rise in mean-square pressure if
  the field stayed at each edge's mean level over the skin beyond it. A field that keeps falling adds less, so this is
  an upper estimate;
- `warn`: some tone's `rise_dB` is at least `rise_dB` (the keyword); `message` says what was covered and the result.
`amplitudes` is the field the modes are driven by, [k, ℓ, H].
"""
function grid_coverage(
    fuse::FuselageGeometry,
    prop::PropellerPlacement,
    spec::GridSpec,
    amplitudes::AbstractArray{<:Real,3};
    rise_dB::Real = GRID_EDGE_RISE_DB,
)
    nk, nl, nH = size(amplitudes)
    spec = GridSpec(nk, nl, spec.k_p, spec.step_deg)   # the field's own size (the e11 field is always 10 lines)
    dz = π * fuse.a / grid_divisor(spec)           # axial step; the step round the skin, a·step, is the same length
    z(k) = prop.z_p - dz * (spec.k_p - k)
    z_lo, z_hi = max(0.0, z(1) - dz / 2), min(fuse.L, z(spec.k_max) + dz / 2)
    arc = min(180.0, (spec.ell_max - 1) * spec.step_deg)
    width = spec.ell_max * dz                      # the grid's cells round the skin
    ΔA = dz^2
    peak = [maximum(@view amplitudes[:, :, H]) for H = 1:nH]
    total = [sum(abs2, @view amplitudes[:, :, H]) * ΔA for H = 1:nH]
    edges = NamedTuple{(:name, :level_dB, :area_m2, :ms),Tuple{String,Vector{Float64},Float64,Vector{Float64}}}[]
    function edge!(name, sel, area)
        area > 1e-9 || return
        lv = [peak[H] > 0 ? 20log10(max(maximum(sel(H)), floatmin()) / peak[H]) : -Inf for H = 1:nH]
        push!(edges, (; name, level_dB = lv, area_m2 = area, ms = [sum(abs2, sel(H)) / length(sel(H)) for H = 1:nH]))
    end
    edge!("forward (k = 1)", H -> @view(amplitudes[1, :, H]), (z(1) - dz / 2) * width)
    edge!("aft (k = $(spec.k_max))", H -> @view(amplitudes[end, :, H]), (fuse.L - z(spec.k_max) - dz / 2) * width)
    edge!(
        "last line (ℓ = $(spec.ell_max), $(round(Int, arc))°)",
        H -> @view(amplitudes[:, end, H]),
        deg2rad(180.0 - (spec.ell_max - 1) * spec.step_deg - spec.step_deg / 2) * fuse.a * (z_hi - z_lo),
    )
    rise = [
        total[H] > 0 ? 10log10(1 + sum((e.ms[H] * e.area_m2 for e in edges); init = 0.0) / total[H]) : 0.0 for H = 1:nH
    ]
    warn = any(≥(rise_dB), rise)
    head =
        "Skin grid $(spec.k_max) × $(spec.ell_max): $(round(z_hi - z_lo; digits=2)) m of the $(round(fuse.L; digits=2)) m " *
        "cabin (z $(round(z_lo; digits=2))–$(round(z_hi; digits=2)) m) and $(round(Int, arc))° round from the propeller's line"
    msg = if isempty(edges)
        head * "; no open edge."
    else
        H = argmax(rise)
        e = argmax(e -> e.ms[H] * e.area_m2, edges)
        what =
            "the skin outside it could add up to $(round(rise[H]; digits=2)) dB to tone H$H if the pressure stayed at " *
            "the edges' level (most from the $(e.name) edge, $(round(e.level_dB[H]; digits=1)) dB from the peak)"
        warn ?
        head *
        "; " *
        what *
        ", at least $(rise_dB) dB: pressure outside the grid may matter. Extend it at the same " *
        "spacing (settings grid_k_max, grid_k_p, grid_ell_max) until the result stops changing, or turn on " *
        "\"Grow the grid until covered\" (grid_auto_grow) (ISSUE-053)." :
        head * "; " * what * ", less than $(rise_dB) dB."
    end
    return (;
        z_lo,
        z_hi,
        covered_m = z_hi - z_lo,
        L = fuse.L,
        arc_deg = arc,
        edges = [(; name = e.name, level_dB = e.level_dB, area_m2 = e.area_m2) for e in edges],
        rise_dB = rise,
        limit_dB = Float64(rise_dB),
        warn,
        message = msg,
    )
end

"""
    incidence_angle_deg(fuse, prop, theta_deg, z) -> γ [deg]

Incidence angle γ between the surface→hub direction (the direction the wave arrives
from) and the local outward normal (CR-3813 §3.4 / Fig. 2): γ = 0 for normal incidence.
The hub lies outside the skin (r_p > a).
"""
function incidence_angle_deg(fuse::FuselageGeometry, prop::PropellerPlacement, theta_deg::Float64, z::Float64)
    a = fuse.a
    θ = deg2rad(theta_deg)
    ϕ = deg2rad(prop.phi_p_deg)
    # Hub position in fuselage frame (θ=0 bottom)
    xh = prop.r_p * cos(ϕ)
    yh = prop.r_p * sin(ϕ)
    zh = prop.z_p
    # Surface point
    xs = a * cos(θ)
    ys = a * sin(θ)
    zs = z
    # Outward normal on cylinder
    nx, ny, nz = cos(θ), sin(θ), 0.0
    # Surface → hub (hub is outside the skin, so this points along the outward normal at γ = 0)
    rx, ry, rz = xh - xs, yh - ys, zh - zs
    rnorm = hypot(rx, ry, rz)
    rnorm == 0 && return 0.0
    cosγ = clamp((rx * nx + ry * ny + rz * nz) / rnorm, -1.0, 1.0)
    return rad2deg(acos(cosγ))
end
