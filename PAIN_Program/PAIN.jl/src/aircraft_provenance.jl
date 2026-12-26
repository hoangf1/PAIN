# Phase 29b/29c — aircraft-path NASA-default guard and provenance tags.
# Phase 30 — parametric cabin blocks (`cabin_blocks=:parametric|:surrogate`).
# Aircraft runs only (`source=:aircraft` / `aircraft_json=…`). Validation / :e11 /
# :synthetic paths do not call this and stay bit-identical unless the caller
# explicitly sets `cabin_blocks` (30d regression).

const PROVENANCE_TAGS = ("measured", "assumed", "nasa_default")

"""NASA test-article numeric defaults from VALIDATION_GUIDELINE §2.10 (29a audit)."""
const NASA_DEFAULTS = (
    a_m = 0.508,
    theta0_deg = 56.6,
    r_p_m = 0.965,           # a + 0.457 User Manual grid
    phi_p_deg = 90.0,
    z_p_m = 0.662,
    η_n_bare = 0.05,         # aircraft register default (register g)
    C_struc = 3.0,
    NY = 0,                  # 0: the printed grid NK = 7(1 + cos θ0) (CR-165869 p. 60; Phase 140); 10 at 56.6°
    c0_mps = 340.0,
    rho_kg_m3 = 1.225,
    bb_j2_scale = 0.5,
    bb_alpha = 2.0,
    d_m = 0.0,
    rotation_direction = 1,
    spbl_anchor_H = 3,
    η_lining_phase3 = 0.5,   # Phase III test article (register f)
    # App. D / MRP geometry (30c) — missing → NASA article, flagged by 29b
    t_skin_m = MRP_T_SKIN,
    t_floor_m = MRP_T_SKIN,
    A_stringer_m2 = MRP_A_STRINGER,
    d_stringer_m = MRP_D_STRINGER,
    I_stringer_m4 = MRP_I_STRINGER,
    A_frame_m2 = MRP_A_FRAME,
    ell_frame_m = MRP_ELL_FRAME,
    I_frame_m4 = MRP_I_FRAME,
    A_floor_beam_m2 = MRP_A_FLOOR_BEAM,
    I_floor_beam_m4 = MRP_I_FLOOR_BEAM,
    E_Pa = MRP_E_2024,
    nu = MRP_NU_2024,
    rho_struc_kg_m3 = MRP_RHO_2024,
)

# App. D JSON key → (canonical provenance name, NASA default). Looked up under cabin / cabin.skin / …
const APPD_INPUT_SPECS = (
    (name = "t_skin_m", keys = (:t_skin_m, :t_skin), nasa = () -> NASA_DEFAULTS.t_skin_m),
    (name = "t_floor_m", keys = (:t_floor_m, :t_floor), nasa = () -> NASA_DEFAULTS.t_floor_m),
    (name = "A_stringer_m2", keys = (:A_stringer_m2, :A_stringer), nasa = () -> NASA_DEFAULTS.A_stringer_m2),
    (name = "d_stringer_m", keys = (:d_stringer_m, :d_stringer), nasa = () -> NASA_DEFAULTS.d_stringer_m),
    (name = "I_stringer_m4", keys = (:I_stringer_m4, :I_stringer), nasa = () -> NASA_DEFAULTS.I_stringer_m4),
    (name = "A_frame_m2", keys = (:A_frame_m2, :A_frame), nasa = () -> NASA_DEFAULTS.A_frame_m2),
    (name = "ell_frame_m", keys = (:ell_frame_m, :ell_frame), nasa = () -> NASA_DEFAULTS.ell_frame_m),
    (name = "I_frame_m4", keys = (:I_frame_m4, :I_frame), nasa = () -> NASA_DEFAULTS.I_frame_m4),
    (name = "A_floor_beam_m2", keys = (:A_floor_beam_m2, :A_floor_beam), nasa = () -> NASA_DEFAULTS.A_floor_beam_m2),
    (name = "I_floor_beam_m4", keys = (:I_floor_beam_m4, :I_floor_beam), nasa = () -> NASA_DEFAULTS.I_floor_beam_m4),
    (name = "E_Pa", keys = (:E_Pa, :E), nasa = () -> NASA_DEFAULTS.E_Pa),
    (name = "nu", keys = (:nu, :ν), nasa = () -> NASA_DEFAULTS.nu),
    (name = "rho_struc_kg_m3", keys = (:rho_struc_kg_m3, :rho_struc, :ρ), nasa = () -> NASA_DEFAULTS.rho_struc_kg_m3),
)

# PAIN's own MRP card values (User Manual cards 10-15, Phase 80): a new fuselage may be described as NASA described the
# test article (`appd_nasa_deck()`), with the smeared thickness and mass and the stiffener D′ given directly. All eight
# together select `AppDDeck`; E and ν come from `E_Pa`, `nu` (APPD_INPUT_SPECS). Read only when supplied.
const APPD_DECK_SPECS = (
    (name = "t_shell_card_m", keys = (:t_shell_card_m,), nasa = () -> appd_nasa_deck().t_shell),
    (name = "m_shell_kg_m2", keys = (:m_shell_kg_m2,), nasa = () -> appd_nasa_deck().m_shell),
    (name = "Dp_stringers_Nm", keys = (:Dp_stringers_Nm,), nasa = () -> appd_nasa_deck().Dp_stringers),
    (name = "Dp_frames_Nm", keys = (:Dp_frames_Nm,), nasa = () -> appd_nasa_deck().Dp_frames),
    (name = "t_floor_card_m", keys = (:t_floor_card_m,), nasa = () -> appd_nasa_deck().t_floor),
    (name = "m_floor_kg_m2", keys = (:m_floor_kg_m2,), nasa = () -> appd_nasa_deck().m_floor),
    (name = "Dp_floor_beams_Nm", keys = (:Dp_floor_beams_Nm,), nasa = () -> appd_nasa_deck().Dp_floor_beams),
    (name = "Dp_floor_supports_Nm", keys = (:Dp_floor_supports_Nm,), nasa = () -> appd_nasa_deck().Dp_floor_supports),
)

"""Smeared Phase III wall mass from `MRP_*` (same formula as `PainInputs`)."""
nasa_default_m_wall() = MRP_RHO_2024 * (MRP_T_SKIN + MRP_A_STRINGER / MRP_D_STRINGER + MRP_A_FRAME / MRP_ELL_FRAME)

nasa_default_L() = test_article_length()

"""
    parse_tagged_value(raw; name) -> (value, tag_or_nothing)

Plain number → `(v, nothing)` (tag assigned later). Object `{"value":v,"tag":…}` →
validated tag. Unknown tag → clear error.
"""
function parse_tagged_value(raw; name::AbstractString = "input")
    if raw isa Number
        return (float(raw), nothing)
    end
    has_value = false
    has_tag = false
    v = nothing
    tag = nothing
    try
        v = getproperty(raw, :value)
        has_value = true
    catch
    end
    if !has_value && raw isa AbstractDict
        if haskey(raw, "value")
            v = raw["value"]
            has_value = true
        elseif haskey(raw, :value)
            v = raw[:value]
            has_value = true
        end
    end
    try
        tag = getproperty(raw, :tag)
        has_tag = true
    catch
    end
    if !has_tag && raw isa AbstractDict
        if haskey(raw, "tag")
            tag = raw["tag"]
            has_tag = true
        elseif haskey(raw, :tag)
            tag = raw[:tag]
            has_tag = true
        end
    end
    if has_value && has_tag
        t = lowercase(String(tag))
        t in PROVENANCE_TAGS || error(
            "aircraft JSON: unknown provenance tag \"$tag\" for $name " *
            "(allowed: measured | assumed | nasa_default)",
        )
        return (float(v), t)
    end
    error("aircraft JSON: $name must be a number or {\"value\":…, \"tag\":\"measured|assumed|nasa_default\"}")
end

"""Resolve a plain-number deferred tag against a NASA default (29c)."""
function resolve_plain_tag(value::Real, nasa_default)
    if isapprox(float(value), float(nasa_default); atol = 0, rtol = 0)
        return "nasa_default"
    end
    return "assumed"
end

_prov_row(name::AbstractString, value, source::AbstractString) =
    (; name = String(name), value = value, source = String(source))

_input_row(name::AbstractString, value, tag::AbstractString) = (; name = String(name), value = value, tag = String(tag))

"""Look up a possibly-tagged numeric field on `obj` under any of `keys`."""
function _get_tagged(obj, keys::Tuple; name::AbstractString = "")
    obj === nothing && return nothing
    for k in keys
        v = nothing
        try
            v = getproperty(obj, k)
        catch
            v = nothing
        end
        if v === nothing && obj isa AbstractDict
            for kk in (k, String(k))
                haskey(obj, kk) || continue
                v = obj[kk]
                break
            end
        end
        v === nothing && continue
        return parse_tagged_value(v; name = isempty(name) ? String(k) : name)
    end
    return nothing
end

"""Read a plain (or `{value,tag}`) string/symbol field."""
function _get_tagged_symbol(obj, keys::Tuple; name::AbstractString = "", allowed = ())
    obj === nothing && return nothing
    for k in keys
        raw = _dict_get(obj, k, nothing)
        raw === nothing && continue
        tag = "assumed"
        val = raw
        if !(raw isa AbstractString || raw isa Symbol || raw isa Bool)
            val = _dict_get(raw, :value, nothing)
            t = _dict_get(raw, :tag, nothing)
            (val === nothing || t === nothing) &&
                error("aircraft JSON: $name must be a string or {\"value\":…, \"tag\":…}")
            tag = lowercase(String(t))
            tag in PROVENANCE_TAGS || error("aircraft JSON: unknown provenance tag \"$tag\" for $name")
        end
        if val isa Bool
            return (; value = val, tag)
        end
        s = Symbol(lowercase(String(val)))
        isempty(allowed) || s in allowed || error("aircraft JSON: $name must be one of $(join(allowed, "|")), got $s")
        return (; value = s, tag)
    end
    return nothing
end

"""
    apply_aircraft_cabin_json(cfg, kw) -> NamedTuple

Merge aircraft JSON `cabin` (and existing 38f fuselage/air/propeller_placement
card keys) into pipeline kwargs. Geometry `L`/`a`/`θ0`/`r_p` are taken only from
the `cabin` object so documentary `fuselage.L_m` in older examples does not change
pipeline numbers. Returns `(; kwargs, provenance_inputs, supplied_names)`.
"""
function apply_aircraft_cabin_json(cfg, kw)
    L = kw.L
    a = kw.a
    theta0_deg = kw.theta0_deg
    r_p = kw.r_p
    phi_p_deg = kw.phi_p_deg
    z_p = kw.z_p
    rotation_direction = kw.rotation_direction
    η_n_bare = kw.η_n_bare
    C_struc = kw.C_struc
    NY = kw.NY
    ρ0 = kw.ρ0
    c0 = kw.c0
    ρ_ext = kw.ρ_ext
    c_ext = kw.c_ext
    ρ_int = kw.ρ_int
    c_int = kw.c_int
    L_c = kw.L_c
    d = kw.d
    use_table_d1 = kw.use_table_d1
    structural_solver = kw.structural_solver
    m_wall = kw.m_wall
    bb_j2_scale = kw.bb_j2_scale
    bb_α = kw.bb_α
    broadband_model = kw.broadband_model
    spbl_anchor_H = kw.spbl_anchor_H
    q_max = kw.q_max
    allow_extrapolation = kw.allow_extrapolation
    bands = kw.bands
    η_r_band = kw.η_r_band
    η_n_band = kw.η_n_band
    trim = kw.trim
    cabin_blocks = kw.cabin_blocks
    sidewall_trim_stack = kw.sidewall_trim_stack
    end_trim_stack = kw.end_trim_stack
    mech = kw.mech
    appd_overrides = Dict{Symbol,Float64}()

    inputs = NamedTuple[]
    input_defaults = NamedTuple[]   # the documented defaults this project's trim takes (GitHub #8)
    supplied = Set{String}()

    function take!(name::String, parsed, apply!)
        parsed === nothing && return
        val, tag0 = parsed
        apply!(val)
        push!(supplied, name)
        nasa_ref = _nasa_ref_for(name)
        tag = tag0 === nothing ? (nasa_ref === nothing ? "assumed" : resolve_plain_tag(val, nasa_ref)) : tag0
        push!(inputs, _input_row(name, val, tag))
        return nothing
    end

    cabin = _dict_get(cfg, :cabin, nothing)
    fuse_j = _dict_get(cfg, :fuselage, nothing)
    air_j = _dict_get(cfg, :air, nothing)
    pp_j = _dict_get(cfg, :propeller_placement, nothing)

    # Geometry — only `cabin.*` (avoids re-binding documentary fuselage.L_m in older JSONs)
    take!("L_m", _get_tagged(cabin, (:L_m, :L); name = "L_m"), v -> (L = v))
    take!("a_m", _get_tagged(cabin, (:a_m, :a); name = "a_m"), v -> (a = v))
    take!("theta0_deg", _get_tagged(cabin, (:theta0_deg,); name = "theta0_deg"), v -> (theta0_deg = v))
    take!("r_p_m", _get_tagged(cabin, (:r_p_m, :r_p); name = "r_p_m"), v -> (r_p = v))
    take!("phi_p_deg", _get_tagged(cabin, (:phi_p_deg,); name = "phi_p_deg"), v -> (phi_p_deg = v))
    take!("z_p_m", _get_tagged(cabin, (:z_p_m, :z_p); name = "z_p_m"), v -> (z_p = v))
    # a value given where the run does not read it is named, never passed over in silence (GitHub #8); the run keeps
    # reading only `cabin.*`, so no result changes
    ignored = ignored_project_fields(cfg)
    isempty(ignored) || @warn "Project gives $(join(ignored, ", ")), which the run does not read: the cabin geometry " *
          "and the propeller's position come from cabin.* (or are listed as NASA defaults)"

    # Prefer first non-nothing parse (Julia `something` errors when all are nothing).
    _first(xs...) = (for x in xs
        x !== nothing && return x
    end; nothing)

    # Card 9 / 36 — cabin or existing fuselage / propeller_placement keys (38f)
    take!(
        "L_c_m",
        _first(_get_tagged(cabin, (:L_c_m, :L_c); name = "L_c_m"), _get_tagged(fuse_j, (:L_c_m,); name = "L_c_m")),
        v -> (L_c = v),
    )
    take!(
        "d_m",
        _first(_get_tagged(cabin, (:d_m, :d); name = "d_m"), _get_tagged(fuse_j, (:d_m,); name = "d_m")),
        v -> (d = v),
    )
    take!(
        "rotation_direction",
        _first(
            _get_tagged(cabin, (:rotation_direction,); name = "rotation_direction"),
            _get_tagged(pp_j, (:rotation_direction,); name = "rotation_direction"),
        ),
        v -> (rotation_direction = Int(round(v))),
    )

    # Air (card 2) — cabin or air (not operating_point: that feeds F1A only today)
    take!(
        "rho_kg_m3",
        _first(
            _get_tagged(cabin, (:rho_kg_m3, :ρ0, :rho0); name = "rho_kg_m3"),
            _get_tagged(air_j, (:rho_kg_m3, :rho0); name = "rho_kg_m3"),
        ),
        v -> (ρ0 = v),
    )
    take!(
        "c0_mps",
        _first(
            _get_tagged(cabin, (:c0_mps, :c0); name = "c0_mps"),
            _get_tagged(air_j, (:c0_mps, :c0); name = "c0_mps"),
        ),
        v -> (c0 = v),
    )
    take!(
        "rho_ext_kg_m3",
        _first(
            _get_tagged(cabin, (:rho_ext_kg_m3,); name = "rho_ext_kg_m3"),
            _get_tagged(air_j, (:rho_ext_kg_m3,); name = "rho_ext_kg_m3"),
        ),
        v -> (ρ_ext = v),
    )
    take!(
        "rho_int_kg_m3",
        _first(
            _get_tagged(cabin, (:rho_int_kg_m3,); name = "rho_int_kg_m3"),
            _get_tagged(air_j, (:rho_int_kg_m3,); name = "rho_int_kg_m3"),
        ),
        v -> (ρ_int = v),
    )
    take!(
        "c_ext_mps",
        _first(
            _get_tagged(cabin, (:c_ext_mps,); name = "c_ext_mps"),
            _get_tagged(air_j, (:c_ext_mps,); name = "c_ext_mps"),
        ),
        v -> (c_ext = v),
    )
    take!(
        "c_int_mps",
        _first(
            _get_tagged(cabin, (:c_int_mps,); name = "c_int_mps"),
            _get_tagged(air_j, (:c_int_mps,); name = "c_int_mps"),
        ),
        v -> (c_int = v),
    )
    # the outside and the cabin air come in pairs: one value without the other is an error; with neither, the side
    # takes the single air ρ0, c0 (PAIN card 2) and the run lists it (GitHub #8)
    for (side, ρs, cs, ρv, cv) in
        (("outside", "rho_ext_kg_m3", "c_ext_mps", ρ_ext, c_ext), ("cabin", "rho_int_kg_m3", "c_int_mps", ρ_int, c_int))
        if (ρv === nothing) != (cv === nothing)
            error(
                "cabin.$ρs and cabin.$cs go together: the project gives $(ρv === nothing ? cs : ρs) without " *
                "$(ρv === nothing ? ρs : cs)",
            )
        elseif ρv === nothing
            src = "the $side air takes the single air (PAIN card 2: rho_kg_m3, c0_mps)"
            push!(input_defaults, (name = "cabin.$ρs", value = float(ρ0), source = src))
            push!(input_defaults, (name = "cabin.$cs", value = float(c0), source = src))
        end
    end

    take!("eta_n_bare", _get_tagged(cabin, (:eta_n_bare, :η_n_bare); name = "eta_n_bare"), v -> (η_n_bare = v))
    take!("C_struc", _get_tagged(cabin, (:C_struc, :C); name = "C_struc"), v -> (C_struc = v))
    take!("m_wall_kg_m2", _get_tagged(cabin, (:m_wall_kg_m2, :m_wall); name = "m_wall_kg_m2"), v -> (m_wall = v))
    take!("NY", _get_tagged(cabin, (:NY, :ny); name = "NY"), v -> (NY = Int(round(v))))
    take!("bb_j2_scale", _get_tagged(cabin, (:bb_j2_scale,); name = "bb_j2_scale"), v -> (bb_j2_scale = v))
    take!("bb_alpha", _get_tagged(cabin, (:bb_alpha, :bb_α); name = "bb_alpha"), v -> (bb_α = v))
    take!(
        "spbl_anchor_H",
        _get_tagged(cabin, (:spbl_anchor_H,); name = "spbl_anchor_H"),
        v -> (spbl_anchor_H = Int(round(v))),
    )
    take!("q_max", _get_tagged(cabin, (:q_max,); name = "q_max"), v -> (q_max = Int(round(v))))

    sol = _get_tagged_symbol(
        cabin,
        (:structural_solver,);
        name = "structural_solver",
        allowed = (:table_d1, :ritz, :appd),
    )
    if sol !== nothing
        structural_solver = sol.value
        use_table_d1 = (structural_solver === :table_d1)
        push!(supplied, "structural_solver")
        push!(inputs, _input_row("structural_solver", String(structural_solver), sol.tag))
    else
        ut = cabin === nothing ? nothing : _dict_get(cabin, :use_table_d1, nothing)
        if ut !== nothing
            use_table_d1 = ut isa Bool ? ut : Bool(ut)
            structural_solver = use_table_d1 ? :table_d1 : :ritz
            push!(supplied, "structural_solver")
            push!(inputs, _input_row("structural_solver", String(structural_solver), "assumed"))
        end
    end

    bb = _get_tagged_symbol(cabin, (:broadband_model,); name = "broadband_model", allowed = (:surrogate, :eq19))
    if bb !== nothing
        broadband_model = bb.value
        push!(supplied, "broadband_model")
        push!(inputs, _input_row("broadband_model", String(broadband_model), bb.tag))
    end

    ae = cabin === nothing ? nothing : _dict_get(cabin, :allow_extrapolation, nothing)
    if ae !== nothing
        allow_extrapolation = ae isa Bool ? ae : Bool(ae)
        push!(supplied, "allow_extrapolation")
        push!(inputs, _input_row("allow_extrapolation", allow_extrapolation, "assumed"))
    end

    cb = _get_tagged_symbol(cabin, (:cabin_blocks,); name = "cabin_blocks", allowed = (:parametric, :surrogate, :auto))
    if cb !== nothing
        cabin_blocks = cb.value
        push!(supplied, "cabin_blocks")
        push!(inputs, _input_row("cabin_blocks", String(cabin_blocks), cb.tag))
    end

    # trim: :auto|:bare|:phase3, or a stack object (30a) under cabin.trim / cabin.trim_stack
    trim_raw = cabin === nothing ? nothing : _dict_get(cabin, :trim, nothing)
    trim_stack_raw = cabin === nothing ? nothing : _dict_get(cabin, :trim_stack, nothing)
    if _looks_like_trim_stack(trim_raw)
        parsed_trim = parse_aircraft_trim_json(trim_raw; cabin_a = a, cabin_L = L, cabin_theta0_deg = theta0_deg)
        sidewall_trim_stack = parsed_trim.sidewall
        end_trim_stack = parsed_trim.ends
        mech = parsed_trim.mech
        trim = :custom
        push!(supplied, "trim")
        push!(inputs, _input_row("trim", "user_stack", parsed_trim.tag))
        for row in parsed_trim.input_rows
            push!(inputs, row)
            push!(supplied, row.name)
        end
        append!(input_defaults, parsed_trim.defaults)
    elseif _looks_like_trim_stack(trim_stack_raw)
        parsed_trim = parse_aircraft_trim_json(trim_stack_raw; cabin_a = a, cabin_L = L, cabin_theta0_deg = theta0_deg)
        sidewall_trim_stack = parsed_trim.sidewall
        end_trim_stack = parsed_trim.ends
        mech = parsed_trim.mech
        trim = :custom
        push!(supplied, "trim")
        push!(inputs, _input_row("trim", "user_stack", parsed_trim.tag))
        for row in parsed_trim.input_rows
            push!(inputs, row)
            push!(supplied, row.name)
        end
        append!(input_defaults, parsed_trim.defaults)
    else
        tr = _get_tagged_symbol(cabin, (:trim,); name = "trim", allowed = (:auto, :bare, :phase3))
        if tr !== nothing
            trim = tr.value
            push!(supplied, "trim")
            push!(inputs, _input_row("trim", String(trim), tr.tag))
        end
    end

    # App. D skin / stringer / frame / floor (30c) — cabin.* or cabin.structure.*
    struct_j = cabin === nothing ? nothing : _dict_get(cabin, :structure, nothing)
    for spec in APPD_INPUT_SPECS
        parsed =
            _first(_get_tagged(cabin, spec.keys; name = spec.name), _get_tagged(struct_j, spec.keys; name = spec.name))
        parsed === nothing && continue
        val, tag0 = parsed
        push!(supplied, spec.name)
        nasa_ref = spec.nasa()
        tag = tag0 === nothing ? resolve_plain_tag(val, nasa_ref) : tag0
        push!(inputs, _input_row(spec.name, val, tag))
        appd_overrides[Symbol(spec.name)] = val
    end
    for spec in APPD_DECK_SPECS
        parsed =
            _first(_get_tagged(cabin, spec.keys; name = spec.name), _get_tagged(struct_j, spec.keys; name = spec.name))
        parsed === nothing && continue
        val, tag0 = parsed
        push!(supplied, spec.name)
        push!(inputs, _input_row(spec.name, val, tag0 === nothing ? resolve_plain_tag(val, spec.nasa()) : tag0))
        appd_overrides[Symbol(spec.name)] = val
    end

    if bands === nothing
        bj = _dict_get(cfg, :bands_Hz, nothing)
        bj === nothing && (bj = _dict_get(cfg, :bands, nothing))
        bj === nothing && cabin !== nothing && (bj = _dict_get(cabin, :bands_Hz, nothing))
        bands = bj
        if bands !== nothing
            push!(supplied, "bands_Hz")
            push!(inputs, _input_row("bands_Hz", "user", "assumed"))
        end
    end
    if η_r_band === nothing
        η_r_band = _dict_get(cfg, :eta_r_band, nothing)
        η_r_band === nothing && (η_r_band = _dict_get(cfg, :η_r_band, nothing))
        η_r_band === nothing && cabin !== nothing && (η_r_band = _dict_get(cabin, :eta_r_band, nothing))
        if η_r_band !== nothing
            push!(supplied, "eta_r_band")
            push!(inputs, _input_row("eta_r_band", "user", "assumed"))
        end
    end
    if η_n_band === nothing
        η_n_band = _dict_get(cfg, :eta_n_band, nothing)
        η_n_band === nothing && (η_n_band = _dict_get(cfg, :η_n_band, nothing))
        η_n_band === nothing && cabin !== nothing && (η_n_band = _dict_get(cabin, :eta_n_band, nothing))
        if η_n_band !== nothing
            push!(supplied, "eta_n_band")
            push!(inputs, _input_row("eta_n_band", "user", "assumed"))
        end
    end

    new_kw = (;
        L,
        a,
        theta0_deg,
        r_p,
        phi_p_deg,
        z_p,
        rotation_direction,
        η_n_bare,
        C_struc,
        NY,
        ρ0,
        c0,
        ρ_ext,
        c_ext,
        ρ_int,
        c_int,
        L_c,
        d,
        use_table_d1,
        structural_solver,
        m_wall,
        bb_j2_scale,
        bb_α,
        broadband_model,
        spbl_anchor_H,
        q_max,
        allow_extrapolation,
        bands,
        η_r_band,
        η_n_band,
        trim,
        cabin_blocks,
        sidewall_trim_stack,
        end_trim_stack,
        mech,
        appd_overrides,
    )
    return (; kwargs = new_kw, provenance_inputs = inputs, supplied_names = supplied, input_defaults)
end

function _nasa_ref_for(name::AbstractString)
    name == "L_m" && return nasa_default_L()
    name == "a_m" && return NASA_DEFAULTS.a_m
    name == "theta0_deg" && return NASA_DEFAULTS.theta0_deg
    name == "r_p_m" && return NASA_DEFAULTS.r_p_m
    name == "phi_p_deg" && return NASA_DEFAULTS.phi_p_deg
    name == "z_p_m" && return NASA_DEFAULTS.z_p_m
    name == "rotation_direction" && return NASA_DEFAULTS.rotation_direction
    name == "eta_n_bare" && return NASA_DEFAULTS.η_n_bare
    name == "C_struc" && return NASA_DEFAULTS.C_struc
    name == "m_wall_kg_m2" && return nasa_default_m_wall()
    name == "NY" && return NASA_DEFAULTS.NY
    name == "bb_j2_scale" && return NASA_DEFAULTS.bb_j2_scale
    name == "bb_alpha" && return NASA_DEFAULTS.bb_alpha
    name == "spbl_anchor_H" && return NASA_DEFAULTS.spbl_anchor_H
    name == "d_m" && return NASA_DEFAULTS.d_m
    name == "rho_kg_m3" && return NASA_DEFAULTS.rho_kg_m3
    name == "c0_mps" && return NASA_DEFAULTS.c0_mps
    name == "rho_ext_kg_m3" && return NASA_DEFAULTS.rho_kg_m3
    name == "rho_int_kg_m3" && return NASA_DEFAULTS.rho_kg_m3
    name == "c_ext_mps" && return NASA_DEFAULTS.c0_mps
    name == "c_int_mps" && return NASA_DEFAULTS.c0_mps
    for spec in APPD_INPUT_SPECS
        name == spec.name && return spec.nasa()
    end
    return nothing
end

"""
    collect_nasa_defaults_used(; …) -> Vector{NamedTuple}

29b list: every §2.10 test-article default this aircraft run actually used.
A JSON value tagged `assumed` or `measured` is omitted even if numerically equal
to a NASA default; tag `nasa_default` is listed.
On `cabin_blocks=:parametric`, absorption / `bb_j2_scale` / Table D-1 are listed
only when that path actually used them (30b/30c).
"""
function collect_nasa_defaults_used(;
    L,
    a,
    theta0_deg,
    r_p,
    phi_p_deg,
    z_p,
    rotation_direction,
    η_n_bare,
    C_struc,
    NY,
    ρ0,
    c0,
    L_c,
    d,
    m_wall_resolved,
    m_wall_was_fallback::Bool,
    structural_solver::Symbol,
    use_table_d1::Bool,
    bb_j2_scale,
    bb_α,
    broadband_model::Symbol,
    spbl_anchor_H::Int,
    trim_used::Symbol,
    sidewall_is_phase3::Bool,
    cabin_blocks::Symbol = :surrogate,
    appd_overrides::AbstractDict = Dict{Symbol,Float64}(),
    supplied::Set{String},
    input_rows::Vector{<:NamedTuple},
)
    tag_of = Dict{String,String}(r.name => r.tag for r in input_rows)
    out = NamedTuple[]

    function maybe!(name, value, source; nasa = nothing)
        if name in supplied
            t = get(tag_of, name, "assumed")
            if t == "nasa_default"
                push!(out, _prov_row(name, value, source))
            end
            return
        end
        if nasa === nothing ||
           (nasa isa Number && isapprox(float(value), float(nasa); atol = 0, rtol = 0)) ||
           (nasa isa Bool && value == nasa) ||
           (nasa isa Symbol && value == nasa) ||
           (nasa isa AbstractString && string(value) == string(nasa))
            push!(out, _prov_row(name, value, source))
        end
    end

    maybe!("L_m", L, "run_pain_pipeline / TEST_ARTICLE_L"; nasa = nasa_default_L())
    maybe!("a_m", a, "run_pain_pipeline default"; nasa = NASA_DEFAULTS.a_m)
    maybe!("theta0_deg", theta0_deg, "run_pain_pipeline default"; nasa = NASA_DEFAULTS.theta0_deg)
    maybe!("r_p_m", r_p, "run_pain_pipeline default"; nasa = NASA_DEFAULTS.r_p_m)
    maybe!("phi_p_deg", phi_p_deg, "run_pain_pipeline default"; nasa = NASA_DEFAULTS.phi_p_deg)
    maybe!("z_p_m", z_p, "run_pain_pipeline default"; nasa = NASA_DEFAULTS.z_p_m)
    maybe!(
        "rotation_direction",
        Int(rotation_direction),
        "Manual card 36 default";
        nasa = NASA_DEFAULTS.rotation_direction,
    )
    maybe!("eta_n_bare", η_n_bare, "register g / PainInputs"; nasa = NASA_DEFAULTS.η_n_bare)
    maybe!("C_struc", C_struc, "register g / Eq. (80)"; nasa = NASA_DEFAULTS.C_struc)
    maybe!("NY", NY, "cyl2d_modes default"; nasa = NASA_DEFAULTS.NY)
    maybe!("c0_mps", c0, "pipeline c0 default"; nasa = NASA_DEFAULTS.c0_mps)
    maybe!("rho_kg_m3", ρ0, "pipeline ρ0 default"; nasa = NASA_DEFAULTS.rho_kg_m3)
    maybe!("d_m", d, "card 9 default"; nasa = NASA_DEFAULTS.d_m)

    if !("L_c_m" in supplied) && isapprox(L_c, L; atol = 0, rtol = 0)
        push!(out, _prov_row("L_c_m", L_c, "card 9 default (= fuse.L)"))
    elseif "L_c_m" in supplied && get(tag_of, "L_c_m", "") == "nasa_default"
        push!(out, _prov_row("L_c_m", L_c, "card 9 / user tag nasa_default"))
    end

    if m_wall_was_fallback
        if !("m_wall_kg_m2" in supplied)
            push!(out, _prov_row("m_wall_kg_m2", m_wall_resolved, "MRP_* smeared skin (PainInputs NaN fallback)"))
        elseif get(tag_of, "m_wall_kg_m2", "") == "nasa_default"
            push!(out, _prov_row("m_wall_kg_m2", m_wall_resolved, "MRP_* / user tag nasa_default"))
        end
    end

    if structural_solver === :table_d1 || use_table_d1
        if !("structural_solver" in supplied)
            push!(out, _prov_row("structural_solver", "table_d1", "hybrid Table D-1 modes (use_table_d1=true)"))
        elseif get(tag_of, "structural_solver", "") == "nasa_default"
            push!(out, _prov_row("structural_solver", "table_d1", "Table D-1 / user tag nasa_default"))
        end
    elseif structural_solver === :appd
        if !("structural_solver" in supplied)
            push!(out, _prov_row("structural_solver", "appd", "App. D modes (cabin_blocks=:parametric default)"))
        elseif get(tag_of, "structural_solver", "") == "nasa_default"
            push!(out, _prov_row("structural_solver", "appd", "App. D / user tag nasa_default"))
        end
        # Missing App. D skin/stringer/frame/floor → NASA MRP_* (30c). With all eight PAIN card values the solver reads
        # the card set (`AppDDeck`), so the section inputs are unused and not listed (Phase 80 review).
        deck_used = all(sp.name in supplied for sp in APPD_DECK_SPECS)
        for spec in APPD_INPUT_SPECS
            deck_used && !(spec.name in ("E_Pa", "nu")) && continue
            if !(spec.name in supplied)
                push!(out, _prov_row(spec.name, spec.nasa(), "MRP_* / App. D test-article default (30c)"))
            elseif get(tag_of, spec.name, "") == "nasa_default"
                v = get(appd_overrides, Symbol(spec.name), spec.nasa())
                push!(out, _prov_row(spec.name, v, "App. D / user tag nasa_default"))
            end
        end
    end

    # Phase 132 (2026-11-05): the broadband inputs are listed only when the run computes broadband (a tones-only run, as
    # every GUI run, does not use them)
    bb_on = pain_settings().broadband
    bb_on &&
        maybe!("spbl_anchor_H", spbl_anchor_H, "blocked_broadband_band_p2 H anchor"; nasa = NASA_DEFAULTS.spbl_anchor_H)
    bb_on && maybe!("bb_alpha", bb_α, "Spbl f⁻α slope (V-ASSUMED)"; nasa = NASA_DEFAULTS.bb_alpha)

    if bb_on && broadband_model === :surrogate
        maybe!("bb_j2_scale", bb_j2_scale, "stale T2 fit / interior_spl"; nasa = NASA_DEFAULTS.bb_j2_scale)
        if !("broadband_model" in supplied)
            push!(out, _prov_row("absorption_curve", "absorption_coefficient(f)", "trim_loss.jl surrogate α(f)"))
        elseif get(tag_of, "broadband_model", "") == "nasa_default"
            push!(out, _prov_row("absorption_curve", "absorption_coefficient(f)", "surrogate / user tag nasa_default"))
        end
    end

    if sidewall_is_phase3 || trim_used === :phase3
        if !("trim" in supplied) || get(tag_of, "trim", "") == "nasa_default"
            push!(out, _prov_row("phase3_trim", "phase3_trim()", "trim_loss.jl Phase III stacks (App. E p. E-8)"))
            push!(out, _prov_row("PF105_fig_A2", "data/cr3813/fig_a2_pf105.csv", "App. A insulation table"))
            push!(out, _prov_row("end_plate_aluminium", "1.3 cm Al path", "phase3_trim end-plate mass"))
            push!(out, _prov_row("eta_lining", NASA_DEFAULTS.η_lining_phase3, "phase3_trim η_lining default (p. E-24)"))
        end
    end

    return out
end

"""
    _check_cabin_values(; L, a, theta0_deg, ρ0, c0, ρ_ext, c_ext, ρ_int, c_int)

An error naming the field when the cabin's length, radius, floor angle or an air value is not physical: L and a above
0, θ₀ between 0° and 180° (the project path needs a floor; TP-1964's bare cylinder has its own routine), every air
density and sound speed above 0 (GitHub #8).
"""
function _check_cabin_values(;
    L,
    a,
    theta0_deg,
    ρ0,
    c0,
    ρ_ext = nothing,
    c_ext = nothing,
    ρ_int = nothing,
    c_int = nothing,
)
    L > 0 || error("cabin.L_m must be more than 0 (given $(L))")
    a > 0 || error("cabin.a_m must be more than 0 (given $(a))")
    0 < theta0_deg < 180 || error("cabin.theta0_deg must be between 0 and 180 degrees (given $(theta0_deg))")
    for (name, v) in (
        ("rho_kg_m3", ρ0),
        ("c0_mps", c0),
        ("rho_ext_kg_m3", ρ_ext),
        ("c_ext_mps", c_ext),
        ("rho_int_kg_m3", ρ_int),
        ("c_int_mps", c_int),
    )
        v === nothing || v > 0 || error("cabin.$name must be more than 0 (given $(v))")
    end
    return nothing
end

"""The fields a project gives under `fuselage` or `propeller_placement` that the aircraft run does not read: it takes
the cabin geometry and the propeller's position from `cabin` only (GitHub #8)."""
function ignored_project_fields(cfg)
    out = String[]
    for (sec, keys) in (
        (:fuselage, (:L_m, :L, :a_m, :a, :theta0_deg)),
        (:propeller_placement, (:r_p_m, :r_p, :phi_p_deg, :z_p_m, :z_p)),
    )
        obj = _dict_get(cfg, sec, nothing)
        obj === nothing && continue
        for k in keys
            _dict_get(obj, k, nothing) === nothing || push!(out, "$sec.$k")
        end
    end
    return out
end

"""Warn once listing every NASA default used on this aircraft run."""
function warn_nasa_defaults!(nasa_defaults::Vector{<:NamedTuple})
    isempty(nasa_defaults) && return nothing
    parts = ["$(r.name)=$(r.value)" for r in nasa_defaults]
    @warn "Aircraft run uses NASA test-article defaults (phase 29b): " * join(parts, ", ")
    return nothing
end

"""Header label fragments for report / GUI."""
function provenance_header_labels(prov)
    nasa = prov.nasa_defaults
    inputs = prov.inputs
    uses = isempty(nasa) ? "" : "uses NASA test-article defaults: " * join((String(r.name) for r in nasa), ", ")
    tagged_nasa = [String(r.name) for r in inputs if r.tag == "nasa_default"]
    names = unique(vcat(tagged_nasa, [String(r.name) for r in nasa]))
    article = isempty(names) ? "" : "NASA test article inputs used for: " * join(names, ", ") * ", not the aircraft"
    # the propeller's listed defaults (`propeller_input_defaults`, GitHub #8)
    defs = hasproperty(prov, :input_defaults) ? prov.input_defaults : NamedTuple[]
    listed = isempty(defs) ? "" : "uses input defaults: " * join(("$(r.name) = $(r.value)" for r in defs), ", ")
    return (; uses_defaults = uses, nasa_article = article, input_defaults = listed)
end

"""Warn once listing every input default a run took (`propeller_input_defaults`; GitHub #8)."""
function warn_input_defaults!(defs::Vector{<:NamedTuple})
    isempty(defs) && return nothing
    @warn "Run uses input defaults: " * join(("$(r.name) = $(r.value) ($(r.source))" for r in defs), "; ")
    return nothing
end

empty_provenance() = (; nasa_defaults = NamedTuple[], inputs = NamedTuple[], input_defaults = NamedTuple[])

# =============================================================================
# Phase 30 — trim stack JSON (30a) and App. D geometry overrides (30c)
# =============================================================================

"""True when `raw` is a trim-stack object (has sidewall/elements), not a mode symbol."""
function _looks_like_trim_stack(raw)
    raw === nothing && return false
    raw isa AbstractString && return false
    raw isa Symbol && return false
    raw isa Number && return false
    # Tagged scalar {"value":"bare","tag":…}
    try
        v = getproperty(raw, :value)
        (v isa AbstractString || v isa Symbol || v isa Number) && return false
    catch
    end
    if raw isa AbstractDict
        haskey(raw, "value") && return false
        haskey(raw, :value) && return false
        return haskey(raw, "sidewall") || haskey(raw, :sidewall) || haskey(raw, "elements") || haskey(raw, :elements)
    end
    return _get(raw, :sidewall, nothing) !== nothing || _get(raw, :elements, nothing) !== nothing
end

"""Resolve cabin_blocks for the pipeline (aircraft default = :parametric)."""
function resolve_cabin_blocks(cabin_blocks::Symbol, source::Symbol)
    cabin_blocks in (:auto, :parametric, :surrogate) ||
        error("cabin_blocks must be :auto, :parametric or :surrogate (got $cabin_blocks)")
    if cabin_blocks === :auto
        return source === :aircraft ? :parametric : :surrogate
    end
    return cabin_blocks
end

"""
Build the App. D input from fuselage + optional JSON overrides (30c). With all eight of PAIN's card values
(`APPD_DECK_SPECS`, Phase 80) it returns an `AppDDeck` with NASA's series limits for the test article (M 1-10, ns 0-12,
np 0-5); a partial set is an error. Otherwise an `AppDGeometry` from stiffener sections, missing fields from NASA MRP_*
(flagged by 29b when on the parametric path). No hard-coded 0.508 / 1.83: L, a, θ0 come from `fuse`.
"""
function build_appd_geometry(fuse::FuselageGeometry, overrides::AbstractDict = Dict{Symbol,Float64}())
    getv(name::Symbol, default) = Float64(get(overrides, name, default))
    deck = [Symbol(sp.name) for sp in APPD_DECK_SPECS]
    nd = count(k -> haskey(overrides, k), deck)
    if nd == length(deck)
        E, ν = getv(:E_Pa, MRP_E_2024), getv(:nu, MRP_NU_2024)
        o(k) = Float64(overrides[k])
        return AppDDeck(
            fuse.L,
            fuse.a,
            fuse.theta0_deg,
            E,
            ν,
            o(:t_shell_card_m),
            o(:m_shell_kg_m2),
            o(:Dp_stringers_Nm),
            o(:Dp_frames_Nm),
            E,
            ν,
            o(:t_floor_card_m),
            o(:m_floor_kg_m2),
            o(:Dp_floor_beams_Nm),
            o(:Dp_floor_supports_Nm),
            10,
            12,
            5,
        )
    elseif nd > 0
        error("PAIN card values for the App. D solver: give all of $(join(string.(deck), ", ")) or none (got $nd)")
    end
    return AppDGeometry(
        fuse.L,
        fuse.a,
        fuse.theta0_deg,
        getv(:t_skin_m, MRP_T_SKIN),
        getv(:t_floor_m, MRP_T_SKIN),
        getv(:A_stringer_m2, MRP_A_STRINGER),
        getv(:d_stringer_m, MRP_D_STRINGER),
        getv(:I_stringer_m4, MRP_I_STRINGER),
        getv(:A_frame_m2, MRP_A_FRAME),
        getv(:ell_frame_m, MRP_ELL_FRAME),
        getv(:I_frame_m4, MRP_I_FRAME),
        getv(:A_floor_beam_m2, MRP_A_FLOOR_BEAM),
        getv(:I_floor_beam_m4, MRP_I_FLOOR_BEAM),
        getv(:E_Pa, MRP_E_2024),
        getv(:nu, MRP_NU_2024),
        getv(:rho_struc_kg_m3, MRP_RHO_2024),
    )
end

# Reads `key` from a JSON3 object, NamedTuple or Dict (Symbol or String keys). Every cabin/config read
# goes through it so a Dict-shaped config is applied in full (unit test 2026-10-24: `_get` alone dropped
# Symbol/Bool fields of a Dict cabin while numeric fields were read).
function _dict_get(obj, key::Symbol, default = nothing)
    v = _get(obj, key, nothing)
    v !== nothing && return v
    if obj isa AbstractDict
        for kk in (key, String(key))
            haskey(obj, kk) && return obj[kk]
        end
    end
    return default
end

function _resolve_insulation_table(raw; default_table = nothing)
    raw === nothing && return something(default_table, default_insulation_table()), "nasa_default", NamedTuple[]
    rows = NamedTuple[]
    tag = "assumed"
    path = nothing
    name = "user"
    density = 9.6
    per_band = false   # a file is a curve unless the project says it is given per band (ISSUE-057)
    if raw isa AbstractString
        path = String(raw)
    else
        rws = _dict_get(raw, :rows, nothing)
        if rws !== nothing   # the table itself, one band per row: f, λ, α, φ, |W| (the window writes it so, 2026-12-16);
            # PAIN's cards 22–33, so read per band (ISSUE-057)
            n = _dict_get(raw, :name, nothing)
            d = _dict_get(raw, :density, _dict_get(raw, :density_kg_m3, density))
            t = _dict_get(raw, :tag, nothing)
            tg = t === nothing ? tag : lowercase(String(t))
            r = [Float64.(collect(x)) for x in rws]
            all(x -> length(x) == 5, r) ||
                error("aircraft JSON trim: insulation_table rows need five numbers (f, λ, α, φ, |W|)")
            length(r) ≥ 2 && issorted(first.(r); lt = <=) ||
                error("aircraft JSON trim: insulation_table rows need at least two increasing frequencies")
            # the window already asks for positive values; a project file's negative |W| or wavelength stopped with a
            # log10 error naming no input (GitHub #8)
            for (j, col) in ((1, "frequency"), (2, "wavelength λ"), (5, "|W|"))
                i = findfirst(x -> !(x[j] > 0), r)
                i === nothing || error("aircraft JSON trim: insulation_table row $i: the $col must be more than 0")
            end
            nm = n === nothing ? name : String(n)
            tbl = InsulationTable(
                nm,
                float(d),
                getindex.(r, 1),
                getindex.(r, 2),
                getindex.(r, 3),
                getindex.(r, 4),
                getindex.(r, 5),
                "rows in the project",
                true,
            )
            return tbl, tg, NamedTuple[_input_row("insulation_table", "$(nm): $(length(r)) bands in the project", tg)]
        end
        path = _dict_get(raw, :path, nothing)
        path === nothing && (path = _dict_get(raw, :file, nothing))
        n = _dict_get(raw, :name, nothing)
        n !== nothing && (name = String(n))
        d = _dict_get(raw, :density, nothing)
        d === nothing && (d = _dict_get(raw, :density_kg_m3, nothing))
        d !== nothing && (density = float(d))
        t = _dict_get(raw, :tag, nothing)
        t !== nothing && (tag = lowercase(String(t)))
        per_band = _dict_get(raw, :per_band, false) === true
    end
    path === nothing && error("aircraft JSON trim: insulation_table needs path, file or rows")
    # Absolute, else relative to data/cr3813, else relative to cwd
    candidates = String[path]
    if !isabspath(path)
        push!(candidates, normpath(joinpath(@__DIR__, "..", "..", "data", "cr3813", path)))
        push!(candidates, normpath(joinpath(@__DIR__, "..", "..", "data", path)))
    end
    local found = nothing
    for c in candidates
        isfile(c) && (found = c; break)
    end
    found === nothing && error("aircraft JSON: insulation table not found: $path")
    tbl = load_insulation_table(found; name = name, density = density, per_band = per_band)
    push!(rows, _input_row("insulation_table", found, tag))
    return tbl, tag, rows
end

"""The loss factor a limp-mass trim element takes when the project gives none (INPUTS_AND_SETTINGS.md: "loss factor
0.05 assumed"); the run lists it (GitHub #8)."""
const LIMP_MASS_ETA_DEFAULT = 0.05

"""End plates when a project gives none: one 13 mm insulation layer, after CR-3813 App. E p. E-8 (INPUTS_AND_SETTINGS.md);
the run lists it (GitHub #8)."""
const END_PLATE_DEFAULT_LAYER_M = 0.013

function _parse_trim_element(el, material::InsulationTable; defaults = nothing, where::AbstractString = "")
    typ = _dict_get(el, :type, nothing)
    typ === nothing && (typ = _dict_get(el, :kind, nothing))
    typ === nothing && error("trim element needs type: insulation | limp_mass")
    t = lowercase(String(typ))
    if t in ("insulation", "insulation_layer", "layer")
        th = _dict_get(el, :thickness_m, nothing)
        th === nothing && (th = _dict_get(el, :thickness, nothing))
        th === nothing && error("insulation element needs thickness_m")
        return InsulationLayer(float(th), material)
    elseif t in ("limp_mass", "limp", "facing", "septum")
        m = _dict_get(el, :m_kg_m2, nothing)
        m === nothing && (m = _dict_get(el, :m, nothing))
        m === nothing && error("limp_mass element needs m_kg_m2")
        η = _dict_get(el, :eta, nothing)
        η === nothing && (η = _dict_get(el, :η, nothing))
        lab = _dict_get(el, :label, nothing)
        lab = lab === nothing ? "limp mass" : String(lab)
        if η === nothing
            η = LIMP_MASS_ETA_DEFAULT
            defaults === nothing || push!(
                defaults,
                (
                    name = "trim_stack.$where limp_mass eta",
                    value = η,
                    source = "LIMP_MASS_ETA_DEFAULT, assumed (no report prints one)",
                ),
            )
        end
        return LimpMass(float(m), float(η), lab)
    else
        error("unknown trim element type \"$t\" (use insulation | limp_mass)")
    end
end

function _parse_stack_elements(stack_obj, material::InsulationTable; name::AbstractString = "", defaults = nothing)
    els_raw = _dict_get(stack_obj, :elements, nothing)
    els_raw === nothing && error("trim stack $name needs elements[]")
    els = TrimElement[]
    for el in els_raw
        push!(els, _parse_trim_element(el, material; defaults, where = name))
    end
    label = _dict_get(stack_obj, :name, nothing)
    label = label === nothing ? String(name) : String(label)
    return TrimStack(els, label)
end

"""
    parse_aircraft_trim_json(obj; cabin_a, cabin_L, cabin_theta0_deg) -> NamedTuple

Read a user trim stack (30a) into `TrimStack` / `MechanicalPath` / insulation table.
Same objects the Phase III path uses. Provenance rows for insulation table and stack.
"""
function parse_aircraft_trim_json(obj; cabin_a::Real, cabin_L::Real, cabin_theta0_deg::Real)
    tag = "assumed"
    t0 = _dict_get(obj, :tag, nothing)
    t0 !== nothing && (tag = lowercase(String(t0)))
    input_rows = NamedTuple[]
    defaults = NamedTuple[]   # documented defaults taken, listed by the run (GitHub #8)

    mat_raw = _dict_get(obj, :insulation_table, nothing)
    mat_raw === nothing && (mat_raw = _dict_get(obj, :insulation, nothing))
    material, mat_tag, mat_rows = _resolve_insulation_table(mat_raw)
    append!(input_rows, mat_rows)
    # table rows without a density take NASA's PF-105 deck's, listed by the run (GitHub #8)
    if mat_raw !== nothing &&
       !(mat_raw isa AbstractString) &&
       _dict_get(mat_raw, :rows, nothing) !== nothing &&
       _dict_get(mat_raw, :density, nothing) === nothing &&
       _dict_get(mat_raw, :density_kg_m3, nothing) === nothing
        push!(
            defaults,
            (
                name = "trim_stack.insulation_table.density_kg_m3",
                value = material.density,
                source = "NASA's PF-105 deck (CR-172428 App. D)",
            ),
        )
    end

    sw_obj = _dict_get(obj, :sidewall, nothing)
    if sw_obj === nothing && _dict_get(obj, :elements, nothing) !== nothing
        sw_obj = obj
    end
    sw_obj === nothing && error("aircraft trim JSON: need sidewall or elements")
    sidewall = _parse_stack_elements(sw_obj, material; name = "sidewall", defaults)

    end_obj = _dict_get(obj, :endplates, nothing)
    end_obj === nothing && (end_obj = _dict_get(obj, :ends, nothing))
    ends = if end_obj === nothing
        push!(
            defaults,
            (
                name = "trim_stack.endplates",
                value = "insulation $(END_PLATE_DEFAULT_LAYER_M) m",
                source = "END_PLATE_DEFAULT_LAYER_M, one layer after CR-3813 App. E p. E-8",
            ),
        )
        TrimStack(TrimElement[InsulationLayer(END_PLATE_DEFAULT_LAYER_M, material)], "end plate (default layer)")
    else
        _parse_stack_elements(end_obj, material; name = "endplates", defaults)
    end

    mech = nothing
    mech_obj = _dict_get(obj, :mechanical, nothing)
    mech_obj === nothing && (mech_obj = _dict_get(obj, :mech, nothing))
    if mech_obj !== nothing
        θ0 = deg2rad(float(cabin_theta0_deg))
        A_curved = 2 * float(cabin_a) * (π - θ0) * float(cabin_L)
        # the trim panel and its connections are inputs: a missing one is an error naming it (GitHub #8)
        m_t = float(_mech_required(mech_obj, (:m_t, :m_t_kg_m2)))
        A_t = float(_dict_get(mech_obj, :A_t, A_curved))   # the curved trim area unless given
        h_t = float(_mech_required(mech_obj, (:h_t,)))
        c_t = float(_mech_required(mech_obj, (:c_t,)))
        η_t = float(_mech_required(mech_obj, (:eta_t, :η_t)))
        N_pts = Int(round(float(_mech_required(mech_obj, (:N_points,)))))
        n_lines = float(_mech_required(mech_obj, (:n_lines,)))
        # the wall the connections drive: NASA's test-article skin unless given, listed by the run
        m_w = _mech_listed!(defaults, mech_obj, (:m, :m_wall), nasa_default_m_wall(), "the test article's wall mass")
        A_w = float(_dict_get(mech_obj, :A, A_curved))
        h = _mech_listed!(defaults, mech_obj, (:h,), MRP_T_SKIN, "MRP_T_SKIN, the test article's skin")
        c_l = _mech_listed!(
            defaults,
            mech_obj,
            (:c_l,),
            sqrt(MRP_E_2024 / (MRP_RHO_2024 * (1 - MRP_NU_2024^2))),
            "the plate wave speed of 2024 aluminium (MRP_E_2024, MRP_RHO_2024, MRP_NU_2024)",
        )
        line_len = float(_dict_get(mech_obj, :line_length, n_lines * float(cabin_L)))
        mech = MechanicalPath(
            m_t = m_t,
            A_t = A_t,
            h_t = h_t,
            c_t = c_t,
            η_t = η_t,
            m = m_w,
            A = A_w,
            h = h,
            c_l = c_l,
            N_points = N_pts,
            line_length = line_len,
        )
        push!(input_rows, _input_row("mechanical_path", "user", tag))
    end

    push!(input_rows, _input_row("trim_stack", sidewall.name, tag))
    return (; sidewall, ends, mech, tag, material, input_rows, defaults)
end

function _mech_required(obj, keys::Tuple)
    for k in keys
        v = _dict_get(obj, k, nothing)
        v === nothing || return v
    end
    error("trim_stack.mechanical.$(first(keys)) is missing: the mechanical path needs it, and no value is assumed")
end

function _mech_listed!(defaults, obj, keys::Tuple, value, source::AbstractString)
    for k in keys
        v = _dict_get(obj, k, nothing)
        v === nothing || return float(v)
    end
    push!(defaults, (name = "trim_stack.mechanical.$(first(keys))", value = float(value), source = source))
    return float(value)
end
