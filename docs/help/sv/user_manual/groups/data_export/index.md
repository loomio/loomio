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
  introduction: 5cbbbdbb4326cc91
  export-data: 82688aa1d90b8e33
  export-group-data-as-csv: 8668f599900dbbcf
  export-group-data-as-html: 43ed709e16c8b996
  export-group-data-as-json: 419c67c2aa12e4ee
  import-your-group-data-on-another-loomio-server: ed987494418ac37d
  export-members-as-csv: 0d2ec73a3119a847
  export-polls-as-csv: d3fa6a2235f555bb
  export-group-data-as-xlsx: 68ed8dde687c00a0
  what-group-exports-exclude: 305b1b4336972179
  export-individual-poll: '09b85d432ca192f4'
title: Dataexport
title_source: 29049648f87b87f5
title_generated: 8f451abb8c5eaf3d
source_revision: 5e8f23aec8033885137faf1f5e07a260b1dacce4
source_file: docs/help/en/user_manual/groups/data_export/index.md
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-22'
---

<!-- translation-section: introduction -->

# Säkerhetskopiera eller exportera gruppdata

<!-- seo-description: Exportera Loomio-gruppmedlemmar, omröstningar, fullständiga XLSX- och CSV-arkiv, HTML-arkiv, JSON-säkerhetskopior och enskilda omröstningsresultat. -->

Med export av gruppdata kan du:

- Granska gruppens medlemslista, roller, titlar, ombudsstatus och röstvikter i ett kalkylblad.
- Exportera ett beslutsregister över alla omröstningar och slutsatser i din grupp och dina undergrupper.
- Arkivera eller analysera gruppens trådar, kommentarer, omröstningar och röster som en XLSX-arbetsbok, separata CSV-tabeller eller ett HTML-arkiv.
- Exportera resultat från en enskild omröstning som XLSX, CSV eller BLT.
- [Skriva ut eller spara en tråd som PDF eller Markdown](/en/user_manual/discussions/using_discussions#print) för dokumentation.
- Flytta gruppen, inklusive dess användare, trådar, omröstningar och filer, till en annan Loomio-server.

Du kan använda den här funktionen för att flytta från Loomios värdtjänst till en [egen server](https://github.com/loomio/loomio). Om du driver en egen server och vill flytta till Loomios hanterade drift i USA, EU eller Australien, [kontakta oss](/contact).

[Kontakta oss](/contact) om du vill flytta en grupp från loomio.com till en regional tjänst (loomio.eu för Europa eller loomio.nz för Australien och Nya Zeeland).

<!-- translation-section: export-data -->

## Exportera gruppdata

Endast en gruppadmin kan exportera gruppdata. Öppna **Inställningar** på gruppsidan och välj **Exportera gruppdata**.

![Sidan Exportera gruppdata som visar nedladdningsalternativ för CSV, XLSX, HTML och JSON](group_export_group_data.png)

Loomio förbereder gruppexporter i bakgrunden och skickar en nedladdningslänk till dig via e-post när filen är klar. Länkarna är aktiva i en vecka.

| Format | Utdata | Bäst för |
| --- | --- | --- |
| **Medlemmar (CSV)** | Enskild `.csv`-fil | Granska medlemmar, roller, titlar, ombud och röstvikter inför en omröstning eller ett årsmöte |
| **Omröstningar (CSV)** | Enskild `.csv`-fil | Granska ett beslutsregister med omröstningar, deltagarantal, inställningar och slutsatser |
| **All gruppdata (XLSX)** | Enskild `.xlsx`-arbetsbok (7 flikar) | Öppna alla grupptabeller i LibreOffice, Google Sheets, Numbers eller Excel utan att packa upp |
| **All gruppdata (CSV zip)** | `.zip` med en `.csv` per tabell | Analysera hela grupphistoriken i skript eller kalkylblad utan begränsning på cellängd |
| **HTML (zip)** | `.zip` med länkade `.html`-sidor | Bläddra bland din grupp, undergrupper, trådar, omröstningar och medlemmar offline i en webbläsare eller skriva ut sidor |
| **JSON** | Enskild `.json`-fil | Flytta gruppen till en egen Loomio-server eller ta en fullständig säkerhetskopia |

<!-- translation-section: export-members-as-csv -->

### Exportera medlemmar som CSV

Välj **Exportera medlemmar som CSV** för att generera en enskild `.csv`-fil som listar alla aktiva medlemskap i gruppen och eventuella inkluderade undergrupper, med en medlemsrad per grupp. När den är klar skickar Loomio en nedladdningslänk via e-post som är giltig i en vecka.

Kolumner som ingår:

- `Group ID` och `Group name`
- `User ID`, `User name` och `User email`
- `Admin` och `Moderator`
- `Title`
- `Delegate`
- `Vote weight`
- `Created at` och `Accepted at`

Det här är användbart när du förbereder ett val eller en [viktad omröstning](/en/user_manual/polls/weighted_voting) och vill kontrollera allas ombudsstatus, roll och röstvikt i ett kalkylblad innan du öppnar omröstningen.

<!-- translation-section: export-polls-as-csv -->

### Exportera omröstningar som CSV

Välj **Exportera omröstningar som CSV** för att generera ett enskilt `.csv`-beslutsregister som omfattar alla exporterbara omröstningar i gruppen och eventuella inkluderade undergrupper. När det är klart skickar Loomio en nedladdningslänk via e-post som är giltig i en vecka.

Kolumner som ingår:

- `ID`, `Key`, `Group ID`, `Group name` och `Topic ID`
- `Title`, `Poll type`, `Author ID` och `Author name`
- `Opened at`, `Closing at` och `Closed at`
- `Vote count cast` och `Vote count eligible`
- `Weighted voting`, `Anonymous` och `Hide results`
- `Outcome statement` och `Poll URL`

Om en omröstning döljer resultat tills omröstningen stänger och fortfarande är öppen lämnas `Outcome statement` tom tills omröstningen stänger. Öppna anonyma omröstningar utelämnas tills de stänger.

<!-- translation-section: export-group-data-as-xlsx -->

### Exportera all gruppdata som XLSX

Välj **Exportera all gruppdata som XLSX** för att generera en enskild `.xlsx`-arbetsbok i bakgrunden. När den är klar skickar Loomio en nedladdningslänk via e-post som är giltig i en vecka.

Arbetsboken innehåller sju flikar (`Groups`, `Memberships`, `Discussions`, `Comments`, `Polls`, `Stances` och `Outcomes`) med samma kolumner som CSV zip-exporten, låsta rubrikrader i fetstil och textceller skrivna på ett säkert sätt så att användartext aldrig utvärderas som en formel. Eftersom XLSX-formatet begränsar enskilda celler till 32 767 tecken trunkeras mycket långa inlägg i `.xlsx`; använd CSV zip- eller JSON-exporten när du behöver fullständig, oavkortad text.

<!-- translation-section: export-group-data-as-csv -->

### Exportera all gruppdata som CSV (zip)

Välj **Exportera all gruppdata som CSV (zip)** för att förbereda en export i bakgrunden. När den är klar skickar Loomio en länk via e-post (giltig i en vecka) för att ladda ner ett `.zip`-arkiv med en separat `.csv`-fil för varje tabell:

- `groups.csv` — gruppen och inkluderade undergrupper (`ID`, `Key`, `Name`, `Description`, `Created at`)
- `memberships.csv` — aktiva medlemskap i inkluderade grupper, med samma kolumner som **Exportera medlemmar som CSV**
- `discussions.csv` — sparade diskussionstrådar (`ID`, `Group ID`, `Group name`, `Topic ID`, `Author ID`, `Author name`, `Title`, `Description`, `Created at`); fristående omröstningar visas i `polls.csv` i stället för här
- `comments.csv` — sparade kommentarer (`ID`, `Group ID`, `Topic ID`, `Author ID`, `Author name`, `Title`, `Body`, `Created at`)
- `polls.csv` — exporterbara omröstningar (`ID`, `Key`, `Group ID`, `Group name`, `Topic ID`, `Author ID`, `Author name`, `Title`, `Details`, `Poll type`, `Weighted voting`, `Anonymous`, `Hide results`, `Vote count cast`, `Vote count eligible`, `Opened at`, `Closing at`, `Closed at`, `Created at`)
- `stances.csv` — enskilda röster (`ID`, `Poll ID`, `Participant ID`, `Author name`, `Weight`, `Reason`, `Latest`, `Cast at`, `Created at`, `Updated at`)
- `outcomes.csv` — registrerade slutsatser för omröstningar (`ID`, `Poll ID`, `Author ID`, `Statement`, `Created at`, `Updated at`)

`Topic ID` kopplar ihop rader som hör till samma tråd i `discussions.csv`, `polls.csv` och `comments.csv`. Eftersom varje tabell ligger i sin egen CSV-fil med en enda rubrikrad kan du öppna vilken fil som helst direkt i LibreOffice, Google Sheets, Numbers, Excel eller ett dataskript och sortera eller filtrera den utan manuell rensning.

<!-- translation-section: export-group-data-as-html -->

### Exportera gruppdata som HTML

Välj **Exportera gruppdata som HTML** för att generera ett bläddringsbart offline-HTML-arkiv för din grupp i bakgrunden. När det är klart skickar Loomio en nedladdningslänk via e-post som är giltig i en vecka.

Packa upp den nedladdade filen och öppna `index.html` i valfri webbläsare. Arkivet speglar gruppens layout med länkade sidor för:

- Huvudgruppen och varje inkluderad undergrupp, med flikar och direktfiltrering för **Trådar**, **Omröstningar**, **Medlemmar** och **Undergrupper**
- Varje sparad diskussionstråd (`threads/`), inklusive hela dess opaginerade aktivitetsflöde, kommentarer, inbäddade omröstningsresultat och länkar till varje omröstning
- Varje exporterbar omröstning (`polls/`), med röstningsregler, resultat, slutsatser, enskilda röster och anledningar (för icke-anonyma omröstningar) samt kommentarer på fristående omröstningar

Sidorna i arkivet använder samma utskriftsvänliga layout som du får när du väljer **Skriva ut** på en tråd eller omröstning i Loomio. Medlemmarnas e-postadresser utelämnas från medlemslistan.

<!-- translation-section: export-group-data-as-json -->

### Exportera gruppdata som JSON

Använd JSON för att ta en fullständig säkerhetskopia eller flytta gruppdata till en egen Loomio-server. Loomio skapar exporten i bakgrunden och skickar en nedladdningslänk via e-post som är giltig i en vecka.

JSON-exporten innehåller:

- Gruppen, dess medlemmar och medlemsförfrågningar
- Trådar, kommentarer, reaktioner, taggar, mallar, notiser och relaterade poster från grupper som ingår
- Omröstningar, alternativ, röster och slutsatser; en anonym omröstning ingår först när den har stängts
- Undergrupper som du tillhör
- Undergrupper med inställningen Öppen, Stängd eller Synlig för huvudgruppen när du exporterar deras huvudgrupp som admin för huvudgruppen, även om du inte tillhör dessa undergrupper
- Referenser till filer och bilder som bifogats innehållet som ingår

<!-- translation-section: what-group-exports-exclude -->

### Vad gruppexporter inte innehåller

För att skydda medlemmarnas integritet och omröstningarnas tillförlitlighet innehåller gruppexporter (CSV, XLSX, HTML och JSON) inte:

- Hemliga undergrupper som du inte tillhör, inklusive deras medlemskap och innehåll
- Undergrupper eller poster som har raderats eller väntar på radering
- Anonyma omröstningar som inte har stängts
- Röster eller slutsatser från öppna omröstningar som är inställda på att dölja resultat tills omröstningen stänger (i CSV-, XLSX- och HTML-exporter)
- Maskerade röstmotiveringar
- Direkta trådar och omröstningar som inte tillhör gruppen

<!-- translation-section: export-individual-poll -->

## Exportera en enskild omröstning

För att exportera detaljerade resultat och varje röst för en enskild omröstning öppnar du omröstningens åtgärdsmeny (`...`) och väljer **Skriva ut**, **Exportera resultat (XLSX)** eller **Exportera resultat (CSV)**. Alla som kan se omröstningen kan skriva ut den, och alla som kan se den kan exportera XLSX eller CSV när resultaten är tillgängliga; omröstningar som är inställda på att dölja resultat tills röstningen är stängd döljer resultat och röster tills den stänger.

**Exportera resultat (XLSX)** laddar ner en enskild `.xlsx`-arbetsbok direkt med tre tydliga flikar:

- `Poll` — nyckel-värde-sammanfattning av omröstningens metadata, deltagarantal, grupp- och trådkontext, slutsats och URL
- `Options` — varje alternativs placering, antal röster, oviktad poäng, viktad poäng, procentandelar och genomsnitt
- `Votes` — varje väljarrad med `voter_id`, `voter_name`, `member_title`, `delegate`, `vote_weight`, `created_at`, `updated_at`, `cast_at`, `none_of_the_above`, `reason`, `reason_format` samt en kolumn per omröstningsalternativ (`cast_at` är tom för personer som bjudits in att rösta men inte har röstat; identifierande tidsstämplar och röstvikter utelämnas i anonyma omröstningar)

**Exportera resultat (CSV)** laddar ner samma tre avsnitt (`poll`, `poll_options`, `votes`) i en enskild `.csv`-fil.

För val med Single Transferable Vote (STV) kan du också välja **Exportvalsedlar (BLT)** från omröstningens åtgärdsmeny för att ladda ner valsedelsmönster i OpenSTV-formatet `.blt` för oberoende verifiering.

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
