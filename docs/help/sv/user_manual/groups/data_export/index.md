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
  introduction: b78f256e5a5d115e
  export-data: 8aa5f787546c1587
  export-group-data-as-csv: '0812d3631dd3ab61'
  export-group-data-as-html: d0e06021f50b167c
  export-group-data-as-json: 27e328a2326d830f
  print-thread-to-pdf: 7af979b7194f548c
  import-your-group-data-on-another-loomio-server: ed987494418ac37d
  export-members-as-csv: 441b3d1753dcc902
  export-polls-as-csv: 9402801c51cc049a
  export-group-data-as-xlsx: 969d549800c6711e
  what-group-exports-exclude: e6ead36cd33da4ff
  export-individual-poll: e6d48d6981c1f5dd
title: Dataexport
title_source: 29049648f87b87f5
title_generated: 8f451abb8c5eaf3d
source_revision: 333612a2c91a2016b447ce7f64aa59f11b4bf00f
source_file: docs/help/en/user_manual/groups/data_export/index.md
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-17'
---

<!-- translation-section: introduction -->

# Säkerhetskopiera eller exportera gruppdata

<!-- seo-description: Exportera Loomio-gruppmedlemmar, omröstningar, fullständiga XLSX- och CSV-arkiv, HTML-arkiv, JSON-säkerhetskopior och enskilda omröstningsresultat. -->

Med export av gruppdata kan du:

- Granska gruppens medlemslista, roller, titlar, ombudsstatus och röstvikter i ett kalkylblad.
- Exportera ett beslutsregister över alla omröstningar och slutsatser i gruppen och dess undergrupper.
- Arkivera eller analysera gruppens trådar, kommentarer, omröstningar och röster som en XLSX-arbetsbok, separata CSV-tabeller eller ett HTML-arkiv.
- Exportera resultat från en enskild omröstning som XLSX, CSV eller BLT.
- [Skriva ut eller spara en tråd eller omröstning som PDF för dokumentation.](#print-thread-to-pdf)
- Flytta gruppen, inklusive dess användare, trådar, omröstningar och filer, till en annan Loomio-server.

Du kan använda den här funktionen för att flytta från Loomios värdtjänst till en [egen server](https://github.com/loomio/loomio). Om du driver en egen server och vill flytta till Loomios hanterade drift i USA, EU eller Australien, [kontakta oss](/contact).

[Kontakta oss](/contact) om du vill flytta en grupp från loomio.com till en regional tjänst (loomio.eu för Europa eller loomio.nz för Australien och Nya Zeeland).

<!-- translation-section: export-data -->

## Exportera gruppdata

Endast en gruppadmin kan exportera gruppdata. Öppna **Inställningar** på gruppsidan och välj **Exportera gruppdata**.

![Åtgärden Exportera gruppdata på inställningssidan för Oatmilk Cooperative](group_export_group_data.png)

Loomio förbereder gruppexporter i bakgrunden och skickar en nedladdningslänk till dig via e-post när filen är klar. Länkar är aktiva i en vecka.

| Format | Utdata | Bäst för |
| --- | --- | --- |
| **Medlemmar (CSV)** | En `.csv`-fil | Granska medlemmar, roller, titlar, ombud och röstvikter inför en omröstning eller ett årsmöte |
| **Omröstningar (CSV)** | En `.csv`-fil | Granska ett beslutsregister över omröstningar, deltagarantal, inställningar och slutsatser |
| **All gruppdata (XLSX)** | En `.xlsx`-arbetsbok (7 flikar) | Öppna alla grupptabeller i LibreOffice, Google Sheets, Numbers eller Excel utan att packa upp |
| **All gruppdata (CSV-zip)** | `.zip` med en `.csv` per tabell | Analysera fullständig grupphistorik i skript eller kalkylblad utan begränsning på cellängd |
| **HTML** | En `.html`-fil | Spara ett läsbart webbläsararkiv av gruppens diskussioner och omröstningar |
| **JSON** | En `.json`-fil | Flytta gruppen till en egen Loomio-server eller ta en fullständig säkerhetskopia |

<!-- translation-section: export-members-as-csv -->

### Exportera medlemmar som CSV

Välj **Exportera medlemmar som CSV** för att skapa en enda `.csv`-fil som listar varje aktivt medlemskap i gruppen och eventuella inkluderade undergrupper, med en medlemsrad per grupp. När den är klar skickar Loomio en nedladdningslänk till dig via e-post som är giltig i en vecka.

Kolumner som ingår:

- `Group ID` och `Group name`
- `User ID`, `User name` och `User email`
- `Admin` och `Moderator`
- `Title`
- `Delegate`
- `Vote weight`
- `Created at` och `Accepted at`

Detta är användbart när du förbereder ett val eller en [viktad omröstning](/en/user_manual/polls/weighted_voting) och vill kontrollera allas ombudsstatus, roll och röstvikt i ett kalkylblad innan omröstningen öppnas.

<!-- translation-section: export-polls-as-csv -->

### Exportera omröstningar som CSV

Välj **Exportera omröstningar som CSV** för att skapa ett beslutsregister i en enda `.csv`-fil som omfattar alla exporterbara omröstningar i gruppen och eventuella inkluderade undergrupper. När den är klar skickar Loomio en nedladdningslänk till dig via e-post som är giltig i en vecka.

Kolumner som ingår:

- `ID`, `Key`, `Group ID`, `Group name` och `Topic ID`
- `Title`, `Poll type`, `Author ID` och `Author name`
- `Opened at`, `Closing at` och `Closed at`
- `Vote count cast` och `Vote count eligible`
- `Weighted voting`, `Anonymous` och `Hide results`
- `Outcome statement` och `Poll URL`

Om en omröstning döljer resultat tills röstningen stänger och fortfarande är öppen lämnas `Outcome statement` tom tills omröstningen stänger. Öppna anonyma omröstningar utelämnas tills de stänger.

<!-- translation-section: export-group-data-as-xlsx -->

### Exportera all gruppdata som XLSX

Välj **Exportera all gruppdata som XLSX** för att skapa en enda `.xlsx`-arbetsbok i bakgrunden. När den är klar skickar Loomio en nedladdningslänk till dig via e-post som är giltig i en vecka.

Arbetsboken innehåller sju flikar (`Groups`, `Memberships`, `Discussions`, `Comments`, `Polls`, `Stances` och `Outcomes`) med samma kolumner som CSV-zip-exporten, låsta fetstilta rubrikrader och textceller som skrivs säkert så att användartext aldrig tolkas som en formel. Eftersom XLSX-formatet begränsar enskilda celler till 32 767 tecken trunkeras mycket långa inlägg i `.xlsx`; använd CSV-zip- eller JSON-exporten när du behöver fullständig otrunkerad text.

<!-- translation-section: export-group-data-as-csv -->

### Exportera all gruppdata som CSV (zip)

Välj **Exportera all gruppdata som CSV (zip)** för att förbereda en bakgrundsexport. När den är klar skickar Loomio en länk (giltig i en vecka) via e-post för att ladda ner ett `.zip`-arkiv med en separat `.csv`-fil för varje tabell:

- `groups.csv` — gruppen och inkluderade undergrupper (`ID`, `Key`, `Name`, `Description`, `Created at`)
- `memberships.csv` — aktiva medlemskap i inkluderade grupper, med samma kolumner som **Exportera medlemmar som CSV**
- `discussions.csv` — sparade diskussionstrådar (`ID`, `Group ID`, `Group name`, `Topic ID`, `Author ID`, `Author name`, `Title`, `Description`, `Created at`); fristående omröstningar visas i `polls.csv` i stället för här
- `comments.csv` — sparade kommentarer (`ID`, `Group ID`, `Topic ID`, `Author ID`, `Author name`, `Title`, `Body`, `Created at`)
- `polls.csv` — exporterbara omröstningar (`ID`, `Key`, `Group ID`, `Group name`, `Topic ID`, `Author ID`, `Author name`, `Title`, `Details`, `Poll type`, `Weighted voting`, `Anonymous`, `Hide results`, `Vote count cast`, `Vote count eligible`, `Opened at`, `Closing at`, `Closed at`, `Created at`)
- `stances.csv` — enskilda röster (`ID`, `Poll ID`, `Participant ID`, `Author name`, `Weight`, `Reason`, `Latest`, `Cast at`, `Created at`, `Updated at`)
- `outcomes.csv` — registrerade slutsatser från omröstningar (`ID`, `Poll ID`, `Author ID`, `Statement`, `Created at`, `Updated at`)

`Topic ID` kopplar samman rader som tillhör samma tråd i `discussions.csv`, `polls.csv` och `comments.csv`. Eftersom varje tabell ligger i en egen CSV-fil med en enda rubrikrad kan du öppna vilken fil som helst direkt i LibreOffice, Google Sheets, Numbers, Excel eller ett dataskript och sortera eller filtrera den utan manuell rensning.

<!-- translation-section: export-group-data-as-html -->

### Exportera gruppdata som HTML

Välj **Exportera gruppdata som HTML** för att skapa ett enda läsbart HTML-arkiv i bakgrunden. När det är klart skickar Loomio en nedladdningslänk till dig via e-post som är giltig i en vecka. Du kan öppna filen offline i valfri webbläsare.

<!-- translation-section: export-group-data-as-json -->

### Exportera gruppdata som JSON

Använd JSON för att ta en fullständig säkerhetskopia eller flytta gruppdata till en egen Loomio-server. Loomio skapar exporten i bakgrunden och skickar en nedladdningslänk till dig via e-post som är giltig i en vecka.

JSON-exporten innehåller:

- Gruppen, dess medlemmar och medlemsförfrågningar
- Trådar, kommentarer, reaktioner, taggar, mallar, notiser och relaterade poster från grupper som ingår
- Omröstningar, alternativ, röster och slutsatser; en anonym omröstning ingår först när den har stängts
- Undergrupper som du tillhör
- Undergrupper med inställningen Öppen, Stängd eller Synlig för huvudgruppen när du exporterar deras huvudgrupp som admin för huvudgruppen, även om du inte tillhör dessa undergrupper
- Referenser till filer och bilder som bifogats innehållet som ingår

<!-- translation-section: what-group-exports-exclude -->

### Vad gruppexporter inte innehåller

För att skydda medlemmars integritet och röstningsintegriteten innehåller gruppexporter (CSV, XLSX, HTML och JSON) inte:

- Hemliga undergrupper som du inte tillhör, inklusive deras medlemskap och innehåll
- Undergrupper eller poster som har raderats eller väntar på radering
- Anonyma omröstningar som inte har stängts
- Röster eller slutsatser från öppna omröstningar som är inställda på att dölja resultat tills röstningen är stängd (i CSV-, XLSX- och HTML-exporter)
- Maskerade anledningar till röster
- Direkta trådar och omröstningar som inte tillhör gruppen

<!-- translation-section: export-individual-poll -->

## Exportera en enskild omröstning

För att exportera detaljerade resultat och varje röst för en enskild omröstning öppnar du omröstningens åtgärdsmeny (`...`) och väljer **Exportera resultat (XLSX)** eller **Exportera resultat (CSV)**. Alla som kan se omröstningen kan exportera den när dess resultat är tillgängliga; omröstningar som är inställda på att dölja resultat tills röstningen är stängd kan bara exporteras efter att de stängts.

**Exportera resultat (XLSX)** laddar ner en enda `.xlsx`-arbetsbok direkt med tre tydliga flikar:

- `Poll` — nyckel-värde-sammanfattning av omröstningens metadata, deltagarantal, grupp- och trådkontext, slutsats och URL
- `Options` — varje alternativs rangordning, röstantal, oviktad poäng, viktad poäng, procentsatser och genomsnitt
- `Votes` — varje väljarrad med `voter_id`, `voter_name`, `member_title`, `delegate`, `vote_weight`, `created_at`, `updated_at`, `cast_at`, `none_of_the_above`, `reason`, `reason_format` och en kolumn per omröstningsalternativ (`cast_at` är tom för personer som bjöds in att rösta men inte har röstat; identifierande tidsstämplar och röstvikter utelämnas i anonyma omröstningar)

**Exportera resultat (CSV)** laddar ner samma tre avsnitt (`poll`, `poll_options`, `votes`) i en enda `.csv`-fil.

För val med Single Transferable Vote (STV) kan du också välja **Exportvalsedlar (BLT)** i omröstningens åtgärdsmeny för att ladda ner valsedelsmönster i OpenSTV `.blt`-format för oberoende verifiering.

<!-- translation-section: print-thread-to-pdf -->

## Skriv ut en tråd som PDF

För att spara en enskild tråd för dokumentation, öppna dess åtgärdsmeny och välj **Skriva ut**. Loomio skapar en HTML-sida med trådens kommentarer, omröstningar, röster, slutsatser och formatering. Använd webbläsarens utskriftsverktyg för att skriva ut sidan eller spara den som PDF, eller kopiera innehållet till ett annat dokument.

![Utskriftsåtgärden för diskussionen om returflaskor](discussion_print_discussion.png#width-90)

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
