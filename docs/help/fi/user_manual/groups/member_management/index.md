---
title: Jäsenten hallinta
source_revision: 3bf04f599c3613a82b760ca15304d9e8c4c1506c
source_file: docs/help/en/user_manual/groups/member_management/index.md
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-17'
sections:
  introduction: 560d611ab45e50e2
  administering-your-group: e0c9239263131492
  managing-subgroups: 966bb5bd7e4ca6fb
  removing-members: 427303277a0ecb7f
  leaving-group: 69332aeda981c679
  set-title: eb9a52e3d6c21d43
  member-email-addresses: 0e800419a7bdacc6
generated:
  introduction: 92b10a66ce66be97
  administering-your-group: 9793b7b16626050e
  managing-subgroups: 1f0d08db82bbfc7b
  removing-members: 017ccc52cef7ae8e
  leaving-group: d31386b27d581327
  set-title: f476eb2801bc8979
  member-email-addresses: b68f9f8982b35b89
title_source: 23ac3a7fe9ee72a2
title_generated: 016c04a55abe893a
---

<!-- translation-section: introduction -->

# Jäsenten hallinta

Ryhmän sivun **Jäsenet**-välilehdellä voit tarkastella jäsenluetteloa, suodattaa ja hakea henkilöitä sekä hallita jäsenyysasetuksia:

- **[Roolit ja käyttöoikeudet](/en/user_manual/groups/settings/permissions):** Määritä henkilölle rooliksi **Ylläpitäjä**, **Moderaattori** tai **Jäsen** hänen toimintovalikostaan ja vertaile, mitä kukin rooli voi tehdä.
- **[Henkilöiden kutsuminen](/en/user_manual/groups/inviting_people):** Kutsu uusia jäseniä sähköpostitse tai jaettavalla linkillä, lähetä odottavat kutsut uudelleen ja tarkastele liittymispyyntöjä.
- **[Valtuutetut äänestäjät](/en/user_manual/groups/delegated_voters):** Merkitse jäseniä edustajiksi, jotta heidät voidaan kutsua äänestämään.
- **[Painotettu äänestys](/en/user_manual/polls/weighted_voting):** Aseta jäsenten oletusäänipainot valitsemalla **Muokkaa äänimääriä**.
- **Otsikot, sähköpostiosoitteet ja poistaminen:** Aseta jäsenten otsikoita, hae sähköpostiosoitteen perusteella tai poista henkilöitä ryhmästä alla olevilla toiminnoilla.

![Jäsenen toimintovalikko Oatmilk Cooperativen jäsensivulla](member_management.png)

<!-- translation-section: administering-your-group -->

## Ryhmäsi ylläpito

Loomio-ryhmässä on kolme roolia: **ryhmän ylläpitäjä**, **moderaattori** ja **jäsen**. Katso täydellinen vertailu kunkin roolin oikeuksista sivulta [Roolit ja käyttöoikeudet](/en/user_manual/groups/settings/permissions).

Ryhmän ylläpitäjät voivat lisätä ja poistaa jäseniä, hallita jäsenten käyttöoikeuksia, muuttaa ryhmän yksityisyysasetuksia, hallita tilauksia, nähdä jäsenten sähköpostiosoitteet ja viedä ryhmän tiedot. Moderaattorit voivat aloittaa ketjuja ja kyselyitä sekä moderoida mitä tahansa ryhmän ketjua tai kommenttia ilman ryhmän ylläpito-oikeuksia.

Ryhmän luonut henkilö on oletuksena ryhmän ylläpitäjä. Suosittelemme, että ryhmässä on vähintään kaksi ylläpitäjää, jotta joku voi aina hallita ryhmää. Ryhmässä voi olla niin monta ylläpitäjää ja moderaattoria kuin tarvitset.

Voit muuttaa henkilön roolia avaamalla hänen nimensä vieressä olevan toimintovalikon **Jäsenet**-välilehdellä ja valitsemalla **Jäsen**, **Moderaattori** tai **Ylläpitäjä**.

![Nimeä ylläpitäjäksi -toiminto jäsenen valikossa](member_make_admin.png)

<!-- translation-section: managing-subgroups -->

## Alaryhmien hallinta

Pääryhmän ylläpitäjät voivat liittyä mihin tahansa alaryhmään, joka ei ole salainen, ja nimetä sitten itsensä alaryhmän ylläpitäjiksi.

Valitse alaryhmän sivulta **Liittyä ryhmään**.

![Liittyä ryhmään -painike Oatmilk Cooperativen suljetussa alaryhmässä](member_join_subgroup.png)

Kun olet alaryhmän jäsen, avaa nimesi vieressä oleva toimintovalikko alaryhmän **Jäsenet**-välilehdellä ja valitse **Ylläpitäjä**.

>[!Note]
>Tämä ei koske alaryhmiä, joiden asetus on [**Salainen**](/en/user_manual/groups/subgroups#permissions).

<!-- translation-section: removing-members -->

## Jäsenten poistaminen

Ryhmän ylläpitäjät voivat poistaa kenet tahansa ryhmästä. Moderaattorit, joilla on lupa kutsua jäseniä ja hyväksyä liittymispyyntöjä, voivat myös poistaa tavallisia jäseniä ja peruuttaa odottavia kutsuja, mutta vain ryhmän ylläpitäjät voivat poistaa ryhmän ylläpitäjiä tai moderaattoreita.

Voit poistaa jäsenen avaamalla hänen nimensä vieressä olevan toimintovalikon ja valitsemalla **Poista ryhmästä**.

![Poista ryhmästä -toiminto jäsenen valikossa](member_remove.png)

Kun henkilö poistetaan ryhmästä:

- Hän menettää pääsyn ryhmään ja sen alaryhmiin eikä enää saa ryhmän ilmoituksia.
- Hänen aiemmat kommenttinsa ja äänensä säilyvät ennallaan.
- Yksityiset kyselyt poistuvat hänen yleiskatsauksestaan ja äänestyslistaltaan. Julkisia kyselyitä voi edelleen lukea, mutta hän ei voi äänestää, ellei häntä kutsuta takaisin. Jos hän poistuu ryhmästä kyselyn ollessa suljettu, hänen äänestysoikeutensa ei säily, jos kysely avataan uudelleen.

Voit lisätä poistetut jäsenet myöhemmin takaisin ryhmään. Kun he liittyvät uudelleen, heidän pääsynsä ja aiemmat äänensä aktiivisissa kyselyissä palautuvat.

<!-- translation-section: leaving-group -->

## Ryhmästä poistuminen

Voit poistua ryhmästä avaamalla ryhmän sivulla **asetukset** ja valitsemalla **Poistu ryhmästä**.

Poistuminen vaikuttaa pääsyysi ryhmään ja alaryhmiin samalla tavalla kuin ryhmän ylläpitäjän tekemä poistaminen.

![Poistu ryhmästä -toiminto Oatmilk Cooperativen asetussivulla](member_leave_group.png)

<!-- translation-section: set-title -->

## Aseta otsikko

Jäsenen otsikko kertoo hänen roolinsa ryhmässä tai hänen edustamansa organisaation. Sinä tai ryhmän ylläpitäjä voitte asettaa otsikkosi tai muuttaa sitä valitsemalla **Aseta otsikko** nimesi vieressä olevasta toimintovalikosta **Jäsenet**-välilehdellä.

![Aseta otsikko -toiminto jäsenen valikossa](member_set_title.png)

Sinulla voi olla eri otsikko eri alaryhmissä.

<!-- translation-section: member-email-addresses -->

## Jäsenten sähköpostiosoitteet

Vain ryhmän ylläpitäjät voivat nähdä jäsenten sähköpostiosoitteet.

Voit tarkastella ryhmän ja sen alaryhmien kaikkien jäsenten sähköpostiosoitteita [viemällä ryhmän tiedot](/en/user_manual/groups/data_export) CSV-tiedostona ja avaamalla tiedoston Microsoft Excelissä tai Google Sheetsissä.

Voit myös hakea jäseniä sähköpostiosoitteen perusteella **Jäsenet**-välilehdellä löytääksesi tietyn henkilön ja hallitaksesi hänen jäsenyyttään.
