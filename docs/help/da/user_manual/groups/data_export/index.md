---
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
  introduction: 5291a9ff60e1cb14
  export-data: 873a74edf4d9df00
  export-group-data-as-csv: b5b8a0b951f2a742
  export-group-data-as-html: a4104b3490fa096e
  export-group-data-as-json: c0cbec9f8807d74b
  import-your-group-data-on-another-loomio-server: dbae82ae2457e9d7
  export-members-as-csv: 259a43728a484f59
  export-polls-as-csv: c778b2c4f2c11405
  export-group-data-as-xlsx: 30d82c066a8f0ccd
  what-group-exports-exclude: 2ca9991566e3139b
  export-individual-poll: d277d023ead4abae
title: Dataeksport
title_source: 29049648f87b87f5
title_generated: 9db6eab3357d8078
source_revision: 5e8f23aec8033885137faf1f5e07a260b1dacce4
source_file: docs/help/en/user_manual/groups/data_export/index.md
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-22'
---

<!-- translation-section: introduction -->

# Sikkerhedskopiering eller eksport af gruppedata

<!-- seo-description: Eksporter Loomio-gruppemedlemmer, afstemninger, komplette XLSX- og CSV-arkiver, HTML-arkiver, JSON-sikkerhedskopier og resultater fra enkelte afstemninger. -->

Med eksport af gruppedata kan du:

- Gennemgå din gruppes medlemsliste, roller, titler, delegeretstatus og stemmevægte i et regneark.
- Eksportere en beslutningsoversigt over alle afstemninger og konklusioner på tværs af din gruppe og undergrupper.
- Arkivere eller analysere din gruppes tråde, kommentarer, afstemninger og stemmer som en XLSX-projektmappe, separate CSV-tabeller eller et HTML-arkiv.
- Eksportere resultater fra en enkelt afstemning som XLSX, CSV eller BLT.
- [Printe eller gemme en tråd som PDF eller Markdown](/en/user_manual/discussions/using_discussions#print) til dit arkiv.
- Flytte din gruppe, herunder dens brugere, tråde, afstemninger og filer, til en anden Loomio-server.

Du kan bruge denne funktion til at flytte fra Loomios hostede tjeneste til en [server, du selv hoster](https://github.com/loomio/loomio). Hvis du driver din egen server og vil flytte til Loomios administrerede hosting i USA, EU eller Australien, kan du [kontakte os](/contact).

[Kontakt os](/contact), hvis du vil flytte en gruppe fra loomio.com til en regional tjeneste (loomio.eu for Europa eller loomio.nz for Australien og New Zealand).

<!-- translation-section: export-data -->

## Eksporter gruppedata

Kun en gruppeadmin kan eksportere gruppedata. Åbn **Indstillinger** på gruppesiden, og vælg **Eksporter gruppedata**.

![Siden Eksporter gruppedata med downloadmuligheder for CSV, XLSX, HTML og JSON](group_export_group_data.png)

Loomio forbereder gruppeeksporter i baggrunden og sender dig et downloadlink via e-mail, når filen er klar. Links er aktive i en uge.

| Format | Output | Bedst til |
| --- | --- | --- |
| **Medlemmer (CSV)** | Enkelt `.csv`-fil | Gennemgang af medlemmer, roller, titler, delegerede og stemmevægte før en afstemning eller generalforsamling |
| **Afstemninger (CSV)** | Enkelt `.csv`-fil | Gennemgang af en beslutningsoversigt over afstemninger, deltagertal, indstillinger og konklusioner |
| **Alle gruppedata (XLSX)** | Enkelt `.xlsx`-projektmappe (7 faner) | Åbning af alle gruppetabeller i LibreOffice, Google Sheets, Numbers eller Excel uden udpakning |
| **Alle gruppedata (CSV zip)** | `.zip` med én `.csv` pr. tabel | Analyse af hele gruppehistorikken i scripts eller regneark uden begrænsning på cellelængde |
| **HTML (zip)** | `.zip` med forbundne `.html`-sider | Gennemsyn af din gruppe, undergrupper, tråde, afstemninger og medlemmer offline i en webbrowser eller udskrivning af sider |
| **JSON** | Enkelt `.json`-fil | Flytning af din gruppe til en Loomio-server, du selv hoster, eller en fuld sikkerhedskopi |

<!-- translation-section: export-members-as-csv -->

### Eksporter medlemmer som CSV

Vælg **Eksporter medlemmer som CSV** for at generere en enkelt `.csv`-fil med alle aktive medlemskaber i gruppen og eventuelle inkluderede undergrupper, med én medlemsrække pr. gruppe. Når filen er klar, sender Loomio dig et downloadlink via e-mail, som er gyldigt i en uge.

Inkluderede kolonner:

- `Group ID` og `Group name`
- `User ID`, `User name` og `User email`
- `Admin` og `Moderator`
- `Title`
- `Delegate`
- `Vote weight`
- `Created at` og `Accepted at`

Dette er nyttigt, når du forbereder et valg eller en [vægtet afstemning](/en/user_manual/polls/weighted_voting) og vil kontrollere alles delegeretstatus, rolle og stemmevægt i et regneark, før du åbner afstemningen.

<!-- translation-section: export-polls-as-csv -->

### Eksporter afstemninger som CSV

Vælg **Eksporter afstemninger som CSV** for at generere en enkelt `.csv`-beslutningsoversigt, der dækker alle eksporterbare afstemninger på tværs af gruppen og eventuelle inkluderede undergrupper. Når filen er klar, sender Loomio dig et downloadlink via e-mail, som er gyldigt i en uge.

Inkluderede kolonner:

- `ID`, `Key`, `Group ID`, `Group name` og `Topic ID`
- `Title`, `Poll type`, `Author ID` og `Author name`
- `Opened at`, `Closing at` og `Closed at`
- `Vote count cast` og `Vote count eligible`
- `Weighted voting`, `Anonymous` og `Hide results`
- `Outcome statement` og `Poll URL`

Hvis en afstemning skjuler resultater, indtil afstemningen lukker, og stadig er åben, efterlades `Outcome statement` tom, indtil afstemningen lukker. Åbne anonyme afstemninger udelades, indtil de lukker.

<!-- translation-section: export-group-data-as-xlsx -->

### Eksporter alle gruppedata som XLSX

Vælg **Eksporter alle gruppedata som XLSX** for at generere en enkelt `.xlsx`-regnearksprojektmappe i baggrunden. Når filen er klar, sender Loomio dig et downloadlink via e-mail, som er gyldigt i en uge.

Projektmappen indeholder syv faner (`Groups`, `Memberships`, `Discussions`, `Comments`, `Polls`, `Stances` og `Outcomes`) med de samme kolonner som CSV zip-eksporten, fastfrosne fede overskriftsrækker og tekstceller skrevet sikkert, så brugertekst aldrig evalueres som en formel. Da XLSX-formatet begrænser enkelte celler til 32.767 tegn, afkortes meget lange indlæg i `.xlsx`; brug CSV zip- eller JSON-eksporten, når du har brug for den fulde, uafkortede tekst.

<!-- translation-section: export-group-data-as-csv -->

### Eksporter alle gruppedata som CSV (zip)

Vælg **Eksporter alle gruppedata som CSV (zip)** for at forberede en eksport i baggrunden. Når den er færdig, sender Loomio dig et link via e-mail (gyldigt i en uge) til at downloade et `.zip`-arkiv med én separat `.csv`-fil for hver tabel:

- `groups.csv` — gruppen og inkluderede undergrupper (`ID`, `Key`, `Name`, `Description`, `Created at`)
- `memberships.csv` — aktive medlemskaber på tværs af inkluderede grupper med de samme kolonner som **Eksporter medlemmer som CSV**
- `discussions.csv` — bevarede diskussionstråde (`ID`, `Group ID`, `Group name`, `Topic ID`, `Author ID`, `Author name`, `Title`, `Description`, `Created at`); enkeltstående afstemninger vises i `polls.csv` i stedet for her
- `comments.csv` — bevarede kommentarer (`ID`, `Group ID`, `Topic ID`, `Author ID`, `Author name`, `Title`, `Body`, `Created at`)
- `polls.csv` — eksporterbare afstemninger (`ID`, `Key`, `Group ID`, `Group name`, `Topic ID`, `Author ID`, `Author name`, `Title`, `Details`, `Poll type`, `Weighted voting`, `Anonymous`, `Hide results`, `Vote count cast`, `Vote count eligible`, `Opened at`, `Closing at`, `Closed at`, `Created at`)
- `stances.csv` — individuelle stemmer (`ID`, `Poll ID`, `Participant ID`, `Author name`, `Weight`, `Reason`, `Latest`, `Cast at`, `Created at`, `Updated at`)
- `outcomes.csv` — registrerede afstemningskonklusioner (`ID`, `Poll ID`, `Author ID`, `Statement`, `Created at`, `Updated at`)

`Topic ID` forbinder rækker, der tilhører den samme tråd på tværs af `discussions.csv`, `polls.csv` og `comments.csv`. Da hver tabel ligger i sin egen CSV-fil med en enkelt overskriftsrække, kan du åbne enhver fil direkte i LibreOffice, Google Sheets, Numbers, Excel eller et datascript og sortere eller filtrere den uden manuel oprydning.

<!-- translation-section: export-group-data-as-html -->

### Eksporter gruppearkiv som HTML (zip)

Vælg **Eksporter gruppedata som HTML** for at generere et offline HTML-arkiv over din gruppe i baggrunden, som du kan gennemse i din browser. Når det er klar, sender Loomio dig et downloadlink via e-mail, som er gyldigt i en uge.

Pak downloadfilen ud, og åbn `index.html` i en hvilken som helst webbrowser. Arkivet afspejler din gruppes layout med forbundne sider for:

- Hovedgruppen og hver inkluderet undergruppe med faner og live-filtrering for **Tråde**, **Afstemninger**, **Medlemmer** og **Undergrupper**
- Hver bevaret diskussionstråd (`threads/`), inklusive dens fulde, ikke-opdelte aktivitetsstrøm, kommentarer, indlejrede afstemningsresultater og links til hver afstemning
- Hver eksporterbar afstemning (`polls/`), der viser afstemningsregler, resultater, konklusioner, individuelle stemmer og begrundelser (for ikke-anonyme afstemninger) samt kommentarer på enkeltstående afstemninger

Siderne i arkivet bruger det samme udskriftsvenlige layout, som du får, når du vælger **Print** på en tråd eller afstemning i Loomio. Medlemmernes e-mailadresser udelades fra medlemsoversigten.

<!-- translation-section: export-group-data-as-json -->

### Eksporter gruppedata som JSON

Brug JSON til at tage en fuld sikkerhedskopi eller flytte dine gruppedata til en Loomio-server, du selv hoster. Loomio opbygger eksporten i baggrunden og sender dig et downloadlink via e-mail, som er gyldigt i en uge.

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

For at eksportere detaljerede resultater og hver enkelt stemme for en afstemning skal du åbne afstemningens handlingsmenu (`...`) og vælge **Print**, **Eksporter resultater (XLSX)** eller **Eksporter resultater (CSV)**. Alle, der kan se afstemningen, kan udskrive den, og alle, der kan se den, kan eksportere XLSX eller CSV, når resultaterne er tilgængelige; afstemninger, der er indstillet til at skjule resultater, indtil afstemningen er lukket, skjuler resultater og stemmer indtil lukning.

**Eksporter resultater (XLSX)** downloader straks en enkelt `.xlsx`-projektmappe med tre overskuelige faner:

- `Poll` — nøgle-værdi-oversigt over afstemningsmetadata, deltagertal, gruppe- og trådkontekst, konklusion og URL
- `Options` — hver muligheds placering, antal stemmer, uvægtet score, vægtet score, procenter og gennemsnit
- `Votes` — hver vælgerrække med `voter_id`, `voter_name`, `member_title`, `delegate`, `vote_weight`, `created_at`, `updated_at`, `cast_at`, `none_of_the_above`, `reason`, `reason_format` og én kolonne pr. afstemningsmulighed (`cast_at` er tom for personer, der er inviteret til at stemme, men ikke har afgivet en stemme; identificerende tidsstempler og stemmevægte udelades i anonyme afstemninger)

**Eksporter resultater (CSV)** downloader de samme tre sektioner (`poll`, `poll_options`, `votes`) i en enkelt `.csv`-fil.

Ved Single Transferable Vote (STV)-valg kan du også vælge **Eksport af stemmesedler (BLT)** i afstemningens handlingsmenu for at downloade stemmeseddelmønstre i OpenSTV `.blt`-format til uafhængig verificering.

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
