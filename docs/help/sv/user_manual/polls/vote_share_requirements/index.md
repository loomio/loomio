---
sections:
  introduction: cbaf41b11886d669
  eligible-voters-and-votes-cast: 1eace7b24593e671
  different-vote-share-requirements: 0707fe507dfba2b9
  detailed-example: bd9380153211ad27
generated:
  introduction: 9eed57b45204b542
  eligible-voters-and-votes-cast: b36c801b253fc1a1
  different-vote-share-requirements: c587570e6f975997
  detailed-example: 8e66d1696d337643
title: Krav på röstandel
title_source: a654891ca817844e
title_generated: 99455ba4a6a229de
source_revision: 3a3c2bb70baa89a79af7f7fdda4e36919affbcc2
source_file: docs/help/en/user_manual/polls/vote_share_requirements/index.md
translated:
  provider: codex/gpt-6.1-sol
  'on': '2026-12-09'
needs_review:
  introduction: use "kvorum" instead of "quorum" for "quorum"
---

<!-- translation-section: introduction -->

# Krav på röstandel

Ställ in ett krav på röstandel för ett alternativ när ett förslag behöver en minsta andel stöd, eller högst får ha en viss andel motstånd, för att gå igenom.

Du kan kombinera krav på röstandel med ett [kvorum](/en/user_manual/polls/quorum/) för att kräva både tillräckligt deltagande och en viss fördelning av rösterna.

Välj redigeringsikonen bredvid ett alternativ i förslagsformuläret.

![Redigeringsikonen bredvid alternativet Håller med](edit-highlight-on-option.png)

<!-- translation-section: eligible-voters-and-votes-cast -->

## Röstberättigade och avgivna röster

Procentandelen kan baseras på antingen **Avgivna röster** eller **röstberättigade**.

![Val av om ett krav på röstandel baseras på avgivna röster eller röstberättigade](./eligible-vs-cast.png)

**röstberättigade** avser alla som kan rösta om förslaget. **Avgivna röster** avser bara de röster som har lämnats in.

Ett krav på att 75 procent av de röstberättigade håller med uppfylls bara när minst 75 procent av alla röstberättigade väljer det alternativet.

Ett krav på att 60 procent av de avgivna rösterna stöder alternativet uppfylls när 60 procent av de inlämnade rösterna stöder det, oavsett det totala valdeltagandet. Lägg till ett kvorum om din process också kräver en lägsta nivå av deltagande.

Med [viktad röstning](/en/user_manual/polls/weighted_voting) används röstvikter för båda beräkningsgrunderna. **Avgiven röstvikt** jämför ett alternativs sammanlagda röstvikt med all avgiven röstvikt. **Röstberättigades röstvikt** jämför den med alla röstberättigades sammanlagda röstvikt, inklusive personer som har inte röstat. Till exempel kan en väljare med 70 av de röstberättigades totalt 100 i röstvikt uppfylla ett krav på 60 procents stöd baserat på de röstberättigades röstvikt.

<!-- translation-section: different-vote-share-requirements -->

## Olika krav på röstandel

Ett förslag kan ha krav på fler än ett alternativ. Till exempel:

- Minst 75 procent av de röstberättigade måste hålla med.
- Högst 30 procent av de avgivna rösterna får vara avståenden.
- Veto får utgöra högst 0 procent av de avgivna rösterna.

Det är vanligt att ställa in ett alternativ på **Högst 0 %**. Det innebär att förslaget inte kan godkännas om någon väljer det alternativet. Använd inställningen för **Blockera** så att ett enda veto stoppar förslaget.

Med viktad röstning överskrider bara ett veto med positiv röstvikt ett krav på 0 procent. Ett veto med röstvikten `0` tillför ingen röstvikt till resultatet.

Du kan också lägga till krav i en [omröstningsmall](/en/user_manual/polls/poll_templates/) så att nya förslag som skapas från mallen använder dem som standard.

<!-- translation-section: detailed-example -->

## Detaljerat exempel

Oatmilk Cooperative ska besluta om att testa returflaskor i sex veckor. Fem personer är röstberättigade.

Kooperativets process kräver att minst 75 procent av de röstberättigade håller med. Jamie redigerar förslagets alternativ **Håller med**, aktiverar dess krav på röstandel och ställer in det på **Minst 75 % av röstberättigade**.

![Alternativet Håller med med ett krav på minst 75 procent av de röstberättigade](./agree-vote-option.png)

Jamie ställer också in ett kvorum på 60 procent. Jamie och Samira röstar på Håller med. Alla avgivna röster stöder förslaget, men de motsvarar bara 40 procent av de röstberättigade, så inget av kraven uppfylls.

![Två av fem personer har röstat på Håller med och inget av kraven uppfylls](./first-vote-breakdown.png)

Alex och Morgan röstar sedan på Håller med, medan Taylor röstar på Håller inte med. Alla fem har röstat, vilket uppfyller kvorumet, och fyra av fem röstberättigade håller med. Stödet på 80 procent överstiger kravet på 75 procents röstandel, så båda kraven visas med gröna bockar.

![Alla fem har röstat och båda kraven uppfylls](./final-vote-breakdown.png)
