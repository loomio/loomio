---
sections:
  introduction: 566ce8dda668a638
  set-members-vote-weights: 2a3d29ebb9840017
  use-weighted-voting-in-a-poll: feddef738da4567d
  results: ab86e178359702a0
generated:
  introduction: b77ab2912141b84a
  set-members-vote-weights: e3bf3ea70ce0c177
  use-weighted-voting-in-a-poll: a8458a397f29d560
  results: 6547ab63eb3ebb33
title: Viktad röstning
title_source: 0b971991dfcacbab
title_generated: 5403629e85828c8e
source_revision: 3a3c2bb70baa89a79af7f7fdda4e36919affbcc2
source_file: docs/help/en/user_manual/polls/weighted_voting/index.md
translated:
  provider: codex/gpt-6.1-sol
  'on': '2026-12-09'
needs_review:
  results: use "kvorum" instead of "quorum" for "quorum"
---

<!-- translation-section: introduction -->

# Viktad röstning

Viktad röstning låter vissa röster räknas mer än andra genom att ge varje väljare en röstvikt. Till exempel:

- En boendegemenskap ger varje fastighet en röst. En medlem som representerar tre fastigheter har en röstvikt på `3`.
- Ett arbetskooperativ ger rösträtt efter en viss tids medlemskap. Nyare medlemmar får en röstvikt på `0`, så att de kan delta i diskussionen och prova att rösta utan att påverka resultatet.
- Ett företag ger aktieägare röster utifrån deras ägarandel. Den som äger 12,5 % av aktierna har en röstvikt på `12.5`.

<!-- translation-section: set-members-vote-weights -->

## Ange medlemmarnas röstvikter

En gruppadmin kan öppna gruppens sida **Medlemmar** och välja **Redigera röstvikter**. Ange röstvikter (`0` eller högre, med upp till tre decimaler) och välj **Spara röstvikter**. Du kan söka efter namn eller e-postadress för att hitta någon, eller välja **Ange alla röstvikter** för att ge alla medlemmar samma röstvikt.

![Röstvikter för gruppmedlemmar](member-weights.png)

En medlems röstvikt kopieras till varje omröstning när medlemmen läggs till. Om du ändrar röstvikten senare påverkar det inte befintliga omröstningar.

<!-- translation-section: use-weighted-voting-in-a-poll -->

## Använd viktad röstning i en omröstning

Öppna **Fler inställningar** i omröstningsformuläret och välj **Använd viktad röstning**. Du kan aktivera eller inaktivera viktad röstning efter att röstningen har öppnat. Om du inaktiverar den återställs alla röstvikter i omröstningen till `1`, och alla anpassade röstvikter för den omröstningen går förlorade.

Om din grupp använder viktad röstning i en återkommande process kan du aktivera **Använd viktad röstning** i en [omröstningsmall](/en/user_manual/polls/poll_templates). Omröstningar som startas från den mallen använder viktad röstning som standard.

![Inställningen Använd viktad röstning i en omröstning](poll-setting.png)

Viktad röstning fungerar med dessa omröstningstyper: [Förslag](/en/user_manual/polls/proposals), [Val](/en/user_manual/polls/choose), [Poäng](/en/user_manual/polls/score), [Fördelning](/en/user_manual/polls/allocate) och [Rangordning](/en/user_manual/polls/rank).

Du kan inte använda viktad röstning och [anonym röstning](/en/user_manual/polls/anonymous_voting) i samma omröstning.

För att ändra en väljares röstvikt väljer du **Hantera väljare** och sedan röstvikten bredvid väljarens namn. För att ändra allas röstvikter väljer du **Ange alla röstvikter**. Du kan kopiera varje medlems röstvikt från gruppen eller ge alla samma värde. Väljare som inte är medlemmar i gruppen får en röstvikt på `1`.

![Knappen Hantera väljare i en omröstning](poll-manage-voters.png)

![Väljare i en omröstning med individuella röstvikter](poll-voter-weights.png)

<!-- translation-section: results -->

## Resultat

Resultaten visar oviktade och viktade totalsummor sida vid sida:

- Omröstningar av typerna Förslag och Val visar **Röster** och **Viktade röster**.
- Omröstningar av typerna Poäng, Fördelning och Rangordning visar **Poäng** och **Viktade poäng**.

Diagrammet visar det viktade resultatet. Välj en kolumnrubrik för att visa den kolumnen i diagrammet i stället. Alla som kan se rösterna kan se varje väljares röstvikt.

För omröstningar av typerna Förslag och Val visar **Röstade inte** antalet väljare som har inte röstat under **Röster** och deras sammanlagda röstvikt under **Viktade röster**. Dessa kolumner och **% av de röstberättigades röstvikt** inkluderar personer som inte har röstat i diagrammet. **% av den avgivna röstvikten** lämnar **Röstade inte** tomt och utesluter det från diagrammet.

Röstvikter gäller även för [kvorum](/en/user_manual/polls/quorum) och [krav på röstandel](/en/user_manual/polls/vote_share_requirements).

I exemplet nedan röstar Jamie **Håller med** med röstvikten `2`. Tre personer röstar **Håller inte med**, med röstvikterna `1`, `0` och `0`. Två personer, med röstvikterna `2` och `1`, har inte röstat.

Håller med har en av de fyra avgivna rösterna, men två tredjedelar av den avgivna röstvikten. Hälften av de röstberättigades röstvikt har deltagit, så kvorum på 60 procent har inte uppnåtts.

![Resultat för ett förslag med röster och viktade röster](weighted-proposal-result.png)
