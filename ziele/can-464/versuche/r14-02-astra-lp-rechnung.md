# R14-02 Rechnung zum LP-Entwurf von GPT 6.2 Astra (Stufe 2, Runde 3 von 6)

Gegenstand: `versuche/openrouter/r13-astra-lp-entwurf.md` (SHA-256 `215db159…a7c751`, gelesen vom Zweig
`can-464/R13-ASTRA-LP @ 3779213`, PR #47; nach der API um 11:52 UTC **offen, nicht gemergt**, s. Abweichungen).
Programm: `rechnung/r14-astra-lp/`. Kein Beweisversuch, keine neue Aussage.

## Ergebnis

**Das Programm liefert für `(4, 6, 4)` nicht mehr als 278.** Das gemittelte LP allein ergibt `N >= 275`, mit (1) aus
B2 als Vorfilter genau 278; das ganzzahlige Programm schließt in 30 Minuten nur 275 und 276 aus (HiGHS, ohne exaktes Zertifikat), bei 277 brach
es am Zeitlimit ab. Ob das IP mit mehr Zeit über 278 oder gar 285 käme, ist **unbelegt**. Nach der vorab festgelegten
Regel (unter 285) endet damit Stufe 2, es folgt der Meldeweg mit 278. Keine Zelle verletzt die Messlatte.

| Zelle | Messlatte | LP allein | (1) aus B2 | LP mit Vorfilter | ganzzahlig (volles Modell) |
|---|---|---|---|---|---|
| `(2,4,2)` | 5 | 5 | 5 | **5** | 5 |
| `(3,5,2)` | 10 | 10 | 10 | **10** | 10 |
| `(4,6,2)` | 21 | 20 | 19 | **20** | 20 |
| `(3,5,3)` | 33 | 30 | 32 | **32** | 32 |
| `(4,6,3)` | ≤ 111 | 92 | 93 | **93** | 93 |
| `(4,6,4)` | ≤ 340 | 275 | 278 | **278** | offen: ≥ 277 (bei 275 und 276 unzulässig), 277 nach 30 Min. unentschieden |

Einzige Zelle, an der das Programm über (1) aus B2 hinausgeht: `(4,6,2)` mit 20 statt 19 (wahrer Wert 21,
Johnson–Entringer). Das Fremdmodell hatte wenig Gewinn erwartet; das trifft zu.

## Belege je Zelle

**LP (Schritt 4a):** gemitteltes Modell, kleinstes `x` mit zulässigem LP (`lp_ausgabe.txt`).
- Bei `x_LP - 1` je ein exaktes Farkas-Zertifikat mit rationalen Gewichten (`zertifikate/lp_<t>_<k>_<q>_x<x>.txt`):
  Gewichtete Summe der Zeilen ergibt `Σ c_j z_j ≤ −1` mit allen `c_j >= 0` und `z_j >= 0`, Widerspruch. Gewonnen aus
  einer Ecke des Farkas-LP von HiGHS, danach aus deren Basis **exakt mit Brüchen neu gelöst**; zweimal geprüft:
  in `rechne_lp.py` und unabhängig aus der Datei allein (`pruefe_zertifikate.py`, Ausgabe `zertifikate_pruefung.txt`:
  alle sechs gültig). Negativkontrolle dazu: Jedes Zertifikat scheitert bei `x + 1`.
- Bei `x_LP` je eine exakt zulässige Ecke (aus der HiGHS-Basis mit Brüchen nachgerechnet, alle Zeilen erfüllt).
- Oberhalb von `x_LP` bis zur Messlatte stichprobenweise zulässig (Monotonie wie im Entwurf behauptet).
- Wo (1) bindet (`(3,5,3)`, `(4,6,3)`, `(4,6,4)`), ist das Zertifikat bei `x* − 1` die Zahlenprobe von (1):
  `(4,6,4)`, `x = 21`: `189 < 192`; `(4,6,3)`, `x = 11`: `94 < 108`; `(3,5,3)`, `x = 4`: `16 < 18`.
- Zertifikat `(4,6,4)`, `x = 18`: 214 Zeilen mit Gewicht ≠ 0, vor allem Familie 5 (Kopplung Wurzel–Kind: `Fmarg`,
  `Grows`, `Gsigma`, `Zmap`), dazu Familien 1, 2, 3, 4. **Familie 6 trägt dort nichts bei.**

**Ganzzahlig (Schritt 4b):** volles Modell ohne Mittelung, alle Variablen ganzzahlig, ohne Vorfilter, HiGHS 1.16.0,
höchstens 30 Minuten je Zelle (`ip_*.txt`). Zuerst das LP des vollen Modells: gleiches `x_LP` wie das gemittelte LP an
allen Zellen (Kreuzprobe der Mittelung). Gefundene ganzzahlige Punkte exakt nachgeprüft (alle Zeilen erfüllt).
**Unzulässigkeit des IP ist nur das Gleitkomma-Urteil von HiGHS, ohne exaktes Zertifikat** (der Entwurf verlangt
dafür einen Verzweigungsbaum; nicht gebaut).

## Kontrollen (vor jeder Rechnung)

`kontrollen.py`, Ausgabe `kontrollen_ausgabe.txt`.
- **Positiv:** echte Arrays aus `chrispbsmolen/ca-tools @ 7f522b4`, `table/arrays/`: `CA_5_2_4_2`, `CA_10_3_5_2`,
  `CA_21_4_6_2`, `CA_33_3_6_3` (zweimal auf 5 Spalten gekürzt), `CA_111_4_6_3`, `CA_340_4_6_4`; dazu je drei
  Varianten (Spalten- und Symbolpermutation, drei Zufallszeilen dazu, zwei Zeilen verdoppelt). Auf dem Träger
  berechnet, **jede Zeile aller Familien 1–6 exakt erfüllt**, im vollen und im gemittelten Modell (28 Punkte).
  Keine Familie musste entfernt werden.
- **Negativ:** vier verfälschte Zeilen; alle schlagen an echten Arrays an: `Σ v Z = (b_h + 1) M` (alle Zellen),
  Familie 6 mit `l·d` statt `(l − u)·d` (alle), Familie 3 Wurzel mit `x` statt `x + 1` (`(2,4,2)`), Familie 6
  Obergrenze `(n − 1)` statt `n` (`(2,4,2)`, `(3,5,2)`, `(4,6,2)`).

## Unklare Stellen des Entwurfs (so umgesetzt, nicht anders gelesen)

1. **Γ-Orientierung:** Der Entwurf schreibt `σ_c(f) = a oder b gemäß sortierter Orientierung`. Umgesetzt mit dem
   Typ in der Reihenfolge `(c, j)`; das ist dieselbe Zählung in anderer Schreibweise.
2. **Mittelung:** Der Entwurf erlaubt sie, schreibt das gemittelte Programm aber nicht aus. Umgesetzt: ein Wurzel-
   und ein Kindblock, Summen über Spalten bzw. Schnitte als Vielfache. Zusätzlich Symmetriezeilen `F(m,a,b) =
   F(m,b,a)` (Folge der Mittelung, eigene Zutat). Ohne sie ändert sich an keiner Zelle etwas (geprüft).
3. **Zeile `H <= …` in Familie 4** („man darf … hinzufügen“): aufgenommen; sie gilt nur bei `h − 1 >= q`, an allen
   sechs Zellen erfüllt. **Gleichung `Σ(2m − a − b) = (h − 1) L+`** („ebenfalls einfügen“): aufgenommen.
4. **Familie 5, „außerhalb seines Indexbereichs null“:** Kindprofile, deren Bild außerhalb der Wurzelindizes liegt
   (`V > 1 + ks`), sind auf null gesetzt.
5. **Paarkopplung bei `δ = k`:** rechte Seite null, im Kind gibt es den Abstand nicht; keine Zeile.
6. **Budgetzeile aus der „Antwort zu Punkt 5“** gehört nicht zu den Familien 1–6 und ist **nicht** umgesetzt.
7. **Restklassenschnitt im LP:** `z`, `θ` stetig, wie im Entwurf; dadurch wirkungslos (vom Entwurf selbst gesagt).
8. **Behauptung des Entwurfs, im IP folge (1) schon aus Familien 4 und 6:** nicht geprüft als Aussage; an den
   gerechneten Zellen liegt das IP nie unter (1).

## Abweichungen und eigene Fehler

- PR #47 war laut GitHub-API um 11:52 UTC offen, nicht gemergt, anders als in Justus' Nachricht. Den Entwurf habe ich
  vom Zweig gelesen; die Prüfsumme stimmt (`215db159…a7c751`).
- Zweig `claude/project-thread-g6d9y9` statt `can-464/R14-…` (Vorgabe der Umgebung); PR-Titel beginnt mit dem Kürzel.
- Ein erster IP-Lauf brach mit Status „Not Set“ ab (Option `threads` in highspy); ohne die Option wiederholt.
- HiGHS 1.16.0 (`pip install highspy`, MIT-Lizenz) wurde für die Runde installiert.
- Kein Subagent, keine Fremdmodell-Anfrage in dieser Runde. Rechenzeit: LP unter 2 s je Zelle, IP siehe `ip_*.txt`.

## Offene Punkte

- IP-Unzulässigkeit ohne exaktes Zertifikat. IP `(4,6,4)` bei `x = 21` (277) offen; `x = 20` brauchte 18 Minuten.
- Kounias–Petros 1975 nicht im Wortlaut gelesen (nur die Lesart von ca-tools, `r14-01-stand-wache.md`).
- Nichts hiervon ist von einem unabhängigen Prüfer nachgerechnet (Protokoll 5.2 verlangt zwei Programme).

## Empfehlung

Abbrechen: Das Programm erreicht 285 nicht (LP mit Vorfilter 278; IP in 30 Minuten nicht über 277 entschieden). Nach der Entscheidungsregel endet Stufe 2; Meldeweg mit 278.
