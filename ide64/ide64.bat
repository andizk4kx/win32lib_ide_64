@echo off
rem Startet die IDE mit OpenEuphoria 64-Bit, optional mit einer Projektdatei:
rem   ide64.bat [projekt.prj]
rem OpenEuphoria: Variable OE64DIR, sonst eudir.txt, sonst Nachbarordner
setlocal
set PRJ=
if not "%~1"=="" set PRJ="%~f1"
cd /d "%~dp0"
if "%OE64DIR%"=="" if exist eudir.txt set /p OE64DIR=<eudir.txt
if "%OE64DIR%"=="" set OE64DIR=..\euphoria4.2_Win64
for %%i in ("%OE64DIR%") do set EUDIR=%%~fi
for %%i in ("..\win32lib64\Include") do set EUINC=%%~fi
rem euinc.txt liest die IDE selbst, win32lib.ew findet sie dann ueber eu.cfg
if exist euinc.txt if exist eu.cfg set EUINC=
start "" "%EUDIR%\bin\euiw.exe" -ldb "%EUDIR%\bin\teksto" "%~dp0IDE.exw" %PRJ%
