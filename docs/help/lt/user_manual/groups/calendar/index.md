---
sections:
  introduction: c62d8e3cee8cc5b6
  subscribe: 99fdec315afe95c0
  privacy-and-updates: 50c85f8702c6be2e
  views: 77d7b2f225208407
  dashboard-calendar: 5e0beeda3e15a79f
  external-calendars: 1979845bfc76490a
generated:
  introduction: c33eeb5d0de95322
  subscribe: 84083d579bdd4a2d
  privacy-and-updates: 953d2ef5021b4594
  views: c770e7f846bb85ec
  dashboard-calendar: 62d9133b40096475
  external-calendars: c19b97c9e6cd9f9f
title: Kalendorius
title_source: d5d0a30b517e3bea
title_generated: b02561ceb01772c2
source_revision: '0877617ebb64acf8d0c2de766cd4cc22f0e57e00'
source_file: docs/help/en/user_manual/groups/calendar/index.md
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-15'
---

<!-- translation-section: introduction -->

# Grupės kalendorius

Skirtukas **Kalendorius** vienoje vietoje suburia tavo grupės būsimus renginius, balsavimo terminus, išvadų peržiūros datas ir visus išorinius kalendorius, kuriuos prijungia grupės administratoriai. Atidaryk bet kurį Loomio įrašą, kad iškart pereitum prie tos apklausos arba išvados.

![Grupės kalendorius mėnesio rodinyje](group_calendar.png)

Kalendorius pagal numatytuosius nustatymus yra išjungtas, kad grupės, kurioms jo nereikia, turėtų paprastesnę sąsają. Grupės administratoriai gali jį bet kada įjungti skiltyje **Nustatymai → Funkcijos** (žr. [Grupės nustatymai](/en/user_manual/groups/settings#group-features)).

<!-- translation-section: views -->

## Kalendoriaus rodiniai ir renginių kūrimas

Įrankių juostoje gali perjungti rodinius **Mėnuo**, **Savaitė**, **Diena**, **Metai** ir **Būsimi**.

- **Mėnuo, Savaitė ir Diena** rodo konkretaus laiko ir visos dienos įrašus pagal tavo asmeninę laiko juostą.
- **Metai** rodo visus 12 mėnesių vienu metu, o dienos su įrašais pažymėtos spalvotais taškais; pasirink bet kurį mėnesį ar dieną, kad priartintum.
- **Būsimi** pateikia būsimus įrašus chronologine tvarka.

![Grupės kalendorius metų rodinyje](group_calendar_year.png)

Nariai, galintys kurti apklausas, gali pasirinkti **Sukurti renginį** tiesiai kalendoriaus įrankių juostoje, kad suplanuotų naują [renginį](/en/user_manual/polls/events).

<!-- translation-section: dashboard-calendar -->

## Suvestinės kalendorius

Jei priklausai bent vienai grupei, kurioje įjungtas Kalendorius, skirtukas **Kalendorius** taip pat rodomas tavo puslapyje **Suvestinė**. Jame viename rodinyje sujungiami renginiai, balsavimo terminai, išvadų peržiūros datos ir prijungti išoriniai kalendoriai iš visų tavo grupių, kuriose jis įjungtas, pažymėti grupės pavadinimu.

![Suvestinės kalendorius visose grupėse](dashboard_calendar.png)

<!-- translation-section: subscribe -->

## Prenumeruok savo kalendoriaus programoje

Grupės kalendoriuje pasirink **Prenumeruoti**, tada nukopijuok savo asmeninę kalendoriaus nuorodą, kad pridėtum ją kaip aktyvią prenumeratą savo kalendoriaus programoje:

![Grupės kalendoriaus prenumerata](group_calendar_subscribe.png)

- **Google Calendar:** Svetainėje pasirink **Other calendars → From URL** ir įklijuok nuorodą.
- **Outlook:** Pasirink **Add calendar → Subscribe from web** ir įklijuok nuorodą.
- **Apple Calendar:** Pasirink **File → New Calendar Subscription** ir įklijuok nuorodą.

Prenumeruok per nuorodą, kad būsimi pakeitimai sinchronizuotųsi automatiškai. Importavus atsisiųstą `.ics` failą sukuriama vienkartinė momentinė kopija, kuri negaus atnaujinimų.

Prenumeratos srautas skirtas tik skaitymui. Jo įrašai nukreipia atgal į Loomio, kur gali dalyvauti diskusijose ir sprendimuose. Kad patvirtintum dalyvavimą renginyje, atsakyk į jo kalendoriaus kvietimą arba [balsuok renginio apklausoje](/en/user_manual/polls/events#confirm-attendance-and-calendar-rsvp).

<!-- translation-section: external-calendars -->

## Išoriniai kalendoriai

Grupės administratoriai gali rodyti įvykius iš išorinių kalendorių (pvz., bendrinamo Google Calendar, bendruomenės salės rezervacijų ar valstybinių švenčių srautų) greta Loomio veiklos grupės ir suvestinės kalendoriuose.

Kalendoriaus įrankių juostoje pasirink **Išoriniai kalendoriai**, suteik srautui pavadinimą bei spalvą ir įklijuok `https://` arba `webcal://` `.ics` nuorodą.

![Išorinių kalendorių tvarkymas](group_calendar_external.png)

- Išoriniai kalendoriai fone automatiškai atsinaujina kas 30 minučių, o administratoriai bet kada gali paleisti rankinį atnaujinimą.
- Srautų URL dažnai turi privačių prieigos raktų, todėl juos mato tik grupės administratoriai. Įprasti nariai mato tik kalendoriaus pavadinimą ir jo įvykius.
- Išorinių kalendorių įvykiai Loomio kalendoriaus sąsajoje skirti tik skaitymui ir niekada nėra pakartotinai eksportuojami į tavo grupės išeinantį `.ics` prenumeratos srautą.

<!-- translation-section: privacy-and-updates -->

## Privatumas ir atnaujinimai

Laikyk savo asmeninę kalendoriaus prenumeratos nuorodą privačią: kiekvienas, turintis šią nuorodą, gali matyti jos eksportuojamą kalendoriaus informaciją, įskaitant tavo kalendoriaus paslaugų teikėją. Sraute yra tik ta veikla, kurią šiuo metu gali pasiekti toje grupėje, ir jame nepateikiami dalyvių el. pašto adresai, balsai bei diskusijų tekstai.

Nuorodą gali bet kada atkurti iš naujo dialogo lange **Prenumeruoti**. Sena nuoroda iškart nustoja veikti, todėl reikės vėl prenumeruoti naudojant naująją. Palikus grupę, praradus prieigą arba išjungus Kalendorių, būsimas srauto atnaujinimas sustabdomas; tavo kalendoriaus programoje jau išsaugotos kopijos gali ten likti, kol bus pašalintos.

Tavo kalendoriaus programa valdo, kaip dažnai atnaujinami prenumeruojami srautai, todėl pakeitimai gali pasirodyti ne iš karto. Skubiems atnaujinimams toliau pasikliauk renginių kvietimais ir Loomio pranešimais.
