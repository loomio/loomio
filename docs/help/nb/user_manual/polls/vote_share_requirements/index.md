---
sections:
  introduction: bfe672c0f61b33dd
  eligible-voters-and-votes-cast: 7c8fcdebbd66f6db
  different-vote-share-requirements: 82feaa7a04c57c6c
  detailed-example: 6d0ad050c296a5ae
  exclude-from-votes-cast: acfd9289bb6199b7
generated:
  introduction: 2d559557ccb54d1d
  eligible-voters-and-votes-cast: eca766e70e059b97
  different-vote-share-requirements: '08f6bc890aa7e83b'
  detailed-example: 2b37e4b3c1e4e21a
  exclude-from-votes-cast: 2af588e0bea219a2
title: Krav til stemmeandel
title_source: a654891ca817844e
title_generated: 778ab67ce1681a57
source_revision: 71806cdae01715d0b92e9b60aa406876cea145fc
source_file: docs/help/en/user_manual/polls/vote_share_requirements/index.md
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-21'
---

<!-- translation-section: introduction -->

# Krav til stemmeandel

Sett et krav til stemmeandel for et alternativ når et forslag trenger en minste prosentandel støtte, eller må holde seg under en høyeste prosentandel motstand, for å bli vedtatt.

Du kan kombinere krav til stemmeandel med et [kvorum](/en/user_manual/polls/quorum/) for å kreve både tilstrekkelig deltakelse og en bestemt fordeling av stemmene.

Velg redigeringsikonet ved siden av et alternativ i forslagsskjemaet.

<!-- translation-section: eligible-voters-and-votes-cast -->

## Stemmeberettigede velgere og avgitte stemmer

Prosentandelen kan beregnes ut fra enten **Avgitte stemmer** eller **Stemmeberettigede velgere**, med én av fire sammenligninger: **Minst**, **Mer enn**, **Høyst** eller **Mindre enn**.

**Stemmeberettigede velgere** betyr alle som kan stemme på forslaget. **Avgitte stemmer** betyr bare stemmene som er sendt inn.

Et krav om **Minst 75 %** av stemmeberettigede velgere er oppfylt når 75 prosent eller flere av alle stemmeberettigede velgere velger dette alternativet. Et krav om **Mer enn 50 %** av avgitte stemmer krever strengt mer enn halvparten av de innsendte stemmene, så en nøyaktig 50–50-fordeling er ikke nok til at forslaget blir vedtatt.

Et krav basert på avgitte stemmer vurderer bare innsendte stemmer, uavhengig av den samlede valgdeltakelsen. Legg til et [kvorum](/en/user_manual/polls/quorum/) når prosessen din også krever et minimum av deltakelse.

Med [vektet avstemning](/en/user_manual/polls/weighted_voting) brukes stemmevekter for begge beregningsgrunnlagene. **Avgitt stemmevekt** sammenligner den samlede stemmevekten for et alternativ med all avgitt stemmevekt. **Stemmeberettiget stemmevekt** sammenligner den med stemmevekten til alle stemmeberettigede velgere, inkludert dem som ikke har stemt. For eksempel kan én velger med 70 av totalt 100 i stemmeberettiget stemmevekt oppfylle et krav om 60 prosent enighet basert på stemmeberettiget stemmevekt.

<!-- translation-section: exclude-from-votes-cast -->

## Utelat et alternativ fra avgitte stemmer

Kryss av for **Tell kun mot kvorum** på et **Avstår**-alternativ når reglene dine teller avholdende stemmer med i deltakelse og kvorum uten å vanne ut prosentandelen av avgitte stemmer for andre alternativer.

For eksempel, i et forslag med **Ja**, **Nei** og **Avstår**, vil det å utelate **Avstår** fra avgitte stemmer og sette **Ja** til **Mer enn 50 % av Avgitte stemmer** bety at forslaget blir vedtatt når flere stemmer **Ja** enn **Nei**, uavhengig av hvor mange som velger **Avstår**. Alle som stemmer **Avstår**, teller fortsatt med i deltakelse og kvorum.

Et alternativ som er utelatt fra avgitte stemmer, kan ikke selv måles mot **Avgitte stemmer** (eller **Avgitt stemmevekt**), men det kan fortsatt måles mot **Stemmeberettigede velgere** (eller **Stemmeberettiget stemmevekt**).

<!-- translation-section: different-vote-share-requirements -->

## Ulike krav til stemmeandel

Et forslag kan ha krav til mer enn ett alternativ. For eksempel:

- Enighet må utgjøre minst 75 prosent av de stemmeberettigede velgerne.
- Avholdende stemmer må utgjøre høyst 30 prosent av de avgitte stemmene.
- Blokkerende stemmer må utgjøre høyst 0 prosent av de avgitte stemmene.

Det er vanlig å sette et alternativ til **Høyst 0 %**. Det betyr at forslaget ikke kan bli vedtatt hvis noen velger dette alternativet. Bruk dette på **Blokkerer**, slik at én blokkerende stemme stopper forslaget. Den innebygde **Flertall**-malen bruker **Mer enn 50 % av Avgitte stemmer** på **Ja**.

Med vektet avstemning er det bare en blokkerende stemme med positiv stemmevekt som overskrider et krav på 0 prosent. En blokkerende stemme med stemmevekt `0` tilfører ingen vekt til resultatet.

Du kan også legge til krav i en [avstemningsmal](/en/user_manual/polls/poll_templates/), slik at nye forslag som opprettes fra malen, bruker dem som standard.

<!-- translation-section: detailed-example -->

## Detaljert eksempel

All Hands Sailing Club stemmer over et vedtektsforslag om å sette årskontingenten for 2026–27 til $165 ordinært og $75 for studenter og ved økonomiske vansker. Fem komitémedlemmer har stemmerett.

Klubbens vedtekter krever et **kvorum på 60 prosent** (at minst tre av fem medlemmer stemmer) og at **minst 75 prosent av avgitte stemmer** er enige. Ryan redigerer alternativet **Enig** i forslaget, aktiverer kravet til stemmeandel og setter det til **Minst 75 % av avgitte stemmer**.

![Alternativet Enig med krav om minst 75 prosent av avgitte stemmer, som viser valget mellom Avgitte stemmer og Stemmeberettigede velgere](./agree-vote-option.png)

Ryan setter også et kvorum på 60 prosent. Ryan og Jo stemmer Enig. **Enig** når 100 prosent av avgitte stemmer – som oppfyller kravet til stemmeandel på 75 prosent – men deltakelsen er bare 40 prosent, så kvorumet på 60 prosent er ennå ikke nådd.

![To av fem personer har stemt Enig, noe som oppfyller kravet til stemmeandel på 75 prosent, men ikke kvorumet på 60 prosent](./first-vote-breakdown.png)

Hannah og Tessa stemmer deretter Enig, mens Liam stemmer Uenig. Alle fem har stemt (100 prosent deltakelse, noe som oppfyller kvorumet på 60 prosent), og fire av fem avgitte stemmer er enige (80 prosent, som overstiger kravet til stemmeandel på 75 prosent), så begge kravene vises med grønne hakemerker.

![Alle fem har stemt, og begge kravene er oppfylt](./final-vote-breakdown.png)
