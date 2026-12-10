---
sections:
  introduction: 566ce8dda668a638
  set-members-vote-weights: 2a3d29ebb9840017
  use-weighted-voting-in-a-poll: feddef738da4567d
  results: ab86e178359702a0
generated:
  introduction: 8b0f2989845abb6b
  set-members-vote-weights: 605c55bfa1ba9943
  use-weighted-voting-in-a-poll: ca539385e6e243fa
  results: 87a62d2818a5d84b
title: Vektet avstemning
title_source: 0b971991dfcacbab
title_generated: 9d39924dd4e7ea21
source_revision: c3468cd2cca41e549a30703466c65aedc94e697e
source_file: docs/help/en/user_manual/polls/weighted_voting/index.md
translated:
  provider: codex/gpt-6.1-sol
  'on': '2026-12-10'
---

<!-- translation-section: introduction -->

# Vektet avstemning

Vektet avstemning lar noen stemmer telle mer enn andre ved å tildele hver velger en stemmevekt. For eksempel:

- Et boligsameie gir hver eiendom én stemme. Et medlem som representerer tre eiendommer, har en stemmevekt på `3`.
- Et arbeidersamvirke gir stemmerett etter en bestemt periode som medlem. Nyere medlemmer får en stemmevekt på `0`, slik at de kan delta i diskusjonen og prøve å stemme uten å påvirke resultatet.
- Et selskap gir aksjonærene stemmer etter eierandel. En som eier 12,5 % av aksjene, har en stemmevekt på `12.5`.

<!-- translation-section: set-members-vote-weights -->

## Angi medlemmenes stemmevekter

En gruppeadmin kan åpne gruppens **Medlemmer**-side og velge **Rediger stemmevekter**. Skriv inn vekter (`0` eller høyere, med opptil tre desimaler) og velg **Lagre stemmevekter**. Du kan søke etter navn eller e-postadresse for å finne noen, eller velge **Angi alle stemmevekter** for å gi alle medlemmene samme vekt.

![Stemmevekter for gruppemedlemmer](member-weights.png)

Et medlems stemmevekt kopieres til hver avstemning når medlemmet legges til. Senere endringer påvirker ikke eksisterende avstemninger.

<!-- translation-section: use-weighted-voting-in-a-poll -->

## Bruk vektet avstemning i en avstemning

Åpne **Flere innstillinger** i avstemningsskjemaet og velg **Bruk vektet avstemning**. Du kan slå vektet avstemning på eller av etter at stemmegivningen har åpnet. Hvis du slår den av, tilbakestilles alle stemmevektene i avstemningen til `1`, og eventuelle egendefinerte vekter for avstemningen går tapt.

Hvis gruppen din bruker vektet avstemning i en fast prosess, aktiver **Bruk vektet avstemning** i en [avstemningsmal](/en/user_manual/polls/poll_templates). Avstemninger som startes fra denne malen, vil bruke vektet avstemning som standard.

![Innstillingen Bruk vektet avstemning i en avstemning](poll-setting.png)

Vektet avstemning fungerer med disse avstemningstypene: [Forslag](/en/user_manual/polls/proposals), [Valg](/en/user_manual/polls/choose), [Poeng](/en/user_manual/polls/score), [Fordeling](/en/user_manual/polls/allocate) og [Rangering](/en/user_manual/polls/rank).

Du kan ikke bruke vektet avstemning og [anonym stemmegivning](/en/user_manual/polls/anonymous_voting) i samme avstemning.

For å endre vekten til én velger, velg **Administrer velgere**, og velg deretter vekten ved siden av navnet. For å endre vekten til alle, velg **Angi alle stemmevekter**. Du kan kopiere hvert medlems vekt fra gruppen eller gi alle samme verdi. Velgere som ikke er gruppemedlemmer, får en vekt på `1`.

![Knappen Administrer velgere i en avstemning](poll-manage-voters.png)

![Velgere i en avstemning med individuelle stemmevekter](poll-voter-weights.png)

<!-- translation-section: results -->

## Resultat

Resultatene viser uvektede og vektede totaler side om side:

- Avstemninger av typen Forslag og Valg viser **Stemmer** og **Vektede stemmer**.
- Avstemninger av typen Poeng, Fordeling og Rangering viser **Poeng** og **Vektede poeng**.

Diagrammet viser det vektede resultatet. Velg en kolonneoverskrift for å vise den kolonnen i diagrammet i stedet. Alle som kan se stemmene, kan se vekten til hver velger.

For avstemninger av typen Forslag og Valg viser **Ikke stemt** antallet gjenværende velgere under **Stemmer** og den gjenværende vekten under **Vektede stemmer**. Disse kolonnene og **% av stemmeberettiget stemmevekt** inkluderer personer som ikke har stemt, i diagrammet. **% av avgitt stemmevekt** lar **Ikke stemt** stå tomt og utelater det fra diagrammet.

Stemmevekter gjelder også for [kvorum](/en/user_manual/polls/quorum) og [krav til stemmeandel](/en/user_manual/polls/vote_share_requirements).

I eksemplet nedenfor stemmer Jamie **Enig** med vekt `2`. Tre personer stemmer **Uenig**, med vektene `1`, `0` og `0`. To personer, med vektene `2` og `1`, har ikke stemt.

Enig har én av de fire avgitte stemmene, men to tredjedeler av den avgitte stemmevekten. Halvparten av den stemmeberettigede stemmevekten har deltatt, så kvorumet på 60 prosent er ikke nådd.

![Et forslagsresultat med stemmer og vektede stemmer](weighted-proposal-result.png)
