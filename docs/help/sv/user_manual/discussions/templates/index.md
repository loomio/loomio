---
sections:
  introduction: 9b2b30212a057b4b
  how-templates-are-used: 6bcbcf7d83cecae7
  choose-who-is-notified-by-default: efed718b93532a8f
  template-settings: ba3924bb6e9bb057
  example-bottle-trial-review: 2c5feb4748205c7d
  create-a-template: 2399eb2fe26ae39f
  save-an-existing-discussion-as-a-template: cc578f64df6c5ffb
  manage-the-template-list: a65135a80a6893e4
  share-templates-between-groups: 2bff30bad2a0eb4a
  let-members-create-templates: 567aab3252edd71f
  templates-for-non-members: ebaf610bf85e81a9
  related: 6f4cc2ccf8e709d3
generated:
  introduction: e0f0ad02101e9395
  how-templates-are-used: de131fe04b5e24c9
  choose-who-is-notified-by-default: dea739c582fedfe3
  template-settings: 6e44cf4865fefa16
  example-bottle-trial-review: 1f89a20fc8e9d8d6
  create-a-template: e55b5ea6c5d15eb6
  save-an-existing-discussion-as-a-template: adfbfc42e2525203
  manage-the-template-list: 5926b100707ac68d
  share-templates-between-groups: 8ec830a808be60ad
  let-members-create-templates: cc3c759141078f5e
  templates-for-non-members: e60131d82592878d
  related: 5cb237320bff6115
title: Diskussionsmallar
title_source: 5ac608aa42806d13
title_generated: 1f1393b249121b67
source_revision: e644eea096d1edab6d0ad75029c649f2f098772c
source_file: docs/help/en/user_manual/discussions/templates/index.md
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-30'
---

<!-- translation-section: introduction -->

# Diskussionsmallar

Diskussionsmallar hjälper din grupp att starta diskussioner på samma sätt varje gång. En mall kan innehålla en titel, kontext, taggar och instruktioner för den som startar diskussionen. Den anger också standardinställningar, till exempel om hela gruppen ska få en notis och vilka omröstningar som ska föreslås.

Varje ny diskussion i en grupp utgår från en mall. När någon väljer **Starta diskussion** visar Loomio gruppens mallar. Även **Tom mall** är en mall, så din grupp kan ändra dess standardinställningar också.

Mallar passar bra för processer som din grupp upprepar, till exempel projektutvärderingar, rådgivningsprocesser, mötesförberedelser, finansieringsbeslut eller godkännande av dokument. Den som startar diskussionen kan fortfarande redigera allt innan den startas.

<!-- translation-section: how-templates-are-used -->

## Så används mallar

1. En medlem väljer **Starta diskussion** på gruppsidan.
2. Loomio visar gruppens synliga mallar. Varje mall visas med titel och underrubrik.
3. Medlemmen väljer en mall. Loomio öppnar formuläret för en ny diskussion, ifyllt utifrån mallen.
4. Mallens hjälptext visas överst i formuläret som vägledning.
5. Medlemmen redigerar titel, kontext, taggar och inbjudningslista och väljer sedan **Starta diskussion**.

![Lista över gruppens diskussionsmallar som visar mallen Ansökan om regattafinansiering](list.png)

Ändringar i en mall påverkar bara diskussioner som startas efter ändringen. Diskussioner som redan har startats från mallen behåller sitt innehåll och sina inställningar.

<!-- translation-section: choose-who-is-notified-by-default -->

## Välj vilka som får en notis som standard

Inställningen **Bjud in** styr vilka som bjuds in som standard i formuläret för en ny diskussion. Den har två alternativ:

- **Alla i gruppen**: gruppen visas i diskussionsformulärets fält **Bjud in**, och varje medlem får en notis när diskussionen startar.
- **Ingen**: fältet **Bjud in** är tomt från början. Ingen får en notis om inte författaren lägger till personer.

Loomios inbyggda mallar, inklusive **Tom mall**, använder **Alla i gruppen**. Om din grupp inte vill att varje ny diskussion ska skicka en notis till alla medlemmar, redigera mallarna som gruppen använder och ställ in **Bjud in** på **Ingen**.

![Formulär för ny diskussion förifyllt från mallen Ansökan om regattafinansiering](use.png)

Författaren kan alltid ändra inbjudningslistan innan diskussionen startas. Författaren kan ta bort gruppen så att ingen får en notis, eller lägga till enskilda personer i stället. Den här inställningen påverkar bara notiser. Gruppens medlemmar kan fortfarande hitta och läsa diskussionen i gruppen, oavsett vilket alternativ du väljer.

Gruppen läggs bara till i inbjudningslistan när författaren har behörighet att meddela hela gruppen. Gruppadmin och moderatorer kan alltid göra det. Medlemmar kan göra det när [Medlemmar kan meddela alla i gruppen](/en/user_manual/groups/settings/permissions#members-can-notify-everyone-in-the-group) är aktiverat.

<!-- translation-section: template-settings -->

## Mallinställningar

Gruppadmin och moderatorer kan redigera en mall via åtgärdsmenyn bredvid den i mallistan. Formuläret har följande inställningar:

![Formulär för mallinställningar för Ansökan om regattafinansiering](form.png)

- **Malltitel**: det korta namn som visas i mallistan.
- **Mallens underrubrik**: en rad som förklarar när mallen ska användas.
- **Mallhjälp**: instruktioner som visas överst i formuläret för en ny diskussion. Använd hjälptexten för att förklara processen och länka till resurser. Den ingår inte i diskussionen.
- **Grupp**: om mallen startar en diskussion i gruppen eller en direkt diskussion. En direkt diskussion är bara synlig för dem som bjudits in till den.
- **Standardtitel**: en titel som fylls i för varje ny diskussion. Författaren kan redigera den.
- **Exempeltitel**: ett exempel som visas i ett tomt titelfält. Använd det när en standardtitel inte skulle passa alla diskussioner.
- **Taggar**: taggar som läggs till i varje ny diskussion. Författaren kan ta bort dem.
- **Kontext**: diskussionens inledande text. Använd rubriker, frågor eller länkar för att vägleda vad deltagarna skriver.
- **Bjud in**: om alla i gruppen ska bjudas in som standard. Se [Välj vilka som får en notis som standard](#choose-who-is-notified-by-default).
- **Mallar för omröstningar**: omröstningar som föreslås för den här processen. De visas i formuläret för en ny diskussion. De visas också först när någon startar en omröstning i diskussionen. De startar inte automatiskt.
- **Bara en omröstning i taget**: förhindra att en ny omröstning startas innan den pågående omröstningen har stängts. Avmarkerat som standard för nya mallar.
- **Kommentarlängdsgräns**: en valfri maxlängd för kommentarer.
- **Bara admin kan lägga till bilagor**: begränsa möjligheten att lägga till nya filer och bilder i texten till gruppadmin, moderatorer och trådadmin i diskussioner som startas från den här mallen.

Använd en standardtitel bara när den kommer att fortsätta stämma. Skriv annars en exempeltitel som uppmanar författaren att ange vilken utvärdering, period, vilket dokument eller beslut diskussionen gäller.

<!-- translation-section: example-bottle-trial-review -->

## Exempel: ansökan om regattafinansiering

All Hands Sailing Club använder en standardmall varje gång en flotta ansöker om regattafinansiering. Mallen heter "Ansökan om regattafinansiering" och har en standardtitel. Den lägger till taggen "Regatta och finansiering". Mallens kontext innehåller en tabell med budgetsammanfattning och ber om en reservkontroll från kassören före omröstningen. Den rekommenderar en stämningskoll följd av Samtycke.

Det här fungerar som mall eftersom syftet och underlaget är desamma i varje omgång. Bara observationerna och besluten ändras.

<!-- translation-section: create-a-template -->

## Skapa en mall

Gruppadmin och moderatorer kan klicka på **Ny mall** i mallistan. Välj ett exempel från Loomios galleri eller börja med en tom mall, anpassa den och spara den.

Du kan söka eller filtrera i galleriet. Ett exempel läggs till i din grupp först när du sparar det.

<!-- translation-section: save-an-existing-discussion-as-a-template -->

### Spara en befintlig diskussion som mall

Välj **Spara som mall** i åtgärdsmenyn under diskussionens kontext. Den nya mallen behåller diskussionens titel, kontext, taggar och trådinställningar. Lägg till en underrubrik för mallen, granska innehållet och välj **Spara mall**. Den sparade mallen visas i gruppens mallista.

Gruppadmin och moderatorer kan använda den här åtgärden. Medlemmar kan också använda den när [Medlemmar kan skapa mallar](/en/user_manual/groups/settings/permissions#members-can-create-templates) är aktiverat. Åtgärden är tillgänglig för diskussioner i en grupp.

<!-- translation-section: manage-the-template-list -->

## Hantera mallistan

När en grupp skapas lägger Loomio till en uppsättning mallar som passar typen av grupp. Bara **Tom mall** och **Övningsdiskussion** är synliga från början. De andra är dolda, och gruppadmin kan göra dem synliga.

Gruppadmin och moderatorer kan använda åtgärdsmenyn bredvid en mall för att:

- redigera dess innehåll och inställningar;
- dölja den i mallistan;
- göra den synlig via **Dolda mallar**;
- ändra ordningen på synliga mallar (bara gruppadmin);
- exportera den som en JSON-fil; eller
- ta bort den.

Om du döljer en mall finns den kvar för senare användning. Om du tar bort en mall tas inte diskussioner som startats från den bort.

<!-- translation-section: share-templates-between-groups -->

## Dela mallar mellan grupper

Välj **Exportera json** i mallens åtgärdsmeny för att ladda ner den som en fil. För att använda den i en annan grupp väljer du **Ny mall** och sedan **Importera json**. Formuläret öppnas med det importerade innehållet så att du kan granska det innan du sparar.

Länkar till anpassade omröstningsmallar ingår inte i filen. Exportera och importera dessa omröstningsmallar separat.

<!-- translation-section: let-members-create-templates -->

## Låt medlemmar skapa mallar

Som standard kan bara gruppadmin och moderatorer skapa och redigera mallar. En gruppadmin kan aktivera [Medlemmar kan skapa mallar](/en/user_manual/groups/settings/permissions#members-can-create-templates) under **Gruppinställningar** → **Behörigheter**.

När detta är aktiverat kan medlemmar skapa diskussionsmallar och omröstningsmallar och hantera de mallar de själva har skapat. Gruppadmin och moderatorer kan hantera alla anpassade mallar i gruppen. En medlems mall visas i gruppens mallista så snart den har sparats, så kom överens om rutiner för namngivning och granskning innan du aktiverar den här behörigheten.

<!-- translation-section: templates-for-non-members -->

## Mallar för icke-medlemmar

Om **Icke-medlemmar kan starta diskussioner** är aktiverat väljer personer utanför gruppen från samma mallista. Deras diskussionsformulär bjuder aldrig in gruppen som standard. Se [Samla in privata bidrag](/en/user_manual/discussions/private_submissions).

<!-- translation-section: related -->

## Relaterat

- [Mallar för omröstningar](/en/user_manual/polls/poll_templates)
