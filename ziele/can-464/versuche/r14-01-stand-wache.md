# R14-01 Stand-Wache vor Runde 14 (Stufe 2, Rechenrunde Astra-LP)

- **Datum:** 30.11.2026, 11:51–11:58 UTC. Allein und vor allen anderen Teilen der Runde (Protokoll 7).
- **Ergebnis:** Kein Fund. Keine Abbruchregel greift. Bush 1952 gibt für `CAN(t, t+2, q)` nichts über `q^t + 1`
  hinaus; nach den Regeln von ca-tools auch Kounias–Petros 1975 nicht (Text der Arbeit nicht gelesen, s. u.).
  Belegart der Negativbefunde: **Suche**.

| Quelle | Stand | Befund |
|---|---|---|
| `chrispbsmolen/ca-tools` | `main @ 7f522b4` unverändert (`git ls-remote` 11:51 UTC) | `table/lower_bounds.csv`: `4,4,6,7,257,R13` und `5,5,7,7,3126,R13` (Positivkontrolle), `(4,6,3)` 99 (R2), `(3,5,3)` 33, `(4,6,2)` 21. `ca_table.csv`: `(4,6,4)` 340, `(4,6,3)` 111 |
| `Justus42/covering-arrays-theory` | `main @ 71eab59` **neu** (seit `3a50317`: PR #85, phase9b eingestellt) | nur `STATUS.md`, `docs/LITERATURE.md`, `docs/RUN_LOG.md`, `docs/phase9/CPHF_T6_EINREICHUNG.md` (Stärke 6, CPHF). Keine Schranke zu diesen Zellen |
| arXiv-API | 11:52 UTC | Positivkontrolle `2510.17596` gefunden; neueste Treffer zu „covering array“ unverändert (17.11., 03.11.2026) |

## Bush 1952 im Wortlaut

Hochgeladene Datei `Download.pdf`, 9 Seiten, SHA-256 `67d3e288…7076bb`, JSTOR-Scan ohne Textschicht, als Bilder
gelesen. Es ist **Bush, Orthogonal arrays of index unity, Ann. Math. Statist. 23 (1952) 426–434**, nicht
Kounias–Petros.

- S. 427, Satz: Ist `s <= t`, so `f(s^t, s, t) <= t + 1` (höchstens `t+1` Spalten in einem orthogonalen Array vom
  Index 1). S. 431: allgemeine Schranke `s + t - 1` bzw. `s + t - 2`; S. 433: `f(s^t, s, t) = t + 1` für
  `s <= t`, `s` Primzahlpotenz.
- Die Arbeit handelt nur von orthogonalen Arrays mit genau `s^t` Zeilen. Für Covering Arrays folgt daraus nur:
  Mit `t+2` Spalten und `q <= t` ist ein Array mit genau `q^t` Zeilen unmöglich, also `CAN(t, t+2, q) >= q^t + 1`.
  **Mehr als `q^t + 1` gibt Bush nicht** (Belegart: voll gelesen, Seiten 426–434).

## Kounias–Petros 1975

Nicht hochgeladen, **nicht im Wortlaut gelesen**. Nur die Lesart von ca-tools (`tools/lower_bounds.py @ 7f522b4`,
Regel R14, Zeilen 166–171): `q^3 + 1` für `t = 3`, `q ≡ 2 mod 4`; `q^t + 1` für gerades `q`, `4 <= t < q`,
`k >= q + t - 2`; `CAN(4, 7, 5) >= 626 = 5^4 + 1`. Für `(4, 6, 4)` greift keine davon (`t < q` verletzt), für
`(5, 7, 5)` ebenfalls nicht. Nach dieser Lesart nie mehr als `q^t + 1` (Belegart: **Suche**, abhängig von
der Lesart von ca-tools).

## Bibliotheksseiten von ca-tools

`https://coveringarraytools.org/library/lb-kp1975/`, `/library/oa-bush1952/`, `/bounds/`, `/library/`:
**gesperrt** (Proxy antwortet `403` auf `CONNECT`, 11:52 UTC). Nicht umgangen. Ersatzweise die Quellen gelesen,
aus denen die Seiten erzeugt werden (`tools/build_site.py`, `table/references.csv`, `table/lower_bounds.csv`,
`tools/lower_bounds.py`, alle `@ 7f522b4`): `oa-bush1952` und `lb-kp1975` stehen dort nur mit Titel und Regel
R13/R14 (`v^t + 1`). Ob die gerenderten Seiten mehr enthalten, ist unbelegt.

**Nicht erreicht:** Palomar (entfällt), Text von Issues und PRs, coveringarraytools.org.

**Empfehlung:** weiter mit Runde 14.
