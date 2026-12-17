---
sections:
  introduction: 1fbd8870fffa4778
  example-scenario: 3d9a26fb11dffb60
generated:
  introduction: e825a3a39f596359
  example-scenario: 3b874aa8f0e84c5d
title: Kvorum
title_source: 18ed8b6c5ab90343
title_generated: 80154cb87cfa5ea2
source_revision: d5292319e5aec268f9803c3573f75f68c894a0f5
source_file: docs/help/en/user_manual/polls/quorum/index.md
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-18'
needs_review:
  introduction: use "kvorum" instead of "quorum" for "quorum"
---

<!-- translation-section: introduction -->

# Kvorum

Kvorum er den mindste procentdel af de stemmeberettigede vælgere, der skal deltage, for at en afstemning kan vedtages. Brug det, når din beslutningsproces kræver en bestemt minimumsdeltagelse.

Ved [vægtet afstemning](/en/user_manual/polls/weighted_voting) beregnes kvorum ud fra stemmevægte. For eksempel har Mateo stemmevægten `2`, Ryan har stemmevægten `1`, og Jo har stemmevægten `1`. Hvis kun Mateo stemmer, har halvdelen af den samlede stemmeberettigede stemmevægt deltaget. Hvis Ryan også stemmer, når deltagelsen op på 75 procent, hvilket opfylder et kvorum på 60 procent.

Når du opretter en afstemning, skal du åbne **Flere indstillinger** og indtaste den krævede procentdel i **Kvorum**. Lad feltet være tomt, hvis der ikke kræves kvorum.

![Indstillingen Kvorum med et krav om 60 procents deltagelse](./quorum-section.png)

Du kan også angive et kvorum i en [afstemningsskabelon](/en/user_manual/polls/poll_templates/), så afstemninger oprettet ud fra skabelonen bruger det som standard.

Hvis en afstemning lukkes uden at nå kvorum, viser Loomio, at kvorum ikke blev opfyldt. Afstemningen bliver ikke automatisk forlænget eller annulleret — en administrator for tråden kan genåbne afstemningen (hvis det er tilladt) eller dele en konklusion, der forklarer, hvad der sker derefter.

<!-- translation-section: example-scenario -->

## Eksempel

All Hands Sailing Club stemmer om 2.800 $ fra klubbens regattareserve til de regionale kystmesterskaber.

Mateo vælger **Start en afstemning**, vælger en forslagsskabelon, udfylder titel, detaljer, muligheder og varighed og begrænser afstemningen til de fem udvalgsmedlemmer, der er ansvarlige for regattamidlerne. Da klubben kræver 60 procents deltagelse for brug af reserven, indtaster Mateo **60** i **Kvorum** under **Flere indstillinger** og starter forslaget.

Mateo og Ryan stemmer Enig. Diagrammet opdateres, men to ud af fem stemmeberettigede vælgere giver kun 40 procents deltagelse, så kvorummet er endnu ikke nået.

![To ud af fem stemmer er afgivet, og kvorummet er endnu ikke nået](pie-chart-40.png)

Derefter stemmer Jo Enig. Tre ud af fem stemmeberettigede vælgere har deltaget, så kvorummet på 60 procent er nået. Kravet vises nu med et grønt flueben. Mateo kan lukke afstemningen før tid eller vente på de resterende vælgere.

![Tre ud af fem stemmer er afgivet, og kvorummet på 60 procent er nået](pie-chart-60.png)
