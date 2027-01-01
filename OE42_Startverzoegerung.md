# OpenEuphoria 4.2 (Win64): langsamer Start von win32lib-Programmen

Stand 31.12.2026, Interpreter `C:\claude4\euphoria4.2_Win64\bin\eui.exe` (Build 08.02.2024).

## Symptom

- `include win32lib.ew` braucht mit `eui` 7 bis 12 s, unter Euphoria 3 etwa 0,5 s.
- Der Prozess rechnet dabei kaum (unter 1 s CPU). Laufen mehrere gleichzeitig,
  bremsen sie sich gegenseitig (11 parallel: rund 125 s).
- Mit `euc` übersetzte Programme sind nicht betroffen (Start samt Testlauf 1,4 s).

## Auslöser

Beim Einlesen baut der Interpreter für Bezeichner, deren Datei nicht direkt
eingebunden ist, einen Warntext zusammen. Für **jeden** solchen Text sucht er
erneut Sprachdatenbanken (`teksto_en.edb`, `teksto.edb`) auf der Platte.
Diese Dateien gibt es in der Installation nicht, also werden jedes Mal alle
Suchpfade erfolglos durchlaufen.

Aufrufkette (mit gdb in 5 von 6 Stichproben gesehen):

    IncludePop -> Resolve_forward_references -> resolve_file -> find_reference
      -> keyfind            source\symtab.e, Zeile 1052 (und 853)
      -> GetMsgText         source\msgtext.e, Zeile 767
      -> get_text           include\std\locale.e
      -> locate_file        include\std\filesys.e
      -> file_exists        GetFileAttributesA je Suchpfad

Der Text wird auch dann erzeugt, wenn Warnungen aus sind: `GetMsgText` läuft
vor `Warning(...)`. `without warning` und `-W none` helfen deshalb nicht
(gemessen: 10,8 s mit `-W none`).

win32lib ist besonders betroffen, weil es alter Euphoria-3-Stil ist: `global`-
Symbole werden dateiübergreifend benutzt, ohne die Datei direkt einzubinden.

Aufrufe beim Laden von win32lib (gdb-Zähler):

| Funktion | Aufrufe |
|---|---|
| IncludePush | 68 |
| GetMsgText / get_text | 121 |
| locate_file | 219 |
| canonical_path | 1923 |
| file_exists | 4023 |

## Beleg und Sofortabhilfe

Mit absolutem Pfad für die Sprachdatenbank kehrt `locate_file` sofort zurück.
Die Datei muss nicht existieren, die eingebauten Meldungen werden verwendet:

    eui -ldb C:\nix\teksto prog.exw

| Aufruf | Zeit (3 Läufe) |
|---|---|
| normal | 12,4 / 8,2 / 6,9 s |
| mit `-ldb C:\nix\teksto` | 1,5 / 1,6 / 1,9 s |
| nahezu leeres Programm zum Vergleich | 0,6 bis 1,3 s |

`win32lib64\oe64.bat` benutzt diese Option bereits.

## Vorschläge zur Behebung

1. **Dauerhaft ohne Codeänderung:** `-ldb <absoluter Pfad>` in `bin\eu.cfg`
   eintragen. In einer `eu.cfg` im Startordner geprüft: 1,8 statt 11,9 s. In
   `bin\eu.cfg` und für `euc` noch nicht ausprobiert.
2. **Im Interpreter, kleinste Änderung:** in `get_text` (locale.e) oder
   `GetMsgText` (msgtext.e) das Ergebnis der Suche merken, auch "nicht
   gefunden", und nur einmal je Datenbankname suchen.
3. **In symtab.e:** den Text erst erzeugen, wenn die Warnung wirklich
   ausgegeben wird (Warnungsschalter vor `GetMsgText` prüfen).
4. **In win32lib:** benutzte Dateien direkt einbinden, dann entfallen die
   Warnungen. Viel Aufwand, behebt nur diese eine Bibliothek.

Empfehlung: 2 und 3, danach den Interpreter neu bauen und mit der Tabelle oben
vergleichen.

## Offene Frage

In einem interpretierten Messprogramm kostet ein `get_text` ohne `-ldb` nur
rund 2 ms. Beim Laden sind es rechnerisch 50 bis 90 ms je Aufruf. Woher der
Unterschied kommt, ist nicht geklärt; ein Virenscanner, der Dateizugriffe
verzögert, wäre möglich, ist aber nicht geprüft.

## Ausgeschlossen

- Druckerabfrage von win32lib (unter 0,1 s) und lange PATH-Variable (mit
  gekürztem PATH ebenfalls 12,3 s).
- `canonical_path(..., CORRECT)` je include: rund 1 ms, zusammen unter 0,1 s.
  Das war zunächst die Vermutung und ist falsch.

## Nachmessen

    set EUDIR=C:\claude4\euphoria4.2_Win64
    set EUINC=C:\claude4\win32lib64\Include
    eui -batch test.ex          (test.ex: include win32lib.ew)

Aufrufe zählen mit gdb (`c:\claude3\w64devkit\bin\gdb.exe`), die Namen stehen
in der EXE: `break _31get_text`, `ignore 1 10000000`, `run`, `info breakpoints`.
