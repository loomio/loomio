---
sections:
  introduction: 988679ffd3d29834
  export-data: '024783a0614721d2'
  export-group-data-as-csv: c0845f09bff828f2
  export-group-data-as-html: 659fd5e14956b00e
  export-group-data-as-json: 4c2131f4518b7469
  print-thread-to-pdf: 1a1d0598f4277ba1
  import-your-group-data-on-another-loomio-server: 33d49c6c25be163b
generated:
  introduction: c5c555a83d9f8c05
  export-data: 81e26836de5338fc
  export-group-data-as-csv: 9bf3e1e0226ec77b
  export-group-data-as-html: 0e8537f57ee6c182
  export-group-data-as-json: 46e989dbad546c0e
  print-thread-to-pdf: 16d70e1a7e88d04d
  import-your-group-data-on-another-loomio-server: 98aa7ccbb7db0690
title: Dataeksport
title_source: 29049648f87b87f5
title_generated: 9db6eab3357d8078
source_revision: c3468cd2cca41e549a30703466c65aedc94e697e
source_file: docs/help/en/user_manual/groups/data_export/index.md
translated:
  provider: codex/gpt-6.1-sol
  'on': '2026-12-10'
---

<!-- translation-section: introduction -->

# Sikkerhetskopiering eller eksport av gruppedata

Med eksport av gruppedata kan du:

- Laste ned medlemsdata for å kontrollere gruppens medlemskap.
- Arkivere eller analysere gruppens tråder, kommentarer og avstemninger.
- Åpne avstemningsresultat i et regneark eller skript.
- [Skrive ut eller lagre en tråd eller avstemning som PDF til arkivet ditt.](#print-thread-to-pdf)
- Flytte gruppen din, inkludert brukere, tråder, avstemninger og filer, til en annen Loomio-server.

Du kan bruke denne funksjonen til å flytte fra Loomios driftede tjeneste til en [egen server](https://github.com/loomio/loomio). Hvis du driver din egen server og vil flytte til Loomios driftede tjeneste i USA, EU eller Australia, kan du [kontakte oss](/contact).

[Kontakt oss](/contact) hvis du vil overføre en gruppe fra loomio.com til en regional tjeneste (loomio.eu for Europa eller loomio.nz for Australia og New Zealand).

<!-- translation-section: export-data -->

## Eksporter data

Bare en gruppeadmin kan eksportere gruppedata. Åpne **Innstillinger** på gruppesiden og velg **Eksporter gruppedata**.

![Handlingen Eksporter gruppedata på innstillingssiden til Oatmilk Cooperative](group_export_group_data.png)

Loomio klargjør eksporten i bakgrunnen og sender deg en nedlastingslenke på e-post når den er klar. Lenken er aktiv i én uke.

<!-- translation-section: export-group-data-as-csv -->

### Eksporter gruppedata som CSV

Bruk CSV for å se gjennom gruppedata, inkludert medlemsopplysninger og aktivitet, i et regneark som Microsoft Excel eller Google Sheets.

<!-- translation-section: export-group-data-as-html -->

### Eksporter gruppedata som HTML

Bruk HTML for å lagre en lesbar kopi av gruppens diskusjoner og avstemninger til arkivet ditt.

<!-- translation-section: export-group-data-as-json -->

### Eksporter gruppedata som JSON

Bruk JSON for å flytte gruppedataene dine til en Loomio-server du drifter selv.

JSON-eksporten inkluderer:

- Gruppen, medlemmene og medlemsforespørslene
- Tråder, kommentarer, reaksjoner, tagger, maler, varsler og tilknyttede oppføringer fra inkluderte grupper
- Avstemninger, alternativer, stemmer og konklusjoner; en anonym avstemning inkluderes først etter at den er lukket
- Undergrupper du er medlem av
- Undergrupper med innstillingen Åpen, Lukket eller Synlig for hovedgruppen når du eksporterer hovedgruppen deres som hovedgruppeadmin, selv om du ikke er medlem av disse undergruppene
- Referanser til filer og bilder som er vedlagt det inkluderte innholdet

JSON-eksporten inkluderer ikke:

- Hemmelige undergrupper du ikke er medlem av, inkludert medlemskapene og innholdet deres
- Undergrupper som venter på sletting
- Anonyme avstemninger som ikke er lukket
- Direktetråder og avstemninger som ikke tilhører gruppen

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
