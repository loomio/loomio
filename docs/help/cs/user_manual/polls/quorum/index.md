---
sections:
  introduction: 1fbd8870fffa4778
  example-scenario: 3d9a26fb11dffb60
generated:
  introduction: 28215927d8f1c2d5
  example-scenario: 36f536aa8260ee8c
title: Kvórum
title_source: 18ed8b6c5ab90343
title_generated: 956f750153bd9930
source_revision: d5292319e5aec268f9803c3573f75f68c894a0f5
source_file: docs/help/en/user_manual/polls/quorum/index.md
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-18'
---

<!-- translation-section: introduction -->

# Kvórum

Kvórum je minimální procento oprávněných hlasujících, kteří se musí zúčastnit hlasování, aby mohla být anketa schválena. Použij ho, když tvůj rozhodovací proces vyžaduje minimální účast.

Při [váženém hlasování](/en/user_manual/polls/weighted_voting) se kvórum počítá podle vah hlasů. Například Mateo má váhu hlasu `2`, Ryan `1` a Jo `1`. Pokud hlasuje pouze Mateo, účast odpovídá polovině celkové váhy hlasů oprávněných hlasujících. Pokud hlasuje i Ryan, účast dosáhne 75 procent, čímž je splněno kvórum 60 procent.

Při vytváření ankety otevři **Další nastavení** a do pole **Kvórum** zadej požadované procento. Pokud kvórum není potřeba, nech pole prázdné.

![Nastavení kvóra s požadovanou účastí 60 procent](./quorum-section.png)

Kvórum můžeš nastavit také v [šabloně ankety](/en/user_manual/polls/poll_templates/), aby ho ankety vytvořené z této šablony používaly ve výchozím nastavení.

Pokud se anketa uzavře bez dosažení kvóra, Loomio zobrazí, že kvórum nebylo splněno. Anketa se automaticky neprodlouží ani nezruší. Správce vlákna může anketu znovu otevřít (pokud je to povoleno) nebo sdílet závěr s vysvětlením dalšího postupu.

<!-- translation-section: example-scenario -->

## Příklad

Jachtařský klub All Hands hlasuje o 2 800 $ z klubové rezervy na regaty pro regionální pobřežní mistrovství.

Mateo vybere **Zahájit hlasování**, zvolí šablonu návrhu, vyplní název, podrobnosti, možnosti a délku hlasování a omezí hlasování na pět členů výboru odpovědných za financování regat. Protože klub u výdajů z rezervy vyžaduje účast 60 procent, Mateo zadá v sekci **Další nastavení** do pole **Kvórum** hodnotu **60** a zahájí hlasování o návrhu.

Mateo a Ryan souhlasí. Graf se aktualizuje, ale dva z pěti oprávněných hlasujících představují účast pouze 40 procent, takže kvóra zatím nebylo dosaženo.

![Odevzdány dva z pěti hlasů a kvórum zatím není dosaženo](pie-chart-40.png)

Jo poté souhlasí. Hlasování se zúčastnili tři z pěti oprávněných hlasujících, čímž bylo dosaženo kvóra 60 procent. U požadavku se nyní zobrazí zelená značka zaškrtnutí. Mateo může anketu uzavřít předčasně nebo počkat na zbývající hlasující.

![Odevzdány tři z pěti hlasů a kvórum 60 procent je dosaženo](pie-chart-60.png)
