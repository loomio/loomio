---
title: Szavazási sablonok
source_revision: 71806cdae01715d0b92e9b60aa406876cea145fc
source_file: docs/help/en/user_manual/polls/poll_templates/index.md
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-21'
sections:
  introduction: c2a55b2c0f589e31
  who-can-manage-templates: 2f0ab3bdaf9d093a
  create-a-poll-template: 0fafc6275b6c9153
  template-title-subtitle-and-help: 5a3f6c78e32fb066
  voting-method: ebecce52dbc94749
  example-title-details-and-tags: 0f0d84a8b9b6ecb2
  response-options: 23c2535aeeb6fe69
  duration-and-settings: 97c3efd93eddffa0
  manage-the-template-list: 6cf67eb9842fc1b3
  save-a-poll-as-a-template: f7ef585046189deb
  start-a-new-template: 2befd7a648b200f3
  configure-the-template: 3c475f5b34fb061d
  edit-a-default-template: 1b5ee9581264bcc9
generated:
  introduction: ae58044b65eb547e
  who-can-manage-templates: 224feac4774869e0
  create-a-poll-template: 40e0eddc7f902d7c
  template-title-subtitle-and-help: 6513075b3eba60ff
  voting-method: 05dae96b9092b566
  example-title-details-and-tags: c40bcf44faa3517c
  response-options: 8bdf544974547d79
  duration-and-settings: 571453b5a6955245
  manage-the-template-list: adf11b272d172003
  save-a-poll-as-a-template: 3e9a9846193ef885
  start-a-new-template: 96f489891aa67208
  configure-the-template: 279e776f37c1cfe1
  edit-a-default-template: b7377dc84451789b
title_source: 114cca246e357304
title_generated: bf81c7a2bbcc8a9b
---

<!-- translation-section: introduction -->

# Szavazási sablonok

A szavazási sablonok újra felhasználható kiindulópontok, amelyek a **Szavazás indítása** vagy az **Új szavazás** kiválasztásakor jelennek meg. A sablon egy szavazási módot kapcsol össze előre megadott útmutatással, válaszlehetőségekkel és beállításokkal.

Ezen az oldalon beállíthatod, hogy mely sablonok legyenek elérhetők egy csoport számára, vagy létrehozhatsz egyet a saját folyamatodhoz. Egy adott szavazáshoz a [Javaslatok](../proposals/) vagy a [Szavazások](../proposal_types/) oldalon találsz segítséget a sablon kiválasztásához. Egy teljes döntési folyamat támogatásához lásd a [Döntéshozatal](/guides/making-decisions/) oldalt.

Szavazás indításakor válassz egy sablont a **Javaslatok** vagy a **Szavazások** szakaszból.

A sablon kitölti a bevezetőt, a mintatartalmat, a lehetőségeket és a beállításokat. A szavazás indítása előtt tekintsd át és igazítsd ezeket az adott döntéshez. Az új szavazás szerkesztése nem módosítja a sablont.

<!-- translation-section: create-a-poll-template -->

## Szavazási sablon létrehozása

<!-- translation-section: save-a-poll-as-a-template -->

### Mentés sablonként

Egy meglévő javaslat vagy szavazás újrafelhasználásához nyisd meg a műveleti menüjét, és válaszd a **Mentés sablonként** lehetőséget.

A szavazás dátumai, a szavazók, a szavazatok, az eredmények és a szavazás következtetése nem kerülnek bele a sablonba.

<!-- translation-section: start-a-new-template -->

### Új sablon indítása

Nyisd meg a sablonlistát, és válaszd az **Új sablon** lehetőséget. Indulj ki egy példából vagy egy üres sablonból, majd válaszd ki a csoportot, amely használni fogja.

![A szavazási sablonok listája a kiemelt Új sablon gombbal](proposal_template_setting.png)

<!-- translation-section: edit-a-default-template -->

### Alapértelmezett sablon szerkesztése

Egy alapértelmezett sablon, például a **Beleegyezés** átalakításához nyisd meg a műveleti menüjét, és válaszd ki a **Sablon szerkesztése** lehetőséget. Ez a lehetőség a csoportadminok számára érhető el. Mentéskor egyéni sablon jön létre a csoportod számára, az alapértelmezett változat pedig rejtetté válik a csoport sablonlistájában.

<!-- translation-section: configure-the-template -->

## A sablon beállításai

Adj a sablonnak olyan nevet és alcímet, amelyek leírják, mikor érdemes használni. Módosítsd a többi mezőt is, hogy a sablon készen álljon az újrafelhasználásra, majd válaszd a **Sablon mentése** lehetőséget. A sablon ezután megjelenik, amikor valaki új javaslatot vagy szavazást indít.

![A Regatta finanszírozási indítvány szavazási sablonjának űrlapja a címmel, alcímmel, súgószöveggel és szavazási móddal](poll_template_new.png)

Önálló szavazásoknál a **Csak adminok adhatnak hozzá mellékletet** beállítás csak a száladminok és a csoportadminok számára engedélyezi új fájlok és szövegbe ágyazott képek hozzáadását, a szavazatok indoklásában és a válaszokban is. A meglévő szálon belüli szavazások az adott szál mellékletekre vonatkozó beállítását követik. A sablon módosítása csak a később indított szavazásokra van hatással.

<!-- translation-section: template-title-subtitle-and-help -->

### A sablon címe, alcíme és súgója

A címmel és az alcímmel magyarázd el, mikor érdemes a sablont választani. A folyamatra vonatkozó útmutatást, a döntési szabályokat és a segédanyagokra mutató hivatkozásokat a **Sablon súgó** mezőben add meg.

<!-- translation-section: voting-method -->

### Szavazási mód

Válaszd ki, mit kell kifejezniük a résztvevőknek, és hogyan kell kiszámítani az eredményt:

- **Javaslat**: válaszolj egy állításra a meghatározott álláspontok egyikével;
- **Feleletválasztós**: válassz ki egy vagy több lehetőséget;
- **Időpontszavazás**: jelezd, mikor érsz rá;
- **Esemény visszajelzés**: ütemezz be egy eseményt, és erősítsd meg, kik vesznek részt;
- **Pontszavazás**: oszd el a rendelkezésre álló korlátozott számú pontot;
- **Értékelő szavazás**: értékelj minden lehetőséget egy skálán;
- **Rangsorolás**: rendezd a lehetőségeket a preferenciáid sorrendjébe; és
- **Választás**: rangsorold a jelölteket egy átruházható szavazatos (STV) választáson.

A szavazási mód megváltoztatása módosítja a sablonban elérhető mezőket és az eredmény kiszámítását.

<!-- translation-section: example-title-details-and-tags -->

### Mintacím, részletek és címkék

Használj segítő kérdéseket vagy útmutatást a mintacímhez és a részletekhez, ha minden szavazáshoz más tartalomra van szükség. Csak akkor adj meg alapértelmezett kategóriacímkéket, ha azok a sablon minden használatakor érvényesek.

<!-- translation-section: response-options -->

### Válaszlehetőségek

Az olyan szavazási módoknál, mint a Javaslat és a Feleletválasztós, beállíthatod a válaszlehetőségeket. Válaszd ki a lehetőség melletti ceruza ikont az alábbiak szerkesztéséhez:

- **Opció neve**: a válasz rövid megnevezése;
- **Ikon**: a válasz vizuális jelölése;
- **Jelentése**: mit fejez ki a lehetőség kiválasztása; és
- **Indoklás kérése**: a kérdés, amely akkor jelenik meg, amikor valaki megindokolja a szavazatát.

Úgy határozd meg a lehetőségeket, hogy a résztvevők találgatás nélkül meg tudják különböztetni őket. A jelentésük feleljen meg a csoportod által ténylegesen használt döntési szabályoknak.

<!-- translation-section: duration-and-settings -->

### Időtartam és beállítások

Állíts be olyan alapértelmezett időtartamot, amely a sablon legtöbb használatához megfelelő. A szerző az egyes szavazásoknál módosíthatja a lezárás időpontját.

A **Ki szavazhat?** beállítással választhatod ki, melyik célcsoport legyen előre kiválasztva a 2. lépésben (**Szavazók**), amikor valaki ebből a sablonból indít szavazást: **Mindenki a csoportban**, **Küldöttek** vagy **Csak a kiválasztottak**. Lásd: [Szavazók kezelése](../manage_voters/).

Más alapbeállítások az eredmények láthatóságát, a névtelen szavazást, a [súlyozott szavazást](../weighted_voting/), a szavazatok indoklásának követelményeit, az emlékeztetőket, a [határozatképességet](../quorum/), a [szavazatarányi követelményeket](../vote_share_requirements/) és az adott szavazási mód működését szabályozzák. A részletekről a [Javaslatok és szavazások beállításai](../settings/) oldalon olvashatsz.

<!-- translation-section: manage-the-template-list -->

## A sablonok kezelése

A sablon melletti műveleti menüben a következőket teheted:

- **Szerkesztés**: módosíthatod az újra felhasználható tartalmát és alapbeállításait;
- **Mozgat**: másik helyre teheted a listában;
- **Elrejt**: elrejtheted a szavazást indító emberek elől; vagy
- **Törlés**: törölheted azt az egyéni sablont, amelyre már nincs szükség.

![A csoport sablonlistája a Regatta finanszírozási indítvány sablon megnyitott műveleti menüjével](template_manage.png)

Válaszd a **Rejtett sablonok megjelenítése** lehetőséget az elrejtett sablonok áttekintéséhez vagy visszaállításához. A csoportod alapértelmezett sablonjait elrejtheted vagy a csoporthoz igazíthatod, de nem törölheted őket.

A sablon módosítása nem változtatja meg a belőle már elindított javaslatokat vagy szavazásokat.

<!-- translation-section: who-can-manage-templates -->

### Ki kezelheti a sablonokat

A csoportadminok a csoportjuk összes szavazási sablonját létrehozhatják és kezelhetik. A **Csoport beállítások** → **Engedélyek** alatt bekapcsolhatják az **A tagok sablonokat hozhatnak létre** beállítást. Ha ez be van kapcsolva, a tagok sablonokat hozhatnak létre, és kezelhetik a saját maguk által létrehozott sablonokat.
