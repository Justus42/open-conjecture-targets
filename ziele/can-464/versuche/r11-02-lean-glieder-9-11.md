# R11-02 Glieder 9 bis 11 (Symbolschnitt) in Lean (Stufe 3, Runde 11)

- **Datum:** 30.11.2026, 07:07–07:20 UTC (Beweise), Actions-Lauf siehe unten.
- **Auftrag:** Entscheidung Justus 30.11.2026 (nach PR #38), Punkt 1: Glieder 9 bis 11 ohne `sorry`.
- **Ergebnis:** Die 4 Sätze zu Gliedern 9 bis 11 sind ohne `sorry` bewiesen. Damit ist `B2Chain.lean` ganz ohne `sorry`,
  und `b2_bound_of_glieder` (gleiche Aussage wie `b2_bound`) ist bewiesen. Keine Aussage geändert, `Challenge.lean`
  unverändert (SHA-256 `6dfc2c1f…3672`). Offen: die 5 Sätze in `Challenge.lean` (Runde 12).

## Bewiesene Sätze

| Glied | Satz | Beweisweg |
|---|---|---|
| 9 | `glied9` | Tupel auf `t − 1` Restspalten plus `α` in `c` ist ein `t`-Tupel des ganzen Arrays; sein Zeuge liegt im Schnitt. `M ≥ q^(t−1)` aus `glied1` am Schnitt. Seltenstes `α`: `q·M ≤ N`. |
| 10 | `glied10` | Belastung wie B2, aber ohne Umordnung: Für jede Projektion `T_j` eine Menge `X_j` belasteter Indizes, jeder mit einem unbelasteten Partner gleichen `T_j`-Tupels (Schnittzeile oder kleinster Index desselben Lochworts). Dann `|X_j| ≤ N − q^t`, weil alle `q^t` Tupel schon außerhalb von `X_j` vorkommen (`card_charged`). Unbelastet bleibt je Lochwort höchstens ein Index. |
| 11 | `glied11_e`, `glied11_y` | (S) mit (2) aus `glied8` am Schnitt, umgeformt mit `q^t = q·q^(t−1)`; dann `G` monoton (`gfun_mono`, aus Glied 2) und `e ≤ y`. |

**Abweichung im Beweisweg (Glied 10):** B2 ordnet die Zeilen um (Schnittzeilen zuerst) und zählt erste Vorkommen. Der
Lean-Beweis braucht keine Umordnung; er zeigt direkt, dass jede Belastungsmenge höchstens `N − q^t` Indizes hat. Das ist
der Hinweis A1 von Prüfer E, anders gelöst. Die Aussage ist unverändert.

Neue Hilfssätze (vor Glied 9): `cutRows_iff`, `exists_cut_index`, `cut_apply`, `dist_le_one_iff`, `mem_holes_cut`,
`Tj`, `card_Tj`, `agree_iff`, `card_charged`, `gfun_mono`. Datei jetzt 1410 Zeilen.

## Belege

- Commits `bb4f814`, `63ece96` (nur Kopfkommentar). SHA-256: `B2Chain.lean` `0281e960…d611`, `Challenge.lean` `6dfc2c1f…3672`.
- Actions: Lauf 10 **grün**, Zweig `claude/project-thread-vvv4dt` @ `63ece96`, frischer Checkout, 07:20:14–07:22:05 UTC,
  https://github.com/Justus42/open-conjecture-targets/actions/runs/46372932927 (Job 141693747432). `sorry`-Warnungen nur
  noch 5 in Challenge, keine in B2Chain. Axiome von `glied9` bis `glied11_y` und `b2_bound_of_glieder`: nur `propext`,
  `Classical.choice`, `Quot.sound`.
- Lokal (zählt nicht): wie R9-02. Neu eingerichtet nach Neustart der Umgebung; `lake env` hing an der Netzprüfung,
  deshalb lokal `lean` mit festem `LEAN_PATH`.

## Bericht

**Ergebnis:** Glieder 9 bis 11 ohne `sorry`; Gerüst B2 vollständig bewiesen. **Abweichungen:** Glied 10 mit anderem
Beweisweg (ohne Umordnung). **Offen:** Verbindung zur Aussage-Datei (Runde 12). **Empfehlung:** weiter mit Runde 12,
wenn der Lauf grün ist.
