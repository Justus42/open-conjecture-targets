# Vorbereitung Runde 13 (Entscheidung Justus 30.11.2026, Punkt 5): nur Entwurf, nicht aktiv

Diese Dateien ändern nichts. Der laufende Workflow (`.github/workflows/can-464-lean.yml`) und die Aussage-Datei
(`ziele/can-464/lean/Can464/Challenge.lean`) bleiben unverändert, bis Justus die Übernahme freigibt. Änderungen unter
`.github/` liegen außerhalb des Ziel-Ordners und gehen nur über Justus.

| Datei | Inhalt |
|---|---|
| `can-464-lean.yml.entwurf` | neuer Workflow |
| `Workflow.diff` | Unterschied zum laufenden Workflow |
| `Challenge.lean.entwurf` | Aussage-Datei ohne `count_bound`, SHA-256 `2ba467f9…f0` |
| `Challenge.diff` | Unterschied zur Aussage-Datei, die Prüfer E geprüft hat (SHA-256 `6dfc2c1f…3672`, unverändert seit Runde 8) |

## Workflow

1. **`sorry`:** Der Lauf schlägt fehl, wenn das Build-Log eine Zeile „declaration uses“ außerhalb von
   `Can464/Challenge.lean` enthält. Die Aussage-Datei behält ihre `sorry` mit Absicht (sie enthält nur Aussagen; die
   Beweise stehen in `Solution.lean`). Die Zahl der `sorry` in `Challenge.lean` wird ausgegeben.
2. **Axiome:** `#print axioms` läuft im Workflow (Datei in `/tmp`, nicht im Repo) für die 6 Sätze in `Solution.lean`
   und die 2 Kontrollen der Definition. Der Lauf schlägt fehl, wenn nicht genau 8 Axiom-Zeilen kommen, wenn ein
   anderes Axiom als `propext`, `Classical.choice`, `Quot.sound` auftaucht (auch `sorryAx`) oder wenn ein Satz
   „does not depend on any axioms“ meldet (dann ist zu prüfen, ob die Liste noch stimmt).
3. `count_bound` wird nicht mehr gedruckt; dafür die Aussagen aus `Challenge.lean` und `Solution.lean` nebeneinander.

Kontrollen am 30.11.2026, 07:2x UTC (lokal, mit den Skript-Teilen des Entwurfs; kein Beleg im Sinne des Protokolls):

| Eingabe | erwartet | Ergebnis |
|---|---|---|
| echte Axiom-Ausgabe (8 Zeilen, nur die drei Axiome) | grün | grün |
| ein Axiom `Can464.myAxiom` eingefügt | rot | rot |
| `sorryAx` eingefügt | rot | rot |
| eine Axiom-Zeile gelöscht | rot | rot |
| `sorry` nur in `Challenge.lean` | grün, Zahl 2 | grün, Zahl 2 |
| zusätzlich `sorry` in `Solution.lean` | rot | rot |

Beim Übernehmen nachzuziehen (noch nicht gemacht): die `#print axioms`-Zeilen am Ende von `B2Checks.lean` und
`Solution.lean` entfernen, damit `#print axioms` nur noch im Workflow steht.

## `count_bound` (F)

Entwurf: Satz und Docstring löschen, Kopfkommentar anpassen (`Challenge.diff`, 2 Teile). Sonst keine Zeile geändert;
die Aussagen `b2_bound`, `lhsB2_strictMonoOn`, 278, 3295, 264, 3150 und die Definitionen sind wörtlich gleich.
Kein anderer Lean-Teil benutzt `count_bound` (gesucht in `lean/Can464/`). Der Entwurf baut lokal (4 `sorry`, Zeilen 72,
79, 84, 89). Weil sich damit die Aussage-Datei ändert, muss der Abschlussprüfer `Challenge.diff` gegen den Stand von
Prüfer E sehen.
