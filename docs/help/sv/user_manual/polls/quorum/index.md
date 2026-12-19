---
sections:
  introduction: 636ef6d4a8c3243e
  example-scenario: 4d7f0deadb9e92ec
generated:
  introduction: e4cd145af83ab8bb
  example-scenario: 6c2741b24f01db06
title: Kvorum
title_source: 18ed8b6c5ab90343
title_generated: 80154cb87cfa5ea2
source_revision: d93e440de695331315771f8508cf917397c142e9
source_file: docs/help/en/user_manual/polls/quorum/index.md
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-19'
needs_review:
  introduction: use "kvorum" instead of "quorum" for "quorum"
---

<!-- translation-section: introduction -->

# Kvorum

Kvorum är den minsta andel röstberättigade väljare som måste delta för att en omröstning ska kunna godkännas. Använd det när din beslutsprocess kräver ett lägsta valdeltagande.

Vid [viktad röstning](/en/user_manual/polls/weighted_voting) beräknas kvorum utifrån röstvikter. Mateo har till exempel röstvikten `2`, Ryan har röstvikten `1` och Jo har röstvikten `1`. Om bara Mateo röstar har hälften av den röstberättigade röstvikten deltagit. Om Ryan också röstar når deltagandet 75 procent, vilket uppfyller ett kvorum på 60 procent.

När du skapar en omröstning öppnar du **Fler inställningar**, väljer **Minst** eller **Mer än** under **Kvorum** och anger den procentandel som krävs. Använd **Minst** när den exakta procentandelen uppfyller kvorum (till exempel 60 procent eller högre), eller **Mer än** när deltagandet måste ligga strikt över procentandelen (till exempel mer än 50 procent för absolut majoritet). Lämna procentfältet tomt om inget kvorum krävs.

![Inställningen Kvorum med ett krav på 60 procents deltagande](./quorum-section.png)

Du kan också ange ett kvorum i en [omröstningsmall](/en/user_manual/polls/poll_templates/) så att omröstningar som skapas från mallen använder det som standard.

Om en omröstning stängs utan att kvorum uppnås visar Loomio att kvorum inte har uppnåtts. Omröstningen förlängs eller avbryts inte automatiskt – en trådadministratör kan återöppna omröstningen (om det är tillåtet) eller dela en slutsats som förklarar vad som händer härnäst.

<!-- translation-section: example-scenario -->

## Exempelscenario

All Hands Sailing Club röstar om 2 800 dollar från klubbens regattareserv till Regional Coastal Championships.

Mateo väljer **Starta en omröstning**, väljer en förslagsmall, fyller i titel, detaljer, alternativ och varaktighet, anger **60** med **Minst** i **Kvorum** under **Fler inställningar**, startar förslaget och bjuder in de fem kommittémedlemmar som ansvarar för regattafinansiering i **Hantera väljare**.

Mateo och Ryan håller med. Diagrammet uppdateras, men två av fem röstberättigade väljare innebär bara 40 procents deltagande, så kvorum har ännu inte uppnåtts.

![Två av fem röster avgivna och kvorum ännu inte uppnått](pie-chart-40.png)

Sedan röstar Jo och håller med. Tre av fem röstberättigade väljare har deltagit, vilket uppfyller kvorum på 60 procent. Kravet visas nu med en grön bock. Mateo kan stänga omröstningen i förtid eller vänta på de återstående väljarna.

![Tre av fem röster avgivna och kvorum på 60 procent uppnått](pie-chart-60.png)
