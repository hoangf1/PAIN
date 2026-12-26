# Unit tests: no silent fallbacks to constants (CLAUDE.md, author 2026-12-22; GitHub #8). A required input left out is
# an error naming it; a documented default the run takes is listed (warnings and provenance). Each test removes one
# input and expects one or the other.

const _NSF_EX = joinpath(pkgdir(PAIN), "examples")
_nsf_project(name) = JSON3.read(read(joinpath(_NSF_EX, name), String), Dict{String,Any})

function _nsf_write(d)
    p = joinpath(UNIT_OUT, "nsf_$(time_ns()).json")
    write(p, JSON3.write(d))
    return p
end

_nsf_err(f) =
    try
        f()
        ""
    catch e
        sprint(showerror, e)
    end

@testset "propeller: a required input left out is an error naming it" begin
    base = _nsf_project("commander695a_cr178004.json")
    for (sec, key) in (
        ("operating_point", "forward_speed_mps"),
        ("operating_point", "rho_kg_m3"),
        ("operating_point", "c0_mps"),
        ("propeller", "num_blades"),
        ("propeller", "rpm"),
        ("propeller", "tip_radius_m"),
        ("propeller", "hub_radius_m"),
        ("propeller", "thickness_over_chord"),
        ("propeller", "pitch_offset_deg"),
        ("propeller", "radii_m"),
        ("propeller", "chord_m"),
        ("propeller", "twist_deg"),
    )
        d = deepcopy(base)
        delete!(d[sec], key)
        cfg = PAIN._load_aircraft_json(_nsf_write(d))
        @test occursin("$sec.$key is missing", _nsf_err(() -> PAIN._ccblade_setup(cfg)))
    end
    # the invented 12-station blade is gone, and stations must agree in number
    d = deepcopy(base)
    d["propeller"]["chord_m"] = d["propeller"]["chord_m"][1:(end-1)]
    @test occursin("one per station", _nsf_err(() -> PAIN._ccblade_setup(PAIN._load_aircraft_json(_nsf_write(d)))))
end

@testset "the helpers" begin
    @test PAIN._required((; a = 1), :a, "s") == 1
    @test PAIN._section((; propeller = (; rpm = 1)), :propeller).rpm == 1
    @test occursin("no operating_point section", _nsf_err(() -> PAIN._section((; propeller = 1), :operating_point)))
    @test occursin("s.b is missing", _nsf_err(() -> PAIN._required((; a = 1), :b, "s")))
    @test PAIN._propeller_default(:mu_Pa_s) == PAIN.AIR_MU_PA_S
    @test_throws ErrorException PAIN._propeller_default(:rpm)   # required inputs have no default
    @test PAIN._mech_required(Dict("η_t" => 0.1), (:eta_t, :η_t)) == 0.1
    @test occursin("mechanical.eta_t is missing", _nsf_err(() -> PAIN._mech_required(Dict(), (:eta_t, :η_t))))
    defs = NamedTuple[]
    @test PAIN._mech_listed!(defs, Dict("h" => 0.002), (:h,), 0.001, "x") == 0.002 && isempty(defs)
    @test PAIN._mech_listed!(defs, Dict(), (:h,), 0.001, "x") == 0.001 && defs[1].name == "trim_stack.mechanical.h"
    @test PAIN.warn_input_defaults!(NamedTuple[]) === nothing
    @test_logs (:warn, r"Run uses input defaults: a = 1") PAIN.warn_input_defaults!([(
        name = "a",
        value = 1,
        source = "s",
    )])
end

@testset "a value outside the physical range is an error naming the field" begin
    base = _nsf_project("commander695a_cr178004.json")
    for (sec, key, v, msg) in (
        ("propeller", "num_blades", 0, "propeller.num_blades must be a whole number"),
        ("propeller", "num_blades", 2.5, "propeller.num_blades must be a whole number"),
        ("propeller", "rpm", 0.0, "propeller.rpm must be more than 0"),
        ("propeller", "rpm", -3000.0, "propeller.rpm must be more than 0"),
        ("propeller", "hub_radius_m", 5.0, "propeller.hub_radius_m"),
        ("operating_point", "c0_mps", -1.0, "operating_point.c0_mps must be more than 0"),
        ("operating_point", "rho_kg_m3", 0.0, "operating_point.rho_kg_m3 must be more than 0"),
    )
        d = deepcopy(base)
        d[sec][key] = v
        @test occursin(msg, _nsf_err(() -> PAIN._ccblade_setup(PAIN._load_aircraft_json(_nsf_write(d)))))
    end
    d = deepcopy(base)
    for k in ("radii_m", "chord_m", "twist_deg")
        d["propeller"][k] = Float64[]
    end
    @test occursin("are empty", _nsf_err(() -> PAIN._ccblade_setup(PAIN._load_aircraft_json(_nsf_write(d)))))
    for sec in ("propeller", "operating_point")
        d = deepcopy(base)
        delete!(d, sec)
        @test occursin("no $sec section", _nsf_err(() -> PAIN._ccblade_setup(PAIN._load_aircraft_json(_nsf_write(d)))))
    end
    # a supersonic tip is warned, not refused
    d = deepcopy(base)
    d["propeller"]["rpm"] = 1.2 * d["operating_point"]["c0_mps"] / d["propeller"]["tip_radius_m"] * 60 / (2π)
    @test_logs (:warn, r"tip Mach number .* above 1") match_mode = :any PAIN._ccblade_setup(
        PAIN._load_aircraft_json(_nsf_write(d)),
    )
    # the cabin
    ok = (; L = 3.0, a = 0.5, theta0_deg = 56.6, ρ0 = 1.2, c0 = 340.0)
    @test PAIN._check_cabin_values(; ok...) === nothing
    for (k, v, msg) in (
        (:L, -1.0, "cabin.L_m"),
        (:a, 0.0, "cabin.a_m"),
        (:a, -0.5, "cabin.a_m"),
        (:theta0_deg, 0.0, "cabin.theta0_deg"),
        (:theta0_deg, -20.0, "cabin.theta0_deg"),
        (:theta0_deg, 180.0, "cabin.theta0_deg"),
        (:ρ0, 0.0, "cabin.rho_kg_m3"),
        (:c_ext, -1.0, "cabin.c_ext_mps"),
    )
        @test occursin(msg, _nsf_err(() -> PAIN._check_cabin_values(; ok..., (k => v,)...)))
    end
    # the insulation table of a project file
    sw = Dict("elements" => [Dict("type" => "insulation", "thickness_m" => 0.05)])
    rows = [[100.0, 1.0, 1.0, 10.0, 400.0], [125.0, 0.8, 2.0, 10.0, -400.0]]   # two adjacent 1/3-octave bands
    obj = Dict("sidewall" => sw, "insulation_table" => Dict("rows" => rows, "density_kg_m3" => 9.6))
    err = _nsf_err(() -> PAIN.parse_aircraft_trim_json(obj; cabin_a = 0.5, cabin_L = 2.0, cabin_theta0_deg = 60.0))
    @test occursin("row 2: the |W| must be more than 0", err)
    rows[2][5] = 400.0
    noden = Dict("sidewall" => sw, "insulation_table" => Dict("rows" => rows))   # no density: NASA's, listed
    pj = PAIN.parse_aircraft_trim_json(noden; cabin_a = 0.5, cabin_L = 2.0, cabin_theta0_deg = 60.0)
    @test any(r -> r.name == "trim_stack.insulation_table.density_kg_m3" && r.value == 9.6, pj.defaults)
    @test !any(r -> occursin("density", r.name), pj.input_rows)   # not recorded as given
    # a missing section in a run (the reviewer's finding: read before the setup, it was a bare KeyError)
    for sec in ("propeller", "operating_point")
        d = _nsf_project("aircraft_scale_hartzell_cabin_full.json")
        delete!(d, sec)
        @test occursin(
            "no $sec section",
            _nsf_err(() -> run_pain_pipeline(; source = :aircraft, aircraft_json = _nsf_write(d), n_harmonics = 1)),
        )
    end
    # in a run, before anything is computed
    d = _nsf_project("aircraft_scale_hartzell_cabin_full.json")
    d["cabin"]["a_m"] = -0.5
    @test occursin(
        "cabin.a_m must be more than 0",
        _nsf_err(() -> run_pain_pipeline(; source = :aircraft, aircraft_json = _nsf_write(d), n_harmonics = 1)),
    )
end

@testset "propeller: a listed default is listed" begin
    cfg = PAIN._load_aircraft_json(joinpath(_NSF_EX, "commander695a_cr178004.json"))
    defs = PAIN.propeller_input_defaults(cfg)
    # the project gives no viscosity: the run takes AIR_MU_PA_S and lists it
    @test any(r -> r.name == "operating_point.mu_Pa_s" && r.value == PAIN.AIR_MU_PA_S, defs)
    @test PAIN._ccblade_setup(cfg).μ == PAIN.AIR_MU_PA_S
    # given, it is not listed
    d = _nsf_project("commander695a_cr178004.json")
    d["operating_point"]["mu_Pa_s"] = 1.8e-5
    cfg2 = PAIN._load_aircraft_json(_nsf_write(d))
    @test isempty(PAIN.propeller_input_defaults(cfg2))
    @test PAIN._ccblade_setup(cfg2).μ == 1.8e-5
    # the static guard's substitution is listed; with allow_static it is not taken
    d["operating_point"]["forward_speed_mps"] = 0.0
    cfg3 = PAIN._load_aircraft_json(_nsf_write(d))
    @test any(
        r -> r.name == "operating_point.forward_speed_mps" && occursin("static guard", r.source),
        PAIN.propeller_input_defaults(cfg3),
    )
    @test isempty(PAIN.propeller_input_defaults(cfg3; allow_static = true))
    @test PAIN._ccblade_setup(cfg3).vinf_substituted
end

@testset "trim stack: listed defaults and required mechanical inputs" begin
    mat_free(obj) = PAIN.parse_aircraft_trim_json(obj; cabin_a = 0.254, cabin_L = 1.83, cabin_theta0_deg = 0.0)
    sw = Dict(
        "elements" =>
            [Dict("type" => "insulation", "thickness_m" => 0.05), Dict("type" => "limp_mass", "m_kg_m2" => 0.1)],
    )
    r = mat_free(Dict("sidewall" => sw))
    names = Set(d.name for d in r.defaults)
    @test "trim_stack.endplates" in names                       # no end plates: one 13 mm layer, listed
    @test "trim_stack.sidewall limp_mass eta" in names          # no η: 0.05, listed
    @test r.sidewall.elements[2].η == PAIN.LIMP_MASS_ETA_DEFAULT
    @test r.ends.elements[1].thickness == PAIN.END_PLATE_DEFAULT_LAYER_M
    # all given: nothing listed
    sw2 = Dict("elements" => [Dict("type" => "limp_mass", "m_kg_m2" => 0.1, "eta" => 0.02)])
    ends = Dict("elements" => [Dict("type" => "insulation", "thickness_m" => 0.02)])
    @test isempty(mat_free(Dict("sidewall" => sw2, "endplates" => ends)).defaults)
    # the mechanical path: each panel or connection input left out is an error naming it
    mech = Dict("m_t" => 0.1, "h_t" => 0.00079, "c_t" => 3200.0, "eta_t" => 0.05, "N_points" => 9, "n_lines" => 2)
    rm_ = mat_free(Dict("sidewall" => sw2, "endplates" => ends, "mechanical" => mech))
    @test rm_.mech !== nothing
    @test Set(d.name for d in rm_.defaults) ==
          Set(["trim_stack.mechanical.m", "trim_stack.mechanical.h", "trim_stack.mechanical.c_l"])   # the wall, listed
    for k in keys(mech)
        m2 = copy(mech)
        delete!(m2, k)
        err = _nsf_err(() -> mat_free(Dict("sidewall" => sw2, "endplates" => ends, "mechanical" => m2)))
        @test occursin("trim_stack.mechanical.$k is missing", err)
    end
end

@testset "air pairs and a propeller inside the fuselage" begin
    base = _nsf_project("atr72_500/atr72_500_cruise.json")
    d = deepcopy(base)
    delete!(d["cabin"], "c_ext_mps")   # the outside density without its sound speed
    err = _nsf_err(() -> run_pain_pipeline(; source = :aircraft, aircraft_json = _nsf_write(d), n_harmonics = 1))
    @test occursin("cabin.rho_ext_kg_m3 and cabin.c_ext_mps go together", err)
    # NASA's r_p on the ATR's 1.285 m cabin puts the propeller inside it (191 dB): the run warns, naming the fields
    # (an error is the author's decision, GitHub #22). The warning comes before the propeller is computed, so the run
    # is stopped there by a missing blade, to keep the test short.
    d = deepcopy(base)
    delete!(d["cabin"], "r_p_m")
    delete!(d["propeller"], "chord_m")
    @test_logs (:warn, r"the propeller disk reaches the fuselage.*r_p_m is not given") match_mode = :any begin
        _nsf_err(() -> run_pain_pipeline(; source = :aircraft, aircraft_json = _nsf_write(d), n_harmonics = 1))
    end
end

@testset "fields given where the run does not read them are named" begin
    cfg = JSON3.read(read(joinpath(_NSF_EX, "aircraft_scale_hartzell.json"), String))
    @test "fuselage.L_m" in PAIN.ignored_project_fields(cfg)
    @test isempty(PAIN.ignored_project_fields(Dict("cabin" => Dict("L_m" => 1.0))))
end

@testset "uncertainty: a sample's missing key takes the budget's nominal" begin
    nom = PAIN._budget_nominals(true)
    for k in (
        "eta_t",
        "C_struc",
        "eta_n_bare",
        "freq_scale",
        "cyl2d_node_tol",
        "q_max_delta",
        "blocking",
        "facing_side",
        "mech_conn",
        "G10_wavespeed",
        "allow_extrapolation",
    )
        @test haskey(nom, k) && haskey(PAIN._budget_nominals(false), k)
    end
    # the values the code held as constants until GitHub #8 are the budget's nominals
    @test (nom["eta_t"], nom["C_struc"], nom["freq_scale"], nom["blocking"], nom["G10_wavespeed"]) ==
          (0.05, 3.0, 1.0, 2.0, 3200.0)
end

@testset "GUI: a trim element's missing value stays missing" begin
    t = PAIN._elements_text([Dict("type" => "insulation"), Dict("type" => "limp_mass", "m_kg_m2" => 0.1)])
    @test t == "insulation\nlimp_mass 0.1"
    @test_throws ErrorException PAIN._parse_elements(t, "Stack: sidewall elements")
    # a loss factor without its mass is not shown as the mass (the review's finding)
    t2 = PAIN._elements_text([Dict("type" => "limp_mass", "eta" => 0.05)])
    @test t2 == "limp_mass"
    @test_throws ErrorException PAIN._parse_elements(t2, "Stack: sidewall elements")
end

@testset "defaults taken inside the chain are logged" begin
    _, rows = PAIN.with_defaults_taken() do
        PAIN._note_default!("settings.j2_fallback", 2.5e-4, "test")
        PAIN._note_default!("settings.j2_fallback", 2.5e-4, "test")   # listed once
    end
    @test length(rows) == 1 && rows[1].name == "settings.j2_fallback"
    # outside a log it is announced, not kept
    nm = "test_outside_$(time_ns())"
    @test_logs (:warn, Regex("Run uses input default: $nm = 1")) PAIN._note_default!(nm, 1, "outside")
    @test_logs PAIN._note_default!(nm, 1, "outside")   # once per name
    @test PAIN._defaults_log() === nothing
    # nested: the inner call returns only its own rows, the outer gets both
    (inner, outer_rows) = PAIN.with_defaults_taken() do
        PAIN._note_default!("a", 1, "s")
        _, r_in = PAIN.with_defaults_taken(() -> PAIN._note_default!("b", 2, "s"))
        r_in
    end
    @test [r.name for r in inner] == ["b"] && [r.name for r in outer_rows] == ["a", "b"]
    # each task has its own log
    t = @async PAIN.with_defaults_taken(() -> (yield(); PAIN._note_default!("t", 1, "s")))[2]
    _, mine = PAIN.with_defaults_taken(() -> (yield(); PAIN._note_default!("m", 1, "s")))
    @test [r.name for r in fetch(t)] == ["t"] && [r.name for r in mine] == ["m"]
end
