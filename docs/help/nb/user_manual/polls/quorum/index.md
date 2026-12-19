---
sections:
  introduction: 636ef6d4a8c3243e
  example-scenario: 4d7f0deadb9e92ec
generated:
  introduction: 06e8d1b1fe21c716
  example-scenario: c29ed5915d00e131
title: Kvorum
title_source: 18ed8b6c5ab90343
title_generated: 80154cb87cfa5ea2
source_revision: d93e440de695331315771f8508cf917397c142e9
source_file: docs/help/en/user_manual/polls/quorum/index.md
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-19'
---

<!-- translation-section: introduction -->

# Kvorum

Kvorum er den minste prosentandelen av stemmeberettigede velgere som må delta for at en avstemning skal være gyldig. Bruk det når beslutningsprosessen din krever et minimum av deltakelse.

Med [vektet avstemning](/en/user_manual/polls/weighted_voting) beregnes kvorum ut fra stemmevekter. Mateo har for eksempel stemmevekt `2`, Ryan har stemmevekt `1`, og Jo har stemmevekt `1`. Hvis bare Mateo stemmer, har halvparten av den stemmeberettigede stemmevekten deltatt. Hvis Ryan også stemmer, når deltakelsen 75 prosent, og et kvorum på 60 prosent er oppfylt.

Når du lager en avstemning, åpne **Flere innstillinger**, velg **Minst** eller **Mer enn** under **Kvorum**, og skriv inn den påkrevde prosentandelen. Bruk **Minst** når det holder å nå den eksakte prosentandelen (for eksempel 60 prosent eller høyere), eller **Mer enn** når deltakelsen må være strengt over prosentandelen (for eksempel mer enn 50 prosent for et absolutt flertall). La prosentfeltet stå tomt når det ikke kreves kvorum.

![Kvorum-innstillingen med et krav om 60 prosent deltakelse](./quorum-section.png)

Du kan også angi kvorum i en [avstemningsmal](/en/user_manual/polls/poll_templates/), slik at avstemninger som lages fra malen, bruker det som standard.

Hvis en avstemning lukkes uten at kvorum er nådd, viser Loomio at kravet ikke ble oppfylt. Avstemningen blir ikke automatisk forlenget eller avbrutt. En trådadmin kan gjenåpne avstemningen (hvis det er tillatt) eller dele en konklusjon som forklarer hva som skjer videre.

<!-- translation-section: example-scenario -->

## Eksempel

All Hands Sailing Club stemmer over 2 800 dollar fra klubbens regattareserve til det regionale kystmesterskapet.

Mateo velger **Start en avstemning**, velger en forslagsmal, fyller ut tittel, detaljer, alternativer og varighet, skriver inn **60** med **Minst** i **Kvorum** under **Flere innstillinger**, starter forslaget og inviterer de fem komitémedlemmene som har ansvar for regattafinansiering, i **Administrer velgere**.

Mateo og Ryan stemmer Enig. Diagrammet oppdateres, men to av fem stemmeberettigede velgere gir bare 40 prosent deltakelse, så kvorum er ennå ikke nådd.

![To av fem stemmer er avgitt, og kvorum er ennå ikke nådd](pie-chart-40.png)

Deretter stemmer Jo Enig. Tre av fem stemmeberettigede velgere har deltatt, og kvorum på 60 prosent er nådd. Kravet vises nå med en grønn hake. Mateo kan lukke avstemningen før tiden eller vente på de resterende velgerne.

![Tre av fem stemmer er avgitt, og kvorum på 60 prosent er nådd](pie-chart-60.png)
