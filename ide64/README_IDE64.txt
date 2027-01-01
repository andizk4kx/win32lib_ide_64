IDE for Win32Lib - version for OpenEuphoria 4.x, 64-bit
=======================================================

To start:  ide64.bat              or  ide64.bat project.prj

The neighbouring folders euphoria4.2_Win64 and win32lib64 are expected. A
different OpenEuphoria folder can be given with the variable OE64DIR. Projects
(.prj) of the 32-bit IDE can be opened, the format is the same.

Without environment variables: if EUDIR or EUINC is not set, the IDE and the
editor read the files eudir.txt and euinc.txt in this folder.
- Contents: one directory per line (or separated by ;). Relative entries are
  based on the folder of the IDE. Directories that do not exist are skipped.
- Variables that are set take precedence over the files.
- The values also apply to programs started from the IDE.
- The interpreter looks for win32lib.ew before the IDE has even started.
  Without EUINC it finds it through eu.cfg, which is only looked for in the
  current folder. So start IDE.exw and Editor.exw in this folder (a double
  click will do). If win32lib is moved: adjust euinc.txt and eu.cfg.
- ide64.bat uses OE64DIR, otherwise eudir.txt, otherwise the neighbouring
  folder.

Fast start (-ldb)
-----------------
Without the switch -ldb, starting takes about 12 seconds instead of 2, because
the interpreter keeps looking for language files. ide64.bat sets it by itself.
For a double click on IDE.exw or Editor.exw it is in eu.cfg in this folder:

  -I ..\win32lib64\include
  -ldb c:\teksto

- The path MUST be absolute (with drive). A relative path has no effect.
- It does not have to exist. It is not a directory but a path plus the
  beginning of the file name: the file looked for is c:\teksto.edb. If that
  file is missing, the built-in English messages are used.
- eu.cfg only applies when starting in its folder. For programs in other
  folders, create an eu.cfg there as well.
- The Euphoria documentation does not mention the switch, only "eui --help"
  does. Background: ..\OE42_Startup_Delay.md

What was changed
----------------
- DLL calls and structures: pointers and handles are 64-bit
  (process.ew, Irregular.ew, alphablend.ew, nlsEu.ew, Prop.ew,
  IDE_ScrollingTable.ew, IDE_syntax.ew, IDE.exw).
- Includes\IDE_oe64.ew is new: interpreter, start options, help pages.
- Run and Launch start euiw.exe (eui.exe for .ex) instead of exw.exe / ex.exe.
- Bind uses eubind.exe instead of bindw.
- Help on Euphoria words opens the pages in euphoria4.2_Win64\docs\html.
- The font file of the 32-bit IDE (Files\SynFont2.ini) is still read.
- Window position "respect the taskbar": the generated code now uses
  w32new_memset/w32acquire_mem, which are always available.
- convertIDEcfg.exw: the missing file tk_trim.e is no longer needed.
- Files\IDE.cfg points to the help files in ide64.
- Launcher: arguments typed in by hand are saved (they were lost in the
  original), programs with spaces in their path are found.
- Printing: "Use Default Printer" now works (in the original the check box was
  only read after the window had been closed); without "More Options" the IDE
  no longer aborts with "prter has not been assigned"; landscape format uses
  the whole sheet.
- F1 on a Win32lib word without a help page of its own shows the overview
  instead of a file that does not exist. Files\IDE.cfg now also knows the help
  for Win32lib (win32lib64\docs) and for Colored Buttons.

Known issues
------------
- Printing with "2 Up" / "4 Up": the line width is estimated from the average
  character width. With a proportional font, long lines can run into the
  neighbouring column (as in the original). Remedy: use a fixed-width font,
  e.g. Courier New.
- The help of the XPM editor (Docs\XPMmer.hlp) is in the old WinHelp format,
  which Windows 11 no longer displays.

When adapting your own projects
-------------------------------
- No "include dll.e" together with win32lib. OpenEuphoria then uses its own
  file, in which C_POINTER is only 32 bits wide. win32lib.ew brings along
  everything needed. Programs without win32lib use "include std/dll.e".
- New reserved words can no longer be used as names, e.g. loop, switch, case,
  break, continue, entry, label, override, public, export, routine, until.
- The 64-bit versions of systray.ew and eugrid.ew are in win32lib64\Include.
  Projects that still have an old copy in the project folder: replace it,
  otherwise the 32-bit version is used.
- An EXE created with Bind takes about 3 seconds until the first window
  appears.
