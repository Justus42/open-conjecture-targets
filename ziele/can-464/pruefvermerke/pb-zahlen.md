# can-464, Prüfer B: Wiederholung der Läufe von Programm 1, Programm 2 und Abgleich (Protokoll 5.2)

Sitzung vom 29.11.2026. Prüfer nach Protokoll 5.2.

## Ergebnis

Alle drei Läufe wurden unverändert wiederholt. Programm 1, Programm 2 und der Abgleich liefern
byteweise dieselben Ausgaben wie die eingecheckten Dateien (SHA-256 gleich, `cmp` ohne Unterschied).
Keine Abweichung gefunden.

## Gelesen

Nur: Abschnitt 5.2 von `PROTOKOLL.md`; `rechnung/p1_schlussformel.py`, `rechnung/p1_ausgabe.txt`,
`rechnung/r2-p2/` (alle vier Dateien, einschließlich `BERICHT.md`), `rechnung/r2-abgleich/` (alle drei
Dateien, einschließlich `BERICHT.md`). Dazu die von den Programmen geladenen ca-tools-Tabellen.
`CLAUDE.md` wurde von der Plattform automatisch eingeblendet. Nicht gelesen: Beweiskette, `STATUS.md`,
`versuche/`, andere Prüfvermerke, `p1_negativ.txt` (nicht auf der Positivliste). In
`pruefvermerke/` nur geprüft, dass `pb-zahlen.md` noch nicht existiert. Kein Projektgedächtnis
eingeblendet.

## Stände

- Repo `Justus42/open-conjecture-targets`, `main` @ `be1a586c333dafe2a8bceb68e4bc1532db8a3501`.
- Vergleichsdaten: `chrispbsmolen/ca-tools` @ `f5af2d98cc3305c56a100a8aa3c006a5ad91bf27`
  (Merge PR #105, 29.11.2026), frisch aus dem öffentlichen Original geklont, nur gelesen, nicht kopiert.
- Python 3.13.18, Go 1.24.7 linux/amd64.

## Prüfsummen (SHA-256)

Eingaben:

| Datei | SHA-256 |
|---|---|
| `rechnung/p1_schlussformel.py` | `5df95db1bd1c02a99c92ac0de2c28ac515b489b7df656f074bfcc8528d968100` |
| `rechnung/r2-p2/main.go` | `71fcec015a7d7cb4448e39c58f12b217c16178b80208b5e52029479fe66d2a34` |
| `rechnung/r2-p2/go.mod` | `d97f0bad524d33544c68d49c5f3b510eff7ff722331a5f94966175878a122fb5` |
| `rechnung/r2-abgleich/abgleich.py` | `c17be7c83d64dc66a7725d8dd471d48297e59fb4236413df6a6e157bfa0ad8a4` |
| ca-tools `table/ca_frame.csv` | `b6f6b80f734d99c41ed45ab44043eea7f57fad870f7eaf12dcd4c23852c008b5` |
| ca-tools `table/lower_bounds.csv` | `bcfb39fabd024ac09ba4389993de5284ef5e2a1c7dc873f676f3ccd41dddabfb` |
| ca-tools `table/lower_bound_seeds.csv` | `fa96a5e444adf1dcf7e47987267cc86cfc96a638ff65be145f0589940c56da4c` |

Programm- und Abgleich-Prüfsummen stimmen mit `r2-abgleich/BERICHT.md` überein, ca-tools-Prüfsummen
mit `r2-p2/BERICHT.md`.

Ausgaben, neu gegen eingecheckt:

| Lauf | Rückgabe | neu (SHA-256) | eingecheckt | gleich |
|---|---|---|---|---|
| P1: `python3 -I p1_schlussformel.py <ca-tools>` | 0 | `4815e8a35f02817f486ea5b390080630702e542d916e3342c641a06236147731` | `p1_ausgabe.txt`, gleiche Summe | ja, byteweise |
| P2: `go run . <ca-tools>/table out.csv` | 0 | `506b2679e4d2c0c15b4ae496377494e633bf817a3ea303cfac945b28812d46bf` | `r2-p2/ergebnis.csv`, gleiche Summe | ja, byteweise |
| Abgleich: `abgleich.py p1_schlussformel.py ergebnis.csv p1_ausgabe.txt` | 0 | `1cd63e00b9ce635793dc8b8b0b7fd7dc0e92aeb44858d9856a1426231340f168` | `r2-abgleich/abgleich.txt`, gleiche Summe | ja, byteweise |

## Einzelbefunde

- P1: `FAILURES: 0`; Zielzellen `(4,6,4)`: `L = 264`, `(5,7,5)`: `L = 3150`.
- P2 (Konsole): 73 Zellen, 0 Verstöße, 25 ohne Vergleichswert, 3 mit `L` gleich wahrem Wert.
  Positivkontrolle `L(2,2)=5, L(3,2)=10, L(4,4)=264, L(5,5)=3150`: ok. Alle vier Negativkontrollen
  angeschlagen (Verstöße 1, 2, 6 und die eingeschleuste 263 an `(4,6,4)`), wie in `r2-p2/BERICHT.md`.
- Abgleich: 73 Zellen, 0 Abweichungen in `x` und `L`; P1-Ausgabe Teil A 39, Teil B 19 Zeilen,
  0 Abweichungen; 25 Zellen nur in `ergebnis.csv`.
- Zusatz 1: Abgleich auch mit den **neu erzeugten** Ausgaben statt der eingecheckten als Eingabe
  gerechnet: Rückgabe 0, Ausgabe byteweise gleich (`1cd63e00…40f168`).
- Zusatz 2: Negativkontrolle des Abgleichs (`--inject`): Rückgabe 1, genau eine Zellabweichung an
  `(5,7,3)`, 252 gegen 253, wie in `r2-abgleich/BERICHT.md`.
- Zusatz 3: P1 mit `--negative`: Rückgabe 1, `FAILURES: 2`, Ausgabe-SHA-256
  `e45996a80a962559e5e26e99c3ce530626d63c1aa8f3682609f82c47f4c04413`, gleich der in
  `r2-abgleich/BERICHT.md` für `p1_negativ.txt` genannten Summe. Die Datei selbst wurde nicht gelesen.

Positivkontrolle nach CLAUDE.md Regel 8: Beide Programme finden die bekannten Werte `(2,4,2) = 5` und
`(3,5,2) = 10` wieder (P1 Teil A „EXACT“, P2 Positivkontrolle „ok“).

## Abweichungen und eigene Fehler

1. Programm 2 lief aus einer Kopie des Ordners `r2-p2/` im Arbeitsverzeichnis der Sitzung, aus der
   `ergebnis.csv` und `BERICHT.md` entfernt waren, damit die eingecheckte Ausgabe nicht überschrieben
   wird. `main.go` und `go.mod` unverändert (Prüfsummen oben). Gesetzt war `GOFLAGS=-mod=mod`; ohne
   Abhängigkeiten ohne Wirkung, aber nicht nötig.
2. Diese Prüfung zeigt nur, dass die Läufe reproduzierbar sind und beide Programme dasselbe ergeben.
   Ob die Formel richtig ist, prüft sie nicht. Die in den Berichten genannten Lücken bleiben: in allen
   73 Zellen ist `c = 1/2`, die Zweige `(t+1)/q` und `C/b` sind ungeprüft; die Lesart der
   ca-tools-Tabellen ist die der Programmautoren.
3. Gleiche Maschine, gleiche Python- und Go-Version wie im Abgleich. Ein Lauf auf anderer
   Plattform fehlt.
4. Zweigname `claude/project-thread-0ldgi7` von der Plattform vorgegeben statt `can-464/…`.

## Offene Punkte

- Zellen mit `c < 1/2` deckt keines der Programme ab.

## Verbrauch

Eine Sitzung, 0 Subagenten, 0 Fremdmodell-Anfragen. Auftrag erhalten 19:42:07 UTC. Läufe P1, P2,
Abgleich und Negativkontrolle: 19:43:46 bis 19:43:58 UTC (etwa 12 Sekunden), Zusatzläufe bis
19:44:08 UTC. Commit-Zeit siehe Git.

## Empfehlung

Weiter. Für die 73 Zellen ist die Forderung aus Protokoll 5.2 (zwei unabhängige Programme, exakt
gleiches Ergebnis, Läufe von einem Prüfer wiederholt) nach diesem Vermerk erfüllt. Den Status setzt
der Koordinator.
