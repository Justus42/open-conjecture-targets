# R12-02 Verbindung zur Aussage-Datei (Stufe 3, Runde 12)

- **Datum:** 30.11.2026, 07:24–07:30 UTC (Beweise und Entwürfe), Actions-Läufe siehe unten.
- **Auftrag:** Entscheidung Justus 30.11.2026 (nach PR #38), Punkt 3: `b2_bound` und `lhsB2_strictMonoOn` aus den
  Gliedern herleiten, daraus 278 und 3295 (Glieder 12 bis 14), dann 264 und 3150. Kein `native_decide`.
- **Ergebnis:** Alle sechs Aussagen der Aussage-Datei sind in der neuen Datei `lean/Can464/Solution.lean` ohne `sorry`
  bewiesen, dazu die fünf Vergleichszellen von Glied 14. Jede Aussage ist per `rfl` als gleich der in `Challenge.lean`
  geprüft. `Challenge.lean` ist unverändert und behält ihre 5 `sorry`.

## Warum eine neue Datei

`B2Chain.lean` importiert `Challenge.lean`. Deshalb kann `Challenge.lean` die Beweise nicht selbst benutzen. Die Sätze
stehen in `Solution.lean` noch einmal wörtlich, im Namensraum `Can464.Solution`. Nach jedem Satz prüft ein
`example : type_of% @Solution.X = type_of% @Can464.X := rfl`, dass die Aussage dieselbe ist.

Negativkontrolle dieser Prüfung (lokal): `type_of% @Solution.ca_4_6_4_ge_264 = type_of% @Can464.ca_4_6_4_ge_278`
mit `rfl` wird abgelehnt („Type mismatch“, 264 gegen 278). Einschränkung: `rfl` vergleicht bis auf Definitionsgleichheit,
nicht Zeichen für Zeichen. Die Texte sind aber auch wörtlich kopiert.

**Unbelegt:** ob eine spätere Prüfstelle (etwa Palomar) eine Lösung in getrennter Datei so annimmt. Der Abschlussprüfer
muss entscheiden, ob „Aussage in `Challenge.lean` mit `sorry`, Beweis gleicher Aussage in `Solution.lean`“ reicht.

## Bewiesene Sätze (`Solution.lean`)

| Satz | Beweisweg |
|---|---|
| `b2_bound` | direkt `B2.b2_bound_of_glieder` (Runde 11) |
| `lhsB2_lt_add` (Hilfssatz) | Induktion: Glied 2 (`glied2_lhs`) gibt Schritt `≥ t ≥ 1` |
| `lhsB2_strictMonoOn` | aus `lhsB2_lt_add` mit `b = a + k + 1` |
| `x0_bound` | ist `x₀ ≥ 1` und `q·A(x₀−1) < D`, so `N ≥ q^t + x₀` (sonst `x ≤ x₀−1`, Monotonie, Widerspruch zu `b2_bound`) |
| `glied12_data`, `glied13_data` | `4·A(21) = 756 < 768`, `5·A(169) = 12415 < 12500`, per `decide +kernel` |
| `ca_4_6_4_ge_278`, `ca_5_7_5_ge_3295` | `x0_bound` mit `x₀ = 22` bzw. `170`; `256 + 22 = 278`, `3125 + 170 = 3295` |
| `ca_4_6_4_ge_264`, `ca_5_7_5_ge_3150` | `le_trans` aus 278 bzw. 3295 |
| `glied14_…` (5 Zellen) | `x0_bound` mit `x₀ = 1, 2, 3, 4, 5`: Schranken 5, 10, 19, 36, 32. Nur die Schranken aus B2, nicht die wahren Werte |

## Belege

- Commits `9bbaa36` (Solution.lean), `aec9daf` (Kommentar, Entwürfe Runde 13).
- SHA-256: `Solution.lean` `6e06450a…a050`, `Challenge.lean` `6dfc2c1f…3672` (unverändert), `B2Chain.lean` `0281e960…d611` (unverändert).
- Actions: Lauf 12 **grün**. Zweig `claude/project-thread-vvv4dt` @ `aec9daf`, frischer Checkout, 07:26:48–07:28:51 UTC,
  https://github.com/Justus42/open-conjecture-targets/actions/runs/46373772292 (Job 141696426631). Lean 4.35.0 (`eb6cafb`),
  Mathlib `56a0058`, Cache vom normalen Server.

### Verbliebene `sorry` je Datei (Lauf 12)

| Datei | `sorry` |
|---|---|
| `Challenge.lean` | 5 (Z. 72 `b2_bound`, 79 `lhsB2_strictMonoOn`, 84 278, 89 3295, 112 `count_bound`), mit Absicht |
| `B2Chain.lean`, `B2Checks.lean`, `Solution.lean`, `Lemmas.lean`, `LemmaChecks.lean`, `DefinitionChecks.lean` | 0 |

### `#print axioms` (Lauf 12, wörtlich)

```
'Can464.Solution.b2_bound' depends on axioms: [propext, Classical.choice, Quot.sound]
'Can464.Solution.lhsB2_strictMonoOn' depends on axioms: [propext, Classical.choice, Quot.sound]
'Can464.Solution.ca_4_6_4_ge_278' depends on axioms: [propext, Classical.choice, Quot.sound]
'Can464.Solution.ca_5_7_5_ge_3295' depends on axioms: [propext, Classical.choice, Quot.sound]
'Can464.Solution.ca_4_6_4_ge_264' depends on axioms: [propext, Classical.choice, Quot.sound]
'Can464.Solution.ca_5_7_5_ge_3150' depends on axioms: [propext, Classical.choice, Quot.sound]
```

Die fünf Sätze zu Glied 14 ebenso. Zum Vergleich im selben Lauf: die gleichnamigen Sätze in `Challenge.lean` hängen
weiter an `sorryAx` (erwartet, sie haben `sorry`).

## Abweichungen und eigene Fehler

- **Lauf 11 rot** (Commit `9bbaa36`, https://github.com/Justus42/open-conjecture-targets/actions/runs/46373624381): mein
  Kommentar in `Solution.lean` nannte das gesperrte Wort, die Sperre schlug an. Wort entfernt (`aec9daf`), Lauf 12 grün.
  Derselbe Fehler wie in Lauf 1 und 4. Nebenbefund: die Sperre wirkt.
- Die Beweise stehen nicht in `Challenge.lean`, sondern in einer neuen Datei (Grund oben). Keine Aussage geändert.
- Glied 14 zusätzlich bewiesen (Auftrag nannte „Glieder 12 bis 14“); nur die Schranken aus B2.
- Die Entwürfe für Runde 13 liegen auf demselben Zweig (`versuche/r13-vorbereitung/`), sind aber inaktiv: weder
  Workflow noch `Challenge.lean` geändert. Wer PR #39 mergt, übernimmt nur die Entwürfe als Dateien.

## Offene Punkte

- Abschlussprüfung (Prüfer nach Protokoll 5) für `Solution.lean` und die Frage „getrennte Datei“.
- Runde 13: Workflow und `count_bound` nach `versuche/r13-vorbereitung/LIESMICH.md`, braucht Justus (Änderung unter
  `.github/`, Änderung der Aussage-Datei).

## Empfehlung

Weiter: Runde 13 (Workflow, `count_bound`), dann Abschlussprüfer mit `Challenge.diff`.
