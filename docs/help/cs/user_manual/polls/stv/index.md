---
sections:
  introduction: 85c5630174750c70
  when-to-use-stv: afa3242074d43135
  creating-an-stv-election: 49e6b5f98e0be653
  number-of-seats: 2a5074b9749c32ea
  counting-method: b7ff2dce779d15c1
  quota-type: cc4e99132e1ac8ab
  how-voting-works: fe80f797ed3a81cb
  how-counting-works: 794084f981b2cf3f
  understanding-results: 1bc25e0f669fdaf0
  method-and-quota: 90113296c3d59816
  elected-candidates: 7ac0bae756fa5608
  round-by-round-details: e56f85e9e615c724
  share-an-outcome: fb4f8a3fd4f4322a
  exporting-ballots: e8609ddd8913e9c6
generated:
  introduction: 41f994c4157fb1ea
  when-to-use-stv: 4e8ec1c91b236723
  creating-an-stv-election: fbaa0a4d67d85c18
  number-of-seats: 17d446713197e944
  counting-method: 8ba4f6f891cffa11
  quota-type: 5dc8661df2af3e49
  how-voting-works: 958007da0ac8b3de
  how-counting-works: 1928a198dd1e68ef
  understanding-results: 070b3a5901444836
  method-and-quota: 6867c4581198656c
  elected-candidates: a11ed93bdd1828df
  round-by-round-details: b779afe6df64284d
  share-an-outcome: '019b8953f28fece9'
  exporting-ballots: b00f4e971b1bdbae
title: Volby
title_source: 4e5c805d417e4c1e
title_generated: 4d48abc01660cd8c
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-26'
source_revision: cbf9a406fad0f7171cbff35e17f0f78e043a2184
source_file: docs/help/en/user_manual/polls/stv/index.md
---

<!-- translation-section: introduction -->

# Volby

Anketa **Volby** v Loomiu používá **systém jednoho přenosného hlasu (STV)**, metodu hlasování se seřazením kandidátů podle preferencí, která slouží k volbě jednoho nebo více vítězů z řady kandidátů. Ve volbách s více vítězi zajišťuje poměrné zastoupení, takže zvolení kandidáti odrážejí různé názory mezi hlasujícími. Při volbě jednoho vítěze funguje jako alternativní hlasování.

<!-- translation-section: when-to-use-stv -->

## Kdy použít Volby

Volby použij, když potřebuješ:

- Zvolit **výbor, správní radu nebo delegáty** z navržených kandidátů
- Zajistit **poměrné zastoupení**, při kterém mohou menšinové názorové proudy získat počet míst odpovídající jejich podpoře
- Vybrat **jednoho vítěze** pomocí alternativního hlasování, při kterém se hlasy pro možnost s nejmenším počtem hlasů přenášejí na další preferované možnosti hlasujících, dokud jedna možnost nezíská většinu

>[!NOTE]
>STV **není** totéž jako [anketa seřazení možností](/en/user_manual/polls/rank) v Loomiu. Seřazení možností sčítá body za všechny volby a vytváří celkové pořadí preferencí. STV používá vyřazovací kola a přenosy hlasů a funguje pro volby s jedním i více vítězi.

<!-- translation-section: creating-an-stv-election -->

## Vytvoření voleb

Při zakládání ankety vyber jako typ ankety **Volby** a poté přidej kandidáty jako možnosti ankety. Volby si můžeš přizpůsobit nastavením **počtu míst**, **metody sčítání** a **typu kvóty**.

V tomto příkladu volí klub All Hands Sailing Club tři členy výboru na dvouleté funkční období. Formulář vysvětluje náplň role, uvádí pět kandidátů a používá skotskou metodu STV s Droopovou kvótou.

![Formulář pro volby zobrazující tři místa, skotskou metodu STV, Droopovu kvótu a pět kandidátů](form.png)

<!-- translation-section: number-of-seats -->

### Počet míst

Počet vítězů, kteří mají být zvoleni. Musí být alespoň 1 a menší než počet kandidátů. Pro volbu jednoho vítěze pomocí alternativního hlasování nastav hodnotu 1.

<!-- translation-section: counting-method -->

### Metoda sčítání

K dispozici jsou dvě metody sčítání hlasů:

Skotská metoda STV
  : Doporučeno. Vážená inkluzivní Gregoryho metoda (WIGM), která se od roku 2007 používá ve skotských komunálních volbách. Má jasně vymezená a jednoduchá pravidla. Nejvhodnější pro většinu organizací.
  
Meekova metoda STV
  : Přesnější metoda, při které může hlasy sečíst pouze počítač. Po zvolení kandidáta Meekova metoda průběžně přenáší nepotřebnou část každého jeho hlasu na další preference hlasujícího, včetně hlasů, které kandidát získá později během sčítání. Po vyřazení kandidáta se hlasy přepočítají, jako by tento kandidát vůbec nekandidoval. Propadne méně hlasů než u skotské metody STV, ale sčítání nelze ověřit ručně.

<!-- translation-section: quota-type -->

### Typ kvóty

Kvóta je minimální počet hlasů, který kandidát potřebuje k získání místa. Můžeš zvolit jednu z těchto kvót:

Droopova
  : Doporučeno. Standardní kvóta pro volby STV, používaná v Irsku, Austrálii a Skotsku. Je to nejmenší kvóta, které nemůže dosáhnout více kandidátů, než kolik je míst. Skupina hlasujících, která na první místa řadí své vlastní kandidáty, získá alespoň tolik míst, kolik celých kvót tvoří její hlasy. Vypočítá se takto:
\\[ floor(\frac{votes}{(seats + 1)}) + 1 \\]

Hareova
  : Vyšší kvóta. Skupiny s velkým počtem hlasů jich spotřebují více na každé získané místo, takže menší skupiny mají větší šanci získat poslední místa. Vypočítá se takto:
    \\[ \frac{votes}{seats}\\]

V obou vzorcích označuje *votes* počet hlasovacích lístků, na kterých je uveden alespoň jeden kandidát.

Meekova metoda STV počítá kvótu bez zaokrouhlení, u Droopovy kvóty jako počet hlasů ÷ (počet míst + 1). V každém kole kvótu přepočítá z hlasů, které kandidáti stále mají, a ke zvolení ji musí kandidát překročit.
  
  >[!TIP]
  > Droopova kvóta vždy vychází na menší počet hlasů než Hareova. Při 100 hlasech a čtyřech místech je Droopova kvóta 21 a Hareova kvóta 25. Při 100 hlasech a jednom místě je Droopova kvóta 51 (většina, více než 50 %) a Hareova kvóta 100, takže pro volbu jednoho vítěze je správnou volbou Droopova kvóta.

<!-- translation-section: how-voting-works -->

## Jak funguje hlasování

V tomto příkladu volí klub All Hands Sailing Club tři členy do svého dobrovolnického výboru. Hlasující přetáhnou kandidáty nad čáru a seřadí je podle svých preferencí:

![Hlasovací lístek pro volby STV s kandidáty přetaženými nad čáru v pořadí preferencí](stv-vote-in-progress.png)

- **Pořadí 1** = nejvíce preferovaný kandidát
- **Pořadí 2** = druhá volba
- Pokračuj v řazení tolika kandidátů, kolik chceš

Hlasující musí do pořadí zařadit alespoň jednoho kandidáta, ale nemusí zařadit všechny. Počet kandidátů, které lze zařadit, není omezen počtem míst: i při volbě jednoho vítěze mohou hlasující uvést další preferované volby až po všechny kandidáty. Nezařazení kandidáti od daného hlasujícího nezískají žádnou podporu.

Ankety STV nemají vestavěnou možnost Zdržuji se. Členové, kteří se chtějí zdržet, mohou jednoduše nehlasovat. Možnost „Zdržuji se“ nepřidávej mezi kandidáty, pokud nepotřebuješ zdržení se hlasování zaznamenat na hlasovacím lístku. Loomio ji totiž počítá jako jakéhokoli jiného kandidáta: lístky, na kterých je zařazena, se započítávají do výpočtu kvóty, a pokud ji dost hlasujících zařadí na první místo, může zůstat ve sčítání déle než jiné možnosti nebo je porazit.

<!-- translation-section: how-counting-works -->

## Jak funguje sčítání
Sčítání probíhá takto:

1. Vypočítá se **kvóta** (minimální počet hlasů potřebný k získání místa).
2. U každého kandidáta se sečtou **první preference**.
3. Každý kandidát, který dosáhne kvóty, je **zvolen**. Jeho přebytečné hlasy (nad kvótu) se **přenesou** na další preference hlasujících ve zlomkové hodnotě, počínaje největším přebytkem. Hlasy se přenášejí pouze na kandidáty, kteří jsou stále ve sčítání.
4. Pokud už nezbývá žádný přebytek k přenosu, je **vyřazen kandidát s nejmenším počtem hlasů**. Jeho hlasy se přenesou na další preference hlasujících v plné hodnotě.
5. Jakmile se počet zbývajících kandidátů rovná počtu zbývajících míst, jsou všichni zvoleni, i když nedosáhli kvóty.
6. Jinak se sčítání opakuje od kroku 3, dokud nejsou obsazena všechna místa.

Zlomková hodnota rozděluje pouze hlasy, které vítěz nepotřebuje. Pokud je například kvóta 26 a kandidát má 40 hlasů, jeho přebytek je 14. Každý z jeho 40 hlasovacích lístků se přenese na další preferenci s hodnotou 14 ÷ 40 = 0,35 hlasu.

U skotské metody STV se hodnota každého přenášeného hlasu zaokrouhluje dolů na pět desetinných míst, stejně jako ve skotských komunálních volbách.

Pokud má nejmenší počet hlasů více kandidátů, je vyřazen ten, který měl méně hlasů v nejbližším předchozím kole, ve kterém se jejich počty lišily.

>[!TIP]
>Hlasovací lístek se započítává, jen dokud obsahuje zařazeného kandidáta, který je stále ve sčítání. Když už žádný takový kandidát nezbývá, lístek je „vyčerpán“ a dál se nezapočítává.

<!-- translation-section: understanding-results -->

## Jak rozumět výsledkům

Po uzavření ankety se výsledky zobrazí v několika částech. V těchto volbách obsadí tři místa ve výboru Mei-Ling Zhou, Priya Nair a Mateo Silva:

![Přehled výsledků voleb STV zobrazující skotskou metodu STV, Droopovu kvótu a tři zvolené kandidáty](stv-results-summary.png)

<!-- translation-section: method-and-quota -->

### Metoda a kvóta

Nahoře uvidíš metodu sčítání (skotskou nebo Meekovu metodu STV) a typ kvóty (Droopovu nebo Hareovu) spolu s kvótou — počtem hlasů, který kandidát potřeboval k získání místa.

<!-- translation-section: elected-candidates -->

### Zvolení kandidáti

Souhrnná tabulka vítězů s pěti sloupci:

| Sloupec | Význam |
|--------|---------|
| **Kandidát** | Jméno zvoleného kandidáta |
| **Kolo zvolení** | Kolo sčítání, ve kterém kandidát dosáhl kvóty a získal místo. Kolo 1 znamená zvolení pouze na základě prvních preferencí; vyšší kola znamenají, že byly potřeba přenesené hlasy od vyřazených kandidátů nebo od kandidátů s přebytkem hlasů. |
| **První preference** | Počet hlasujících, kteří kandidáta zařadili na první místo. Ukazuje přímou podporu kandidáta před jakýmkoli přenosem hlasů. |
| **Konečný počet hlasů** | Počet hlasů kandidáta v okamžiku zvolení. Kvůli přenosům hlasů bývá často vyšší než počet prvních preferencí. |
| **Přebytek** | O kolik konečný počet hlasů kandidáta překročil kvótu (konečný počet hlasů minus kvóta). Větší přebytek znamená silnější podporu nad rámec potřebný ke zvolení. U skotské metody STV se tento přebytek přerozděluje na další preference hlasujících. |

Někdy nelze shodu hlasů rozhodnout ani podle předchozích kol. Pokud shoda nemění to, kdo bude zvolen, sčítání pokračuje. Pokud to ovlivňuje, sčítání se v daném kole zastaví. Kandidáti, kteří získají místo bez ohledu na způsob rozhodnutí shody, se zobrazí jako zvolení. Kandidáti, kteří mohou podle rozhodnutí shody získat nebo nezískat místo, se zobrazí v samostatné tabulce. Loomio u nich zobrazí shodu hlasů, místo aby náhodně vybralo jednoho z nich.

<!-- translation-section: round-by-round-details -->

### Podrobnosti jednotlivých kol

Rozbal **Podrobnosti jednotlivých kol** a zobraz si přenosy hlasů a vyřazení. Každý řádek představuje kandidáta a každý sloupec jedno kolo sčítání. Každé číslo udává počet hlasů, které kandidát měl na začátku daného kola:

![Rozbalená tabulka podrobností jednotlivých kol voleb STV zobrazující přenosy přebytků a vyřazovací kola](stv-results.png)

Zelené zvýraznění ukazuje, kdy byl kandidát zvolen, červené ukazuje vyřazení a oranžové shodu hlasů.

<!-- translation-section: share-an-outcome -->

## Sdílej závěr

Po uzavření voleb sdílej závěr. Uveď jména zvolených osob a kdy začíná jejich funkční období. Jak závěry fungují, se dozvíš v části [Sdílej závěr](/en/user_manual/polls/intro_to_decisions#5-share-an-outcome).

<!-- translation-section: exporting-ballots -->

## Export hlasovacích lístků

Po uzavření voleb mohou lidé s přístupem k výsledkům exportovat hlasovací lístky ve formátu BLT pro nezávislé přepočítání nebo audit. Export obsahuje pořadí kandidátů a slučuje shodná pořadí do jednoho řádku s počtem hlasovacích lístků. U anonymních voleb neobsahuje totožnost hlasujících, identifikátory hlasovacích lístků, časy odevzdání ani pořadí odevzdání. Postup, jak při auditu zkombinovat seznam hlasujících a export ve formátu BLT, najdeš v části [Audit výsledků ankety](/en/user_manual/polls/auditing_results#auditing-election-stv-polls).
