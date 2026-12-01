# Vorbereitung Runde 16: Workflow-Schritt für B3 (nur Entwurf, nicht aktiv)

Diese Dateien ändern nichts. Der laufende Workflow (`.github/workflows/can-464-lean.yml`) liegt außerhalb des
Ziel-Ordners und wird nur von Justus geändert.

| Datei | Inhalt |
|---|---|
| `can-464-lean.yml.entwurf` | laufender Workflow plus ein Schritt am Ende |
| `Workflow.diff` | Unterschied zum laufenden Workflow (nur der neue Schritt) |

Der neue Schritt bindet die fünf Aussagen von `B3Challenge.lean` per `example : Can464.B3.B3Bound := Can464.B3.b3Bound`
usw. an die Beweise, druckt die Definitionen und Aussagen, wie Lean sie liest, und schlägt fehl bei einem Fehler, bei
einer anderen Zahl als 5 Axiom-Zeilen oder bei einem anderen Axiom als `propext`, `Classical.choice`, `Quot.sound`.
Die bisherigen Schritte (B2) bleiben unverändert.

Kontrollen am 30.11.2026, 21:1x UTC (lokal, Skript-Teil des Schritts; kein Beleg im Sinne des Protokolls):

| Eingabe | erwartet | Ergebnis |
|---|---|---|
| echter Stand `bed0ef4` | grün | grün |
| zusätzliches Axiom `fakeAx` mit `#print axioms usesFake` statt `b3Cell697` | rot | rot |
| `example : Can464.B3.B3Cell475 := Can464.B3.b3Cell253` (falscher Beweis) | rot | rot |
