---
sections:
  introduction: 0dc1d52da1b95d96
  example-scenario: a9523607967e6165
generated:
  introduction: 906ef54c04de3442
  example-scenario: 282e008802a17538
title: Kvorum
title_source: 18ed8b6c5ab90343
title_generated: 80154cb87cfa5ea2
source_revision: 1a05b2922c155f10c3a3c2750afd7a24649fbb1a
source_file: docs/help/en/user_manual/polls/quorum/index.md
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-21'
needs_review:
  introduction: use "kvorum" instead of "quorum" for "quorum"
---

<!-- translation-section: introduction -->

# Kvorum

Kvorum är den minsta andel röstberättigade väljare som måste delta för att en omröstning ska kunna godkännas. Använd det när din beslutsprocess kräver ett lägsta valdeltagande.

Vid [viktad röstning](/en/user_manual/polls/weighted_voting) beräknas kvorum utifrån röstvikter. Mateo har till exempel röstvikten `2`, Ryan har röstvikten `1` och Jo har röstvikten `1`. Om bara Mateo röstar har hälften av den röstberättigade röstvikten deltagit. Om Ryan också röstar når deltagandet 75 procent, vilket uppfyller ett kvorum på 60 procent.

När du skapar en omröstning väljer du **Minst** eller **Mer än** under **Kvorum** och anger den procentandel som krävs. Använd **Minst** när den exakta procentandelen uppfyller kvorum (till exempel 60 procent eller högre), eller **Mer än** när deltagandet måste ligga strikt över procentandelen (till exempel mer än 50 procent för absolut majoritet). Lämna procentfältet tomt om inget kvorum krävs.

![Inställningen Kvorum med ett krav på 60 procents deltagande](./quorum-section.png)

Du kan också ange ett kvorum i en [omröstningsmall](/en/user_manual/polls/poll_templates/) så att omröstningar som skapas från mallen använder det som standard.

Om en omröstning stängs utan att kvorum uppnås visar Loomio att kvorum inte har uppnåtts. Omröstningen förlängs eller avbryts inte automatiskt – en trådadministratör kan återöppna omröstningen (om det är tillåtet) eller dela en slutsats som förklarar vad som händer härnäst.

<!-- translation-section: example-scenario -->

## Exempelscenario

All Hands Sailing Club röstar om 2 800 dollar från klubbens regattareserv till Regional Coastal Championships.

Mateo väljer **Starta en omröstning**, väljer en förslagsmall, fyller i titel, detaljer och alternativ, anger **60** med **Minst** under **Kvorum**, bjuder in de fem kommittémedlemmar som ansvarar för regattafinansiering i **Hantera väljare** och ställer in omröstningstiderna i **Öppna och stäng**.

Mateo och Ryan håller med. Diagrammet uppdateras, men två av fem röstberättigade väljare innebär bara 40 procents deltagande, så kvorum har ännu inte uppnåtts.

![Två av fem röster avgivna och kvorum ännu inte uppnått](pie-chart-40.png)

Sedan röstar Jo och håller med. Tre av fem röstberättigade väljare har deltagit, vilket uppfyller kvorum på 60 procent. Kravet visas nu med en grön bock. Mateo kan stänga omröstningen i förtid eller vänta på de återstående väljarna.

![Tre av fem röster avgivna och kvorum på 60 procent uppnått](pie-chart-60.png)
