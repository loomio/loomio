---
sections:
  introduction: a942059340e917db
  group-admin: c00d20577c6c3feb
  moderator: 901bf6ff8725a46a
  member: f238a89b656efd8a
  comparing-roles: 7cec607ff17b2022
  group-permissions: 97aca667443b670b
  changing-roles: 2c61f2fc9dbadbd3
generated:
  introduction: 43d453c2f422c97b
  group-admin: c2b4074fcd094010
  moderator: 51cf6be313c1d198
  member: 8327ae553c1a25a3
  comparing-roles: 27f361f0b4267276
  group-permissions: 54d653e5b4af435f
  changing-roles: 97d548ac09cc252a
title: Role a oprávnění
title_source: 17060310ffb1e91b
title_generated: 0c40bdde669d8bc3
source_revision: 3bf04f599c3613a82b760ca15304d9e8c4c1506c
source_file: docs/help/en/user_manual/groups/settings/permissions.md
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-17'
---

<!-- translation-section: introduction -->

# Role a oprávnění

Skupiny mají tři členské role: **správce skupiny**, **moderátor** a **člen**. Role a oprávnění fungují společně, takže můžeš rozdělit úkoly spojené s vedením diskusí a moderováním, aniž by všichni měli plnou správcovskou kontrolu.

<!-- translation-section: group-admin -->

## Správce skupiny

Správci skupiny mají nad skupinou plnou kontrolu, včetně jejího profilu, soukromí, oprávnění, předplatného, rolí členů, odebírání správců nebo moderátorů, e-mailových adres v adresáři členů, vah hlasů, chatbotů, exportu dat a smazání skupiny. Správci skupiny mohou také provádět všechny akce dostupné moderátorům a členům.

Doporučujeme mít alespoň dva správce skupiny, aby skupinu mohl vždy někdo spravovat.

<!-- translation-section: moderator -->

## Moderátor

Moderátoři pomáhají s každodenními diskusemi a rozhodováním v celé skupině. Moderátor má oprávnění **správce vlákna** u každého vlákna a každé ankety ve skupině a může vždy zakládat vlákna, spouštět ankety, posílat oznámení, zvát hosty, vytvářet štítky a vytvářet šablony – i když jsou tato oprávnění pro běžné členy vypnutá.

Moderátoři nemohou měnit nastavení ani oprávnění skupiny, měnit role ostatních lidí, odebírat správce skupiny ani jiné moderátory, zobrazovat e-mailové adresy členů v adresáři, nastavovat váhy hlasů ve skupině, spravovat fakturaci ani skupinu exportovat nebo smazat. Většina akcí pro odebrání obsahu ve vláknech a anketách položky pouze vyřadí, nikoli trvale vymaže, takže moderování zůstává bezpečné.

Ve výchozím nastavení mohou zvát nové členy, schvalovat žádosti o vstup a odebírat členy pouze správci skupiny. Správci skupiny mohou v nastavení oprávnění níže povolit vyřizování pozvánek a žádostí o vstup moderátorům (nebo všem členům); když toto oprávnění moderátoři mají, mohou také odebírat běžné členy a rušit čekající pozvánky.

Pokud chceš, aby někdo spravoval jen jednu diskusi nebo anketu místo celé skupiny, udělej z něj **správce vlákna** v daném vlákně místo moderátora skupiny.

<!-- translation-section: member -->

## Člen

Členové se zapojují do diskusí, komentářů a anket. Co mohou členové vytvářet nebo spravovat – například zakládání vláken, spouštění anket, upravování diskusí nebo posílání oznámení – určuje nastavení oprávnění níže.

<!-- translation-section: comparing-roles -->

## Porovnání rolí

| Možnost | Správce skupiny | Moderátor | Člen |
| --- | --- | --- | --- |
| Spravovat nastavení skupiny, soukromí, oprávnění, role, fakturaci, chatboty, váhy hlasů nebo skupinu exportovat a smazat | Vždy | Ne | Ne |
| Odebírat správce skupiny nebo moderátory | Vždy | Ne | Ne |
| Odebírat běžné členy a rušit čekající pozvánky | Vždy | Pokud může zvát členy | Jen vlastní pozvánky |
| Zvát členy a schvalovat žádosti o vstup | Vždy | Nastavitelné níže | Nastavitelné níže |
| Moderovat jakékoli vlákno, komentář nebo anketu ve skupině (správce vlákna všude) | Vždy | Vždy | Jen vlastní vlákna |
| Zakládat vlákna a ankety, posílat oznámení, přidávat hosty, vytvářet štítky a šablony | Vždy | Vždy | Nastavitelné níže |
| Číst, komentovat a hlasovat ve vláknech a anketách skupiny | Ano | Ano | Ano |

<!-- translation-section: group-permissions -->

## Oprávnění ve skupině

Na stránce skupiny otevři **Nastavení** a zvol **Oprávnění**, kde můžeš určit, kdo může zvát členy, co mohou dělat běžní členové a (u skupin, které nejsou tajné) zda mohou diskuse zahajovat i lidé, kteří nejsou členy.

![Nastavení oprávnění ve skupině](group_group_settings_permissions.png)

Pomocí nastavení **Kdo může zvát členy a schvalovat žádosti** vyber, zda pozvánky a žádosti o vstup vyřizují **Všichni členové**, **Moderátoři a správci skupiny**, nebo **Jen správci skupiny**. Když mají moderátoři povoleno zvát členy, mohou také odebírat běžné členy a rušit čekající pozvánky (správce skupiny nebo moderátory mohou odebírat pouze správci skupiny).

Další oprávnění určují, zda běžní členové mohou:

- Zvát hosty
- Posílat oznámení
- Vytvářet podskupiny
- Zahajovat a spravovat diskuse
- Vytvářet a spravovat štítky
- Upravovat nebo mazat komentáře, pokud to nastavení umožňuje
- Vytvářet návrhy a ankety
- Vytvářet šablony diskusí a anket

U skupin, které nejsou tajné, mohou správci skupiny povolit zahajování diskusí také lidem, kteří nejsou členy. Člověk, který není členem a zahájí diskusi, se stane hostem v daném vlákně, ale nestane se členem skupiny ani nezíská přístup k ostatním soukromým diskusím.

Nastavení **Správci mohou upravovat komentáře členů** umožňuje správcům skupiny upravovat obsah napsaný členy. Zapni ho pouze tehdy, pokud se tvoje skupina dohodla, že správci skupiny mají mít možnost měnit komentáře členů.

<!-- translation-section: changing-roles -->

## Změna role člena

Chceš-li změnit něčí roli, otevři na stránce skupiny kartu **Členové**, otevři nabídku akcí vedle jeho jména a v části **Role** vyber **Správce**, **Moderátor** nebo **Člen**.

Správci skupiny a moderátoři mohou také otevřít vlastní nabídku akcí a přejít na nižší roli. V podskupině, která není tajná, může správce nadřazené skupiny po vstupu do podskupiny otevřít vlastní nabídku akcí a vybrat **Správce**, aby se stal správcem podskupiny.
