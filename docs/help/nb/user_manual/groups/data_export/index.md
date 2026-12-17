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
  introduction: ac1f7cf87385d83c
  export-data: b4a1056fe5bcd15d
  export-group-data-as-csv: 6f40a56e9c88ec01
  export-group-data-as-html: b9d36f48f0e231a3
  export-group-data-as-json: 5bb5f8e7ba97becb
  print-thread-to-pdf: 16d70e1a7e88d04d
  import-your-group-data-on-another-loomio-server: 98aa7ccbb7db0690
  export-members-as-csv: 705db07322d50bac
  export-polls-as-csv: 69de9d450524b001
  export-group-data-as-xlsx: cca395416d2404c5
  what-group-exports-exclude: 54ac5f6ef2968855
  export-individual-poll: 920b76e57b4baa44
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

# Sikkerhetskopiering eller eksport av gruppedata

<!-- seo-description: Eksporter Loomio-gruppemedlemmer, avstemninger, komplette XLSX- og CSV-arkiver, HTML-arkiver, JSON-sikkerhetskopier og resultat fra enkeltavstemninger. -->

Med eksport av gruppedata kan du:

- Kontrollere gruppens medlemsliste, roller, titler, delegatstatus og stemmevekter i et regneark.
- Eksportere et beslutningsregister over alle avstemninger og konklusjoner på tvers av gruppen og undergruppene dine.
- Arkivere eller analysere gruppens tråder, kommentarer, avstemninger og stemmer som en XLSX-arbeidsbok, separate CSV-tabeller eller et HTML-arkiv.
- Eksportere resultat fra en enkelt avstemning som XLSX, CSV eller BLT.
- [Skrive ut eller lagre en tråd eller avstemning som PDF til arkivet ditt.](#print-thread-to-pdf)
- Flytte gruppen din, inkludert brukere, tråder, avstemninger og filer, til en annen Loomio-server.

Du kan bruke denne funksjonen til å flytte fra Loomios driftede tjeneste til en [egen server](https://github.com/loomio/loomio). Hvis du driver din egen server og vil flytte til Loomios driftede tjeneste i USA, EU eller Australia, kan du [kontakte oss](/contact).

[Kontakt oss](/contact) hvis du vil overføre en gruppe fra loomio.com til en regional tjeneste (loomio.eu for Europa eller loomio.nz for Australia og New Zealand).

<!-- translation-section: export-data -->

## Eksporter gruppedata

Bare en gruppeadmin kan eksportere gruppedata. Åpne **Innstillinger** på gruppesiden og velg **Eksporter gruppedata**.

![Handlingen Eksporter gruppedata på innstillingssiden til Oatmilk Cooperative](group_export_group_data.png)

Loomio klargjør gruppeeksporter i bakgrunnen og sender deg en nedlastingslenke på e-post når filen er klar. Lenkene er aktive i én uke.

| Format | Utdata | Best egnet for |
| --- | --- | --- |
| **Medlemmer (CSV)** | Én `.csv`-fil | Å kontrollere medlemmer, roller, titler, delegater og stemmevekter før en avstemning eller et årsmøte |
| **Avstemninger (CSV)** | Én `.csv`-fil | Å gå gjennom et beslutningsregister over avstemninger, deltakertall, innstillinger og konklusjoner |
| **Alle gruppedata (XLSX)** | Én `.xlsx`-arbeidsbok (7 faner) | Å åpne alle gruppetabeller i LibreOffice, Google Sheets, Numbers eller Excel uten å pakke ut filer |
| **Alle gruppedata (CSV zip)** | `.zip` med én `.csv` per tabell | Å analysere hele gruppehistorikken i skript eller regneark uten begrensning på cellelengde |
| **HTML** | Én `.html`-fil | Å lagre et lesbart nettleserarkiv over gruppens diskusjoner og avstemninger |
| **JSON** | Én `.json`-fil | Å flytte gruppen til en Loomio-server du drifter selv, eller ta en komplett sikkerhetskopi |

<!-- translation-section: export-members-as-csv -->

### Eksporter medlemmer som CSV

Velg **Eksporter medlemmer som CSV** for å generere én `.csv`-fil med oversikt over alle aktive medlemskap i gruppen og eventuelle inkluderte undergrupper, med én medlemsrad per gruppe. Når filen er klar, sender Loomio deg en nedlastingslenke på e-post som er gyldig i én uke.

Inkluderte kolonner:

- `Group ID` og `Group name`
- `User ID`, `User name` og `User email`
- `Admin` og `Moderator`
- `Title`
- `Delegate`
- `Vote weight`
- `Created at` og `Accepted at`

Dette er nyttig når du forbereder et valg eller en [vektet avstemning](/en/user_manual/polls/weighted_voting) og vil bekrefte alles delegatstatus, rolle og stemmevekt i et regneark før du åpner avstemningen.

<!-- translation-section: export-polls-as-csv -->

### Eksporter avstemninger som CSV

Velg **Eksporter avstemninger som CSV** for å generere én `.csv`-fil som beslutningsregister for alle eksporterbare avstemninger på tvers av gruppen og eventuelle inkluderte undergrupper. Når filen er klar, sender Loomio deg en nedlastingslenke på e-post som er gyldig i én uke.

Inkluderte kolonner:

- `ID`, `Key`, `Group ID`, `Group name` og `Topic ID`
- `Title`, `Poll type`, `Author ID` og `Author name`
- `Opened at`, `Closing at` og `Closed at`
- `Vote count cast` og `Vote count eligible`
- `Weighted voting`, `Anonymous` og `Hide results`
- `Outcome statement` og `Poll URL`

Hvis en avstemning skjuler resultat til avstemningen lukkes og den fortsatt er åpen, står `Outcome statement` tom til avstemningen lukkes. Åpne anonyme avstemninger utelates til de lukkes.

<!-- translation-section: export-group-data-as-xlsx -->

### Eksporter alle gruppedata som XLSX

Velg **Eksporter alle gruppedata som XLSX** for å generere én `.xlsx`-arbeidsbok i bakgrunnen. Når filen er klar, sender Loomio deg en nedlastingslenke på e-post som er gyldig i én uke.

Arbeidsboken inneholder sju faner (`Groups`, `Memberships`, `Discussions`, `Comments`, `Polls`, `Stances` og `Outcomes`) med de samme kolonnene som CSV zip-eksporten, låste overskriftsrader i fet skrift og tekstceller som skrives sikkert slik at brukertekst aldri tolkes som en formel. Fordi XLSX-formatet begrenser enkeltceller til 32 767 tegn, blir svært lange innlegg avkortet i `.xlsx`; bruk CSV zip- eller JSON-eksporten når du trenger fullstendig, uavkortet tekst.

<!-- translation-section: export-group-data-as-csv -->

### Eksporter alle gruppedata som CSV (zip)

Velg **Eksporter alle gruppedata som CSV (zip)** for å klargjøre en eksport i bakgrunnen. Når den er ferdig, sender Loomio deg en lenke på e-post (gyldig i én uke) for å laste ned et `.zip`-arkiv med én separat `.csv`-fil for hver tabell:

- `groups.csv` — gruppen og inkluderte undergrupper (`ID`, `Key`, `Name`, `Description`, `Created at`)
- `memberships.csv` — aktive medlemskap på tvers av inkluderte grupper, med de samme kolonnene som **Eksporter medlemmer som CSV**
- `discussions.csv` — bevarte diskusjonstråder (`ID`, `Group ID`, `Group name`, `Topic ID`, `Author ID`, `Author name`, `Title`, `Description`, `Created at`); frittstående avstemninger vises i `polls.csv` i stedet for her
- `comments.csv` — bevarte kommentarer (`ID`, `Group ID`, `Topic ID`, `Author ID`, `Author name`, `Title`, `Body`, `Created at`)
- `polls.csv` — eksporterbare avstemninger (`ID`, `Key`, `Group ID`, `Group name`, `Topic ID`, `Author ID`, `Author name`, `Title`, `Details`, `Poll type`, `Weighted voting`, `Anonymous`, `Hide results`, `Vote count cast`, `Vote count eligible`, `Opened at`, `Closing at`, `Closed at`, `Created at`)
- `stances.csv` — enkeltstemmer (`ID`, `Poll ID`, `Participant ID`, `Author name`, `Weight`, `Reason`, `Latest`, `Cast at`, `Created at`, `Updated at`)
- `outcomes.csv` — registrerte konklusjoner for avstemninger (`ID`, `Poll ID`, `Author ID`, `Statement`, `Created at`, `Updated at`)

`Topic ID` kobler rader som tilhører samme tråd på tvers av `discussions.csv`, `polls.csv` og `comments.csv`. Fordi hver tabell ligger i sin egen CSV-fil med én overskriftsrad, kan du åpne hvilken som helst fil direkte i LibreOffice, Google Sheets, Numbers, Excel eller et dataskript og sortere eller filtrere den uten manuell opprydding.

<!-- translation-section: export-group-data-as-html -->

### Eksporter gruppedata som HTML

Velg **Eksporter gruppedata som HTML** for å generere ett lesbart HTML-arkiv i bakgrunnen. Når filen er klar, sender Loomio deg en nedlastingslenke på e-post som er gyldig i én uke. Du kan åpne filen frakoblet i hvilken som helst nettleser.

<!-- translation-section: export-group-data-as-json -->

### Eksporter gruppedata som JSON

Bruk JSON for å ta en komplett sikkerhetskopi eller flytte gruppedataene dine til en Loomio-server du drifter selv. Loomio bygger eksporten i bakgrunnen og sender deg en nedlastingslenke på e-post som er gyldig i én uke.

JSON-eksporten inkluderer:

- Gruppen, medlemmene og medlemsforespørslene
- Tråder, kommentarer, reaksjoner, tagger, maler, varsler og tilknyttede oppføringer fra inkluderte grupper
- Avstemninger, alternativer, stemmer og konklusjoner; en anonym avstemning inkluderes først etter at den er lukket
- Undergrupper du er medlem av
- Undergrupper med innstillingen Åpen, Lukket eller Synlig for hovedgruppen når du eksporterer hovedgruppen deres som hovedgruppeadmin, selv om du ikke er medlem av disse undergruppene
- Referanser til filer og bilder som er vedlagt det inkluderte innholdet

<!-- translation-section: what-group-exports-exclude -->

### Hva gruppeeksporter utelater

For å beskytte medlemmenes personvern og integriteten i avstemninger inkluderer ikke gruppeeksporter (CSV, XLSX, HTML og JSON):

- Hemmelige undergrupper du ikke er medlem av, inkludert medlemskapene og innholdet deres
- Undergrupper eller oppføringer som er slettet eller venter på sletting
- Anonyme avstemninger som ikke er lukket
- Stemmer eller konklusjoner fra åpne avstemninger som er satt opp til å skjule resultat til avstemningen lukkes (i CSV-, XLSX- og HTML-eksporter)
- Sladdede begrunnelser for stemmer
- Direktetråder og avstemninger som ikke tilhører gruppen

<!-- translation-section: export-individual-poll -->

## Eksporter en enkelt avstemning

For å eksportere detaljerte resultat og hver enkelt stemme for én avstemning åpner du handlingsmenyen til avstemningen (`...`) og velger **Eksporter resultat (XLSX)** eller **Eksporter resultat (CSV)**. Alle som kan se avstemningen, kan eksportere den så snart resultatene er tilgjengelige; avstemninger som skjuler resultat til avstemningen lukkes, kan bare eksporteres etter at de er lukket.

**Eksporter resultat (XLSX)** laster umiddelbart ned én `.xlsx`-arbeidsbok med tre ryddige faner:

- `Poll` — nøkkel-verdi-sammendrag av metadata for avstemningen, deltakertall, gruppe- og trådkontekst, konklusjon og URL
- `Options` — rangering, antall stemmer, uvektet poengsum, vektet poengsum, prosentandeler og gjennomsnitt for hvert alternativ
- `Votes` — én rad per velger med `voter_id`, `voter_name`, `member_title`, `delegate`, `vote_weight`, `created_at`, `updated_at`, `cast_at`, `none_of_the_above`, `reason`, `reason_format` og én kolonne per alternativ (`cast_at` er tom for personer som ble invitert til å stemme, men som ikke har avgitt stemme; identifiserende tidsstempler og stemmevekter utelates i anonyme avstemninger)

**Eksporter resultat (CSV)** laster ned de samme tre delene (`poll`, `poll_options`, `votes`) i én `.csv`-fil.

For preferansevalg (STV) kan du også velge **Eksporter stemmesedler (BLT)** fra handlingsmenyen til avstemningen for å laste ned stemmeseddelmønstre i OpenSTV `.blt`-format for uavhengig verifisering.

<!-- translation-section: print-thread-to-pdf -->

## Skriv ut tråd til PDF

For å lagre en enkelt tråd til arkivet ditt åpner du handlingsmenyen og velger **Skriv ut**. Loomio lager en HTML-side med trådens kommentarer, avstemninger, stemmer, konklusjoner og formatering. Bruk nettleserens utskriftsverktøy til å skrive ut siden eller lagre den som PDF, eller kopier innholdet til et annet dokument.

![Utskriftshandlingen for diskusjonen om returflasker](discussion_print_discussion.png#width-90)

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
