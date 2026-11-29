# can-464, Runde 2: Abgleich Programm 1 gegen Programm 2 (dritte Sitzung, Protokoll 5.2)

Sitzung vom 29.11.2026. Nicht gelesen: Beweiskette unter `behauptungen/`, `STATUS.md`, `versuche/`.
Gelesen: `CLAUDE.md`, Abschnitt 5 von `PROTOKOLL.md`, Code und Ausgaben beider Programme.

## Ergebnis

Programm 1 und Programm 2 ergeben an allen 73 Zellen von `ergebnis.csv` exakt dasselbe `x` und
dasselbe `L(t, q)`: 0 Abweichungen. Beide Programme liefen hier neu und reproduzierten ihre
eingecheckten Ausgaben byteweise. Ein Prüfer, der beide Läufe wiederholt (Protokoll 5.2), fehlt noch.

## Verglichene Stände

| Was | Commit | Datei | SHA-256 |
|---|---|---|---|
| Programm 1 (PR #16) | `8d1d41bc38ebd223144ba29d725e862ccf57f9e8` | `rechnung/p1_schlussformel.py` | `5df95db1bd1c02a99c92ac0de2c28ac515b489b7df656f074bfcc8528d968100` |
| | | `rechnung/p1_ausgabe.txt` | `4815e8a35f02817f486ea5b390080630702e542d916e3342c641a06236147731` |
| | | `rechnung/p1_negativ.txt` | `e45996a80a962559e5e26e99c3ce530626d63c1aa8f3682609f82c47f4c04413` |
| Programm 2 (PR #15) | `a4d486b6afe5cf24594aea24064fdcdc753f8056` | `rechnung/r2-p2/main.go` | `71fcec015a7d7cb4448e39c58f12b217c16178b80208b5e52029479fe66d2a34` |
| | | `rechnung/r2-p2/ergebnis.csv` | `506b2679e4d2c0c15b4ae496377494e633bf817a3ea303cfac945b28812d46bf` |
| Vergleichstabellen | `chrispbsmolen/ca-tools @ f5af2d98cc3305c56a100a8aa3c006a5ad91bf27` | `table/ca_frame.csv` | `b6f6b80f…c008b5` |
| | | `table/lower_bounds.csv` | `bcfb39fa…ddabfb` |
| | | `table/lower_bound_seeds.csv` | `fa96a5e4…56da4c` |

Die ca-tools-Prüfsummen stimmen mit denen in `r2-p2/BERICHT.md` überein. ca-tools nur gelesen
(öffentliches Original geklont), nichts kopiert.

## Vorgehen

1. Beide Programme unverändert neu laufen lassen (Python 3.13.18, Go 1.24.7).
   - `p1_schlussformel.py <ca-tools>`: Ausgabe byteweise gleich `p1_ausgabe.txt`, Rückgabe 0.
   - `p1_schlussformel.py <ca-tools> --negative`: byteweise gleich `p1_negativ.txt`, Rückgabe 1.
   - `go run . <ca-tools>/table out.csv`: `out.csv` byteweise gleich `ergebnis.csv` (SHA-256 oben),
     Rückgabe 0, Positiv- und alle vier Negativkontrollen von Programm 2 schlagen wie berichtet an.
2. `abgleich.py` (neu, in diesem Ordner) lädt die Funktion `bound` aus `p1_schlussformel.py` ohne
   Änderung, ruft sie für jede Zeile von `ergebnis.csv` auf und vergleicht `x` und `L`. Zusätzlich
   vergleicht es jede in `p1_ausgabe.txt` gedruckte Zeile (Teil A und B) mit `ergebnis.csv`: `L`,
   in Teil B auch `x`, obere und untere ca-tools-Schranke, in Teil A den Wahrwert.
   Ausgabe: `abgleich.txt`, eine Zeile je Zelle.
3. Negativkontrolle des Abgleichs (`--inject`): `L` einer Zeile von `ergebnis.csv` im Speicher um 1
   erhöht. Ergebnis: genau 1 Abweichung, an `(5, 7, 3)`, 252 gegen 253. Schlägt also an.

## Befund

- 73 Zellen in `ergebnis.csv`, alle verschieden. Programm 1 neu gerechnet: 73 von 73 gleich in `x`
  und `L`. In allen 73 Zellen ist `c = 1/2`.
- `p1_ausgabe.txt`: Teil A 39 Zeilen, Teil B 19 Zeilen, alle 58 auch in `ergebnis.csv`, 0
  Abweichungen bei `L`, `x`, Schranken und Wahrwerten.
- Nur in `ergebnis.csv`, in `p1_ausgabe.txt` nicht gedruckt (keine ca-tools-Zeile): 25 Zellen,
  `q = 3..7` je `t = 7..10`, `q = 8` mit `t = 8..10`, `q = 9` mit `t = 9, 10`. Für diese hat
  Schritt 2 Programm 1 neu rechnen lassen; gleich.
- Nur bei Programm 1: Teil B rechnet 124 ca-tools-Zellen, druckt aber nur die 19 mit `t >= q`. Die
  übrigen 105 (`t < q`) kommen in `ergebnis.csv` nicht vor (außer `(2, 4, 3)`, dort gleich) und sind
  nicht abgeglichen.

## Abweichungen und eigene Fehler

1. Die Lesart der unteren Schranke unterscheidet sich im Code: Programm 1 nimmt Zeilen aus
   `lower_bounds.csv` mit `k_min <= t+2` ohne Blick auf `k_max` und Seeds mit `k <= t+2`; Programm 2
   nimmt `k_min <= k <= k_max`, Seeds nur mit genau `k` und zusätzlich `lb` aus `ca_frame.csv`. An den
   19 gemeinsam gedruckten Zellen kommt dasselbe heraus. Für `L` spielt das keine Rolle, für die
   Spalte „untere Schranke“ in anderen Zellen ist es nicht geprüft.
2. Der Abgleich prüft nur, dass beide Programme dieselbe Formel gleich ausrechnen. Ob die Formel
   stimmt, prüft er nicht; die Zweige `(t+1)/q` und `C/b` von `c` kommen in keiner Zelle vor.
3. Zweigname `claude/project-thread-vdyfle` von der Plattform vorgegeben statt `can-464/R2-…`.

## Offene Punkte

- Prüfer wiederholt beide Läufe (Protokoll 5.2).
- Zellen mit `c < 1/2` sind von keinem der beiden Programme abgedeckt.

## Verbrauch

Eine Sitzung, 0 Subagenten, 0 Fremdmodell-Anfragen. Rechenzeit: beide Programme und Abgleich
zusammen etwa 11 Sekunden (Lauf 18:50:29 bis 18:50:40 UTC). Auftrag erhalten 18:48:38 UTC,
Ergebnis fertig 18:51:09 UTC; Commit-Zeit siehe Git.

## Empfehlung

Weiter: Die Aussage „beide Programme stimmen überein“ ist für die 73 Zellen belegt. Nächster
Schritt ist der Prüfer nach 5.2.
