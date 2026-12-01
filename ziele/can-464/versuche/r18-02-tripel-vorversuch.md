# R18-02 Vorversuch „Tripel“: Punkt 7 und Punkt 8 des Sol-Entwurfs als Zusatz zum LP aus Runde 14

Auftrag: Justus, 01.12.2026 (Runde 18, eine Runde). Quelle: `versuche/openrouter/r17-sol-sdp-entwurf.md`
(SHA-256 `b2661783016104c3…`) samt Begleitnotiz `r17-sol-sdp-entwurf-auftrag.md`. Entwurf eines Fremdmodells, nichts
daraus gilt als belegt. Programm: `rechnung/r18-tripel/`, setzt auf `rechnung/r14-astra-lp/astra_lp.py`
(SHA-256 `9919de096fac0e67…`, unverändert) auf. Kein voller SDP-Bau. Keine neue Aussage, Status unberührt.

## Ergebnis

**Der Zusatz bringt an keiner der sechs Zellen etwas.** Mit Punkt 7 und Punkt 8 bleibt jeder Wert genau beim LP aus
Runde 14. Bei `(4,6,2)` erreicht das Programm nicht 21 (bleibt 20), bei `(3,5,3)` nicht 33 (30, mit (1) 32). Bei
`(4,6,4)` ergibt es 275, mit (1) 278. Messlatte 285 nicht erreicht. Alle Kontrollen bestanden.

| Zelle | LP R14 | + P7 | + P8 | + P7 + P8 | mit Vorfilter (1) | Messlatte |
|---|---|---|---|---|---|---|
| `(2,4,2)` | 5 | 5 | 5 | **5** | 5 | wahr 5 |
| `(3,5,2)` | 10 | 10 | 10 | **10** | 10 | wahr 10 |
| `(4,6,2)` | 20 | 20 | 20 | **20** | 20 | wahr 21 |
| `(3,5,3)` | 30 | 30 | 30 | **30** | 32 | wahr 33 |
| `(4,6,3)` | 92 | 92 | 92 | **92** | 93 | ≤ 111 |
| `(4,6,4)` | 275 | 275 | 275 | **275** | 278 | 285 (Regel), ≤ 340 |

„+ P8“ = beide Formen von Punkt 8 (unten); P8b allein gibt dieselben Werte (`lp_ausgabe.txt`).

**Wie belastbar:** Die Zahlen sind HiGHS-Urteile in Gleitkomma, also Hinweise. Zusätzlich gilt exakt:
- Am ersten zulässigen `x` hat das Programm mit P7 + P8 an allen sechs Zellen eine zulässige Ecke, mit Brüchen
  nachgerechnet, alle Zeilen exakt erfüllt (`exakt_ausgabe.txt`). Der Zusatz hebt die Schranke also **nachweislich nicht**.
- Nach unten: Das neue Programm enthält das LP aus Runde 14 vollständig. Dessen exakte Farkas-Zertifikate bei
  `x_LP − 1` (Runde 14) gelten daher weiter. Ein eigenes Zertifikat für das erweiterte Programm habe ich nicht gebaut.

## Was umgesetzt ist

Im gemittelten Modell von Runde 14 (Wurzel `R`, Kind `C`) kommen hinzu:

**Punkt 7, Wurzel-Tripel-LP** (`tripel_lp.py`, `add_point7`):
1. *Tripelorbits:* je ungeordneter Tripeltyp verschiedener Wörter eine Variable (Mittelwert von `b_a b_b b_c`).
   Typ = Zahl der Spalten „alle gleich“, „genau eines allein“ (drei Rollen, sortiert), „alle verschieden“.
   Zahl der Typen: 6, 10, 16, 35, 57, 57 für die sechs Zellen. Einer- und Paarmomente sind `S/q^k` bzw.
   `2A_d/(q^k C(k,d) s^d)` aus den vorhandenen Variablen.
2. *Boolesche Atome:* alle Produkte aus `b_u` und `1 − b_u` auf höchstens drei verschiedenen Wörtern ≥ 0.
3. *Multiplizierte Flächenüberdeckung:* für jedes Atom auf höchstens zwei Wörtern und jede Fläche (2 freie Spalten)
   `Σ_{u∈F} E[I b_u] ≥ E[I]` und `≤ (x + 1) E[I]`.
4. *Drittes Kugelmoment:* `Σ_w C(v_w, 3) = Σ_Tripel |B(a)∩B(b)∩B(c)|` (Gleichung mit dem Wurzelprofil `Z`).

**Punkt 8:** `2T ≤ n(q−1)² [n(S − q^t) − (S − M − H)]`, gemittelt über alle `kq` Kinder, in zwei Formen:
- **P8a:** mit `T` über die Tripelvariable vom Typ „3 Spalten, in denen je eine Zeile allein steht“ (jedes solche
  Tripel zählt in genau drei Kindern).
- **P8b:** der Kern ohne `T`, den der Entwurf in der Begründung nennt: `Σ_Z (l − u)(d − 1)_+ ≤ n(S − q^t) − (S − M − H)`.
  Er braucht keine neue Variable.

## Kontrollen

`kontrollen_r18.py`, Ausgabe `kontrollen_ausgabe.txt`. Gleiche Arrays wie Runde 14 (`chrispbsmolen/ca-tools @ 7f522b4`,
`table/arrays/`, Prüfsummen siehe Runde 14) mit je drei Varianten (Permutation, drei Zufallszeilen dazu, zwei Zeilen
verdoppelt), 28 Punkte.
- **Positiv:** An allen 28 Punkten hält jede Zeile des Gesamtprogramms (Familien 1–6, P7, P8) exakt. Punkt 8 zusätzlich
  je Kind `(c, α)` direkt am Array nachgezählt (`T`, `M`, `H`): keine Verletzung. P8b ist an den binären Arrays
  scharf (Spielraum 0), bei `(4,6,4)` mindestens 193.
- **Summenprobe:** Die Größen der Tripelklassen addieren sich je Zelle genau zu `C(q^k, 3)`.
- **Negativ:** vier verfälschte Zeilen, alle schlagen an echten Arrays an: Flächenüberdeckung mit Faktor 2 (alle Zellen),
  Kugelmoment mit `β + 1` (alle), P8a ohne Faktor `n` (nur binär), P8b mit `d` statt `d − 1` (binär und `(3,5,3)`).
- **Messlatten des Auftrags:** nie über 5, 10, 21, 33; nie unter 5, 10, 20, 30, 92, 275. Kein Verstoß.

## Zahlenprobe zu Punkt 6, Absatz „quartär“ (nur Eingangsgrößen)

`zahlenprobe_p6.py`, Ausgabe `zahlenprobe_p6_ausgabe.txt`. Zelle `(4,6,4)`, `N = 278` und `279`, gegen B2. Keine
Bewertung des Arguments.

| Angabe im Entwurf | nachgerechnet | stimmt mit B2 |
|---|---|---|
| `e ≤ 5` | Glied 9: `e ≤ y = ⌊x/4⌋ = 5` bei `x = 22, 23` | ja |
| `e ≤ 4` scheitert an Glied 11 | `tx + G(4)` = 168 bzw. 172 < 192; `e = 5`: 193 bzw. 197 | ja |
| `M = 69` | `64 + 5` | ja |
| `H ≥ 95` | (S): `H ≥ N − M − nx` = **99** bei 278, **95** bei 279 | ja (95 ist der kleinere der beiden Werte) |
| Grundterm −80 | `q^n − (1 + ns)M = 1024 − 16·69` | ja |
| höchstens 18 je Orientierung | `e + max Σ min(z,3)² = 5 + 13`; Glied 7: `se − P(e) = 13` | ja |
| 13 gegen 11 | Partition 3+2 gibt 13, nächstbeste 3+1+1 gibt 11 | ja |

Daraus nur rechnerisch: Für `H ≥ 95` braucht die Flächensumme mindestens 175, höchstens möglich sind `10 · 18 = 180`.
Ob daraus `CAN(4,6,4) ≥ 280` folgt, ist **nicht geprüft**; 280 bleibt höchstens **vermutet**.

## Unklare Stellen des Entwurfs (so gelesen)

1. **Obergrenze der Flächenüberdeckung:** Der Entwurf schreibt `(q^{h−2} + x)`. Für eine Wurzelfläche (2 freie Spalten)
   gilt die schärfere und ebenso gültige Grenze `x + 1` (die anderen `q^t − 1` Flächen derselben Orientierung haben je
   mindestens eine Zeile). Umgesetzt mit `x + 1`; sie ist stärker, nicht schwächer.
2. **Punkt 8 ohne neue Variable:** Die Ungleichung enthält `T`. Ohne Tripelvariablen bleibt nur ihr Kern P8b; mit
   Tripelvariablen ist `T` über P8a angebunden. Beide umgesetzt.
3. **Nicht umgesetzt**, weil nicht in Punkt 7 genannt: Kindtripel, PSD-Blöcke, die dritten Profilmomente über Geraden und
   Flächen (`r = 1, 2`) und die Kindgleichung `Σ_Z (l − u) C(v, 2)` aus Punkt 2.
4. Die Flächenzeilen werden an Vertretern erzeugt (festes Wort `a = 0…0`, Werte der festen Spalten aus `{0, 1, 2}`) und
   danach entdoppelt. Das reicht wegen der Mittelung; eine fehlende Zeile würde das Programm nur schwächen.

## Abweichungen und eigene Fehler

- Zweig `claude/project-thread-787t97` statt `can-464/R18-…` (Vorgabe der Umgebung); der PR-Titel beginnt mit dem Kürzel.
- `chrispbsmolen/ca-tools` ist über die GitHub-API in dieser Sitzung nicht freigegeben; gelesen per `git clone` (öffentlich).
- Der erste Lauf der Kontrollen schrieb seine Ausgabe nicht in eine Datei; wiederholt, Ausgabe jetzt in `kontrollen_ausgabe.txt`.
- HiGHS 1.16.0 (`pip install highspy`, MIT-Lizenz) für die Runde installiert.

## Offene Punkte

- Ob der volle SDP-Bau (Kindtripel, PSD-Blöcke) etwas bringt, ist offen. Der Entwurf selbst erwartet keinen reinen
  SDP-Gewinn bei 20 und 32 („UNSICHER“).
- Die drei Handargumente aus Punkt 6 (Ausschluss von 20, 32, 278/279) hat niemand geprüft. Für `(4,6,4)` stimmen nur
  die Eingangsgrößen mit B2.
- Nichts hiervon ist von einem unabhängigen Prüfer nachgerechnet.

## Verbrauch

| Bereich | Subagenten | Fremdmodell-Anfragen | Dauer |
|---|---|---|---|
| Runde 18 (diese Sitzung) | 0 | 0 | 08:42–08:58 UTC; Kontrollen etwa 3 Minuten, alle LP-Läufe zusammen 72 s, exakte Ecken 18 s, je auf einem Kern; Timeout im Aufruf 30 Minuten |
| Begleit-Chat (Entwurf, vor der Runde) | 0 | 1 abgerechnet: GPT 6.2 Sol 0,11 US-$ (Batch); dazu 1 Fehlversuch, Berechnung unbekannt | — |

## Bericht

**Ergebnis:** Punkt 7 und Punkt 8 heben keinen Wert. Das Programm bleibt bei 5, 10, 20, 30, 92, 275, mit Vorfilter (1)
bei 5, 10, 20, 32, 93, 278. Es erreicht weder 21 bei `(4,6,2)` noch 33 bei `(3,5,3)`, und bei `(4,6,4)` nicht 285.

**Belege:** Commits auf `claude/project-thread-787t97` (siehe PR); `rechnung/r18-tripel/lp_ausgabe.txt`,
`exakt_ausgabe.txt`, `kontrollen_ausgabe.txt`, `zahlenprobe_p6_ausgabe.txt`. Keine Actions-Läufe.

**Abweichungen:** oben. **Offen:** oben.

**Empfehlung:** Diesen Weg abbrechen. Die billige Tripel-Variante ist exakt wirkungslos. Der volle SDP-Bau wäre deutlich
teurer, und der Entwurf selbst erwartet dort keinen Gewinn. Wenn überhaupt, dann eher ein unabhängiger Prüfer für das
Handargument zu 280 (Punkt 6), dessen Eingangsgrößen stimmen.
