# Begleitnotiz zum Entwurf „B2“ von GPT 6.2 Astra (nach Runde 6)

Abgelegt vom Begleit-Chat am 30.11.2026 auf ausdrückliche Bitte von Justus („Go“, „Abholen“). Der Entwurf
selbst steht wortgetreu in `r6-astra-b2-entwurf.md` im selben Ordner; die Bridge hat ihn gespeichert
(Commit `fc70252`).

**Das ist ein Entwurf eines Fremdmodells, keine Prüfung und kein Beleg.** Hier ist das Fremdmodell Autor,
nicht Prüfer; das weicht von Protokoll 5.6 ab und ist von Justus am 30.11.2026 entschieden. Nichts daraus
trägt einen Status. Die Zahlen 278 und 3295 sind Ausgaben des Entwurfs, keine Aussagen über `CAN`.

## Anfrage

| Angabe | Wert |
|---|---|
| Weg | Gemini Bridge von Justus, `ask_openrouter` mit `batch: true` |
| Modell | `openai/gpt-6.2-astra`, Denkstufe `high`, Ausgabegrenze 65.536 Tokens |
| Abgegeben / fertig | 30.11.2026, 00:58 / 01:00 MEZ |
| Kennung | `openrouter:batch-1795996735-STTtqxO3VCG6DtGONPkX` |
| Eingabe (vom Standardzweig, `main @ a92b9d4`) | `versuche/openrouter/r5-astra-ideen.md`, `versuche/r6-03-astra-test.md`, `versuche/r6-p2-astra-ungleichung-1.md`, `behauptungen/b1-zaehlschranke-t-t2-q.md` (zusammen 42.000 Zeichen) |
| Tokens | Eingabe 16.561, Ausgabe 7.164 (davon Denken 1.008) |
| Kosten | 0,21 US-$ (laut OpenRouter) |

### Systemrolle (wörtlich)

> Du bist ein sorgfältiger Kombinatoriker, der einen Beweis so ausschreibt, dass ein misstrauischer
> Gutachter und ein Rechenprogramm jeden Schritt einzeln prüfen können. Du überdeckst keine Lücke mit
> Worten.

### Auftrag (wörtlich)

> Die erste Datei ist deine frühere Antwort mit einer neuen Ungleichung (1) für Covering Arrays
> CA(N; t, t+2, q), t >= q. Die zweite und dritte Datei sind Testberichte dazu: kein Gegenbeispiel gefunden,
> aber eine Liste unklarer Stellen deines Beweises. Die vierte Datei (B1) ist eine ältere, schwächere Kette;
> sie dient nur als Muster für Form und Bezeichnungen.
>
> Aufgabe: Schreibe den Beweis von Abschnitt 1 deiner Antwort (Ungleichung (2), Symbolschnitt, Ungleichung
> (1)) vollständig aus, als Kette "B2" in der Form von B1.
>
> Anforderungen:
> 1. Eigenständig lesbar: alle Definitionen stehen in der Kette (Covering Array, x mit N = q^t + x, Kugel,
>    besetzte Gerade, Fläche, L, d, a, b, m, z, H, M, e, y, r, J, s, n). Kein Verweis auf B1 als Voraussetzung.
> 2. Nummerierte Glieder. Jedes Glied nennt: Voraussetzung, Aussage als Formel, Begründung. Ein Glied benutzt
>    nur Definitionen und frühere Glieder. Jede Zwischengröße ist so genau definiert, dass ein Programm sie
>    an einem konkreten Array ausrechnen und die Aussage des Glieds testen kann.
> 3. Verschiedene Zeilen: ein eigenes Glied, das die Aussage für beliebige Covering Arrays (auch mit
>    doppelten Zeilen) auf Arrays mit verschiedenen Zeilen zurückführt. Der Test zeigt: Dein Zwischenschritt
>    zur Fläche ist mit doppelten Zeilen falsch; sag genau, wo Verschiedenheit benutzt wird.
> 4. Beantworte ausdrücklich jede unklare Stelle der beiden Berichte (r6-03: Punkte 1 bis 6; r6-p2: Punkte 1
>    bis 5): was in "genau ab − m Beiträge" gezählt wird; mit welchem Vorzeichen L eingeht und wie aus
>    Σ C(d,2), L und "2m − a − b summiert sich zu (n−1)L >= qL" der Term (a−1)(b−1) + m − 1 entsteht; wo
>    n − 1 >= q gebraucht wird; die Verrechnung im Symbolschnitt N − M − H <= n x mit genauer Angabe, welche
>    t-Projektion zu welcher Spalte j gehört und warum je j höchstens x Einheiten verbraucht werden; welche
>    Spalte und welches Symbol; der Übergang von e zu y.
> 5. Keine unbewiesene Monotonie. Entweder beweise die Monotonie der linken Seite von (1) in x als eigenes
>    Glied, oder formuliere die Folgerung als "N >= q^t + kleinstes x >= 0, das (1) erfüllt".
> 6. Am Ende die Auswertung für (4,6,4) und (5,7,5) mit allen Zwischenzahlen, und die Liste der Zellen
>    (2,4,2), (3,5,2), (4,6,2), (5,7,2), (3,5,3) zum Vergleich mit den wahren Werten 5, 10, 21, 42, 33.
> 7. Das Zusatzargument, das x = 22 bei q = 4 ausschließt, gehört NICHT in diese Kette. Lass es weg.
> 8. Ehrlichkeit vor Vollständigkeit: Wenn du einen Schritt beim Ausschreiben nicht beweisen kannst, markiere
>    das Glied mit "LÜCKE" und sage genau, was fehlt. Wenn die Ungleichung nur in abgeschwächter Form
>    beweisbar ist, gib die abgeschwächte Form an und rechne die Zahlen dafür neu. Erfinde keine Literatur.
>
> Antworte auf Deutsch. Länge nach Bedarf, höchstens etwa 4500 Wörter. Beginne mit dem Satz und einer
> Übersicht der Glieder.

## Einordnung durch den Begleit-Chat

- **Aufbau:** Satz B2 und Glieder 0 bis 14. Kein Glied ist als „LÜCKE“ markiert. Der Schritt 278 → 279
  fehlt, wie verlangt.
- **Gelesen, keine Prüfung nach Protokoll 5:** Der Begleit-Chat hat alle Glieder einmal gelesen und die
  Umformungen in den Gliedern 2, 4, 6, 8 und 11 sowie die Zahlen in Glied 12 nachgerechnet. Dabei ist keine
  Lücke aufgefallen. Der Begleit-Chat hat den Auftrag selbst geschrieben und ist nicht unabhängig.
- **Antworten auf die unklaren Stellen:** verschiedene Zeilen in Glied 3 (Rückführung) und Gliedern 4, 5
  (wo sie gebraucht werden); Vorzeichen von `L` in Glied 4; `ab − m` in Glied 5; `n − 1 >= q` in Glied 6;
  Spalte und Symbol in Glied 9; Zuordnung `T_j` und Verrechnung in Glied 10; `e` zu `y` in Glied 11;
  Monotonie in Glied 2.
- **Geringer Denkaufwand** laut Kopf (1.008 Denk-Tokens). Das spricht weder für noch gegen den Inhalt, ist
  aber kein Zeichen einer eigenen gründlichen Gegenprüfung durch das Modell.
- **Literatur:** Der Entwurf nennt keine Quelle. Ob (1) oder (2) bekannt ist, ist offen; die Arbeiten von
  Haas und Schlage-Puchta zu Partitionsmatrizen sind ungelesen (R6-01).

## Bericht

**Ergebnis:** Ein vollständig ausgeschriebener Entwurf einer Kette B2 liegt vor. Er gäbe
`CAN(4, 6, 4) >= 278` und `CAN(5, 7, 5) >= 3295`. Ungeprüft.

**Belege:** `r6-astra-b2-entwurf.md` (Commit `fc70252`), diese Notiz.

**Abweichungen und eigene Fehler:** Fremdmodell als Autor (Abweichung von 5.6, von Justus entschieden).
Anfrage vom Begleit-Chat, außerhalb einer Runde. Fremdmodell-Anfrage unter Verbrauch in `STATUS.md` nicht
nachgetragen.

**Offene Punkte:** Übernahme als `behauptungen/b2-…`, Glied-Kontrolle an echten Arrays, unabhängiger
Prüfer, Literatur zu Partitionsmatrizen.

**Empfehlung:** weiter mit Stufe 2, Runde 7.
