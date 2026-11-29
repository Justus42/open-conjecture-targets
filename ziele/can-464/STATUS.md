# Status: `CAN(4, 6, 4)`

Zuletzt geändert: 29.11.2026 (nach Runde 2). Fassung nach Runde 1: `archiv/STATUS-nach-R1.md`.

- **Stufe:** 1 (seit 29.11.2026, Entscheidung Justus); Ende: „behauptet“ mit Prüfvermerk oder Befund
- **Runden verbraucht:** 1 von 2 in Stufe 1 (Runde 2; Stufe 0: 1 von 1)
- **Nächster Schritt:** wartet auf Justus. Quistorff–Schlage-Puchta gelesen (R2-01 §7, kein Zählargument,
  `(4, 6, 4)` dort 257–375). Vor dem Prüfer: Abgleich Programm 1 gegen Programm 2 durch eine dritte Sitzung (Protokoll 5.2). Bis dahin ist
  „beide Programme stimmen überein“ unbelegt.

## Stand-Wache

| Datum | Ergebnis | nicht erreicht |
|---|---|---|
| 29.11.2026 (R1-01) | ca-tools `@ 1ca212f`: 257 (Bush) / 340; Zählargument nicht gefunden; keine Schranke `> q^t + 1` für `CAN(t, t + 2, q)` mit `t >= q >= 4` (CKRS Satz 8.1 gibt für `t = 3` mehr, z. B. 135 für `(3, 7, 5)`); niemand sichtbar dran | Palomar, Text von Issues/PRs |
| 29.11.2026, 18:09–18:15 UTC (R2-01, allein und zuerst, Commit `15ebff0`) | ca-tools `@ f5af2d9` unverändert (257 / 340, 3126 / 4250); Hiess–Kampel und Choi–Kim–Oh im Volltext: nur binär, kein Zählargument; „surjective codes“-Suche (Positivkontrolle bestanden) ohne Fund; 264 und Argument nicht gefunden; niemand sichtbar dran | Quistorff–Schlage-Puchta zunächst gesperrt, nach Upload gelesen (§7, nichts gefunden); Kostochka, Kounias–Petros (kein Volltext), Text von Issues/PRs |

## Aussagen

| Nr. | Aussage | Status | Belegart | Fundstelle |
|---|---|---|---|---|
| A1 | `CAN(4, 6, 4) >= 264` | vermutet | Herleitung (Beweiskette, noch nicht geprüft) | `behauptungen/b1-zaehlschranke-t-t2-q.md`, Folgerung 2 |
| A2 | `CAN(5, 7, 5) >= 3150` | vermutet | wie A1 | ebenda, Folgerung 3 |
| A3 | allgemeine Fassung für `CAN(t, t + 2, q)`, nichttrivial für `t >= q` | vermutet | wie A1 | ebenda, Satz und Folgerung 1 |

Kontrollen der Runde 2 (vom Autor der Kette selbst, keine Prüfung): Programm 1 an 124 Zellen von ca-tools
und 39 Literaturwerten nie über dem wahren Wert; Glied-Kontrolle an 5 optimalen Arrays und dem 340er:
alle Glieder gelten (`rechnung/ERGEBNIS-R2.md`). Programm 2 aus getrennter Sitzung: `r2-p2/`.

## Korrekturen

| früher | später | Quelle |
|---|---|---|
| R1-01 und älter: siehe `archiv/STATUS-nach-R1.md` | unverändert gültig | — |
| Stand-Wache R1-01: „keine Schranke > `q^t + 1` für `q >= 4`“ | „keine Schranke > `q^t + 1` für `CAN(t, t + 2, q)` mit `t >= q >= 4`“; CKRS Satz 8.1 gibt für `t = 3` mehr (z. B. 135 für `(3, 7, 5)`) | Entscheidung Justus 29.11.2026, Punkt 5 |
| R1-01 §5: CKRS gelesen „S. 11–15, 22–24, 29–30“ | S. 11–15, 22–28 gelesen; S. 29/30 nur die Zeilen der Zellen; S. 29–36 nach „v“ durchsucht | R1-01 §8, §9.1; vereinheitlicht in Runde 2 |
| R2-01 Kopf: „etwa 18:10–18:40 UTC“ | 18:09–18:15 UTC (Commits `9d1a90a`, `15ebff0`) | Gegenprüfung Justus 29.11.2026 |
| Bericht Runde 2 an Justus: „etwa 30 Minuten“ | erster Teil 18:08–18:19 UTC, etwa 11 Minuten; Nachtrag siehe Verbrauch | Commit-Zeiten |

## Verbrauch

| Runde | Subagenten | Dauer | Fremdmodell-Anfragen |
|---|---|---|---|
| 1 | 0 (eine Sitzung) | etwa 60 Minuten mit zwei Nachträgen | 0 |
| 2, Sitzung Kette | 0 | 18:08–18:19 UTC und Nachtrag ab 18:47 UTC (Ende: Commit dieses Status) | 0 |
| 2, Sitzung Programm 2 | Angaben in `r2-p2/BERICHT.md` (dort zu berichtigen, siehe Gegenprüfung) | — | — |
