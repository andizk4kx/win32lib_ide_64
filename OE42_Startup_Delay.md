# OpenEuphoria 4.2 (Win64): slow start of win32lib programs

As of 31 December 2026, interpreter `C:\claude4\euphoria4.2_Win64\bin\eui.exe` (build of 8 February 2024).

## Symptom

- `include win32lib.ew` takes 7 to 12 s with `eui`, compared with about 0.5 s under
  Euphoria 3.
- The process does hardly any computing during this time (less than 1 s of CPU). If
  several run at once, they slow each other down (11 in parallel: around 125 s).
- Programs translated with `euc` are not affected (start including test run: 1.4 s).

## Trigger

While reading the source, the interpreter builds a warning text for identifiers whose
file is not included directly. For **every** such text it searches the disk again for
language databases (`teksto_en.edb`, `teksto.edb`). These files do not exist in the
installation, so all search paths are gone through in vain each time.

Call chain (seen with gdb in 5 out of 6 samples):

    IncludePop -> Resolve_forward_references -> resolve_file -> find_reference
      -> keyfind            source\symtab.e, line 1052 (and 853)
      -> GetMsgText         source\msgtext.e, line 767
      -> get_text           include\std\locale.e
      -> locate_file        include\std\filesys.e
      -> file_exists        GetFileAttributesA for each search path

The text is generated even when warnings are off: `GetMsgText` runs before
`Warning(...)`. That is why `without warning` and `-W none` do not help
(measured: 10.8 s with `-W none`).

win32lib is hit particularly hard because it is written in the old Euphoria 3 style:
`global` symbols are used across files without including the file directly.

Calls while loading win32lib (gdb counters):

| Function | Calls |
|---|---|
| IncludePush | 68 |
| GetMsgText / get_text | 121 |
| locate_file | 219 |
| canonical_path | 1923 |
| file_exists | 4023 |

## Evidence and immediate remedy

With an absolute path for the language database, `locate_file` returns immediately.
The file does not have to exist; the built-in messages are used:

    eui -ldb C:\nix\teksto prog.exw

| Call | Time (3 runs) |
|---|---|
| normal | 12.4 / 8.2 / 6.9 s |
| with `-ldb C:\nix\teksto` | 1.5 / 1.6 / 1.9 s |
| almost empty program for comparison | 0.6 to 1.3 s |

`win32lib64\oe64.bat` already uses this option.

## Suggested fixes

1. **Permanent, without changing code:** enter `-ldb <absolute path>` in `bin\eu.cfg`.
   Checked in an `eu.cfg` in the start folder: 1.8 instead of 11.9 s. Not yet tried in
   `bin\eu.cfg` or for `euc`.
2. **In the interpreter, smallest change:** in `get_text` (locale.e) or `GetMsgText`
   (msgtext.e), remember the result of the search, including "not found", and search
   only once per database name.
3. **In symtab.e:** generate the text only when the warning is actually issued (check
   the warning switch before `GetMsgText`).
4. **In win32lib:** include the files used directly, then the warnings disappear. A lot
   of work, and it only fixes this one library.

Recommendation: 2 and 3, then rebuild the interpreter and compare with the table above.

## Open question

In an interpreted measuring program, one `get_text` without `-ldb` costs only around
2 ms. During loading it works out at 50 to 90 ms per call. The reason for the difference
has not been established; a virus scanner delaying file access is possible, but has not
been checked.

## Ruled out

- win32lib's printer query (less than 0.1 s) and a long PATH variable (also 12.3 s with
  a shortened PATH).
- `canonical_path(..., CORRECT)` for each include: around 1 ms, less than 0.1 s in
  total. This was the initial suspicion and is wrong.

## Repeating the measurement

    set EUDIR=C:\claude4\euphoria4.2_Win64
    set EUINC=C:\claude4\win32lib64\Include
    eui -batch test.ex          (test.ex: include win32lib.ew)

Count calls with gdb (`c:\claude3\w64devkit\bin\gdb.exe`); the names are in the EXE:
`break _31get_text`, `ignore 1 10000000`, `run`, `info breakpoints`.
