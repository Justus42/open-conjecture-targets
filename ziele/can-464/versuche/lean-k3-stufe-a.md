# Lean K3, Stufe A: Paritätslemma und Kopplungsungleichung (4.1)

Auftrag: `Justus42/covering-arrays-theory`, `docs/fernziel/AUFTRAG_LEAN_K3_STUFE_A.md` (06.12.2026),
dazu `K3_LEAN_MACHBARKEIT.md` (Fassung (a), Glieder 0–6), übergeben von Justus im Chat. Ausführung
06.12.2026, etwa 16:05–16:55 UTC, eine Sitzung, Runde 1 von höchstens 3, keine Subagenten, keine
Fremdmodell-Anfragen. Kein Prüfer; nichts hier setzt einen Status.

## Ergebnis

Paritätslemma (abstrakt), Identität (2.4) und Kopplungsungleichung (4.1) in der Form
`4q·H(r) + 2q·S(r) ≥ (q − 1)(q² − 1)` sind in Lean ohne `sorry` bewiesen; Axiome nur `propext`,
`Classical.choice`, `Quot.sound`; Actions-Lauf 27 grün. Keine Aussage als falsch und keine Stelle der
Prosa als lückenhaft erkannt; keine bestehende Aussage geändert.

## Vorab: Zeilengrenze Protokoll §10

Frage des Auftrags: Gilt „höchstens 10.000 Zeilen“ für das ganze Repo? **Nein, je Datei, aber für
jede Datei im Repo.** Quelle: `PalomarRegistry/PalomarPolicy`, `CONTRIBUTING.md` (Zweig `main`,
gelesen 06.12.2026 über raw.githubusercontent.com, SHA-256 der Datei `652aac17…c77a`; Commit-Kennung
nicht abrufbar, die GitHub-API dieses Repos ist für die Sitzung gesperrt), Abschnitt „Lean source
requirements“: „Every regular `.lean` source file in the submitted repository must use Lean's module
system and contain at most **10,000 physical lines**“, weiter unten „this per-file limit“ und „Split
oversized files into smaller modules“. Protokoll §10 gibt das verkürzt wieder; ich ändere es nicht.

Stand: größte Datei `B2Chain.lean` mit 1 410 Zeilen; alle `.lean`-Dateien im Repo zusammen 6 501
Zeilen (vorher 5 495, neu 1 006). Selbst bei Lesart „Summe“ bleibt Stufe A darunter. Für die Stufen
B und C (Schätzung der Machbarkeit 1 500–2 400 Zeilen) gilt: als Summe gelesen würde es knapp, je
Datei nicht.

## Dateien

| Datei | Inhalt | Zeilen | SHA-256 (Stand Lauf 27) |
|---|---|---:|---|
| `lean/Can464/K3CouplingChallenge.lean` | Aussage-Datei: `IsCoveringArray` (Text wie `Challenge.lean`), Begriffe aus §2 und §3, `RowTripleIdentity` (2.4), `ParityLemma`, `CouplingBound` (4.1), je `def … : Prop`, nur Mathlib-Import | 138 | `9d4dbd60…e3c2d` |
| `lean/Can464/K3CouplingParity.lean` | Glied 4: `parityLemma` | 334 | `e898eb6a…d670` |
| `lean/Can464/K3CouplingChain.lean` | Glieder 1, 2, 5, 6: `rowTripleIdentity`, Zählungen aus Stärke 3, Symbolschnitt als Paarüberdeckung, `couplingBound` | 422 | `a709a3d2…e15b` |
| `lean/Can464/K3CouplingChecks.lean` | Bindung, `Iff.rfl` zu `Challenge.lean`, Negativkontrollen `q = 2`, Nicht-Leerheit, `#print axioms` ins Build-Log | 112 | `e09a68b6…6846` |

## Definitionen: Lean gegen Prosa (R1_KOPPLUNG §2, §3)

| Prosa | Lean (`K3CouplingChallenge.lean`) | Bemerkung |
|---|---|---|
| Zeilen indiziert, Wiederholung erlaubt | `A : Fin N → Fin k → Fin q`, alle Zählungen über Zeilenindizes | wie `Challenge.lean` |
| `n_J(u)`, `m_J(r) = n_J(r|_J) − 1` | `agreeCount A J r` = Zahl der `s` mit `A s i = A r i` für alle `i ∈ J`; `tripleExcess A J r = agreeCount − 1` (ℤ) | `n_J` nur an der Stelle `u = r|_J` gebraucht |
| `e_i(a) = n_i(a) − q²` | `colExcess A i a = colCount A i a − q²` (ℤ) | |
| `S(r) = Σ_i e_i(r_i)` | `rowS A r = Σ_i colExcess A i (A r i)` | alle `k` Spalten |
| `H(r) = Σ_{|J|=3} m_J(r)` | `rowH A r = Σ_{J ∈ powersetCard 3 univ} tripleExcess A J r` | erste Form von (2.4) als Definition |
| `a(r,s) = #{i : r_i = s_i}` | `agreements A r s` | |
| (2.4) zweite Form `Σ_{s≠r} C(a(r,s),3)` | Aussage `RowTripleIdentity` | eigene Aussage, ohne CA-Annahme |
| (4.1) `H(r) ≥ A_q − S(r)/2` | `CouplingBound`: `(q−1)(q²−1) ≤ 4q·rowH + 2q·rowS` in ℤ, `q ≥ 3` ungerade, `IsCoveringArray N 3 (q+2) q A`, jede Zeile `r` | (4.1) mal `4q` |
| §3: `ρ(p)`, `T = Σ_h C(h,3)a_h`, `D = Σ_{x∈X} η(x)` | `blockDegree`, `transversalTriples = Σ_b C(|B_b ∩ X|, 3)`, `transversalExcess = Σ_{x∈X}(ρ(x) − (q+1))` (ℤ) | Blockfamilie `B : ι → Finset P`, beliebiger Indextyp |
| (P) `T ≥ (q²−1)/(4q) − D/2` | `ParityLemma`: `q` ungerade, `|P| = q²+q+1`, `|B_b| = q+1`, jedes Paar verschiedener Punkte in einem Block, `|X| = q+2` ⇒ `q² − 1 ≤ 4q·T + 2q·D` | (P) mal `4q` |

## Weg

- Glied 2 (`rowTripleIdentity`): Doppelzählung der Paare `(J, s)` mit `J ⊆ agree(r, s)`; der
  Summand `s = r` ist `C(k, 3)`, die Zahl der Mengen `J`.
- Glied 4 (`parityLemma`), §3.1–§3.4: (3.1) `Σ_{y≠x} λ(x,y) = qρ(x)`; Inzidenzzählung
  `Σ_b h_b = Σ_{x∈X} ρ(x)`, `Σ_b h_b² = Σ_{x,y∈X} λ(x,y) ≥ Σρ + (q+2)(q+1)`; punktweise
  `1_{h ungerade} ≤ 4C(h,3) + 2h − h²` für alle `h`; also `o ≤ 4T + D`. Parität: ein äußerer Punkt mit
  `Σ_{x∈X}(λ(p,x) − 1) = 0` hat `Σ_{b∋p} h_b = q + 2` ungerade, liegt also in einem ungeraden Block;
  summiert über die `q² − 1` äußeren Punkte, je ungeradem Block höchstens `q` äußere Punkte, und
  `Σ_{p∉X}Σ_{x∈X}(λ(p,x) − 1) ≤ qD`: `q·o ≥ q² − 1 − qD`. Zusammen `4qT + 2qD ≥ q² − 1`.
- Glied 1: aus Stärke 3 `n_{c₁c₂}(a,b) ≥ q`, `n_c(a) ≥ q²` (dritte bzw. zwei weitere Spalten,
  injektive Wahl von Zeilen); Marginal `Σ_a n_{c₁c₂}(a,b) = n_{c₂}(b)`.
- Glied 5 (`cut_bound`), §3.1, §3.5: Spalte `j = 0`, übrige Spalten `i.succ`, `i : Fin (q+1)`;
  Punkte `Option (Fin (q+1) × Fin q)` (`none` = `∞`), Blockindizes
  `{s // A s 0 = σ} ⊕ Fin (q+1)` (Zeilenblöcke `L_s`, Achsen `G_i`), `X = {∞} ∪ {(i, r_{i.succ})}`.
  Paarüberdeckung aus Stärke 3 auf den Spalten `0, i.succ, i'.succ`;
  `D = Σ_i (n_{0,i.succ}(σ, r_{i.succ}) − q)`, `T = Σ_{s : s_0 = σ} C(a(r,s), 3)` (`|G_i ∩ X| = 2`).
- Glied 6 (`couplingBound`), §4: Summe über `σ ≠ r_0`; `Σ_σ T = Σ_{s : s_0 ≠ r_0} C(a(r,s),3) ≤ H(r)`
  nach (2.4); `Σ_{σ≠r_0} D ≤ Σ_σ D = Σ_{i≠0} e_i(r_i) ≤ S(r)` mit `δ ≥ 0` und `e_0 ≥ 0` aus Glied 1.

## Stellen, an denen die Prosa für Lean präzisiert werden musste

Keine davon ändert eine Aussage; keine ist eine Lücke.

1. **(2.4)**: Die Gleichheit der beiden Formen von `H` steht in der Prosa ohne Begründung. In Lean
   eigene Aussage mit Doppelzählung; dafür wird `H` über `m_J` definiert, die zweite Form bewiesen.
2. **§3.3, (3.3)**: „Die Zahl äußerer Punkte, bei denen die Summe positiv ist, ist höchstens
   `Σ_p Σ_x b(p,x)`“ ist in Lean punktweise geschrieben: für jedes äußere `p` gilt
   `#(ungerade Blöcke durch p) + Σ_{x∈X} b(p,x) ≥ 1`, dann summiert. Gleicher Inhalt.
3. **§3.3** (Befund 6 der Machbarkeit): „Summe ungerade ⇒ ein Summand ungerade“ ist ein eigener
   Schritt (Kontraposition von `Finset.even_sum`).
4. **§3.3** (Befund 5): „jeder ungerade Block enthält höchstens `q` äußere Punkte“ braucht
   `h ungerade ⇒ h ≥ 1`; eigener Schritt.
5. **`E` wird nicht gebraucht.** Die Prosa führt `E` in (3.3) und (3.4) mit und lässt es erst am
   Ende fallen. Lean lässt es sofort fallen: in (3.3) als `Σ_{p∉X}Σ_{x∈X} b(p,x) ≤ qD` (Teilmenge
   `{p ∉ X} ⊆ {p ≠ x}`, `b ≥ 0`), in (3.4) als `o ≤ 4T + D`. Wegabweichung, nicht Aussage.
6. **(3.4)**: Statt `a_h` (Zahl der Blöcke mit `h` Punkten in `X`) summiert Lean direkt über die
   Blockindizes; `h(h−2) + 1_ungerade ≤ 4C(h,3)` (für `h ≥ 3`) und die Glieder `h = 0, 1, 2` stecken
   in einer Ungleichung für alle `h`.
7. **§3.1**: `η ≥ 0` (`ρ ≥ q + 1`) wird im abstrakten Lemma nicht gebraucht; `D` ist dort eine
   beliebige ganze Zahl.
8. **§3.1, §4**: Die feste Spalte ist `j = 0`, die Menge `I = [k] ∖ {j}` sind die Spalten `i.succ`.
   Die Prosa lässt `j` frei; das ändert nichts.
9. **§4** (Befund 7): `Σ_{σ≠r_j} D ≤ S(r)` braucht `δ_{ji}(r_j, r_i) ≥ 0` (der weggelassene Schnitt
   `σ = r_j`) und `e_j(r_j) ≥ 0`. Beides folgt aus Stärke 3 nur mit einer dritten Spalte (`k ≥ 3`);
   in Lean eigene Schritte (`q_le_pairCount`, `sq_le_colCount`).
10. **(4.1)**: mit `4q` multipliziert, alles in ℤ; `q ≥ 3` wird nur über `q ≥ 1` (also `k ≥ 3` und
    `|{σ ≠ r_0}| = q − 1`) benutzt.

## Kontrollen

- **Wo `q` ungerade gebraucht wird:** genau an einer Stelle, `K3CouplingParity.outer_point`
  (`|X| = q + 2` ungerade, §3.2/§3.3), wie in der Machbarkeit (Glied 4) angegeben.
- **Negativkontrolle, in Lean bewiesen** (`K3CouplingChecks.lean`):
  `parity_fails_for_q_two`: für `q = 2`, Fano-Ebene, `X` = Komplement einer Geraden gelten alle
  Annahmen des Paritätslemmas außer „ungerade“, aber `4qT + 2qD = 0 < 3`.
  `coupling_fails_for_q_two`: das Gerade-Gewicht-Array `OA(8; 3, 4, 2)` ist ein `CA(8; 3, q+2, q)`
  mit `q = 2`, aber für Zeile 0 ist `4qH + 2qS = 0 < 3 = (q−1)(q²−1)`. Beide Aussagen also ohne
  „ungerade“ falsch.
- **Nicht-Leerheit:** `exists_coveringArray`: für jedes `q ≥ 1` erfüllt das Array aller Wörter die
  Annahme von `CouplingBound`.
- **Bindung:** `example : CouplingBound := couplingBound` usw. Gegenprobe lokal:
  `example : CouplingBound := parityLemma` bricht mit „Type mismatch“.
- **`q = 3`-Probe** (freiwillig): nicht gemacht. Ein konkretes `CA(N; 3, 5, 3)` mit `decide` zu
  prüfen wäre teuer und prüft nur einen Einzelfall des allgemein bewiesenen Satzes.

## Belege

- Commits `295b09a` (Aussage-Datei), `c4ff9a9` (Paritätslemma), `3088331` (Glieder 1, 2, 5, 6),
  `374303b` (Checks-Datei).
- Actions-Lauf 27 auf `374303b`, frischer Checkout:
  https://github.com/Justus42/open-conjecture-targets/actions/runs/47674961371.
  Auszug: `versuche/lean-k3-stufe-a-lauf27.txt`.
- Axiome (Build-Log, `K3CouplingChecks.lean`): `parityLemma`, `rowTripleIdentity`, `couplingBound`,
  `parity_fails_for_q_two`, `coupling_fails_for_q_two` je `[propext, Classical.choice, Quot.sound]`.
- Lokal: Lean 4.35.0 aus GitHub-Release `lean-4.35.0-linux.zip`, SHA-256 `c8531faa…b2c8` (wie bei den
  Vorgängern); Mathlib-Cache über `lake exe cache get` mit `MATHLIB_CACHE_DEBUG_USE_LEGACY=1`. Voller
  `lake build` lokal unter 1 Minute.

## Abweichungen und eigene Fehler

- Zweigname `claude/keen-fermat-9xgk23` von der Plattform vorgegeben, nicht `can-464/…`.
- Der Workflow (außerhalb des Zielordners) bindet die neuen Aussagen nicht und prüft ihre Axiome
  nicht. Ersatz wie bei den Vorgängern: `K3CouplingChecks.lean` wird von `lake build` gebaut; falsche
  Bindung bricht den Build, die Axiomliste steht im Log. Eine fremde Achse würde den Lauf **nicht**
  rot machen; sie wäre nur im Log sichtbar.
- `ParityLemma` ist universenpolymorph (`P : Type u`, `ι : Type v`); gebunden ist `.{0, 0}`, die
  Anwendung braucht nur Universum 0.
- Die Aussage-Datei enthält zusätzlich `RowTripleIdentity` (2.4); der Auftrag nennt sie als Glied 2,
  nicht als Aussage. Sie bindet die Definition von `H` an die Form, die §3.5 und §4 benutzen.

## Offen

- Kein Prüfer nach Protokoll 5. Abnahme laut Auftrag durch Claude (Opus); für einen Prüfer genügen
  `K3CouplingChallenge.lean` und R1_KOPPLUNG §2–§4 (Wegabweichung Nr. 5 oben ist nur Beweisweg).
- Stufen B (Glieder 7–10) und C (Glied 11) nicht begonnen.

## Empfehlung

Weiter mit der Abnahme; im Lean-Teil von Stufe A nichts offen. Ob Stufe B folgt, entscheidet Justus.
