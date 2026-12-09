---
sections:
  introduction: 885a154beca10592
  example-scenario: 2c4be2012a2bcba4
generated:
  introduction: dcee2760bf52f7bf
  example-scenario: 0b11378777adee17
title: Kvorum
title_source: 18ed8b6c5ab90343
title_generated: 80154cb87cfa5ea2
source_revision: 193d8527ef01974a0182b345e261d711114e73dd
source_file: docs/help/en/user_manual/polls/quorum/index.md
translated:
  provider: codex/gpt-6.1-sol
  'on': '2026-12-09'
needs_review:
  introduction: use "kvorum" instead of "quorum" for "quorum"
---

<!-- translation-section: introduction -->

# Kvorum

Kvorum er den mindste procentdel af de stemmeberettigede vælgere, der skal deltage, for at en afstemning kan vedtages. Brug det, når din beslutningsproces kræver en bestemt minimumsdeltagelse.

Ved [vægtet afstemning](/en/user_manual/polls/weighted_voting) beregnes kvorum ud fra stemmevægte. For eksempel har Jamie stemmevægten `2`, Samira har stemmevægten `1`, og Alex har stemmevægten `1`. Hvis kun Jamie stemmer, har halvdelen af den samlede stemmeberettigede stemmevægt deltaget. Hvis Samira også stemmer, når deltagelsen op på 75 procent, hvilket opfylder et kvorum på 60 procent.

Når du opretter en afstemning, skal du åbne **Flere indstillinger** og indtaste den krævede procentdel i **Kvorum**. Lad feltet være tomt, hvis der ikke kræves kvorum.

![Indstillingen Kvorum med et krav om 60 procents deltagelse](./quorum-section.png)

Du kan også angive et kvorum i en [afstemningsskabelon](/en/user_manual/polls/poll_templates/), så afstemninger oprettet ud fra skabelonen bruger det som standard.

Hvis en afstemning lukkes uden at nå kvorum, viser Loomio, at kvorum ikke blev opfyldt. Afstemningen bliver ikke automatisk forlænget eller annulleret — en administrator for tråden kan genåbne afstemningen (hvis det er tilladt) eller dele en konklusion, der forklarer, hvad der sker derefter.

<!-- translation-section: example-scenario -->

## Eksempel

Oatmilk Cooperative drøfter et seks ugers forsøg med returflasker og skal godkende budgettet for forsøget.

Jamie vælger **Start en afstemning**, vælger en forslagsskabelon og udfylder titel, detaljer, muligheder, varighed og indstillinger for vælgere.

![Forslagets titel, detaljer, muligheder, varighed og indstillinger for vælgere](proposal-options.png)

Jamie begrænser afstemningen til de fem personer, der er ansvarlige for forsøgets budget. Da kooperativet kræver 60 procents deltagelse ved væsentlige beslutninger, indtaster Jamie **60** i **Kvorum** og starter forslaget.

Før nogen har stemt, viser resultatpanelet, at kvorummet ikke er nået.

![Ingen afgivne stemmer, og kvorummet på 60 procent er endnu ikke nået](pie-chart-0.png)

Jamie stemmer Enig, og Samira stemmer Uenig. Diagrammet opdateres, men to ud af fem stemmeberettigede vælgere giver kun 40 procents deltagelse, så kvorummet er stadig ikke nået.

![To ud af fem stemmer er afgivet, og kvorummet er endnu ikke nået](pie-chart-40.png)

Derefter stemmer Alex Enig. Tre ud af fem stemmeberettigede vælgere har deltaget, så kvorummet på 60 procent er nået. Kravet vises nu med et grønt flueben. Jamie kan lukke afstemningen før tid eller vente på de resterende vælgere.

![Tre ud af fem stemmer er afgivet, og kvorummet på 60 procent er nået](pie-chart-60.png)
