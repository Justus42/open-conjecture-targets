# Prüfvermerk PALOMAR-R1, Stufe 2 (Einträge A und D)

- Datum: 07.12.2026. Rolle: Prüfer nach Protokoll §5, eigene Sitzung, an Stufe 0 und 1 nicht beteiligt.
- Prüfgegenstand: `Justus42/combinatorics-lean`, Ordner `bush-excess/`, `main @ 92bb182a51f05623ede19e8aa1e3afeb5aa9bd66`.
- Vergleichsquellen: Manuskript `Justus42/covering-arrays-theory`, `docs/manuskript/r1_manuskript.tex`,
  `main @ a617c2f` (Datei bytegleich mit `40b8d04`, SHA-256 `d74d15b2cb7e87ad54568f9c1fdfda1f1d9a78e126d7b98ffe221d6ea5d255b8`);
  `can-464`-Quelle `Justus42/open-conjecture-targets`, `ziele/can-464/lean/Can464/`, `main @ 051fc88`.
- Gelesen: `PROTOKOLL.md` §5, `ziele/can-464/ZIEL.md` (Nr. 7 und Steckbrief), `docs/fernziel/AUFTRAG_PALOMAR_R1.md`,
  die Lean-Dateien, YAML-, JSON- und README-Dateien des Prüfgegenstands, das Manuskript.
  Nicht gelesen: `STATUS.md`, `versuche/`, andere `pruefvermerke/` (gesperrt).

## Ergebnis

Alle sechs Punkte für beide Einträge bestanden. Die acht Lean-Aussagen stimmen mit dem Manuskript
und mit `can-464` überein; die Abweichungen in der Form sind dokumentiert und mathematisch gleichwertig
oder stärker. Zwei Hinweise ohne Einfluss auf das Urteil (H1, H2 unten).

| Punkt | A | D |
|---|---|---|
| 1 Frischer Checkout, CI auf `main`, Build-Log mit SHA-256 | bestanden | bestanden |
| 2 `#print axioms`, `sorry` nur in den Challenge-Dateien | bestanden | bestanden |
| 3 Ersatz für §5.1 Punkt 3 (ZIEL.md Nr. 7) | bestanden | bestanden |
| 4 Aussagen gegen Manuskript und `can-464`, samt Definitionen | bestanden | bestanden, mit Hinweis H1 |
| 5 `formalization.yaml` | bestanden | bestanden |
| 6 Palomar-Vortest auf `main` | bestanden | bestanden |

## 1. Frischer Checkout und CI

- Eigener frischer Klon von `main` (`git clone --branch main`), HEAD `92bb182`.
- Workflow `Lean build` von mir auf `main` angestoßen: Lauf **47825015220**, Job 146648958308,
  Ergebnis **success**. Checkout im Lauf: `92bb182a51f05623ede19e8aa1e3afeb5aa9bd66`.
  Lean 4.35.0 (`eb6cafb`), Lake 5.0.0, Mathlib `v4.35.0`. `Build completed successfully (9082 jobs)`.
- Volles Build-Log `build.txt`: SHA-256 laut Lauf
  `1b8a44f0822af6b58ca75ce288c8d53eec90fa911287d13a60ff1f823e2e0ce5`, 74 Zeilen.
  Ich habe die Datei aus dem base64-Block des Job-Logs selbst zurückgewonnen: gleicher Hash.
  Artefakt `build-txt-bush-excess` (ID 16062547285, Zip-Digest `2f713ffc…7904`): Download vom
  Blob-Host durch den Proxy dieser Sitzung gesperrt, nicht umgangen. Der Hash oben stammt daher
  aus dem Job-Log, nicht aus dem Artefakt.
- Alle Torschritte grün: Quellregeln, SHA-256 der 22 unverändert kopierten `Can464`-Dateien,
  `compare_statements.py` samt Selbsttest, Verbot `native_decide`, Axiom-Tor, Sorry-Tor.
- **Negativkontrolle** (Lauf **47825019801**, `negative_control = true`): Lauf schlägt fehl, und zwar
  aus den richtigen Gründen: Axiom-Tor meldet `negativeControlAxiom` und 9 statt 8 Zeilen,
  Sorry-Tor meldet `sorry` außerhalb der Challenge-Dateien (build.txt SHA-256 `a7dc05db…76ff`).
- Eigene Gegenprobe: Die 22 Dateien sind bytegleich mit `open-conjecture-targets @ 051fc88`;
  `K3CouplingChain.lean` weicht nur ab durch den entfernten Import `Can464.Challenge` und das
  entfernte Lemma `isCoveringArray_iff`, das im Projekt nirgends benutzt wird.

## 2. Axiome und `sorry`

Aus `build.txt` (Lauf 47825015220), `Checks.lean` Zeilen 25 bis 32, alle acht:

| Theorem | Axiome |
|---|---|
| `BushExcess.parity_lemma` | propext, Classical.choice, Quot.sound |
| `BushExcess.coupling_bound` | propext, Classical.choice, Quot.sound |
| `BushExcess.theoremA_finite` | propext, Classical.choice, Quot.sound |
| `BushExcess.theoremA_limit` | propext, Classical.choice, Quot.sound |
| `BushExcess.corollaryB` | propext, Classical.choice, Quot.sound |
| `BushExcess.triples_lemma` | propext, Classical.choice, Quot.sound |
| `BushExcess.theoremD` | propext, Classical.choice, Quot.sound |
| `BushExcess.theoremD_no_plane` | propext, Classical.choice, Quot.sound |

`declaration uses sorry` steht genau achtmal im Log: `ChallengeA.lean` Zeilen 121, 135, 146, 159, 171
und `ChallengeD.lean` Zeilen 94, 107, 116, also genau die acht Challenge-Theoreme. Sonst keins.
Eigene Textsuche über alle `.lean`-Dateien: kein `sorry` außerhalb der Challenge-Dateien (nur in
Kommentaren), kein `axiom`, kein `native_decide`, kein `implemented_by`/`extern`/`unsafe`.
Die Lösungsdateien binden jedes Theorem an den `can-464`-Beweis; `Checks.lean` prüft zusätzlich die
Rückrichtung (`example : Can464.… := BushExcess.…`) und jede Definition per `rfl`/`Iff.rfl`. Alles baut.

## 3. Ersatz für §5.1 Punkt 3 (ZIEL.md Nr. 7)

Die Aussagen stammen nicht aus formal-conjectures. Nach ZIEL.md Nr. 7 tritt an die Stelle des
wörtlichen Vergleichs der Vergleich der Aussage-Datei mit der Prosa durch einen eigenen Prüfer;
der Auftrag PALOMAR-R1 (Stufe 0 Punkt 4, Stufe 2) überträgt das auf `ChallengeA.lean` und
`ChallengeD.lean`, verglichen mit dem Manuskript und mit `can-464`. Diesen Vergleich habe ich
durchgeführt (Punkt 4). Ich war an Stufe 0 und 1 nicht beteiligt.

Formaler Hinweis: ZIEL.md Nr. 7 nennt wörtlich nur `Challenge.lean`/`B3Challenge.lean` und die
Beweisketten B1 bis B3. Die Übertragung auf PALOMAR-R1 steht im Auftrag, nicht in ZIEL.md.
Den Bauplan-Vorschlag aus Stufe 0 (`versuche/`) habe ich nicht gelesen (gesperrt).

## 4. Aussagen Zeile für Zeile

### 4a. Textgleichheit mit `can-464` (eigenes Skript)

Eigenes Vergleichsskript (unabhängig von `tools/compare_statements.py`), Leerraum normalisiert:
alle acht Aussagen textgleich zur Quelle (`ParityLemma`, `CouplingBound`, `K4FinBound81`,
`K4LimitBound`, `K4Corollary`, `TriplesLemma`, `SatzDUnconditional`, `SatzDNoPlaneUnconditional`);
alle Definitionen in `ChallengeA/D` gleich `BushExcess/Defs.lean`, diese gleich der Quelle. Einzige
Textabweichung: `transversalTriples` in `DSmallChallenge.lean` hat explizite Binder `{P ι : Type}`,
in `Defs` universenpolymorph; Rumpf gleich, `rfl` in `Checks.lean` baut.
Negativkontrolle des Skripts: `3 ≤ q` in `theoremD` künstlich zu `2 ≤ q` geändert, Skript meldet `DIFF`.

### 4b. Definitionen gegen das Manuskript

| Lean | Manuskript | Urteil |
|---|---|---|
| `IsCoveringArray N t k q A` | Einleitung: jede vorgeschriebene Belegung auf je `t` Spalten in mindestens einer Zeile; Zeilen indiziert, Wiederholungen erlaubt | stimmt. `T` ist eine `t`-Menge von Spalten, `u` jede Belegung, `A : Fin N → …` erlaubt gleiche Zeilen. `k ≥ t`, `q ≥ 2` fehlen in der Definition; in allen acht Aussagen folgt `k ≥ t` aus den Voraussetzungen, `q ≥ 2` aus `q ≥ 3` bzw. ist in der Zusatzaussage explizit |
| `agreeCount`, `colCount` | `n_J(u)`, `n_i(a)` bei `u = r|_J` | stimmt |
| `colExcess`, `tripleExcess` | `e_i(a) = n_i(a) − q²`, `m_J(u) = n_J(u) − 1` | stimmt (in `ℤ`) |
| `rowS`, `rowH` | `S = Σ_i e_i`, `H = Σ_{|J|=3} m_J` an der Zeile `r` | stimmt |
| `blockDegree`, `transversalTriples`, `transversalExcess` | `ρ(x)`, `T_σ = Σ_B C(h_B, 3)`, `D_σ = Σ_{x∈X}(ρ(x) − q − 1)`, Blöcke gezählt mit Vielfachheit | stimmt |
| `tripleL q = (q+3)/4` | `L = ⌈q/4⌉` | stimmt für alle `q ∈ ℕ` |
| `ceilDiv`, `dBound` | `D(q) = min{2q, ⌈q²(q−1)L/(C(q+1,3) − L)⌉}` | stimmt; Nenner `> 0` für `q ≥ 3`. Positivkontrolle: `dBound` für ungerade `q` von 7 bis 33 gleich der Spalte „Thm. D“ in Tabelle `tab:bounds` |
| `HasProjectivePlaneOfOrder q` | „es gibt eine projektive Ebene der Ordnung `q`“ | stimmt: Mathlibs `Configuration.ProjectivePlane` (Standardaxiome mit Nichtentartung), endlich, `order = q`. Nicht leer erfüllbar: Für `q = 2` existiert ein `CA(8; 3, 4, 2)` (gerade Gewichte), also erzwingt das bewiesene `theoremD_no_plane` selbst `HasProjectivePlaneOfOrder 2` (Herleitung, nicht in Lean geprüft) |

### 4c. Aussagen

| Lean | Manuskript | Voraussetzungen | Urteil |
|---|---|---|---|
| `parity_lemma` | Lemma 1, Beweis: Schnittungleichung `4T_σ ≥ q − 1/q − 2D_σ` für eine Blockfamilie auf `q²+q+1` Punkten, Blöcke der Größe `q+1`, jedes Paar überdeckt, `|X| = q+2` | `Odd q`, `card P = q²+q+1`, Blöcke `q+1`, jedes Paar verschiedener Punkte in mindestens einem Block, `X.card = q+2`; Wiederholungen erlaubt | stimmt (mal `q` multipliziert). Im Manuskript Beweisschritt, nicht eigene Aussage; in den Abweichungen genannt |
| `coupling_bound` | Lemma 1: `H + S/2 ≥ (q−1)(q²−1)/(4q)` auf jeder Zeile; Rahmen §2: `k = q+2`, ungerades `q ≥ 3` | `3 ≤ q`, `Odd q`, `CA(N; 3, q+2, q)`, jede Zeile `r` | stimmt (mal `4q`) |
| `theoremA_finite` | Satz A: ungerades `q ≥ 81`, `9(N − q³)² > q³` | `81 ≤ q`, `Odd q`, `CA(N; 3, q+2, q)` | stimmt wörtlich (in `ℚ`). Die Form `N − q³ > q^{3/2}/3` braucht `N ≥ q³`, nicht formalisiert, dokumentiert |
| `theoremA_limit` | Satz A, `eq:limit`, und die wurzelfreie Fassung am Ende von §3 | `x, α, γ > 0` rational, `(2000/729)x⁴ < α⁴`, `(5/3)x² < γ²`, `α + γ < 1`; dann `q₀` mit `x²q³ < (N − q³)²` für ungerade `q ≥ q₀` und jedes CA | stimmt wörtlich mit der wurzelfreien Fassung. Gleichwertigkeit zum `liminf` (nachgerechnet, Herleitung): solche `α, γ` gibt es genau für `x < c_*`; mit `N ≥ q³` folgt `Δ_q > x q^{3/2}` schließlich, also `liminf ≥ c_*`, und umgekehrt. Voraussetzungen erfüllbar (z. B. `x = 0,3`), also nicht leer. Nicht formalisiert, dokumentiert |
| `corollaryB` | Korollar B: `t ≥ 3`, ungerades `q ≥ 81`, `k ≥ q + t − 1`, `Δ(t,k,q) > q^{t−3/2}/3`; formalisiert als `q^{2t−3} < 9(N − q^t)²` | `3 ≤ t`, `81 ≤ q`, `Odd q`, `q + t − 1 ≤ k`, `CA(N; t, k, q)` | stimmt (ℕ-Subtraktionen `2t − 3`, `q + t − 1` unkritisch wegen `t ≥ 3`, `q ≥ 81`) |
| `triples_lemma` | Lemma 2 (Gardiner): `X` mit `q+2` Punkten in einer projektiven Ebene ungerader Ordnung `q ≥ 3`; `o ≤ 4T`, `q² − 1 ≤ (4q−2)T`, insbesondere `T ≥ ⌈q/4⌉` | `Odd q`, `3 ≤ q`, `card P = q²+q+1`, Blöcke `q+1`, jedes Paar in **genau** einem Block, `X.card = q+2` | stimmt für den Schlusssatz `T ≥ ⌈q/4⌉`. Die Kodierung ist genau eine projektive Ebene der Ordnung `q` (2-(q²+q+1, q+1, 1)-Design; `∃!` schließt doppelte Blöcke aus), `T` zählt kollineare Tripel. Siehe H1 |
| `theoremD` | Satz D: ungerades `q ≥ 3`, `Δ_q ≥ D(q)` | `Odd q`, `3 ≤ q`, `CA(N; 3, q+2, q)`; `q³ + dBound q ≤ N` in `ℕ` | stimmt. „Insbesondere `Δ_q ≥ (3q−1)/2`“ nicht formalisiert, dokumentiert. Keine Füredi-Voraussetzung mehr (anders als `SatzD` in `can-464`) |
| `theoremD_no_plane` | Satz D, letzter Satz: ohne projektive Ebene der Ordnung `q` gilt `Δ_q ≥ 2q` (im Rahmen ungerades `q ≥ 3`) | `2 ≤ q`, `¬HasProjectivePlaneOfOrder q`, `CA(N; 3, q+2, q)` | stimmt, stärker (`q ≥ 2`, ohne `Odd`), dokumentiert |

Wiederholte Zeilen: in allen Aussagen erlaubt (Funktion auf `Fin N`), wie im Manuskript („Rows are
indexed, and repeated rows are allowed“). Keine Voraussetzung fehlt, die das Manuskript verlangt;
die zusätzlichen in Lean (keine) bzw. die abgeschwächten (`q ≥ 2` in der Zusatzaussage) machen die
Aussage nur stärker.

## 5. `formalization.yaml`

| Prüfpunkt | A (`bush-excess/formalization.yaml`) | D (`bush-excess/entry-d/formalization.yaml`) |
|---|---|---|
| Herkunft | Manuskript als einzige Hauptquelle, `type: original-proof`, `relationship: other`; Bush, CKRS, Gardiner nur `background` → **original** | CKRS Thm 8.1 `adapts`, Gardiner `adapts` (MIT), Manuskript `preprint`/`other` → **quellenbasiert** |
| Quellen | Manuskript mit Commit `40b8d04` und SHA-256 (von mir nachgerechnet, stimmt, gleich `main`); Bush 1952, CKRS 2010, Gardiner (Zenodo-DOI, Commit `5f6e50d`) | CKRS 2010, Gardiner (Commit, Pfad `Deletion.lean`), Füredi 1989, Sane 1991, Manuskript; bibliografische Angaben stimmen mit dem Literaturverzeichnis des Manuskripts überein |
| Autoren | Justus Jeserigk, ORCID 0000-0002-4796-075X; ebenso `responsible_maintainers` | gleich |
| `automation.methods` | vorhanden: `agent`, Claude/ChatGPT/Gemini, Claude Code, Werkzeug- und Kostenangaben, „not tracked“ ehrlich angegeben | gleich |
| Lizenz | `Apache-2.0`; `LICENSE` im Wurzelordner ist Apache 2.0; Kopfzeilen der Lean-Dateien verweisen darauf | gleich |
| MIT-Vermerk Gardiner | A benutzt keinen Code von Gardiner (so vermerkt) | `Can464/DSmallFurediSane.lean` trägt den vollständigen MIT-Text, Herkunft, Commit, Dateipfade und Änderungsliste. Gegenprobe: `LICENSE` von `renidrag/covering @ 5f6e50d` geladen (SHA-256 `0374ea1f…b064`), Wortlaut stimmt mit dem Vermerk überein. Wurzel-README nennt die Ausnahme. `related_formalizations: builds-on` |

Schema-Gültigkeit prüft der Palomar-Vortest (Punkt 6).

## 6. Palomar-Vortest

Workflow `Palomar preflight` (Palomars wiederverwendbarer Verifier, `PalomarSubmission @ e54accd`,
Profil `palomar-standard-v1`, nur Vorhersage, keine Einreichung) von mir auf `main` angestoßen:

| Eintrag | Lauf | Job `verify` | Schritt „lake comparator and challenge provenance audit“ | Schlussprüfung | Mechanischer Bericht (Artefakt) |
|---|---|---|---|---|---|
| A (`comparator-a.json`, `formalization.yaml`) | **47825025523** | 146649112713, success | success (12:57:24 bis 13:00:48 UTC) | „Fail the run when verification did not pass“: success | `mechanical-report-bushexcessa1`, ID 16061662648, `sha256:454e6940…98c1` |
| D (`comparator-d.json`, `entry-d/formalization.yaml`) | **47825030718** | 146649085555, success | success (12:58:20 bis 13:01:46 UTC) | success | `mechanical-report-bushexcessd1`, ID 16062861134, `sha256:cab32d74…3ea2` |

Beide Läufe auf Commit `92bb182`, Toolchain `leanprover/lean4:v4.35.0`, Modus `full`.
Den Inhalt der Berichte (JSON) konnte ich nicht lesen: Der Artefakt-Host ist für diese Sitzung
gesperrt, nicht umgangen. Urteil daher nur aus den Schrittergebnissen; die Schlussprüfung des
Verifiers bricht den Lauf ab, wenn die Verifikation nicht besteht. Ein früherer Lauf
(47823203776, Eintrag A, nicht von mir) war ebenfalls grün.

## Hinweise (ohne Einfluss auf das Urteil)

- **H1 (D, Lemma 2):** Lean formalisiert von Lemma 2 nur den Schluss `T(X) ≥ ⌈q/4⌉`, nicht
  `o ≤ 4T(X)` und `q² − 1 ≤ (4q−2)T(X)`. Das Manuskript (§ Formalization) sagt richtig „the triple
  bound of Lemma 2“; `alignment` in der YAML nennt nur `T(X) ≥ ceil(q/4)`. Aber: Abschnitt
  „Differences from the manuscript's wording“ in `ChallengeD.lean` und `fidelity` in
  `entry-d/formalization.yaml` erwähnen das nicht, und die KI-Erklärung des Manuskripts (Punkt 1)
  sagt pauschal „Lemma 2 … machine-checked“. Vorschlag: je ein Satz Ergänzung. Keine Änderung der
  Aussage nötig.
- **H2 (Manuskript):** „Data availability“ und `\bibitem{LeanRepo}` verweisen noch auf
  `open-conjecture-targets @ 4538cc3`, nicht auf `combinatorics-lean`. Für die Einreichung ohne Belang,
  vor Zenodo anpassen. Kopfkommentar der Datei sagt „F1“, der Auftrag „F2“; die Aussagen von Lemma 1,
  Satz A, Korollar B, Lemma 2, Satz D sind seit F2 (`ee32875`) unverändert.

## Abweichungen und eigene Fehler

- Branch heißt `ccr-0c2260ff-cc054n` (von der Sitzungsumgebung vorgegeben), nicht
  `can-464/PALOMAR-R1-S2` nach CLAUDE.md Regel 4; der PR-Titel beginnt mit dem Kürzel.
- Artefakt-Download gesperrt (siehe Punkt 1); Hash aus dem Job-Log gegengeprüft.
- Kein lokaler Lean-Build versucht; maßgeblich ist nach §5.1 Punkt 1 der Actions-Lauf aus frischem Checkout.
- Gleichwertigkeiten (Grenzwert, `N − q³ > q^{3/2}/3`, Nicht-Leere von `HasProjectivePlaneOfOrder`)
  sind von mir nachgerechnet, Belegart Herleitung.
- Keine Fremdmodell-Anfragen. Keine Subagenten.

## Offene Punkte

- H1 und H2 (redaktionell).
- Status „geprüft“ setzt der Koordinator.

## Empfehlung

Weiter: Einträge A und D erfüllen §5.1 Punkte 1, 2, 4 und den Ersatz für Punkt 3. Einreichung durch
Justus möglich; H1 vorher in einem Satz nachtragen empfohlen, nicht zwingend.

## HANDOVER

- **Ergebnis:** PALOMAR-R1 Stufe 2: Einträge A und D bestehen alle sechs Prüfpunkte (§5.1 Punkte 1, 2, 4
  und Ersatz für Punkt 3). Hinweise H1 (Lemma 2 nur im Schlusssatz formalisiert, in den
  Abweichungslisten nicht genannt) und H2 (Manuskript verweist noch auf das alte Lean-Repo) sind redaktionell.
- **Belege:** `combinatorics-lean @ 92bb182`; Läufe 47825015220 (Build, grün, `build.txt` SHA-256
  `1b8a44f0822af6b58ca75ce288c8d53eec90fa911287d13a60ff1f823e2e0ce5`), 47825019801 (Negativkontrolle,
  rot wie verlangt), 47825025523 (Vortest A, grün), 47825030718 (Vortest D, grün); Manuskript
  `covering-arrays-theory @ a617c2f` (= `40b8d04`); Quelle `open-conjecture-targets @ 051fc88`.
- **Nicht gemacht:** keine Änderung an `combinatorics-lean`, keine Einreichung, keine Fremdmodelle,
  keine Subagenten. Mechanische Palomar-Berichte und Build-Artefakt nicht geladen (Host gesperrt).
- **Nächster Schritt:** Koordinator setzt den Status; Justus entscheidet über H1 und die Einreichung.

---

# Nachtrag N1: `triples_parity_bound` (Eintrag D)

- Datum: 07.12.2026. Rolle: Prüfer nach Protokoll §5, eigene Sitzung, an Stufe 0 und 1 und am Nachtrag
  nicht beteiligt.
- Prüfgegenstand: nur der Unterschied `Justus42/combinatorics-lean` `92bb182` → `main @ 85daee89d6887dd0a846002d13f83ae313b24484`
  (Commits `d07abb5`, `3d4a5ce`, Merge PR #2): neues Theorem `BushExcess.triples_parity_bound`,
  neue Dateien `BushExcess/GardinerParity.lean` (übernommen von Gardiner) und `BushExcess/TriplesParity.lean`
  (Brücke), Änderungen an `ChallengeD.lean`, `SolutionD.lean`, `Checks.lean`, `comparator-d.json`,
  beiden YAML-Dateien, READMEs, `lakefile.toml`, `tools/compare_statements.py`. Workflows unverändert.
- Vergleichsquellen: Manuskript `Justus42/covering-arrays-theory`, `docs/manuskript/r1_manuskript.tex`,
  `main @ 2da7090` (Datei zuletzt geändert in `5280c8e`, SHA-256 `af31bc3d…cbea1`). Der Text von Lemma
  „Gardiner“ samt Beweis ist bytegleich in `40b8d04`, `a617c2f` und `2da7090` (SHA-256 des Abschnitts
  `51ebe545…131b`). Gardiners Quelle `renidrag/covering @ 5f6e50d699824ff72233d38e6250fb71915a5be6`,
  selbst geladen von GitHub.
- Gelesen: `PROTOKOLL.md` §5, `ziele/can-464/ZIEL.md` Nr. 7 und 6, dieser Prüfvermerk, der Diff, das
  Manuskript (Lemma 2, Satz D, Bemerkung „Order seven“, Abschnitt Formalization), Gardiners Quelldateien.
  Nicht gelesen: `STATUS.md`, `versuche/`, andere `pruefvermerke/`.

## Ergebnis N1

Alle sechs Punkte bestanden. `triples_parity_bound` sagt genau `q² − 1 ≤ (4q − 2)·T(X)` aus Lemma 2
für ungerades `q ≥ 3`, nicht stärker, nicht schwächer; die acht bisherigen Aussagen sind textgleich zu
`92bb182`; die übernommene Datei ist wörtlich Gardiners Code. Der frühere Hinweis H1 ist erledigt.
Neu drei redaktionelle Hinweise (H3 bis H5), H3 betrifft das Manuskript und sollte vor der
Einreichung erledigt sein.

| Punkt | Ergebnis |
|---|---|
| 1 CI auf `main`, frischer Checkout, Build-Log mit SHA-256 | bestanden |
| 2 `#print axioms` (9 Theoreme), `sorry` nur in den Challenge-Dateien | bestanden |
| 3 Ersatz für §5.1 Punkt 3 (ZIEL.md Nr. 7) | bestanden |
| 4 Aussage gegen Manuskript; acht alte Aussagen textgleich | bestanden |
| 5 Übernommene Datei wörtlich, MIT-Vermerk, Kopf `ChallengeD.lean`, YAML D | bestanden, Hinweise H4, H5 |
| 6 Palomar-Vortest D auf `main` | bestanden |

## N1.1 CI

- Workflow `Lean build` von mir auf `main` angestoßen: Lauf **47831559116**, Job 146671499987,
  **success**. Checkout im Lauf `85daee89d6887dd0a846002d13f83ae313b24484` (frischer `actions/checkout`,
  Tiefe 1). Lean 4.35.0 (`eb6cafb`), Lake 5.0.0, `Build completed successfully (9084 jobs)`.
  `BushExcess.GardinerParity`, `BushExcess.TriplesParity`, `SolutionD`, `Checks` werden gebaut.
- `build.txt`: SHA-256 laut Lauf `c1782a05d6e44093743ebfd3e3c5d715c1c38a385d618d848362347d02c497da`,
  100 Zeilen. Aus dem base64-Block des Job-Logs selbst zurückgewonnen: gleicher Hash. Artefakt
  `build-txt-bush-excess` (ID 16065326102, Zip-Digest `sha256:75dbd5f3…0305`) nicht geladen
  (Blob-Host für diese Sitzung gesperrt, nicht umgangen).
- Torschritte grün: Quellregeln, SHA-256 der `Can464`-Kopien, `compare_statements.py` samt Selbsttest
  (alle neun Veränderungen erkannt, darunter die drei neuen für `triples_parity_bound`), Verbot
  `native_decide`, Axiom-Tor, Sorry-Tor.
- Keine neue Negativkontrolle des Workflows: Workflow-Dateien seit `92bb182` unverändert, die
  Negativkontrolle aus dem Hauptvermerk (Lauf 47825019801) gilt fort. Die Tore zählen die erwartete Zahl
  aus `comparator*.json` (jetzt 9 bzw. 5 + 4), sie wären also bei einem fehlenden Eintrag rot geworden.

## N1.2 Axiome und `sorry`

`build.txt`, `Checks.lean` Zeilen 26 bis 34: alle neun Theoreme (`parity_lemma`, `coupling_bound`,
`theoremA_finite`, `theoremA_limit`, `corollaryB`, `triples_lemma`, **`triples_parity_bound`**, `theoremD`,
`theoremD_no_plane`) hängen nur von `propext`, `Classical.choice`, `Quot.sound` ab. Axiom-Tor: „OK, 9 lines“.
`declaration uses sorry` genau neunmal: `ChallengeA.lean` 121, 135, 146, 159, 171 und `ChallengeD.lean`
97, 111, 124, 133; das sind genau die Zeilen von `triples_lemma`, `triples_parity_bound`, `theoremD`,
`theoremD_no_plane`. Sorry-Tor: „ChallengeA 5, ChallengeD 4, OK“. Eigene Textsuche in
`GardinerParity.lean`, `TriplesParity.lean`, `SolutionD.lean`: kein `sorry`, `admit`, `axiom`,
`native_decide`, `implemented_by`, `extern`, `unsafe`.

## N1.3 Ersatz für §5.1 Punkt 3

ZIEL.md Nr. 7 (letzter Absatz, Entscheidung Justus 07.12.2026) legt fest: `triples_parity_bound` hat
keine Quelle in `can-464` und wird nur mit dem Manuskript verglichen. Das ist hier geschehen (N1.4).
Ich war an Stufe 0 und 1 und am Nachtrag nicht beteiligt. `ChallengeD.lean` importiert weiter nur
Mathlib; `comparator-d.json` nennt genau die vier Theoreme von `ChallengeD.lean` in derselben Reihenfolge
(auch vom CI-Skript geprüft).

## N1.4 Aussage `triples_parity_bound`

Lean (`ChallengeD.lean` Zeile 111, textgleich in `SolutionD.lean`, eigenes Skript):
für `P ι : Type`, `Fintype P`, `DecidableEq P`, `Fintype ι`, `q : ℕ`, `B : ι → Finset P`, `X : Finset P`
mit `Odd q`, `3 ≤ q`, `card P = q² + q + 1`, `∀ b, |B b| = q + 1`, jedes Paar verschiedener Punkte in
**genau** einem Block (`∃!`), `|X| = q + 2` gilt `q ^ 2 - 1 ≤ (4 * q - 2) * transversalTriples B X`.

| Manuskript (Lemma „Gardiner“, `lem:triples`) | Lean | Urteil |
|---|---|---|
| projektive Ebene, Ordnung `q` | `q² + q + 1` Punkte, Blöcke der Größe `q + 1`, jedes Paar in genau einem Block | gleichwertig: ein 2-(q²+q+1, q+1, 1)-Design ist eine projektive Ebene der Ordnung `q` und umgekehrt (Standard; Blockzahl und Schnitt zweier Blöcke folgen durch Zählen; `∃!` schließt doppelte Blöcke aus). Herleitung, gleiche Kodierung wie bei `triples_lemma` im Hauptvermerk |
| `q` ungerade, `q ≥ 3` | `Odd q`, `3 ≤ q` | gleich |
| `X` mit `q + 2` Punkten | `X.card = q + 2` | gleich |
| `T(X)` = Zahl kollinearer Tripel | `Σ_b C(|B b ∩ X|, 3)` (`transversalTriples`, Definition unverändert) | gleich in einer Ebene: ein Tripel liegt höchstens auf einer Geraden, sonst läge ein Paar auf zwei. In Lean ist das Gardiners `collinear_count`, in der Brücke benutzt |
| `q² − 1 ≤ (4q − 2)T(X)` | `q ^ 2 - 1 ≤ (4 * q - 2) * …` in `ℕ` | gleich: für `q ≥ 3` sind beide Differenzen positiv, keine Abschneidung (im Docstring und in `fidelity` genannt) |
| `o ≤ 4T(X)` | nicht formalisiert | dokumentiert (Kopf `ChallengeD.lean`, README, YAML `scope`, `fidelity`, `alignment`). Die Angabe „nur in der Bemerkung zu `q = 7` benutzt“ stimmt: im Manuskript erscheint `o ≤ 4T(X)` außerhalb des Lemmas nur in Remark „Order seven“; der Beweis von Satz D benutzt nur `T(X) ≥ L` |

Keine Voraussetzung fehlt, keine ist zusätzlich. Einschränkung auf `Type` (Universum 0) wie bei
`triples_lemma`, für endliche Ebenen ohne Belang.
Zahlenkontrolle (eigenes Skript, alle `(q+2)`-Mengen): PG(2,3) 1287 Mengen, min `T = 1`, keine
Verletzung; PG(2,5) 2 629 575 Mengen, min `T = 2`, keine Verletzung. Negativkontrolle: mit `T − 1`
statt `T` meldet das Skript in PG(2,3) 468 Verletzungen. Belegart: Rechnung, nur Plausibilität.

Acht bisherige Aussagen: eigenes Skript (Leerraum normalisiert) über `ChallengeA/D` und `SolutionA/D`
bei `92bb182` und `85daee8`: alle acht textgleich, einziges neues Theorem `triples_parity_bound`.
`ChallengeA.lean`, `SolutionA.lean`, `BushExcess/Defs.lean`, `Can464/` byteweise unverändert
(`git diff --quiet`). In `ChallengeD.lean` sind außer dem neuen Theorem nur Kommentarzeilen geändert.

## N1.5 Übernommene Datei, Lizenz, Kopf, YAML

- **Wörtlich:** eigenes Skript (nicht das des Projekts): jeder der 19 Blöcke mit Marke
  `-- Source: <Datei> (lines a-b)` stimmt Zeile für Zeile mit `renidrag/covering @ 5f6e50d`, `lean/<Datei>`,
  Zeilen a bis b überein (insgesamt 9 Quelldateien, 361 Zeilen). Einzige Textänderung in Blöcken:
  Parity.lean Zeile 6 `open Finset Internal` → `open Internal`, in der Marke erklärt. Außerhalb der
  Blöcke stehen nur `namespace`/`section`/`end`/`open Finset` sowie eingefügte Leerzeilen zwischen
  Teilbereichen; kein anderer Code. Unterräume `Multicover`, `ExactDesign`, `Internal` wie in der Quelle;
  `CoveringDesigns` und `CoveringDesigns.ProjectiveLinkBounds` zusammengelegt in `BushExcess.GardinerParity`
  (im Kopf genannt). Nicht übernommen: `collinear_lower_bound` (Parity.lean Zeilen 137–142), im Kopf
  genannt. Negativkontrolle des Skripts: `exact hout.trans hc` → `exact hc.trans hout` wird als
  `MISMATCH` gemeldet.
- **MIT-Vermerk:** Der Text im Kopf ist bytegleich mit `LICENSE` der Quelle (SHA-256 `0374ea1f…b064`).
  Herkunft (Repo, voller Commit, alle neun Dateipfade) und Änderungsliste stehen im Kopf;
  `THIRD_PARTY_NOTICES.md` der Quelle stellt die Lean-Beweise unter MIT. Wurzel-README nennt die Datei
  als Ausnahme mit eigener Lizenz. Brücke `TriplesParity.lean` ist eigener Code (Apache-2.0).
- **Kopf `ChallengeD.lean`:** Abschnitt „Differences“ beschreibt Lemma 2 zutreffend (scharfe Form und
  `T ≥ ⌈q/4⌉` formalisiert, `o ≤ 4T(X)` nicht); Docstring des Theorems zutreffend. Kleinigkeit H4.
- **`entry-d/formalization.yaml`:** `description`, `sources` (Gardiner `adapts`, Pfad `Parity.lean`,
  MIT), `related_formalizations`, `status.scope`, `main_results`, `fidelity`, `alignment` beschreiben
  Lemma 2 zutreffend. Der frühere Hinweis **H1 ist damit erledigt**. Kleinigkeit H5.

## N1.6 Palomar-Vortest D

Workflow `Palomar preflight`, Eingabe `entry = d`, von mir auf `main` angestoßen: Lauf **47831563454**,
Commit `85daee8`, Verifier `PalomarSubmission @ e54accd`, Profil `palomar-standard-v1`, Modus `full`,
nur Vorhersage. Job `profile` 146671535084 success; Job `verify` 146671695432 **success**, Schritt
„Run lake comparator and challenge provenance audit“ success (13:35:11 bis 13:37:43 UTC), „Fail the run
when verification did not pass“ success. Mechanischer Bericht `mechanical-report-bushexcessd1`,
Artefakt-ID 16066070480, `sha256:290629ae6616889e4aded6370314f64c173a501f63d61a099bcbbf1d46cd972c`.
Inhalt nicht gelesen (Blob-Host gesperrt, nicht umgangen); Urteil aus den Schrittergebnissen.
Vortest A nicht wiederholt (Eintrag A unverändert, nicht Prüfgegenstand).

## Hinweise N1 (ohne Einfluss auf das Urteil)

- **H3 (Manuskript, vor Einreichung):** `r1_manuskript.tex @ 2da7090`, Abschnitt Formalization, sagt
  „The two intermediate inequalities `o ≤ 4T(X)` and `q² − 1 ≤ (4q − 2)T(X)` … are not formalized
  separately“, und Data availability verweist auf `combinatorics-lean @ 92bb182`. Mit `85daee8` ist die
  zweite Ungleichung formalisiert (`triples_parity_bound`); beides ist jetzt veraltet. Änderung nur im
  CA-Projekt (ZIEL.md Nr. 6), nicht von hier.
- **H4 (`ChallengeD.lean`, Kopf):** „The proofs are in `SolutionD.lean` and the folder `Can464/`“; der
  Beweis von `triples_parity_bound` liegt in `BushExcess/` (richtig beschrieben in `SolutionD.lean` und
  README). Ein Halbsatz.
- **H5 (YAML):** Beide YAML-Dateien nennen das Manuskript weiter mit Commit `40b8d04`. Der Text von
  Lemma 2 ist dort derselbe, also sachlich richtig; nach H3 auf den neuen Commit heben.
- Die Lean-Warnungen in `GardinerParity.lean` (veraltetes `if_true`, `simp` schließt schon, unbenutzte
  Abschnittsvariablen) stammen aus Gardiners Code und bleiben wegen der wörtlichen Übernahme.

## Abweichungen und eigene Fehler N1

- Branch heißt `ccr-be765481-wm7hje` (von der Sitzungsumgebung vorgegeben), nicht nach CLAUDE.md Regel 4;
  der PR-Titel beginnt mit dem Kürzel.
- Artefakte (Build-Log, Palomar-Bericht) nicht geladen, Host gesperrt; Build-Log-Hash aus dem Job-Log
  gegengeprüft.
- Kein lokaler Lean-Build. Gleichwertigkeit „2-Design = projektive Ebene“ ist Herleitung.
- Erster Versuch meines Vergleichsskripts meldete drei Blöcke als abweichend; Ursache waren Leerzeilen
  zwischen Teilbereichen einer Marke, nicht der Code. Skript korrigiert (Bereiche einzeln), dann grün.
- Keine Fremdmodell-Anfragen, keine Subagenten, nichts eingereicht, nichts außerhalb dieser Datei geändert.

## Offene Punkte N1

- H3 bis H5 (redaktionell). Status setzt der Koordinator.

## Empfehlung N1

Weiter: `triples_parity_bound` erfüllt §5.1 Punkte 1, 2, 4 und den Ersatz für Punkt 3; Eintrag D bleibt
in allen Punkten bestanden. Vor der Einreichung H3 im Manuskript erledigen (sonst widerspricht der
Text dem eingereichten Stand).

## HANDOVER N1

- **Ergebnis:** Nachtrag zu Eintrag D (`combinatorics-lean @ 85daee8`) besteht alle sechs Prüfpunkte.
  `triples_parity_bound` = Lemma 2, `q² − 1 ≤ (4q − 2)T(X)`, genau mit den Voraussetzungen des
  Manuskripts; Gardiners Code wörtlich mit vollständigem MIT-Vermerk; die acht alten Aussagen
  unverändert. H1 erledigt; neu H3 (Manuskript veraltet), H4, H5 (Kleinigkeiten).
- **Belege:** Läufe 47831559116 (Build, grün, `build.txt` SHA-256
  `c1782a05d6e44093743ebfd3e3c5d715c1c38a385d618d848362347d02c497da`, 9 Axiomzeilen, 9 `sorry` nur in
  Challenge-Dateien) und 47831563454 (Vortest D, grün, Bericht `sha256:290629ae…972c`);
  Gardiner-Quelle `renidrag/covering @ 5f6e50d`; Manuskript `covering-arrays-theory @ 2da7090`.
- **Nicht gemacht:** keine Änderung an `combinatorics-lean` oder am Manuskript, keine Einreichung,
  keine Fremdmodelle, keine Subagenten. Artefakte nicht geladen (Host gesperrt).
- **Nächster Schritt:** Justus merged diesen PR; Koordinator setzt den Status; H3 an den CA-Chat.
