---
sections:
  introduction: bfe672c0f61b33dd
  eligible-voters-and-votes-cast: 3da20b2702f969f3
  different-vote-share-requirements: 0707fe507dfba2b9
  detailed-example: 53178bd6f88ae9b1
generated:
  introduction: 2d559557ccb54d1d
  eligible-voters-and-votes-cast: '8830019128190926'
  different-vote-share-requirements: a52994949f148c6b
  detailed-example: a4f46bad29c9712a
title: Krav til stemmeandel
title_source: a654891ca817844e
title_generated: 778ab67ce1681a57
source_revision: d5292319e5aec268f9803c3573f75f68c894a0f5
source_file: docs/help/en/user_manual/polls/vote_share_requirements/index.md
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-18'
---

<!-- translation-section: introduction -->

# Krav til stemmeandel

Sett et krav til stemmeandel for et alternativ når et forslag trenger en minste prosentandel støtte, eller må holde seg under en høyeste prosentandel motstand, for å bli vedtatt.

Du kan kombinere krav til stemmeandel med et [kvorum](/en/user_manual/polls/quorum/) for å kreve både tilstrekkelig deltakelse og en bestemt fordeling av stemmene.

Velg redigeringsikonet ved siden av et alternativ i forslagsskjemaet.

<!-- translation-section: eligible-voters-and-votes-cast -->

## Stemmeberettigede velgere og avgitte stemmer

Prosentandelen kan beregnes ut fra enten **Avgitte stemmer** eller **Stemmeberettigede velgere**.

**Stemmeberettigede velgere** betyr alle som kan stemme på forslaget. **Avgitte stemmer** betyr bare stemmene som er sendt inn.

Et krav om 75 prosent enighet blant stemmeberettigede velgere er bare oppfylt når minst 75 prosent av alle stemmeberettigede velgere velger dette alternativet.

Et krav om 60 prosent enighet blant avgitte stemmer er oppfylt når 60 prosent av de innsendte stemmene støtter alternativet, uavhengig av den samlede valgdeltakelsen. Legg til et kvorum når prosessen din også krever et minimum av deltakelse.

Med [vektet avstemning](/en/user_manual/polls/weighted_voting) brukes stemmevekter for begge beregningsgrunnlagene. **Avgitt stemmevekt** sammenligner den samlede stemmevekten for et alternativ med all avgitt stemmevekt. **Stemmeberettiget stemmevekt** sammenligner den med stemmevekten til alle stemmeberettigede velgere, inkludert dem som ikke har stemt. For eksempel kan én velger med 70 av totalt 100 i stemmeberettiget stemmevekt oppfylle et krav om 60 prosent enighet basert på stemmeberettiget stemmevekt.

<!-- translation-section: different-vote-share-requirements -->

## Ulike krav til stemmeandel

Et forslag kan ha krav til mer enn ett alternativ. For eksempel:

- Enighet må utgjøre minst 75 prosent av de stemmeberettigede velgerne.
- Avholdende stemmer må utgjøre høyst 30 prosent av de avgitte stemmene.
- Blokkerende stemmer må utgjøre høyst 0 prosent av de avgitte stemmene.

Det er vanlig å sette et alternativ til **Høyst 0 %**. Det betyr at forslaget ikke kan bli vedtatt hvis noen velger dette alternativet. Bruk dette på **Blokkerer**, slik at én blokkerende stemme stopper forslaget.

Med vektet avstemning er det bare en blokkerende stemme med positiv stemmevekt som overskrider et krav på 0 prosent. En blokkerende stemme med stemmevekt `0` tilfører ingen vekt til resultatet.

Du kan også legge til krav i en [avstemningsmal](/en/user_manual/polls/poll_templates/), slik at nye forslag som opprettes fra malen, bruker dem som standard.

<!-- translation-section: detailed-example -->

## Detaljert eksempel

All Hands Sailing Club stemmer over et vedtektsforslag om å sette årskontingenten for 2026–27 til $165 ordinært og $75 for studenter og ved økonomiske vansker. Fem komitémedlemmer har stemmerett.

Klubbens vedtekter krever at minst 75 prosent av de stemmeberettigede velgerne er enige. Ryan redigerer alternativet **Enig** i forslaget, aktiverer kravet til stemmeandel og setter det til **Minst 75 % av stemmeberettigede velgere**.

![Alternativet Enig med krav om minst 75 prosent av de stemmeberettigede velgerne, som viser valget mellom Stemmeberettigede velgere og Avgitte stemmer](./agree-vote-option.png)

Ryan setter også et kvorum på 60 prosent. Ryan og Jo stemmer Enig. Alle avgitte stemmer støtter forslaget, men de utgjør bare 40 prosent av de stemmeberettigede velgerne, så ingen av kravene er oppfylt.

![To av fem personer har stemt Enig, og ingen av kravene er oppfylt](./first-vote-breakdown.png)

Hannah og Tessa stemmer deretter Enig, mens Liam stemmer Uenig. Alle fem har stemt, slik at kvorumet er nådd, og fire av fem stemmeberettigede velgere er enige. Enigheten på 80 prosent overstiger kravet til stemmeandel på 75 prosent, så begge kravene vises med grønne hakemerker.

![Alle fem har stemt, og begge kravene er oppfylt](./final-vote-breakdown.png)
