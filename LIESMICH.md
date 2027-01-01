# Win32Lib-IDE und Bibliotheken für OpenEuphoria 4.x, 64 Bit

(English version: [README.md](README.md))

## Was gemacht wurde

Die folgenden Pakete wurden von Euphoria 3.x (32 Bit) auf OpenEuphoria 4.x (64 Bit)
portiert. Die 32-Bit-Fassungen liegen weiterhin in den Ordnern ohne „64“.

| Paket | Version | Original | 64-Bit-Fassung | Einzelheiten |
|---|---|---|---|---|
| IDE | 1.0.4 | `ide` | `ide64` | [LIESMICH_IDE64.txt](ide64/LIESMICH_IDE64.txt) |
| win32lib | 0.70.4a | `win32lib` | `win32lib64` | [LIESMICH_OE64.txt](win32lib64/LIESMICH_OE64.txt) |
| EuGrid | 1.3.4 | `eugrid` | `eugrid64` | [LIESMICH_64.txt](eugrid64/LIESMICH_64.txt) |
| xControls | keine Gesamtversion angegeben | `xControls` | `xControls64` | [LIESMICH_64.txt](xControls64/LIESMICH_64.txt) |
| systray | keine Version angegeben | `systray` | `systray64` | [LIESMICH_64.txt](systray64/LIESMICH_64.txt) |

Kurz gesagt: Zeiger, Handles und Strukturen haben jetzt 64 Bit, Namen, die inzwischen
reservierte Wörter sind, wurden geändert, und einige Fehler der Originale sind behoben.
Getestet mit OpenEuphoria 4.2 unter Windows 11.

## Kurzanleitung zum Start der IDE

Voraussetzung: OpenEuphoria 4.x, 64 Bit, mit dem Ordner `bin` im `PATH`.
Die Beispiele verwenden `D:\euphoria` und `D:\win32lib64`, bitte durch die eigenen Ordner
ersetzen.

**1. Ordner einstellen.** Liegen `euphoria4.2_Win64` und `win32lib64` neben `ide64`, ist
nichts zu ändern. Sonst **entweder** die Dateien anpassen **oder** die Variablen setzen:

*Dateien in `ide64`*

- `eudir.txt`, erste Zeile: der OpenEuphoria-Ordner (ohne `\bin`), z. B. `D:\euphoria`
- `euinc.txt`: der Include-Ordner von win32lib64, z. B. `D:\win32lib64\Include`
- `eu.cfg`: derselbe Include-Ordner in der Zeile `-I D:\win32lib64\Include`.
  Der Interpreter braucht ihn, um `win32lib.ew` zu finden, bevor die IDE `euinc.txt` liest.

*Umgebungsvariablen* (sie haben Vorrang vor den beiden .txt-Dateien)

    set EUDIR=D:\euphoria
    set EUINC=D:\win32lib64\Include

Die .bat-Dateien werten `EUDIR` und `EUINC` nicht aus, siehe Schritt 4.

**2. `-ldb` mit absolutem Pfad setzen.** Ohne diesen Schalter braucht die IDE zum Start
etwa 12 statt 2 Sekunden. Er gehört in `ide64\eu.cfg`, in eine eigene Zeile:

    -ldb x:\absoluter_pfad

Zum Beispiel `-ldb c:\teksto` (schon eingetragen). Der Pfad muss mit Laufwerk angegeben sein,
ein relativer Pfad bringt nichts. Existieren muss er nicht. Hintergrund:
[OE42_Startverzoegerung.md](OE42_Startverzoegerung.md)

**3. Starten**, immer aus dem Ordner `ide64`, weil `eu.cfg` dort gelesen wird:

    cd ide64
    euiw IDE.exw

**4. Oder mit den .bat-Dateien starten.** Sie suchen nicht im `PATH` und müssen den
OpenEuphoria-Ordner deshalb kennen:

| Datei | Was zu ändern ist |
|---|---|
| `ide64\ide64.bat` | Nimmt den Ordner aus `OE64DIR`, sonst aus `eudir.txt`. Stimmen `eudir.txt`, `euinc.txt` und `eu.cfg`, ist nichts zu ändern. Ohne `euinc.txt` oder `eu.cfg` in der Zeile mit `set EUINC=` die Angabe `..\win32lib64\Include` anpassen |
| `win32lib64\oe64.bat` (startet Demos und eigene Programme) | Liest `eudir.txt` nicht. `OE64DIR` setzen oder in der Zeile `if not defined OE64DIR ...` die Angabe `%~dp0..\euphoria4.2_Win64` anpassen |

Für beide zusammen geht es auch ohne Änderung an den .bat-Dateien:

    set OE64DIR=D:\euphoria

Beide .bat-Dateien übergeben `-ldb` bereits mit einem absoluten Pfad.
