---
sections:
  introduction: bfe672c0f61b33dd
  eligible-voters-and-votes-cast: 7c8fcdebbd66f6db
  different-vote-share-requirements: 82feaa7a04c57c6c
  detailed-example: 6d0ad050c296a5ae
  exclude-from-votes-cast: acfd9289bb6199b7
generated:
  introduction: a38d482f9a54ea77
  eligible-voters-and-votes-cast: 2fdde171d67ed5ea
  different-vote-share-requirements: 74df4633f5bfb3ba
  detailed-example: 53f0515231ab9f5c
  exclude-from-votes-cast: a6b6c072fb249cb0
title: Krav til stemmeandel
title_source: a654891ca817844e
title_generated: 778ab67ce1681a57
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

# Krav til stemmeandel

Angiv et krav til stemmeandel for en mulighed, når et forslag skal have en bestemt minimumsprocent opbakning eller holde sig under en bestemt maksimumsprocent modstand for at blive vedtaget.

Du kan kombinere krav til stemmeandel med et [kvorum](/en/user_manual/polls/quorum/) for at kræve både tilstrækkelig deltagelse og en bestemt fordeling af stemmerne.

Vælg redigeringsikonet ud for en mulighed i forslagsformularen.

<!-- translation-section: eligible-voters-and-votes-cast -->

## Berettigede vælgere og afgivne stemmer

Procentdelen kan beregnes ud fra enten **Afgivne stemmer** eller **Berettigede vælgere** ved hjælp af en af fire sammenligninger: **Mindst**, **Mere end**, **Ikke mere end** eller **Mindre end**.

**Berettigede vælgere** betyder alle, der kan stemme om forslaget. **Afgivne stemmer** betyder kun de stemmer, der er afgivet.

Et krav om **Mindst 75%** af berettigede vælgere er opfyldt, når 75 procent eller flere af alle berettigede vælgere vælger den pågældende mulighed. Et krav om **Mere end 50%** af afgivne stemmer kræver skarpt over halvdelen af de afgivne stemmer, så en præcis 50–50-fordeling ikke er opfyldt.

Et krav baseret på afgivne stemmer vurderer kun afgivne stemmer, uanset den samlede valgdeltagelse. Tilføj et [kvorum](/en/user_manual/polls/quorum/), når din proces også kræver et minimum af deltagelse.

Ved [vægtet afstemning](/en/user_manual/polls/weighted_voting) bruges stemmevægte i begge beregningsgrundlag. **Afgivet stemmevægt** sammenligner en muligheds samlede stemmevægt med al afgivet stemmevægt. **Stemmeberettiget stemmevægt** sammenligner den med den samlede stemmevægt for alle berettigede vælgere, herunder personer, der ikke har stemt. For eksempel kan én vælger med 70 ud af en samlet stemmeberettiget stemmevægt på 100 opfylde et krav om 60 procent enighed beregnet ud fra stemmeberettiget stemmevægt.

<!-- translation-section: exclude-from-votes-cast -->

## Udelad en mulighed fra afgivne stemmer

Markér **Tæl kun med i kvorum** på en **Stemmer blankt**-mulighed, når dine regler tæller blanke stemmer med i deltagelse og kvorum uden at udvande procentdelen af afgivne stemmer for andre muligheder.

I et forslag med **Ja**, **Nej** og **Stemmer blankt** betyder det for eksempel, at hvis du udelader **Stemmer blankt** fra afgivne stemmer og indstiller **Ja** til **Mere end 50% af Afgivne stemmer**, vedtages forslaget, når flere stemmer **Ja** end **Nej**, uanset hvor mange der vælger **Stemmer blankt**. Alle, der vælger **Stemmer blankt**, tæller stadig med i deltagelse og kvorum.

En mulighed, der er udeladt fra afgivne stemmer, kan ikke selv måles op mod **Afgivne stemmer** (eller **Afgivet stemmevægt**), men den kan stadig måles op mod **Berettigede vælgere** (eller **Stemmeberettiget stemmevægt**).

<!-- translation-section: different-vote-share-requirements -->

## Forskellige krav til stemmeandel

Et forslag kan have krav til mere end én mulighed. For eksempel:

- Enighed skal udgøre mindst 75 procent af de berettigede vælgere.
- Afståelse skal udgøre højst 30 procent af de afgivne stemmer.
- Blokerer skal udgøre højst 0 procent af de afgivne stemmer.

Det er almindeligt at indstille en mulighed til **Ikke mere end 0%**. Det betyder, at forslaget ikke kan vedtages, hvis nogen vælger den pågældende mulighed. Brug det på **Blokerer**, så en enkelt blokerende stemme stopper forslaget. Den indbyggede skabelon **Flertal** bruger **Mere end 50% af Afgivne stemmer** på **Ja**.

Ved vægtet afstemning er det kun en blokerende stemme med en positiv stemmevægt, der overskrider et krav på 0 procent. En blokerende stemme med vægten `0` tilføjer ingen stemmevægt til resultatet.

Du kan også tilføje krav til en [afstemningsskabelon](/en/user_manual/polls/poll_templates/), så nye forslag, der oprettes ud fra skabelonen, bruger dem som standard.

<!-- translation-section: detailed-example -->

## Detaljeret eksempel

All Hands Sailing Club stemmer om et vedtægtsforslag om at fastsætte det årlige kontingent for 2026–27 til $165 standard og $75 for studerende og ved økonomisk trængsel. Fem udvalgsmedlemmer er berettigede til at stemme.

Klubbens vedtægter kræver et **kvorum på 60 procent** (mindst tre ud af fem medlemmer stemmer) og **mindst 75 procent af de afgivne stemmer** som Enig. Ryan redigerer forslagets mulighed **Enig**, aktiverer dens krav til stemmeandel og indstiller det til **Mindst 75% af Afgivne stemmer**.

![Muligheden Enig med krav om mindst 75 procent af de afgivne stemmer, som viser vælgeren for Afgivne stemmer og Berettigede vælgere](./agree-vote-option.png)

Ryan angiver også et kvorum på 60 procent. Ryan og Jo stemmer Enig. **Enig** når 100 procent af de afgivne stemmer – hvilket opfylder kravet til stemmeandel på 75 procent – men deltagelsen er kun 40 procent, så kvorummet på 60 procent er endnu ikke nået.

![To ud af fem personer har stemt Enig, hvilket opfylder kravet til stemmeandel på 75 procent, men ikke kvorummet på 60 procent](./first-vote-breakdown.png)

Hannah og Tessa stemmer derefter Enig, mens Liam stemmer Uenig. Alle fem personer har stemt (100 procent deltagelse, hvilket opfylder kvorummet på 60 procent), og fire ud af fem afgivne stemmer er Enig (80 procent, hvilket overstiger kravet til stemmeandel på 75 procent), så begge krav vises med grønne flueben.

![Alle fem personer har stemt, og begge krav er opfyldt](./final-vote-breakdown.png)
