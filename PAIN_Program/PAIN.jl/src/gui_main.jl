# QML entry point. Call `main()` to launch the desktop GUI.

const _GUI_OBS = Ref{Any}(nothing)
const _GUI_CLOSED = Ref(false)
# the window's running tasks (Run, Validation, Printed outputs, Cabin modes): the window may be closed while one runs,
# so `_exec_until_gui_closed` lets each finish before it tears QML down (the task still writes to the observables)
const _GUI_TASKS = Task[]

_gui_track!(t::Task) = (filter!(!istaskdone, _GUI_TASKS); push!(_GUI_TASKS, t); t)

"""QML window Closing / smoke quit → unblock `_exec_until_gui_closed`."""
function mark_gui_closed_from_qml()
    _GUI_CLOSED[] = true
    return nothing
end

"""QML Run button → Julia pipeline (registered with `@qmlfunction`; cooperative `@async`, same as Validation). The
callback returns at once, so the window paints "Running…"; during the run it repaints only where the task yields, at
each log line (`gui_log!`), not inside the long solve. `busy` is set before the task starts, so a second click queued
in the same event batch finds the Run button already off."""
function run_pain_from_qml()
    obs = _GUI_OBS[]
    obs === nothing && return nothing
    obs["busy"][] && return nothing
    obs["busy"][] = true
    _gui_track!(@async begin
        try
            yield()
            run_pain_gui!(obs)
        catch e
            obs["status"][] = "Error: $(sprint(showerror, e))"
            obs["busy"][] = false
        end
    end)
    return nothing
end

# Phase 127: Run-tab input fields and the optional project file
function _gui_try(f, what::AbstractString)
    obs = _GUI_OBS[]
    obs === nothing && return nothing
    try
        f(obs)
    catch e
        obs["status"][] = "$what: $(sprint(showerror, e))"
    end
    return nothing
end

"""QML Run tab: one input field edited (key from `gui_input_specs`, text as typed)."""
set_gui_input_from_qml(key::AbstractString, text::AbstractString) =
    _gui_try(obs -> gui_set_input!(obs, String(key), String(text)), "Input")

"""QML Run tab: open a project file into the fields."""
open_project_from_qml(path::AbstractString) = _gui_try(
    obs -> (gui_open_project!(obs, _qml_path(path)); obs["status"][] = "Opened $(obs["project_path"][])."),
    "Open",
)

"""QML Run tab: save the fields as a project file."""
save_project_from_qml(path::AbstractString) = _gui_try(
    obs -> (gui_save_project!(obs, _qml_path(path)); obs["status"][] = "Saved $(obs["project_path"][])."),
    "Save",
)

"""QML Run tab: back to the built-in default project."""
reset_project_from_qml() =
    _gui_try(obs -> (gui_reset_project!(obs); obs["status"][] = "Default project loaded."), "Defaults")

"""A path from QML: a file:/// URL from a file dialog, or a plain path."""
function _qml_path(p::AbstractString)
    s = String(strip(p))
    startswith(s, "file:///") && (s = s[9:end]; Sys.iswindows() || (s = "/" * s))
    startswith(s, "file://") && (s = s[8:end])
    return replace(s, "%20" => " ")
end

"""QML Validation tab: run one case by id string."""
function run_validation_from_qml(id::AbstractString)
    obs = _GUI_OBS[]
    obs === nothing && return nothing
    sid = String(strip(String(id)))
    isempty(sid) && (sid = String(obs["val_selected"][]))
    isempty(sid) && return nothing
    if !validation_case_runnable(sid)
        obs["val_status"][] = "$sid is unavailable (greyed)."
        return nothing
    end
    # Prefer @async on the Julia thread that services QML; yield so the UI can paint "Running…".
    # Requires a cooperative Qt loop (`_exec_until_gui_closed`); blocking `exec()` never runs these tasks.
    _gui_track!(@async begin
        try
            yield()
            run_validation_gui!(obs, sid)
        catch e
            obs["val_status"][] = "Error: $(sprint(showerror, e))"
            obs["busy"][] = false
        end
    end)
    return nothing
end

function run_all_validation_from_qml()
    obs = _GUI_OBS[]
    obs === nothing && return nothing
    _gui_track!(@async begin
        try
            yield()
            run_all_validation_gui!(obs)
        catch e
            obs["val_status"][] = "Error: $(sprint(showerror, e))"
            obs["busy"][] = false
        end
    end)
    return nothing
end

function select_validation_case_from_qml(id::AbstractString)
    obs = _GUI_OBS[]
    obs === nothing && return nothing
    sid = String(strip(String(id)))
    isempty(sid) && return nothing
    obs["val_selected"][] = sid
    obs["val_runnable"][] = validation_case_runnable(sid)
    obs["val_criterion"][] = _criterion_for(sid)
    obs["val_info_json"][] = case_info_json(sid; session_errors = _GUI_LAST_ERRORS)
    src = validation_source_figure_path(sid)
    obs["val_source_path"][] = isfile(src) ? src : ""
    png = validation_figure_path(sid)
    # Clear then set so a prior case's plot is not mistaken for this selection.
    obs["val_plot_path"][] = ""
    if isfile(png)
        obs["val_plot_path"][] = png
    end
    obs["val_status"][] =
        !validation_case_runnable(sid) ? "Selected $sid — unavailable (greyed)." :
        validation_figure_stale(sid) ?
        "Selected $sid — the saved figure is older than the recorded result ($(recorded_case_errors()[sid].run_date)); press Run to redraw it." :
        "Selected $sid — press Run."
    # Phase 114: the run-status box must not imply this case was run now — what is on screen came off disk.
    gui_mark_snapshot!(obs, "val", sid)
    validation_figure_stale(sid) &&
        gui_log!(obs, "val", "the saved figure is older than that recorded result; Run redraws it")
    if haskey(VALIDATION_CASES, sid) && !isempty(VALIDATION_CASES[sid].unavailable_reason)
        gui_log!(obs, "val", "unavailable (greyed): $(VALIDATION_CASES[sid].unavailable_reason)")
    end
    return nothing
end

"""QML Coverage tab opened: re-parse §2.13 so an edited .md shows without restart."""
function reload_validation_docs_from_qml()
    obs = _GUI_OBS[]
    obs === nothing && return nothing
    reload_validation_docs_gui!(obs)
    return nothing
end

function open_validation_report_from_qml()
    obs = _GUI_OBS[]
    obs === nothing && return nothing
    path = String(obs["val_report_path"][])
    isempty(path) && return nothing
    isfile(path) || return nothing
    if Sys.iswindows()
        run(`cmd /c start "" $path`; wait = false)
    elseif Sys.isapple()
        run(`open $path`; wait = false)
    else
        run(`xdg-open $path`; wait = false)
    end
    return nothing
end

"""QML Printed outputs tab: Run / Refresh (cooperative `@async`, same as Validation)."""
function run_printed_outputs_from_qml()
    obs = _GUI_OBS[]
    obs === nothing && return nothing
    _gui_track!(@async begin
        try
            yield()
            run_printed_outputs_gui!(obs)
        catch e
            obs["po_status"][] = "Error: $(sprint(showerror, e))"
            obs["busy"][] = false
        end
    end)
    return nothing
end

"""QML Cabin modes tab: Refresh (cooperative `@async`, same as Validation / 37i)."""
function run_cabin_modes_from_qml()
    obs = _GUI_OBS[]
    obs === nothing && return nothing
    _gui_track!(@async begin
        try
            yield()
            fill_cabin_modes_gui!(obs)
        catch e
            obs["cm_status"][] = "Error: $(sprint(showerror, e))"
            obs["busy"][] = false
        end
    end)
    return nothing
end

function set_cabin_mode_from_qml(mode)
    obs = _GUI_OBS[]
    obs === nothing && return nothing
    obs["cm_mode"][] = Float64(clamp(Int(round(Float64(mode))), 0, 19))
    return nothing
end

function set_cabin_q_from_qml(q)
    obs = _GUI_OBS[]
    obs === nothing && return nothing
    obs["cm_q"][] = Float64(clamp(Int(round(Float64(q))), 0, 20))
    return nothing
end

function set_cabin_struct_from_qml(r)
    obs = _GUI_OBS[]
    obs === nothing && return nothing
    obs["cm_struct_mode"][] = Float64(clamp(Int(round(Float64(r))), 1, 32))
    return nothing
end

"""Open the selected cabin mode in its own window (GLMakie, separate process; Phase 151, 2026-11-11)."""
function cabin_modes_open_window_from_qml()
    obs = _GUI_OBS[]
    obs === nothing && return nothing
    mode = clamp(Int(round(Float64(obs["cm_mode"][]))), 0, 19)
    q = max(0, Int(round(Float64(obs["cm_q"][]))))
    r = clamp(Int(round(Float64(obs["cm_struct_mode"][]))), 1, 32)
    log = joinpath(mode_animation_cache_dir(), "mode_window.log")
    open_mode_window(mode, q, r; log)
    gui_log!(
        obs,
        "cm",
        "opening cabin mode $mode (q = $q) and wall mode $r in a 3D window (GLMakie; the first opening compiles for a while); " *
        "if no window appears, see $log",
    )
    return nothing
end

"""Advance / set the displayed frame index (play Timer or scrubber)."""
function cabin_modes_step_frame_from_qml(delta)
    obs = _GUI_OBS[]
    obs === nothing && return nothing
    n = max(1, Int(round(Float64(obs["cm_nframes"][]))))
    idx = Int(round(Float64(obs["cm_frame_index"][])))
    idx = mod(idx + Int(round(Float64(delta))), n)
    obs["cm_frame_index"][] = Float64(idx)
    try
        paths = JSON3.read(String(obs["cm_frame_paths_json"][]), Vector{String})
        if 1 ≤ idx + 1 ≤ length(paths)
            obs["cm_frame_path"][] = paths[idx+1]
        end
        spaths = JSON3.read(String(obs["cm_struct_frame_paths_json"][]), Vector{String})
        if 1 ≤ idx + 1 ≤ length(spaths)
            obs["cm_struct_path"][] = spaths[idx+1]    # Phase 63: structural animation in step
        end
    catch
    end
    return nothing
end

"""
Cooperative Qt event loop so Julia `@async` tasks (Validation Run buttons) can run.

QML.jl docs: `exec()` fills the window but blocks the main process; `exec_async()` is
similar but "will not block the main process" and "polls the QML interface periodically
for events, using a timer in the Julia event loop." Stock `exec_async()` waits on a nested
REPL (REPL use). For `main()` we use the same `process_events` + `sleep` poll until the
window closes (Closing / smoke Timers call `mark_gui_closed_from_qml`).
"""
function _exec_until_gui_closed()
    _GUI_CLOSED[] = false
    while !_GUI_CLOSED[]
        QML.process_eventloop_updates()
        QML.process_events()
        sleep(0.015)
    end
    # a run still going when the window closed finishes first: QML is torn down below, and the run's own clean-up
    # (its temporary project file) has to happen
    filter!(!istaskdone, _GUI_TASKS)
    isempty(_GUI_TASKS) || @info "Window closed during a run: waiting for it to finish before quitting"
    for t in _GUI_TASKS
        try
            wait(t)
        catch
        end
    end
    empty!(_GUI_TASKS)
    _GUI_CLOSED[] = false   # a later call without a window (`run_all_validation_gui!` reads it) runs in full
    QML.quit(QML.get_qmlengine())
    QML.quit()
    QML.cleanup()
    QML.process_events()
    return
end

"""
    main()
    main(args; smoke_ms=0, smoke_case="")

Launch the PAIN desktop GUI. Blocks until the window is closed.

```julia
using PAIN
main()
```

`smoke_ms > 0` auto-quits after that many milliseconds (for smoke tests).
`smoke_case` non-empty: after load, QML calls `run_validation_from_qml` (same as the Run
button), waits until Done, then quits (for button-path smoke tests).
`guide_dir` non-empty: the window saves a picture of every input tab and of every page after a run into that folder,
then quits (ISSUE-055; `scripts/run/capture_gui_guide.jl` makes the user guide's pictures with it).
"""
function main(
    args = ARGS;
    smoke_ms::Real = 0,
    smoke_case::AbstractString = "",
    smoke_runbox_png::AbstractString = "",
    smoke_inputs_png::AbstractString = "",
    smoke_coverage_png::AbstractString = "",
    smoke_cabin_png::AbstractString = "",
    guide_dir::AbstractString = "",
)
    ENV["QT_QUICK_CONTROLS_STYLE"] = get(ENV, "QT_QUICK_CONTROLS_STYLE", "Fusion")
    # Offscreen Qt often has no bundled fonts; point at the OS font dir so titles render.
    if lowercase(get(ENV, "QT_QPA_PLATFORM", "")) == "offscreen" && !haskey(ENV, "QT_QPA_FONTDIR")
        for cand in ("C:/Windows/Fonts", "/usr/share/fonts", "/System/Library/Fonts")
            if isdir(cand)
                ENV["QT_QPA_FONTDIR"] = cand
                break
            end
        end
    end

    obs = make_gui_observables()
    smoke_ms > 0 && (obs["smoke_ms"][] = Float64(smoke_ms))
    obs["smoke_case"] = Observable(String(smoke_case))
    if !isempty(smoke_runbox_png)
        obs["smoke_runbox_png"][] = abspath(String(smoke_runbox_png))
        smoke_ms > 0 || (obs["smoke_ms"][] = 120000.0)   # the QML timer quits once the shot is written
    end
    if !isempty(smoke_inputs_png)
        obs["smoke_inputs_png"][] = abspath(String(smoke_inputs_png))
        smoke_ms > 0 || (obs["smoke_ms"][] = 60000.0)    # the QML timer quits once both shots are written
    end
    if !isempty(smoke_coverage_png)
        obs["smoke_coverage_png"][] = abspath(String(smoke_coverage_png))
        smoke_ms > 0 || (obs["smoke_ms"][] = 60000.0)    # the QML timer quits once both Coverage shots are written
    end
    if !isempty(smoke_cabin_png)
        obs["smoke_cabin_png"][] = abspath(String(smoke_cabin_png))
        smoke_ms > 0 || (obs["smoke_ms"][] = 180000.0)   # the QML timer quits once both animation shots are written
    end
    if !isempty(guide_dir)
        mkpath(guide_dir)
        obs["guide_dir"][] = abspath(String(guide_dir))
        smoke_ms > 0 || (obs["smoke_ms"][] = 1200000.0)  # the QML timer quits once every shot is written
    end
    _GUI_OBS[] = obs
    _GUI_CLOSED[] = false

    props = JuliaPropertyMap()
    for (k, v) in obs
        props[k] = v
    end

    @qmlfunction run_pain_from_qml
    @qmlfunction run_validation_from_qml
    @qmlfunction run_all_validation_from_qml
    @qmlfunction select_validation_case_from_qml
    @qmlfunction reload_validation_docs_from_qml
    @qmlfunction open_validation_report_from_qml
    @qmlfunction run_printed_outputs_from_qml
    @qmlfunction run_cabin_modes_from_qml
    @qmlfunction set_cabin_mode_from_qml
    @qmlfunction set_cabin_q_from_qml
    @qmlfunction set_cabin_struct_from_qml
    @qmlfunction cabin_modes_step_frame_from_qml
    @qmlfunction cabin_modes_open_window_from_qml
    @qmlfunction mark_gui_closed_from_qml
    @qmlfunction set_gui_input_from_qml
    @qmlfunction open_project_from_qml
    @qmlfunction save_project_from_qml
    @qmlfunction reset_project_from_qml

    qml_file = joinpath(@__DIR__, "..", "gui", "main.qml")
    isfile(qml_file) || error("missing QML file: $qml_file")
    println("Loading GUI: ", qml_file)
    loadqml(qml_file; pain = props)
    _exec_until_gui_closed()
    return 0
end
