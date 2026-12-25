---
sections:
  introduction: 05ae0f035d460a8e
  before-voting-opens: f56fb30c73868f11
  who-can-audit: c52a5739e25323a3
  named-polls: 1c031f4364750ee4
  anonymous-unweighted-polls: d645049b156b2894
  anonymous-weighted-polls: b1c780398a60ccaf
  stv-elections: 346cdb2c4af823b4
  scope-of-audit: 0fbf2477c62a6e0e
  auditing-tools: a19d0b541fb1e397
generated:
  introduction: 11376e3369f99d57
  before-voting-opens: fde4008b43b53e0d
  who-can-audit: d951f5b4106164f0
  named-polls: e1f5bf6652afb142
  anonymous-unweighted-polls: 78e227b160a9638e
  anonymous-weighted-polls: 664d520cf1ef5716
  stv-elections: 691ccd5ab2cded52
  scope-of-audit: 4618c99dd33ba795
  auditing-tools: 96f1cf9637280e7c
title: Audit výsledků ankety
title_source: e2e498696f185576
title_generated: 7a4e54f08b88d7e4
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-26'
source_revision: d3547696230b4d7f4ecefb4154ac0b1b979c96d6
source_file: docs/help/en/user_manual/polls/auditing_results/index.md
---

<!-- translation-section: introduction -->

# Audit výsledků ankety

<!-- seo-description: Jak ověřit oprávněné hlasující, uzamčené váhy hlasů, součty účasti a výsledky u jmenovitých, anonymních, vážených anket a voleb STV v Loomiu. -->

Loomio poskytuje členům a správcům vestavěné nástroje, díky kterým lze zkontrolovat, kdo měl právo hlasovat, potvrdit, že součty přidělených, odevzdaných a neodevzdaných hlasů sedí, a ověřit zveřejněné výsledky.

Jak daleko lze při auditu zajít, závisí na tom, zda je anketa jmenovitá nebo [anonymní](/en/user_manual/polls/anonymous_voting), zda je zapnuté [vážené hlasování](/en/user_manual/polls/weighted_voting) a zda jde o [Volby (STV)](/en/user_manual/polls/stv).

<!-- translation-section: auditing-tools -->

## Nástroje pro audit

Většina auditů využívá dvě místa v Loomiu – stránku **Hlasy** a tabulkové exporty ankety – spolu se dvěma volitelnými exporty pro kontrolu před hlasováním a volby STV:

- **Stránka Hlasy (`View votes`):** Zobrazuje součty přidělených, odevzdaných a neodevzdaných hlasů (včetně součtů vah hlasů u vážených anket), uvádí každého oprávněného hlasujícího včetně toho, kdo jej pozval a kdy se připojil, označuje všechny přidané po zahájení hlasování (**Přidáno po zahájení**) a umožňuje vyhledávat nebo filtrovat podle **Hlasovali** a **Nehlasovali**.
- **Tabulkové exporty (`XLSX` a `CSV`):** Jsou dostupné ze stránky **Zobrazit hlasy** nebo z nabídky ankety po uzavření hlasování (nebo kdykoli jsou u jmenovitých anket viditelné výsledky). Každý soubor obsahuje tři části nebo listy: **Anketa** (nastavení, časy otevření a uzavření, kvórum a součty přidělených, odevzdaných a neodevzdaných hlasů), **Možnosti** (vypočítané výsledky) a **Hlasy** (jmenovité ankety) nebo **Hlasující** (uzavřené anonymní ankety), takže součty můžeš zkontrolovat přímo v Excelu nebo Tabulkách Google.
- **Export seznamu hlasujících před hlasováním (`XLSX` a `CSV`):** Je dostupný správcům ankety v části **Spravovat hlasující** před uzavřením ankety, aby mohl skrutátor nebo druhý správce před zahájením hlasování zkontrolovat oprávněné hlasující a nastavené váhy hlasů. Nikdy neobsahuje informaci o tom, zda někdo hlasoval, ani žádné výsledky.
- **Export hlasovacích lístků BLT (pouze Volby / STV):** Je dostupný ze stránky **Zobrazit hlasy** nebo z nabídky ankety po uzavření voleb STV. Obsahuje seskupená pořadí kandidátů bez identit hlasujících, takže kdokoli může volby přepočítat v nezávislém nástroji pro sčítání STV.

<!-- translation-section: who-can-audit -->

## Kdo může provádět audit

Každý, kdo může zobrazit výsledky uzavřené ankety, může otevřít **Zobrazit hlasy** a stáhnout její export ve formátu **XLSX** nebo **CSV** (a export **BLT** pro volby STV).

- **Stav účasti (kdo hlasoval):** U anonymních anket se údaj o tom, zda jednotliví lidé hlasovali (`vote_cast`), zobrazí až ve chvíli, kdy se zúčastní dostatek různých lidí: alespoň kvórum ankety (měřeno v počtu hlasujících), jinak alespoň polovina oprávněných hlasujících, a nikdy méně než tři hlasující.
- **Individuální váhy hlasů:** U jmenovitých vážených anket vidí váhu každého hlasujícího každý, kdo může zobrazit hlasy. U uzavřených anonymních vážených anket mají správci i členové stejný přístup k výsledkům a datům pro audit: jakmile je dosažen práh účasti, každý člen skupiny, hlasující v anketě i správce ankety vidí uzamčenou váhu každého hlasujícího, takže kdokoli může fungovat jako skrutátor a ověřit vážené součty. Pod tímto prahem vidí každý hlasující pouze svou vlastní váhu. Návštěvníci, kteří nejsou ani členy skupiny, ani hlasujícími ve veřejné anketě, vidí pouze jména.
- **E-mailové adresy:** Zobrazují se pouze správcům skupiny pro rozlišení osob se stejným jménem.

<!-- translation-section: before-voting-opens -->

## Před zahájením hlasování

U formálních hlasování, výborů nebo výročních valných hromad připrav a ulož seznam hlasujících ještě před začátkem hlasování:

1. Vytvoř anketu a vyber **Uložit jako koncept (otevřít později)** nebo naplánuj budoucí čas zahájení ve 3. kroku (**Otevření a uzavření**).
2. Otevři **Spravovat hlasující**, zkontroluj oprávněné hlasující a uprav případné individuální váhy hlasů.
3. Vyber **Exportovat seznam hlasujících (XLSX)** nebo **Exportovat seznam hlasujících (CSV)** a ulož si kopii oprávněných hlasujících a jejich nastavených vah ještě před zahájením hlasování.
4. Nech skrutátora nebo druhého správce zkontrolovat exportovaný seznam a potvrdit celkovou přidělenou váhu hlasů.
5. Jakmile je seznam odsouhlasený, zahaj hlasování.

U anonymních anket se po zahájení hlasování trvale uzamkne anonymita, vážené hlasování, odebírání hlasujících i stávající váhy hlasů. Správci mohou během hlasování stále přidávat nové hlasující a kdykoli před uzavřením exportovat aktuální seznam hlasujících; seznam hlasujících exportovaný před uzavřením nikdy neobsahuje informaci o tom, zda někdo hlasoval, ani žádné výsledky.

<!-- translation-section: named-polls -->

## Audit jmenovitých anket

Jmenovité ankety zaznamenávají totožnost každého hlasujícího společně s jeho volbami, časovými razítky a váhou hlasu.

1. Po uzavření ankety stáhni export **XLSX** (nebo **CSV**).
2. Na listu **Hlasy** ověř, že každý řádek odpovídá oprávněnému hlasujícímu, a zkontroluj jeho `vote_weight` (u vážených anket).
3. Spočítej řádky s časovým razítkem `cast_at` a ověř, že celkový počet odpovídá hodnotě `vote_count_cast` na listu **Anketa**. U vážených anket sečti `vote_weight` pro odevzdané a neodevzdané řádky a ověř, že odpovídají hodnotám `vote_weight_cast` a `vote_weight_uncast`.
4. Přepočítej součet každé možnosti přímo ze sloupců jednotlivých možností na listu **Hlasy** (u vážených anket vynásob každou volbu hodnotou `vote_weight`) a porovnej výsledek s listem **Možnosti**.

<!-- translation-section: anonymous-unweighted-polls -->

## Audit anonymních nevážených anket

Anonymní nevážené ankety ukládají oddělené hlasovací lístky bez totožnosti hlasujících, časových razítek a pořadí odevzdání. Exporty obsahují seznam účasti a souhrnné součty za jednotlivé možnosti bez jednotlivých hlasovacích lístků.

1. Po uzavření ankety stáhni export **XLSX** (nebo **CSV**).
2. Na listu **Hlasující** ověř oprávněné hlasující a zkontroluj všechny hlasující označené jako `added_after_open`.
3. Pokud je splněn práh účasti, spočítej řádky s `vote_cast = TRUE` a `vote_cast = FALSE` a ověř, že odpovídají hodnotám `vote_count_cast`, `vote_count_uncast` a `vote_count_eligible` na listu **Anketa**.
4. Na listu **Možnosti** porovnej součty možností s hodnotou `vote_count_cast`:
   - **Návrh** a **výběr z možností s jednou volbou:** Součet hlasů pro jednotlivé možnosti plus **Nic z uvedeného** (pokud je zapnuto) se rovná `vote_count_cast`.
   - **Výběr z možností s více volbami:** Počet hlasů pro každou možnost je nejvýše `vote_count_cast` a celkový počet voleb leží v rozmezí minimálního a maximálního limitu voleb ankety vynásobeného hodnotou `vote_count_cast`.
   - **Rozdělení bodů:** Celkový počet bodů napříč všemi možnostmi je nejvýše `points_per_voter × vote_count_cast`.
   - **Hodnoticí anketa:** Celkové skóre každé možnosti leží mezi `score_min × vote_count_cast` a `score_max × vote_count_cast`.
   - **Seřazení možností:** Pokud každý hlasující seřadí stejný počet možností `n`, celkový počet bodů napříč všemi možnostmi se rovná `vote_count_cast × n × (n + 1) ÷ 2`.

<!-- translation-section: anonymous-weighted-polls -->

## Audit anonymních vážených anket

U anonymních vážených anket Loomio nikdy neukládá jednotlivé vážené hlasovací lístky ani počty hlasujících pro jednotlivé možnosti. Uložení hlasovacího lístku spolu s charakteristickou váhou (například `12.375`) nebo spárování počtů hlasujících u možností s váženými součty by mohlo odhalit, jak konkrétní lidé hlasovali. Místo toho se každý hlas při odevzdání přičte přímo k váženým součtům vybraných možností.

1. Porovnej seznam hlasujících před zahájením (pokud byl exportován před otevřením hlasování) s listem **Hlasující** v uzavřeném exportu **XLSX** nebo **CSV** a ověř, že se stávající váhy nezměnily, a zjisti případné později přidané hlasující (`added_after_open = TRUE`).
2. Na listu **Hlasující** ověř jak počty hlasujících, tak součty vah:
   - Spočítej řádky `vote_cast = TRUE` a `vote_cast = FALSE` a porovnej je s hodnotami `vote_count_cast` a `vote_count_uncast` na listu **Anketa**.
   - Sečti `vote_weight` u řádků s `vote_cast = TRUE` a ověř, že se rovná `vote_weight_cast`.
   - Sečti `vote_weight` u řádků s `vote_cast = FALSE` a ověř, že se rovná `vote_weight_uncast`.
   - Ověř, že platí `vote_weight_cast + vote_weight_uncast = vote_weight_eligible`.
3. Na listu **Možnosti** porovnej vážený sloupec `score` s hodnotou `vote_weight_cast`:
   - **Návrh** a **výběr z možností s jednou volbou:** Součet vážených skóre možností plus `vote_weight_none_of_the_above` (pokud je zapnuto) se rovná `vote_weight_cast`.
   - **Výběr z možností s více volbami:** Vážené skóre každé možnosti je nejvýše `vote_weight_cast` a součet vážených skóre možností leží v rozmezí `[choice_count_min, choice_count_max] × vote_weight_cast`.
   - **Rozdělení bodů:** Součet vážených skóre možností je nejvýše `points_per_voter × vote_weight_cast`.
   - **Hodnoticí anketa:** Vážený průměr (`average`) každé možnosti leží mezi `score_min` a `score_max` a její vážené `score` leží mezi `score_min × vote_weight_cast` a `score_max × vote_weight_cast`.
   - **Seřazení možností:** Pokud každý hlasující seřadí stejný počet možností `n`, součet vážených skóre možností se rovná `vote_weight_cast × n × (n + 1) ÷ 2`.

Pokud například tři hlasující s vahami `2`, `1` a `1` hlasují v Návrhu (a jeden hlasující s váhou `2` nehlasuje), součet na listu **Hlasující** je `4` u odevzdané váhy a `2` u neodevzdané váhy (`6` oprávněná váha) a vážené hlasy na listu **Možnosti** pro Souhlasím, Nesouhlasím a Zdržuji se dávají v součtu `4`.

<!-- translation-section: stv-elections -->

## Audit anket Volby (STV)

Ankety [Volby (STV)](/en/user_manual/polls/stv) jsou vždy nevážené a lze je auditovat ve dvou krocích: ověř seznam hlasujících a poté nezávisle přepočítej hlasovací lístky.

1. Stáhni export **XLSX** (nebo **CSV**) a zkontroluj list **Hlasující** (nebo list **Hlasy** u jmenovitých voleb), potvrď oprávněnost a ověř `vote_count_cast + vote_count_uncast = vote_count_eligible`.
2. Stáhni export **BLT** z nabídky **Zobrazit hlasy** nebo z nabídky ankety. Soubor BLT uvádí pořadí kandidátů seskupená podle shodného vzoru s počty hlasovacích lístků, bez totožnosti hlasujících, ID lístků nebo pořadí odevzdání.
3. Ověř, že součet počtů hlasovacích lístků v souboru BLT se rovná hodnotě `vote_count_cast` na listu **Anketa**.
4. Nahraj soubor BLT do nezávislého nástroje pro sčítání STV nastaveného se stejným počtem míst, metodou sčítání (skotské STV nebo Meekovo STV) a kvótou (Droopova nebo Hareova) a ověř zvolené kandidáty i převody v jednotlivých kolech.

<!-- translation-section: scope-of-audit -->

## Co audit v Loomiu dokazuje a co nedokazuje

Audit v Loomiu umožňuje správcům i členům nezávisle ověřit:

- kdo měl právo hlasovat, kdo dané lidi pozval a zda nebyl někdo přidán po zahájení;
- přesné váhy hlasů uzamčené pro každého hlasujícího;
- že součty přidělených, odevzdaných a neodevzdaných počtů hlasujících i vah hlasů sedí;
- že součty možností a výpočty kvóra odpovídají odevzdané účasti; a
- u voleb STV, že nezávislé přepočítání exportovaných pořadí v souboru BLT vede ke stejným vítězům.

U anonymních anket zajišťuje Loomio oddělení totožnosti hlasujících od odevzdaných voleb na úrovni aplikace. Neposkytuje kryptografické důkazy (například potvrzení ověřitelná od začátku do konce), které by chránily před provozovatelem serveru s přímým přístupem k databázi, zálohám nebo běžícímu kódu. Organizace se zákonným požadavkem na kryptografické ověření potřebují hlasovací systém vytvořený přímo pro tento model.
