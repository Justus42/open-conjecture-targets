# Bericht LEAN-SATZ-D, Stufe 1

Datum 07.12.2026. Auftrag `Justus42/covering-arrays-theory`, `docs/fernziel/AUFTRAG_LEAN_SATZ_D.md`
(Branch `claude/lean-satz-d` @ `6faa92c`), Stufe 1 nach OK von Justus im Chat (07.12.2026, Option A
des Bauplans `versuche/lean-satz-d-bauplan.md`, PR 72). Stufe 2 (Füredi) und der Sonderfall
„schweres Wort“ sind geparkt und nicht begonnen.

**Ergebnis.** Satz D mit Füredi als Annahme, der Zusatz (keine Ebene ⇒ `2q`) und die Füredi-freie
Fassung `N ≥ q³ + q` sind in Lean bewiesen, ohne `sorry`, Axiome nur `propext`,
`Classical.choice`, `Quot.sound`. Lemma `triples` ist mitbewiesen (aus dem vorhandenen
`parityLemma` von K3). Lauf 36 grün, Axiom-Gate 74 Zeilen (vorher 60, neu 14).

## Aussagen (`lean/Can464/DSmallChallenge.lean`)

| Name | Inhalt | Beweis |
|---|---|---|
| `FurediOutstanding q` | Annahme: `q²+q+2` paarweise verschiedene `(q+1)`-Blöcke auf `q²+q+1` Punkten, die alle Paare überdecken ⇒ es gibt `b₀`, ohne den jedes Paar in genau einem Block liegt | keiner (Annahme) |
| `TriplesLemma` | genau-einmal-Paarüberdeckung, `q ≥ 3` ungerade, `|X| = q+2` ⇒ `⌈q/4⌉ ≤ T(X)` | `DSmallTriples.triplesLemma` |
| `SatzD` | `FurediOutstanding q → Odd q → 3 ≤ q → CA(N;3,q+2,q) → q³ + D(q) ≤ N` | `DSmallCount.satzD` |
| `SatzDNoPlane` | `FurediOutstanding q → 2 ≤ q → ¬ HasProjectivePlaneOfOrder q → CA → q³ + 2q ≤ N` | `DSmallPlane.satzDNoPlane` |
| `SatzDFree` | `Odd q → 3 ≤ q → CA → q³ + q ≤ N` | `DSmallCount.satzDFree` |

`D(q) = dBound q = min (2q) (ceilDiv (q²(q−1)L) (C(q+1,3) − L))`, `L = tripleL q = (q+3)/4`,
`ceilDiv a b = (a+b−1)/b`, alles in `ℕ`. `HasProjectivePlaneOfOrder q`: es gibt Typen `P L` mit
`Membership P L`, `Configuration.ProjectivePlane P L`, `Finite P`, `Finite L`, `order P L = q`
(Mathlib). Formabweichungen gegenüber dem Auftrag wie von Justus angenommen: `q³ + D q ≤ N`; `ℕ`
mit Decke; Zusatz mit `2 ≤ q`.

## Beweisweg (Dateien)

- `DSmallTriples.lean` (L9): In einer genau-einmal-Überdeckung liegt jeder Punkt auf `q + 1`
  Blöcken, also `D = 0` im Paritätslemma; `q² − 1 ≤ 4q·T` erzwingt `T ≥ ⌈q/4⌉` für `q ≥ 3`.
- `DSmallCut.lean` (L1–L7): `Σ_σ n_0(σ) = N`; bei `N < q³ + 2q` hat ein Schnitt `q²` oder `q² + 1`
  Zeilen. Bei `q²` Zeilen ist der Schnitt selbst ein Index-eins-OA. Bei `q² + 1`: doppelter Block
  (zwei Schnittzeilen mit gleicher Spur; die Achsen sind verschieden und enthalten `∞`), sonst
  `FurediOutstanding` auf der Blockfamilie `cutBlocks` von K3; der weggelassene Block ist keine
  Achse. Die übrigen `q²` Zeilen überdecken alle Zellen, also genau einmal (`isOAE_of_cover`).
- `DSmallCount.lean` (L8, L10, L11, H1, H3): Ebene `planeBlocks` aus `E` und den Achsen
  (genau-einmal); für jede Zeile `r` ist die Zahl der Spaltentripel, auf denen `E` mit `r`
  übereinstimmt, `Σ_e C(a(r,e),3) = T(X_r) ≥ L`; für jedes Tripel `J` fehlen `q³ − q²` Zellen, jede
  von einer Zeile außerhalb `E` gedeckt, die auf `J` nicht von `E` gedeckt ist; Doppelzählung
  `B(q³ − q²) ≤ (N − q²)(B − L)`; Arithmetik.
- `DSmallPlane.lean` (L12, H2): `E` und die Achsen als Mathlib-`ProjectivePlane` (Nichtentartung,
  `HasLines` aus der Eindeutigkeit, `HasPoints` über `HasLines.hasPoints`, `exists_config`
  explizit), `order = q` aus `pointCount_eq`.
- `DSmallChecks.lean`: Bindung (`IsCoveringArray ↔ Can464.IsCoveringArray` per `Iff.rfl`,
  `transversalTriples` = K3 per `rfl`, `example : SatzD := satzD` usw.), Kontrollen,
  `#print axioms` für alle vier Hauptaussagen und zehn Kontrollen.

Größe: 1.103 Zeilen in 6 Dateien (größte 346). Vorhanden und wiederverwendet: `parityLemma`,
`sum_pairDeg_erase`, `cutBlocks`, `cut_cover`, `exists_row3`, `sq_le_colCount`, `card_Pt`,
`transversal` aus `K3Coupling*`. Keine bestehende Datei geändert.

## Kontrollen (in Lean, `DSmallChecks.lean`)

- **Nicht-Leerheit:** `furedi_two_nonvacuous`: Fano-Ebene plus Block `{0,3,5}` erfüllt alle
  Voraussetzungen von `FurediOutstanding 2`, und die Folgerung gilt dort mit `b₀ = 7` (`decide`).
  `hyps_3_25`: `Odd`, `3 ≤ q` bei `q = 3`, `q = 25`. `nonvacuous_ca`: `CA(N;3,5,3)` und
  `CA(N;3,27,25)` existieren (alle Wörter). `FurediOutstanding q` für `q ≥ 3` ist nicht belegt
  (Stufe 2).
- **Positivkontrolle:** `dBound 3 = 6`; `can_3_5_3`: mit `FurediOutstanding 3` jedes
  `CA(N;3,5,3)` hat `N ≥ 33` (bekannt 33), ohne Füredi `N ≥ 30`.
- **Rationale Formel:** `dBound_eq_dRat_{3,5,7,25}`: `dBound q` gleich
  `min(2q, ⌈q²(q−1)⌈q/4⌉ / (C(q+1,3) − ⌈q/4⌉)⌉)` in `ℚ`/`ℤ`; Werte 6, 10, 11, 41.
- **Gegenprobe** (Fassung Justus): `not_triplesLemmaPlusOne`: Lemma `triples` mit `L + 1` ist
  falsch; `PG(2,3)` (13 Geraden, genau-einmal per `decide`) mit `X = {0,1,2,4,9}`, `T(X) = 1 < 2`.
  Dieselbe Instanz erfüllt Lemma `triples` selbst (`pg3_triplesLemma`).
- **Gate schlägt an:** Ein Zwischenstand der Checks-Datei mit Typfehler in `dRat_eq` (Lean setzte
  `sorry` ein) zeigte `sorryAx` in vier Axiomlisten; das Gate hätte rot gemeldet. Nicht committet.

## Belege

- Commits auf `claude/kind-wozniak-9bhgux`: `5d20f26` (Aussage-Datei), `d97a050` (Aussage
  `3 ≤ q` in `TriplesLemma`; `DSmallTriples`, `DSmallCut`), `91292ee` (`DSmallCount`), `801d949`
  (`DSmallPlane`), `3638d3e` (`DSmallChecks`; Stand von Lauf 36), danach nur Bericht/Status/Log.
- Actions-Lauf 36 auf `3638d3e`, `can-464-lean.yml`, `workflow_dispatch`, alle Schritte grün:
  https://github.com/Justus42/open-conjecture-targets/actions/runs/47772019679 (Job 146470465536).
  „axiom gate: OK, 74 lines checked“; B2-Bindung und B3-Schritt unverändert grün.
- **Build-Log** `versuche/lean-satz-d-lauf36-build.txt.gz`: Artefakt `build-txt` (id 16038387913)
  nicht ladbar (Blob-Host `productionresultssa5.blob.core.windows.net` vom Proxy gesperrt).
  Rekonstruiert aus dem Job-Log (`GET /repos/…/actions/jobs/146470465536/logs`), Schritt „Build“,
  Zeilen 283–417, Zeitstempel entfernt; nicht bytegleich mit dem Artefakt nachgewiesen. Entpackt
  135 Zeilen, SHA-256 `f2b24c785c2fe0ce25ff4bdedfee71f05fd8cc7ed6a2803884ffbf7e48cf142b`; `.gz`
  (`gzip -n -9`) SHA-256 `78d3d43e9205ca00bedca294df72f9ae6d9ffc0a8dbd1bd12c2d4737efdd4642`. Die
  Gate-Logik des Workflows, lokal darauf angewandt: 74 Zeilen, kein fremdes Axiom. Keine Warnung
  aus `DSmall*`-Dateien.
- SHA-256 der neuen Dateien: `DSmallChallenge.lean` `bd4730ad…5669b`, `DSmallTriples.lean`
  `6fd74883…0155d`, `DSmallCut.lean` `915dfa8f…feea`, `DSmallCount.lean` `3622ae55…ec2659`,
  `DSmallPlane.lean` `7fdb0bfb…3c35`, `DSmallChecks.lean` `d3f51e6f…94c3b`.
- Lokal: Lean 4.35.0 aus GitHub-Release `lean-4.35.0-linux.zip`, SHA-256
  `c8531faaa4a93d5a4dae0c742cbc1bd42a2993594d02f93a9d629ebf299fb2c8` (Lean-Server gesperrt);
  Mathlib-Cache über `MATHLIB_CACHE_DEBUG_USE_LEGACY=1 lake exe cache get`
  (`lakecache.blob.core.windows.net`). Voller `lake build` ohne Fehler.
- Kein `sorry`, kein `native_decide`, kein `maxHeartbeats` in den neuen Dateien (`grep`; `sorry`
  nur in Kommentaren der Aussage-Datei).
- Verbrauch: 1 Sitzung ca. 75 min für Stufe 1, 1 Actions-Lauf (36, etwa 4 min), 0 Subagenten,
  0 Fremdmodell-Anfragen.

## Abweichungen und eigene Fehler

- **Aussage nachgebessert:** Die erste Fassung von `TriplesLemma` (Commit `5d20f26`) hatte nur
  `Odd q` und ist bei `q = 1` falsch (`T = 0 < 1`). Vor jedem Beweis um `3 ≤ q` ergänzt (Commit
  `d97a050`), wie im Manuskript (`q ≥ 3`). Die übrigen Aussagen blieben unverändert.
- Der Workflow bindet die neuen Aussagen nicht selbst; Ersatz über `DSmallChecks.lean` (im Build,
  das Gate liest dessen 14 Axiomlisten), wie bei K3/K4.
- Zweigname `claude/kind-wozniak-9bhgux` von der Plattform; Stufe 1 liegt im selben PR 72 wie der
  Bauplan.
- `build.txt` nur aus dem Job-Log rekonstruiert (Blob-Host gesperrt, siehe Belege).
- Eigene Fehler beim Bauen (alle vor dem jeweiligen Commit behoben): fehlende `A`-Variable,
  `simp`-Lemma-Name (`card_filter_add_card_filter_not`), drei Arithmetikschritte, ein
  `Membership`-Instanzproblem über dem entfalteten Summentyp, `ℤ`/`ℕ`-Typfehler in `dRat_eq`.

## Offen

- `FurediOutstanding q` bleibt Annahme; Füredis Artikel ungelesen (Bauplan 1.2). Stufe 2 geparkt.
- Kein Prüfer nach Protokoll 5. Für eine Prüfung genügen `DSmallChallenge.lean` und
  `DSmallChecks.lean` mit dem Manuskript, Abschnitt „Small orders“.
- Tabellenwerte (Stufe 3) nicht gebaut.

## Empfehlung

Weiter mit der Abnahme von Stufe 1. Stufe 2 erst nach Lesen des Artikels.

## HANDOVER

```text
branch: claude/kind-wozniak-9bhgux (open-conjecture-targets), PR #72 gegen main, Merge durch Justus
commit: 3638d3e (Lean-Stand Lauf 36); Bericht/Status/Log im folgenden Commit
target: AUFTRAG_LEAN_SATZ_D Stufe 1 (covering-arrays-theory claude/lean-satz-d @ 6faa92c), Option A
live_record: keiner (kein Tabellenwert, keine Meldung)
run_log_last3 (covering-arrays-theory main @ 84417e4): R1-VIER-FAMILIE | R1-VIER-K2 | R1-VIER-POSKONTROLLE
run_log_neu (Vorschlag, nicht eingetragen): 2026-12-07 | LEAN-SATZ-D-1 | Lean, Lauf 36 grün, Gate 74 Zeilen
gate_status: Axiom-Gate OK (74 Zeilen, nur propext/Classical.choice/Quot.sound); Lauf 36 alle Schritte grün
files: 7 neu (lean/Can464/DSmall{Challenge,Triples,Cut,Count,Plane,Checks}.lean,
  versuche/lean-satz-d-lauf36-build.txt.gz) + Bericht / 1 geaendert (ziele/can-464/STATUS.md) /
  geschuetzte Pfade: leer (keine bestehende Aussage, kein Workflow)
deviations: TriplesLemma nach erstem Commit um 3 <= q ergaenzt (bei q = 1 falsch), vor jedem Beweis;
  build.txt aus Job-Log rekonstruiert (Blob-Host gesperrt); Zweigname von Plattform, Stufe 1 im PR 72;
  Budget 1 Sitzung ca. 75 min, 1 Actions-Lauf (36), 0 Subagenten, 0 Fremdmodell
unverified: FurediOutstanding q (Annahme; Artikel ungelesen); Gleichwertigkeit mit Fueredi Thm. 2.1
  (Paraphrase aus zweiter Hand); kein Pruefer nach Protokoll 5
repro: cd ziele/can-464/lean && lake exe cache get && lake build
  -> "Build completed successfully"; build.txt Lauf 36 (rekonstr.) SHA-256 f2b24c78…cf142b,
  .gz 78d3d43e…dd4642; DSmallChallenge.lean SHA-256 bd4730ad…5669b
decision_question:
  A) Abnahme wie geliefert: Formel q^3 + D(q) <= N unter FurediOutstanding q, q^3 + q <= N ohne;
     Vorhersage: Pruefer bestaetigt Bindung und Axiome; Tabellenwert: S1 Belegart bleibt B (Annahme)
  B) Stufe 3 (Tabellenwerte D(q), q = 3..25 ungerade, per decide): Formel wie A;
     Vorhersage: kleiner Folgeauftrag; Tabellenwert: 6,10,11,17,17,23,23,29,29,35,35,41 unter Annahme
  C) Stufe 2 (Fueredi beweisen) nach Beschaffung des Artikels: Formel wie A ohne Annahme;
     Vorhersage offen; Tabellenwert S1 dann Belegart A
```
