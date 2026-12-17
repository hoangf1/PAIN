# Unit tests: src/pain_settings.jl and src/gui_inputs.jl (Phase 127, 2026-11-04). Every run-path constant is a
# `PainSettings` field whose default is the literal it replaced; the GUI writes only changed fields to the project.
@testset "settings: defaults, specs, dict round trip" begin
    s = PainSettings()
    @test pain_settings() == s && c_omega() == 0.232 == C_OMEGA_THIRD_OCTAVE
    # the defaults are the literals the code used before Phase 127
    @test (s.grid_k_max, s.grid_ell_max, s.grid_k_p, s.grid_step_deg) == (16, 10, 8, 10.0)
    @test (s.block_c1, s.block_c2, s.block_c3, s.block_r2_scale, s.block_floor) == (0.3, 0.000224, 0.08, 0.8, 1.0)
    @test (s.num_src_times, s.n_rev_src, s.cyl2d_n_modes, s.n_struct_modes, s.c_cyl2d_mps) == (64, 2, 20, 32, CYL2D_C0)
    @test (s.appd_n_axial, s.appd_n_circ, s.appd_n_floor_max, s.appd_n_keep_shell, s.appd_n_keep_floor) ==
          (10, 12, 5, 5, 3)
    # every field has exactly one GUI spec, and every spec names a field
    keys_ = [x.key for x in PAIN_SETTING_SPECS]
    @test sort(keys_) == sort(collect(fieldnames(PainSettings))) && allunique(keys_)
    @test all(x.kind in (:float, :int, :bool, :choice) for x in PAIN_SETTING_SPECS)
    @test pain_settings_diff(s) == Dict{String,Any}()
    t = pain_settings_from_dict(
        Dict("block_r2_scale" => 1.0, "tone_model" => "auto", "broadband" => false, "grid_k_max" => "18"),
    )
    @test (t.block_r2_scale, t.tone_model, t.broadband, t.grid_k_max) == (1.0, :auto, false, 18)
    @test pain_settings_diff(t) ==
          Dict{String,Any}("block_r2_scale" => 1.0, "tone_model" => "auto", "broadband" => false, "grid_k_max" => 18)
    @test pain_settings_from_dict(pain_settings_diff(t)) == t
    @test_throws ErrorException pain_settings_from_dict(Dict("block_r3" => 1.0))   # a mistyped name is not dropped
end

@testset "settings reach the run-path sites" begin
    # blocking: Eq. (43) constants, the R2 factor and the floor
    γ = 30.0
    F1 = blocking_factor(γ; variant = R1)
    @test F1 == 10.0^(0.3 - 0.000224 * exp(0.08 * γ))
    @test with_pain_settings(() -> blocking_factor(γ; variant = R2), PainSettings(block_r2_scale = 1.0)) == F1
    @test with_pain_settings(() -> blocking_factor(γ; variant = R1), PainSettings(block_c1 = 0.0)) == 1.0   # floored
    @test with_pain_settings(() -> blocking_factor(γ; variant = R1), PainSettings(block_c1 = 0.0, block_floor = 0.5)) ≈
          F1 / 10^0.3
    # grid: GridSpec() and the step
    g = with_pain_settings(GridSpec, PainSettings(grid_k_max = 4, grid_ell_max = 3, grid_k_p = 2, grid_step_deg = 5.0))
    @test (g.k_max, g.ell_max, g.k_p, g.step_deg) == (4, 3, 2, 5.0) && PAIN.grid_divisor(g) == 36.0
    @test PAIN.grid_divisor(GridSpec()) == 18.0 && GridSpec(16, 10, 8).step_deg == 10.0
    fuse = FuselageGeometry(1.83, 0.508, 56.6)
    prop = PropellerPlacement(0.965, 90.0, 0.662)
    pts = grid_points(fuse, prop, g)
    @test length(pts) == 12 && maximum(p.alpha_deg for p in pts) ≈ 10.0                   # lines at 0°, 5°, 10°
    @test pts[1].x3 ≈ π * 0.508 / 36                                                     # axial step a·5°
    # c_ω and the default polar
    @test with_pain_settings(c_omega, PainSettings(c_omega = 0.3)) == 0.3
    @test PAIN._default_af(0.1, 1e5, 0.3) == (2π * 0.1, 0.01 + 0.15 * 0.01)
    @test PAIN._default_af(1.0, 1e5, 0.3)[1] == 2π * 0.35                                  # clamped
    @test with_pain_settings(
        () -> PAIN._default_af(0.1, 1e5, 0.3),
        PainSettings(polar_cl_slope = 5.0, polar_cd0 = 0.02),
    ) == (0.5, 0.02 + 0.15 * 0.01)
    # a whole run: R2 factor 1.0 against 0.8 scales every blocked amplitude where R2 is above its floor by 1.25
    r0 = run_pain_pipeline(; source = :synthetic, n_harmonics = 2)
    r1 = run_pain_pipeline(; source = :synthetic, n_harmonics = 2, settings = PainSettings(block_r2_scale = 1.0))
    m = r0.ff.amplitudes .> 0
    ratio = r1.ff.amplitudes[m] ./ r0.ff.amplitudes[m]
    @test all(x -> x ≈ 1.25 || x ≥ 1.0, ratio) && any(x -> x ≈ 1.25, ratio)
    @test r1.spectrum.harmonic_SPL_dB[1] > r0.spectrum.harmonic_SPL_dB[1]
    @test r0.spectrum.harmonic_SPL_dB ==
          run_pain_pipeline(; source = :synthetic, n_harmonics = 2, settings = PainSettings()).spectrum.harmonic_SPL_dB
    # broadband off and the tone model reach interior_spl
    r2 = run_pain_pipeline(; source = :synthetic, n_harmonics = 2, settings = PainSettings(broadband = false))
    @test occursin("tonal-only", r2.spectrum.notes) && r2.spectrum.harmonic_SPL_dB == r0.spectrum.harmonic_SPL_dB
    @test run_pain_pipeline(; source = :synthetic, n_harmonics = 2, settings = PainSettings(tone_model = :auto)).spectrum.tone_model ===
          :auto
    # PainInputs options
    r3 = run_pain_pipeline(;
        source = :synthetic,
        n_harmonics = 2,
        settings = PainSettings(q0_coupled = true, c_cyl2d_mps = 340.0),
    )
    @test r3.inputs.q0_coupled && r3.inputs.c_cyl2d == 340.0 && !r0.inputs.q0_coupled
    # CYL2D mode count
    @test length(
        run_pain_pipeline(; source = :synthetic, n_harmonics = 1, settings = PainSettings(cyl2d_n_modes = 8)).acoustic.modes,
    ) < length(r0.acoustic.modes)
    # the App. D cutoff cache keys on the settings appd_modes reads
    geo = AppDGeometry(fuse)
    a1 = PAIN.appd_modes_to_cutoff(geo, 300.0)
    a2 = with_pain_settings(() -> PAIN.appd_modes_to_cutoff(geo, 300.0), PainSettings(appd_n_keep_shell = 2))
    @test a1 !== a2 &&
          maximum(length(x.n_shell) for x in a2.modes.modes) ≤ 2 < maximum(length(x.n_shell) for x in a1.modes.modes)
    # η_n band floor and the j² fallback read the settings in scope
    @test with_pain_settings(() -> pain_settings().eta_n_band_floor_Hz, PainSettings(eta_n_band_floor_Hz = 125.0)) ==
          125.0
end

@testset "GUI input fields and the project builder" begin
    specs = gui_input_specs()
    @test allunique(s.key for s in specs) && allunique(Tuple(s.path) for s in specs)
    # Phase 130: every setting is a field except the broadband ones (GUI runs are tones only)
    @test count(s -> startswith(s.key, "settings."), specs) ==
          length(PAIN_SETTING_SPECS) - length(PAIN.GUI_BROADBAND_SETTINGS)
    @test all(k -> !any(s -> s.key == "settings.$k", specs), PAIN.GUI_BROADBAND_SETTINGS) &&
          :broadband in PAIN.GUI_BROADBAND_SETTINGS
    @test !any(s -> s.key in ("broadband_model", "bb_alpha", "bb_j2_scale", "spbl_anchor_H"), specs)
    @test all(s -> s.kind in (:float, :int, :bool, :choice, :list, :bandmap, :text, :elements, :table), specs)
    # every App. D structure input of the provenance layer is a field
    @test all(sp -> any(s -> s.key == sp.name, specs), (PAIN.APPD_INPUT_SPECS..., PAIN.APPD_DECK_SPECS...))
    base = PAIN._load_project_dict(joinpath(pkgdir(PAIN), "examples", "aircraft_scale_hartzell.json"))
    vals = gui_field_values(base)
    # 2026-12-16: the filled-in values are written (no hidden fallback); built again, the project stays as it is
    p1 = gui_build_project(base, vals)
    @test p1["cabin"]["L_c_m"] == 1.83 && p1["cabin"]["theta0_deg"] == 56.6 && p1["cabin"]["trim"] == "bare"
    @test gui_field_values(p1) == vals && PAIN._same(gui_build_project(p1, gui_field_values(p1)), p1)
    @test vals["radii_m"] == "0.085, 0.12, 0.16, 0.2, 0.24, 0.28, 0.32, 0.35, 0.37, 0.378"
    @test vals["settings.block_r2_scale"] == "0.8" && vals["anopp_table8_calibrate"] == "false"   # ISSUE-056: off unless a project turns it on
    # a changed field is written; a value equal to the code default is not added; blank optional removes
    v = copy(vals)
    v["rpm"] = "3000"
    v["C_struc"] = "2.5"
    v["settings.grid_k_max"] = "16"
    p = gui_build_project(base, v)
    @test p["propeller"]["rpm"] == 3000.0 && p["cabin"]["C_struc"] == 2.5 && !haskey(p, "settings")
    v["settings.tone_model"] = "auto"                                          # "auto" is a value of a setting
    @test gui_build_project(base, v)["settings"] == Dict{String,Any}("tone_model" => "auto")
    v["L_c_m"] = ""                                                            # emptied: not written, and a run waits for it
    @test !haskey(gui_build_project(base, v)["cabin"], "L_c_m")
    @test "Cabin: Cavity length L_c" in PAIN.gui_input_state(base, v)["missing_labels"]
    v["cabin_blocks"] = "auto"                                                 # "auto" is no longer a choice
    @test_throws ErrorException gui_build_project(base, v)
    v["cabin_blocks"] = "parametric"
    # errors name the field
    v["num_blades"] = "3.5"
    v["chord_m"] = "0.1, x"
    err = try
        gui_build_project(base, v)
        ""
    catch e
        sprint(showerror, e)
    end
    @test occursin("Blades B: \"3.5\" is not a whole number", err) &&
          occursin("Station chords: \"x\" is not a number", err)
    # a tagged project keeps its tags; a changed tagged value is written plain
    c = PAIN._load_project_dict(joinpath(pkgdir(PAIN), "examples", "commander695a_cr178004.json"))
    cv = gui_field_values(c)
    @test cv["cabin_blocks"] == "parametric" && cv["trim"] == "bare" && cv["t_skin_m"] == "0.0016"
    # its outside air is the propeller's, and the wall now takes it too (before, the wall's was the cabin's 1.225 / 343.2)
    @test cv["op_rho"] == "0.905" && cv["rho_int_kg_m3"] == "1.225" && cv["c_int_mps"] == "343.2"
    pc0 = gui_build_project(c, cv)
    @test pc0["cabin"]["rho_ext_kg_m3"] == 0.905 && pc0["cabin"]["c_ext_mps"] == 336.0
    @test pc0["cabin"]["rho_kg_m3"] == Dict("value" => 1.225, "tag" => "assumed")   # equal: the loaded value and tag stay
    @test PAIN._same(gui_build_project(pc0, gui_field_values(pc0)), pc0)
    cv["t_skin_m"] = "0.002"
    pc = gui_build_project(c, cv)
    @test pc["cabin"]["t_skin_m"] == 0.002 && pc["cabin"]["ell_frame_m"] == Dict("value" => 0.474, "tag" => "measured")
    # fallbacks and aliases: the value the code would read
    alt = Dict{String,Any}(
        "cabin" => Dict{String,Any}("L" => 2.0),
        "propeller_placement" => Dict{String,Any}("rotation_direction" => -1),
        "fuselage" => Dict{String,Any}("L_c_m" => 2.5),
    )
    av = gui_field_values(alt)
    @test av["L_m"] == "2.0" && av["rotation_direction"] == "-1" && av["L_c_m"] == "2.5"
    av["L_c_m"] = ""
    @test PAIN._path_get(gui_build_project(alt, av), ["fuselage", "L_c_m"]) === nothing    # removed where the code reads it
    # the propeller's blades, rpm and radii have no code default: blank is "not given", a typed value is written, and a
    # run without them names what is missing (2026-12-14)
    @test av["num_blades"] == "" && !haskey(gui_build_project(alt, av), "propeller")
    av["num_blades"] = "4"
    @test gui_build_project(alt, av)["propeller"]["num_blades"] == 4
    err = try
        gui_run_args(alt, av)
        ""
    catch e
        sprint(showerror, e)
    end
    @test occursin("Shaft speed: a value is needed to run", err) && !occursin("Blades B", err)
    # trim stack fields
    tv = copy(vals)
    tv["trim"] = "stack"
    tv["trim_sidewall"] = "insulation 0.05\nlimp_mass 1.2 0.1"
    tv["trim_mech"] = "true"
    ts = gui_build_project(base, tv)["cabin"]["trim_stack"]
    @test ts["sidewall"]["elements"] == [
        Dict("type" => "insulation", "thickness_m" => 0.05),
        Dict("type" => "limp_mass", "m_kg_m2" => 1.2, "eta" => 0.1),
    ]
    @test ts["mechanical"]["c_t"] == 3200.0 &&
          ts["endplates"]["elements"] == [Dict("type" => "insulation", "thickness_m" => 0.013)]
    @test ts["insulation_table"]["name"] == "PF-105 (App. D deck)" && length(ts["insulation_table"]["rows"]) == 21
    @test gui_field_values(gui_build_project(base, tv))["trim_sidewall"] == "insulation 0.05\nlimp_mass 1.2 0.1"
    tb = deepcopy(base)
    get!(Dict{String,Any}, tb, "cabin")["trim"] = "bare"
    @test !haskey(gui_build_project(tb, merge(gui_field_values(tb), Dict("trim" => "stack")))["cabin"], "trim")  # the stack replaces a plain trim
    tv["trim_sidewall"] = "foam 0.05"
    @test_throws ErrorException gui_build_project(base, tv)
    # bands: top level, where the code reads them first; η per band as "band: value" pairs or a list
    bsp = only(filter(s -> s.key == "eta_r_band", specs))
    @test bsp.path == ["eta_r_band"] && bsp.kind === :bandmap
    @test PAIN._parse_field(bsp, "1250: 0.03, 1000: 0.02") == Dict("1000" => 0.02, "1250" => 0.03)
    @test PAIN._value_text(bsp, Dict("1250" => 0.03, "1000" => 0.02)) == "1000: 0.02, 1250: 0.03"
    @test PAIN._parse_field(bsp, "0.02, 0.03") == [0.02, 0.03] && PAIN._parse_field(bsp, "") === nothing
    @test_throws ErrorException PAIN._parse_field(bsp, "1000: x")
    @test_throws ErrorException PAIN._parse_field(bsp, "1000: 0.02: 3")
    bc = Dict{String,Any}("cabin" => Dict{String,Any}("eta_r_band" => Dict("1000" => 0.02), "bands_Hz" => [1000.0]))
    bv = gui_field_values(bc)
    @test bv["eta_r_band"] == "1000: 0.02" && bv["bands_Hz"] == "1000.0"    # read from cabin.* when not at the top level
    @test bv["eta_r_measured"] == "true" && bv["eta_n_measured"] == "false"     # the switch shows a measured η is given
    bo = copy(bv)
    bo["eta_r_measured"] = "false"                              # switched off: the program's η
    @test PAIN._path_get(gui_build_project(bc, bo), ["cabin", "eta_r_band"]) === nothing
    bv["eta_r_band"] = ""
    @test PAIN._path_get(gui_build_project(bc, bv), ["cabin", "eta_r_band"]) === nothing
    ub = Dict{String,Any}("η_r_band" => Dict("1000" => 0.02))                  # the code's Greek alias at the top level
    ubv = gui_field_values(ub)
    @test ubv["eta_r_band"] == "1000: 0.02"
    ubv["eta_r_band"] = ""
    @test !haskey(gui_build_project(ub, ubv), "η_r_band")
    bv["eta_r_band"] = "1000: 0.05"
    @test gui_build_project(bc, bv)["eta_r_band"] == Dict("1000" => 0.05)
    @test PAIN._elements_text(PAIN._parse_elements("insulation 0.013\nlimp_mass 6.58", "x")) ==
          "insulation 0.013\nlimp_mass 6.58"
    # parse helpers
    sp = only(filter(s -> s.key == "rotation_direction", specs))
    @test PAIN._parse_field(sp, "-1") == -1 && PAIN._value_text(sp, Dict("value" => 1, "tag" => "assumed")) == "1"
    @test PAIN._untag(Dict("value" => 2.0, "tag" => "measured")) == 2.0 && PAIN._untag(3) == 3
    @test PAIN._gstr(0.1) == "0.1" && PAIN._gstr(3) == "3"
    d = Dict{String,Any}()
    PAIN._path_set!(d, ["a", "b"], 1)
    @test PAIN._path_get(d, ["a", "b"]) == 1 && PAIN._effective_get(d, sp) === nothing
    PAIN._path_delete!(d, ["a", "b"])
    @test PAIN._path_get(d, ["a", "b"]) === nothing
    @test PAIN._F("k", "G", "L", "", :float, ["x"], "1", "t").optional == false
    # unread keys, the QML spec JSON, BPF readout, run arguments
    @test "grid" in PAIN.gui_unread_keys(base) && "fuselage.L_m" in PAIN.gui_unread_keys(base)
    j = PAIN.JSON3.read(PAIN.gui_inputs_json(vals))
    @test String(j.groups[1].name) == "Run" && any(String(g.name) == "Numerics: Blocking" for g in j.groups)
    f1 = j.groups[1].fields[1]
    @test String(f1.link) == PAIN.GUI_GUIDE_URL * "#in-n-harmonics" && occursin("first five tones", String(f1.source))
    @test PAIN.gui_bpf_text(Dict("num_blades" => "2", "rpm" => "2400")) == "BPF = 80.0 Hz" &&
          PAIN.gui_bpf_text(Dict{String,String}()) == ""
    ra = gui_run_args(base, vals)
    @test isfile(ra.path) &&
          ra.kwargs.blocking === R2 &&
          ra.kwargs.n_harmonics == 5 &&
          ra.kwargs.aircraft_json == ra.path
    @test ra.project["settings"]["broadband"] == false                          # Phase 130: tones only from the GUI
    @test PAIN._load_project_dict(ra.path)["settings"]["broadband"] == false
    rm(ra.path)
end

@testset "GUI project open / save / defaults" begin
    obs = make_gui_observables()
    @test occursin("built-in default", obs["project_note"][])   # the scale Hartzell project since 2026-12-10
    hzp = joinpath(pkgdir(PAIN), "examples", "aircraft_scale_hartzell.json")
    @test occursin("does not read", PAIN._gui_project_note(hzp, PAIN._load_project_dict(hzp)))
    gui_set_input!(obs, "rpm", "2400")
    gui_set_input!(obs, "num_blades", "4")
    @test PAIN.gui_values(obs)["rpm"] == "2400" && obs["bpf_text"][] == "BPF = 160.0 Hz"
    @test_throws ErrorException gui_set_input!(obs, "no_such_field", "1")
    f = joinpath(UNIT_OUT, "p127_project.json")
    gui_save_project!(obs, f)
    @test isfile(f) && PAIN._load_project_dict(f)["propeller"]["rpm"] == 2400.0 && obs["project_path"][] == f
    gui_reset_project!(obs)
    @test PAIN.gui_values(obs)["rpm"] == "4000" && obs["project_path"][] == ""
    gui_open_project!(obs, f)
    # JSON3.pretty writes 2400.0 as 2400
    @test PAIN.gui_values(obs)["rpm"] == "2400" &&
          PAIN.gui_values(obs)["num_blades"] == "4" &&
          obs["project_path"][] == f
    @test_throws ErrorException gui_open_project!(obs, joinpath(UNIT_OUT, "missing.json"))
    @test_throws ErrorException gui_save_project!(obs, " ")
end

# Phase 130 (2026-11-04): with structure inputs in the project and no wall mass, the wall mass of Eqs. (81)–(82) and the
# trim is smeared from those inputs; before, it was always the CR-3813 test article's (MRP_* constants).
@testset "wall mass from the project's own structure" begin
    hzp = joinpath(pkgdir(PAIN), "examples", "aircraft_scale_hartzell.json")
    run1(p) = run_pain_pipeline(; source = :aircraft, aircraft_json = p, blocking = R2, n_harmonics = 1)
    @test run1(hzp).inputs.m_wall == PAIN.nasa_default_m_wall()             # no structure given: the test article, as before
    base = PAIN._load_project_dict(hzp)
    function with_cabin(c)
        p = deepcopy(base)
        p["cabin"] = c
        f = joinpath(UNIT_OUT, "wall_mass_project.json")
        write(f, PAIN.JSON3.write(p))
        f
    end
    # skin 2.0 mm, the test article's stiffeners: 2780 × (t + A_s/d_s + A_f/ℓ_f), written out
    m_skin = 2780.0 * (0.002 + 1.05723e-5 / 0.17732545200262387 + 5.832e-5 / 0.2)
    @test isapprox(run1(with_cabin(Dict{String,Any}("t_skin_m" => 0.002))).inputs.m_wall, m_skin; rtol = 1e-6)
    # the eight card values: the card shell mass
    deck = Dict{String,Any}(
        "t_shell_card_m" => 0.00193,
        "m_shell_kg_m2" => 5.34,
        "Dp_stringers_Nm" => 1892.0,
        "Dp_frames_Nm" => 43620.0,
        "t_floor_card_m" => 0.00191,
        "m_floor_kg_m2" => 19.68,
        "Dp_floor_beams_Nm" => 1892.0,
        "Dp_floor_supports_Nm" => 43620.0,
    )
    @test run1(with_cabin(deck)).inputs.m_wall == 5.34
    @test run1(with_cabin(merge(deck, Dict{String,Any}("m_wall_kg_m2" => 7.0)))).inputs.m_wall == 7.0   # a given mass wins
    # a partial card set off the App. D path runs as before (test-article mass); on the App. D path it still errors
    part = Dict{String,Any}("m_shell_kg_m2" => 5.34, "cabin_blocks" => "surrogate")
    @test run1(with_cabin(part)).inputs.m_wall == PAIN.nasa_default_m_wall()
    @test_throws ErrorException run1(with_cabin(Dict{String,Any}("m_shell_kg_m2" => 5.34)))
    # c_cyl2d = 0: the cabin air's sound speed
    r0 = run_pain_pipeline(;
        source = :synthetic,
        n_harmonics = 1,
        settings = PainSettings(c_cyl2d_mps = 0.0),
        c0 = 330.0,
    )
    @test r0.inputs.c_cyl2d == r0.inputs.c_int == 330.0
end

# 2026-12-16 (author): every value a run uses is shown; computed and NASA values are greyed out; an empty or wrong input
# a run needs is red and Run waits. Each check fails if the window showed a number other than the run's, or hid a gap.
@testset "GUI fields: shown, greyed and needed" begin
    hzp = joinpath(pkgdir(PAIN), "examples", "aircraft_scale_hartzell.json")
    base = PAIN._load_project_dict(hzp)
    vals = gui_field_values(base)
    deck = default_insulation_table()
    # the old fallbacks, filled in with the value the code took for them
    @test vals["L_c_m"] == vals["L_m"] && (vals["rho_int_kg_m3"], vals["c_int_mps"]) == ("1.225", "340.0")
    @test (vals["cabin_blocks"], vals["structural_solver"], vals["trim"]) == ("parametric", "appd", "bare")
    @test vals["trim_endplates"] == "insulation 0.013" && vals["area_over_chord2"] == ""
    rows = PAIN._parse_insulation_rows(vals["trim_insulation_table"], "t")
    @test first.(rows) == deck.f_Hz && getindex.(rows, 3) == deck.alpha_dB_per_m && getindex.(rows, 5) == deck.W_rayl
    F = PAIN.gui_input_state(base, vals)["fields"]
    @test isempty(PAIN.gui_input_state(base, vals)["missing_labels"])
    # computed: the run's own rules (BPF 200 Hz, L_c 1.83 m, c_int 340 m/s; the wall mass of `wall_mass_used`)
    @test F["q_max"]["mode"] == "computed" && startswith(
        F["q_max"]["text"],
        join((PAIN.axial_truncation(2π * H * 200.0, 1.83, 340.0) for H = 1:5), ", ") * " (",
    )
    @test F["area_over_chord2"]["mode"] == "computed" && F["area_over_chord2"]["text"] == join(fill("0.0", 10), ", ")   # t/c at each station
    hv = copy(vals)
    hv["n_harmonics"] = "2.5"                                 # not a whole number: said, not thrown
    @test occursin("whole number", PAIN.gui_input_state(base, hv)["fields"]["q_max"]["text"])
    @test F["m_wall_kg_m2"]["mode"] == "computed" &&
          isapprox(parse(Float64, F["m_wall_kg_m2"]["text"]), PAIN.nasa_default_m_wall(); rtol = 1e-4)
    v2 = copy(vals)
    v2["t_skin_m"] = "0.002"                                  # a thicker skin: the wall mass follows
    m2 = PAIN.wall_mass_used(NaN, :bare, FuselageGeometry(1.83, 0.508, 56.6), Dict(:t_skin_m => 0.002), :appd).m
    @test isapprox(parse(Float64, PAIN.gui_input_state(base, v2)["fields"]["m_wall_kg_m2"]["text"]), m2; rtol = 1e-4) &&
          m2 > PAIN.nasa_default_m_wall()
    # NASA's values and the fields the other choices do not use
    @test F["bands_Hz"]["mode"] == "nasa" &&
          F["bands_Hz"]["text"] ==
          "50, 63, 80, 100, 125, 160, 200, 250, 315, 400, 500, 630, 800, 1000, 1250, 1600, 2000, 2500, 3150, 4000, 5000"
    @test F["anopp_table8_csv"]["mode"] == "unused"                           # ISSUE-056: no scaling, so no Table 8 file
    tv = copy(vals)
    tv["anopp_table8_calibrate"] = "true"                     # scaling on: NASA's file is shown
    Ft = PAIN.gui_input_state(base, tv)["fields"]["anopp_table8_csv"]
    @test Ft["mode"] == "nasa" && isfile(joinpath(pkgdir(PAIN), "..", Ft["text"]))
    @test F["trim_sidewall"]["mode"] == "unused" &&
          F["t_shell_card_m"]["mode"] == "unused" &&
          F["eta_r_band"]["mode"] == "computed"
    sv = copy(vals)
    sv["trim"] = "stack"
    @test PAIN.gui_input_state(base, sv)["fields"]["trim_sidewall"]["mode"] == "input"
    qv = copy(vals)
    qv["q_max"] = "7"                                         # given: an input; emptied: computed again
    @test PAIN.gui_input_state(base, qv)["fields"]["q_max"]["mode"] == "input"
    # empty or wrong inputs a run needs: listed, and the run stops on them
    ev = copy(vals)
    ev["c_int_mps"] = ""
    ev["L_c_m"] = "x"
    es = PAIN.gui_input_state(base, ev)
    @test es["fields"]["c_int_mps"]["missing"] && occursin("not a number", es["fields"]["L_c_m"]["error"])
    @test es["missing_labels"] == ["Cabin: Cavity length L_c", "Cabin: Cabin sound speed"]
    ev["L_c_m"] = "1.83"
    err = try
        gui_run_args(base, ev)
        ""
    catch e
        sprint(showerror, e)
    end
    @test occursin("Cabin: Cabin sound speed: a value is needed to run", err)
    # the air: the Flight tab's outside air is the wall's; the cabin air is also the single air the cabin modes take
    av = copy(vals)
    av["op_rho"] = "0.905"
    av["op_c0"] = "336"
    av["rho_int_kg_m3"] = "1.1"
    av["c_int_mps"] = "343"
    c = gui_build_project(base, av)["cabin"]
    @test (c["rho_ext_kg_m3"], c["c_ext_mps"], c["rho_kg_m3"], c["c0_mps"], c["rho_int_kg_m3"], c["c_int_mps"]) ==
          (0.905, 336.0, 1.1, 343.0, 1.1, 343.0)
    # an edited band of the insulation table reaches the run's material; the others stay NASA's
    tv = copy(vals)
    tv["trim"] = "stack"
    lines = split(tv["trim_insulation_table"], '\n')
    lines[1] = "50  1.63  1.6  1.7  999"
    tv["trim_insulation_table"] = join(lines, '\n')
    ts = gui_build_project(base, tv)["cabin"]["trim_stack"]
    mat = PAIN.parse_aircraft_trim_json(ts; cabin_a = 0.508, cabin_L = 1.83, cabin_theta0_deg = 56.6).material
    @test mat.W_rayl[1] == 999.0 &&
          mat.W_rayl[2:end] == deck.W_rayl[2:end] &&
          ts["insulation_table"]["name"] == "user table"
    @test_throws ErrorException PAIN._parse_insulation_rows("100 1 1 1 1\n50 1 1 1 1", "t")    # frequencies must increase
    @test_throws ErrorException PAIN._parse_insulation_rows("100 1 1 1", "t")                  # five numbers a line
    @test_throws ErrorException PAIN._parse_insulation_rows("100 1 1 1 1\n160 1 1 1 1", "t")    # ISSUE-057: one line per band, none left out
    # every field has its source from INPUTS_AND_SETTINGS.md and a link to its row on the website
    src = PAIN.gui_input_sources()
    @test isempty([s.key for s in gui_input_specs() if isempty(src[s.key])])
    @test PAIN.gui_input_anchor("settings.grid_k_max") == "in-settings-grid-k-max"
    # a project file's "auto" is resolved as an aircraft run resolves it, not left as a value the field rejects
    ap = deepcopy(base)
    ap["cabin"] = Dict{String,Any}("cabin_blocks" => "auto", "structural_solver" => "auto", "trim" => "auto")
    apv = gui_field_values(ap)
    @test (apv["cabin_blocks"], apv["structural_solver"], apv["trim"]) == ("parametric", "appd", "bare") &&
          isempty(PAIN.gui_input_state(ap, apv)["missing_labels"])
    # a project that gives only the single air: the wall keeps it as its outside air (as before), the propeller now too, and the note says so
    sp1 = deepcopy(base)
    delete!(sp1, "operating_point")
    sp1["cabin"] = Dict{String,Any}("rho_kg_m3" => 0.9, "c0_mps" => 320.0)
    s1 = gui_field_values(sp1)
    @test (s1["op_rho"], s1["op_c0"], s1["rho_int_kg_m3"]) == ("0.9", "320.0", "0.9")
    @test gui_build_project(sp1, s1)["cabin"]["rho_ext_kg_m3"] == 0.9 &&
          occursin("no propeller air", PAIN.gui_air_note(sp1))
    # a trim stack naming a file that is not there still opens; the field shows why and is red
    mp = deepcopy(base)
    mp["cabin"] = Dict{String,Any}(
        "trim_stack" => Dict{String,Any}(
            "insulation_table" => "no_such_table.csv",
            "sidewall" => Dict{String,Any}("elements" => [Dict("type" => "insulation", "thickness_m" => 0.05)]),
        ),
    )
    mv = gui_field_values(mp)
    @test mv["trim"] == "stack" && startswith(mv["trim_insulation_table"], "# ")
    @test occursin("not found", PAIN.gui_input_state(mp, mv)["fields"]["trim_insulation_table"]["error"])
    # a trim stack naming a curve file (Fig. A-2, whose points skip bands) stays that file: no error, written back as
    # loaded, and the run reads it as a curve, not per band (review of 2026-12-17)
    a2 = Dict{String,Any}("path" => "fig_a2_pf105.csv", "name" => "Fig. A-2")
    fp = deepcopy(base)
    fp["cabin"] = Dict{String,Any}(
        "trim_stack" => Dict{String,Any}(
            "insulation_table" => a2,
            "sidewall" => Dict{String,Any}("elements" => [Dict("type" => "insulation", "thickness_m" => 0.05)]),
        ),
    )
    fv = gui_field_values(fp)
    @test fv["trim_insulation_table"] == "file fig_a2_pf105.csv"
    @test !haskey(PAIN.gui_input_state(fp, fv)["fields"]["trim_insulation_table"], "error") ||
          isempty(PAIN.gui_input_state(fp, fv)["fields"]["trim_insulation_table"]["error"])
    fs = gui_build_project(fp, fv)["cabin"]["trim_stack"]
    @test fs["insulation_table"] == a2
    fmat = PAIN.parse_aircraft_trim_json(fs; cabin_a = 0.508, cabin_L = 1.83, cabin_theta0_deg = 56.6).material
    @test !fmat.per_band && fmat.f_Hz == PAIN.pf105_table().f_Hz
    # the same file marked per band is refused, since its points are not one per band; NASA's deck file per band is taken
    @test_throws ErrorException PAIN._parse_insulation_rows("file fig_a2_pf105.csv per_band", "t")
    dk = PAIN._parse_insulation_rows("file " * PAIN._data_path("cr172428", "appD_pf105_deck.csv") * " per_band", "t")
    @test dk["per_band"] === true
    fv2 = copy(fv)
    fv2["trim_insulation_table"] = "file " * PAIN._data_path("cr172428", "appD_pf105_deck.csv") * " per_band"
    dmat = PAIN.parse_aircraft_trim_json(
        gui_build_project(fp, fv2)["cabin"]["trim_stack"];
        cabin_a = 0.508,
        cabin_L = 1.83,
        cabin_theta0_deg = 56.6,
    ).material
    @test dmat.per_band && dmat.f_Hz == default_insulation_table().f_Hz
end

# 2026-12-16: the values the window fills in and writes are the ones the code took when they were left out, so on the
# built-in project the window's run gives every tone exactly as the project file run on its own (bit for bit).
@testset "the window's run is the project file's run" begin
    hzp = joinpath(pkgdir(PAIN), "examples", "aircraft_scale_hartzell.json")
    base = PAIN._load_project_dict(hzp)
    ra = gui_run_args(base, gui_field_values(base))
    r_gui = run_pain_pipeline(; ra.kwargs..., n_harmonics = 2)
    r_file = run_pain_pipeline(; source = :aircraft, aircraft_json = hzp, blocking = R2, n_harmonics = 2)
    rm(ra.path)
    @test r_gui.spectrum.harmonic_SPL_dB == r_file.spectrum.harmonic_SPL_dB
    a, b = r_gui.inputs, r_file.inputs
    @test (a.ρ_ext, a.c_ext, a.ρ_int, a.c_int, a.L_c, a.m_wall, a.fuse.theta0_deg) ==
          (b.ρ_ext, b.c_ext, b.ρ_int, b.c_int, b.L_c, b.m_wall, b.fuse.theta0_deg)
end

# Release 1.0.0 (2026-12-17): the window's small helpers, each against what it must give
@testset "window helpers: blanks, numbers, computed fields, files, JSON" begin
    @test PAIN._blank(Dict("a" => "  "), "a") && PAIN._blank(Dict{String,String}(), "a") && !PAIN._blank(Dict("a" => "0"), "a")
    @test PAIN._num(Dict("x" => " 2.5 "), "x") == 2.5 && PAIN._num(Dict("x" => "abc"), "x") === nothing &&
          PAIN._num(Dict{String,String}(), "x") === nothing
    # q_max per tone: ⌈2ω_H L_c/(π c_int)⌉ by hand, BPF = 2 blades × 6000 rpm / 60 = 200 Hz
    qv = Dict("num_blades" => "2", "rpm" => "6000", "L_c_m" => "1.83", "c_int_mps" => "340", "n_harmonics" => "3")
    @test startswith(PAIN._gui_q_max_text(qv), join((ceil(Int, 2 * 2π * H * 200 * 1.83 / (π * 340)) for H = 1:3), ", "))
    @test occursin("whole number", PAIN._gui_q_max_text(merge(qv, Dict("n_harmonics" => "2.5"))))
    @test startswith(PAIN._gui_q_max_text(merge(qv, Dict("rpm" => ""))), "(needs")
    # section area / chord²: t/c at every station
    @test PAIN._gui_area_text(Dict("radii_m" => "0.1, 0.2 0.3", "thickness_over_chord" => "0.12")) == "0.12, 0.12, 0.12"
    @test startswith(PAIN._gui_area_text(Dict("radii_m" => "", "thickness_over_chord" => "0.12")), "(needs")
    # the wall mass: the pipeline's own rule on the built-in project; a bad input says so instead of throwing
    hzp = joinpath(pkgdir(PAIN), "examples", "aircraft_scale_hartzell.json")
    base = PAIN._load_project_dict(hzp)
    vals = gui_field_values(base)
    @test isapprox(parse(Float64, PAIN._gui_wall_mass_text(base, vals)), PAIN.nasa_default_m_wall(); rtol = 1e-4)
    @test startswith(PAIN._gui_wall_mass_text(base, merge(vals, Dict("a_m" => "x"))), "(")
    # prefill: a blank cavity length takes the structure length, a blank end plate NASA's 13 mm, the table NASA's deck
    pv = Dict{String,String}("L_m" => "1.83", "L_c_m" => "", "a_m" => "0.508", "theta0_deg" => "")
    PAIN._gui_prefill!(pv, Dict{String,Any}())
    @test pv["L_c_m"] == "1.83" && pv["trim_endplates"] == "insulation 0.013" && pv["trim"] == "bare"
    @test pv["theta0_deg"] == PAIN._gstr(PAIN.auto_floor_angle(0.508).theta0_deg)
    @test length(split(pv["trim_insulation_table"], '\n')) == length(default_insulation_table().f_Hz)
    # the insulation table as text, and a file kept as a file
    @test PAIN._insulation_rows_text(nothing) == ""
    @test PAIN._insulation_rows_text(Dict("rows" => [[50, 1, 2, 3, 4]])) == "50.0  1.0  2.0  3.0  4.0"
    @test startswith(PAIN._insulation_rows_text(default_insulation_table()), "50")
    @test PAIN._insulation_file_line("# a note\nfile a.csv per_band\n") == (; path = "a.csv", per_band = true)
    @test PAIN._insulation_file_line("file my table.csv") == (; path = "my table.csv", per_band = false)
    @test PAIN._insulation_file_line("50 1 2 3 4\n63 1 2 3 4") === nothing
    # the state as JSON for the window: the same fields and the same list of missing inputs
    st = PAIN.gui_input_state(base, vals)
    js = JSON3.read(PAIN.gui_input_state_json(base, vals))
    @test Set(String.(keys(js["fields"]))) == Set(keys(st["fields"])) && collect(js["missing_labels"]) == st["missing_labels"]
end

# Release 1.0.0 (2026-12-17): plotting runs in the newest world after CairoMakie is loaded
@testset "_with_cairomakie: loads the plotting package once, then runs the body" begin
    @test PAIN._with_cairomakie((x; k = 0) -> x + k, 1; k = 2) == 3
    @test PAIN._CAIROMAKIE_LOADED[]
end
