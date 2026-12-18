@echo off
rem Opens the PAIN program window, from any folder: ".\pain" in PowerShell, "pain" in Command Prompt, or double-click.
rem Needs Julia on PATH and the packages installed once (README.md, Steps 0 and 2).
julia --project="%~dp0PAIN_Program\PAIN.jl" "%~dp0PAIN_Program\PAIN.jl\scripts\run_gui.jl" %*
