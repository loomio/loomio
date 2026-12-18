---
sections:
  introduction: bfe672c0f61b33dd
  eligible-voters-and-votes-cast: 3da20b2702f969f3
  different-vote-share-requirements: 0707fe507dfba2b9
  detailed-example: 53178bd6f88ae9b1
generated:
  introduction: aa9bfeaff841efe0
  eligible-voters-and-votes-cast: 17ece59894e70b00
  different-vote-share-requirements: c587570e6f975997
  detailed-example: deb0c0acc1ffa973
title: Krav på röstandel
title_source: a654891ca817844e
title_generated: 99455ba4a6a229de
source_revision: d5292319e5aec268f9803c3573f75f68c894a0f5
source_file: docs/help/en/user_manual/polls/vote_share_requirements/index.md
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-18'
needs_review:
  introduction: use "kvorum" instead of "quorum" for "quorum"
---

<!-- translation-section: introduction -->

# Krav på röstandel

Ställ in ett krav på röstandel för ett alternativ när ett förslag behöver en minsta andel stöd, eller högst får ha en viss andel motstånd, för att gå igenom.

Du kan kombinera krav på röstandel med ett [kvorum](/en/user_manual/polls/quorum/) för att kräva både tillräckligt deltagande och en viss fördelning av rösterna.

Välj redigeringsikonen bredvid ett alternativ i förslagsformuläret.

<!-- translation-section: eligible-voters-and-votes-cast -->

## Röstberättigade och avgivna röster

Procentandelen kan baseras på antingen **Avgivna röster** eller **röstberättigade**.

**röstberättigade** avser alla som kan rösta om förslaget. **Avgivna röster** avser bara de röster som har lämnats in.

Ett krav på att 75 procent av de röstberättigade håller med uppfylls bara när minst 75 procent av alla röstberättigade väljer det alternativet.

Ett krav på att 60 procent av de avgivna rösterna stöder alternativet uppfylls när 60 procent av de inlämnade rösterna stöder det, oavsett det totala valdeltagandet. Lägg till ett kvorum om din process också kräver en lägsta nivå av deltagande.

Med [viktad röstning](/en/user_manual/polls/weighted_voting) används röstvikter för båda beräkningsgrunderna. **Avgiven röstvikt** jämför ett alternativs sammanlagda röstvikt med all avgiven röstvikt. **Röstberättigades röstvikt** jämför den med alla röstberättigades sammanlagda röstvikt, inklusive personer som inte har röstat. Till exempel kan en väljare med 70 av de röstberättigades totalt 100 i röstvikt uppfylla ett krav på 60 procents stöd baserat på de röstberättigades röstvikt.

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

All Hands Sailing Club röstar om ett stadgeförslag om att fastställa årsavgiften för 2026–27 till 165 USD som standard och 75 USD för studenter och medlemmar i ekonomisk utsatthet. Fem kommittémedlemmar är röstberättigade.

Klubbens stadgar kräver att minst 75 procent av de röstberättigade håller med. Ryan redigerar förslagets alternativ **Håller med**, aktiverar dess krav på röstandel och ställer in det på **Minst 75 % av röstberättigade**.

![Alternativet Håller med med ett krav på minst 75 procent av de röstberättigade, som visar väljaren för Röstberättigade och Avgivna röster](./agree-vote-option.png)

Ryan ställer också in ett kvorum på 60 procent. Ryan och Jo röstar på Håller med. Alla avgivna röster stöder förslaget, men de motsvarar bara 40 procent av de röstberättigade, så inget av kraven uppfylls.

![Två av fem personer har röstat på Håller med och inget av kraven uppfylls](./first-vote-breakdown.png)

Hannah och Tessa röstar sedan på Håller med, medan Liam röstar på Håller inte med. Alla fem har röstat, vilket uppfyller kvorumet, och fyra av fem röstberättigade håller med. Stödet på 80 procent överstiger kravet på 75 procents röstandel, så båda kraven visas med gröna bockar.

![Alla fem har röstat och båda kraven uppfylls](./final-vote-breakdown.png)
