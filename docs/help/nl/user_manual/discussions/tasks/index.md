---
title: Checklists
source_revision: 4b9b6ff229566ea03eb7e82e56e253145d4aeb91
source_file: docs/help/en/user_manual/discussions/tasks/index.md
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-20'
sections:
  introduction: 1ebb4ca7303b08b6
  add-a-checklist: d6bdf10fa968fe57
  checklists-views: b9d2b04272de5769
  working-with-items: d74545d03e449a0c
  intended-limits: 2957594922ce7fe1
generated:
  introduction: 6f5946ad48176a35
  add-a-checklist: b0fca7d5515482fc
  checklists-views: 0a9b546d4b12b3cb
  working-with-items: 8a47269e035c25a0
  intended-limits: 715ada6cbf244504
title_source: 4d03ed9d62c879a9
title_generated: 4d03ed9d62c879a9
---

<!-- translation-section: introduction -->

# Checklists

Met checklists kun je interactieve aankruisvakjes toevoegen aan discussies, reacties, peilingen en conclusies, en vervolgens openstaande items bekijken binnen een groep of items die aan jou zijn toegewezen.

Checklists staan in je berichten in plaats van in een aparte taakbeheerder. Ze zijn vooral geschikt om afgesproken vervolgstappen direct bij de context te houden waarin ze zijn besloten — zoals vergadernotulen, vervolgstappen in de conclusie van een peiling, lijsten voor evenementvoorbereiding of het vastleggen wie zich vrijwillig heeft aangemeld voor een actie.

<!-- translation-section: add-a-checklist -->

## Een checklist toevoegen

Klap tijdens het schrijven van een discussie, peiling, conclusie of reactie de opmaakwerkbalk uit, selecteer **Checklist** en typ vervolgens elk item naast het bijbehorende aankruisvakje.

Als je in Markdown schrijft, kun je checklists direct maken met standaard aankruisvakjessyntaxis:

```markdown
- [ ] Open item
- [x] Completed item
- [-] Dismissed item
```

Vermeld een groepslid met **@** in een checklistitem om het aan diegene toe te wijzen. Wanneer je iemand vermeldt, ontvangt die persoon zoals gebruikelijk een melding en wordt het item toegevoegd aan diens persoonlijke weergave **Checklists**.

Voeg een of meer datums in de indeling `YYYY-MM-DD` (bijvoorbeeld `2026-12-18`, of zowel een herinneringsdatum als een vervaldatum) toe aan een toegewezen checklistitem om om 07:00 uur op elke datum in de tijdzone van de toegewezen gebruiker een melding in te plannen, maar alleen als het item niet als voltooid of afgewezen is gemarkeerd. Meldingen volgen de meldingsvoorkeuren van de gebruiker voor de thread, de groep en het account, datums in andere indelingen (zoals `Dec 18`) plannen geen herinneringen in, en groepen waarin Checklists is uitgeschakeld negeren datumherinneringen.

![Opmaakwerkbalk met Checklist gemarkeerd en een toegewezen checklistitem voor een regatta](tasklist2.png)

<!-- translation-section: checklists-views -->

## Weergaven voor Checklists

Loomio verzamelt checklistitems uit ontgrendelde threads in twee weergaven, gegroepeerd op de thread, peiling of reactie waartoe ze behoren:

- **Alle groepen → Checklists** toont standaard checklistitems uit al je groepen waarin je bent **@vermeld**, met een filter om over te schakelen naar **Uit mijn berichten** of **Toegewezen of uit mijn berichten**.
- **Groepspagina → Checklists** toont checklistitems uit de groep (en optioneel subgroepen), met filters voor status (**Te doen**, **Voltooid**, **Afgewezen** of **Alle**), persoon, subgroep, categorielabel en zoeken.

Elk item linkt direct terug naar het oorspronkelijke bericht, zodat je de omliggende context kunt lezen. Threads en berichten met checklists tonen ook een compacte voltooiingsteller (zoals **2/5**) op threadvoorbeelden, kopteksten van items en Checklists-kaarten, waarbij openstaande en voltooide items worden meegeteld en afgewezen items buiten beschouwing blijven. Wanneer een thread wordt vergrendeld, verdwijnen de bijbehorende checklistitems automatisch uit de actieve Checklists-weergaven, terwijl ze in de thread behouden blijven.

Groepsadmins kunnen het tabblad Checklists in- of uitschakelen via **Instellingen → Functies**.

![Dashboardpagina Checklists met openstaande en voltooide regatta-items en filters](task_list.png)

<!-- translation-section: working-with-items -->

## Items voltooien, afwijzen en bewerken

![Weergegeven threadcontext met een voltooid en afgevinkt checklistitem](taskdone.png)

Checklistitems hebben drie statussen, die allemaal direct in de inhoud van het bericht worden opgeslagen:

- **Open (`[ ]`):** verschijnt onder **Te doen** en telt mee voor de teller van openstaande items.
- **Voltooid (`[x]`):** selecteer het aankruisvakje naast een item tijdens het bewerken, tijdens het lezen van het bericht of vanuit de weergave **Checklists**. Selecteer het opnieuw om het item te heropenen.
- **Afgewezen (`[-]`):** selecteer **Afwijzen** bij een openstaand item in de weergave **Checklists** wanneer een item niet meer nodig is. Het item blijft doorgestreept zichtbaar in het bericht in plaats van vergadernotulen te wissen, en telt niet langer mee als openstaand. Selecteer **Herstellen** in de weergave **Checklists** (of selecteer het afgewezen vakje in het bericht) om het te heropenen.

### Rechten en geschiedenis

- **Afvinken of afwijzen:** Iedereen die het bericht kan bewerken — of iedereen die is **@vermeld** in dat checklistitem — kan het als voltooid markeren, heropenen of afwijzen. Dit betekent dat iemand die een item toegewezen krijgt in de reactie van een ander lid, dit kan voltooien of afwijzen zonder rechten nodig te hebben om die reactie te bewerken.
- **Bewerken of verwijderen:** Selecteer in de weergave **Checklists** de optie **Bewerken** op een kaart om checklistitems in de oorspronkelijke discussie, peiling of reactie aan te passen of te verwijderen. De knop **Bewerken** verschijnt alleen wanneer je rechten hebt om dat bericht te bewerken.
- **Revisiegeschiedenis:** Omdat de statussen van checklists in de inhoud van het bericht worden opgeslagen, wordt het afvinken, afwijzen, bewerken of verwijderen van een item vastgelegd in de revisiegeschiedenis van het bericht.

Checklists worden ook meegenomen in e-mailmeldingen (`☐`, `☑`, `⊘`), chatintegraties en Markdown-exports.

<!-- translation-section: intended-limits -->

## Beoogde grenzen

Checklists zijn bewust lichtgewicht gehouden, zodat Loomio gericht blijft op discussie en besluitvorming in plaats van een projectmanagementsysteem te worden.

- Er zijn geen datumkiezers, aangepaste herinneringsschema's, prioriteiten, afhankelijkheden, Kanban-borden of terugkerende taakworkflows.
- Checklists werken het best voor korte lijsten met concrete vervolgstappen die gekoppeld zijn aan een thread of besluit.
- Als je team project- of sprinttracking nodig heeft, houd het besluit en de conclusie op hoofdlijnen dan in Loomio en link naar je eigen projectmanagementtool. Zie [Integraties](/en/user_manual/integrations) om te zien hoe Loomio samenwerkt met andere tools.
