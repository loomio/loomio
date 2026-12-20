---
title: Vereisten voor het stemmenaandeel
source_revision: d93e440de695331315771f8508cf917397c142e9
source_file: docs/help/en/user_manual/polls/vote_share_requirements/index.md
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-19'
sections:
  introduction: bfe672c0f61b33dd
  eligible-voters-and-votes-cast: 7c8fcdebbd66f6db
  different-vote-share-requirements: 82feaa7a04c57c6c
  detailed-example: 53178bd6f88ae9b1
  exclude-from-votes-cast: c5ad27129c142f8e
generated:
  introduction: 37559e4d6503d09b
  eligible-voters-and-votes-cast: 1587b94f61fe3e54
  different-vote-share-requirements: ac2f2b0c241d2db0
  detailed-example: aff5618a7b1f3581
  exclude-from-votes-cast: 146879b5c61a176e
title_source: a654891ca817844e
title_generated: 5730833b95912bf9
---

<!-- translation-section: introduction -->

# Vereisten voor het stemmenaandeel

Stel een vereist stemmenaandeel in voor een optie wanneer een voorstel een minimaal percentage steun moet krijgen, of onder een maximaal percentage tegenstemmen moet blijven, om te worden aangenomen.

Je kunt vereisten voor het stemmenaandeel combineren met een [quorum](/en/user_manual/polls/quorum/) om zowel voldoende deelname als een bepaalde verdeling van stemmen te vereisen.

Selecteer in het voorstelformulier het bewerkingspictogram naast een optie.

<!-- translation-section: eligible-voters-and-votes-cast -->

## Kiesgerechtigde kiezers en uitgebrachte stemmen

Het percentage kan worden gebaseerd op **Uitgebrachte stemmen** of **Kiesgerechtigde kiezers**, met een van vier vergelijkingen: **Ten minste**, **Meer dan**, **Niet meer dan** of **Minder dan**.

**Kiesgerechtigde kiezers** zijn alle mensen die over het voorstel mogen stemmen. **Uitgebrachte stemmen** zijn alleen de stemmen die zijn ingediend.

Een vereiste van **Ten minste 75%** van de kiesgerechtigde kiezers wordt gehaald wanneer 75 procent of meer van alle kiesgerechtigde kiezers voor die optie kiest. Een vereiste van **Meer dan 50%** van de uitgebrachte stemmen vereist strikt meer dan de helft van de ingediende stemmen, waardoor een exacte 50–50-verdeling niet wordt gehaald.

Een vereiste op basis van uitgebrachte stemmen beoordeelt alleen ingediende stemmen, ongeacht de totale opkomst. Voeg een [quorum](/en/user_manual/polls/quorum/) toe als jouw proces ook een minimale deelname vereist.

Bij [gewogen stemmen](/en/user_manual/polls/weighted_voting) gebruiken beide grondslagen het stemgewicht. **Uitgebracht stemgewicht** vergelijkt het gewogen totaal van een optie met al het uitgebrachte stemgewicht. **Stemgerechtigd stemgewicht** vergelijkt dit met het stemgewicht van alle kiesgerechtigde kiezers, inclusief mensen die nog niet hebben gestemd. Eén kiezer met 70 van de 100 eenheden stemgerechtigd stemgewicht kan bijvoorbeeld voldoen aan een vereiste van 60 procent instemming op basis van stemgerechtigd stemgewicht.

<!-- translation-section: exclude-from-votes-cast -->

## Een optie uitsluiten van uitgebrachte stemmen

Vink **Uitsluiten van uitgebrachte stemmen** aan bij een antwoordoptie — meestal **Onthouden** — wanneer jouw regels onthoudingen wel meetellen voor de deelname en het quorum, maar buiten het percentage uitgebrachte stemmen laten.

In een voorstel met **Ja**, **Nee** en **Onthouden** betekent het uitsluiten van **Onthouden** van uitgebrachte stemmen en het instellen van **Ja** op **Meer dan 50% van Uitgebrachte stemmen** bijvoorbeeld dat het voorstel wordt aangenomen zodra meer mensen **Ja** stemmen dan **Nee**, ongeacht hoeveel mensen voor **Onthouden** kiezen. Iedereen die **Onthouden** stemt, telt nog steeds mee voor de deelname en het quorum.

Een optie die is uitgesloten van uitgebrachte stemmen kan zelf niet worden getoetst aan **Uitgebrachte stemmen** (of **Uitgebracht stemgewicht**), maar kan nog wel worden getoetst aan **Kiesgerechtigde kiezers** (of **Stemgerechtigd stemgewicht**).

<!-- translation-section: different-vote-share-requirements -->

## Verschillende vereisten voor het stemmenaandeel

Een voorstel kan vereisten hebben voor meer dan één optie. Bijvoorbeeld:

- Minstens 75 procent van de kiesgerechtigde kiezers moet het eens zijn.
- Onthoudingen mogen niet meer dan 30 procent van de uitgebrachte stemmen vormen.
- Veto's mogen niet meer dan 0 procent van de uitgebrachte stemmen vormen.

Een optie instellen op **Niet meer dan 0%** is gebruikelijk. Dit betekent dat het voorstel niet kan worden aangenomen als iemand die optie kiest. Gebruik deze instelling voor **Veto**, zodat één veto het voorstel tegenhoudt. Het ingebouwde sjabloon **Meerderheid** gebruikt **Meer dan 50% van Uitgebrachte stemmen** voor **Ja**.

Bij gewogen stemmen overschrijdt alleen een veto met een positief stemgewicht een vereiste van 0 procent. Een veto met stemgewicht `0` voegt geen stemgewicht toe aan het resultaat.

Je kunt ook vereisten toevoegen aan een [peilingssjabloon](/en/user_manual/polls/poll_templates/), zodat nieuwe voorstellen die met dat sjabloon worden gemaakt deze standaard gebruiken.

<!-- translation-section: detailed-example -->

## Uitgewerkt voorbeeld

All Hands Sailing Club stemt over een voorstel tot statutenwijziging om de jaarlijkse contributie voor 2026–27 vast te stellen op $165 standaard en $75 voor studenten en bij financiële moeilijkheden. Vijf commissieleden mogen stemmen.

De statuten van de club vereisen dat minstens 75 procent van de kiesgerechtigde kiezers het eens is. Ryan bewerkt de optie **Eens** van het voorstel, schakelt het vereiste stemmenaandeel in en stelt dit in op **Minstens 75% van de kiesgerechtigde kiezers**.

![De optie Eens waarvoor minstens 75 procent van de kiesgerechtigde kiezers vereist is, met de keuzelijst voor Kiesgerechtigde kiezers en Uitgebrachte stemmen](./agree-vote-option.png)

Ryan stelt ook een quorum van 60 procent in. Ryan en Jo stemmen op Eens. Alle ingediende stemmen steunen het voorstel, maar vertegenwoordigen slechts 40 procent van de kiesgerechtigde kiezers. Aan geen van beide vereisten is dus voldaan.

![Twee van de vijf mensen hebben op Eens gestemd en aan geen van beide vereisten is voldaan](./first-vote-breakdown.png)

Daarna stemmen Hannah en Tessa op Eens, terwijl Liam op Oneens stemt. Alle vijf mensen hebben gestemd, waardoor het quorum is bereikt, en vier van de vijf kiesgerechtigde kiezers zijn het eens. De instemming van 80 procent ligt boven het vereiste stemmenaandeel van 75 procent, dus bij beide vereisten verschijnt een groen vinkje.

![Alle vijf mensen hebben gestemd en aan beide vereisten is voldaan](./final-vote-breakdown.png)
