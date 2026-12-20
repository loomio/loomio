---
title: Kyselymallit
source_revision: 1a05b2922c155f10c3a3c2750afd7a24649fbb1a
source_file: docs/help/en/user_manual/polls/poll_templates/index.md
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-21'
sections:
  introduction: 6faf3959a24d633a
  who-can-manage-templates: 2f0ab3bdaf9d093a
  create-a-poll-template: 0fafc6275b6c9153
  template-title-subtitle-and-help: 5a3f6c78e32fb066
  voting-method: 3ad5838dfcb67da0
  example-title-details-and-tags: 0f0d84a8b9b6ecb2
  response-options: b2fb1caa6939e931
  duration-and-settings: 97c3efd93eddffa0
  manage-the-template-list: 6cf67eb9842fc1b3
  save-a-poll-as-a-template: f7ef585046189deb
  start-a-new-template: 2befd7a648b200f3
  configure-the-template: 3c475f5b34fb061d
  edit-a-default-template: 1b5ee9581264bcc9
generated:
  introduction: 41ae9c6a8628d5a1
  who-can-manage-templates: ac0f1499dcd3fdb7
  create-a-poll-template: 78bc97e104c5da3e
  template-title-subtitle-and-help: 3ec0fb67dd959f51
  voting-method: f9b84b65f73eceb3
  example-title-details-and-tags: ea5a7b3f71daa65b
  response-options: 9bc751d7bab092d2
  duration-and-settings: 42c3a0c7a854a7fe
  manage-the-template-list: f75761fbd4a268e7
  save-a-poll-as-a-template: df9e3363939f1985
  start-a-new-template: 219de3fc439a9e59
  configure-the-template: 0a6d62573252c199
  edit-a-default-template: 89dd780c2e02da55
title_source: 114cca246e357304
title_generated: 22a10edb0e6d9b26
needs_review:
  introduction: use "vaihtoehto" instead of "asetukset" for "option"
---

<!-- translation-section: introduction -->

# Kyselymallit

Kyselymallit ovat uudelleenkäytettäviä lähtökohtia, jotka näytetään, kun valitset **Aloita äänestys** tai **Uusi kysely**. Malli yhdistää äänestystavan valmiisiin ohjeisiin, vastausvaihtoehtoihin ja asetuksiin.

Tämän sivun ohjeilla voit määrittää, mitkä mallit ovat ryhmän käytettävissä, tai luoda mallin omaa prosessiasi varten. Jos haluat valita mallin tiettyyn äänestykseen, katso [Ehdotukset](../proposals/) tai [Kyselyt](../proposal_types/). Jos haluat ohjata koko päätöksentekoprosessia, katso [Päätösten tekeminen](/guides/making-decisions/).

Kun aloitat äänestyksen, valitse **Ehdotus**- tai **Kysely**-välilehti ja valitse jokin ryhmän käytettävissä olevista malleista.

Malli täyttää johdannon, esimerkkisisällön, vaihtoehdot ja asetukset valmiiksi. Tarkista ja muokkaa ne päätökseesi sopiviksi ennen äänestyksen aloittamista. Uuden äänestyksen muokkaaminen ei muuta mallia.

<!-- translation-section: create-a-poll-template -->

## Luo kyselymalli

<!-- translation-section: save-a-poll-as-a-template -->

### Tallenna mallina

Jos haluat käyttää olemassa olevaa ehdotusta tai kyselyä uudelleen, avaa sen toimintovalikko ja valitse **Tallenna mallina**.

Äänestyksen päivämääriä, äänestäjiä, ääniä, tuloksia ja kyselyn johtopäätöstä ei tallenneta malliin.

<!-- translation-section: start-a-new-template -->

### Aloita uusi malli

Avaa malliluettelo ja valitse **Uusi malli**. Aloita esimerkistä tai tyhjästä mallista ja valitse sitten ryhmä, joka käyttää sitä.

![Kyselymalliluettelo, jossa Uusi malli -painike on korostettu](proposal_template_setting.png)

<!-- translation-section: edit-a-default-template -->

### Muokkaa oletusmallia

Jos haluat mukauttaa oletusmallia, kuten **Suostumus**, avaa sen toimintovalikko ja valitse **Muokkaa mallia**. Tämä toiminto on ryhmän ylläpitäjien käytettävissä. Tallentaminen luo ryhmällesi oman mallin ja piilottaa oletusversion ryhmän malliluettelosta.

<!-- translation-section: configure-the-template -->

## Mallin asetukset

Anna mallille nimi ja alaotsikko, jotka kuvaavat, milloin sitä kannattaa käyttää. Muokkaa muita kenttiä niin, että malli on valmis uudelleenkäyttöön, ja valitse sitten **Tallenna mallipohja**. Malli näkyy tämän jälkeen, kun käyttäjät aloittavat uuden ehdotuksen tai kyselyn.

![Regatta-rahoitusesityksen kyselymallilomake, jossa näkyvät otsikko, alaotsikko, ohjeteksti ja äänestystapa](poll_template_new.png)

Itsenäisissä kyselyissä **Vain ylläpitäjät voivat lisätä liitteitä** sallii uusien tiedostojen ja tekstin sekaan lisättävien kuvien lisäämisen vain ketjun ja ryhmän ylläpitäjille. Rajoitus koskee myös kyselyvastauksia ja niihin annettuja vastauksia. Olemassa olevassa ketjussa olevat kyselyt noudattavat kyseisen ketjun liiteasetusta. Mallin muuttaminen vaikuttaa vain tuleviin kyselyihin.

<!-- translation-section: template-title-subtitle-and-help -->

### Mallin otsikko, alaotsikko ja ohjeet

Kerro otsikossa ja alaotsikossa, milloin malli kannattaa valita. Lisää prosessin ohjeet, päätöksentekosäännöt ja linkit lisämateriaaleihin kohtaan **Mallipohjan ohjeet**.

<!-- translation-section: voting-method -->

### Äänestystapa

Valitse, mitä osallistujien pitää ilmaista ja miten tulos lasketaan:

- **Ehdotus**: vastaa väittämään ennalta määritetyillä kannoilla;
- **Valita**: valitse yksi tai useampi vaihtoehto;
- **Pisteytys**: arvioi jokainen vaihtoehto asteikolla;
- **Pistejako**: jaa rajallinen määrä pisteitä;
- **Järjestys**: aseta vaihtoehdot mieluisuusjärjestykseen;
- **Aikakysely**: ilmoita, mitkä ajat sopivat sinulle; ja
- **STV**: aseta ehdokkaat mieluisuusjärjestykseen suhteellisessa vaalissa, jossa valitaan useita henkilöitä.

Äänestystavan vaihtaminen muuttaa mallin käytettävissä olevia kenttiä ja tuloksen laskentaa.

<!-- translation-section: example-title-details-and-tags -->

### Esimerkkiotsikko, kuvaus ja tunnisteet

Käytä esimerkkiotsikossa ja kuvauksessa ohjaavia kysymyksiä tai ohjeita, kun jokainen äänestys tarvitsee erilaisen sisällön. Lisää oletusarvoisia luokittelutunnisteita vain, jos ne sopivat mallin jokaiseen käyttökertaan.

<!-- translation-section: response-options -->

### Vastausvaihtoehdot

Äänestystavat, kuten Ehdotus ja Valinta, antavat sinun määrittää vastausvaihtoehdot. Napsauta vaihtoehdon vieressä olevaa kynäkuvaketta muokataksesi seuraavia tietoja:

- **Vaihtoehdon nimi**: vastauksen lyhyt nimi;
- **Kuvake**: vaihtoehdon visuaalinen merkki;
- **Merkitys**: mitä vaihtoehdon valitseminen viestii; ja
- **Syykehote**: kysymys, joka näytetään, kun joku perustelee äänensä.

Määritä vaihtoehdot niin, että osallistujat ymmärtävät niiden erot arvailematta. Merkitysten tulee vastata ryhmäsi käytössä olevia päätöksentekosääntöjä.

<!-- translation-section: duration-and-settings -->

### Kesto ja asetukset

Aseta oletuskesto, joka sopii mallin useimpiin käyttötarkoituksiin. Laatija voi muuttaa yksittäisen äänestyksen päättymisaikaa.

Valitse **Kuka voi äänestää?** -asetuksella, mikä yleisö esivalitaan vaiheessa 2 (**Äänestäjät**) aina, kun joku aloittaa äänestyksen tästä mallista: **Kaikki ryhmässä**, **Edustajat** tai **Vain valitut henkilöt**. Katso [Äänestäjien hallinta](../manage_voters/).

Muilla oletusasetuksilla määritetään tulosten näkyvyys, anonyymi äänestys, [painotettu äänestys](../weighted_voting/), äänen perusteluvaatimukset, muistutukset, [päätösvaltaisuus](../quorum/), [ääniosuusvaatimukset](../vote_share_requirements/) ja äänestystapakohtainen toiminta. Katso lisätietoja sivulta [Ehdotusten ja kyselyjen asetukset](../settings/).

<!-- translation-section: manage-the-template-list -->

## Mallien hallinta

Mallin vieressä olevasta toimintovalikosta voit valita seuraavat toiminnot:

- **Muokkaa**: muokkaa mallin uudelleenkäytettävää sisältöä ja oletusarvoja;
- **Liikkua**: siirrä malli toiseen kohtaan luettelossa;
- **Piilottaa**: piilota malli äänestyksiä aloittavilta käyttäjiltä; tai
- **Poistaa**: poista itse luotu malli, jota ei enää tarvita.

![Ryhmän malliluettelo, jossa Regatta-rahoitusesityksen toimintovalikko on auki](template_manage.png)

Valitse **Näytä piilotetut mallit**, kun haluat tarkastella tai palauttaa piilotettuja malleja. Voit piilottaa oletusmalleja tai muokata niitä ryhmällesi sopiviksi, mutta et voi poistaa niitä.

Mallin muuttaminen ei muuta ehdotuksia tai kyselyjä, jotka on jo aloitettu sen pohjalta.

<!-- translation-section: who-can-manage-templates -->

### Kuka voi hallita malleja

Ryhmän ylläpitäjät voivat luoda ja hallita kaikkia ryhmänsä kyselymalleja. He voivat ottaa käyttöön asetuksen **Jäsenet voivat luoda malleja** kohdassa **Ryhmäasetukset** → **Käyttöoikeudet**. Kun asetus on käytössä, jäsenet voivat luoda malleja ja hallita itse luomiaan malleja.
