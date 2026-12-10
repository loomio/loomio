---
sections:
  introduction: 885a154beca10592
  example-scenario: 2c4be2012a2bcba4
generated:
  introduction: dbad4076e5c08bdf
  example-scenario: 2dc2cf6b6ac10ac4
title: Kvórum
title_source: 18ed8b6c5ab90343
title_generated: 956f750153bd9930
source_revision: c3468cd2cca41e549a30703466c65aedc94e697e
source_file: docs/help/en/user_manual/polls/quorum/index.md
translated:
  provider: codex/gpt-6.1-sol
  'on': '2026-12-10'
---

<!-- translation-section: introduction -->

# Kvórum

Kvórum je minimální procento oprávněných hlasujících, kteří se musí zúčastnit hlasování, aby mohla být anketa schválena. Použij ho, když tvůj rozhodovací proces vyžaduje minimální účast.

Při [váženém hlasování](/en/user_manual/polls/weighted_voting) se kvórum počítá podle vah hlasů. Například Jamie má váhu hlasu `2`, Samira `1` a Alex `1`. Pokud hlasuje pouze Jamie, účast odpovídá polovině celkové váhy hlasů oprávněných hlasujících. Pokud hlasuje i Samira, účast dosáhne 75 procent, čímž je splněno kvórum 60 procent.

Při vytváření ankety otevři **Další nastavení** a do pole **Kvórum** zadej požadované procento. Pokud kvórum není potřeba, nech pole prázdné.

![Nastavení kvóra s požadovanou účastí 60 procent](./quorum-section.png)

Kvórum můžeš nastavit také v [šabloně ankety](/en/user_manual/polls/poll_templates/), aby ho ankety vytvořené z této šablony používaly ve výchozím nastavení.

Pokud se anketa uzavře bez dosažení kvóra, Loomio zobrazí, že kvórum nebylo splněno. Anketa se automaticky neprodlouží ani nezruší. Správce vlákna může anketu znovu otevřít (pokud je to povoleno) nebo sdílet závěr s vysvětlením dalšího postupu.

<!-- translation-section: example-scenario -->

## Příklad

Družstvo Oatmilk diskutuje o šestitýdenním zkušebním provozu vratných lahví a potřebuje schválit rozpočet na tento provoz.

Jamie vybere **Zahájit hlasování**, zvolí šablonu návrhu a vyplní název, podrobnosti, možnosti, délku hlasování a nastavení hlasujících.

![Název návrhu, podrobnosti, možnosti, délka hlasování a nastavení hlasujících](proposal-options.png)

Jamie omezí hlasování na pět lidí odpovědných za rozpočet zkušebního provozu. Protože družstvo u významných rozhodnutí vyžaduje účast 60 procent, Jamie zadá do pole **Kvórum** hodnotu **60** a zahájí hlasování o návrhu.

Než někdo odevzdá hlas, panel výsledků ukazuje, že kvóra zatím nebylo dosaženo.

![Žádné odevzdané hlasy a kvórum 60 procent zatím není dosaženo](pie-chart-0.png)

Jamie hlasuje pro **Souhlasím** a Samira pro **Nesouhlasím**. Graf se aktualizuje, ale dva z pěti oprávněných hlasujících představují účast pouze 40 procent, takže kvóra stále není dosaženo.

![Odevzdány dva z pěti hlasů a kvórum zatím není dosaženo](pie-chart-40.png)

Alex poté hlasuje pro **Souhlasím**. Hlasování se zúčastnili tři z pěti oprávněných hlasujících, čímž bylo dosaženo kvóra 60 procent. U požadavku se nyní zobrazí zelená značka zaškrtnutí. Jamie může anketu uzavřít předčasně nebo počkat na zbývající hlasující.

![Odevzdány tři z pěti hlasů a kvórum 60 procent je dosaženo](pie-chart-60.png)
