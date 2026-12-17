---
sections:
  introduction: c9b0e9850c4ed11f
  export-data: 321428e867497678
  export-group-data-as-csv: c0845f09bff828f2
  export-group-data-as-html: 659fd5e14956b00e
  export-group-data-as-json: 4c2131f4518b7469
  import-your-group-data-on-another-loomio-server: 33d49c6c25be163b
generated:
  introduction: 387a916dd80b6423
  export-data: 1df761cc515b3ffc
  export-group-data-as-csv: d3c4044c34eedeb9
  export-group-data-as-html: 6d47a31ea6539493
  export-group-data-as-json: 8c47756f973cbb63
  import-your-group-data-on-another-loomio-server: ed987494418ac37d
title: Dataexport
title_source: 29049648f87b87f5
title_generated: 8f451abb8c5eaf3d
source_revision: d5292319e5aec268f9803c3573f75f68c894a0f5
source_file: docs/help/en/user_manual/groups/data_export/index.md
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-18'
---

<!-- translation-section: introduction -->

# Säkerhetskopiera eller exportera gruppdata

Med export av gruppdata kan du:

- Ladda ner medlemsdata för att granska gruppens medlemskap.
- Arkivera eller analysera gruppens trådar, kommentarer och omröstningar.
- Öppna omröstningsresultat i ett kalkylblad eller skript.
- [Skriva ut eller spara en tråd som PDF eller Markdown](/en/user_manual/discussions/using_discussions#print) för dokumentation.
- Flytta gruppen, inklusive dess användare, trådar, omröstningar och filer, till en annan Loomio-server.

Du kan använda den här funktionen för att flytta från Loomios värdtjänst till en [egen server](https://github.com/loomio/loomio). Om du driver en egen server och vill flytta till Loomios hanterade drift i USA, EU eller Australien, [kontakta oss](/contact).

[Kontakta oss](/contact) om du vill flytta en grupp från loomio.com till en regional tjänst (loomio.eu för Europa eller loomio.nz för Australien och Nya Zeeland).

<!-- translation-section: export-data -->

## Exportera data

Endast en gruppadmin kan exportera gruppdata. Öppna **Inställningar** på gruppsidan och välj **Exportera gruppdata**.

![Sidan Exportera gruppdata som visar nedladdningsalternativ för CSV, HTML och JSON](group_export_group_data.png)

Loomio förbereder exporten i bakgrunden och skickar en nedladdningslänk till dig via e-post när den är klar. Länken är aktiv i en vecka.

<!-- translation-section: export-group-data-as-csv -->

### Exportera gruppdata som CSV

Använd CSV för att granska gruppdata, inklusive medlemsuppgifter och aktivitet, i ett kalkylblad som Microsoft Excel eller Google Sheets.

<!-- translation-section: export-group-data-as-html -->

### Exportera gruppdata som HTML

Använd HTML för att spara en läsbar kopia av gruppens diskussioner och omröstningar för arkivering.

<!-- translation-section: export-group-data-as-json -->

### Exportera gruppdata som JSON

Använd JSON för att flytta gruppdata till en egen Loomio-server.

JSON-exporten innehåller:

- Gruppen, dess medlemmar och medlemsförfrågningar
- Trådar, kommentarer, reaktioner, taggar, mallar, notiser och relaterade poster från grupper som ingår
- Omröstningar, alternativ, röster och slutsatser; en anonym omröstning ingår först när den har stängts
- Undergrupper som du tillhör
- Undergrupper med inställningen Öppen, Stängd eller Synlig för huvudgruppen när du exporterar deras huvudgrupp som admin för huvudgruppen, även om du inte tillhör dessa undergrupper
- Referenser till filer och bilder som bifogats innehållet som ingår

JSON-exporten innehåller inte:

- Hemliga undergrupper som du inte tillhör, inklusive deras medlemskap och innehåll
- Undergrupper som väntar på radering
- Anonyma omröstningar som inte har stängts
- Direkta trådar och omröstningar som inte tillhör gruppen

<!-- translation-section: import-your-group-data-on-another-loomio-server -->

## Importera gruppdata på en annan Loomio-server

Det här avsnittet är för administratörer som driver en egen Loomio-server. Installationsanvisningar finns i [Loomios kodarkiv](https://github.com/loomio/loomio).

1. Kopiera `.json`-filen till containerns `import`-mapp:

```sh
scp your-group-data.json username@some-domain.org:loomio-deploy/import
```

2. Öppna Rails-konsolen i containern som körs:

```sh
docker exec -ti loomio-app rails console
```

3. Kör importtjänsten:

```ruby
GroupExportService.import('/import/your-group-data.json')
```
