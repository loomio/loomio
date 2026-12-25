---
sections:
  introduction: f7b465eb1aff068d
  before-voting-opens: f9fb3c55d864a096
  what-every-audit-checks: 97ddc69b683aa6e9
  who-can-audit: 91452556c2dd9923
  named-polls: 1c031f4364750ee4
  anonymous-unweighted-polls: d645049b156b2894
  anonymous-weighted-polls: b1c780398a60ccaf
  stv-elections: 346cdb2c4af823b4
  scope-of-audit: 0fbf2477c62a6e0e
generated:
  introduction: '05399b30fc517541'
  before-voting-opens: c685a2d2924b933f
  what-every-audit-checks: b36043cf4335d9e0
  who-can-audit: e01984ddbff628ff
  named-polls: 3323d32d33f29e8c
  anonymous-unweighted-polls: 9c90db4380b3da8e
  anonymous-weighted-polls: 47ab6b702ac5ef06
  stv-elections: 40c4535c1740bb39
  scope-of-audit: f8681371824c666e
title: Kyselyn tulosten tarkastaminen
title_source: e2e498696f185576
title_generated: d6b50b9fbc92ce84
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-26'
---

<!-- translation-section: introduction -->

# Kyselyn tulosten tarkastaminen

<!-- seo-description: Näin tarkistat äänioikeutetut äänestäjät, lukitut äänipainot, osallistumismäärät ja tulokset nimellisissä, anonyymeissa, painotetuissa ja STV-kyselyissä Loomiossa. -->

Kun kysely on sulkeutunut, voit tarkistaa ketkä olivat äänioikeutettuja, varmistaa että myönnettyjen, annettujen ja käyttämättömien äänten summat täsmäävät sekä tarkistaa julkaistut tulokset **Äänet**-sivun ja Loomion taulukkovientien avulla.

Tarkastuksen kulku riippuu siitä, onko kysely nimellinen vai [anonyymi](/en/user_manual/polls/anonymous_voting), onko [painotettu äänestys](/en/user_manual/polls/weighted_voting) käytössä ja onko kysely [STV-vaalit](/en/user_manual/polls/stv).

<!-- translation-section: before-voting-opens -->

## Ennen äänestyksen avaamista

Virallisissa äänestyksissä, valiokunnissa ja vuosikokouksissa äänestäjäluettelo kannattaa valmistella ennen äänestyksen alkamista:

1. Luo kysely ja valitse **Tallenna luonnoksena (avaa myöhemmin)** tai ajasta tuleva avautumisaika vaiheessa 3 (**Avaa ja sulje**).
2. Avaa **Hallitse äänestäjiä** tarkistaaksesi äänioikeutetut äänestäjät ja muokataksesi yksittäisiä äänipainoja.
3. Valitse **Vie äänestäjäluettelo (XLSX)** tai **Vie äänestäjäluettelo (CSV)** tallentaaksesi kopion äänioikeutetuista äänestäjistä ja heidän määritetyistä äänipainoistaan ennen äänestyksen alkamista.
4. Pyydä ääntenlaskijaa tai toista ylläpitäjää tarkistamaan viety luettelo ja vahvistamaan myönnettyjen äänipainojen kokonaismäärä.
5. Avaa äänestys, kun luettelosta on sovittu.

Anonyymeissa kyselyissä anonyymiys, painotettu äänestys, äänestäjien poistaminen ja olemassa olevat äänipainot lukittuvat pysyvästi heti kun äänestys avataan. Ylläpitäjät voivat silti lisätä äänestäjiä äänestyksen ollessa auki ja viedä nykyisen äänestäjäluettelon milloin tahansa ennen sulkemista; ennen sulkemista viety äänestäjäluettelo ei koskaan sisällä tietoa siitä, onko kukaan äänestänyt, eikä tuloksia.

<!-- translation-section: what-every-audit-checks -->

## Mitä jokaisessa tarkastuksessa tarkistetaan

Avaa suljettu kysely ja valitse **Näytä äänet**, tai lataa kyselyn **XLSX**- tai **CSV**-vienti **Näytä äänet** -sivulta tai kyselyvalikosta. Jokaisessa tarkastuksessa tarkistetaan kolme asiaa:

- **Äänioikeus ja alkuperä:** Käy läpi **Äänestäjät**-luettelo varmistaaksesi, että jokaisella listatulla henkilöllä oli oikeus äänestää. Ryhmän jäsenet ja kyselyn äänestäjät näkevät, milloin kukin liittyi ryhmään, kuka hänet kutsui ja milloin kutsu lähetettiin; äänestyksen avaamisen jälkeen lisätyt äänestäjät on merkitty merkinnällä **Lisätty avaamisen jälkeen** (viennissä `added_after_open`). Ryhmän ylläpitäjät näkevät myös sähköpostiosoitteet samannimisten henkilöiden erottamiseksi.
- **Myönnettyjen, annettujen ja käyttämättömien äänten summat:** Varmista, että äänestäjämäärälle pätee `cast + not voted = issued` ja (kun painotettu äänestys on käytössä) että `cast weight + uncast weight = eligible weight`.
- **Päätösvaltaisuus- ja ääniosuussäännöt:** Tarkista viennin **Kysely**-välilehdeltä kyselyn avautumis- ja sulkeutumisajat, päätösvaltaisuusraja ja se, täyttyikö päätösvaltaisuus.

<!-- translation-section: who-can-audit -->

## Kuka voi tarkastaa

Jokainen, joka voi nähdä suljetun kyselyn tulokset, voi avata **Näytä äänet** -näkymän ja ladata sen **XLSX**- tai **CSV**-viennin (sekä **BLT**-viennin STV-vaaleissa).

- **Osallistumistila (kuka äänesti):** Anonyymeissa kyselyissä tieto siitä, äänestikö kukin henkilö (`vote_cast`), näytetään vasta kun riittävän moni eri henkilö on osallistunut: vähintään kyselyn päätösvaltaisuuden verran (äänestäjissä mitattuna), muutoin vähintään puolet äänioikeutetuista äänestäjistä, eikä koskaan alle kolmea äänestäjää.
- **Yksittäiset äänipainot:** Nimellisissä painotetuissa kyselyissä jokainen äänet näkevä näkee kunkin äänestäjän äänipainon. Suljetuissa anonyymeissa painotetuissa kyselyissä ylläpitäjillä ja jäsenillä on sama pääsy tuloksiin ja tarkastustietoihin: kun osallistumisraja täyttyy, jokainen ryhmän jäsen, kyselyn äänestäjä ja kyselyn ylläpitäjä näkee jokaisen äänestäjän lukitun äänipainon, jotta kuka tahansa voi toimia tarkastajana ja vahvistaa painotetut summat. Ennen tämän rajan täyttymistä kukin äänestäjä näkee vain oman äänipainonsa. Vierailijat, jotka eivät ole ryhmän jäseniä eivätkä äänestäjiä julkisessa kyselyssä, näkevät vain nimet.
- **Sähköpostiosoitteet:** Näytetään vain ryhmän ylläpitäjille.

<!-- translation-section: named-polls -->

## Nimellisten kyselyiden tarkastaminen

Nimelliset kyselyt tallentavat kunkin äänestäjän henkilöllisyyden yhdessä hänen valintojensa, aikaleimojensa ja äänipainonsa kanssa.

1. Lataa **XLSX**- (tai **CSV**-) vienti kyselyn sulkeuduttua.
2. Varmista **Äänet**-välilehdeltä, että jokainen rivi vastaa äänioikeutettua äänestäjää, ja tarkista hänen `vote_weight`-arvonsa (painotetuissa kyselyissä).
3. Laske rivit, joilla on `cast_at`-aikaleima, ja varmista, että summa vastaa **Kysely**-välilehden `vote_count_cast`-arvoa. Painotetuissa kyselyissä laske yhteen `vote_weight`-arvot annetuille ja käyttämättömille riveille ja varmista, että ne vastaavat arvoja `vote_weight_cast` ja `vote_weight_uncast`.
4. Laske kunkin vaihtoehdon kokonaismäärä uudelleen suoraan **Äänet**-välilehden vaihtoehtokohtaisista sarakkeista (kertomalla kukin valinta arvolla `vote_weight` painotetuissa kyselyissä) ja vertaa tuloksia **Vaihtoehdot**-välilehteen.

<!-- translation-section: anonymous-unweighted-polls -->

## Anonyymien painottamattomien kyselyiden tarkastaminen

Anonyymit painottamattomat kyselyt tallentavat erillisiä äänestyslippuja ilman äänestäjien henkilöllisyyksiä, aikaleimoja tai lähetysjärjestystä. Viennit sisältävät osallistujaluettelon ja vaihtoehtojen kokonaissummat ilman yksittäisiä äänestyslippuja.

1. Lataa **XLSX**- (tai **CSV**-) vienti kyselyn sulkeuduttua.
2. Varmista **Äänestäjät**-välilehdeltä äänioikeutettujen joukko ja tarkista kaikki `added_after_open`-merkinnällä olevat äänestäjät.
3. Kun osallistumisraja täyttyy, laske `vote_cast = TRUE`- ja `vote_cast = FALSE` -rivit ja tarkista, että ne vastaavat **Kysely**-välilehden arvoja `vote_count_cast`, `vote_count_uncast` ja `vote_count_eligible`.
4. Täsmäytä **Vaihtoehdot**-välilehdellä vaihtoehtojen summat `vote_count_cast`-arvoon:
   - **Ehdotus** ja **yksivalintainen monivalintakysely:** Vaihtoehtojen äänimäärien summa lisättynä vaihtoehdolla **Mikään yllä mainituista** (jos käytössä) on yhtä kuin `vote_count_cast`.
   - **Monivalintakysely (useita valintoja):** Kunkin vaihtoehdon äänimäärä on enintään `vote_count_cast`, ja valintojen kokonaismäärä on kyselyn vähimmäis- ja enimmäisvalintarajojen välissä kerrottuna arvolla `vote_count_cast`.
   - **Pisteäänestys:** Kaikkien vaihtoehtojen yhteenlasketut pisteet ovat enintään `points_per_voter × vote_count_cast`.
   - **Arviointikysely:** Kunkin vaihtoehdon kokonaispistemäärä on välillä `score_min × vote_count_cast` ja `score_max × vote_count_cast`.
   - **Etusijajärjestys:** Kun jokainen äänestäjä asettaa järjestykseen saman määrän vaihtoehtoja `n`, kaikkien vaihtoehtojen yhteenlasketut pisteet ovat `vote_count_cast × n × (n + 1) ÷ 2`.

<!-- translation-section: anonymous-weighted-polls -->

## Anonyymien painotettujen kyselyiden tarkastaminen

Anonyymeissa painotetuissa kyselyissä Loomio ei koskaan tallenna yksittäisiä painotettuja äänestyslippuja eikä vaihtoehtokohtaisia äänestäjämääriä. Äänestyslipun tallentaminen tunnistettavan äänipainon (kuten `12.375`) kanssa tai vaihtoehtokohtaisten äänestäjämäärien yhdistäminen painotettuihin summiin voisi paljastaa, miten tietyt äänestäjät äänestivät. Sen sijaan jokainen ääni lisätään lähetettäessä suoraan valittujen vaihtoehtojen painotettuihin summiin.

1. Vertaa ennen avaamista vietyä äänestäjäluetteloa (jos sellainen vietiin ennen äänestyksen avaamista) suljetun **XLSX**- tai **CSV**-viennin **Äänestäjät**-välilehteen varmistaaksesi, etteivät olemassa olevat äänipainot ole muuttuneet, ja tunnistaaksesi mahdolliset myöhemmin lisätyt äänestäjät (`added_after_open = TRUE`).
2. Tarkista **Äänestäjät**-välilehdeltä sekä äänestäjämäärät että äänipainojen summat:
   - Vertaa `vote_cast = TRUE`- ja `vote_cast = FALSE` -rivien määriä **Kysely**-välilehden arvoihin `vote_count_cast` ja `vote_count_uncast`.
   - Laske yhteen `vote_weight`-arvot riveiltä, joilla `vote_cast = TRUE`, ja varmista, että summa on yhtä kuin `vote_weight_cast`.
   - Laske yhteen `vote_weight`-arvot riveiltä, joilla `vote_cast = FALSE`, ja varmista, että summa on yhtä kuin `vote_weight_uncast`.
   - Varmista, että `vote_weight_cast + vote_weight_uncast = vote_weight_eligible`.
3. Täsmäytä **Vaihtoehdot**-välilehdellä painotettu `score`-sarake `vote_weight_cast`-arvoon:
   - **Ehdotus** ja **yksivalintainen monivalintakysely:** Vaihtoehtojen painotettujen pisteiden summa lisättynä arvolla `vote_weight_none_of_the_above` (jos käytössä) on yhtä kuin `vote_weight_cast`.
   - **Monivalintakysely (useita valintoja):** Kunkin vaihtoehdon painotettu pistemäärä on enintään `vote_weight_cast`, ja vaihtoehtojen painotettujen pisteiden summa on välillä `[choice_count_min, choice_count_max] × vote_weight_cast`.
   - **Pisteäänestys:** Vaihtoehtojen painotettujen pisteiden summa on enintään `points_per_voter × vote_weight_cast`.
   - **Arviointikysely:** Kunkin vaihtoehdon painotettu `average` on välillä `score_min` ja `score_max`, ja sen painotettu `score` on välillä `score_min × vote_weight_cast` ja `score_max × vote_weight_cast`.
   - **Etusijajärjestys:** Kun jokainen äänestäjä asettaa järjestykseen saman määrän vaihtoehtoja `n`, vaihtoehtojen painotettujen pisteiden summa on `vote_weight_cast × n × (n + 1) ÷ 2`.

Esimerkiksi jos kolme äänestäjää, joiden äänipainot ovat `2`, `1` ja `1`, äänestää ehdotuksessa (ja yksi äänestäjä, jonka äänipaino on `2`, jättää äänestämättä), **Äänestäjät**-välilehden summiksi saadaan `4` annettua äänipainoa ja `2` käyttämätöntä äänipainoa (`6` äänioikeutettua), ja **Vaihtoehdot**-välilehden painotetut äänet vaihtoehdoissa Samaa mieltä, Eri mieltä ja Pidättäydyn summautuvat arvoon `4`.

<!-- translation-section: stv-elections -->

## STV-vaalien tarkastaminen

[STV-vaalit](/en/user_manual/polls/stv) ovat aina painottamattomia, ja ne voidaan tarkastaa kahdessa vaiheessa: tarkista äänestäjäluettelo ja laske sen jälkeen äänet uudelleen itsenäisesti.

1. Lataa **XLSX**- (tai **CSV**-) vienti ja tarkista **Äänestäjät**-välilehti (tai nimellisissä vaaleissa **Äänet**-välilehti) varmistaaksesi äänioikeuden ja tarkistaaksesi, että `vote_count_cast + vote_count_uncast = vote_count_eligible`.
2. Lataa **BLT**-vienti **Näytä äänet** -näkymästä tai kyselyvalikosta. BLT-tiedosto listaa ehdokasjärjestykset ryhmiteltynä identtisten kuvioiden mukaan äänestyslippumäärineen ilman äänestäjien henkilöllisyyksiä, äänestyslippujen tunnisteita tai lähetysjärjestystä.
3. Varmista, että BLT-tiedoston äänestyslippumäärien summa vastaa **Kysely**-välilehden `vote_count_cast`-arvoa.
4. Lataa BLT-tiedosto riippumattomaan STV-laskentatyökaluun, johon on määritetty sama paikkamäärä, laskentamenetelmä (Scottish STV tai Meek STV) ja kiintiö (Droopin kiintiö tai Haren kiintiö), tarkistaaksesi valitut ehdokkaat ja kierroskohtaiset siirrot.

<!-- translation-section: scope-of-audit -->

## Mitä Loomion tarkastus todistaa ja mitä se ei todista

Loomion tarkastuksen avulla ylläpitäjät ja jäsenet voivat itsenäisesti varmistaa:

- kuka oli äänioikeutettu, kuka hänet kutsui ja lisättiinkö ketään avaamisen jälkeen;
- kullekin äänestäjälle lukitut tarkat äänipainot;
- että myönnettyjen, annettujen ja käyttämättömien äänestäjämäärien ja äänipainojen summat täsmäävät;
- että vaihtoehtojen summat ja päätösvaltaisuuslaskelmat täsmäävät annettuun osallistumiseen; sekä
- STV-vaaleissa, että vietyjen BLT-järjestysten riippumaton uudelleenlaskenta tuottaa samat voittajat.

Anonyymeissa kyselyissä Loomio erottaa äänestäjien henkilöllisyydet ja lähetetyt valinnat sovellustasolla. Se ei tarjoa salakirjoitukseen perustuvia todisteita (kuten päästä päähän varmennettavia kuitteja), jotka suojaisivat palvelimen ylläpitäjältä, jolla on suora pääsy tietokantaan, varmuuskopioihin tai suoritettavaan koodiin. Organisaatiot, joilla on lakisääteinen vaatimus salakirjoitukseen perustuvasta varmennuksesta, tarvitsevat nimenomaan kyseiseen malliin rakennetun äänestysjärjestelmän.
