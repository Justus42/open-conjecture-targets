# Lean-Axiom-Gate: Axiome als Fehler, volles Build-Log

Auftrag: `Justus42/covering-arrays-theory`, `docs/fernziel/AUFTRAG_LEAN_AXIOM_GATE.md` (06.12.2026), übergeben von
Justus im Chat. Freigabe Justus: Änderung an `.github/workflows/can-464-lean.yml` erlaubt. Ausführung 06.12.2026,
etwa 19:55–20:15 UTC, eine Sitzung, Runde 1 von höchstens 1, keine Subagenten, keine Fremdmodell-Anfragen,
2 Actions-Läufe (je etwa 3,5 Minuten). Kein Beweis geändert. Kein Prüfer; nichts hier setzt einen Status.

## Ergebnis

Der Workflow hat jetzt direkt nach „Build“ ein Axiom-Gate: jede Axiomliste aus `#print axioms` in `build.txt` darf nur
`propext`, `Classical.choice`, `Quot.sound` enthalten, sonst wird der Lauf rot; 0 gelesene Zeilen machen ihn ebenfalls
rot. Auf dem `main`-Stand ist es grün mit 48 geprüften Zeilen (Lauf 33), die Negativkontrolle mit eigenem `axiom` und
`sorry` ist rot (Lauf 34). `build.txt` wird als Artefakt hochgeladen.

## 1. Gate

Neue Workflow-Zeilen (wörtlich, Commit `dcdb00b`, direkt nach dem Schritt „Build“):

```yaml
- name: Axiom gate (every axiom list in build.txt)
  run: |
    # Every "#print axioms" result in the build log (the *Checks.lean files) may name only
    # propext, Classical.choice, Quot.sound; anything else (sorryAx, an own axiom, ...) fails
    # the run. "does not depend on any axioms" is allowed. Zero checked lines also fail.
    # Lean may wrap a long axiom list over several lines: join all lines first.
    tr '\n' ' ' < build.txt > build1.txt
    grep -o "[^ ]*\.lean:[0-9]*:[0-9]*: [^ ]* \(depends on axioms: \[[^]]*\]\|does not depend on any axioms\)" build1.txt \
      > axiomlines.txt || true
    total=$( (grep -o "depends on axioms\|does not depend on any axioms" build1.txt || true) | wc -l)
    n=$(wc -l < axiomlines.txt)
    fail=0
    while IFS= read -r line; do
      case "$line" in *"does not depend on any axioms") echo "ok   $line"; continue ;; esac
      bad=$(printf '%s\n' "$line" | sed -e 's/.*\[\(.*\)\]/\1/' | tr ',' '\n' | tr -d ' ' \
        | grep -v -x -e propext -e Classical.choice -e Quot.sound || true)
      if [ -n "$bad" ]; then
        echo "FAIL $line   <- not allowed: $(echo $bad)"; fail=1
      else
        echo "ok   $line"
      fi
    done < axiomlines.txt
    if [ "$total" -ne "$n" ]; then
      echo "FAIL: $total axiom messages in build.txt, but only $n could be read"; fail=1
    fi
    if [ "$n" -eq 0 ]; then echo "FAIL: no axiom line in build.txt"; fail=1; fi
    if [ "$fail" -ne 0 ]; then echo "axiom gate: FAIL ($n lines checked)"; exit 1; fi
    echo "axiom gate: OK, $n lines checked, axioms only propext, Classical.choice, Quot.sound"

- name: Upload the full build log
  if: always()
  uses: actions/upload-artifact@v4
  with:
    name: build-txt
    path: ziele/can-464/lean/build.txt
```

Arbeitsweise: Zeilen zusammenfügen (Lean bricht lange Listen um), jede Meldung der Form
`<datei>.lean:<z>:<s>: '<name>' depends on axioms: [...]` oder `… does not depend on any axioms` lesen, jedes Axiom der
Liste gegen die drei erlaubten prüfen. Zusätzlich scheitert der Schritt, wenn `build.txt` mehr Axiom-Meldungen enthält,
als in diesem Format lesbar sind (Formatänderung fällt nicht still durch), und wenn 0 Zeilen gelesen wurden. Lokal vor dem
Lauf an fünf Testlogs geprüft: zulässig mit Umbruch (grün), eigenes Axiom und umgebrochenes `sorryAx` (rot, beide
benannt), leeres Log (rot), unlesbares Format (rot), `Lean.ofReduceBool` (rot). Ein Fehler dabei gefunden und vor dem
Commit behoben: bei 0 Treffern brach die Zählzeile unter `pipefail` ohne Meldung ab.

## 2. Bestand

- Sechs Checks-Dateien gaben ihre Hauptsätze schon aus: `R3OrderChecks` (3), `RankLabelChecks` (3), `K3CouplingChecks`
  (5), `K3FinChecks` (8), `K3LimitChecks` (2), `K4Checks` (4). Jede gebundene Aussage der zugehörigen Challenge-Datei
  hat dort ihr `#print axioms`.
- **Befund:** drei ältere Checks-Dateien gaben keine Axiome aus („Since round 13 the axioms are printed by the build
  workflow“): `B2Checks` (15 Sätze), `DefinitionChecks` (2), `LemmaChecks` (6). Der Workflow-Schritt „Print axioms of the
  controls (information only)“ druckte davon nur 6, `LemmaChecks` gar nicht, und war nie ein Gate. Ich habe in die drei
  Dateien je einen Block `#print axioms` für alle ihre Sätze gesetzt und den Kopfkommentar angepasst. Kein Beweis und
  keine Aussage geändert. Die Hauptsätze von B2 (`Solution.lean`) und B3 (`B3Chain.lean`) prüft der Workflow weiter in
  seinen eigenen Schritten (Bindung + Axiome, schon vorher als Gate); sie stehen nicht in `build.txt`.
- **`Challenge.lean`:** keine Checks-Datei druckt die Axiome eines Satzes aus `Challenge.lean`. Beleg: Lauf 33, kein
  `sorryAx` unter den 48 Zeilen. Kein Umbau nötig.
- Lauf 33 auf `dcdb00b` (= `main @ eca433b` plus diese Änderung): Gate grün, **48 Zeilen** geprüft (25 aus den sechs
  neueren, 23 aus den drei älteren Dateien). Davon 9 „does not depend on any axioms“, 2 nur `[propext]`, 37
  `[propext, Classical.choice, Quot.sound]`. Alle übrigen Schritte grün.

## 3. Negativkontrolle

Wegwerf-Zweig `claude/lean-axiom-gate-negkontrolle-iq124a` @ `74a6352` mit `Can464/GateNegativeChecks.lean`: eigenes
`axiom bogus : (1 : Nat) = 2`, Satz `usesOwnAxiom := bogus`, dazu `usesSorry := sorry`, beide mit `#print axioms`.
Lauf 34 rot im Schritt „Axiom gate“:

```
FAIL Can464/GateNegativeChecks.lean:18:0: 'Can464.GateNegative.usesOwnAxiom' depends on axioms: [bogus]   <- not allowed: bogus
FAIL Can464/GateNegativeChecks.lean:19:0: 'Can464.GateNegative.usesSorry' depends on axioms: [sorryAx]   <- not allowed: sorryAx
axiom gate: FAIL (50 lines checked)
```

Folgeschritte übersprungen, Upload lief (`if: always()`). Auszug: `versuche/lean-axiom-gate-lauf34-negativ.txt`.
**Der Zweig ist lokal gelöscht, auf GitHub nicht:** `git push --delete` brach am Proxy ab, die REST-API verweigert
Schreibzugriff auf diesen Pfad. Justus muss ihn von Hand löschen.

## 4. Volles Log

- Der Workflow lädt `ziele/can-464/lean/build.txt` als Artefakt `build-txt` hoch, auch bei rotem Lauf. Lauf 33:
  Artefakt 16006946073, Digest laut API `sha256:21c5ee09…ec1b9` (das Zip).
- **Sperre:** Den Artefakt-Download leitet GitHub auf `productionresultssa30.blob.core.windows.net` um; das Netz dieser
  Umgebung verweigert den Host (403). Nicht umgangen.
- Stattdessen `versuche/lean-axiom-gate-lauf33-build.txt.gz`: **rekonstruiert** aus dem offiziellen Job-Log von Lauf 33
  (`GET /repos/…/actions/runs/47695255250/logs`, Schritt „Build“, Kopfzeilen des Schritts und Zeitstempel entfernt). Das
  ist die `tee`-Ausgabe desselben Befehls, aber nicht bytegleich nachgewiesen mit dem Artefakt.
  - `build-lauf33.txt` (entpackt, 98 Zeilen): SHA-256 `6cefcd36b39e5509d06c87b3dca6cfd130172b3009ac3835bbb9690dfc6ee83b`
  - `.gz` (`gzip -n -9`): SHA-256 `891cf01623321f3eef79796fb06e2ad2ab9c53bf39835085ce7740d0e44e690f`
  - Das Gate-Skript, lokal auf die Rekonstruktion angewandt: `axiom gate: OK, 48 lines checked`.
- Regel ab jetzt (laut Auftrag): jeder Lean-Auftrag committet das vollständige `build.txt` des maßgeblichen Laufs als
  `versuche/<auftrag>-lauf<N>-build.txt.gz`, SHA-256 im Bericht; Auszüge nur zusätzlich. Solange der Blob-Host gesperrt
  ist, geht das aus dieser Umgebung nur über die Rekonstruktion aus dem Job-Log.

## Belege

- Commit `dcdb00b` (Gate, Upload, `#print axioms` in den drei älteren Checks-Dateien); Basis `main @ eca433b`.
- Lauf 33, grün: https://github.com/Justus42/open-conjecture-targets/actions/runs/47695255250
- Lauf 34, rot (Negativkontrolle): https://github.com/Justus42/open-conjecture-targets/actions/runs/47695273575

## Abweichungen und eigene Fehler

- Zweigname `claude/lean-axiom-gate-auftrag-iq124a` von der Plattform vorgegeben, nicht `can-464/…`.
- Drei Lean-Dateien geändert (nur `#print axioms` und Kommentar), was der Auftrag nicht ausdrücklich nennt; Grund: ohne
  das prüft das Gate 23 Kontrollsätze nicht.
- Lauf 33 lief auf meinem Zweig, nicht auf `main` selbst; die Lean-Beweise sind identisch mit `main @ eca433b`.
- Der alte Schritt „Print axioms of the controls (information only)“ ist jetzt doppelt, aber unverändert gelassen.
- Negativkontrolle enthält zusätzlich zum eigenen Axiom ein `sorry` (nicht verlangt); beide Zeilen werden einzeln als
  FAIL gemeldet.
- Wegwerf-Zweig auf GitHub nicht gelöscht (siehe 3). `build.txt` nur rekonstruiert (siehe 4).
- Eigener Fehler: erster Entwurf des Gates brach bei 0 Treffern stumm ab; vor dem Commit behoben.

## Offen

- Wegwerf-Zweig `claude/lean-axiom-gate-negkontrolle-iq124a` löschen (Justus).
- Artefakt-Download braucht den Blob-Host von GitHub im Netz der Umgebung; der Hostname wechselt je Speicherkonto.
- Kein Prüfer hat das Gate gelesen.

## Empfehlung

Weiter: PR mergen (ändert den Workflow, daher Justus). Danach gilt jeder grüne Lauf als axiomgeprüft für alle
`*Checks.lean`.
