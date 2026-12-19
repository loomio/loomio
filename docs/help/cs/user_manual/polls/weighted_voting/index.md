---
sections:
  introduction: 566ce8dda668a638
  set-members-vote-weights: 2a3d29ebb9840017
  use-weighted-voting-in-a-poll: 72010f67038b04c9
  results: cbb438f53925b3c1
generated:
  introduction: 7e901ae76d30ea6d
  set-members-vote-weights: 34b49428058d247b
  use-weighted-voting-in-a-poll: b7d70be983f53574
  results: fcf4962909b6c474
title: Vážené hlasování
title_source: 0b971991dfcacbab
title_generated: e3c8d29b358800f5
source_revision: 8100bfb740fe27d0aa2d4bfad5105eb8cf6c0cbe
source_file: docs/help/en/user_manual/polls/weighted_voting/index.md
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-19'
---

<!-- translation-section: introduction -->

# Vážené hlasování

Vážené hlasování umožňuje, aby některé hlasy měly větší vliv než jiné. Každému hlasujícímu se přiřadí váha hlasu. Například:

- Bytové společenství přidělí každé nemovitosti jeden hlas. Člen zastupující tři nemovitosti má váhu hlasu `3`.
- Pracovní družstvo uděluje hlasovací právo po určité době členství. Novější členové dostanou váhu hlasu `0`, takže se mohou zapojit do diskuse a vyzkoušet si hlasování bez ovlivnění výsledku.
- Společnost přiděluje akcionářům hlasy podle jejich vlastnického podílu. Osoba vlastnící 12,5 % akcií má váhu hlasu `12.5`.

<!-- translation-section: set-members-vote-weights -->

## Nastav váhy hlasů členů

Správce skupiny může otevřít stránku **Členové** dané skupiny a vybrat **Upravit váhy hlasů**. Zadej váhy (`0` nebo více, až na tři desetinná místa) a vyber **Uložit váhy hlasů**. Konkrétního člena můžeš vyhledat podle jména nebo e-mailu. Pokud chceš všem členům přiřadit stejnou váhu, vyber **Nastavit všechny váhy hlasů**.

![Váhy hlasů členů skupiny](member-weights.png)

Váha hlasu člena se zkopíruje do každé ankety při jeho přidání. Pozdější změna této váhy neovlivní existující ankety.

<!-- translation-section: use-weighted-voting-in-a-poll -->

## Použij vážené hlasování v anketě

Ve formuláři ankety otevři **Další nastavení** a vyber **Použít vážené hlasování**. Vážené hlasování můžeš zapnout nebo vypnout i po zahájení hlasování. Vypnutím se všechny váhy hlasů v anketě nastaví na `1` a veškeré vlastní váhy pro danou anketu se ztratí.

Pokud tvoje skupina používá vážené hlasování při pravidelném procesu, zapni **Použít vážené hlasování** v [šabloně ankety](/en/user_manual/polls/poll_templates). Ankety vytvořené z této šablony budou ve výchozím nastavení používat vážené hlasování.

![Nastavení Použít vážené hlasování v anketě](poll-setting.png)

Vážené hlasování funguje s těmito typy anket: [Návrh](/en/user_manual/polls/proposals), [Výběr](/en/user_manual/polls/choose), [Hodnocení](/en/user_manual/polls/score), [Rozdělení](/en/user_manual/polls/allocate) a [Seřazení](/en/user_manual/polls/rank).

Vážené hlasování můžeš u těchto stejných typů anket zkombinovat s [anonymním hlasováním](/en/user_manual/polls/anonymous_voting). Když jsou zapnutá obě nastavení, Loomio po zahájení hlasování uzamkne váhy hlasů a každý hlas přičte přímo k váženým součtům, místo aby ukládalo jednotlivé hlasy. Výsledky zobrazují pouze vážené součty, bez počtu hlasujících u jednotlivých možností.

U jmenných anket vyber **Spravovat hlasující** a pak vyber váhu vedle něčího jména, pokud chceš změnit váhu jednoho hlasujícího, nebo vyber **Nastavit všechny váhy hlasu**, pokud chceš změnit váhy všech. Můžeš zkopírovat váhu hlasu každého člena ze skupiny nebo všem přiřadit stejnou hodnotu. Hlasující, kteří nejsou členy skupiny, dostanou váhu hlasu `1`.

![Hlasující v anketě s individuálními vahami hlasů](poll-voter-weights.png)

<!-- translation-section: results -->

## Výsledky

U jmenných anket zobrazují výsledky vedle sebe běžné a vážené součty:

- Ankety typu Návrh a Výběr zobrazují **Hlasy** a **Vážené hlasy**.
- Ankety typu Hodnocení, Rozdělení a Seřazení zobrazují **Body** a **Vážené body**.

U anonymních vážených anket zobrazují výsledky pouze vážené součty a procenta, aby nebylo možné kombinovat počty hlasujících u jednotlivých možností s váženými součty a identifikovat tak jednotlivé hlasující.

Graf zobrazuje vážený výsledek. Pokud chceš v grafu zobrazit jiný sloupec, vyber jeho záhlaví. Každý, kdo vidí hlasy, vidí i váhu hlasu každého hlasujícího.

U anket typu Návrh a Výběr zobrazuje řádek **Nehlasovali** ve sloupci **Hlasy** počet zbývajících hlasujících a ve sloupci **Vážené hlasy** zbývající váhu hlasů. Tyto sloupce a sloupec **% váhy oprávněných hlasů** zahrnují do grafu i lidi, kteří ještě nehlasovali. Sloupec **% váhy odevzdaných hlasů** ponechává řádek **Nehlasovali** prázdný a do grafu ho nezahrnuje.

Váhy hlasů se uplatňují také u [kvóra](/en/user_manual/polls/quorum) a [požadavků na podíl hlasů](/en/user_manual/polls/vote_share_requirements).

V příkladu níže Mateo hlasuje **Souhlasím** s váhou hlasu `2`. Tři lidé hlasují **Nesouhlasím** s vahami hlasů `1`, `0` a `0`. Dva lidé s vahami hlasů `2` a `1` ještě nehlasovali.

Možnost Souhlasím získala jeden ze čtyř odevzdaných hlasů, ale dvě třetiny odevzdané váhy hlasů. Hlasování se zúčastnila polovina celkové oprávněné váhy hlasů, takže kvóra 60 % nebylo dosaženo.

![Výsledek návrhu s hlasy a váženými hlasy](weighted-proposal-result.png)
