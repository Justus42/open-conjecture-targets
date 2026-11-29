# Runde 2: Positivkontrolle (Programm 1) und Glied-Kontrolle zu B1

Datum 29.11.2026 (Programme und Läufe vor Commit `0567b6f`, 18:18:04 UTC). Geschrieben und ausgeführt in derselben Sitzung wie die Beweiskette
`behauptungen/b1-zaehlschranke-t-t2-q.md`. Das ist keine Prüfung im Sinne von Protokoll 5; Programm 2
entsteht unabhängig in einer anderen Sitzung.

- **Eingaben:** `chrispbsmolen/ca-tools @ f5af2d9`, frischer Klon, nur gelesen, nichts ins Repo kopiert.
  SHA-256 der gelesenen Dateien:

  | Datei | SHA-256 |
  |---|---|
  | `table/ca_frame.csv` | `b6f6b80f734d99c41ed45ab44043eea7f57fad870f7eaf12dcd4c23852c008b5` |
  | `table/lower_bounds.csv` | `bcfb39fabd024ac09ba4389993de5284ef5e2a1c7dc873f676f3ccd41dddabfb` |
  | `table/lower_bound_seeds.csv` | `fa96a5e444adf1dcf7e47987267cc86cfc96a638ff65be145f0589940c56da4c` |
  | `table/arrays/CA_5_2_4_2.txt` | `097b8e7c131a6c186bc6cc6d61e0a6d95b9750fda61b78415c6b50922a8649b1` |
  | `table/arrays/CA_10_3_5_2_fa048d2c.txt` | `fa048d2c03b1d181c322b11504b2d612c70f97ea6ffd95369bb7dfd5684cc8d1` |
  | `table/arrays/CA_21_4_6_2_2c6505cd.txt` | `2c6505cdd7719c76b9ad5e3845d432804d3010b68cefdec245e55876735c580c` |
  | `table/arrays/CA_341_8_10_2.txt` | `97ea50edfe032340087ad2f63e36449ff14b70b9a3570ab0d5c91e8c22ea0613` |
  | `table/arrays/CA_33_3_6_3.txt` | `cd9d6a6893fac3a14dd8e2fd97decaf0ee09602d4522d2ddc79306713265f297` |
  | `table/arrays/CA_340_4_6_4.txt` | `dd10b6b78b2e7c07ef31ddf92e71d2cf67ff590bc330a95e62dc7f27976de20b` |

- **Umgebung:** Python 3 (Standardbibliothek, `fractions`, exakt), Cloud-Container, je Lauf unter 2 s.

## Programm 1: Schlussformel an bekannten Zellen (`p1_schlussformel.py`)

Aufruf: `python3 -I p1_schlussformel.py <ca-tools>`; Ausgabe `p1_ausgabe.txt`, Rückgabewert 0.

- **Ergebnis: 0 Verstöße.** Die Schranke `L(t, q)` liegt nie über dem wahren Wert und nie über der
  oberen Schranke von ca-tools.
- Literaturwerte (Teil A, 39 Zellen): genau getroffen bei `(2, 4, 2) = 5`, `(3, 5, 2) = 10`,
  `(2, 4, 3) = 9` (dort `D = 0`, also nur `q^t`). Sonst darunter, z. B. `(3, 5, 3)`: 30 gegen 33;
  `(4, 6, 2)`: 18 gegen 21; Johnson–Entringer `floor(2^n/3)` für `n = 4..40`: immer darunter.
- ca-tools (Teil B, alle Zellen `(t, t + 2, q)` mit oberer Schranke): 124 Zellen, davon 19 mit
  unterer = oberer Schranke; davon trifft `L` 10 genau. Unter diesen 10 sind mit `t >= q` nur `(2, 4, 2)`
  und `(3, 5, 2)`; die übrigen 8 haben `t < q`, dort ist `L = q^t` und der Wert ein OA. Zielzellen: `L(4, 4) = 264`, `L(5, 5) = 3150`.
- Teil B rechnet alle 124 Zellen, auch die mit `q > t + 1`, wo `c < 1/2` ist; ausgegeben werden nur die
  Zeilen mit `t >= q` (dort ist `c = 1/2`, siehe Glied 7a der Kette) und Verstöße. Für die 100 Zellen mit
  `q > t + 1` ergibt die Formel `L = q^t` (nachgerechnet 29.11.2026, nach dem Lauf).
- **Negativkontrolle** (`--negative`, falsche Konstante `c = 1`): schlägt an, 2 Verstöße
  (`(2, 4, 2)`: 6 > 5, in Teil A und Teil B), Rückgabewert 1. Ausgabe `p1_negativ.txt`.
- Nebenbeobachtung (Herleitung, nicht geprüft, keine Behauptung): Für `(5, 7, 4)` und `(6, 8, 4)` liegt
  `L` über der unteren Schranke von ca-tools (1042 gegen 1028, 4133 gegen 4112). Beides gehört nicht
  zu dieser Stufe.

## Glied-Kontrolle an echten Arrays (`glied_kontrolle.py`)

Aufruf: `python3 -I glied_kontrolle.py <ca-tools>`; Ausgabe `glied_ausgabe.txt`, Rückgabewert 0.

Jede Ungleichung der Kette einzeln, direkt aus den Wörtern berechnet (Kugeln als Mengen, Übereinstimmungen
durch Abzählen der `t`-Mengen), nicht aus den Formeln der Kette. Vorher eigene Prüfung der
Überdeckungseigenschaft.

| Array | Rolle | `N`, `x` | `P` / `bN − q^k` | `A` / `cP` / `C x(x+1)/2` | Glieder |
|---|---|---|---|---|---|
| `CA(5; 2, 4, 2)` | optimal | 5, 1 | 12 / 9 | 6 / 6 / 6 | 13/13 PASS |
| `CA(10; 3, 5, 2)` | optimal | 10, 2 | 40 / 28 | 20 / 20 / 30 | 13/13 PASS |
| `CA(21; 4, 6, 2)` | optimal | 21, 5 | 150 / 83 | 75 / 75 / 225 | 13/13 PASS |
| `CA(341; 8, 10, 2)` | optimal | 341, 85 | 7650 / 2727 | 3825 / 3825 / 164475 | 13/13 PASS |
| `CA(33; 3, 5, 3)` (Spalten 1–5 von `CA_33_3_6_3`) | optimal | 33, 6 | 120 / 120 | 60 / 60 / 210 | 13/13 PASS |
| `CA(340; 4, 6, 4)` | Zielzelle, bester bekannter Wert | 340, 84 | 2634 / 2364 | 1362 / 1317 / 53550 | 13/13 PASS |

Optimalität laut ca-tools (untere = obere Schranke); für `CA(33; 3, 5, 3)` aus dem Seed
`CAN(3, 5, 3) = 33`. Bei den binären Arrays ist `A = cP` (keine Paare im Abstand 0 oder 1 mit Überschuss),
beim `CA(5; 2, 4, 2)` ist die ganze Kette scharf.

- **Negativkontrolle** (`--negative`, letzte Zeile entfernt): Die Überdeckungsprüfung schlägt bei allen 6
  Arrays an, Rückgabewert 1. Ausgabe `glied_negativ.txt`.

## Spezifikation für Programm 2 (unabhängige Sitzung)

Nur Formel und Zellen, kein Code. Für `t >= 1`, `q >= 2`, `k = t + 2`, `b = 1 + k(q − 1)`,
`C = (t + 2)(t + 1)/2`, `c = min(1/2, (t + 1)/q, C/b)`:
`L(t, q) = q^t + min{ x >= 0 ganz : c(b(q^t + x) − q^k) <= C x(x + 1)/2 }`.
Zu berechnen für alle Zellen `(t, t + 2, q)` mit `2 <= q <= 9`, `q <= t <= 10` und für die Zellen
`(2, 4, 2)`, `(3, 5, 2)`, `(3, 5, 3)`, `(2, 4, 3)` und Johnson–Entringer `(n − 2, n, 2)`, `n = 4..40`;
Vergleich mit den wahren Werten bzw. oberen Schranken aus ca-tools `@ f5af2d9`.
