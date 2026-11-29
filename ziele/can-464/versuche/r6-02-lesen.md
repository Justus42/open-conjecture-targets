# R6-02 Lesesitzung: Johnson–Entringer 1989, Johnson 1990, CKRS Satz 8.1, `q`-äre Fassungen

- **Datum:** 29.11.2026, nach der Stand-Wache (R6-01). Kein Beweisversuch. Was hier „Herleitung“ heißt, ist
  meine Einordnung, nicht geprüft.
- **Frage (ZIEL.md, Runde 6):** Ist der Schluss von B1 (Glieder 10, 11) im selben Rahmen verschärfbar?

## Quellen und Lesestand

| Quelle | Datei | Lesestand |
|---|---|---|
| K. A. Johnson, R. Entringer, „Largest induced subgraphs of the n-cube that contain no 4-cycles“, J. Combin. Theory Ser. B 46 (1989) 346–355 | Upload Justus 29.11.2026, 10 Seiten, SHA-256 `085881c1642c3b7ae45665252ee3efde1ea68ac3e58dde324daeccfd0cbae6ca` (das zuerst hochgeladene `.mht`, SHA-256 `98db03b3…`, enthielt nur die Verlagsseite mit Abstract) | ganz gelesen (Textschicht des Scans; Formeln teils verstümmelt, Struktur lesbar) |
| K. A. Johnson, „A hypercube problem“, Fibonacci Quarterly 28 (1990), Heft 2, S. 121 ff. | Upload Justus, 8 Seiten, SHA-256 `4b800d69de0fd9b4de0bb8938ab9459eacca17e88fc946b3c326abcb856272b3` | Abschnitte 1–4 gelesen (S. 121–127), Rest überflogen |
| CKRS 2010, Autoren-Preprint | Upload aus Runde 1, SHA-256 `8d6e9fff…dbaa` | S. 22–24 neu gelesen: Liste (17), Satz 8.1 mit Beweis |

## 1. Johnson–Entringer 1989 im Wortlaut

**Satz (S. 347), wörtlich bis auf Satzzeichen:** „Let `V_j^n = {v ∈ V(Q_n) : |v| ≡ j (mod 3)}` and set
`S_n = V_r^n ∪ V_{r−1}^n`, where `r_n` is chosen from {0, 1, 2} so that `n ≡ 2r_n or 2r_n − 1 (mod 6)`. Then for
`n ≥ 1`: I. If `S ⊆ V(Q_n)` and `|S| > ⌈2^{n+1}/3⌉` then `⟨S⟩` contains a `C_4`. II. … `|S_n + c| = ⌈2^{n+1}/3⌉`
and `⟨S_n + c⟩` contains no `C_4`. III. If … `|S| = ⌈2^{n+1}/3⌉` and `⟨S⟩` contains no `C_4`, then `S = S_n + c`.“

**Übersetzung in CA-Sprache (Herleitung, deckt sich mit dem CKRS-Zitat aus R1-01 §8):** Ein 4-Kreis im
induzierten Teilgraphen ist eine volle zweidimensionale Seitenfläche. Eine Wortmenge ist genau dann ein
`CA(N; n − 2, n, 2)` (ohne doppelte Zeilen), wenn ihr Komplement keine volle Seitenfläche enthält. Also
`CAN(n − 2, n, 2) = 2^n − ⌈2^{n+1}/3⌉ = ⌊2^n/3⌋`. Die Autoren sagen selbst (S. 347), ihr Ergebnis sei die
exakte Bestimmung von `f(n, n − 2)` aus Becker–Simon.

**Beweisweg von Teil I (S. 348–350):** Induktion über `n`, nur mit Symbolschnitten.

1. Lemma 3: Rekursion `|S_n| = 2|S_{n−1}|` für `n` gerade, `= 2|S_{n−1}| − 1` für `n` ungerade (so lese ich die
   verstümmelte Formel (1); unsicher), und die Paritäten von `⌈2^n/3⌉` je nach `n`.
2. Ist `|S| ≥ ⌈2^{n+2}/3⌉ + 1` in `Q_{n+1}`, so zwingt die Induktionsannahme beide Hälften `S(0)`, `S(1)` auf
   genau den Extremwert, ebenso die Viertel `S(a, b)`.
3. Dann werden Achtel und Sechzehntel `S(a, b, c, d)` über Paritäten festgelegt, bis eine Summe gerader und
   ungerader Größen einen Widerspruch gibt („`2(…) = 6⌈2^{n−2}/3⌉ − 3`. Since this is impossible …“).

Das ist **kein Zählargument über Kugeln oder Übereinstimmungen** wie B1, sondern Symbolschnitt-Rekursion
`CAN(t, t + 2, 2) >= 2 CAN(t − 1, t + 1, 2)` plus eine Paritätsbuchhaltung, die die Gleichheitsfälle ausschließt.
Die Parität kommt aus den Gewichtsklassen mod 3, also aus `q = 2`. Teil III (Eindeutigkeit) braucht eine lange
Fallunterscheidung (Abb. 1, 2, Lemma 4).

**Bezug zur Astra-Antwort:** Abschnitt 2 der Antwort („Binäre Gleichheitsfälle der Symbolrekursion koppeln“,
`CAN(4, 6, 2) >= 2 CAN(3, 5, 2) + 1`) ist dieselbe Denkfigur wie Johnson–Entringer Teil I in einem Einzelfall
(Herleitung). Das Ergebnis `CAN(4, 6, 2) = 21` steht ohnehin bei Johnson–Entringer. Abschnitt 1 der Antwort
(Ungleichung (1)) nennt Johnson–Entringer nicht.

**`q`-äre Fassung:** Steht nicht darin. Der Schluss (Conclusions, S. 355) nennt nur 6-Kreise und Kanten-Fassungen.

## 2. Johnson 1990 (Fibonacci Quarterly 28-2)

Behandelt `f(n, k)`, die größte induzierte Teilmenge von `Q_n` **ohne Unterwürfel `Q_k`**. Für `k = 4` eine
**Konstruktion** über Gewichtsklassen mod 5 (Satz 2 mit Fibonacci- und Lucas-Zahlen): `f(n, 4) >= 2^n − V(n)`.
In CA-Sprache (Herleitung) ist das eine **obere** Schranke für `CAN(n − 4, n, 2)`, also binär, Spalte `k = t + 4`,
und eine Konstruktion, keine untere Schranke. Zitiert für `k = 2` Johnson–Entringer. **Kein Bezug** zu unteren
Schranken für `(4, 6, 4)`, keine `q`-äre Fassung.

## 3. CKRS Satz 8.1 und sein Beweis (S. 23–24)

**Aussage:** `CAN(3, q + 2, q) >= q^3 + 6 / 10 / 11 / 12` für `q = 3 / 5 / 7, 9 / ungerade >= 11`.

**Beweis in Schritten (nacherzählt, wörtliche Teile in Anführungszeichen):**

1. Annahme `CA(q^3 + a; 3, q + 2, q)` mit `a < 2q`. Dann hat eine Spalte ein Symbol `σ` mit `q^2` oder `q^2 + 1`
   Zeilen (Symbolschnitt). Diese Spalte wird gestrichen, die Schnittzeilen heißen „plane rows“.
2. Die Schnittzeilen sind ein Covering Array der Stärke 2 in `q + 1` Spalten. Mit einem Zusatzpunkt `∞` und den
   „Achsengeraden“ wird daraus ein 2-Überdeckungsdesign mit `q^2 + q + 1` oder `q^2 + q + 2` Geraden; nach
   Füredi enthält es eine projektive Ebene der Ordnung `q`.
3. Jede andere Zeile gibt eine Punktmenge `S` aus `q + 2` Punkten. „Because q is odd, there is a line of the
   plane containing at least three points in S (otherwise, S is a hyperoval).“ Also deckt jede Nicht-Schnittzeile
   höchstens `C(q + 1, 3) − 1` noch fehlende Tripel ab.
4. Zählung: Fehlend sind `C(q + 1, 3) q^2 (q − 1)` Tripel. Daraus die Schranke; für `q >= 5` mit einem
   Oval-Argument (Dembowski 3.2.25) sogar `− 2` je Zeile.

**Rahmen:** Symbolschnitt + Geometrie der Schnittzeilen + Zählung der fehlenden `t`-Tupel. Das ist ein anderer
Rahmen als B1 (Kugeln, Bonferroni, Überschuss je `t`-Menge). Er ist aber **derselbe Rahmen wie Ungleichung (1)
der Astra-Antwort** (Symbolschnitt, dann Zählung von Löchern im Schnitt), Herleitung.

**Übertragbarkeit auf `(4, 6, 4)` (Herleitung, nicht geprüft):** Schritt 3 braucht ungerades `q`: Für gerades `q`
gibt es Hyperovale, und genau deshalb ist `CAN(3, q + 2, q) = q^3` für gerades `q` (Hyperoval-OA nach Bush; so
auch `covering-arrays-theory/docs/LITERATURE_CHECK_PHASE8.md`, Z. 117, `@ 5821cff`). Für `t = 4` wäre der Schnitt ein `CA(64 + e; 3, 5, 4)`; dessen Struktur ist kein Gegenstand der
gelesenen Quellen. Eine direkte Übertragung ist nicht in Sicht.

## 4. `q`-äre Fassungen

In keiner gelesenen Quelle (Johnson–Entringer, Johnson 1990, CKRS, R1/R2-Quellen) steht eine `q`-äre Fassung von
Johnson–Entringer. CKRS Liste (17) gibt für `CAN(s, s + 2, q)`, `s >= q`, nur `q^s + 1` (Bush). Die Stand-Wache
R6-01 fand keine (Belegart Suche).

## 5. Einschätzung zur Frage der Runde

- **Im Rahmen von B1** (Glied 10 nimmt an, dass der ganze Überschuss `x` in jeder `t`-Menge auf einem Tupel
  sitzt; Glied 11 summiert das über alle `t`-Mengen): Keine gelesene Quelle liefert eine gemeinsame Schranke über
  alle `t`-Mengen zugleich. Ich sehe dort keinen konkreten besseren Schluss (Herleitung, kein Versuch gemacht).
- **Was die Literatur stattdessen hat:** Symbolschnitt-Argumente (Johnson–Entringer binär, CKRS 8.1 für `t = 3`,
  ungerades `q`). Ungleichung (1) der Astra-Antwort gehört in diese Familie, nicht zu B1.
