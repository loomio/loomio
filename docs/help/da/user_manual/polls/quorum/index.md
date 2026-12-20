---
sections:
  introduction: 0dc1d52da1b95d96
  example-scenario: a9523607967e6165
generated:
  introduction: f4363999b1d32b9c
  example-scenario: 8d649b9a6b6d9a97
title: Kvorum
title_source: 18ed8b6c5ab90343
title_generated: 80154cb87cfa5ea2
source_revision: 1a05b2922c155f10c3a3c2750afd7a24649fbb1a
source_file: docs/help/en/user_manual/polls/quorum/index.md
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-21'
needs_review:
  introduction: use "kvorum" instead of "quorum" for "quorum"
---

<!-- translation-section: introduction -->

# Kvorum

Kvorum er den mindste procentdel af de stemmeberettigede vælgere, der skal deltage, for at en afstemning kan vedtages. Brug det, når din beslutningsproces kræver en bestemt minimumsdeltagelse.

Ved [vægtet afstemning](/en/user_manual/polls/weighted_voting) beregnes kvorum ud fra stemmevægte. For eksempel har Mateo stemmevægten `2`, Ryan har stemmevægten `1`, og Jo har stemmevægten `1`. Hvis kun Mateo stemmer, har halvdelen af den samlede stemmeberettigede stemmevægt deltaget. Hvis Ryan også stemmer, når deltagelsen op på 75 procent, hvilket opfylder et kvorum på 60 procent.

Når du opretter en afstemning, skal du vælge **Mindst** eller **Mere end** under **Kvorum** og indtaste den krævede procentdel. Brug **Mindst**, når det præcise procenttal opfylder kvorum (for eksempel 60 procent eller højere), eller **Mere end**, når deltagelsen skal ligge strengt over procenttallet (for eksempel mere end 50 procent for et absolut flertal). Lad procentfeltet være tomt, hvis der ikke kræves kvorum.

![Indstillingen Kvorum med et krav om 60 procents deltagelse](./quorum-section.png)

Du kan også angive et kvorum i en [afstemningsskabelon](/en/user_manual/polls/poll_templates/), så afstemninger oprettet ud fra skabelonen bruger det som standard.

Hvis en afstemning lukkes uden at nå kvorum, viser Loomio, at kvorum ikke blev opfyldt. Afstemningen bliver ikke automatisk forlænget eller annulleret — en administrator for tråden kan genåbne afstemningen (hvis det er tilladt) eller dele en konklusion, der forklarer, hvad der sker derefter.

<!-- translation-section: example-scenario -->

## Eksempel

All Hands Sailing Club stemmer om 2.800 $ fra klubbens regattareserve til de regionale kystmesterskaber.

Mateo vælger **Start en afstemning**, vælger en forslagsskabelon, udfylder titel, detaljer og muligheder, indtaster **60** med **Mindst** under **Kvorum**, inviterer de fem udvalgsmedlemmer, der er ansvarlige for regattamidlerne, i **Administrer vælgere** og angiver afstemningstiderne i **Åbn og luk**.

Mateo og Ryan stemmer Enig. Diagrammet opdateres, men to ud af fem stemmeberettigede vælgere giver kun 40 procents deltagelse, så kvorummet er endnu ikke nået.

![To ud af fem stemmer er afgivet, og kvorummet er endnu ikke nået](pie-chart-40.png)

Derefter stemmer Jo Enig. Tre ud af fem stemmeberettigede vælgere har deltaget, så kvorummet på 60 procent er nået. Kravet vises nu med et grønt flueben. Mateo kan lukke afstemningen før tid eller vente på de resterende vælgere.

![Tre ud af fem stemmer er afgivet, og kvorummet på 60 procent er nået](pie-chart-60.png)
