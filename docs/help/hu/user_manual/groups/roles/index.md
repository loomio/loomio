---
sections:
  introduction: b6d629c0efab9558
  group-admin: 0b970a093d95bb70
  moderator: a09bae09a70e439a
  member: 174ae139773e17fb
  thread-admin: 42e588cfeaf9772b
  guest: b8651460ac9a5dc3
  comparing-roles: 39d7af57bcb956a7
  changing-roles: 312b5c692e5bf121
generated:
  introduction: cf0d9bab42e315d5
  group-admin: 7f872975d87bbce9
  moderator: fe2dcc2159721e4e
  member: c73c1f989f4507b1
  thread-admin: ece7da33ef560970
  guest: ec4dd6e19d7f6f13
  comparing-roles: 28c824c474f78911
  changing-roles: 5dbd3267c02ee426
title: Szerepkörök
title_source: c25337055464f8d3
title_generated: e844f0c0aee8e1fd
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-30'
source_revision: 5afc0e1e6af2d772c11f3fd94efc0a183d7c61af
source_file: docs/help/en/user_manual/groups/roles/index.md
---

<!-- translation-section: introduction -->

# Csoportszerepkörök

A csoportokban három tagsági szerepkör létezik: **csoportadmin**, **moderátor** és **tag**. Az egyes beszélgetésekben és szavazásokban részt vehetnek **száladminok** (akik egyetlen szálat kezelnek) és **vendégek** (egy adott szálba vagy szavazásba meghívott, nem csoporttag személyek) is. A szerepkörök lehetővé teszik, hogy megoszd a facilitálási és moderálási feladatokat anélkül, hogy mindenkinek teljes körű adminisztrációs hozzáférést adnál a csoporthoz.

A szerepkörök mellett használd a [Csoportjogosultságok](/en/user_manual/groups/settings/permissions) beállításait annak meghatározásához, hogy a sima tagok mit tehetnek meg, és hogy a moderátorok kezelhetik-e a tagságot.

<!-- translation-section: group-admin -->

## Csoportadmin

A csoportadminok teljes körű hozzáféréssel rendelkeznek a csoport felett: kezelhetik a profilt, az adatvédelmi beállításokat, a jogosultságokat, a funkciókat, az előfizetéseket, a szerepköröket, a tagok eltávolítását, a taglista e-mail-címeit, a szavazati súlyokat, a meghatalmazott szavazókat, az alcsoportokat, a csevegőintegrációkat, az adatexportálást és a csoport törlését. A szülőcsoport adminjai kezelik a szervezet kategóriacímkéit is.

A csoportadminok a csoport minden szálában és szavazásában rendelkeznek az összes moderátori és száladmin-jogosultsággal is. Javasoljuk, hogy legalább két csoportadmin legyen, így mindig van valaki, aki tudja kezelni a csoportot.

<!-- translation-section: moderator -->

## Moderátor

A moderátorok a csoport napi szintű facilitálását és moderálását végzik. A csoport minden szálában és szavazásában **száladmin** hozzáféréssel rendelkeznek, és mindig indíthatnak beszélgetéseket és szavazásokat, értesíthetik a csoport minden tagját, meghívhatnak vendégeket (ha a csoport csomagja támogatja a vendégeket), címkézés közben létrehozhatnak címkéket, valamint létrehozhatnak, szerkeszthetnek, elrejthetnek vagy törölhetnek egyéni beszélgetés- és szavazássablonokat – akkor is, ha ezek a jogosultságok a tagok számára ki vannak kapcsolva.

A moderátorok nem szerkeszthetik a csoportbeállításokat, az adatvédelmi beállításokat, a jogosultságokat, a szerepköröket, az előfizetéseket, a meghatalmazott szavazókat, a szavazati súlyokat és a csevegőintegrációkat; nem láthatják a tagok e-mail-címeit; nem küldhetik újra a függőben lévő meghívókat; nem exportálhatják és nem törölhetik a csoportot; nem rendezhetik át a sablonokat, és nem rejthetik el a beépített alapértelmezett szavazássablonokat; továbbá nem nevezhetik át, nem színezhetik át, nem vonhatják össze és nem törölhetik a kategóriacímkéket. A moderátorok alcsoportokat sem hozhatnak létre, kivéve ha a [Tagok létrehozhatnak alcsoportokat](/en/user_manual/groups/settings/permissions#members-can-create-subgroups) beállítás engedélyezve van, és a szülőcsoport moderátorainak nincs emelt szintű hozzáférésük az alcsoportokban.

A moderátorok bármely nem zárolt szálban elvethetnek, visszaállíthatnak vagy véglegesen törölhetnek bármely hozzászólást. Más személy hozzászólását csak akkor szerkeszthetik, ha az [Adminok szerkeszthetik a tagok hozzászólásait](/en/user_manual/groups/settings/permissions#admins-can-edit-members-comments) beállítás engedélyezve van.

A [Ki hívhat meg tagokat és hagyhat jóvá kérelmeket](/en/user_manual/groups/settings/permissions#who-can-invite-members-and-approve-requests) beállításnál a csoportadminok engedélyezhetik a moderátoroknak, hogy embereket hívjanak meg, elbírálják a csatlakozási kérelmeket, eltávolítsák a sima tagokat, és visszavonják a függőben lévő meghívókat. Csoportadminokat vagy más moderátorokat csak csoportadminok távolíthatnak el.

<!-- translation-section: member -->

## Tag

A tagok olvashatnak, hozzászólhatnak és szavazhatnak a csoport szálaiban és szavazásaiban. A [Csoportjogosultságok](/en/user_manual/groups/settings/permissions) segítségével szabályozhatod, hogy a tagok mit hozhatnak létre vagy kezelhetnek, például indíthatnak-e beszélgetéseket vagy szavazásokat, értesíthetik-e a csoport minden tagját, meghívhatnak-e vendégeket, illetve létrehozhatnak-e címkéket és sablonokat.

<!-- translation-section: thread-admin -->

## Száladmin

A **száladmin** egyetlen beszélgetést vagy szavazást kezel anélkül, hogy csoportszintű szerepköre lenne. Ha indítasz egy szálat, automatikusan száladmin leszel abban a szálban, és a csoportadminok, a moderátorok vagy a meglévő száladminok a szál taglistájából más résztvevőket is kinevezhetnek száladminná.

A száladminok módosíthatják a szál beállításait, kitűzhetik, áthelyezhetik, zárolhatják, feloldhatják vagy törölhetik az adott szálat, elemeket helyezhetnek át az általuk kezelt szálak között, eltávolíthatják a vendégeket, kezelhetik a szálban lévő szavazásokat, valamint elvethetik, visszaállíthatják vagy véglegesen törölhetik a hozzászólásokat (és mások hozzászólásait is szerkeszthetik, ha az [Adminok szerkeszthetik a tagok hozzászólásait](/en/user_manual/groups/settings/permissions#admins-can-edit-members-comments) beállítás engedélyezve van).

Ha csak azt szeretnéd, hogy valaki egy konkrét beszélgetést vagy szavazást facilitáljon az egész csoport helyett, nevezd ki száladminná az adott szálban ahelyett, hogy moderátorrá tennéd.

<!-- translation-section: guest -->

## Vendég

A **vendég** olyan, csoporton kívüli személy, akit egy adott beszélgetésbe vagy szavazásba hívtak meg – vagy aki beszélgetést indított, amikor a [Nem tagok is indíthatnak beszélgetéseket](/en/user_manual/groups/settings/permissions#non-members-can-start-discussions) beállítás engedélyezve van. Vendégek meghívásához egy csoport szálába vagy szavazásába olyan csomag szükséges, amely támogatja a vendég-hozzáférést, és a [Tagok meghívhatnak vendégeket](/en/user_manual/groups/settings/permissions#members-can-invite-guests) beállítástól függ.

A vendégek olvashatják a szálat (a korábbi hozzászólásokat is), hozzászólásokat és válaszokat írhatnak, valamint szavazhatnak azokban a szavazásokban, amelyekbe meghívták őket (beleértve azokat a nyitott szavazásokat is, amelyeknél be van állítva, hogy az új száltagok szavazati jogot kapjanak). Saját hozzászólásaik szerkesztésére vagy végleges törlésére a csoport hozzászólási jogosultságai vonatkoznak.

A vendégek nem válnak csoporttaggá, nem látnak más privát szálakat vagy a csoport taglistáját, és nem hívhatnak meg embereket, nem értesíthetik az egész csoportot, nem hozhatnak létre címkéket, és nem indíthatnak szavazásokat (kivéve, ha száladminná nevezik ki őket az adott szálban). A csoportadminok, moderátorok és száladminok bármikor eltávolíthatnak egy vendéget a szálból. Lásd: [Emberek meghívása beszélgetésbe](/en/user_manual/discussions/inviting_people#what-guests-can-do).

<!-- translation-section: comparing-roles -->

## Szerepkörök összehasonlítása

| Jogosultság | Csoportadmin | Moderátor | Tag | Vendég |
| --- | --- | --- | --- | --- |
| Csoportbeállítások, szerepkörök, számlázás, szavazati súlyok, meghatalmazottak és csevegőintegrációk szerkesztése, illetve a csoport exportálása és törlése | Mindig | Nem | Nem | Nem |
| Kategóriacímkék átnevezése, átszínezése, összevonása vagy törlése | Szülőcsoport-admin | Nem | Nem | Nem |
| Alcsoportok létrehozása | Mindig | Beállítható a [Csoportjogosultságok](/en/user_manual/groups/settings/permissions#members-can-create-subgroups) részben | Beállítható a [Csoportjogosultságok](/en/user_manual/groups/settings/permissions#members-can-create-subgroups) részben | Nem |
| Csoportadminok vagy moderátorok eltávolítása | Mindig | Nem | Nem | Nem |
| Sima tagok eltávolítása és függőben lévő meghívók visszavonása | Mindig | Ha engedélyezett számára a tagok meghívása | Csak saját függőben lévő meghívók | Nem |
| Tagok meghívása és csatlakozási kérelmek elbírálása | Mindig | Beállítható a [Csoportjogosultságok](/en/user_manual/groups/settings/permissions#who-can-invite-members-and-approve-requests) részben | Beállítható a [Csoportjogosultságok](/en/user_manual/groups/settings/permissions#who-can-invite-members-and-approve-requests) részben | Nem |
| Szálak kitűzése, áthelyezése, zárolása vagy törlése, szavazások kezelése, hozzászólások elvetése vagy törlése | Mindig | Mindig | Csak száladminok (beleértve az általad indított szálakat is) | Csak száladminok |
| Más személy hozzászólásainak szerkesztése | Ha az [Adminok szerkeszthetik a tagok hozzászólásait](/en/user_manual/groups/settings/permissions#admins-can-edit-members-comments) be van kapcsolva | Ha az [Adminok szerkeszthetik a tagok hozzászólásait](/en/user_manual/groups/settings/permissions#admins-can-edit-members-comments) be van kapcsolva | Csak száladminok, ha a beállítás be van kapcsolva | Csak száladminok, ha a beállítás be van kapcsolva |
| Szálak és szavazások indítása, a csoport minden tagjának értesítése, vendégek meghívása, címkék és egyéni sablonok létrehozása | Mindig | Mindig | Beállítható a [Csoportjogosultságok](/en/user_manual/groups/settings/permissions) részben | Nem (kivéve szavazások, ha száladmin) |
| Olvasás, hozzászólás és szavazás | A csoport minden szála és szavazása | A csoport minden szála és szavazása | A csoport minden szála és szavazása | Csak a szálak és szavazások, amelyekbe meghívták |

<!-- translation-section: changing-roles -->

## Tag szerepkörének módosítása

Valaki szerepkörének módosításához nyisd meg a csoport oldalán a **Tagok** lapot, válaszd a **Műveletek** lehetőséget (vagy kattints a tagok profilképére), jelölj ki egy vagy több tagot, majd válaszd a **Szerepkör → Admin**, **Moderátor** vagy **Tag** lehetőséget. Minden csoportban maradnia kell legalább egy csoportadminnak.

A csoportadminok és moderátorok saját magukat is kijelölhetik, és a **Szerepkör** menüt megnyitva alacsonyabb szerepkörbe léphetnek vissza. Nem titkos alcsoportban a szülőcsoport adminja, miután csatlakozott az alcsoporthoz, kijelölheti saját magát, és a **Szerepkör → Admin** lehetőséget választva alcsoport-adminná válhat.
