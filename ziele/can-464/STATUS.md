# Status: `CAN(4, 6, 4)`

Zuletzt geändert: 29.11.2026 (nach Runde 1).

- **Stufe:** 0 beendet
- **Runden verbraucht:** 1 von 1
- **Nächster Schritt:** wartet auf Justus (Entscheidung über Stufe 1). Keine neue Runde ohne Justus.

## Stand-Wache

| Datum | Ergebnis | nicht erreicht |
|---|---|---|
| 29.11.2026 (Anlage) | ca-tools laut CA-Chat: Schranke 257, bester Wert 340; Überschlag 264 ungeprüft | Literatur zum Zählargument, Stand von ca-tools nicht selbst gelesen |
| 29.11.2026 (R1-01) | ca-tools `@ 1ca212f` selbst gelesen: 257 (Bush) / 340 bestätigt; Zählargument nicht gefunden (vorläufig, siehe `versuche/r1-01-literatur.md` §9.2); keine Schranke > `q^t + 1` für `q >= 4`; niemand sichtbar dran; CKRS 2010 aus Justus’ PDF gelesen: für die Zelle nur `+1`, Zählargument nicht dort, „counting arguments“ dort nur Satz 8.1 (`t = 3`) | Palomar, Text von Issues/PRs |

### Vormerkungen für die nächste Stand-Wache

- Hiess–Kampel, arXiv `2510.17596`, im Volltext lesen.
- Suche unter „surjective codes“, mit Positivkontrolle.
- Lesestände klären für Choi–Kim–Oh, Kostochka, Kounias–Petros, Bai.

## Aussagen

| Nr. | Aussage | Status | Belegart | Fundstelle |
|---|---|---|---|---|
| A1 | `CAN(4, 6, 4) >= 264` | vermutet | Argument, vom Urheber und vom Begleit-Chat gerechnet | `ZIEL.md` |
| A2 | `CAN(5, 7, 5) >= 3150` | vermutet | wie A1 | `ZIEL.md` |

## Korrekturen

| früher | später | Quelle |
|---|---|---|
| R1-01: „ca-tools nimmt nur veröffentlichte Schranken (Issue)“ | Die Issue-Vorlage betrifft veröffentlichte Array-Größen (`CITED`); für untere Schranken ist kein Weg beschrieben | Gegenprüfung Justus 29.11.2026 |
| R1-01 §1 gibt L2 der CA-Notiz `LITERATURE_CHECK_CAN_QPLUS2.md` als Feststellung wieder | L2 lautet dort „nicht entschieden“ (KP1975 und SMM1998 ungelesen) | Gegenprüfung Justus 29.11.2026 |
| R1-01: ca-tools `@ 1ca212f`, offene PRs #99, #102–#105 | ca-tools jetzt `f5af2d9`; #99, #102–#105 gemergt; Schrankendateien und Zellen `(4, 6, 4)`, `(5, 7, 5)` unverändert (257 / 340, 3126 / 4250) | Gegenprüfung Justus 29.11.2026, nachgesehen am selben Tag |
| R1-01 §5: Hiess–Kampel `2510.17596` „nur Abstract oder Review gelesen“ | „Suchspur, ungelesen“ (nur Suchmaschinen-Auszug) | R1-01 §9.2 |
| R1-01 §8: „ohne den Vorbehalt“ | Nur der Vorbehalt zu CKRS entfällt; die übrigen bleiben (§9.2) | R1-01 §9.2 |

## Verbrauch

| Runde | Subagenten | Dauer | Fremdmodell-Anfragen |
|---|---|---|---|
| 1 | 0 (eine Sitzung) | etwa 60 Minuten mit zwei Nachträgen | 0 |
