# Gemini-Entwurf: Satz I (Radius 2, `t = q − 1`, `k = q + 2`, `q` ungerade) und Hebel A bis D

Abgelegt vom Begleit-Chat can-464 am 30.11.2026 auf ausdrückliche Bitte von Justus.
**Entwurf eines Fremdmodells. Kein Status vergeben.** Den Status setzt nur der Koordinator.

## Dateien

| Datei | Inhalt |
|---|---|
| `r15-gemini-satz1-entwurf.pdf` | Export aus der Gemini-App, 11 Seiten, unverändert. SHA-256 `50a22f3d13dd4941e3f8fd1c43e76ec6c839e8fae16ecf98a14236010eadd4c8` |
| `r15-gemini-satz1-entwurf.txt` | Textauszug daraus (`pdftotext -layout`, Leerraum verdichtet). Nur Lesehilfe, maßgeblich ist das PDF. |

## Herkunft

- Autor: Gemini (App von Justus, Modellname im Export nicht genannt), 30.11.2026.
- Aufträge: vom Begleit-Chat entworfen, von Justus in Schritten mit „Go“ gestellt. Der Wortlaut der
  Aufträge liegt nur in Justus' Gemini-Chat und ist hier **nicht** abgelegt.
- Ideen- und Autorenanfragen an Fremdmodelle sind Abweichungen von Protokoll 5.6. Ob Satz I als
  Behauptung geführt wird, entscheidet Justus.
- Die Kennzeichnungen „[BEWIESEN]“ im PDF sind Geminis Selbsteinschätzung, kein Prüfurteil.

## Inhalt in Kürze

**Satz I (unbelegt).** Für ungerades `q >= 3`, `t = q − 1`, `k = q + 2`, `n = q + 1`,
`N = q^t + x`, `y = floor(x/q)` gilt für jedes `CA(N; t, k, q)`:

`(C(n,2) − 1)·x + q(3q − 4)·y² − (2q − 1)·y >= q^(q−2)·(q − 1)`

| Zelle | Satz I | ca-tools `aa312a7` | bestes Array |
|---|---|---|---|
| `(2, 5, 3)` | 11 | 11 (exakt) | 11 |
| `(4, 7, 5)` | 640 | 626 (R14, Kounias–Petros) | 825 |
| `(6, 9, 7)` | 117852 | 117649 (R0) | 163268 |

Bauart: Symbolschnitt wie in B2, aber Löcher vom Radius 2, verschobenes Polynom
`1_{d=0} <= (d − m)(d − m − 1)/(m(m+1))` mit `m = (q − 1)/2`, zwei Projektionsgleichungen,
Lochschranke `H_2 <= F(e) = q(3q − 4)e² − 2qe`.

**Weitere Ergebnisse im PDF (unbelegt):**
- Lesung von B2, Fassung 2: kein Fehler gefunden.
- Hebel A, C: keine Verbesserung von B2. Hebel D: Vermutung.
- Hebel B (Mehrfachbelastung): 20, 40, 80 für `(4,6,2)`, `(5,7,2)`, `(6,8,2)`. Bekannt sind dort
  21, 42, 85, also kein Gewinn für die Tabelle. Für `q >= 3` wirkungslos (Teil II).
- Für gerades `q` liefert die Radius-2-Bauart bei `e = 0` keinen Widerspruch.
- Bauart „ein Schnitt plus Einfachbelastung“ kann bei `(4, 6, 4)` höchstens 302 zeigen.

## Was der Begleit-Chat nachgerechnet hat

Von Hand, ohne Programm, allgemein in `q`: Belastung (I.4), alle Kugelschnitt-Größen, beide
Projektionsgleichungen (I.11), (I.12), die Elimination zu (I.14) einschließlich des Wegfalls der
Konstanten, die Dominanz der Koeffizienten (gilt ab `q = 3`), `F(e)`, Rückführung auf verschiedene
Zeilen, Schlussungleichung (I.15) und die drei Auswertungen. Kein Fehler gefunden.
Die Rechnung zur Grenze 302 stimmt.

**Nicht geprüft:** Herleitungen zu Hebel A, B, C und Teil II. Kein Rechnertest, kein Prüfer, kein Lean.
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
`CAN(4, 7, 5) >= 640` und `CAN(6, 9, 7) >= 117852`. Status: keiner.

## Belege

PDF mit Prüfsumme oben; ca-tools `aa312a7` (`table/lower_bounds.csv`, `table/ca_table.csv`).

## Abweichungen und eigene Fehler

- Autor ist ein Fremdmodell (Protokoll 5.6).
- Der Wortlaut der Aufträge an Gemini fehlt in der Ablage.
- Die Literatur wurde nur in Auszügen gelesen.

## Offene Punkte

- Kounias–Petros 1975 (Quelle der Zelle `(4, 7, 5)` in ca-tools) ist weiter ungelesen.
- Offen ist, ob sich `F(e)` für `e > 0` schärfen lässt und ob die Bauart für `t < q − 1` trägt.
- Spur, unbelegt: Kokkala–Krotov–Östergård 2015 zur Klassifikation von MDS-Codes mit kleinem `q`.

## Empfehlung

Weiter, aber Satz I erst als Behauptung führen, wenn die Aussage in ihrer endgültigen Form feststeht.
