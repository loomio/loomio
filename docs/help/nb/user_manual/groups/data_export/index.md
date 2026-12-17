---
sections:
  introduction: c9b0e9850c4ed11f
  export-data: 321428e867497678
  export-group-data-as-csv: c0845f09bff828f2
  export-group-data-as-html: 659fd5e14956b00e
  export-group-data-as-json: 4c2131f4518b7469
  import-your-group-data-on-another-loomio-server: 33d49c6c25be163b
generated:
  introduction: 0e36dadfee38f6c8
  export-data: '03857a50190bfe57'
  export-group-data-as-csv: 9bf3e1e0226ec77b
  export-group-data-as-html: 0e8537f57ee6c182
  export-group-data-as-json: 46e989dbad546c0e
  import-your-group-data-on-another-loomio-server: 98aa7ccbb7db0690
title: Dataeksport
title_source: 29049648f87b87f5
title_generated: 9db6eab3357d8078
source_revision: d5292319e5aec268f9803c3573f75f68c894a0f5
source_file: docs/help/en/user_manual/groups/data_export/index.md
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-18'
---

<!-- translation-section: introduction -->

# Sikkerhetskopiering eller eksport av gruppedata

Med eksport av gruppedata kan du:

- Laste ned medlemsdata for å kontrollere gruppens medlemskap.
- Arkivere eller analysere gruppens tråder, kommentarer og avstemninger.
- Åpne avstemningsresultat i et regneark eller skript.
- [Skrive ut eller lagre en tråd som PDF eller Markdown](/en/user_manual/discussions/using_discussions#print) til arkivet ditt.
- Flytte gruppen din, inkludert brukere, tråder, avstemninger og filer, til en annen Loomio-server.

Du kan bruke denne funksjonen til å flytte fra Loomios driftede tjeneste til en [egen server](https://github.com/loomio/loomio). Hvis du driver din egen server og vil flytte til Loomios driftede tjeneste i USA, EU eller Australia, kan du [kontakte oss](/contact).

[Kontakt oss](/contact) hvis du vil overføre en gruppe fra loomio.com til en regional tjeneste (loomio.eu for Europa eller loomio.nz for Australia og New Zealand).

<!-- translation-section: export-data -->

## Eksporter data

Bare en gruppeadmin kan eksportere gruppedata. Åpne **Innstillinger** på gruppesiden og velg **Eksporter gruppedata**.

![Siden Eksporter gruppedata som viser nedlastingsalternativer for CSV, HTML og JSON](group_export_group_data.png)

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
