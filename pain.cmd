@echo off
rem Opens the PAIN program window: ".\pain.cmd" in PowerShell from this folder, "pain" from any folder once this folder
rem is on PATH (README.md, Step 3), or double-click. Needs the packages installed once (README.md, Step 2).
rem It finds Julia itself, in this order: JULIA (a full path to julia.exe, quotes allowed, or a command name), julia on
rem PATH (any extension), the Microsoft Store / juliaup launcher, then the newest julia.exe that juliaup or the
rem julialang.org installer put in their folders. ".\pain.cmd --which" prints the Julia it found and does not open the
rem window. No delayed expansion, no parenthesized block holds a path and every printed path is quoted, so "!", "(x86)"
rem and "&" in paths are safe.
setlocal DisableDelayedExpansion
set "PAIN_JULIA="
call :find_julia
if not defined PAIN_JULIA goto :not_found
if /i "%~1"=="--which" goto :which
call "%PAIN_JULIA%" --project="%~dp0PAIN_Program\PAIN.jl" "%~dp0PAIN_Program\PAIN.jl\scripts\run_gui.jl" %*
if not errorlevel 1 exit /b 0
echo.
echo The program window did not start: see the message above. If it says a package is missing, install the
echo packages once (README.md, Step 2). Julia used: "%PAIN_JULIA%"
pause
exit /b 1

:which
echo "%PAIN_JULIA%"
exit /b 0

:not_found
echo Julia was not found. Install it in PowerShell with:  winget install julia -s msstore
echo then close PowerShell, open a new one and run .\pain.cmd again (README.md, Step 0). If Julia is installed
echo somewhere else, set JULIA to its julia.exe (README.md, Step 3).
pause
exit /b 1

:find_julia
if not defined JULIA goto :find_path
set "PAIN_J=%JULIA:"=%"
if exist "%PAIN_J%" if not exist "%PAIN_J%\" set "PAIN_JULIA=%PAIN_J%"
if defined PAIN_JULIA goto :eof
for /f "delims=" %%J in ('where "%PAIN_J%" 2^>nul') do if not defined PAIN_JULIA set "PAIN_JULIA=%%J"
if defined PAIN_JULIA goto :eof
echo Note: JULIA is set to "%PAIN_J%", which is neither a julia.exe file nor a command, so it is ignored.
echo To clear it, run in PowerShell: [Environment]::SetEnvironmentVariable('JULIA', $null, 'User')
:find_path
for /f "delims=" %%J in ('where julia 2^>nul') do if not defined PAIN_JULIA set "PAIN_JULIA=%%J"
if defined PAIN_JULIA goto :eof
if exist "%LOCALAPPDATA%\Microsoft\WindowsApps\julia.exe" set "PAIN_JULIA=%LOCALAPPDATA%\Microsoft\WindowsApps\julia.exe"
if defined PAIN_JULIA goto :eof
if exist "%USERPROFILE%\.juliaup\bin\julia.exe" set "PAIN_JULIA=%USERPROFILE%\.juliaup\bin\julia.exe"
if defined PAIN_JULIA goto :eof
for /f "delims=" %%J in ('powershell -NoProfile -Command "Get-ChildItem \"$env:USERPROFILE\.julia\juliaup\julia-*\bin\julia.exe\", \"$env:LOCALAPPDATA\Programs\Julia-*\bin\julia.exe\" -ErrorAction SilentlyContinue | Sort-Object { [version](($_.Directory.Parent.Name -replace '^^[Jj]ulia-', '') -replace '\+.*$', '') } | Select-Object -Last 1 -ExpandProperty FullName" 2^>nul') do set "PAIN_JULIA=%%J"
goto :eof
