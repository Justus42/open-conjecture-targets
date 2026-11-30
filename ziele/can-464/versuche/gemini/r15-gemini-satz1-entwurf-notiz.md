# Gemini-Entwürfe: Satz I (Radius 2, `t = q − 1`, `k = q + 2`, `q` ungerade), Hebel A bis D, Aufträge C und D

Abgelegt vom Begleit-Chat can-464 am 30.11.2026 auf ausdrückliche Bitte von Justus.
**Entwürfe eines Fremdmodells. Kein Status vergeben.** Den Status setzt nur der Koordinator.

## Dateien

| Datei | Inhalt |
|---|---|
| `r15-gemini-satz1-entwurf.pdf` | Export aus der Gemini-App, Fassung 2, 15 Seiten, unverändert. SHA-256 `c36802b858741ec49b9976408ad86da70bb4f5463a456aaf6ce30907e17d827f`. Fassung 1 (11 Seiten, SHA-256 `50a22f3d…dd4c8`) liegt in Commit `ad5278c`. |
| `r15-gemini-satz1-entwurf.txt` | Textauszug aus Fassung 2 (`pdftotext -layout`, Leerraum verdichtet). Nur Lesehilfe, maßgeblich ist das PDF. |
| `r15-gemini-auftrag-c-reichweite.md` | Geminis Antwort auf Auftrag C, unverändert. SHA-256 `ed1d71be3bc8afa84d89037c21a8f819f97b9aed6ce8ec1abdf047eb4a815b5d` |

## Herkunft

- Autor: Gemini (App von Justus, Modellname im Export nicht genannt), 30.11.2026. Nach Justus stammen
  Teile der späteren Antworten nicht vom stärksten Modell oder liefen mit geringerem Aufwand. Welche
  Teile, ist nicht festgehalten.
- Aufträge: vom Begleit-Chat entworfen, von Justus in Schritten mit „Go“ gestellt. Der Wortlaut der
  Aufträge liegt nur in Justus' Gemini-Chat und ist hier **nicht** abgelegt.
- Ideen- und Autorenanfragen an Fremdmodelle sind Abweichungen von Protokoll 5.6. Ob Satz I als
  Behauptung geführt wird, entscheidet Justus.
- Die Kennzeichnungen „[BEWIESEN]“ sind Geminis Selbsteinschätzung, kein Prüfurteil.

## Inhalt in Kürze

**Satz I (unbelegt).** Für ungerades `q >= 3`, `t = q − 1`, `k = q + 2`, `n = q + 1`,
`N = q^t + x`, `y = floor(x/q)` gilt für jedes `CA(N; t, k, q)`:

`(C(n,2) − 1)·x + q(3q − 4)·y² − (2q − 1)·y >= q^(q−2)·(q − 1)`

| Zelle | Satz I | mit `F**` (Abschnitt 6) | ca-tools `aa312a7` | bestes Array |
|---|---|---|---|---|
| `(2, 5, 3)` | 11 | 11 | 11 (exakt) | 11 |
| `(4, 7, 5)` | 640 | 640 | 626 (R14, Kounias–Petros) | 825 |
| `(6, 9, 7)` | 117852 | 117866 | 117649 (R0) | 163268 |

Bauart: Symbolschnitt wie in B2, aber Löcher vom Radius 2, verschobenes Polynom
`1_{d=0} <= (d − m)(d − m − 1)/(m(m+1))` mit `m = (q − 1)/2`, zwei Projektionsgleichungen,
Lochschranke `H_2 <= F(e) = q(3q − 4)e² − 2qe`.

**Abschnitte 0 bis 4 (schon in Fassung 1), unbelegt:**
- Lesung von B2, Fassung 2: kein Fehler gefunden.
- Hebel A, C: keine Verbesserung von B2. Hebel D: Vermutung.
- Hebel B (Mehrfachbelastung): 20, 40, 80 für `(4,6,2)`, `(5,7,2)`, `(6,8,2)`. Bekannt sind dort
  21, 42, 85, also kein Gewinn für die Tabelle. Für `q >= 3` wirkungslos (Teil II).
- Für gerades `q` liefert die Radius-2-Bauart bei `e = 0` keinen Widerspruch.
- Bauart „ein Schnitt plus Einfachbelastung“ kann bei `(4, 6, 4)` höchstens 302 zeigen.

**Abschnitt 5 (Auftrag D), unbelegt:** Schärfung `F*(e) = F(e) − (q(3q−5)/2)·ψ_q(e+1)`. Ändert keine
der drei Zahlen. Hebel B bei Radius 2 bringt nichts.

**Abschnitt 6 (D.1 Punkt 5), unbelegt:** Kopplung über 4D-Fasern gibt für ungerades `q >= 5`
`F**(e) = F(e) − (q(3q−5)/8)·max(0, D_q(e))` mit `D_q(e) = (3e² − (2q−5)e − q(q−1))/2`.
Einzige Wirkung: `(6, 9, 7)` steigt von 117852 auf 117866. Der Term in `y²` bleibt (Vorfaktor bei
`q = 7`: 98 statt 119).

**Auftrag C (eigene Datei), unbelegt:** Für `t < q − 1` bei `k = q + 2` (also `k = t + j`, `j >= 4`)
trägt die Bauart nicht. Bei `(5, 9, 7)` gibt das beste Polynom zweiten Grades `H_3 <= 180·M`, nötig
wäre weniger als `6·M`. Ebenso kein Widerspruch bei `(4, 9, 7)`, `(6, 10, 8)`, `(5, 10, 8)`,
`(4, 10, 8)`. Nach Gemini besteht die Reichweite der Bauart jenseits von B2 nur aus Satz I.
Das ist ein gescheiterter Ansatz mit benanntem Grund (Dreifach-Überlappungen der Kugeln).

## Was der Begleit-Chat nachgerechnet hat

Von Hand, ohne Programm, allgemein in `q`:
- Satz I: Belastung (I.4), alle Kugelschnitt-Größen, beide Projektionsgleichungen (I.11), (I.12), die
  Elimination zu (I.14) einschließlich des Wegfalls der Konstanten, die Dominanz der Koeffizienten
  (gilt ab `q = 3`), `F(e)`, Rückführung auf verschiedene Zeilen, Schlussungleichung (I.15), die drei
  Auswertungen.
- Abschnitt 6: die exakte Form (D.1), Faser-Gleichung (G.1), (G.2), Bedingung (G.3) (gilt ab `q = 5`),
  `F**(e)` mit Vorfaktor, Auswertung `L**(216) = 95826`, `L**(217) = 101881` gegen 100842.
- Auftrag C, nur Schritt C.1: Kugelgrößen, `P_5 = P_6 = 168·M`, Kugelschnitte 10, 150, 20, Momente,
  `m = 6` und `m = 7`.
- Die Rechnung zur Grenze 302.

Kein Fehler gefunden.

**Nicht geprüft:** Hebel A, B, C, Teil II, `F*(e)` (D.2), Hebel B bei Radius 2 (D.3), Auftrag C ab
Schritt C.2 samt der allgemeinen Klassifikation. Kein Rechnertest, kein Prüfer, kein Lean.
Das Nachrechnen ersetzt keine Prüfung nach Protokoll 5.

## Literatur, gezielt gelesen (30.11.2026, über alphaXiv, jeweils nur ein Teil der Seiten)

- Gavrilyuk, Suda, „Extremal orthogonal arrays“, arXiv `2512.23459v1`: handelt von Arrays mit genau
  `s` Abständen und Stärke `2s − 1`, straffen Arrays der Stärke 3 und Abstandsungleichungen. Nichts
  zu Stärke 4 oder 6 mit `q + 2` Spalten, nichts zu Covering Arrays oder Schranken über `q^t`.
- Alderson, „Length-Maximal Codes over Arbitrary Alphabets“, arXiv `2604.03784v3`: Codes, die die
  Längenschranke `n <= (s+1)(q+1) + k − 2` erreichen, auch nichtlinear. Zitiert Bruen–Silverman 1983
  (MDS-Codes der Länge `q + k − 1`). Nichts zu `(4, 7, 5)`, `(6, 9, 7)`, Covering Arrays oder
  Schranken über `q^t`.
- Keine der beiden zitiert Kounias–Petros 1975.

Befund: In den gelesenen Teilen steht Satz I nicht. Das ist ein Suchbefund, kein Neuheitsbeleg.

## Ergebnis

Geminis Satz I liegt als Entwurf vor und hat eine Handrechnung des Begleit-Chats überstanden. Er gäbe
`CAN(4, 7, 5) >= 640` und `CAN(6, 9, 7) >= 117852` (mit `F**`: 117866). Vertiefen und Verbreitern
derselben Bauart haben sonst nichts gebracht. Status: keiner.

## Belege

Dateien mit Prüfsummen oben; ca-tools `aa312a7` (`table/lower_bounds.csv`, `table/ca_table.csv`).

## Abweichungen und eigene Fehler

- Autor ist ein Fremdmodell (Protokoll 5.6), teils nicht das stärkste Modell.
- Der Wortlaut der Aufträge an Gemini fehlt in der Ablage.
- Die Literatur wurde nur in Auszügen gelesen.

## Offene Punkte

- Kounias–Petros 1975 (Quelle der Zelle `(4, 7, 5)` in ca-tools) ist weiter ungelesen.
- Spur, unbelegt: Kokkala–Krotov–Östergård 2015 zur Klassifikation von MDS-Codes mit kleinem `q`.
- Entscheidung von Justus, ob Satz I als Behauptung B3 geführt wird, und in welcher Fassung.

## Empfehlung

Weiter mit Satz I in der einfachen Fassung mit `F(e)`. `F**(e)` nur als Anmerkung, die Bauart nicht
weiter vertiefen oder verbreitern.
