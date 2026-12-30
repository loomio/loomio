---
sections:
  introduction: 812c7e397f7970b1
  export-data: 7e81f4bf0050bfbf
  export-group-data-as-csv: 4a803b2e44f0007b
  export-group-data-as-html: 03bbf2a09c22367a
  export-group-data-as-json: a08f1e1a5edff744
  import-your-group-data-on-another-loomio-server: 33d49c6c25be163b
  export-members-as-csv: b1e513c5000db570
  export-polls-as-csv: 2932610806bf37f7
  export-group-data-as-xlsx: '092b5c47c4f66482'
  what-group-exports-exclude: d63c9e2cd2a4d129
  export-individual-poll: c56bc28372511dab
generated:
  introduction: e5be06fbc7087fbf
  export-data: '036913597c4e0f5b'
  export-group-data-as-csv: af4e12ea7209ede3
  export-group-data-as-html: 90a68c8f9957cd2e
  export-group-data-as-json: 43438d81fb973792
  import-your-group-data-on-another-loomio-server: 98aa7ccbb7db0690
  export-members-as-csv: f76670ac0dd42740
  export-polls-as-csv: f02ef6cd78136ecf
  export-group-data-as-xlsx: 7febcf73afc19c09
  what-group-exports-exclude: 66aacdb2dc59ffa2
  export-individual-poll: cfe50101e11c54f3
title: Dataeksport
title_source: 29049648f87b87f5
title_generated: 9db6eab3357d8078
source_revision: 91c24b9851f6fb6c8fa8c97c0aadb950becc05ca
source_file: docs/help/en/user_manual/groups/data_export/index.md
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-30'
---

<!-- translation-section: introduction -->

# Sikkerhetskopiering eller eksport av gruppedata

<!-- seo-description: Eksporter gruppemedlemmer, avstemninger, fullstendige XLSX- og CSV-arkiver, HTML-arkiver, JSON-sikkerhetskopier og resultat fra enkeltavstemninger i Loomio. -->

Med eksport av gruppedata kan du:

- Kontrollere gruppens medlemsliste, roller, titler, delegatstatus og stemmevekter i et regneark.
- Eksportere en beslutningsoversikt over alle avstemninger og konklusjoner i gruppen og undergruppene dine.
- Arkivere eller analysere gruppens tråder, kommentarer, avstemninger og stemmer som en XLSX-arbeidsbok, separate CSV-tabeller eller et HTML-arkiv.
- Eksportere resultat fra en enkelt avstemning som XLSX, CSV eller BLT.
- [Skrive ut eller lagre en tråd som PDF eller Markdown](/en/user_manual/discussions/using_discussions#print) til arkivet ditt.
- Flytte gruppen din, inkludert brukere, tråder, avstemninger og filer, til en annen Loomio-server.

Du kan bruke denne funksjonen til å flytte mellom **loomio.com** (Loomios primære driftede tjeneste, driftet i Tyskland i EU), en dedikert [Private Loomio](/private-host/)-instans i regionen du velger, eller din egen [egendriftede server](https://github.com/loomio/loomio).

Hvis du driver en egendriftet server og vil flytte til Loomios driftede tjeneste, eller hvis organisasjonen din trenger en dedikert Private Loomio-instans eller drift for offentlig sektor i New Zealand på `loomio.nz`, kan du [kontakte oss](/contact).

<!-- translation-section: export-data -->

## Eksporter gruppedata

Bare en gruppeadmin kan eksportere gruppedata. Åpne **Innstillinger** på gruppesiden og velg **Eksporter gruppedata**.

![Siden Eksporter gruppedata som viser nedlastingsalternativer for CSV, XLSX, HTML og JSON](group_export_group_data.png)

Loomio klargjør gruppeeksporter i bakgrunnen og sender deg en nedlastingslenke på e-post når filen er klar. Lenkene er aktive i én uke.

| Format | Utdata | Best for |
| --- | --- | --- |
| **Medlemmer (CSV)** | Enkel `.csv`-fil | Kontrollere medlemmer, roller, titler, delegater og stemmevekter før en avstemning eller et årsmøte |
| **Avstemninger (CSV)** | Enkel `.csv`-fil | Gjennomgå en beslutningsoversikt over avstemninger, deltakertall, innstillinger og konklusjoner |
| **Alle gruppedata (XLSX)** | Enkel `.xlsx`-arbeidsbok (7 faner) | Åpne alle gruppetabeller i LibreOffice, Google Sheets, Numbers eller Excel uten å pakke ut |
| **Alle gruppedata (CSV zip)** | `.zip` med én `.csv` per tabell | Analysere hele gruppehistorikken i skript eller regneark uten begrensning på cellelengde |
| **HTML** | Enkel `.html`-fil | Lagre et lesbart nettleserarkiv over gruppens diskusjoner og avstemninger |
| **JSON** | Enkel `.json`-fil | Flytte gruppen din til en Loomio-server du drifter selv, eller ta en fullstendig sikkerhetskopi |

<!-- translation-section: export-members-as-csv -->

### Eksporter medlemmer som CSV

Velg **Eksporter medlemmer som CSV** for å generere en enkel `.csv`-fil som viser alle aktive medlemskap i gruppen og eventuelle inkluderte undergrupper, med én medlemsrad per gruppe. Når filen er klar, sender Loomio deg en nedlastingslenke på e-post som er gyldig i én uke.

Inkluderte kolonner:

- `Group ID` og `Group name`
- `User ID`, `User name` og `User email`
- `Admin` og `Moderator`
- `Title`
- `Delegate`
- `Vote weight`
- `Created at` og `Accepted at`

Dette er nyttig når du forbereder et valg eller en [vektet avstemning](/en/user_manual/polls/weighted_voting) og vil kontrollere alles delegatstatus, rolle og stemmevekt i et regneark før du åpner avstemningen.

<!-- translation-section: export-polls-as-csv -->

### Eksporter avstemninger som CSV

Velg **Eksporter avstemninger som CSV** for å generere en enkel `.csv`-beslutningsoversikt som dekker alle eksporterbare avstemninger i gruppen og eventuelle inkluderte undergrupper. Når filen er klar, sender Loomio deg en nedlastingslenke på e-post som er gyldig i én uke.

Inkluderte kolonner:

- `ID`, `Key`, `Group ID`, `Group name` og `Topic ID`
- `Title`, `Poll type`, `Author ID` og `Author name`
- `Opened at`, `Closing at` og `Closed at`
- `Vote count cast` og `Vote count eligible`
- `Weighted voting`, `Anonymous` og `Hide results`
- `Outcome statement` og `Poll URL`

Hvis en avstemning skjuler resultatet til avstemningen lukkes og fortsatt er åpen, står `Outcome statement` tomt til avstemningen er lukket. Åpne anonyme avstemninger utelates til de er lukket.

<!-- translation-section: export-group-data-as-xlsx -->

### Eksporter alle gruppedata som XLSX

Velg **Eksporter alle gruppedata som XLSX** for å generere en enkel `.xlsx`-arbeidsbok i bakgrunnen. Når filen er klar, sender Loomio deg en nedlastingslenke på e-post som er gyldig i én uke.

Arbeidsboken inneholder sju faner (`Groups`, `Memberships`, `Discussions`, `Comments`, `Polls`, `Stances` og `Outcomes`) med de samme kolonnene som i CSV zip-eksporten, frosne overskriftsrader i fet skrift og tekstceller som skrives sikkert slik at brukertekst aldri tolkes som en formel. Fordi XLSX-formatet begrenser enkeltceller til 32 767 tegn, blir svært lange innlegg avkortet i `.xlsx`; bruk CSV zip- eller JSON-eksporten når du trenger fullstendig, uavkortet tekst.

<!-- translation-section: export-group-data-as-csv -->

### Eksporter alle gruppedata som CSV (zip)

Velg **Eksporter alle gruppedata som CSV (zip)** for å klargjøre en eksport i bakgrunnen. Når den er ferdig, sender Loomio deg en lenke på e-post (gyldig i én uke) for å laste ned et `.zip`-arkiv som inneholder én separat `.csv`-fil for hver tabell:

- `groups.csv` — gruppen og inkluderte undergrupper (`ID`, `Key`, `Name`, `Description`, `Created at`)
- `memberships.csv` — aktive medlemskap på tvers av inkluderte grupper, med de samme kolonnene som i **Eksporter medlemmer som CSV**
- `discussions.csv` — beholdte diskusjonstråder (`ID`, `Group ID`, `Group name`, `Topic ID`, `Author ID`, `Author name`, `Title`, `Description`, `Created at`); frittstående avstemninger vises i `polls.csv` i stedet for her
- `comments.csv` — beholdte kommentarer (`ID`, `Group ID`, `Topic ID`, `Author ID`, `Author name`, `Title`, `Body`, `Created at`)
- `polls.csv` — eksporterbare avstemninger (`ID`, `Key`, `Group ID`, `Group name`, `Topic ID`, `Author ID`, `Author name`, `Title`, `Details`, `Poll type`, `Weighted voting`, `Anonymous`, `Hide results`, `Vote count cast`, `Vote count eligible`, `Opened at`, `Closing at`, `Closed at`, `Created at`)
- `stances.csv` — enkeltstemmer (`ID`, `Poll ID`, `Participant ID`, `Author name`, `Weight`, `Reason`, `Latest`, `Cast at`, `Created at`, `Updated at`)
- `outcomes.csv` — registrerte konklusjoner for avstemninger (`ID`, `Poll ID`, `Author ID`, `Statement`, `Created at`, `Updated at`)

`Topic ID` kobler sammen rader som tilhører samme tråd på tvers av `discussions.csv`, `polls.csv` og `comments.csv`. Fordi hver tabell ligger i sin egen CSV-fil med én enkelt overskriftsrad, kan du åpne hvilken som helst fil direkte i LibreOffice, Google Sheets, Numbers, Excel eller et dataskript og sortere eller filtrere den uten manuell opprydding.

<!-- translation-section: export-group-data-as-html -->

### Eksporter gruppedata som HTML

Velg **Eksporter gruppedata som HTML** for å generere et enkelt, lesbart HTML-arkiv i bakgrunnen. Når filen er klar, sender Loomio deg en nedlastingslenke på e-post som er gyldig i én uke. Du kan åpne filen uten nettforbindelse i hvilken som helst nettleser.

<!-- translation-section: export-group-data-as-json -->

### Eksporter gruppedata som JSON

Bruk JSON for å ta en fullstendig sikkerhetskopi eller flytte gruppedataene dine til en Loomio-server du drifter selv. Loomio bygger eksporten i bakgrunnen og sender deg en nedlastingslenke på e-post som er gyldig i én uke.

JSON-eksporten inkluderer:

- Gruppen, medlemmene og medlemsforespørslene
- Tråder, kommentarer, reaksjoner, tagger, maler, varsler og tilknyttede oppføringer fra inkluderte grupper
- Avstemninger, alternativer, stemmer og konklusjoner; en anonym avstemning inkluderes først etter at den er lukket
- Undergrupper du er medlem av
- Undergrupper med innstillingen Åpen, Lukket eller Synlig for hovedgruppen når du eksporterer hovedgruppen deres som hovedgruppeadmin, selv om du ikke er medlem av disse undergruppene
- Referanser til filer og bilder som er vedlagt det inkluderte innholdet

<!-- translation-section: what-group-exports-exclude -->

### Hva gruppeeksporter utelater

For å beskytte medlemmenes personvern og avstemningenes integritet inkluderer ikke gruppeeksporter (CSV, XLSX, HTML og JSON):

- Hemmelige undergrupper du ikke er medlem av, inkludert medlemskapene og innholdet deres
- Undergrupper eller oppføringer som er slettet eller venter på sletting
- Anonyme avstemninger som ikke er lukket
- Stemmer eller konklusjoner fra åpne avstemninger som er satt opp til å skjule resultatet til avstemningen er lukket (i CSV-, XLSX- og HTML-eksporter)
- Sladdede begrunnelser for stemmer
- Direktetråder og avstemninger som ikke tilhører gruppen

<!-- translation-section: export-individual-poll -->

## Eksporter en enkelt avstemning

For å eksportere detaljerte resultat og hver enkelt stemme for én avstemning åpner du handlingsmenyen for avstemningen (`...`) og velger **Eksporter resultat (XLSX)** eller **Eksporter resultat (CSV)**. Alle som kan se avstemningen, kan eksportere den så snart resultatet er tilgjengelig; avstemninger som er satt opp til å skjule resultatet til avstemningen er lukket, kan bare eksporteres etter at de er lukket.

**Eksporter resultat (XLSX)** laster umiddelbart ned en enkel `.xlsx`-arbeidsbok med tre ryddige faner:

- `Poll` — nøkkel-verdi-sammendrag av metadata for avstemningen, deltakertall, gruppe- og trådkontekst, konklusjon og URL
- `Options` — hvert alternativs rangering, antall stemmer, uvektet poengsum, vektet poengsum, prosenter og gjennomsnitt
- `Votes` — én rad per velger med `voter_id`, `voter_name`, `member_title`, `delegate`, `vote_weight`, `created_at`, `updated_at`, `cast_at`, `none_of_the_above`, `reason`, `reason_format` og én kolonne per alternativ i avstemningen (`cast_at` er tom for personer som ble invitert til å stemme, men som ikke har avgitt stemme; identifiserende tidsstempler og stemmevekter utelates i anonyme avstemninger)

**Eksporter resultat (CSV)** laster ned de samme tre delene (`poll`, `poll_options`, `votes`) i en enkel `.csv`-fil.

For valg med preferansevalg / Single Transferable Vote (STV) kan du også velge **Eksporter stemmesedler (BLT)** fra handlingsmenyen for avstemningen for å laste ned stemmeseddelmønstre i OpenSTV `.blt`-format for uavhengig kontroll.

<!-- translation-section: import-your-group-data-on-another-loomio-server -->

## Importer gruppedataene dine på en annen Loomio-server

Denne delen er for administratorer som driver en egen Loomio-server. Se [Loomio-kodelageret](https://github.com/loomio/loomio) for oppsettsinstruksjoner.

1. Kopier `.json`-filen til containerens `import`-mappe:

```sh
scp your-group-data.json username@some-domain.org:loomio-deploy/import
```

2. Åpne Rails-konsollen i containeren som kjører:

```sh
docker exec -ti loomio-app rails console
```

3. Kjør importtjenesten:

```ruby
GroupExportService.import('/import/your-group-data.json')
```
