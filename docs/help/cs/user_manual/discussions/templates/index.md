---
sections:
  introduction: 9b2b30212a057b4b
  how-templates-are-used: 6bcbcf7d83cecae7
  choose-who-is-notified-by-default: efed718b93532a8f
  template-settings: ba3924bb6e9bb057
  example-bottle-trial-review: 2c5feb4748205c7d
  create-a-template: 2399eb2fe26ae39f
  save-an-existing-discussion-as-a-template: cc578f64df6c5ffb
  manage-the-template-list: a65135a80a6893e4
  share-templates-between-groups: 2bff30bad2a0eb4a
  let-members-create-templates: 567aab3252edd71f
  templates-for-non-members: ebaf610bf85e81a9
  related: 6f4cc2ccf8e709d3
generated:
  introduction: 439e100dedec6fbc
  how-templates-are-used: 483ed5260c8bddfd
  choose-who-is-notified-by-default: 406f1ee6d8307668
  template-settings: e8d23140be310dc4
  example-bottle-trial-review: abea59bc91f3b0b5
  create-a-template: b67508bd95456785
  save-an-existing-discussion-as-a-template: 578012392ffb72a6
  manage-the-template-list: 65439ebc978cf16c
  share-templates-between-groups: 1583438bcf71a591
  let-members-create-templates: 4ff14d49b14e9524
  templates-for-non-members: 4456582995956ad1
  related: 2206c694f1730aeb
title: Šablony diskusí
title_source: 5ac608aa42806d13
title_generated: 6c52b72322d7f352
source_revision: e644eea096d1edab6d0ad75029c649f2f098772c
source_file: docs/help/en/user_manual/discussions/templates/index.md
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-30'
---

<!-- translation-section: introduction -->

# Šablony diskusí

Šablony diskusí pomáhají tvé skupině zahajovat diskuse pokaždé stejným způsobem. Šablona může obsahovat název, kontext, štítky a pokyny pro osobu, která diskusi zahajuje. Nastavuje také výchozí hodnoty, například zda upozornit celou skupinu a které ankety nabídnout.

Každá nová diskuse ve skupině vychází ze šablony. Po výběru **Zahájit diskusi** Loomio zobrazí šablony skupiny. I **Prázdná šablona** je šablona, takže tvá skupina může upravit i její výchozí nastavení.

Šablony se hodí pro postupy, které tvá skupina opakuje, například hodnocení projektů, poradní procesy, přípravu schůzek, rozhodování o financování nebo schvalování dokumentů. Osoba, která diskusi zahajuje, může před jejím zahájením vše upravit.

<!-- translation-section: how-templates-are-used -->

## Jak se šablony používají

1. Člen na stránce skupiny vybere **Zahájit diskusi**.
2. Loomio zobrazí seznam viditelných šablon skupiny. U každé se zobrazuje název a podtitul.
3. Člen vybere šablonu. Loomio otevře formulář nové diskuse s údaji vyplněnými podle šablony.
4. V horní části formuláře se zobrazí nápověda k šabloně s pokyny.
5. Člen upraví název, kontext, štítky a seznam pozvaných a poté vybere **Zahájit diskusi**.

![Seznam šablon diskusí skupiny se šablonou Žádost o financování regaty](list.png)

Změna šablony ovlivní pouze diskuse zahájené po této změně. Diskuse, které už ze šablony vznikly, si ponechají svůj obsah i nastavení.

<!-- translation-section: choose-who-is-notified-by-default -->

## Vyber, kdo ve výchozím nastavení dostane oznámení

Nastavení **Pozvat** určuje, koho formulář nové diskuse ve výchozím nastavení pozve. Má dvě možnosti:

- **Všichni ve skupině**: skupina se zobrazí v poli **Pozvat** ve formuláři diskuse a při zahájení diskuse dostane každý člen oznámení.
- **Žádné**: pole **Pozvat** je zpočátku prázdné. Nikdo nedostane oznámení, pokud autor nepřidá konkrétní lidi.

Vestavěné šablony Loomia, včetně šablony **Prázdná šablona**, používají možnost **Všichni ve skupině**. Pokud tvá skupina nechce, aby každá nová diskuse upozorňovala všechny členy, uprav používané šablony a nastav **Pozvat** na **Žádné**.

![Formulář nové diskuse předvyplněný ze šablony Žádost o financování regaty](use.png)

Autor může seznam pozvaných před zahájením diskuse vždy změnit. Může odebrat skupinu, aby nikdo nedostal oznámení, nebo místo ní přidat konkrétní lidi. Toto nastavení ovlivňuje pouze oznámení. Členové skupiny mohou diskusi ve skupině stále najít a číst bez ohledu na to, kterou možnost zvolíš.

Skupina se do seznamu pozvaných přidá pouze tehdy, když má autor oprávnění upozornit celou skupinu. Správci skupiny a moderátoři to mohou udělat vždy. Členové to mohou udělat, pokud je zapnutá možnost [Členové mohou upozornit všechny ve skupině](/en/user_manual/groups/settings/permissions#members-can-notify-everyone-in-the-group).

<!-- translation-section: template-settings -->

## Nastavení šablony

Správci skupiny a moderátoři mohou šablonu upravit pomocí nabídky akcí vedle ní v seznamu šablon. Formulář obsahuje tato nastavení:

![Formulář nastavení šablony diskuse pro Žádost o financování regaty](form.png)

- **Název šablony**: krátký název zobrazený v seznamu šablon.
- **Podtitul šablony**: jeden řádek vysvětlující, kdy šablonu použít.
- **Nápověda k šabloně**: pokyny zobrazené v horní části formuláře nové diskuse. Vysvětli v nich postup a přidej odkazy na zdroje. Nejsou součástí diskuse.
- **Skupina**: určuje, zda šablona zahájí diskusi ve skupině, nebo přímou diskusi. Přímou diskusi vidí pouze lidé, kteří do ní byli pozváni.
- **Výchozí název**: název předvyplněný pro každou novou diskusi. Autor ho může upravit.
- **Ukázkový název**: příklad zobrazený v prázdném poli pro název. Použij ho, pokud by se výchozí název nehodil pro každou diskusi.
- **Štítky**: štítky přidané ke každé nové diskusi. Autor je může odebrat.
- **Kontext**: úvodní text diskuse. Pomocí nadpisů, otázek nebo odkazů naznač, co mají lidé napsat.
- **Pozvat**: určuje, zda ve výchozím nastavení pozvat všechny ve skupině. Viz [Vyber, kdo ve výchozím nastavení dostane oznámení](#choose-who-is-notified-by-default).
- **Šablony anket**: ankety doporučené pro tento postup. Jsou uvedené ve formuláři nové diskuse. Zobrazí se také jako první, když někdo v diskusi zahajuje anketu. Nespouštějí se automaticky.
- **Jen jedna anketa současně**: zabrání zahájení další ankety, dokud se aktuální anketa neuzavře. U nových šablon je tato možnost ve výchozím nastavení vypnutá.
- **Limit délky komentáře**: volitelná maximální délka komentářů.
- **Přílohy mohou přidávat jen správci**: v diskusích zahájených z této šablony mohou nové soubory a obrázky vložené do textu přidávat pouze správci skupiny, moderátoři a správci vlákna.

Výchozí název použij pouze tehdy, pokud bude stále výstižný. Jinak napiš ukázkový název, který autora vybídne k pojmenování konkrétního hodnocení, období, dokumentu nebo rozhodnutí.

<!-- translation-section: example-bottle-trial-review -->

## Příklad: žádost o financování regaty

Jachtařský klub All Hands Sailing Club používá standardní šablonu vždy, když některá flotila žádá o financování regaty. Šablona se jmenuje „Žádost o financování regaty“ a obsahuje výchozí název. Přidává štítek „Regata a financování“. Její kontext obsahuje souhrnnou tabulku rozpočtu a před hlasováním žádá o kontrolu rezerv pokladníkem. Doporučuje průzkum postojů a po něm Souhlas.

Tento postup se hodí jako šablona, protože účel a podklady zůstávají v každém cyklu stejné. Mění se pouze zjištění a rozhodnutí.

<!-- translation-section: create-a-template -->

## Vytvoř šablonu

Správci skupiny a moderátoři mohou v seznamu šablon vybrat **Nová šablona**. Vyber příklad z galerie Loomia nebo začni s prázdnou šablonou, potom ji uprav a ulož.

V galerii můžeš vyhledávat nebo filtrovat. Příklad se do tvé skupiny přidá až po uložení.

<!-- translation-section: save-an-existing-discussion-as-a-template -->

### Ulož existující diskusi jako šablonu

V nabídce akcí pod kontextem diskuse vyber **Uložit jako šablonu**. Nová šablona zachová název diskuse, kontext, štítky a nastavení vlákna. Přidej podnázev šablony, zkontroluj obsah a vyber **Uložit šablonu**. Uložená šablona se zobrazí v seznamu šablon skupiny.

Tuto akci mohou použít správci skupiny a moderátoři. Mohou ji použít i členové, pokud je zapnutá možnost [Členové mohou vytvářet šablony](/en/user_manual/groups/settings/permissions#members-can-create-templates). Akce je dostupná pro diskuse ve skupině.

<!-- translation-section: manage-the-template-list -->

## Spravuj seznam šablon

Při vytvoření skupiny Loomio přidá sadu šablon odpovídající typu skupiny. Zpočátku jsou viditelné pouze **Prázdná šablona** a **Zkušební diskuse**. Ostatní jsou skryté a správci skupiny je mohou znovu zobrazit.

Správci skupiny a moderátoři mohou pomocí nabídky akcí vedle šablony:

- upravit její obsah a nastavení;
- skrýt ji ze seznamu šablon;
- znovu ji zobrazit ze seznamu **Skryté šablony**;
- změnit pořadí viditelných šablon (pouze správci skupiny);
- exportovat ji jako soubor JSON; nebo
- ji smazat.

Skrytím šablonu zachováš pro pozdější použití. Smazáním šablony se nesmažou diskuse, které z ní vznikly.

<!-- translation-section: share-templates-between-groups -->

## Sdílej šablony mezi skupinami

V nabídce akcí šablony vyber **Exportovat JSON** a stáhni ji jako soubor. Pokud ji chceš použít v jiné skupině, vyber **Nová šablona** a potom **Importovat JSON**. Otevře se formulář s importovaným obsahem, který můžeš před uložením zkontrolovat.

Soubor neobsahuje odkazy na vlastní šablony anket. Tyto šablony anket exportuj a importuj samostatně.

<!-- translation-section: let-members-create-templates -->

## Umožni členům vytvářet šablony

Ve výchozím nastavení mohou šablony vytvářet a upravovat pouze správci skupiny a moderátoři. Správce skupiny může zapnout možnost [Členové mohou vytvářet šablony](/en/user_manual/groups/settings/permissions#members-can-create-templates) v části **Nastavení skupiny** → **Oprávnění**.

Když je tato možnost zapnutá, členové mohou vytvářet šablony diskusí a anket a spravovat své vlastní šablony. Správci skupiny a moderátoři mohou spravovat jakoukoli vlastní šablonu ve skupině. Šablona člena se po uložení zobrazí v seznamu šablon skupiny, proto se před zapnutím tohoto oprávnění dohodněte na pravidlech pojmenování a kontroly.

<!-- translation-section: templates-for-non-members -->

## Šablony pro nečleny

Pokud je zapnutá možnost **Nečlenové mohou zahajovat diskuse**, lidé mimo skupinu vybírají ze stejného seznamu šablon. Jejich formulář diskuse ve výchozím nastavení nikdy nepozve skupinu. Viz [Sbírej soukromé příspěvky](/en/user_manual/discussions/private_submissions).

<!-- translation-section: related -->

## Související

- [Šablony anket](/en/user_manual/polls/poll_templates)
