---
sections:
  introduction: 566ce8dda668a638
  set-members-vote-weights: 8bd2b5e12c62cc9a
  use-weighted-voting-in-a-poll: 3ef6a6c6f756931c
  results: f42cf4ba1a8fe022
generated:
  introduction: 293d7f7aee47e6d3
  set-members-vote-weights: 040d8c5c9fb9ea57
  use-weighted-voting-in-a-poll: 41e867a87d84ed99
  results: ed6eefd611f42d97
title: Gewogen stemmen
title_source: 0b971991dfcacbab
title_generated: ae4290c895e6ff10
source_revision: 5afc0e1e6af2d772c11f3fd94efc0a183d7c61af
source_file: docs/help/en/user_manual/polls/weighted_voting/index.md
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-30'
---

<!-- translation-section: introduction -->

# Gewogen stemmen

Met gewogen stemmen tellen sommige stemmen zwaarder mee dan andere doordat elke kiezer een stemgewicht krijgt. Bijvoorbeeld:

- Een woongemeenschap geeft elke woning één stem. Een lid dat drie woningen vertegenwoordigt, heeft een stemgewicht van `3`.
- Een werknemerscoöperatie kent stemrecht toe na een vaste periode van lidmaatschap. Nieuwere leden krijgen een stemgewicht van `0`, zodat ze kunnen deelnemen aan de discussie en het stemmen kunnen uitproberen zonder het resultaat te beïnvloeden.
- Een bedrijf geeft aandeelhouders stemmen op basis van hun aandelenbelang. Iemand die 12,5% van de aandelen bezit, heeft een stemgewicht van `12.5`.

<!-- translation-section: set-members-vote-weights -->

## Stemgewichten van leden instellen

Een admin van de groep kan het tabblad **Leden** van de groep openen, **Acties** selecteren en **Stemgewichten bewerken** kiezen. Voer naast elk lid een stemgewicht in (`0` of hoger, met maximaal drie decimalen) en selecteer **Stemgewichten opslaan**. Je kunt op naam of e-mailadres zoeken om iemand te vinden, of **Alle stemgewichten instellen** selecteren om het standaard stemgewicht voor iedereen in de groep in te stellen.

![Stemgewichten van groepsleden](member-weights.png)

Het stemgewicht van een lid wordt gekopieerd naar elke peiling waaraan dat lid wordt toegevoegd. Als je het later wijzigt, heeft dat geen invloed op bestaande peilingen.

<!-- translation-section: use-weighted-voting-in-a-poll -->

## Gewogen stemmen gebruiken in een peiling

Selecteer in het peilingformulier **Gewogen stemmen gebruiken**. Bij peilingen op naam kun je gewogen stemmen in- of uitschakelen nadat het stemmen is begonnen (bij anonieme peilingen wordt dit vergrendeld zodra het stemmen begint). Als je het uitschakelt, wordt elk stemgewicht in de peiling teruggezet op `1` en gaan alle aangepaste stemgewichten voor die peiling verloren.

Als jouw groep gewogen stemmen gebruikt voor een vast proces, schakel dan **Gewogen stemmen gebruiken** in een [peilingsjabloon](/en/user_manual/polls/poll_templates) in. Peilingen die vanuit dat sjabloon worden gestart, gebruiken standaard gewogen stemmen.

![De instelling Gewogen stemmen gebruiken in een peiling](poll-setting.png)

Gewogen stemmen werkt met deze peilingtypen: [Voorstel](/en/user_manual/polls/proposals), [Meerkeuze](/en/user_manual/polls/choose), [Puntenverdeling](/en/user_manual/polls/allocate), [Beoordelingspeiling](/en/user_manual/polls/score) en [Ranking](/en/user_manual/polls/rank).

Je kunt gewogen stemmen combineren met [anoniem stemmen](/en/user_manual/polls/anonymous_voting) in diezelfde peilingtypen. Wanneer beide instellingen zijn ingeschakeld, stel je de peiling als volgt in:

1. Schakel in stap 1 (**Details**) zowel **Stemmen zijn anoniem** als **Gewogen stemmen gebruiken** in.
2. Kies in stap 2 (**Kiezers**) wie er gaat stemmen.
3. Selecteer in stap 3 (**Openen & sluiten**) **Opslaan als concept (later openen)** als je individuele stemgewichten wilt aanpassen ten opzichte van de standaardwaarden van jouw groep.
4. Open **Kiezers beheren** in de conceptpeiling om individuele stemgewichten aan te passen, kiezers te verwijderen of de kiezerslijst te exporteren ter controle voordat het stemmen begint, en selecteer daarna **Stemmen openen**.

Zodra het stemmen begint, worden de stemgewichten permanent vergrendeld en wordt elke stem direct opgeteld bij de gewogen totalen in plaats van als een individuele stem te worden opgeslagen. De resultaten tonen alleen de gewogen totalen, zonder het aantal kiezers per optie.

Je kunt nog steeds kiezers toevoegen in **Kiezers beheren** terwijl een anonieme gewogen peiling open is. Elke kiezer die na het openen wordt toegevoegd, krijgt het huidige groepsstemgewicht (of `1` als diegene geen lid van de groep is), en dat stemgewicht kan daarna niet meer in de peiling worden gewijzigd. Als iemand na het openen van het stemmen lid wordt van de groep en een aangepast stemgewicht nodig heeft, stel dan het stemgewicht in op de pagina **Leden** van de groep voordat je diegene aan de peiling toevoegt, en laat **Geef ook stemmen aan mensen die later lid worden van deze groep** uitgevinkt, zodat diegene niet automatisch met een stemgewicht van `1` wordt toegevoegd.

Selecteer **Kiezers beheren** en vervolgens het stemgewicht naast de naam van een kiezer om dat stemgewicht te wijzigen, of selecteer **Alle stemgewichten instellen** om de stemgewichten van iedereen te wijzigen. Je kunt het stemgewicht van elk lid uit de groep kopiëren of iedereen dezelfde waarde geven. Kiezers die geen lid van de groep zijn, krijgen een stemgewicht van `1`. Bij anonieme gewogen peilingen kunnen stemgewichten alleen worden gewijzigd voordat het stemmen begint.

![Kiezers in een peiling met individuele stemgewichten](poll-voter-weights.png)

<!-- translation-section: results -->

## Resultaten

Bij peilingen op naam tonen de resultaten de ongewogen en gewogen totalen naast elkaar:

- Peilingen van de typen Voorstel en Meerkeuze tonen **Stemmen** en **Gewogen stemmen**.
- Peilingen van de typen Puntenverdeling, Beoordelingspeiling en Ranking tonen **Punten** en **Gewogen punten**.

Bij anonieme gewogen peilingen tonen de resultaten alleen de gewogen totalen en percentages, zodat het aantal kiezers per optie niet kan worden gecombineerd met de gewogen totalen om individuele kiezers te identificeren. Bij peilingen van de typen Puntenverdeling en Ranking worden ook geen gemiddelden per optie getoond; Beoordelingspeilingen behouden gewogen gemiddelden.

De grafiek toont het gewogen resultaat. Selecteer een kolomkop om die kolom in de grafiek weer te geven. Bij peilingen op naam kan iedereen die de stemmen kan zien het stemgewicht van elke kiezer zien. Bij gesloten anonieme gewogen peilingen ziet, zodra voldoende verschillende kiezers hebben deelgenomen, elk groepslid, elke kiezer in de peiling en elke peilingadmin het vergrendelde stemgewicht van elke kiezer zodat iedereen de totalen kan controleren; onder die drempel ziet elke kiezer alleen het eigen stemgewicht. Zie [Peilingresultaten controleren](/en/user_manual/polls/auditing_results) voor hoe je toegekende, uitgebrachte en niet-uitgebrachte stemgewichten kunt controleren.

Bij peilingen van de typen Voorstel en Meerkeuze toont **Niet gestemd** het aantal kiezers dat nog niet heeft gestemd onder **Stemmen** en hun totale stemgewicht onder **Gewogen stemmen**. Deze kolommen en **% van het stemgerechtigde stemgewicht** nemen mensen die nog niet hebben gestemd mee in de grafiek. Bij **% van het uitgebrachte stemgewicht** blijft **Niet gestemd** leeg en wordt het niet meegenomen in de grafiek.

Stemgewichten gelden ook voor het [quorum](/en/user_manual/polls/quorum) en de [vereisten voor het stemmenaandeel](/en/user_manual/polls/vote_share_requirements).

In het onderstaande voorbeeld stemt Mateo **Eens** met een stemgewicht van `2`. Drie mensen stemmen **Oneens**, met stemgewichten van `1`, `0` en `0`. Twee mensen, met stemgewichten van `2` en `1`, hebben nog niet gestemd.

Eens heeft één van de vier uitgebrachte stemmen, maar twee derde van het uitgebrachte stemgewicht. De helft van het stemgerechtigde stemgewicht heeft deelgenomen, dus het quorum van 60 procent is niet bereikt.

![Het resultaat van een voorstel met stemmen en gewogen stemmen](weighted-proposal-result.png)
