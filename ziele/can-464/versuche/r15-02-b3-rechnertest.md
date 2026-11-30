# R15-02 Behauptung B3: Abschrift und Rechnertest

- **Datum:** 30.11.2026, 17:20–18:00 UTC (ungefähr). Eine Sitzung (Koordinator dieser Runde), kein Subagent für
  diesen Teil.
- **Auftrag:** Justus, 30.11.2026, Punkte 2 und 3. Quelle: `versuche/gemini/r15-gemini-satz1-entwurf.pdf`
  (Fassung 2, SHA-256 `c36802b8…7d827f`), Abschnitt 3, Schritte I.1 bis I.5; gelesen über den Textauszug
  `r15-gemini-satz1-entwurf.txt`, Zeilen 320–430.

## Ergebnis

B3 liegt als Kette mit 11 Gliedern in `behauptungen/b3-radius2-q-ungerade.md` (Commit `67c36b1`, SHA-256
`ab680d09…ae4f0`). Alle Rechnertests a) bis e) sind bestanden; an keinem getesteten Fall verletzt ein Glied seine
Aussage. Die Negativkontrolle trifft genau Glied 3 (das Polynom, das `q` ungerade braucht). Die Tests sind
**Suche**, sie beweisen nichts; Teil d) ist schwach (siehe unten).

## Abschrift (Punkt 2)

- Gliederung: Gemini-Glieder 0, 1, 2, 3a–3d, 4 auf die Glieder 0 bis 10 verteilt. Gleichungsnummern (I.3) bis
  (I.15) beibehalten. Kein neuer Inhalt; wo die Vorlage nur ein Ergebnis nennt (Kugelschnitte, drei Summen,
  Projektionsgleichungen, Elimination zu (I.14), Dominanz), steht ein mit *(Rechenweg)* markierter Zwischenschritt.
- Ergänzt, weil in der Vorlage stillschweigend: `x >= 0` (Glied 0), `e >= 0` und Ganzzahligkeit von `e <= y`
  (Glied 1), `e' >= 0` im verkleinerten Schnitt (Glied 8), Begründung der Monotonie von `L` (Glied 9).
- Nur die Fassung mit `F(e)`. `F**` steht als Anmerkung nach der Kette, nicht abgeschrieben. Keine Herkunft im
  Kopf der Datei.

## Rechnertest (Punkt 3)

Code in `rechnung/r15-b3/`; Ausgaben daneben (`*_ausgabe.txt`). Die Prüfung je Glied steckt in `b3lib.py`
(`link_data`): Sie berechnet für eine Menge `U` alle Größen der Glieder 3 bis 7 direkt (`H_2`, `|V|`, beide Summen,
`P_δ`, `Q_3`, `Q_2`) und testet jede Ungleichung und Gleichung einzeln, mit exakten Brüchen.

| Teil | Was | Ergebnis |
|---|---|---|
| Algebra | `algebra.py` (sympy): Elimination (I.7)–(I.12) zu (I.14) allgemein in `q`; Dominanz; `F(e)`; Form von (I.6) | Rest 0; Dominanz-Differenzen `(3q²−5q)/(q+1)`, `2(3q²−8q+1)/(q²−1)`, `0` |
| a) | Arithmetik von (B3), `teil_a_c_e.py` | `q = 3, 5, 7`: `x_0 = 2, 15, 203`, Schranken **11, 640, 117852**; `L` streng steigend auf `0..20000` (`q = 3, 5, 7, 9`). Prüft nur die Rechnung, nicht den Satz |
| Glied 4 | Kugelgrößen und -schnitte durch Aufzählen in `Q^(q+1)` | stimmt für `q = 3, 4, 5, 7` |
| b) | `q = 3`, erschöpfend: alle Mengen `U` in `Z_3^4` mit Stärke 1, `|U| = 3 + e`, die `0000` enthalten (jede solche Menge ist Verschiebung einer davon; alle Größen sind verschiebungsinvariant). `teil_b_q3.c` | `e = 0`: 8 Mengen, `e = 1`: 3440, `e = 2`: 251800, `e = 3`: 7981408, `e = 4`: 153291992. Keine Verletzung irgendeines Glieds. Größtes `H_2`: 0, 4, 6, 9, 12 gegen `F(e)` = 0, 9, 48, 117, 216. Gleichheit `H_2 = F(e)` nur bei `e = 0` |
| c) | `q = 5`, `e = 0`: echtes `OA(125; 3, 6, 5)` (doppelt erweiterter Reed-Solomon-Code `[6, 3, 4]_5`, Stärke 3 nachgeprüft) als Schnitt | `P_4 = 3750 = C(6,4)·25·10`, `P_5 = 1500`, `P_6 = 2500`, `P_1 = P_2 = P_3 = 0`, `Q_3 = Q_2 = 0`; `|V| = 12500`, Summen 30000 und 22500, (I.8)–(I.10) mit Gleichheit; (I.11), (I.12) stimmen; `d_2` nimmt auf `V` nur die Werte 2 und 3 an; **`H_2 = 0 = F(0)`** |
| d) | `q = 5`, `e > 0`, Stichproben, `teil_d_q5.py`, Startwert `20261130` | 112 Stichproben, `e = 1..12`. G1 (48): RS-Array plus `e` zufällige Wörter. G2 (64): Zufallsweg, je Schritt 1 bis 4 Wörter entfernen und gierig reparieren, ohne die entfernten wieder aufzunehmen. Keine Verletzung. Größtes `H_2` = 1 (bei `e = 12`, `F = 7800`) |
| e) | Negativkontrolle `q = 4` (gerade, `m = 3/2` nicht ganz) am `OA(64; 3, 6, 4)` (Hyperoval-Code `[6, 3, 4]_4`, Stärke 3 nachgeprüft), alle 24 Schnitte (Spalte, Symbol) | In allen 24 Schnitten versagt **Glied 3**: (I.6) punktweise bei `d = 2` (`(2 − 3/2)(2 − 5/2) < 0`), damit (I.7): rechte Seite 0, aber `H_2 = 48`. Folglich versagen auch (I.14) und `H_2 <= F(0) = 0` aus Glied 7, die auf (I.7) aufbauen. Alle übrigen Glieder (2, 4, 5, 6) halten, auch (I.4) mit `48 <= 48`. Mit ganzem `m = 2` hält (I.7) mit `H_2 <= 48`. Kein anderes Glied versagt |

**Kontrollen der Werkzeuge.**
- Positivkontrolle b): Für `e = 0` gibt es von Hand genau 8 Mengen (`{0, a, b}` mit `(a_i, b_i)` in
  `{(1,2), (2,1)}`, ungeordnet `2^4/2`); das Programm findet 8.
- Abgleich b): `teil_b_abgleich.py` rechnet `e = 1` mit dem Python-Prüfer neu: 3440 Mengen, größtes `H_2` = 4,
  alle Glieder halten; gleich wie das C-Programm. Beide Programme stammen aus derselben Sitzung (kein 5.2).
- Negativkontrolle b): `./teil_b_q3 2 neg` prüft die falsche Schranke `H_2 <= F(e) − 1` und schlägt bei
  `e = 0` an allen 8 Mengen an (`teil_b_negativ.txt`).
- Negativkontrolle des Python-Prüfers: Teil e).

**Laufzeiten.** b) `e <= 3`: 9 s; `e <= 4`: 2 min 11 s (`teil_b_ausgabe_e0-4.txt`); a), c), e) zusammen 6 s; d) 11 s. Ein Kern.

## Bewertung

- b) ist erschöpfend, aber nur für `q = 3`, `n = 4`. Dort sind (I.11) und (I.12) sehr eng gebunden (eine
  Spalte je Faser), und `H_2` bleibt weit unter `F(e)`.
- c) prüft an einem echten Array, dass die Kugelschnitte und beide Projektionsgleichungen genau stimmen, und dass
  die Lochschranke bei `e = 0` hier mit Gleichheit (`H_2 = 0`) erfüllt ist.
- d) ist **schwach**: Alle Stichproben liegen nahe am RS-Array, `H_2` bleibt 0 oder 1, weit unter `F(e)`. Das
  zeigt nur, dass die Gleichungen (I.11), (I.12) und die Schranken (I.8)–(I.10) an Mengen mit `e > 0` stimmen.
  Lochschranke für `q = 5`, `e > 0` an schwierigen Mengen: **ungetestete Lücke**. Ein Sampler für Mengen fern
  vom RS-Array fehlt.
- e) bestätigt: Der Satz hängt an genau einer Stelle an `q` ungerade, am Polynom in Glied 3.

## Belege

Commits auf Zweig `can-464/R15-B3`: `67c36b1` (Abschrift). Rechnung und Bericht: siehe PR. Prüfsummen der
Programme (SHA-256, erste 16 Zeichen): `algebra.py` `cbd66fde…`, `b3lib.py` `78197a0e…`, `rs_oa.py` `ee53f9bc…`,
`teil_a_c_e.py` `82abb5a2…`, `teil_b_q3.c` `23071951…`, `teil_b_abgleich.py` `2a9d5287…`, `teil_d_q5.py`
`583f4c43…`.

## Abweichungen und eigene Fehler

- Der erste Lauf von d) war wertlos: Die gierige Reparatur nahm das entfernte Wort wieder auf, alle Stichproben
  hatten `e = 0`. Behoben durch Sperre der entfernten Wörter; nur der zweite Lauf zählt.
- Abschrift und Rechnertest stammen aus derselben Sitzung. Das ist keine unabhängige Prüfung.

## Offene Punkte

- d): Lochschranke an Mengen mit `q = 5`, `e > 0` fern vom RS-Array.
- Zweites unabhängiges Programm nach 5.2 für die Zahlen 11, 640, 117852 fehlt.
- Kounias–Petros 1975 ungelesen.

## Empfehlung

Weiter zum Prüfvermerk. Kein Lean vor Entscheidung von Justus.
