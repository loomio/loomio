---
sections:
  introduction: 566ce8dda668a638
  set-members-vote-weights: 8bd2b5e12c62cc9a
  use-weighted-voting-in-a-poll: 3ef6a6c6f756931c
  results: f42cf4ba1a8fe022
generated:
  introduction: b77ab2912141b84a
  set-members-vote-weights: e44e7f3ac1ced51c
  use-weighted-voting-in-a-poll: a3bcac85a41f34f0
  results: 81c05ffa2e802b70
title: Viktad röstning
title_source: 0b971991dfcacbab
title_generated: 5403629e85828c8e
source_revision: 5afc0e1e6af2d772c11f3fd94efc0a183d7c61af
source_file: docs/help/en/user_manual/polls/weighted_voting/index.md
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-30'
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

En gruppadmin kan öppna gruppens flik **Medlemmar**, välja **Åtgärder** och sedan **Redigera röstvikter**. Ange röstvikter (`0` eller högre, med upp till tre decimaler) bredvid varje medlem och välj **Spara röstvikter**. Du kan söka efter namn eller e-postadress för att hitta någon, eller välja **Ange alla röstvikter** för att ange standardröstvikten för alla i gruppen.

![Röstvikter för gruppmedlemmar](member-weights.png)

En medlems röstvikt kopieras till varje omröstning när medlemmen läggs till. Om du ändrar röstvikten senare påverkar det inte befintliga omröstningar.

<!-- translation-section: use-weighted-voting-in-a-poll -->

## Använd viktad röstning i en omröstning

Välj **Använd viktad röstning** i omröstningsformuläret. I namngivna omröstningar kan du aktivera eller inaktivera viktad röstning efter att röstningen har öppnat (i anonyma omröstningar låses den när röstningen öppnar). Om du inaktiverar den återställs alla röstvikter i omröstningen till `1`, och alla anpassade röstvikter för den omröstningen går förlorade.

Om din grupp använder viktad röstning i en återkommande process kan du aktivera **Använd viktad röstning** i en [omröstningsmall](/en/user_manual/polls/poll_templates). Omröstningar som startas från den mallen använder viktad röstning som standard.

![Inställningen Använd viktad röstning i en omröstning](poll-setting.png)

Viktad röstning fungerar med dessa omröstningstyper: [Förslag](/en/user_manual/polls/proposals), [Flerval](/en/user_manual/polls/choose), [Prickomröstning](/en/user_manual/polls/allocate), [Betygsomröstning](/en/user_manual/polls/score) och [Rangordning](/en/user_manual/polls/rank).

Du kan kombinera viktad röstning med [anonym röstning](/en/user_manual/polls/anonymous_voting) i samma omröstningstyper. När båda inställningarna är aktiverade ställer du in omröstningen så här:

1. I steg 1 (**Detaljer**), aktivera både **Rösterna är anonyma** och **Använd viktad röstning**.
2. I steg 2 (**Väljare**), välj vem som ska rösta.
3. I steg 3 (**Öppna och stäng**), välj **Spara som utkast (öppna senare)** om du behöver justera individuella röstvikter utöver gruppens standardvärden.
4. Öppna **Hantera väljare** i utkastet till omröstningen för att justera individuella röstvikter, ta bort väljare eller exportera röstlängden för granskning innan röstningen startar, och välj sedan **Öppna omröstningen**.

Så snart röstningen öppnar låses röstvikterna permanent och varje röst läggs direkt till i de viktade totalsummorna i stället för att sparas som en enskild röstsedel. Resultaten visar bara viktade totalsummor, utan antal väljare per alternativ.

Du kan fortfarande lägga till väljare i **Hantera väljare** medan en anonym viktad omröstning är öppen. Varje väljare som läggs till efter att omröstningen har öppnat får sin nuvarande röstvikt i gruppen (eller `1` om personen inte är medlem i gruppen), och den röstvikten kan inte ändras i omröstningen efteråt. Om någon går med i gruppen efter att röstningen har öppnat och behöver en anpassad röstvikt, ange deras röstvikt på gruppens sida **Medlemmar** innan du lägger till dem i omröstningen, och lämna **Ge även röster till personer som går med i denna grupp senare** omarkerad så att de inte automatiskt läggs till med en röstvikt på `1`.

Välj **Hantera väljare** och sedan röstvikten bredvid någons namn för att ändra en väljares röstvikt, eller välj **Ange alla röstvikter** för att ändra allas. Du kan kopiera varje medlems röstvikt från gruppen eller ge alla samma värde. Väljare som inte är medlemmar i gruppen får en röstvikt på `1`. I anonyma viktade omröstningar kan röstvikter bara ändras innan röstningen öppnar.

![Väljare i en omröstning med individuella röstvikter](poll-voter-weights.png)

<!-- translation-section: results -->

## Resultat

För namngivna omröstningar visar resultaten oviktade och viktade totalsummor sida vid sida:

- Omröstningar av typerna Förslag och Flerval visar **Röster** och **Viktade röster**.
- Omröstningar av typerna Prickomröstning, Betygsomröstning och Rangordning visar **Poäng** och **Viktade poäng**.

För anonyma viktade omröstningar visar resultaten endast de viktade totalsummorna och procentsatserna, så att antalet väljare per alternativ inte kan kombineras med de viktade totalsummorna för att identifiera enskilda väljare. Prickomröstningar och rangordningar utelämnar också genomsnitt per alternativ; betygsomröstningar behåller viktade genomsnitt.

Diagrammet visar det viktade resultatet. Välj en kolumnrubrik för att visa den kolumnen i diagrammet i stället. I namngivna omröstningar kan alla som kan se rösterna se varje väljares röstvikt. I stängda anonyma viktade omröstningar, när tillräckligt många olika väljare har deltagit, ser varje gruppmedlem, väljare i omröstningen och admin för omröstningen varje väljares låsta röstvikt så att vem som helst kan granska totalsummorna; under den gränsen ser varje väljare bara sin egen röstvikt. Se [Granska omröstningsresultat](/en/user_manual/polls/auditing_results) för hur du verifierar tilldelade, avgivna och ej avgivna röstvikter.

För omröstningar av typerna Förslag och Flerval visar **Röstade inte** antalet väljare som inte har röstat under **Röster** och deras sammanlagda röstvikt under **Viktade röster**. Dessa kolumner och **% av de röstberättigades röstvikt** inkluderar personer som inte har röstat i diagrammet. **% av den avgivna röstvikten** lämnar **Röstade inte** tomt och utesluter det från diagrammet.

Röstvikter gäller även för [kvorum](/en/user_manual/polls/quorum) och [krav på röstandel](/en/user_manual/polls/vote_share_requirements).

I exemplet nedan röstar Mateo **Håller med** med röstvikten `2`. Tre personer röstar **Håller inte med**, med röstvikterna `1`, `0` och `0`. Två personer, med röstvikterna `2` och `1`, har inte röstat.

Håller med har en av de fyra avgivna rösterna, men två tredjedelar av den avgivna röstvikten. Hälften av de röstberättigades röstvikt har deltagit, så kvorum på 60 procent har inte uppnåtts.

![Resultat för ett förslag med röster och viktade röster](weighted-proposal-result.png)
