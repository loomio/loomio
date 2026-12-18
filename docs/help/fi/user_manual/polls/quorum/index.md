---
title: Päätösvaltaisuus
source_revision: d5292319e5aec268f9803c3573f75f68c894a0f5
source_file: docs/help/en/user_manual/polls/quorum/index.md
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-18'
sections:
  introduction: 1fbd8870fffa4778
  example-scenario: 3d9a26fb11dffb60
generated:
  introduction: e78c2ea2e14f407f
  example-scenario: b7fcc660518f10f6
title_source: 18ed8b6c5ab90343
title_generated: 231a357976471e5a
---

<!-- translation-section: introduction -->

# Päätösvaltaisuus

Päätösvaltaisuus tarkoittaa sitä vähimmäisprosenttia äänioikeutetuista äänestäjistä, jonka on osallistuttava, jotta kysely voidaan hyväksyä. Käytä sitä, kun päätöksentekoprosessisi edellyttää tiettyä osallistumistasoa.

Kun käytät [painotettua äänestystä](/en/user_manual/polls/weighted_voting), päätösvaltaisuus lasketaan äänipainojen perusteella. Esimerkiksi Mateon äänipaino on `2`, Ryanin `1` ja Jon `1`. Jos vain Mateo äänestää, osallistuneiden osuus on puolet äänioikeutettujen yhteenlasketusta äänipainosta. Jos myös Ryan äänestää, osallistuminen nousee 75 prosenttiin, jolloin 60 prosentin päätösvaltaisuus saavutetaan.

Kun luot kyselyn, avaa **Lisää asetuksia** ja syötä vaadittu prosenttiosuus kenttään **Päätösvaltaisuus**. Jätä kenttä tyhjäksi, jos päätösvaltaisuutta ei edellytetä.

![Päätösvaltaisuusasetus, jossa vaadittu osallistuminen on 60 prosenttia](./quorum-section.png)

Voit asettaa päätösvaltaisuuden myös [kyselymallissa](/en/user_manual/polls/poll_templates/), jolloin mallista luodut kyselyt käyttävät sitä oletuksena.

Jos kysely sulkeutuu ilman, että päätösvaltaisuus saavutetaan, Loomio näyttää, ettei päätösvaltaisuutta saavutettu. Kysely ei automaattisesti jatku tai peruunnu. Ketjun ylläpitäjä voi avata kyselyn uudelleen (jos se on sallittua) tai jakaa johtopäätöksen, jossa kerrotaan, mitä tapahtuu seuraavaksi.

<!-- translation-section: example-scenario -->

## Esimerkkitilanne

All Hands Sailing Club äänestää 2 800 dollarin käyttämisestä seuran regattarahastosta alueellisiin rannikkomestaruuskilpailuihin.

Mateo valitsee **Aloita äänestys**, valitsee ehdotusmallin, täyttää otsikon, tiedot, vaihtoehdot ja keston sekä rajaa äänestyksen viiteen regattarahoituksesta vastaavaan toimikunnan jäseneen. Koska seura edellyttää rahastovarojen käyttöön 60 prosentin osallistumista, Mateo syöttää **Lisää asetuksia** -kohdan kenttään **Päätösvaltaisuus** arvon **60** ja käynnistää ehdotuksen.

Mateo ja Ryan valitsevat Samaa mieltä. Kaavio päivittyy, mutta kaksi viidestä äänioikeutetusta äänestäjästä tarkoittaa vain 40 prosentin osallistumista, joten päätösvaltaisuutta ei ole vielä saavutettu.

![Kaksi viidestä äänestä on annettu, eikä päätösvaltaisuutta ole vielä saavutettu](pie-chart-40.png)

Jo valitsee sitten Samaa mieltä. Kolme viidestä äänioikeutetusta äänestäjästä on osallistunut, joten 60 prosentin päätösvaltaisuus on saavutettu. Vaatimuksen kohdalla näkyy nyt vihreä valintamerkki. Mateo voi sulkea kyselyn etuajassa tai odottaa muiden äänestäjien ääniä.

![Kolme viidestä äänestä on annettu, ja 60 prosentin päätösvaltaisuus on saavutettu](pie-chart-60.png)
