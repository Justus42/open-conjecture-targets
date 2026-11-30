# R10-02 Glieder 4 bis 8 (Lochschranke) in Lean (Stufe 3, Runde 10)

- **Datum:** 30.11.2026, 05:19–05:27 UTC (Beweise), Actions-Lauf siehe unten.
- **Auftrag:** Entscheidung Justus 30.11.2026, Punkte 2, 3, 5: Glieder 4 bis 8 im Gerüst `lean/Can464/B2Chain.lean`
  ohne `sorry`. Bedingungen aus Punkt 2 nach Runde 9 erfüllt (Lauf 8 grün, Glieder 1–3 ohne `sorry`, Aussage-Datei
  unverändert, keine Abbruchregel).
- **Ergebnis:** Die 7 Sätze zu Gliedern 4 bis 8 sind ohne `sorry` bewiesen, darunter die Lochschranke `glied8`.
  **Rückfallregel nicht ausgelöst:** Glied 8 ist ohne `sorry`. Keine Aussage geändert, auch nicht die stärkeren
  Fassungen nach Prüfer E A4 (Punkt 3 nicht gebraucht). `Challenge.lean` unverändert (SHA-256 `6dfc2c1f…3672`).
  Offen: 4 Sätze im Gerüst (`glied9`, `glied10`, `glied11_e`, `glied11_y`) und 5 in `Challenge.lean`.

## Bewiesene Sätze

| Glied | Satz | Voraussetzungen (wie im Gerüst, unverändert) |
|---|---|---|
| 4 | `glied4` | nur verschiedene Zeilen (kein CA, kein `n − 1 ≥ q`; stärker als B2, A4) |
| 5 | `glied5` | verschiedene Zeilen, Stärke `n − 2` |
| 6 | `glied6` | verschiedene Zeilen, Stärke `n − 2`, `q + 1 ≤ n` (ohne `q ≥ 2`, A4) |
| 7 | `glied7_faces`, `glied7_sq` | Stärke `n − 2` (Teil 2 für alle Flächen); `glied7_sq` für beliebige endliche Familien, `q ≥ 2` |
| 8 | `glied8_inj` (neu, Glied 8 für verschiedene Zeilen), `glied8` | `glied8`: jedes `CA(M; n − 2, n, q)`, wiederholte Zeilen erlaubt, `2 ≤ q`, `q + 1 ≤ n` |

Axiome (Lauf, siehe unten): alle sieben nur `propext`, `Classical.choice`, `Quot.sound`.

## Beweisweg (kurz, gleich B2)

- Gerade `g` und Fläche `F` als Faser der Projektion „Werte außerhalb der freien Stelle(n)“ (`lineOf`, `projL`,
  `projF`); je Wort und Richtung genau eine Gerade (`card_lines_through`), je Gerade `q` Wörter.
- Glied 4: `∑ c_g = nM`, `∑_w d(w) = qℓ`, auf Zeilen `d = n`; Löcher sind genau die Wörter außerhalb von `U` mit
  `d(w) = 0` (`mem_holes_iff`); dann `1_{d>0} ≥ d − C(d,2)`.
- Glied 5: `C(d(w),2)` als Zahl der Orientierungen mit beiden Geraden besetzt (`choose_two_card`); je Fläche
  sind das genau `a_F · b_F` Wörter (`card_both_in_face`, Bijektion `w ↦ (w_p, w_h')`), davon `m_F` Zeilen.
- Glied 6: je Orientierung `∑ a_F = ℓ_{h'}`, `∑ b_F = ℓ_p`, `∑ m_F = M`; jede Richtung in `n − 1` Orientierungen
  (`sum_orient`); `2·C(n,2) = n(n − 1)`.
- Glied 7: `1 ≤ a, b ≤ min(m, q)` bei `m ≥ 1` (bei `m = 0` gilt die Ungleichung auch: `1 ≤ 1`); Quadratsumme per
  Induktion über die Familie mit dem Schritt `f(e + z) − f(e) ≥ min(z, s)²` für `f(e) = s e − P(e)` (`fq_step`).
  Das ist ein anderer Weg als das Austauschverfahren in B2, für dieselbe Aussage.
- Glied 8: je Orientierung `≤ s e − P(e) + e`, `C(n, 2)` Orientierungen (`card_orient`); wiederholte Zeilen über
  `glied3_dedup`, `glied3_holes`, `glied1` (`M' ≥ q^(n−2)`) und `glied3_holeRhs`.

35 Hilfssätze und -definitionen im Abschnitt vor Glied 4; sie machen keine Aussage über CA, die nicht in einem
Glied steht. Datei jetzt 1142 Zeilen (Grenze laut Protokoll 10: 10.000).

## Belege

- Commit `7701082` (Zweig `claude/project-thread-vvv4dt`). SHA-256: `B2Chain.lean` `e027d777…c547`,
  `B2Checks.lean` `4743cf27…0f89`, `Challenge.lean` `6dfc2c1f…3672`.
- Actions: Lauf 9 **grün**, Zweig `claude/project-thread-vvv4dt` @ `7701082`, frischer Checkout, 05:27:00–05:28:51 UTC,
  https://github.com/Justus42/open-conjecture-targets/actions/runs/46359653046 (Job 141651705348). Lean 4.35.0,
  Mathlib `v4.35.0`, Cache vom normalen Server. `sorry`-Warnungen: 5 in Challenge, 4 in B2Chain (Zeilen 1097, 1107,
  1115, 1122 = Glieder 9, 10, 11_e, 11_y), sonst keine. Axiome der Glieder 1 bis 8 im Log: nur `propext`,
  `Classical.choice`, `Quot.sound` (`lhsB2_eq`, `holeRhs_eq` ohne `Classical.choice`).
- Lokal (zählt nicht): wie R9-02. `lake build` 9053 Jobs, nur `sorry`-Warnungen (5 Challenge, 4 B2Chain).

## Bericht

**Ergebnis:** Glieder 4 bis 8 ohne `sorry`, Lochschranke (2) in Lean bewiesen; Rückfallregel greift nicht.
**Abweichungen:** keine Änderung an Aussagen; Glied 7 dritter Teil mit anderem Beweisweg als B2 (Induktion statt
Austausch); Zweigname von der Plattform vorgegeben. **Offen:** Glieder 9 bis 11, Verbindungen nach Prüfer E A7;
kein Prüfer hat die Beweise gesehen. **Empfehlung:** weiter mit Runde 11 nach Entscheidung von Justus.
