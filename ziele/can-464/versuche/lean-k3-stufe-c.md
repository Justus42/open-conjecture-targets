# Lean K3, Stufe C: K3 als polynomiale Grenzwertaussage (Fassung (c))

Auftrag: `Justus42/covering-arrays-theory`, `docs/fernziel/AUFTRAG_LEAN_K3_STUFE_C.md` (06.12.2026),
Mathematik `K3_POLYNOM_CHATGPT.md` §3 mit Gegenlese `K3_POLYNOM_GEGENLESE_CLAUDE.md` (Urteil B).
Übergeben von Justus im Chat. Ausführung 06.12.2026, etwa 19:13–19:35 UTC, eine Sitzung, Runde 1 von
höchstens 2, keine Subagenten, keine Fremdmodell-Anfragen. Aufgebaut auf Stufe B (`K3FinBound`,
PR #67). Kein Prüfer; nichts hier setzt einen Status.

## Ergebnis

Fassung (c) von K3 ist in Lean ohne `sorry` bewiesen (`K3LimitChain.k3Bound : K3Bound`): Für jedes
rationale `c < 9/4` gibt es `q₀`, so dass für jedes ungerade `q ≥ q₀` und jedes `CA(N; 3, q+2, q)`
(wiederholte Zeilen erlaubt) `c·q⁷ ≤ (N − q³)⁵` gilt. Axiome nur `propext`, `Classical.choice`,
`Quot.sound`; Actions-Lauf 30 grün. Kein Schritt trägt nicht; keine bestehende Aussage geändert.
Die optionale `liminf`-Form (K3_POLYNOM §4) ist nicht gebaut.

## Dateien

| Datei | Inhalt | Zeilen | SHA-256 |
|---|---|---:|---|
| `lean/Can464/K3LimitChallenge.lean` | Aussage-Datei, nur Mathlib-Import: `IsCoveringArray` (Text wie `Challenge.lean`), `K3Bound` als `def … : Prop` | 47 | `523fed3a…2f8b` |
| `lean/Can464/K3LimitChain.lean` | Binomialkoeffizienten als Polynome, `param_bound` (3.1), Abschätzungen (3.3), (3.5), (3.6), (3.8), (3.9), `final_step` (§3.4), `core`, `k3Bound` | 509 | `ce3cd6fe…a4d5` |
| `lean/Can464/K3LimitChecks.lean` | `Iff.rfl` gegen `Challenge.lean` und Stufe B, Bindung, Nicht-Leerheit, Positivkontrolle, `#print axioms` | 64 | `da3a3caf…c828` |

Alle `.lean`-Dateien im Repo zusammen 8 539 Zeilen; größte Datei weiterhin `B2Chain.lean` (1 410).

## Die Aussage

```lean
def K3Bound : Prop :=
  ∀ c : ℚ, c < 9 / 4 → ∃ q₀ : ℕ, ∀ q : ℕ, q₀ ≤ q → Odd q →
    ∀ (N : ℕ) (A : Fin N → Fin (q + 2) → Fin q), IsCoveringArray N 3 (q + 2) q A →
      c * (q : ℚ) ^ 7 ≤ ((N : ℚ) - (q : ℚ) ^ 3) ^ 5
```

Wörtlich die Fassung (c) aus dem Auftrag; `N − q³` in `ℚ`. Der Name ist `K3Bound`, nicht `K3Limit`,
weil der Namensraum schon `K3Limit` heißt (Linter-Warnung bei doppeltem Namen).

## Weg (K3_POLYNOM §3)

- `c ≤ 0`: `q₀ = 3`, `d ≥ 0` (Stufe B, `excessD_nonneg`).
- `0 < c < 9/4`: `λ = 1 − 4c/9`, natürliche `M > 36/λ`, `β > 12/λ` (`exists_nat_gt`), `ε = 1/M`,
  `b = βq`, `η = λ/216`, `Y = ηq²`, `E = 16(1+β)³`, `F = 9ε⁴η³`.
- `q₀ = max(n₁, n₂, n₃, 3)` mit `n₁ ≥ 5/η`, `n₂ ≥ 3(2M)⁵/η⁵`, `n₃ ≥ 3⁴E⁵/F⁵` (`exists_nat_ge`).
- Für ungerades `q ≥ q₀` und ein CA mit `d⁵ < c q⁷` (Widerspruchsannahme): `d⁵ ≤ 3q⁷`, `d ≤ q²`;
  (3.3) `B_S ≤ 4d`, `B_R ≤ d`, `B_b ≤ 2(1+β)d`; (3.5) `C_b ≤ (1+1/β)(1+η)d/(2q)`; (3.6)
  `A_q ≥ (1/4 − η)q²`; (3.8) `B_S/(2ε) ≤ 2Md ≤ ηq²`; (3.9) `2B_b³B_R ≤ Ed⁴ ≤ Fq⁶ = 9ε⁴Y³`;
  (3.10) `L ≥ (1/4 − 3η)q² > 0`. `K3FinBound` gibt `9(1−3ε)³L² ≤ 2d²C_b³`, daraus (§3.4)
  `36(1−3ε)³(1/4−3η)² q⁷ ≤ P³d⁵` mit `P = (1+1/β)(1+η)`. Zusammen mit `d⁵ < c q⁷` und
  `c P³ < 36(1−3ε)³(1/4−3η)²` (`param_bound`, das ist `K > c`) ein Widerspruch.

## Stellen, an denen die Prosa für Lean präzisiert wurde

Keine ändert die Aussage; keine ist eine Lücke.

1. **`K > c` (3.1)**: Lean bildet `K` nicht als Bruch, sondern zeigt
   `c·P³ < 36(1 − 3/M)³(1/4 − 3η)²`. Statt `(1+x)^{−3} ≥ 1 − 3x` steht `(1+x)³(1 − 3x) ≤ 1`; statt
   `∏(1 − a_i) ≥ 1 − Σ a_i` dreimal `xy ≥ x + y − 1` für `x, y ≤ 1`. Mit `Q = (1 − 3/β)(1 − 3η)`:
   `P³Q ≤ 1` und `(1 − 3/M)³(1 − 12η)²·Q ≥ 1 − 9/M − 3/β − 27η > 1 − λ`. Gleiche Schranke wie die Prosa.
2. **Bedingungen an `q₀` (3.7)**: Lean verlangt die stärkeren linearen Bedingungen
   `η⁵ q ≥ 3(2M)⁵` und `F⁵ q ≥ 3⁴E⁵` (statt mit `q³` bzw. `q²`) und benutzt `q ≤ q³`, `q ≤ q²`.
   Das vergrößert `q₀`, vereinfacht die Monotonie in `q`; der Satz verlangt nur Existenz.
3. **`d > 0` wird nicht gebraucht.** Die Prosa leitet `d > 0` aus (4.1) ab; Lean braucht nur `d ≥ 0`.
4. **Nicht strikt**: Aus (3.2) wird `d⁵ ≤ 3q⁷` und `d ≤ q²` (Prosa `d < q²`) benutzt; (3.8) als `≤`.
   Der Widerspruch kommt allein aus der strikten Annahme `d⁵ < c q⁷` am Ende.
5. **(3.3) `B_S ≤ 4d`**: benutzt `q² + d ≤ 2q²` (aus `d ≤ q²`), `N ≥ q³` und `(q+2)·2q² ≤ 4q³`
   (`q ≥ 2`); die Prosa schreibt `2(1 + 2/q)d`.
6. **(3.6)**: direkt aus `ηq ≥ 5` (`4ηq³ + 1 ≥ q² + q`), ohne den Zwischenschritt
   `A_q/q² ≥ 1/4 − 1/(2q)`.
7. **(3.5)**: `q/b = 1/β` braucht `q ≠ 0`; der Kern ist `q(q+1)(q+2) ≤ (1+η)N` aus `ηq ≥ 5`.
8. **Binomialkoeffizienten**: `C(q+2, 2) = (q+2)(q+1)/2`, `C(q+2, 3) = (q+2)(q+1)q/6` in `ℚ` als eigene
   Lemmata (über `Nat.add_one_mul_choose_eq`).
9. **`M`, `β`** sind natürliche Zahlen (Prosa: ganze Zahlen); `M > 36`, `β > 12` folgen aus `λ < 1`.

## Kontrollen

- **Positivkontrolle** (`K3LimitChecks.no_index_one_array_eventually`, in Lean): aus `k3Bound` mit
  `c = 1` folgt, dass es für alle großen ungeraden `q` kein `CA(q³; 3, q+2, q)` gibt (bekannt: Bush
  1952, für alle ungeraden `q ≥ 3`; Stufe B liefert es schon für alle).
- **Nicht-Leerheit** (`hypothesis_satisfiable`): für jedes `q ≥ 1` gibt es ein Array, das die Annahme
  erfüllt (Array aller Wörter, aus Stufe A).
- **Bindung**: `example : K3Bound := k3Bound`. Gegenprobe lokal:
  `example : K3Bound := K3Fin.k3FinBound` bricht mit „Type mismatch“.
- **Wortgleichheit**: `Iff.rfl` für `IsCoveringArray` gegen `Challenge.lean` und gegen
  `K3FinChallenge.lean`.
- **Wo `q` ungerade gebraucht wird**: nur über `K3FinBound` (dort über (4.1)).

## Belege

- Commits `78b942c` (Aussage-Datei), `0ec4172` (Beweis, Checks).
- Actions-Lauf 30 auf `0ec4172`, Workflow `can-464-lean.yml`, `workflow_dispatch`:
  https://github.com/Justus42/open-conjecture-targets/actions/runs/47691251245.
  Auszug: `versuche/lean-k3-stufe-c-lauf30.txt`.
- Axiome (Build-Log, `K3LimitChecks.lean`): `k3Bound`, `no_index_one_array_eventually` je
  `[propext, Classical.choice, Quot.sound]`.
- Lokal: Lean 4.35.0 (GitHub-Release, SHA-256 `c8531faa…b2c8`), voller `lake build` ohne Fehler; keine
  Warnungen aus den neuen Dateien.

## Abweichungen und eigene Fehler

- Zweigname `claude/keen-fermat-9xgk23` von der Plattform vorgegeben; nach dem Merge von PR #67 neu
  auf `main` gesetzt.
- Der Workflow bindet die neue Aussage nicht selbst; Ersatz wie in Stufen A, B über die Checks-Datei.
  Eine fremde Axiomquelle stünde im Log, würde den Lauf aber nicht rot machen.
- Eigener Fehler: der erste Entwurf von `k3Bound` als ein einziger Beweis lief in das
  Heartbeat-Limit; aufgeteilt in Einzellemmata (`core`, `budgetS_le` usw.), ohne `maxHeartbeats` zu
  erhöhen.
- Die Datei-Präfixe `K3Limit…` wie verlangt; der Satzname ist `K3Bound` (siehe oben).

## Offen

- Kein Prüfer nach Protokoll 5. Für eine Prüfung genügen `K3LimitChallenge.lean`, die Aussage (c) und
  die Kette A → B → C (`K3CouplingChallenge`, `K3FinChallenge`, `K3LimitChallenge`).
- `liminf`-Form (K3_POLYNOM §4) nicht in Lean (optional laut Auftrag).
- Neuheit von K3 ungeklärt; kein Wort dazu nach außen.

## Empfehlung

Weiter mit der Abnahme. Im Lean-Teil von K3 ist nach Stufe C nichts offen außer der optionalen
`liminf`-Form.
