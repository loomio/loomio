---
sections:
  introduction: 636ef6d4a8c3243e
  example-scenario: 4d7f0deadb9e92ec
generated:
  introduction: 98513d9d4c25a280
  example-scenario: 1c91485a1d4672c3
title: Kvórum
title_source: 18ed8b6c5ab90343
title_generated: 956f750153bd9930
source_revision: d93e440de695331315771f8508cf917397c142e9
source_file: docs/help/en/user_manual/polls/quorum/index.md
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-19'
---

<!-- translation-section: introduction -->

# Kvórum

Kvórum je minimální procento oprávněných hlasujících, kteří se musí zúčastnit hlasování, aby mohla být anketa schválena. Použij ho, když tvůj rozhodovací proces vyžaduje minimální účast.

Při [váženém hlasování](/en/user_manual/polls/weighted_voting) se kvórum počítá podle vah hlasů. Například Mateo má váhu hlasu `2`, Ryan `1` a Jo `1`. Pokud hlasuje pouze Mateo, účast odpovídá polovině celkové váhy hlasů oprávněných hlasujících. Pokud hlasuje i Ryan, účast dosáhne 75 procent, čímž je splněno kvórum 60 procent.

Při vytváření ankety otevři **Další nastavení**, v sekci **Kvórum** vyber **Alespoň** nebo **Více než** a zadej požadované procento. Možnost **Alespoň** použij, když ke splnění kvóra stačí dosáhnout přesně zadaného procenta (například 60 procent a více), a **Více než**, když účast musí být vyšší než zadané procento (například více než 50 procent pro nadpoloviční většinu). Pokud kvórum není potřeba, nech pole prázdné.

![Nastavení kvóra s požadovanou účastí 60 procent](./quorum-section.png)

Kvórum můžeš nastavit také v [šabloně ankety](/en/user_manual/polls/poll_templates/), aby ho ankety vytvořené z této šablony používaly ve výchozím nastavení.

Pokud se anketa uzavře bez dosažení kvóra, Loomio zobrazí, že kvórum nebylo splněno. Anketa se automaticky neprodlouží ani nezruší. Správce vlákna může anketu znovu otevřít (pokud je to povoleno) nebo sdílet závěr s vysvětlením dalšího postupu.

<!-- translation-section: example-scenario -->

## Příklad

Jachtařský klub All Hands hlasuje o 2 800 $ z klubové rezervy na regaty pro regionální pobřežní mistrovství.

Mateo vybere **Zahájit hlasování**, zvolí šablonu návrhu, vyplní název, podrobnosti, možnosti a délku hlasování, v sekci **Další nastavení** u položky **Kvórum** zadá **60** s možností **Alespoň**, zahájí hlasování o návrhu a v sekci **Spravovat hlasující** pozve pět členů výboru odpovědných za financování regat.

Mateo a Ryan souhlasí. Graf se aktualizuje, ale dva z pěti oprávněných hlasujících představují účast pouze 40 procent, takže kvóra zatím nebylo dosaženo.

![Odevzdány dva z pěti hlasů a kvórum zatím není dosaženo](pie-chart-40.png)

Jo poté souhlasí. Hlasování se zúčastnili tři z pěti oprávněných hlasujících, čímž bylo dosaženo kvóra 60 procent. U požadavku se nyní zobrazí zelená značka zaškrtnutí. Mateo může anketu uzavřít předčasně nebo počkat na zbývající hlasující.

![Odevzdány tři z pěti hlasů a kvórum 60 procent je dosaženo](pie-chart-60.png)
