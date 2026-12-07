# Bauplan PALOMAR-R1, Stufe 0

Datum 07.12.2026. Auftrag `Justus42/covering-arrays-theory`, `docs/fernziel/AUFTRAG_PALOMAR_R1.md`
(`main @ 5248963`, PR #237), von Justus im Chat übergeben, dazu sein Zusatz vom selben Tag
(Repo allgemein benennen, R1 als Unterordner `r1/`, später R3/R4 als zweiter Unterordner). Nur Stufe 0.
Kein Lean-Code geschrieben, kein Build, kein Actions-Lauf, kein Repo angelegt, nichts nach außen.

**Ergebnis vorab.**

1. **Palomars Regeln lassen den Plan zu.** Lean 4.35.0 ist erlaubt (Minimum `v4.35.0-rc2`) und liegt im
   Render-Fenster. Ein Projekt in einem Unterordner ist erlaubt, mehrere Projekte und mehrere Einträge im
   selben Repo auch. Ein angenommenes Muster dafür gibt es (`wispiANt/lean-proofs`, zwei Einträge in zwei
   Unterordnern). Der Plan `covering-arrays-lean` mit `r1/` und später `r3r4/` ist also regelkonform.
2. **Die Form der Aussagen muss sich ändern.** Palomars Comparator vergleicht **Theoreme** gleichen Namens
   in Challenge und Solution. Die Form von `can-464` (`def … : Prop` plus `example : … := …`) reicht dafür
   nicht. Die Challenge braucht `theorem … := by sorry`. Der Text der Aussagen kann dabei gleich bleiben.
3. **Die Herkunftsregel trennt Lemma 2 und Satz D vom Rest.** Palomar verlangt je Eintrag genau eine Herkunft:
   „original“ oder „quellenbasiert“. Lemma 2 ist Gardiners Lemma, Satz D baut laut Manuskript auf Gardiner,
   CKRS und Füredi auf. Mit Lemma 1, Satz A und Korollar B in einem Eintrag wäre die Angabe „original“
   falsch. Vorschlag: **zwei Einträge aus demselben Unterordner `r1/`** (Abschnitt 4.3). Das entscheidet Justus.
4. **Abhängigkeitshülle:** 23 Dateien aus `Can464/`, 5 831 Zeilen. Dazu kommt `Can464/Challenge.lean`
   (B2, 4 × `sorry`). Diese Datei braucht nur `K3CouplingChain.lean`, für ein `Iff.rfl`-Lemma (Zeilen 34–37),
   das sonst niemand benutzt. Vorschlag: Import und Lemma dort streichen, eine Änderung mit Diff in Stufe 1.
   Größte Datei 733 Zeilen. Alle Dateien nutzen schon das Modulsystem.
5. Ein Zugriff war gesperrt: `submit.palomar-registry.org/llms.txt` lieferte am Proxy 403. Das habe ich
   nicht umgangen. Gelesen habe ich `palomar-registry.org/llms.txt` und die offenen Daten unter
   `data.palomar-registry.org`.

## 1. Gelesene Quellen (Stand 07.12.2026, etwa 10:50 UTC)

Repos per `git clone` (öffentlich, ohne Zugangsdaten). „Datei-Commit“ ist der letzte Commit, der die
Datei geändert hat. SHA-256 über die Datei am Kopf-Commit.

**`PalomarRegistry/PalomarPolicy`**, Kopf `c01ec5db34b5b9be4a2ae9e610f3d2797665c1ec` (2026-12-07T05:24+11:00)

| Datei | Datei-Commit | SHA-256 | gelesen |
|---|---|---|---|
| `CONTRIBUTING.md` | `b7307cb` | `652aac173a79da419cfd23d3539e364965099d410a7a55f53a104537694fc77a` | ganz |
| `prompts/04-literature-notability.md` | `bd389d2` | `0c6afc97d937a6b5c7ccabfe43126a2d70e943e780d4c3e2324821ecf8632fb3` | ganz |

**`PalomarRegistry/PalomarSubmission`**, Kopf `e54accd4d2753bddebc7a485cad6f6ca73ec6df5` (2026-12-06T09:27+11:00)

| Datei | Datei-Commit | SHA-256 | gelesen |
|---|---|---|---|
| `README.md` | `e54accd` | `055f932d8381f53c0fb5f424f32d2b7cf604d3822258090224dbecbeb0c87871` | ganz |
| `toolchains.json` | `0c76ead` | `fd40347e4b586e7c42233b35f11efb006d25033b9a7ded9565719edf7aa98354` | ganz |
| `verso-toolchains.json` | `0d96620` | `d6e18f88a39da6ff82222f123a0c56daa1c29b8fe75d90a7e22cba7ce6a3a513` | Fenster |
| `formalization-profile.json` | `0c870d5` | `d695b838bbab69236f6e43afda6bd4d719a91099412351f89c3c2cfeb26d5131` | ganz |
| `verification-profile.json` | `0c76ead` | `94fcd7906a1b6c076c0036d742e1c5add8625e49bb474818ec8924576dbf0caa` | ganz |
| `allowed-challenge-repositories.json` | `07aa6d8` | `bfb114daf5ead308052ccec85b1029aa0c875bebe6eec8f642df57f2ddbd8971` | ganz |
| `browser-preflight-policy.json` | `65f0154` | `d3d0003b7a043695c5cb06c117253e248406e0723bbfe2cac50afb703fa97046` | ganz |
| `docs/comparator-declaration-closure.md` | `612130e` | `077fa287b1105745ce29cd7ba19a15477b6f9f38f0288de149eb127f686928d8` | ganz |
| `tests/fixtures/palomar-template-formalization.yaml` (Vorlage) | `7c1f8cd` | `04f3c577a1315833b7cf04ac8d7c8762689067a527a9cc3ec7f64f2ffbf12e24` | ganz |
| `tests/fixtures/palomar-template-comparator.json` (Vorlage) | `cc30c03` | `ecb5fdece4f95702adc4dc86988c9315717e77ebfbda6d6d420571ddbe42e9fc` | ganz |
| `scripts/source_requirements.py` (Prüfskript, Quelldateien) | `65f0154` | `971950a45500ad8ba8c9061eb51716bc1c38f411ff877c447b6de527b23d2c6d` | Grenzwerte |
| `scripts/verify_submission.py` (Prüfskript, 7 033 Zeilen) | `e54accd` | `85db9c17ed32e6286a73eed12667ffe56fb25f771b593d7a21fa9fd4bb5e11d5` | nur gesucht |
| `scripts/submission_contract.py` (Metadaten, 1 281 Zeilen) | `07a02ba` | `264b7da57bd099b7cd4da15b580b32978671a60b8b396c60920f584176224cc3` | nur gesucht |

Eine eigene Vorlagen-Datei „Vorlagen“ im Wortsinn hat `PalomarSubmission` nicht. Die maßgeblichen Muster sind
die beiden Fixtures oben und `templates/confidential-callers/` (nur für Palomars eigene Läufe, nicht gelesen).
Laut README verweisen beide auf ein Repo `PalomarRegistry/PalomarTemplate` (nicht gelesen).

**Angenommene Einreichungen als Muster** (Register `data.palomar-registry.org`, CC0)

| Eintrag | Repo @ Commit | Warum Muster | gelesene Dateien (SHA-256) |
|---|---|---|---|
| `PALOMAR-2026-12-07-000011` v1, und `PALOMAR-2026-12-06-000069` v1 | `wispiANt/lean-proofs` @ `fb4a5f8e9b24984dd2e8099c7a8b5876463679c5` bzw. `13f574b5…` | **mehrere Projekte in Unterordnern** (`project_path` `tuza-tournaments`, `fractional-triangle-decomposition`), eine Lizenz oben, eigene CI mit `lake comparator` | `LICENSE` `c71d239d…0ab4`, `README.md` `58fd117a…d6d9b`, `tuza-tournaments/Challenge.lean` `19285110…9b7ec7`, `…/Solution.lean` `4e909fa6…c38b`, `…/comparator.json` `596e7d76…4c58`, `…/formalization.yaml` `78fc78fe…9643`, `…/lakefile.toml` `39ade020…84e`, `.github/workflows/ci.yml` `0cbd718d…22e1`, `scripts/verify-comparator.sh` `48d7de67…683a` |
| `PALOMAR-2026-12-07-000027` v1 | `Tyorden/dts-k4-lean` @ `f32e6372c816db078fa116baddff43918f08270f` | **gleiche Toolchain wie wir** (`v4.35.0`, Mathlib `56a0058`), Kombinatorik, Muster für Definitionsdatei mit wortgleicher Kopie in `Challenge.lean` | `LICENSE` `7a728561…16d8`, `Challenge.lean` `4b258275…9056`, `Solution.lean` `99ba94f4…9432`, `comparator.json` `8521e231…a4b1`, `lakefile.toml` `96487abc…b958`, `lean-toolchain` `ca5f1f60…330c`, `DTS/Defs.lean` `246c864f…f1bc`, `README.md` `ff964f43…9e249` |

Registerdaten: `entries/PALOMAR-2026-12-07-000011-v1.json` (SHA-256 `2c99f7f6…1ec`),
`…-2026-12-06-000069-v1.json` (`cc89ae60…537`), `…-2026-12-07-000027-v1.json` (`aeaee5bf…617`);
`palomar-registry.org/llms.txt` (`8475d80e…cff`). Volle Prüfsummen: siehe Anhang A.

Nicht erreicht: `PalomarRegistry/PalomarDatabase` (Klon verlangt Anmeldung), `submit.palomar-registry.org`
(Proxy 403). Nicht gelesen: `docs/specification.md` (verbindlich für Veröffentlichung und Registrierung),
die übrigen Prompts, `verify_submission.py` im Ganzen.

## 2. Abweichungen gegen Protokoll §10 (Stand 26.11.2026)

| Punkt | §10 sagt | Palomar heute | Folge |
|---|---|---|---|
| Toolchain | „mindestens Lean 4.35“, nur Versionen von der Liste | Keine Liste mehr. Jede Release- oder RC-Version ab `v4.35.0-rc2` (`toolchains.json`). Projekt-Toolchain muss **genau** der `lean-toolchain` der gepinnten Mathlib-Revision entsprechen. Render-Fenster: `v4.35.0, v4.36.0, v4.37.0-rc1, v4.37.0-rc2` | `v4.35.0` mit Mathlib `56a0058` (Tag `v4.35.0`) passt. So bei `dts-k4-lean` angenommen |
| Modulsystem | verlangt | bestätigt, für **jede** `.lean`-Datei im ganzen Repo, auch ungenutzte und solche in anderen Unterordnern. Kommentare vor `module` erlaubt | alle 48 Dateien in `Can464/` haben `module`. Auch ein späteres `r3r4/` muss sauber sein |
| Zeilengrenze | „höchstens 10.000 Zeilen“, Lesart offen (Bauplan Satz D, Punkt 4) | **je Datei**, physische Zeilen (`MAX_LEAN_SOURCE_LINES = 10_000` je Datei in `source_requirements.py`) | Frage erledigt. Größte Datei der Hülle 733 Zeilen |
| Challenge | ≤ 1 000 Zeilen, ≤ 100 KiB | bestätigt; **neu:** Warnung über 300 Zeilen oder 32 KiB; jede Datei der gerenderten Seite ≤ 8 MiB; Inline-Anzeige nur bei genau einer Deklaration und ≤ 100 Zeilen | Challenge je Eintrag unter 300 Zeilen halten |
| Challenge-Importe | Lean-Kern, Mathlib, Tau Ceti, CSLib | bestätigt (`allowed-challenge-repositories.json`); Tau Ceti und CSLib als „qualified“ mit Warnung | nur Mathlib |
| Solution | darf öffentliche GitHub-Repos nutzen | bestätigt, Pin auf vollen 40-stelligen SHA; keine Submodule, kein Git LFS, keine `.olean` u. Ä. im Repo, Repo ≤ 500 MiB, `lake-manifest.json` eingecheckt | erfüllt, keine fremden Pakete außer Mathlib |
| **Comparator** | nicht beschrieben | `comparator.json` mit `challenge_module`, `solution_module`, `theorem_names` (nicht leer), `permitted_axioms`; optional `definition_names`, `enable_nanoda` (wird ignoriert). Jedes genannte Theorem muss in der Solution **mit gleichem Namen und gleicher Aussage** stehen; alle Konstanten der Aussage müssen in beiden Umgebungen **identisch** sein (gleiche Namen, gleicher Rumpf) | Form von `can-464` (`def … : Prop`, Bindung per `example`) reicht nicht. Siehe Abschnitt 4.2 |
| Prüfung | — | Lean-Kernel, dazu Pflicht-Zweitkernel con-ron (sonst con-leche), NanoDa nur beratend. Für Toolchains vor 4.37.0-rc2 nimmt Palomar con-ron aus 4.37.0-rc2 | unser Build prüft nur mit dem Lean-Kernel; Zweitkernel erst bei Palomar (oder im Vortest, Abschnitt 5) |
| Unterordner | „Palomar kann ein Projekt in einem Unterordner auswählen; Lizenz oben“ | bestätigt (CONTRIBUTING §6.1). **Neu:** mehrere `comparator.json` = mehrere Einträge (CONTRIBUTING §2: „zwölf Konfigurationen, zwölfmal einreichen“). Metadatenpfad frei im Repo, Dateiname genau `formalization.yaml`. Updates eines Eintrags verlangen **gleichen** Repo-, Projekt- und Konfigurationspfad | Pfade nie umbenennen |
| Lizenz | eine Lizenzdatei ganz oben | genau eine Datei `LICENSE`/`LICENCE`/`COPYING`… (opt. `.md`/`.txt`), voller Lizenztext, Erkennung durch Licensee, SPDX-Kennung muss mit `project.license` übereinstimmen | `LICENSE` mit vollem Apache-2.0-Text, `project.license: "Apache-2.0"`. Gardiners MIT-Vermerk bleibt im Kopf von `DSmallFurediSane.lean`; keine zweite Lizenzdatei oben |
| Autoren, KI | Menschen als Autoren; KI unter `automation.methods` | bestätigt. Pflichtfelder: `project.name` (≤ 300 Zeichen), `project.description` (≤ 10 000), `project.authors`, `project.license`, `project.responsible_maintainers`, `classification.arxiv` (1–8), `automation.methods` (je `method`), `review.status`, `sources` (nicht leer, je `title` und `relationship`) | Entwurf in Abschnitt 4.6 |
| ORCID | nicht erwähnt | optional; als Personen-Mapping mit `name` und `orcid` (nie im Namen). Palomar prüft die Prüfziffer und fragt die ORCID-Registry ab. Für neue Dateien empfiehlt CONTRIBUTING die einfache Namensform | Prüfziffer von `0000-0002-4796-075X` hier lokal nachgerechnet: `X`, stimmt. Registry nicht abgefragt |
| **Herkunft** | nicht erwähnt | je Eintrag genau eine Herkunft: **original** (ein `type: original-proof` mit `relationship: other`, alle übrigen nur `background`/`other`) oder **quellenbasiert** (mindestens ein `formalizes`/`adapts`/`independently-proves`). Wer ein fremdes Ergebnis formalisiert oder anpasst, ist quellenbasiert | trennt Lemma 2/Satz D von Lemma 1/Satz A/Korollar B, siehe Abschnitt 4.3 |
| Relevanz | Sprachmodell, kein Einspruch | bestätigt. Zwei Tests (Forschungsnotiz plausibel, Publikum benennbar). Notability muss ≥ 4 von 5 sein, sonst `rejected` und Abbruch der Prüfung. Prüfer arbeitet **offline**, ohne Literatursuche, nur mit dem Eingereichten und eigenem Wissen. Kein Einspruch, nur neue Einreichung | Risiko bleibt. Literaturbezug (Bush, CKRS, Füredi, Sane, Gardiner) muss im Repo selbst stehen |
| Neuheit | „nach unserem Stand“ | CONTRIBUTING §3.4: Neuheit nur mit glaubhafter Suche behaupten, sonst „unbekannt“ sagen | deckt sich mit §9 |
| Öffentlichkeit | — | Der Prüflauf ist sofort öffentlich (Repo, Commit, erklärte Berechtigung). Registrierung ist dauerhaft und erzeugt Archivkopien in `PalomarArchive` | Entscheidung Justus vor der Einreichung |
| Berechtigung | — | Erklärung „responsible author or maintainer“ plus Nachweis von Schreibrecht (Browser-Anmeldung oder Tag plus Gist) | macht Justus |

## 3. Abhängigkeitshülle

Methode: Import-Graph aus den `import`-Zeilen der Dateien (Skript, nicht `lake`; die Imports sind alle
`public import Can464.…` oder `Mathlib`), ausgehend von den Dateien mit den Beweisen der acht Aussagen. Stand
`open-conjecture-targets @ main 4538cc3` (letzter Commit an `Can464/`: `ae80028`).

| Aussage | Beweis (Theorem) | Datei |
|---|---|---|
| `ParityLemma` | `parityLemma` | `K3CouplingParity.lean:324` |
| `CouplingBound` | `couplingBound` | `K3CouplingChain.lean:353` |
| `K4FinBound81` | `k4FinBound81` | `K4RestChain.lean:282` |
| `K4Corollary` | `k4Corollary` | `K4RestCorollary.lean:164` |
| `K4LimitBound` | `k4LimitBound` | `K4RestLimit.lean:79` |
| `TriplesLemma` | `triplesLemma` | `DSmallTriples.lean:69` |
| `SatzDUnconditional` | `satzDUnconditional` | `DSmallFurediSaneBridge.lean:75` |
| `SatzDNoPlaneUnconditional` | `satzDNoPlaneUnconditional` | `DSmallFurediSaneBridge.lean:80` |

Hülle (Zeilen, Bytes, SHA-256 am Stand oben):

| Datei | Zeilen | Bytes | Gruppe | SHA-256 |
|---|---:|---:|---|---|
| `K3CouplingChallenge.lean` | 138 | 6 736 | A, D | `9d4dbd60521d39df024929f3a4191215acc4c0ffc3b9d09071bd03ab226e3c2d` |
| `K3CouplingParity.lean` | 334 | 15 598 | A, D | `e898eb6abdf81a29deaa4ddf45fec273cfc1f03adb4feccda7c87cd7b505d670` |
| `K3CouplingChain.lean` | 422 | 19 560 | A, D | `a709a3d248ee202652f9c00dafdb2f4647e6a6dd7e95f1b52efd7959417be15b` |
| `K3FinChallenge.lean` | 210 | 10 873 | A | `522621e5178430a483d435ad6ff2c01e23bdac64125f4a2ff715b35b8d0371ff` |
| `K3FinTriangle.lean` | 358 | 17 810 | A | `7c1bfc083c8c39ed348b40392f604e800157ee1ea6c179aac89ecb8dfc0a2d00` |
| `K3FinChain.lean` | 733 | 33 841 | A | `905551d7646a89d2a7d127e07b0580ae40d3bb893dbc3a3d0b1cbe73d9134016` |
| `K3LimitChallenge.lean` | 47 | 2 332 | A | `523fed3a0bc7eda8536d380618cb1fbb300de8b4b1dd21f27bb664d704a62f8b` |
| `K3LimitChain.lean` | 509 | 24 088 | A | `ce3cd6fefe37e0f4247c648011f6c6ea098ebbd3f4f4ca17d2e599a2dc13a4d5` |
| `K4Challenge.lean` | 101 | 4 638 | A | `f04a125168d957d87048dbdc68f1b147786fcbfe0d058e487b3a94d504d7193a` |
| `K4Row.lean` | 184 | 8 149 | A | `738ac1e196362ef1e291a8f81b7b3f01e2f4a534bc2845b9bd102070ebce82a7` |
| `K4Chain.lean` | 463 | 21 119 | A | `4bf3beea79d69daffa29778e46c177aa47f90d8049b3c6e7318d7def32c94a13` |
| `K4RestChallenge.lean` | 70 | 3 808 | A | `803d82d62b3f399eebf08dca672bbedd6aed9a1e95d27de3fa1959d3ed7f2b00` |
| `K4RestChain.lean` | 291 | 14 520 | A | `8bc0b2a7f470499e854bae63bd4675454fefc71486f3b9ff4e9c67b9edc4bc45` |
| `K4RestCorollary.lean` | 199 | 8 183 | A | `77edde7e1029fce95dcc450f0839d1b31107b0e0e43a4049d2a0fa5fbc90a29e` |
| `K4RestLimit.lean` | 130 | 5 820 | A | `d55829ef7de4d2bd000b637b60e14ac60a15953a2eee98d5b5e395b5bc3d6286` |
| `DSmallChallenge.lean` | 114 | 5 874 | D | `bd4730ad1f335d1775dfeb3e6f255a35241cef487381599415290e019c05669b` |
| `DSmallTriples.lean` | 84 | 3 437 | D | `6fd74883236e116d546da001f47de310f8cd1fe59c27ded9dfc27a6a6030155d` |
| `DSmallCut.lean` | 232 | 12 029 | D | `915dfa8fa7e97c398a07147275fb34a16be1c8e5249d05a8adec60fc1e93feea` |
| `DSmallCount.lean` | 346 | 17 046 | D | `3622ae55a05b91d4b199027e674fcfb0f0851b6db8e790f602777a45d7ec2659` |
| `DSmallPlane.lean` | 123 | 5 927 | D | `7fdb0bfb18d61c5053531c6622f569d885613a91cce918a656fbe745cb703c35` |
| `DSmallFurediSane.lean` (Gardiner, MIT) | 624 | 27 717 | D | `16d0dede41f4a878bbcee8a76a3f4c41b244aca177878ce7dd0aa7f2429905d6` |
| `DSmallFurediSaneChallenge.lean` | 35 | 1 511 | D | `24bb771d23a8fb91f7358fbc2dcb89dc61b75c6d866f48e63f4bd2c3b9f06c29` |
| `DSmallFurediSaneBridge.lean` | 84 | 3 561 | D | `6895742237f133d031a71fd3c8ab748a3d35d0a9388ff473669851fd08eee8ee` |
| **Summe, 23 Dateien** | **5 831** | | | |
| *`Challenge.lean` (B2, 4 × `sorry`)* | *105* | *5 118* | *(A, D)* | *nur über `K3CouplingChain`* |

- Gruppe A (Lemma 1, Satz A, Korollar B): 15 Dateien, 4 189 Zeilen. Gruppe D (Lemma 2, Satz D, Zusatz):
  11 Dateien, 2 536 Zeilen. Gemeinsam: die drei `K3Coupling*`-Dateien (894 Zeilen).
- Kein `sorry`, kein `axiom`, kein `native_decide` in den 23 Dateien (Textsuche).
- `Can464/Challenge.lean` (B2-Aussagen mit `sorry`) gehört nicht zu R1. Sie kommt nur über
  `K3CouplingChain.lean` Zeile 24 (`public import Can464.Challenge`) in die Hülle, für
  `isCoveringArray_iff` (Zeilen 34–37: Docstring, Aussage, `Iff.rfl`). Das Lemma wird in der Hülle nirgends benutzt (Textsuche).
  **Vorschlag Stufe 1:** Import und Lemma streichen; einzige Änderung an einer Beweisdatei, Diff im Bericht.
  Nimmt man die Datei mit, stehen vier `sorry` im Repo außerhalb der Palomar-Challenge.
- Die Dateien `*Challenge.lean` der Hülle (K3Fin, K3Limit, K4, K4Rest, K3Coupling, DSmall, DSmallFurediSane)
  sind im neuen Repo **keine** Palomar-Challenges, sondern Definitionsdateien der Beweisbibliothek. Ihr Name
  bleibt (bytegleich); README und Modul-Docstring von `Solution` sagen das.
- Neu im Repo kommen dazu (Schätzung): zwei Challenges je 90–220 Zeilen, Definitionsdatei 120, zwei
  Solutions je 40–70, Checks 60. Gesamt etwa 6 300 Zeilen Lean in `r1/`.

## 4. Bauplan

### 4.1 Name und Aufbau

Name (Vorschlag, Justus legt an): **`covering-arrays-lean`**, öffentlich, unter `Justus42`. Jeder Unterordner ist
ein eigenes Lake-Projekt mit eigener Toolchain, wie bei `wispiANt/lean-proofs`.

```
LICENSE                       Apache-2.0, voller Text (einzige Lizenzdatei)
README.md                     Autor, ORCID, Tabelle der Einträge, KI-Einsatz, Bezug Manuskript/Zenodo
.github/workflows/lean.yml    CI je Unterordner (Abschnitt 4.5)
scripts/check-lean-sources.py Modulsystem, 10 000 Zeilen je Datei, keine Symlinks (eigener Code)
r1/
  lean-toolchain              leanprover/lean4:v4.35.0
  lakefile.toml               Mathlib v4.35.0; leanOptions wie can-464 (autoImplicit = false)
  lake-manifest.json          aus can-464 übernommen (Mathlib 56a005855ea17e0b0958f73ec801ae140b0a1679)
  README.md                   Inhalt, Zuordnung Manuskript ↔ Lean, Abweichungen, Herkunft
  ChallengeA.lean             Eintrag A: Lemma 1, Satz A (endlich, Grenzwert), Korollar B
  ChallengeD.lean             Eintrag D: Lemma 2, Satz D, Zusatz
  SolutionA.lean, SolutionD.lean   nur Theoreme, gebunden an die Beweise
  R1Defs.lean                 die Definitionen der beiden Challenges, je einmal, wortgleich
  Checks.lean                 #print axioms, Iff.rfl gegen die Can464-Definitionen
  Can464/…                    die 23 Dateien aus Abschnitt 3, bytegleich bis auf K3CouplingChain
  comparator-a.json, comparator-d.json
  formalization.yaml          Eintrag A (Standardpfad)
  theorem-d/formalization.yaml  Eintrag D (eigener Pfad, Dateiname Pflicht)
  tools/compare_statements.py Textvergleich Aussagen ↔ Quelle (Stufe-1-Kontrolle)
r3r4/                         später, gleicher Aufbau, eigene Toolchain möglich
```

Folgen des gemeinsamen Repos: Jede `.lean`-Datei in `r3r4/` wird auch bei einer R1-Einreichung geprüft
(Modulsystem, Zeilen). Ein R1-Eintrag ist an seinen Commit gebunden; ein späteres `r3r4/` ändert ihn nicht.
Eine neue R1-Version (Update) braucht denselben Pfad `r1/` und dieselbe Konfigurationsdatei. Modulnamen
`Challenge…`, `Solution…`, `R1Defs`, `Can464` kollidieren nicht mit Mathlib (Palomar prüft das:
`challenge.module_root_shadowed`).

Fallback, falls Justus ein R1-eigenes Repo will: Name `bush-excess-lean`, derselbe Inhalt wie `r1/`, direkt
im Wurzelverzeichnis. Palomars Regeln verlangen das nicht.

### 4.2 Form der Challenge: Theoreme statt `def … : Prop`

Die Comparator-Regel (Abschnitt 2) lässt zwei Formen zu.

**Variante B (Empfehlung): eine Definition je Begriff, Aussagen als Theoreme.**
- Namensraum `CoveringArrays.R1`. Jeder Begriff einmal: `IsCoveringArray`, `agreeCount`, `colCount`,
  `colExcess`, `tripleExcess`, `rowS`, `rowH`, `blockDegree`, `transversalTriples` (universenpolymorph wie in
  `K3Coupling`), `transversalExcess`, `tripleL`, `ceilDiv`, `dBound`, `HasProjectivePlaneOfOrder`. Rümpfe
  wortgleich zur Quelle. In `can-464` stehen `IsCoveringArray` dreimal und `transversalTriples` zweimal mit
  gleichem Rumpf (K3Coupling, K4Rest, DSmall), hier je einmal.
- Aussagen als `theorem parityLemma.{u, v} : <Rumpf von ParityLemma> := by sorry`, ebenso
  `couplingBound`, `k4FinBound81`, `k4LimitBound`, `k4Corollary`, `triplesLemma`, `satzDUnconditional`,
  `satzDNoPlaneUnconditional`. Der Typ ist **textgleich** zum Rumpf der Quell-Definition. Namen wie die
  Beweis-Theoreme in `can-464`, damit die Zuordnung ohne Tabelle geht (englische Namen wären möglich,
  Entscheidung Justus).
- `R1Defs.lean` enthält die Definitionen wortgleich (Muster `dts-k4-lean`: `DTS/Defs.lean` ↔
  `Challenge.lean`). `SolutionA.lean` importiert `R1Defs` und die Beweismodule und enthält nur
  `theorem k4FinBound81 : <gleicher Typ> := Can464.K4Rest.k4FinBound81` usw. Die Bindung läuft über
  Definitionsgleichheit (Rümpfe identisch). **Ungetestet**; falls der Elaborator sie nicht findet, helfen die
  vorhandenen `Iff.rfl`-Lemmas. Die Beweise selbst bleiben unverändert.
- `Checks.lean`: `#print axioms` für jedes Theorem beider Solutions (für das Axiom-Gate), dazu
  `example : CoveringArrays.R1.IsCoveringArray N t k q A ↔ Can464.K4Rest.IsCoveringArray N t k q A := Iff.rfl`
  für jede Kopie, und `example : Can464.K4Rest.K4FinBound81 := CoveringArrays.R1.k4FinBound81` usw.
  (Bindung in beide Richtungen, wie im Auftrag „`example : K4FinBound81 := …`“).
- Größe: `ChallengeA` etwa 200 Zeilen (Definitionen aus `K3CouplingChallenge` ohne `RowTripleIdentity` und
  `agreements`, drei K4-Aussagen), `ChallengeD` etwa 90 Zeilen. Beide unter der Warnschwelle von 300.

**Variante A (Rückfall): Namen und Namensräume wie in `can-464`.** Die Challenge kopiert die Definitionen in
`Can464.K3Coupling`, `Can464.K4Rest`, `Can464.DSmall` wörtlich und fügt nur
`theorem k4FinBound81 : K4FinBound81 := by sorry` usw. hinzu; die Solution ist dann nur eine Importliste.
Vorteil: keine Bindung nötig, maximale Textgleichheit. Nachteil: `IsCoveringArray` dreimal, Aussagen hinter
`def … : Prop` versteckt (Palomar: „Prefer theorem statements to new definitions“), gerenderte Seite zeigt nur
`k4FinBound81 : K4FinBound81`. Widerspricht dem Auftrag „Begriffe einmal definiert“.

Docstrings verweisen auf das Manuskript F2 (`covering-arrays-theory`, `docs/manuskript/r1_manuskript.tex`,
`main @ ee32875`, SHA-256 `4feb3ef153587667f73d17247cc77ab1a49c1626cf6c57813a282de6da90273a`) über
Überschrift und Label, nicht über Nummern:

| Aussage | Manuskript |
|---|---|
| `parityLemma`, `couplingBound` | Lemma „Parity and coupling“ (`lem:parity`), Abschnitt „Parity and coupling“ (`sec:parity`) |
| `k4FinBound81`, `k4LimitBound` | Theorem A, Abschnitt „Proof of Theorem A“ (`sec:r1-k4`), Gleichung `eq:limit` |
| `k4Corollary` | Corollary B, Abschnitt „Higher strength“ (`sec:higher`) |
| `triplesLemma` | Lemma „Gardiner“ (`lem:triples`), Abschnitt „Small orders“ (`sec:small`) |
| `satzDUnconditional`, `satzDNoPlaneUnconditional` | Theorem D, ebenda (`eq:D`) |

Formabweichungen, die Challenge, README und `fidelity.divergences` nennen müssen (Liste für den Prüfer):
mit `4q` multipliziert (Lemma 1); `ℚ` statt `ℝ`; Grenzwert ohne Wurzel und ohne `liminf` (`∃ q₀` statt
`liminf ≥ c_*`); `ℕ`-Aufrundung in `D(q)`; `q³ + D(q) ≤ N` statt `Δ_q ≥ D(q)`; wiederholte Zeilen erlaubt;
Zusatz mit `2 ≤ q` statt ungeradem `q`. Theorem D sagt außerdem „In particular `Δ_q ≥ (3q−1)/2`“; das ist
**nicht** als eigene Aussage formalisiert und darf in der Beschreibung nicht als formalisiert erscheinen.

### 4.3 Zwei Einträge statt einem (Herkunftsregel)

| Eintrag | `comparator` | Aussagen | Herkunft | `sources` (Kern) |
|---|---|---|---|---|
| **A** | `r1/comparator-a.json` | `parityLemma`, `couplingBound`, `k4FinBound81`, `k4LimitBound`, `k4Corollary` | original | Manuskript F2 (`type: original-proof`, `relationship: other`); Bush 1952, CKRS (`background`) |
| **D** | `r1/comparator-d.json` | `triplesLemma`, `satzDUnconditional`, `satzDNoPlaneUnconditional` | quellenbasiert | Gardiner, `renidrag/covering` (Lemma 2: `independently-proves`; Füredi-Teil im Lean-Code übernommen, dazu `related_formalizations: builds-on`); Füredi 1989 und Sane 1991 (`background`); CKRS Thm. 8.1 (`adapts`, falls Justus Satz D als Anpassung sieht) |

Begründung: CONTRIBUTING §3.2 macht ein Ergebnis quellenbasiert, sobald es fremde Arbeit „substantively
formalises or adapts“. Das Manuskript nennt Lemma 2 „Gardiner“ und Satz D „the consequence of Gardiner's lemma
and the counting in the proof of [CKRS, Theorem 8.1], using Füredi's theorem“. Ein gemeinsamer Eintrag
„original“ mit Gardiner unter `other` wäre eine falsche Herkunftsangabe (Prüfschritt Metadaten). Ein gemeinsamer
Eintrag „quellenbasiert“ würde Satz A falsch beschreiben.

Technisch: ein Projekt `r1/`, zwei Konfigurationen, zwei `formalization.yaml` (Pfad bei D von Hand angeben).
Beide Einträge teilen `R1Defs.lean` und die Beweisbibliothek.

Wenn Justus nur **einen** Eintrag will: Eintrag A allein einreichen und Gruppe D vorerst draußen lassen, oder
alles als quellenbasiert mit genauer Notiz. Beides ist schlechter als zwei Einträge.

### 4.4 Lizenz

- `LICENSE` oben: voller Text Apache-2.0 (von apache.org oder spdx.org, Quelle im Stufe-1-Bericht). In
  `formalization.yaml`: `license: "Apache-2.0"`. Das angenommene Muster `wispiANt/lean-proofs` hat genau diese
  Datei (SHA-256 `c71d239d…0ab4`).
- `r1/Can464/DSmallFurediSane.lean` behält den Kopf mit Quelle, Commit `5f6e50d…` und vollem MIT-Text von
  Rob Gardiner unverändert (MIT verlangt das; Unterlizenzierung unter Apache-2.0 ist erlaubt).
- README, Abschnitt „Third-party code“: Datei, Herkunft, Commit, Lizenz MIT. Keine zweite Lizenzdatei im
  Wurzelverzeichnis (Palomar verlangt genau eine).
- Herkunft und MIT-Text sind im Bericht `lean-satz-d-stufe2-bericht.md` belegt; hier nicht erneut an der
  Quelle nachgesehen.

### 4.5 CI mit Axiom-Gate

Workflow `.github/workflows/lean.yml`, Matrix über die Unterordner (Muster `lean-proofs`), Auslöser
`workflow_dispatch` (wie Protokoll §11.4; `push` auf `main` nur, wenn Justus das für das neue Repo will).
Schritte je Unterordner:

1. Frischer Checkout; elan mit Toolchain aus `lean-toolchain`.
2. Quellregeln: `scripts/check-lean-sources.py` (jede `.lean` mit `module`, ≤ 10 000 Zeilen, keine Symlinks;
   Challenge ≤ 1 000 Zeilen und 100 KiB, Warnung über 300 Zeilen).
3. `native_decide` verboten (Textsuche, wie `can-464`).
4. `lake exe cache get`, `lake build 2>&1 | tee build.txt`.
5. **Axiom-Gate** wie in `can-464` (`.github/workflows/can-464-lean.yml`, Schritt „Axiom gate“): jede
   `#print axioms`-Zeile in `build.txt` nennt nur `propext`, `Classical.choice`, `Quot.sound`; null Zeilen sind
   ein Fehler. Die Zeilen kommen aus `Checks.lean`.
6. `sorry` nur in `ChallengeA.lean` und `ChallengeD.lean` (Zählung je Datei gegen die Zahl der Theoreme).
7. Textvergleich: `tools/compare_statements.py` vergleicht (a) jede Definition der Challenges wortgleich mit
   `R1Defs.lean`, (b) jeden Theorem-Typ mit dem Rumpf der Quell-Definition in `Can464/*Challenge.lean`
   (Leerraum normiert). Negativkontrolle: eine absichtlich geänderte Kopie muss rot werden.
8. `lake comparator` je Konfiguration, falls die Toolchain 4.35.0 ihn mitbringt (Palomar sagt ja ab
   `v4.35.0-rc2`; lokal ungetestet). `bubblewrap` nötig, wie im Muster `lean-proofs`.
9. `build.txt` als Artefakt; SHA-256 im Log.

Den Workflow schreibe ich selbst; aus `lean-proofs` (Apache-2.0) wird nichts kopiert, nur der Aufbau übernommen.

### 4.6 README und `formalization.yaml`

README oben (englisch): „Author: Justus Jeserigk, ORCID 0000-0002-4796-075X.“ Dann: Inhalt je Eintrag
(Tabelle wie in 4.3, Palomar-ID „pending“), Bezug zum Manuskript (Titel, Repo `covering-arrays-theory`,
Commit; Zenodo-DOI „to follow“), KI-Einsatz (Claude Code für Beweise und Formalisierung; ChatGPT, Gemini für
Beweisideen und Gegenlesen, wie im Manuskript „Declaration of generative AI use“), Prüfstand („no human
mathematical review“, solange das stimmt), Lizenz, Drittcode, Build-Anleitung.

`formalization.yaml` (Eintrag A, Skizze; D analog mit seinen Quellen):

```yaml
version: "v0.4"
project:
  name: "Lower bounds of order q^(3/2) for the excess of covering arrays CA(N; 3, q+2, q) over Bush's bound"
  description: >-
    For odd q, an index-one orthogonal array of strength 3 has at most q+1 columns (Bush). ... (Kurzfassung,
    Stufe 1)
  authors: ["Justus Jeserigk"]          # Namensform; ORCID im README (oder Mapping mit orcid, Entscheidung)
  license: "Apache-2.0"
  responsible_maintainers: ["Justus Jeserigk"]
classification:
  arxiv: ["math.CO"]
  msc2020: ["05B15", "05B40", "05B25"]  # im Palomar-Taxonomie-Schnappschuss vorhanden (geprüft)
sources:
  - title: "<Titel des Manuskripts>"
    type: original-proof
    relationship: other
  - title: "Orthogonal arrays of index unity"   # Bush, Ann. Math. Statist. 23 (1952)
    relationship: background
  - title: "Covering and radius-covering arrays: constructions and classification"   # CKRS 2010
    relationship: background
automation:
  methods:
    - method: agent
      models: [...]                       # aus den Berichten zusammenstellen, Stufe 1
      framework: "Claude Code"
review:
  status: "agent-reviewed"                # bzw. nach Stufe 2 mit Prüfvermerk
fidelity:
  divergences: "<Liste aus 4.2>"
```

Felder wie `status.sorry_count: 0`, `status.axioms`, `alignment.statements` (je Aussage: Quelle, Lean-Name,
Modul) füllt Stufe 1.

## 5. Vortest mit Palomars Prüfskript (für Stufe 1)

- Palomar bietet `submission.yml` als wiederverwendbaren Workflow an: Aufruf aus dem eigenen Repo, gepinnt auf
  einen vollen Commit von `PalomarSubmission`, `mode: full`, `execution_profile: palomar-standard-v1`,
  `request_id` genau 12 Kleinbuchstaben oder Ziffern. Das ist laut README **keine Einreichung**, hat keinen
  Palomar-Zustand und läuft ganz in unseren Actions. Es prüft dieselben Regeln einschließlich Zweitkernel.
- Es fragt die öffentliche ORCID-Registry ab, wenn `formalization.yaml` eine ORCID enthält, und das Log ist
  im öffentlichen Repo öffentlich. Ob das unter Protokoll §9 „nach außen“ fällt, entscheidet Justus.
- Lokal ist das Skript schwer auszuführen (bubblewrap, cgroups, Sandbox). Ohne den Workflow-Aufruf bleibt in
  Stufe 1 ungeprüft: Zweitkernel, Palomars Metadaten- und Lizenzprüfung.

## 6. Prüfregel: Ersatz für Protokoll §5.1 Punkt 3

Punkt 3 („Aussage aus formal-conjectures, wörtlich“) passt nicht, die Aussagen sind eigene. Vorschlag nach
`ZIEL.md` Nr. 7 (wie bei B2 und B3), als Text für die Ergänzung durch Justus:

> Für PALOMAR-R1 vergleicht ein eigener Prüfer, der an Stufe 0 und 1 nicht beteiligt war,
> (a) jedes Theorem und jede Definition von `r1/ChallengeA.lean` und `r1/ChallengeD.lean` Zeile für Zeile mit
> Lemma „Parity and coupling“, Theorem A (endlich und `eq:limit`), Corollary B, Lemma „Gardiner“
> (`lem:triples`) und Theorem D samt Zusatz im Manuskript F2 (Commit nennen) und benennt jede Formabweichung;
> (b) dieselben Aussagen mit den Quell-Definitionen in `can-464` (`main @ 4538cc3`), unterstützt durch das
> Vergleichsskript, aber mit eigenem Lesen;
> (c) dass `comparator-a.json` und `comparator-d.json` genau diese Theoreme nennen und die Challenges nur
> Mathlib importieren.
> Punkte 1, 2 und 4 von §5.1 gelten unverändert, mit CI-Lauf auf `main` des neuen Repos aus frischem
> Checkout.

## 7. Offene Entscheidungen für Justus

1. Repo `covering-arrays-lean` mit `r1/` (Empfehlung) oder R1-eigenes Repo.
2. Variante B (eine Definition je Begriff, Theoreme; Empfehlung) oder A (Namen wie `can-464`).
3. Zwei Einträge A und D (Empfehlung) oder einer; Satz D als `adapts` CKRS oder nur Gardiner
   `independently-proves`.
4. Theoremnamen wie in `can-464` (Empfehlung) oder englisch.
5. Streichung von `isCoveringArray_iff` und Import in `K3CouplingChain.lean` (Empfehlung) oder B2-Datei
   mitnehmen.
6. Palomar-Vortest als Workflow-Aufruf im neuen Repo (ja/nein; ORCID-Abfrage, öffentliches Log).
7. ORCID in `formalization.yaml` als Mapping oder nur im README.
8. Ersatz für §5.1 Punkt 3 nach Abschnitt 6 in `ZIEL.md` aufnehmen.

## 8. Schluss

**Ergebnis.** Palomars aktuelle Regeln erlauben den Plan: Lean 4.35.0, Unterordner `r1/`, später `r3r4/`,
mehrere Einträge in einem Repo. Nötig sind die Theoremform in der Challenge und, wegen der Herkunftsregel,
zwei Einträge (A original, D quellenbasiert). Die Beweishülle umfasst 23 Dateien mit 5 831 Zeilen, dazu eine
Streichung in `K3CouplingChain.lean`.

**Belege.** Gelesene Quellen mit Commit und SHA-256 in Abschnitt 1 und Anhang A. Import-Graph per Skript
(Anhang B). Kein Actions-Lauf, kein Lean-Build. Commit und PR siehe HANDOVER.

**Abweichungen und eigene Fehler.**
- `submit.palomar-registry.org/llms.txt` gesperrt (Proxy 403), nicht umgangen. `PalomarDatabase` nicht
  klonbar; Muster über `data.palomar-registry.org` gefunden.
- `docs/specification.md` und das Prüfskript `verify_submission.py` nicht ganz gelesen; Grenzwerte im Skript
  nur durch Suche bestätigt.
- Import-Graph per Textsuche, nicht mit `lake` erzeugt (Auftrag sagt „`lake`-Importgraph“). Die Imports sind
  einfache Zeilen; ein Build in Stufe 1 bestätigt die Hülle.
- Zweig heißt `claude/loving-bohr-74ysch` (Vorgabe der Umgebung), nicht `can-464/PALOMAR-R1-…`
  (CLAUDE.md Nr. 4). Der PR-Titel beginnt mit dem Kürzel.
- `STATUS.md` nicht geändert (Auftrag nennt nur den Bericht).

**Offene Punkte.** Defs-Bindung in Variante B ungetestet; ob Lean 4.35.0 `lake comparator`, NanoDa, con-ron
mitbringt, ungetestet; Relevanzurteil von Palomar nicht vorhersagbar; ORCID nur per Prüfziffer geprüft.

**Empfehlung: weiter** mit Stufe 1 nach Entscheidung der Punkte in Abschnitt 7.

## Anhang A: volle Prüfsummen der Muster und Registerdaten

```
wispiANt/lean-proofs @ fb4a5f8e9b24984dd2e8099c7a8b5876463679c5
c71d239df91726fc519c6eb72d318ec65820627232b2f796219e87dcf35d0ab4  LICENSE
58fd117a451134f95c91cbb0bbc07c3201419d19ae62625b80edd3cab80d6d9b  README.md
1928511044bf940fea493249b77a7d0a4080aaee3f48e15f1ad05465727b9ec7  tuza-tournaments/Challenge.lean
4e909fa6329470841fc45fe88a5f5e8433092aa8849fa1f933eb0056e484c38b  tuza-tournaments/Solution.lean
596e7d7643d6096c2f5e80a60b69b7379c875e4ce778818b667e11f66c7e4c58  tuza-tournaments/comparator.json
78fc78fe9f6a5bc1f3dbbee37c09edf997c90f5b763833e12637df0b6db09643  tuza-tournaments/formalization.yaml
39ade020a4ea3d1fe5330cb5ea35f81945c33321693aa8da4ce636a18f04384e  tuza-tournaments/lakefile.toml
0cbd718d18ca6cf2d379f49e1748c06b19f2504254bb20751f3b56545cb322e1  .github/workflows/ci.yml
48d7de67fd7e9dc7be52b310ae9431eda6dc4f9c727a8882e2d7e4eccdd9683a  scripts/verify-comparator.sh

Tyorden/dts-k4-lean @ f32e6372c816db078fa116baddff43918f08270f
7a7285615c2d5a3c81abd1e98b10c5fce3a7357626ddca99d552516ae95d16d8  LICENSE
4b258275c9fb618dcbda16986ab5807bcb6d28c1e5b079f760aefb1bceeb9056  Challenge.lean
99ba94f49ce12e10a172775fa9cc7298e07b6f78c688b61b93e19962ab3c9432  Solution.lean
8521e231774c0d829bd43741617f5d81bba15747f58338ed7a7fdbba13bfa4b1  comparator.json
96487abc169a0c6d2bd0c2c50a7ef73889b9788f5c8cd585e2a78560a784b958  lakefile.toml
ca5f1f601d34c49079e38d7e7041eb0f2a9c227fbc1df0f404820069a052330c  lean-toolchain
246c864fdef71de2eb06c3e10d367511355642d9113180c4bc359f0a946cf1bc  DTS/Defs.lean
ff964f430812d23b94f3d40906fc8349868d72729bcd31a78b15f7469474e249  README.md

data.palomar-registry.org (abgerufen 07.12.2026)
2c99f7f63bd26d96f36a6b69ae9d4d15bc66839cc1a50747270f42f7261231ec  entries/PALOMAR-2026-12-07-000011-v1.json
cc89ae608241f8c3553eaa2a21bcebf0f77f74d2cd782c6ac71905cef1d83537  entries/PALOMAR-2026-12-06-000069-v1.json
aeaee5bf1351b3a9c5774561994b018e76f49f59ab0e87387ab1ba9cec6a7617  entries/PALOMAR-2026-12-07-000027-v1.json
8475d80e0af8081243deb996a622ad45823034588451ba11d5a145abf71a7cff  palomar-registry.org/llms.txt
```

## Anhang B: Skript für die Hülle

```python
# closure.py <dir containing Can464/> <module> ...   (Python 3, nur Standardbibliothek)
import re, sys, os
root, targets = sys.argv[1], sys.argv[2:]
imp = {}
for f in os.listdir(os.path.join(root, 'Can464')):
    if f.endswith('.lean'):
        src = open(os.path.join(root, 'Can464', f), encoding='utf-8').read()
        imp['Can464.' + f[:-5]] = re.findall(r'^\s*(?:public\s+|meta\s+)*import\s+(\S+)', src, re.M)
seen, stack = set(), list(targets)
while stack:
    m = stack.pop()
    if m not in seen:
        seen.add(m)
        stack += [i for i in imp.get(m, []) if i.startswith('Can464.')]
print(sorted(seen))
```

Aufruf in `ziele/can-464/lean/Can464`:
`python3 -I closure.py .. Can464.K3CouplingParity Can464.K3CouplingChain Can464.K4RestChain
Can464.K4RestCorollary Can464.K4RestLimit Can464.DSmallTriples Can464.DSmallFurediSaneBridge`
→ 24 Module (23 + `Can464.Challenge`), nur äußerer Import `Mathlib`.

Verbrauch: 0 Subagenten, 0 Fremdmodell-Anfragen, kein Actions-Lauf; Dauer etwa 10:35–11:15 UTC.
