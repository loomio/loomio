---
title: Ellenőrzőlisták
source_revision: bcff84cbbb66218abcdfc5cfc1fd59d5f051347c
source_file: docs/help/en/user_manual/discussions/tasks/index.md
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-18'
sections:
  introduction: 1ebb4ca7303b08b6
  add-a-checklist: f115b641c3808867
  checklists-views: 1e818eb79103c275
  working-with-items: d74545d03e449a0c
  intended-limits: e493e96ae1ac227d
generated:
  introduction: 369ca396ee8ee204
  add-a-checklist: 0a6d6efc0105f33e
  checklists-views: 0ec14f628c8f1563
  working-with-items: b45c6ab8ae797f33
  intended-limits: 3a97e331372b3aa2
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

![A szerkesztő eszköztára az Ellenőrzőlista gombbal kiemelve és egy hozzárendelt regatta ellenőrzőlista-elemmel](tasklist2.png)

<!-- translation-section: checklists-views -->

## Ellenőrzőlisták nézetek

A Loomio a nem zárolt szálak ellenőrzőlista-elemeit két nézetben gyűjti össze, annak a szálnak, szavazásnak vagy hozzászólásnak megfelelően csoportosítva, amelyhez tartoznak:

- A **Minden csoport → Ellenőrzőlisták** nézet a csoportjaidból azokat az ellenőrzőlista-elemeket mutatja, amelyekben **@említve** vagy.
- A **Csoportoldal → Ellenőrzőlisták** nézet a csoport (és opcionálisan az alcsoportok) ellenőrzőlista-elemeit mutatja állapot (**Teendő**, **Kész**, **Elvetve** vagy **Minden**), személy, alcsoport, kategóriacímke és keresés szerinti szűrőkkel.

Minden elem közvetlenül visszamutat a forrásbejegyzésre, így elolvashatod a környező szövegkörnyezetet. Ha egy szálat zárolnak, az ellenőrzőlista-elemei automatikusan kikerülnek az aktív Ellenőrzőlisták nézetekből, miközben a szálban érintetlenül megmaradnak.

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

- Nincsenek határidők, automatikus emlékeztető e-mailek, prioritások, függőségek, Kanban-táblák vagy ismétlődő feladat-munkafolyamatok.
- Az ellenőrzőlisták egy szálhoz vagy döntéshez kapcsolódó, konkrét teendők rövid listáinál működnek a legjobban.
- Ha a csapatodnak projekt- vagy sprintkövetésre van szüksége, tartsd meg a döntést és a fő következtetést a Loomióban, és hivatkozz a dedikált projektmenedzsment-eszközödre. Az [Integrációk](/en/user_manual/integrations) oldalon láthatod, hogyan illeszkedik a Loomio más eszközök mellé.
