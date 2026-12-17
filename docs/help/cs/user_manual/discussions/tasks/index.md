---
sections:
  introduction: 1ebb4ca7303b08b6
  add-a-checklist: f115b641c3808867
  checklists-views: 1e818eb79103c275
  working-with-items: d74545d03e449a0c
  intended-limits: e493e96ae1ac227d
generated:
  introduction: 82732fab3ec759b1
  add-a-checklist: a0e9a7d432c9c9e7
  checklists-views: afc95fe974de2d6c
  working-with-items: 350d73534b748367
  intended-limits: 6f3fc00f414e09c0
title: Seznamy úkolů
title_source: 4d03ed9d62c879a9
title_generated: 0efc133eb2ec4304
source_revision: bcff84cbbb66218abcdfc5cfc1fd59d5f051347c
source_file: docs/help/en/user_manual/discussions/tasks/index.md
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-18'
---

<!-- translation-section: introduction -->

# Seznamy úkolů

Seznamy úkolů ti umožňují přidávat interaktivní zaškrtávací políčka do diskusí, komentářů, anket a závěrů a poté zobrazovat otevřené položky napříč skupinou nebo položky přiřazené tobě.

Seznamy úkolů jsou součástí tvých příspěvků, nikoli samostatného správce úkolů. Nejlépe fungují tehdy, když chceš mít dohodnuté další kroky hned vedle kontextu, ve kterém se o nich rozhodlo — například zápisy ze schůzek, další kroky v závěru ankety, seznamy na přípravu akce nebo záznam o tom, kdo se přihlásil k určité činnosti.

<!-- translation-section: add-a-checklist -->

## Přidání seznamu úkolů

Při psaní diskuse, ankety, závěru nebo komentáře rozbal lištu formátování, vyber **Zaškrtávací seznam** a napiš jednotlivé položky vedle jejich zaškrtávacích políček.

Pokud píšeš v Markdownu, můžeš seznamy úkolů vytvářet přímo pomocí standardní syntaxe zaškrtávacích políček:

```markdown
- [ ] Open item
- [x] Completed item
- [-] Dismissed item
```

Zmínkou člena skupiny pomocí **@** uvnitř položky seznamu úkolů mu danou položku přiřadíš. Zmínka mu odešle běžné oznámení a přidá položku do jeho osobního zobrazení **Seznamy úkolů**.

![Lišta editoru se zvýrazněným tlačítkem Zaškrtávací seznam a přiřazenou položkou seznamu úkolů pro regatu](tasklist2.png)

<!-- translation-section: checklists-views -->

## Zobrazení seznamů úkolů

Loomio shromažďuje položky seznamů úkolů z odemčených vláken do dvou zobrazení, seskupených podle vlákna, ankety nebo komentáře, ke kterému patří:

- **Všechny skupiny → Seznamy úkolů** zobrazuje položky seznamů úkolů napříč tvými skupinami, ve kterých máš **@zmínku**.
- **Stránka skupiny → Seznamy úkolů** zobrazuje položky seznamů úkolů napříč skupinou (a volitelně podskupinami) s filtry podle stavu (**K vyřízení**, **Hotovo**, **Zavrhnuto** nebo **Vše**), osoby, podskupiny, štítku kategorie a vyhledávání.

Každá položka odkazuje přímo zpět na zdrojový příspěvek, takže si můžeš přečíst okolní kontext. Když se vlákno zamkne, jeho položky seznamů úkolů z aktivních zobrazení Seznamy úkolů automaticky zmizí, zatímco ve vlákně zůstanou nedotčené.

Správci skupiny mohou kartu Seznamy úkolů zapnout nebo vypnout v **Nastavení → Funkce**.

![Stránka Seznamy úkolů v přehledu zobrazující otevřené a dokončené položky pro regatu s filtry](task_list.png)

<!-- translation-section: working-with-items -->

## Dokončování, zavrhování a úprava položek

![Vykreslený kontext vlákna zobrazující zaškrtnutou dokončenou položku seznamu úkolů](taskdone.png)

Položky seznamů úkolů mají tři stavy, přičemž všechny jsou uložené přímo v obsahu příspěvku:

- **Otevřená (`[ ]`):** zobrazuje se v sekci **K vyřízení** a započítává se do počtu otevřených položek na odznaku.
- **Hotovo (`[x]`):** vyber zaškrtávací políčko vedle položky během úprav, při čtení příspěvku nebo ze zobrazení **Seznamy úkolů**. Opětovným výběrem položku znovu otevřeš.
- **Zavrhnuto (`[-]`):** když položka už není potřeba, vyber u otevřené položky v zobrazení **Seznamy úkolů** možnost **Zavrhnout**. Položka zůstane v příspěvku viditelná jako přeškrtnutá, místo aby se smazaly poznámky ze schůzky, a už se nepočítá mezi otevřené. Pro její znovuotevření vyber **Obnovit** v zobrazení **Seznamy úkolů** (nebo vyber její zavrhnuté políčko přímo v příspěvku).

### Oprávnění a historie

- **Zaškrtávání nebo zavrhování:** Kdokoli, kdo může příspěvek upravovat — nebo kdokoli s **@zmínkou** v dané položce seznamu úkolů — ji může označit jako hotovou, znovu otevřít nebo zavrhnout. To znamená, že osoba s přiřazenou položkou v komentáři jiného člena ji může dokončit nebo zavrhnout bez nutnosti mít oprávnění upravovat daný komentář.
- **Úprava nebo smazání:** V zobrazení **Seznamy úkolů** vyber na kartě **Upravit**, čímž upravíš nebo smažeš položky seznamu úkolů ve zdrojové diskusi, anketě nebo komentáři. Tlačítko **Upravit** se zobrazí pouze tehdy, když máš oprávnění daný příspěvek upravovat.
- **Historie revizí:** Protože stavy seznamů úkolů jsou uložené přímo v obsahu příspěvku, každé zaškrtnutí, zavrhnutí, úprava nebo smazání položky se zaznamená do historie revizí příspěvku.

Seznamy úkolů se také přenášejí do e-mailových oznámení (`☐`, `☑`, `⊘`), chatových integrací a exportů do Markdownu.

<!-- translation-section: intended-limits -->

## Záměrná omezení

Seznamy úkolů jsou záměrně jednoduché, aby Loomio zůstalo zaměřené na diskuse a rozhodování a nestalo se systémem pro řízení projektů.

- Neobsahují termíny splnění, automatické e-mailové připomínky, priority, závislosti, Kanban nástěnky ani opakující se pracovní postupy úkolů.
- Seznamy úkolů nejlépe fungují pro krátké seznamy konkrétních dalších kroků navázaných na vlákno nebo rozhodnutí.
- Pokud tvůj tým potřebuje sledování projektů nebo sprintů, ponech rozhodnutí a celkový závěr v Loomiu a přidej odkaz na svůj specializovaný nástroj pro řízení projektů. Podívej se na [Integrace](/en/user_manual/integrations), jak Loomio zapadá vedle dalších nástrojů.
