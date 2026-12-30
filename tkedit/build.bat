@echo off
rem build.bat -- build tkEdit, tkedit\bin\tkedit.exe, from a tiko-lang source tree (a git clone
rem or GitHub's "Download ZIP"), on Windows x86-64.
rem
rem   tkedit\build.bat [tiko.exe, or the toolchain folder that holds it]
rem
rem NEEDS
rem   - a tiko toolchain OF THE SAME VERSION as this source tree: the Windows zip from
rem     https://github.com/PaulSquires/tiko-lang/releases, unpacked anywhere. A source tree has
rem     no vendor binaries (SDL3, tkControls' scintk, ...); the toolchain's pkg\vendor has them.
rem   - clang 18 or newer: C:\Program Files\LLVM\bin\clang.exe, or TIKO_CLANG.
rem   - Visual Studio 2022 or newer, or its Build Tools, with "Desktop development with C++":
rem     tkEdit links tkCodeEdit (Scintilla, C++) in, and its C++ runtime comes from there.
rem
rem THE COMPILER, the first found: the argument; TIKO_EXE; tiko.exe on PATH;
rem toolchains\tiko-windows in this tree (what build/package.sh makes).
rem
rem TWO STEPS, BOTH WITH THAT ONE COMPILER and its own inc\ and pkg\:
rem   1. the editor's scanner as the static archive bin\parser_windows_x86_64.a -- what
rem      'build/build.sh Release --lib' makes. It carries the compiler's std modules, and at
rem      tkEdit's link each std module must be one copy, so the compiler that builds tkEdit
rem      builds it too (tkedit/src/svc/parser).
rem   2. 'tiko build --profile release' in src\app, which writes tkedit\bin\tkedit.exe.

setlocal enabledelayedexpansion
for %%d in ("%~dp0..") do set "ROOT=%%~fd"
set "TK=%ROOT%\tkedit"

set "TIKO="
if not "%~1"=="" (
    if exist "%~f1\tiko.exe" (set "TIKO=%~f1\tiko.exe") else set "TIKO=%~f1"
)
if not defined TIKO if defined TIKO_EXE set "TIKO=%TIKO_EXE%"
if not defined TIKO for /f "delims=" %%t in ('where tiko.exe 2^>nul') do if not defined TIKO set "TIKO=%%t"
if not defined TIKO if exist "%ROOT%\toolchains\tiko-windows\tiko.exe" set "TIKO=%ROOT%\toolchains\tiko-windows\tiko.exe"
if not defined TIKO goto :nocompiler
if not exist "%TIKO%" (
    echo build: no tiko at !TIKO!
    exit /b 3
)

rem The toolchain's own headers and packages, never a tree's: TIKO_PKG would put this tree's
rem pkg\ first, whose vendor\ has headers and no binaries.
set "TIKO_PKG="
set "TIKO_INCLUDE="
set "TIKO_MODCACHE=%TK%\out\modcache"

set "TIKOVER="
for /f "delims=" %%v in ('"%TIKO%" --version 2^>nul') do if not defined TIKOVER set "TIKOVER=%%v"
set "TKVER="
for /f "tokens=2 delims==" %%v in ('findstr /b /c:"version" "%TK%\src\app\tiko.toml"') do if not defined TKVER set "TKVER=%%~v"
set "TKVER=%TKVER: =%"
set "TKVER=%TKVER:"=%"
echo build: compiler  %TIKO%  [%TIKOVER%]
echo build: tkEdit    %TKVER%
echo %TIKOVER% | findstr /c:"tiko %TKVER%" >nul || echo build: WARNING: this source tree is tkEdit %TKVER% -- use the tiko %TKVER% toolchain if the build fails

rem 1. THE SCANNER: build\sources.txt less its first entry, the compiler's main module. PowerShell
rem runs tiko here: the list is longer than the 8191 characters cmd takes on a command line.
if not exist "%ROOT%\bin" mkdir "%ROOT%\bin"
cd /d "%ROOT%"
del /q bin\parser_windows_x86_64.a 2>nul
echo build: bin\parser_windows_x86_64.a
powershell -NoProfile -Command "$s = Get-Content build/sources.txt | Where-Object { $_.Trim() -and $_ -notmatch '^\s*#' } | Select-Object -Skip 1; & $env:TIKO -lib $s src/api/tikoparser.tiko -i src -O2 -mt -o bin/parser_windows_x86_64.a; exit $LASTEXITCODE"
if errorlevel 1 goto :failed
if not exist bin\parser_windows_x86_64.a goto :failed

rem 2. tkEdit.
if not exist "%TK%\bin" mkdir "%TK%\bin"
cd /d "%TK%\src\app"
echo build: tkedit.exe
"%TIKO%" build --profile release
if errorlevel 1 goto :failed
if not exist "%TK%\bin\tkedit.exe" goto :failed
echo build: ok -- %TK%\bin\tkedit.exe
exit /b 0

:nocompiler
echo build: no tiko compiler. Download the Windows toolchain from
echo build:   https://github.com/PaulSquires/tiko-lang/releases
echo build: unpack it anywhere, and run:  tkedit\build.bat C:\path\to\the\toolchain
echo build: or set TIKO_EXE, or put its folder on PATH.
exit /b 3

:failed
echo build: FAILED. tkEdit needs clang 18+ and Visual Studio 2022+ or its Build Tools with
echo build: "Desktop development with C++" -- and a toolchain of the same version as this tree.
exit /b 1
