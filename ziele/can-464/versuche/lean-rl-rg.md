# Lean RL/RG: Labels (RL1, RL2) und Klassengrenze (RG)

Auftrag: `Justus42/covering-arrays-theory`, `docs/fernziel/AUFTRAG_LEAN_RL_RG.md` (06.12.2026),
übergeben von Justus im Chat. Ausführung 06.12.2026, etwa 15:35–16:15 UTC, eine Sitzung, keine
Subagenten, keine Fremdmodell-Anfragen. Kein Prüfer; nichts hier setzt einen Status.

## Ergebnis

(RL1), (RL2) und (RG) sind in Lean ohne `sorry` bewiesen; Axiome nur `propext`, `Classical.choice`,
`Quot.sound`; Actions-Lauf 26 grün. Keine bestehende Aussage geändert, keine Aussage des Auftrags als
falsch formuliert erkannt.

## Dateien

| Datei | Inhalt | SHA-256 (Stand Lauf 26) |
|---|---|---|
| `lean/Can464/RankLabelChallenge.lean` | Aussage-Datei: `IsCoveringArray` (Text wie `Challenge.lean`), `LabelCover` (RL1), `LabelSize` (RL2), `ClassBound` (RG), je `def … : Prop`, nur Mathlib-Import | `46fbc1bf…9ca882` |
| `lean/Can464/RankLabelChain.lean` | Beweise `labelCover`, `labelSize`, `classBound` | `f97cf176…d7be73` |
| `lean/Can464/RankLabelChecks.lean` | Bindung (`example : LabelCover.{0} := labelCover` usw.), `Iff.rfl` zur Definition aus `Challenge.lean`, Nicht-Leerheit der Aufzählung, `#print axioms` ins Build-Log | `6889744d…20e8de` |

## Aussagen (Form)

Gemeinsamer Rahmen wie im Auftrag: `K` endlicher Körper, `Fintype.card K = s`, `s + 1 ≤ q`,
`rep : Fin q → K²`, `rep a ≠ 0`, auf die Geraden: `∀ v ≠ 0, ∃ a c, c ≠ 0 ∧ rep a = c • v`; `r ≥ 1`,
Spalten `Fin (t + r)`, Ziel `Fin (t + 2r − 1) → K`, `T` beliebig.

- (RL1) Aufzählungsform: jedes `A : Fin N → Fin (t + r) → Fin q` mit `Set.range A = A_T`
  (Wiederholungen erlaubt) ist ein `CA(N; t, t + r, q)` nach `Challenge.lean`. Dass es solche `A`
  gibt, zeigt `exists_listing` (ohne Wiederholung, `N = |A_T|`), in der Checks-Datei gebunden.
- (RL2) in `ℕ` ohne Division, wie (L2) von `R3OrderChallenge.lean`, nur mit `s + 1 ≤ q` und `rep`.
- (RG) in `ℕ`: `q^t + (q − 1) · q^(t−2) ≤ Nat.card {a // ¬ LinearIndependent …}`, für jedes `T`.

## Weg

- (RL1) `cover`: `ra1` mit `u i = rep (g i)`; auf freien Stellen ein Label `a i` mit
  `rep (a i) = c i • u' i` (Surjektivität), auf `F` das vorgegebene Label (`c i = 1`);
  `linearIndependent_rep_iff`. `n` und `D` sind Variablen mit `n = t + r`, `D = t + 2r − 1`, damit
  derselbe Satz in (RG) für `t − 2`, `r + 1` gilt.
- (RL2) `ra2_general` mit `Q = Fin q`; Aufzählung `Fin (Nat.card A_T) ≃ A_T` (`Finite.equivFin`),
  Überdeckung aus (RL1).
- (RG) wie IDEEN_FABLE §3.2 (a), (b) mit `j = 0`: `B` = abhängige Wörter auf den Spalten
  `1, …, n − 1`; nach (RL1) mit `t − 2`, `r + 1`, gleichem `D` ist `|B| ≥ q^(t−2)`. `U = {a | tail a ∈ B}`
  liegt in `A_T` (Teilfamilie einer unabhängigen Familie ist unabhängig), `|U| = q |B|`
  (`Fin.cons`). Auf `F = {1, …, t}` (`F ∌ 0`) nimmt `U` höchstens `|B|` Werte an, `A_T` alle `q^t`;
  also `q^t ≤ |B| + |A_T ∖ U|` und `|A_T| ≥ q^t + (q − 1)|B|`. Das ist die Zellzählung der Quelle in
  anderer Form (Bild statt Zellen).

## Belege

- Commits `6da4ef6` (Aussage-Datei), `272f20f` (RL1), `3ddcb7c` (RL2), `4b20900` (RG),
  `8a660cf` (Checks-Datei).
- Actions-Lauf 26 auf `8a660cf`, frischer Checkout, alle Schritte grün:
  https://github.com/Justus42/open-conjecture-targets/actions/runs/47670114320.
  Auszug: `versuche/lean-rl-rg-lauf26.txt`.
- Axiome (Build-Log, `RankLabelChecks.lean`): `labelCover`, `labelSize`, `classBound` je
  `[propext, Classical.choice, Quot.sound]`.
- Negativkontrolle der Checks-Datei (lokal): `example : ClassBound.{0} := labelCover` bricht den Build
  mit „Type mismatch“.
- Lokal: Lean 4.35.0 aus GitHub-Release `lean-4.35.0-linux.zip`, SHA-256 `c8531faa…b2c8` (wie beim
  Vorgänger); Mathlib-Cache über `lake exe cache get` mit `MATHLIB_CACHE_DEBUG_USE_LEGACY=1`
  (`lakecache.blob.core.windows.net`), weil der Lean-Server (elan-Download) gesperrt ist.

## Abweichungen und eigene Fehler

- Zweigname `claude/jolly-maxwell-ini2mz` von der Plattform vorgegeben, nicht `can-464/…`.
- Der Workflow (außerhalb des Zielordners) bindet die neuen Aussagen nicht und prüft ihre Axiome
  nicht. Ersatz wie beim Vorgänger: `RankLabelChecks.lean` wird von `lake build` gebaut; falsche
  Bindung bricht den Build, die Axiomliste steht im Log. Eine fremde Achse würde den Lauf **nicht**
  rot machen; sie wäre nur im Log sichtbar.
- Universenpolymorph für `K : Type u`; gebunden ist Universum 0.
- `s + 1 ≤ q` steht als Annahme im Rahmen, folgt aber schon aus der Surjektivität auf die `s + 1`
  Geraden; in den Beweisen wird nur `0 < q` daraus benutzt.
- (RL2) ist eine reine Existenzaussage, wie im Auftrag; dass das Array eine Aufzählung von `A_T`
  für ein `T` ist, steht im Beweis, nicht in der Aussage.
- (RG) zeigt nur (a) und (b) der Quelle, nicht (c) (nicht beauftragt).

## Offen

- Kein Prüfer nach Protokoll 5. Abnahme laut Auftrag durch Claude (Opus).

## Empfehlung

Weiter mit der Abnahme; im Lean-Teil nichts offen.
