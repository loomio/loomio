---
title: Ellenőrzőlisták
source_revision: 4b9b6ff229566ea03eb7e82e56e253145d4aeb91
source_file: docs/help/en/user_manual/discussions/tasks/index.md
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-20'
sections:
  introduction: 1ebb4ca7303b08b6
  add-a-checklist: d6bdf10fa968fe57
  checklists-views: b9d2b04272de5769
  working-with-items: d74545d03e449a0c
  intended-limits: 2957594922ce7fe1
generated:
  introduction: 369ca396ee8ee204
  add-a-checklist: b7c8a1e635e579a6
  checklists-views: 7d4cbf322c4e07d9
  working-with-items: b45c6ab8ae797f33
  intended-limits: abdd37d20dfd32d6
title_source: 4d03ed9d62c879a9
title_generated: 562c56142fb7d3cf
---

<!-- translation-section: introduction -->

# Ellenőrzőlisták

Az ellenőrzőlistákkal interaktív jelölőnégyzeteket adhatsz hozzá beszélgetésekhez, hozzászólásokhoz, szavazásokhoz és következtetésekhez, majd megtekintheted a nyitott elemeket egy csoporton belül vagy a hozzád rendelt elemek között.

Az ellenőrzőlisták közvetlenül a bejegyzéseidben élnek, nem pedig egy külön feladatkezelőben. Akkor működnek a legjobban, ha a megbeszélt teendőket közvetlenül amellett a szövegkörnyezet mellett tartod, ahol döntés született róluk — például megbeszélések jegyzőkönyveiben, egy szavazás következtetésének következő lépéseiként, események előkészítési listáiban, vagy annak rögzítésére, ki vállalt egy-egy feladatot.

<!-- translation-section: add-a-checklist -->

## Ellenőrzőlista hozzáadása

Beszélgetés, szavazás, következtetés vagy hozzászólás írása közben nyisd le a formázási eszköztárat, válaszd az **Ellenőrzőlista** lehetőséget, majd írd be az egyes elemeket a jelölőnégyzetük mellé.

Ha Markdownban írsz, közvetlenül is létrehozhatsz ellenőrzőlistákat a szabványos jelölőnégyzet-szintaxissal:

```markdown
- [ ] Open item
- [x] Completed item
- [-] Dismissed item
```

Említs meg egy csoporttagot **@** jellel egy ellenőrzőlista-elemben, hogy hozzárendeld. Az említés a megszokott módon értesíti az illetőt, és hozzáadja az elemet a személyes **Ellenőrzőlisták** nézetéhez.

Adj meg egy vagy több dátumot `YYYY-MM-DD` formátumban (például `2026-12-18`, vagy akár egy emlékeztető dátumot és egy határidőt is) egy hozzárendelt ellenőrzőlista-elemben, hogy minden egyes napon reggel 7:00-kor (a hozzárendelt felhasználó időzónája szerint) értesítést ütemezz, kizárólag akkor, ha az elem nincs készre állítva vagy elvetve. Az értesítések a felhasználó szál-, csoport- és fiókszintű értesítési beállításait követik, a más formátumban írt dátumok (például `Dec 18`) nem ütemeznek emlékeztetőt, és azokban a csoportokban, ahol az Ellenőrzőlisták funkció ki van kapcsolva, a dátumalapú emlékeztetők figyelmen kívül maradnak.

![A szerkesztő eszköztára az Ellenőrzőlista gombbal kiemelve és egy hozzárendelt regatta ellenőrzőlista-elemmel](tasklist2.png)

<!-- translation-section: checklists-views -->

## Ellenőrzőlisták nézetek

A Loomio a nem zárolt szálak ellenőrzőlista-elemeit két nézetben gyűjti össze, annak a szálnak, szavazásnak vagy hozzászólásnak megfelelően csoportosítva, amelyhez tartoznak:

- A **Minden csoport → Ellenőrzőlisták** nézet alapértelmezés szerint a csoportjaidból azokat az ellenőrzőlista-elemeket mutatja, amelyekben **@említve** vagy, és egy szűrővel átválthatsz a **Bejegyzéseimből** vagy a **Hozzám rendelt vagy a bejegyzéseimből** lehetőségre.
- A **Csoportoldal → Ellenőrzőlisták** nézet a csoport (és opcionálisan az alcsoportok) ellenőrzőlista-elemeit mutatja állapot (**Teendő**, **Kész**, **Elvetve** vagy **Minden**), személy, alcsoport, kategóriacímke és keresés szerinti szűrőkkel.

Minden elem közvetlenül visszamutat a forrásbejegyzésre, így elolvashatod a környező szövegkörnyezetet. Az ellenőrzőlistát tartalmazó szálak és bejegyzések egy tömör készültségi számlálót is megjelenítenek (például **2/5**) a szálak előnézetén, az elemek fejlécében és az Ellenőrzőlisták kártyáin, amely a nyitott és a kész elemeket számolja, az elvetetteket pedig nem. Ha egy szálat zárolnak, az ellenőrzőlista-elemei automatikusan kikerülnek az aktív Ellenőrzőlisták nézetekből, miközben a szálban érintetlenül megmaradnak.

A csoportadminok a **Beállítások → Funkciók** menüpontban kapcsolhatják be vagy ki az Ellenőrzőlisták lapot.

![Az áttekintés Ellenőrzőlisták oldala nyitott és kész regatta elemekkel és szűrőkkel](task_list.png)

<!-- translation-section: working-with-items -->

## Elemek teljesítése, elvetése és szerkesztése

![Megjelenített szálleírás egy kipipált ellenőrzőlista-elemmel](taskdone.png)

Az ellenőrzőlista-elemeknek három állapota van, és mindegyik közvetlenül a bejegyzés tartalmában tárolódik:

- **Nyitott (`[ ]`):** a **Teendő** alatt jelenik meg, és beleszámít a nyitott elemek számlálójába.
- **Kész (`[x]`):** jelöld be az elem melletti jelölőnégyzetet szerkesztés közben, a bejegyzés olvasásakor vagy az **Ellenőrzőlisták** nézetben. Az elem újranyitásához válaszd ki újra.
- **Elvetve (`[-]`):** ha egy nyitott elemre már nincs szükség, válaszd az **Elvetés** lehetőséget az **Ellenőrzőlisták** nézetben. Az elem áthúzva látható marad a bejegyzésben ahelyett, hogy törlődne a jegyzőkönyvből, és már nem számít nyitottnak. Az újranyitásához válaszd a **Visszaállítás** lehetőséget az **Ellenőrzőlisták** nézetben (vagy kattints az elvetett jelölőnégyzetére a bejegyzésben).

### Jogosultságok és előzmények

- **Pipálás vagy elvetés:** Bárki, aki szerkesztheti a bejegyzést — vagy aki **@említve** van az adott ellenőrzőlista-elemben — késznek jelölheti, újranyithatja vagy elvetheti azt. Ez azt jelenti, hogy az a személy, akihez egy másik tag hozzászólásában rendeltek hozzá egy elemet, teljesítheti vagy elvetheti azt anélkül, hogy joga lenne az adott hozzászólás szerkesztéséhez.
- **Szerkesztés vagy törlés:** Az **Ellenőrzőlisták** nézetben válaszd a **Szerkesztés** lehetőséget egy kártyán a forrásbeszélgetésben, -szavazásban vagy -hozzászólásban lévő ellenőrzőlista-elemek módosításához vagy törléséhez. A **Szerkesztés** gomb csak akkor jelenik meg, ha jogosultságod van az adott bejegyzés szerkesztéséhez.
- **Módosítási előzmények:** Mivel az ellenőrzőlisták állapota a bejegyzés tartalmában tárolódik, egy elem kipipálása, elvetése, szerkesztése vagy törlése megjelenik a bejegyzés módosítási előzményeiben.

Az ellenőrzőlisták az e-mailes értesítésekben (`☐`, `☑`, `⊘`), a csevegési integrációkban és a Markdown-exportokban is megjelennek.

<!-- translation-section: intended-limits -->

## Tudatos korlátok

Az ellenőrzőlisták szándékosan egyszerűek, hogy a Loomio a beszélgetésekre és a döntéshozatalra összpontosíthasson ahelyett, hogy projektmenedzsment-rendszerré válna.

- Nincsenek dátumválasztók, egyéni emlékeztető-ütemezések, prioritások, függőségek, Kanban-táblák vagy ismétlődő feladat-munkafolyamatok.
- Az ellenőrzőlisták egy szálhoz vagy döntéshez kapcsolódó, konkrét teendők rövid listáinál működnek a legjobban.
- Ha a csapatodnak projekt- vagy sprintkövetésre van szüksége, tartsd meg a döntést és a fő következtetést a Loomióban, és hivatkozz a dedikált projektmenedzsment-eszközödre. Az [Integrációk](/en/user_manual/integrations) oldalon láthatod, hogyan illeszkedik a Loomio más eszközök mellé.
