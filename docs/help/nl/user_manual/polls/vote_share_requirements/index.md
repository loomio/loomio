---
title: Vereisten voor het stemmenaandeel
source_revision: 71806cdae01715d0b92e9b60aa406876cea145fc
source_file: docs/help/en/user_manual/polls/vote_share_requirements/index.md
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-21'
sections:
  introduction: bfe672c0f61b33dd
  eligible-voters-and-votes-cast: 7c8fcdebbd66f6db
  different-vote-share-requirements: 82feaa7a04c57c6c
  detailed-example: 6d0ad050c296a5ae
  exclude-from-votes-cast: acfd9289bb6199b7
generated:
  introduction: 37559e4d6503d09b
  eligible-voters-and-votes-cast: 1587b94f61fe3e54
  different-vote-share-requirements: ac2f2b0c241d2db0
  detailed-example: b4b0a2364fcc6d43
  exclude-from-votes-cast: 6859cd6a4356cdce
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

Vink **Alleen meetellen voor quorum** aan bij een **Onthouden**-optie wanneer jouw regels onthoudingen meetellen voor de deelname en het quorum zonder het percentage uitgebrachte stemmen voor andere opties te verwateren.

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

De statuten van de club vereisen een **quorum van 60 procent** (ten minste drie van de vijf leden die stemmen) en **ten minste 75 procent van de uitgebrachte stemmen** die het eens zijn. Ryan bewerkt de optie **Eens** van het voorstel, schakelt het vereiste stemmenaandeel in en stelt dit in op **Ten minste 75% van de uitgebrachte stemmen**.

![De optie Eens waarvoor ten minste 75 procent van de uitgebrachte stemmen vereist is, met de keuzelijst voor Uitgebrachte stemmen en Kiesgerechtigde kiezers](./agree-vote-option.png)

Ryan stelt ook een quorum van 60 procent in. Ryan en Jo stemmen op Eens. **Eens** bereikt 100 procent van de uitgebrachte stemmen — waarmee aan het vereiste stemmenaandeel van 75 procent is voldaan — maar de opkomst is slechts 40 procent, dus het quorum van 60 procent is nog niet bereikt.

![Twee van de vijf mensen hebben op Eens gestemd, waarmee aan het vereiste stemmenaandeel van 75 procent is voldaan maar niet aan het quorum van 60 procent](./first-vote-breakdown.png)

Daarna stemmen Hannah en Tessa op Eens, terwijl Liam op Oneens stemt. Alle vijf mensen hebben gestemd (100 procent opkomst, waarmee het quorum van 60 procent is bereikt) en vier van de vijf uitgebrachte stemmen zijn het eens (80 procent, wat boven het vereiste stemmenaandeel van 75 procent ligt), dus bij beide vereisten verschijnt een groen vinkje.

![Alle vijf mensen hebben gestemd en aan beide vereisten is voldaan](./final-vote-breakdown.png)
