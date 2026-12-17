---
title: Data exporteren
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
  introduction: 64ee60a2b3576a21
  export-data: 84b4dc6bef12bcb8
  export-group-data-as-csv: f92e7fd725c42210
  export-group-data-as-html: 4fd1d9e459958d71
  export-group-data-as-json: ecc3dd6636f77120
  print-thread-to-pdf: 3e994260cf4d6997
  import-your-group-data-on-another-loomio-server: 9ef403b930d1e1a3
  export-members-as-csv: 8048576c3d01ee0b
  export-polls-as-csv: 9f1057df05d7c59b
  export-group-data-as-xlsx: df17d962fce3edfc
  what-group-exports-exclude: 79d841028cd1572d
  export-individual-poll: 3ddba6daa6aa822b
title_source: 29049648f87b87f5
title_generated: 1acdc4eed6fbed0f
---

<!-- translation-section: introduction -->

# Groepsdata back-uppen of exporteren

<!-- seo-description: Exporteer Loomio-groepsleden, peilingen, volledige XLSX- en CSV-archieven, HTML-archieven, JSON-back-ups en het resultaat van afzonderlijke peilingen. -->

Met de functie voor het exporteren van groepsdata kun je:

- De ledenlijst, rollen, functietitels, afgevaardigdenstatus en stemgewichten van je groep controleren in een spreadsheet.
- Een besluitenregister exporteren van alle peilingen en conclusies in je groep en subgroepen.
- Threads, reacties, peilingen en stemmen van je groep archiveren of analyseren als een XLSX-werkmap, afzonderlijke CSV-tabellen of een HTML-archief.
- Het resultaat van een afzonderlijke peiling exporteren als XLSX, CSV of BLT.
- [Een thread of peiling afdrukken of opslaan als PDF voor je archief.](#print-thread-to-pdf)
- Je groep, inclusief de gebruikers, threads, peilingen en bestanden, verplaatsen naar een andere Loomio-server.

Je kunt deze functie gebruiken om van de hostingdienst van Loomio over te stappen naar een [server die je zelf host](https://github.com/loomio/loomio). Als je een eigen server draait en wilt overstappen naar de beheerde hosting van Loomio in de VS, de EU of Australië, [neem dan contact met ons op](/contact).

[Neem contact met ons op](/contact) als je een groep wilt verplaatsen van loomio.com naar een regionale dienst (loomio.eu voor Europa of loomio.nz voor Australië en Nieuw-Zeeland).

<!-- translation-section: export-data -->

## Groepsdata exporteren

Alleen een admin van de groep kan groepsdata exporteren. Open **Instellingen** op de groepspagina en selecteer **Groepsdata exporteren**.

![Actie Groepsdata exporteren op de instellingenpagina van Oatmilk Cooperative](group_export_group_data.png)

Loomio bereidt groepsexports op de achtergrond voor en stuurt je een downloadlink per e-mail zodra het bestand klaar is. Links blijven één week actief.

| Formaat | Uitvoer | Meest geschikt voor |
| --- | --- | --- |
| **Leden (CSV)** | Eén `.csv`-bestand | Leden, rollen, functietitels, afgevaardigden en stemgewichten controleren vóór een peiling of algemene ledenvergadering |
| **Peilingen (CSV)** | Eén `.csv`-bestand | Een besluitenregister van peilingen, deelnameaantallen, instellingen en conclusies bekijken |
| **Alle groepsdata (XLSX)** | Eén `.xlsx`-werkmap (7 tabbladen) | Alle groepstabellen openen in LibreOffice, Google Sheets, Numbers of Excel zonder uitpakken |
| **Alle groepsdata (CSV-zip)** | `.zip` met één `.csv` per tabel | De volledige groepsgeschiedenis analyseren in scripts of spreadsheets zonder maximale cellengte |
| **HTML** | Eén `.html`-bestand | Een leesbaar browserarchief van de discussies en peilingen van je groep opslaan |
| **JSON** | Eén `.json`-bestand | Je groep verplaatsen naar een zelfgehoste Loomio-server of een volledige back-up maken |

<!-- translation-section: export-members-as-csv -->

### Leden exporteren als CSV

Selecteer **Leden exporteren als CSV** om één `.csv`-bestand te genereren met elk actief lidmaatschap in de groep en alle opgenomen subgroepen, met één rij per lid per groep. Zodra het bestand klaar is, stuurt Loomio je een downloadlink per e-mail die één week geldig is.

Opgenomen kolommen:

- `Group ID` en `Group name`
- `User ID`, `User name` en `User email`
- `Admin` en `Moderator`
- `Title`
- `Delegate`
- `Vote weight`
- `Created at` en `Accepted at`

Dit is handig wanneer je een verkiezing of [gewogen peiling](/en/user_manual/polls/weighted_voting) voorbereidt en vóór het openen van de peiling ieders afgevaardigdenstatus, rol en stemgewicht in een spreadsheet wilt controleren.

<!-- translation-section: export-polls-as-csv -->

### Peilingen exporteren als CSV

Selecteer **Peilingen exporteren als CSV** om één `.csv`-besluitenregister te genereren met elke exporteerbare peiling in de groep en alle opgenomen subgroepen. Zodra het bestand klaar is, stuurt Loomio je een downloadlink per e-mail die één week geldig is.

Opgenomen kolommen:

- `ID`, `Key`, `Group ID`, `Group name` en `Topic ID`
- `Title`, `Poll type`, `Author ID` en `Author name`
- `Opened at`, `Closing at` en `Closed at`
- `Vote count cast` en `Vote count eligible`
- `Weighted voting`, `Anonymous` en `Hide results`
- `Outcome statement` en `Poll URL`

Als een peiling het resultaat verbergt totdat het stemmen is gesloten en nog open is, blijft `Outcome statement` leeg totdat de peiling sluit. Open anonieme peilingen worden weggelaten totdat ze sluiten.

<!-- translation-section: export-group-data-as-xlsx -->

### Alle groepsdata exporteren als XLSX

Selecteer **Alle groepsdata exporteren als XLSX** om op de achtergrond één `.xlsx`-spreadsheetwerkmap te genereren. Zodra het bestand klaar is, stuurt Loomio je een downloadlink per e-mail die één week geldig is.

De werkmap bevat zeven tabbladen (`Groups`, `Memberships`, `Discussions`, `Comments`, `Polls`, `Stances` en `Outcomes`) met dezelfde kolommen als de CSV-zip-export, vastgezette vetgedrukte koprijen en veilig weggeschreven tekstcellen zodat gebruikerstekst nooit als formule wordt geëvalueerd. Omdat het XLSX-formaat afzonderlijke cellen beperkt tot 32.767 tekens, worden zeer lange berichten in `.xlsx` afgekapt; gebruik de CSV-zip- of JSON-export wanneer je de volledige, onafgekapte tekst nodig hebt.

<!-- translation-section: export-group-data-as-csv -->

### Alle groepsdata exporteren als CSV (zip)

Selecteer **Alle groepsdata exporteren als CSV (zip)** om een export op de achtergrond voor te bereiden. Zodra deze klaar is, stuurt Loomio je per e-mail een link (één week geldig) om een `.zip`-archief te downloaden met één afzonderlijk `.csv`-bestand voor elke tabel:

- `groups.csv` — de groep en opgenomen subgroepen (`ID`, `Key`, `Name`, `Description`, `Created at`)
- `memberships.csv` — actieve lidmaatschappen in de opgenomen groepen, met dezelfde kolommen als **Leden exporteren als CSV**
- `discussions.csv` — bewaarde discussiethreads (`ID`, `Group ID`, `Group name`, `Topic ID`, `Author ID`, `Author name`, `Title`, `Description`, `Created at`); losse peilingen staan in `polls.csv` en niet hier
- `comments.csv` — bewaarde reacties (`ID`, `Group ID`, `Topic ID`, `Author ID`, `Author name`, `Title`, `Body`, `Created at`)
- `polls.csv` — exporteerbare peilingen (`ID`, `Key`, `Group ID`, `Group name`, `Topic ID`, `Author ID`, `Author name`, `Title`, `Details`, `Poll type`, `Weighted voting`, `Anonymous`, `Hide results`, `Vote count cast`, `Vote count eligible`, `Opened at`, `Closing at`, `Closed at`, `Created at`)
- `stances.csv` — afzonderlijke stemmen (`ID`, `Poll ID`, `Participant ID`, `Author name`, `Weight`, `Reason`, `Latest`, `Cast at`, `Created at`, `Updated at`)
- `outcomes.csv` — vastgelegde conclusies van peilingen (`ID`, `Poll ID`, `Author ID`, `Statement`, `Created at`, `Updated at`)

`Topic ID` koppelt rijen die bij dezelfde thread horen in `discussions.csv`, `polls.csv` en `comments.csv`. Omdat elke tabel in een eigen CSV-bestand met één koprij staat, kun je elk bestand rechtstreeks openen in LibreOffice, Google Sheets, Numbers, Excel of een datascript en het zonder handmatig opschonen sorteren of filteren.

<!-- translation-section: export-group-data-as-html -->

### Groepsdata exporteren als HTML

Selecteer **Groepsdata exporteren als HTML** om op de achtergrond één leesbaar HTML-archief te genereren. Zodra het bestand klaar is, stuurt Loomio je een downloadlink per e-mail die één week geldig is. Je kunt het bestand offline openen in elke webbrowser.

<!-- translation-section: export-group-data-as-json -->

### Groepsdata exporteren als JSON

Gebruik JSON om een volledige back-up te maken of je groepsdata te verplaatsen naar een zelfgehoste Loomio-server. Loomio bouwt de export op de achtergrond op en stuurt je een downloadlink per e-mail die één week geldig is.

De JSON-export bevat:

- De groep, de leden en de lidmaatschapsverzoeken
- Threads, reacties, emoji-reacties, labels, sjablonen, meldingen en bijbehorende records uit de opgenomen groepen
- Peilingen, opties, stemmen en conclusies; een anonieme peiling wordt pas opgenomen nadat deze is gesloten
- Subgroepen waar je lid van bent
- Open subgroepen, gesloten subgroepen en subgroepen die zichtbaar zijn voor de hoofdgroep wanneer je als admin van de hoofdgroep die hoofdgroep exporteert, ook als je geen lid bent van die subgroepen
- Verwijzingen naar bestanden en afbeeldingen die aan de opgenomen inhoud zijn toegevoegd

<!-- translation-section: what-group-exports-exclude -->

### Wat groepsexports uitsluiten

Om de privacy van leden en de integriteit van het stemmen te beschermen, bevatten groepsexports (CSV, XLSX, HTML en JSON) geen:

- Geheime subgroepen waar je geen lid van bent, inclusief hun ledengegevens en inhoud
- Subgroepen of records die zijn verwijderd of wachten op verwijdering
- Anonieme peilingen die nog niet zijn gesloten
- Stemmen of conclusies van open peilingen die zo zijn ingesteld dat het resultaat verborgen blijft totdat het stemmen is gesloten (in CSV-, XLSX- en HTML-exports)
- Onleesbaar gemaakte redenen bij stemmen
- Directe threads en peilingen die niet bij de groep horen

<!-- translation-section: export-individual-poll -->

## Een afzonderlijke peiling exporteren

Om het gedetailleerde resultaat en elke stem van één peiling te exporteren, open je het actiemenu (`...`) van de peiling en selecteer je **Resultaat exporteren (XLSX)** of **Resultaat exporteren (CSV)**. Iedereen die de peiling kan bekijken, kan deze exporteren zodra het resultaat beschikbaar is; peilingen die het resultaat verbergen totdat het stemmen is gesloten, kunnen pas na sluiting worden geëxporteerd.

**Resultaat exporteren (XLSX)** downloadt direct één `.xlsx`-werkmap met drie overzichtelijke tabbladen:

- `Poll` — sleutel-waardeoverzicht van peilingmetadata, deelnameaantallen, groeps- en threadcontext, conclusie en URL
- `Options` — rangschikking, aantal stemmen, ongewogen score, gewogen score, percentages en gemiddelde per optie
- `Votes` — één rij per kiezer met `voter_id`, `voter_name`, `member_title`, `delegate`, `vote_weight`, `created_at`, `updated_at`, `cast_at`, `none_of_the_above`, `reason`, `reason_format` en één kolom per peilingoptie (`cast_at` is leeg voor mensen die zijn uitgenodigd om te stemmen maar geen stem hebben uitgebracht; identificerende tijdstempels en stemgewichten worden weggelaten bij anonieme peilingen)

**Resultaat exporteren (CSV)** downloadt dezelfde drie secties (`poll`, `poll_options`, `votes`) in één `.csv`-bestand.

Voor Single Transferable Vote (STV)-verkiezingen kun je ook **Export stembiljetten (BLT)** selecteren in het actiemenu van de peiling om stembiljetpatronen in OpenSTV `.blt`-formaat te downloaden voor onafhankelijke verificatie.

<!-- translation-section: print-thread-to-pdf -->

## Thread afdrukken als PDF

Om één thread voor je archief op te slaan, open je het actiemenu van de thread en selecteer je **Afdrukken**. Loomio maakt een HTML-pagina met de reacties, peilingen, stemmen, conclusies en opmaak van de thread. Gebruik de afdrukfunctie van je browser om de pagina af te drukken of als PDF op te slaan, of kopieer de inhoud naar een ander document.

![Actie Afdrukken voor de discussie over statiegeldflessen](discussion_print_discussion.png#width-90)

<!-- translation-section: import-your-group-data-on-another-loomio-server -->

## Je groepsdata importeren op een andere Loomio-server

Deze sectie is bedoeld voor admins die een eigen Loomio-server draaien. Zie de [Loomio-repository](https://github.com/loomio/loomio) voor installatie-instructies.

1. Kopieer het `.json`-bestand naar de map `import` van de container:

```sh
scp your-group-data.json username@some-domain.org:loomio-deploy/import
```

2. Open de Rails-console in de actieve container:

```sh
docker exec -ti loomio-app rails console
```

3. Voer de importservice uit:

```ruby
GroupExportService.import('/import/your-group-data.json')
```
