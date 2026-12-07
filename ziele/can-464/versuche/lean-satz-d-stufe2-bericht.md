# LEAN-SATZ-D, Stufe 2: Satz D ohne Füredi-Annahme (Bericht)

Auftrag: `docs/fernziel/AUFTRAG_LEAN_SATZ_D.md`, Nachtrag 07.12. (Entscheidung Justus E7), in
`Justus42/covering-arrays-theory` `main @ 37b67ee`; Freigabe durch Justus im Chat am 07.12.2026.
Stufe 1: `versuche/lean-satz-d-bericht.md` (PR 72, abgenommen).

## Ergebnis

`FurediOutstanding q` ist für jedes `q ≥ 2` in Lean bewiesen, aus `furedi_sane_deletion` von Rob
Gardiner (MIT), übernommen nach `DSmallFurediSane.lean`. Daraus folgen die neuen Aussagen
`SatzDUnconditional` (`q³ + D(q) ≤ N` für ungerades `q ≥ 3`) und `SatzDNoPlaneUnconditional`
(`q³ + 2q ≤ N` ohne Ebene der Ordnung `q ≥ 2`) ohne Annahme. Kein `sorry`, nur die Axiome
`propext`, `Classical.choice`, `Quot.sound`. Actions-Lauf 38 ist grün, das Gate prüft 83 Zeilen.
Status nach Protokoll: behauptet (kein Prüfer).

## Was gebaut ist

| Datei | Zeilen | Inhalt | Herkunft |
|---|---:|---|---|
| `lean/Can464/DSmallFurediSane.lean` | 624 | `furedi_sane_deletion`, seine 14 Hilfsdeklarationen und 18 Deklarationen aus der Importkette (33) | Gardiner, MIT, übernommen |
| `lean/Can464/DSmallFurediSaneChallenge.lean` | 35 | Aussagen `SatzDUnconditional`, `SatzDNoPlaneUnconditional` | eigen |
| `lean/Can464/DSmallFurediSaneBridge.lean` | 84 | `isCover_of_pairs`, `furediOutstanding`, die beiden Sätze | eigen |
| `lean/Can464/DSmallFurediSaneChecks.lean` | 107 | Bindung, Kontrollen, 9 × `#print axioms` | eigen |

Die Zeilengrenze je Datei liegt bei 10 000; die größte Datei hat 624 Zeilen. Die Dateien von
Stufe 1 sind unverändert: `DSmallChallenge.lean` hat weiter SHA-256 `bd4730ad…5669b`, und
`git diff acf0091` zeigt nur die vier neuen Dateien.

**Aussagen** (`DSmallFurediSaneChallenge.lean`). Sie haben denselben Text wie `SatzD` und
`SatzDNoPlane`, nur ohne `FurediOutstanding q →`:

```lean
def SatzDUnconditional : Prop :=
  ∀ (q N : ℕ) (A : Fin N → Fin (q + 2) → Fin q),
    Odd q → 3 ≤ q → IsCoveringArray N 3 (q + 2) q A → q ^ 3 + dBound q ≤ N
def SatzDNoPlaneUnconditional : Prop :=
  ∀ (q N : ℕ) (A : Fin N → Fin (q + 2) → Fin q),
    2 ≤ q → ¬ HasProjectivePlaneOfOrder q → IsCoveringArray N 3 (q + 2) q A →
      q ^ 3 + 2 * q ≤ N
```

**Brücke.** `furedi_sane_deletion` sagt: Gegeben sind `q²+q+2` indizierte Blöcke der Größe `q+1`
auf `q²+q+1` Punkten, die jedes Paar überdecken. Dann gibt es `q²+q+1` Indizes `J`, deren Blöcke
jedes Paar genau einmal enthalten. Die Blöcke dürfen dabei auch gleich sein. Aus `J` macht
`furediOutstanding` die Form von Stufe 1 so:
- Der fehlende Index ist `b₀`, und `J` ist der Rest.
- „Genau einmal“ wird zu `∃!`.

Die Injektivität aus `FurediOutstanding` wird nicht gebraucht. Danach gilt:
- `satzDUnconditional := satzD … (furediOutstanding q _) …`, denn aus `3 ≤ q` folgt `2 ≤ q`.
- `satzDNoPlaneUnconditional` folgt genauso aus `satzDNoPlane`.

## Übernahme aus `renidrag/covering`

- **Quelle:** `github.com/renidrag/covering`, Commit `5f6e50d699824ff72233d38e6250fb71915a5be6`
  (Rob Gardiner, 25.10.2026).
  - Hauptdatei: `lean/CoveringDesigns/ProjectiveLinkBounds/Deletion.lean`, SHA-256
    `84cc6d7d…acec58`, 383 Zeilen; alle Zeilen 9–381 übernommen.
  - Aus der Importkette (15 Dateien, rund 1 800 Zeilen) nur die benutzten Deklarationen:
    - `Foundations/Intersecting.lean` 15–24: `indexedDegree`, `indexedSubsetDegree`.
    - `Multicover/Basic.lean` 11–20 und 31–34: `Uniform`, `Covers`, `IsCover`, `subsetDegree_singleton`.
    - `Multicover/Counting.lean` 12–22: `degree_sum`, `degree_sum_of_uniform`.
    - `ExactDesign/Basic.lean` 10–13: `IsDesign`.
    - `ProjectiveLinkBounds/Arithmetic.lean` 11: `pointCount`.
    - `ProjectiveLinkBounds/Incidence.lean` 23–34, 52–62, 72–97, 99, 101–142, 153–166:
      `multiplicity_ge_two`, `intersection_sum`, `restrict_multiplicity`, `degree_through_point`,
      `pair_row`, `pair_point_floor`, `regular_pair`, `pair_cover_exact`.
  - Jeder Block trägt in der Datei einen Kommentar mit Quelldatei und Zeilen.
- **Lizenz:** MIT, „Copyright (c) 2026 Rob Gardiner“. Der volle Lizenztext steht im Dateikopf von
  `DSmallFurediSane.lean`, zusammen mit Repo, Commit und Pfaden. Nichts wird aus Gardiners Repo
  importiert, nur `public import Mathlib`.
- **Prüfung der Treue:** Jede nicht leere Zeile ab `module` wurde per Skript mit den sieben
  Quelldateien verglichen. Abweichend sind nur Rahmenzeilen (`module`, Import,
  `namespace`/`end`/`variable`, Herkunftskommentare, `open Internal`) und eine Beweiszeile (unten).
- **Anpassungen** (Mathlib/Lean 4.35.0 statt 4.34.1):
  1. Alle Namen liegen jetzt unter `Can464.DSmall.FurediSane` statt `CoveringDesigns`. Die
     Unternamensräume `Multicover`, `ExactDesign` und `Internal` bleiben.
  2. Die `variable`- und `universe`-Zeilen sind je Block wiederholt. Deletion-Zeile 7
     `open Finset Internal` heißt jetzt `open Internal`, weil `Finset` schon offen ist.
  3. **Inhaltliche Änderung, die einzige:** In `regular_block_exists` (Quelle Deletion.lean
     Zeile 119) steht jetzt `· simp [hi,hc]` statt `· simp [hi,hc]; omega`. Unter Lean 4.35.0
     schließt `simp` das Ziel schon selbst, das folgende `omega` brach mit „No goals“ ab. Aussage
     und Beweisgang sind unverändert.
- **Warnungen**, die aus den Quellzeilen stammen und unverändert bleiben:
  - 4 × veraltete Namen `if_pos`/`if_neg`.
  - 2 × unbenutzte Abschnittsvariable `[Fintype α]` bei `intersection_le_one` und `delete_balance`.
- **Nicht übernommen:** Gardiners `#print axioms`, seine Toolchain-Datei, das Vendor-Mathlib und
  alle übrigen Sätze.

## Kontrollen (`DSmallFurediSaneChecks.lean`)

- **Bindung:**
  - `example : SatzDUnconditional := satzDUnconditional`, ebenso für den Zusatz und für
    `FurediOutstanding q` aus `2 ≤ q`.
  - Gardiners Satz mit genau den Annahmen, die die Brücke benutzt.
  - Ein falscher Typ lässt den Build scheitern.
- **Nichts abgeschwächt:** `unconditional_implies`. Die neuen Aussagen implizieren `SatzD` und
  `SatzDNoPlane`.
- **Positivkontrolle bekannter Fall:**
  - Die Fano-Ebene plus ein achter Block (`fanoPlus`, Annahmen per `decide` in `DSmallChecks`).
  - `fanoPlus_b0_unique` zeigt per `decide`, dass dort nur `b₀ = 7` richtig ist.
  - `furediOutstanding_fanoPlus` wendet den bewiesenen Satz an und erhält genau dieses `b₀ = 7`.
- **Negativkontrolle:** `fanoPlus_b0_zero_fails`. Mit `b₀ = 0` ist die Folgerung falsch
  (`decide`), sie ist also nicht trivial wahr.
- **Positivkontrolle Tabellenwert:** `can_3_5_3_unconditional`, `CAN(3,5,3) ≥ 33` ohne Annahme.
  Der bekannte Wert ist 33.
- **Axiome:** `#print axioms` für `furedi_sane_deletion`, `furediOutstanding`, beide Sätze und
  die 5 Kontrollen. Alle 9 Listen lauten `[propext, Classical.choice, Quot.sound]`.

## Belege

- **Commits** auf `claude/kind-wozniak-9bhgux` (ab `main @ acf0091`):
  - `5b8b357`: vier Lean-Dateien.
  - `ae80028`: Herkunftszeilen der Incidence-Blöcke, Zeilenumbrüche; keine Änderung an Aussage
    oder Beweis.
  - danach Bericht, Log und Status.
- **Actions-Lauf 37** auf `5b8b357`: alle Schritte grün (runs/47794415404).
- **Actions-Lauf 38** auf `ae80028`, maßgeblich, `can-464-lean.yml`, `workflow_dispatch`, alle
  Schritte grün:
  https://github.com/Justus42/open-conjecture-targets/actions/runs/47795172680 (Job 146547008316).
  - „axiom gate: OK, 83 lines checked, axioms only propext, Classical.choice, Quot.sound“.
    Lauf 36 hatte 74 Zeilen, dazu kommen die 9 neuen.
  - `sorry` nur in `Challenge.lean`, 4 Stellen wie bisher.
  - B2- und B3-Schritte grün.
- **Build-Log** `versuche/lean-satz-d-stufe2-lauf38-build.txt.gz`:
  - Das Artefakt war nicht ladbar, weil der Blob-Host vom Proxy gesperrt ist, wie in Stufe 1.
  - Rekonstruiert aus dem Job-Log, Schritt „Build“, Zeilen 260–435, Zeitstempel entfernt. Nicht
    bytegleich mit dem Artefakt nachgewiesen.
  - Entpackt 176 Zeilen, SHA-256 `a969a9c4d7fc88f17367095075e37bc4c6cd0fcf6b9b20e2bd598773d7513226`.
  - `.gz` (`gzip -n -9`), SHA-256 `bbd1052a4ef47cbf0c7ad43fa83f1017c110abc6a5eb004914619f16e2752097`.
  - Die Gate-Logik des Workflows, lokal darauf angewandt: 83 von 83 Meldungen gelesen, 74 mit
    Axiomliste, 9 ohne Axiome, kein fremdes Axiom.
- **SHA-256 der neuen Dateien (Stand `ae80028`):**

  | Datei | SHA-256 |
  |---|---|
  | `DSmallFurediSane.lean` | `16d0dede41f4a878bbcee8a76a3f4c41b244aca177878ce7dd0aa7f2429905d6` |
  | `DSmallFurediSaneChallenge.lean` | `24bb771d23a8fb91f7358fbc2dcb89dc61b75c6d866f48e63f4bd2c3b9f06c29` |
  | `DSmallFurediSaneBridge.lean` | `6895742237f133d031a71fd3c8ab748a3d35d0a9388ff473669851fd08eee8ee` |
  | `DSmallFurediSaneChecks.lean` | `fd8ec39dec390f369a8745a7df1d0392deba83626ed054fa5fa90c3f12bbd7ea` |

- **Lokal:**
  - Lean 4.35.0 aus dem GitHub-Release, wie in Stufe 1.
  - Voller `lake build`: „Build completed successfully (9095 jobs)“.
  - `grep` findet in den neuen Dateien kein `sorry`, kein `native_decide`, kein `maxHeartbeats`.
- **Verbrauch:** 1 Sitzung, ca. 50 min für Stufe 2, 2 Actions-Läufe (37, 38, je etwa 3 min),
  0 Subagenten, 0 Fremdmodell-Anfragen.

## Abweichungen und eigene Fehler

- Eine inhaltliche Änderung an Gardiners Beweis (Wegfall eines `omega`), siehe oben.
- Die Aussagen stehen in einer eigenen Datei `DSmallFurediSaneChallenge.lean`, nicht in
  `DSmallChallenge.lean`, damit die Aussagen von Stufe 1 bytegleich bleiben.
- `build.txt` ist nur aus dem Job-Log rekonstruiert (Blob-Host gesperrt).
- Zwei Läufe statt einem: Lauf 37 lief auf dem ersten Commit. Lauf 38 lief nach einer reinen
  Kommentar- und Umbruchänderung, damit das Log zum Endstand gehört.
- Eigene Fehler beim Bauen, vor dem Commit behoben:
  - Zusammenbauskript gab zuerst nur den Anfang aus (Schreibbefehl vor den letzten Blöcken).
  - `decide` fand keine Entscheidbarkeit für `∃!`; behoben mit `existsUnique_iff_card`.
- Füredis Originalartikel und Sanes Artikel sind weiter ungelesen. Die Gleichwertigkeit von
  `furedi_sane_deletion` mit Füredi Thm. 2.1 stützt sich auf Gardiners Angabe. Für Satz D
  zählt aber nur die Lean-Aussage `FurediOutstanding q`, und die ist bewiesen.

## Offen

- Kein Prüfer nach Protokoll 5. Für eine Prüfung genügen diese Dateien zusammen mit dem
  Manuskript, Abschnitt „Small orders“:
  - `DSmallChallenge.lean`
  - `DSmallFurediSaneChallenge.lean`
  - `DSmallFurediSaneChecks.lean`
  - Build-Log von Lauf 38
- Der Workflow bindet die neuen Aussagen nicht selbst. Sie sind nur über die Checks-Datei im
  Build gebunden, wie in Stufe 1.
- Tabellenwerte (Stufe 3) nicht gebaut. Sonderfall „schweres Wort“ weiter geparkt.

## Empfehlung

Weiter: Prüfer nach Protokoll 5 auf die beiden neuen Aussagen ansetzen.

## HANDOVER

```text
branch: claude/kind-wozniak-9bhgux (open-conjecture-targets), neuer PR gegen main
commit: ae80028 (Lean-Stand Lauf 38); Bericht/Status/Log im folgenden Commit
target: AUFTRAG_LEAN_SATZ_D Stufe 2, Nachtrag 07.12. E7 (covering-arrays-theory main @ 37b67ee)
live_record: keiner (kein Tabellenwert, keine Meldung)
run_log_last3 (covering-arrays-theory main @ 37b67ee): R1-OBEN-EMPIRIE-S1 | R1-SATZ-C-SCHWELLE | R1-OBEN-EMPIRIE-ABSCHLUSS
run_log_neu (Vorschlag, nicht eingetragen): 2026-12-07 | LEAN-SATZ-D-2 | Lean, Lauf 38 grün, Gate 83 Zeilen
gate_status: Axiom-Gate OK (83 Zeilen, nur propext/Classical.choice/Quot.sound); Lauf 38 alle Schritte grün
files: 6 neu (lean/Can464/DSmallFurediSane{,Challenge,Bridge,Checks}.lean,
  versuche/lean-satz-d-stufe2-lauf38-build.txt.gz, versuche/lean-satz-d-stufe2-bericht.md) /
  1 geaendert (ziele/can-464/STATUS.md) / geschuetzte Pfade: leer (keine Aussage von Stufe 1, kein Workflow)
deviations: furedi_sane_deletion: eine Beweiszeile `simp; omega` -> `simp` (4.35.0); Namensraum
  Can464.DSmall.FurediSane; Aussagen in eigener Datei; build.txt aus Job-Log rekonstruiert;
  Budget 1 Sitzung ca. 50 min, 2 Actions-Laeufe (37, 38), 0 Subagenten, 0 Fremdmodell
unverified: Gleichwertigkeit furedi_sane_deletion = Fueredi Thm. 2.1 (Angabe Gardiner, Artikel
  ungelesen; fuer Satz D unerheblich, da FurediOutstanding in Lean bewiesen); kein Pruefer nach Protokoll 5
repro: cd ziele/can-464/lean && lake exe cache get && lake build
  -> "Build completed successfully (9095 jobs)"; build.txt Lauf 38 (rekonstr.) SHA-256 a969a9c4…513226,
  .gz bbd1052a…752097; DSmallFurediSaneChallenge.lean SHA-256 24bb771d…06c29
decision_question:
  A) Pruefer auf SatzDUnconditional/SatzDNoPlaneUnconditional: Formel q^3 + D(q) <= N ohne Annahme;
     Vorhersage: Bindung und Axiome bestaetigt; Tabellenwert S1 Belegart A nach Pruefung
  B) Stufe 3 Tabellenwerte D(q), q = 3..25 ungerade, per decide: Formel wie A;
     Vorhersage: kleiner Folgeauftrag; Tabellenwert 6,10,11,17,17,23,23,29,29,35,35,41 ohne Annahme
  C) Abschluss ohne Pruefer: Status bleibt behauptet; Tabellenwert S1 Belegart B
```
