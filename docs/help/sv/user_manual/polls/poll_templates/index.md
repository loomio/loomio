---
sections:
  introduction: 6369d1f51634d37d
  create-a-poll-template: 0fafc6275b6c9153
  save-a-poll-as-a-template: 8c3c4cd3127a2d75
  start-a-new-template: 59c0a1a61246a7a4
  edit-a-default-template: '055408064ba78e41'
  configure-the-template: ab42ea306fb376f1
  template-title-subtitle-and-help: 21d104c88e7e0730
  voting-method: e595e2b3c2f6d56c
  example-title-details-and-tags: 593ed99e29c34990
  response-options: 6385d94edae805b2
  duration-and-settings: ef808a63ad199637
  manage-the-template-list: c24f258c750fcfed
  who-can-manage-templates: 6f967b2e58443784
generated:
  introduction: 5c45f05cf1da638c
  create-a-poll-template: 0f45a7ad047a2629
  save-a-poll-as-a-template: 38c9291963bed67c
  start-a-new-template: 350de357a7ac04d5
  edit-a-default-template: 63f088a34fbc654b
  configure-the-template: 5758dd3fc86c7653
  template-title-subtitle-and-help: 01aab5f33aad5549
  voting-method: 3ad5ff6010050ce2
  example-title-details-and-tags: a793ba8e11ad172a
  response-options: 915a333ff4c79f61
  duration-and-settings: f23e9b7164c8b8de
  manage-the-template-list: 9f3107dec6062a63
  who-can-manage-templates: 5dd5b3d4f434dcd8
title: Omröstningsmallar
title_source: 114cca246e357304
title_generated: 31e8655901d220f4
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-30'
source_revision: e644eea096d1edab6d0ad75029c649f2f098772c
source_file: docs/help/en/user_manual/polls/poll_templates/index.md
needs_review:
  duration-and-settings: use "kvorum" instead of "quorum" for "quorum"
---

<!-- translation-section: introduction -->

# Omröstningsmallar

Varje omröstning i Loomio följer samma arbetsflöde: bjuda in väljare, skicka påminnelser, samla in röster och anledningar, stänga omröstningen och dela en slutsats. En **omröstningsmall** samlar alla inställningar för ett återkommande beslut i en återanvändbar utgångspunkt: röstningsmetod, platshållare för titel, detaljfrågor, svarsalternativ, varaktighet, påminnelser, målgrupp av väljare, kvorum och krav för godkännande.

När någon väljer **Starta en omröstning** eller **Ny omröstning** visas gruppens aktiva mallar. Nya grupper börjar med tre standardmallar – **Förslag**, **Flerval** och **Tidsomröstning** – så att det är enkelt att komma igång. När du väljer en mall fylls dess sparade vägledning, alternativ och inställningar i, som du kan anpassa för den specifika omröstningen utan att ändra själva mallen.

Använd den här sidan för att spara gruppens egna beslutsprocesser som mallar, lägga till fler metoder från **Galleri med omröstningsmallar** eller organisera gruppens mallista. Om du vill jämföra röstningsmetoder först, se [Förslag och omröstningar](/en/user_manual/polls/intro_to_decisions).

<!-- translation-section: create-a-poll-template -->

## Skapa en omröstningsmall

<!-- translation-section: save-a-poll-as-a-template -->

### Spara en riktig omröstning som mall

Det enklaste sättet att bygga mallar för din grupp är utifrån ett verkligt beslut som fungerade bra. Börja med en standardmall som **Förslag**, anpassa detaljerna, svarsalternativen, varaktigheten, kvorum eller påminnelser för en faktisk omröstning och genomför den med din grupp.

När omröstningen stänger och du delar en slutsats visas **Spara som mall** direkt i omröstningens åtgärdsfält (för omröstningar som inte redan har skapats från en anpassad mall). Du kan också välja **Spara som mall** från åtgärdsmenyn (`...`) i vilken omröstning som helst när som helst.

När du sparar från en omröstning kopieras dess återanvändbara inställningar och alternativ, standardvaraktigheten beräknas utifrån hur länge omröstningen pågick och omröstningens titel flyttas till **Platshållare för titel** så att du inte råkar få med en engångstitel i framtida omröstningar. Omröstningsdatum, väljare, röster, resultat och slutsats sparas inte. Ge mallen ett återanvändbart namn, generalisera eventuella beslutsspecifika detaljer och välj **Spara mall**.

<!-- translation-section: start-a-new-template -->

### Bläddra i Galleri med omröstningsmallar eller börja från scratch

Välj **Bläddra bland fler mallar** under gruppens mallar för att öppna **Galleri med omröstningsmallar**. Från galleriet kan du:

- klicka på en utvald mall för **Förslag** (**Förslag**, **Sense check**, **Samtycke**, **Konsensus** eller **Majoritet**) eller en metod under **Omröstning** (**Flerval**, **Tidsomröstning**, **Rangordning**, **Betygsomröstning**, **Prickomröstning**, **Val** eller **O.s.a. för händelse**) för att starta en engångsomröstning direkt;
- välja **Lägg till i grupp** bredvid valfri mall i galleriet för att granska, anpassa och spara en kopia i gruppens mallista;
- välja **Ny mall** högst upp i galleriet för att bygga en anpassad mall från grunden; eller
- välja **Importera JSON** längst ned i galleriet för att importera en mall som exporterats från en annan grupp.

![Listan över omröstningsmallar med knappen Ny mall markerad](proposal_template_setting.png)

<!-- translation-section: edit-a-default-template -->

### Redigera en standardmall

För att anpassa en av gruppens standardmallar (till exempel lägga till en kvorumregel eller ändra standardvaraktigheten för **Förslag**) öppnar du dess åtgärdsmeny (`...`) och väljer **Redigera mall**. När du sparar skapas en anpassad mall för din grupp som ersätter standardversionen i gruppens lista.

<!-- translation-section: configure-the-template -->

## Mallinställningar

Ge mallen ett namn och en underrubrik som gör det tydligt när den ska väljas. Anpassa övriga fält så att mallen speglar hur din grupp fattar den typen av beslut och välj sedan **Spara mall**.

![Formuläret för omröstningsmallen Regatta funding motion med titel, underrubrik, hjälptext och röstningsmetod](poll_template_new.png)

För fristående omröstningar innebär **Bara admin kan lägga till bilagor** att endast gruppadmin, moderatorer och trådadmin kan lägga till nya filer och infogade bilder (även i röstsvar och svar). Omröstningar i en befintlig tråd följer trådens inställning för bilagor. Ändringar i en mall påverkar bara framtida omröstningar.

<!-- translation-section: template-title-subtitle-and-help -->

### Mallens titel, underrubrik och hjälp

Använd mallens namn och underrubrik för att förklara när någon ska välja den här mallen från **Starta en omröstning**. Lägg vägledning om processen, beslutsregler och länkar till gruppens policyer i **Mallhjälp** – den visas högst upp i omröstningsformuläret när någon använder mallen.

<!-- translation-section: voting-method -->

### Röstningsmetod

Välj hur deltagarna svarar och hur Loomio beräknar resultatet:

- [Förslag](/en/user_manual/polls/proposals): ta ställning till ett påstående eller ett handlingsförslag med fördefinierade ståndpunkter;
- [Flerval](/en/user_manual/polls/choose): välj ett eller flera alternativ från en lista;
- [Tidsomröstning](/en/user_manual/polls/meeting_polls): ange tillgänglighet för olika tidpunkter;
- [Rangordning](/en/user_manual/polls/rank): ordna alternativen efter preferens;
- [Betygsomröstning](/en/user_manual/polls/score): betygsätt varje alternativ på en numerisk skala;
- [Prickomröstning](/en/user_manual/polls/allocate): fördela en begränsad budget av poäng;
- [Val](/en/user_manual/polls/stv): rangordna kandidater i ett val med enkel överförbar röst (STV); och
- [O.s.a. för händelse](/en/user_manual/polls/events): schemalägg en händelse och bekräfta vilka som kommer.

När du ändrar röstningsmetoden uppdateras de fält och resultatregler som är tillgängliga i mallen.

<!-- translation-section: example-title-details-and-tags -->

### Standardtitel, platshållare för titel, detaljer och taggar

Lämna **Standardtitel** tomt och använd **Platshållare för titel** för ett exempel när varje omröstning behöver en egen titel. Använd **Detaljer** för återkommande frågor eller rubriker (som bakgrund, beslut och konsekvenser) som hjälper författare att skriva tydliga förslag. Lägg bara till förinställda kategoritaggar när de gäller varje gång mallen används.

<!-- translation-section: response-options -->

### Svarsalternativ

Metoder som Förslag och Flerval låter dig definiera förinställda svarsalternativ. Välj pennikonen bredvid ett alternativ för att redigera:

- **Alternativets namn**: den korta svarsetiketten;
- **Ikon**: dess visuella markör;
- **Menande**: vad valet av alternativet uttrycker;
- **Orsaksfråga**: frågan som visas när någon förklarar sin röst; och
- **Resultatregler**: valfria [krav på röstandel](/en/user_manual/polls/vote_share_requirements) eller **Undanta från avgivna röster** (används för **Avstå** så att nedlagda röster räknas mot kvorum utan att späda ut röstandelen).

Definiera alternativen så att deltagarna kan skilja dem åt utan att gissa, och anpassa formuleringen till de beslutsregler som din grupp faktiskt använder.

<!-- translation-section: duration-and-settings -->

### Varaktighet och inställningar

Ange en standardvaraktighet som passar de flesta användningar av mallen. Författare kan ändå justera stängningstiden för en enskild omröstning.

Använd **Vem kan rösta?** för att välja vilken målgrupp som är förvald i steg 2 (**Väljare**) när någon startar en omröstning från den här mallen: **Alla i gruppen**, **Delegater** eller **Endast valda personer**. Se [Hantera väljare](/en/user_manual/polls/manage_voters).

Andra standardinställningar styr resultatens synlighet, [anonym röstning](/en/user_manual/polls/anonymous_voting), [viktad röstning](/en/user_manual/polls/weighted_voting), krav på anledning till rösten, påminnelser, [kvorum](/en/user_manual/polls/quorum), [krav på röstandel](/en/user_manual/polls/vote_share_requirements) och beteenden som är specifika för metoden. Se [Inställningar för förslag och omröstningar](/en/user_manual/polls/settings) för mer information.

<!-- translation-section: manage-the-template-list -->

## Hantera mallar

Från **Starta en omröstning** eller **Ny omröstning** öppnar du åtgärdsmenyn (`...`) bredvid en mall för att:

- **Redigera mall** för att uppdatera dess återanvändbara innehåll och standardinställningar;
- **Göra en kopia** för att skapa en variant av en anpassad mall för en liknande process;
- **Exportera JSON** för att säkerhetskopiera eller dela mallen med en annan grupp;
- **Ordna om** för att dra mallarna till den ordning som din grupp använder oftast; eller
- **Ta bort** för att ta bort mallen från gruppens mallista.

![Gruppens mallista med åtgärdsmenyn öppen för Regatta funding motion](template_manage.png)

Att ta bort en mall håller gruppens lista under **Starta en omröstning** fokuserad utan att du förlorar ditt arbete:

- Borttagna inbyggda mallar finns kvar i **Galleri med omröstningsmallar** under **Förslag** eller **Omröstningar** om du vill lägga till dem senare.
- Borttagna anpassade mallar finns kvar under **Anpassade mallar** i **Galleri med omröstningsmallar**, där du kan välja **Lägg till i grupp** för att återställa dem eller välja papperskorgsikonen för att radera dem permanent.

Att redigera, ta bort eller radera en mall ändrar aldrig förslag eller omröstningar som redan har startats från den.

<!-- translation-section: who-can-manage-templates -->

### Vem kan hantera mallar

Gruppadmin och moderatorer kan skapa och hantera omröstningsmallar i sin grupp, medan gruppadmin hanterar synlighet och ordning för standardmallar. Gruppadmin kan också aktivera [Medlemmar kan skapa mallar](/en/user_manual/groups/settings/permissions#members-can-create-templates) under **Gruppinställningar** → **Behörigheter** så att medlemmar kan skapa mallar och hantera dem som de själva har skapat.
