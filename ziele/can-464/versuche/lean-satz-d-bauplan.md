# Bauplan LEAN-SATZ-D, Stufe 0

Datum 07.12.2026. Auftrag `Justus42/covering-arrays-theory`, `docs/fernziel/AUFTRAG_LEAN_SATZ_D.md`
(Branch `claude/lean-satz-d` @ `6faa92c`, noch nicht gemergt), von Justus im Chat übergeben. Nur Stufe 0.
Kein Lean-Code geschrieben, kein Actions-Lauf.

**Ergebnis vorab.**

1. **Füredis Artikel ist nicht gelesen.** Die Adresse aus dem Auftrag liefert vom offiziellen Server
   `old.renyi.hu` 404, ebenso der ganze Ordner `~furedi/`. Den zweiten offiziellen Host `www.renyi.hu`
   hat der Sicherheitsfilter dieser Sitzung abgelehnt. Was hier über Füredis Satz steht, ist
   **unbelegt**: aus zweiter Hand (Projektdokument) oder eigene Herleitung.
2. Satz D lässt sich mit Füredi als Annahme bauen. Gut die Hälfte der Glieder liegt schon in
   `K3CouplingChain.lean` und `K3CouplingParity.lean`. Lemma `triples` ist das vorhandene
   `parityLemma` mit `D = 0` (siehe L9).
3. **Die Gegenprobe aus dem Auftrag greift bei `q = 3` nicht.** Mit `L + 1` statt `L` ergibt sich
   wegen der Kappung bei `2q` derselbe Wert `D(3) = 6`. Ersatz siehe Abschnitt 5.
4. **Risiko Zeilengrenze:** `lean/Can464/*.lean` hat schon 10.077 Zeilen. Protokoll §10 nennt
   „höchstens 10.000 Zeilen“. Frühere Berichte lesen das als Grenze je Datei. Satz D bringt etwa
   1.200 bis 1.800 Zeilen dazu. Die Lesart muss Justus entscheiden.

## 1. Füredis Satz in der benötigten Form

### 1.1 Was der Beweis von Satz D braucht

Sei `v = q² + q + 1`. Gegeben ist eine Familie von genau `v + 1` **paarweise verschiedenen**
Blöcken der Größe `q + 1` auf `v` Punkten. Jedes Paar verschiedener Punkte liegt in mindestens einem
Block. **Behauptung:** Es gibt einen Block `b₀`, ohne den jedes Paar in genau einem der übrigen `v`
Blöcke liegt. Die übrigen Blöcke sind dann die Geraden einer projektiven Ebene der Ordnung `q`.

Vorschlag für die Lean-Definition (Stufe 1):

```lean
/-- Füredi 1989, Thm. 2.1 (laut Projektdokument), in der Form, die Satz D braucht:
`q² + q + 2` paarweise verschiedene `(q + 1)`-Mengen auf `q² + q + 1` Punkten, die jedes Paar
überdecken, enthalten `q² + q + 1` Mengen, die jedes Paar genau einmal überdecken. -/
def FurediOutstanding (q : ℕ) : Prop :=
  ∀ (P ι : Type) [Fintype P] [DecidableEq P] [Fintype ι] (B : ι → Finset P),
    Fintype.card P = q ^ 2 + q + 1 → Fintype.card ι = q ^ 2 + q + 2 →
    (∀ b, (B b).card = q + 1) → Function.Injective B →
    (∀ p p' : P, p ≠ p' → ∃ b, p ∈ B b ∧ p' ∈ B b) →
    ∃ b₀ : ι, ∀ p p' : P, p ≠ p' → ∃! b : ι, b ≠ b₀ ∧ p ∈ B b ∧ p' ∈ B b
```

Begründung der Form:
- „Enthält eine projektive Ebene“ als „ein Block fällt weg, der Rest überdeckt genau einmal“. Das
  vermeidet eine Mathlib-Struktur in der Annahme. Für `q ≥ 2` ist ein Paarsystem mit genau einer
  Überdeckung, `v` Punkten und `v` Blöcken der Größe `q + 1` eine projektive Ebene der Ordnung `q`.
  In Lean ist das die Brücke L12. Satz D selbst braucht die Brücke nicht.
- `Function.Injective B` entspricht „ohne doppelten Block“ im Auftrag. Den Fall mit Duplikat
  erledigt Satz D selbst (L4). Die Annahme ist also schwächer als nötig, nicht stärker.
- Universen fest auf `Type`. Die Punkt- und Indextypen aus K3 (`Pt q`, `Idx A σ`) liegen in `Type`.

### 1.2 Abgleich mit dem Wortlaut: nicht möglich

| Quelle | Inhalt | Belegart |
|---|---|---|
| `covering-arrays-theory`, `docs/fernziel/R1_CKRS_UNGERADE_SEKANTEN.md` §2.2 (ChatGPT, 03.12.2026; „S. 322, Thm. 2.1, im Original (Seitenbild) nachgesehen“) | „Hat eine Menge `n²+n+1` Elemente und besitzt sie eine Familie von `n²+n+2` Teilmengen der Größe `n+1`, die alle ungeordneten Paare überdeckt, so enthält diese Familie die Geraden einer projektiven Ebene der Ordnung `n`.“ | Paraphrase aus zweiter Hand, hier nicht nachgeprüft |
| Websuche 07.12.2026 (Auszug der Suchmaschine, nicht der Artikel) | Bezug auf de Bruijn–Erdős (1948): Gleichheit nur bei Beinahe-Büschel oder projektiver Ebene; Baker zeigt, dass ein „direktes Analogon“ des Hauptsatzes mit Baer-Unterebenen scheitert | Suchtreffer, unbelegt |

Offen und für die Formalisierung wichtig:
- Verlangt Thm. 2.1 verschiedene Mengen, Mengen der Größe **genau** oder **höchstens** `n + 1`, und
  gilt er für alle `n ≥ 2` oder nur für einen Bereich? Die Paraphrase nennt keinen Bereich.
- Welche Hilfsmittel nutzt der Beweis? **Unbelegt.** Der Suchtreffer legt de Bruijn–Erdős nahe.

Weil die Paraphrase keine Verschiedenheit verlangt, ist `FurediOutstanding` mit `Injective` eher
schwächer als Thm. 2.1. Das ist für Satz D unschädlich. Wer Stufe 2 beginnt, muss den Artikel vorher
lesen.

### 1.3 Was Mathlib hat (geprüft an `Mathlib/Combinatorics/Configuration.lean`, Rev. `56a0058`)

- `Configuration.Nondegenerate`, `HasPoints`, `HasLines`, `ProjectivePlane`, `ProjectivePlane.order`.
- `HasLines.card_le : Fintype.card P ≤ Fintype.card L`: Ungleichung vom Typ de Bruijn–Erdős für
  nichtentartete Konfigurationen. Die Gleichheitsaussage (Beinahe-Büschel oder Ebene) fehlt dort.
- `HasLines.hasPoints`: Bei `|P| = |L|` schneiden sich je zwei Geraden. Das spart in L12 den Nachweis
  des Schnittpunkts.
- `ProjectivePlane.pointCount_eq`, `lineCount_eq`, `card_points`, `one_lt_order`.
- Blockpläne, Fisher-Ungleichung und Inzidenzmatrizen von Designs habe ich dort nicht gefunden. Die
  übrige Mathlib habe ich nicht durchsucht (unbelegt). Rang und Determinanten (`Matrix.rank`) gibt es
  allgemein.

### 1.4 Eigener Befund: Sonderfall in Array-Form (eigene Herleitung, ungeprüft)

Satz D braucht Füredi nur für eine besondere Familie: `∞` liegt auf genau `q + 1` Blöcken
(Achsenblöcke), und alle übrigen Blöcke sind Transversalen der Spaltenklassen. Das ist genau ein
`CA(q²+1; 2, q+1, q)`, also ein Schnitt mit einer überzähligen Zeile. Für so ein Array gilt
elementar:

- In jeder Spalte `i` tritt genau ein Symbol `h_i` `(q+1)`-mal auf, jedes andere `q`-mal. Grund: Jedes
  Symbol braucht mindestens `q` Zeilen, und die Summe ist `q² + 1`.
- In jedem Spaltenpaar `(i, j)` tritt die Zelle `(h_i, h_j)` genau zweimal auf, jede andere genau
  einmal.
- Daraus folgt: Eine Zeile ist genau dann entbehrlich (der Rest ist ein `OA(q²; 2, q+1, q)` vom
  Index 1), wenn sie gleich dem „schweren Wort“ `h = (h_1, …, h_{q+1})` ist.

Füredi im Sonderfall heißt also: **In jedem `CA(q²+1; 2, q+1, q)` ist das schwere Wort eine Zeile.**
Das ist eine Ausweichroute für Stufe 2, falls der allgemeine Beweis zu schwer ist. Einen Beweis
dieser Aussage habe ich nicht. Erste Doppelzählungen (Momente der Übereinstimmung mit `h`,
Sekanten durch Nicht-Schwerpunkte) ergeben nur Identitäten. Die Aussage folgt aus Füredi, falls die
Paraphrase stimmt.

## 2. Lemmaliste

Bezeichnungen wie im Manuskript: `B = C(q+1, 3)`, `Q = q²(q−1)`, `L = ⌈q/4⌉ = (q+3)/4` in `ℕ`,
`d = N − q³`. Spalte `0` ist die feste Spalte `j`, die übrigen sind `i.succ` mit `i : Fin (q+1)`, wie
in K3. „vorh.“ bedeutet: in `K3CouplingChain.lean` / `K3CouplingParity.lean` schon bewiesen.

| Nr. | Inhalt | Lean-Aussage (Skizze) | hängt ab von | vorh. | Größe |
|---|---|---|---|---|---|
| L0 | Definitionen | `tripleL q := (q+3)/4`; `dBound q := min (2*q) ((Q*L + (B−L) − 1) / (B−L))`; `IsExactCover B` (jedes Paar genau einmal) | – | – | 30 |
| L1 | Spalten- und Paarzählung | `sq_le_colCount`, `q_le_pairCount`, `sum_pairCount`; neu: `∑ σ, colCount A 0 σ = N` | – | fast | 20 |
| L2 | kleiner Schnitt | `N < q³ + 2q → ∃ σ, colCount A 0 σ = q² ∨ colCount A 0 σ = q²+1`; ebenso `N < q³ + q → ∃ σ, colCount A 0 σ = q²` | L1 | nein | 50 |
| L3 | Paarüberdeckung des Schnitts | `cut_cover` (Blöcke `cutBlocks A σ` auf `Pt q`) | L1 | ja | 0 |
| L4 | genau `v` Blöcke ⇒ genau einmal | `card ι = v → (∀ b, card = q+1) → cover → IsExactCover B` (Zählung `∑ C(q+1,2) = C(v,2)` mit `sum_pairDeg_erase`) | – | teilw. | 80 |
| L5 | ein Block mehr ⇒ entbehrlicher Block | `card ι = v+1 → … → FurediOutstanding q → ∃ b₀, IsExactCover (B ∘ ((↑) : {b // b ≠ b₀} → ι))`: Duplikat oder Füredi | L4 | nein | 70 |
| L6 | Achsenblöcke bleiben | `b₀ = Sum.inl s₀` (kein Achsenblock): `G_i` ist der einzige Block durch `{∞, (i, a)}` | L5 | nein | 40 |
| L7 | Index-eins-OA | `E` = Schnittzeilen ohne `s₀`: `card E = q²`; für `i ≠ i'` und Symbole `a, b` genau ein `e ∈ E` mit `A e i.succ = a ∧ A e i'.succ = b` | L4–L6 | nein | 90 |
| L8 | Tripel einer Restzeile | für `r ∉ E`: `#{J ⊆ Fin (q+1), |J|=3 : ∃ e ∈ E, A e = A r auf J.succ} = T(X_r)` in der Ebenenfamilie (`= ∑_{e∈E} C(a'(r,e), 3)`, disjunkt nach L7) | L7, `card_rowBlock_inter`, `card_axisBlock_inter` | teilw. | 150 |
| L9 | Lemma `triples` | Ebenenfamilie: `blockDegree = q+1` an jedem Punkt (`sum_pairDeg_erase`), also `D = 0`; mit `parityLemma`: `q² − 1 ≤ 4q·T` und damit `L ≤ T` für `|X| = q+2`, `q` ungerade | L4, `parityLemma` | ja | 60 |
| L10 | fehlende Zellen | Doppelzählung: Injektion fehlender Zellen `(J, u)` (von `E` nicht überdeckt, `B·Q` Stück wegen L7) in Paare `(r ∉ E, J)`: `B·Q ≤ ∑_{r∉E} (B − T(X_r)) ≤ (N − q²)(B − L)` | L7–L9 | nein | 200 |
| L11 | Schlussarithmetik | `B·Q ≤ (Q+d)(B−L) → L < B → (Q·L + (B−L) − 1)/(B−L) ≤ d`; Fall `d ≥ 2q` trivial; `q³ + dBound q ≤ N` | L10 | nein | 60 |
| L12 | Brücke zu Mathlib | `IsExactCover` mit `v` Punkten, `v` Blöcken der Größe `q+1`, `q ≥ 2` ⇒ `HasProjectivePlaneOfOrder q` | L4 | nein | 200 |
| H1 | Satz D | `SatzD : ∀ q N A, FurediOutstanding q → Odd q → 3 ≤ q → IsCoveringArray N 3 (q+2) q A → q^3 + dBound q ≤ N` | L2–L11 | – | 60 |
| H2 | Zusatz | `∀ q N A, FurediOutstanding q → 2 ≤ q → ¬ HasProjectivePlaneOfOrder q → IsCoveringArray N 3 (q+2) q A → q^3 + 2*q ≤ N` | L2–L6, L12 | – | 40 |
| H3 | ohne Füredi | `∀ q N A, Odd q → 3 ≤ q → IsCoveringArray … → q^3 + q ≤ N` (für `d < q` hat ein Schnitt genau `q²` Zeilen; L4, L7–L11 mit `dBound ≥ (3q−1)/2 > q`) | L2, L4, L7–L11 | – | 50 |
| K | Checks-Datei | Bindung `IsCoveringArray ↔ Can464.IsCoveringArray` per `Iff.rfl`, `example : SatzD := …`, `#print axioms` je H1–H3, Kontrollen aus Abschnitt 5 | alle | – | 150 |

Summe Stufe 1 (ohne Füredi) grob **1.200 bis 1.800 Zeilen** in etwa 5 Dateien `DSmall{Challenge,Cut,
Count,Plane,Checks}.lean`. Die Größen sind Schätzungen nach den K3- und K4-Dateien, nicht gemessen.

Formabweichungen gegenüber dem Auftrag (zur Entscheidung):
- `q^3 + D q ≤ N` statt `D q ≤ N − q³`. Gleichwertig, vermeidet die abgeschnittene Subtraktion in `ℕ`.
- **`ℕ` statt `ℚ`**: `D q` mit ganzzahliger Aufrundung `(a + b − 1)/b`. Die Tabellenwerte (Stufe 3)
  gehen dann per `decide`. Ob Mathlib eine eigene `⌈/⌉`-Schreibweise für `ℕ` hat, ist ungeprüft.
- Zusatz H2 mit `2 ≤ q` statt `Odd q ∧ 3 ≤ q`. Das ist stärker, und der Beweis braucht keine
  Ungeradheit.

## 3. Begriff „projektive Ebene der Ordnung q“

Vorschlag: Mathlib verwenden, wie im Auftrag gewünscht.

```lean
def HasProjectivePlaneOfOrder (q : ℕ) : Prop :=
  ∃ (P L : Type) (_ : Membership P L) (_ : Configuration.ProjectivePlane P L),
    Finite P ∧ Finite L ∧ Configuration.ProjectivePlane.order P L = q
```

- Der Begriff steht nur in H2. H1 und H3 arbeiten mit der konkreten Familie `IsExactCover`, denn L8
  bis L10 brauchen die Blöcke als `Finset (Pt q)` und keine Mathlib-Klasse.
- `Finite` statt `Fintype`, weil `order`-Lemmas `[Finite P] [Finite L]` verlangen.
- Für L12: `L := {b // b ≠ b₀}` als eigener Typ mit `Membership P L` über `p ∈ B b`. `HasLines` aus der
  genau-einmal-Eigenschaft, `HasPoints` über `HasLines.hasPoints` mit `|P| = |L| = v`, `exists_config`
  mit drei nicht kollinearen Punkten (aus `q ≥ 2`), `order = q` aus `pointCount_eq` und Blockgröße
  `q + 1`.

## 4. Die zwei größten Risiken

1. **Stufe 2 (Füredi) ist nicht planbar.** Der Artikel ist nicht gelesen, und die Quelle im Auftrag
   ist tot. Beweisgang, Hilfsmittel und Geltungsbereich sind unbekannt. Ohne Beweis: Mathlib hat
   de Bruijn–Erdős nur als Ungleichung. Den Gleichheitsfall müsste man selbst bauen, falls Füredi ihn
   braucht. Ausweichroute ist der Sonderfall 1.4 (schweres Wort); dafür fehlt aber ebenfalls ein
   Beweis. Stufe 1 bleibt in jedem Fall lieferbar.
2. **Buchhaltung in L8 und L10.** Dreiermengen `J ⊆ Fin (q+1)`, verschoben nach `Fin (q+2)` per
   `succ`, Belegungen `u : J → Fin q`, die Injektion fehlender Zellen in Paare (Zeile, `J`), dazu
   Teilfamilien über Subtypen von `Idx A σ`. Bei K3 und K4 war diese Art Zählung der größte
   Einzelposten. Dazu kommt die Mathlib-Brücke L12 (`Membership`-Instanz, `exists_config`).

Nebenrisiko: die Zeilengrenze aus Protokoll §10 (siehe Ergebnis, Punkt 4).

## 5. Kontrollen (für Stufe 1 festgelegt)

- **Nicht-Leerheit von `FurediOutstanding 2`:** Fano-Ebene plus ein achter, neuer 3-Block auf
  `Fin 7`. Alle Voraussetzungen und die Folgerung per `decide` (`b₀` = Zusatzblock). Annahmen von H1
  außer der CA-Eigenschaft bei `q = 3` und `q = 25`: `Odd`, `3 ≤ q` per `decide`.
- **Positivkontrolle:** `dBound 3 = 6` per `decide`, also `CAN(3, 5, 3) ≥ 33` (bekannt 33). Werte
  `dBound q` für ungerades `q` von 3 bis 25, nachgerechnet mit einem Wegwerf-Skript (nicht im Repo):
  6, 10, 11, 17, 17, 23, 23, 29, 29, 35, 35, 41. Sie stimmen mit Tabelle S1 im Manuskript und mit
  R1b in `R1_CKRS_UNGERADE_SEKANTEN.md` §5 überein.
- **Gegenprobe, Befund:** `L + 1` bei `q = 3` ändert das Endergebnis nicht. Ohne Kappung ist
  `⌈18·2/2⌉ = 18`, mit Kappung `min(6, 18) = 6`. Die Zahl taugt also nicht als Gegenprobe.
  Vorschlag: die Gegenprobe auf Lemmaebene. „`T(X) ≥ L + 1 = 2` für jede 5-Menge einer Ebene der
  Ordnung 3“ ist falsch. In PG(2,3) (13 Punkte) gibt es 5-Mengen mit genau einem kollinearen Tripel.
  Das hat eine vollständige Aufzählung im Wegwerf-Skript ergeben; das Minimum ist dort 1. In Lean als
  `decide` über eine explizite PG(2,3) bauen: Der Beweis von L9 kann `L + 1` nicht liefern. Auf der
  Ebene der Zahlen schlägt `L + 1` erst ab `q = 7` durch (11 → 14). Für `q = 7` ist `Δ ≥ 14` aber
  wahr (Hall, BBFT), dort ist die Variante also nicht falsch, nur unbewiesen.

## 6. Anhalten

Stufe 0 endet hier. Stufe 1 beginnt nur nach OK. Vor Stufe 2 muss Füredis Artikel aus einer
erreichbaren offiziellen Quelle gelesen werden.
