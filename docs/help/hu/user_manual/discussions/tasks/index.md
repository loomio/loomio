---
title: Ellenőrzőlisták
source_revision: 40c4188d88caa57bdf3a78d639031a03fcee385d
source_file: docs/help/en/user_manual/discussions/tasks/index.md
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-17'
sections:
  introduction: 1ebb4ca7303b08b6
  add-a-checklist: d14d992eb2736e47
  checklists-views: 19f776bd13c84877
  working-with-items: ab69c75e639a4118
  intended-limits: e493e96ae1ac227d
generated:
  introduction: 1f02c0170bd7669e
  add-a-checklist: d5cd0e85b135f0ca
  checklists-views: de92d0065667f887
  working-with-items: 1eed129df3fb25bb
  intended-limits: c0633401c78aa9ce
title_source: 4d03ed9d62c879a9
title_generated: 562c56142fb7d3cf
---

<!-- translation-section: introduction -->

# Ellenőrzőlisták

Az ellenőrzőlistákkal interaktív jelölőnégyzeteket adhatsz hozzá beszélgetésekhez, hozzászólásokhoz, szavazásokhoz és következtetésekhez, majd megtekintheted a nyitott elemeket egy csoporton belül vagy a hozzád rendelteket.

Az ellenőrzőlisták a bejegyzéseiden belül élnek, nem egy külön feladatkezelőben. Akkor a leghasznosabbak, ha a megbeszélt teendőket közvetlenül annak a környezetnek a közelében szeretnéd tartani, ahol eldöntöttétek őket — például jegyzőkönyvekben, egy szavazás következtetésének következő lépéseiként, eseményszervezési listákban, vagy annak rögzítésére, hogy ki vállalt el egy feladatot.

<!-- translation-section: add-a-checklist -->

## Ellenőrzőlista hozzáadása

Beszélgetés, szavazás, következtetés vagy hozzászólás írásakor bontsd ki a formázási eszköztárat, válaszd ki az **Ellenőrzőlista** lehetőséget, majd írd be az egyes elemeket a jelölőnégyzetük mellé.

![](tasklist1.png)

Ha Markdownban írsz, közvetlenül is létrehozhatsz ellenőrzőlistákat a szabványos jelölőnégyzet-szintaxissal:

```markdown
- [ ] Open item
- [x] Completed item
- [-] Dismissed item
```

Említs meg egy csoporttagot a **@** jellel egy ellenőrzőlista-elemben, hogy hozzárendeld. Az említés a megszokott módon értesíti az illetőt, és hozzáadja az elemet a személyes **Ellenőrzőlisták** nézetéhez.

![](tasklist2.png)

<!-- translation-section: checklists-views -->

## Ellenőrzőlisták nézetek

A Loomio a nem zárolt szálak ellenőrzőlista-elemeit két nézetbe gyűjti össze, annak a szálnak, szavazásnak vagy hozzászólásnak a szerint csoportosítva, amelyhez tartoznak:

- A **Minden csoport → Ellenőrzőlisták** nézet az összes csoportodból megmutatja azokat az ellenőrzőlista-elemeket, amelyekben **@említve** vagy.
- A **Csoportoldal → Ellenőrzőlisták** nézet a csoport (és opcionálisan az alcsoportok) ellenőrzőlista-elemeit mutatja, szűrőkkel az állapot (**Teendő**, **Kész**, **Elvetve** vagy **Minden**), személy, alcsoport, kategóriacímke és keresés szerint.

Minden elem közvetlenül visszamutat a forrásbejegyzésre, így elolvashatod a környező szövegkörnyezetet. Ha egy szálat zárolnak, az ellenőrzőlista-elemei automatikusan kikerülnek az aktív Ellenőrzőlisták nézetekből, miközben magában a szálban érintetlenek maradnak.

A csoportadminok a **Beállítások → Funkciók** menüpontban kapcsolhatják be vagy ki az Ellenőrzőlisták fület.

![](task_list.png)

<!-- translation-section: working-with-items -->

## Elemek teljesítése, elvetése és szerkesztése

![](taskdone.png)

Az ellenőrzőlista-elemeknek három állapota van, és mindegyik közvetlenül a bejegyzés tartalmában tárolódik:

- **Nyitott (`[ ]`):** a **Teendő** alatt jelenik meg, és beleszámít a nyitott elemek számát mutató jelvénybe.
- **Kész (`[x]`):** jelöld be az elem melletti jelölőnégyzetet szerkesztés közben, a bejegyzés olvasásakor vagy az **Ellenőrzőlisták** nézetben. Jelöld ki újra az elem újranyitásához.
- **Elvetve (`[-]`):** válaszd az **Elvetés** lehetőséget egy nyitott elemen az **Ellenőrzőlisták** nézetben, ha az elemre már nincs szükség. Az elem áthúzva továbbra is látható marad a bejegyzésben ahelyett, hogy törölné a jegyzőkönyvet, és már nem számít nyitottnak. Az újranyitáshoz válaszd a **Visszaállítás** lehetőséget az **Ellenőrzőlisták** nézetben (vagy kattints az elvetett jelölőnégyzetére a bejegyzésben).

### Jogosultságok és előzmények

- **Pipálás vagy elvetés:** Bárki, aki szerkesztheti a bejegyzést — vagy bárki, aki **@említve** van az adott ellenőrzőlista-elemben — megjelölheti készként, újranyithatja vagy elvetheti azt. Ez azt jelenti, hogy ha egy másik tag hozzászólásában rendeltek hozzád egy elemet, teljesítheted vagy elvetheted anélkül, hogy jogosultságod lenne a hozzászólás szerkesztésére.
- **Szerkesztés vagy törlés:** Az **Ellenőrzőlisták** nézetben válaszd a **Szerkesztés** gombot egy kártyán, hogy módosítsd vagy töröld az ellenőrzőlista-elemeket a forrásbeszélgetésben, szavazásban vagy hozzászólásban. A **Szerkesztés** gomb csak akkor jelenik meg, ha jogosultságod van az adott bejegyzés szerkesztésére.
- **Módosítási előzmények:** Mivel az ellenőrzőlista állapotai a bejegyzés tartalmában tárolódnak, egy elem bepipálása, elvetése, szerkesztése vagy törlése megjelenik a bejegyzés módosítási előzményeiben.

Az ellenőrzőlisták az e-mailes értesítésekben (`☐`, `☑`, `⊘`), a csevegési integrációkban és a Markdown-exportokban is megjelennek.

<!-- translation-section: intended-limits -->

## Szándékos korlátok

Az ellenőrzőlisták szándékosan egyszerűek, hogy a Loomio továbbra is a beszélgetésekre és a döntéshozatalra összpontosítson, ne váljon projektmenedzsment-rendszerré.

- Nincsenek határidők, automatikus emlékeztető e-mailek, prioritások, függőségek, Kanban-táblák vagy ismétlődő feladat-munkafolyamatok.
- Az ellenőrzőlisták egy szálhoz vagy döntéshez kapcsolódó rövid, konkrét teendőlistákhoz működnek a legjobban.
- Ha a csapatodnak projekt- vagy sprintkövetésre van szüksége, tartsd a döntést és a magas szintű következtetést a Loomióban, és hivatkozz a dedikált projektmenedzsment-eszközödre. Az [Integrációk](/en/user_manual/integrations) oldalon megnézheted, hogyan illeszkedik a Loomio más eszközök mellé.
