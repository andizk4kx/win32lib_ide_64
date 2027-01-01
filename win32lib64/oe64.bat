@echo off
rem Startet ein win32lib-Programm mit OpenEuphoria 4.x (64 Bit)
rem Aufruf: oe64.bat programm.exw [parameter]
setlocal
if not defined OE64DIR set "OE64DIR=%~dp0..\euphoria4.2_Win64"
set "EUDIR=%OE64DIR%"
set "EUINC=%~dp0Include"
if "%~1"=="" (
  echo Aufruf: %~nx0 programm.exw [parameter]
  exit /b 1
)
set "PROG=%~f1"
rem Die Demos erwarten ihren eigenen Ordner als aktuelles Verzeichnis
cd /d "%~dp1"
rem -ldb mit absolutem Pfad vermeidet die langsame Suche nach Sprachdateien
"%OE64DIR%\bin\eui.exe" -ldb "%~d0\nix\teksto" "%PROG%" %2 %3 %4 %5 %6 %7 %8 %9
