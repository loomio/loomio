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
  introduction: 0cefc20ad1234c56
  export-data: c5549ff312576a5a
  export-group-data-as-csv: 0c5551c17c5c8a7b
  export-group-data-as-html: 722971e942981c76
  export-group-data-as-json: 2aa7508548fad10b
  print-thread-to-pdf: e85df2aef02d4f51
  import-your-group-data-on-another-loomio-server: dbae82ae2457e9d7
title: Dataeksport
title_source: 29049648f87b87f5
title_generated: 9db6eab3357d8078
source_revision: 193d8527ef01974a0182b345e261d711114e73dd
source_file: docs/help/en/user_manual/groups/data_export/index.md
translated:
  provider: codex/gpt-6.1-sol
  'on': '2026-12-09'
---

<!-- translation-section: introduction -->

# Sikkerhedskopiering eller eksport af gruppedata

Med eksport af gruppedata kan du:

- Downloade medlemsdata for at gennemgå gruppens medlemskab.
- Arkivere eller analysere din gruppes tråde, kommentarer og afstemninger.
- Åbne afstemningsresultater i et regneark eller et script.
- [Printe eller gemme en tråd eller afstemning som PDF til dit arkiv.](#print-thread-to-pdf)
- Flytte din gruppe, herunder dens brugere, tråde, afstemninger og filer, til en anden Loomio-server.

Du kan bruge denne funktion til at flytte fra Loomios hostede tjeneste til en [server, du selv hoster](https://github.com/loomio/loomio). Hvis du driver din egen server og vil flytte til Loomios administrerede hosting i USA, EU eller Australien, kan du [kontakte os](/contact).

[Kontakt os](/contact), hvis du vil flytte en gruppe fra loomio.com til en regional tjeneste (loomio.eu for Europa eller loomio.nz for Australien og New Zealand).

<!-- translation-section: export-data -->

## Eksporter data

Kun en gruppeadmin kan eksportere gruppedata. Åbn **Indstillinger** på gruppesiden, og vælg **Eksporter gruppedata**.

![Handlingen Eksporter gruppedata på Oatmilk Cooperatives indstillingsside](group_export_group_data.png)

Loomio forbereder eksporten i baggrunden og sender dig et downloadlink via e-mail, når den er klar. Linket er aktivt i en uge.

<!-- translation-section: export-group-data-as-csv -->

### Eksporter gruppedata som CSV

Brug CSV til at gennemgå gruppedata, herunder medlemsoplysninger og aktivitet, i et regneark som Microsoft Excel eller Google Sheets.

<!-- translation-section: export-group-data-as-html -->

### Eksporter gruppedata som HTML

Brug HTML til at gemme en læsbar kopi af din gruppes diskussioner og afstemninger til arkivering.

<!-- translation-section: export-group-data-as-json -->

### Eksporter gruppedata som JSON

Brug JSON til at flytte dine gruppedata til en Loomio-server, du selv hoster.

JSON-eksporten indeholder:

- Gruppen, dens medlemmer og medlemsanmodninger
- Tråde, kommentarer, reaktioner, tags, skabeloner, notifikationer og tilknyttede poster fra de inkluderede grupper
- Afstemninger, muligheder, stemmer og konklusioner; en anonym afstemning inkluderes først, når den er lukket
- Undergrupper, du er medlem af
- Undergrupper med indstillingerne Åben, Lukket og Synlig for hovedgruppen, når du eksporterer deres hovedgruppe som admin for hovedgruppen, selvom du ikke er medlem af disse undergrupper
- Henvisninger til filer og billeder, der er vedhæftet det inkluderede indhold

JSON-eksporten indeholder ikke:

- Hemmelige undergrupper, du ikke er medlem af, herunder deres medlemskab og indhold
- Undergrupper, der afventer sletning
- Anonyme afstemninger, der ikke er lukket
- Direkte tråde og afstemninger, der ikke tilhører gruppen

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
