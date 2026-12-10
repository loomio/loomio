---
sections:
  introduction: 885a154beca10592
  example-scenario: 2c4be2012a2bcba4
generated:
  introduction: 1a79f7c9ca56940d
  example-scenario: 879f9a509d8f9c1c
title: Kvorum
title_source: 18ed8b6c5ab90343
title_generated: 80154cb87cfa5ea2
source_revision: c3468cd2cca41e549a30703466c65aedc94e697e
source_file: docs/help/en/user_manual/polls/quorum/index.md
translated:
  provider: codex/gpt-6.1-sol
  'on': '2026-12-10'
---

<!-- translation-section: introduction -->

# Kvorum

Kvorum er den minste prosentandelen av stemmeberettigede velgere som må delta for at en avstemning skal være gyldig. Bruk det når beslutningsprosessen din krever et minimum av deltakelse.

Med [vektet avstemning](/en/user_manual/polls/weighted_voting) beregnes kvorum ut fra stemmevekter. Jamie har for eksempel stemmevekt `2`, Samira har stemmevekt `1`, og Alex har stemmevekt `1`. Hvis bare Jamie stemmer, har halvparten av den stemmeberettigede stemmevekten deltatt. Hvis Samira også stemmer, når deltakelsen 75 prosent, og et kvorum på 60 prosent er oppfylt.

Når du lager en avstemning, åpne **Flere innstillinger** og skriv inn den påkrevde prosentandelen i **Kvorum**. La feltet stå tomt når det ikke kreves kvorum.

![Kvorum-innstillingen med et krav om 60 prosent deltakelse](./quorum-section.png)

Du kan også angi kvorum i en [avstemningsmal](/en/user_manual/polls/poll_templates/), slik at avstemninger som lages fra malen, bruker det som standard.

Hvis en avstemning lukkes uten at kvorum er nådd, viser Loomio at kravet ikke ble oppfylt. Avstemningen blir ikke automatisk forlenget eller avbrutt. En trådadmin kan gjenåpne avstemningen (hvis det er tillatt) eller dele en konklusjon som forklarer hva som skjer videre.

<!-- translation-section: example-scenario -->

## Eksempel

Oatmilk Cooperative diskuterer et seks ukers forsøk med returflasker og må godkjenne budsjettet for forsøket.

Jamie velger **Start en avstemning**, velger en forslagsmal og fyller ut tittel, detaljer, alternativer, varighet og velgerinnstillinger.

![Forslagets tittel, detaljer, alternativer, varighet og velgerinnstillinger](proposal-options.png)

Jamie begrenser avstemningen til de fem personene som har ansvar for forsøksbudsjettet. Siden samvirket krever 60 prosent deltakelse ved viktige beslutninger, skriver Jamie **60** i **Kvorum** og starter forslaget.

Før noen stemmer, viser resultatpanelet at kvorum ikke er nådd.

![Ingen stemmer er avgitt, og kvorum på 60 prosent er ennå ikke nådd](pie-chart-0.png)

Jamie stemmer Enig, og Samira stemmer Uenig. Diagrammet oppdateres, men to av fem stemmeberettigede velgere gir bare 40 prosent deltakelse, så kvorum er fortsatt ikke nådd.

![To av fem stemmer er avgitt, og kvorum er ennå ikke nådd](pie-chart-40.png)

Deretter stemmer Alex Enig. Tre av fem stemmeberettigede velgere har deltatt, og kvorum på 60 prosent er nådd. Kravet vises nå med en grønn hake. Jamie kan lukke avstemningen før tiden eller vente på de resterende velgerne.

![Tre av fem stemmer er avgitt, og kvorum på 60 prosent er nådd](pie-chart-60.png)
