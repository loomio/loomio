---
sections:
  introduction: c2a55b2c0f589e31
  create-a-poll-template: 0fafc6275b6c9153
  save-a-poll-as-a-template: f7ef585046189deb
  start-a-new-template: 2befd7a648b200f3
  edit-a-default-template: 1b5ee9581264bcc9
  configure-the-template: 3c475f5b34fb061d
  template-title-subtitle-and-help: 5a3f6c78e32fb066
  voting-method: ebecce52dbc94749
  example-title-details-and-tags: 0f0d84a8b9b6ecb2
  response-options: 23c2535aeeb6fe69
  duration-and-settings: 97c3efd93eddffa0
  manage-the-template-list: 6cf67eb9842fc1b3
  who-can-manage-templates: 2f0ab3bdaf9d093a
generated:
  introduction: ce50d870963e721b
  create-a-poll-template: 0f45a7ad047a2629
  save-a-poll-as-a-template: 21984df152c35d30
  start-a-new-template: d244c94e7d5412ea
  edit-a-default-template: 31ab2487b01f799b
  configure-the-template: d2289e2fc2da2dd1
  template-title-subtitle-and-help: 81d9f92e9c3d2111
  voting-method: 276f2c050569d579
  example-title-details-and-tags: 11df059e8583597d
  response-options: b6f54fcd8ad390d0
  duration-and-settings: 901e70d7324f824c
  manage-the-template-list: e13999bd19011f62
  who-can-manage-templates: 12ac8de6d7c31643
title: Omröstningsmallar
title_source: 114cca246e357304
title_generated: 31e8655901d220f4
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-21'
source_revision: 71806cdae01715d0b92e9b60aa406876cea145fc
source_file: docs/help/en/user_manual/polls/poll_templates/index.md
needs_review:
  duration-and-settings: use "kvorum" instead of "quorum" for "quorum"
---

<!-- translation-section: introduction -->

# Omröstningsmallar

Omröstningsmallar är återanvändbara utgångspunkter som visas när någon väljer **Starta en omröstning** eller **Ny omröstning**. En mall kombinerar en röstningsmetod med förinställd vägledning, svarsalternativ och inställningar.

Använd den här sidan för att ställa in vilka mallar som är tillgängliga för en grupp eller skapa en mall för din egen process. För att välja en mall för en viss omröstning, se [Förslag](../proposals/) eller [Omröstningar](../proposal_types/). För att leda en hel beslutsprocess, se [Fatta beslut](/guides/making-decisions/).

När du startar en omröstning väljer du en mall från avsnittet **Förslag** eller **Omröstningar**.

Mallen fyller i en introduktion, exempelinnehåll, alternativ och inställningar. Granska och redigera dessa utifrån ditt beslut innan du startar omröstningen. Att redigera en ny omröstning ändrar inte mallen.

<!-- translation-section: create-a-poll-template -->

## Skapa en omröstningsmall

<!-- translation-section: save-a-poll-as-a-template -->

### Spara som mall

För att återanvända ett befintligt förslag eller en befintlig omröstning öppnar du dess åtgärdsmeny och väljer **Spara som mall**.

Omröstningsdatum, väljare, röster, resultat och omröstningens slutsats sparas inte i mallen.

<!-- translation-section: start-a-new-template -->

### Skapa en ny mall

Öppna mallistan och välj **Ny mall**. Börja med ett exempel eller en tom mall och välj sedan gruppen som ska använda den.

![Listan över omröstningsmallar med knappen Ny mall markerad](proposal_template_setting.png)

<!-- translation-section: edit-a-default-template -->

### Redigera en standardmall

För att anpassa en standardmall som **Samtycke** öppnar du dess åtgärdsmeny och väljer **Redigera mall**. Det här alternativet är tillgängligt för gruppadmin. När du sparar skapas en anpassad mall för din grupp och standardversionen döljs i gruppens mallista.

<!-- translation-section: configure-the-template -->

## Mallinställningar

Ge mallen ett namn och en underrubrik som beskriver när den ska användas. Anpassa övriga fält så att mallen är redo att återanvändas och välj sedan **Spara mall**. Mallen visas då när någon startar ett nytt förslag eller en ny omröstning.

![Formuläret för omröstningsmallen Regatta funding motion med titel, underrubrik, hjälptext och röstningsmetod](poll_template_new.png)

För fristående omröstningar innebär **Bara admin kan lägga till bilagor** att endast trådadmin och gruppadmin kan lägga till nya filer och infogade bilder, även i röstsvar och svar. Omröstningar i en befintlig tråd följer trådens inställning för bilagor. Ändringar i en mall påverkar bara framtida omröstningar.

<!-- translation-section: template-title-subtitle-and-help -->

### Mallens titel, underrubrik och hjälp

Använd titeln och underrubriken för att förklara när mallen ska väljas. Lägg vägledning om processen, beslutsregler och länkar till resurser i **Mallhjälp**.

<!-- translation-section: voting-method -->

### Röstningsmetod

Välj vad deltagarna behöver uttrycka och hur resultatet ska beräknas:

- **Förslag**: ta ställning till ett påstående med fördefinierade ståndpunkter;
- **Flerval**: välj ett eller flera alternativ;
- **Tidsomröstning**: ange när du är tillgänglig;
- **O.s.a. för händelse**: schemalägg en händelse och bekräfta vilka som kommer;
- **Prickomröstning**: fördela ett begränsat antal poäng;
- **Betygsomröstning**: betygsätt varje alternativ på en skala;
- **Rangordning**: ordna alternativen efter preferens; och
- **Val**: rangordna kandidater i ett val med enkel överförbar röst (STV).

När du ändrar röstningsmetoden ändras de fält och den resultatberäkning som är tillgängliga i mallen.

<!-- translation-section: example-title-details-and-tags -->

### Exempeltitel, detaljer och taggar

Använd hjälptexter i exempeltiteln och detaljfältet när varje omröstning behöver olika innehåll. Lägg bara till förinställda kategoritaggar när de gäller varje gång mallen används.

<!-- translation-section: response-options -->

### Svarsalternativ

Metoder som Förslag och Flerval låter dig ställa in svarsalternativ. Välj pennikonen bredvid ett alternativ för att redigera:

- **Alternativets namn**: den korta svarsetiketten;
- **Ikon**: dess visuella markör;
- **Menande**: vad valet av alternativet uttrycker; och
- **Orsaksfråga**: frågan som visas när någon förklarar sin röst.

Definiera alternativen så att deltagarna kan skilja dem åt utan att gissa. Betydelserna ska stämma överens med de beslutsregler som din grupp faktiskt använder.

<!-- translation-section: duration-and-settings -->

### Varaktighet och inställningar

Ange en standardvaraktighet som passar de flesta användningar av mallen. Författaren kan ändra stängningstiden för en enskild omröstning.

Använd **Vem kan rösta?** för att välja vilken målgrupp som är förvald i steg 2 (**Väljare**) när någon startar en omröstning från den här mallen: **Alla i gruppen**, **Delegater** eller **Endast valda personer**. Se [Hantera väljare](../manage_voters/).

Andra standardinställningar styr resultatens synlighet, anonym röstning, [viktad röstning](../weighted_voting/), krav på anledning till rösten, påminnelser, [kvorum](../quorum/), [krav på röstandel](../vote_share_requirements/) och beteenden som är specifika för metoden. Se [Inställningar för förslag och omröstningar](../settings/) för mer information.

<!-- translation-section: manage-the-template-list -->

## Hantera mallar

Använd åtgärdsmenyn bredvid en mall för att:

- **Redigera** dess återanvändbara innehåll och standardinställningar;
- **Flytta** den till en annan plats i listan;
- **Dölj** den för personer som startar omröstningar; eller
- **Radera** en anpassad mall som inte längre behövs.

![Gruppens mallista med åtgärdsmenyn öppen för Regatta funding motion](template_manage.png)

Välj **Visa dolda mallar** för att granska eller återställa dolda mallar. Du kan dölja eller anpassa standardmallar för din grupp, men du kan inte radera dem.

Att ändra en mall påverkar inte förslag eller omröstningar som redan har startats från den.

<!-- translation-section: who-can-manage-templates -->

### Vem kan hantera mallar

Gruppadmin kan skapa och hantera alla omröstningsmallar i sin grupp. De kan aktivera **Medlemmar kan skapa mallar** under **Gruppinställningar** → **Behörigheter**. När inställningen är aktiverad kan medlemmar skapa mallar och hantera mallar som de själva har skapat.
