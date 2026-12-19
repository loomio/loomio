---
sections:
  introduction: 566ce8dda668a638
  set-members-vote-weights: 2a3d29ebb9840017
  use-weighted-voting-in-a-poll: 72010f67038b04c9
  results: cbb438f53925b3c1
generated:
  introduction: fc4c20a76aeac3fb
  set-members-vote-weights: f8f5788c57d411b2
  use-weighted-voting-in-a-poll: b15b6731d9a69408
  results: 667b00e3021da953
title: Painotettu äänestys
title_source: 0b971991dfcacbab
title_generated: 6c6d53a110e6e406
source_revision: 8100bfb740fe27d0aa2d4bfad5105eb8cf6c0cbe
source_file: docs/help/en/user_manual/polls/weighted_voting/index.md
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-19'
needs_review:
  results: use "Pisteytys" instead of "pisteet" for "Score"
---

<!-- translation-section: introduction -->

# Painotettu äänestys

Painotetussa äänestyksessä jotkin äänet vaikuttavat tulokseen enemmän kuin toiset, sillä jokaiselle äänestäjälle määritetään äänipaino. Esimerkiksi:

- Asuinyhteisö antaa jokaiselle kiinteistölle yhden äänen. Kolmea kiinteistöä edustavan jäsenen äänipaino on `3`.
- Työosuuskunta myöntää äänioikeuden, kun jäsenyys on kestänyt määrätyn ajan. Uudempien jäsenten äänipaino on `0`, joten he voivat osallistua keskusteluun ja kokeilla äänestämistä vaikuttamatta tulokseen.
- Yritys antaa osakkeenomistajille ääniä heidän omistusosuutensa mukaan. Henkilön, joka omistaa 12,5 % osakkeista, äänipaino on `12.5`.

<!-- translation-section: set-members-vote-weights -->

## Aseta jäsenten äänipainot

Ryhmän ylläpitäjä voi avata ryhmän **Jäsenet**-sivun ja valita **Muokkaa äänimääriä**. Syötä äänipainot (`0` tai suurempi, enintään kolme desimaalia) ja valitse **Tallenna äänipainotukset**. Voit etsiä henkilöä nimellä tai sähköpostiosoitteella tai valita **Aseta kaikki äänipainotukset**, jos haluat antaa jokaiselle jäsenelle saman äänipainon.

![Ryhmän jäsenten äänipainot](member-weights.png)

Jäsenen äänipaino kopioidaan jokaiseen kyselyyn, kun hänet lisätään siihen. Äänipainon muuttaminen myöhemmin ei vaikuta olemassa oleviin kyselyihin.

<!-- translation-section: use-weighted-voting-in-a-poll -->

## Käytä painotettua äänestystä kyselyssä

Avaa kyselylomakkeen **Lisää asetuksia** ja valitse **Käytä painotettua äänestystä**. Voit ottaa painotetun äänestyksen käyttöön tai poistaa sen käytöstä äänestyksen alettua. Kun poistat sen käytöstä, kyselyn kaikkien äänipainojen arvoksi asetetaan `1`, ja kaikki kyseiseen kyselyyn määritetyt mukautetut äänipainot menetetään.

Jos ryhmäsi käyttää painotettua äänestystä vakiintuneessa prosessissa, ota [kyselymallissa](/en/user_manual/polls/poll_templates) käyttöön **Käytä painotettua äänestystä**. Tästä mallista aloitetut kyselyt käyttävät painotettua äänestystä oletusarvoisesti.

![Kyselyn Käytä painotettua äänestystä -valinta](poll-setting.png)

Painotettu äänestys toimii seuraavissa kyselytyypeissä: [Ehdotus](/en/user_manual/polls/proposals), [Valinta](/en/user_manual/polls/choose), [Pisteytys](/en/user_manual/polls/score), [Pistejako](/en/user_manual/polls/allocate) ja [Järjestys](/en/user_manual/polls/rank).

Voit yhdistää painotetun äänestyksen ja [anonyymin äänestyksen](/en/user_manual/polls/anonymous_voting) näissä samoissa kyselytyypeissä. Kun molemmat ovat käytössä, Loomio lukitsee äänipainot äänestyksen alkaessa ja lisää jokaisen äänen suoraan painotettuihin kokonaismääriin sen sijaan, että yksittäiset äänestysliput tallennettaisiin. Tuloksissa näkyvät vain painotetut kokonaismäärät ilman vaihtoehtokohtaisia äänestäjämääriä.

Nimetyissä kyselyissä voit muuttaa yhden äänestäjän äänipainoa valitsemalla **Hallitse äänestäjiä** ja sitten hänen nimensä vieressä olevan äänipainon, tai muuttaa kaikkien äänipainoja valitsemalla **Aseta kaikki äänipainotukset**. Voit kopioida kunkin jäsenen äänipainon ryhmästä tai antaa kaikille saman arvon. Äänestäjät, jotka eivät ole ryhmän jäseniä, saavat äänipainon `1`.

![Kyselyn äänestäjät ja heidän yksilölliset äänipainonsa](poll-voter-weights.png)

<!-- translation-section: results -->

## Tulokset

Nimetyissä kyselyissä tuloksissa näkyvät painottamattomat ja painotetut kokonaismäärät rinnakkain:

- Ehdotus- ja Valinta-kyselyissä näkyvät **Äänet** ja **Painotetut äänet**.
- Pisteytys-, Pistejako- ja Järjestys-kyselyissä näkyvät **Pisteet** ja **Painotetut pisteet**.

Anonyymeissä painotetuissa kyselyissä tuloksissa näkyvät vain painotetut kokonaismäärät ja prosenttiosuudet, jotta vaihtoehtokohtaisia äänestäjämääriä ei voida yhdistää painotettuihin kokonaismääriin yksittäisten äänestäjien tunnistamiseksi.

Kaavio näyttää painotetun tuloksen. Valitse sarakkeen otsikko, jos haluat näyttää kyseisen sarakkeen kaaviossa. Jokainen, joka näkee äänet, näkee myös kunkin äänestäjän äänipainon.

Ehdotus- ja Valinta-kyselyissä **Ei äänestänyt** näyttää vielä äänestämättömien määrän sarakkeessa **Äänet** ja heidän yhteenlasketun äänipainonsa sarakkeessa **Painotetut äänet**. Nämä sarakkeet ja **% äänioikeutettujen äänipainosta** sisällyttävät kaavioon myös ne, jotka eivät ole äänestäneet. **% annettujen äänten äänipainosta** jättää **Ei äänestänyt** -kohdan tyhjäksi ja pois kaaviosta.

Äänipainot koskevat myös [päätösvaltaisuutta](/en/user_manual/polls/quorum) ja [ääniosuusvaatimuksia](/en/user_manual/polls/vote_share_requirements).

Alla olevassa esimerkissä Mateo äänestää **Samaa mieltä** äänipainolla `2`. Kolme henkilöä äänestää **Eri mieltä** äänipainoilla `1`, `0` ja `0`. Kaksi henkilöä, joiden äänipainot ovat `2` ja `1`, ei ole äänestänyt.

Samaa mieltä -vaihtoehto on saanut yhden neljästä annetusta äänestä, mutta kaksi kolmasosaa annettujen äänten äänipainosta. Puolet äänioikeutettujen äänipainosta on osallistunut, joten 60 prosentin päätösvaltaisuusrajaa ei ole saavutettu.

![Ehdotuksen tulos, jossa näkyvät äänet ja painotetut äänet](weighted-proposal-result.png)
