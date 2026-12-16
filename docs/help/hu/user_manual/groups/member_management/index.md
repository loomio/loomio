---
title: Tagok kezelése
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
  introduction: cfdb19fa8f0ce30c
  administering-your-group: 3cc7f4ed1a8fdf34
  managing-subgroups: d74177415f64daea
  removing-members: 62c9e91244964af7
  leaving-group: 983d248561fc47b0
  set-title: eb16c8c0d3734fd8
  member-email-addresses: '058cf4b3edaf8ca4'
title_source: 23ac3a7fe9ee72a2
title_generated: e9f1ed3c33a8ce3e
---

<!-- translation-section: introduction -->

# Tagok kezelése

A csoport oldalán található **Tagok** fülön tekintheted meg a taglistát, szűrhetsz és kereshetsz az emberek között, valamint kezelheted a tagsági beállításokat:

- **[Szerepek és jogosultságok](/en/user_manual/groups/settings/permissions):** Rendelj **Admin**, **Moderátor** vagy **Tag** szerepet az adott személy műveleti menüjéből, és hasonlítsd össze, mit tehetnek az egyes szerepek.
- **[Tagok meghívása](/en/user_manual/groups/inviting_people):** Hívj meg új tagokat e-mailben vagy megosztható hivatkozással, küldd el újra a függőben lévő meghívókat, és nézd át a csatlakozási kérelmeket.
- **[Delegált szavazók](/en/user_manual/groups/delegated_voters):** Jelölj meg tagokat delegáltként, hogy szavazói körként meghívhatók legyenek.
- **[Súlyozott szavazás](/en/user_manual/polls/weighted_voting):** A **Szavazati súlyok szerkesztése** lehetőséggel állíts be alapértelmezett szavazati súlyokat a tagoknak.
- **Címek, e-mail-címek és eltávolítás:** Adj meg tagcímeket, keress e-mail-cím alapján, vagy távolíts el embereket a csoportból az alábbi műveletekkel.

![Tagműveletek menüje az Oatmilk Cooperative tagjainak oldalán](member_management.png)

<!-- translation-section: administering-your-group -->

## A csoportod adminisztrálása

Egy Loomio-csoportban három szerep van: **csoportadmin**, **moderátor** és **tag**. A [Szerepek és jogosultságok](/en/user_manual/groups/settings/permissions) oldalon találod az egyes szerepek jogosultságainak teljes összehasonlítását.

A csoport adminjai tagokat adhatnak hozzá és távolíthatnak el, kezelhetik a tagok jogosultságait, módosíthatják a csoport adatvédelmi beállításait, kezelhetik az előfizetéseket, megtekinthetik a tagok e-mail-címeit, és exportálhatják a csoport adatait. A moderátorok szálakat és szavazásokat indíthatnak, valamint moderálhatnak bármilyen szálat vagy hozzászólást a csoportban anélkül, hogy csoportadminisztrátori hozzáférésük lenne.

A csoportot létrehozó személy alapértelmezés szerint csoportadmin lesz. Javasoljuk, hogy legalább két adminja legyen a csoportnak, hogy mindig legyen valaki, aki kezelni tudja. A csoportnak annyi adminja és moderátora lehet, amennyire szükséged van.

Valaki szerepének megváltoztatásához nyisd meg a neve melletti műveleti menüt a **Tagok** fülön, és válaszd a **Tag**, **Moderátor** vagy **Admin** lehetőséget.

![Adminisztrátor jogok megadása művelet egy tag menüjében](member_make_admin.png)

<!-- translation-section: managing-subgroups -->

## Alcsoportok kezelése

A szülőcsoport adminjai csatlakozhatnak annak bármely nem titkos alcsoportjához, majd adminjogokat adhatnak maguknak az alcsoportban.

Válaszd ki a **Kapcsolódj a csoporthoz** lehetőséget az alcsoport oldalán.

![Csatlakozás a csoporthoz gomb az Oatmilk Cooperative egyik zárt alcsoportjában](member_join_subgroup.png)

Miután az alcsoport tagja lettél, nyisd meg a neved melletti műveleti menüt az alcsoport **Tagok** fülén, és válaszd ki az **Admin** lehetőséget.

>[!Note]
>Ez nem vonatkozik a [**Titkos** alcsoportokra](/en/user_manual/groups/subgroups#permissions).

<!-- translation-section: removing-members -->

## Tagok eltávolítása

A csoport adminjai bárkit eltávolíthatnak a csoportból. Azok a moderátorok, akiknek van jogosultságuk tagok meghívására és csatlakozási kérelmek jóváhagyására, szintén eltávolíthatják a sima tagokat és visszavonhatják a függőben lévő meghívókat, de csoportadminokat és moderátorokat csak a csoport adminjai távolíthatnak el.

Ha valakit el szeretnél távolítani, nyisd meg a neve melletti műveleti menüt, és válaszd ki az **Eltávolítás a csoportból** lehetőséget.

![Eltávolítás a csoportból művelet egy tag menüjében](member_remove.png)

Ha valakit eltávolítanak egy csoportból:

- Elveszíti a hozzáférését a csoporthoz és annak alcsoportjaihoz, és nem kap több értesítést a csoporttól.
- A korábbi hozzászólásai és szavazatai megmaradnak.
- A privát szavazások eltűnnek az áttekintéséből és a szavazási listájából. A nyilvános szavazások továbbra is olvashatók, de nem szavazhat, amíg vissza nem hívják. Ha egy lezárt szavazás idején lép ki, nem őrzi meg a szavazati jogát a szavazás újranyitásakor.

Később újra hozzáadhatod az eltávolított tagokat. Az újbóli csatlakozás visszaállítja a hozzáférésüket és az aktív szavazásokban leadott szavazataikat.

<!-- translation-section: leaving-group -->

## Kilépés a csoportból

Ha ki szeretnél lépni egy csoportból, nyisd meg a **Beállítások** lehetőséget a csoport oldalán, és válaszd ki a **Kilépés a csoportból** lehetőséget.

A kilépés ugyanúgy érinti a csoporthoz és az alcsoportokhoz való hozzáférést, mint ha a csoport egyik adminja távolítana el.

![Kilépés a csoportból művelet az Oatmilk Cooperative beállítási oldalán](member_leave_group.png)

<!-- translation-section: set-title -->

## Cím megadása

A tag címe a csoportban betöltött szerepét vagy az általa képviselt szervezetet jelzi. Te vagy a csoport egyik adminja a **Tagok** fülön, a neved melletti műveleti menü **Cím megadása** lehetőségével adhatja meg vagy módosíthatja a címedet.

![Cím megadása művelet egy tag menüjében](member_set_title.png)

A különböző alcsoportokban eltérő címeid lehetnek.

<!-- translation-section: member-email-addresses -->

## A tagok e-mail-címei

Csak a csoport adminjai láthatják a tagok e-mail-címeit.

A csoport és az alcsoportjai összes tagja e-mail-címének áttekintéséhez [exportáld a csoport adatait](/en/user_manual/groups/data_export) CSV-fájlként, majd nyisd meg a fájlt Microsoft Excelben vagy Google Táblázatokban.

A **Tagok** fülön e-mail-cím alapján is kereshetsz tagokat, hogy megtaláld és kezeld az adott személyt.
