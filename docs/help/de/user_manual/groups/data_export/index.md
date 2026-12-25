---
title: Datenexport
source_revision: 5e8f23aec8033885137faf1f5e07a260b1dacce4
source_file: docs/help/en/user_manual/groups/data_export/index.md
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-22'
sections:
  introduction: 994b7a3a487231a6
  export-data: 1e1795ba0dc9676c
  export-group-data-as-csv: 4a803b2e44f0007b
  export-group-data-as-html: e3a2df469f63c1ca
  export-group-data-as-json: a08f1e1a5edff744
  import-your-group-data-on-another-loomio-server: 33d49c6c25be163b
  export-members-as-csv: b1e513c5000db570
  export-polls-as-csv: 2932610806bf37f7
  export-group-data-as-xlsx: '092b5c47c4f66482'
  what-group-exports-exclude: d63c9e2cd2a4d129
  export-individual-poll: 5d4a0c8236b802b9
generated:
  introduction: 6915a8d662bd204b
  export-data: 9ea314e1e5d1c0cb
  export-group-data-as-csv: ddb4134c48ad556d
  export-group-data-as-html: 5830a1c36ea4259b
  export-group-data-as-json: '0116496ada3795c5'
  import-your-group-data-on-another-loomio-server: 547a74152f154708
  export-members-as-csv: 9697ad5cc662b57c
  export-polls-as-csv: 108166cf44c1f29b
  export-group-data-as-xlsx: eaed2d8b11c990db
  what-group-exports-exclude: df0653c530a2a92d
  export-individual-poll: bf22e2c7d2f1990c
title_source: 29049648f87b87f5
title_generated: 9b85380b6981cdc8
---

<!-- translation-section: introduction -->

# Gruppendaten sichern oder exportieren

<!-- seo-description: Exportiere Loomio-Gruppenmitglieder, Abstimmungen, vollständige XLSX- und CSV-Archive, HTML-Archive, JSON-Sicherungen und einzelne Abstimmungsergebnisse. -->

Mit dem Export von Gruppendaten kannst du:

- Die Mitgliederliste deiner Gruppe sowie Rollen, Titel, Delegiertenstatus und Stimmgewichte in einer Tabellenkalkulation prüfen.
- Ein Entscheidungsregister aller Abstimmungen und Fazits deiner Gruppe und Untergruppen exportieren.
- Threads, Kommentare, Abstimmungen und Stimmen deiner Gruppe als XLSX-Arbeitsmappe, einzelne CSV-Tabellen oder HTML-Archiv archivieren oder analysieren.
- Ergebnisse einer einzelnen Abstimmung als XLSX, CSV oder BLT exportieren.
- [Einen Thread drucken oder als PDF oder Markdown speichern](/en/user_manual/discussions/using_discussions#print) für deine Unterlagen.
- Deine Gruppe einschließlich ihrer Nutzenden, Threads, Abstimmungen und Dateien auf einen anderen Loomio-Server übertragen.

Du kannst diese Funktion nutzen, um von Loomios Hosting auf einen [selbst gehosteten Server](https://github.com/loomio/loomio) zu wechseln. Wenn du deinen eigenen Server betreibst und zu Loomios Hosting in den USA, der EU oder Australien wechseln möchtest, [kontaktiere uns](/contact).

[Kontaktiere uns](/contact), wenn du eine Gruppe von loomio.com auf einen regionalen Dienst übertragen möchtest (loomio.eu für Europa oder loomio.nz für Australien und Neuseeland).

<!-- translation-section: export-data -->

## Gruppendaten exportieren

Nur ein Gruppenadmin kann Gruppendaten exportieren. Öffne **Einstellungen** auf der Gruppenseite und wähle **Gruppendaten exportieren**.

![Seite „Gruppendaten exportieren“ mit Download-Optionen für CSV, XLSX, HTML und JSON](group_export_group_data.png)

Loomio bereitet Gruppenexporte im Hintergrund vor und sendet dir einen Download-Link per E-Mail, sobald die Datei fertig ist. Die Links bleiben eine Woche lang aktiv.

| Format | Ausgabe | Am besten geeignet für |
| --- | --- | --- |
| **Mitglieder (CSV)** | Einzelne `.csv`-Datei | Prüfen von Mitgliedern, Rollen, Titeln, Delegierten und Stimmgewichten vor einer Abstimmung oder Jahreshauptversammlung |
| **Abstimmungen (CSV)** | Einzelne `.csv`-Datei | Prüfen eines Entscheidungsregisters mit Abstimmungen, Teilnahmewerten, Einstellungen und Fazits |
| **Alle Gruppendaten (XLSX)** | Einzelne `.xlsx`-Arbeitsmappe (7 Tabellenblätter) | Öffnen aller Gruppentabellen in LibreOffice, Google Sheets, Numbers oder Excel ohne Entpacken |
| **Alle Gruppendaten (CSV-ZIP)** | `.zip` mit einer `.csv`-Datei pro Tabelle | Analysieren des gesamten Gruppenverlaufs in Skripten oder Tabellenkalkulationen ohne Zeichenbegrenzung pro Zelle |
| **HTML (ZIP)** | `.zip` mit verlinkten `.html`-Seiten | Offline-Durchsuchen deiner Gruppe, Untergruppen, Threads, Abstimmungen und Mitglieder im Webbrowser oder Drucken von Seiten |
| **JSON** | Einzelne `.json`-Datei | Übertragen deiner Gruppe auf einen selbst gehosteten Loomio-Server oder Erstellen einer vollständigen Sicherung |

<!-- translation-section: export-members-as-csv -->

### Mitglieder als CSV exportieren

Wähle **Mitglieder als CSV exportieren**, um eine einzelne `.csv`-Datei mit allen aktiven Mitgliedschaften in der Gruppe und allen enthaltenen Untergruppen zu erstellen, mit einer Zeile pro Mitglied und Gruppe. Sobald die Datei fertig ist, sendet dir Loomio einen eine Woche lang gültigen Download-Link per E-Mail.

Enthaltene Spalten:

- `Group ID` und `Group name`
- `User ID`, `User name` und `User email`
- `Admin` und `Moderator`
- `Title`
- `Delegate`
- `Vote weight`
- `Created at` und `Accepted at`

Das ist nützlich, wenn du eine Wahl oder eine [gewichtete Abstimmung](/en/user_manual/polls/weighted_voting) vorbereitest und vor dem Start der Abstimmung Delegiertenstatus, Rolle und Stimmgewicht aller Personen in einer Tabellenkalkulation prüfen möchtest.

<!-- translation-section: export-polls-as-csv -->

### Abstimmungen als CSV exportieren

Wähle **Abstimmungen als CSV exportieren**, um ein einzelnes `.csv`-Entscheidungsregister für alle exportierbaren Abstimmungen in der Gruppe und allen enthaltenen Untergruppen zu erstellen. Sobald die Datei fertig ist, sendet dir Loomio einen eine Woche lang gültigen Download-Link per E-Mail.

Enthaltene Spalten:

- `ID`, `Key`, `Group ID`, `Group name` und `Topic ID`
- `Title`, `Poll type`, `Author ID` und `Author name`
- `Opened at`, `Closing at` und `Closed at`
- `Vote count cast` und `Vote count eligible`
- `Weighted voting`, `Anonymous` und `Hide results`
- `Outcome statement` und `Poll URL`

Wenn eine Abstimmung das Ergebnis bis zum Ende der Abstimmung verbirgt und noch läuft, bleibt `Outcome statement` leer, bis die Abstimmung beendet ist. Laufende anonyme Abstimmungen werden erst nach ihrer Beendigung aufgenommen.

<!-- translation-section: export-group-data-as-xlsx -->

### Alle Gruppendaten als XLSX exportieren

Wähle **Alle Gruppendaten als XLSX exportieren**, um im Hintergrund eine einzelne `.xlsx`-Arbeitsmappe zu erstellen. Sobald die Datei fertig ist, sendet dir Loomio einen eine Woche lang gültigen Download-Link per E-Mail.

Die Arbeitsmappe enthält sieben Tabellenblätter (`Groups`, `Memberships`, `Discussions`, `Comments`, `Polls`, `Stances` und `Outcomes`) mit denselben Spalten wie im CSV-ZIP-Export, fixierten fetten Kopfzeilen und sicher geschriebenen Textzellen, sodass Nutzereingaben niemals als Formel ausgewertet werden. Da das XLSX-Format einzelne Zellen auf 32.767 Zeichen begrenzt, werden sehr lange Beiträge in `.xlsx` gekürzt; verwende den CSV-ZIP- oder JSON-Export, wenn du den vollständigen, ungekürzten Text benötigst.

<!-- translation-section: export-group-data-as-csv -->

### Alle Gruppendaten als CSV (ZIP) exportieren

Wähle **Alle Gruppendaten als CSV (ZIP) exportieren**, um einen Export im Hintergrund vorzubereiten. Sobald er fertig ist, sendet dir Loomio einen (eine Woche lang gültigen) Link zum Herunterladen eines `.zip`-Archivs mit einer eigenen `.csv`-Datei für jede Tabelle:

- `groups.csv` — die Gruppe und enthaltene Untergruppen (`ID`, `Key`, `Name`, `Description`, `Created at`)
- `memberships.csv` — aktive Mitgliedschaften in den enthaltenen Gruppen, mit denselben Spalten wie bei **Mitglieder als CSV exportieren**
- `discussions.csv` — erhaltene Diskussions-Threads (`ID`, `Group ID`, `Group name`, `Topic ID`, `Author ID`, `Author name`, `Title`, `Description`, `Created at`); eigenständige Abstimmungen erscheinen in `polls.csv` statt hier
- `comments.csv` — erhaltene Kommentare (`ID`, `Group ID`, `Topic ID`, `Author ID`, `Author name`, `Title`, `Body`, `Created at`)
- `polls.csv` — exportierbare Abstimmungen (`ID`, `Key`, `Group ID`, `Group name`, `Topic ID`, `Author ID`, `Author name`, `Title`, `Details`, `Poll type`, `Weighted voting`, `Anonymous`, `Hide results`, `Vote count cast`, `Vote count eligible`, `Opened at`, `Closing at`, `Closed at`, `Created at`)
- `stances.csv` — einzelne Stimmen (`ID`, `Poll ID`, `Participant ID`, `Author name`, `Weight`, `Reason`, `Latest`, `Cast at`, `Created at`, `Updated at`)
- `outcomes.csv` — festgehaltene Fazits von Abstimmungen (`ID`, `Poll ID`, `Author ID`, `Statement`, `Created at`, `Updated at`)

`Topic ID` verknüpft Zeilen, die zum selben Thread gehören, über `discussions.csv`, `polls.csv` und `comments.csv` hinweg. Da jede Tabelle in einer eigenen CSV-Datei mit einer einzigen Kopfzeile liegt, kannst du jede Datei direkt in LibreOffice, Google Sheets, Numbers, Excel oder einem Datenskript öffnen und ohne manuelle Nachbearbeitung sortieren oder filtern.

<!-- translation-section: export-group-data-as-html -->

### Gruppendaten exportieren als HTML

Wähle **Gruppendaten exportieren als HTML**, um im Hintergrund ein durchsuchbares Offline-HTML-Archiv deiner Gruppe zu erstellen. Sobald es fertig ist, sendet dir Loomio einen eine Woche lang gültigen Download-Link per E-Mail.

Entpacke den Download und öffne `index.html` in einem beliebigen Webbrowser. Das Archiv spiegelt das Layout deiner Gruppe mit verlinkten Seiten wider für:

- Die Hauptgruppe und jede enthaltene Untergruppe, mit Tabs und Live-Filterung für **Threads**, **Abstimmungen**, **Mitglieder** und **Untergruppen**
- Jeden beibehaltenen Diskussions-Thread (`threads/`), einschließlich des vollständigen, nicht paginierten Aktivitätsverlaufs, der Kommentare, eingebetteter Ergebnisse der Abstimmungen und Links zu jeder Abstimmung
- Jede exportierbare Abstimmung (`polls/`), mit Abstimmungsregeln, Ergebnissen, Fazits, einzelnen Stimmen und Begründungen (bei nicht anonymen Abstimmungen) sowie Kommentaren zu eigenständigen Abstimmungen

Die Seiten im Archiv verwenden dasselbe druckfreundliche Layout, das du erhältst, wenn du bei einem Thread oder einer Abstimmung in Loomio **Drucken** wählst. Die E-Mail-Adressen der Mitglieder werden im Mitgliederverzeichnis weggelassen.

<!-- translation-section: export-group-data-as-json -->

### Gruppendaten als JSON exportieren

Verwende JSON, um eine vollständige Sicherung zu erstellen oder deine Gruppendaten auf einen selbst gehosteten Loomio-Server zu übertragen. Loomio erstellt den Export im Hintergrund und sendet dir einen eine Woche lang gültigen Download-Link per E-Mail.

Der JSON-Export enthält:

- Die Gruppe, ihre Mitglieder und Beitrittsanfragen
- Threads, Kommentare, Reaktionen, Schlagwörter, Vorlagen, Benachrichtigungen und zugehörige Datensätze aus den enthaltenen Gruppen
- Abstimmungen, Optionen, Stimmen und Fazits; eine anonyme Abstimmung wird erst nach ihrer Beendigung aufgenommen
- Untergruppen, denen du angehörst
- Offene, geschlossene und für die Hauptgruppe sichtbare Untergruppen, wenn du als Admin ihrer Hauptgruppe die Hauptgruppe exportierst, auch wenn du diesen Untergruppen nicht angehörst
- Verweise auf Dateien und Bilder, die an die enthaltenen Inhalte angehängt sind

<!-- translation-section: what-group-exports-exclude -->

### Was Gruppenexporte ausschließen

Um die Privatsphäre der Mitglieder und die Integrität von Abstimmungen zu schützen, enthalten Gruppenexporte (CSV, XLSX, HTML und JSON) Folgendes nicht:

- Geheime Untergruppen, denen du nicht angehörst, einschließlich ihrer Mitgliedschaften und Inhalte
- Untergruppen oder Datensätze, die gelöscht wurden oder deren Löschung aussteht
- Anonyme Abstimmungen, die noch nicht beendet sind
- Stimmen oder Fazits aus laufenden Abstimmungen, bei denen das Ergebnis bis zum Ende der Abstimmung verborgen ist (in CSV-, XLSX- und HTML-Exporten)
- Geschwärzte Begründungen von Stimmen
- Direkte Threads und Abstimmungen, die nicht zur Gruppe gehören

<!-- translation-section: export-individual-poll -->

## Eine einzelne Abstimmung exportieren

Um das detaillierte Ergebnis und jede Stimme einer einzelnen Abstimmung zu exportieren, öffne das Aktionsmenü der Abstimmung (`...`) und wähle **Drucken**, **Ergebnis exportieren (XLSX)** oder **Ergebnis exportieren (CSV)**. Alle, die die Abstimmung sehen können, können sie drucken, und alle, die sie sehen können, können sie als XLSX oder CSV exportieren, sobald ihr Ergebnis verfügbar ist; bei Abstimmungen, bei denen das Ergebnis bis zum Ende der Abstimmung verborgen ist, bleiben Ergebnis und Stimmen bis zur Beendigung verborgen.

**Ergebnis exportieren (XLSX)** lädt sofort eine einzelne `.xlsx`-Arbeitsmappe mit drei übersichtlichen Tabellenblättern herunter:

- `Poll` — Schlüssel-Wert-Zusammenfassung der Metadaten der Abstimmung, Teilnahmewerte, Gruppen- und Thread-Kontext, Fazit und URL
- `Options` — Rang, Stimmenzahl, ungewichtete Punktzahl, gewichtete Punktzahl, Prozentsätze und Durchschnitt jeder Option
- `Votes` — eine Zeile pro abstimmender Person mit `voter_id`, `voter_name`, `member_title`, `delegate`, `vote_weight`, `created_at`, `updated_at`, `cast_at`, `none_of_the_above`, `reason`, `reason_format` sowie einer Spalte pro Option (`cast_at` ist leer bei Personen, die zur Abstimmung eingeladen wurden, aber keine Stimme abgegeben haben; identifizierende Zeitstempel und Stimmgewichte werden bei anonymen Abstimmungen weggelassen)

**Ergebnis exportieren (CSV)** lädt dieselben drei Abschnitte (`poll`, `poll_options`, `votes`) in einer einzelnen `.csv`-Datei herunter.

Für Wahlen mit übertragbarer Einzelstimmgebung (STV) kannst du im Aktionsmenü der Abstimmung außerdem **Wahlzettel exportieren (BLT)** wählen, um Wahlzettel im OpenSTV-`.blt`-Format zur unabhängigen Überprüfung herunterzuladen.

<!-- translation-section: import-your-group-data-on-another-loomio-server -->

## Deine Gruppendaten auf einem anderen Loomio-Server importieren

Dieser Abschnitt richtet sich an Admins, die einen selbst gehosteten Loomio-Server betreiben. Eine Anleitung zur Einrichtung findest du im [Loomio-Repository](https://github.com/loomio/loomio).

1. Kopiere die `.json`-Datei in den Ordner `import` des Containers:

```sh
scp your-group-data.json username@some-domain.org:loomio-deploy/import
```

2. Öffne die Rails-Konsole im laufenden Container:

```sh
docker exec -ti loomio-app rails console
```

3. Rufe den Importdienst auf:

```ruby
GroupExportService.import('/import/your-group-data.json')
```
