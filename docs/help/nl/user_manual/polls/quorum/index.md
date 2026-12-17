---
title: Quorum
source_revision: d5292319e5aec268f9803c3573f75f68c894a0f5
source_file: docs/help/en/user_manual/polls/quorum/index.md
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-18'
sections:
  introduction: 1fbd8870fffa4778
  example-scenario: 3d9a26fb11dffb60
generated:
  introduction: 8d069f0577d8acfd
  example-scenario: 7ce9c6c101e95cba
title_source: 18ed8b6c5ab90343
title_generated: 18ed8b6c5ab90343
---

<!-- translation-section: introduction -->

# Quorum

Een quorum is het minimale percentage stemgerechtigde kiezers dat moet deelnemen om een peiling geldig te laten zijn. Gebruik het wanneer jouw besluitvormingsproces een minimale deelname vereist.

Bij [gewogen stemmen](/en/user_manual/polls/weighted_voting) wordt het quorum berekend op basis van stemgewichten. Mateo heeft bijvoorbeeld stemgewicht `2`, Ryan stemgewicht `1` en Jo stemgewicht `1`. Als alleen Mateo stemt, heeft de helft van het stemgerechtigde stemgewicht deelgenomen. Als Ryan ook stemt, bereikt de deelname 75 procent en is een quorum van 60 procent behaald.

Open bij het aanmaken van een peiling **Meer instellingen** en voer het vereiste percentage in bij **Quorum**. Laat het veld leeg als er geen quorum vereist is.

![De quoruminstelling met een deelnamequorum van 60 procent](./quorum-section.png)

Je kunt ook een quorum instellen in een [peilingssjabloon](/en/user_manual/polls/poll_templates/), zodat peilingen die met dat sjabloon worden aangemaakt dit standaard gebruiken.

Als een peiling sluit zonder het quorum te bereiken, geeft Loomio aan dat het quorum niet is behaald. De peiling wordt niet automatisch verlengd of geannuleerd. Een thread admin kan de peiling heropenen (als dat is toegestaan) of een conclusie delen waarin staat wat er vervolgens gebeurt.

<!-- translation-section: example-scenario -->

## Voorbeeldscenario

All Hands Sailing Club stemt over $2.800 uit de Club Regatta Reserve voor de Regional Coastal Championships.

Mateo selecteert **Start een stemming**, kiest een voorstelsjabloon, vult de titel, details, opties en duur in, en beperkt het stemmen tot de vijf commissieleden die verantwoordelijk zijn voor de regattafinanciering. Omdat de club 60 procent deelname vereist voor uitgaven uit de reserve, voert Mateo **60** in bij **Quorum** onder **Meer instellingen** en start het voorstel.

Mateo en Ryan zijn het eens. De grafiek wordt bijgewerkt, maar twee van de vijf stemgerechtigde kiezers betekent slechts 40 procent deelname, dus het quorum is nog niet bereikt.

![Twee van de vijf stemmen uitgebracht en het quorum nog niet bereikt](pie-chart-40.png)

Daarna is Jo het eens. Drie van de vijf stemgerechtigde kiezers hebben deelgenomen, waarmee het quorum van 60 procent is bereikt. Bij de vereiste staat nu een groen vinkje. Mateo kan de peiling vroegtijdig sluiten of wachten op de overige kiezers.

![Drie van de vijf stemmen uitgebracht en het quorum van 60 procent bereikt](pie-chart-60.png)
