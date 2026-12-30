---
sections:
  introduction: d7b020cbed90ea35
  open-invite-people: 14c56fa23c82d320
  choose-an-audience: 2566d18a119bc261
  check-your-recipients: d0c0086f072a82c9
  invite-by-name-or-email: 2d5b006d863d7491
  guest-access: 542a733af0be1ca3
  send-invitations-and-notifications: 9a2b42b6479c7241
  manage-thread-members: 30d7c1bf9ac4ab84
generated:
  introduction: 9881762666c82a6a
  open-invite-people: 900e507444402ee9
  choose-an-audience: cc05ca53ac5ef790
  check-your-recipients: 84487501c50a5481
  invite-by-name-or-email: 0b15df2524913501
  guest-access: d364c68db989d9fe
  send-invitations-and-notifications: cb986b8cb54b5eea
  manage-thread-members: a429946b39275f21
title: Emberek meghívása
title_source: b926eb8921d85971
title_generated: cf71499adce945c9
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-30'
source_revision: e644eea096d1edab6d0ad75029c649f2f098772c
source_file: docs/help/en/user_manual/discussions/inviting_people/index.md
---

<!-- translation-section: introduction -->

# Emberek meghívása egy beszélgetésbe

Hívj meg embereket, hogy felhívd a figyelmüket egy beszélgetésre, vagy hozzáférést adj vendégeknek egy adott szálhoz. Meghívhatod a csoportodat, egy alcsoportot, a szülőcsoportot vagy egyes embereket, és meghívókat tehetsz közzé a csatlakoztatott csevegőszobákban.

<!-- translation-section: open-invite-people -->

## Az emberek meghívásának megnyitása

Válaszd ki a **Hívj meg embereket** lehetőséget a szál jobb oldali oldalsávjában **A téma tagjainak kezelése** megnyitásához.

<!-- translation-section: choose-an-audience -->

## Válaszd ki a címzettek körét

Kattints az üres **Személyek keresése vagy meghívása** mezőre az elérhető csoportok és csatornák megjelenítéséhez:

- a csoport, amelyhez a beszélgetés tartozik
- egy csoport **Küldöttei**, ha vannak [delegált szavazói](/en/user_manual/groups/delegated_voters)
- csatlakoztatott csevegőszobák, például a Slackben vagy a Microsoft Teamsben
- alcsoportok és a szülőcsoport

![A szál tagjainak kezelése a csoportot, annak küldötteit, egy csatlakoztatott csevegőszobát és egy alcsoportot tartalmazó javaslatokkal](thread_invite.png)

### Hívd meg a csoportodat

Válaszd ki a csoportod nevét, hogy értesítsd a tagjait a beszélgetésről. A csoporttagságuk révén már hozzáférnek.

### Hívj meg egy alcsoportot vagy a szülőcsoportot

Ha egy másik csoportot választasz ki, meghívod annak tagjait ebbe a beszélgetésbe. Aki nem tagja a beszélgetés saját csoportjának, vendégként csatlakozik: olvashatja a szálat és részt vehet benne anélkül, hogy csatlakozna a csoporthoz, vagy látná annak más privát beszélgetéseit.

Például a **Committee** alcsoport meghívhatja a szülőcsoportját, az **All Hands Sailing Club** csoportot, hogy áttekintsék a téli biztonsági protokollt. A klub azon tagjai, akik nem tagjai a bizottságnak, csak az adott szálhoz csatlakoznak vendégként.

![Az All Hands Sailing Club szülőcsoport kiválasztva egy Committee-beszélgetés meghívójának címzettjeként, a címzettek számával és a meghívó üzenetével](thread_invite_parent_group.png)

### Hívd meg a küldötteket

Válaszd ki egy csoport **Küldöttei** lehetőségét, hogy csak a delegált szavazóit hívd meg. Ez hasznos lehet, ha szeretnéd, hogy a döntésért felelős emberek előbb megbeszéljék azt.

### Tedd közzé egy csevegőszobában

Válassz ki egy csatlakoztatott csevegőszobát, hogy a csevegőbotján keresztül közzétedd ott a meghívót. A csevegőszobában való közzététel nem ad hozzáférést a tagjainak egy privát beszélgetéshez; hívd meg őket vendégként, ha hozzáférésre van szükségük. Lásd: [Csevegőintegrációk](/en/user_manual/integrations/chatbots).

<!-- translation-section: check-your-recipients -->

## Ellenőrizd, kik szerepelnek a címzettek között

Egy csoport vagy csatorna kiválasztása után ellenőrizd a címzettek számát a mező alatt. Kattints a csoport nevére, hogy kibontsd az egyes személyek listáját, majd válaszd ki a **×** jelet azok mellett, akiket ki szeretnél hagyni. Ezzel nem távolítod el őket a csoportjukból, és nem veszed el a meglévő hozzáférésüket.

![A szülőcsoport címzetti köre az egyes klubtagokra kibontva, minden név mellett eltávolítási lehetőséggel](thread_invite_expand.png)

<!-- translation-section: invite-by-name-or-email -->

## Hívj meg embereket név vagy e-mail-cím alapján

Írd be egy személy nevét, és válaszd ki a listából, vagy adj meg egy e-mail-címet egy új személy meghívásához. Ugyanabban a meghívóban több embert is megadhatsz.

![E-mail-cím alapján kiválasztott vendég a szál tagjainak kezelésénél](invite_guest.png)

<!-- translation-section: guest-access -->

## Mit tehetnek a vendégek

A vendégek elolvashatják a szálat, beleértve a korábbi hozzászólásokat is, és hozzászólásokat, valamint válaszokat írhatnak. Ha meghívsz valakit egy szálba, attól még nem válik csoporttaggá, és nem kap hozzáférést a csoport más privát beszélgetéseihez.

A vendégek automatikusan kapnak szavazatot azokon a nyitott szavazásokon, amelyek úgy vannak beállítva, hogy a szál új tagjai szavazatot kapjanak. A többi szavazáshoz külön add hozzá őket a [Szavazók kezelése](/en/user_manual/polls/manage_voters) felületen.

A csoportadminok és a moderátorok akkor hívhatnak meg vendégeket, ha a csoport előfizetési csomagja támogatja a vendéghozzáférést. A csoporttagok is meghívhatnak vendégeket, ha a [Tagok meghívhatnak vendégeket](/en/user_manual/groups/settings/permissions#members-can-invite-guests) beállítás engedélyezve van.

<!-- translation-section: send-invitations-and-notifications -->

## Küldj meghívókat és értesítéseket

Ha szeretnél, írj egy üzenetet arról, miért hívod meg az embereket, majd válaszd ki a **Meghívás vagy értesítés** lehetőséget. Az új személyek meghívót kapnak; akiknek már van hozzáférésük, értesítést kapnak az üzeneteddel.

A címzettek értesítést kapnak a Loomióban, az e-mailes vagy pushértesítések kézbesítése pedig az [értesítési beállításaiktól](/en/user_manual/users/email_settings) függ. A meghívás nem állítja be, hogy minden további hozzászólásról e-mailt kapjanak; maguk választhatják ki a szál értesítési beállítását.

Nyisd meg az **Értesített** lehetőséget a szál oldalsávjában, hogy lásd, ki kapott értesítést, illetve elolvasták-e vagy megnyitották-e az egyes értesítéseket, ha ez az információ rendelkezésre áll. A **Látta** azt mutatja, ki nyitotta meg a szálat. Lásd: [Értesítések és tagok](/en/user_manual/discussions/using_discussions#notifications-and-members).

<!-- translation-section: manage-thread-members -->

## Keress meg vagy távolíts el egy száltagot

A **Személyek keresése vagy meghívása** mezővel szűrheted a szál jelenlegi tagjainak listáját. Töröld a mező tartalmát a teljes lista újbóli megjelenítéséhez, és a hosszabb listák böngészéséhez használd a lapozókat. A címzettek kiválasztásakor a taglista helyén ideiglenesen a meghívó üzenete jelenik meg, amíg el nem küldöd a meghívót, vagy nem törlöd a kijelölést.

A csoportadminok, a moderátorok és a száladminok úgy távolíthatnak el egy vendéget, hogy megnyitják a neve melletti hárompontos menüt (**⋯**), és kiválasztják az **Eltávolítás a beszélgetésből** lehetőséget. A csoporttagok a csoporttagságuk révén megtartják a hozzáférésüket.
