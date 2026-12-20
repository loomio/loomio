---
sections:
  introduction: 9b0d2d0cf0c8f5c8
  group-admin: a688a5dd6895966c
  moderator: 36f6712ddfc5efa9
  member: 173368788bd3c9b5
  comparing-roles: 3a01dbceb05dc358
  group-permissions: 5eacb8eb702f10d8
  changing-roles: a1fff77354081569
generated:
  introduction: fdf1330c31eeea25
  group-admin: a896201974b126d7
  moderator: cee185fd74f6106b
  member: 0addd692b5212d24
  comparing-roles: 8456e21cd32836ef
  group-permissions: dd9101f7a0f8d457
  changing-roles: 66299d4df271f928
title: Role a oprávnění
title_source: 17060310ffb1e91b
title_generated: 0c40bdde669d8bc3
source_revision: d93e440de695331315771f8508cf917397c142e9
source_file: docs/help/en/user_manual/groups/settings/permissions.md
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-19'
---

<!-- translation-section: introduction -->

# Role a oprávnění

Skupiny mají tři role: **správce**, **moderátor** a **člen**.

<!-- translation-section: group-admin -->

## Správce

Správci mají nad skupinou plnou kontrolu: nastavení, soukromí, oprávnění, role, předplatné, e-mailové adresy v adresáři členů, váhy hlasů, chatboty, export dat a smazání skupiny.

Doporučujeme mít alespoň dva správce, aby skupinu mohl vždy někdo spravovat.

<!-- translation-section: moderator -->

## Moderátor

Moderátoři mohou vždy zakládat vlákna a ankety, posílat oznámení, zvát hosty, vytvářet štítky a šablony a upravovat, přesouvat, připínat, uzavírat nebo odebírat jakékoli vlákno, komentář nebo anketu ve skupině – i když jsou tato oprávnění pro členy vypnutá.

Moderátoři nemohou upravovat nastavení skupiny, zobrazovat e-mailové adresy členů, nastavovat váhy hlasů, spravovat fakturaci, skupinu exportovat nebo smazat ani udělat z jiných lidí správce nebo moderátory.

V části **Oprávnění** níže mohou správci moderátorům také povolit zvát lidi, posuzovat žádosti o vstup a odebírat členy. Správce nebo jiné moderátory mohou odebírat pouze správci.

<!-- translation-section: member -->

## Člen

Členové čtou, komentují a hlasují ve vláknech a anketách skupiny. Pomocí nastavení oprávnění níže urči, co mohou členové vytvářet nebo spravovat.

<!-- translation-section: comparing-roles -->

## Porovnání rolí

| Možnost | Správce | Moderátor | Člen |
| --- | --- | --- | --- |
| Upravovat nastavení skupiny, role, fakturaci, váhy hlasů, chatboty nebo skupinu exportovat a smazat | Vždy | Ne | Ne |
| Odebírat správce nebo moderátory | Vždy | Ne | Ne |
| Odebírat členy a rušit čekající pozvánky | Vždy | Pokud může zvát členy | Jen vlastní pozvánky |
| Zvát členy a schvalovat žádosti o vstup | Vždy | Nastavitelné níže | Nastavitelné níže |
| Upravovat, přesouvat, připínat, uzavírat nebo odebírat jakékoli vlákno, komentář nebo anketu | Vždy | Vždy | Jen vlastní vlákna |
| Zakládat vlákna a ankety, posílat oznámení, zvát hosty, vytvářet štítky a šablony | Vždy | Vždy | Nastavitelné níže |
| Číst, komentovat a hlasovat ve vláknech a anketách skupiny | Ano | Ano | Ano |

<!-- translation-section: group-permissions -->

## Oprávnění ve skupině

Na stránce skupiny otevři **Nastavení** a zvol **Oprávnění**, kde můžeš určit, kdo může zvát členy, co mohou dělat členové a (u skupin, které nejsou tajné) zda mohou diskuse zahajovat i lidé, kteří nejsou členy.

![Nastavení oprávnění ve skupině](group_group_settings_permissions.png)

Pomocí nastavení **Kdo může zvát členy a schvalovat žádosti** vyber, zda pozvánky a žádosti o vstup vyřizují **Všichni členové**, **Moderátoři a správci skupiny**, nebo **Jen správci skupiny**. Když mají moderátoři povoleno zvát členy, mohou také odebírat členy a rušit čekající pozvánky (správce nebo moderátory mohou odebírat pouze správci).

Další oprávnění určují, zda členové mohou:

- Zvát hosty
- Upozorňovat všechny ve skupině na vlákno nebo zmínkou skupiny pomocí `@mentioning` (autoři anket mohou u anket, které vytvoří, vždy zvát a upozorňovat hlasující)
- Vytvářet podskupiny
- Zahajovat a spravovat diskuse
- Vytvářet a spravovat štítky
- Upravovat nebo mazat komentáře, pokud to nastavení umožňuje
- Vytvářet návrhy a ankety
- Vytvářet šablony diskusí a anket

U skupin, které nejsou tajné, mohou správci povolit zahajování diskusí také lidem, kteří nejsou členy. Člověk, který není členem a zahájí diskusi, se stane hostem v daném vlákně, ale nestane se členem skupiny ani nezíská přístup k ostatním soukromým diskusím.

Nastavení **Správci mohou upravovat komentáře členů** umožňuje správcům upravovat obsah napsaný členy. Zapni ho pouze tehdy, pokud se tvoje skupina dohodla, že správci mají mít možnost měnit komentáře členů.

<!-- translation-section: changing-roles -->

## Změna role člena

Chceš-li změnit něčí roli, otevři na stránce skupiny kartu **Členové**, vyber jednoho nebo více členů kliknutím na jejich avatary a zvol **Role → Správce**, **Moderátor** nebo **Člen**. Ve skupině musí zůstat alespoň jeden správce.

Správci a moderátoři mohou také vybrat vlastní avatar, otevřít **Role** a přejít na nižší roli. V podskupině, která není tajná, může správce nadřazené skupiny po vstupu do podskupiny vybrat vlastní avatar a zvolit **Role → Správce**, aby se stal správcem podskupiny.
