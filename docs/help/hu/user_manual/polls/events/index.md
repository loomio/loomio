---
sections:
  introduction: 5fa6e31316cc8770
  schedule: bd69f316d2f0152c
  attendance: 9eb0de5f3b42648c
  changes: 12720ea0a416ae43
generated:
  introduction: 68d81fe3e473b83b
  schedule: a27a6022edcb21e8
  attendance: e6815669b7cb15d9
  changes: 929c766f9d66b608
title: Események
title_source: 8d14f6e72de8f18a
title_generated: 79c295f2bc76942a
source_revision: '0877617ebb64acf8d0c2de766cd4cc22f0e57e00'
source_file: docs/help/en/user_manual/polls/events/index.md
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-15'
---

<!-- translation-section: introduction -->

# Események

Használd az **Esemény** funkciót egy esemény ütemezéséhez és a résztvevők visszaigazolásához. Az Események teljes körű naptárintegrációt kínálnak: a meghívottak szabványos naptármeghívót (`.ics`) kapnak, amelyet közvetlenül a naptáralkalmazásukban elfogadhatnak, bizonytalanként megjelölhetnek vagy elutasíthatnak – illetve válaszolhatnak a Loomióban a **Megyek**, **Talán** vagy **Nem vesz részt** lehetőséggel.

Válaszd az **Esemény** lehetőséget szavazás indításakor, válaszd az **Esemény létrehozása** lehetőséget a [csoport- vagy áttekintési naptárból](/en/user_manual/groups/calendar), vagy válaszd az **Esemény létrehozása** lehetőséget egy [időpontszavazás következtetésénél](/en/user_manual/polls/meeting_polls#share-an-outcome). Az időpontszavazás megtalálja a legjobb időpontot; az Esemény pedig megkéri a résztvevőket, hogy igazolják vissza a részvételüket a kiválasztott időpontra.

<!-- translation-section: schedule -->

## Esemény ütemezése

![Esemény ütemezése](event_form.png)

Adj meg az Eseménynek egy címet, kezdési és befejezési időpontot, valamint egy helyszínt vagy értekezlet-hivatkozást. Válaszd ki az esemény időzónáját, vagy válaszd az **Egész napos** lehetőséget egy vagy több teljes napig tartó esemény esetén. Állíts be válaszadási határidőt; alapértelmezés szerint a részvételi válaszadás az esemény kezdetekor lezárul.

Az Események ugyanazokat a jogosultságokat használják, mint a többi szavazás. Akik indíthatnak szavazást, azok létrehozhatnak Eseményeket is, a száladminok pedig szerkeszthetik vagy lemondhatják őket. A részvételi válaszok névvel szerepelnek, és egyenlő súlyúak.

<!-- translation-section: attendance -->

## Részvétel visszaigazolása és naptári visszajelzés

![Részvétel visszaigazolása egy Esemény szavazáson](event_attendance.png)

Hívj meg embereket az Esemény szavazói vezérlőivel. Minden meghívott kap egy szabványos naptármeghívót, amely működik a Google Naptárral, az Apple Naptárral (iCloud), az Outlookkal és a Microsoft 365-tel, a Fastmaillel, a Proton Maillel, a Yahoóval, a Zohóval és más olyan naptáralkalmazásokkal, amelyek támogatják az e-mailes válaszokat (iMIP).

Amikor valaki a naptáralkalmazásában válaszol, a Loomio automatikusan rögzíti a szavazatát:

- Az **Elfogad** a **Megyek** választ rögzíti.
- A **Bizonytalan / Talán** a **Talán** választ rögzíti.
- A **Visszautasítás** a **Nem vesz részt** választ rögzíti.

A résztvevők közvetlenül a Loomióban is válaszolhatnak vagy módosíthatják a válaszukat a **Megyek**, **Talán** és **Nem vesz részt** lehetőségekkel. Ha egy naptáralkalmazás nem küld e-mailes választ, használd a meghívóban található hivatkozást a Loomióban való válaszadáshoz.

A **Nincs válasz** azt jelenti, hogy a Loomio nem kapott részvételi választ az adott személytől. Nem jelzi, hogy megkapta-e vagy elolvasta-e a meghívót. Az e-mail-kézbesítési információk elkülönülnek a részvételtől.

A részvétel három csoportban jelenik meg – **Megyek**, **Talán** és **Nem vesz részt** –, amelyek mindegyike megjeleníti a létszámot és a résztvevők avatarjait; a nevek az egérmutató fölé vitelével vagy fókuszálással tekinthetők meg. Válaszd a **Továbbiak megjelenítése** lehetőséget további avatarok betöltéséhez nagyobb csoportoknál. A **Nincs válasz** külön, alul jelenik meg.

<!-- translation-section: changes -->

## Esemény módosítása vagy lemondása

Az esemény címének, helyszínének, részleteinek vagy ütemezésének szerkesztése frissített naptármeghívókat küld mindenkinek, aki korábban már kapott meghívót, frissítve a bejegyzést a naptáralkalmazásukban. A kezdési vagy befejezési időpont megváltoztatása új részvételi visszaigazolást kér.

Válaszd az **Esemény lemondása** lehetőséget az esemény lemondásához és a naptári lemondások kiküldéséhez, hogy az esemény lemondottként jelenjen meg a meghívottak naptárában. A részvételi válaszadás korai lezárása leállítja a válaszadást, miközben az esemény ütemezve marad.

Ha megváltoztatod az e-mail-címedet a Loomióban, a személyes naptármeghívó-címeid automatikusan megújulnak, így a válaszok továbbra is az aktuális e-mail-címedhez kapcsolódnak.

Az Események a [csoport- és áttekintési naptárakban](/en/user_manual/groups/calendar) is megjelennek. A csoportnaptárra való feliratkozással a résztvevők nyomon követhetik a közelgő eseményeket, de a részvétel visszaigazolásához továbbra is válaszolniuk kell az egyes Eseményekre (a Loomióban vagy a naptármeghívón keresztül).
