# Prüfvermerk F: Lean-Abschluss von B2 (Lauf 18)

**Prüfer:** F (eigene Sitzung). Ich habe weder B2 noch eine der Lean-Dateien noch den Workflow geschrieben.
**Datum:** 30.11.2026.
**Auftrag:** Punkte a bis f bestätigen oder widerlegen. Nichts reparieren.

## Ergebnis

Alle sechs Punkte a bis f **bestätigt**. Die sechs Aussagen von `Challenge.lean` sind in `Solution.lean`
per `rfl` gebunden und ohne `sorry` bewiesen; die Axiomliste jeder Aussage ist genau
`[propext, Classical.choice, Quot.sound]`. Die Aussage sagt in gewöhnlicher Mathematik
CAN(4,6,4) ≥ 278 und CAN(5,7,5) ≥ 3295 mit der üblichen Definition. Zwei Abweichungen außerhalb von a–f:
Die Log-Datei `versuche/r13-lauf18.log` gibt es am genannten Commit nicht (B1), und Protokoll 5.1 Punkt 3
(wörtlich aus formal-conjectures) ist nicht erfüllt, weil die Aussage eine eigene Formalisierung ist (B2).

## Gelesene Dateien

Commit `719427ffe5c024190c794b102f63a25f59be0202` (Zweig `claude/project-thread-vvv4dt-r13-workflow`,
nicht auf `main`):

| Datei | Zeilen | SHA-256 |
|---|---:|---|
| `ziele/can-464/lean/Can464/Challenge.lean` | 105 | `2ba467f94b86fe5f1af500edf4aa11f081e8cc459d0323d6c01d6a2015cdc3f0` |
| `ziele/can-464/lean/Can464/Solution.lean` | 179 | `6b5e426d8510d7f8fa6fce608c53bb43b949c774248cd586245452790a7851c3` |
| `ziele/can-464/lean/Can464/B2Chain.lean` | 1410 | `0281e960ff2407a6438bcd292b47f6048cf5285cd83e9ae2f8a9ada37276d611` |
| `ziele/can-464/lean/Can464/B2Checks.lean` | 63 | `a343641f9b5eab68aba15a45b101b09253b5e632fb18a24b99ab4d8844d8ec43` |
| `ziele/can-464/lean/Can464/DefinitionChecks.lean` | 39 | `00404d9b735defaff6540a2b7ad2ef5b29b3113ce2a54e64d9116c3c5a45fc82` |
| `ziele/can-464/lean/Can464/Lemmas.lean` | 470 | `fdc22efc99345d19080a2af09e1ea21a55e0c0eaf6c1a926cf52d2f06500e47c` |
| `ziele/can-464/lean/Can464/LemmaChecks.lean` | 45 | `9d68c63ec9f3a395868b26ae4e42136fe9ccfcc30065a22532d17a75aac2ee84` |
| `ziele/can-464/lean/lakefile.toml` | 17 | `8a90b037b8280fa7c455418f2a51c5a680512f5e51d1bf120ebc99b7e01a7b2b` |
| `ziele/can-464/lean/lake-manifest.json` | 96 | `d818b0b52ed32dc21bc923eaa75c67228e0d302fd06558a2e9dea1e37bb0c208` |
| `ziele/can-464/lean/lean-toolchain` | 1 | `ca5f1f601d34c49079e38d7e7041eb0f2a9c227fbc1df0f404820069a052330c` |
| `.github/workflows/can-464-lean.yml` | 124 | `30f745f07b08ff4f47000dbe9186f42b149b3f9a0bd32801385a9680cb150053` |

Weitere:

| Datei | Stand | SHA-256 |
|---|---|---|
| `ziele/can-464/lean/Can464/Challenge.lean` (Vergleich) | `06e1930` | `6dfc2c1f78d0ff039adde9b37193389abd678aa425fd226dd5f2b3ad22633672` (wie vorgegeben) |
| Job-Log 141722000166, geladen über `GET /repos/…/actions/jobs/141722000166/logs`, 446 Zeilen | Lauf 46381670382 | `b7349d4a7e1474ab003eaa2991eaa6babb049e688725579ea494e7fcb0af0413` (gleich dem vorgegebenen Hash) |
| `ziele/can-464/behauptungen/b2-symbolschnitt-t-t2-q.md` | `main @ 06e1930` | `25350f77f1222db686831a2f18844548cca7d60c6cc76a378654afdda2cbc74c` |
| `ziele/can-464/pruefvermerke/pe-b2-lean.md` (erst nach Punkt f geöffnet) | `main @ 06e1930` | `971524562bdd7833a3e6c8c1bef29109b25f86bcfdafbf3045503fa8c51dbc72` |
| `PROTOKOLL.md` (nur Abschnitt 5) | `main @ 06e1930` | `311fd311970eff5480afdbcd9beaa4f20e715bc4876b8e5c2aefcfc54967935e` |

## a) Challenge.lean gegen den Vergleichsstand: bestätigt

`git diff 06e1930 719427f -- …/Challenge.lean` zeigt genau zwei Stellen:

1. Kopfkommentar: zwei Zeilen über `count_bound` ersetzt („was removed in round 13 …“). Nur Kommentar.
2. Der Satz `count_bound` samt Docstring (16 Zeilen) entfernt.

`IsCoveringArray`, `lhsB2`, `dB2` und die sechs übrigen Sätze sind Zeichen für Zeichen unverändert.

## b) Bindung und Beweise: bestätigt

Selbst gezählt in `Challenge.lean`: 3 Definitionen (`IsCoveringArray`, `lhsB2`, `dB2`) und **6 Sätze**
(`b2_bound`, `lhsB2_strictMonoOn`, `ca_4_6_4_ge_278`, `ca_5_7_5_ge_3295`, `ca_4_6_4_ge_264`,
`ca_5_7_5_ge_3150`). Keine `lemma`, kein `example`, keine Attribute, keine eingerückten oder `private`
Sätze; die `^theorem`-Suche des Workflows findet also alle.

- In `Solution.lean` steht zu jedem der 6 Sätze ein gleichnamiger Satz in `Can464.Solution` und je ein
  `example : type_of% @… = type_of% @Can464.… := rfl` (6 Stück).
- Der Workflow erzeugt dieselben 6 Bindungen noch einmal unabhängig aus den Namen in `Challenge.lean`
  (Log: „statements: b2_bound … ca_5_7_5_ge_3150“, „OK: 6 statements bound by rfl“).
- `Solution.lean` definiert keine eigenen `IsCoveringArray`, `lhsB2`, `dB2`; `B2Chain.lean` liegt im
  Namensraum `Can464.B2` und definiert diese Namen auch nicht. Die gebundenen Aussagen benutzen also die
  Definitionen aus `Challenge.lean`.
- `sorry`-Warnungen im Build: genau 4, alle in `Challenge.lean` (Zeilen 72, 79, 84, 89 = die vier offenen
  Sätze dort). Keine in `Solution.lean`, `B2Chain.lean` oder den Kontrolldateien.
- Die Beweise in `Solution.lean` habe ich gelesen: `b2_bound` aus `B2.b2_bound_of_glieder`,
  Monotonie aus `glied2_lhs` per Induktion, 278 und 3295 über `x0_bound` mit `x₀ = 22` bzw. `170`.
  Die Zahlen habe ich von Hand nachgerechnet: `D(4,4) = 256·3·1 = 768`, `A(21) = 84 + 25·5 − 10·2·1 = 189`,
  `4·189 = 756 < 768`; `D(5,5) = 3125·4·1 = 12500`, `A(169) = 845 + 51·33 − 15·1·3 = 2483`,
  `5·2483 = 12415 < 12500`. `256 + 22 = 278`, `3125 + 170 = 3295`.

## c) Kein offener Satz benutzt: bestätigt

Log, Schritt „Bind every statement …“: alle sechs `Can464.Solution.*` hängen von genau
`[propext, Classical.choice, Quot.sound]` ab, kein `sorryAx`. Die vier offenen Sätze aus `Challenge.lean`
würden `sorryAx` einschleppen. `B2Chain.lean` erwähnt `Can464.b2_bound` nur im Kommentar.

## d) Nichts Umgehendes: bestätigt

Gesucht in allen sieben `.lean`-Dateien nach `native_decide`, `axiom`, `unsafe`, `implemented_by`,
`extern`, `opaque`, `admit`, `notation`, `infix*`, `prefix`, `postfix`, `macro`, `syntax`, `elab`,
`attribute`, `set_option`, `local`, `scoped`, `run_cmd`, `#eval`, `ofReduceBool`, `Lean.`:

- Kein Treffer außer **einer** `instance` in `DefinitionChecks.lean` (Zeile 26): eine
  `Decidable (IsCoveringArray …)`-Instanz für die Kontrollen. Sie liegt im Namensraum
  `Can464.DefinitionChecks`, wird von `Solution.lean` nicht importiert (Importkette:
  Solution → B2Chain → Challenge → Mathlib) und kann die Bedeutung einer `Prop` ohnehin nicht ändern.
- `decide +kernel` rechnet im Kern; `Lean.ofReduceBool` taucht in keiner Axiomliste auf.
- Ein `noncomputable def` (`B2.cut`) ist harmlos.

## e) Lauf am genannten Commit: bestätigt

- Lauf 46381670382 (Nr. 18), Ereignis `workflow_dispatch`, Ergebnis `success`, `head_sha`
  `719427ffe5c024190c794b102f63a25f59be0202`. Job 141722000166 checkt genau diesen Commit frisch aus
  (`--depth=1`, `git log -1` = `719427f…`).
- Lean 4.35.0 (Commit `eb6cafb7290e8bd5f2937522d8d804f58f02bafc`), geladen von `releases.lean-lang.org`.
- Mathlib `56a005855ea17e0b0958f73ec801ae140b0a1679` (`inputRev v4.35.0`), wie in `lake-manifest.json`.
- Cache-Quelle: `lake exe cache get`, „leanprover-community/mathlib4 cache at
  https://cache.mathlib.org/mathlib4-master“, 9031 Dateien. Gebaut: 9054 Jobs, darunter alle sieben
  `Can464`-Module.
- Am Rande, wie schon Prüfer E: Der elan-Installer kommt ungepinnt von `…/elan/master`. Die Lean-Version
  ist durch `lean-toolchain` trotzdem fest.

## f) Aussage in gewöhnlicher Mathematik: bestätigt

Vor dem Öffnen von `pe-b2-lean.md` selbst gelesen:

- `IsCoveringArray N t k q A`: `A` ist eine Tabelle mit `N` Zeilen (Indizes `0 … N−1`) und `k` Spalten,
  Einträge aus `{0, …, q−1}` (genau `q` Symbole). Für **jede** Spaltenmenge `T` mit genau `t` Elementen
  und **jede** Belegung `u` dieser Spalten gibt es eine Zeile, die auf `T` mit `u` übereinstimmt.
  Zwei Indizes dürfen dasselbe Wort tragen; `N` zählt Indizes. Das ist die übliche Definition eines
  `CA(N; t, k, q)` (Stärke `t`, `k` Faktoren, `q` Stufen). `u : T → Fin q` statt eines Tupels in `Q^t` ist
  gleichwertig.
- `ca_4_6_4_ge_278`: `k = 6 = 4 + 2`, `t = 4`, `q = 4`. Jedes `CA(N; 4, 6, 4)` hat `N ≥ 278`. Da `CAN` das
  kleinste solche `N` ist und es existiert, heißt das genau `CAN(4,6,4) ≥ 278`.
- `ca_5_7_5_ge_3295`: `k = 7 = 5 + 2`, `t = 5`, `q = 5`. Genau `CAN(5,7,5) ≥ 3295`.
- `264` und `3150` sind schwächere Folgerungen.
- `b2_bound`: für `t ≥ q ≥ 2`, `k = t + 2`: `N ≥ q^t` und, mit `x = N − q^t`, `n = t+1`, `s = q−1`,
  `J = C(t+1,2)`, `y = ⌊x/q⌋`, `r = y mod s`: `q^t·s·(n−q) ≤ q·(t x + (qJ − ns) y − J r (s − r))`.
  Alles in `ℤ`, keine abgeschnittene Subtraktion; für `x ≥ 0` sind `/` und `%` die üblichen
  Abrundung und Rest.
- `lhsB2_strictMonoOn`: die linke Seite ist auf `x ≥ 0` streng steigend.
- Es wird nur eine **untere** Schranke behauptet, kein exakter Wert von CAN.

Danach Vergleich mit `pe-b2-lean.md` (Prüfer E, Stand `e5f0094`): Meine Lesung deckt sich in allen Zeilen
seiner Tabelle „Satz B2 und Aussage-Datei“. Unterschiede nur durch den Fortschritt seitdem: E meldete
`count_bound` (jetzt entfernt, siehe a) und A7, fehlende Verbindungen von `b2_bound` zu den Zahlaussagen
(jetzt in `Solution.lean` hergestellt, siehe b). Ich habe keinen Widerspruch zu E gefunden.

## Befunde außerhalb von a–f

- **B1, Log-Datei fehlt.** `ziele/can-464/versuche/r13-lauf18.log` existiert an `728723b` nicht
  (`git show` meldet „does not exist“); Commit `728723b` fügt nur `versuche/r13-02-aussage-und-workflow.md`
  hinzu. Auf keinem Zweig des Repos gibt es eine Datei dieses Namens. Ich habe stattdessen das Job-Log
  über die GitHub-API geladen; sein SHA-256 ist **gleich** dem vorgegebenen Hash. Der Inhalt ist also
  belegt, die Ablage im Repo fehlt. Weitere Dateien aus `versuche/` habe ich nicht geöffnet, nur die
  Dateinamen mit „r13“ an `728723b` aufgelistet, um die Datei zu suchen.
- **B2, Protokoll 5.1 Punkt 3.** Verlangt ist die Aussage „aus formal-conjectures, wörtlich“.
  `Challenge.lean` sagt selbst: „This file is not copied from formal-conjectures; the statement is our
  own formalisation.“ Punkt 3 ist damit **nicht** erfüllt. Ob Justus davon abgewichen ist, kann ich nicht
  sehen (nicht auf meiner Positivliste, unbelegt). Mein Urteil zu f ersetzt den Vergleich mit
  formal-conjectures nicht.
- **B3, Kleinigkeiten.** Die Glied-14-Sätze in `Solution.lean` (Schranken 5, 10, 19, 36, 32) sind nicht
  Teil von `Challenge.lean`, also weder gebunden noch in der Axiomprüfung; sie bauen ohne `sorry`-Warnung.
  Die Bindung im Workflow stützt sich auf `^theorem` und würde einen späteren `lemma` oder einen Satz
  mit Attribut auf derselben Zeile übersehen; am geprüften Stand trifft das nicht zu.
- **B4, Commit-Lage.** `719427f` liegt auf `claude/project-thread-vvv4dt-r13-workflow`, nicht auf `main`.
  Das Urteil gilt für diesen Commit.

## Bewertung nach Protokoll 5.1

| Punkt | Urteil |
|---|---|
| 1. Baut ohne `sorry` in Actions aus frischem Checkout | erfüllt für die Beweise (`sorry` nur in den Aussagen von `Challenge.lean`, wie vorgesehen) |
| 2. Nur `propext`, `Classical.choice`, `Quot.sound`; kein `native_decide` | erfüllt |
| 3. Aussage wörtlich aus formal-conjectures | **nicht erfüllt** (eigene Formalisierung, siehe B2) |
| 4. Fremder Prüfer bestätigt 1 bis 3 | 1 und 2 von mir bestätigt; 3 nicht |

## Bericht

**Ergebnis.** a bis f bestätigt: Die sechs Aussagen sind per `rfl` gebunden, ohne `sorry` und nur mit den
drei Standardaxiomen bewiesen, und sie sagen CAN(4,6,4) ≥ 278 und CAN(5,7,5) ≥ 3295 mit der üblichen
Definition. Protokoll 5.1 Punkt 3 ist nicht erfüllt, weil die Aussage nicht aus formal-conjectures stammt.

**Belege.** Commit `719427f`, Lauf 46381670382 (Nr. 18), Job 141722000166, Log-Hash `b7349d4a…0413`;
Hashes oben.

**Abweichungen und eigene Fehler.** Log nicht als Repo-Datei vorhanden, über die API geladen (B1). Zum
Suchen die Dateinamen unter `versuche/` an `728723b` aufgelistet, keine weitere Datei geöffnet.
Zweigname von der Plattform vorgegeben (`claude/project-thread-v01ybr`), beginnt nicht mit `can-464/…`;
der PR-Titel trägt das Kürzel. Kein eigenes Prüfwerkzeug, kein lokaler Build. Projektgedächtnis: leer
eingeblendet.

**Offene Punkte.** B1 (Log ablegen), B2 (5.1 Punkt 3: Entscheidung von Justus nötig, ob eigene
Formalisierung genügt).

**Empfehlung.** Weiter: Die Lean-Seite trägt. Status „geprüft“ im Sinn von 5.1 erst, wenn B2 geklärt ist.
