---
title: Pisteytyskysely
source_revision: 71806cdae01715d0b92e9b60aa406876cea145fc
source_file: docs/help/en/user_manual/polls/score/index.md
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-21'
sections:
  introduction: 604586021088fe4e
  when-to-use-score: d6f913c03accda3e
  example-score-possible-trial-locations: 8f31d3fe88f9a7c9
  set-up-the-poll: 3537bd6556d8b3bb
  vote: 49bfd579dac63a42
  read-the-results: c8dfba144f6688e6
  share-an-outcome: 68aa5006bdc12a03
generated:
  introduction: 7e98598fafe7ff99
  when-to-use-score: bef996a23e3201b6
  example-score-possible-trial-locations: c352e67178707a38
  set-up-the-poll: 84f4821b49fd8df8
  vote: 8484017f2ba8c52f
  read-the-results: 6f04cad4b2264764
  share-an-outcome: 9db5dd7b81d0a24b
title_source: 450f616716c0c7a5
title_generated: 6e24c9520d547427
---

<!-- translation-section: introduction -->

# Pisteytyskysely

Pisteytyskysely mittaa, miten osallistujat arvioivat kutakin vaihtoehtoa pistemäärällä yhteisellä numeroasteikolla. Monivalinnasta poiketen siinä pyydetään vastaamaan jokaiseen vaihtoehtoon, mikä kertoo sekä osallistujien mieltymyksistä että niiden voimakkuudesta.

<!-- translation-section: when-to-use-score -->

## Milloin käyttää pisteytyskyselyä

Käytä pisteytyskyselyä, kun jokaista vaihtoehtoa voidaan arvioida erikseen saman kysymyksen perusteella. Se sopii hyvin:

- projektin eri osien valmiuden arviointiin;
- useiden periaatteiden tärkeyden arviointiin;
- mahdollisten kokousaiheiden kiinnostavuuden mittaamiseen;
- avustushakemusten arviointiin yhteisen kriteerin perusteella; tai
- useiden ehdotusten soveltuvuuden vertailuun.

Määrittele, mitä asteikon alin ja ylin arvo tarkoittavat, jotta kaikki tulkitsevat luvut samalla tavalla. Käytä [Monivalintaa](/en/user_manual/polls/choose/), kun tarvitset vain valintoja, tai [Pisteäänestystä](/en/user_manual/polls/allocate/), kun osallistujien on tehtävä kompromisseja rajallisen pistebudjetin puitteissa.

<!-- translation-section: example-score-possible-trial-locations -->

## Esimerkki: pisteytä regatan kilpailupaikat

All Hands Sailing Club valitsee isäntäpaikkaa kevään seurojen väliselle regatalle. Se pyytää jäseniä pisteyttämään neljä paikkaa asteikolla 0 (**sopimaton**) – 10 (**ihanteellinen**) ja ottamaan huomioon tuulensuojan, vesillelaskuluiskan kapasiteetin, traileripysäköinnin ja katsojien pääsyn paikalle.

<!-- translation-section: set-up-the-poll -->

## Luo kysely

Esitä yksi kysymys, joka soveltuu samalla tavalla jokaiseen vaihtoehtoon. Lisää arvioitavat kohteet, määritä **Minimipistemäärä** ja **Maksimipistemäärä** ja selitä asteikon ääriarvot lisätiedoissa. Voit lisätä vaihtoehdolle kuvauksen täsmentääksesi, mitä kunkin kohteen arviointi kattaa.

![Pisteytyskyselyn lomake, jossa näkyy neljä paikkaa sekä minimi- ja maksimipistemäärän asteikko](form.png)

Valitse asteikko, jota osallistujat voivat käyttää johdonmukaisesti. Asteikko 0–5 on nopea käyttää, ja asteikko 0–10 mahdollistaa tarkemmat erot. Käytä suppeinta kysymykseesi sopivaa asteikkoa — laajempi asteikko ei aina tuota parempia tuloksia.

Voit käyttää anonyymiä äänestystä tai näyttää vaihtoehdot satunnaisessa järjestyksessä vähentääksesi muiden osallistujien ja vaihtoehtojen järjestyksen vaikutusta vastauksiin.

<!-- translation-section: vote -->

## Äänestä

Osallistujat pisteyttävät jokaisen vaihtoehdon liukusäätimellä. Tässä esimerkissä äänestäjä antaa vaihtoehdolle **Sheltered Inner Bay** 9 pistettä, vaihtoehdolle **Outer Harbour Course** 7 pistettä, vaihtoehdolle **East Point Marina** 8 pistettä ja vaihtoehdolle **South Cove Beach** 5 pistettä.

![Neljän regattapaikan pisteyttäminen liukusäätimillä ja äänen perustelun lisääminen](voting.png)

Äänen perustelu kertoo, miten äänestäjä käytti asteikkoa. Tämä auttaa ryhmää arvioimaan, johtuuko matala pistemäärä todellisesta huolesta vai puuttuvista tiedoista.

<!-- translation-section: read-the-results -->

## Lue tulokset

Tulokset näyttävät jokaisesta vaihtoehdosta:

- **Pisteet**: kaikkien pistemäärien summan;
- **Tarkoittaa**: keskimääräisen pistemäärän; ja
- **Äänestäjät**: kuinka moni antoi vaihtoehdolle pistemäärän.

![Pisteytyskyselyn tulokset, joissa näkyvät kunkin paikan kokonaispistemäärä, keskiarvo ja äänestäjien määrä](results.png)

Tässä esimerkissä **Sheltered Inner Bay** saa korkeimman keskiarvon (8,5), jota seuraavat **Outer Harbour Course** (7,5) ja **East Point Marina** (7), kun taas **South Cove Beach** saa matalimman keskiarvon (5,25).

Vertaa keskiarvoja vain, kun vaihtoehdoilla on suunnilleen yhtä monta äänestäjää. Lue äänten perustelut ennen kuin pidät pientä eroa merkittävänä.

<!-- translation-section: share-an-outcome -->

## Jaa johtopäätös

Kun kysely sulkeutuu, jaa johtopäätös. Kerro, mihin toimiin pistemäärien perusteella ryhdytään ja miten mahdolliset tasatilanteet ratkaistaan. Lue johtopäätösten käytöstä kohdasta [Jaa johtopäätös](/en/user_manual/polls/intro_to_decisions#5-share-an-outcome).
