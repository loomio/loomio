---
title: Datenexport
source_revision: 333612a2c91a2016b447ce7f64aa59f11b4bf00f
source_file: docs/help/en/user_manual/groups/data_export/index.md
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-17'
sections:
  introduction: 073cd0dcd48cfc5f
  export-data: a0995b894c3738ff
  export-group-data-as-csv: 4a803b2e44f0007b
  export-group-data-as-html: 03bbf2a09c22367a
  export-group-data-as-json: a08f1e1a5edff744
  print-thread-to-pdf: 1a1d0598f4277ba1
  import-your-group-data-on-another-loomio-server: 33d49c6c25be163b
  export-members-as-csv: b1e513c5000db570
  export-polls-as-csv: 2932610806bf37f7
  export-group-data-as-xlsx: '092b5c47c4f66482'
  what-group-exports-exclude: d63c9e2cd2a4d129
  export-individual-poll: c56bc28372511dab
generated:
  introduction: f901a6108846f911
  export-data: a09b95a14fff0d29
  export-group-data-as-csv: 17a45e85aa12a8ca
  export-group-data-as-html: d8ac8b6cad39674b
  export-group-data-as-json: '0116496ada3795c5'
  print-thread-to-pdf: de3b58f0483d8e80
  import-your-group-data-on-another-loomio-server: 547a74152f154708
  export-members-as-csv: e9195210c3b510c2
  export-polls-as-csv: b09208f457e59bbc
  export-group-data-as-xlsx: d6d966d682c153b5
  what-group-exports-exclude: f94319e307b5962d
  export-individual-poll: 7e1f1107ce75a8ae
title_source: 29049648f87b87f5
title_generated: 9b85380b6981cdc8
---

<!-- translation-section: introduction -->

# Gruppendaten sichern oder exportieren

<!-- seo-description: Exportiere Gruppenmitglieder, Abstimmungen, vollständige XLSX- und CSV-Archive, HTML-Archive, JSON-Sicherungen und Ergebnisse einzelner Abstimmungen aus Loomio. -->

Mit dem Export von Gruppendaten kannst du:

- Die Mitgliederliste deiner Gruppe sowie Rollen, Titel, Delegiertenstatus und Stimmgewichte in einer Tabellenkalkulation überprüfen.
- Ein Entscheidungsregister aller Abstimmungen und Fazits deiner Gruppe und Untergruppen exportieren.
- Threads, Kommentare, Abstimmungen und Stimmen deiner Gruppe als XLSX-Arbeitsmappe, separate CSV-Tabellen oder HTML-Archiv archivieren oder analysieren.
- Das Ergebnis einer einzelnen Abstimmung als XLSX, CSV oder BLT exportieren.
- [Threads oder Abstimmungen für deine Unterlagen drucken oder als PDF speichern.](#print-thread-to-pdf)
- Deine Gruppe einschließlich ihrer Nutzenden, Threads, Abstimmungen und Dateien auf einen anderen Loomio-Server übertragen.

Du kannst diese Funktion nutzen, um von Loomios Hosting auf einen [selbst gehosteten Server](https://github.com/loomio/loomio) zu wechseln. Wenn du deinen eigenen Server betreibst und zu Loomios Hosting in den USA, der EU oder Australien wechseln möchtest, [kontaktiere uns](/contact).

[Kontaktiere uns](/contact), wenn du eine Gruppe von loomio.com auf einen regionalen Dienst übertragen möchtest (loomio.eu für Europa oder loomio.nz für Australien und Neuseeland).

<!-- translation-section: export-data -->

## Gruppendaten exportieren

Nur ein Gruppenadmin kann Gruppendaten exportieren. Öffne **Einstellungen** auf der Gruppenseite und wähle **Gruppendaten exportieren**.

![Aktion „Gruppendaten exportieren“ auf der Einstellungsseite der Oatmilk Cooperative](group_export_group_data.png)

Loomio bereitet Gruppenexporte im Hintergrund vor und sendet dir einen Download-Link per E-Mail, sobald die Datei fertig ist. Links sind eine Woche lang gültig.

| Format | Ausgabe | Am besten geeignet für |
| --- | --- | --- |
| **Mitglieder (CSV)** | Einzelne `.csv`-Datei | Überprüfen von Mitgliedern, Rollen, Titeln, Delegierten und Stimmgewichten vor einer Abstimmung oder Jahreshauptversammlung |
| **Abstimmungen (CSV)** | Einzelne `.csv`-Datei | Durchsehen eines Entscheidungsregisters mit Abstimmungen, Beteiligungszahlen, Einstellungen und Fazits |
| **Alle Gruppendaten (XLSX)** | Einzelne `.xlsx`-Arbeitsmappe (7 Registerkarten) | Öffnen aller Gruppentabellen in LibreOffice, Google Sheets, Numbers oder Excel ohne Entpacken |
| **Alle Gruppendaten (CSV-ZIP)** | `.zip` mit einer `.csv`-Datei pro Tabelle | Analysieren des gesamten Gruppenverlaufs in Skripten oder Tabellenkalkulationen ohne Zeichenbegrenzung pro Zelle |
| **HTML** | Einzelne `.html`-Datei | Speichern eines lesbaren Browser-Archivs der Diskussionen und Abstimmungen deiner Gruppe |
| **JSON** | Einzelne `.json`-Datei | Übertragen deiner Gruppe auf einen selbst gehosteten Loomio-Server oder Erstellen einer vollständigen Sicherung |

<!-- translation-section: export-members-as-csv -->

### Mitglieder als CSV exportieren

Wähle **Mitglieder als CSV exportieren**, um eine einzelne `.csv`-Datei mit allen aktiven Mitgliedschaften in der Gruppe und allen enthaltenen Untergruppen zu erstellen, mit einer Mitgliederzeile pro Gruppe. Sobald die Datei fertig ist, sendet dir Loomio einen eine Woche lang gültigen Download-Link per E-Mail.

Enthaltene Spalten:

- `Group ID` und `Group name`
- `User ID`, `User name` und `User email`
- `Admin` und `Moderator`
- `Title`
- `Delegate`
- `Vote weight`
- `Created at` und `Accepted at`

Dies ist nützlich, wenn du eine Wahl oder [gewichtete Abstimmung](/en/user_manual/polls/weighted_voting) vorbereitest und vor dem Start der Abstimmung Delegiertenstatus, Rolle und Stimmgewicht aller Personen in einer Tabellenkalkulation überprüfen möchtest.

<!-- translation-section: export-polls-as-csv -->

### Abstimmungen als CSV exportieren

Wähle **Abstimmungen als CSV exportieren**, um eine einzelne `.csv`-Datei als Entscheidungsregister für alle exportierbaren Abstimmungen in der Gruppe und allen enthaltenen Untergruppen zu erstellen. Sobald die Datei fertig ist, sendet dir Loomio einen eine Woche lang gültigen Download-Link per E-Mail.

Enthaltene Spalten:

- `ID`, `Key`, `Group ID`, `Group name` und `Topic ID`
- `Title`, `Poll type`, `Author ID` und `Author name`
- `Opened at`, `Closing at` und `Closed at`
- `Vote count cast` und `Vote count eligible`
- `Weighted voting`, `Anonymous` und `Hide results`
- `Outcome statement` und `Poll URL`

Wenn eine Abstimmung das Ergebnis bis zum Ende der Abstimmung verbirgt und noch läuft, bleibt `Outcome statement` leer, bis die Abstimmung beendet ist. Laufende anonyme Abstimmungen werden erst aufgenommen, nachdem sie beendet wurden.

<!-- translation-section: export-group-data-as-xlsx -->

### Alle Gruppendaten als XLSX exportieren

Wähle **Alle Gruppendaten als XLSX exportieren**, um im Hintergrund eine einzelne `.xlsx`-Arbeitsmappe zu erstellen. Sobald sie fertig ist, sendet dir Loomio einen eine Woche lang gültigen Download-Link per E-Mail.

Die Arbeitsmappe enthält sieben Registerkarten (`Groups`, `Memberships`, `Discussions`, `Comments`, `Polls`, `Stances` und `Outcomes`) mit denselben Spalten wie der CSV-ZIP-Export, fixierten fetten Kopfzeilen und sicher geschriebenen Textzellen, sodass Nutzendentext niemals als Formel ausgewertet wird. Da das XLSX-Format einzelne Zellen auf 32.767 Zeichen begrenzt, werden sehr lange Beiträge in `.xlsx` gekürzt; verwende den CSV-ZIP- oder JSON-Export, wenn du den vollständigen ungekürzten Text benötigst.

<!-- translation-section: export-group-data-as-csv -->

### Alle Gruppendaten als CSV (ZIP) exportieren

Wähle **Alle Gruppendaten als CSV (ZIP) exportieren**, um einen Export im Hintergrund vorzubereiten. Sobald er fertig ist, sendet dir Loomio einen eine Woche lang gültigen Link per E-Mail zum Herunterladen eines `.zip`-Archivs mit einer separaten `.csv`-Datei für jede Tabelle:

- `groups.csv` — die Gruppe und enthaltene Untergruppen (`ID`, `Key`, `Name`, `Description`, `Created at`)
- `memberships.csv` — aktive Mitgliedschaften in den enthaltenen Gruppen, mit denselben Spalten wie **Mitglieder als CSV exportieren**
- `discussions.csv` — erhaltene Diskussions-Threads (`ID`, `Group ID`, `Group name`, `Topic ID`, `Author ID`, `Author name`, `Title`, `Description`, `Created at`); eigenständige Abstimmungen erscheinen in `polls.csv` statt hier
- `comments.csv` — erhaltene Kommentare (`ID`, `Group ID`, `Topic ID`, `Author ID`, `Author name`, `Title`, `Body`, `Created at`)
- `polls.csv` — exportierbare Abstimmungen (`ID`, `Key`, `Group ID`, `Group name`, `Topic ID`, `Author ID`, `Author name`, `Title`, `Details`, `Poll type`, `Weighted voting`, `Anonymous`, `Hide results`, `Vote count cast`, `Vote count eligible`, `Opened at`, `Closing at`, `Closed at`, `Created at`)
- `stances.csv` — einzelne Stimmen (`ID`, `Poll ID`, `Participant ID`, `Author name`, `Weight`, `Reason`, `Latest`, `Cast at`, `Created at`, `Updated at`)
- `outcomes.csv` — festgehaltene Abstimmungs-Fazits (`ID`, `Poll ID`, `Author ID`, `Statement`, `Created at`, `Updated at`)

`Topic ID` verknüpft Zeilen, die zum selben Thread gehören, über `discussions.csv`, `polls.csv` und `comments.csv` hinweg. Da jede Tabelle in einer eigenen CSV-Datei mit einer einzigen Kopfzeile liegt, kannst du jede Datei direkt in LibreOffice, Google Sheets, Numbers, Excel oder einem Datenskript öffnen und ohne manuelle Bereinigung sortieren oder filtern.

<!-- translation-section: export-group-data-as-html -->

### Gruppendaten exportieren als HTML

Wähle **Gruppendaten exportieren als HTML**, um im Hintergrund ein einzelnes lesbares HTML-Archiv zu erstellen. Sobald es fertig ist, sendet dir Loomio einen eine Woche lang gültigen Download-Link per E-Mail. Du kannst die Datei offline in jedem Webbrowser öffnen.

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

Zum Schutz der Privatsphäre der Mitglieder und der Integrität von Abstimmungen enthalten Gruppenexporte (CSV, XLSX, HTML und JSON) Folgendes nicht:

- Geheime Untergruppen, denen du nicht angehörst, einschließlich ihrer Mitgliedschaften und Inhalte
- Untergruppen oder Datensätze, die gelöscht wurden oder deren Löschung aussteht
- Anonyme Abstimmungen, die noch nicht beendet sind
- Stimmen oder Fazits aus laufenden Abstimmungen, die so eingestellt sind, dass das Ergebnis bis zum Ende der Abstimmung verborgen bleibt (in CSV-, XLSX- und HTML-Exporten)
- Geschwärzte Begründungen von Stimmen
- Direkte Threads und Abstimmungen, die nicht zur Gruppe gehören

<!-- translation-section: export-individual-poll -->

## Einzelne Abstimmung exportieren

Um ein detailliertes Ergebnis und jede einzelne Stimme einer Abstimmung zu exportieren, öffne das Aktionsmenü der Abstimmung (`...`) und wähle **Ergebnis exportieren (XLSX)** oder **Ergebnis exportieren (CSV)**. Alle, die die Abstimmung sehen können, können sie exportieren, sobald das Ergebnis verfügbar ist; Abstimmungen, deren Ergebnis bis zum Ende der Abstimmung verborgen bleibt, können erst nach ihrer Beendigung exportiert werden.

**Ergebnis exportieren (XLSX)** lädt sofort eine einzelne `.xlsx`-Arbeitsmappe mit drei übersichtlichen Registerkarten herunter:

- `Poll` — Schlüssel-Wert-Zusammenfassung der Metadaten der Abstimmung, Beteiligungszahlen, Gruppen- und Thread-Kontext, Fazit und URL
- `Options` — Rang jeder Option, Stimmenzahl, ungewichtete Punktzahl, gewichtete Punktzahl, Prozentsätze und Durchschnitt
- `Votes` — eine Zeile pro abstimmender Person mit `voter_id`, `voter_name`, `member_title`, `delegate`, `vote_weight`, `created_at`, `updated_at`, `cast_at`, `none_of_the_above`, `reason`, `reason_format` sowie einer Spalte pro Option der Abstimmung (`cast_at` ist leer bei Personen, die zum Abstimmen eingeladen wurden, aber keine Stimme abgegeben haben; identifizierende Zeitstempel und Stimmgewichte werden bei anonymen Abstimmungen weggelassen)

**Ergebnis exportieren (CSV)** lädt dieselben drei Abschnitte (`poll`, `poll_options`, `votes`) in einer einzelnen `.csv`-Datei herunter.

Bei Wahlen mit übertragbarer Einzelstimmgebung (STV) kannst du im Aktionsmenü der Abstimmung außerdem **Wahlzettel exportieren (BLT)** wählen, um Wahlzettelmuster im OpenSTV-`.blt`-Format zur unabhängigen Überprüfung herunterzuladen.

<!-- translation-section: print-thread-to-pdf -->

## Thread als PDF drucken

Um einen einzelnen Thread für deine Unterlagen zu speichern, öffne sein Aktionsmenü und wähle **Drucken**. Loomio erstellt eine HTML-Seite mit den Kommentaren, Abstimmungen, Stimmen, Fazits und der Formatierung des Threads. Verwende die Druckfunktion deines Browsers, um die Seite zu drucken oder als PDF zu speichern, oder kopiere den Inhalt in ein anderes Dokument.

![Aktion „Drucken“ für die Diskussion über Mehrwegflaschen](discussion_print_discussion.png#width-90)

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
