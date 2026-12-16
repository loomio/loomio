---
title: Szerepkörök és engedélyek
source_revision: 3bf04f599c3613a82b760ca15304d9e8c4c1506c
source_file: docs/help/en/user_manual/groups/settings/permissions.md
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-17'
sections:
  introduction: a942059340e917db
  group-admin: c00d20577c6c3feb
  moderator: 901bf6ff8725a46a
  member: f238a89b656efd8a
  comparing-roles: 7cec607ff17b2022
  group-permissions: 97aca667443b670b
  changing-roles: 2c61f2fc9dbadbd3
generated:
  introduction: 6c6809c6f29df54b
  group-admin: 5fe46830bae81ced
  moderator: 9c57f3ee4dff805a
  member: 7f44fceb45a4da3d
  comparing-roles: 6820698ee77d67da
  group-permissions: cbfe307117b3a8e8
  changing-roles: 8b28611195ca6351
title_source: 17060310ffb1e91b
title_generated: 033a43de1a548279
---

<!-- translation-section: introduction -->

# Szerepkörök és engedélyek

A csoportokban három tagsági szerepkör létezik: **csoportadmin**, **moderátor** és **tag**. A szerepkörök és az engedélyek együttműködnek, így megoszthatod a facilitálási és moderálási feladatokat anélkül, hogy mindenkinek teljes körű adminisztrátori jogosultságot adnál.

<!-- translation-section: group-admin -->

## Csoportadmin

A csoportadminok teljes körű irányítással rendelkeznek a csoport felett, beleértve a profilját, az adatvédelmi beállításait, az engedélyeket, az előfizetéseket, a tagok szerepköreit, az adminok vagy moderátorok eltávolítását, a tagjegyzékben szereplő e-mail-címeket, a szavazati súlyokat, a chatbotokat, az adatexportálást és a törlést. A csoportadminok emellett minden olyan műveletet elvégezhetnek, amely a moderátorok és a tagok számára elérhető.

Azt javasoljuk, hogy legyen legalább két csoportadmin, így mindig lesz valaki, aki kezelni tudja a csoportot.

<!-- translation-section: moderator -->

## Moderátor

A moderátorok a csoport mindennapi beszélgetéseit és döntéshozatalát segítik. A moderátor **száladmin** jogosultságokkal rendelkezik a csoport minden szálán és szavazásán, és mindig indíthat szálakat, indíthat szavazásokat, küldhet közleményeket, meghívhat vendégeket, létrehozhat címkéket és készíthet sablonokat – akkor is, ha ezek az engedélyek a sima tagok számára ki vannak kapcsolva.

A moderátorok nem módosíthatják a csoport beállításait vagy engedélyeit, nem változtathatják meg mások szerepkörét, nem távolíthatnak el csoportadminokat vagy más moderátorokat, nem láthatják a tagok e-mail-címeit a tagjegyzékben, nem állíthatnak be csoportos szavazati súlyokat, nem kezelhetik a számlázást, és nem exportálhatják vagy törölhetik a csoportot. A szálakban és szavazásokban végzett legtöbb tartalomeltávolítási művelet csak elveti az elemeket, ahelyett hogy véglegesen törölné őket, így a moderálás alacsony kockázatú marad.

Alapértelmezés szerint csak a csoportadminok hívhatnak meg új tagokat, hagyhatnak jóvá csatlakozási kérelmeket és távolíthatnak el tagokat. A csoportadminok az alábbi engedélybeállításokban lehetővé tehetik a moderátoroknak (vagy minden tagnak) a meghívók és csatlakozási kérelmek kezelését; ha a moderátorok rendelkeznek ezzel az engedéllyel, a sima tagokat is eltávolíthatják, és visszavonhatják a függőben lévő meghívókat.

Ha csak azt szeretnéd, hogy valaki egyetlen beszélgetést vagy szavazást kezeljen az egész csoport helyett, tedd **száladminná** azon a szálon csoportmoderátor helyett.

<!-- translation-section: member -->

## Tag

A tagok részt vesznek a beszélgetésekben, a hozzászólásokban és a szavazásokban. Az alábbi engedélybeállítások határozzák meg, hogy mit hozhatnak létre vagy kezelhetnek a tagok – például indíthatnak-e szálakat, indíthatnak-e szavazásokat, szerkeszthetnek-e beszélgetéseket vagy küldhetnek-e közleményeket.

<!-- translation-section: comparing-roles -->

## Szerepkörök összehasonlítása

| Jogosultság | Csoportadmin | Moderátor | Tag |
| --- | --- | --- | --- |
| Csoportbeállítások, adatvédelem, engedélyek, szerepkörök, számlázás, chatbotok, szavazati súlyok kezelése, illetve a csoport exportálása és törlése | Mindig | Nem | Nem |
| Csoportadminok vagy moderátorok eltávolítása | Mindig | Nem | Nem |
| Sima tagok eltávolítása és függőben lévő meghívók visszavonása | Mindig | Ha meghívhat tagokat | Csak saját meghívók |
| Tagok meghívása és csatlakozási kérelmek jóváhagyása | Mindig | Alább beállítható | Alább beállítható |
| Bármely szál, hozzászólás vagy szavazás moderálása a csoportban (mindenhol száladmin) | Mindig | Mindig | Csak saját szálak |
| Szálak és szavazások indítása, közlemények küldése, vendégek hozzáadása, címkék és sablonok létrehozása | Mindig | Mindig | Alább beállítható |
| Olvasás, hozzászólás és szavazás a csoport szálaiban és szavazásaiban | Igen | Igen | Igen |

<!-- translation-section: group-permissions -->

## Csoportengedélyek

A csoport oldalán nyisd meg a **Beállítások** menüt, és válaszd az **Engedélyek** lehetőséget annak szabályozásához, hogy ki hívhat meg tagokat, mit tehetnek a sima tagok, valamint (nem titkos csoportok esetén) hogy a csoporton kívüli személyek indíthatnak-e beszélgetéseket.

![A csoport engedélybeállításai](group_group_settings_permissions.png)

A **Ki hívhat meg tagokat és hagyhat jóvá kérelmeket** beállítással választhatod ki, hogy a meghívókat és a csatlakozási kérelmeket **Minden tag**, **Moderátorok és csoportadminok**, vagy **Csak csoportadminok** kezelhessék. Ha a moderátorok meghívhatnak tagokat, akkor a sima tagokat is eltávolíthatják, és visszavonhatják a függőben lévő meghívókat (csoportadminokat vagy moderátorokat csak csoportadminok távolíthatnak el).

A többi engedéllyel szabályozhatod, hogy a sima tagok:

- Meghívhatnak-e vendégeket
- Küldhetnek-e közleményeket
- Létrehozhatnak-e alcsoportokat
- Indíthatnak és kezelhetnek-e beszélgetéseket
- Létrehozhatnak és kezelhetnek-e címkéket
- Szerkeszthetnek vagy törölhetnek-e hozzászólásokat, ahol a beállítás ezt megengedi
- Indíthatnak-e javaslatokat és szavazásokat
- Létrehozhatnak-e beszélgetés- és szavazássablonokat

A nem titkos csoportokban a csoportadminok azt is engedélyezhetik, hogy a csoporton kívüli személyek beszélgetéseket indítsanak. Aki csoporton kívüli személyként beszélgetést indít, az adott szál vendégévé válik, de nem válik a csoport tagjává, és nem kap hozzáférést más privát beszélgetésekhez.

Az **Az adminisztrátorok szerkeszthetik a tagok megjegyzéseit** beállítás lehetővé teszi, hogy a csoportadminok szerkesszék a tagok által írt tartalmakat. Csak akkor kapcsold be, ha a csoportod megállapodott abban, hogy a csoportadminok módosíthatják a tagok hozzászólásait.

<!-- translation-section: changing-roles -->

## Egy tag szerepkörének módosítása

Valaki szerepkörének módosításához nyisd meg a **Tagok** lapot a csoport oldalán, nyisd meg a neve melletti műveletek menüt, majd a **Szerepkör** alatt válaszd az **Admin**, **Moderátor** vagy **Tag** lehetőséget.

A csoportadminok és a moderátorok a saját műveletek menüjüket is megnyithatják, hogy alacsonyabb szerepkörbe lépjenek vissza. Egy nem titkos alcsoportban a szülőcsoport adminja, aki csatlakozik az alcsoporthoz, megnyithatja a saját műveletek menüjét, és kiválaszthatja az **Admin** lehetőséget, hogy alcsoport-adminná váljon.
