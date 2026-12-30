---
title: Szavazási sablonok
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
  introduction: adf10b62c8422810
  who-can-manage-templates: 451a2588c74b8bfc
  create-a-poll-template: 40e0eddc7f902d7c
  template-title-subtitle-and-help: d1ececbd2ed1cbb9
  voting-method: ba84fff86a37f4ff
  example-title-details-and-tags: 687a0f0a648744d6
  response-options: f07528dbf9b6073c
  duration-and-settings: 39bc414bd2aa612f
  manage-the-template-list: ced21e37a8fe0041
  save-a-poll-as-a-template: eafcef214156c851
  start-a-new-template: b60fdb5bf7269398
  configure-the-template: 77138c12d64a4801
  edit-a-default-template: d30befbf37a0a5f9
title_source: 114cca246e357304
title_generated: bf81c7a2bbcc8a9b
---

<!-- translation-section: introduction -->

# Szavazási sablonok

Minden Loomio-szavazás ugyanazt a folyamatot követi: a szavazók meghívása, emlékeztetők küldése, szavazatok és indoklások gyűjtése, lezárás, majd a következtetés megosztása. A **szavazási sablon** egy ismétlődő döntés minden beállítását egy újra felhasználható kiindulópontba foglalja: a szavazási módot, a cím helyőrzőjét, az útmutató részleteit, a válaszlehetőségeket, az időtartamot, az emlékeztetőket, a szavazói kört, a határozatképességet és az elfogadási küszöböket.

Amikor valaki a **Szavazás indítása** vagy az **Új szavazás** lehetőséget választja, a csoportod aktív sablonjait látja. Az új csoportok három alapértelmezett sablonnal indulnak – **Javaslat**, **Feleletválasztós** és **Időpontszavazás** –, hogy a kezdés egyszerű maradjon. Egy sablon kiválasztása betölti annak mentett útmutatását, lehetőségeit és beállításait, amelyeket az adott szavazáshoz módosíthatsz anélkül, hogy magát a sablont megváltoztatnád.

Ezen az oldalon sablonként mentheted a csoportod saját döntési folyamatait, további módokat adhatsz hozzá a **Szavazási sablongaléria** kínálatából, vagy rendszerezheted a csoportod sablonlistáját. Ha előbb összehasonlítanád a szavazási módokat, lásd a [Javaslatok és szavazások](/en/user_manual/polls/intro_to_decisions) oldalt.

<!-- translation-section: create-a-poll-template -->

## Szavazási sablon létrehozása

<!-- translation-section: save-a-poll-as-a-template -->

### Valódi szavazás mentése sablonként

A csoportod számára a legegyszerűbben egy jól működő, valódi döntésből hozhatsz létre sablonokat. Indulj ki egy alapértelmezett sablonból, például a **Javaslat** sablonból, igazítsd a részleteket, a válaszlehetőségeket, az időtartamot, a határozatképességet vagy az emlékeztetőket egy valódi szavazáshoz, és futtasd le a csoportoddal.

Miután a szavazás lezárul, és megosztasz egy következtetést, a **Mentés sablonként** gomb közvetlenül a szavazás műveletsávján jelenik meg (azoknál a szavazásoknál, amelyek még nem egyedi sablonból készültek). Bármelyik szavazás műveleti menüjéből (`...`) is bármikor kiválaszthatod a **Mentés sablonként** lehetőséget.

A szavazásból történő mentés átmásolja annak újra felhasználható beállításait és lehetőségeit, a szavazás futási ideje alapján kiszámítja az alapértelmezett időtartamot, a szavazás címét pedig áthelyezi a **Cím helyőrzője** mezőbe, hogy véletlenül se vigyél át egy egyszeri címet a későbbi szavazásokba. A szavazás dátumai, a szavazók, a szavazatok, az eredmények és a következtetés nem kerülnek mentésre. Adj a sablonnak újra felhasználható nevet, általánosítsd a konkrét döntésre jellemző részleteket, majd válaszd a **Sablon mentése** lehetőséget.

<!-- translation-section: start-a-new-template -->

### Böngészés a Szavazási sablongalériában vagy kezdés elölről

A **Szavazási sablongaléria** megnyitásához válaszd a **További sablonok böngészése** lehetőséget a csoportod sablonjai alatt. A galériából a következőket teheted:

- kattints bármelyik válogatott **Javaslat** sablonra (**Javaslat**, **Hangulatfelmérés**, **Beleegyezés**, **Konszenzus** vagy **Többség**) vagy **Szavazás** módra (**Feleletválasztós**, **Időpontszavazás**, **Rangsorolás**, **Értékelő szavazás**, **Pontszavazás**, **Választás** vagy **Esemény visszajelzés**), hogy azonnal elindíts egy egyszeri szavazást;
- válaszd a **Hozzáadás a csoporthoz** lehetőséget bármelyik galériasablon mellett, ha át szeretnéd tekinteni, testre szeretnéd szabni, majd másolatként elmenteni a csoportod sablonlistájába;
- válaszd az **Új sablon** lehetőséget a galéria tetején, ha a nulláról szeretnél egyedi sablont építeni; vagy
- válaszd a **JSON importálása** lehetőséget a galéria alján, ha egy másik csoportból exportált sablont szeretnél importálni.

![A szavazási sablonok listája a kiemelt Új sablon gombbal](proposal_template_setting.png)

<!-- translation-section: edit-a-default-template -->

### Alapértelmezett sablon szerkesztése

Ha a csoportod egyik alapértelmezett sablonját szeretnéd átalakítani (például határozatképességi szabályt adnál hozzá, vagy módosítanád a **Javaslat** alapértelmezett időtartamát), nyisd meg a műveleti menüjét (`...`), és válaszd a **Sablon szerkesztése** lehetőséget. Mentéskor egyedi sablon jön létre a csoportod számára, amely felváltja az alapértelmezett változatot a csoport listájában.

<!-- translation-section: configure-the-template -->

## A sablon beállításai

Adj a sablonnak olyan nevet és alcímet, amelyekből egyértelmű, mikor érdemes választani. Módosítsd a többi mezőt is úgy, hogy a sablon tükrözze, hogyan hozza meg a csoportod az adott típusú döntést, majd válaszd a **Sablon mentése** lehetőséget.

![A Regatta finanszírozási indítvány szavazási sablonjának űrlapja a címmel, alcímmel, súgószöveggel és szavazási móddal](poll_template_new.png)

Önálló szavazásoknál a **Csak adminok adhatnak hozzá mellékletet** beállítás csak a csoportadminok, a moderátorok és a száladminok számára engedélyezi új fájlok és szövegbe ágyazott képek hozzáadását (a válaszokban és a hozzászólásokban is). A meglévő szálon belüli szavazások az adott szál mellékletekre vonatkozó beállítását követik. A sablon módosítása csak a később indított szavazásokra van hatással.

<!-- translation-section: template-title-subtitle-and-help -->

### A sablon címe, alcíme és súgója

A sablon nevével és alcímével magyarázd el, mikor érdemes ezt a sablont választani a **Szavazás indítása** menüből. A folyamatra vonatkozó útmutatást, a döntési szabályokat és a csoport szabályzataira mutató hivatkozásokat a **Sablon súgó** mezőbe írd – ez a szavazási űrlap tetején jelenik meg, amikor valaki használja a sablont.

<!-- translation-section: voting-method -->

### Szavazási mód

Válaszd ki, hogyan válaszolnak a résztvevők, és hogyan számítja ki a Loomio az eredményt:

- [Javaslat](/en/user_manual/polls/proposals): reagálj egy állításra vagy cselekvési tervre meghatározott álláspontok használatával;
- [Feleletválasztós](/en/user_manual/polls/choose): válassz ki egy vagy több lehetőséget egy listából;
- [Időpontszavazás](/en/user_manual/polls/meeting_polls): jelezd, mely időpontokban érsz rá;
- [Rangsorolás](/en/user_manual/polls/rank): rendezd a lehetőségeket a preferenciáid sorrendjébe;
- [Értékelő szavazás](/en/user_manual/polls/score): értékeld az összes lehetőséget egy számskálán;
- [Pontszavazás](/en/user_manual/polls/allocate): ossz el egy korlátozott pontkeretet;
- [Választás](/en/user_manual/polls/stv): rangsorold a jelölteket egy átruházható szavazatos (STV) választáson; és
- [Esemény visszajelzés](/en/user_manual/polls/events): ütemezz be egy eseményt, és erősítsd meg, kik vesznek részt.

A szavazási mód megváltoztatása frissíti a sablonban elérhető mezőket és eredményszabályokat.

<!-- translation-section: example-title-details-and-tags -->

### Alapértelmezett cím, cím helyőrzője, részletek és címkék

Hagyd üresen az **Alapértelmezett cím** mezőt, és használd a **Cím helyőrzője** mezőt példaként, ha minden szavazáshoz más címre van szükség. A **Részletek** mezőt használd ismétlődő kérdésekhez vagy alcímekhez (például háttér, döntés és hatás), amelyek segítenek a szerzőknek világos javaslatokat írni. Csak akkor adj meg alapértelmezett kategóriacímkéket, ha azok a sablon minden használatakor érvényesek.

<!-- translation-section: response-options -->

### Válaszlehetőségek

Az olyan szavazási módoknál, mint a Javaslat és a Feleletválasztós, előre beállított válaszlehetőségeket adhatsz meg. Válaszd ki a lehetőség melletti ceruza ikont az alábbiak szerkesztéséhez:

- **Opció neve**: a válasz rövid megnevezése;
- **Ikon**: a válasz vizuális jelölése;
- **Jelentése**: mit fejez ki a lehetőség kiválasztása;
- **Indoklás kérése**: a kérdés, amely akkor jelenik meg, amikor valaki megindokolja a szavazatát; és
- **Eredményszabályok**: opcionális [szavazatarányi követelmények](/en/user_manual/polls/vote_share_requirements) vagy a **Kizárás a leadott szavazatokból** beállítás (a **Tartózkodik** lehetőségnél használatos, hogy a tartózkodások beleszámítsanak a határozatképességbe a szavazatarány felhígítása nélkül).

Úgy határozd meg a lehetőségeket, hogy a résztvevők találgatás nélkül meg tudják különböztetni őket, és igazítsd a megfogalmazást a csoportod által ténylegesen használt döntési szabályokhoz.

<!-- translation-section: duration-and-settings -->

### Időtartam és beállítások

Állíts be olyan alapértelmezett időtartamot, amely a sablon legtöbb használatához megfelelő. A szerzők az egyes szavazásoknál továbbra is módosíthatják a lezárás időpontját.

A **Ki szavazhat?** beállítással választhatod ki, melyik célcsoport legyen előre kiválasztva a 2. lépésben (**Szavazók**), amikor valaki ebből a sablonból indít szavazást: **Mindenki a csoportban**, **Küldöttek** vagy **Csak a kiválasztottak**. Lásd: [Szavazók kezelése](/en/user_manual/polls/manage_voters).

Más alapbeállítások az eredmények láthatóságát, a [névtelen szavazást](/en/user_manual/polls/anonymous_voting), a [súlyozott szavazást](/en/user_manual/polls/weighted_voting), a szavazatok indoklásának követelményeit, az emlékeztetőket, a [határozatképességet](/en/user_manual/polls/quorum), a [szavazatarányi követelményeket](/en/user_manual/polls/vote_share_requirements) és az adott szavazási mód működését szabályozzák. A részletekről a [Javaslatok és szavazások beállításai](/en/user_manual/polls/settings) oldalon olvashatsz.

<!-- translation-section: manage-the-template-list -->

## A sablonok kezelése

A **Szavazás indítása** vagy az **Új szavazás** menüben nyisd meg egy sablon melletti műveleti menüt (`...`), ahol a következőket teheted:

- **Sablon szerkesztése**: frissítheted a sablon újra felhasználható tartalmát és alapbeállításait;
- **Készíteni egy másolatot**: létrehozhatsz egy egyedi sablonváltozatot egy hasonló folyamathoz;
- **JSON exportálása**: biztonsági mentést készíthetsz a sablonról, vagy megoszthatod egy másik csoporttal;
- **Átrendezés**: húzással abba a sorrendbe rendezheted a sablonokat, ahogyan a csoportod a leggyakrabban használja őket; vagy
- **Eltávolítás**: leveheted a sablont a csoportod sablonlistájáról.

![A csoport sablonlistája a Regatta finanszírozási indítvány sablon megnyitott műveleti menüjével](template_manage.png)

A sablon eltávolítása áttekinthetően tartja a csoportod **Szavazás indítása** listáját anélkül, hogy elveszítenéd a munkádat:

- Az eltávolított beépített sablonok továbbra is elérhetők a **Szavazási sablongaléria** **Javaslatok** vagy **Szavazások** szakaszában, ha később újra hozzá szeretnéd adni őket.
- Az eltávolított egyedi sablonok a **Szavazási sablongaléria** **Egyedi sablonok** szakaszában maradnak, ahol a **Hozzáadás a csoporthoz** gombbal visszaállíthatod őket, vagy a törlés ikonnal véglegesen törölheted őket.

Egy sablon szerkesztése, eltávolítása vagy törlése soha nem módosítja a belőle már elindított javaslatokat vagy szavazásokat.

<!-- translation-section: who-can-manage-templates -->

### Ki kezelheti a sablonokat

A csoportadminok és a moderátorok létrehozhatnak és kezelhetnek szavazási sablonokat a csoportjukban, míg az alapértelmezett sablonok láthatóságát és sorrendjét a csoportadminok kezelik. A csoportadminok a **Csoport beállítások** → **Engedélyek** alatt bekapcsolhatják az [A tagok sablonokat hozhatnak létre](/en/user_manual/groups/settings/permissions#members-can-create-templates) beállítást is, így a tagok sablonokat hozhatnak létre, és kezelhetik a saját maguk által létrehozott sablonokat.
