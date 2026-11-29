# R4-02 Lean-Vortest (Stufe 3, Runde 4, Punkte 3 c bis f)

Datum: 29.11.2026, 21:48 UTC bis Commit `can-464/R4-03`. Sitzung ohne Subagenten, ohne Fremdmodell.

## Ergebnis

Das Lean-Projekt `ziele/can-464/lean/` baut lokal (Lean 4.35.0, Mathlib `v4.35.0`). Die Aussage-Datei
`lean/Can464/Challenge.lean` enthält die Definition `Can464.IsCoveringArray` und die drei Aussagen
(F), 264 und 3150, alle mit offenem Beweis (`sorry` nur dort). Die Kontrollen der Definition
(`lean/Can464/DefinitionChecks.lean`) gelingen ohne `sorry` und ohne `native_decide`; die
Gegenproben schlagen wie erwartet an. Ein Build in GitHub Actions steht aus (Workflow als eigener PR).

## Aufbau (wie `ziele/catch-up/lean/`)

| Datei | Inhalt | SHA-256 |
|---|---|---|
| `lean/lean-toolchain` | `leanprover/lean4:v4.35.0` | `ca5f1f60…330c` |
| `lean/lakefile.toml` | Paket `can_464`, Mathlib `v4.35.0`, `autoImplicit = false` | `8a90b037…7b2b` |
| `lean/lake-manifest.json` | aus `ziele/catch-up/lean/` übernommen (Mathlib-Commit `56a0058`), nur Paketname geändert | `d818b0b5…b208` |
| `lean/Can464/Challenge.lean` | Aussage-Datei, 69 Zeilen, importiert nur `Mathlib`, Modulsystem | `0e2e6819…52aa` |
| `lean/Can464/DefinitionChecks.lean` | Kontrollen der Definition, 39 Zeilen | `5f6653e4…52f4` |

Volle Prüfsummen: `sha256sum` im Lauf, Stand dieses Commits.

## Aussage-Datei: wie die Vorgaben aus Punkt 3 d umgesetzt sind

| Vorgabe | Umsetzung |
|---|---|
| doppelte Zeilen erlaubt | Zeilen sind eine Funktion `A : Fin N → Fin k → Fin q`; zwei Indizes dürfen dasselbe Wort tragen (B1, 0.2) |
| alle `t`-Mengen von Spalten | `∀ T : Finset (Fin k), T.card = t → …` |
| jedes Tupel | `∀ u : T → Fin q, ∃ i, ∀ c : T, A i c = u c` (B1, 0.1) |
| keine abschneidende Subtraktion | (F) steht in `ℤ`: `b`, `C`, `x = N − q^t` sind ganze Zahlen; `q^t <= N` ist ein eigener Teil der Aussage (B1, Glied 10) |
| Folgerungen ohne Infimum | `ca_4_6_4_ge_264`: jedes `A` mit `IsCoveringArray N 4 6 4 A` hat `264 <= N`; ebenso `ca_5_7_5_ge_3150` mit 3150. `CAN` wird nicht definiert. |
| (F) | `count_bound`: Voraussetzungen `1 <= t`, `2 <= q`, `q <= t + 1` wie Folgerung 1; Schluss `q^t <= N` und `b*(q^t + x) − q^(t+2) <= C*x*(x + 1)` mit `b = 1 + (t + 2)(q − 1)`, `C = (t + 2).choose t` |

Nicht formalisiert: der Satz (S) mit `c = min{1/2, (t+1)/q, C/b}` für `q > t + 1`. Punkt 3 d nennt nur (F),
264 und 3150. Ob das reicht, ist eine Frage für Prüfer C.

## Kontrollen der Definition (Punkt 3 e)

- **Positivkontrolle:** Die Zeilen `0000, 0111, 1011, 1101, 1110` sind ein bekanntes `CA(5; 2, 4, 2)`
  (`CAN(2, 4, 2) = 5`, Kleitman–Spencer; ca-tools Regel R3). Lean: `ca5_isCoveringArray` mit
  `decide +kernel`.
- **Negativkontrolle:** Dasselbe Array ohne die Zeile `0000` erfüllt die Definition nicht
  (`ca5Minus_not_isCoveringArray`, `decide +kernel`).
- **Gegenproben (nicht im Repo, Lauf in einer Wegwerf-Datei):** Die umgekehrten Behauptungen
  `IsCoveringArray 4 2 4 2 ca5Minus` und `¬ IsCoveringArray 5 2 4 2 ca5` scheitern („proved that the
  proposition … is false“ bzw. Kernel-Fehler). `¬ IsCoveringArray 5 3 4 2 ca5` gelingt (5 Zeilen reichen
  nicht für Stärke 3). Das Werkzeug unterscheidet also wirklich.
- **Axiome:** `#print axioms` für beide Kontrollen: `[propext, Classical.choice, Quot.sound]`.
  Für die drei Aussagen zusätzlich `sorryAx`, wie erwartet.
- `decide` ohne `+kernel` lief in die Heartbeat-Grenze (Elaborator); `+kernel` lässt nur den Kernel
  rechnen und fügt kein Axiom hinzu (siehe oben).

## Build (Punkt 3 c)

- Lokal, 22:02 UTC: `lake build` → `Build completed successfully (9049 jobs)`, drei Warnungen
  „declaration uses `sorry`“ in `Challenge.lean` Zeilen 50, 60, 65, sonst keine.
- **Gesperrt:** `releases.lean-lang.org`-Weg von elan (Toolchain-Download, 403) und `cache.mathlib.org`
  (Mathlib-Cache, `CONNECT tunnel failed, response 403`). Nicht über Spiegel umgangen.
- **Ersatz aus offiziellen Quellen** (CLAUDE.md, Regel 9):
  - Lean: GitHub-Release `leanprover/lean4` `v4.35.0`, Datei `lean-4.35.0-linux.tar.zst`,
    SHA-256 `7289597a44543246c9227b8cae501767e095ce17f6d448b95fc4a8dc97268f6d`; `lean --version`:
    commit `eb6cafb7290e8bd5f2937522d8d804f58f02bafc`.
  - Mathlib-Cache: Azure-Speicher `https://lakecache.blob.core.windows.net/mathlib4-master`, den Mathlib
    selbst als Konto des Caches nennt (`Cache/Infra.lean`, `azureAccountURL`, Container `master`: „only
    master CI writes here“), gesetzt über die von Mathlib vorgesehene Variable `MATHLIB_CACHE_GET_URL`.
    9031 Dateien. Prüfsumme: Die Cache-Dateien sind nach Inhalts-Hash benannt; eine eigene Prüfsumme
    habe ich nicht gebildet. Dieser Punkt ist eine Ermessensentscheidung; Justus möge sie bestätigen
    oder verwerfen. Der Build in Actions lädt vom normalen Server und ist davon unabhängig.

## Workflow (Punkt 3 f)

`.github/workflows/can-464-lean.yml`, nur `workflow_dispatch`, als eigener PR (liegt außerhalb von
`ziele/can-464/`, merged Justus). Schritte: frischer Checkout, elan, Verbot von `native_decide`,
`lake exe cache get`, `lake build`, Liste der `sorry`, `#print axioms` für alle fünf Sätze. Lokal nicht
lauffähig zu testen; die `#print axioms`-Datei ist dieselbe wie im lokalen Lauf.

## Nicht gemacht

- Palomar-Anforderungen (Protokoll 10: „mindestens Lean 4.35“, Modulsystem) nicht neu gelesen; die
  Datei nutzt Lean 4.35.0 und das Modulsystem wie `catch-up`.
- Prüfer C (Punkt 3 g) startet der Koordinator.
