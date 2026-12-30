---
title: Kyselymallit
source_revision: e644eea096d1edab6d0ad75029c649f2f098772c
source_file: docs/help/en/user_manual/polls/poll_templates/index.md
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-30'
sections:
  introduction: 6369d1f51634d37d
  who-can-manage-templates: 6f967b2e58443784
  create-a-poll-template: 0fafc6275b6c9153
  template-title-subtitle-and-help: 21d104c88e7e0730
  voting-method: e595e2b3c2f6d56c
  example-title-details-and-tags: 593ed99e29c34990
  response-options: 6385d94edae805b2
  duration-and-settings: ef808a63ad199637
  manage-the-template-list: c24f258c750fcfed
  save-a-poll-as-a-template: 8c3c4cd3127a2d75
  start-a-new-template: 59c0a1a61246a7a4
  configure-the-template: ab42ea306fb376f1
  edit-a-default-template: '055408064ba78e41'
generated:
  introduction: 3a7745aec6596cf3
  who-can-manage-templates: f1cd4ca211865209
  create-a-poll-template: 78bc97e104c5da3e
  template-title-subtitle-and-help: 10a8461da0b3ed10
  voting-method: f13e9ab0b9d532a6
  example-title-details-and-tags: 428b950001c30145
  response-options: b431ca124a6bb6ea
  duration-and-settings: e8894bb9a679d266
  manage-the-template-list: 90ac80ed0833bedb
  save-a-poll-as-a-template: 48874d448cb7ec99
  start-a-new-template: e0b7a89a3cf90094
  configure-the-template: 58897e2fb558d72d
  edit-a-default-template: 5f9edb3e7a03e299
title_source: 114cca246e357304
title_generated: 22a10edb0e6d9b26
---

<!-- translation-section: introduction -->

# Kyselymallit

Jokaisessa Loomio-kyselyssä on sama työnkulku: äänestäjien kutsuminen, muistutusten lähettäminen, äänien ja perustelujen kerääminen, kyselyn sulkeminen ja johtopäätöksen jakaminen. **Kyselymalli** kokoaa kaikki toistuvan päätöksen määritykset uudelleenkäytettäväksi lähtökohdaksi: äänestystavan, otsikon paikkamerkin, ohjeistuksen tiedot, vastausvaihtoehdot, keston, muistutukset, äänestäjäryhmän, päätösvaltaisuuden ja hyväksymisrajat.

Kun joku valitsee **Aloita äänestys** tai **Uusi kysely**, hän näkee ryhmäsi käytössä olevat mallit. Uusissa ryhmissä on aluksi kolme oletusmallia – **Ehdotus**, **Monivalinta** ja **Aikakysely** – jotta aloittaminen pysyy yksinkertaisena. Mallin valitseminen täyttää sen tallennetut ohjeet, vaihtoehdot ja määritykset, joita voit muokata kyseistä äänestystä varten muuttamatta itse mallia.

Tämän sivun avulla voit tallentaa ryhmäsi omat päätöksentekoprosessit malleiksi, lisätä uusia tapoja **Kyselymalligalleria**-näkymästä tai järjestää ryhmäsi malliluetteloa. Jos haluat ensin vertailla äänestystapoja, katso [Ehdotukset ja kyselyt](/en/user_manual/polls/intro_to_decisions).

<!-- translation-section: create-a-poll-template -->

## Luo kyselymalli

<!-- translation-section: save-a-poll-as-a-template -->

### Tallenna todellinen kysely mallina

Helpoin tapa luoda malleja ryhmällesi on pohjata ne todelliseen, hyvin toimineeseen päätökseen. Aloita oletusmallista, kuten **Ehdotus**, muokkaa tiedot, vastausvaihtoehdot, kesto, päätösvaltaisuus tai muistutukset varsinaista äänestystä varten ja toteuta se ryhmäsi kanssa.

Kun kysely sulkeutuu ja jaat johtopäätöksen, **Tallenna mallina** ilmestyy suoraan kyselyn toimintopalkkiin (kyselyissä, joita ei ole jo luotu mukautetusta mallista). Voit myös valita **Tallenna mallina** minkä tahansa kyselyn toimintovalikosta (`...`) milloin tahansa.

Kyselystä tallentaminen kopioi sen uudelleenkäytettävät määritykset ja vaihtoehdot, laskee oletuskeston kyselyn keston perusteella ja siirtää kyselyn otsikon kohtaan **Otsikon paikkamerkki**, jotta kertaluonteinen otsikko ei siirry vahingossa tuleviin äänestyksiin. Äänestyksen päivämääriä, äänestäjiä, ääniä, tuloksia ja johtopäätöstä ei tallenneta. Anna mallille uudelleenkäytettävä nimi, yleistä päätöskohtaiset tiedot ja valitse **Tallenna mallipohja**.

<!-- translation-section: start-a-new-template -->

### Selaa Kyselymalligalleriaa tai aloita alusta

Valitse **Selaa lisää malleja** ryhmäsi mallien alta avataksesi **Kyselymalligalleria**-näkymän. Galleriassa voit:

- napsauttaa mitä tahansa valmista **Ehdotus**-mallia (**Ehdotus**, **Tunnustelu**, **Suostumus**, **Konsensus** tai **Enemmistö**) tai **Kysely**-tapaa (**Monivalinta**, **Aikakysely**, **Etusijajärjestys**, **Arviointikysely**, **Pisteäänestys**, **Vaali** tai **Tapahtumailmoittautuminen**) aloittaaksesi kertaluonteisen äänestyksen heti;
- valita **Lisää ryhmään** minkä tahansa galleriamallin vierestä tarkastellaksesi, mukauttaaksesi ja tallentaaksesi kopion ryhmäsi malliluetteloon;
- valita **Uusi malli** gallerian yläosasta luodaksesi mukautetun mallin alusta alkaen; tai
- valita **Tuo JSON** gallerian alaosasta tuodaksesi toisesta ryhmästä viedyn mallin.

![Kyselymalliluettelo, jossa Uusi malli -painike on korostettu](proposal_template_setting.png)

<!-- translation-section: edit-a-default-template -->

### Muokkaa oletusmallia

Jos haluat mukauttaa jotakin ryhmäsi oletusmalleista (esimerkiksi lisätä päätösvaltaisuussäännön tai muuttaa **Ehdotus**-mallin oletuskestoa), avaa sen toimintovalikko (`...`) ja valitse **Muokkaa mallia**. Tallentaminen luo ryhmällesi mukautetun mallin ja korvaa oletusversion ryhmäsi luettelossa.

<!-- translation-section: configure-the-template -->

## Mallin asetukset

Anna mallille nimi ja alaotsikko, joiden perusteella on helppo nähdä, milloin se kannattaa valita. Muokkaa muita kenttiä niin, että malli vastaa ryhmäsi tapaa tehdä kyseisenlaisia päätöksiä, ja valitse sitten **Tallenna mallipohja**.

![Regatta-rahoitusesityksen kyselymallilomake, jossa näkyvät otsikko, alaotsikko, ohjeteksti ja äänestystapa](poll_template_new.png)

Itsenäisissä kyselyissä **Vain ylläpitäjät voivat lisätä liitteitä** rajaa uusien tiedostojen ja tekstin sekaan lisättävien kuvien lisäämisen (myös vastauksissa ja kommenteissa) ryhmän ylläpitäjille, moderaattoreille ja ketjun ylläpitäjille. Olemassa olevassa ketjussa olevat kyselyt noudattavat kyseisen ketjun liiteasetusta. Mallin muuttaminen vaikuttaa vain tuleviin kyselyihin.

<!-- translation-section: template-title-subtitle-and-help -->

### Mallin otsikko, alaotsikko ja ohjeet

Kerro mallin nimessä ja alaotsikossa, milloin tämä malli kannattaa valita kohdasta **Aloita äänestys**. Lisää prosessin ohjeet, päätöksentekosäännöt ja linkit ryhmän käytäntöihin kohtaan **Mallipohjan ohjeet** – ne näkyvät kyselylomakkeen yläosassa, kun joku käyttää mallia.

<!-- translation-section: voting-method -->

### Äänestystapa

Valitse, miten osallistujat vastaavat ja miten Loomio laskee tuloksen:

- [Ehdotus](/en/user_manual/polls/proposals): vastaa väittämään tai toimintaehdotukseen ennalta määritetyillä kannoilla;
- [Monivalinta](/en/user_manual/polls/choose): valitse yksi tai useampi vaihtoehto luettelosta;
- [Aikakysely](/en/user_manual/polls/meeting_polls): ilmoita, mitkä ajankohdat sopivat sinulle;
- [Etusijajärjestys](/en/user_manual/polls/rank): aseta vaihtoehdot mieluisuusjärjestykseen;
- [Arviointikysely](/en/user_manual/polls/score): arvioi jokainen vaihtoehto numeerisella asteikolla;
- [Pisteäänestys](/en/user_manual/polls/allocate): jaa rajallinen määrä pisteitä;
- [Vaali](/en/user_manual/polls/stv): aseta ehdokkaat järjestykseen siirtoäänivaalissa (STV); ja
- [Tapahtumailmoittautuminen](/en/user_manual/polls/events): ajoita tapahtuma ja vahvista, ketkä ovat tulossa.

Äänestystavan vaihtaminen päivittää mallissa käytettävissä olevat kentät ja tulossäännöt.

<!-- translation-section: example-title-details-and-tags -->

### Oletusotsikko, otsikon paikkamerkki, tiedot ja tunnisteet

Jätä **Oletusotsikko** tyhjäksi ja käytä **Otsikon paikkamerkki** -kenttää esimerkkinä, kun jokainen äänestys tarvitsee erilaisen otsikon. Käytä **Tiedot**-kenttää toistuville ohjeille tai otsikoille (kuten tausta, päätös ja vaikutus), jotka auttavat laatijoita kirjoittamaan selkeitä ehdotuksia. Lisää oletusarvoisia luokittelutunnisteita vain silloin, kun ne pätevät joka kerta mallia käytettäessä.

<!-- translation-section: response-options -->

### Vastausvaihtoehdot

Äänestystavat, kuten Ehdotus ja Monivalinta, antavat sinun määrittää valmiit vastausvaihtoehdot. Valitse vaihtoehdon vieressä oleva kynäkuvake muokataksesi seuraavia tietoja:

- **Vaihtoehdon nimi**: vastauksen lyhyt nimi;
- **Kuvake**: vaihtoehdon visuaalinen merkki;
- **Merkitys**: mitä vaihtoehdon valitseminen viestii;
- **Syykehote**: kysymys, joka näytetään, kun joku perustelee äänensä; ja
- **Tulossäännöt**: valinnaiset [ääniosuusvaatimukset](/en/user_manual/polls/vote_share_requirements) tai **Jätä pois annetuista äänistä** (käytetään **Pidättäydyn**-vaihtoehdossa, jotta pidättäytymiset lasketaan mukaan päätösvaltaisuuteen laimentamatta ääniosuutta).

Määritä vaihtoehdot niin, että osallistujat erottavat ne toisistaan arvailematta, ja sovita sanamuodot ryhmäsi todellisiin päätöksentekosääntöihin.

<!-- translation-section: duration-and-settings -->

### Kesto ja asetukset

Aseta oletuskesto, joka sopii mallin useimpiin käyttötarkoituksiin. Laatijat voivat silti muuttaa yksittäisen äänestyksen päättymisaikaa.

Valitse **Kuka voi äänestää?** -asetuksella, mikä yleisö esivalitaan vaiheessa 2 (**Äänestäjät**) aina, kun joku aloittaa äänestyksen tästä mallista: **Kaikki ryhmässä**, **Edustajat** tai **Vain valitut henkilöt**. Katso [Äänestäjien hallinta](/en/user_manual/polls/manage_voters).

Muilla oletusasetuksilla määritetään tulosten näkyvyys, [anonyymi äänestys](/en/user_manual/polls/anonymous_voting), [painotettu äänestys](/en/user_manual/polls/weighted_voting), äänen perusteluvaatimukset, muistutukset, [päätösvaltaisuus](/en/user_manual/polls/quorum), [ääniosuusvaatimukset](/en/user_manual/polls/vote_share_requirements) ja äänestystapakohtainen toiminta. Katso lisätietoja sivulta [Ehdotusten ja kyselyjen asetukset](/en/user_manual/polls/settings).

<!-- translation-section: manage-the-template-list -->

## Mallien hallinta

Avaa **Aloita äänestys**- tai **Uusi kysely** -näkymässä mallin vieressä oleva toimintovalikko (`...`), niin voit valita seuraavat toiminnot:

- **Muokkaa mallia**: päivitä mallin uudelleenkäytettävä sisältö ja oletusarvot;
- **Tee kopio**: luo mukautetusta mallista uusi versio samankaltaista prosessia varten;
- **Vie JSON**: varmuuskopioi malli tai jaa se toiselle ryhmälle;
- **Järjestä uudelleen**: vedä mallit siihen järjestykseen, jota ryhmäsi käyttää eniten; tai
- **Poista**: poista malli ryhmäsi malliluettelosta.

![Ryhmän malliluettelo, jossa Regatta-rahoitusesityksen toimintovalikko on auki](template_manage.png)

Mallin poistaminen pitää ryhmäsi **Aloita äänestys** -luettelon selkeänä ilman, että työsi katoaa:

- Poistetut valmiit mallit pysyvät saatavilla **Kyselymalligalleria**-näkymässä kohdassa **ehdotuksia** tai **Kyselyt**, jos haluat lisätä ne myöhemmin.
- Poistetut mukautetut mallit pysyvät kohdassa **Mukautetut mallit** **Kyselymalligalleria**-näkymässä, jossa voit palauttaa ne valitsemalla **Lisää ryhmään** tai poistaa ne pysyvästi valitsemalla poistokuvakkeen.

Mallin muokkaaminen tai poistaminen ei koskaan muuta ehdotuksia tai kyselyjä, jotka on jo aloitettu sen pohjalta.

<!-- translation-section: who-can-manage-templates -->

### Kuka voi hallita malleja

Ryhmän ylläpitäjät ja moderaattorit voivat luoda ja hallita kyselymalleja ryhmässään, kun taas ryhmän ylläpitäjät hallitsevat oletusmallien näkyvyyttä ja järjestystä. Ryhmän ylläpitäjät voivat myös ottaa käyttöön asetuksen [Jäsenet voivat luoda malleja](/en/user_manual/groups/settings/permissions#members-can-create-templates) kohdassa **Ryhmäasetukset** → **Käyttöoikeudet**, jolloin jäsenet voivat luoda malleja ja hallita itse luomiaan malleja.
