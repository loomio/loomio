---
title: Szavazók kezelése
source_revision: d93e440de695331315771f8508cf917397c142e9
source_file: docs/help/en/user_manual/polls/manage_voters/index.md
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-19'
sections:
  introduction: ea21036eb694c27f
  invite-people-to-vote-in-a-poll: b17a019d31f661d9
  invite-guests-or-experts: 8cad53202bef398e
  engage-people-while-a-poll-is-running: d0eb90b4b53003bc
  add-voters-to-the-poll: 17ff9099cc6d4e17
  remove-people-from-the-poll: 1a2a5015e5c1b152
  remind-people-to-vote: 8cd3732f96027e4d
  view-notification-history: 72cd5a6688cb36d2
  close-early: e09d92a63b72c516
  reopen: f80ab5f17351d679
  choose-an-audience: 1e834ad50b699686
  check-your-recipients: a3c7d47cd2674aed
  send-the-invitations: cba897c1771abe8c
generated:
  introduction: ec35e6e9f4579e9a
  invite-people-to-vote-in-a-poll: a1b75c0300b26eb4
  invite-guests-or-experts: '053807ad6efb2899'
  engage-people-while-a-poll-is-running: 0e96138790e25658
  add-voters-to-the-poll: 3c6c5251cb690d8a
  remove-people-from-the-poll: 99031bc8968afc76
  remind-people-to-vote: c87e332b75c23e00
  view-notification-history: '0691e614080e52ce'
  close-early: b6b92deedf3693ee
  reopen: 076ea1a20a92eed8
  choose-an-audience: c87a13a4af32e1f4
  check-your-recipients: 81f4118617eb6b0c
  send-the-invitations: 7af556bdec61150d
title_source: 10858faa0464257e
title_generated: 12376556fe21b2f2
---

<!-- translation-section: introduction -->

# Szavazók kezelése

A **Szavazók kezelése** funkcióval szavazati jogot adhatsz embereknek, és meghívhatod őket egy javaslatban vagy szavazásban való részvételre.

<!-- translation-section: invite-people-to-vote-in-a-poll -->

<a id="invite-people-to-vote-in-a-poll"></a>
<a id="add-voters-to-the-poll"></a>

## Hívj meg embereket szavazni

Miután elindítasz vagy időzítesz egy szavazást, automatikusan megnyílik a **Szavazók kezelése** ablak, előre kitöltve a sablon alapértelmezett szavazói körével – a csoportoddal (vagy a szállal), annak [küldötteivel](/en/user_manual/groups/delegated_voters), vagy üresen, hogy konkrét embereket választhass ki. Ha szavazók hozzáadása nélkül zárod be az ablakot, a szavazás figyelmeztetést jelenít meg, hogy nyisd meg újra a **Szavazók kezelése** ablakot és adj szavazati jogot. A szavazásnál a **Szavazók kezelése** lehetőséget választva bármikor meg is nyithatod.

<!-- translation-section: choose-an-audience -->

### Válaszd ki a címzetteket

Kattints az üres **Szavazók keresése vagy meghívása** mezőre a javaslatok megtekintéséhez. A következő sorrendben jelennek meg:

- a csoportod
- a csoportod **küldöttei**, ha a csoportodnak vannak [delegált szavazói](/en/user_manual/groups/delegated_voters)
- csatlakoztatott csevegőszobák, például a Slackben vagy a Microsoft Teamsben
- alcsoportok és a szülőcsoport
- egyes tagok

Egy [közvetlen szálban](/en/user_manual/discussions/direct_discussions) a lista csoport helyett a **Mindenki ebben a témában** lehetőséget kínálja fel.

![A Szavazók kezelése ablak a csoportot, annak küldötteit, egy csevegőszobát és egy alcsoportot ajánlja fel](proposal_invite.png)

<a id="invite-a-subgroup-to-vote"></a>

Válassz ki egy címzetti kört, hogy egyszerre hívd meg az oda tartozó embereket. Az **All Hands Sailing Club** kiválasztásával például az adott csoport minden tagja bekerül a címzettek közé. Egy csatlakoztatott csevegőszobát is kiválaszthatsz, hogy ott tedd közzé a meghívót — a csevegőszobában való közzététel nem adja hozzá annak tagjait szavazóként.

<!-- translation-section: check-your-recipients -->

### Ellenőrizd, kik szerepelnek a címzettek között

Miután kiválasztasz egy címzetti kört, a mező megjeleníti a nevét és az oda tartozó emberek számát. Ellenőrizd ezt a számot a meghívó elküldése előtt.

Kattints a címzetti kör nevére az egyes emberek listájának kibontásához. Ezután a név melletti **×** kiválasztásával kihagyhatod az illetőt ebből a meghívóból. Ezzel nem távolítod el a csoportból.

![A csoport címzettjeinek kibontott névlistája, minden név mellett eltávolítási gombbal](proposal_invite_expand.png)

<!-- translation-section: invite-guests-or-experts -->

<a id="invite-guests-or-experts"></a>

### Adj hozzá embereket név vagy e-mail-cím alapján

Beírhatod valakinek a nevét, és kiválaszthatod a javaslatok közül, vagy megadhatsz egy e-mail-címet, hogy új embert hívj meg. Ugyanahhoz a meghívóhoz több embert is hozzáadhatsz.

![Egy csoporttagnak és egy e-mail-címmel megadott vendégnek címzett meghívó, küldésre kész üzenettel](proposal_invite_guest.png)

A vendégek hozzáférést kapnak ehhez a szavazáshoz. Ha a szavazás egy szálban található, a szálat és annak hozzászólásait is elolvashatják. A meghívó nem jogosítja fel őket arra, hogy hozzászóljanak a szálhoz, szavazzanak a szál más szavazásaiban, vagy lássák a csoport többi szálát.

<!-- translation-section: send-the-invitations -->

### Küldd el a meghívókat

Ha a szavazás saját csoportja (vagy közvetlen szál esetén maga a szál) van kiválasztva, a **Szavazat biztosítása a csoporthoz később csatlakozóknak is** (vagy **ehhez a szálhoz később csatlakozóknak is**) jelölőnégyzet alapértelmezés szerint be van jelölve, így a jövőbeli tagok automatikusan szavazatot kapnak. Töröld a jelölést, ha rögzített szavazói névjegyzéket szeretnél, például egy határidőhöz kötött szavazáshoz. Küldöttek vagy egyéni személyek meghívásakor az új csoporttagok nem kapnak automatikusan szavazatot.

Írj egy üzenetet arról, hogy miben kéred az emberek döntését, majd válaszd a **Meghív** lehetőséget. Hagyd bejelölve az **Értesítések küldése** jelölőnégyzetet, hogy a meghívottak értesítést kapjanak, vagy töröld a jelölést, ha értesítés küldése nélkül szeretnél szavazókat hozzáadni – például ha a szavazók értesítése előtt módosítani szeretnéd a [szavazati súlyokat](/en/user_manual/polls/weighted_voting).

Időzített szavazás (beleértve az időzített névtelen szavazást is) esetén hagyd bejelölve az **Értesítsék a szavazókat a szavazás megkezdéséről** jelölőnégyzetet, hogy a szavazók a megnyitás időpontjában automatikusan értesítést kapjanak, vagy töröld a jelölést a csendes megnyitáshoz, majd válaszd a **Szavazók hozzáadása** lehetőséget.

<!-- translation-section: engage-people-while-a-poll-is-running -->

<a id="engage-people-while-a-poll-is-running"></a>

## Az emberek meghívása után

<!-- translation-section: add-voters-to-the-poll -->

### Adj hozzá további szavazókat

Bármikor újra megnyithatod a **Szavazók kezelése** ablakot, hogy embereket adj hozzá, akár egy időzített szavazás megnyitása előtt is. Ha az új tagok automatikus szavazati joga be van kapcsolva, itt ki is kapcsolhatod, időzített szavazásoknál pedig módosíthatod, hogy a szavazók kapjanak-e értesítést a szavazás megkezdésekor. Az ablak a meglévő szavazókat is felsorolja, a legutóbb hozzáadott emberekkel az élen. Írj be egy nevet, hogy megtalálj valakit, vagy használd a lapozógombokat egy hosszabb lista böngészéséhez.

<!-- translation-section: remove-people-from-the-poll -->

### Távolíts el embereket a szavazásból

Válaszd ki az illető melletti kuka gombot, majd erősítsd meg az eltávolítást a **Szavazó eltávolítása** lehetőséggel, hogy megvond a szavazati jogát ebben a szavazásban. Például egy vezetőségi szavazást létrehozó személy eltávolíthatja saját magát, ha nem jogosult szavazni.

![A Szavazók kezelése ablak a meglévő szavazókkal, az egyik szavazó kuka gombja kiemelve](proposal_invite_remove.png)

Névtelen szavazásból nem lehet embereket eltávolítani. A [szavazati súlyokat](/en/user_manual/polls/weighted_voting) használó szavazásoknál a szál adminjai itt át is tekinthetik és módosíthatják a súlyokat.

<!-- translation-section: remind-people-to-vote -->

### Emlékeztesd az embereket a szavazásra

Válaszd az **Emlékeztet** lehetőséget a szavazásnál, válaszd ki a címzetteket (például az **Akik még nem szavaztak** lehetőséget), írj egy üzenetet, majd válaszd az **Emlékeztet** lehetőséget az elküldéséhez.

Ha egyszerre több nyitott szavazás szavazóit szeretnéd emlékeztetni, nyisd meg a **Szavazások** lapot, jelöld ki a bevonni kívánt szavazások ikonjait, és válaszd az **Emlékeztet** lehetőséget. Emlékeztetheted azokat, akik még nem szavaztak, vagy mindenkit, akit meghívtak szavazni; ha bármelyik kiválasztott szavazás névtelen, emlékeztetőt csak minden meghívott szavazónak lehet küldeni.

![Emlékeztető azoknak címezve, akik még nem szavaztak, a döntési határidőről szóló üzenettel](proposal_remind.png)

<!-- translation-section: view-notification-history -->

### Tekintsd meg az értesítési előzményeket

Nyisd meg a szavazás hárompontos menüjét (**⋯**), és válaszd az **Értesítési előzmények** lehetőséget. Itt láthatod, kit hívtak meg, mikor küldték el az egyes meghívókat, és elolvasták-e őket, ha ez az információ rendelkezésre áll.

![Értesítési előzmények egy szavazási meghívó címzettjeivel](../settings/proposal_notification_history.png)

<!-- translation-section: close-early -->

### Lezárás most

Válaszd a **Lezárás most** lehetőséget, ha már mindenki szavazott, vagy a szavazásnak már nem kell nyitva maradnia.

<!-- translation-section: reopen -->

### Újranyitás

Egy lezárt szavazásnál válaszd az **Újranyit** lehetőséget, majd állíts be új záró dátumot és időpontot. Azokat a szavazásokat, amelyek a szavazás lezárásáig elrejtik az eredményeket, beleértve a névtelen szavazásokat is, nem lehet újranyitni; amíg nyitva vannak, meghosszabbíthatod a szavazási időt.
