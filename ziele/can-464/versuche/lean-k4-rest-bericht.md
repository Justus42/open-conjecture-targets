# Lean K4-Rest: Schwelle 81, Korollar, Grenzwertform

Auftrag: `Justus42/covering-arrays-theory`, `docs/fernziel/AUFTRAG_LEAN_K4_REST.md` (06.12.2026, SHA-256
`06101d29…80a9`, `main @ c312109`), übergeben von Justus im Chat. Mathematik: `R1_ELEGANZ_CHATGPT.md` §3(b), §4
(SHA-256 `c18eab2e…86977`), Gegenlese `R1_ELEGANZ_GEGENLESE_CLAUDE.md`, `R1_EXPONENT_32_CHATGPT.md` §5.4,
`docs/manuskript/R1_K4_BEWEIS.tex` (SHA-256 `32267855…13f26`). Ausführung 06.12.2026, etwa 22:35–23:20 UTC, eine
Sitzung, ein Durchgang, keine Subagenten, keine Fremdmodell-Anfragen. Kein Prüfer; nichts hier setzt einen Status.

## Ergebnis

Alle drei Punkte sind in Lean ohne `sorry` bewiesen, in der Fassung des Auftrags: K4-fin `q³ < 9(N − q³)²` für
ungerades `q ≥ 81` (`k4FinBound81`), das Korollar `q^(2t−3) < 9(N − q^t)²` für `t ≥ 3`, ungerades `q ≥ 81`,
`k ≥ q + t − 1` (`k4Corollary`), und die wurzelfreie Grenzwertform (`k4LimitBound`). Actions-Lauf 35 grün,
Axiom-Gate grün (60 Zeilen), Axiome nur `propext`, `Classical.choice`, `Quot.sound`. Keine bestehende Aussage,
keine bestehende Datei, kein Workflow geändert.

## Dateien (alle neu)

| Datei | Inhalt | Zeilen | SHA-256 |
|---|---|---:|---|
| `lean/Can464/K4RestChallenge.lean` | Aussage-Datei, nur Mathlib-Import: `IsCoveringArray` (Text wie `Challenge.lean`), `K4FinBound81`, `K4Corollary`, `K4LimitBound` als `def … : Prop` | 70 | `803d82d6…f2b00` |
| `lean/Can464/K4RestChain.lean` | parametrisierte Kette `k4_param` (Budgets, `a_bound_param`, `g_bound_param`, `theta_d_le`), Instanz 81: `k4FinBound81` | 291 | `8bc0b2a7…c4bc45` |
| `lean/Can464/K4RestCorollary.lean` | Fasern (`fiberRows`, `fiberArray`, `fiber_isCA`, `card_eq_sum_fibers`), Summenschritt `sum_step`, `k4Corollary` | 199 | `77edde7e…0a29e` |
| `lean/Can464/K4RestLimit.lean` | `exists_eps` (Stetigkeit bei `ε = 0`), `k4LimitBound` | 130 | `d55829ef…d6286` |
| `lean/Can464/K4RestChecks.lean` | `Iff.rfl` gegen `Challenge`, Stufe A, Stufe B, K4; Bindungen; Bezüge; Kontrollen; `#print axioms` (12) | 159 | `4901b21b…b7fce` |
| `versuche/lean-k4-rest-lauf35-build.txt.gz` | volles `build.txt` von Lauf 35 (rekonstruiert, siehe Belege) | 115 entpackt | `e799f22b…f34ae` |

Alle `.lean`-Dateien zusammen 10 077 Zeilen; größte Datei weiterhin `B2Chain.lean` (1 410).

## Die Aussagen (wörtlich wie im Auftrag)

```lean
def K4FinBound81 : Prop :=
  ∀ (q N : ℕ), 81 ≤ q → Odd q →
    ∀ A : Fin N → Fin (q + 2) → Fin q, IsCoveringArray N 3 (q + 2) q A →
      (q : ℚ) ^ 3 < 9 * ((N : ℚ) - (q : ℚ) ^ 3) ^ 2

def K4Corollary : Prop :=
  ∀ (t q k N : ℕ), 3 ≤ t → 81 ≤ q → Odd q → q + t - 1 ≤ k →
    ∀ A : Fin N → Fin k → Fin q, IsCoveringArray N t k q A →
      (q : ℚ) ^ (2 * t - 3) < 9 * ((N : ℚ) - (q : ℚ) ^ t) ^ 2

def K4LimitBound : Prop :=
  ∀ x : ℚ, 0 < x → ∀ α γ : ℚ, 0 < α → 0 < γ →
    2000 / 729 * x ^ 4 < α ^ 4 → 5 / 3 * x ^ 2 < γ ^ 2 → α + γ < 1 →
      ∃ q₀ : ℕ, ∀ (q N : ℕ), q₀ ≤ q → Odd q →
        ∀ A : Fin N → Fin (q + 2) → Fin q, IsCoveringArray N 3 (q + 2) q A →
          x ^ 2 * (q : ℚ) ^ 3 < ((N : ℚ) - (q : ℚ) ^ 3) ^ 2
```

`t − 1`, `2t − 3` in `ℕ` (wegen `t ≥ 3` ohne Abschneiden), `N − q^t` in `ℚ`, wiederholte Zeilen erlaubt.

## Weg

- **Parametrisierung statt Kopie** (`k4_param`). Aus `K4Chain.lean` unverändert benutzt: `d_pos`, `budgets_pos`,
  `row_score` (§5.2, schon allgemein in `α, γ`), `average`; aus Stufe B `budgets`. Neu sind nur die uniformen
  Schranken mit freien Konstanten: aus `q + 2 ≤ c₁q`, `(q+2)(q+1) ≤ Dq²`, `A₀q² ≤ A_q`, `d² ≤ κq³`, `θ²κ ≤ q`
  folgen `θd ≤ q²`, `B_S ≤ c₁(1 + 1/θ)d`, `B_R ≤ (D/3)d`, `B_b ≤ (5D/6)d`, `C_b ≤ (5D/4)d/q` (`b = 2q/3`), und mit
  den rationalen Bedingungen `(Ca) 2(5D/6)³(D/3)κ² ≤ 9α⁴A₀³` (`a ≤ α`) und
  `(Cg) c₁(1 + 1/θ)((5D/4)κ + 3/(2θ)) ≤ 3γ²A₀` (`g ≤ γ`) und `α + γ < 1` der Widerspruch, also `κq³ < d²`.
- **Punkt 1**: Instanz `κ = 1/9`, `θ = 27` (`d/q² ≤ 1/27`), `c₁ = 83/81`, `D = 6806/6561`,
  `A₀ = 131200/531441`, `α = 9/20`, `γ = 54/100`. Das sind `s_n, r_n, p_n, t_n, A_n` aus §3(b) für `n = 81`;
  `(Ca)`, `(Cg)` mit `norm_num` exakt. Unabhängig in Python (`fractions`) nachgerechnet:
  `2p³r/(729A³) = 1945791161/47775744000 < (9/20)⁴`, `g² ≤ 1712207/5977800 < (54/100)²`, wie §3(b).
  Je-`q`-Fakten: `(q+2)(q+1) ≤ Dq²` über `245q² − 19683q − 13122 = (q − 81)(245q + 162)`;
  `A_q ≥ A₀q²` über `81(q−1) ≥ 80q`, `6561(q²−1) ≥ 6560q²`.
- **Punkt 2** (§4.1): `t = m + 3`; `Fin (m + (q+2))` per `Fin.castLE` in die `k` Spalten (statt Spalten zu
  streichen); die ersten `m` fest, die letzten `q + 2` Faserspalten. Für jedes Wort `z` ist die Faser
  (Zeilen über `Finset.equivFin` durchnummeriert) ein `CA(N_z; 3, q+2, q)` (`fiber_isCA`); `N = Σ_z N_z`
  (`card_eq_sum_fibers`, über `card_eq_sum_card_fiberwise`); Punkt 1 je Faser; `Δ_z ≥ 0` aus Stufe B
  (`excessD_nonneg`). Wurzelfreier Summenschritt (`sum_step`): `δ = min_z Δ_z`, `Σ_z Δ_z ≥ q^m δ ≥ 0`, also
  `9(Σ Δ_z)² ≥ q^{2m}·9δ² > q^{2m}q³ = q^{2t−3}`.
- **Punkt 3** (§5.4): `k4_param` mit `κ = x²` und Konstanten aus einem rationalen `ε ∈ (0, 1/2)`, gültig für
  `εq ≥ 1`: `c₁ = 1 + 2ε`, `D = 1 + 4ε`, `A₀ = (1 − 2ε)/4`, `θ = 1/ε`. Bei `ε = 0` werden `(Ca)`, `(Cg)` zu
  `(2000/729)x⁴ ≤ α⁴` und `(5/3)x² ≤ γ²` (Budgetquotienten `1, 1/3, 5/6, 5/4`, `A/q² → 1/4`); beide Seiten sind
  Polynome in `ε`, also gibt es wegen der strikten Annahmen ein `ε > 0` mit beiden (`exists_eps`: Stetigkeit,
  `𝓝[>] 0`, ohne explizite Formel für `ε`). Dann `q₀ = ⌈1/ε⌉ + ⌈x²/ε²⌉ + 3` (`θ²κ = x²/ε² ≤ q`).

## Stellen, an denen die Prosa für Lean präzisiert wurde

Keine ändert eine Aussage; keine ist eine Lücke.

1. `S₀ ≤ s_n d` benutzt wie in `K4Chain` `N ≥ q³` im Nenner, nicht `(1 + d/q³)`; §3(b) sagt „direkt aus `N ≥ q³`“.
2. `(Cg)` ist `g² ≤ γ²` in der Form `B_S(C_b + 3/2) ≤ 3γ²A`, mit `d·(d/q) ≤ κq²` und `d ≤ q²/θ`; bei
   `κ = 1/9`, `θ = 27`: `s(t/9 + 1/18) ≤ 3γ²A₀`, gleichwertig zu `(s/A)(1/54 + t/27) ≤ γ²` aus §3(b).
3. Korollar: Spalten werden nicht gestrichen, sondern `q + t − 1` Spalten eingebettet; gleichwertig.
4. Grenzwertform: statt `o(1)` ein Parameter `ε` mit expliziten Fehlertermen (`D ≤ 1 + 4ε` aus
   `3q + 2 ≤ 4εq²`, `A_q ≥ (1−2ε)q²/4` aus `2εq³ ≥ q² + q − 1`); die Teilfolgen-Überlegung von §5.4 entfällt,
   weil die Aussage für jedes zulässige `(x, α, γ)` direkt ein `q₀` liefert. `x > 0` wird im Beweis nicht gebraucht.
5. `exists_eps` beweist die Existenz von `ε` topologisch (Stetigkeit über `ℚ`), nicht durch eine Formel; `q₀` ist
   damit nicht explizit ausgerechnet.

## Kontrollen

- **Bindung** (`K4RestChecks`): `example : K4FinBound81 := k4FinBound81`, ebenso `K4Corollary`, `K4LimitBound`;
  `Iff.rfl` für `IsCoveringArray` gegen `Challenge.lean`, Stufe A, Stufe B und `K4Challenge.lean`.
- **Bezüge**: `k4FinBound_of_81` (81 ⇒ bestehendes `K4FinBound` ab 101); `k4FinBound81_of_corollary` (Korollar bei
  `t = 3`, `k = q + 2` gibt Punkt 1); `k4FinBound_via_param` (`k4_param` mit den Konstanten aus `K4Chain`,
  `θ = 30`, `γ = 53/100`, gibt `K4FinBound` erneut: Kontrolle der Parametrisierung).
- **Positivkontrolle** (bekannter Fall): `no_index_one_array`: kein `OA(q³; 3, q+2, q)` für ungerades `q ≥ 81`;
  `no_index_one_array_t`: kein `OA(q^t; t, k, q)` für `k ≥ q + t − 1`, ungerades `q ≥ 81` (bekannt: Bush 1952,
  Original ungelesen).
- **Nicht-Leerheit**: `nonvacuous_81`: Annahmen bei `q = 81`, `t = 4`, `k = 84` außer CA, dazu je ein
  existierendes Array (alle Wörter, `exists_ca`) mit `CA(N; 3, 83, 81)` und `CA(N; 4, 84, 81)`, für das Punkt 1
  bzw. 2 die Ungleichung liefert. `limit_hyps`: Annahmen von Punkt 3 bei `x = 3/8`, `α = γ = 49/100` (`norm_num`);
  `nonvacuous_limit`: dafür ein ungerades `q = 2q₀ + 1 ≥ q₀` und ein existierendes Array, für das Punkt 3 greift.
- **Gegenprobe lokal** (temporäre Datei, nicht committet, danach gelöscht):
  (a) Punkt 1 mit `γ = 55/100`, also `α + γ = 1`: scheitert an der Annahme `α + γ < 1` von `k4_param`
  (`norm_num`, „unsolved goals“); (b) Punkt 1 mit den 101-Konstanten `9/20`, `53/100` bei Schwelle 81: scheitert an
  `(Cg)` (`norm_num`, „unsolved goals“; `g² = 0,2864 > 0,53² = 0,2809`); (c) Punkt 3 mit `(5/3)x² ≤ γ²` statt `<`:
  der Schritt `f₂(0) > 0` in `exists_eps` scheitert (`linarith failed`).

## Belege

- Commits auf `claude/lean-k4-rest-p4x42w`: `30b7d8b` (Aussage-Datei), `9438bec` (Kette, Punkt 1), `c3e2bc6`
  (Korollar), `4b21e9d` (Grenzwert), `e450610` (Checks; Stand von Lauf 35), danach nur Bericht/Status/Log.
- Actions-Lauf 35 auf `e450610`, `can-464-lean.yml`, `workflow_dispatch`, alle Schritte grün:
  https://github.com/Justus42/open-conjecture-targets/actions/runs/47714264538 (Job 146286758234).
  Axiom-Gate: „axiom gate: OK, 60 lines checked“; „sorry in Challenge.lean: 4“ (die alten Aussagen); B2-Bindung
  „OK: 6 statements“, B3 „OK: 5“.
- **Build-Log** `versuche/lean-k4-rest-lauf35-build.txt.gz`: Artefakt `build-txt` (id 16014423508) nicht ladbar
  (Blob-Host `productionresultssa8.blob.core.windows.net` gesperrt, wie in LEAN-AXIOM-GATE). Rekonstruiert aus dem
  Job-Log (`GET /repos/…/actions/jobs/146286758234/logs`), Schritt „Build“, Zeilen 278–392, Zeitstempel entfernt.
  Nicht bytegleich mit dem Artefakt nachgewiesen. Entpackt 115 Zeilen, SHA-256
  `83e2128056cb9ab9114c3ba4f262518e16e038f9549c1e62151911988bffb806`; `.gz` (`gzip -n -9`) SHA-256
  `e799f22b26d9f9247ca66ac6eb7a476e67e3ae821c33bd7eb7e787f0a5ae34ae`. Das Gate-Skript des Workflows, lokal auf die
  Rekonstruktion angewandt: „axiom gate: OK, 60 lines checked“.
- Lokal: Lean 4.35.0 aus GitHub-Release `lean-4.35.0-linux.zip`, SHA-256
  `c8531faaa4a93d5a4dae0c742cbc1bd42a2993594d02f93a9d629ebf299fb2c8` (Lean-Server gesperrt); Mathlib-Cache über
  `lake exe cache get` mit `MATHLIB_CACHE_DEBUG_USE_LEGACY=1` (`lakecache.blob.core.windows.net`), weil
  `cache.mathlib.org` gesperrt ist (Proxy 403). Voller `lake build` ohne Fehler, keine Warnungen aus den neuen Dateien.
- Kein `sorry`, kein `native_decide`, kein `maxHeartbeats` in den neuen Dateien (`grep`).

## Abweichungen und eigene Fehler

- Zweigname `claude/lean-k4-rest-p4x42w` von der Plattform vorgegeben, nicht `can-464/…` (CLAUDE.md Nr. 4).
- Der Auftrag nennt `K3Fin…`, `K3Coupling…` als Grundlage; `K4RestChain` importiert zusätzlich `K3LimitChain`
  (`N_ge`, `choose_two_eq`, `choose_three_eq`), wie schon `K4Chain`.
- Der Workflow bindet die neuen Aussagen nicht selbst; Ersatz über `K4RestChecks.lean` (im Build, Axiom-Gate liest
  dessen 12 Zeilen). Eine falsche Bindung macht den Build rot.
- `build.txt` nur rekonstruiert (Blob-Host gesperrt).
- Die optionale ℝ-Fassung mit `Real.sqrt` und `x < c*` ist nicht gebaut.
- Eigene Fehler: mehrere Bauversuche mit Typfehlern (mehrdeutige Namen `rowS`/`rowHb` durch `open K4`, `rw` mit
  abhängigem Typ, `dite`-Umformung); alle vor dem ersten Commit der jeweiligen Datei behoben. Der erste
  `lake exe cache get` ohne Legacy-Schalter hing am gesperrten Host und wurde abgebrochen.

## Offen

- Kein Prüfer nach Protokoll 5. Für eine Prüfung genügen `K4RestChallenge.lean` und die Kette A → B → K4 → K4Rest.
- Dass `K4LimitBound` gleichwertig zu `liminf Δ_q/q^{3/2} ≥ [(2000/729)^{1/4} + √(5/3)]^{−1}` ist (zu jedem
  `x < c*` gibt es rationale `α, γ` mit den drei Annahmen), ist Herleitung, nicht in Lean.
- `q₀` in Punkt 3 nicht explizit; Schwelle 81 nicht als minimal behauptet.
- Neuheit ungeklärt; kein Wort dazu nach außen.

## Empfehlung

Weiter mit der Abnahme. Damit ist K4 (Schwelle 81, Korollar, Grenzwertform) in Lean ohne die optionale ℝ-Fassung
vollständig.

## HANDOVER

```text
branch: claude/lean-k4-rest-p4x42w (open-conjecture-targets), PR gegen main, Merge durch Justus
commit: e450610 (Lean-Stand Lauf 35); Bericht/Status/Log im folgenden Commit
target: AUFTRAG_LEAN_K4_REST (covering-arrays-theory main @ c312109), R1 K4 vollständig in Lean
live_record: keiner (kein Tabellenwert, keine Meldung)
run_log_last3 (covering-arrays-theory docs/RUN_LOG.md): UEBERGANG-TQ-AUSDUENNEN | UEBERGANG-TQ-KERN | R1-TABELLE
run_log_neu (Vorschlag, nicht eingetragen): 2026-12-06 | LEAN-K4-REST | Lean, Lauf 35 grün, Gate 60 Zeilen
gate_status: Axiom-Gate OK (60 Zeilen, nur propext/Classical.choice/Quot.sound); Lauf 35 alle Schritte grün
files: 6 neu (lean/Can464/K4Rest{Challenge,Chain,Corollary,Limit,Checks}.lean,
  versuche/lean-k4-rest-lauf35-build.txt.gz) + Bericht / 1 geaendert (ziele/can-464/STATUS.md) /
  geschuetzte Pfade: leer (keine bestehende Aussage, kein Workflow)
deviations: build.txt aus Job-Log rekonstruiert (Blob-Host gesperrt); Zweigname von Plattform;
  Import K3LimitChain; ℝ-Fassung nicht gebaut; Budget 1 Sitzung ca. 45 min, 1 Actions-Lauf (35), 0 Subagenten
unverified: Gleichwertigkeit K4LimitBound <-> liminf-Form (Herleitung); Bush 1952 (Original ungelesen);
  kein Prüfer nach Protokoll 5
repro: cd ziele/can-464/lean && lake exe cache get && lake build
  -> "Build completed successfully"; build.txt Lauf 35 (rekonstr.) SHA-256 83e21280…bb806,
  .gz e799f22b…f34ae; K4RestChallenge.lean SHA-256 803d82d6…f2b00
decision_question:
  A) Abnahme wie geliefert: Formel q^3 < 9(N-q^3)^2 ab q>=81; Korollar q^(2t-3) < 9(N-q^t)^2;
     Vorhersage: Prüfer bestätigt Bindung und Axiome; Tabellenwert: keiner
  B) zusätzlich ℝ-Fassung mit Real.sqrt, x < c* ~ 0,38790: Formel liminf Δ/q^(3/2) >= c*;
     Vorhersage: Folgeauftrag; Tabellenwert: keiner
  C) Manuskript-Satz auf q>=81 umstellen: Formel wie A; Vorhersage: R1-TABELLE deckt 81..99 ohnehin;
     Tabellenwert: unverändert
```
