---
sections:
  introduction: 6d86b14bb22d38f7
  before-voting-opens: 6e862fda91c88605
  who-can-audit: c52a5739e25323a3
  scope-of-audit: 0fbf2477c62a6e0e
  auditing-tools: 73716a88edc8134b
  checking-eligibility-and-weights: 0f97ce697e4741e4
  reconciling-totals: 4e22e8592cffd52f
  checking-the-vote-count: bca3333a05230f5c
generated:
  introduction: 850b7a9ac321d153
  before-voting-opens: 1789c8bacd44518b
  who-can-audit: d951f5b4106164f0
  scope-of-audit: 4618c99dd33ba795
  auditing-tools: 3d8e0938138dca90
  checking-eligibility-and-weights: 6a9eae9b4c08169c
  reconciling-totals: e85e26a4cb20783a
  checking-the-vote-count: e03adc71e67df704
title: Audit výsledků ankety
title_source: e2e498696f185576
title_generated: 7a4e54f08b88d7e4
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-26'
source_revision: 91894722aa3afead977454fbe8ace22bc9db91c8
source_file: docs/help/en/user_manual/polls/auditing_results/index.md
---

<!-- translation-section: introduction -->

# Audit výsledků ankety

<!-- seo-description: Jak ověřit oprávněné hlasující, uzamčené váhy hlasů, součty účasti a výsledky u jmenovitých, anonymních, vážených anket a voleb STV v Loomiu. -->

Audit pomáhá skupině, správní radě nebo skrutátorovi ověřit, že hlasování proběhlo férově a že zveřejněný výsledek sedí. V Loomiu audit odpovídá na čtyři praktické otázky:

- **Oprávnění:** Byli na seznamu hlasujících správní lidé a nebyl někdo přidán po zahájení hlasování?
- **Váhy:** Měl každý hlasující správnou váhu hlasu a byly váhy po zahájení hlasování uzamčeny?
- **Kontrola součtů:** Sedí součty přidělených, odevzdaných a neodevzdaných hlasů (jak u hlasujících, tak u vah hlasů)?
- **Kontrola sčítání:** Co můžeš ověřit samostatně v tabulkovém procesoru nebo nástroji pro sčítání STV a co Loomio skrývá kvůli ochraně anonymity hlasujících?

Jak daleko lze při auditu zajít, závisí na tom, zda je anketa jmenovitá nebo [anonymní](/en/user_manual/polls/anonymous_voting), zda je zapnuté [vážené hlasování](/en/user_manual/polls/weighted_voting) a zda jde o [Volby (STV)](/en/user_manual/polls/stv).

<!-- translation-section: auditing-tools -->

## Nástroje pro audit

Většina auditů využívá dvě místa v Loomiu – stránku **Hlasy** a tabulkové exporty ankety – spolu se dvěma volitelnými exporty pro kontrolu před hlasováním a volby STV:

- **Stránka Hlasy (`View votes`):** Zobrazuje součty přidělených, odevzdaných a neodevzdaných hlasů (včetně součtů vah hlasů u vážených anket), uvádí každého oprávněného hlasujícího včetně toho, kdo jej pozval a kdy se připojil, označuje všechny přidané po zahájení hlasování (**Přidáno po zahájení**) a umožňuje vyhledávat nebo filtrovat podle **Hlasovali** a **Nehlasovali**.
- **Tabulkové exporty (`XLSX` a `CSV`):** Jsou dostupné přes **Exportovat výsledky** na stránce **Zobrazit hlasy** nebo v nabídce **...** ankety po uzavření hlasování (nebo kdykoli jsou u jmenovitých anket viditelné výsledky). Každý soubor obsahuje tři části nebo listy: **Anketa** (nastavení, časy otevření a uzavření, kvórum a součty přidělených, odevzdaných a neodevzdaných hlasů), **Možnosti** (vypočítané výsledky) a **Hlasy** (jmenovité ankety) nebo **Hlasující** (uzavřené anonymní ankety), takže součty můžeš zkontrolovat přímo v Excelu nebo Tabulkách Google.
- **Export seznamu hlasujících před hlasováním (`XLSX` a `CSV`):** Je dostupný správcům ankety přes **Exportovat seznam hlasujících** v nabídce **...** ankety u anonymních nebo vážených anket ještě před zpřístupněním výsledků, aby mohl skrutátor nebo druhý správce před zahájením hlasování zkontrolovat oprávněné hlasující a nastavené váhy hlasů. Nikdy neobsahuje informaci o tom, zda někdo hlasoval, ani žádné výsledky.
- **Export hlasovacích lístků BLT (pouze Volby / STV):** Je dostupný přes **Exportovat výsledky** na stránce **Zobrazit hlasy** nebo v nabídce **...** ankety po uzavření voleb STV. Obsahuje seskupená pořadí kandidátů bez identit hlasujících, takže kdokoli může volby přepočítat v nezávislém nástroji pro sčítání STV.

![Karta uzavřené vážené ankety se zvýrazněnými položkami Zobrazit hlasy a Exportovat výsledky v nabídce ankety](poll-audit-entry.png)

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
2. Otevři **Spravovat hlasující**, zkontroluj oprávněné hlasující, uprav případné individuální váhy hlasů a potvrď celkovou přidělenou váhu hlasů.
3. Otevři nabídku **...** ankety, vyber **Exportovat seznam hlasujících** a stažením souboru **XLSX** nebo **CSV** si ulož kopii oprávněných hlasujících a jejich nastavených vah ještě před zahájením hlasování.
4. Nech skrutátora nebo druhého správce zkontrolovat exportovaný seznam a potvrdit celkovou přidělenou váhu hlasů.
5. Jakmile je seznam odsouhlasený, zahaj hlasování.

![Dialog Exportovat seznam hlasujících zobrazující možnosti stažení ve formátech XLSX a CSV pro kontrolu před hlasováním](pre-vote-voter-roll.png)

U anonymních anket se po zahájení hlasování trvale uzamkne anonymita, vážené hlasování, odebírání hlasujících i stávající váhy hlasů. Správci mohou během hlasování stále přidávat nové hlasující a kdykoli před uzavřením exportovat aktuální seznam hlasujících; seznam hlasujících exportovaný před uzavřením nikdy neobsahuje informaci o tom, zda někdo hlasoval, ani žádné výsledky.

<!-- translation-section: checking-eligibility-and-weights -->

## Kontrola oprávnění a vah hlasů

Kontrola seznamu hlasujících funguje stejně u každé ankety – jmenovité i anonymní, vážené i nevážené.

Otevři **Zobrazit hlasy** nebo stáhni export **XLSX** (případně **CSV**) uzavřené ankety a projdi list **Hlasy** (u jmenovitých anket) nebo **Hlasující** (u anonymních anket):

- Ověř, že každý řádek odpovídá oprávněnému hlasujícímu, a zkontroluj, kdo jej pozval a kdy byl přidán.
- Zkontroluj všechny označené štítkem **Přidáno po zahájení** (`added_after_open = TRUE` v exportu) a ověř, že dodatečná přidání byla očekávaná.
- U vážených anket zkontroluj hodnotu `vote_weight` každého hlasujícího. Pokud máš export seznamu hlasujících z doby před zahájením hlasování, porovnej jej s exportem uzavřené ankety a ověř, že se váhy stávajících hlasujících nezměnily.

![Stránka Hlasy u uzavřené anonymní vážené ankety zobrazující součty přidělených, odevzdaných a neodevzdaných hlasů, tlačítko Exportovat výsledky, uzamčené váhy hlasů a štítek Přidáno po zahájení](votes-page-audit.png)

<!-- translation-section: reconciling-totals -->

## Kontrola součtů přidělených, odevzdaných a neodevzdaných hlasů

Kontrola účasti funguje stejně u všech typů anket. V exportu **XLSX** nebo **CSV** porovnej list **Hlasy** (nebo **Hlasující**) se souhrnnými řádky na listu **Anketa**:

- **Počty hlasujících (všechny ankety):** Spočítej řádky, které hlasovaly – řádky s časovým razítkem `cast_at` u jmenovitých anket nebo s hodnotou `vote_cast = TRUE` u uzavřených anonymních anket po dosažení prahu účasti – a řádky, které nehlasovaly. Ověř, že odpovídají hodnotám `vote_count_cast` a `vote_count_uncast` a že platí `vote_count_cast + vote_count_uncast = vote_count_eligible`.
- **Váhy hlasů (vážené ankety):** Sečti `vote_weight` u odevzdaných a neodevzdaných řádků, ověř, že odpovídají hodnotám `vote_weight_cast` a `vote_weight_uncast`, a potvrď, že platí `vote_weight_cast + vote_weight_uncast = vote_weight_eligible`.

Například pokud tři hlasující s vahami `2`, `1` a `1` odevzdají hlas a jeden hlasující s vahou `2` nehlasuje, součet na listu hlasujících činí `4` pro odevzdanou váhu a `2` pro neodevzdanou váhu (celkem `6` oprávněné váhy), což odpovídá hodnotám `vote_weight_cast = 4`, `vote_weight_uncast = 2` a `vote_weight_eligible = 6` na listu **Anketa**.

<!-- translation-section: checking-the-vote-count -->

## Kontrola sčítání hlasů

Jak ověřit součty jednotlivých možností na listu **Možnosti**, závisí na tom, zda je anketa jmenovitá, anonymní nebo jde o Volby (STV).

### Jmenovité ankety (nevážené a vážené)

Jmenovité ankety zaznamenávají na listu **Hlasy** identitu každého hlasujícího spolu s jeho volbami, časovými razítky a vahou hlasu. Celou anketu můžeš přepočítat přímo v tabulkovém procesoru: přepočítej součet každé možnosti ze sloupců pro jednotlivé možnosti na listu **Hlasy** (u vážených anket vynásob každou volbu hodnotou `vote_weight`) a porovnej své součty s listem **Možnosti**.

### Anonymní ankety (nevážené a vážené)

Anonymní ankety neobsahují v exportech jednotlivé hlasovací lístky. U anonymních nevážených anket jsou hlasovací lístky uloženy bez identit hlasujících, časových razíttek a pořadí odevzdání. U anonymních vážených anket Loomio jednotlivé vážené hlasovací lístky ani počty hlasujících pro jednotlivé možnosti vůbec neukládá – uložení hlasovacího lístku spolu s charakteristickou vahou (například `12.375`) nebo spárování počtů hlasujících s váženými součty by mohlo prozradit, jak konkrétní hlasující hlasovali. Místo toho se každý hlas při odevzdání přičte přímo k váženým součtům zvolených možností.

Místo přepočítávání jednotlivých hlasovacích lístků porovnej list **Možnosti** s **celkovým počtem odevzdaných hlasů** v anketě – tedy `vote_count_cast` u nevážených anket nebo `vote_weight_cast` u vážených anket (při porovnání s váženým sloupcem `score`):

- **Návrh a anketa s výběrem jedné možnosti:** Součet hodnot jednotlivých možností plus **Nic z uvedeného** (`vote_weight_none_of_the_above` u vážených anket, pokud je zapnuto) se rovná celkovému součtu odevzdaných hlasů.
- **Anketa s výběrem více možností:** Součet každé možnosti je nejvýše roven celkovému součtu odevzdaných hlasů a součet všech možností leží mezi `choice_count_min × cast total` a `choice_count_max × cast total`.
- **Rozdělení bodů:** Součet všech možností je nejvýše `points_per_voter × cast total`.
- **Bodovací anketa:** Celkové skóre každé možnosti leží mezi `score_min × cast total` a `score_max × cast total` (a u vážených anket leží její vážený průměr `average` mezi `score_min` a `score_max`).
- **Seřazení možností:** Když každý hlasující seřadí stejný počet možností `n`, součet všech možností se rovná `cast total × n × (n + 1) ÷ 2`.

V návaznosti na předchozí vážený příklad: pokud je u návrhu `vote_weight_cast` rovno `4`, vážené hlasy napříč možnostmi Souhlasím, Nesouhlasím a Zdržuji se na listu **Možnosti** dají v součtu `4`.

### Volby (STV)

Ankety typu [Volby (STV)](/en/user_manual/polls/stv) jsou vždy nevážené a lze je nezávisle přepočítat z exportovaných hlasovacích lístků:

1. Vyber **Exportovat výsledky** na stránce **Zobrazit hlasy** nebo v nabídce **...** ankety a stáhni export **BLT**. Soubor BLT obsahuje pořadí kandidátů seskupená podle shodného vzoru s počty hlasovacích lístků, bez identit hlasujících, ID lístků nebo pořadí odevzdání.
2. Ověř, že součet počtů hlasovacích lístků v souboru BLT se rovná `vote_count_cast` na listu **Anketa**.
3. Nahraj soubor BLT do nezávislého nástroje pro sčítání STV nastaveného se stejným počtem míst, metodou sčítání (Scottish STV nebo Meek STV) a kvótou (Droop nebo Hare) a ověř zvolené kandidáty i převody hlasů v jednotlivých kolech.

<!-- translation-section: scope-of-audit -->

## Co audit v Loomiu dokazuje a co nedokazuje

Audit v Loomiu umožňuje správcům i členům nezávisle ověřit:

- kdo měl právo hlasovat, kdo dané lidi pozval a zda nebyl někdo přidán po zahájení;
- přesné váhy hlasů uzamčené pro každého hlasujícího;
- že součty přidělených, odevzdaných a neodevzdaných počtů hlasujících i vah hlasů sedí;
- že součty možností a výpočty kvóra odpovídají odevzdané účasti; a
- u voleb STV, že nezávislé přepočítání exportovaných pořadí v souboru BLT vede ke stejným vítězům.

U anonymních anket zajišťuje Loomio oddělení totožnosti hlasujících od odevzdaných voleb na úrovni aplikace. Neposkytuje kryptografické důkazy (například potvrzení ověřitelná od začátku do konce), které by chránily před provozovatelem serveru s přímým přístupem k databázi, zálohám nebo běžícímu kódu. Organizace se zákonným požadavkem na kryptografické ověření potřebují hlasovací systém vytvořený přímo pro tento model.
