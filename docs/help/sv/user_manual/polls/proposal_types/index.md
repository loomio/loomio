---
sections:
  introduction: b1e47b79e1cf4c0c
  simple-poll: d437badaa5e1ff1b
  score-poll: d1c99e30207c139e
  dot-vote: 03577c30860a5c31
  ranked-choice: 7e607a1e888492bd
  time-poll: 2d3a0a815016193b
  stv-election: 9441a2e75914e095
  event-rsvp: a5d00460f660076b
generated:
  introduction: c8db937ddd77d19d
  simple-poll: 735b614ef8cfaf22
  score-poll: ff2ac0393ca1dde9
  dot-vote: fc7d4e80291817df
  ranked-choice: 40217e32f573c878
  time-poll: 62257a39daeb67d2
  stv-election: e3d2278877bd71d0
  event-rsvp: 6c0dc2e69575399b
title: Omröstningar
title_source: 996729458535904a
title_generated: c6d62a2f2ceb3d06
source_revision: 71806cdae01715d0b92e9b60aa406876cea145fc
source_file: docs/help/en/user_manual/polls/proposal_types/index.md
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-21'
---

<!-- translation-section: introduction -->

# Omröstningar

Omröstningar samlar in val, tillgänglighet, anmälningar, poängfördelningar, betyg, rangordningar eller valsedlar. Välj en röstningsmetod utifrån vad deltagarna behöver uttrycka och hur du planerar att använda resultatet. Använd ett [förslag](/en/user_manual/polls/proposals/) när deltagarna behöver ta ställning till ett påstående eller en föreslagen åtgärd.

![Avsnittet Omröstningar i mallväljaren som visar Flervalsomröstning, Tidsomröstning, Evenemangsanmälan, Prickomröstning, Betygsomröstning, Rangordning och Val](poll_templates_list.png)

| Vad du vill uppnå | Metod | Så fungerar resultatet |
| --- | --- | --- |
| Hitta populära alternativ eller ta fram ett mindre urval | [Flervalsomröstning](/en/user_manual/polls/choose) | Räknar hur många som valt varje alternativ |
| Hitta en mötestid | [Tidsomröstning](/en/user_manual/polls/meeting_polls) | Visar tillgänglighet för varje tid |
| Bekräfta deltagande vid en schemalagd tid | [Evenemangsanmälan](/en/user_manual/polls/events) | Registrerar svaren Kommer, Kanske och Kommer inte |
| Prioritera med ett begränsat antal poäng | [Prickomröstning](/en/user_manual/polls/allocate) | Summerar poängen som tilldelats varje alternativ |
| Jämföra hur starkt stödet är för olika alternativ | [Betygsomröstning](/en/user_manual/polls/score) | Sammanställer poäng på en gemensam skala |
| Ordna alternativ efter preferens | [Rangordning](/en/user_manual/polls/rank) | Sammanställer rangordningar till en poängbaserad ordning |
| Utse en eller flera vinnare proportionellt | [Val](/en/user_manual/polls/stv) | Räknar rangordnade valsedlar med Single Transferable Vote (STV) |

<!-- translation-section: simple-poll -->

<a id="simple-poll"></a>

## Flervalsomröstning

[Flervalsomröstning](/en/user_manual/polls/choose/) låter deltagarna välja ett eller flera alternativ. Använd metoden för att hitta det populäraste alternativet eller ta fram ett mindre urval.

<!-- translation-section: time-poll -->

## Tidsomröstning

[Tidsomröstning](/en/user_manual/polls/meeting_polls/) låter deltagarna visa när de är tillgängliga. Använd metoden för att planera ett möte eller evenemang över flera tidszoner.

<!-- translation-section: event-rsvp -->

## Evenemangsanmälan

[Evenemangsanmälan](/en/user_manual/polls/events/) schemalägger ett evenemang med kalenderinbjudningar (`.ics`) och ber deltagarna bekräfta om de svarar Kommer, Kanske eller Kommer inte.

<!-- translation-section: dot-vote -->

<a id="dot-vote"></a>

## Prickomröstning

[Prickomröstning](/en/user_manual/polls/allocate/) ger varje deltagare ett fast antal poäng att fördela mellan alternativen. Använd metoden för att prioritera när ett val innebär att något annat får mindre uppmärksamhet eller färre resurser.

<!-- translation-section: score-poll -->

<a id="score-poll"></a>

## Betygsomröstning

[Betygsomröstning](/en/user_manual/polls/score/) låter deltagarna betygsätta varje alternativ på samma numeriska skala. Använd metoden för att jämföra hur starkt stödet är för olika alternativ, hur redo de är, hur lämpliga de är eller hur viktiga de är.

<!-- translation-section: ranked-choice -->

## Rangordning

[Rangordning](/en/user_manual/polls/rank/) låter deltagarna ordna alternativen efter preferens. Använd metoden för att hitta den ordning som gruppen sammantaget föredrar eller välja ut ett ledande alternativ.

<!-- translation-section: stv-election -->

## Val

[Val](/en/user_manual/polls/stv/) använder Single Transferable Vote (STV) så att deltagarna rangordnar kandidater efter preferens. Använd metoden för att välja en kommitté, styrelse eller grupp av delegater proportionellt, eller för att utse en enda vinnare med direkt återval (instant-runoff voting).
