---
sections:
  introduction: 6faf3959a24d633a
  create-a-poll-template: 0fafc6275b6c9153
  save-a-poll-as-a-template: 36dc7b5d410d0eea
  start-a-new-template: 4f14910d88b22de8
  edit-a-default-template: 6f1e7050d20ed373
  configure-the-template: 5fdb36299dd771b8
  template-title-subtitle-and-help: 5a3f6c78e32fb066
  voting-method: 3ad5838dfcb67da0
  example-title-details-and-tags: 0f0d84a8b9b6ecb2
  response-options: e6ef2fb08eb66840
  duration-and-settings: 9b3c78d3c0d4986a
  manage-the-template-list: a58617ec50baf468
  who-can-manage-templates: 2f0ab3bdaf9d093a
generated:
  introduction: 1ad35017129150de
  create-a-poll-template: 0f45a7ad047a2629
  save-a-poll-as-a-template: 62bdb73153283393
  start-a-new-template: 5fd1d1eaa79265a4
  edit-a-default-template: 2c02574edbeb10fa
  configure-the-template: c2f2e531aeaed89f
  template-title-subtitle-and-help: 81d9f92e9c3d2111
  voting-method: c107bbee95a5a73f
  example-title-details-and-tags: 11df059e8583597d
  response-options: 2ce2a199db985e1a
  duration-and-settings: a493966389dc2f6a
  manage-the-template-list: a72bbc2ca1334a43
  who-can-manage-templates: 12ac8de6d7c31643
title: Omröstningsmallar
title_source: 114cca246e357304
title_generated: 31e8655901d220f4
translated:
  provider: codex/gpt-6.1-sol
  'on': '2026-12-09'
source_revision: 3a3c2bb70baa89a79af7f7fdda4e36919affbcc2
source_file: docs/help/en/user_manual/polls/poll_templates/index.md
---

<!-- translation-section: introduction -->

# Omröstningsmallar

Omröstningsmallar är återanvändbara utgångspunkter som visas när någon väljer **Starta en omröstning** eller **Ny omröstning**. En mall kombinerar en röstningsmetod med förinställd vägledning, svarsalternativ och inställningar.

Använd den här sidan för att ställa in vilka mallar som är tillgängliga för en grupp eller skapa en mall för din egen process. För att välja en mall för en viss omröstning, se [Förslag](../proposals/) eller [Omröstningar](../proposal_types/). För att leda en hel beslutsprocess, se [Fatta beslut](/guides/making-decisions/).

När du startar en omröstning väljer du fliken **Förslag** eller **Omröstning** och en mall som är tillgänglig för gruppen.

Mallen fyller i en introduktion, exempelinnehåll, alternativ och inställningar. Granska och redigera dessa utifrån ditt beslut innan du startar omröstningen. Att redigera en ny omröstning ändrar inte mallen.

<!-- translation-section: create-a-poll-template -->

## Skapa en omröstningsmall

<!-- translation-section: save-a-poll-as-a-template -->

### Spara som mall

För att återanvända ett befintligt förslag eller en befintlig omröstning öppnar du dess åtgärdsmeny och väljer **Spara som mall**.

![Ett förslag med åtgärdsmenyn öppen och Spara som mall markerat](save_as_template.png)

Omröstningsdatum, väljare, röster, resultat och omröstningens slutsats sparas inte i mallen.

<!-- translation-section: start-a-new-template -->

### Skapa en ny mall

Öppna mallistan och välj **Ny mall**. Börja med ett exempel eller en tom mall och välj sedan gruppen som ska använda den.

![](proposal_template_setting.png)

<!-- translation-section: edit-a-default-template -->

### Redigera en standardmall

För att anpassa en standardmall som **Samtycke** öppnar du dess åtgärdsmeny och väljer **Redigera mall**. Det här alternativet är tillgängligt för gruppadmin. När du sparar skapas en anpassad mall för din grupp och standardversionen döljs i gruppens mallista.

![Standardmallen Samtycke med åtgärden Redigera mall synlig](edit_default_template.png)

<!-- translation-section: configure-the-template -->

## Mallinställningar

Ge mallen ett namn och en underrubrik som beskriver när den ska användas. Anpassa övriga fält så att mallen är redo att återanvändas och välj sedan **Spara mall**. Mallen visas då när någon startar ett nytt förslag eller en ny omröstning.

[![Hela mallformuläret för samtyckesprocessen Ändring av policy](poll_template_new.png)](poll_template_new.png)

För fristående omröstningar innebär **Bara admin kan lägga till bilagor** att endast trådadmin och gruppadmin kan lägga till nya filer och infogade bilder, även i röstsvar och svar. Omröstningar i en befintlig tråd följer trådens inställning för bilagor. Ändringar i en mall påverkar bara framtida omröstningar.

<!-- translation-section: template-title-subtitle-and-help -->

### Mallens titel, underrubrik och hjälp

Använd titeln och underrubriken för att förklara när mallen ska väljas. Lägg vägledning om processen, beslutsregler och länkar till resurser i **Mallhjälp**.

<!-- translation-section: voting-method -->

### Röstningsmetod

Välj vad deltagarna behöver uttrycka och hur resultatet ska beräknas:

- **Förslag**: ta ställning till ett påstående med fördefinierade ståndpunkter;
- **Val**: välj ett eller flera alternativ;
- **Poäng**: bedöm varje alternativ på en skala;
- **Fördela**: fördela ett begränsat antal poäng;
- **Rangordning**: ordna alternativen efter preferens;
- **Tidsomröstning**: ange när du är tillgänglig; och
- **STV**: rangordna kandidater i ett proportionellt val med flera vinnare.

När du ändrar röstningsmetoden ändras de fält och den resultatberäkning som är tillgängliga i mallen.

<!-- translation-section: example-title-details-and-tags -->

### Exempeltitel, detaljer och taggar

Använd hjälptexter i exempeltiteln och detaljfältet när varje omröstning behöver olika innehåll. Lägg bara till förinställda kategoritaggar när de gäller varje gång mallen används.

<!-- translation-section: response-options -->

### Svarsalternativ

Metoder som Förslag och Val låter dig ställa in svarsalternativ. Välj pennikonen bredvid ett alternativ för att redigera:

- **Alternativets namn**: den korta svarsetiketten;
- **Ikon**: dess visuella markör;
- **Menande**: vad valet av alternativet uttrycker; och
- **Orsaksfråga**: frågan som visas när någon förklarar sin röst.

![](poll_type_edit_option.png)

Definiera alternativen så att deltagarna kan skilja dem åt utan att gissa. Betydelserna ska stämma överens med de beslutsregler som din grupp faktiskt använder.

<!-- translation-section: duration-and-settings -->

### Varaktighet och inställningar

Ange en standardvaraktighet som passar de flesta användningar av mallen. Författaren kan ändra stängningstiden för en enskild omröstning.

Andra standardinställningar styr resultatens synlighet, anonym röstning, [viktad röstning](../weighted_voting/), krav på anledning till rösten, påminnelser, kvorum och beteenden som är specifika för metoden. Se [Inställningar för förslag och omröstningar](../settings/) för mer information.

<!-- translation-section: manage-the-template-list -->

## Hantera mallar

Använd åtgärdsmenyn bredvid en mall för att:

- **Redigera** dess återanvändbara innehåll och standardinställningar;
- **Flytta** den till en annan plats i listan;
- **Dölj** den för personer som startar omröstningar; eller
- **Radera** en anpassad mall som inte längre behövs.

![Gruppens mallista med åtgärdsmenyn öppen för samtyckesprocessen Ändring av policy](template_manage.png)

Välj **Visa dolda mallar** för att granska eller återställa dolda mallar. Du kan dölja eller anpassa standardmallar för din grupp, men du kan inte radera dem.

Att ändra en mall påverkar inte förslag eller omröstningar som redan har startats från den.

<!-- translation-section: who-can-manage-templates -->

### Vem kan hantera mallar

Gruppadmin kan skapa och hantera alla omröstningsmallar i sin grupp. De kan aktivera **Medlemmar kan skapa mallar** under **Gruppinställningar** → **Behörigheter**. När inställningen är aktiverad kan medlemmar skapa mallar och hantera mallar som de själva har skapat.
