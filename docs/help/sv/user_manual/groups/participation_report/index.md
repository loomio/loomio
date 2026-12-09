---
sections:
  introduction: 27a5a12bab3babf8
  what-s-in-the-report: a857f9d955851358
  actions-per-month: 4b2aebb7a8d1ecae
  tag-usage: c05217a052bc0da0
  actions-per-user: '09a02dafc160037a'
  voting-record-per-user: e878e48f58f98b54
  users-per-country: 03111e1b5f9a6697
  actions-per-country: d47acd62f17f41e7
generated:
  introduction: 403b54d1c9d4693c
  what-s-in-the-report: eaaec7b2479ee61d
  actions-per-month: d22fb36baac448a6
  tag-usage: '048b81214e9a2615'
  actions-per-user: db19d2362a9e2e7d
  voting-record-per-user: b35cad9b4a4f784d
  users-per-country: 84dbf3b0667a2603
  actions-per-country: 75f4e2f8793f1e36
title: Deltagande rapport
title_source: ee140bf2af2bcf29
title_generated: f5a6da0bcd8b4bb2
source_revision: 3a3c2bb70baa89a79af7f7fdda4e36919affbcc2
source_file: docs/help/en/user_manual/groups/participation_report/index.md
translated:
  provider: codex/gpt-6.1-sol
  'on': '2026-12-09'
---

<!-- translation-section: introduction -->

# Deltagande rapport

Deltaganderapporten visar aktiviteten i din Loomio-grupp och dess undergrupper.

Du kan välja vilka grupper som ska ingå, ange ett start- och slutdatum och gruppera resultaten efter år, månad, vecka eller dag.

Alla gruppmedlemmar kan visa rapporten, men varje person ser bara resultat för grupper som de tillhör. Olika medlemmar kan därför se olika totalsummor.

Öppna **Inställningar** på gruppsidan och välj **Deltagande rapport** för att öppna rapporten. Välj en kolumnrubrik i valfri tabell i rapporten för att sortera efter den kolumnen.

![Alternativet Deltagande rapport på inställningssidan för Oatmilk Cooperative](group_participation_report.png)

<!-- translation-section: what-s-in-the-report -->

## Vad ingår i rapporten?

<!-- translation-section: actions-per-month -->

### Åtgärder över tid

Diagrammet visar antalet trådar, kommentarer, omröstningar, röster och reaktioner under varje valt tidsintervall så att du kan upptäcka förändringar i aktiviteten. Välj en etikett i diagrammet för att dölja eller visa det måttet.

![Reglage, totalsummor och aktivitetsdiagram i deltaganderapporten för Oatmilk Cooperative](group_participation_report_graph.png)

<!-- translation-section: tag-usage -->

### Användning av taggar

Diagrammet visar hur ofta taggar användes under den valda tidsperioden, till exempel hur många diskussioner som använde en viss beslutsprocess eller mall.

![Taggaktivitet över tid för Produktion, Cafésamarbeten och Verksamhet](group_participation_report_tags.png)

<!-- translation-section: actions-per-user -->

### Åtgärder per användare

Tabellen visar hur många trådar, kommentarer, omröstningar, röster och reaktioner varje medlem bidrog med under den valda tidsperioden.

Aktivera **Endast ombud** för att begränsa tabellen till personer som för närvarande är ombud i någon av de valda grupperna. Deras aktivitet i de valda grupperna räknas samman, och ombud utan aktivitet visas också. Samma filter används när du laddar ner CSV-filen.

![Åtgärder per ombud som visar tre nivåer av deltagande](group_participation_report_actions_per_user.png)

<!-- translation-section: voting-record-per-user -->

### Röstningshistorik per användare

Tabellen jämför antalet röster som varje person tilldelats med antalet röster som personen avgett, visar missade röster och markerar personer som avgett alla röster de tilldelats. En person som inte tilldelats några röster markeras inte som att ha avgett alla röster. Anonyma omröstningar ingår inte eftersom anonyma röster inte är kopplade till enskilda väljare.

Aktivera **Endast ombud** för att granska röstningshistoriken för personer som för närvarande är ombud. Samma namn- och ombudsfilter används när du laddar ner CSV-filen.

![Röstningshistorik för ombud som visar tilldelade, avgivna och missade röster](group_participation_report_voting_record.png)

<!-- translation-section: users-per-country -->

### Användare per land

Tabellen visar hur många medlemmar i de valda grupperna som finns i varje land, baserat på deras nuvarande IP-adress.

![Användare per land i de valda grupperna](group_participation_report_users_per_country.png)

<!-- translation-section: actions-per-country -->

### Åtgärder per land

Tabellen grupperar trådar, kommentarer, omröstningar, röster och reaktioner efter det land som identifierats för varje medlem.

![Åtgärder grupperade efter land](group_participation_report_actions_per_country.png)
