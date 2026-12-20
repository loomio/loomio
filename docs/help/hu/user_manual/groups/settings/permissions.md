---
title: Szerepkörök és engedélyek
source_revision: d93e440de695331315771f8508cf917397c142e9
source_file: docs/help/en/user_manual/groups/settings/permissions.md
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-19'
sections:
  introduction: 9b0d2d0cf0c8f5c8
  group-admin: a688a5dd6895966c
  moderator: 36f6712ddfc5efa9
  member: 173368788bd3c9b5
  comparing-roles: 3a01dbceb05dc358
  group-permissions: 5eacb8eb702f10d8
  changing-roles: a1fff77354081569
generated:
  introduction: 547493ef0da3f1a9
  group-admin: 047a08f45bc7934c
  moderator: 39609150887fc6e8
  member: b3377a9ea7651ca9
  comparing-roles: 94d199403dd319e7
  group-permissions: cf47b5de4ad38a95
  changing-roles: 52a5d60c68a5c794
title_source: 17060310ffb1e91b
title_generated: 033a43de1a548279
---

<!-- translation-section: introduction -->

# Szerepkörök és engedélyek

A csoportokban három szerepkör létezik: **admin**, **moderátor** és **tag**.

<!-- translation-section: group-admin -->

## Admin

Az adminok teljes körű irányítással rendelkeznek a csoport felett: beállítások, adatvédelem, engedélyek, szerepkörök, előfizetések, a tagjegyzékben szereplő e-mail-címek, szavazati súlyok, chatbotok, adatexportálás és törlés.

Azt javasoljuk, hogy legyen legalább két admin, így mindig lesz valaki, aki kezelni tudja a csoportot.

<!-- translation-section: moderator -->

## Moderátor

A moderátorok mindig indíthatnak szálakat és szavazásokat, küldhetnek közleményeket, meghívhatnak vendégeket, létrehozhatnak címkéket és sablonokat, valamint szerkeszthetnek, áthelyezhetnek, kitűzhetnek, lezárhatnak vagy eltávolíthatnak bármilyen szálat, hozzászólást vagy szavazást a csoportban – akkor is, ha ezek az engedélyek a tagok számára ki vannak kapcsolva.

A moderátorok nem szerkeszthetik a csoport beállításait, nem láthatják a tagok e-mail-címeit, nem állíthatnak be szavazati súlyokat, nem kezelhetik a számlázást, nem exportálhatják vagy törölhetik a csoportot, és nem tehetnek másokat adminná vagy moderátorrá.

Az alábbi **Engedélyek** részben az adminok azt is engedélyezhetik a moderátoroknak, hogy embereket hívjanak meg, bírálják el a csatlakozási kérelmeket és távolítsanak el tagokat. Adminokat vagy más moderátorokat csak az adminok távolíthatnak el.

<!-- translation-section: member -->

## Tag

A tagok olvasnak, hozzászólnak és szavaznak a csoport szálaiban és szavazásaiban. Az alábbi engedélybeállításokkal szabályozhatod, hogy a tagok mit hozhatnak létre vagy kezelhetnek.

<!-- translation-section: comparing-roles -->

## Szerepkörök összehasonlítása

| Jogosultság | Admin | Moderátor | Tag |
| --- | --- | --- | --- |
| Csoportbeállítások, szerepkörök, számlázás, szavazati súlyok, chatbotok szerkesztése, illetve a csoport exportálása és törlése | Mindig | Nem | Nem |
| Adminok vagy moderátorok eltávolítása | Mindig | Nem | Nem |
| Tagok eltávolítása és függőben lévő meghívók visszavonása | Mindig | Ha meghívhat tagokat | Csak saját meghívók |
| Tagok meghívása és csatlakozási kérelmek jóváhagyása | Mindig | Alább beállítható | Alább beállítható |
| Bármely szál, hozzászólás vagy szavazás szerkesztése, áthelyezése, kitűzése, lezárása vagy eltávolítása | Mindig | Mindig | Csak saját szálak |
| Szálak és szavazások indítása, közlemények küldése, vendégek meghívása, címkék és sablonok létrehozása | Mindig | Mindig | Alább beállítható |
| Olvasás, hozzászólás és szavazás a csoport szálaiban és szavazásaiban | Igen | Igen | Igen |

<!-- translation-section: group-permissions -->

## Csoportengedélyek

A csoport oldalán nyisd meg a **Beállítások** menüt, és válaszd az **Engedélyek** lehetőséget annak szabályozásához, hogy ki hívhat meg tagokat, mit tehetnek a tagok, valamint (nem titkos csoportok esetén) hogy a csoporton kívüli személyek indíthatnak-e beszélgetéseket.

![A csoport engedélybeállításai](group_group_settings_permissions.png)

A **Ki hívhat meg tagokat és hagyhat jóvá kérelmeket** beállítással választhatod ki, hogy a meghívókat és a csatlakozási kérelmeket **Minden tag**, **Moderátorok és csoportadminok**, vagy **Csak csoportadminok** kezelhessék. Ha a moderátorok meghívhatnak tagokat, akkor a tagokat is eltávolíthatják, és visszavonhatják a függőben lévő meghívókat (adminokat vagy moderátorokat csak adminok távolíthatnak el).

A többi engedéllyel szabályozhatod, hogy a tagok:

- Meghívhatnak-e vendégeket
- Értesíthetnek-e mindenkit a csoportban egy szálról vagy a csoport `@mentioning` útján történő említésével (a szavazások indítói mindig meghívhatják és értesíthetik a szavazókat az általuk indított szavazásokon)
- Létrehozhatnak-e alcsoportokat
- Indíthatnak és kezelhetnek-e beszélgetéseket
- Létrehozhatnak-e és kezelhetnek-e címkéket
- Szerkeszthetnek vagy törölhetnek-e hozzászólásokat, ahol a beállítás ezt megengedi
- Indíthatnak-e javaslatokat és szavazásokat
- Létrehozhatnak-e beszélgetés- és szavazássablonokat

A nem titkos csoportokban az adminok azt is engedélyezhetik, hogy a csoporton kívüli személyek beszélgetéseket indítsanak. Aki csoporton kívüli személyként beszélgetést indít, az adott szál vendégévé válik, de nem válik a csoport tagjává, és nem kap hozzáférést más privát beszélgetésekhez.

Az **Az adminisztrátorok szerkeszthetik a tagok megjegyzéseit** beállítás lehetővé teszi, hogy az adminok szerkesszék a tagok által írt tartalmakat. Csak akkor kapcsold be, ha a csoportod megállapodott abban, hogy az adminok módosíthatják a tagok hozzászólásait.

<!-- translation-section: changing-roles -->

## Egy tag szerepkörének módosítása

Valaki szerepkörének módosításához nyisd meg a **Tagok** lapot a csoport oldalán, jelölj ki egy vagy több tagot a profilképükre kattintva, majd válaszd a **Szerepkör → Admin**, **Moderátor** vagy **Tag** lehetőséget. Egy csoportnak legalább egy adminnal kell rendelkeznie.

Az adminok és a moderátorok a saját profilképüket is kijelölhetik, és megnyithatják a **Szerepkör** menüt, hogy alacsonyabb szerepkörbe lépjenek vissza. Egy nem titkos alcsoportban a szülőcsoport adminja, aki csatlakozik az alcsoporthoz, kijelölheti a saját profilképét, és a **Szerepkör → Admin** lehetőséget választva alcsoport-adminná válhat.
