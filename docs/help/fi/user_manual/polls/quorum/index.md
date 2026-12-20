---
title: Päätösvaltaisuus
source_revision: 1a05b2922c155f10c3a3c2750afd7a24649fbb1a
source_file: docs/help/en/user_manual/polls/quorum/index.md
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-21'
sections:
  introduction: 0dc1d52da1b95d96
  example-scenario: a9523607967e6165
generated:
  introduction: c3ceca52c136a773
  example-scenario: 426236b91d52dca6
title_source: 18ed8b6c5ab90343
title_generated: 231a357976471e5a
---

<!-- translation-section: introduction -->

# Päätösvaltaisuus

Päätösvaltaisuus tarkoittaa sitä vähimmäisprosenttia äänioikeutetuista äänestäjistä, jonka on osallistuttava, jotta kysely voidaan hyväksyä. Käytä sitä, kun päätöksentekoprosessisi edellyttää tiettyä osallistumistasoa.

Kun käytät [painotettua äänestystä](/en/user_manual/polls/weighted_voting), päätösvaltaisuus lasketaan äänipainojen perusteella. Esimerkiksi Mateon äänipaino on `2`, Ryanin `1` ja Jon `1`. Jos vain Mateo äänestää, osallistuneiden osuus on puolet äänioikeutettujen yhteenlasketusta äänipainosta. Jos myös Ryan äänestää, osallistuminen nousee 75 prosenttiin, jolloin 60 prosentin päätösvaltaisuus saavutetaan.

Kun luot kyselyn, valitse **Päätösvaltaisuus**-kohdasta **Vähintään** tai **Yli** ja syötä vaadittu prosenttiosuus. Käytä vaihtoehtoa **Vähintään**, kun tarkan prosenttiosuuden saavuttaminen riittää päätösvaltaisuuteen (esimerkiksi 60 prosenttia tai enemmän), tai vaihtoehtoa **Yli**, kun osallistumisen on oltava prosenttiosuutta suurempi (esimerkiksi yli 50 prosenttia ehdottomaan enemmistöön). Jätä prosenttiosuus tyhjäksi, jos päätösvaltaisuutta ei edellytetä.

![Päätösvaltaisuusasetus, jossa vaadittu osallistuminen on 60 prosenttia](./quorum-section.png)

Voit asettaa päätösvaltaisuuden myös [kyselymallissa](/en/user_manual/polls/poll_templates/), jolloin mallista luodut kyselyt käyttävät sitä oletuksena.

Jos kysely sulkeutuu ilman, että päätösvaltaisuus saavutetaan, Loomio näyttää, ettei päätösvaltaisuutta saavutettu. Kysely ei automaattisesti jatku tai peruunnu. Ketjun ylläpitäjä voi avata kyselyn uudelleen (jos se on sallittua) tai jakaa johtopäätöksen, jossa kerrotaan, mitä tapahtuu seuraavaksi.

<!-- translation-section: example-scenario -->

## Esimerkkitilanne

All Hands Sailing Club äänestää 2 800 dollarin käyttämisestä seuran regattarahastosta alueellisiin rannikkomestaruuskilpailuihin.

Mateo valitsee **Aloita äänestys**, valitsee ehdotusmallin, täyttää otsikon, tiedot ja vaihtoehdot, syöttää **Päätösvaltaisuus**-kohtaan arvon **60** vaihtoehdolla **Vähintään**, kutsuu **Hallitse äänestäjiä** -kohdassa viisi regattarahoituksesta vastaavaa toimikunnan jäsentä ja asettaa äänestysajat **Avaa ja sulje** -kohdassa.

Mateo ja Ryan valitsevat Samaa mieltä. Kaavio päivittyy, mutta kaksi viidestä äänioikeutetusta äänestäjästä tarkoittaa vain 40 prosentin osallistumista, joten päätösvaltaisuutta ei ole vielä saavutettu.

![Kaksi viidestä äänestä on annettu, eikä päätösvaltaisuutta ole vielä saavutettu](pie-chart-40.png)

Jo valitsee sitten Samaa mieltä. Kolme viidestä äänioikeutetusta äänestäjästä on osallistunut, joten 60 prosentin päätösvaltaisuus on saavutettu. Vaatimuksen kohdalla näkyy nyt vihreä valintamerkki. Mateo voi sulkea kyselyn etuajassa tai odottaa muiden äänestäjien ääniä.

![Kolme viidestä äänestä on annettu, ja 60 prosentin päätösvaltaisuus on saavutettu](pie-chart-60.png)
