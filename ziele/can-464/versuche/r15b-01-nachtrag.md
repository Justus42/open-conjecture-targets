# R15b-01 Nachtrag zu Runde 15 (Punkte 1 bis 6 des Auftrags von Justus, 30.11.2026)

- **Datum:** 30.11.2026, 18:12–18:45 UTC. Eine Sitzung, kein Subagent, keine Fremdmodell-Anfrage.

## Ergebnis

Punkte 1, 2, 4, 5, 6 sind erledigt. **Punkt 3 ist für `q = 5` gescheitert:** Der neue Sampler hat die
Positivkontrolle bei `q = 3` bestanden, aber der Lauf für `q = 5` hat wegen eines Fehlers im Start keine einzige
Stichprobe berechnet und das Budget von 20 Minuten verbraucht. Die Lochschranke für `q = 5`, `e > 0` an Mengen fern
vom RS-Array bleibt **ungetestet**.

## 1. Literatur (PR 51)

Status-Zeile ersetzt nach Wortlaut von Justus: +1 für ungerades `q` bekannt (Bespalov, arXiv 2008.13260, Korollar 1).
Überschuss dort und in arXiv 2012.02183 nicht gefunden. JCTA-Fassung ungelesen. Kein Wort zu Neuheit.
Kounias–Petros liefert nur das +1 und wird nicht besorgt.

## 2. Ansatz „Bitrades und Eigenwerte für B2“

Eingeschätzt, nicht versucht, wenig Aussicht. Verweis: `versuche/r15-03-literaturabgleich-bespalov.md`, Punkt 6.

## 3. Teil d) nachgeschärft (`rechnung/r15b-d-lokal/`)

Werkzeug `lokal.py`: Simulierte Abkühlung auf `H_2` mit Tauschzügen (ein Wort hinein, ein entbehrliches hinaus, die
Stärke bleibt erhalten). Start: zufällige gierige Überdeckung, aufgefüllt oder ausgedünnt auf `q^(n−3) + e` Wörter.
Hält bei `H_2 > F(e)` sofort an.

| Kontrolle / Lauf | Ergebnis |
|---|---|
| Positivkontrolle `q = 3`, `e = 0..4`, je 8 s, Startwert 1 (`positiv_q3.txt`) | größtes `H_2` = 0, 4, 6, 9, 12. Gleich den Höchstwerten der erschöpfenden Rechnung b) aus Runde 15. **Bestanden** |
| Negativkontrolle `q = 3`, falsche Schranke `F(e) − 1` (`negativ_q3.txt`) | hält bei `e = 0` an (`H_2 = 0 > −1`), Rückgabewert 2. **Schlägt an** |
| `q = 5`, `e = 1..12`, je 85 s, Startwert 20261130 (`lauf_q5.txt`) | **keine Ausgabe**, nach 25 Minuten von der Umgebung beendet |

Größtes `H_2 / F(e)` je `e` für `q = 3`: 0,444 (`e = 1`), 0,125 (`e = 2`), 0,077 (`e = 3`), 0,056 (`e = 4`). Für
`q = 5`: kein Wert.

**Ursache des Fehlschlags** (nachträglich in 40 s nachgewiesen): Für `q = 5` hat die gierige Startüberdeckung 199
Wörter, und keines lässt sich streichen. Der Start gibt deshalb nie eine Menge mit `125 + e` Wörtern zurück, die
Schleife lief endlos. Bei `q = 3` trat das nicht auf. Mein Fehler: Ich habe den Start für `q = 5` nicht vorher kurz
getestet und die Ausgabe nicht sofort geschrieben.

**Folgerung, unbelegt:** Zufällige Überdeckungen der Stärke 3 sind für `q = 5` weit größer als `125 + e`. Mengen mit
kleinem `e` sind vermutlich nur in der Nähe von orthogonalen Arrays zu finden. Ein brauchbarer Start wäre ein
`OA(125; 3, 6, 5)` plus `e` Wörter, von dem die Tauschzüge wegführen. Das wäre ein neuer Lauf und braucht deine
Freigabe.

## 4. LP aus Runde 14: Delsarte-Ungleichungen?

**Ja.** `rechnung/r14-astra-lp/astra_lp.py`, Familie 3, Zeile `('F3', 'delsarte', blk, p)`: Zeilen 215–217 (volles
Modell, je Block: Wurzel und jedes Kind des Symbolschnitts) und 388–389 (gemitteltes Modell), für `p = 1..h`, auf die
Abstandsverteilung `A(d)` der verschiedenen Zeilen. Die Krawtchouk-Werte stehen in `kraw`, Zeilen 40–49. Nichts
gerechnet.

## 5. A3 in fünf Sätzen

A3 ist die Formel (F) aus B1 für `CAN(t, t + 2, q)`; sie ist nur als Prosa behauptet (Prüfer A, B), in Lean fehlt der
Beweis, `count_bound` wurde in Runde 13 aus der Aussage-Datei entfernt. In Lean liegen aus Runde 5 schon die
formelunabhängigen Hilfssätze für die B1-Glieder 1, 2, 4, 5 und 9 (`lean/Can464/Lemmas.lean`: Kugelgröße,
Bonferroni, Kugelschnitte und Übereinstimmungen nach Abstand, Doppelzählung). Es fehlen die Glieder 3, 6 bis 8 und 10
bis 13, also Schnittsumme, paarweiser Vergleich mit dem Faktor `c = 1/2`, Überschuss je `t`-Menge und das Zusammensetzen
zu (F); der Überschuss je `t`-Menge steckt vermutlich schon in `glied1` von `B2Chain.lean`. Für die Zellen `(4,6,4)` und
`(5,7,5)` bringt A3 nichts, denn 264 und 3150 sind schon als Folgerung aus A4, A5 geprüft; ob (F) für alle `t >= q`
schwächer ist als (1) aus B2, ist nicht untersucht. Kosten, geschätzt und unbelegt: eine, höchstens zwei Lean-Runden.

## 6. Zelle `(6, 9, 7)`

117650 folgt aus der Literatur (Bespalov, Korollar 1, über die Lesart in PR 51) und fehlt in ca-tools (`main @ 4f06702`:
117649, Regel R0). Nur vermerkt, nichts gemeldet.

## Belege

Code und Ausgaben in `rechnung/r15b-d-lokal/` (`lokal.py`, `positiv_q3.txt`, `negativ_q3.txt`, `lauf_q5.txt`).
Commits: siehe PR.

## Abweichungen und eigene Fehler

- Lauf `q = 5` ohne Vortest gestartet; 25 Minuten Rechenzeit ohne Ergebnis, Budget von 20 Minuten überschritten (die
  Umgebung brach erst nach 25 Minuten ab).
- `STATUS.md` hat jetzt 67 Zeilen und ist damit etwas länger als eine Bildschirmseite.

## Offene Punkte

- Teil d) für `q = 5`: neuer Lauf mit Start am OA, nur mit Freigabe von Justus.
- Lean für B3 und A3: Entscheidung von Justus.

## Empfehlung

Anhalten. Teil d) für `q = 5` nur neu starten, wenn Justus es freigibt (Vortest von einer Minute, dann höchstens
20 Minuten).
