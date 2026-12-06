# Lean R3 Ordnung: (L1), (L2), (L3) für `k = t + r`

Auftrag: `Justus42/covering-arrays-theory`, `docs/fernziel/AUFTRAG_LEAN_R3_ORDNUNG.md` (06.12.2026),
übergeben von Justus im Chat. Ausführung 06.12.2026, etwa 14:15–14:55 UTC, eine Sitzung, keine
Subagenten, keine Fremdmodell-Anfragen. Kein Prüfer; nichts hier setzt einen Status.

## Ergebnis

Alle drei Aussagen sind in Lean ohne `sorry` bewiesen; Axiome nur `propext`, `Classical.choice`,
`Quot.sound`; Actions-Lauf 25 grün. Keine bestehende Aussage geändert, keine neue Aussage als falsch
formuliert erkannt.

## Dateien

| Datei | Inhalt | SHA-256 (Stand Lauf 25) |
|---|---|---|
| `lean/Can464/R3OrderChallenge.lean` | Aussage-Datei: `IsCoveringArray` (Text wie `Challenge.lean`), `LowerBound` (L1), `UpperBound` (L2), `UpperBoundExplicit` (L3), je `def … : Prop` | `65644741…62ac0f` |
| `lean/Can464/R3OrderChain.lean` | Beweise `lowerBound`, `upperBound`, `upperBoundExplicit` | `310f911e…001c33` |
| `lean/Can464/R3OrderChecks.lean` | Bindung (`example : LowerBound := lowerBound` usw.), `Iff.rfl` zur Definition aus `Challenge.lean`, `#print axioms` ins Build-Log | `5d132a24…086e8d` |

## Weg

- (L1) wie R3_DIAGONALE D1, D2: Spalten streichen (`cov_comp`, beliebige injektive Spaltenwahl),
  Symbolschnitt an Spalte 0 (`cov_slice`) mit Zerlegung der Zeilen (`card_eq_sum_card_slices`),
  lineares B2 bei `t₀ = 2q − 2` aus dem bewiesenen `Can464.Solution.b2_bound` (`lower_base`),
  Induktion über `t ≥ 2q − 2` (`lower_all`). Für die Schnitte ist das Array über einem beliebigen
  endlichen Indextyp formuliert (`Cov`); `cov_iff` zeigt die Gleichwertigkeit mit der Definition
  aus `Challenge.lean` für `Fin N` und `q > 0`.
- (L2) `RangBruecke.exists_coveringArray`, Bijektion `ℙ K (K²) ≃ Fin q` über `card_lines`,
  Aufzählung der Zeilenmenge `Fin N ≃ A`; `N` ist die Zahl der Wörter.
- (L3) aus der Ungleichung von (L2): Vereinigungsschranke `1 − ∑ aⱼ ≤ ∏ (1 − aⱼ)` mit
  `aⱼ = s^j / s^D`, geometrische Summe `∑_{j<n} s^j ≤ s^n/(s − 1)`, `n + r = D + 1`.

## Belege

- Commits `3e5e47f` (Aussage-Datei), `124bb76` (L1), `8098a8a` (L2), `284d72d` (L3, Kontrolldatei).
- Actions-Lauf 25 auf `284d72d`, frischer Checkout, alle Schritte grün:
  https://github.com/Justus42/open-conjecture-targets/actions/runs/47662487279.
  Auszug: `versuche/lean-r3-ordnung-lauf25.txt` (Build der drei Dateien, Axiomzeilen, nur die 4
  bekannten `sorry` in `Challenge.lean`).
- Negativkontrolle der Kontrolldatei (lokal): `example : LowerBound := upperBoundExplicit` bricht den
  Build mit „Type mismatch“.
- Lokal: Lean 4.35.0 aus GitHub-Release `lean-4.35.0-linux.zip`, SHA-256 `c8531faa…b2c8`;
  Mathlib-Cache über `lake exe cache get` mit `MATHLIB_CACHE_DEBUG_USE_LEGACY=1`
  (`lakecache.blob.core.windows.net`, das alte offizielle Konto), weil `cache.mathlib.org` gesperrt ist.

## Abweichungen und eigene Fehler

- Zweigname `claude/cool-fermi-ngj54y` von der Plattform vorgegeben, nicht `can-464/…`.
- Der Workflow (außerhalb des Zielordners) bindet die neuen Aussagen nicht und prüft ihre Axiome
  nicht. Ersatz: `R3OrderChecks.lean` wird von `lake build` gebaut; falsche Bindung bricht den
  Build, die Axiomliste steht im Log. Eine fremde Achse würde den Lauf **nicht** rot machen; sie
  wäre nur im Log sichtbar.
- (L2), (L3) sind für `K : Type u` universenpolymorph formuliert; gebunden ist im Log Universum 0.
- (L3) als Existenzaussage („es gibt ein `CA(N; t, t+r, q)` mit …“), nicht als Aussage über jedes
  Rang-Array; das Array ist dasselbe wie in (L2).
- (L1) in `ℤ`, (L2) in `ℕ` (wie `exists_coveringArray`), (L3) in `ℚ`.

## Offen

- Kein Prüfer nach Protokoll 5. Abnahme laut Auftrag durch Claude (Aussagen gegen R3_DIAGONALE
  D1/D2 und RA-Satz).

## Empfehlung

Weiter mit der Abnahme; im Lean-Teil nichts offen.
