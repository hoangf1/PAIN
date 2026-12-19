@echo off
rem Opens the PAIN program window, from any folder: ".\pain" in PowerShell, "pain" in Command Prompt, or double-click.
rem Needs the packages installed once (README.md, Step 2) and julia.exe on PATH; if it is not on PATH, set JULIA to
rem julia.exe's full path (README.md, Step 3).
setlocal
set "PAIN_JULIA=julia"
if defined JULIA set "PAIN_JULIA=%JULIA%"
"%PAIN_JULIA%" --project="%~dp0PAIN_Program\PAIN.jl" "%~dp0PAIN_Program\PAIN.jl\scripts\run_gui.jl" %*
if errorlevel 1 (
    echo.
    echo The program window did not start: see the message above. Julia must be on PATH, or JULIA set to julia.exe's
    echo full path, and the packages installed once ^(README.md, Steps 0, 2 and 3^).
    pause
)
