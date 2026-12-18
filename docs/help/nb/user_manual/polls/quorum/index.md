---
sections:
  introduction: 1fbd8870fffa4778
  example-scenario: 3d9a26fb11dffb60
generated:
  introduction: 299cc8cca06d8bb8
  example-scenario: 49f00a23c4465304
title: Kvorum
title_source: 18ed8b6c5ab90343
title_generated: 80154cb87cfa5ea2
source_revision: d5292319e5aec268f9803c3573f75f68c894a0f5
source_file: docs/help/en/user_manual/polls/quorum/index.md
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-18'
---

<!-- translation-section: introduction -->

# Kvorum

Kvorum er den minste prosentandelen av stemmeberettigede velgere som må delta for at en avstemning skal være gyldig. Bruk det når beslutningsprosessen din krever et minimum av deltakelse.

Med [vektet avstemning](/en/user_manual/polls/weighted_voting) beregnes kvorum ut fra stemmevekter. Mateo har for eksempel stemmevekt `2`, Ryan har stemmevekt `1`, og Jo har stemmevekt `1`. Hvis bare Mateo stemmer, har halvparten av den stemmeberettigede stemmevekten deltatt. Hvis Ryan også stemmer, når deltakelsen 75 prosent, og et kvorum på 60 prosent er oppfylt.

Når du lager en avstemning, åpne **Flere innstillinger** og skriv inn den påkrevde prosentandelen i **Kvorum**. La feltet stå tomt når det ikke kreves kvorum.

![Kvorum-innstillingen med et krav om 60 prosent deltakelse](./quorum-section.png)

Du kan også angi kvorum i en [avstemningsmal](/en/user_manual/polls/poll_templates/), slik at avstemninger som lages fra malen, bruker det som standard.

Hvis en avstemning lukkes uten at kvorum er nådd, viser Loomio at kravet ikke ble oppfylt. Avstemningen blir ikke automatisk forlenget eller avbrutt. En trådadmin kan gjenåpne avstemningen (hvis det er tillatt) eller dele en konklusjon som forklarer hva som skjer videre.

<!-- translation-section: example-scenario -->

## Eksempel

All Hands Sailing Club stemmer over 2 800 dollar fra klubbens regattareserve til det regionale kystmesterskapet.

Mateo velger **Start en avstemning**, velger en forslagsmal, fyller ut tittel, detaljer, alternativer og varighet, og begrenser avstemningen til de fem komitémedlemmene som har ansvar for regattafinansiering. Siden klubben krever 60 prosent deltakelse for utgifter fra reserven, skriver Mateo **60** i **Kvorum** under **Flere innstillinger** og starter forslaget.

Mateo og Ryan stemmer Enig. Diagrammet oppdateres, men to av fem stemmeberettigede velgere gir bare 40 prosent deltakelse, så kvorum er ennå ikke nådd.

![To av fem stemmer er avgitt, og kvorum er ennå ikke nådd](pie-chart-40.png)

Deretter stemmer Jo Enig. Tre av fem stemmeberettigede velgere har deltatt, og kvorum på 60 prosent er nådd. Kravet vises nå med en grønn hake. Mateo kan lukke avstemningen før tiden eller vente på de resterende velgerne.

![Tre av fem stemmer er avgitt, og kvorum på 60 prosent er nådd](pie-chart-60.png)
