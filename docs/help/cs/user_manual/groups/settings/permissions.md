---
sections:
  introduction: a826c12fd0d4284a
  who-can-invite-members-and-approve-requests: 2df007227ac7685d
  members-can-invite-guests: a064bf66b26ea1ec
  members-can-notify-everyone-in-the-group: c18e3e53e2919589
  members-can-create-subgroups: 00b7d8553ef25b34
  members-can-start-new-discussions: dad4a05b48ba5a51
  non-members-can-start-discussions: 7bbef13f5220e866
  members-can-manage-discussions-and-comments: aa167ad7c75f11b8
  members-can-create-tags: 2a01490a6f01139b
  members-can-edit-their-own-comments: '1707441813826452'
  members-can-delete-their-own-comments: 15a15ebcf8ad0745
  members-can-start-polls: b482945ad12f9ffb
  members-can-create-templates: de15c1f17c2d773f
  admins-can-edit-members-comments: 32b95a3a358558a2
  parent-group-members-can-see-private-threads: '028f2b471f23fd71'
generated:
  introduction: da7c1714677e2b12
  who-can-invite-members-and-approve-requests: 2b400d5a66245197
  members-can-invite-guests: 65fd8be32d315a2d
  members-can-notify-everyone-in-the-group: d9d9bf24485a8ce7
  members-can-create-subgroups: 647ddd3d403be056
  members-can-start-new-discussions: 5a0939c7bfb1f979
  non-members-can-start-discussions: b6e48eb822230703
  members-can-manage-discussions-and-comments: d58b7f07fdd35207
  members-can-create-tags: 2481530950fc6209
  members-can-edit-their-own-comments: 00e13abe13544080
  members-can-delete-their-own-comments: e21311149f15678d
  members-can-start-polls: bc92b2dc57fd47ed
  members-can-create-templates: 6928db46dee72d3d
  admins-can-edit-members-comments: a8014262a8cfd6ed
  parent-group-members-can-see-private-threads: 0fa129c64de466d1
title: Oprávnění
title_source: abccc78cc93c0793
title_generated: ae32a82b2b16c693
source_revision: e644eea096d1edab6d0ad75029c649f2f098772c
source_file: docs/help/en/user_manual/groups/settings/permissions.md
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-30'
---

<!-- translation-section: introduction -->

# Oprávnění skupiny

Oprávnění skupiny určují, kdo může zvát členy, co mohou členové vytvářet nebo spravovat a (u skupin, které nejsou tajné) zda mohou nečlenové zakládat diskuse. Na stránce skupiny otevři **Nastavení** a vyber **Oprávnění**.

![Nastavení oprávnění skupiny](group_group_settings_permissions.png)

Správci skupiny mají vždy plný přístup ke správě a moderátoři mají vždy přístup k facilitaci a moderování vláken. Porovnání rolí **správce skupiny**, **moderátor**, **člen**, **správce vlákna** a **host** najdeš na stránce [Role ve skupině](/en/user_manual/groups/roles).

<!-- translation-section: who-can-invite-members-and-approve-requests -->

## Kdo může zvát členy a schvalovat žádosti

Určuje, kdo může zvát nové lidi do skupiny, sdílet nebo obnovit opakovaně použitelný odkaz s pozvánkou do skupiny a schvalovat, zamítat nebo ignorovat žádosti o členství:

- **Pouze správci skupiny:** Členy mohou zvát a žádosti o členství vyřizovat pouze správci skupiny.
- **Moderátoři a správci skupiny:** Moderátoři mohou také zvát členy, vyřizovat žádosti o členství, odebírat běžné členy a rušit jakékoli nevyřízené pozvánky. Odebírat správce skupiny nebo jiné moderátory, znovu posílat nevyřízené pozvánky a zobrazovat historii doručování pozvánek mohou pouze správci skupiny.
- **Všichni členové:** Nové lidi může zvát, žádosti o členství vyřizovat a vlastní nevyřízené pozvánky rušit jakýkoli člen. Moderátoři mohou také odebírat běžné členy a rušit jakékoli nevyřízené pozvánky.

Postupy pro pozvánky a žádosti o členství najdeš na stránce [Členové](/en/user_manual/groups/member_management).

<!-- translation-section: members-can-invite-guests -->

## Členové mohou zvát hosty

Umožňuje členům zvát lidi mimo skupinu jako hosty do konkrétních diskusí nebo anket, pokud tarif skupiny podporuje přístup pro hosty. Hosté se mohou zapojit pouze do vláken nebo anket, do kterých jsou pozváni, a nevidí ostatní soukromé diskuse ve skupině.

Správci skupiny a moderátoři mohou hosty zvát vždy, pokud to tarif podporuje. Viz [Host](/en/user_manual/groups/roles#guest) a [Pozvání lidí do diskuse](/en/user_manual/discussions/inviting_people#what-guests-can-do).

<!-- translation-section: members-can-notify-everyone-in-the-group -->

## Členové mohou upozornit všechny ve skupině

Umožňuje členům upozornit všechny ve skupině při založení nebo úpravě diskuse, pomocí tlačítka **Pozvat lidi** ve vlákně nebo když v komentáři označí skupinu (`@mentioning`). Správci skupiny a moderátoři mohou skupinu upozornit vždy.

Toto nastavení se nevztahuje na ankety: kdokoli, kdo může založit anketu, může v této anketě zvát a upozorňovat hlasující.

<!-- translation-section: members-can-create-subgroups -->

## Členové mohou vytvářet podskupiny

Dostupné pouze v nadřazených skupinách. Umožňuje členům a moderátorům vytvářet nové podskupiny pod nadřazenou skupinou a stát se správci skupiny v podskupinách, které vytvoří. Když je toto nastavení vypnuté, mohou podskupiny vytvářet pouze správci nadřazené skupiny. Viz [Podskupiny](/en/user_manual/groups/subgroups).

<!-- translation-section: members-can-start-new-discussions -->

## Členové mohou zakládat nové diskuse

Umožňuje členům zakládat ve skupině nové diskuse a přesouvat do skupiny vlákna odjinud. Když je toto nastavení vypnuté, mohou nové diskuse zakládat pouze správci skupiny a moderátoři, zatímco členové mohou nadále číst, komentovat a hlasovat ve stávajících vláknech.

<!-- translation-section: non-members-can-start-discussions -->

## Nečlenové mohou zakládat diskuse

Dostupné pouze v otevřených a uzavřených skupinách (nedostupné v tajných skupinách). Umožňuje přihlášeným uživatelům Loomia mimo skupinu založit diskusi pomocí jedné ze šablon diskusí dané skupiny. Odesílatel se k tomuto vláknu připojí jako host, aniž by se stal členem skupiny nebo získal přístup k ostatním soukromým diskusím. Viz [Sběr soukromých podnětů](/en/user_manual/discussions/private_submissions).

<!-- translation-section: members-can-manage-discussions-and-comments -->

## Členové mohou spravovat diskuse a komentáře

Umožňuje členům upravovat název a kontext jakékoli nezamčené diskuse ve skupině, přidávat nebo odebírat štítky kategorií u jakéhokoli vlákna, komentáře, ankety nebo závěru a sdílet či upravovat závěry uzavřených anket.

Připínání, přesouvání, zamykání, odemykání nebo mazání vláken, změna nastavení vlákna, přesouvání položek mezi vlákny a zahazování nebo mazání cizích komentářů zůstává vyhrazeno správcům skupiny, moderátorům a [správcům vlákna](/en/user_manual/groups/roles#thread-admin).

<!-- translation-section: members-can-create-tags -->

## Členové mohou vytvářet štítky

Umožňuje členům vytvářet nové štítky kategorií při označování vláken, anket, závěrů nebo komentářů. Když je toto nastavení vypnuté, mohou členové používat pouze stávající štítky organizace a výchozí štítky ze šablon skupiny, zatímco správci skupiny a moderátoři mohou štítky vytvářet i při označování.

Přejmenovávání, změna barev, slučování a mazání štítků organizace je vždy vyhrazeno správcům nadřazené skupiny. Viz [Štítky kategorií](/en/user_manual/discussions/tags).

<!-- translation-section: members-can-edit-their-own-comments -->

## Členové mohou upravovat své vlastní komentáře

Umožňuje členům kdykoli upravovat své vlastní komentáře v nezamčených vláknech, přičemž se uchovává historie revizí každé změny. Vypni toto nastavení, pokud vaše skupina chce, aby komentáře po zveřejnění zůstaly beze změny. Viz [Komentáře](/en/user_manual/discussions/comments#edit-a-comment-and-view-changes).

<!-- translation-section: members-can-delete-their-own-comments -->

## Členové mohou mazat své vlastní komentáře

Umožňuje členům trvale smazat své vlastní zahozené komentáře, pokud na ně nikdo neodpověděl. I když je toto nastavení vypnuté, členové mohou nadále zahazovat a obnovovat své vlastní komentáře a správci skupiny, moderátoři a správci vlákna mohou trvale smazat jakýkoli zahozený komentář bez odpovědí. Viz [Komentáře](/en/user_manual/discussions/comments#discard-restore-or-delete-a-comment).

<!-- translation-section: members-can-start-polls -->

## Členové mohou zakládat ankety

Umožňuje členům zakládat návrhy a ankety v rámci diskusí skupiny nebo přímo ve skupině. Správci skupiny, moderátoři a správci vlákna (ve svých vláknech) mohou ankety zakládat vždy.

<!-- translation-section: members-can-create-templates -->

## Členové mohou vytvářet šablony

Umožňuje členům vytvářet šablony diskusí a anket – včetně uložení stávající diskuse nebo ankety jako šablony – a upravovat, skrývat nebo mazat šablony, které vytvořili. Správci skupiny a moderátoři mohou vlastní šablony vytvářet a spravovat vždy, zatímco měnit pořadí šablon nebo skrývat vestavěné výchozí šablony anket mohou pouze správci skupiny. Viz [Šablony diskusí](/en/user_manual/discussions/templates) a [Šablony anket](/en/user_manual/polls/poll_templates).

<!-- translation-section: admins-can-edit-members-comments -->

## Správci mohou upravovat komentáře členů

Umožňuje správcům skupiny, moderátorům a správcům vlákna upravovat komentáře napsané jinými lidmi v odemčených vláknech, přičemž každá změna se zaznamená do historie úprav komentáře. Toto nastavení vypni, pokud se vaše skupina shodne, že text komentáře má mít možnost upravovat pouze původní autor.

I když je toto nastavení vypnuté, správci skupiny, moderátoři a správci vlákna mohou komentáře nadále zahazovat, obnovovat nebo mazat.

<!-- translation-section: parent-group-members-can-see-private-threads -->

## Členové nadřazené skupiny vidí soukromá vlákna

K dispozici v podskupinách s nastavením soukromí **Uzavřená** nebo **Viditelná pro nadřazenou skupinu**. Umožňuje členům nadřazené skupiny číst soukromá vlákna a ankety podskupiny, aniž by se k podskupině připojili. Čtenáři z nadřazené skupiny se nestávají členy podskupiny a bez pozvání nezískávají právo komentovat ani hlasovat. Viz [Podskupiny](/en/user_manual/groups/subgroups#permissions).
