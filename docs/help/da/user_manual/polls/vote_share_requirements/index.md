---
sections:
  introduction: cbaf41b11886d669
  eligible-voters-and-votes-cast: 1eace7b24593e671
  different-vote-share-requirements: 0707fe507dfba2b9
  detailed-example: bd9380153211ad27
generated:
  introduction: 23a9b39d9e8badf2
  eligible-voters-and-votes-cast: e809259f71361e79
  different-vote-share-requirements: b46d1fc882fdd1bd
  detailed-example: cbc691384c3a90cb
title: Krav til stemmeandel
title_source: a654891ca817844e
title_generated: 778ab67ce1681a57
source_revision: 193d8527ef01974a0182b345e261d711114e73dd
source_file: docs/help/en/user_manual/polls/vote_share_requirements/index.md
translated:
  provider: codex/gpt-6.1-sol
  'on': '2026-12-09'
needs_review:
  introduction: use "kvorum" instead of "quorum" for "quorum"
---

<!-- translation-section: introduction -->

# Krav til stemmeandel

Angiv et krav til stemmeandel for en mulighed, når et forslag skal have en bestemt minimumsprocent opbakning eller holde sig under en bestemt maksimumsprocent modstand for at blive vedtaget.

Du kan kombinere krav til stemmeandel med et [kvorum](/en/user_manual/polls/quorum/) for at kræve både tilstrækkelig deltagelse og en bestemt fordeling af stemmerne.

Vælg redigeringsikonet ud for en mulighed i forslagsformularen.

![Redigeringsikonet ud for muligheden Enig](edit-highlight-on-option.png)

<!-- translation-section: eligible-voters-and-votes-cast -->

## Berettigede vælgere og afgivne stemmer

Procentdelen kan beregnes ud fra enten **Afgivne stemmer** eller **Berettigede vælgere**.

![Valg af, om et krav til stemmeandel beregnes ud fra afgivne stemmer eller berettigede vælgere](./eligible-vs-cast.png)

**Berettigede vælgere** betyder alle, der kan stemme om forslaget. **Afgivne stemmer** betyder kun de stemmer, der er afgivet.

Et krav om 75 procent enighed blandt berettigede vælgere er kun opfyldt, når mindst 75 procent af alle berettigede vælgere vælger den pågældende mulighed.

Et krav om 60 procent enighed blandt afgivne stemmer er opfyldt, når 60 procent af de afgivne stemmer støtter muligheden, uanset den samlede valgdeltagelse. Tilføj et kvorum, når din proces også kræver et minimum af deltagelse.

Ved [vægtet afstemning](/en/user_manual/polls/weighted_voting) bruges stemmevægte i begge beregningsgrundlag. **Afgivet stemmevægt** sammenligner en muligheds samlede stemmevægt med al afgivet stemmevægt. **Stemmeberettiget stemmevægt** sammenligner den med den samlede stemmevægt for alle berettigede vælgere, herunder personer, der ikke har stemt. For eksempel kan én vælger med 70 ud af en samlet stemmeberettiget stemmevægt på 100 opfylde et krav om 60 procent enighed beregnet ud fra stemmeberettiget stemmevægt.

<!-- translation-section: different-vote-share-requirements -->

## Forskellige krav til stemmeandel

Et forslag kan have krav til mere end én mulighed. For eksempel:

- Enighed skal udgøre mindst 75 procent af de berettigede vælgere.
- Afståelse skal udgøre højst 30 procent af de afgivne stemmer.
- Blokerer skal udgøre højst 0 procent af de afgivne stemmer.

Det er almindeligt at indstille en mulighed til **Højst 0%**. Det betyder, at forslaget ikke kan vedtages, hvis nogen vælger den pågældende mulighed. Brug det på **Blokerer**, så en enkelt blokerende stemme stopper forslaget.

Ved vægtet afstemning er det kun en blokerende stemme med en positiv stemmevægt, der overskrider et krav på 0 procent. En blokerende stemme med vægten `0` tilføjer ingen stemmevægt til resultatet.

Du kan også tilføje krav til en [afstemningsskabelon](/en/user_manual/polls/poll_templates/), så nye forslag, der oprettes ud fra skabelonen, bruger dem som standard.

<!-- translation-section: detailed-example -->

## Detaljeret eksempel

Oatmilk Cooperative skal beslutte, om de vil gennemføre et seks ugers forsøg med returflasker. Fem personer er berettigede til at stemme.

Andelsselskabets proces kræver, at mindst 75 procent af de berettigede vælgere er enige. Jamie redigerer forslagets mulighed **Enig**, aktiverer dens krav til stemmeandel og indstiller det til **Mindst 75% af Berettigede vælgere**.

![Muligheden Enig med krav om mindst 75 procent af de berettigede vælgere](./agree-vote-option.png)

Jamie angiver også et kvorum på 60 procent. Jamie og Samira stemmer Enig. Alle afgivne stemmer støtter forslaget, men de repræsenterer kun 40 procent af de berettigede vælgere, så ingen af kravene er opfyldt.

![To ud af fem personer har stemt Enig, og ingen af kravene er opfyldt](./first-vote-breakdown.png)

Alex og Morgan stemmer derefter Enig, mens Taylor stemmer Uenig. Alle fem personer har stemt, så kvorummet er nået, og fire ud af fem berettigede vælgere er enige. Enigheden på 80 procent overstiger kravet til stemmeandel på 75 procent, så begge krav vises med grønne flueben.

![Alle fem personer har stemt, og begge krav er opfyldt](./final-vote-breakdown.png)
