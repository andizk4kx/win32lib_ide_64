# Win32Lib IDE and libraries for OpenEuphoria 4.x, 64-bit

(Deutsche Fassung: [LIESMICH.md](LIESMICH.md))

## What was done

The following packages were ported from Euphoria 3.x (32-bit) to OpenEuphoria 4.x
(64-bit). The 32-bit versions are still there, in the folders without "64".

| Package | Version | Original | 64-bit port | Details |
|---|---|---|---|---|
| IDE | 1.0.4 | `ide` | `ide64` | [README_IDE64.txt](ide64/README_IDE64.txt) |
| win32lib | 0.70.4a | `win32lib` | `win32lib64` | [README_OE64.txt](win32lib64/README_OE64.txt) |
| EuGrid | 1.3.4 | `eugrid` | `eugrid64` | [README_64.txt](eugrid64/README_64.txt) |
| xControls | no overall version given | `xControls` | `xControls64` | [README_64.txt](xControls64/README_64.txt) |
| systray | no version given | `systray` | `systray64` | [README_64.txt](systray64/README_64.txt) |

In short: pointers, handles and structures are now 64-bit, names that have become
reserved words were changed, and some bugs of the originals were fixed. Tested with
OpenEuphoria 4.2 on Windows 11.

## Quick start for the IDE

Requirement: OpenEuphoria 4.x, 64-bit, with its `bin` folder in the `PATH`.
The examples use `D:\euphoria` and `D:\win32lib64`; replace them with your own folders.

**1. Set the folders.** If `euphoria4.2_Win64` and `win32lib64` are next to `ide64`,
nothing needs to be changed. Otherwise use **either** the files **or** the variables:

*Files in `ide64`*

- `eudir.txt`, first line: the OpenEuphoria folder (without `\bin`), e.g. `D:\euphoria`
- `euinc.txt`: the Include folder of win32lib64, e.g. `D:\win32lib64\Include`
- `eu.cfg`: the same Include folder in the line `-I D:\win32lib64\Include`.
  The interpreter needs it to find `win32lib.ew` before the IDE reads `euinc.txt`.

*Environment variables* (they take precedence over the two .txt files)

    set EUDIR=D:\euphoria
    set EUINC=D:\win32lib64\Include

The batch files do not use `EUDIR` and `EUINC`, see step 4.

**2. Set `-ldb` with an absolute path.** Without this switch the IDE takes about 12
seconds to start instead of 2. It belongs in `ide64\eu.cfg`, on a line of its own:

    -ldb x:\absolute_path

For example `-ldb c:\teksto` (already entered). The path must include the drive; a relative
path has no effect. It does not have to exist. Background:
[OE42_Startup_Delay.md](OE42_Startup_Delay.md)

**3. Start**, always from the folder `ide64`, because that is where `eu.cfg` is read:

    cd ide64
    euiw IDE.exw

**4. Or start with the batch files.** They do not look in the `PATH`, so they need to
know the OpenEuphoria folder:

| File | What to change |
|---|---|
| `ide64\ide64.bat` | Takes the folder from `OE64DIR`, otherwise from `eudir.txt`. If `eudir.txt`, `euinc.txt` and `eu.cfg` are correct, nothing needs to be changed. Without `euinc.txt` or `eu.cfg`, adapt `..\win32lib64\Include` in the line with `set EUINC=` |
| `win32lib64\oe64.bat` (starts demos and your own programs) | Does not read `eudir.txt`. Set `OE64DIR`, or adapt `%~dp0..\euphoria4.2_Win64` in the line `if not defined OE64DIR ...` |

Both can be set at once, without editing the batch files:

    set OE64DIR=D:\euphoria

Both batch files already pass `-ldb` with an absolute path.
