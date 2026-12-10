---
sections:
  introduction: 9b2b30212a057b4b
  how-templates-are-used: 7d5681170fe9911e
  choose-who-is-notified-by-default: e9fe4c939442f514
  template-settings: ca90bf418e92f5b5
  example-bottle-trial-review: 20009020c0b68fdf
  create-a-template: 223eee427ebb52bb
  save-an-existing-discussion-as-a-template: f858067aab6e4b9b
  manage-the-template-list: 9a4957687be2b34d
  share-templates-between-groups: 2bff30bad2a0eb4a
  let-members-create-templates: 0cfd990ff48a1a09
  templates-for-non-members: ebaf610bf85e81a9
  related: 6f4cc2ccf8e709d3
generated:
  introduction: 439e100dedec6fbc
  how-templates-are-used: 5738667a1e892425
  choose-who-is-notified-by-default: 82a2149a3a0540a6
  template-settings: 4732d7bde2e2c667
  example-bottle-trial-review: 98f3e09e6df5155c
  create-a-template: c26652d08960012f
  save-an-existing-discussion-as-a-template: 073f4a526fbf9fa0
  manage-the-template-list: 5a7505bb5aecf66d
  share-templates-between-groups: 1583438bcf71a591
  let-members-create-templates: 722fb36c8d4bb31c
  templates-for-non-members: 4456582995956ad1
  related: 2206c694f1730aeb
title: Šablony diskusí
title_source: 5ac608aa42806d13
title_generated: 6c52b72322d7f352
source_revision: c3468cd2cca41e549a30703466c65aedc94e697e
source_file: docs/help/en/user_manual/discussions/templates/index.md
translated:
  provider: codex/gpt-6.1-sol
  'on': '2026-12-10'
---

<!-- translation-section: introduction -->

# Šablony diskusí

Šablony diskusí pomáhají tvé skupině zahajovat diskuse pokaždé stejným způsobem. Šablona může obsahovat název, kontext, štítky a pokyny pro osobu, která diskusi zahajuje. Nastavuje také výchozí hodnoty, například zda upozornit celou skupinu a které ankety nabídnout.

Každá nová diskuse ve skupině vychází ze šablony. Po výběru **Zahájit diskusi** Loomio zobrazí šablony skupiny. I **Prázdná šablona** je šablona, takže tvá skupina může upravit i její výchozí nastavení.

Šablony se hodí pro postupy, které tvá skupina opakuje, například hodnocení projektů, poradní procesy, přípravu schůzek, rozhodování o financování nebo schvalování dokumentů. Osoba, která diskusi zahajuje, může před jejím zahájením vše upravit.

<!-- translation-section: how-templates-are-used -->

## Jak se šablony používají

1. Člen na stránce skupiny vybere **Zahájit diskusi**.
2. Loomio zobrazí seznam viditelných šablon skupiny. U každé se zobrazuje název a podnázev.
3. Člen vybere šablonu. Loomio otevře formulář nové diskuse s údaji vyplněnými podle šablony.
4. V horní části formuláře se zobrazí nápověda šablony s pokyny.
5. Člen upraví název, kontext, štítky a seznam pozvaných a poté vybere **Zahájit diskusi**.

![](list.png)

Změna šablony ovlivní pouze diskuse zahájené po této změně. Diskuse, které už ze šablony vznikly, si ponechají svůj obsah i nastavení.

<!-- translation-section: choose-who-is-notified-by-default -->

## Vyber, kdo ve výchozím nastavení dostane oznámení

Nastavení **Pozvat** určuje, koho formulář nové diskuse ve výchozím nastavení pozve. Má dvě možnosti:

- **Všichni ve skupině**: skupina se zobrazí v poli **Pozvat** ve formuláři diskuse a při zahájení diskuse dostane každý člen oznámení.
- **Žádné**: pole **Pozvat** je zpočátku prázdné. Nikdo nedostane oznámení, pokud autor nepřidá konkrétní lidi.

Vestavěné šablony Loomia včetně **Prázdné šablony** používají možnost **Všichni ve skupině**. Pokud tvá skupina nechce, aby každá nová diskuse upozorňovala všechny členy, uprav používané šablony a nastav **Pozvat** na **Žádné**.

![](use.png)

Autor může seznam pozvaných před zahájením diskuse vždy změnit. Může odebrat skupinu, aby nikdo nedostal oznámení, nebo místo ní přidat konkrétní lidi. Toto nastavení ovlivňuje pouze oznámení. Členové skupiny mohou diskusi ve skupině stále najít a číst bez ohledu na to, kterou možnost zvolíš.

Skupina se do seznamu pozvaných přidá pouze tehdy, když má autor oprávnění upozornit celou skupinu. Správci skupiny to mohou udělat vždy. Členové to mohou udělat, pokud je v oprávněních skupiny zapnutá možnost **Členové mohou upozornit všechny ve skupině**.

<!-- translation-section: template-settings -->

## Nastavení šablony

Správci skupiny mohou šablonu upravit pomocí nabídky akcí vedle ní v seznamu šablon. Formulář obsahuje tato nastavení:

![](form.png)

- **Název šablony**: krátký název zobrazený v seznamu šablon.
- **Podnázev šablony**: jeden řádek vysvětlující, kdy šablonu použít.
- **Nápověda šablony**: pokyny zobrazené v horní části formuláře nové diskuse. Vysvětli v nich postup a přidej odkazy na zdroje. Nejsou součástí diskuse.
- **Skupina**: určuje, zda šablona zahájí diskusi ve skupině, nebo přímou diskusi. Přímou diskusi vidí pouze lidé, kteří do ní byli pozváni.
- **Výchozí název**: název předvyplněný pro každou novou diskusi. Autor ho může upravit.
- **Ukázkový název**: příklad zobrazený v prázdném poli pro název. Použij ho, pokud by se výchozí název nehodil pro každou diskusi.
- **Štítky**: štítky přidané ke každé nové diskusi. Autor je může odebrat.
- **Kontext**: úvodní text diskuse. Pomocí nadpisů, otázek nebo odkazů naznač, co mají lidé napsat.
- **Pozvat**: určuje, zda ve výchozím nastavení pozvat všechny ve skupině. Viz [Vyber, kdo ve výchozím nastavení dostane oznámení](#choose-who-is-notified-by-default).
- **Šablony anket**: ankety doporučené pro tento postup. Jsou uvedené ve formuláři nové diskuse. Zobrazí se také jako první, když někdo v diskusi zahajuje anketu. Nespouštějí se automaticky.
- **Pouze jedna anketa současně**: zabrání zahájení další ankety, dokud se aktuální anketa neuzavře. U nových šablon je tato možnost ve výchozím nastavení vypnutá.
- **Limit délky komentářů**: volitelná maximální délka komentářů.
- **Pouze správci mohou přidávat přílohy**: v diskusích zahájených z této šablony mohou nové soubory a obrázky vložené do textu přidávat pouze správci vlákna a správci skupiny.

Výchozí název použij pouze tehdy, pokud bude stále výstižný. Jinak napiš ukázkový název, který autora vybídne k pojmenování konkrétního hodnocení, období, dokumentu nebo rozhodnutí.

<!-- translation-section: example-bottle-trial-review -->

## Příklad: vyhodnocení zkušebního provozu vratných lahví

Družstvo Oatmilk Cooperative po každém cyklu vyhodnocuje zkušební provoz vratných lahví. Jeho šablona se jmenuje „Vyhodnocení zkušebního provozu lahví“ a obsahuje výchozí název. Přidává štítek „Zkušební provoz lahví“. Kontext žádá členy, aby si přečetli týdenní zprávu a zvážili míru vracení lahví, záznamy o mytí, zpětnou vazbu z kaváren a náklady na dopravu. Doporučuje průzkum postojů a po něm Souhlas.

Tento postup se hodí jako šablona, protože účel a podklady zůstávají v každém cyklu stejné. Mění se pouze zjištění a rozhodnutí.

<!-- translation-section: create-a-template -->

## Vytvoř šablonu

Správci skupiny mohou v seznamu šablon vybrat **Nová šablona**. Vyber příklad z galerie Loomia nebo začni s prázdnou šablonou, potom ji uprav a ulož.

V galerii můžeš vyhledávat nebo filtrovat. Příklad se do tvé skupiny přidá až po uložení.

<!-- translation-section: save-an-existing-discussion-as-a-template -->

### Ulož existující diskusi jako šablonu

V nabídce akcí pod kontextem diskuse vyber **Uložit jako šablonu**. Nová šablona zachová název diskuse, kontext, štítky a nastavení vlákna. Přidej podnázev šablony, zkontroluj obsah a vyber **Uložit šablonu**. Uložená šablona se zobrazí v seznamu šablon skupiny.

Tuto akci mohou použít správci skupiny. Mohou ji použít i členové, pokud je zapnutá možnost **Členové mohou vytvářet šablony**. Akce je dostupná pro diskuse ve skupině.

<!-- translation-section: manage-the-template-list -->

## Spravuj seznam šablon

Při vytvoření skupiny Loomio přidá sadu šablon odpovídající typu skupiny. Zpočátku jsou viditelné pouze **Prázdná šablona** a **Zkušební diskuse**. Ostatní jsou skryté a správci skupiny je mohou znovu zobrazit.

Správci skupiny mohou pomocí nabídky akcí vedle šablony:

- upravit její obsah a nastavení;
- skrýt ji ze seznamu šablon;
- znovu ji zobrazit ze seznamu **Skryté šablony**;
- změnit pořadí viditelných šablon;
- exportovat ji jako soubor JSON; nebo
- ji smazat.

Skrytím šablonu zachováš pro pozdější použití. Smazáním šablony se nesmažou diskuse, které z ní vznikly.

<!-- translation-section: share-templates-between-groups -->

## Sdílej šablony mezi skupinami

V nabídce akcí šablony vyber **Exportovat JSON** a stáhni ji jako soubor. Pokud ji chceš použít v jiné skupině, vyber **Nová šablona** a potom **Importovat JSON**. Otevře se formulář s importovaným obsahem, který můžeš před uložením zkontrolovat.

Soubor neobsahuje odkazy na vlastní šablony anket. Tyto šablony anket exportuj a importuj samostatně.

<!-- translation-section: let-members-create-templates -->

## Umožni členům vytvářet šablony

Ve výchozím nastavení mohou šablony vytvářet a upravovat pouze správci skupiny. Správce skupiny může zapnout možnost **Členové mohou vytvářet šablony** v části **Nastavení skupiny** → **Oprávnění**.

Když je tato možnost zapnutá, členové mohou vytvářet šablony diskusí a anket a upravovat své vlastní šablony. Správci skupiny mohou upravovat všechny šablony ve skupině. Šablona člena se po uložení zobrazí v seznamu šablon skupiny, proto se před zapnutím tohoto oprávnění dohodněte na pravidlech pojmenování a kontroly.

<!-- translation-section: templates-for-non-members -->

## Šablony pro nečleny

Pokud je zapnutá možnost **Nečlenové mohou zahajovat diskuse**, lidé mimo skupinu vybírají ze stejného seznamu šablon. Jejich formulář diskuse ve výchozím nastavení nikdy nepozve skupinu. Viz [Sbírej soukromé příspěvky](/en/user_manual/discussions/private_submissions).

<!-- translation-section: related -->

## Související

- [Šablony anket](/en/user_manual/polls/poll_templates)
