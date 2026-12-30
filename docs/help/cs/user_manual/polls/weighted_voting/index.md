---
sections:
  introduction: 566ce8dda668a638
  set-members-vote-weights: 8bd2b5e12c62cc9a
  use-weighted-voting-in-a-poll: 3ef6a6c6f756931c
  results: f42cf4ba1a8fe022
generated:
  introduction: 7e901ae76d30ea6d
  set-members-vote-weights: 537df39e83ee51af
  use-weighted-voting-in-a-poll: 2590366ded492693
  results: ebbb6dda72918368
title: Vážené hlasování
title_source: 0b971991dfcacbab
title_generated: e3c8d29b358800f5
source_revision: 5afc0e1e6af2d772c11f3fd94efc0a183d7c61af
source_file: docs/help/en/user_manual/polls/weighted_voting/index.md
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-30'
---

<!-- translation-section: introduction -->

# Vážené hlasování

Vážené hlasování umožňuje, aby některé hlasy měly větší vliv než jiné. Každému hlasujícímu se přiřadí váha hlasu. Například:

- Bytové společenství přidělí každé nemovitosti jeden hlas. Člen zastupující tři nemovitosti má váhu hlasu `3`.
- Pracovní družstvo uděluje hlasovací právo po určité době členství. Novější členové dostanou váhu hlasu `0`, takže se mohou zapojit do diskuse a vyzkoušet si hlasování bez ovlivnění výsledku.
- Společnost přiděluje akcionářům hlasy podle jejich vlastnického podílu. Osoba vlastnící 12,5 % akcií má váhu hlasu `12.5`.

<!-- translation-section: set-members-vote-weights -->

## Nastav váhy hlasů členů

Správce skupiny může otevřít kartu **Členové** dané skupiny, vybrat **Akce** a zvolit **Upravit váhy hlasů**. Zadej váhy (`0` nebo více, až na tři desetinná místa) vedle každého člena a vyber **Uložit váhy hlasu**. Konkrétního člena můžeš vyhledat podle jména nebo e-mailu, nebo vyber **Nastavit všechny váhy hlasu** a nastav výchozí váhu hlasu pro všechny ve skupině.

![Váhy hlasů členů skupiny](member-weights.png)

Váha hlasu člena se zkopíruje do každé ankety při jeho přidání. Pozdější změna této váhy neovlivní existující ankety.

<!-- translation-section: use-weighted-voting-in-a-poll -->

## Použij vážené hlasování v anketě

Ve formuláři ankety vyber **Použít vážené hlasování**. U jmenných anket můžeš vážené hlasování zapnout nebo vypnout i po zahájení hlasování (u anonymních anket se při zahájení hlasování uzamkne). Vypnutím se všechny váhy hlasů v anketě nastaví na `1` a veškeré vlastní váhy pro danou anketu se ztratí.

Pokud tvoje skupina používá vážené hlasování při pravidelném procesu, zapni **Použít vážené hlasování** v [šabloně ankety](/en/user_manual/polls/poll_templates). Ankety vytvořené z této šablony budou ve výchozím nastavení používat vážené hlasování.

![Nastavení Použít vážené hlasování v anketě](poll-setting.png)

Vážené hlasování funguje s těmito typy anket: [Návrh](/en/user_manual/polls/proposals), [Výběr z možností](/en/user_manual/polls/choose), [Rozdělení bodů](/en/user_manual/polls/allocate), [Hodnotící anketa](/en/user_manual/polls/score) a [Seřazení možností](/en/user_manual/polls/rank).

Vážené hlasování můžeš u těchto stejných typů anket zkombinovat s [anonymním hlasováním](/en/user_manual/polls/anonymous_voting). Když jsou zapnutá obě nastavení, nastav anketu takto:

1. V kroku 1 (**Podrobnosti**) zapni **Hlasy jsou anonymní** i **Použít vážené hlasování**.
2. V kroku 2 (**Hlasující**) vyber, kdo bude hlasovat.
3. V kroku 3 (**Otevření a uzavření**) vyber **Uložit jako koncept (otevřít později)**, pokud potřebuješ upravit jednotlivé váhy hlasů nad rámec výchozího nastavení skupiny.
4. U konceptu ankety otevři **Spravovat hlasující**, uprav jednotlivé váhy, odeber hlasující nebo exportuj seznam hlasujících ke kontrole před zahájením hlasování a pak vyber **Otevřít hlasování**.

Po zahájení hlasování se váhy hlasů trvale uzamknou a každý hlas se přičte přímo k váženým součtům, místo aby se uložil jako jednotlivý hlas. Výsledky zobrazují pouze vážené součty, bez počtu hlasujících u jednotlivých možností.

I když je anonymní vážená anketa otevřená, můžeš v **Spravovat hlasující** stále přidávat hlasující. Každý hlasující přidaný po otevření dostane svou aktuální váhu hlasu ve skupině (nebo `1`, pokud není členem skupiny) a tuto váhu už pak v anketě nelze změnit. Pokud se někdo připojí ke skupině až po zahájení hlasování a potřebuje vlastní váhu, nastav mu ji na stránce skupiny **Členové** ještě před přidáním do ankety a nech nezaškrtnutou možnost **Přidělit hlas také lidem, kteří se ke skupině připojí později**, aby nebyl automaticky přidán s váhou `1`.

Vyber **Spravovat hlasující** a pak vyber váhu vedle něčího jména, pokud chceš změnit váhu jednoho hlasujícího, nebo vyber **Nastavit všechny váhy hlasu**, pokud chceš změnit váhy všech. Můžeš zkopírovat váhu hlasu každého člena ze skupiny nebo všem přiřadit stejnou hodnotu. Hlasující, kteří nejsou členy skupiny, dostanou váhu hlasu `1`. U anonymních vážených anket lze váhy hlasů měnit pouze před zahájením hlasování.

![Hlasující v anketě s individuálními vahami hlasů](poll-voter-weights.png)

<!-- translation-section: results -->

## Výsledky

U jmenných anket zobrazují výsledky vedle sebe běžné a vážené součty:

- Ankety typu Návrh a Výběr z možností zobrazují **Hlasy** a **Vážené hlasy**.
- Ankety typu Rozdělení bodů, Hodnotící anketa a Seřazení možností zobrazují **Body** a **Vážené body**.

U anonymních vážených anket zobrazují výsledky pouze vážené součty a procenta, aby nebylo možné kombinovat počty hlasujících u jednotlivých možností s váženými součty a identifikovat tak jednotlivé hlasující. Ankety typu Rozdělení bodů a Seřazení možností také vynechávají průměry u jednotlivých možností; Hodnotící ankety si ponechávají vážené průměry.

Graf zobrazuje vážený výsledek. Pokud chceš v grafu zobrazit jiný sloupec, vyber jeho záhlaví. U jmenných anket vidí váhu hlasu každého hlasujícího každý, kdo vidí hlasy. U uzavřených anonymních vážených anket, jakmile se zúčastní dostatek různých hlasujících, vidí každý člen skupiny, hlasující v anketě i správce ankety uzamčenou váhu hlasu každého hlasujícího, takže si kdokoli může zkontrolovat součty; pod touto hranicí vidí každý hlasující pouze svou vlastní váhu. Jak ověřit přidělené, odevzdané a neodevzdané váhy hlasů najdeš v části [Audit výsledků ankety](/en/user_manual/polls/auditing_results).

U anket typu Návrh a Výběr z možností zobrazuje řádek **Nehlasovali** ve sloupci **Hlasy** počet zbývajících hlasujících a ve sloupci **Vážené hlasy** zbývající váhu hlasů. Tyto sloupce a sloupec **% váhy oprávněných hlasů** zahrnují do grafu i lidi, kteří ještě nehlasovali. Sloupec **% váhy odevzdaných hlasů** ponechává řádek **Nehlasovali** prázdný a do grafu ho nezahrnuje.

Váhy hlasů se uplatňují také u [kvóra](/en/user_manual/polls/quorum) a [požadavků na podíl hlasů](/en/user_manual/polls/vote_share_requirements).

V příkladu níže Mateo hlasuje **Souhlasím** s váhou hlasu `2`. Tři lidé hlasují **Nesouhlasím** s vahami hlasů `1`, `0` a `0`. Dva lidé s vahami hlasů `2` a `1` ještě nehlasovali.

Možnost Souhlasím získala jeden ze čtyř odevzdaných hlasů, ale dvě třetiny odevzdané váhy hlasů. Hlasování se zúčastnila polovina celkové oprávněné váhy hlasů, takže kvóra 60 % nebylo dosaženo.

![Výsledek návrhu s hlasy a váženými hlasy](weighted-proposal-result.png)
