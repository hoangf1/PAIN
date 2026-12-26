# Phase 127 (2026-11-04): every PAIN input as a GUI field.
#
# Author 2026-11-04: "instead of a json id like the user inputs in the gui", "if there are any constants then make it
# available for change in the gui". The Run tab edits fields, grouped in tabs; a project file (the aircraft JSON format)
# is only an optional Open / Save. A run writes the project to a temporary file and calls `run_pain_pipeline` with it.
#
# Rule that keeps the default run unchanged: a field is written to the project only when its value differs from the
# project it was loaded from (a loaded value, with its provenance tag, is kept as it was), and a value equal to the code's
# own default is not added. So the default project runs exactly as `run_pain_pipeline` does without the GUI.

"""Path of the GUI's default project: the scale Hartzell project, a model of NASA's 0.762 m test propeller (estimated blade) on its test fuselage."""
gui_default_project_path() = normpath(joinpath(@__DIR__, "..", "examples", "aircraft_scale_hartzell.json"))

_F(key, group, label, unit, kind, path, default, tip; choices = String[], optional = false) = (;
    key = String(key),
    group = String(group),
    label = String(label),
    unit = String(unit),
    kind = kind,
    path = String.(path),
    default = String(default),
    tip = String(tip),
    choices = String.(choices),
    optional = optional,
)

const _APPD_LABELS = Dict(
    "t_skin_m" => ("Skin thickness", "m"),
    "t_floor_m" => ("Floor thickness", "m"),
    "A_stringer_m2" => ("Stringer area", "m²"),
    "d_stringer_m" => ("Stringer spacing", "m"),
    "I_stringer_m4" => ("Stringer inertia", "m⁴"),
    "A_frame_m2" => ("Frame area", "m²"),
    "ell_frame_m" => ("Frame spacing", "m"),
    "I_frame_m4" => ("Frame inertia", "m⁴"),
    "A_floor_beam_m2" => ("Floor beam area", "m²"),
    "I_floor_beam_m4" => ("Floor beam inertia", "m⁴"),
    "E_Pa" => ("Young's modulus E", "Pa"),
    "nu" => ("Poisson's ratio ν", ""),
    "rho_struc_kg_m3" => ("Structure density", "kg/m³"),
    "t_shell_card_m" => ("Card: shell thickness", "m"),
    "m_shell_kg_m2" => ("Card: shell mass", "kg/m²"),
    "Dp_stringers_Nm" => ("Card: D′ stringers", "N·m"),
    "Dp_frames_Nm" => ("Card: D′ frames", "N·m"),
    "t_floor_card_m" => ("Card: floor thickness", "m"),
    "m_floor_kg_m2" => ("Card: floor mass", "kg/m²"),
    "Dp_floor_beams_Nm" => ("Card: D′ floor beams", "N·m"),
    "Dp_floor_supports_Nm" => ("Card: D′ floor supports", "N·m"),
)

# One short sentence per App. D structure input: what it is (2026-12-10, author: "max 1 sentence").
const _APPD_TIPS = Dict(
    "t_skin_m" => "Thickness of the fuselage skin.",
    "t_floor_m" => "Thickness of the floor panel.",
    "A_stringer_m2" => "Cross-section area of one stringer (the stiffeners along the fuselage).",
    "d_stringer_m" => "Distance between stringers, around the fuselage.",
    "I_stringer_m4" => "Bending stiffness of a stringer's cross-section (second moment of area).",
    "A_frame_m2" => "Cross-section area of one frame (the rings around the fuselage).",
    "ell_frame_m" => "Distance between frames, along the fuselage.",
    "I_frame_m4" => "Bending stiffness of a frame's cross-section (second moment of area).",
    "A_floor_beam_m2" => "Cross-section area of one floor beam.",
    "I_floor_beam_m4" => "Bending stiffness of a floor beam's cross-section (second moment of area).",
    "E_Pa" => "Stiffness of the structure's material (Young's modulus).",
    "nu" => "Poisson's ratio of the structure's material.",
    "rho_struc_kg_m3" => "Density of the structure's material.",
    "t_shell_card_m" => "NASA's input form: the shell's equivalent thickness (give all eight card values or none).",
    "m_shell_kg_m2" => "NASA's input form: the shell's mass per square metre with stiffeners.",
    "Dp_stringers_Nm" => "NASA's input form: the stringers' bending stiffness spread over the shell.",
    "Dp_frames_Nm" => "NASA's input form: the frames' bending stiffness spread over the shell.",
    "t_floor_card_m" => "NASA's input form: the floor's equivalent thickness.",
    "m_floor_kg_m2" => "NASA's input form: the floor's mass per square metre.",
    "Dp_floor_beams_Nm" => "NASA's input form: the floor's lengthwise beams' stiffness spread over the floor.",
    "Dp_floor_supports_Nm" => "NASA's input form: the floor's crosswise supports' stiffness spread over the floor.",
)

_gstr(x) = x isa AbstractFloat ? repr(Float64(x)) : string(x)

# Phase 130 (2026-11-04, author: broadband "shouldnt be an input currently especially if it hasnt been verified"): the
# interior broadband path (Eqs. 19–23 or the surrogate, from an f^−α exterior spectrum anchored to a tone) has no met
# comparison with data, so the GUI has no broadband field and every GUI run is tones only (`gui_run_args` sets
# settings.broadband = false). The code path stays for the validation cases. Hidden settings:
const GUI_BROADBAND_SETTINGS = (
    :broadband,
    :bb_start_Hz,
    :bb_tone_skip,
    :j2_fallback,
    :j2_min,
    :surr_bw_rel,
    :surr_n_coef,
    :surr_n_fref_Hz,
    :surr_df_min_Hz,
    :surr_nref_modes,
    :surr_nref_fc_Hz,
    :surr_chi_min,
    :surr_chi_max,
)

"""
GUI input fields: (key, group, label, unit, kind, path, default, tip, choices, optional). `path` is the place in the
project file; `default` is what the code uses when the project does not give the value (as text; "" for optional fields
that mean "not given"). Kinds: :float, :int, :bool, :choice, :list (comma-separated numbers), :bandmap ("band: value" pairs
or a list), :text, :elements (one trim element per line). The `PainSettings` fields follow as `settings.<name>`.
"""
function gui_input_specs()
    nd = NASA_DEFAULTS
    f = Any[
        # Run (2026-12-10: the blocking form moved to Numerics: Blocking and the mode source to Structure; author's
        # request: neither is a choice a user makes for an aircraft run)
        _F(
            "n_harmonics",
            "Run",
            "Harmonics",
            "",
            :int,
            ["run", "n_harmonics"],
            "5",
            "How many tones to compute: the blade-passing frequency and its multiples.",
        ),
        # Propeller. The first four have no code default: blank is "not given" (a project can be saved without them).
        # Since 2026-12-16 every field a run uses must hold a value before Run (`gui_input_state`).
        _F(
            "num_blades",
            "Propeller",
            "Blades B",
            "",
            :int,
            ["propeller", "num_blades"],
            "",
            "Number of blades on the propeller.";
            optional = true,
        ),
        _F(
            "rpm",
            "Propeller",
            "Shaft speed",
            "rpm",
            :float,
            ["propeller", "rpm"],
            "",
            "Propeller turns per minute.";
            optional = true,
        ),
        _F(
            "tip_radius_m",
            "Propeller",
            "Tip radius",
            "m",
            :float,
            ["propeller", "tip_radius_m"],
            "",
            "Distance from the spin axis to the blade tip (half the diameter).";
            optional = true,
        ),
        _F(
            "hub_radius_m",
            "Propeller",
            "Hub radius",
            "m",
            :float,
            ["propeller", "hub_radius_m"],
            "",
            "Distance from the spin axis to where the blade starts.";
            optional = true,
        ),
        _F(
            "pitch_offset_deg",
            "Propeller",
            "Pitch offset",
            "deg",
            :float,
            ["propeller", "pitch_offset_deg"],
            "0.0",
            "Angle added to every station's twist, turning the whole blade to take a bigger or smaller bite of air.",
        ),
        _F(
            "thickness_over_chord",
            "Propeller",
            "Thickness / chord",
            "",
            :float,
            ["propeller", "thickness_over_chord"],
            "0.0",
            "Blade thickness over its width, for the thickness noise (0 leaves it out).",
        ),
        _F(
            "radii_m",
            "Propeller",
            "Station radii",
            "m",
            :list,
            ["propeller", "radii_m"],
            "",
            "Distances from the spin axis where the blade shape is given, hub to tip.",
        ),
        _F(
            "chord_m",
            "Propeller",
            "Station chords",
            "m",
            :list,
            ["propeller", "chord_m"],
            "",
            "Blade width, leading to trailing edge, at each station.",
        ),
        _F(
            "twist_deg",
            "Propeller",
            "Station twist",
            "deg",
            :list,
            ["propeller", "twist_deg"],
            "",
            "Angle of the blade section to the plane of rotation at each station.",
        ),
        _F(
            "area_over_chord2",
            "Propeller",
            "Station area / chord²",
            "",
            :list,
            ["propeller", "area_over_chord2"],
            "",
            "Blade section area over chord squared at each station, for the thickness noise.";
            optional = true,
        ),
        # Flight condition
        _F(
            "forward_speed_mps",
            "Flight",
            "Flight speed",
            "m/s",
            :float,
            ["operating_point", "forward_speed_mps"],
            "20.0",
            "Aircraft speed through the air.",
        ),
        _F(
            "op_rho",
            "Flight",
            "Outside air density",
            "kg/m³",
            :float,
            ["operating_point", "rho_kg_m3"],
            "1.225",
            "Density of the outside air at altitude, at the propeller and on the outside of the fuselage wall.",
        ),
        _F(
            "op_c0",
            "Flight",
            "Outside sound speed",
            "m/s",
            :float,
            ["operating_point", "c0_mps"],
            "340.0",
            "Speed of sound in the outside air at altitude, at the propeller and on the outside of the fuselage wall.",
        ),
        _F(
            "mu_Pa_s",
            "Flight",
            "Air viscosity",
            "Pa·s",
            :float,
            ["operating_point", "mu_Pa_s"],
            _gstr(AIR_MU_PA_S),
            "Viscosity of the outside air, for the blade sections' Reynolds number.",
        ),
        _F(
            "anopp_table8_calibrate",
            "Flight",
            "Scale to ANOPP Table 8 peaks",
            "",
            :bool,
            ["anopp_table8_calibrate"],
            "false",
            "Off: the field computed for this propeller. On: the first five tones are scaled to NASA's measured peaks for its 0.762 m test propeller; only for that propeller.",
        ),
        _F(
            "anopp_table8_csv",
            "Flight",
            "Table 8 file",
            "",
            :text,
            ["anopp_table8_csv"],
            "",
            "File of the peak levels to scale to.";
            optional = true,
        ),
        # Placement
        _F(
            "r_p_m",
            "Placement",
            "Hub distance from axis r_p",
            "m",
            :float,
            ["cabin", "r_p_m"],
            _gstr(nd.r_p_m),
            "Distance from the fuselage centreline to the propeller's spin axis.",
        ),
        _F(
            "phi_p_deg",
            "Placement",
            "Hub azimuth φ_p",
            "deg",
            :float,
            ["cabin", "phi_p_deg"],
            _gstr(nd.phi_p_deg),
            "Angle around the fuselage from the bottom centreline to the hub (90° = level with the axis).",
        ),
        _F(
            "z_p_m",
            "Placement",
            "Propeller plane station z_p",
            "m",
            :float,
            ["cabin", "z_p_m"],
            _gstr(nd.z_p_m),
            "Distance from the front of the cabin to the propeller's plane of rotation.",
        ),
        _F(
            "rotation_direction",
            "Placement",
            "Rotation sense",
            "",
            :choice,
            ["cabin", "rotation_direction"],
            "1",
            "Which way the propeller turns: +1 counter-clockwise about the fuselage axis z as drawn in the User Manual's Fig. 3, −1 clockwise.";
            choices = ["1", "-1"],
        ),
        # Cabin
        _F(
            "L_m",
            "Cabin",
            "Structure length L",
            "m",
            :float,
            ["cabin", "L_m"],
            _gstr(test_article_length()),
            "Length of the fuselage barrel modelled as a cylinder.",
        ),
        _F("a_m", "Cabin", "Radius a", "m", :float, ["cabin", "a_m"], _gstr(nd.a_m), "Fuselage radius."),
        _F(
            "theta0_deg",
            "Cabin",
            "Floor angle θ0",
            "deg",
            :float,
            ["cabin", "theta0_deg"],
            "",
            "Angle from the bottom centreline to where the floor meets the wall (larger = higher floor).";
            optional = true,
        ),
        _F(
            "L_c_m",
            "Cabin",
            "Cavity length L_c",
            "m",
            :float,
            ["cabin", "L_c_m"],
            "",
            "Length of the cabin's air space (the structure length again if they are the same).";
            optional = true,
        ),
        _F(
            "d_m",
            "Cabin",
            "Cavity offset d",
            "m",
            :float,
            ["cabin", "d_m"],
            _gstr(nd.d_m),
            "How far after the start of the cabin air space the structure starts.",
        ),
        # 2026-12-16 (author): the outside air is the Flight tab's; the cabin air is its own input. The single-air ρ0, c0
        # and the outside-air fields of this tab are gone; `gui_build_project` writes all of them from these four.
        _F(
            "rho_int_kg_m3",
            "Cabin",
            "Cabin air density",
            "kg/m³",
            :float,
            ["cabin", "rho_int_kg_m3"],
            "",
            "Density of the air inside the cabin.";
            optional = true,
        ),
        _F(
            "c_int_mps",
            "Cabin",
            "Cabin sound speed",
            "m/s",
            :float,
            ["cabin", "c_int_mps"],
            "",
            "Speed of sound in the air inside the cabin.";
            optional = true,
        ),
        _F(
            "NY",
            "Cabin",
            "CYL2D grid NY",
            "",
            :int,
            ["cabin", "NY"],
            string(nd.NY),
            "Fineness of the cross-section grid for the cabin's acoustic modes (0 = NASA's rule).",
        ),
        _F(
            "q_max",
            "Cabin",
            "Axial cabin modes q_max",
            "",
            :int,
            ["cabin", "q_max"],
            "",
            "Most half-waves along the cabin for its acoustic modes, one value per tone.";
            optional = true,
        ),
        # Structure
        _F(
            "cabin_blocks",
            "Structure",
            "Modes and broadband from",
            "",
            :choice,
            ["cabin", "cabin_blocks"],
            "",
            "Where the wall modes and broadband come from: parametric = computed from this tab, surrogate = NASA's test article only.";
            choices = ["parametric", "surrogate"],
        ),
        _F(
            "structural_solver",
            "Structure",
            "Structural modes",
            "",
            :choice,
            ["cabin", "structural_solver"],
            "",
            "Where the wall modes come from: appd = computed from this tab, table_d1 = NASA's test-article table, ritz = a Ritz estimate.";
            choices = ["appd", "table_d1", "ritz"],
        ),
        _F(
            "m_wall_kg_m2",
            "Structure",
            "Wall mass per area",
            "kg/m²",
            :float,
            ["cabin", "m_wall_kg_m2"],
            "",
            "Mass of one square metre of wall with its stiffeners.";
            optional = true,
        ),
    ]
    for s in APPD_INPUT_SPECS
        lab, unit = _APPD_LABELS[s.name]
        push!(f, _F(s.name, "Structure", lab, unit, :float, ["cabin", s.name], _gstr(s.nasa()), _APPD_TIPS[s.name]))
    end
    for s in APPD_DECK_SPECS
        lab, unit = _APPD_LABELS[s.name]
        push!(f, _F(s.name, "Structure", lab, unit, :float, ["cabin", s.name], "", _APPD_TIPS[s.name]; optional = true))
    end
    append!(
        f,
        Any[
            # Damping & trim
            _F(
                "eta_n_bare",
                "Damping and trim",
                "Cabin loss factor η_n (bare)",
                "",
                :float,
                ["cabin", "eta_n_bare"],
                _gstr(nd.η_n_bare),
                "How fast sound dies away in the cabin with no lining (loss factor).",
            ),
            _F(
                "C_struc",
                "Damping and trim",
                "Structural damping C (Eq. 80)",
                "",
                :float,
                ["cabin", "C_struc"],
                _gstr(nd.C_struc),
                "How fast the wall's vibration dies away; its loss factor is C over the mode frequency.",
            ),
            _F(
                "trim",
                "Damping and trim",
                "Trim",
                "",
                :choice,
                ["cabin", "trim"],
                "",
                "The sidewall lining: bare, NASA's Phase III treatment, or the layers listed below.";
                choices = ["bare", "phase3", "stack"],
            ),
            _F(
                "trim_insulation_table",
                "Damping and trim",
                "Stack: insulation per band",
                "",
                :table,
                ["cabin", "trim_stack", "insulation_table"],
                "",
                "The insulation's measured properties, one 1/3-octave band per line, none left out (PAIN's cards 22–33): band centre [Hz], wavelength [m], attenuation [dB/m], phase of W [deg], |W| [rayl]. A line holds for its whole band. Or one line \"file <path>\": a table in a file, read between its points as a curve (such as CR-3813 Fig. A-2), or per band with \"file <path> per_band\".";
                optional = true,
            ),
            _F(
                "trim_sidewall",
                "Damping and trim",
                "Stack: sidewall elements",
                "",
                :elements,
                ["cabin", "trim_stack", "sidewall", "elements"],
                "insulation 0.0508\nlimp_mass 0.095 0.05",
                "Lining layers from the skin inward, one per line: insulation thickness or limp-mass sheet.",
            ),
            _F(
                "trim_endplates",
                "Damping and trim",
                "Stack: end plate elements",
                "",
                :elements,
                ["cabin", "trim_stack", "endplates", "elements"],
                "",
                "Lining layers on the cabin's end walls, one per line: insulation thickness or limp-mass sheet.";
                optional = true,
            ),
            _F(
                "trim_mech",
                "Damping and trim",
                "Stack: mechanical path",
                "",
                :bool,
                ["cabin", "trim_stack", "mechanical"],
                "false",
                "Also carry sound from the frames into the trim panel through its mounts.",
            ),
            _F(
                "mech_m_t",
                "Damping and trim",
                "Mechanical: trim mass",
                "kg/m²",
                :float,
                ["cabin", "trim_stack", "mechanical", "m_t"],
                "0.1",
                "Mass of one square metre of the trim panel.",
            ),
            _F(
                "mech_h_t",
                "Damping and trim",
                "Mechanical: trim thickness",
                "m",
                :float,
                ["cabin", "trim_stack", "mechanical", "h_t"],
                "0.00079",
                "Thickness of the trim panel.",
            ),
            _F(
                "mech_c_t",
                "Damping and trim",
                "Mechanical: trim wave speed",
                "m/s",
                :float,
                ["cabin", "trim_stack", "mechanical", "c_t"],
                "3200.0",
                "Speed of waves in the trim panel's material.",
            ),
            _F(
                "mech_eta_t",
                "Damping and trim",
                "Mechanical: trim loss factor",
                "",
                :float,
                ["cabin", "trim_stack", "mechanical", "eta_t"],
                "0.05",
                "How fast the trim panel's vibration dies away (loss factor).",
            ),
            _F(
                "mech_N_points",
                "Damping and trim",
                "Mechanical: point mounts",
                "",
                :int,
                ["cabin", "trim_stack", "mechanical", "N_points"],
                "0",
                "Number of point mounts holding the trim panel.",
            ),
            _F(
                "mech_n_lines",
                "Damping and trim",
                "Mechanical: line mounts",
                "",
                :float,
                ["cabin", "trim_stack", "mechanical", "n_lines"],
                "0.0",
                "Number of mounting lines along the cabin.",
            ),
            # Bands (Phase 130: the broadband inputs are not GUI fields; GUI runs are tones only, see GUI_BROADBAND_SETTINGS)
            _F(
                "allow_extrapolation",
                "Bands",
                "Extrapolate the insulation table",
                "",
                :bool,
                ["cabin", "allow_extrapolation"],
                "false",
                "Continue the insulation's properties outside the bands its table covers (the 50 Hz to 5 kHz bands for NASA's deck, 44 Hz to 5.6 kHz).",
            ),
            _F(
                "bands_Hz",
                "Bands",
                "Band centres",
                "Hz",
                :list,
                ["bands_Hz"],
                "",
                "Centres of the 1/3-octave bands to report.";
                optional = true,
            ),
            _F(
                "eta_r_measured",
                "Bands",
                "Measured η_r per band",
                "",
                :bool,
                ["__gui", "eta_r_measured"],
                "false",
                "Use measured wall loss factors per band instead of the program's.",
            ),
            _F(
                "eta_r_band",
                "Bands",
                "η_r per band",
                "",
                :bandmap,
                ["eta_r_band"],
                "",
                "Measured wall loss factor per band, as \"band: value\" pairs.";
                optional = true,
            ),
            _F(
                "eta_n_measured",
                "Bands",
                "Measured η_n per band",
                "",
                :bool,
                ["__gui", "eta_n_measured"],
                "false",
                "Use measured cabin loss factors per band instead of the program's.",
            ),
            _F(
                "eta_n_band",
                "Bands",
                "η_n per band",
                "",
                :bandmap,
                ["eta_n_band"],
                "",
                "Measured cabin loss factor per band, as \"band: value\" pairs.";
                optional = true,
            ),
        ],
    )
    base = PainSettings()
    for s in PAIN_SETTING_SPECS
        s.key in GUI_BROADBAND_SETTINGS && continue
        if s.group == "Blocking" && !any(x -> x.key == "blocking", f)   # the form first, then its constants
            push!(
                f,
                _F(
                    "blocking",
                    "Numerics: Blocking",
                    "Blocking form",
                    "",
                    :choice,
                    ["run", "blocking"],
                    "R2",
                    "Form of the blocking rise: R2 (default) is NASA's fuselage form, at most +4.1 dB; R1 is Eq. 43 as printed, only to reproduce CR-3813's runs.";
                    choices = ["R2", "R1"],
                ),
            )
        end
        v = getfield(base, s.key)
        push!(
            f,
            _F(
                "settings." * String(s.key),
                "Numerics: " * s.group,
                s.label,
                s.unit,
                s.kind,
                ["settings", String(s.key)],
                v isa Symbol ? String(v) : _gstr(v),
                s.tip;
                choices = s.choices,
            ),
        )
    end
    return f
end

# ---- project dictionaries ------------------------------------------------------------------------------------------

_load_project_dict(path::AbstractString) = JSON3.read(read(path, String), Dict{String,Any})

function _path_get(d, path::Vector{String})
    x = d
    for k in path
        x isa AbstractDict || return nothing
        haskey(x, k) || return nothing
        x = x[k]
    end
    return x
end

function _path_set!(d::AbstractDict, path::Vector{String}, v)
    x = d
    for k in path[1:(end-1)]
        (haskey(x, k) && x[k] isa AbstractDict) || (x[k] = Dict{String,Any}())
        x = x[k]
    end
    x[path[end]] = v
    return d
end

function _path_delete!(d::AbstractDict, path::Vector{String})
    x = _path_get(d, path[1:(end-1)])
    x isa AbstractDict && delete!(x, path[end])
    return d
end

"""A loaded value without its provenance tag ({"value": v, "tag": t} → v)."""
_untag(v) = v isa AbstractDict && haskey(v, "value") ? v["value"] : v

# Other places the code reads a value from when the field's own path is absent (cabin aliases, then the fuselage / air /
# propeller_placement / cabin.structure objects; the band cards at the top level or in cabin), in the code's order
# (aircraft_provenance.jl). Keyed by field key.
const _GUI_ALT_KEYS = Dict(
    "L_m" => ["L"],
    "a_m" => ["a"],
    "r_p_m" => ["r_p"],
    "z_p_m" => ["z_p"],
    "L_c_m" => ["L_c"],
    "d_m" => ["d"],
    "rho_kg_m3" => ["ρ0", "rho0"],
    "c0_mps" => ["c0"],
    "eta_n_bare" => ["η_n_bare"],
    "C_struc" => ["C"],
    "m_wall_kg_m2" => ["m_wall"],
    "NY" => ["ny"],
    "bb_alpha" => ["bb_α"],
)
const _GUI_ALT_PATHS = Dict(
    "L_c_m" => [["fuselage", "L_c_m"]],
    "d_m" => [["fuselage", "d_m"]],
    "rotation_direction" => [["propeller_placement", "rotation_direction"]],
    "rho_kg_m3" => [["air", "rho_kg_m3"], ["air", "rho0"]],
    "c0_mps" => [["air", "c0_mps"], ["air", "c0"]],
    "rho_ext_kg_m3" => [["air", "rho_ext_kg_m3"]],
    "rho_int_kg_m3" => [["air", "rho_int_kg_m3"]],
    "c_ext_mps" => [["air", "c_ext_mps"]],
    "c_int_mps" => [["air", "c_int_mps"]],
    "bands_Hz" => [["bands"], ["cabin", "bands_Hz"]],
    "eta_r_band" => [["η_r_band"], ["cabin", "eta_r_band"]],
    "eta_n_band" => [["η_n_band"], ["cabin", "eta_n_band"]],
)

"""The value the code would read for a field: its own path, else an alias or a fallback object."""
function _effective_get(project, spec)
    v = _path_get(project, spec.path)
    v === nothing || return v
    if spec.path[1] == "cabin" && length(spec.path) == 2   # cabin aliases and cabin.structure before fallback objects
        k = spec.path[2]
        for alt in get(_GUI_ALT_KEYS, k, String[])
            v = _path_get(project, ["cabin", alt])
            v === nothing || return v
        end
        for sp in (APPD_INPUT_SPECS..., APPD_DECK_SPECS...)
            sp.name == k || continue
            for key in sp.keys
                v = _path_get(project, ["cabin", String(key)])
                v === nothing || return v
            end
            for key in sp.keys
                v = _path_get(project, ["cabin", "structure", String(key)])
                v === nothing || return v
            end
        end
    end
    for p in get(_GUI_ALT_PATHS, spec.key, Vector{String}[])
        v = _path_get(project, p)
        v === nothing || return v
    end
    return nothing
end

# ---- text ↔ value ----------------------------------------------------------------------------------------------------

function _value_text(spec, v)
    v === nothing && return spec.default
    v = _untag(v)
    spec.kind === :list && return join((_gstr(x) for x in v), ", ")
    if spec.kind === :bandmap
        v isa AbstractDict || return join((_gstr(x) for x in v), ", ")
        ks = sort(collect(keys(v)); by = k -> something(tryparse(Float64, string(k)), Inf))
        return join(("$(k): $(_gstr(v[k]))" for k in ks), ", ")
    end
    spec.kind === :elements && return _elements_text(v)
    spec.kind === :table && return _insulation_rows_text(v)
    spec.kind === :bool && return string(v == true || v == "true")
    v isa AbstractDict && return string(get(v, "path", get(v, "file", "")))   # insulation table given as an object
    return _gstr(v)
end

function _elements_text(els)
    lines = String[]
    for el in els
        t = lowercase(String(get(el, "type", get(el, "kind", ""))))
        # a value the project leaves out stays out of the text, so the field shows it is missing instead of 0
        # (`_parse_elements` then asks for it; GitHub #8)
        if t in ("insulation", "insulation_layer", "layer")
            th = get(el, "thickness_m", get(el, "thickness", nothing))
            push!(lines, "insulation" * (th === nothing ? "" : " " * _gstr(th)))
        else
            m = get(el, "m_kg_m2", get(el, "m", nothing))
            η = get(el, "eta", get(el, "η", nothing))
            # without its mass the line shows no number at all, so a loss factor is never read back as the mass
            push!(lines, m === nothing ? "limp_mass" : "limp_mass " * _gstr(m) * (η === nothing ? "" : " " * _gstr(η)))
        end
    end
    return join(lines, "\n")
end

function _parse_elements(txt::AbstractString, label)
    els = Any[]
    for (i, ln) in enumerate(split(txt, '\n'))
        p = split(strip(ln))
        isempty(p) && continue
        t = lowercase(p[1])
        num(j) =
            (x = tryparse(Float64, p[j]); x === nothing ? error("$label, line $i: \"$(p[j])\" is not a number") : x)
        if t in ("insulation", "layer")
            length(p) == 2 || error("$label, line $i: \"insulation <thickness m>\"")
            push!(els, Dict{String,Any}("type" => "insulation", "thickness_m" => num(2)))
        elseif t in ("limp_mass", "limp", "septum", "facing")
            length(p) in (2, 3) || error("$label, line $i: \"limp_mass <kg/m²> [η]\"")
            el = Dict{String,Any}("type" => "limp_mass", "m_kg_m2" => num(2))
            length(p) == 3 && (el["eta"] = num(3))
            push!(els, el)
        else
            error("$label, line $i: element type must be insulation or limp_mass (got \"$(p[1])\")")
        end
    end
    return els
end

"""Field text → value (`nothing` for blank optional fields and for "auto" choices). Errors name the field."""
function _parse_field(spec, txt::AbstractString)
    s = strip(txt)
    lab = spec.label
    if isempty(s)
        (spec.optional || spec.kind in (:list, :bandmap, :text, :elements, :table)) && return nothing
        error("$lab: a value is needed")
    end
    k = spec.kind
    if k === :float
        x = tryparse(Float64, s)
        x === nothing && error("$lab: \"$s\" is not a number")
        return x
    elseif k === :int
        x = tryparse(Float64, s)
        (x === nothing || !isinteger(x)) && error("$lab: \"$s\" is not a whole number")
        return Int(x)
    elseif k === :bool
        s in ("true", "false") || error("$lab: true or false")
        return s == "true"
    elseif k === :choice
        s in spec.choices || error("$lab: one of $(join(spec.choices, ", "))")
        s == "auto" && spec.path[1] != "settings" && return nothing   # "auto" = not given (the code decides)
        return spec.path[end] == "rotation_direction" ? parse(Int, s) : String(s)
    elseif k === :list
        xs = Float64[]
        for t in split(s, r"[,\s;]+"; keepempty = false)
            x = tryparse(Float64, t)
            x === nothing && error("$lab: \"$t\" is not a number")
            push!(xs, x)
        end
        return xs
    elseif k === :elements
        return _parse_elements(s, lab)
    elseif k === :table
        return _parse_insulation_rows(s, lab)
    elseif k === :bandmap   # "1000: 0.02, 1250: 0.03" (band → value) or a list, one value per band centre
        occursin(':', s) || return _parse_field((; spec..., kind = :list), s)
        d = Dict{String,Any}()
        for t in split(s, r"[,;]+"; keepempty = false)
            kv = split(t, ':')
            length(kv) == 2 || error("$lab: \"$(strip(t))\" is not \"band: value\"")
            f = tryparse(Float64, strip(kv[1]))
            x = tryparse(Float64, strip(kv[2]))
            (f === nothing || x === nothing) && error("$lab: \"$(strip(t))\" is not \"band: value\"")
            d[_gstr(isinteger(f) ? Int(f) : f)] = x
        end
        return d
    else
        return String(s)
    end
end

_same(a, b) =
    a === nothing || b === nothing ? a === b :
    (a isa Number && b isa Number) ? a == b :
    (a isa AbstractVector && b isa AbstractVector) ? length(a) == length(b) && all(_same.(a, b)) :
    (a isa AbstractDict && b isa AbstractDict) ? keys(a) == keys(b) && all(_same(a[k], b[k]) for k in keys(a)) :
    string(a) == string(b)

# ---- GUI state ---------------------------------------------------------------------------------------------------------

"""Field texts of a project: the project's value where it gives one, else the code default."""
function gui_field_values(project::AbstractDict)
    vals = Dict{String,String}()
    tr = _path_get(project, ["cabin", "trim"])
    stack = _path_get(project, ["cabin", "trim_stack"])
    stack === nothing && _untag(tr) isa AbstractDict && (stack = tr)   # a stack given under cabin.trim
    for spec in gui_input_specs()
        if length(spec.path) >= 3 && spec.path[2] == "trim_stack"
            sub = stack === nothing ? nothing : _path_get(stack, spec.path[3:end])
            if spec.key == "trim_sidewall" && sub === nothing && stack !== nothing && haskey(stack, "elements")
                sub = stack["elements"]   # single stack form: elements at the top
            end
            vals[spec.key] = spec.key == "trim_mech" ? string(sub !== nothing) : _value_text(spec, sub)
        elseif spec.key == "trim"
            vals[spec.key] = stack !== nothing ? "stack" : _value_text(spec, tr)
        else
            vals[spec.key] = _value_text(spec, _effective_get(project, spec))
        end
    end
    _gui_prefill!(vals, project)
    return vals
end

_blank(vals, k) = isempty(strip(get(vals, k, "")))

"""
Fill the fields a project leaves out with the value the code used for them before 2026-12-16, when a blank meant "fall
back" (author 2026-12-16: "show what those exact values are and should be prefilled rather than blank"). Each is then an
input in its own right and is written to the project: the cavity length is the structure length, the cabin air the
project's single air (ρ0, c0), the outside air the propeller's, the floor angle the printed aircraft nearest in radius,
the section areas t/c at every station, the end plates 13 mm of insulation, the insulation table NASA's deck, and the
mode source, structural solver and trim what "auto" resolved to for an aircraft run.
"""
function _gui_prefill!(vals::AbstractDict, project::AbstractDict)
    _blank(vals, "L_c_m") && (vals["L_c_m"] = get(vals, "L_m", ""))
    for (k, single, nasa) in
        (("rho_int_kg_m3", "rho_kg_m3", NASA_DEFAULTS.rho_kg_m3), ("c_int_mps", "c0_mps", NASA_DEFAULTS.c0_mps))
        _blank(vals, k) || continue
        v = _effective_get(project, (; key = single, path = ["cabin", single]))
        vals[k] = _gstr(v === nothing ? nasa : _untag(v))
    end
    # the outside air: the propeller's, else the project's outside air for the wall, else its single air (what the wall
    # took before 2026-12-16); the propeller and the wall share one outside air since then (`gui_air_note` says so)
    for (k, ext, single) in (("op_rho", "rho_ext_kg_m3", "rho_kg_m3"), ("op_c0", "c_ext_mps", "c0_mps"))
        sp = only(filter(s -> s.key == k, gui_input_specs()))
        _path_get(project, sp.path) === nothing || continue
        v = _effective_get(project, (; key = ext, path = ["cabin", ext]))
        v === nothing && (v = _effective_get(project, (; key = single, path = ["cabin", single])))
        v === nothing || (vals[k] = _gstr(_untag(v)))
    end
    if _blank(vals, "theta0_deg") || lowercase(strip(vals["theta0_deg"])) == "auto"
        a = tryparse(Float64, strip(get(vals, "a_m", "")))
        vals["theta0_deg"] = a === nothing ? "" : _gstr(auto_floor_angle(a).theta0_deg)
    end
    # "auto" in a project file (the pipeline still reads it) is resolved as an aircraft run resolves it
    _auto(k) = _blank(vals, k) || lowercase(strip(vals[k])) == "auto"
    _auto("cabin_blocks") && (vals["cabin_blocks"] = "parametric")
    _auto("structural_solver") &&
        (vals["structural_solver"] = vals["cabin_blocks"] == "surrogate" ? "table_d1" : "appd")
    _auto("trim") && (vals["trim"] = "bare")
    _blank(vals, "trim_endplates") && (vals["trim_endplates"] = "insulation 0.013")
    _blank(vals, "trim_insulation_table") &&
        (vals["trim_insulation_table"] = _insulation_rows_text(default_insulation_table()))
    vals["eta_r_measured"] = string(!_blank(vals, "eta_r_band"))
    vals["eta_n_measured"] = string(!_blank(vals, "eta_n_band"))
    return vals
end

# ---- the insulation table as text: one band per line, f λ α φ |W| (the columns of PAIN cards 22–33) ------------------

const _INSULATION_COLUMNS = "f [Hz], wavelength [m], attenuation [dB/m], phase of W [deg], |W| [rayl]"

_insulation_rows_text(t::InsulationTable) = join(
    (
        join(_gstr.((t.f_Hz[i], t.lambda_m[i], t.alpha_dB_per_m[i], t.phi_deg[i], t.W_rayl[i])), "  ") for
        i in eachindex(t.f_Hz)
    ),
    "\n",
)

function _insulation_rows_text(v)
    v === nothing && return ""
    if v isa AbstractDict && (haskey(v, "rows") || haskey(v, :rows))
        rows = haskey(v, "rows") ? v["rows"] : v[:rows]
        return join((join(_gstr.(Float64.(r)), "  ") for r in rows), "\n")
    end
    t = try
        first(_resolve_insulation_table(v))          # a file named in the project
    catch e
        return "# " * sprint(showerror, e)           # shown on the field, which is then red until rows are given
    end
    # A named file stays a file (review of 2026-12-17): shown as "file <path>", with "per_band" when the project says
    # its rows are bands; turning it into rows would read a curve (such as Fig. A-2) as bands, or refuse it.
    path = v isa AbstractString ? String(v) : string(something(_dict_get(v, :path, nothing), _dict_get(v, :file, "")))
    return "file " * path * (t.per_band ? " per_band" : "")
end

# "file <path>" or "file <path> per_band": a table in a file, kept as the file (nothing if the text is rows)
function _insulation_file_line(txt::AbstractString)
    lines = [strip(l) for l in split(txt, '\n') if !isempty(strip(l)) && !startswith(strip(l), "#")]
    (length(lines) == 1 && startswith(lines[1], "file ")) || return nothing
    rest = strip(lines[1][6:end])
    per_band = endswith(rest, " per_band")
    per_band && (rest = strip(rest[1:(end-length(" per_band"))]))
    return (; path = String(rest), per_band)
end

function _parse_insulation_rows(txt::AbstractString, label)
    fl = _insulation_file_line(txt)
    if fl !== nothing   # a table in a file: checked by loading it as a run will, then kept as the file
        d = Dict{String,Any}("path" => fl.path)
        fl.per_band && (d["per_band"] = true)
        try
            _resolve_insulation_table(d)
        catch e
            error("$label: " * sprint(showerror, e))
        end
        return d
    end
    rows = Vector{Float64}[]
    for (i, ln) in enumerate(split(txt, '\n'))
        if startswith(strip(ln), "#")
            length(split(txt, '\n'; keepempty = false)) == 1 && error("$label: $(lstrip(strip(ln), ['#', ' ']))")
            continue
        end
        p = split(strip(ln), r"[,\s;]+"; keepempty = false)
        isempty(p) && continue
        length(p) == 5 || error("$label, line $i: five numbers are needed ($_INSULATION_COLUMNS)")
        r = map(p) do t
            x = tryparse(Float64, t)
            x === nothing && error("$label, line $i: \"$t\" is not a number")
            x
        end
        all(>(0), r[[1, 2, 3, 5]]) ||
            error("$label, line $i: frequency, wavelength, attenuation and |W| must be positive")
        isempty(rows) || r[1] > rows[end][1] || error("$label, line $i: the frequencies must increase")
        push!(rows, r)
    end
    length(rows) ≥ 2 || error("$label: at least two bands are needed")
    _check_band_rows(first.(rows), label)   # PAIN's cards 22–33: one row per 1/3-octave band, none left out (ISSUE-057)
    return rows
end

"""
    gui_build_project(base, values) -> Dict

The project to run: `base` (the loaded project) with every changed field written. Unchanged fields keep the loaded
value and tag; a value equal to the code default is not added; blank optional fields are removed. Trim "stack" writes
`cabin.trim_stack` from the stack fields. Since 2026-12-16 the air is written whole: the Flight tab's outside air is also
the wall's outside air (`cabin.rho_ext_kg_m3`, `c_ext_mps`), and the cabin air is also the single air `cabin.rho_kg_m3`,
`c0_mps` (which the cabin modes take). A measured η per band is written only while its switch is on.
"""
function gui_build_project(base::AbstractDict, values::AbstractDict)
    proj = deepcopy(base)
    specs = gui_input_specs()
    errs = String[]
    parsed = Dict{String,Any}()
    stack = get(values, "trim", "") == "stack"
    mech = stack && get(values, "trim_mech", "false") == "true"
    # grey fields whose text the run does not read: set to `nothing` below while their switch is off
    measured_off(k) =
        k in ("eta_r_band", "eta_n_band") &&
        get(values, k == "eta_r_band" ? "eta_r_measured" : "eta_n_measured", "false") != "true"
    for spec in specs
        try
            parsed[spec.key] = _parse_field(spec, get(values, spec.key, spec.default))
        catch e
            # a grey field the run does not read (`gui_input_state`: mode "unused", or a per-band η while its
            # measured switch is off) is not checked there, so its text must not stop a run: nothing stands in for the
            # η (set to `nothing` below anyway), the code default for a trim or mechanical field (not written unused)
            if measured_off(spec.key)
                parsed[spec.key] = nothing
            elseif (startswith(spec.key, "trim_") && !stack) || (startswith(spec.key, "mech_") && !mech)
                parsed[spec.key] = isempty(spec.default) ? nothing : _parse_field(spec, spec.default)
            else
                push!(errs, sprint(showerror, e))
            end
        end
    end
    isempty(errs) || error("Input errors:\n" * join(errs, "\n"))
    parsed["eta_r_measured"] == true || (parsed["eta_r_band"] = nothing)   # switch off: the program's η
    parsed["eta_n_measured"] == true || (parsed["eta_n_band"] = nothing)
    code_default = Dict{String,Any}()
    for spec in specs
        length(spec.path) >= 3 && spec.path[2] == "trim_stack" && continue
        spec.key == "trim" && continue
        spec.path[1] == "__gui" && continue          # window-only switches
        new = parsed[spec.key]
        old = _untag(_effective_get(base, spec))
        _same(new, old) && continue
        if new === nothing   # blank optional field: remove it wherever the code would find it
            _path_delete!(proj, spec.path)
            if spec.path[1] == "cabin" && length(spec.path) == 2
                for alt in get(_GUI_ALT_KEYS, spec.path[2], String[])
                    _path_delete!(proj, ["cabin", alt])
                end
            end
            for q in get(_GUI_ALT_PATHS, spec.key, Vector{String}[])
                _path_delete!(proj, q)
            end
            continue
        end
        dflt = get(code_default, spec.key) do
            isempty(spec.default) ? nothing : _parse_field(spec, spec.default)
        end
        old === nothing && _same(new, dflt) && continue
        _path_set!(proj, spec.path, new)
    end
    # The air (2026-12-16): one outside air, one cabin air
    for (k, dst) in
        (("op_rho", "rho_ext_kg_m3"), ("op_c0", "c_ext_mps"), ("rho_int_kg_m3", "rho_kg_m3"), ("c_int_mps", "c0_mps"))
        v = parsed[k]
        v === nothing && continue
        cab = get!(proj, "cabin", Dict{String,Any}())
        _same(_untag(get(cab, dst, nothing)), v) || (cab[dst] = v)
    end
    # Trim
    trim = parsed["trim"]
    old_stack = _path_get(base, ["cabin", "trim_stack"])
    old_trim = _path_get(base, ["cabin", "trim"])
    if trim == "stack"
        stack = Dict{String,Any}()
        old_stack isa AbstractDict && haskey(old_stack, "tag") && (stack["tag"] = old_stack["tag"])
        rows = parsed["trim_insulation_table"]
        if rows isa AbstractDict   # a table in a file: the loaded entry if it names the same file, else the file
            old_tab = old_stack isa AbstractDict ? get(old_stack, "insulation_table", nothing) : nothing
            old_d = old_tab isa AbstractString ? Dict{String,Any}("path" => old_tab) : old_tab
            same_file =
                old_d isa AbstractDict &&
                string(get(old_d, "path", get(old_d, "file", ""))) == rows["path"] &&
                (get(old_d, "per_band", false) === true) == (get(rows, "per_band", false) === true)
            stack["insulation_table"] = same_file ? old_tab : rows
        elseif rows !== nothing
            deck = default_insulation_table()
            same =
                length(rows) == length(deck.f_Hz) && all(
                    rows[i] ==
                    [deck.f_Hz[i], deck.lambda_m[i], deck.alpha_dB_per_m[i], deck.phi_deg[i], deck.W_rayl[i]] for
                    i in eachindex(rows)
                )
            old_tab = old_stack isa AbstractDict ? get(old_stack, "insulation_table", nothing) : nothing
            oget(k, d) = old_tab isa AbstractDict ? get(old_tab, k, d) : d
            stack["insulation_table"] = Dict{String,Any}(
                "name" => same ? deck.name : String(oget("name", "user table")),
                "density_kg_m3" =>
                    same ? deck.density : float(oget("density_kg_m3", oget("density", deck.density))),
                "rows" => rows,
            )
        end
        sw = parsed["trim_sidewall"]
        (sw === nothing || isempty(sw)) &&
            error("Input errors:\nStack: sidewall elements: at least one element is needed")
        stack["sidewall"] = Dict{String,Any}("elements" => sw)
        ep = parsed["trim_endplates"]
        ep === nothing || isempty(ep) || (stack["endplates"] = Dict{String,Any}("elements" => ep))
        if parsed["trim_mech"] == true
            stack["mechanical"] =
                Dict{String,Any}(k => parsed["mech_"*k] for k in ("m_t", "h_t", "c_t", "eta_t", "N_points", "n_lines"))
        end
        cab = get!(proj, "cabin", Dict{String,Any}())
        if old_stack === nothing && _untag(old_trim) isa AbstractDict && _same(stack, old_trim)
            # the loaded stack sat under cabin.trim and is unchanged: the file stays as loaded
        else
            _same(stack, old_stack) || (cab["trim_stack"] = stack)
            delete!(cab, "trim")   # a stack under cabin.trim moves to trim_stack; a plain trim would only mislead
        end
    else
        _path_delete!(proj, ["cabin", "trim_stack"])
        if _untag(old_trim) isa AbstractDict || !_same(trim, _untag(old_trim))
            trim === nothing ? _path_delete!(proj, ["cabin", "trim"]) : _path_set!(proj, ["cabin", "trim"], trim)
        end
    end
    return proj
end

"""Top-level project keys the code does not read (said when a project is opened, so no value is taken as used)."""
const GUI_UNREAD_KEYS = (
    "grid",
    "harmonics",
    "acoustic_analogies",
    "fuselage.L_m",
    "fuselage.a_m",
    "fuselage.theta0_deg",
    "propeller_placement.r_p_m",
    "propeller_placement.phi_p_deg",
    "propeller_placement.z_p_m",
    "propeller.diameter_m",
    "propeller.airfoil_polar_files",
    "operating_point.altitude_m",
    "operating_point.pitch_deg",
)

function gui_unread_keys(project::AbstractDict)
    return [
        k for k in GUI_UNREAD_KEYS if _path_get(project, String.(split(k, '.'))) !== nothing &&
            !(k == "propeller.airfoil_polar_files" && isempty(_path_get(project, ["propeller", "airfoil_polar_files"])))
    ]
end

# ---- where each input comes from, and its row on the website (2026-12-16) ---------------------------------------------

"""Website user guide, with one anchor per input (`in-<key>`, `gui_input_anchor`); built by `site/build_site.jl`."""
const GUI_GUIDE_URL = "https://hoangf1.github.io/PAIN/user-guide.html"

"""Anchor of an input's row on the website's user guide: `in-` and the key, lower case, other characters as `-`."""
gui_input_anchor(key::AbstractString) = "in-" * strip(replace(lowercase(key), r"[^a-z0-9]+" => "-"), '-')

"""
The *Source of the default* column of `docs/guide/INPUTS_AND_SETTINGS.md`, keyed by field key: the one place the sources are
written, so the window's source line and the documents cannot drift (a field without a row gets ""). Read each time
(not cached: a cache would be filled when the window's start-up state is precompiled, with the document as it was then).
"""
function gui_input_sources()
    out = Dict{String,String}()
    path = normpath(joinpath(@__DIR__, "..", "..", "docs", "guide", "INPUTS_AND_SETTINGS.md"))
    byrow = Dict{String,String}()
    if isfile(path)
        for l in eachline(path)
            startswith(l, "| ") || continue
            cells = strip.(split(replace(l, "\\|" => "\u0001"), '|'))
            length(cells) ≥ 8 || continue
            byrow[cells[2]*"|"*cells[3]] = replace(String(cells[7]), "\u0001" => "|", r"`" => "")
        end
    end
    for s in gui_input_specs()
        out[s.key] = get(byrow, s.group * "|" * s.label, "")
    end
    return out
end

"""Spec + value JSON the QML builds its tabs from: {"groups": [{"name", "fields": [...]}]}."""
function gui_inputs_json(values::AbstractDict)
    groups = Dict{String,Vector{Any}}()
    order = String[]
    src = gui_input_sources()
    for s in gui_input_specs()
        haskey(groups, s.group) || (push!(order, s.group); groups[s.group] = Any[])
        push!(
            groups[s.group],
            Dict(
                "key" => s.key,
                "label" => s.label,
                "unit" => s.unit,
                "kind" => String(s.kind),
                "choices" => s.choices,
                "tip" => s.tip,
                "value" => get(values, s.key, s.default),
                "default" => s.default,
                "source" => get(src, s.key, ""),
                "link" => GUI_GUIDE_URL * "#" * gui_input_anchor(s.key),
            ),
        )
    end
    return JSON3.write(Dict("groups" => [Dict("name" => g, "fields" => groups[g]) for g in order]))
end

# ---- what each field shows (2026-12-16) --------------------------------------------------------------------------------
#
# Author 2026-12-16: every value a run uses is shown; a value computed from other inputs, or a NASA value fixed in the code,
# is greyed out and cannot be typed over; an input a run needs and that is empty or wrong is red, and Run waits for it.
#
# Modes: "input" (white, typed), "computed" (grey: from other inputs), "nasa" (grey: NASA's value in the code), "unused"
# (grey: not used with the other choices). A computed or NASA field that a loaded project gives is an input (white); emptied,
# it is computed again.

const _GUI_DECK_KEYS = Tuple(sp.name for sp in APPD_DECK_SPECS)
const _TABLE8_DEFAULT = "data/cr3813/anopp_table8_spl_dB.csv"

_num(vals, k) = tryparse(Float64, strip(get(vals, k, "")))

"""
Axial truncation of the cabin modes per tone, ⌈2ω_H L_c/(π c_int)⌉ (`axial_truncation`), as the Eq. (8) tone sum
computes it (`tone_mean_square_pressure`); the high-frequency and band paths take the band's upper edge instead.
"""
function _gui_q_max_text(vals)
    B, n, Lc, ci = _num(vals, "num_blades"), _num(vals, "rpm"), _num(vals, "L_c_m"), _num(vals, "c_int_mps")
    nH = _num(vals, "n_harmonics")
    any(x -> x === nothing || !isfinite(x) || x <= 0, (B, n, Lc, ci, nH)) &&
        return "(needs blades, shaft speed, harmonics, cavity length and cabin sound speed)"
    (isinteger(nH) && nH <= 200) || return "(needs a whole number of harmonics, at most 200)"
    bpf = B * n / 60
    return join((string(axial_truncation(2π * H * bpf, Lc, ci)) for H = 1:Int(nH)), ", ") *
           " (Eq. 8 tone sum, H = 1…$(Int(nH)))"
end

"""Section area / chord² per station when the project gives none: t/c at every station (`_station_area_over_chord2`)."""
function _gui_area_text(vals)
    n = length(split(strip(get(vals, "radii_m", "")), r"[,\s;]+"; keepempty = false))
    tc = _num(vals, "thickness_over_chord")
    (n == 0 || tc === nothing) && return "(needs the station radii and thickness / chord)"
    return join(fill(_gstr(tc), n), ", ")
end

"""The wall mass the run uses (`wall_mass_used`, the pipeline's own rule), from the other fields."""
function _gui_wall_mass_text(base, vals)
    try
        proj = gui_build_project(base, merge(vals, Dict("m_wall_kg_m2" => "")))
        L, a, θ0 = _num(vals, "L_m"), _num(vals, "a_m"), _num(vals, "theta0_deg")
        any(isnothing, (L, a, θ0)) && return "(needs the structure length, radius and floor angle)"
        ov = Dict{Symbol,Float64}()
        for sp in (APPD_INPUT_SPECS..., APPD_DECK_SPECS...)
            spec = (; key = sp.name, path = ["cabin", sp.name])
            v = _effective_get(proj, spec)
            v === nothing || (ov[Symbol(sp.name)] = float(_untag(v)))
        end
        tr = get(vals, "trim", "bare")
        trim_used = tr == "phase3" ? :phase3 : tr == "stack" ? :custom : :bare
        wm = wall_mass_used(
            NaN,
            trim_used,
            FuselageGeometry(L, a, θ0),
            ov,
            Symbol(get(vals, "structural_solver", "appd")),
        )
        return _gstr(round(wm.m; sigdigits = 5))
    catch e
        return "(fix the inputs above first)"
    end
end

"""
    gui_input_state(base, values) -> Dict

Per field: `mode`, the `text` a grey field shows, `missing` (a needed input is empty) and `error` (its text does not
parse), plus `missing_labels`, the inputs Run waits for. `base` is the loaded project (for the computed wall mass).
"""
function gui_input_state(base::AbstractDict, values::AbstractDict)
    vals = Dict{String,String}(String(k) => String(v) for (k, v) in values)
    stack = get(vals, "trim", "") == "stack"
    mech = stack && get(vals, "trim_mech", "false") == "true"
    cal = get(vals, "anopp_table8_calibrate", "false") == "true"
    decks_given = any(k -> !_blank(vals, k), _GUI_DECK_KEYS)
    fields = Dict{String,Any}()
    missing = String[]
    for s in gui_input_specs()
        k = s.key
        blank = _blank(vals, k)
        mode, text = "input", ""
        if (startswith(k, "trim_") && !stack)
            mode, text = "unused", "used only when Trim is stack"
        elseif startswith(k, "mech_") && !mech
            mode, text = "unused", "used only with the mechanical path on (Trim stack)"
        elseif k == "anopp_table8_csv" && !cal
            mode, text = "unused", "used only when scaling to Table 8"
        elseif k in _GUI_DECK_KEYS && !decks_given
            mode, text = "unused",
            "NASA's card form, not used: the structure is given by the inputs above (a project file may give all eight instead)"
        elseif k in ("eta_r_band", "eta_n_band") &&
               get(vals, k == "eta_r_band" ? "eta_r_measured" : "eta_n_measured", "false") != "true"
            mode, text = "computed",
            k == "eta_r_band" ? "computed by the program: Eqs. (79)–(82)" : "computed by the program: Eq. (77)"
        elseif blank && k == "area_over_chord2"
            mode, text = "computed", _gui_area_text(vals)
        elseif blank && k == "q_max"
            mode, text = "computed", _gui_q_max_text(vals)
        elseif blank && k == "m_wall_kg_m2"
            mode, text = "computed", _gui_wall_mass_text(base, vals)
        elseif blank && k == "bands_Hz"
            mode, text = "nasa", join((_gstr(round(Int, nominal_band_centre(f))) for f in default_bands()), ", ")
        elseif blank && k == "anopp_table8_csv"
            mode, text = "nasa", _TABLE8_DEFAULT
        end
        err = ""
        if mode == "input" && !blank
            try
                _parse_field(s, vals[k])
            catch e
                err = sprint(showerror, e)
            end
        end
        miss = mode == "input" && blank
        (miss || !isempty(err)) && push!(missing, s.group * ": " * s.label)
        fields[k] = Dict("mode" => mode, "text" => text, "missing" => miss, "error" => err)
    end
    return Dict("fields" => fields, "missing_labels" => missing)
end

gui_input_state_json(base::AbstractDict, values::AbstractDict) = JSON3.write(gui_input_state(base, values))

"""
A note when the window's one outside air is not what the project gave each side: the wall's outside air differs from the
propeller's (the window uses the propeller's for both), or the project gives no propeller air and the window takes its
outside or single air for the propeller too (the propeller took sea-level air before 2026-12-16).
"""
function gui_air_note(project::AbstractDict)
    notes = String[]
    for (op, ext, single, what, sea) in (
        ("rho_kg_m3", "rho_ext_kg_m3", "rho_kg_m3", "density", NASA_DEFAULTS.rho_kg_m3),
        ("c0_mps", "c_ext_mps", "c0_mps", "sound speed", NASA_DEFAULTS.c0_mps),
    )
        a = _path_get(project, ["operating_point", op])
        b = _effective_get(project, (; key = ext, path = ["cabin", ext]))
        if a !== nothing
            if b === nothing   # the wall took the single air before 2026-12-16
                s = _effective_get(project, (; key = single, path = ["cabin", single]))
                s0 = s === nothing ? sea : _untag(s)
                _same(float(_untag(a)), float(s0)) || push!(
                    notes,
                    "the wall takes the propeller's outside air $what ($(_gstr(_untag(a)))), not the project's single air ($(_gstr(s0))) as before",
                )
                continue
            end
            _same(_untag(a), _untag(b)) && continue
            push!(
                notes,
                "the outside air $what of the wall ($(_gstr(_untag(b)))) differs from the propeller's ($(_gstr(_untag(a)))); the window uses the propeller's for both",
            )
        else
            b === nothing && (b = _effective_get(project, (; key = single, path = ["cabin", single])))
            (b === nothing || _same(float(_untag(b)), float(sea))) && continue
            push!(
                notes,
                "the project gives no propeller air; the window takes its outside air $what $(_gstr(_untag(b))) for the propeller as well (it took $(_gstr(sea)) before)",
            )
        end
    end
    return join(notes, "; ")
end

"""BPF readout from the Propeller fields (B·rpm/60), or "" when they do not parse."""
function gui_bpf_text(values::AbstractDict)
    B = tryparse(Float64, strip(get(values, "num_blades", "")))
    n = tryparse(Float64, strip(get(values, "rpm", "")))
    (B === nothing || n === nothing) && return ""
    return "BPF = $(round(B * n / 60; digits=2)) Hz"
end

"""
    gui_run_args(base, values) -> (; project, path, kwargs)

Build the project, write it to a temporary file (removed by the caller) and return the `run_pain_pipeline` keywords.
"""
function gui_run_args(base::AbstractDict, values::AbstractDict)
    proj = gui_build_project(base, values)                    # names any field whose text does not parse
    need = gui_input_state(base, values)["missing_labels"]   # every input a run uses holds a value (2026-12-16)
    isempty(need) || error("Input errors:\n" * join(("$(l): a value is needed to run" for l in need), "\n"))
    st = get!(proj, "settings", Dict{String,Any}())
    st["broadband"] = false                         # Phase 130: GUI runs are tones only (GUI_BROADBAND_SETTINGS)
    run = get(proj, "run", Dict{String,Any}())
    blk = uppercase(String(get(run, "blocking", "R2"))) == "R1" ? R1 : R2
    # the Harmonics field as shown, not a constant: the project may leave run.n_harmonics out (GitHub #8)
    nHf = _num(values, "n_harmonics")
    (nHf === nothing || !isinteger(nHf) || nHf < 1) && error("Harmonics: a whole number of at least 1 is needed to run")
    nH = Int(nHf)
    path, io = mktemp()
    write(io, JSON3.write(proj))
    close(io)
    return (;
        project = proj,
        path,
        kwargs = (; source = :aircraft, aircraft_json = path, blocking = blk, n_harmonics = nH),
    )
end
