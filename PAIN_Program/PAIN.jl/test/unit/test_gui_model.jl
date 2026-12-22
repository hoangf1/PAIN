# Unit tests: src/gui_model.jl (Phase 64). The Observable layer behind the QML tabs; every figure the
# tests make goes to UNIT_OUT (`figure_dir`), the Cabin-modes cache is the ignored gui/cache folder.
# Runs use the scale Hartzell project (seconds), the GUI default since 2026-12-10.
const _HZ = joinpath(pkgdir(PAIN), "examples", "aircraft_scale_hartzell.json")
@testset "formatting and card parsing" begin
    @test PAIN.validity_for_source(:aircraft) == "X-EXTRAP" && PAIN.validity_for_source(:e11) == "V-EXP"
    sp = PAIN.InteriorSpectrum(200.0, [80.0, 70.123], Dict(1000.0 => 60.0, 500.0 => 65.0), "n")
    @test PAIN._format_tonal(sp) == "H=1  f=200.0 Hz  SPL=80.0 dB\nH=2  f=400.0 Hz  SPL=70.12 dB"
    @test PAIN._format_third(sp) == "fc=500.0 Hz  SPL=65.0 dB\nfc=1000.0 Hz  SPL=60.0 dB"           # ascending
    @test PAIN._format_third(PAIN.InteriorSpectrum(200.0, [80.0], Dict{Float64,Float64}(), "n")) ==
          "(no 1/3-octave bands)"
    # Phase 132: an empty band (−300 dB floor) prints "no level"; SIL needs a level in every 500–4000 Hz octave
    @test PAIN._format_third(PAIN.InteriorSpectrum(200.0, [80.0], Dict(125.0 => 80.0, 1000.0 => -300.0), "n")) ==
          "fc=125.0 Hz  SPL=80.0 dB
fc=1000.0 Hz  no level"
    tones_only = Dict(125.0 => 100.0, 500.0 => 62.8, 1000.0 => -300.0, 2000.0 => -300.0, 4000.0 => -300.0)
    @test startswith(PAIN._format_sil(tones_only), "SIL: not given")
    full = Dict(500.0 => 60.0, 1000.0 => 56.0, 2000.0 => 52.0, 4000.0 => 48.0)
    @test PAIN._format_sil(full) == "SIL=54.0 dB"                             # (60 + 56 + 52 + 48) / 4, written out
    # 2026-12-10 (author: remove the Cabin_Noise-derived project): the window opens on the scale Hartzell project
    obs = PAIN.make_gui_observables()
    vals = PAIN.gui_values(obs)
    @test normpath(PAIN.gui_default_project_path()) == normpath(_HZ) && obs["project_path"][] == ""
    @test vals["z_p_m"] == "0.662" &&
          vals["rpm"] == "4000" &&
          vals["num_blades"] == "3" &&
          obs["bpf_text"][] == "BPF = 200.0 Hz"
    @test !haskey(vals, "settings.broadband") && !haskey(vals, "bb_alpha")
    lines = split(PAIN._format_val_case_list(), '\n')
    @test length(lines) == length(PAIN.validation_map_case_order())
    @test all(length(split(l, '\t')) == 6 for l in lines)
    # 2026-12-22: the second column is the short name the list shows
    @test all(split(l, '\t')[2] == PAIN.case_short_name(split(l, '\t')[1]) for l in lines)
    @test startswith(
        PAIN._criterion_for("CR172428_LEVELS_VS_MEAS"),
        "criterion ($(PAIN.VALIDATION_CASES["CR172428_LEVELS_VS_MEAS"].criterion_date)): ",
    ) && PAIN._criterion_for("NOPE") == ""
end
# Phase 114: the run-status boxes. `*_state` is the pill a Run button shows and `*_log` the verbose record of the
# run behind it. These assert the states a user distinguishes: a recorded result read from disk, a run in progress,
# and a result this session computed — with the steps of that run, not of a previous one, in the log.
@testset "run-status state and verbose log" begin
    obs = PAIN.make_gui_observables(; default_project = _HZ)
    for p in ("run", "val", "po", "cm")
        @test obs["$(p)_state"][] == "ready" && obs["$(p)_log"][] == ""
    end

    # gui_log! timestamps each line, keeps order, and never drops the newest
    PAIN.gui_log!(obs, "val", "first")
    PAIN.gui_log!(obs, "val", "second")
    lines = split(obs["val_log"][], '\n')
    @test length(lines) == 2
    @test occursin("first", lines[1]) && occursin("second", lines[2])
    @test occursin(r"^\[\d\d:\d\d:\d\d\] ", lines[1])

    # the log is capped, and the cap keeps the end (what just happened), not the start
    for i = 1:(PAIN._GUI_LOG_MAX_LINES+20)
        PAIN.gui_log!(obs, "val", "line $i")
    end
    kept = split(obs["val_log"][], '\n')
    @test length(kept) == PAIN._GUI_LOG_MAX_LINES
    @test occursin("line $(PAIN._GUI_LOG_MAX_LINES + 20)", kept[end])
    @test !occursin("first", obs["val_log"][])

    # begin clears the log and raises the pill; end lowers it and times the run
    t0 = PAIN.gui_run_begin!(obs, "po", "starting")
    @test obs["po_state"][] == "running" && occursin("starting", obs["po_log"][])
    @test !occursin("line 1", obs["po_log"][])
    PAIN.gui_run_end!(obs, "po", t0; note = "all done")
    @test obs["po_state"][] == "done" && occursin("all done", obs["po_log"][])
    PAIN.gui_run_end!(obs, "po", t0; state = "error", note = "stopped")
    @test obs["po_state"][] == "error"

    # a case shown but not run in this session is RECORDED, and says so with its recorded date
    PAIN.gui_mark_snapshot!(obs, "val", "CR172428_P68_BLOCKING_VS_PRINTED")
    rec = PAIN.recorded_case_errors()["CR172428_P68_BLOCKING_VS_PRINTED"]
    @test obs["val_state"][] == "snapshot"
    @test occursin("not a run from this session", obs["val_log"][])
    @test occursin(String(rec.run_date), obs["val_log"][]) && occursin(String(rec.text), obs["val_log"][])
    # a case with no recorded result cannot claim to be showing one
    PAIN.gui_mark_snapshot!(obs, "val", "NO_SUCH_CASE_AT_ALL")
    @test obs["val_state"][] == "ready" && obs["val_log"][] == ""

    # a real run leaves the pill on done and the steps of *this* run in the log
    PAIN.gui_log!(obs, "val", "stale line from before the run")
    r = PAIN.run_validation_gui!(obs, "CR172428_P68_BLOCKING_VS_PRINTED"; figure_dir = UNIT_OUT)
    @test r !== nothing && obs["val_state"][] == "done"
    log = obs["val_log"][]
    @test !occursin("stale line from before the run", log)                 # begin cleared it
    @test occursin("Running case CR172428_P68_BLOCKING_VS_PRINTED", log)
    @test occursin("criterion ($(PAIN.VALIDATION_CASES["CR172428_P68_BLOCKING_VS_PRINTED"].criterion_date))", log)
    @test occursin("verdict: $(r.verdict)", log)
    @test occursin("CR172428_P68_BLOCKING_VS_PRINTED $(r.verdict)", log)                            # the finish line

    # a failed run says error, not done, and gives the reason
    @test PAIN.run_validation_gui!(obs, "NO_SUCH"; figure_dir = UNIT_OUT) === nothing
    @test obs["val_state"][] == "error" && occursin("error: ", obs["val_log"][])

    # Run all keeps one cumulative log instead of clearing it per case (track = false)
    obs2 = PAIN.make_gui_observables(; default_project = _HZ)
    t1 = PAIN.gui_run_begin!(obs2, "val", "Run all: 2 cases")
    PAIN.run_validation_gui!(obs2, "CR172428_P68_BLOCKING_VS_PRINTED"; figure_dir = UNIT_OUT, track = false)
    @test obs2["val_state"][] == "running"                                  # the nested run did not end it
    @test occursin("Run all: 2 cases", obs2["val_log"][])                   # nor clear it
    @test occursin("verdict: ", obs2["val_log"][])
    PAIN.gui_run_end!(obs2, "val", t1; note = "ran 1 case")
    @test obs2["val_state"][] == "done"
end
@testset "validation tab and coverage refresh" begin
    obs = PAIN.make_gui_observables(; default_project = _HZ)
    r = PAIN.run_validation_gui!(obs, "CR172428_P68_BLOCKING_VS_PRINTED"; figure_dir = UNIT_OUT)
    @test r !== nothing &&
          obs["val_selected"][] == "CR172428_P68_BLOCKING_VS_PRINTED" &&
          obs["val_plot_path"][] == joinpath(UNIT_OUT, "CR172428_P68_BLOCKING_VS_PRINTED.png")
    @test isfile(obs["val_plot_path"][]) &&
          startswith(obs["val_status"][], "Done CR172428_P68_BLOCKING_VS_PRINTED") &&
          !obs["busy"][]
    @test PAIN._GUI_LAST_VERDICTS["CR172428_P68_BLOCKING_VS_PRINTED"] == r.verdict
    @test !haskey(obs, "map_total_json")                                                     # the map was retired (Phase 147)
    @test PAIN.JSON3.read(obs["val_info_json"][]).error_source == "run"                       # the case text shows this run
    @test PAIN.run_validation_gui!(obs, "NO_SUCH"; figure_dir = UNIT_OUT) === nothing &&
          startswith(obs["val_status"][], "Error (NO_SUCH)")
    obs["coverage_json"][] = "{}"
    PAIN.reload_validation_docs_gui!(obs)
    @test PAIN.JSON3.read(obs["val_info_json"][]).id == "CR172428_P68_BLOCKING_VS_PRINTED" &&
          obs["val_criterion"][] == PAIN._criterion_for("CR172428_P68_BLOCKING_VS_PRINTED")
    @test !isempty(PAIN.JSON3.read(obs["coverage_json"][]).rows)                              # the Coverage tab re-read §2.13
    saved = copy(PAIN.VALIDATION_CASE_ORDER)
    try                                                                                     # run-all over a two-case order
        empty!(PAIN.VALIDATION_CASE_ORDER)
        append!(PAIN.VALIDATION_CASE_ORDER, ["CR3813_TABLED1_TRANSCRIPTION", "CR3813_CABIN_GEOMETRY_VS_HAND"])
        @test PAIN.run_all_validation_gui!(obs; figure_dir = UNIT_OUT)
        @test obs["val_status"][] == "Run all finished (2 runnable cases)." &&
              isfile(joinpath(UNIT_OUT, "CR3813_CABIN_GEOMETRY_VS_HAND.png"))
    finally
        empty!(PAIN.VALIDATION_CASE_ORDER)
        append!(PAIN.VALIDATION_CASE_ORDER, saved)
    end
end
@testset "run tab, printed outputs and cabin modes" begin
    obs = PAIN.make_gui_observables(; default_project = _HZ)
    PAIN.gui_set_input!(obs, "n_harmonics", "2")
    @test PAIN.run_pain_gui!(obs)
    @test obs["validity_tag"][] == "X-EXTRAP" &&
          obs["source_out"][] == "aircraft" &&
          startswith(obs["status"][], "Done (X-EXTRAP)")
    @test occursin("H=2", obs["tonal_text"][]) &&
          startswith(obs["dBA_text"][], "dB(A)=") &&
          occursin("Validation-tab", obs["t1_text"][])
    PAIN.gui_set_input!(obs, "rpm", "fast")                                                 # Phase 127: a bad field stops the run
    @test !PAIN.run_pain_gui!(obs) &&
          occursin("Shaft speed: \"fast\" is not a number", obs["status"][]) &&
          obs["validity_tag"][] == ""
    @test PAIN.run_printed_outputs_gui!(obs) === nothing && occursin("Shaft speed", obs["po_status"][])
    PAIN.gui_set_input!(obs, "rpm", "4000")
    out = PAIN.run_printed_outputs_gui!(obs)
    @test out !== nothing &&
          PAIN.JSON3.read(obs["po_json"][]).n_harmonics == 2 &&
          startswith(obs["po_status"][], "Done.")
    @test PAIN.JSON3.read(obs["po_json"][]).bpf_Hz == 200.0                                 # the run's own BPF (was the 150 Hz field)
    obs["cm_mode"][] = 3.0
    obs["cm_nframes"][] = 4.0
    obs["cm_struct_mode"][] = 2.0
    fr = PAIN.fill_cabin_modes_gui!(obs)
    @test fr !== nothing && fr.mode == 3 && startswith(obs["cm_status"][], "Done mode 3")
    fp = PAIN.JSON3.read(obs["cm_frame_paths_json"][])
    sp = PAIN.JSON3.read(obs["cm_struct_frame_paths_json"][])
    @test length(fp) == 4 && length(sp) == 4 && all(isfile, sp) && obs["cm_struct_path"][] == sp[1]   # Phase 63: same frame count
    @test startswith(obs["cm_f_prime"][], "f′(n=3, r=2, q=0)")
    # Phase 63: a step moves the acoustic and the structural frame together and wraps at nframes
    saved = PAIN._GUI_OBS[]
    try
        PAIN._GUI_OBS[] = obs
        PAIN.cabin_modes_step_frame_from_qml(1)
        @test obs["cm_frame_index"][] == 1 && obs["cm_struct_path"][] == sp[2] && obs["cm_frame_path"][] == fp[2]
        PAIN.cabin_modes_step_frame_from_qml(3)
        @test obs["cm_frame_index"][] == 0 && obs["cm_struct_path"][] == sp[1]          # 4 frames: periodic
        @test read(sp[1]) != read(sp[2])                                                # the frames differ
    finally
        PAIN._GUI_OBS[] = saved
    end
    obs["cm_mode"][] = 99.0
    PAIN.fill_cabin_modes_gui!(obs)
    @test obs["cm_mode"][] == 19.0                                                          # clamped to the 20 modes
end

# Phase 120 (2026-11-03) gave θ₀ "auto": the floor angle of the printed aircraft nearest in radius. Since 2026-12-16 that
# angle is filled in when a project gives none, shown, and written: an input like any other, not a hidden fallback.
@testset "floor angle filled in from the radius" begin
    obs = PAIN.make_gui_observables(; default_project = _HZ)
    base, vals = PAIN.gui_base(obs), PAIN.gui_values(obs)
    @test vals["theta0_deg"] == "56.6" && PAIN.gui_build_project(base, vals)["cabin"]["theta0_deg"] == 56.6
    for (a, θ) in ((1.25, "62.6"), (1.6, "73.7"))
        p = deepcopy(base)
        p["cabin"] = Dict{String,Any}("a_m" => a)
        @test PAIN.gui_field_values(p)["theta0_deg"] == θ
    end
    vals["theta0_deg"] = "50"
    @test PAIN.gui_build_project(base, vals)["cabin"]["theta0_deg"] == 50.0
    vals["theta0_deg"] = "auto"                                               # a number now
    @test_throws ErrorException PAIN.gui_build_project(base, vals)
end

# Code review: a grey (unused) trim or mechanical field with text that does not parse stopped every run, unmarked; its
# text now stands for nothing, and is checked again once the choices above use the field
@testset "unused trim and mechanical fields do not stop a run" begin
    obs = PAIN.make_gui_observables(; default_project = _HZ)
    base, vals = PAIN.gui_base(obs), PAIN.gui_values(obs)
    @test vals["trim"] != "stack"
    ref = PAIN.gui_build_project(base, vals)
    v = copy(vals)
    v["trim_sidewall"] = "not an element"
    v["mech_m_t"] = "abc"
    @test vals["eta_r_measured"] != "true" && vals["eta_n_measured"] != "true"
    v["eta_r_band"] = "abc"                                                  # grey while its switch is off
    v["eta_n_band"] = "1000: x"
    st = PAIN.gui_input_state(base, v)["fields"]
    @test st["trim_sidewall"]["mode"] == "unused" && st["mech_m_t"]["mode"] == "unused"
    @test PAIN.gui_build_project(base, v) == ref                             # the grey text changes nothing
    w = copy(v)
    w["eta_r_measured"] = "true"                                             # η_r per band in use: checked
    @test_throws ErrorException PAIN.gui_build_project(base, w)
    v["eta_r_band"] = v["eta_n_band"] = ""
    v["trim"] = "stack"                                                      # the stack fields in use: checked
    @test_throws ErrorException PAIN.gui_build_project(base, v)
    v["trim_sidewall"] = "insulation 0.05"
    v["trim_mech"] = "false"                                                 # the mechanical fields still grey
    @test PAIN.gui_input_state(base, v)["fields"]["mech_m_t"]["mode"] == "unused"
    p = PAIN.gui_build_project(base, v)
    @test !haskey(p["cabin"]["trim_stack"], "mechanical")
    v["trim_mech"] = "true"                                                  # in use: checked
    @test_throws ErrorException PAIN.gui_build_project(base, v)
end

# 2026-12-16 (author): the field state the window draws from, kept up to date as fields change
@testset "field state follows the fields" begin
    obs = PAIN.make_gui_observables(; default_project = _HZ)
    st() = PAIN.JSON3.read(obs["input_state_json"][])
    @test isempty(st().missing_labels) && startswith(String(st().fields.q_max.text), "5, 9, 13, 18, 22 (")
    PAIN.gui_set_input!(obs, "rpm", "2000")                                   # BPF 100 Hz: q_max follows
    @test startswith(
        String(st().fields.q_max.text),
        join((PAIN.axial_truncation(2π * H * 100.0, 1.83, 340.0) for H = 1:5), ", ") * " (",
    )
    PAIN.gui_set_input!(obs, "c_int_mps", "")
    @test st().fields.c_int_mps.missing && "Cabin: Cabin sound speed" in st().missing_labels
    @test !PAIN.run_pain_gui!(obs) && occursin("Cabin sound speed: a value is needed to run", obs["status"][])
end
