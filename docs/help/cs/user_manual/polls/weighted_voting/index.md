---
sections:
  introduction: 566ce8dda668a638
  set-members-vote-weights: 2a3d29ebb9840017
  use-weighted-voting-in-a-poll: feddef738da4567d
  results: ab86e178359702a0
generated:
  introduction: 7e901ae76d30ea6d
  set-members-vote-weights: 34b49428058d247b
  use-weighted-voting-in-a-poll: 0c4a828f53efeea6
  results: ad252bdfef2afe4a
title: Vážené hlasování
title_source: 0b971991dfcacbab
title_generated: e3c8d29b358800f5
source_revision: c3468cd2cca41e549a30703466c65aedc94e697e
source_file: docs/help/en/user_manual/polls/weighted_voting/index.md
translated:
  provider: codex/gpt-6.1-sol
  'on': '2026-12-10'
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

V jedné anketě nelze současně používat vážené hlasování a [anonymní hlasování](/en/user_manual/polls/anonymous_voting).

Pokud chceš změnit váhu hlasu jednoho hlasujícího, vyber **Spravovat hlasující** a pak vyber váhu vedle jeho jména. Pokud chceš změnit váhy všech hlasujících, vyber **Nastavit všechny váhy hlasů**. Můžeš zkopírovat váhu hlasu každého člena ze skupiny nebo všem přiřadit stejnou hodnotu. Hlasující, kteří nejsou členy skupiny, dostanou váhu hlasu `1`.

![Tlačítko Spravovat hlasující v anketě](poll-manage-voters.png)

![Hlasující v anketě s individuálními vahami hlasů](poll-voter-weights.png)

<!-- translation-section: results -->

## Výsledky

Výsledky zobrazují vedle sebe běžné a vážené součty:

- Ankety typu Návrh a Výběr zobrazují **Hlasy** a **Vážené hlasy**.
- Ankety typu Hodnocení, Rozdělení a Seřazení zobrazují **Body** a **Vážené body**.

Graf zobrazuje vážený výsledek. Pokud chceš v grafu zobrazit jiný sloupec, vyber jeho záhlaví. Každý, kdo vidí hlasy, vidí i váhu hlasu každého hlasujícího.

U anket typu Návrh a Výběr zobrazuje řádek **Nehlasovali** ve sloupci **Hlasy** počet zbývajících hlasujících a ve sloupci **Vážené hlasy** zbývající váhu hlasů. Tyto sloupce a sloupec **% celkové oprávněné váhy hlasů** zahrnují do grafu i lidi, kteří ještě nehlasovali. Sloupec **% odevzdané váhy hlasů** ponechává řádek **Nehlasovali** prázdný a do grafu ho nezahrnuje.

Váhy hlasů se uplatňují také u [kvóra](/en/user_manual/polls/quorum) a [požadavků na podíl hlasů](/en/user_manual/polls/vote_share_requirements).

V příkladu níže Jamie hlasuje **Souhlasím** s váhou hlasu `2`. Tři lidé hlasují **Nesouhlasím** s vahami hlasů `1`, `0` a `0`. Dva lidé s vahami hlasů `2` a `1` ještě nehlasovali.

Možnost Souhlasím získala jeden ze čtyř odevzdaných hlasů, ale dvě třetiny odevzdané váhy hlasů. Hlasování se zúčastnila polovina celkové oprávněné váhy hlasů, takže kvóra 60 % nebylo dosaženo.

![Výsledek návrhu s hlasy a váženými hlasy](weighted-proposal-result.png)
