---
sections:
  introduction: bfe672c0f61b33dd
  eligible-voters-and-votes-cast: 7c8fcdebbd66f6db
  different-vote-share-requirements: 82feaa7a04c57c6c
  detailed-example: 6d0ad050c296a5ae
  exclude-from-votes-cast: acfd9289bb6199b7
generated:
  introduction: aa9bfeaff841efe0
  eligible-voters-and-votes-cast: 8f464816dc2371e5
  different-vote-share-requirements: 83a4c4f558b9a999
  detailed-example: 588635366d378345
  exclude-from-votes-cast: 7e22ca1a5f93d645
title: Krav på röstandel
title_source: a654891ca817844e
title_generated: 99455ba4a6a229de
source_revision: 71806cdae01715d0b92e9b60aa406876cea145fc
source_file: docs/help/en/user_manual/polls/vote_share_requirements/index.md
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-21'
needs_review:
  introduction: use "kvorum" instead of "quorum" for "quorum"
  eligible-voters-and-votes-cast: use "kvorum" instead of "quorum" for "quorum"
---

<!-- translation-section: introduction -->

# Krav på röstandel

Ställ in ett krav på röstandel för ett alternativ när ett förslag behöver en minsta andel stöd, eller högst får ha en viss andel motstånd, för att gå igenom.

Du kan kombinera krav på röstandel med ett [kvorum](/en/user_manual/polls/quorum/) för att kräva både tillräckligt deltagande och en viss fördelning av rösterna.

Välj redigeringsikonen bredvid ett alternativ i förslagsformuläret.

<!-- translation-section: eligible-voters-and-votes-cast -->

## Röstberättigade och avgivna röster

Procentandelen kan baseras på antingen **Avgivna röster** eller **röstberättigade**, med en av fyra jämförelser: **Minst**, **Mer än**, **Inte mer än** eller **Mindre än**.

**röstberättigade** avser alla som kan rösta om förslaget. **Avgivna röster** avser bara de röster som har lämnats in.

Ett krav på **Minst 75 %** av de röstberättigade uppfylls när 75 procent eller fler av alla röstberättigade väljer det alternativet. Ett krav på **Mer än 50 %** av avgivna röster kräver strikt mer än hälften av de inlämnade rösterna, så en exakt 50–50-fördelning uppfyller inte kravet.

Ett krav baserat på avgivna röster utvärderar bara inlämnade röster, oavsett det totala valdeltagandet. Lägg till ett [kvorum](/en/user_manual/polls/quorum/) när din process också kräver en lägsta nivå av deltagande.

Med [viktad röstning](/en/user_manual/polls/weighted_voting) används röstvikter för båda beräkningsgrunderna. **Avgiven röstvikt** jämför ett alternativs sammanlagda röstvikt med all avgiven röstvikt. **Röstberättigades röstvikt** jämför den med alla röstberättigades sammanlagda röstvikt, inklusive personer som inte har röstat. Till exempel kan en väljare med 70 av de röstberättigades totalt 100 i röstvikt uppfylla ett krav på 60 procents stöd baserat på de röstberättigades röstvikt.

<!-- translation-section: exclude-from-votes-cast -->

## Undanta ett alternativ från avgivna röster

Markera **Räkna bara mot kvorum** på ett **Avstå**-alternativ när dina regler räknar avståenden till deltagande och kvorum utan att späda ut procentandelen avgivna röster för andra alternativ.

Till exempel, i ett förslag med **Ja**, **Nej** och **Avstå**, innebär det att om du undantar **Avstå** från avgivna röster och ställer in **Ja** på **Mer än 50 % av Avgivna röster** godkänns förslaget när fler röstar **Ja** än **Nej**, oavsett hur många som väljer **Avstå**. Alla som röstar **Avstå** räknas fortfarande in i deltagandet och kvorum.

Ett alternativ som undantas från avgivna röster kan inte självt kontrolleras mot **Avgivna röster** (eller **Avgiven röstvikt**), men det kan fortfarande kontrolleras mot **röstberättigade** (eller **Röstberättigades röstvikt**).

<!-- translation-section: different-vote-share-requirements -->

## Olika krav på röstandel

Ett förslag kan ha krav på fler än ett alternativ. Till exempel:

- Minst 75 procent av de röstberättigade måste hålla med.
- Högst 30 procent av de avgivna rösterna får vara avståenden.
- Veto får utgöra högst 0 procent av de avgivna rösterna.

Det är vanligt att ställa in ett alternativ på **Inte mer än 0 %**. Det innebär att förslaget inte kan godkännas om någon väljer det alternativet. Använd inställningen för **Blockera** så att ett enda veto stoppar förslaget. Den inbyggda mallen **Majoritet** använder **Mer än 50 % av Avgivna röster** på **Ja**.

Med viktad röstning överskrider bara ett veto med positiv röstvikt ett krav på 0 procent. Ett veto med röstvikten `0` tillför ingen röstvikt till resultatet.

Du kan också lägga till krav i en [omröstningsmall](/en/user_manual/polls/poll_templates/) så att nya förslag som skapas från mallen använder dem som standard.

<!-- translation-section: detailed-example -->

## Detaljerat exempel

All Hands Sailing Club röstar om ett stadgeförslag om att fastställa årsavgiften för 2026–27 till 165 USD som standard och 75 USD för studenter och medlemmar i ekonomisk utsatthet. Fem kommittémedlemmar är röstberättigade.

Klubbens stadgar kräver ett **kvorum på 60 procent** (minst tre av fem medlemmar röstar) och att **minst 75 procent av avgivna röster** håller med. Ryan redigerar förslagets alternativ **Håller med**, aktiverar dess krav på röstandel och ställer in det på **Minst 75 % av Avgivna röster**.

![Alternativet Håller med med ett krav på minst 75 procent av avgivna röster, som visar väljaren för Avgivna röster och Röstberättigade](./agree-vote-option.png)

Ryan ställer också in ett kvorum på 60 procent. Ryan och Jo röstar på Håller med. **Håller med** når 100 procent av avgivna röster – vilket uppfyller kravet på 75 procents röstandel – men deltagandet är bara 40 procent, så kvorumet på 60 procent har ännu inte uppnåtts.

![Två av fem personer har röstat på Håller med, vilket uppfyller kravet på 75 procents röstandel men inte kvorumet på 60 procent](./first-vote-breakdown.png)

Hannah och Tessa röstar sedan på Håller med, medan Liam röstar på Håller inte med. Alla fem har röstat (100 procents deltagande, vilket uppfyller kvorumet på 60 procent), och fyra av fem avgivna röster är Håller med (80 procent, vilket överstiger kravet på 75 procents röstandel), så båda kraven visas med gröna bockar.

![Alla fem har röstat och båda kraven uppfylls](./final-vote-breakdown.png)
