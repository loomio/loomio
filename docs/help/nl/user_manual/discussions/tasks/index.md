---
title: Checklists
source_revision: 40c4188d88caa57bdf3a78d639031a03fcee385d
source_file: docs/help/en/user_manual/discussions/tasks/index.md
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-17'
sections:
  introduction: 1ebb4ca7303b08b6
  add-a-checklist: d14d992eb2736e47
  checklists-views: 19f776bd13c84877
  working-with-items: ab69c75e639a4118
  intended-limits: e493e96ae1ac227d
generated:
  introduction: 41f3bfa79649dc04
  add-a-checklist: b1ed5c23fc630806
  checklists-views: 359069c58310f910
  working-with-items: bc4bb3b198e208eb
  intended-limits: 4bdff0ed534b44b9
title_source: 4d03ed9d62c879a9
title_generated: 4d03ed9d62c879a9
---

<!-- translation-section: introduction -->

# Checklists

Met checklists kun je interactieve selectievakjes toevoegen in discussies, reacties, peilingen en conclusies, en vervolgens openstaande items bekijken binnen een groep of die aan jou zijn toegewezen.

Checklists staan direct in je berichten in plaats van in een aparte taakbeheerder. Ze zijn ideaal om afgesproken vervolgstappen vast te leggen naast de context waarin ze zijn besloten — zoals notulen van een vergadering, vervolgstappen in de conclusie van een peiling, voorbereidingslijsten voor een evenement, of om vast te leggen wie zich voor een actie heeft aangemeld.

<!-- translation-section: add-a-checklist -->

## Een checklist toevoegen

Terwijl je een discussie, peiling, conclusie of reactie schrijft, klap je de opmaakwerkbalk uit, selecteer je **Checklist** en typ je elk item naast het bijbehorende selectievakje.

![](tasklist1.png)

Als je in Markdown schrijft, kun je checklists direct maken met de standaard syntaxis voor selectievakjes:

```markdown
- [ ] Open item
- [x] Completed item
- [-] Dismissed item
```

Vermeld een groepslid met **@** in een checklist-item om het aan die persoon toe te wijzen. Wanneer je iemand vermeldt, ontvangt die persoon zoals gebruikelijk een melding en wordt het item toegevoegd aan diens persoonlijke weergave **Checklists**.

![](tasklist2.png)

<!-- translation-section: checklists-views -->

## Weergaven voor Checklists

Loomio verzamelt checklist-items uit niet-vergrendelde threads in twee weergaven, gegroepeerd op de thread, peiling of reactie waarbij ze horen:

- **Alle groepen → Checklists** toont checklist-items uit al je groepen waarin je bent **@vermeld**.
- **Groepspagina → Checklists** toont checklist-items binnen de groep (en optioneel subgroepen), met filters voor status (**Te doen**, **Voltooid**, **Afgewezen** of **Alle**), persoon, subgroep, categorielabel en zoeken.

Elk item linkt direct terug naar het oorspronkelijke bericht, zodat je de omliggende context kunt lezen. Wanneer een thread wordt vergrendeld, verdwijnen de checklist-items automatisch uit de actieve Checklists-weergaven, terwijl ze in de thread zelf behouden blijven.

Groepsadmins kunnen het tabblad Checklists in- of uitschakelen via **Instellingen → Functies**.

![](task_list.png)

<!-- translation-section: working-with-items -->

## Items voltooien, afwijzen en bewerken

![](taskdone.png)

Checklist-items hebben drie statussen, die allemaal direct in de inhoud van het bericht worden opgeslagen:

- **Open (`[ ]`):** verschijnt onder **Te doen** en telt mee voor de badge met openstaande items.
- **Voltooid (`[x]`):** selecteer het selectievakje naast een item tijdens het bewerken, tijdens het lezen van het bericht of vanuit de weergave **Checklists**. Selecteer het opnieuw om het item te heropenen.
- **Afgewezen (`[-]`):** selecteer **Afwijzen** bij een openstaand item in de weergave **Checklists** wanneer het item niet meer nodig is. Het item blijft doorgehaald zichtbaar in het bericht in plaats van vergadernotulen te wissen, en telt niet meer mee als openstaand. Selecteer **Herstellen** in de weergave **Checklists** (of selecteer het afgewezen vakje in het bericht) om het te heropenen.

### Rechten en geschiedenis

- **Afvinken of afwijzen:** Iedereen die het bericht mag bewerken — of iedereen die in dat checklist-item is **@vermeld** — kan het als voltooid markeren, heropenen of afwijzen. Dit betekent dat iemand aan wie een item is toegewezen in de reactie van een ander lid, dat item kan voltooien of afwijzen zonder rechten te hebben om die reactie te bewerken.
- **Bewerken of verwijderen:** Selecteer in de weergave **Checklists** op een kaart **Bewerken** om checklist-items in de oorspronkelijke discussie, peiling of reactie aan te passen of te verwijderen. De knop **Bewerken** verschijnt alleen als je rechten hebt om dat bericht te bewerken.
- **Revisiegeschiedenis:** Omdat checkliststatussen in de inhoud van het bericht worden opgeslagen, wordt het afvinken, afwijzen, bewerken of verwijderen van een item vastgelegd in de revisiegeschiedenis van het bericht.

Checklists worden ook meegenomen in e-mailmeldingen (`☐`, `☑`, `⊘`), chatintegraties en Markdown-exports.

<!-- translation-section: intended-limits -->

## Beoogde beperkingen

Checklists zijn bewust lichtgewicht gehouden zodat Loomio gericht blijft op discussie en besluitvorming in plaats van een projectmanagementsysteem te worden.

- Er zijn geen vervaldatums, automatische herinneringsmails, prioriteiten, afhankelijkheden, Kanban-borden of terugkerende taakworkflows.
- Checklists werken het best voor korte lijsten met concrete vervolgstappen die gekoppeld zijn aan een thread of besluit.
- Als je team project- of sprintbeheer nodig heeft, houd dan het besluit en de hoofdlijnen van de conclusie in Loomio en link naar je eigen projectmanagementtool. Zie [Integraties](/en/user_manual/integrations) om te zien hoe Loomio samenwerkt met andere tools.
