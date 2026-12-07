# Ziel: untere Schranke für `CAN(4, 6, 4)`

Angelegt am 29.11.2026 im Begleit-Chat. Das Ziel stammt nicht aus formal-conjectures, sondern aus dem
eigenen Projekt `Justus42/covering-arrays-theory`. Was nicht als nachgerechnet markiert ist, ist
ungeprüft.

## Steckbrief

- **Aussage:** Ein Covering Array `CA(N; 4, 6, 4)` ist eine Tabelle mit `N` Zeilen, 6 Spalten und
  4 Symbolen, in der in je 4 Spalten jedes der 256 Symbol-Quadrupel in mindestens einer Zeile steht.
  `CAN(4, 6, 4)` ist das kleinste mögliche `N`. Gesucht ist ein Beweis für `CAN(4, 6, 4) >= 257 + x`
  mit möglichst großem `x`.
- **Stand laut ca-tools** (`chrispbsmolen/ca-tools @ 2be5ad6`, abgelesen vom CA-Chat, hier nicht
  nachgesehen): untere Schranke 257, bester Wert 340.
- **Warum:** Es wäre die erste Aussage über `CAN` selbst in der Spalte `k = q + 2` bei `t >= 4`, an
  der das CA-Projekt arbeitet. Bisher gelten dessen Sätze nur im Modell `M(R)`.
- **Arbeitsweise:** wie in `Justus42/matmul-rank-n2m`: Literatur, Positivkontrolle an bekannten
  Zellen, Beweiskette in Prosa mit nummerierten Gliedern, unabhängige Prüfung, am Ende Lean.
- **Verwandte Zellen:** `(5, 7, 5)` (Schranke 3126, bester Wert unbekannt hier) und allgemein
  `CAN(t, t + 2, q)` für `t >= q`.

## Startlinie: Zählargument des CA-Chats (29.11.2026)

Überschlag des CA-Chats, vom Begleit-Chat von Hand nachgerechnet. Niemand Unbeteiligtes hat es
gelesen. Ob es in der Literatur steht, ist offen.

Sei `N = q^t + x`, `k = t + 2`. Die Kugel vom Radius 1 um eine Zeile hat `b = 1 + k(q - 1)` Wörter,
es gibt `q^k` Wörter.

1. Nach Bonferroni ist die Summe der Schnittgrößen über alle Zeilenpaare mindestens `b*N - q^k`.
2. Zwei Zeilen im Abstand 2 teilen 2 Wörter und stimmen in genau einer `t`-Menge von Spalten
   überein. Im Abstand 1 teilen sie `q` Wörter und stimmen in `t + 1` solchen Mengen überein, im
   Abstand 0 `b` Wörter und alle `C(k, t)` Mengen. Ab Abstand 3 sind die Kugeln disjunkt.
3. Je geteiltem Wort entsteht also mindestens eine halbe Übereinstimmung, sofern
   `(t + 1)/q >= 1/2` und `C(k, t)/b >= 1/2`. Damit gibt es mindestens `(b*N - q^k)/2` Paare
   (Zeilenpaar, `t`-Menge), die übereinstimmen.
4. Je `t`-Menge kommen alle `q^t` Tupel vor. Bei `x` Zusatzzeilen sind dort höchstens `x(x + 1)/2`
   Zeilenpaare gleich.
5. Also `(b*N - q^k)/2 <= C(k, t) * x(x + 1)/2`.

| Zelle | `b` | Ungleichung | Folge |
|---|---|---|---|
| `(4, 6, 4)` | 19 | `384 + 9,5x <= 7,5x(x + 1)` | `x >= 8`, also `N >= 264` |
| `(5, 7, 5)` | 29 | `6250 + 14,5x <= 10,5x(x + 1)` | `x >= 25`, also `N >= 3150` |

Laut CA-Chat an neun Zellen von ca-tools gerechnet, nie über dem wahren Wert, zweimal genau
(`(2, 4, 2) = 5`, `(3, 5, 2) = 10`). Diese Kontrolle hat der Begleit-Chat nicht wiederholt.

## Stufen

| Stufe | Inhalt | Ende |
|---|---|---|
| 0 | Lesen: Ist das Zählargument bekannt? Gibt es bessere Schranken? | Bericht an Justus |
| 1 | Die Startlinie als Beweiskette, unabhängig geprüft, mit Positivkontrollen | Status „behauptet“ mit Prüfvermerk eines unabhängigen Prüfers für die Prosa-Kette, oder Befund; „geprüft“ erst nach Lean (Stufe 3). Quelle: Entscheidung Justus 29.11.2026 |
| 2 | Verbesserung über die Startlinie hinaus | je bestätigtem Baustein |
| 3 | Lean | Kernel nimmt die Aussage an |

**Reihenfolge und Budget ab Runde 4** (Entscheidung Justus 29.11.2026, Punkt 1): Stufe 3 (Lean) beginnt vor
Stufe 2. Budget Stufe 3: höchstens 4 Runden (4, 5, 7, 8). Runde 6 ist eine Lesesitzung für Stufe 2 und zählt
als 1 von 6 Runden der Stufe 2. Nach jeder Runde anhalten und berichten; jede weitere Runde nur auf Go von
Justus.

| Runde | Stufe | Inhalt |
|---|---|---|
| 4 | 3 | Vortest: Stand-Wache, B1 Fassung 2 (nur Form), Lean-Projekt unter `lean/`, Aussage-Datei mit offenen Beweisen, Kontrollen der Definition, Build-Workflow, Prüfer C |
| 5 | 3 | nur die formelunabhängigen Hilfssätze (Glieder 1, 2, 4, 5, 9) in Lean |
| 6 | 2 | Lesesitzung: Johnson–Entringer 1989, Beweis von CKRS Satz 8.1, `q`-äre Fassungen; Einschätzung ohne Beweisversuch, ob der Schluss (Glieder 10, 11) im selben Rahmen verschärfbar ist |
| 7, 8 | 3 | Schluss und Abschluss; welcher Schluss formalisiert wird, entscheidet Justus nach Runde 6 |

**Umstellung auf B2 ab Runde 8** (Entscheidung Justus 30.11.2026): Stufe 3 formalisiert B2
(`behauptungen/b2-symbolschnitt-t-t2-q.md`), nicht mehr den Schluss von B1. Die Hilfssätze aus Runde 5 bleiben
liegen. Die Aussage (F) von B1 (`count_bound`) wird nicht verfolgt. Budget Stufe 3 ab hier: höchstens 6 Runden
(8 bis 13); nach jeder Runde anhalten und berichten, weiter nur auf Go von Justus. Kein `native_decide`.

| Runde | Stufe | Inhalt |
|---|---|---|
| 8 | 3 | Vortest B2: Stand-Wache; Aussage-Datei ((1) für `t >= q`, 278, 3295; 264 und 3150 folgen daraus); Gerüst je Glied 1 bis 11; B2 Fassung 2 (nur Form); Prüfer E; Build in Actions |
| 9 | 3 | Glieder 1 bis 3 |
| 10 | 3 | Glieder 4 bis 8 (Lochschranke) |
| 11 | 3 | Glieder 9 bis 11 (Symbolschnitt) |
| 12 | 3 | Glieder 12 bis 14 |
| 13 | 3 | Abschluss: Workflow schlägt bei `sorry` und bei Axiomen außer `propext`, `Classical.choice`, `Quot.sound` fehl; Prüfer bestätigt 5.1 Punkte 1, 2, 4 |

**Rückfallregel:** Ist nach Runde 10 die Lochschranke (Glied 8) nicht ohne `sorry` bewiesen, anhalten. Justus
entscheidet dann, ob stattdessen der Schluss für 264 fertig gemacht wird.

Ist das Zählargument bekannt, ist 264 nur die Startlinie und Stufe 1 entfällt bis auf die
Positivkontrollen.

## Regeln nur für dieses Ziel

1. **Runde 1 liest nur,** in einer einzigen Sitzung. Kein Beweis- und kein Rechenversuch.
2. Die Lesesitzung setzt auf den Literaturnotizen des CA-Projekts auf und liest die Schrankenregeln
   von ca-tools nicht neu aus (`AUFTRAG-R1.md`).
3. **Budget:** Stufe 1 höchstens 2 Runden, Stufe 2 höchstens 6 Runden.
4. **Abbruch:** Steht eine Schranke von mindestens 264 für diese Zelle in der Literatur und findet
   die Lesesitzung keinen Ansatz, der darüber hinausgeht, ruht das Ziel.
5. Rechnungen laufen im Zielprojekt, nicht im Begleit-Chat.
6. In `covering-arrays-theory` wird von hier aus nichts geändert. Ergebnisse gehen als Bericht an
   Justus, der sie an den CA-Chat weitergibt.

7. **Ersatz für Protokoll 5.1 Punkt 3** (Entscheidung Justus 29.11.2026, Punkt 2): Die Aussage stammt nicht
   aus formal-conjectures. Statt des wörtlichen Vergleichs vergleicht ein eigener Prüfer die Aussage-Datei
   (`lean/Can464/Challenge.lean`) mit Glied 0, Satz und Folgerungen von B1 und mit dem Steckbrief oben.
   Ab Runde 8 (Umstellung auf B2): Vergleich mit Glied 0, Satz B2 und Gliedern 12, 13 von B2.
   Ab Runde 17 (B3): Vergleich von `lean/Can464/B3Challenge.lean` mit Glied 0, Satz B3 und Glied 10 von B3.
   Entscheidung Justus 01.12.2026.
   Ab PALOMAR-R1 (Entscheidung Justus 07.12.2026, Punkt 8): Ein eigener Prüfer, der an Stufe 0 und 1 nicht
   beteiligt war, vergleicht im Repo `Justus42/combinatorics-lean`, Ordner `bush-excess/`,
   (a) jedes Theorem und jede Definition von `ChallengeA.lean` und `ChallengeD.lean` Zeile für Zeile mit
   Lemma „Parity and coupling“, Theorem A (endlich und `eq:limit`), Corollary B, Lemma „Gardiner“
   (`lem:triples`) und Theorem D samt Zusatz im Manuskript `docs/manuskript/r1_manuskript.tex` von
   `covering-arrays-theory` (Commit nennen) und benennt jede Formabweichung;
   (b) dieselben Aussagen mit den Quell-Definitionen in `lean/Can464` (`main @ 4538cc3`), unterstützt durch
   `tools/compare_statements.py`, aber mit eigenem Lesen;
   (c) dass `comparator-a.json` und `comparator-d.json` genau diese Theoreme nennen und die beiden
   Aussage-Dateien nur Mathlib importieren.
   Für PALOMAR-R1 gelten Punkte 1, 2 und 4 von 5.1 mit CI-Lauf auf `main` des neuen Repos aus frischem
   Checkout.
   Der Ersatz gilt auch für PALOMAR-R1 (`Justus42/combinatorics-lean`, Ordner `bush-excess/`,
   Einträge A und D): Ein eigener Prüfer vergleicht `ChallengeA.lean` und `ChallengeD.lean`
   Zeile für Zeile mit dem Manuskript (`Justus42/covering-arrays-theory`,
   `docs/manuskript/r1_manuskript.tex`) und mit den Aussagen in `can-464` (`lean/Can464/`);
   `triples_parity_bound` hat keine Quelle in `can-464` und wird nur mit dem Manuskript verglichen.
   Entscheidung Justus 07.12.2026.
   Punkte 1, 2 und 4 von 5.1 gelten unverändert.
8. **Lean:** kein `native_decide`. Abschluss erst ohne `sorry`, `#print axioms` nur mit `propext`,
   `Classical.choice`, `Quot.sound`, Build in GitHub Actions. Builds über 10 Minuten nach Actions.
9. **Abbruch Stufe 3:** Scheitert der Vortest und lässt sich in der Runde nicht beheben, anhalten mit Befund.
   Ist das Budget verbraucht, ruht das Ziel. Der Status bleibt „behauptet“, bis 5.1 bestanden ist.

## Risiken

1. Das Zählargument ist kurz und dürfte bekannt sein, vielleicht in der Sprache der Codes
   (Kugelpackungsschranke, MDS-Codes mit Abstand 3).
2. Der Abstand zum besten Wert ist groß (264 gegen 340). Ein Beweis nahe am wahren Wert ist nicht
   in Sicht.
3. Unklar, ob ca-tools neue untere Schranken von außen aufnimmt.

## Meldeweg

Noch offen, Teil von Runde 1: Nimmt ca-tools neue Schrankenregeln oder Seed-Werte per Pull Request
an, und in welcher Form? Ein Lean-Beweis ginge zusätzlich an Palomar. Nichts ohne Entscheidung von
Justus.

## Quellen für die Stand-Wache

- `Justus42/covering-arrays-theory`, `docs/LITERATURE_CHECK_CAN_QPLUS2.md` und
  `docs/LITERATURE_CHECK_T4_NEARBUSH.md`, Stand `main @ da671a1`
- `chrispbsmolen/ca-tools`: `tools/lower_bounds.py`, `table/lower_bounds.csv`, offene Pull Requests
- arXiv (math.CO, cs.IT, cs.DM), Websuche
