---
sections:
  introduction: 885a154beca10592
  example-scenario: 2c4be2012a2bcba4
generated:
  introduction: b48954079fdafbcc
  example-scenario: 85f0c1cc343bc8b4
title: Kvorum
title_source: 18ed8b6c5ab90343
title_generated: 80154cb87cfa5ea2
source_revision: 3a3c2bb70baa89a79af7f7fdda4e36919affbcc2
source_file: docs/help/en/user_manual/polls/quorum/index.md
translated:
  provider: codex/gpt-6.1-sol
  'on': '2026-12-09'
needs_review:
  introduction: use "kvorum" instead of "quorum" for "quorum"
---

<!-- translation-section: introduction -->

# Kvorum

Kvorum är den minsta andel röstberättigade väljare som måste delta för att en omröstning ska kunna godkännas. Använd det när din beslutsprocess kräver ett lägsta valdeltagande.

Vid [viktad röstning](/en/user_manual/polls/weighted_voting) beräknas kvorum utifrån röstvikter. Jamie har till exempel röstvikten `2`, Samira har röstvikten `1` och Alex har röstvikten `1`. Om bara Jamie röstar har hälften av den röstberättigade röstvikten deltagit. Om Samira också röstar når deltagandet 75 procent, vilket uppfyller ett kvorum på 60 procent.

När du skapar en omröstning öppnar du **Fler inställningar** och anger den procentandel som krävs i **Kvorum**. Lämna fältet tomt om inget kvorum krävs.

![Inställningen Kvorum med ett krav på 60 procents deltagande](./quorum-section.png)

Du kan också ange ett kvorum i en [omröstningsmall](/en/user_manual/polls/poll_templates/) så att omröstningar som skapas från mallen använder det som standard.

Om en omröstning stängs utan att kvorum uppnås visar Loomio att kvorum inte har uppnåtts. Omröstningen förlängs eller avbryts inte automatiskt – en trådadministratör kan återöppna omröstningen (om det är tillåtet) eller dela en slutsats som förklarar vad som händer härnäst.

<!-- translation-section: example-scenario -->

## Exempelscenario

Kooperativet Oatmilk diskuterar ett sex veckor långt försök med returflaskor och behöver godkänna budgeten för försöket.

Jamie väljer **Starta en omröstning**, väljer en förslagsmall och fyller i titel, detaljer, alternativ, varaktighet och inställningar för väljare.

![Förslagets titel, detaljer, alternativ, varaktighet och inställningar för väljare](proposal-options.png)

Jamie begränsar omröstningen till de fem personer som ansvarar för försökets budget. Eftersom kooperativet kräver 60 procents deltagande vid viktiga beslut anger Jamie **60** i **Kvorum** och startar förslaget.

Innan någon röstar visar resultatpanelen att kvorum inte har uppnåtts.

![Inga avgivna röster och kvorum på 60 procent ännu inte uppnått](pie-chart-0.png)

Jamie håller med och Samira håller inte med. Diagrammet uppdateras, men två av fem röstberättigade väljare innebär bara 40 procents deltagande, så kvorum har fortfarande inte uppnåtts.

![Två av fem röster avgivna och kvorum ännu inte uppnått](pie-chart-40.png)

Sedan röstar Alex och håller med. Tre av fem röstberättigade väljare har deltagit, vilket uppfyller kvorum på 60 procent. Kravet visas nu med en grön bock. Jamie kan stänga omröstningen i förtid eller vänta på de återstående väljarna.

![Tre av fem röster avgivna och kvorum på 60 procent uppnått](pie-chart-60.png)
