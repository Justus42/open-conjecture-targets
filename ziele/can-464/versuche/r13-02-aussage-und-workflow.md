# R13-02 Aussage-Datei ohne `count_bound`, Workflow mit Fehlschlag-Regeln (Stufe 3, Runde 13)

- **Datum:** 30.11.2026, 08:12–08:29 UTC.
- **Auftrag:** Entscheidung Justus 30.11.2026 (nach PR #39), Punkt 2: Entwürfe aus `versuche/r13-vorbereitung/` anwenden;
  Workflow als eigener PR; Fehlschlag bei `sorry` außerhalb von `Challenge.lean`, bei Axiomen außer `propext`,
  `Classical.choice`, `Quot.sound` in den Sätzen von `Solution.lean` und bei fehlender `rfl`-Bindung; `#print axioms` im
  Workflow; danach ein Lauf in Actions aus frischem Checkout am endgültigen Commit.
- **Ergebnis:** Umgesetzt. **Lauf 18 grün** am endgültigen Commit `719427f`. Alle vier Negativkontrollen in Actions
  schlagen an der richtigen Stelle an. Eine Schwäche des Axiom-Parsers zeigte sich dabei und ist behoben (unten).

## Änderungen

| Datei | Änderung | Zweig / Commit |
|---|---|---|
| `lean/Can464/Challenge.lean` | `count_bound` mit Docstring entfernt, Kopfkommentar angepasst; gleich dem Entwurf, SHA-256 `2ba467f9…f0`. Diff gegen den Stand von Prüfer E: `versuche/r13-vorbereitung/Challenge.diff` | `claude/project-thread-vvv4dt` @ `5329602` |
| `lean/Can464/B2Checks.lean`, `Solution.lean`, `LemmaChecks.lean` | alle `#print`, `#print axioms`, `#check` und die zugehörigen `set_option` am Dateiende entfernt, Kopfkommentare angepasst. Keine Aussage und kein Beweis geändert | ebenda |
| `.github/workflows/can-464-lean.yml` | neue Schritte (unten) | `claude/project-thread-vvv4dt-r13-workflow` @ `719427f` (eigener PR, enthält die Lean-Commits oben) |

## Workflow (Schritte nach dem Build)

1. **`sorry` außerhalb von `Challenge.lean`:** Fehlschlag, wenn das Build-Log eine Zeile „declaration uses“ für eine
   andere Datei enthält. Die Zahl der `sorry` in `Challenge.lean` wird ausgegeben (jetzt 4).
2. **Bindung und Axiome:** Der Workflow liest die Namen aller `theorem` aus `Challenge.lean` selbst, schreibt für jeden
   `example : type_of% @Can464.Solution.X = type_of% @Can464.X := rfl` und `#print axioms Can464.Solution.X` in eine
   Datei unter `/tmp` und lässt Lean sie prüfen. Fehlschlag, wenn ein Satz in `Solution.lean` fehlt oder etwas anderes
   aussagt, wenn nicht für jeden Satz genau eine Axiomliste kommt, oder wenn ein anderes Axiom als die drei erlaubten
   auftaucht (auch `sorryAx`). Die Bindung hängt damit nicht an den `example`-Zeilen in `Solution.lean`.
3. Ausgabe der Definitionen und Aussagen (`#print`, `#check`), dann zur Information die Axiome einiger Kontrollen.

Die `native_decide`-Sperre bleibt unverändert.

## Negativkontrollen in Actions (Zweig `claude/project-thread-vvv4dt-r13-workflow`)

Jede Kontrolle ist ein eigener Commit, danach wieder zurückgenommen.

| Kontrolle | Commit | Lauf | erwartet | Ergebnis |
|---|---|---|---|---|
| N1: `sorry` in `Solution.glied14_3_5_3` | `e90587e` | 13, https://github.com/Justus42/open-conjecture-targets/actions/runs/46380973710 | rot im Schritt `sorry` | rot im Schritt `sorry`: „FAIL: sorry outside Challenge.lean“ |
| N2: eigenes `axiom negControlFalse : False`, benutzt in `Solution.ca_4_6_4_ge_264` | `afd6f1b` | 14, https://github.com/Justus42/open-conjecture-targets/actions/runs/46381025199 | rot im Schritt Axiome | rot im Schritt Axiome, aber aus halb falschem Grund (siehe unten) |
| N3/N4: `Solution.ca_5_7_5_ge_3150` gelöscht; `Solution.ca_4_6_4_ge_264` sagt `263 ≤ N` (je ohne `example` in der Datei) | `518824c` | 15, https://github.com/Justus42/open-conjecture-targets/actions/runs/46381087320 | rot im Schritt Bindung | rot: „Type mismatch“ (Zeile 264) und „Unknown identifier `Can464.Solution.ca_5_7_5_ge_3150`“ |
| N2b: wie N2, mit verbessertem Parser | `f1a485f` | 17, https://github.com/Justus42/open-conjecture-targets/actions/runs/46381642303 | rot, Axiom benannt | rot, Ausgabe nennt `Can464.Solution.negControlFalse` |

**Gefundene Schwäche (N2):** Lean bricht die Axiomliste von `ca_4_6_4_ge_264` auf zwei Zeilen um. Der erste Parser
arbeitete zeilenweise. Er schlug zwar an, weil die umbrochene erste Zeile nicht ins Muster passte (also sicher, aber
aus Zufall), und hätte bei einer langen, aber erlaubten Liste fälschlich rot gemeldet. Behoben in `ac0821a`: das Log
wird vor dem Prüfen zu einer Zeile zusammengefügt. N2b bestätigt die Korrektur.

## Endgültiger Lauf

- **Lauf 18 grün**, Zweig `claude/project-thread-vvv4dt-r13-workflow` @ `719427f`, frischer Checkout,
  08:26:10–08:28:21 UTC, https://github.com/Justus42/open-conjecture-targets/actions/runs/46381670382 (Job 141722000166).
- Lean 4.35.0 (`eb6cafb`), Mathlib `56a005855ea17e0b0958f73ec801ae140b0a1679` (`v4.35.0`), Cache von
  `https://cache.mathlib.org/mathlib4-master`.
- Log als Datei: `versuche/r13-lauf18-log.txt` (446 Zeilen, SHA-256 `b7349d4a…0413`; Zugangsdaten von GitHub maskiert).
- `sorry`: 4 in `Challenge.lean` (Z. 72, 79, 84, 89), sonst keine. Nur diese 4 Warnungen.
- SHA-256 im Log: `Challenge.lean` `2ba467f9…f0`, `Solution.lean` `6b5e426d…51c3`.
- Bindung und Axiome: „OK: 6 statements bound by rfl, axioms only propext, Classical.choice, Quot.sound“.
- Lean-Dateien in `719427f` gleich `5329602` (nur der Workflow unterscheidet sich).

## Abweichungen und eigene Fehler

- Beim Entfernen der `#print axioms`-Zeilen aus `LemmaChecks.lean` schnitt mein Skript zuerst am Kopfkommentar ab und
  löschte die ganze Datei bis auf 8 Zeilen. Vor dem Commit bemerkt (`git diff --stat`), Datei wiederhergestellt und neu
  geschnitten. Nicht committet.
- Der erste Axiom-Parser war zeilenweise (siehe N2). Die grünen Läufe 16 (alter Parser, `06fff02`) und 18 (neuer Parser)
  haben dieselben Lean-Dateien.
- Das Log lag zuerst als `versuche/r13-lauf18.log` vor und wurde wegen `*.log` in `.gitignore` stillschweigend nicht
  committet (Prüfer F, Befund B1). Nachgereicht als `versuche/r13-lauf18-log.txt`, Inhalt gleich (SHA-256 `b7349d4a…0413`).
- Die Negativkontrollen liegen als Commits mit Rücknahme in der Geschichte des Workflow-Zweigs.
- Auftrag nennt „fünf Aussagen“; `Challenge.lean` enthält jetzt sechs Sätze (`b2_bound`, `lhsB2_strictMonoOn`, 278, 3295,
  264, 3150). Alle sechs sind gebunden.

## Offene Punkte

- Merge: PR der Lean-Änderungen (Zielordner) und Workflow-PR (Justus). Der Workflow-PR enthält die Lean-Commits mit.
- Abschlussprüfer F (eigene Sitzung).
