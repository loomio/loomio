---
sections:
  introduction: 1ebb4ca7303b08b6
  add-a-checklist: d14d992eb2736e47
  checklists-views: 19f776bd13c84877
  working-with-items: ab69c75e639a4118
  intended-limits: e493e96ae1ac227d
generated:
  introduction: af36792a521e843d
  add-a-checklist: f14d20fc81392828
  checklists-views: 2cff1540efbd6200
  working-with-items: b0246c4962760678
  intended-limits: 881d015e46f73b14
title: Seznamy úkolů
title_source: 4d03ed9d62c879a9
title_generated: 0efc133eb2ec4304
source_revision: 40c4188d88caa57bdf3a78d639031a03fcee385d
source_file: docs/help/en/user_manual/discussions/tasks/index.md
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-17'
---

<!-- translation-section: introduction -->

# Seznamy úkolů

Seznamy úkolů umožňují přidávat interaktivní zaškrtávací políčka do diskusí, komentářů, anket a závěrů a poté zobrazovat otevřené položky napříč skupinou nebo ty, které máš přiřazené.

Seznamy úkolů jsou přímo součástí příspěvků, nikoli v samostatném správci úkolů. Nejlépe se hodí k uchovávání dohodnutých dalších kroků přímo u kontextu, ve kterém se o nich rozhodlo — například v zápisech ze schůzek, v dalších krocích v závěru ankety, v seznamech příprav na akce nebo při zaznamenávání, kdo si jakou činnost bere na starost.

<!-- translation-section: add-a-checklist -->

## Přidání seznamu úkolů

Při psaní diskuse, ankety, závěru nebo komentáře rozbal panel nástrojů pro formátování a vyber **Seznam úkolů**, pak napiš každou položku vedle jejího zaškrtávacího políčka.

![](tasklist1.png)

Pokud píšeš v Markdownu, můžeš seznamy úkolů vytvářet přímo pomocí standardní syntaxe zaškrtávacích políček:

```markdown
- [ ] Open item
- [x] Completed item
- [-] Dismissed item
```

Zmínkou člena skupiny pomocí **@** uvnitř položky seznamu úkolů mu položku přiřadíš. Zmínka mu jako obvykle odešle oznámení a přidá položku do jeho osobního přehledu **Seznamy úkolů**.

![](tasklist2.png)

<!-- translation-section: checklists-views -->

## Přehledy seznamů úkolů

Loomio shromažďuje položky seznamů úkolů z odemčených vláken do dvou přehledů, seskupených podle vlákna, ankety nebo komentáře, ke kterému patří:

- **Všechny skupiny → Seznamy úkolů** zobrazuje položky seznamů úkolů napříč tvými skupinami, ve kterých máš **@zmínku**.
- **Stránka skupiny → Seznamy úkolů** zobrazuje položky seznamů úkolů napříč skupinou (a volitelně i podskupinami) s filtry podle stavu (**K vyřízení**, **Hotovo**, **Zavrhnuto** nebo **Vše**), osoby, podskupiny, štítku kategorie a vyhledávání.

Každá položka odkazuje přímo zpět na zdrojový příspěvek, takže si můžeš přečíst okolní kontext. Když je vlákno uzamčeno, jeho položky seznamů úkolů se z aktivních přehledů Seznamů úkolů automaticky vyřadí, ale ve vlákně zůstanou beze změny.

Správci skupiny mohou kartu Seznamy úkolů zapnout nebo vypnout v nabídce **Nastavení → Funkce**.

![](task_list.png)

<!-- translation-section: working-with-items -->

## Dokončování, zavrhování a úpravy položek

![](taskdone.png)

Položky seznamů úkolů mají tři stavy, přičemž všechny jsou uloženy přímo v obsahu příspěvku:

- **Otevřeno (`[ ]`):** zobrazuje se v části **K vyřízení** a započítává se do odznaku otevřených položek.
- **Hotovo (`[x]`):** zaškrtni políčko vedle položky při úpravách, při čtení příspěvku nebo v přehledu **Seznamy úkolů**. Dalším kliknutím položku znovu otevřeš.
- **Zavrhnuto (`[-]`):** vyber **Zavrhnout** u otevřené položky v přehledu **Seznamy úkolů**, když položka už není potřeba. Položka zůstane v příspěvku viditelná jako přeškrtnutá, místo aby se smazaly poznámky ze schůzky, a už se nepočítá mezi otevřené. Výběrem možnosti **Obnovit** v přehledu **Seznamy úkolů** (nebo kliknutím na její zavrhnuté políčko v příspěvku) ji znovu otevřeš.

### Oprávnění a historie

- **Zaškrtávání a zavrhování:** Kdokoli, kdo může příspěvek upravovat — nebo kdokoli s **@zmínkou** v dané položce seznamu úkolů — ji může označit jako hotovou, znovu otevřít nebo zavrhnout. Znamená to, že osoba, které je položka přiřazena v komentáři jiného člena, ji může dokončit nebo zavrhnout, aniž by potřebovala oprávnění daný komentář upravovat.
- **Úpravy a mazání:** V přehledu **Seznamy úkolů** vyber na kartě možnost **Upravit**, pokud chceš upravit nebo smazat položky seznamu úkolů ve zdrojové diskusi, anketě nebo komentáři. Tlačítko **Upravit** se zobrazí jen tehdy, když máš oprávnění daný příspěvek upravovat.
- **Historie revizí:** Protože stavy položek seznamu úkolů jsou součástí obsahu příspěvku, zaškrtnutí, zavrhnutí, úprava nebo smazání položky se zaznamená v historii revizí příspěvku.

Seznamy úkolů se přenášejí také do e-mailových oznámení (`☐`, `☑`, `⊘`), chatových integrací a exportů do Markdownu.

<!-- translation-section: intended-limits -->

## Záměrná omezení

Seznamy úkolů jsou záměrně jednoduché, aby se Loomio dál soustředilo na diskusi a rozhodování, místo aby se z něj stal systém pro řízení projektů.

- Neobsahují termíny splnění, automatické e-mailové připomínky, priority, závislosti, nástěnky Kanban ani opakující se pracovní postupy úkolů.
- Seznamy úkolů fungují nejlépe pro krátké seznamy konkrétních dalších kroků navázaných na vlákno nebo rozhodnutí.
- Pokud tvůj tým potřebuje sledovat projekty nebo sprinty, ponech rozhodnutí a hlavní závěr v Loomiu a přidej odkaz na svůj specializovaný nástroj pro řízení projektů. Podívej se na [Integrace](/en/user_manual/integrations), jak Loomio funguje vedle dalších nástrojů.
