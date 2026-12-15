---
sections:
  introduction: c62d8e3cee8cc5b6
  subscribe: 99fdec315afe95c0
  privacy-and-updates: 50c85f8702c6be2e
  views: 77d7b2f225208407
  dashboard-calendar: 5e0beeda3e15a79f
  external-calendars: 1979845bfc76490a
generated:
  introduction: 25a9a6ee0b2e2eed
  subscribe: 1015f79e2722041b
  privacy-and-updates: ea3d338bc93abc50
  views: 38bd3d4d977f2603
  dashboard-calendar: 47581fe906ed4b58
  external-calendars: b041b4519382c1aa
title: Kalendārs
title_source: d5d0a30b517e3bea
title_generated: 4dc89f4531e68002
source_revision: '0877617ebb64acf8d0c2de766cd4cc22f0e57e00'
source_file: docs/help/en/user_manual/groups/calendar/index.md
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-15'
---

<!-- translation-section: introduction -->

# Grupas kalendārs

Cilne **Kalendārs** apvieno tavas grupas gaidāmos pasākumus, balsošanas termiņus, secinājumu pārskatīšanas datumus un visus ārējos kalendārus, ko pievienojuši tavi grupas administratori. Atver jebkuru Loomio ierakstu, lai uzreiz pārietu uz attiecīgo aptauju vai secinājumu.

![Grupas kalendārs mēneša skatā](group_calendar.png)

Kalendārs pēc noklusējuma ir izslēgts, lai grupām, kurām tas nav nepieciešams, saglabātos vienkāršāks interfeiss. Grupas administratori to var jebkurā laikā ieslēgt sadaļā **Iestatījumi → Funkcijas** (skat. [Grupas iestatījumi](/en/user_manual/groups/settings#group-features)).

<!-- translation-section: views -->

## Kalendāra skati un pasākumu izveide

Pārslēdzies starp **Mēnesis**, **Nedēļa**, **Diena**, **Gads** un **Gaidāmie** skatiem rīkjoslā.

- **Mēnesis, Nedēļa un Diena** rāda ierakstus ar noteiktu laiku un visas dienas ierakstus tavā personīgajā laika joslā.
- **Gads** rāda visus 12 mēnešus vienlaikus ar krāsainiem punktiem dienās, kurās ir ieraksti; atlasi jebkuru mēnesi vai dienu, lai to pietuvinātu.
- **Gaidāmie** uzskaita gaidāmos ierakstus hronoloģiskā secībā.

![Grupas kalendārs gada skatā](group_calendar_year.png)

Dalībnieki, kuri var sākt aptaujas, var izvēlēties **Izveidot pasākumu** tieši kalendāra rīkjoslā, lai ieplānotu jaunu [pasākumu](/en/user_manual/polls/events).

<!-- translation-section: dashboard-calendar -->

## Pārskata kalendārs

Ja piederi vismaz vienai grupai, kurā ir ieslēgts Kalendārs, cilne **Kalendārs** parādās arī tavā sadaļā **Pārskats**. Tajā vienā skatā ir apkopoti pasākumi, balsošanas termiņi, secinājumu pārskatīšanas datumi un pieslēgtie ārējie kalendāri no visām tavām grupām ar ieslēgtu kalendāru, atzīmēti ar grupas nosaukumu.

![Pārskata kalendārs vairākām grupām](dashboard_calendar.png)

<!-- translation-section: subscribe -->

## Abonē savā kalendāra lietotnē

Izvēlies **Abonēt** grupas kalendārā un pēc tam nokopē savu personīgo kalendāra saiti, lai pievienotu to kā tiešraides abonementu savā kalendāra lietotnē:

![Grupas kalendāra abonēšana](group_calendar_subscribe.png)

- **Google Calendar:** Tīmekļa vietnē izvēlies **Citi kalendāri → No URL** un ielīmē saiti.
- **Outlook:** Izvēlies **Pievienot kalendāru → Abonēt no tīmekļa** un ielīmē saiti.
- **Apple Calendar:** Izvēlies **Fails → Jauns kalendāra abonements** un ielīmē saiti.

Abonē, izmantojot saiti, lai turpmākās izmaiņas sinhronizētos automātiski. Lejupielādēta `.ics` faila importēšana izveido vienreizēju momentuzņēmumu, kas nesaņems atjauninājumus.

Abonementa plūsma ir tikai lasāma. Tās ieraksti ved atpakaļ uz Loomio, kur vari piedalīties diskusijās un lēmumos. Lai apstiprinātu dalību pasākumā, atbildi uz tā kalendāra ielūgumu vai [balso pasākuma aptaujā](/en/user_manual/polls/events#confirm-attendance-and-calendar-rsvp).

<!-- translation-section: external-calendars -->

## Ārējie kalendāri

Grupas administratori var rādīt pasākumus no ārējiem kalendāriem (piemēram, koplietota Google Calendar, kopienas zāles rezervācijām vai svētku dienu plūsmām) līdzās Loomio darbiem grupas un pārskata kalendāros.

Izvēlies **Ārējie kalendāri** kalendāra rīkjoslā, piešķir plūsmai nosaukumu un krāsu un ielīmē `https://` vai `webcal://` `.ics` saiti.

![Ārējo kalendāru pārvaldība](group_calendar_external.png)

- Ārējie kalendāri fonā automātiski atjauninās ik pēc 30 minūtēm, un administratori jebkurā laikā var palaist manuālu atjaunināšanu.
- Plūsmu URL bieži satur privātas pilnvaras, tāpēc tie ir redzami tikai grupas administratoriem. Parastie dalībnieki redz kalendāra nosaukumu un tā pasākumus.
- Ārējo kalendāru pasākumi Loomio kalendāra saskarnē ir tikai lasāmi un nekad netiek atkārtoti eksportēti tavas grupas izejošajā `.ics` abonementa plūsmā.

<!-- translation-section: privacy-and-updates -->

## Privātums un atjauninājumi

Glabā savu personīgo kalendāra abonementa saiti privāti: ikviens, kam ir šī saite, var lasīt tās eksportēto kalendāra informāciju, tostarp tavs kalendāra pakalpojumu sniedzējs. Plūsma satur tikai tos darbus, kuriem tev pašlaik ir piekļuve šajā grupā, un tajā nav iekļautas dalībnieku e-pasta adreses, balsis un diskusiju teksti.

Saiti vari atiestatīt jebkurā laikā dialoglodziņā **Abonēt**. Vecā saite nekavējoties pārstāj darboties, un tev būs jāabonē no jauna ar jauno saiti. Izstājoties no grupas, zaudējot piekļuvi vai izslēdzot Kalendāru, turpmāka plūsmas izgūšana tiek pārtraukta; tavā kalendāra lietotnē jau saglabātās kopijas var palikt tajā līdz noņemšanai.

Cik bieži tiek atjauninātas abonētās plūsmas, nosaka tava kalendāra lietotne, tāpēc izmaiņu parādīšanās var prasīt kādu laiku. Turpini paļauties uz pasākumu ielūgumiem un Loomio paziņojumiem laika ziņā jutīgiem atjauninājumiem.
