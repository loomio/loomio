---
title: Engedélyek
source_revision: e644eea096d1edab6d0ad75029c649f2f098772c
source_file: docs/help/en/user_manual/groups/settings/permissions.md
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-30'
sections:
  introduction: a826c12fd0d4284a
  who-can-invite-members-and-approve-requests: 2df007227ac7685d
  members-can-invite-guests: a064bf66b26ea1ec
  members-can-notify-everyone-in-the-group: c18e3e53e2919589
  members-can-create-subgroups: 00b7d8553ef25b34
  members-can-start-new-discussions: dad4a05b48ba5a51
  non-members-can-start-discussions: 7bbef13f5220e866
  members-can-manage-discussions-and-comments: aa167ad7c75f11b8
  members-can-create-tags: 2a01490a6f01139b
  members-can-edit-their-own-comments: '1707441813826452'
  members-can-delete-their-own-comments: 15a15ebcf8ad0745
  members-can-start-polls: b482945ad12f9ffb
  members-can-create-templates: de15c1f17c2d773f
  admins-can-edit-members-comments: 32b95a3a358558a2
  parent-group-members-can-see-private-threads: '028f2b471f23fd71'
generated:
  introduction: 4734d5fede108342
  who-can-invite-members-and-approve-requests: 80fee8f341d030c5
  members-can-invite-guests: 6838253a2c6e6063
  members-can-notify-everyone-in-the-group: 5e78e339912eebf6
  members-can-create-subgroups: 36bf7c450aea5243
  members-can-start-new-discussions: 0fdf548cf6a157fa
  non-members-can-start-discussions: a17acf214256cbbd
  members-can-manage-discussions-and-comments: 91033f88d5927716
  members-can-create-tags: e432722b5f5d04ca
  members-can-edit-their-own-comments: b3cd0af0ef447eb5
  members-can-delete-their-own-comments: 4edf820748997d9f
  members-can-start-polls: c1297fb80b04f009
  members-can-create-templates: ed4ebd442ac4a9c5
  admins-can-edit-members-comments: 60e54fba7f1215d2
  parent-group-members-can-see-private-threads: 02a9524214208914
title_source: abccc78cc93c0793
title_generated: a4bfbe799c570f9b
---

<!-- translation-section: introduction -->

# Csoportengedélyek

A csoportengedélyek szabályozzák, hogy kik hívhatnak meg tagokat, mit hozhatnak létre vagy kezelhetnek a tagok, valamint (nem titkos csoportok esetén) hogy nem tagok indíthatnak-e beszélgetéseket. A csoport oldalán nyisd meg a **Beállítások** menüt, és válaszd az **Engedélyek** lehetőséget.

![Csoportengedélyek beállításai](group_group_settings_permissions.png)

A csoportadminok mindig megtartják a teljes kezelési hozzáférést, a moderátorok pedig mindig megtartják a moderálási és szálkezelési hozzáférést. A **csoportadmin**, **moderátor**, **tag**, **száladmin** és **vendég** szerepkörök összehasonlításához lásd a [Csoportszerepkörök](/en/user_manual/groups/roles) oldalt.

<!-- translation-section: who-can-invite-members-and-approve-requests -->

## Kik hívhatnak meg tagokat és hagyhatnak jóvá kérelmeket

Azt szabályozza, hogy kik hívhatnak meg új embereket a csoportba, oszthatják meg vagy állíthatják vissza az újrahasználható csoportmeghívó-hivatkozást, illetve hagyhatják jóvá, utasíthatják el vagy hagyhatják figyelmen kívül a csatlakozási kérelmeket:

- **Csak csoportadminok:** Csak a csoportadminok hívhatnak meg tagokat és bírálhatják el a csatlakozási kérelmeket.
- **Moderátorok és csoportadminok:** A moderátorok is meghívhatnak tagokat, elbírálhatják a csatlakozási kérelmeket, eltávolíthatják a sima tagokat, és visszavonhatnak bármely függőben lévő meghívót. Csak a csoportadminok távolíthatnak el csoportadminokat vagy más moderátorokat, küldhetnek újra függőben lévő meghívókat, illetve tekinthetik meg a meghívók kézbesítési előzményeit.
- **Minden tag:** Bármely tag meghívhat új embereket, elbírálhatja a csatlakozási kérelmeket, és visszavonhatja az általa küldött függőben lévő meghívókat. A moderátorok ezenkívül eltávolíthatják a sima tagokat, és visszavonhatnak bármely függőben lévő meghívót.

A meghívási és csatlakozási kérelmekkel kapcsolatos folyamatokról lásd a [Tagok](/en/user_manual/groups/member_management) oldalt.

<!-- translation-section: members-can-invite-guests -->

## A tagok meghívhatnak vendégeket

Lehetővé teszi a tagok számára, hogy csoporton kívüli embereket vendégként hívjanak meg adott beszélgetésekbe vagy szavazásokra, ha a csoport csomagja támogatja a vendéghozzáférést. A vendégek csak azokban a szálakban vagy szavazásokban vehetnek részt, amelyekbe meghívták őket, és nem láthatnak más privát beszélgetéseket a csoportban.

A csoportadminok és a moderátorok mindig meghívhatnak vendégeket, ha a csomag támogatja ezt. Lásd a [Vendég](/en/user_manual/groups/roles#guest) és az [Emberek meghívása egy beszélgetésbe](/en/user_manual/discussions/inviting_people#what-guests-can-do) oldalakat.

<!-- translation-section: members-can-notify-everyone-in-the-group -->

## A tagok értesíthetnek mindenkit a csoportban

Lehetővé teszi a tagok számára, hogy értesítsenek mindenkit a csoportban egy beszélgetés indításakor vagy szerkesztésekor, a **Hívj meg embereket** lehetőség használatakor egy szálon, vagy a csoport említésével (`@mentioning`) egy hozzászólásban. A csoportadminok és a moderátorok mindig értesíthetik a csoportot.

Ez a beállítás nem vonatkozik a szavazásokra: bárki, aki szavazást indíthat, meghívhat és értesíthet szavazókat az adott szavazáson.

<!-- translation-section: members-can-create-subgroups -->

## A tagok létrehozhatnak alcsoportokat

Csak szülőcsoportokban érhető el. Lehetővé teszi a tagok és a moderátorok számára, hogy új alcsoportokat hozzanak létre a szülőcsoport alatt, és az általuk létrehozott alcsoportok csoportadminjaivá váljanak. Kikapcsolt állapotban csak a szülőcsoport adminjai hozhatnak létre alcsoportokat. Lásd az [Alcsoportok](/en/user_manual/groups/subgroups) oldalt.

<!-- translation-section: members-can-start-new-discussions -->

## A tagok új beszélgetéseket indíthatnak

Lehetővé teszi a tagok számára, hogy új beszélgetéseket indítsanak a csoportban, és máshonnan szálakat helyezzenek át a csoportba. Kikapcsolt állapotban csak a csoportadminok és a moderátorok indíthatnak új beszélgetéseket, míg a tagok továbbra is olvashatnak, hozzászólhatnak és szavazhatnak a meglévő szálakban.

<!-- translation-section: non-members-can-start-discussions -->

## Nem tagok is indíthatnak beszélgetéseket

Csak nyílt és zárt csoportokban érhető el (titkos csoportokban nem elérhető). Lehetővé teszi a csoporton kívüli, bejelentkezett Loomio-felhasználók számára, hogy a csoport egyik beszélgetéssablonjával beszélgetést indítsanak. A beküldő vendégként csatlakozik az adott szálhoz anélkül, hogy csoporttaggá válna, vagy hozzáférést kapna más privát beszélgetésekhez. Lásd a [Privát beküldések gyűjtése](/en/user_manual/discussions/private_submissions) oldalt.

<!-- translation-section: members-can-manage-discussions-and-comments -->

## A tagok kezelhetik a beszélgetéseket és a hozzászólásokat

Lehetővé teszi a tagok számára, hogy szerkesszék a csoport bármely nem zárolt beszélgetésének címét és leírását, kategóriacímkéket adjanak hozzá vagy távolítsanak el bármely szálról, hozzászólásról, szavazásról vagy következtetésről, valamint következtetéseket osszanak meg vagy szerkesszenek a lezárt szavazásokon.

A szálak rögzítése, áthelyezése, zárolása, feloldása vagy törlése, a szálbeállítások módosítása, elemek áthelyezése szálak között, valamint mások hozzászólásainak elvetése vagy törlése továbbra is a csoportadminok, a moderátorok és a [száladminok](/en/user_manual/groups/roles#thread-admin) jogosultsága marad.

<!-- translation-section: members-can-create-tags -->

## A tagok létrehozhatnak címkéket

Lehetővé teszi a tagok számára, hogy új kategóriacímkéket hozzanak létre szálak, szavazások, következtetések vagy hozzászólások címkézésekor. Kikapcsolt állapotban a tagok csak meglévő szervezeti címkéket és a csoport sablonjaiban szereplő alapértelmezett címkéket alkalmazhatnak, míg a csoportadminok és a moderátorok címkézés közben továbbra is létrehozhatnak új címkéket.

A szervezeti címkék átnevezése, átszínezése, összevonása és törlése mindig csak a szülőcsoport adminjai számára engedélyezett. Lásd a [Kategóriacímkék](/en/user_manual/discussions/tags) oldalt.

<!-- translation-section: members-can-edit-their-own-comments -->

## A tagok szerkeszthetik a saját hozzászólásaikat

Lehetővé teszi a tagok számára, hogy nem zárolt szálakban bármikor szerkesszék a saját hozzászólásaikat, miközben minden módosításról verzióelőzmény készül. Kapcsold ki ezt a beállítást, ha a csoportod azt szeretné, hogy a hozzászólások a közzététel után változatlanok maradjanak. Lásd a [Hozzászólások](/en/user_manual/discussions/comments#edit-a-comment-and-view-changes) oldalt.

<!-- translation-section: members-can-delete-their-own-comments -->

## A tagok törölhetik a saját hozzászólásaikat

Lehetővé teszi a tagok számára, hogy véglegesen töröljék a saját elvetett hozzászólásaikat, ha még senki sem válaszolt rájuk. Kikapcsolt állapotban is elvethetik és visszaállíthatják a tagok a saját hozzászólásaikat, a csoportadminok, moderátorok és száladminok pedig bármely válasz nélküli elvetett hozzászólást véglegesen törölhetnek. Lásd a [Hozzászólások](/en/user_manual/discussions/comments#discard-restore-or-delete-a-comment) oldalt.

<!-- translation-section: members-can-start-polls -->

## A tagok indíthatnak szavazásokat

Lehetővé teszi a tagok számára, hogy javaslatokat és szavazásokat indítsanak csoportos beszélgetéseken belül vagy közvetlenül a csoportban. A csoportadminok, a moderátorok és (a saját szálaikon belül) a száladminok mindig indíthatnak szavazásokat.

<!-- translation-section: members-can-create-templates -->

## A tagok létrehozhatnak sablonokat

Lehetővé teszi a tagok számára, hogy beszélgetés- és szavazássablonokat hozzanak létre – beleértve egy meglévő beszélgetés vagy szavazás sablonként való mentését –, valamint hogy szerkesszék, elrejtsék vagy töröljék az általuk készített sablonokat. A csoportadminok és moderátorok mindig létrehozhatnak és kezelhetnek egyéni sablonokat, míg a sablonok átrendezésére vagy a beépített alapértelmezett szavazássablonok elrejtésére csak a csoportadminok jogosultak. Lásd: [Beszélgetéssablonok](/en/user_manual/discussions/templates) és [Szavazássablonok](/en/user_manual/polls/poll_templates).

<!-- translation-section: admins-can-edit-members-comments -->

## Az adminok szerkeszthetik a tagok hozzászólásait

Lehetővé teszi a csoportadminok, moderátorok és száladminok számára, hogy mások által írt hozzászólásokat szerkesszenek a nem zárolt szálakban, és minden módosítás bekerül a hozzászólás szerkesztési előzményeibe. Kapcsold ki ezt, ha a csoportod egyetért abban, hogy csak az eredeti szerző szerkeszthesse a saját hozzászólása szövegét.

Kikapcsolt állapotban is elvethetnek, visszaállíthatnak vagy törölhetnek hozzászólásokat a csoportadminok, moderátorok és száladminok.

<!-- translation-section: parent-group-members-can-see-private-threads -->

## A szülőcsoport tagjai láthatják a privát szálakat

Csak **Zárt** vagy **Látható a szülőcsoport számára** adatvédelmi beállítású alcsoportokban érhető el. Lehetővé teszi a szülőcsoport tagjai számára, hogy csatlakozás nélkül olvassák az alcsoport privát szálait és szavazásait. A szülőcsoportból érkező olvasók nem válnak az alcsoport tagjaivá, és meghívás nélkül nem kapnak hozzászólási vagy szavazási jogot. Lásd: [Alcsoportok](/en/user_manual/groups/subgroups#permissions).
