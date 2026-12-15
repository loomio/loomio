---
sections:
  introduction: c62d8e3cee8cc5b6
  subscribe: 99fdec315afe95c0
  privacy-and-updates: 50c85f8702c6be2e
  views: 77d7b2f225208407
  dashboard-calendar: 5e0beeda3e15a79f
  external-calendars: 1979845bfc76490a
generated:
  introduction: 520d52d163d271d3
  subscribe: 7f2247ba32a17848
  privacy-and-updates: a838a88d0aee8c1f
  views: d6276d75a052be09
  dashboard-calendar: 5ba7b34514d78efd
  external-calendars: 2075262718b77522
title: Naptár
title_source: d5d0a30b517e3bea
title_generated: f10597b31c7b9459
source_revision: '0877617ebb64acf8d0c2de766cd4cc22f0e57e00'
source_file: docs/help/en/user_manual/groups/calendar/index.md
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-15'
---

<!-- translation-section: introduction -->

# Csoportnaptár

A **Naptár** fül összegyűjti a csoportod közelgő eseményeit, szavazási határidőit, a következtetések felülvizsgálati dátumait, valamint minden külső naptárat, amelyet a csoportadminok csatlakoztatnak. Nyiss meg bármelyik Loomio-bejegyzést, hogy közvetlenül az adott szavazáshoz vagy következtetéshez ugorj.

![Csoportnaptár Hónap nézetben](group_calendar.png)

A Naptár alapértelmezés szerint ki van kapcsolva, így azok a csoportok, amelyeknek nincs rá szükségük, egyszerűbb felületet használhatnak. A csoportadminok bármikor bekapcsolhatják a **Beállítások → Funkciók** menüpontban (lásd: [Csoportbeállítások](/en/user_manual/groups/settings#group-features)).

<!-- translation-section: views -->

## Naptárnézetek és események létrehozása

Az eszköztárról válthatsz a **Hónap**, **Hét**, **Nap**, **Év** és **Közelgő** nézetek között.

- A **Hónap, Hét és Nap** nézet az időponthoz kötött és az egész napos bejegyzéseket a saját időzónádban jeleníti meg.
- Az **Év** nézet egyszerre mutatja mind a 12 hónapot, színes pontokkal jelölve a bejegyzéseket tartalmazó napokat; válassz ki bármelyik hónapot vagy napot a nagyításhoz.
- A **Közelgő** nézet időrendben listázza a közelgő bejegyzéseket.

![Csoportnaptár Év nézetben](group_calendar_year.png)

Azok a tagok, akik indíthatnak szavazásokat, közvetlenül a naptár eszköztáráról választhatják az **Esemény létrehozása** lehetőséget egy új [esemény](/en/user_manual/polls/events) ütemezéséhez.

<!-- translation-section: dashboard-calendar -->

## Áttekintés naptár

Ha legalább egy olyan csoporthoz tartozol, amelyben a Naptár engedélyezve van, az **Áttekintés** oldaladon is megjelenik egy **Naptár** fül. Ez egyetlen nézetben, csoportnévvel megjelölve egyesíti az összes olyan csoportod eseményeit, szavazási határidőit, következtetéseinek felülvizsgálati dátumait és csatlakoztatott külső naptárait, ahol ez a funkció be van kapcsolva.

![Áttekintés naptár több csoporttal](dashboard_calendar.png)

<!-- translation-section: subscribe -->

## Feliratkozás a naptáralkalmazásodban

Válaszd a **Feliratkozás** lehetőséget a csoportnaptárban, majd másold ki a személyes naptárhivatkozásodat, hogy élő feliratkozásként add hozzá a naptáralkalmazásodban:

![Feliratkozás a csoportnaptárra](group_calendar_subscribe.png)

- **Google Naptár:** A weboldalon válaszd a **Más naptárak → URL-cím alapján** lehetőséget, és illeszd be a hivatkozást.
- **Outlook:** Válaszd a **Naptár hozzáadása → Feliratkozás a webről** lehetőséget, és illeszd be a hivatkozást.
- **Apple Naptár:** Válaszd a **Fájl → Új naptár-előfizetés** lehetőséget, és illeszd be a hivatkozást.

Iratkozz fel a hivatkozás segítségével, hogy a jövőbeli változások automatikusan szinkronizálódjanak. Egy letöltött `.ics` fájl importálása egyszeri pillanatképet hoz létre, amely nem kap frissítéseket.

A feliratkozási csatorna csak olvasható. A bejegyzései visszamutatnak a Loomióba, ahol részt vehetsz a beszélgetésekben és döntésekben. Egy eseményen való részvétel megerősítéséhez válaszolj a naptármeghívójára, vagy [szavazz az esemény szavazásában](/en/user_manual/polls/events#confirm-attendance-and-calendar-rsvp).

<!-- translation-section: external-calendars -->

## Külső naptárak

A csoportadminok külső naptárakból származó eseményeket (például egy megosztott Google Naptárat, közösségi teremfoglalásokat vagy munkaszüneti napok listáját) is megjeleníthetnek a Loomio-munkák mellett a csoport- és az áttekintés naptárban.

Válaszd a **Külső naptárak** lehetőséget a naptár eszköztáráról, adj nevet és színt a csatornának, majd illessz be egy `https://` vagy `webcal://` `.ics` hivatkozást.

![Külső naptárak kezelése](group_calendar_external.png)

- A külső naptárak 30 percenként automatikusan frissülnek a háttérben, és az adminok bármikor indíthatnak kézi frissítést.
- A csatornák URL-címei gyakran privát tokeneket tartalmaznak, ezért csak a csoportadminok számára láthatók. A többi tag csak a naptár nevét és az eseményeit látja.
- A külső naptárak eseményei csak olvashatók a Loomio naptárfelületén, és soha nem kerülnek újraexportálásra a csoportod kimenő `.ics` feliratkozási csatornájába.

<!-- translation-section: privacy-and-updates -->

## Adatvédelem és frissítések

Tartsd bizalmasan a személyes naptár-feliratkozási hivatkozásodat: bárki, aki ismeri a hivatkozást, elolvashatja az általa exportált naptáradatokat, beleértve a naptárszolgáltatódat is. A csatorna csak azokat a munkákat tartalmazza, amelyekhez jelenleg hozzáférsz az adott csoportban, és nem tartalmazza a résztvevők e-mail-címeit, a szavazatokat és a beszélgetések szövegét.

A **Feliratkozás** párbeszédablakban bármikor visszaállíthatod a hivatkozásodat. A régi hivatkozás azonnal megszűnik működni, és újra fel kell iratkoznod az újjal. A csoport elhagyása, a hozzáférés elvesztése vagy a Naptár kikapcsolása leállítja a csatorna jövőbeli lekérését; a naptáralkalmazásod által már gyorsítótárazott másolatok azonban az eltávolításukig ott maradhatnak.

A naptáralkalmazásod szabályozza, milyen gyakran frissíti a feliratkozott csatornákat, ezért a változások megjelenése időbe telhet. Az időérzékeny frissítésekhez továbbra is hagyatkozz az eseménymeghívókra és a Loomio-értesítésekre.
