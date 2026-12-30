---
sections:
  introduction: 566ce8dda668a638
  set-members-vote-weights: 8bd2b5e12c62cc9a
  use-weighted-voting-in-a-poll: 3ef6a6c6f756931c
  results: f42cf4ba1a8fe022
generated:
  introduction: 8b0f2989845abb6b
  set-members-vote-weights: b09d15fa4e1b40f9
  use-weighted-voting-in-a-poll: 332d49d3d94c1673
  results: 03334b0f3af2f5bc
title: Vektet avstemning
title_source: 0b971991dfcacbab
title_generated: 9d39924dd4e7ea21
source_revision: 5afc0e1e6af2d772c11f3fd94efc0a183d7c61af
source_file: docs/help/en/user_manual/polls/weighted_voting/index.md
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-30'
---

<!-- translation-section: introduction -->

# Vektet avstemning

Vektet avstemning lar noen stemmer telle mer enn andre ved å tildele hver velger en stemmevekt. For eksempel:

- Et boligsameie gir hver eiendom én stemme. Et medlem som representerer tre eiendommer, har en stemmevekt på `3`.
- Et arbeidersamvirke gir stemmerett etter en bestemt periode som medlem. Nyere medlemmer får en stemmevekt på `0`, slik at de kan delta i diskusjonen og prøve å stemme uten å påvirke resultatet.
- Et selskap gir aksjonærene stemmer etter eierandel. En som eier 12,5 % av aksjene, har en stemmevekt på `12.5`.

<!-- translation-section: set-members-vote-weights -->

## Angi medlemmenes stemmevekter

En gruppeadmin kan åpne gruppens **Medlemmer**-fane, velge **Handlinger** og velge **Rediger stemmevekter**. Skriv inn vekter (`0` eller høyere, med opptil tre desimaler) ved siden av hvert medlem og velg **Lagre stemmevekter**. Du kan søke etter navn eller e-postadresse for å finne noen, eller velge **Angi alle stemmevekter** for å angi standard stemmevekt for alle i gruppen.

![Stemmevekter for gruppemedlemmer](member-weights.png)

Et medlems stemmevekt kopieres til hver avstemning når medlemmet legges til. Senere endringer påvirker ikke eksisterende avstemninger.

<!-- translation-section: use-weighted-voting-in-a-poll -->

## Bruk vektet avstemning i en avstemning

Velg **Bruk vektet avstemning** i avstemningsskjemaet. I avstemninger med navn kan du slå vektet avstemning på eller av etter at stemmegivningen har åpnet (i anonyme avstemninger låses innstillingen når stemmegivningen åpner). Hvis du slår den av, tilbakestilles alle stemmevektene i avstemningen til `1`, og eventuelle egendefinerte vekter for avstemningen går tapt.

Hvis gruppen din bruker vektet avstemning i en fast prosess, aktiver **Bruk vektet avstemning** i en [avstemningsmal](/en/user_manual/polls/poll_templates). Avstemninger som startes fra denne malen, vil bruke vektet avstemning som standard.

![Innstillingen Bruk vektet avstemning i en avstemning](poll-setting.png)

Vektet avstemning fungerer med disse avstemningstypene: [Forslag](/en/user_manual/polls/proposals), [Flervalg](/en/user_manual/polls/choose), [Prikkavstemning](/en/user_manual/polls/allocate), [Vurderingsavstemning](/en/user_manual/polls/score) og [Rangering](/en/user_manual/polls/rank).

Du kan kombinere vektet avstemning med [anonym stemmegivning](/en/user_manual/polls/anonymous_voting) i de samme avstemningstypene. Når begge innstillingene er aktivert, setter du opp avstemningen slik:

1. I trinn 1 (**Detaljer**) aktiverer du både **Stemmene er anonyme** og **Bruk vektet avstemning**.
2. I trinn 2 (**Velgere**) velger du hvem som skal stemme.
3. I trinn 3 (**Åpne og lukke**) velger du **Lagre som utkast (åpne senere)** hvis du må justere individuelle stemmevekter utover gruppens standardverdier.
4. Åpne **Administrer velgere** på avstemningsutkastet for å justere individuelle vekter, fjerne velgere eller eksportere velgerlisten til gjennomgang før stemmegivningen starter, og velg deretter **Åpne avstemning**.

Så snart stemmegivningen åpner, låses stemmevektene permanent, og hver stemme legges direkte til i de vektede totalene i stedet for å lagres som en individuell stemmeseddel. Resultatet viser bare vektede totaler, uten antall velgere per alternativ.

Du kan fortsatt legge til velgere i **Administrer velgere** mens en anonym vektet avstemning er åpen. Hver velger som legges til etter åpning, får sin nåværende stemmevekt i gruppen (eller `1` hvis de ikke er medlem av gruppen), og den vekten kan ikke endres i avstemningen etterpå. Hvis noen blir med i gruppen etter at stemmegivningen åpner og trenger en egendefinert vekt, angir du vekten deres på gruppens **Medlemmer**-side før du legger dem til i avstemningen, og lar **Gi også stemme til personer som blir med i denne gruppen senere** være uavkrysset slik at de ikke automatisk legges til med en vekt på `1`.

Velg **Administrer velgere**, og velg deretter vekten ved siden av noens navn for å endre én velgers vekt, eller velg **Angi alle stemmevekter** for å endre vekten til alle. Du kan kopiere hvert medlems vekt fra gruppen eller gi alle samme verdi. Velgere som ikke er gruppemedlemmer, får en vekt på `1`. I anonyme vektede avstemninger kan stemmevekter bare endres før stemmegivningen åpner.

![Velgere i en avstemning med individuelle stemmevekter](poll-voter-weights.png)

<!-- translation-section: results -->

## Resultat

For avstemninger med navn viser resultatet uvektede og vektede totaler side om side:

- Avstemninger av typen Forslag og Flervalg viser **Stemmer** og **Vektede stemmer**.
- Avstemninger av typen Prikkavstemning, Vurderingsavstemning og Rangering viser **Poeng** og **Vektede poeng**.

For anonyme vektede avstemninger viser resultatet bare de vektede totalene og prosentandelene, slik at antall velgere per alternativ ikke kan kombineres med vektede totaler for å identifisere enkeltvelgere. Prikkavstemning og Rangering utelater også gjennomsnitt per alternativ; vurderingsavstemninger beholder vektede gjennomsnitt.

Diagrammet viser det vektede resultatet. Velg en kolonneoverskrift for å vise den kolonnen i diagrammet i stedet. I avstemninger med navn kan alle som kan se stemmene, se vekten til hver velger. I lukkede anonyme vektede avstemninger, så snart nok unike velgere har deltatt, kan hvert gruppemedlem, hver velger i avstemningen og hver avstemningsadmin se den låste vekten til hver velger slik at alle kan revidere totalene; under denne terskelen ser hver velger bare sin egen vekt. Se [Revidere avstemningsresultat](/en/user_manual/polls/auditing_results) for hvordan du verifiserer tildelte, avgitte og ikke-avgitte stemmevekter.

For avstemninger av typen Forslag og Flervalg viser **Ikke stemt** antallet gjenværende velgere under **Stemmer** og den gjenværende vekten under **Vektede stemmer**. Disse kolonnene og **% av stemmeberettiget stemmevekt** inkluderer personer som ikke har stemt, i diagrammet. **% av avgitt stemmevekt** lar **Ikke stemt** stå tomt og utelater det fra diagrammet.

Stemmevekter gjelder også for [kvorum](/en/user_manual/polls/quorum) og [krav til stemmeandel](/en/user_manual/polls/vote_share_requirements).

I eksemplet nedenfor stemmer Mateo **Enig** med vekt `2`. Tre personer stemmer **Uenig**, med vektene `1`, `0` og `0`. To personer, med vektene `2` og `1`, har ikke stemt.

Enig har én av de fire avgitte stemmene, men to tredjedeler av den avgitte stemmevekten. Halvparten av den stemmeberettigede stemmevekten har deltatt, så kvorumet på 60 prosent er ikke nådd.

![Et forslagsresultat med stemmer og vektede stemmer](weighted-proposal-result.png)
