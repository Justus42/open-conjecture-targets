# R9-02 Glieder 1 bis 3 in Lean (Stufe 3, Runde 9)

- **Datum:** 30.11.2026, 05:09–05:20 UTC (Beweise), Actions-Lauf siehe unten.
- **Auftrag:** Entscheidung Justus 30.11.2026, Punkte 1 und 6: Glieder 1 bis 3 von B2 im Gerüst
  `lean/Can464/B2Chain.lean` ohne `sorry`; das verwaiste Bruchstück in Zeile 31 der B2-Datei entfernen.
- **Ergebnis:** Die 9 Sätze zu Gliedern 1 bis 3 sind ohne `sorry` bewiesen. Keine Aussage geändert, `Challenge.lean`
  unverändert (SHA-256 `6dfc2c1f…3672`, gleich Prüfer E). Offen bleiben 10 Sätze im Gerüst (Glieder 4 bis 11) und
  die 5 Sätze der Aussage-Datei.

## Bewiesene Sätze

| Glied | Satz | Axiome (Lauf 8) |
|---|---|---|
| 1 | `glied1` | `propext`, `Classical.choice`, `Quot.sound` |
| 2 | `glied2_step`, `lhsB2_eq`, `glied2_lhs` | dieselben; `lhsB2_eq` nur `propext`, `Quot.sound` |
| 3 | `glied3_dedup`, `glied3_holes`, `glied3_lhs`, `holeRhs_eq`, `glied3_holeRhs` | dieselben; `holeRhs_eq` nur `propext`, `Quot.sound` |

Neue Hilfssätze (nur Beweismittel, keine neuen Aussagen über CA): `choose_two_mul_two` (`2·C(n,2) = n(n−1)`),
`pfun_succ_sub_le` (`P(u+1) − P(u) ≤ s − 1`), `ediv_succ` (`⌊(x+1)/q⌋` ist `⌊x/q⌋` oder eins mehr),
`mono_of_step` (Schritte `≥ 0` ergeben Monotonie). `B2Checks.lean` schreibt zusätzlich die Axiome der 9 Sätze ins Log.

Beweisweg wie in B2: Glied 1 durch Zerlegung der Indizes nach ihrem `T`-Tupel und eine Bijektion „erstes Vorkommen ↔
Tupel“ (kleinster Index der Faser); Glied 2 durch Fallunterscheidung `ρ(u) + 1 < s` oder `= s`; Glied 3 durch das
Array der verschiedenen Wörter (`Finset.image`, `equivFin`) und Monotonie per Induktion.

## Bruchstück in B2 (Prüfer E, F1)

`behauptungen/b2-symbolschnitt-t-t2-q.md`, Zeile 31 (Bruchstück) und die folgende Leerzeile entfernt; sonst nichts.
Neue Datei 310 Zeilen, SHA-256 `25350f77f1222db686831a2f18844548cca7d60c6cc76a378654afdda2cbc74c`. Der `diff` aus
Zeile 28 gibt danach 8 Zeilen aus, also genau die zwei geänderten Zeilen (Glied 3, Glied 5) als `<`/`>`-Paare.

## Belege

- Commit `e23ac15` (Zweig `claude/project-thread-vvv4dt`).
- Actions: Lauf 8 **grün**, Zweig `claude/project-thread-vvv4dt` @ `e23ac15`, frischer Checkout, 05:15:03–05:17:00 UTC,
  https://github.com/Justus42/open-conjecture-targets/actions/runs/46358306548 (Job 141647475987). Lean 4.35.0,
  Mathlib `v4.35.0`, Cache vom normalen Server. `sorry`-Warnungen: 5 in Challenge, 10 in B2Chain, sonst keine.
  Axiome der 9 Sätze im Log wie in der Tabelle oben (kein `sorryAx`).
- Lokal (zählt nicht): Lean 4.35.0 aus dem GitHub-Release `leanprover/lean4` `v4.35.0`, `lean-4.35.0-linux.zip`,
  SHA-256 `c8531faaa4a93d5a4dae0c742cbc1bd42a2993594d02f93a9d629ebf299fb2c8` (gleich Runde 5); Mathlib-Cache aus
  `https://lakecache.blob.core.windows.net/mathlib4-master` wie Runde 4/5 (dieses Mal von der Umgebung zugelassen),
  Mathlib `56a0058`. `lake build`: 9053 Jobs, nur `sorry`-Warnungen (5 Challenge, 10 B2Chain).

## Bericht

**Ergebnis:** Glieder 1 bis 3 ohne `sorry`, Aussagen unverändert. **Abweichungen:** Zweigname von der Plattform
vorgegeben (`claude/project-thread-vvv4dt`, nicht `can-464/R9-…`). **Offen:** Glieder 4 bis 11, Verbindungen nach
Prüfer E A7. **Empfehlung:** weiter mit Runde 10, wenn der Lauf grün ist.
