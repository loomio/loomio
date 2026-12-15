---
sections:
  introduction: c62d8e3cee8cc5b6
  subscribe: 99fdec315afe95c0
  privacy-and-updates: 50c85f8702c6be2e
  views: 77d7b2f225208407
  dashboard-calendar: 5e0beeda3e15a79f
  external-calendars: 1979845bfc76490a
generated:
  introduction: ef20b972c23b882d
  subscribe: b0e136e5580bd4a8
  privacy-and-updates: a3da201d72048c8b
  views: 2017d07d570adb0f
  dashboard-calendar: 734e215ce6436aff
  external-calendars: 38ad9eeb13ea44ec
title: Kalender
title_source: d5d0a30b517e3bea
title_generated: 36f1504f51182fee
source_revision: '0877617ebb64acf8d0c2de766cd4cc22f0e57e00'
source_file: docs/help/en/user_manual/groups/calendar/index.md
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-15'
---

<!-- translation-section: introduction -->

# Grupi kalender

Vahekaart **Kalender** koondab sinu grupi tulevased sündmused, hääletamise tähtajad, järelduste ülevaatamise kuupäevad ja kõik välised kalendrid, mille grupi administraatorid on ühendanud. Ava mis tahes Loomio kirje, et minna otse selle hääletuse või järelduse juurde.

![Grupi kalender kuuvaates](group_calendar.png)

Kalender on vaikimisi välja lülitatud, et seda mittevajavatel gruppidel oleks lihtsam kasutajaliides. Grupi administraatorid saavad selle igal ajal sisse lülitada jaotises **Seaded → Funktsioonid** (vt [Grupi seaded](/en/user_manual/groups/settings#group-features)).

<!-- translation-section: views -->

## Kalendrivaated ja sündmuste loomine

Lülitu tööriistaribalt vaadete **Kuu**, **Nädal**, **Päev**, **Aasta** ja **Tulekul** vahel.

- **Kuu, Nädal ja Päev** näitavad kellaajalisi ja kogupäevakirjeid sinu isiklikus ajavööndis.
- **Aasta** näitab kõiki 12 kuud korraga koos värviliste täppidega päevadel, millel on kirjeid; lähemalt vaatamiseks vali mis tahes kuu või päev.
- **Tulekul** loetleb tulevased kirjed kronoloogilises järjekorras.

![Grupi kalender aastavaates](group_calendar_year.png)

Liikmed, kes saavad alustada hääletusi, saavad uue [sündmuse](/en/user_manual/polls/events) ajastamiseks valida otse kalendri tööriistaribalt **Loo sündmus**.

<!-- translation-section: dashboard-calendar -->

## Töölaua kalender

Kui kuulud vähemalt ühte gruppi, kus Kalender on sisse lülitatud, kuvatakse vahekaart **Kalender** ka sinu lehel **Töölaud**. See koondab sündmused, hääletamise tähtajad, järelduste ülevaatamise kuupäevad ja ühendatud välised kalendrid kõigist sinu lubatud gruppidest ühte vaatesse, märgistatuna grupi nime järgi.

![Töölaua kalender gruppide üleselt](dashboard_calendar.png)

<!-- translation-section: subscribe -->

## Tellimine oma kalendrirakenduses

Vali grupi kalendris **Telli** ja kopeeri seejärel oma isiklik kalendri link, et lisada see reaalajas tellimusena oma kalendrirakendusse:

![Grupi kalendri tellimine](group_calendar_subscribe.png)

- **Google Calendar:** vali veebilehel **Muud kalendrid → URL-ilt** ja kleebi link.
- **Outlook:** vali **Lisa kalender → Telli veebist** ja kleebi link.
- **Apple Calendar:** vali **Fail → Uus kalendritellimus** ja kleebi link.

Telli kalender lingi abil, et edasised muudatused sünkroonitaks automaatselt. Allalaaditud `.ics`-faili importimine loob ühekordse hetktõmmise, mis ei saa uuendusi.

Tellimusvoog on kirjutuskaitstud. Selle kirjed viitavad tagasi Loomiosse, kus saad osaleda aruteludes ja otsustes. Sündmusel osalemise kinnitamiseks vasta selle kalendrikutsele või [hääleta sündmuse hääletuses](/en/user_manual/polls/events#confirm-attendance-and-calendar-rsvp).

<!-- translation-section: external-calendars -->

## Välised kalendrid

Grupi administraatorid saavad kuvada väliste kalendrite sündmusi (näiteks jagatud Google Calendar, kogukonnamaja broneeringud või riigipühade vood) kõrvuti Loomio tegevustega grupi ja töölaua kalendrites.

Vali kalendri tööriistaribalt **Välised kalendrid**, anna voole nimi ja värv ning kleebi `https://`- või `webcal://`-algusega `.ics`-link.

![Väliste kalendrite haldamine](group_calendar_external.png)

- Väliseid kalendreid värskendatakse taustal automaatselt iga 30 minuti järel ning administraatorid saavad igal ajal käivitada käsitsi värskendamise.
- Voogude URL-id sisaldavad sageli privaatseid lubasid (tokeneid), mistõttu on need nähtavad ainult grupi administraatoritele. Tavaliikmed näevad kalendri nime ja selle sündmusi.
- Väliste kalendrite sündmused on Loomio kalendrivaates kirjutuskaitstud ja neid ei ekspordita kunagi edasi sinu grupi väljuvasse `.ics`-tellimusvoogu.

<!-- translation-section: privacy-and-updates -->

## Privaatsus ja uuendused

Hoia oma isiklik kalendritellimuse link privaatsena: igaüks, kellel on see link, saab lugeda selle eksporditavaid kalendri andmeid, sealhulgas sinu kalendriteenuse pakkuja. Voog sisaldab ainult tegevusi, millele sul on selles grupis parajasti juurdepääs, ning jätab välja osalejate e-posti aadressid, hääled ja arutelude sisu.

Saad oma lingi igal ajal dialoogist **Telli** lähtestada. Vana link lakkab kohe töötamast ja pead uue lingiga uuesti tellima. Grupist lahkumine, juurdepääsu kaotamine või Kalendri väljalülitamine peatab edasise voo laadimise; sinu kalendrirakenduse poolt juba vahemällu salvestatud koopiad võivad sinna jääda kuni eemaldamiseni.

Tellitud voogude värskendamise sagedust juhib sinu kalendrirakendus, seega võib muudatuste ilmumine võtta aega. Ajatundlike uuenduste puhul tugine jätkuvalt sündmuste kutsetele ja Loomio teavitustele.
