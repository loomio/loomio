---
sections:
  introduction: 05ae0f035d460a8e
  before-voting-opens: f56fb30c73868f11
  who-can-audit: c52a5739e25323a3
  named-polls: 1c031f4364750ee4
  anonymous-unweighted-polls: d645049b156b2894
  anonymous-weighted-polls: b1c780398a60ccaf
  stv-elections: 346cdb2c4af823b4
  scope-of-audit: 0fbf2477c62a6e0e
  auditing-tools: a19d0b541fb1e397
generated:
  introduction: 39691302cda5ea31
  before-voting-opens: 0d585b8b959cad4d
  who-can-audit: e35053ba9da9cd83
  named-polls: eee7d9d91fde7485
  anonymous-unweighted-polls: 3bd6f327ed13c367
  anonymous-weighted-polls: 742845347e06489d
  stv-elections: 5fd2301cc49f0a64
  scope-of-audit: 90231c9eb9789bbc
  auditing-tools: a27e8b4c342c6bd3
title: Abstimmungsergebnisse prüfen
title_source: e2e498696f185576
title_generated: 8727199b8b0ddac4
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-26'
source_revision: d3547696230b4d7f4ecefb4154ac0b1b979c96d6
source_file: docs/help/en/user_manual/polls/auditing_results/index.md
---

<!-- translation-section: introduction -->

# Abstimmungsergebnisse prüfen

<!-- seo-description: So prüfst du Stimmberechtigte, gesperrte Stimmgewichte, Teilnahmesummen und Ergebnisse für namentliche, anonyme, gewichtete und STV-Abstimmungen in Loomio. -->

Loomio bietet Mitgliedern und Admins integrierte Werkzeuge, um zu prüfen, wer stimmberechtigt war, zu bestätigen, dass die Summen der ausgegebenen, abgegebenen und nicht abgegebenen Stimmen übereinstimmen, und veröffentlichte Ergebnisse zu überprüfen.

Wie weit eine Prüfung gehen kann, hängt davon ab, ob die Abstimmung namentlich oder [anonym](/en/user_manual/polls/anonymous_voting) ist, ob die [gewichtete Abstimmung](/en/user_manual/polls/weighted_voting) aktiviert ist und ob es sich um eine [STV-Wahl](/en/user_manual/polls/stv) handelt.

<!-- translation-section: auditing-tools -->

## Prüfwerkzeuge

Die meisten Prüfungen nutzen zwei Bereiche in Loomio – die Seite **Abstimmungsbeiträge** und die Tabellenexporte der Abstimmung – sowie zwei optionale Exporte für die Prüfung vor Abstimmungsbeginn und für STV-Wahlen:

- **Die Seite „Abstimmungsbeiträge“ (`View votes`):** Zeigt die Summen der ausgegebenen, abgegebenen und noch nicht abgegebenen Stimmen (einschließlich der Stimmgewichtssummen bei gewichteten Abstimmungen), listet alle Stimmberechtigten mit Angaben dazu auf, wer sie eingeladen hat und wann sie beigetreten sind, markiert alle nach Beginn der Abstimmung hinzugefügten Personen (**Nach Beginn hinzugefügt**) und ermöglicht das Suchen oder Filtern nach **Abgestimmt** und **Nicht abgestimmt**.
- **Tabellenexporte (`XLSX` und `CSV`):** Verfügbar über **Stimmen ansehen** oder das Abstimmungsmenü, nachdem die Abstimmung beendet wurde (oder solange die Ergebnisse bei namentlichen Abstimmungen sichtbar sind). Jede Datei enthält drei Abschnitte oder Tabellenblätter: **Abstimmung** (Einstellungen, Start- und Endzeitpunkt, Quorum sowie die Summen der ausgegebenen, abgegebenen und nicht abgegebenen Stimmen), **Optionen** (die berechneten Ergebnisse) und **Abstimmungsbeiträge** (bei namentlichen Abstimmungen) oder **Abstimmende** (bei beendeten anonymen Abstimmungen), sodass du die Summen direkt in Excel oder Google Sheets prüfen kannst.
- **Export der Liste der Abstimmenden vor Abstimmungsbeginn (`XLSX` und `CSV`):** Für Abstimmungs-Admins in **Abstimmende verwalten** verfügbar, bevor eine Abstimmung beendet wird, damit eine Prüfperson oder ein zweiter Admin die Stimmberechtigten und die festgelegten Stimmgewichte vor Beginn der Abstimmung überprüfen kann. Der Export enthält niemals Angaben dazu, ob jemand abgestimmt hat, und keine Ergebnisse.
- **BLT-Stimmzettelexport (nur STV-Wahl):** Verfügbar über **Stimmen ansehen** oder das Abstimmungsmenü, nachdem eine STV-Wahl beendet wurde. Listet gruppierte Kandidatenrangfolgen ohne Identitäten der Abstimmenden auf, sodass jede Person die Wahl in einem unabhängigen STV-Auszählungswerkzeug nachzählen kann.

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
2. Öffne **Abstimmende verwalten**, um die Stimmberechtigten zu prüfen und einzelne Stimmgewichte anzupassen.
3. Wähle **Liste der Abstimmenden exportieren (XLSX)** oder **Liste der Abstimmenden exportieren (CSV)**, um vor Beginn der Abstimmung eine Kopie der Stimmberechtigten und ihrer festgelegten Stimmgewichte zu speichern.
4. Lass eine Prüfperson oder einen zweiten Admin die exportierte Liste prüfen und das gesamte ausgegebene Stimmgewicht bestätigen.
5. Öffne die Abstimmung, sobald die Liste abgestimmt ist.

Bei anonymen Abstimmungen werden Anonymität, gewichtete Abstimmung, das Entfernen von Abstimmenden sowie bestehende Stimmgewichte dauerhaft gesperrt, sobald die Abstimmung beginnt. Admins können während einer laufenden Abstimmung weiterhin Abstimmende hinzufügen und die aktuelle Liste der Abstimmenden jederzeit vor dem Beenden exportieren; die Liste vor dem Beenden enthält niemals Angaben dazu, ob jemand abgestimmt hat, und keine Ergebnisse.

<!-- translation-section: named-polls -->

## Namentliche Abstimmungen prüfen

Namentliche Abstimmungen speichern die Identität jeder abstimmenden Person zusammen mit ihren gewählten Optionen, Zeitstempeln und dem Stimmgewicht.

1. Lade den **XLSX**- (oder **CSV**-)Export herunter, nachdem die Abstimmung beendet wurde.
2. Prüfe im Tabellenblatt **Abstimmungsbeiträge**, ob jede Zeile einer stimmberechtigten Person entspricht, und kontrolliere ihr `vote_weight` (bei gewichteten Abstimmungen).
3. Zähle die Zeilen mit einem `cast_at`-Zeitstempel und bestätige, dass die Summe mit `vote_count_cast` im Tabellenblatt **Abstimmung** übereinstimmt. Summiere bei gewichteten Abstimmungen `vote_weight` für abgegebene und nicht abgegebene Zeilen und bestätige, dass die Werte mit `vote_weight_cast` und `vote_weight_uncast` übereinstimmen.
4. Berechne die Gesamtsumme jeder Option direkt aus den spaltenweisen Angaben im Tabellenblatt **Abstimmungsbeiträge** neu (multipliziere bei gewichteten Abstimmungen jede Wahl mit `vote_weight`) und vergleiche sie mit dem Tabellenblatt **Optionen**.

<!-- translation-section: anonymous-unweighted-polls -->

## Anonyme ungewichtete Abstimmungen prüfen

Anonyme ungewichtete Abstimmungen speichern entkoppelte Stimmzettel ohne Identität der Abstimmenden, Zeitstempel oder Eingangsreihenfolge. Exporte enthalten die Teilnahmeliste und aggregierte Gesamtsummen pro Option, jedoch keine einzelnen Stimmzettel.

1. Lade den **XLSX**- (oder **CSV**-)Export herunter, nachdem die Abstimmung beendet wurde.
2. Prüfe im Tabellenblatt **Abstimmende** den Kreis der Stimmberechtigten und kontrolliere alle mit `added_after_open` markierten Abstimmenden.
3. Sobald die Teilnahmeschwelle erreicht ist, zähle die Zeilen mit `vote_cast = TRUE` und `vote_cast = FALSE` und prüfe, ob sie mit `vote_count_cast`, `vote_count_uncast` und `vote_count_eligible` im Tabellenblatt **Abstimmung** übereinstimmen.
4. Gleiche im Tabellenblatt **Optionen** die Summen der Optionen mit `vote_count_cast` ab:
   - **Vorschlag** und **Multiple Choice mit Einzelauswahl:** Die Summe der Stimmen aller Optionen plus **Nichts des oben Genannten** (falls aktiviert) ergibt `vote_count_cast`.
   - **Multiple Choice mit Mehrfachauswahl:** Die Stimmenzahl jeder Option beträgt höchstens `vote_count_cast`, und die Gesamtzahl der Auswahlen liegt innerhalb der minimalen und maximalen Auswahlbegrenzung der Abstimmung multipliziert mit `vote_count_cast`.
   - **Punktabstimmung:** Die Gesamtpunktzahl über alle Optionen beträgt höchstens `points_per_voter × vote_count_cast`.
   - **Bewertungsabstimmung:** Die Gesamtpunktzahl jeder Option liegt zwischen `score_min × vote_count_cast` und `score_max × vote_count_cast`.
   - **Rangfolge:** Wenn alle Abstimmenden dieselbe Anzahl an Optionen `n` ordnen, entspricht die Gesamtpunktzahl über alle Optionen `vote_count_cast × n × (n + 1) ÷ 2`.

<!-- translation-section: anonymous-weighted-polls -->

## Anonyme gewichtete Abstimmungen prüfen

Bei anonymen gewichteten Abstimmungen speichert Loomio niemals einzelne gewichtete Stimmzettel oder die Anzahl der Abstimmenden pro Option. Würde ein Stimmzettel zusammen mit einem auffälligen Stimmgewicht (wie `12.375`) gespeichert oder würden Personenanzahlen pro Option mit gewichteten Summen kombiniert, ließe sich daraus ableiten, wie bestimmte Personen abgestimmt haben. Stattdessen wird jede Stimme bei der Abgabe direkt zu den gewichteten Summen der gewählten Optionen addiert.

1. Vergleiche die Liste der Abstimmenden vor Beginn (falls vor dem Start der Abstimmung exportiert) mit dem Tabellenblatt **Abstimmende** im beendeten **XLSX**- oder **CSV**-Export, um sicherzustellen, dass sich bestehende Stimmgewichte nicht geändert haben, und um nachträglich hinzugefügte Abstimmende (`added_after_open = TRUE`) zu identifizieren.
2. Prüfe im Tabellenblatt **Abstimmende** sowohl die Personenanzahlen als auch die Summen der Stimmgewichte:
   - Zähle die Zeilen mit `vote_cast = TRUE` und `vote_cast = FALSE` und vergleiche sie mit `vote_count_cast` und `vote_count_uncast` im Tabellenblatt **Abstimmung**.
   - Summiere `vote_weight` für alle Zeilen mit `vote_cast = TRUE` und bestätige, dass die Summe `vote_weight_cast` entspricht.
   - Summiere `vote_weight` für alle Zeilen mit `vote_cast = FALSE` und bestätige, dass die Summe `vote_weight_uncast` entspricht.
   - Bestätige, dass `vote_weight_cast + vote_weight_uncast = vote_weight_eligible` gilt.
3. Gleiche im Tabellenblatt **Optionen** die gewichtete Spalte `score` mit `vote_weight_cast` ab:
   - **Vorschlag** und **Multiple Choice mit Einzelauswahl:** Die Summe der gewichteten Optionswerte plus `vote_weight_none_of_the_above` (falls aktiviert) ergibt `vote_weight_cast`.
   - **Multiple Choice mit Mehrfachauswahl:** Der gewichtete Wert jeder Option beträgt höchstens `vote_weight_cast`, und die Summe der gewichteten Optionswerte liegt innerhalb von `[choice_count_min, choice_count_max] × vote_weight_cast`.
   - **Punktabstimmung:** Die Summe der gewichteten Optionswerte beträgt höchstens `points_per_voter × vote_weight_cast`.
   - **Bewertungsabstimmung:** Der gewichtete `average` jeder Option liegt zwischen `score_min` und `score_max`, und ihr gewichteter `score` liegt zwischen `score_min × vote_weight_cast` und `score_max × vote_weight_cast`.
   - **Rangfolge:** Wenn alle Abstimmenden dieselbe Anzahl an Optionen `n` ordnen, entspricht die Summe der gewichteten Optionswerte `vote_weight_cast × n × (n + 1) ÷ 2`.

Wenn zum Beispiel drei Abstimmende mit den Stimmgewichten `2`, `1` und `1` über einen Vorschlag abstimmen (und eine abstimmende Person mit dem Stimmgewicht `2` nicht abstimmt), summiert sich das Tabellenblatt **Abstimmende** auf `4` abgegebenes Stimmgewicht und `2` nicht abgegebenes Stimmgewicht (`6` stimmberechtigt), und die gewichteten Stimmen im Tabellenblatt **Optionen** über Zustimmung, Widerspruch und Enthaltung summieren sich auf `4`.

<!-- translation-section: stv-elections -->

## STV-Wahlen prüfen

[STV-Wahlen](/en/user_manual/polls/stv) sind immer ungewichtet und können in zwei Schritten geprüft werden: Prüfe zuerst die Liste der Stimmberechtigten und zähle anschließend die Stimmzettel unabhängig nach.

1. Lade den **XLSX**- (oder **CSV**-)Export herunter und prüfe das Tabellenblatt **Abstimmende** (oder **Abstimmungsbeiträge** bei namentlichen Wahlen), um die Stimmberechtigung zu bestätigen und `vote_count_cast + vote_count_uncast = vote_count_eligible` zu überprüfen.
2. Lade den **BLT**-Export unter **Stimmen ansehen** oder im Abstimmungsmenü herunter. Die BLT-Datei führt die Rangfolgen der Kandidierenden nach identischem Muster gruppiert mit der jeweiligen Anzahl der Stimmzettel auf, ohne Identitäten der Abstimmenden, Stimmzettel-IDs oder Eingangsreihenfolge.
3. Bestätige, dass die Summe der Stimmzettelanzahlen in der BLT-Datei mit `vote_count_cast` im Tabellenblatt **Abstimmung** übereinstimmt.
4. Lade die BLT-Datei in ein unabhängiges STV-Auszählungstool, das mit denselben Sitzen, derselben Auszählungsmethode (Scottish STV oder Meek STV) und derselben Quote (Droop oder Hare) konfiguriert ist, um die gewählten Kandidierenden und die Übertragungen Runde für Runde zu überprüfen.

<!-- translation-section: scope-of-audit -->

## Was eine Loomio-Prüfung beweist und was nicht

Mit einer Loomio-Prüfung können Admins und Mitglieder unabhängig überprüfen:

- wer stimmberechtigt war, wer die Person eingeladen hat und ob jemand nach Beginn hinzugefügt wurde;
- die genauen Stimmgewichte, die für jede abstimmende Person gesperrt wurden;
- dass die ausgegebenen, abgegebenen und nicht abgegebenen Anzahlen der Abstimmenden sowie Stimmgewichte übereinstimmen;
- dass die Optionssummen und Quorumsberechnungen mit der abgegebenen Teilnahme übereinstimmen; und
- bei STV-Wahlen, dass eine unabhängige Nachzählung der exportierten BLT-Rangfolgen dieselben Gewählten ergibt.

Bei anonymen Abstimmungen sorgt Loomio auf Anwendungsebene für die Trennung zwischen den Identitäten der Abstimmenden und den abgegebenen Stimmen. Es bietet keine kryptografischen Nachweise (wie Ende-zu-Ende-verifizierbare Quittungen), die vor einem Serverbetreiber mit direktem Zugriff auf die Datenbank, Backups oder den laufenden Code schützen. Organisationen mit gesetzlichen Anforderungen an eine kryptografische Verifizierung benötigen ein Abstimmungssystem, das speziell für dieses Modell entwickelt wurde.
