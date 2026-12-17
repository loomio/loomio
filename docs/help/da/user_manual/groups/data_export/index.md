---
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
  introduction: c0ff10d97734848f
  export-data: 378310a3e8964c79
  export-group-data-as-csv: 7887e9680e8b5acd
  export-group-data-as-html: 20a326684230508e
  export-group-data-as-json: 316e0b8b5ca60576
  print-thread-to-pdf: e85df2aef02d4f51
  import-your-group-data-on-another-loomio-server: dbae82ae2457e9d7
  export-members-as-csv: 2347d86e9668a5b3
  export-polls-as-csv: 94e40b7e23efd5e9
  export-group-data-as-xlsx: 65c0c99271e1c3ce
  what-group-exports-exclude: 2ca9991566e3139b
  export-individual-poll: 130184985b1ac6b3
title: Dataeksport
title_source: 29049648f87b87f5
title_generated: 9db6eab3357d8078
source_revision: 333612a2c91a2016b447ce7f64aa59f11b4bf00f
source_file: docs/help/en/user_manual/groups/data_export/index.md
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-17'
---

<!-- translation-section: introduction -->

# Sikkerhedskopiering eller eksport af gruppedata

<!-- seo-description: Eksporter medlemmer, afstemninger, komplette XLSX- og CSV-arkiver, HTML-arkiver, JSON-sikkerhedskopier og resultater fra enkelte afstemninger i Loomio. -->

Med eksport af gruppedata kan du:

- Gennemgå din gruppes medlemsliste, roller, titler, delegeretstatus og stemmevægte i et regneark.
- Eksportere en beslutningsoversigt over alle afstemninger og konklusioner på tværs af din gruppe og undergrupper.
- Arkivere eller analysere din gruppes tråde, kommentarer, afstemninger og stemmer som en XLSX-projektmappe, separate CSV-tabeller eller et HTML-arkiv.
- Eksportere resultater fra en enkelt afstemning som XLSX, CSV eller BLT.
- [Printe eller gemme en tråd eller afstemning som PDF til dit arkiv.](#print-thread-to-pdf)
- Flytte din gruppe, herunder dens brugere, tråde, afstemninger og filer, til en anden Loomio-server.

Du kan bruge denne funktion til at flytte fra Loomios hostede tjeneste til en [server, du selv hoster](https://github.com/loomio/loomio). Hvis du driver din egen server og vil flytte til Loomios administrerede hosting i USA, EU eller Australien, kan du [kontakte os](/contact).

[Kontakt os](/contact), hvis du vil flytte en gruppe fra loomio.com til en regional tjeneste (loomio.eu for Europa eller loomio.nz for Australien og New Zealand).

<!-- translation-section: export-data -->

## Eksporter gruppedata

Kun en gruppeadmin kan eksportere gruppedata. Åbn **Indstillinger** på gruppesiden, og vælg **Eksporter gruppedata**.

![Handlingen Eksporter gruppedata på Oatmilk Cooperatives indstillingsside](group_export_group_data.png)

Loomio forbereder gruppeeksporter i baggrunden og sender dig et downloadlink via e-mail, når filen er klar. Links er aktive i en uge.

| Format | Output | Bedst til |
| --- | --- | --- |
| **Medlemmer (CSV)** | Enkelt `.csv`-fil | Gennemgang af medlemmer, roller, titler, delegerede og stemmevægte før en afstemning eller generalforsamling |
| **Afstemninger (CSV)** | Enkelt `.csv`-fil | Gennemgang af en beslutningsoversigt over afstemninger, deltagertal, indstillinger og konklusioner |
| **Alle gruppedata (XLSX)** | Enkelt `.xlsx`-projektmappe (7 faner) | Åbning af alle gruppetabeller i LibreOffice, Google Sheets, Numbers eller Excel uden at pakke ud |
| **Alle gruppedata (CSV zip)** | `.zip` med én `.csv` pr. tabel | Analyse af fuld gruppehistorik i scripts eller regneark uden begrænsning på cellelængde |
| **HTML** | Enkelt `.html`-fil | Gemning af et læsbart browserarkiv over din gruppes diskussioner og afstemninger |
| **JSON** | Enkelt `.json`-fil | Flytning af din gruppe til en Loomio-server, du selv hoster, eller en komplet sikkerhedskopi |

<!-- translation-section: export-members-as-csv -->

### Eksporter medlemmer som CSV

Vælg **Eksporter medlemmer som CSV** for at generere en enkelt `.csv`-fil med alle aktive medlemskaber i gruppen og eventuelle inkluderede undergrupper, med én medlemsrække pr. gruppe. Når filen er klar, sender Loomio dig et downloadlink via e-mail, der er gyldigt i en uge.

Inkluderede kolonner:

- `Group ID` og `Group name`
- `User ID`, `User name` og `User email`
- `Admin` og `Moderator`
- `Title`
- `Delegate`
- `Vote weight`
- `Created at` og `Accepted at`

Dette er nyttigt, når du forbereder et valg eller en [vægtet afstemning](/en/user_manual/polls/weighted_voting) og vil kontrollere alles delegeretstatus, rolle og stemmevægt i et regneark, før afstemningen åbnes.

<!-- translation-section: export-polls-as-csv -->

### Eksporter afstemninger som CSV

Vælg **Eksporter afstemninger som CSV** for at generere en enkelt `.csv`-beslutningsoversigt, der dækker alle eksporterbare afstemninger på tværs af gruppen og eventuelle inkluderede undergrupper. Når filen er klar, sender Loomio dig et downloadlink via e-mail, der er gyldigt i en uge.

Inkluderede kolonner:

- `ID`, `Key`, `Group ID`, `Group name` og `Topic ID`
- `Title`, `Poll type`, `Author ID` og `Author name`
- `Opened at`, `Closing at` og `Closed at`
- `Vote count cast` og `Vote count eligible`
- `Weighted voting`, `Anonymous` og `Hide results`
- `Outcome statement` og `Poll URL`

Hvis en afstemning skjuler resultater, indtil afstemningen lukker, og stadig er åben, forbliver `Outcome statement` tom, indtil afstemningen lukker. Åbne anonyme afstemninger udelades, indtil de lukker.

<!-- translation-section: export-group-data-as-xlsx -->

### Eksporter alle gruppedata som XLSX

Vælg **Eksporter alle gruppedata som XLSX** for at generere en enkelt `.xlsx`-regnearksprojektmappe i baggrunden. Når filen er klar, sender Loomio dig et downloadlink via e-mail, der er gyldigt i en uge.

Projektmappen indeholder syv faner (`Groups`, `Memberships`, `Discussions`, `Comments`, `Polls`, `Stances` og `Outcomes`) med de samme kolonner som CSV zip-eksporten, fastlåste fede overskriftsrækker og tekstceller, der skrives sikkert, så brugertekst aldrig evalueres som en formel. Da XLSX-formatet begrænser enkelte celler til 32.767 tegn, afkortes meget lange indlæg i `.xlsx`; brug CSV zip- eller JSON-eksporten, når du har brug for den fulde, uafkortede tekst.

<!-- translation-section: export-group-data-as-csv -->

### Eksporter alle gruppedata som CSV (zip)

Vælg **Eksporter alle gruppedata som CSV (zip)** for at forberede en eksport i baggrunden. Når den er færdig, sender Loomio dig et link via e-mail (gyldigt i en uge) til at downloade et `.zip`-arkiv med én separat `.csv`-fil for hver tabel:

- `groups.csv` — gruppen og inkluderede undergrupper (`ID`, `Key`, `Name`, `Description`, `Created at`)
- `memberships.csv` — aktive medlemskaber på tværs af inkluderede grupper med de samme kolonner som **Eksporter medlemmer som CSV**
- `discussions.csv` — gemte diskussionstråde (`ID`, `Group ID`, `Group name`, `Topic ID`, `Author ID`, `Author name`, `Title`, `Description`, `Created at`); enkeltstående afstemninger vises i `polls.csv` i stedet for her
- `comments.csv` — gemte kommentarer (`ID`, `Group ID`, `Topic ID`, `Author ID`, `Author name`, `Title`, `Body`, `Created at`)
- `polls.csv` — eksporterbare afstemninger (`ID`, `Key`, `Group ID`, `Group name`, `Topic ID`, `Author ID`, `Author name`, `Title`, `Details`, `Poll type`, `Weighted voting`, `Anonymous`, `Hide results`, `Vote count cast`, `Vote count eligible`, `Opened at`, `Closing at`, `Closed at`, `Created at`)
- `stances.csv` — individuelle stemmer (`ID`, `Poll ID`, `Participant ID`, `Author name`, `Weight`, `Reason`, `Latest`, `Cast at`, `Created at`, `Updated at`)
- `outcomes.csv` — registrerede afstemningskonklusioner (`ID`, `Poll ID`, `Author ID`, `Statement`, `Created at`, `Updated at`)

`Topic ID` forbinder rækker, der tilhører den samme tråd på tværs af `discussions.csv`, `polls.csv` og `comments.csv`. Da hver tabel ligger i sin egen CSV-fil med en enkelt overskriftsrække, kan du åbne enhver fil direkte i LibreOffice, Google Sheets, Numbers, Excel eller et datascript og sortere eller filtrere den uden manuel oprydning.

<!-- translation-section: export-group-data-as-html -->

### Eksporter gruppedata som HTML

Vælg **Eksporter gruppedata som HTML** for at generere et enkelt læsbart HTML-arkiv i baggrunden. Når filen er klar, sender Loomio dig et downloadlink via e-mail, der er gyldigt i en uge. Du kan åbne filen offline i enhver webbrowser.

<!-- translation-section: export-group-data-as-json -->

### Eksporter gruppedata som JSON

Brug JSON til at tage en komplet sikkerhedskopi eller flytte dine gruppedata til en Loomio-server, du selv hoster. Loomio opbygger eksporten i baggrunden og sender dig et downloadlink via e-mail, der er gyldigt i en uge.

JSON-eksporten indeholder:

- Gruppen, dens medlemmer og medlemsanmodninger
- Tråde, kommentarer, reaktioner, tags, skabeloner, notifikationer og tilknyttede poster fra de inkluderede grupper
- Afstemninger, muligheder, stemmer og konklusioner; en anonym afstemning inkluderes først, når den er lukket
- Undergrupper, du er medlem af
- Undergrupper med indstillingerne Åben, Lukket og Synlig for hovedgruppen, når du eksporterer deres hovedgruppe som admin for hovedgruppen, selvom du ikke er medlem af disse undergrupper
- Henvisninger til filer og billeder, der er vedhæftet det inkluderede indhold

<!-- translation-section: what-group-exports-exclude -->

### Hvad gruppeeksporter udelader

For at beskytte medlemmernes privatliv og afstemningernes integritet indeholder gruppeeksporter (CSV, XLSX, HTML og JSON) ikke:

- Hemmelige undergrupper, du ikke er medlem af, herunder deres medlemskab og indhold
- Undergrupper eller poster, der er blevet slettet eller afventer sletning
- Anonyme afstemninger, der ikke er lukket
- Stemmer eller konklusioner fra åbne afstemninger, der er indstillet til at skjule resultater, indtil afstemningen er lukket (i CSV-, XLSX- og HTML-eksporter)
- Skjulte begrundelser for stemmer
- Direkte tråde og afstemninger, der ikke tilhører gruppen

<!-- translation-section: export-individual-poll -->

## Eksporter en enkelt afstemning

For at eksportere detaljerede resultater og hver enkelt stemme for en afstemning skal du åbne afstemningens handlingsmenu (`...`) og vælge **Eksporter resultater (XLSX)** eller **Eksporter resultater (CSV)**. Alle, der kan se afstemningen, kan eksportere den, når resultaterne er tilgængelige; afstemninger, der er indstillet til at skjule resultater, indtil afstemningen er lukket, kan først eksporteres efter lukning.

**Eksporter resultater (XLSX)** downloader straks en enkelt `.xlsx`-projektmappe med tre overskuelige faner:

- `Poll` — nøgle-værdi-oversigt over afstemningens metadata, deltagertal, gruppe- og trådkontekst, konklusion og URL
- `Options` — hver muligheids placering, antal stemmer, uvægtet score, vægtet score, procenter og gennemsnit
- `Votes` — hver vælgerrække med `voter_id`, `voter_name`, `member_title`, `delegate`, `vote_weight`, `created_at`, `updated_at`, `cast_at`, `none_of_the_above`, `reason`, `reason_format` og én kolonne pr. mulighed (`cast_at` er tom for personer, der blev inviteret til at stemme, men ikke har afgivet en stemme; identificerende tidsstempler og stemmevægte udelades i anonyme afstemninger)

**Eksporter resultater (CSV)** downloader de samme tre sektioner (`poll`, `poll_options`, `votes`) i en enkelt `.csv`-fil.

Ved Single Transferable Vote (STV)-valg kan du også vælge **Eksport af stemmesedler (BLT)** i afstemningens handlingsmenu for at downloade stemmeseddelmønstre i OpenSTV `.blt`-format til uafhængig kontrol.

<!-- translation-section: print-thread-to-pdf -->

## Print tråd til PDF

Åbn trådens handlingsmenu, og vælg **Print** for at gemme en enkelt tråd til dit arkiv. Loomio genererer en HTML-side med trådens kommentarer, afstemninger, stemmer, konklusioner og formatering. Brug din browsers printfunktion til at printe siden eller gemme den som PDF, eller kopiér indholdet til et andet dokument.

![Handlingen Print for diskussionen om returflasker](discussion_print_discussion.png#width-90)

<!-- translation-section: import-your-group-data-on-another-loomio-server -->

## Importer dine gruppedata på en anden Loomio-server

Dette afsnit er til administratorer, der driver en Loomio-server, de selv hoster. Se opsætningsvejledningen i [Loomios repository](https://github.com/loomio/loomio).

1. Kopiér `.json`-filen til containerens `import`-mappe:

```sh
scp your-group-data.json username@some-domain.org:loomio-deploy/import
```

2. Åbn Rails-konsollen i den kørende container:

```sh
docker exec -ti loomio-app rails console
```

3. Kør importtjenesten:

```ruby
GroupExportService.import('/import/your-group-data.json')
```
