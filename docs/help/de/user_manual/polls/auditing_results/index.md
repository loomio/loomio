---
sections:
  introduction: 6d86b14bb22d38f7
  before-voting-opens: 6e862fda91c88605
  who-can-audit: c52a5739e25323a3
  scope-of-audit: 0fbf2477c62a6e0e
  auditing-tools: 73716a88edc8134b
  checking-eligibility-and-weights: 0f97ce697e4741e4
  reconciling-totals: 4e22e8592cffd52f
  checking-the-vote-count: bca3333a05230f5c
generated:
  introduction: 44fc597d4dec42b3
  before-voting-opens: d7584c106cb0a7bb
  who-can-audit: e35053ba9da9cd83
  scope-of-audit: 90231c9eb9789bbc
  auditing-tools: 16eeccfe2d84542c
  checking-eligibility-and-weights: 3d2cd570c651b560
  reconciling-totals: 5739ef2866f88127
  checking-the-vote-count: 9603629ea99ca704
title: Abstimmungsergebnisse prüfen
title_source: e2e498696f185576
title_generated: 8727199b8b0ddac4
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-26'
source_revision: 91894722aa3afead977454fbe8ace22bc9db91c8
source_file: docs/help/en/user_manual/polls/auditing_results/index.md
---

<!-- translation-section: introduction -->

# Abstimmungsergebnisse prüfen

<!-- seo-description: So prüfst du Stimmberechtigte, gesperrte Stimmgewichte, Teilnahmesummen und Ergebnisse für namentliche, anonyme, gewichtete und STV-Abstimmungen in Loomio. -->

Eine Prüfung hilft einer Gruppe, einem Vorstand oder einer Prüfperson zu überprüfen, ob eine Abstimmung fair durchgeführt wurde und das veröffentlichte Ergebnis aufgeht. In Loomio beantwortet eine Prüfung vier praktische Fragen:

- **Stimmberechtigung:** Standen die richtigen Personen auf der Liste der Abstimmenden und wurde nach Beginn der Abstimmung noch jemand hinzugefügt?
- **Stimmgewichte:** Hatte jede abstimmende Person das richtige Stimmgewicht und wurden die Stimmgewichte gesperrt, sobald die Abstimmung begann?
- **Abgleich:** Gehen die Summen der ausgegebenen, abgegebenen und nicht abgegebenen Stimmen (sowohl für Abstimmende als auch für das Stimmgewicht) auf?
- **Auszählungsprüfung:** Was kannst du selbst in einer Tabellenkalkulation oder einem STV-Auszählungswerkzeug nachprüfen und was hält Loomio zurück, um die Anonymität der Abstimmenden zu schützen?

Wie weit eine Prüfung gehen kann, hängt davon ab, ob die Abstimmung namentlich oder [anonym](/en/user_manual/polls/anonymous_voting) ist, ob die [gewichtete Abstimmung](/en/user_manual/polls/weighted_voting) aktiviert ist und ob es sich um eine [STV-Wahl](/en/user_manual/polls/stv) handelt.

<!-- translation-section: auditing-tools -->

## Prüfwerkzeuge

Die meisten Prüfungen nutzen zwei Bereiche in Loomio – die Seite **Abstimmungsbeiträge** und die Tabellenexporte der Abstimmung – sowie zwei optionale Exporte für die Prüfung vor Abstimmungsbeginn und für STV-Wahlen:

- **Die Seite „Abstimmungsbeiträge“ (`View votes`):** Zeigt die Summen der ausgegebenen, abgegebenen und noch nicht abgegebenen Stimmen (einschließlich der Stimmgewichtssummen bei gewichteten Abstimmungen), listet alle Stimmberechtigten mit Angaben dazu auf, wer sie eingeladen hat und wann sie beigetreten sind, markiert alle nach Beginn der Abstimmung hinzugefügten Personen (**Nach Beginn hinzugefügt**) und ermöglicht das Suchen oder Filtern nach **Abgestimmt** und **Nicht abgestimmt**.
- **Tabellenexporte (`XLSX` und `CSV`):** Verfügbar über **Ergebnisse exportieren** unter **Stimmen ansehen** oder im **...**-Menü der Abstimmung, nachdem die Abstimmung beendet wurde (oder solange die Ergebnisse bei namentlichen Abstimmungen sichtbar sind). Jede Datei enthält drei Abschnitte oder Tabellenblätter: **Abstimmung** (Einstellungen, Start- und Endzeitpunkt, Quorum sowie die Summen der ausgegebenen, abgegebenen und nicht abgegebenen Stimmen), **Optionen** (die berechneten Ergebnisse) und **Abstimmungsbeiträge** (bei namentlichen Abstimmungen) oder **Abstimmende** (bei beendeten anonymen Abstimmungen), sodass du die Summen direkt in Excel oder Google Sheets prüfen kannst.
- **Export der Liste der Abstimmenden vor Abstimmungsbeginn (`XLSX` und `CSV`):** Für Abstimmungs-Admins über **Liste der Abstimmenden exportieren** im **...**-Menü der Abstimmung bei anonymen oder gewichteten Abstimmungen verfügbar, bevor die Ergebnisse sichtbar sind, damit eine Prüfperson oder ein zweiter Admin die Stimmberechtigten und die festgelegten Stimmgewichte vor Beginn der Abstimmung überprüfen kann. Der Export enthält niemals Angaben dazu, ob jemand abgestimmt hat, und keine Ergebnisse.
- **BLT-Stimmzettelexport (nur STV-Wahl):** Verfügbar über **Ergebnisse exportieren** unter **Stimmen ansehen** oder im **...**-Menü der Abstimmung, nachdem eine STV-Wahl beendet wurde. Listet gruppierte Kandidatenrangfolgen ohne Identitäten der Abstimmenden auf, sodass jede Person die Wahl in einem unabhängigen STV-Auszählungswerkzeug nachzählen kann.

![Eine beendete gewichtete Abstimmungskarte mit hervorgehobenem „Stimmen ansehen“ und „Ergebnisse exportieren“ im Abstimmungsmenü](poll-audit-entry.png)

<!-- translation-section: who-can-audit -->

## Wer prüfen kann

Alle, die das Ergebnis einer beendeten Abstimmung sehen können, können **Stimmen ansehen** öffnen und den **XLSX**- oder **CSV**-Export (sowie den **BLT**-Export bei STV-Wahlen) herunterladen.

- **Teilnahmestatus (wer abgestimmt hat):** Bei anonymen Abstimmungen wird erst dann angezeigt, ob eine Person abgestimmt hat (`vote_cast`), wenn genügend verschiedene Personen teilgenommen haben: mindestens das Quorum der Abstimmung (gemessen in Abstimmenden), andernfalls mindestens die Hälfte der Stimmberechtigten, und niemals weniger als drei Abstimmende.
- **Einzelne Stimmgewichte:** Bei namentlichen gewichteten Abstimmungen sehen alle, die die Stimmen einsehen können, das Stimmgewicht jeder abstimmenden Person. Bei beendeten anonymen gewichteten Abstimmungen haben Admins und Mitglieder denselben Zugriff auf Ergebnisse und Prüfdaten: Sobald die Teilnahmeschwelle erreicht ist, sehen alle Gruppenmitglieder, Abstimmenden und Abstimmungs-Admins das gesperrte Stimmgewicht aller Abstimmenden, sodass jede Person als Prüfperson fungieren und die gewichteten Summen nachrechnen kann. Unterhalb dieser Schwelle sieht jede abstimmende Person nur ihr eigenes Stimmgewicht. Besuchende, die bei einer öffentlichen Abstimmung weder Gruppenmitglieder noch Abstimmende sind, sehen nur Namen.
- **E-Mail-Adressen:** Werden nur Gruppen-Admins angezeigt, um Personen mit demselben Namen zu unterscheiden.

<!-- translation-section: before-voting-opens -->

## Bevor die Abstimmung beginnt

Bereite bei formellen Abstimmungen, Ausschüssen oder Mitgliederversammlungen die Liste der Abstimmenden vor, bevor die Abstimmung beginnt:

1. Erstelle die Abstimmung und wähle **Als Entwurf speichern (später öffnen)** oder plane in Schritt 3 (**Öffnen & beenden**) einen zukünftigen Startzeitpunkt.
2. Öffne **Abstimmende verwalten**, um die Stimmberechtigten zu prüfen, einzelne Stimmgewichte anzupassen und das gesamte ausgegebene Stimmgewicht zu bestätigen.
3. Öffne das **...**-Menü der Abstimmung, wähle **Liste der Abstimmenden exportieren** und lade die **XLSX**- oder **CSV**-Datei herunter, um vor Beginn der Abstimmung eine Kopie der Stimmberechtigten und ihrer festgelegten Stimmgewichte zu speichern.
4. Lass eine Prüfperson oder einen zweiten Admin die exportierte Liste prüfen und das gesamte ausgegebene Stimmgewicht bestätigen.
5. Öffne die Abstimmung, sobald die Liste abgestimmt ist.

![Der Dialog „Liste der Abstimmenden exportieren“ mit den Download-Optionen XLSX und CSV für die Prüfung vor Abstimmungsbeginn](pre-vote-voter-roll.png)

Bei anonymen Abstimmungen werden Anonymität, gewichtete Abstimmung, das Entfernen von Abstimmenden sowie bestehende Stimmgewichte dauerhaft gesperrt, sobald die Abstimmung beginnt. Admins können während einer laufenden Abstimmung weiterhin Abstimmende hinzufügen und die aktuelle Liste der Abstimmenden jederzeit vor dem Beenden exportieren; die Liste vor dem Beenden enthält niemals Angaben dazu, ob jemand abgestimmt hat, und keine Ergebnisse.

<!-- translation-section: checking-eligibility-and-weights -->

## Stimmberechtigung und Stimmgewichte prüfen

Die Prüfung der Liste der Abstimmenden funktioniert bei jeder Abstimmung gleich – ob namentlich oder anonym, gewichtet oder ungewichtet.

Öffne **Stimmen ansehen** oder lade den **XLSX**- (oder **CSV**-)Export der beendeten Abstimmung herunter und prüfe das Tabellenblatt **Abstimmungsbeiträge** (namentliche Abstimmungen) oder **Abstimmende** (anonyme Abstimmungen):

- Bestätige, dass jede Zeile einer stimmberechtigten Person entspricht, und prüfe, wer sie eingeladen hat und wann sie hinzugefügt wurde.
- Prüfe alle Personen mit der Kennzeichnung **Nach Beginn hinzugefügt** (`added_after_open = TRUE` im Export), um sicherzustellen, dass nachträgliche Ergänzungen erwartet waren.
- Bestätige bei gewichteten Abstimmungen das `vote_weight` jeder abstimmenden Person. Wenn du vor Beginn der Abstimmung eine Liste der Abstimmenden exportiert hast, vergleiche sie mit dem Export nach dem Beenden, um zu bestätigen, dass sich die Stimmgewichte bestehender Abstimmender nicht geändert haben.

![Die Seite „Abstimmungsbeiträge“ einer beendeten anonymen gewichteten Abstimmung mit Summen der ausgegebenen, abgegebenen und nicht abgegebenen Stimmen, „Ergebnisse exportieren“, gesperrten Stimmgewichten und der Kennzeichnung „Nach Beginn hinzugefügt“](votes-page-audit.png)

<!-- translation-section: reconciling-totals -->

## Ausgegebene, abgegebene und nicht abgegebene Summen abgleichen

Der Abgleich der Teilnahme funktioniert bei allen Abstimmungsarten gleich. Vergleiche im **XLSX**- oder **CSV**-Export das Tabellenblatt **Abstimmungsbeiträge** (oder **Abstimmende**) mit den Zusammenfassungszeilen auf dem Tabellenblatt **Abstimmung**:

- **Anzahl der Abstimmenden (alle Abstimmungen):** Zähle die Zeilen, in denen abgestimmt wurde – Zeilen mit einem Zeitstempel `cast_at` bei namentlichen Abstimmungen oder `vote_cast = TRUE` bei beendeten anonymen Abstimmungen, sobald der Teilnahmeschwellenwert erreicht ist – sowie die Zeilen, in denen nicht abgestimmt wurde. Bestätige, dass sie mit `vote_count_cast` und `vote_count_uncast` übereinstimmen und dass `vote_count_cast + vote_count_uncast = vote_count_eligible` gilt.
- **Stimmgewichte (gewichtete Abstimmungen):** Summiere `vote_weight` für abgegebene und nicht abgegebene Zeilen, bestätige, dass sie mit `vote_weight_cast` und `vote_weight_uncast` übereinstimmen, und bestätige, dass `vote_weight_cast + vote_weight_uncast = vote_weight_eligible` gilt.

Wenn zum Beispiel drei Abstimmende mit den Stimmgewichten `2`, `1` und `1` abstimmen und eine abstimmende Person mit dem Stimmgewicht `2` nicht abstimmt, ergibt die Summe auf dem Tabellenblatt der Abstimmenden `4` abgegebenes Stimmgewicht und `2` nicht abgegebenes Stimmgewicht (`6` stimmberechtigt), was mit `vote_weight_cast = 4`, `vote_weight_uncast = 2` und `vote_weight_eligible = 6` auf dem Tabellenblatt **Abstimmung** übereinstimmt.

<!-- translation-section: checking-the-vote-count -->

## Die Stimmenauszählung prüfen

Wie du die Summen der Optionen auf dem Tabellenblatt **Optionen** überprüfst, hängt davon ab, ob die Abstimmung namentlich, anonym oder eine STV-Wahl ist.

### Namentliche Abstimmungen (ungewichtet und gewichtet)

Namentliche Abstimmungen speichern die Identität jeder abstimmenden Person zusammen mit ihrer Auswahl, Zeitstempeln und dem Stimmgewicht auf dem Tabellenblatt **Abstimmungsbeiträge**. Du kannst die gesamte Abstimmung direkt in einer Tabellenkalkulation nachzählen: Berechne die Summe jeder Option aus den Spalten pro Option auf dem Tabellenblatt **Abstimmungsbeiträge** neu (bei gewichteten Abstimmungen multiplizierst du jede Auswahl mit `vote_weight`) und vergleiche deine Summen mit dem Tabellenblatt **Optionen**.

### Anonyme Abstimmungen (ungewichtet und gewichtet)

Anonyme Abstimmungen enthalten keine einzelnen Stimmzettel in Exporten. Bei anonymen ungewichteten Abstimmungen werden Stimmzettel ohne Identitäten der Abstimmenden, Zeitstempel oder Abgabereihenfolge gespeichert. Bei anonymen gewichteten Abstimmungen speichert Loomio überhaupt keine einzelnen gewichteten Stimmzettel oder Personenzahlen pro Option – das Speichern eines Stimmzettels zusammen mit einem eindeutigen Stimmgewicht (wie `12.375`) oder die Kombination von Personenzahlen pro Option mit gewichteten Summen könnte verraten, wie bestimmte Abstimmende gestimmt haben. Stattdessen wird jede Stimme bei der Abgabe direkt zu den gewichteten Summen der gewählten Optionen addiert.

Anstatt einzelne Stimmzettel nachzuzählen, gleiche das Tabellenblatt **Optionen** mit der **abgegebenen Gesamtsumme** der Abstimmung ab – `vote_count_cast` bei ungewichteten Abstimmungen oder `vote_weight_cast` bei gewichteten Abstimmungen (im Vergleich mit der gewichteten Spalte `score`):

- **Vorschlag und Einfachauswahl (Multiple Choice):** Die Summe der Optionssummen plus **Nichts des oben Genannten** (`vote_weight_none_of_the_above` bei gewichteten Abstimmungen, falls aktiviert) entspricht der abgegebenen Gesamtsumme.
- **Mehrfachauswahl (Multiple Choice):** Die Summe jeder Option beträgt höchstens die abgegebene Gesamtsumme, und die Summe über alle Optionen liegt zwischen `choice_count_min × cast total` und `choice_count_max × cast total`.
- **Punktabstimmung:** Die Summe über alle Optionen beträgt höchstens `points_per_voter × cast total`.
- **Bewertungsabstimmung:** Die Gesamtpunktzahl jeder Option liegt zwischen `score_min × cast total` und `score_max × cast total` (und bei gewichteten Abstimmungen liegt ihr gewichteter Wert `average` zwischen `score_min` und `score_max`).
- **Rangfolge:** Wenn alle Abstimmenden die gleiche Anzahl von Optionen `n` ordnen, entspricht die Summe über alle Optionen `cast total × n × (n + 1) ÷ 2`.

Um das gewichtete Beispiel von oben fortzuführen: Wenn `vote_weight_cast` bei einem Vorschlag `4` beträgt, summieren sich die gewichteten Stimmen für Zustimmung, Widerspruch und Enthaltung auf dem Tabellenblatt **Optionen** auf `4`.

### STV-Wahlen

[STV-Wahlen](/en/user_manual/polls/stv) sind immer ungewichtet und können anhand exportierter Stimmzettel unabhängig nachgezählt werden:

1. Wähle **Ergebnisse exportieren** unter **Stimmen ansehen** oder im **...**-Menü der Abstimmung und lade den **BLT**-Export herunter. Die BLT-Datei listet Kandidatenrangfolgen gruppiert nach identischem Muster mit Stimmzettelanzahlen auf – ohne Identitäten der Abstimmenden, Stimmzettel-IDs oder Abgabereihenfolge.
2. Bestätige, dass die Summe der Stimmzettelanzahlen in der BLT-Datei gleich `vote_count_cast` auf dem Tabellenblatt **Abstimmung** ist.
3. Lade die BLT-Datei in ein unabhängiges STV-Auszählungswerkzeug mit denselben Sitzen, derselben Auszählungsmethode (Scottish STV oder Meek STV) und derselben Quote (Droop oder Hare), um die gewählten Kandidierenden und die Übertragungen pro Runde zu überprüfen.

<!-- translation-section: scope-of-audit -->

## Was eine Loomio-Prüfung beweist und was nicht

Mit einer Loomio-Prüfung können Admins und Mitglieder unabhängig überprüfen:

- wer stimmberechtigt war, wer die Person eingeladen hat und ob jemand nach Beginn hinzugefügt wurde;
- die genauen Stimmgewichte, die für jede abstimmende Person gesperrt wurden;
- dass die ausgegebenen, abgegebenen und nicht abgegebenen Anzahlen der Abstimmenden sowie Stimmgewichte übereinstimmen;
- dass die Optionssummen und Quorumsberechnungen mit der abgegebenen Teilnahme übereinstimmen; und
- bei STV-Wahlen, dass eine unabhängige Nachzählung der exportierten BLT-Rangfolgen dieselben Gewählten ergibt.

Bei anonymen Abstimmungen sorgt Loomio auf Anwendungsebene für die Trennung zwischen den Identitäten der Abstimmenden und den abgegebenen Stimmen. Es bietet keine kryptografischen Nachweise (wie Ende-zu-Ende-verifizierbare Quittungen), die vor einem Serverbetreiber mit direktem Zugriff auf die Datenbank, Backups oder den laufenden Code schützen. Organisationen mit gesetzlichen Anforderungen an eine kryptografische Verifizierung benötigen ein Abstimmungssystem, das speziell für dieses Modell entwickelt wurde.
