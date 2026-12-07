# Bericht PALOMAR-R1, Stufe 1

Datum 07.12.2026. Auftrag: Stufe 1 nach dem Bauplan `versuche/palomar-r1-bauplan.md` (PR #74), mit den
Entscheidungen 1–8 von Justus im Chat vom 07.12.2026. Nichts eingereicht, nichts nach außen.

**Ergebnis vorab.**

1. Das neue Repo `Justus42/combinatorics-lean` steht, Projekt im Unterordner `bush-excess/`. Der Build in
   GitHub Actions ist grün (Lauf 1). Die acht verglichenen Theoreme hängen nur von `propext`,
   `Classical.choice` und `Quot.sound` ab. `sorry` gibt es nur in `ChallengeA.lean` (5) und
   `ChallengeD.lean` (3), je einmal pro Theorem.
2. Die Negativkontrolle (Lauf 2) hat beide Gates rot gemacht: eigenes Axiom und `sorry` außerhalb der
   Aussage-Dateien wurden erkannt.
3. Variante B bindet: Die Solutions verwenden direkt die `can-464`-Beweise. `Checks.lean` beweist die
   Rückrichtung (jede `can-464`-Aussage aus dem `BushExcess`-Theorem) und für jede Definition `Iff.rfl`/`rfl`
   gegen ihre `Can464`-Kopie. Alles elaboriert ohne Fehler.
4. Der Textvergleich der Aussagen gegen `can-464` ist bestanden: 8 von 8 gleich nach Leerzeichen-Normierung,
   Definitionen wörtlich, Comparator-Namen passend. Die Selbstprobe des Skripts hat alle 6 eingebauten
   Änderungen erkannt.
5. Palomar-Vortest: Palomars eigener Verifier (`PalomarSubmission @ e54accd`, Modus `full`, Profil `palomar-standard-v1`) lief für beide Einträge grün (Abschnitt 5). Dazu gehören Metadaten mit ORCID-Abfrage, Toolchain, Build in der Sandbox, `lake comparator` und Herkunftsprüfung der Challenge. Den mechanischen Bericht selbst konnte ich nicht lesen, weil der Artefakt-Host gesperrt ist; „grün“ heißt hier: Der Gate-Schritt des Verifiers verlangt im Modus `full` den Status `pass`. Der Vortest ist nur eine Vorhersage und keine Einreichung.

## 1. Umsetzung der Entscheidungen

| Nr. | Entscheidung | Umsetzung |
|---|---|---|
| 1 | Repo `combinatorics-lean`, R1 in `bush-excess/` | Lake-Projekt `bush_excess` in `bush-excess/`, eigene `lean-toolchain`, `lakefile.toml`, `lake-manifest.json`. Root enthält nur `LICENSE`, `README.md`, `scripts/`, `.github/`. Ein weiteres Projekt kommt als neuer Ordner dazu plus ein Eintrag in der Matrix von `lean.yml`. |
| 2 | Variante B | `BushExcess/Defs.lean` mit jeder Definition genau einmal; die Challenges wiederholen sie wörtlich (Skript prüft). Die Solutions importieren Defs und die `Can464`-Beweise und binden mit `:= Can464.<ns>.<beweis>`. |
| 3 | Zwei Einträge | A: `comparator-a.json`, `formalization.yaml`, Herkunft original (Manuskript `original-proof`, Bush/CKRS/Gardiner `background`). D: `comparator-d.json`, `entry-d/formalization.yaml`, quellenbasiert (`adapts` CKRS Thm 8.1 und Gardiner; Füredi, Sane `background`; Manuskript `other`; Gardiners Repo unter `related_formalizations`). |
| 4 | Englische Namen, Zuordnungstabelle | `bush-excess/README.md`, Abschnitt „Theorem names“: Lean-Name ↔ Manuskript ↔ `can-464`-Aussage ↔ `can-464`-Beweis. |
| 5 | Import und Hilfslemma streichen | `Can464/K3CouplingChain.lean`, Diff in Abschnitt 3. |
| 6 | Vortest als Workflow | `.github/workflows/palomar-preflight.yml`, ruft `PalomarSubmission/.github/workflows/submission.yml@e54accd4d2753bddebc7a485cad6f6ca73ec6df5`, Profil `palomar-standard-v1`, Auswahl `a`/`d`. |
| 7 | ORCID maschinenlesbar | In beiden `formalization.yaml` als Mapping `{name: "Justus Jeserigk", orcid: "0000-0002-4796-075X"}` bei `authors`, `responsible_maintainers` und der Manuskript-Quelle. |
| 8 | Ersatz für §5.1 Punkt 3 | `ZIEL.md` Nr. 7 ergänzt (Commit `810ca42`), Text nach Bauplan §6, Pfade auf `bush-excess/` angepasst. |

README auf oberster Ebene: Autor mit ORCID, KI-Erklärung inhaltlich wie der Manuskript-Abschnitt
„Declaration of AI use and verification“ (`covering-arrays-theory` PR #239), Projekttabelle, Lizenz
Apache-2.0, Vermerk zu Gardiners MIT-Code, Workflows.

## 2. Dateien im neuen Repo

Commit `bd44c065266b64212fc15979c50579fde7696b4d` auf `claude/loving-bohr-74ysch`. SHA-256:

```
57e04d36fb55af758d57db12c060d2c96eb1ea865ec9904d76cbce1384cb4e39  .github/workflows/lean.yml
81e5e2709cbcfb3f059dd2baa92423830ab68afdbe8ff33c4b8fd1dca404c258  .github/workflows/palomar-preflight.yml
186d8df923dc555cbea282150d0eca47a905e2ee48d0ed13e5feff89b17ec32d  .gitignore
cfc7749b96f63bd31c3c42b5c471bf756814053e847c10f3eb003417bc523d30  LICENSE
229f77404a33646586c1a070ac6d28faba7f46865ec726194ef38c75db156c32  README.md
a22ad7b4327bfaa94166dc34995d042861101d407710678018249f1930fb9986  bush-excess/BushExcess/Defs.lean
b7f1d54aec2d0efefd2009cd4ec4658361786fa4f4265fa049cba04d23f00675  bush-excess/ChallengeA.lean
a68ea64863a1837c13a83442945c73f985d473caed07c252880d2c2d97f287ce  bush-excess/ChallengeD.lean
f16c7101a237c34213052696f72aebfc58f7482c51825867085a9e16a67c55da  bush-excess/Checks.lean
9efd87cdd30a6bab7cd0f7ab2687938c09334bf3d3f4b088dad4fa309eea3f96  bush-excess/README.md
e6b25bcdd2fd522f258397631d896efaf112d17b40edb8ad844855372d257237  bush-excess/SolutionA.lean
014c2042dfc3ad4ba6a910f8447375b257ba045c0b6f96f74591d3a691da3f9e  bush-excess/SolutionD.lean
4e4141c12a0e6ed909d5300d32d2c4adda3eedcbc0b89ce11106e4456774899b  bush-excess/comparator-a.json
1597b9958a2cd2b4504fb7cf56673261bae63a78819206fbc95eb2ab987ffd7e  bush-excess/comparator-d.json
696a44d1cfffec2de08d9e8db4bd6416ecbf80ec2693299072b5c9ae416f94d8  bush-excess/entry-d/formalization.yaml
a45f5e418d232c8a4f7b06bda7c9baa7bd7d63643500e55280343aee232429ef  bush-excess/formalization.yaml
49e788f636d0da5d3bb53769d05fc6b36ccc9bb167c4872960d44a7575557a5c  bush-excess/lake-manifest.json
c18f9208808b30a3f1899085c062f8758773671881e2d0e8a65b7400f42fa1fd  bush-excess/lakefile.toml
ca5f1f601d34c49079e38d7e7041eb0f2a9c227fbc1df0f404820069a052330c  bush-excess/lean-toolchain
f0a5c3cf3696f9417e9d28473158e292387fd5c905ded7af009287a86fc38af6  bush-excess/tools/can464-source.sha256
48dd7daa76376adb45723d575c95987c5a3cba77bd45ed4bcc473f1b175ca957  bush-excess/tools/compare_statements.py
15a056f7c50841908a19db01b641de5035f56719f77fda4b6627cfc85f506af0  scripts/check-lean-sources.py
```

Dazu `bush-excess/Can464/`: 23 Dateien aus `ziele/can-464/lean/Can464` (`main @ 051fc88`, Inhalt wie
`4538cc3`). 22 davon sind byte-gleich, die Hashes stehen in `tools/can464-source.sha256` und werden im
Workflow mit `sha256sum -c` geprüft. Zeilen: `Defs` 101, `ChallengeA` 177, `ChallengeD` 122, `SolutionA` 95,
`SolutionD` 63, `Checks` 75. Beide Challenges liegen unter Palomars Warnschwelle von 300 Zeilen / 32 KiB.

`LICENSE`: der amtliche Text von `https://www.apache.org/licenses/LICENSE-2.0.txt`, SHA-256 siehe oben.
`lake-manifest.json` ist die Datei aus `can-464`; geändert ist nur `"name"` (`can_464` → `bush_excess`),
Mathlib-Revision unverändert.

## 3. Änderung an `K3CouplingChain.lean` (Entscheidung 5)

Die einzige Datei, die nicht byte-gleich ist. Diff gegen `ziele/can-464/lean/Can464/K3CouplingChain.lean`:

```diff
@@ -21,7 +21,6 @@
 module
 
 public import Mathlib
-public import Can464.Challenge
 public import Can464.K3CouplingChallenge
 public import Can464.K3CouplingParity
 
@@ -31,11 +30,6 @@
 
 open Finset
 
-/-- The covering-array predicate of the statement file is the one of `Challenge.lean`. -/
-theorem isCoveringArray_iff (N t k q : ℕ) (A : Fin N → Fin k → Fin q) :
-    IsCoveringArray N t k q A ↔ Can464.IsCoveringArray N t k q A :=
-  Iff.rfl
-
 /-! ### Glied 2: `H(r) = Σ_{s ≠ r} C(a(r, s), 3)` -/
 
 section Glied2
```

Kein Beweis benutzt das Lemma; der Build ohne es ist grün (Lauf 1).

## 4. Textvergleich der Aussagen gegen `can-464`

`tools/compare_statements.py --source /home/user/open-conjecture-targets/ziele/can-464/lean/Can464`, lokal
gegen den Arbeitsbaum von `open-conjecture-targets` auf `main @ 051fc88`:

```
ok  ChallengeA.lean:parity_lemma  ==  K3CouplingChallenge.lean:ParityLemma
ok  ChallengeA.lean:coupling_bound  ==  K3CouplingChallenge.lean:CouplingBound
ok  ChallengeA.lean:theoremA_finite  ==  K4RestChallenge.lean:K4FinBound81
ok  ChallengeA.lean:theoremA_limit  ==  K4RestChallenge.lean:K4LimitBound
ok  ChallengeA.lean:corollaryB  ==  K4RestChallenge.lean:K4Corollary
ok  ChallengeD.lean:triples_lemma  ==  DSmallChallenge.lean:TriplesLemma
ok  ChallengeD.lean:theoremD  ==  DSmallFurediSaneChallenge.lean:SatzDUnconditional
ok  ChallengeD.lean:theoremD_no_plane  ==  DSmallFurediSaneChallenge.lean:SatzDNoPlaneUnconditional
compare_statements: OK
```

Das Skript prüft außerdem:

- Jeder Definitionsblock der Challenges steht wörtlich in `BushExcess/Defs.lean`.
- Die Aussagen in `SolutionX` und `ChallengeX` sind gleich.
- Die Theoremnamen in `comparator-*.json` passen.
- Die Challenges importieren nur Mathlib.

Selbstprobe (`--self-test`, in Lauf 1 und 2 im Workflow): 6 eingebaute Änderungen, alle erkannt.

- Schwelle `81` → `80`;
- `2 * q` → `q` im Zusatz;
- `=` → `≠` in `IsCoveringArray`;
- `tripleL` `+3` → `+2`;
- eine Voraussetzung in `SolutionD` gestrichen;
- ein Name in `comparator-a.json` geändert.

Der Vergleich ersetzt nicht das eigene Lesen durch einen Prüfer (`ZIEL.md` Nr. 7 (b)).

Ein Fehler im Skript ist mir unterwegs selbst aufgefallen: Die Selbstprobe erkannte zuerst die Änderung in
`IsCoveringArray` nicht. Ursache war ein zu früher Endpunkt bei der Suche der Definitionsblöcke; die Blöcke
wurden leer gelesen. Ich habe ihn behoben, bevor das Skript eingesetzt wurde.

## 5. Läufe in `Justus42/combinatorics-lean`

| Lauf | Workflow | Run-ID | Commit | Ergebnis |
|---|---|---|---|---|
| 1 | Lean build | 47810861635 | `bd44c06` | grün: Quellregeln (29 `.lean`-Dateien), 22 Hashes, Textvergleich und Selbstprobe, kein `native_decide`, `lake build` („Build completed successfully (9082 jobs)“), Axiom-Gate 8/8, Sorry-Gate 5 + 3 |
| 2 | Lean build, `negative_control=true` | 47810881452 | `bd44c06` | rot wie verlangt. Axiom-Gate: `FAIL NegativeControl.lean:14:0 … [negativeControlAxiom]` und „9 axiom lines, expected 8“. Sorry-Gate: `FAIL sorry outside a statement module: … NegativeControl.lean:11:8` |
| 1 | Palomar preflight, `entry=a` | 47811450770 | `bd44c06` | grün (Job 146602700934, 11:34:44–11:41:15 UTC). Schritt „Run lake comparator and challenge provenance audit“ erfolgreich; Gate „Fail the run when verification did not pass“ erfolgreich, verlangt Berichtsstatus `pass` (`scripts/workflow_report.py`, `gate`). Bericht-Artefakt `mechanical-report-bushexcessa1` (7 962 Byte), nicht ladbar (Blob-Host 403) |
| 2 | Palomar preflight, `entry=d` | 47811466383 | `bd44c06` | grün (Job 146602734775, 11:34:47–11:40:32 UTC), dieselben Schritte. Artefakt `mechanical-report-bushexcessd1` (8 380 Byte), nicht ladbar |

Axiom-Zeilen aus Lauf 1 (alle acht gleich):
`info: Checks.lean:25–32:0: 'BushExcess.<name>' depends on axioms: [propext, Classical.choice, Quot.sound]`.
Sonstige Warnungen kommen nur aus Gardiners kopierter Datei `DSmallFurediSane.lean`:

- `if_pos`/`if_neg` veraltet;
- ungenutzte Abschnittsvariable `[Fintype α]`.

Die Warnungen sind unverändert aus `can-464` übernommen.

**Volles Build-Log (RULES §7):**

| Datei | SHA-256 (gz) | SHA-256 (`build.txt`) |
|---|---|---|
| `versuche/palomar-r1-stufe1-lauf1-build.txt.gz` | `1295472d5a68de760a6030e3f8fdc5b4be12606acaecd6954ddbca468d1678d2` | `658582595e1ddb9856a3d1e3533b5e3899103e1d7227e6b62c294cdde850f4c2` |
| `versuche/palomar-r1-stufe1-lauf2-negativkontrolle-build.txt.gz` | `f775f18eba771be6aa1fd0a614e2ee560966a841269aec29c1b6e1a015ea7815` | `dd5bb8b5e142a12d22c8b623efb34d47579e7ffa16b8c8532bedf2c881546869` |

Herkunft: Das Artefakt `build-txt-bush-excess` liegt auf `productionresultssa4.blob.core.windows.net`. Diesen
Host sperrt der Proxy (403); ich habe die Sperre nicht umgangen. Der Workflow gibt `build.txt` deshalb
zusätzlich als `gzip -9 -n | base64` zwischen Markern im Job-Log aus. Dieses Log habe ich über
`gh api …/actions/jobs/<id>/logs` geholt und decodiert. Der SHA-256 von `build.txt` stimmt mit dem Wert
überein, den der Lauf selbst mit `sha256sum build.txt` ausgegeben hat.

## 6. Metadaten

Beide `formalization.yaml` habe ich lokal mit Palomars eigenem Prüfcode gelesen:
`scripts/submission_contract.py`, `load_formalization_metadata` und `normalized_provenance`, Stand
`PalomarSubmission @ e54accd`, nur ausgeführt, nichts kopiert.

- Ergebnis A: gültig, Herkunft `original`.
- Ergebnis D: gültig, Herkunft `source-based`.

Negativkontrolle: In A eine Quelle auf `adapts` gesetzt. Palomars Code lehnt das ab („declares an
original-proof, so every source must use relationship background or other …“).

Die ORCID-Abfrage bei `pub.orcid.org` macht erst der Vortest (Abschnitt 5).

DOIs für Bush und CKRS habe ich weggelassen: Das Manuskript nennt keine, und `api.crossref.org` war hier
nicht erreichbar. Die Quellen stehen mit Zeitschrift, Band und Seiten drin.

## 7. Schluss

**Ergebnis.** `Justus42/combinatorics-lean` mit `bush-excess/` baut grün in Actions (Lauf 1). Die acht
Theoreme der Einträge A und D hängen nur von den drei Standardaxiomen ab, und ihre Aussagen sind textgleich
mit `can-464`. Die Negativkontrolle macht beide Gates rot. Palomar-Vortest: Palomars Verifier ist für A und D grün. Gelesen habe ich dabei nur den Gate-Schritt; das Bericht-Artefakt war gesperrt.

**Belege.**

- `combinatorics-lean` Commit `bd44c06`; Läufe Lean build 1 (47810861635) und 2 (47810881452), Palomar
  preflight 1 (47811450770) und 2 (47811466383).
- In `open-conjecture-targets`: Commit `810ca42` (`ZIEL.md`) und dieser Bericht mit den zwei Build-Logs.

**Abweichungen und eigene Fehler.**

- **Kein `main` im neuen Repo.** Das Repo war leer. Mein erster Push auf `claude/loving-bohr-74ysch` hat
  diesen Zweig automatisch zum Standardzweig gemacht. `main` existiert nicht; auf `main` habe ich nicht
  gepusht. Für Stufe 2 (CI auf `main`, Vortest auf dem Einreichungs-Commit) muss Justus `main` aus diesem
  Zweig anlegen und als Standard setzen.
- **Lokaler Lean-Build gesperrt:** Den elan-Toolchain-Download sperrt der Proxy (CONNECT 403, Release-Host).
  Nicht umgangen. Alle Builds liefen in Actions.
- **Artefakt-Download gesperrt** (Blob-Host, 403), nicht umgangen. Ersatzweg mit Prüfsumme in Abschnitt 5.
- **Zweigname** `claude/loving-bohr-74ysch` (Vorgabe der Umgebung), nicht `can-464/PALOMAR-R1-S1`. Der
  PR-Titel beginnt mit dem Kürzel.
- **Bauplan-Pfade:** `r1/ChallengeA.lean` heißt jetzt `bush-excess/ChallengeA.lean` (Entscheidung 1).
- Beim Schreiben der Solutions stand der Moduldocstring zuerst vor den Imports. Das ist ungültig; ich habe es
  vor dem ersten Push behoben.
- `STATUS.md` nicht geändert (nur der Koordinator).

**Offene Punkte.**

- Eintrag A ist „original“ mit CKRS und Gardiner als `background`. Lemma 1 baut auf dem Schnitt- und
  Zählargument von CKRS auf, und Gardiners Zählung der äußeren Punkte steht daneben. Ob Palomars
  redaktionelle Prüfung das als Vorarbeit wertet, ist nicht vorhersagbar. Die Notizen nennen das offen.
- Die Prüfung nach `ZIEL.md` Nr. 7 (eigener Prüfer, (a)–(c)) steht aus.
- Die Punkte 1, 2 und 4 von §5.1 verlangen einen CI-Lauf auf `main`; dieser Lauf steht aus.
- Die Warnungen in Gardiners Datei bleiben (Code unverändert übernommen, MIT).
- Die DOIs von Bush und CKRS fehlen in den Metadaten.
- Den Inhalt der beiden Palomar-Berichte (`mechanical-report-*.json`) habe ich nicht gelesen. Justus kann
  sie auf der Run-Seite herunterladen.
- Der Vortest lief auf `bd44c06` über den Zweig, nicht über `main`.

**Empfehlung: weiter.** Justus legt `main` an. Danach CI und Vortest auf `main`, dann der Prüfer nach
`ZIEL.md` Nr. 7. Eingereicht wird erst nach geprüftem Status und Entscheidung von Justus.
