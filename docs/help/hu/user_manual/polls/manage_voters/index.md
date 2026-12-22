---
title: Szavazók kezelése
source_revision: 1a05b2922c155f10c3a3c2750afd7a24649fbb1a
source_file: docs/help/en/user_manual/polls/manage_voters/index.md
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-21'
sections:
  introduction: f7d810a69d1f052c
  invite-people-to-vote-in-a-poll: c559307ed1c2b261
  invite-guests-or-experts: f494b173ae42aad1
  remove-people-from-the-poll: d38ccacc0fb87c04
  remind-people-to-vote: 29d631b9a1237703
  view-notification-history: 60811e3a8660b052
  choose-an-audience: 85a3ee35d89be524
  check-your-recipients: 56d5d0f926eaec03
  new-members-setting: 26e335af35ddf358
  manage-voters-after-saving: 13bc32feee4ee9a8
  adding-voters-before-vs-after-opening: 3d0ee99cd271ccae
  remind: 2bec876826565be6
generated:
  introduction: 6ffbe632b9da2d8a
  invite-people-to-vote-in-a-poll: 0a40df659052c741
  invite-guests-or-experts: 99b2214701da3679
  remove-people-from-the-poll: 5c43591845a0ffca
  remind-people-to-vote: 42d0ae5e278cbb9f
  view-notification-history: 81ee0d470d62b632
  choose-an-audience: 8486fdcbb2f0d115
  check-your-recipients: 6d8adb916743e2d8
  new-members-setting: abe3de48a4060de2
  manage-voters-after-saving: bf6987c701399cc8
  adding-voters-before-vs-after-opening: b966f614a096661e
  remind: 3348c08ce17f2196
title_source: 10858faa0464257e
title_generated: 12376556fe21b2f2
---

<!-- translation-section: introduction -->

# Szavazók kezelése

Javaslat vagy szavazás létrehozásakor a 2. lépésben (**Szavazók**) választhatod ki, ki szavazhat, majd később bármikor újra megnyithatod a **Szavazók kezelése** ablakot a szavazáson a szavazók áttekintéséhez, emberek hozzáadásához vagy eltávolításához, illetve a szavazati súlyok módosításához.

<!-- translation-section: invite-people-to-vote-in-a-poll -->

<a id="invite-people-to-vote"></a>
<a id="invite-people-to-vote-in-a-poll"></a>
<a id="add-voters-to-the-poll"></a>

## Szavazók kiválasztása

Szavazás létrehozásakor a 2. lépés (**Szavazók**) előre ki van töltve a sablon alapértelmezett szavazói körével – a csoportoddal (vagy a szállal), annak [küldötteivel](/en/user_manual/groups/delegated_voters), vagy üresen, hogy konkrét embereket választhass ki. Semmi sem kerül mentésre vagy elküldésre a 3. lépésig (**Nyitás és lezárás**).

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

Válassz ki egy címzetti kört, hogy egyszerre add hozzá az oda tartozó embereket. Az **All Hands Sailing Club** kiválasztásával például az adott csoport minden tagja bekerül. Egy csatlakoztatott csevegőszobát is kiválaszthatsz, hogy ott tedd közzé a meghívót — a csevegőszobában való közzététel nem adja hozzá annak tagjait szavazóként.

<!-- translation-section: check-your-recipients -->

### Ellenőrizd, kik szerepelnek a listában

Miután kiválasztasz egy címzetti kört, a mező megjeleníti a nevét és az oda tartozó emberek számát. Ellenőrizd ezt a számot a folytatás előtt.

Kattints a címzetti kör nevére az egyes emberek listájának kibontásához. Ezután a név melletti **×** kiválasztásával kihagyhatod az illetőt ebből a szavazásból. Ezzel nem távolítod el a csoportból.

![A csoport címzettjeinek kibontott névlistája, minden név mellett eltávolítási gombbal](proposal_invite_expand.png)

<!-- translation-section: invite-guests-or-experts -->

<a id="invite-guests-or-experts"></a>

### Adj hozzá embereket név vagy e-mail-cím alapján

Beírhatod valakinek a nevét, és kiválaszthatod a javaslatok közül, vagy megadhatsz egy e-mail-címet, hogy új embert hívj meg. Egyszerre több embert is hozzáadhatsz.

![Egy csoporttagnak és egy e-mail-címmel megadott vendégnek címzett meghívó, küldésre kész üzenettel](proposal_invite_guest.png)

A vendégek hozzáférést kapnak ehhez a szavazáshoz. Ha a szavazás egy szálban található, a szálat és annak hozzászólásait is elolvashatják. A meghívó nem jogosítja fel őket arra, hogy hozzászóljanak a szálhoz, szavazzanak a szál más szavazásaiban, vagy lássák a csoport többi szálát.

<!-- translation-section: new-members-setting -->

### Automatikus szavazati jog új tagoknak

Amikor a szavazás saját csoportja (vagy közvetlen szál esetén maga a szál) van kiválasztva, a **Szavazat biztosítása a csoporthoz később csatlakozóknak is** (vagy **a szálhoz később csatlakozóknak is**) jelölőnégyzet alapértelmezés szerint be van pipálva, így a jövőbeli tagok automatikusan kapnak szavazati jogot. Vedd ki a pipát, ha rögzített szavazói névjegyzéket szeretnél, például egy meghatározott határidőhöz kötött szavazáshoz. Küldöttek vagy egyéni résztvevők meghívásakor az új csoporttagok nem kapnak automatikusan szavazati jogot.

Szavazás létrehozásakor válaszd a **Tovább: Nyitás és lezárás** lehetőséget a szavazás azonnali megnyitásához, későbbi megnyitás ütemezéséhez, vagy válaszd a **Mentés piszkozatként (megnyitás később)** lehetőséget (például ha a szavazás megnyitása előtt egyéni [szavazati súlyokat](/en/user_manual/polls/weighted_voting) szeretnél beállítani). Lásd: [3. lépés: Nyitás és lezárás](../settings/#open-and-close).

<!-- translation-section: manage-voters-after-saving -->

<a id="engage-people-while-a-poll-is-running"></a>

## Szavazók kezelése mentett szavazáson

Válaszd a **Szavazók kezelése** lehetőséget bármely piszkozat, ütemezett vagy nyitott szavazáson az aktuális szavazói lista megtekintéséhez, szavazók hozzáadásához vagy eltávolításához, illetve a szavazati súlyok módosításához. A meglévő szavazók a legutóbb hozzáadottakkal kezdve jelennek meg; írj be egy nevet a **Szavazók keresése vagy meghívása** mezőbe a lista szűréséhez, vagy használd a lapozóvezérlőket a hosszabb listák böngészéséhez.

<!-- translation-section: adding-voters-before-vs-after-opening -->

### Szavazók hozzáadása a szavazás megnyitása előtt és közben

- **A szavazás megnyitása előtt (piszkozat vagy ütemezett):** Ha embereket adsz hozzá a **Szavazók kezelése** ablakban, a rendszer csendben, értesítések küldése nélkül adja hozzá őket (**Szavazók hozzáadása**). Amikor készen állsz a szavazók értesítésére és a szavazás elindítására, használd a **Szavazás megnyitása** vagy a **Nyitás és lezárás** lehetőséget a szavazáson.
- **Amíg a szavazás nyitva van:** Válaszd ki az embereket vagy címzetti köröket, adj hozzá egy opcionális üzenetet arról, miről döntenek, majd válaszd a **Meghív** lehetőséget. Hagyd bepipálva az **Értesítések küldése** jelölőnégyzetet, hogy értesítsd a meghívottakat, vagy vedd ki a pipát, ha értesítés nélkül szeretnéd hozzáadni őket.

Ha az új tagok automatikus szavazati joga be van kapcsolva, a szál adminjai ezt a **Szavazók kezelése** ablakban ki is kapcsolhatják.

<!-- translation-section: remove-people-from-the-poll -->

### Szavazók eltávolítása és szavazati súlyok szerkesztése

Válaszd ki az illető melletti kuka gombot, majd erősítsd meg az eltávolítást a **Szavazó eltávolítása** lehetőséggel, hogy megvond a szavazati jogát ebben a szavazásban. Például egy vezetőségi szavazást létrehozó személy eltávolíthatja saját magát, ha nem jogosult szavazni.

![A Szavazók kezelése ablak a meglévő szavazókkal, az egyik szavazó kuka gombja kiemelve](proposal_invite_remove.png)

Névtelen szavazásból a szavazás megnyitása után már nem lehet szavazókat eltávolítani.

A [súlyozott szavazást](/en/user_manual/polls/weighted_voting) használó szavazásoknál a szál adminjai bármelyik szavazó neve mellett a súlyra kattintva szerkeszthetik azt, vagy az **Az összes szavazati súly beállítása** lehetőséggel visszaállíthatják mindenki súlyát. Névtelen súlyozott szavazásoknál a szavazati súlyok csak a szavazás megnyitása előtt szerkeszthetők.

<!-- translation-section: remind-people-to-vote -->

## Szavazók emlékeztetése és előzmények megtekintése

<!-- translation-section: remind -->

### Emlékeztesd az embereket a szavazásra

Válaszd az **Emlékeztet** lehetőséget egy nyitott szavazáson, válaszd ki a címzetteket (például az **Akik még nem szavaztak** lehetőséget), írj egy üzenetet, majd válaszd az **Emlékeztet** lehetőséget az elküldéséhez.

Ha egyszerre több nyitott szavazás szavazóit szeretnéd emlékeztetni, nyisd meg a **Szavazások** lapot, jelöld ki a bevonni kívánt szavazások ikonjait, és válaszd az **Emlékeztet** lehetőséget. Emlékeztetheted azokat, akik még nem szavaztak, vagy mindenkit, akit meghívtak szavazni; ha bármelyik kiválasztott szavazás névtelen, emlékeztetőt csak minden meghívott szavazónak lehet küldeni.

![Emlékeztető azoknak címezve, akik még nem szavaztak, a döntési határidőről szóló üzenettel](proposal_remind.png)

<!-- translation-section: view-notification-history -->

### Tekintsd meg az értesítési előzményeket

Nyisd meg a szavazás hárompontos menüjét (**⋯**), és válaszd az **Értesítési előzmények** lehetőséget. Itt láthatod, kit hívtak meg, mikor küldték el az egyes meghívókat, és elolvasták-e őket, ha ez az információ rendelkezésre áll.

![Értesítési előzmények egy szavazási meghívó címzettjeivel](../settings/proposal_notification_history.png)

<a id="close-early"></a>
<a id="reopen"></a>

A szavazás megnyitásához, átütemezéséhez, korai lezárásához vagy újranyitásához lásd: [Szavazás kezelése](../settings/#open-reschedule-close-or-reopen).
