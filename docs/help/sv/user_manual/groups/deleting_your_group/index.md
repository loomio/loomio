---
sections:
  introduction: 4b1f2591fa0273ec
  group-data-is-permanently-deleted-after-90-days: 0e03cd613e5d1868
generated:
  introduction: ce8f1287fded8b7a
  group-data-is-permanently-deleted-after-90-days: 261df1c032369bf3
title: Ta bort din grupp
title_source: 9a0868f49f1262ea
title_generated: 9ccf092f9f982e1a
source_revision: 3a3c2bb70baa89a79af7f7fdda4e36919affbcc2
source_file: docs/help/en/user_manual/groups/deleting_your_group/index.md
translated:
  provider: codex/gpt-6.1-sol
  'on': '2026-12-09'
---

<!-- translation-section: introduction -->

# Ta bort din grupp

Bara en gruppadmin kan ta bort en grupp. När du tar bort en grupp upphör åtkomsten omedelbart, och alla data i gruppen och dess undergrupper schemaläggs för permanent radering efter 90 dagar.

Innan du tar bort en grupp, [exportera gruppens data](/en/user_manual/groups/data_export) och ladda ner alla uppladdade filer du vill behålla.

För att ta bort en grupp, öppna **Inställningar** på gruppsidan och välj **Ta bort grupp**.

![Åtgärden Ta bort grupp på inställningssidan för Oatmilk Cooperative](group_delete_group.png)

Ange gruppens identifierare för att bekräfta borttagningen.

![Bekräftelseformulär som kräver identifieraren för Oatmilk Cooperative](group_delete_group_confirm.png)

När du bekräftar borttagningen:

- Gruppen och dess undergrupper döljs omedelbart. Medlemmar och gruppadmin förlorar åtkomsten till att visa, delta i eller exportera innehåll, inklusive omröstningar som öppnas via sparade länkar.
- Väntande aktivitetsnotiser och påminnelser om omröstningar för gruppen och dess undergrupper stoppas, men meddelanden som redan håller på att skickas kan fortfarande komma fram.
- Din Loomio-prenumeration avslutas.
- Direkta diskussioner och omröstningar utanför gruppen påverkas inte.

Loomio skickar också ett varningsmejl med antalet undergrupper, medlemmar, diskussioner, omröstningar och kommentarer i gruppen. Om du tog bort gruppen av misstag eller fortfarande behöver exportera dess data, svara på mejlet eller kontakta oss inom 90 dagar för att återställa åtkomsten.

<!-- translation-section: group-data-is-permanently-deleted-after-90-days -->

## Gruppens data raderas permanent efter 90 dagar

Efter 90 dagar raderar Loomio permanent alla trådar, omröstningar, filer och allt annat innehåll i gruppen och dess undergrupper. Detta går inte att ångra.
