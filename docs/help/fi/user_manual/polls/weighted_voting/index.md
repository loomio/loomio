---
sections:
  introduction: 566ce8dda668a638
  set-members-vote-weights: 8bd2b5e12c62cc9a
  use-weighted-voting-in-a-poll: 3ef6a6c6f756931c
  results: f42cf4ba1a8fe022
generated:
  introduction: fc4c20a76aeac3fb
  set-members-vote-weights: d3a82c586dcd23a2
  use-weighted-voting-in-a-poll: 6319d4e041a8eb99
  results: 7323ab70435a8d38
title: Painotettu äänestys
title_source: 0b971991dfcacbab
title_generated: 6c6d53a110e6e406
source_revision: 5afc0e1e6af2d772c11f3fd94efc0a183d7c61af
source_file: docs/help/en/user_manual/polls/weighted_voting/index.md
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-30'
---

<!-- translation-section: introduction -->

# Painotettu äänestys

Painotetussa äänestyksessä jotkin äänet vaikuttavat tulokseen enemmän kuin toiset, sillä jokaiselle äänestäjälle määritetään äänipaino. Esimerkiksi:

- Asuinyhteisö antaa jokaiselle kiinteistölle yhden äänen. Kolmea kiinteistöä edustavan jäsenen äänipaino on `3`.
- Työosuuskunta myöntää äänioikeuden, kun jäsenyys on kestänyt määrätyn ajan. Uudempien jäsenten äänipaino on `0`, joten he voivat osallistua keskusteluun ja kokeilla äänestämistä vaikuttamatta tulokseen.
- Yritys antaa osakkeenomistajille ääniä heidän omistusosuutensa mukaan. Henkilön, joka omistaa 12,5 % osakkeista, äänipaino on `12.5`.

<!-- translation-section: set-members-vote-weights -->

## Aseta jäsenten äänipainot

Ryhmän ylläpitäjä voi avata ryhmän **Jäsenet**-välilehden, valita **Toiminnot** ja sitten **Muokkaa äänimääriä**. Syötä äänipainot (`0` tai suurempi, enintään kolme desimaalia) kunkin jäsenen kohdalle ja valitse **Tallenna äänipainotukset**. Voit etsiä henkilöä nimellä tai sähköpostiosoitteella tai valita **Aseta kaikki äänipainotukset** asettaaksesi oletusäänipainon kaikille ryhmässä.

![Ryhmän jäsenten äänipainot](member-weights.png)

Jäsenen äänipaino kopioidaan jokaiseen kyselyyn, kun hänet lisätään siihen. Äänipainon muuttaminen myöhemmin ei vaikuta olemassa oleviin kyselyihin.

<!-- translation-section: use-weighted-voting-in-a-poll -->

## Käytä painotettua äänestystä kyselyssä

Valitse kyselylomakkeessa **Käytä painotettua äänestystä**. Nimetyissä kyselyissä voit ottaa painotetun äänestyksen käyttöön tai poistaa sen käytöstä äänestyksen avaamisen jälkeen (anonyymeissä kyselyissä se lukittuu, kun äänestys avataan). Kun poistat sen käytöstä, kyselyn kaikkien äänipainojen arvoksi asetetaan `1`, ja kaikki kyseiseen kyselyyn määritetyt mukautetut äänipainot menetetään.

Jos ryhmäsi käyttää painotettua äänestystä vakiintuneessa prosessissa, ota [kyselymallissa](/en/user_manual/polls/poll_templates) käyttöön **Käytä painotettua äänestystä**. Tästä mallista aloitetut kyselyt käyttävät painotettua äänestystä oletusarvoisesti.

![Kyselyn Käytä painotettua äänestystä -valinta](poll-setting.png)

Painotettu äänestys toimii seuraavissa kyselytyypeissä: [Ehdotus](/en/user_manual/polls/proposals), [Monivalinta](/en/user_manual/polls/choose), [Pisteäänestys](/en/user_manual/polls/allocate), [Arviointikysely](/en/user_manual/polls/score) ja [Etusijajärjestys](/en/user_manual/polls/rank).

Voit yhdistää painotetun äänestyksen ja [anonyymin äänestyksen](/en/user_manual/polls/anonymous_voting) näissä samoissa kyselytyypeissä. Kun molemmat ovat käytössä, määritä kysely seuraavasti:

1. Ota vaiheessa 1 (**Tiedot**) käyttöön sekä **Äänet ovat anonyymejä** että **Käytä painotettua äänestystä**.
2. Valitse vaiheessa 2 (**Äänestäjät**), ketkä äänestävät.
3. Valitse vaiheessa 3 (**Avaa ja sulje**) **Tallenna luonnoksena (avaa myöhemmin)**, jos sinun täytyy muokata yksittäisiä äänipainoja ryhmäsi oletusarvoista poikkeaviksi.
4. Avaa luonnoskyselyssä **Hallitse äänestäjiä** muokataksesi yksittäisiä äänipainoja, poistaaksesi äänestäjiä tai viedäksesi äänestäjäluettelon tarkistettavaksi ennen äänestyksen alkamista, ja valitse sitten **Avaa äänestys**.

Kun äänestys alkaa, äänipainot lukittuvat pysyvästi ja jokainen ääni lisätään suoraan painotettuihin kokonaismääriin sen sijaan, että yksittäiset äänestysliput tallennettaisiin. Tuloksissa näkyvät vain painotetut kokonaismäärät ilman vaihtoehtokohtaisia äänestäjämääriä.

Voit silti lisätä äänestäjiä kohdassa **Hallitse äänestäjiä**, kun anonyymi painotettu kysely on auki. Jokainen avaamisen jälkeen lisätty äänestäjä saa nykyisen ryhmän äänipainonsa (tai arvon `1`, jos hän ei ole ryhmän jäsen), eikä tätä äänipainoa voi muuttaa kyselyssä jälkikäteen. Jos joku liittyy ryhmään äänestyksen avaamisen jälkeen ja tarvitsee mukautetun äänipainon, aseta hänen äänipainonsa ryhmän **Jäsenet**-sivulla ennen kuin lisäät hänet kyselyyn, ja jätä **Anna ääni myös tähän ryhmään myöhemmin liittyville** valitsematta, jotta häntä ei lisätä automaattisesti äänipainolla `1`.

Valitse **Hallitse äänestäjiä** ja sitten äänipaino henkilön nimen vierestä muuttaaksesi yhden äänestäjän äänipainoa, tai valitse **Aseta kaikki äänipainotukset** muuttaaksesi kaikkien äänipainoja. Voit kopioida kunkin jäsenen äänipainon ryhmästä tai antaa kaikille saman arvon. Äänestäjät, jotka eivät ole ryhmän jäseniä, saavat äänipainon `1`. Anonyymeissä painotetuissa kyselyissä äänipainoja voi muuttaa vain ennen äänestyksen avaamista.

![Kyselyn äänestäjät ja heidän yksilölliset äänipainonsa](poll-voter-weights.png)

<!-- translation-section: results -->

## Tulokset

Nimetyissä kyselyissä tuloksissa näkyvät painottamattomat ja painotetut kokonaismäärät rinnakkain:

- Ehdotus- ja Monivalinta-kyselyissä näkyvät **Äänet** ja **Painotetut äänet**.
- Pisteäänestys-, Arviointikysely- ja Etusijajärjestys-kyselyissä näkyvät **Pisteet** ja **Painotetut pisteet**.

Anonyymeissä painotetuissa kyselyissä tuloksissa näkyvät vain painotetut kokonaismäärät ja prosenttiosuudet, jotta vaihtoehtokohtaisia äänestäjämääriä ei voida yhdistää painotettuihin kokonaismääriin yksittäisten äänestäjien tunnistamiseksi. Pisteäänestys- ja Etusijajärjestys-kyselyissä jätetään pois myös vaihtoehtokohtaiset keskiarvot; Arviointikyselyissä säilytetään painotetut keskiarvot.

Kaavio näyttää painotetun tuloksen. Valitse sarakkeen otsikko, jos haluat näyttää kyseisen sarakkeen kaaviossa. Nimetyissä kyselyissä jokainen, joka näkee äänet, näkee myös kunkin äänestäjän äänipainon. Suljetuissa anonyymeissä painotetuissa kyselyissä, kun riittävän moni eri äänestäjä on osallistunut, jokainen ryhmän jäsen, kyselyn äänestäjä ja kyselyn ylläpitäjä näkee jokaisen äänestäjän lukitun äänipainon, jotta kuka tahansa voi tarkistaa kokonaismäärät; tämän rajan alapuolella kukin äänestäjä näkee vain oman äänipainonsa. Katso [Kyselyn tulosten tarkistaminen](/en/user_manual/polls/auditing_results) saadaksesi ohjeet myönnettyjen, annettujen ja käyttämättömien äänipainojen tarkistamiseen.

Ehdotus- ja Monivalinta-kyselyissä **Ei äänestänyt** näyttää vielä äänestämättömien määrän sarakkeessa **Äänet** ja heidän yhteenlasketun äänipainonsa sarakkeessa **Painotetut äänet**. Nämä sarakkeet ja **% äänioikeutettujen äänipainosta** sisällyttävät kaavioon myös ne, jotka eivät ole äänestäneet. **% annettujen äänten äänipainosta** jättää **Ei äänestänyt** -kohdan tyhjäksi ja pois kaaviosta.

Äänipainot koskevat myös [päätösvaltaisuutta](/en/user_manual/polls/quorum) ja [ääniosuusvaatimuksia](/en/user_manual/polls/vote_share_requirements).

Alla olevassa esimerkissä Mateo äänestää **Samaa mieltä** äänipainolla `2`. Kolme henkilöä äänestää **Eri mieltä** äänipainoilla `1`, `0` ja `0`. Kaksi henkilöä, joiden äänipainot ovat `2` ja `1`, ei ole äänestänyt.

Samaa mieltä -vaihtoehto on saanut yhden neljästä annetusta äänestä, mutta kaksi kolmasosaa annettujen äänten äänipainosta. Puolet äänioikeutettujen äänipainosta on osallistunut, joten 60 prosentin päätösvaltaisuusrajaa ei ole saavutettu.

![Ehdotuksen tulos, jossa näkyvät äänet ja painotetut äänet](weighted-proposal-result.png)
