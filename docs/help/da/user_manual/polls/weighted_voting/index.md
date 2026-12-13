---
sections:
  introduction: 566ce8dda668a638
  set-members-vote-weights: 2a3d29ebb9840017
  use-weighted-voting-in-a-poll: feddef738da4567d
  results: ab86e178359702a0
generated:
  introduction: 567d556259d6c7fa
  set-members-vote-weights: 12171f3499dd051e
  use-weighted-voting-in-a-poll: 801977b0453b46ce
  results: 35de94644995bfcb
title: Vægtet afstemning
title_source: 0b971991dfcacbab
title_generated: 28f8805cdd8c7ea6
source_revision: 193d8527ef01974a0182b345e261d711114e73dd
source_file: docs/help/en/user_manual/polls/weighted_voting/index.md
translated:
  provider: codex/gpt-6.1-sol
  'on': '2026-12-09'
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

En gruppeadmin kan åbne gruppens side **Medlemmer** og vælge **Rediger stemmevægte**. Indtast vægte (`0` eller højere, med op til tre decimaler), og vælg **Gem stemmevægte**. Du kan søge efter navn eller e-mail for at finde en person eller vælge **Angiv alle stemmevægte** for at give alle medlemmer samme vægt.

![Stemmevægte for gruppens medlemmer](member-weights.png)

Et medlems stemmevægt kopieres til hver afstemning, når medlemmet tilføjes. Senere ændringer påvirker ikke eksisterende afstemninger.

<!-- translation-section: use-weighted-voting-in-a-poll -->

## Brug vægtet afstemning i en afstemning

Åbn **Flere indstillinger** i afstemningsformularen, og vælg **Brug vægtet afstemning**. Du kan slå vægtet afstemning til eller fra, efter at afstemningen er åbnet. Hvis du slår funktionen fra, nulstilles alle stemmevægte i afstemningen til `1`, og eventuelle tilpassede vægte for den afstemning går tabt.

Hvis din gruppe bruger vægtet afstemning i en tilbagevendende proces, skal du aktivere **Brug vægtet afstemning** i en [afstemningsskabelon](/en/user_manual/polls/poll_templates). Afstemninger oprettet ud fra den skabelon bruger som standard vægtet afstemning.

![Indstillingen Brug vægtet afstemning i en afstemning](poll-setting.png)

Vægtet afstemning fungerer med disse afstemningstyper: [Forslag](/en/user_manual/polls/proposals), [Valg](/en/user_manual/polls/choose), [Score](/en/user_manual/polls/score), [Fordeling](/en/user_manual/polls/allocate) og [Rangering](/en/user_manual/polls/rank).

Du kan ikke bruge vægtet afstemning og [anonym afstemning](/en/user_manual/polls/anonymous_voting) i samme afstemning.

Vælg **Administrer vælgere**, og vælg derefter vægten ud for vælgerens navn for at ændre en enkelt vælgers vægt. Vælg **Angiv alle stemmevægte** for at ændre alles vægt. Du kan kopiere hvert medlems vægt fra gruppen eller give alle samme værdi. Vælgere, der ikke er medlemmer af gruppen, får en vægt på `1`.

![Knappen Administrer vælgere i en afstemning](poll-manage-voters.png)

![Vælgere i en afstemning med individuelle stemmevægte](poll-voter-weights.png)

<!-- translation-section: results -->

## Resultater

Resultater viser almindelige totaler og vægtede totaler side om side:

- Afstemninger af typen Forslag og Valg viser **Stemmer** og **Vægtede stemmer**.
- Afstemninger af typen Score, Fordeling og Rangering viser **Points** og **Vægtede point**.

Diagrammet viser det vægtede resultat. Vælg en kolonneoverskrift for at vise den kolonne i diagrammet i stedet. Alle, der kan se stemmerne, kan se hver vælgers stemmevægt.

For afstemninger af typen Forslag og Valg viser **Ikke stemt** antallet af vælgere, der endnu ikke har stemt, under **Stemmer** og deres samlede stemmevægt under **Vægtede stemmer**. Disse kolonner og **% af stemmeberettiget stemmevægt** medtager personer, der ikke har stemt, i diagrammet. **% af afgivet stemmevægt** lader **Ikke stemt** stå tomt og udelader det fra diagrammet.

Stemmevægte gælder også for [kvorum](/en/user_manual/polls/quorum) og [krav til stemmeandel](/en/user_manual/polls/vote_share_requirements).

I eksemplet nedenfor stemmer Jamie **Enig** med stemmevægten `2`. Tre personer stemmer **Uenig** med stemmevægtene `1`, `0` og `0`. To personer med stemmevægtene `2` og `1` har ikke stemt.

Enig har én af de fire afgivne stemmer, men to tredjedele af den afgivne stemmevægt. Halvdelen af den stemmeberettigede stemmevægt har deltaget, så kvorummet på 60 procent er ikke nået.

![Resultatet af et forslag med stemmer og vægtede stemmer](weighted-proposal-result.png)
