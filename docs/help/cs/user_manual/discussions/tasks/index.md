---
sections:
  introduction: 1ebb4ca7303b08b6
  add-a-checklist: d6bdf10fa968fe57
  checklists-views: b9d2b04272de5769
  working-with-items: d74545d03e449a0c
  intended-limits: 2957594922ce7fe1
generated:
  introduction: 82732fab3ec759b1
  add-a-checklist: 1982c6885cffa299
  checklists-views: 5bc3d21a8520e32f
  working-with-items: 350d73534b748367
  intended-limits: ff15c020817041f1
title: Seznamy úkolů
title_source: 4d03ed9d62c879a9
title_generated: 0efc133eb2ec4304
source_revision: 4b9b6ff229566ea03eb7e82e56e253145d4aeb91
source_file: docs/help/en/user_manual/discussions/tasks/index.md
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-20'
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

Pokud do přiřazené položky seznamu úkolů uvedeš jedno nebo více dat ve formátu `YYYY-MM-DD` (například `2026-12-18`, nebo datum připomínky i termín splnění), naplánuje se oznámení na 7:00 v každý z těchto dnů v časovém pásmu přiřazeného uživatele, a to pouze pokud položka není označena jako hotová nebo zavrhnutá. Oznámení se řídí předvolbami oznámení uživatele pro vlákno, skupinu a účet, data zapsaná v jiných formátech (například `Dec 18`) připomínky neplánují a skupiny s vypnutými Seznamy úkolů připomínky k datům ignorují.

![Lišta editoru se zvýrazněným tlačítkem Zaškrtávací seznam a přiřazenou položkou seznamu úkolů pro regatu](tasklist2.png)

<!-- translation-section: checklists-views -->

## Zobrazení seznamů úkolů

Loomio shromažďuje položky seznamů úkolů z odemčených vláken do dvou zobrazení, seskupených podle vlákna, ankety nebo komentáře, ke kterému patří:

- **Všechny skupiny → Seznamy úkolů** ve výchozím nastavení zobrazuje položky seznamů úkolů napříč tvými skupinami, ve kterých máš **@zmínku**, s filtrem pro přepnutí na **Z mých příspěvků** nebo **Přiřazené nebo z mých příspěvků**.
- **Stránka skupiny → Seznamy úkolů** zobrazuje položky seznamů úkolů napříč skupinou (a volitelně podskupinami) s filtry podle stavu (**K vyřízení**, **Hotovo**, **Zavrhnuto** nebo **Vše**), osoby, podskupiny, štítku kategorie a vyhledávání.

Každá položka odkazuje přímo zpět na zdrojový příspěvek, takže si můžeš přečíst okolní kontext. Vlákna a příspěvky se seznamy úkolů také zobrazují stručný ukazatel dokončení (například **2/5**) v náhledech vláken, záhlavích položek a na kartách Seznamy úkolů, který počítá otevřené a dokončené položky a vylučuje zavrhnuté. Když se vlákno zamkne, jeho položky seznamů úkolů z aktivních zobrazení Seznamy úkolů automaticky zmizí, zatímco ve vlákně zůstanou nedotčené.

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

- Neobsahují výběr data, vlastní plány připomínek, priority, závislosti, Kanban nástěnky ani opakující se pracovní postupy úkolů.
- Seznamy úkolů nejlépe fungují pro krátké seznamy konkrétních dalších kroků navázaných na vlákno nebo rozhodnutí.
- Pokud tvůj tým potřebuje sledování projektů nebo sprintů, ponech rozhodnutí a celkový závěr v Loomiu a přidej odkaz na svůj specializovaný nástroj pro řízení projektů. Podívej se na [Integrace](/en/user_manual/integrations), jak Loomio zapadá vedle dalších nástrojů.
