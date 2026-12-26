---
sections:
  introduction: 6d86b14bb22d38f7
  before-voting-opens: 6e862fda91c88605
  who-can-audit: c52a5739e25323a3
  scope-of-audit: 0fbf2477c62a6e0e
  auditing-tools: 73716a88edc8134b
  checking-eligibility-and-weights: 0f97ce697e4741e4
  reconciling-totals: 4e22e8592cffd52f
  checking-the-vote-count: bca3333a05230f5c
generated:
  introduction: 92abc9ddff5ab332
  before-voting-opens: e1ea10435a3026b9
  who-can-audit: dbee121f02e6cf9b
  scope-of-audit: f8681371824c666e
  auditing-tools: 49e7a52335e2cb56
  checking-eligibility-and-weights: 26939ecac8c8ee18
  reconciling-totals: ffed0d28511d7886
  checking-the-vote-count: dc8b58d85e8ad0c7
title: Kyselyn tulosten tarkastaminen
title_source: e2e498696f185576
title_generated: d6b50b9fbc92ce84
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-26'
source_revision: 91894722aa3afead977454fbe8ace22bc9db91c8
source_file: docs/help/en/user_manual/polls/auditing_results/index.md
---

<!-- translation-section: introduction -->

# Kyselyn tulosten tarkastaminen

<!-- seo-description: Näin tarkistat äänioikeutetut äänestäjät, lukitut äänipainot, osallistumismäärät ja tulokset nimellisissä, anonyymeissa, painotetuissa ja STV-kyselyissä Loomiossa. -->

Tarkastus auttaa ryhmää, hallitusta tai ääntenlaskijaa varmistamaan, että äänestys toteutettiin reilusti ja että julkaistut tulokset täsmäävät. Loomiossa tarkastus vastaa neljään käytännön kysymykseen:

- **Äänioikeus:** Olivatko oikeat henkilöt äänestäjäluettelossa ja lisättiinkö ketään äänestyksen avaamisen jälkeen?
- **Äänipainot:** Oliko jokaisella äänestäjällä oikea äänipaino ja lukittiinko äänipainot äänestyksen alettua?
- **Täsmäytys:** Täsmäävätkö myönnettyjen, annettujen ja käyttämättömien äänten summat (sekä äänestäjien että äänipainon osalta)?
- **Laskennan tarkistus:** Mitä voit tarkistaa itse taulukkolaskennassa tai STV-laskurissa ja mitä Loomio jättää näyttämättä äänestäjien anonyymiyden suojaamiseksi?

Tarkastuksen laajuus riippuu siitä, onko kysely nimellinen vai [anonyymi](/en/user_manual/polls/anonymous_voting), onko [painotettu äänestys](/en/user_manual/polls/weighted_voting) käytössä ja onko kysely [STV-vaalit](/en/user_manual/polls/stv).

<!-- translation-section: auditing-tools -->

## Tarkastustyökalut

Useimmissa tarkastuksissa käytetään kahta paikkaa Loomiossa – **Äänet**-sivua ja kyselyn taulukkovientejä – sekä kahta valinnaista vientiä äänestystä edeltävää tarkistusta ja STV-vaaleja varten:

- **Äänet-sivu (`View votes`):** Näyttää myönnettyjen, annettujen ja äänestämättä jätettyjen äänten summat (mukaan lukien äänipainojen summat painotetuissa kyselyissä), listaa jokaisen äänioikeutetun äänestäjän sekä tiedon siitä, kuka hänet kutsui ja milloin hän liittyi, merkitsee kaikki äänestyksen avaamisen jälkeen lisätyt (**Lisätty avaamisen jälkeen**) ja antaa sinun hakea tai suodattaa tilan **Äänesti** ja **Ei äänestänyt** mukaan.
- **Taulukkoviennit (`XLSX` ja `CSV`):** Saatavilla kohdasta **Vie tulokset** **Näytä äänet** -näkymässä tai kyselyn **...**-valikossa äänestyksen sulkeuduttua (tai tulosten ollessa näkyvissä nimellisissä kyselyissä). Jokainen tiedosto sisältää kolme osiota tai välilehteä: **Kysely** (määritykset, avautumis- ja sulkeutumisajat, päätösvaltaisuus sekä myönnettyjen, annettujen ja käyttämättömien äänten summat), **Vaihtoehdot** (lasketut tulokset) ja **Äänet** (nimelliset kyselyt) tai **Äänestäjät** (suljetut anonyymit kyselyt), jotta voit tarkistaa summat suoraan Excelissä tai Google Sheetsissä.
- **Äänestystä edeltävä äänestäjäluettelon vienti (`XLSX` ja `CSV`):** Kyselyn ylläpitäjien saatavilla kohdasta **Vie äänestäjäluettelo** kyselyn **...**-valikossa anonyymeissa tai painotetuissa kyselyissä ennen tulosten avautumista, jotta ääntenlaskija tai toinen ylläpitäjä voi tarkistaa äänioikeutetut äänestäjät ja määritetyt äänipainot ennen äänestyksen alkamista. Se ei koskaan sisällä tietoa siitä, onko kukaan äänestänyt, eikä tuloksia.
- **BLT-äänestyslippuvienti (vain STV-vaalit):** Saatavilla kohdasta **Vie tulokset** **Näytä äänet** -näkymässä tai kyselyn **...**-valikossa STV-vaalien sulkeuduttua. Listaa ryhmitellyt ehdokasjärjestykset ilman äänestäjien henkilöllisyyksiä, jotta kuka tahansa voi laskea vaalit uudelleen itsenäisessä STV-laskentatyökalussa.

![Suljetun painotetun kyselyn kortti, jossa Näytä äänet ja kyselyvalikon Vie tulokset on korostettu](poll-audit-entry.png)

<!-- translation-section: who-can-audit -->

## Kuka voi tarkastaa

Jokainen, joka voi nähdä suljetun kyselyn tulokset, voi avata **Näytä äänet** -näkymän ja ladata sen **XLSX**- tai **CSV**-viennin (sekä **BLT**-viennin STV-vaaleissa).

- **Osallistumistila (kuka äänesti):** Anonyymeissa kyselyissä tieto siitä, äänestikö kukin henkilö (`vote_cast`), näytetään vasta kun riittävän moni eri henkilö on osallistunut: vähintään kyselyn päätösvaltaisuuden verran (äänestäjissä mitattuna), muutoin vähintään puolet äänioikeutetuista äänestäjistä, eikä koskaan alle kolmea äänestäjää.
- **Yksittäiset äänipainot:** Nimellisissä painotetuissa kyselyissä jokainen äänet näkevä näkee kunkin äänestäjän äänipainon. Suljetuissa anonyymeissa painotetuissa kyselyissä ylläpitäjillä ja jäsenillä on sama pääsy tuloksiin ja tarkastustietoihin: kun osallistumisraja täyttyy, jokainen ryhmän jäsen, kyselyn äänestäjä ja kyselyn ylläpitäjä näkee jokaisen äänestäjän lukitun äänipainon, jotta kuka tahansa voi toimia tarkastajana ja vahvistaa painotetut summat. Ennen tämän rajan täyttymistä kukin äänestäjä näkee vain oman äänipainonsa. Vierailijat, jotka eivät ole ryhmän jäseniä eivätkä äänestäjiä julkisessa kyselyssä, näkevät vain nimet.
- **Sähköpostiosoitteet:** Näytetään vain ryhmän ylläpitäjille, jotta samannimiset henkilöt voidaan erottaa toisistaan.

<!-- translation-section: before-voting-opens -->

## Ennen äänestyksen avaamista

Virallisissa äänestyksissä, valiokunnissa ja vuosikokouksissa äänestäjäluettelo kannattaa valmistella ja tallentaa ennen äänestyksen alkamista:

1. Luo kysely ja valitse **Tallenna luonnoksena (avaa myöhemmin)** tai ajasta tuleva avautumisaika vaiheessa 3 (**Avaa ja sulje**).
2. Avaa **Hallitse äänestäjiä** tarkistaaksesi äänioikeutetut äänestäjät, muokataksesi yksittäisiä äänipainoja ja vahvistaaksesi myönnettyjen äänipainojen kokonaismäärän.
3. Avaa kyselyn **...**-valikko, valitse **Vie äänestäjäluettelo** ja lataa **XLSX**- tai **CSV**-tiedosto tallentaaksesi kopion äänioikeutetuista äänestäjistä ja heidän määritetyistä äänipainoistaan ennen äänestyksen alkamista.
4. Pyydä ääntenlaskijaa tai toista ylläpitäjää tarkistamaan viety luettelo ja vahvistamaan myönnettyjen äänipainojen kokonaismäärä.
5. Avaa äänestys, kun luettelosta on sovittu.

![Vie äänestäjäluettelo -valintaikkuna näyttämässä XLSX- ja CSV-latausvaihtoehdot äänestystä edeltävää tarkistusta varten](pre-vote-voter-roll.png)

Anonyymeissa kyselyissä anonyymiys, painotettu äänestys, äänestäjien poistaminen ja olemassa olevat äänipainot lukittuvat pysyvästi heti kun äänestys avataan. Ylläpitäjät voivat silti lisätä äänestäjiä äänestyksen ollessa auki ja viedä nykyisen äänestäjäluettelon milloin tahansa ennen sulkemista; ennen sulkemista viety äänestäjäluettelo ei koskaan sisällä tietoa siitä, onko kukaan äänestänyt, eikä tuloksia.

<!-- translation-section: checking-eligibility-and-weights -->

## Äänioikeuden ja äänipainojen tarkistaminen

Äänestäjäluettelon tarkistaminen toimii samalla tavalla jokaisessa kyselyssä – olipa se nimellinen tai anonyymi, painotettu tai painottamaton.

Avaa **Näytä äänet** tai lataa suljetun kyselyn **XLSX**- (tai **CSV**-) vienti ja tarkista **Äänet**-välilehti (nimelliset kyselyt) tai **Äänestäjät**-välilehti (anonyymit kyselyt):

- Varmista, että jokainen rivi vastaa äänioikeutettua äänestäjää, ja tarkista, kuka hänet kutsui ja milloin hänet lisättiin.
- Tarkista kaikki **Lisätty avaamisen jälkeen** -merkinnällä merkityt (`added_after_open = TRUE` viennissä) varmistaaksesi, että myöhäiset lisäykset olivat odotettuja.
- Varmista painotetuissa kyselyissä jokaisen äänestäjän `vote_weight`. Jos veit äänestystä edeltävän äänestäjäluettelon ennen äänestyksen avaamista, vertaa sitä suljettuun vientiin varmistaaksesi, etteivät olemassa olevien äänestäjien äänipainot muuttuneet.

![Suljetun anonyymin painotetun kyselyn Äänet-sivu näyttämässä myönnetyt, annetut ja käyttämättömät summat, Vie tulokset -painikkeen, lukitut äänipainot ja Lisätty avaamisen jälkeen -tunnisteen](votes-page-audit.png)

<!-- translation-section: reconciling-totals -->

## Myönnettyjen, annettujen ja käyttämättömien summien täsmäyttäminen

Osallistumisen täsmäyttäminen toimii samalla tavalla kaikissa kyselytyypeissä. Vertaa **XLSX**- tai **CSV**-viennissä **Äänet**- (tai **Äänestäjät**-) välilehteä **Kysely**-välilehden yhteenvetoriveihin:

- **Äänestäjien lukumäärät (kaikki kyselyt):** Laske äänestäneet rivit – rivit, joissa on `cast_at`-aikaleima nimellisissä kyselyissä tai `vote_cast = TRUE` suljetuissa anonyymeissa kyselyissä osallistumiskynnyksen täytyttyä – sekä rivit, jotka eivät äänestäneet. Varmista, että ne vastaavat arvoja `vote_count_cast` ja `vote_count_uncast` ja että `vote_count_cast + vote_count_uncast = vote_count_eligible`.
- **Äänipainot (painotetut kyselyt):** Laske yhteen `vote_weight` annetuille ja käyttämättömille riveille, varmista että ne vastaavat arvoja `vote_weight_cast` ja `vote_weight_uncast`, ja varmista että `vote_weight_cast + vote_weight_uncast = vote_weight_eligible`.

Jos esimerkiksi kolme äänestäjää äänipainoilla `2`, `1` ja `1` antaa äänensä ja yksi äänestäjä äänipainolla `2` jättää äänestämättä, äänestäjävälilehden summaksi tulee `4` annettua äänipainoa ja `2` käyttämätöntä äänipainoa (`6` äänioikeutettua), mikä vastaa **Kysely**-välilehden arvoja `vote_weight_cast = 4`, `vote_weight_uncast = 2` ja `vote_weight_eligible = 6`.

<!-- translation-section: checking-the-vote-count -->

## Äänimäärän tarkistaminen

Se, miten tarkistat vaihtoehtojen summat **Vaihtoehdot**-välilehdellä, riippuu siitä, onko kysely nimellinen, anonyymi vai STV-vaalit.

### Nimelliset kyselyt (painottamattomat ja painotetut)

Nimelliset kyselyt tallentavat jokaisen äänestäjän henkilöllisyyden yhdessä hänen valintojensa, aikaleimojensa ja äänipainonsa kanssa **Äänet**-välilehdelle. Voit laskea koko kyselyn uudelleen suoraan taulukkolaskennassa: laske kunkin vaihtoehdon summa uudelleen **Äänet**-välilehden vaihtoehtokohtaisista sarakkeista (kertomalla jokaisen valinnan arvolla `vote_weight` painotetuissa kyselyissä) ja vertaa summiasi **Vaihtoehdot**-välilehteen.

### Anonyymit kyselyt (painottamattomat ja painotetut)

Anonyymit kyselyt eivät sisällä yksittäisiä äänestyslippuja vienneissä. Anonyymeissa painottamattomissa kyselyissä äänestysliput tallennetaan ilman äänestäjien henkilöllisyyksiä, aikaleimoja tai lähetysjärjestystä. Anonyymeissa painotetuissa kyselyissä Loomio ei koskaan tallenna yksittäisiä painotettuja äänestyslippuja tai vaihtoehtokohtaisia äänestäjämääriä – äänestyslipun tallentaminen erottuvan äänipainon (kuten `12.375`) kanssa tai vaihtoehtokohtaisten äänestäjämäärien yhdistäminen painotettuihin summiin voisi paljastaa, miten tietyt äänestäjät äänestivät. Sen sijaan jokainen ääni lisätään suoraan valittujen vaihtoehtojen painotettuihin summiin lähetyshetkellä.

Yksittäisten äänestyslippujen uudelleenlaskemisen sijaan täsmäytä **Vaihtoehdot**-välilehti kyselyn **annettuun kokonaismäärään** – `vote_count_cast` painottamattomissa kyselyissä tai `vote_weight_cast` painotetuissa kyselyissä (vertaamalla painotettuun `score`-sarakkeeseen):

- **Ehdotus ja yhden valinnan monivalinta:** Vaihtoehtojen summien ja **Mikään yllä mainituista** -vaihtoehdon (`vote_weight_none_of_the_above` painotetuissa kyselyissä, jos käytössä) summa on yhtä suuri kuin annettu kokonaismäärä.
- **Usean valinnan monivalinta:** Kunkin vaihtoehdon summa on enintään annettu kokonaismäärä, ja kaikkien vaihtoehtojen summa on välillä `choice_count_min × cast total` ja `choice_count_max × cast total`.
- **Pisteäänestys:** Kaikkien vaihtoehtojen summa on enintään `points_per_voter × cast total`.
- **Arviointikysely:** Kunkin vaihtoehdon kokonaispistemäärä on välillä `score_min × cast total` ja `score_max × cast total` (ja painotetuissa kyselyissä sen painotettu `average` on välillä `score_min` ja `score_max`).
- **Etusijajärjestys:** Kun jokainen äänestäjä asettaa järjestykseen saman määrän vaihtoehtoja `n`, kaikkien vaihtoehtojen summa on yhtä suuri kuin `cast total × n × (n + 1) ÷ 2`.

Jatkamalla yllä olevaa painotettua esimerkkiä: jos `vote_weight_cast` on ehdotuksessa `4`, **Vaihtoehdot**-välilehden painotetut äänet vaihtoehdoille Samaa mieltä, Eri mieltä ja Pidättäydyn ovat yhteensä `4`.

### STV-vaalit

[STV-vaalit](/en/user_manual/polls/stv) ovat aina painottamattomia ja ne voidaan laskea itsenäisesti uudelleen viedyistä äänestyslipuista:

1. Valitse **Vie tulokset** **Näytä äänet** -näkymässä tai kyselyn **...**-valikossa ja lataa **BLT**-vienti. BLT-tiedosto listaa samanlaisen järjestyksen mukaan ryhmitellyt ehdokasjärjestykset ja äänestyslippujen määrät ilman äänestäjien henkilöllisyyksiä, äänestyslippujen tunnisteita tai lähetysjärjestystä.
2. Varmista, että BLT-tiedoston äänestyslippujen määrien summa on yhtä suuri kuin **Kysely**-välilehden `vote_count_cast`.
3. Lataa BLT-tiedosto itsenäiseen STV-laskentatyökaluun, johon on määritetty samat paikat, laskentamenetelmä (Scottish STV tai Meek STV) ja kiintiö (Droopin kiintiö tai Haren kiintiö), jotta voit tarkistaa valitut ehdokkaat ja kierroskohtaiset siirrot.

<!-- translation-section: scope-of-audit -->

## Mitä Loomion tarkastus todistaa ja mitä se ei todista

Loomion tarkastuksen avulla ylläpitäjät ja jäsenet voivat itsenäisesti varmistaa:

- kuka oli äänioikeutettu, kuka hänet kutsui ja lisättiinkö ketään avaamisen jälkeen;
- kullekin äänestäjälle lukitut tarkat äänipainot;
- että myönnettyjen, annettujen ja käyttämättömien äänestäjämäärien ja äänipainojen summat täsmäävät;
- että vaihtoehtojen summat ja päätösvaltaisuuslaskelmat täsmäävät annettuun osallistumiseen; sekä
- STV-vaaleissa, että vietyjen BLT-järjestysten riippumaton uudelleenlaskenta tuottaa samat voittajat.

Anonyymeissa kyselyissä Loomio erottaa äänestäjien henkilöllisyydet ja lähetetyt valinnat sovellustasolla. Se ei tarjoa salakirjoitukseen perustuvia todisteita (kuten päästä päähän varmennettavia kuitteja), jotka suojaisivat palvelimen ylläpitäjältä, jolla on suora pääsy tietokantaan, varmuuskopioihin tai suoritettavaan koodiin. Organisaatiot, joilla on lakisääteinen vaatimus salakirjoitukseen perustuvasta varmennuksesta, tarvitsevat nimenomaan kyseiseen malliin rakennetun äänestysjärjestelmän.
