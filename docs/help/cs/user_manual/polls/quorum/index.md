---
sections:
  introduction: 0dc1d52da1b95d96
  example-scenario: a9523607967e6165
generated:
  introduction: b5c2910b1a1f64dc
  example-scenario: 511564d2d762de01
title: Kvórum
title_source: 18ed8b6c5ab90343
title_generated: 956f750153bd9930
source_revision: 1a05b2922c155f10c3a3c2750afd7a24649fbb1a
source_file: docs/help/en/user_manual/polls/quorum/index.md
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-21'
---

<!-- translation-section: introduction -->

# Kvórum

Kvórum je minimální procento oprávněných hlasujících, kteří se musí zúčastnit hlasování, aby mohla být anketa schválena. Použij ho, když tvůj rozhodovací proces vyžaduje minimální účast.

Při [váženém hlasování](/en/user_manual/polls/weighted_voting) se kvórum počítá podle vah hlasů. Například Mateo má váhu hlasu `2`, Ryan `1` a Jo `1`. Pokud hlasuje pouze Mateo, účast odpovídá polovině celkové váhy hlasů oprávněných hlasujících. Pokud hlasuje i Ryan, účast dosáhne 75 procent, čímž je splněno kvórum 60 procent.

Při vytváření ankety vyber v sekci **Kvórum** možnost **Alespoň** nebo **Více než** a zadej požadované procento. Možnost **Alespoň** použij, když ke splnění kvóra stačí dosáhnout přesně zadaného procenta (například 60 procent a více), a **Více než**, když účast musí být vyšší než zadané procento (například více než 50 procent pro nadpoloviční většinu). Pokud kvórum není potřeba, nech pole prázdné.

![Nastavení kvóra s požadovanou účastí 60 procent](./quorum-section.png)

Kvórum můžeš nastavit také v [šabloně ankety](/en/user_manual/polls/poll_templates/), aby ho ankety vytvořené z této šablony používaly ve výchozím nastavení.

Pokud se anketa uzavře bez dosažení kvóra, Loomio zobrazí, že kvórum nebylo splněno. Anketa se automaticky neprodlouží ani nezruší. Správce vlákna může anketu znovu otevřít (pokud je to povoleno) nebo sdílet závěr s vysvětlením dalšího postupu.

<!-- translation-section: example-scenario -->

## Příklad

Jachtařský klub All Hands hlasuje o 2 800 $ z klubové rezervy na regaty pro regionální pobřežní mistrovství.

Mateo vybere **Zahájit hlasování**, zvolí šablonu návrhu, vyplní název, podrobnosti a možnosti, v sekci **Kvórum** zadá **60** s možností **Alespoň**, v sekci **Spravovat hlasující** pozve pět členů výboru odpovědných za financování regat a v sekci **Otevření a uzavření** nastaví dobu hlasování.

Mateo a Ryan souhlasí. Graf se aktualizuje, ale dva z pěti oprávněných hlasujících představují účast pouze 40 procent, takže kvóra zatím nebylo dosaženo.

![Odevzdány dva z pěti hlasů a kvórum zatím není dosaženo](pie-chart-40.png)

Jo poté souhlasí. Hlasování se zúčastnili tři z pěti oprávněných hlasujících, čímž bylo dosaženo kvóra 60 procent. U požadavku se nyní zobrazí zelená značka zaškrtnutí. Mateo může anketu uzavřít předčasně nebo počkat na zbývající hlasující.

![Odevzdány tři z pěti hlasů a kvórum 60 procent je dosaženo](pie-chart-60.png)
