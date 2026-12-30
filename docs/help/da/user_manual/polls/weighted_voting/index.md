---
sections:
  introduction: 566ce8dda668a638
  set-members-vote-weights: 8bd2b5e12c62cc9a
  use-weighted-voting-in-a-poll: 3ef6a6c6f756931c
  results: f42cf4ba1a8fe022
generated:
  introduction: 567d556259d6c7fa
  set-members-vote-weights: 7033ad68b82a7665
  use-weighted-voting-in-a-poll: aec334eac8a818ae
  results: 402c1a573b206ae9
title: Vægtet afstemning
title_source: 0b971991dfcacbab
title_generated: 28f8805cdd8c7ea6
source_revision: 5afc0e1e6af2d772c11f3fd94efc0a183d7c61af
source_file: docs/help/en/user_manual/polls/weighted_voting/index.md
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-30'
needs_review:
  results: use "kvorum" instead of "quorum" for "quorum"
---

<!-- translation-section: introduction -->

# Vægtet afstemning

Vægtet afstemning lader nogle stemmer tælle mere end andre ved at tildele hver vælger en stemmevægt. For eksempel:

- Et boligfællesskab giver hver bolig én stemme. Et medlem, der repræsenterer tre boliger, har en stemmevægt på `3`.
- Et medarbejderkooperativ giver stemmeret efter en fastsat medlemsperiode. Nyere medlemmer får en stemmevægt på `0`, så de kan deltage i diskussionen og prøve at stemme uden at påvirke resultatet.
- Et selskab giver aktionærer stemmer efter deres ejerandel. En person, der ejer 12,5 % af aktierne, har en stemmevægt på `12.5`.

<!-- translation-section: set-members-vote-weights -->

## Angiv medlemmernes stemmevægte

En gruppeadmin kan åbne gruppens fane **Medlemmer**, vælge **Handlinger** og vælge **Rediger stemmevægte**. Indtast vægte (`0` eller højere, med op til tre decimaler) ved siden af hvert medlem, og vælg **Gem stemmevægte**. Du kan søge efter navn eller e-mail for at finde en person eller vælge **Angiv alle stemmevægte** for at angive standardstemmevægten for alle i gruppen.

![Stemmevægte for gruppens medlemmer](member-weights.png)

Et medlems stemmevægt kopieres til hver afstemning, når medlemmet tilføjes. Senere ændringer påvirker ikke eksisterende afstemninger.

<!-- translation-section: use-weighted-voting-in-a-poll -->

## Brug vægtet afstemning i en afstemning

Vælg **Brug vægtet afstemning** i afstemningsformularen. Ved navngivne afstemninger kan du slå vægtet afstemning til eller fra, efter at afstemningen er åbnet (ved anonyme afstemninger låses indstillingen, når afstemningen åbner). Hvis du slår funktionen fra, nulstilles alle stemmevægte i afstemningen til `1`, og eventuelle tilpassede vægte for den afstemning går tabt.

Hvis din gruppe bruger vægtet afstemning i en tilbagevendende proces, skal du aktivere **Brug vægtet afstemning** i en [afstemningsskabelon](/en/user_manual/polls/poll_templates). Afstemninger oprettet ud fra den skabelon bruger som standard vægtet afstemning.

![Indstillingen Brug vægtet afstemning i en afstemning](poll-setting.png)

Vægtet afstemning fungerer med disse afstemningstyper: [Forslag](/en/user_manual/polls/proposals), [Flervalg](/en/user_manual/polls/choose), [Prikafstemning](/en/user_manual/polls/allocate), [Bedømmelsesafstemning](/en/user_manual/polls/score) og [Rangering](/en/user_manual/polls/rank).

Du kan kombinere vægtet afstemning med [anonym afstemning](/en/user_manual/polls/anonymous_voting) i de samme afstemningstyper. Når begge indstillinger er aktiveret, opsætter du afstemningen sådan:

1. I trin 1 (**Detaljer**) aktiverer du både **Stemmerne er anonyme** og **Brug vægtet afstemning**.
2. I trin 2 (**Vælgere**) vælger du, hvem der skal stemme.
3. I trin 3 (**Åbn og luk**) vælger du **Gem som kladde (åbn senere)**, hvis du har brug for at justere individuelle stemmevægte ud over gruppens standarder.
4. Åbn **Administrer vælgere** på kladdeafstemningen for at justere individuelle vægte, fjerne vælgere eller eksportere vælgerlisten til gennemgang, før afstemningen starter, og vælg derefter **Åbn afstemning**.

Når afstemningen åbner, låses stemmevægtene permanent, og hver stemme lægges direkte til de vægtede totaler i stedet for at blive gemt som en individuel stemmeseddel. Resultaterne viser kun vægtede totaler uden antal vælgere pr. mulighed.

Du kan stadig tilføje vælgere i **Administrer vælgere**, mens en anonym vægtet afstemning er åben. Hver vælger, der tilføjes efter åbningen, får sin nuværende stemmevægt fra gruppen (eller `1`, hvis de ikke er medlem af gruppen), og den vægt kan ikke ændres i afstemningen bagefter. Hvis nogen slutter sig til gruppen, efter at afstemningen er åbnet, og har brug for en tilpasset vægt, skal du angive deres vægt på gruppens side **Medlemmer**, før du tilføjer dem til afstemningen, og lade **Giv også stemmer til personer, der slutter sig til denne gruppe senere** være umarkeret, så de ikke automatisk tilføjes med en vægt på `1`.

Vælg **Administrer vælgere**, og vælg derefter vægten ud for en persons navn for at ændre en enkelt vælgers vægt, eller vælg **Angiv alle stemmevægte** for at ændre alles vægt. Du kan kopiere hvert medlems vægt fra gruppen eller give alle samme værdi. Vælgere, der ikke er medlemmer af gruppen, får en vægt på `1`. Ved anonyme vægtede afstemninger kan stemmevægte kun ændres, før afstemningen åbner.

![Vælgere i en afstemning med individuelle stemmevægte](poll-voter-weights.png)

<!-- translation-section: results -->

## Resultater

For navngivne afstemninger viser resultaterne almindelige totaler og vægtede totaler side om side:

- Afstemninger af typen Forslag og Flervalg viser **Stemmer** og **Vægtede stemmer**.
- Afstemninger af typen Prikafstemning, Bedømmelsesafstemning og Rangering viser **Points** og **Vægtede point**.

For anonyme vægtede afstemninger viser resultaterne kun de vægtede totaler og procenter, så antallet af vælgere pr. mulighed ikke kan kombineres med vægtede totaler for at identificere individuelle vælgere. Afstemninger af typen Prikafstemning og Rangering udelader også gennemsnit pr. mulighed; Bedømmelsesafstemninger bevarer vægtede gennemsnit.

Diagrammet viser det vægtede resultat. Vælg en kolonneoverskrift for at vise den kolonne i diagrammet i stedet. Ved navngivne afstemninger kan alle, der kan se stemmerne, se hver vælgers stemmevægt. Ved lukkede anonyme vægtede afstemninger kan alle gruppemedlemmer, vælgere i afstemningen og afstemningsadministratorer se hver vælgers låste stemmevægt, når nok forskellige vælgere har deltaget, så alle kan revidere totalerne; under den grænse ser hver vælger kun sin egen stemmevægt. Se [Revision af afstemningsresultater](/en/user_manual/polls/auditing_results) for at finde ud af, hvordan du verificerer tildelte, afgivne og uafgivne stemmevægte.

For afstemninger af typen Forslag og Flervalg viser **Ikke stemt** antallet af vælgere, der endnu ikke har stemt, under **Stemmer** og deres samlede stemmevægt under **Vægtede stemmer**. Disse kolonner og **% af stemmeberettiget stemmevægt** medtager personer, der ikke har stemt, i diagrammet. **% af afgivet stemmevægt** lader **Ikke stemt** stå tomt og udelader det fra diagrammet.

Stemmevægte gælder også for [kvorum](/en/user_manual/polls/quorum) og [krav til stemmeandel](/en/user_manual/polls/vote_share_requirements).

I eksemplet nedenfor stemmer Mateo **Enig** med stemmevægten `2`. Tre personer stemmer **Uenig** med stemmevægtene `1`, `0` og `0`. To personer med stemmevægtene `2` og `1` har ikke stemt.

Enig har én af de fire afgivne stemmer, men to tredjedele af den afgivne stemmevægt. Halvdelen af den stemmeberettigede stemmevægt har deltaget, så kvorummet på 60 procent er ikke nået.

![Resultatet af et forslag med stemmer og vægtede stemmer](weighted-proposal-result.png)
