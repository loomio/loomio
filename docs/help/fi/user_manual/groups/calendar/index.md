---
sections:
  introduction: c62d8e3cee8cc5b6
  subscribe: 99fdec315afe95c0
  privacy-and-updates: 50c85f8702c6be2e
  views: 77d7b2f225208407
  dashboard-calendar: 5e0beeda3e15a79f
  external-calendars: 1979845bfc76490a
generated:
  introduction: ad3ac48c3f5928a4
  subscribe: 69f80822a00a7bb4
  privacy-and-updates: 207dfc4a066f24e3
  views: 0f6fec07e785f8a7
  dashboard-calendar: c863ff27b9057c6e
  external-calendars: f0a4a5011eac633e
title: Kalenteri
title_source: d5d0a30b517e3bea
title_generated: eab7dd1572a59a4f
source_revision: '0877617ebb64acf8d0c2de766cd4cc22f0e57e00'
source_file: docs/help/en/user_manual/groups/calendar/index.md
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-15'
---

<!-- translation-section: introduction -->

# Ryhmän kalenteri

**Kalenteri**-välilehti kokoaa yhteen ryhmäsi tulevat tapahtumat, äänestysten määräajat, johtopäätösten tarkistuspäivät ja kaikki ulkoiset kalenterit, jotka ryhmän ylläpitäjät yhdistävät. Avaa mikä tahansa Loomio-merkintä siirtyäksesi suoraan kyseiseen kyselyyn tai johtopäätökseen.

![Ryhmän kalenteri Kuukausi-näkymässä](group_calendar.png)

Kalenteri on oletuksena pois päältä, jotta sitä tarvitsemattomien ryhmien käyttöliittymä pysyy yksinkertaisempana. Ryhmän ylläpitäjät voivat ottaa sen käyttöön milloin tahansa kohdasta **Asetukset → Ominaisuudet** (katso [Ryhmän asetukset](/en/user_manual/groups/settings#group-features)).

<!-- translation-section: views -->

## Kalenterinäkymät ja tapahtumien luominen

Vaihda **Kuukausi**-, **Viikko**-, **Päivä**-, **Vuosi**- ja **Tulevat**-näkymien välillä työkalupalkista.

- **Kuukausi, Viikko ja Päivä** näyttävät ajastetut ja koko päivän kestävät merkinnät omalla aikavyöhykkeelläsi.
- **Vuosi** näyttää kaikki 12 kuukautta kerralla ja merkitsee päiville, joilla on merkintöjä, värilliset pisteet; valitse mikä tahansa kuukausi tai päivä tarkastellaksesi sitä lähemmin.
- **Tulevat** luettelee tulevat merkinnät aikajärjestyksessä.

![Ryhmän kalenteri Vuosi-näkymässä](group_calendar_year.png)

Jäsenet, jotka voivat aloittaa kyselyitä, voivat valita **Luo tapahtuma** suoraan kalenterin työkalupalkista ajoittaakseen uuden [tapahtuman](/en/user_manual/polls/events).

<!-- translation-section: dashboard-calendar -->

## Yleiskatsauksen kalenteri

Jos kuulut vähintään yhteen ryhmään, jossa Kalenteri on käytössä, **Kalenteri**-välilehti näkyy myös **Yleiskatsaus**-sivullasi. Se yhdistää tapahtumat, äänestysten määräajat, johtopäätösten tarkistuspäivät ja yhdistetyt ulkoiset kalenterit kaikista ryhmistäsi, joissa ominaisuus on käytössä, yhteen näkymään ryhmän nimellä merkittyinä.

![Yleiskatsauksen kalenteri ryhmien välillä](dashboard_calendar.png)

<!-- translation-section: subscribe -->

## Tilaa kalenterisovelluksessasi

Valitse ryhmän kalenterista **Tilaa** ja kopioi sitten henkilökohtainen kalenterilinkkisi lisätäksesi sen päivittyvänä tilauksena kalenterisovellukseesi:

![Tilaa ryhmän kalenteri](group_calendar_subscribe.png)

- **Google Kalenteri:** Valitse verkkosivustolla **Muut kalenterit → URL-osoitteesta** ja liitä linkki.
- **Outlook:** Valitse **Lisää kalenteri → Tilaa verkosta** ja liitä linkki.
- **Apple Kalenteri:** Valitse **Arkisto → Uusi kalenteritilaus** ja liitä linkki.

Tilaa linkin avulla, jotta tulevat muutokset synkronoituvat automaattisesti. Ladatun `.ics`-tiedoston tuominen luo kertaluonteisen tilannevedoksen, joka ei saa päivityksiä.

Tilaussyöte on vain luku -tilassa. Sen merkinnät johtavat takaisin Loomioon, jossa voit osallistua keskusteluihin ja päätöksiin. Vahvista osallistumisesi tapahtumaan vastaamalla sen kalenterikutsuun tai [äänestämällä tapahtumakyselyssä](/en/user_manual/polls/events#confirm-attendance-and-calendar-rsvp).

<!-- translation-section: external-calendars -->

## Ulkoiset kalenterit

Ryhmän ylläpitäjät voivat näyttää ulkoisten kalenterien (kuten jaetun Google Kalenterin, yhteisötilan varausten tai pyhäpäiväsyötteiden) tapahtumia Loomio-töiden rinnalla ryhmän ja yleiskatsauksen kalentereissa.

Valitse kalenterin työkalupalkista **Ulkoiset kalenterit**, anna syötteelle nimi ja väri ja liitä `https://`- tai `webcal://`-alkuinen `.ics`-linkki.

![Hallitse ulkoisia kalentereita](group_calendar_external.png)

- Ulkoiset kalenterit päivittyvät automaattisesti taustalla 30 minuutin välein, ja ylläpitäjät voivat käynnistää manuaalisen päivityksen milloin tahansa.
- Syötteiden URL-osoitteet sisältävät usein yksityisiä tunnuksia, joten ne näkyvät vain ryhmän ylläpitäjille. Tavalliset jäsenet näkevät kalenterin nimen ja sen tapahtumat.
- Ulkoisten kalenterien tapahtumat ovat vain luku -tilassa Loomion kalenterikäyttöliittymässä, eikä niitä koskaan viedä edelleen ryhmäsi lähtevässä `.ics`-tilaussyötteessä.

<!-- translation-section: privacy-and-updates -->

## Tietosuoja ja päivitykset

Pidä henkilökohtainen kalenterin tilauslinkkisi yksityisenä: kuka tahansa linkin saanut voi lukea sen viemät kalenteritiedot, mukaan lukien kalenteripalveluntarjoajasi. Syöte sisältää vain ne työt, joihin sinulla on tällä hetkellä pääsy kyseisessä ryhmässä, eikä se sisällä osallistujien sähköpostiosoitteita, ääniä tai keskustelujen tekstisisältöjä.

Voit nollata linkkisi milloin tahansa **Tilaa**-valintaikkunasta. Vanha linkki lakkaa toimimasta välittömästi, ja sinun on tehtävä tilaus uudelleen uudella linkillä. Ryhmästä poistuminen, pääsyn menettäminen tai Kalenterin poistaminen käytöstä lopettaa tulevat syötteen haut; kalenterisovelluksesi välimuistissa jo olevat kopiot voivat jäädä sinne, kunnes ne poistetaan.

Kalenterisovelluksesi hallitsee sitä, kuinka usein se päivittää tilatut syötteet, joten muutosten näkyminen voi viedä aikaa. Luota edelleen tapahtumakutsuihin ja Loomio-ilmoituksiin aikakriittisissä päivityksissä.
