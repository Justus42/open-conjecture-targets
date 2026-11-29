# can-464, Runde 2, Teil c: Positivkontrolle der Schlussformel, Programm 2

Sitzung vom 29.11.2026. Unabhängig geschrieben: Code und Ergebnisse von Programm 1, die Beweiskette
unter `behauptungen/` und der Zweig `claude/project-thread-qffuiw` wurden nicht gelesen.

## Ergebnis

An keiner der 73 Zellen liegt die Formel `L(t, q)` über dem wahren Wert oder über der besten bekannten
oberen Schranke (0 Verstöße). 25 Zellen haben in ca-tools keinen Vergleichswert (alle mit `q >= 3`
und `t >= 7`). Alle vier Negativkontrollen schlagen an.

## Spezifikation (aus dem Auftrag, unverändert umgesetzt)

`k = t + 2`, `b = 1 + k(q - 1)`, `C = (t + 2)(t + 1)/2`, `c = min(1/2, (t + 1)/q, C/b)`,
`L(t, q) = q^t + min{x >= 0 ganz : c(b(q^t + x) - q^k) <= C x(x + 1)/2}`.

## Programm

- `main.go`, Go 1.24.7, nur Standardbibliothek. Alle Rechnungen exakt mit `math/big` (ganze Zahlen
  und Brüche), keine Gleitkommazahlen.
- Kleinstes `x`: ist die Ungleichung bei `x = 0` erfüllt, ist `x = 0`. Sonst ist
  `f(x) = C x(x+1)/2 - c(b(q^t+x) - q^k)` eine nach oben offene Parabel mit `f(0) < 0`; die Menge der
  erfüllenden `x >= 0` ist dann ein Intervall `[r, ∞)`. Gesucht wird durch Verdoppeln und Halbieren.
  Danach prüft das Programm `f(x) >= 0`, `f(x - 1) < 0` und `f(0) < 0`; wegen der Konvexität ist
  damit kein kleineres `x` möglich. Für `x <= 200 000` zusätzlich Prüfung aller kleineren `x` einzeln.
- Aufruf: `go run . <Ordner mit den drei CSV-Dateien> ergebnis.csv`. Laufzeit etwa 3 Sekunden.

## Vergleichswerte

Quelle `chrispbsmolen/ca-tools @ f5af2d98cc3305c56a100a8aa3c006a5ad91bf27` (Merge von PR #105,
29.11.2026), nur gelesen, nicht ins Repo kopiert. Der Fork `Justus42/ca-tools` enthält diesen Commit
nicht; gelesen wurde direkt aus dem öffentlichen Original. SHA-256 der gelesenen Dateien:

| Datei | SHA-256 |
|---|---|
| `table/ca_frame.csv` | `b6f6b80f734d99c41ed45ab44043eea7f57fad870f7eaf12dcd4c23852c008b5` |
| `table/lower_bounds.csv` | `bcfb39fabd024ac09ba4389993de5284ef5e2a1c7dc873f676f3ccd41dddabfb` |
| `table/lower_bound_seeds.csv` | `fa96a5e444adf1dcf7e47987267cc86cfc96a638ff65be145f0589940c56da4c` |

Lesart (meine, aus `table/CONVENTIONS.md` abgeleitet, nicht vom Pfleger bestätigt):

- Obere Schranke an `(t, q, k)`: kleinstes `N` unter den Zeilen von `ca_frame.csv` mit gleichem `t`,
  `v = q` und `k' >= k` (Treppenregel).
- Untere Schranke: Maximum aus `lb` der Frame-Zeile mit genau diesem `k`, `lower_bounds.csv`
  (`k_min <= k <= k_max`) und `lower_bound_seeds.csv`.
- Wahrer Wert: Seed mit `exact = 1`, oder untere gleich obere Schranke.
- Binär `(n - 2, n, 2)`: wahrer Wert `floor(2^n/3)` (Johnson–Entringer) laut Auftrag. Für `n = 4..12`
  stimmt das mit den Seeds von ca-tools überein (5, 10, 21, …, 1365); für `n = 13..40` hat ca-tools
  keine Zeile, dort ist `floor(2^n/3)` der einzige Vergleichswert. Den Satz von Johnson–Entringer
  habe ich nicht gelesen; er ist hier übernommen, nicht geprüft.

## Zellen und Befund

73 Zellen: alle `(t, t+2, q)` mit `2 <= q <= 9`, `q <= t <= 10`, dazu `(2, 4, 3)` und binär
`n = 4..40`. Volle Tabelle: `ergebnis.csv` (SHA-256
`506b2679e4d2c0c15b4ae496377494e633bf817a3ea303cfac945b28812d46bf`).

**Verstöße: keine.**

Zellen, an denen `L` den wahren Wert trifft: `(2, 4, 2) = 5`, `(3, 5, 2) = 10`, `(2, 4, 3) = 9`.

Zellen mit wahrem Wert, aber `L` darunter, Auswahl: `(3, 5, 3)`: `L = 30`, wahr 33.
`(4, 6, 2)`: 18 gegen 21. `(10, 12, 2)`: 1036 gegen 1365.

Zellen nur mit oberer Schranke (kein wahrer Wert bekannt):

| Zelle | `L` | obere Schranke ca-tools | untere Schranke ca-tools |
|---|---|---|---|
| `(4, 6, 3)` | 86 | 111 | 99 |
| `(5, 7, 3)` | 252 | 351 | 297 |
| `(6, 8, 3)` | 744 | 1134 | 891 |
| `(4, 6, 4)` | **264** | 340 | 257 |
| `(5, 7, 4)` | **1042** | 1408 | 1028 |
| `(6, 8, 4)` | **4133** | 5632 | 4112 |
| `(5, 7, 5)` | **3150** | 4250 | 3126 |
| `(6, 8, 5)` | **15692** | 25000 | 15630 |
| `(6, 8, 6)` | 46748 | 70761 | 47952 |

Fett: `L` liegt über der unteren Schranke von ca-tools. Das ist kein Prüfkriterium dieses Auftrags und
sagt nichts über die Richtigkeit des Arguments; es zeigt nur, an welchen Zellen die Formel, falls
richtig, mehr hergäbe als ca-tools heute führt.

**Ohne Vergleichswert (25 Zellen):** `q = 3, 4, 5, 6, 7` je mit `t = 7..10`, `q = 8` mit `t = 8..10`,
`q = 9` mit `t = 9, 10`. ca-tools hat für `q >= 3` keine Zeilen über `t = 6`. Die Werte von `L` stehen
in `ergebnis.csv`.

## Positiv- und Negativkontrollen

- Positivkontrolle des Werkzeugs (CLAUDE.md Regel 8): das Programm reproduziert die Werte aus
  `ZIEL.md`: `L(2,2) = 5`, `L(3,2) = 10`, `L(4,4) = 264`, `L(5,5) = 3150`. Zusätzlich von Hand:
  `(4, 6, 4)`: `b = 19`, `C = 15`, `c = 1/2`; `7,5x² - 2x - 384` ist bei `x = 7` gleich `-30,5`,
  bei `x = 8` gleich `80`, also `x = 8`, `L = 264`.
- Negativkontrollen, alle angeschlagen:

| Verfälschung | Verstöße | erster Verstoß |
|---|---|---|
| `c := 1` (Faktor 1/2 weggelassen) | 1 | `(2, 4, 2)`: 6 > 5 |
| `q^k := 0` | 2 | `(2, 4, 2)`: 6 > 5 |
| rechte Seite ohne Faktor `C` | 6 | `(2, 4, 2)`: 9 > 5 |
| falscher Vergleichswert 263 an `(4, 6, 4)` eingeschleust | 1 | `(4, 6, 4)`: 264 > 263 |

## Abweichungen und eigene Fehler

1. In allen 73 Zellen ist `c = 1/2`; die Zweige `(t+1)/q` und `C/b` des Minimums greifen nie. Diese
   Zweige sind durch die Kontrolle nicht geprüft.
2. Die Negativkontrolle `c := 1` schlägt nur an einer Zelle an. Sie trennt also knapp.
3. Zweigname `claude/project-thread-fng3hz` statt `can-464/R2-…`: von der Plattform vorgegeben.
   PR-Titel beginnt mit `can-464/R2-P2`; eine Auftragsnummer war im Auftrag nicht genannt.
4. Die Lesart der ca-tools-Dateien (Treppenregel, Bedeutung von `exact`) ist meine.
5. Dauer zuerst mit „etwa 40 Minuten“ angegeben, ohne nachzusehen; berichtigt unter Verbrauch.
6. Programm 1 nicht gesehen; ob beide Programme exakt dasselbe ergeben, ist ungeprüft (Protokoll 5.2
   verlangt das und einen Prüfer, der beide Läufe wiederholt).

## Offene Punkte

- Vergleich `ergebnis.csv` mit der Ausgabe von Programm 1, durch eine dritte Sitzung.
- Vergleichswerte für `q >= 3`, `t >= 7` fehlen.
- Zellen mit `c < 1/2` (etwa `q > t + 2`) liegen außerhalb des Auftrags.

## Verbrauch

Eine Sitzung, 0 Subagenten, 0 Fremdmodell-Anfragen, Rechenzeit etwa 3 Sekunden.

Dauer: Auftrag erhalten 29.11.2026 18:18:55 UTC (19:18 MEZ), Commit `cef90e6` 18:23:16 UTC
(19:23 MEZ), also etwa 4,5 Minuten bis zum Commit; PR #15 danach. Berichtigung: Die frühere Angabe
„etwa 40 Minuten“ war geschätzt, nicht gemessen, und falsch.

## Empfehlung

Weiter: Abgleich mit Programm 1, dann Prüfer.
