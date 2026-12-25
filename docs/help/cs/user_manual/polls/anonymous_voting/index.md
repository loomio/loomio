---
sections:
  introduction: ffcecd2f4297c47d
  how-anonymous-voting-protects-voters: 9573be85521a9f50
  while-voting-is-open: 773cce0aefa7c05f
  votes-cannot-be-changed: 3a99e6c3f48e10ee
  why-anonymous-votes-do-not-have-reasons: 4027d6c1fbf4d29c
  results-and-exports: 54ec14dcdb1ca9a3
  participation-verification: e7bfa5263dde4a0b
  reminders: f711a180ae7c948f
  what-coordinators-and-administrators-can-see: d873cd48677fc324
  limits-of-anonymous-voting: 63bad9a15d9c04f2
  questions: 60cc6f1a0163ec5d
  can-a-coordinator-see-how-i-voted: bfa1baf48f41cdd1
  can-i-see-my-vote-after-submitting-it: 435010e0c2ecf488
  can-i-change-or-withdraw-my-vote: 676d5401bf4d73cc
  will-i-receive-an-email-confirming-my-vote: 9660f10e8ffb9f9c
  does-a-public-poll-reveal-more-information: '087defb00bb8b99f'
  is-anonymous-voting-suitable-for-every-election: 9fae56c0661f0ec9
generated:
  introduction: 626236fc02a2e544
  how-anonymous-voting-protects-voters: 4eabcd396ab5abb1
  while-voting-is-open: d331b5e37ca5cbb6
  votes-cannot-be-changed: bdeea3c029c9ec69
  why-anonymous-votes-do-not-have-reasons: 3a82fe7ab4b01223
  results-and-exports: 311006cd684c068f
  participation-verification: 2c4aa9649ea94a84
  reminders: 255c083053887ab8
  what-coordinators-and-administrators-can-see: 5bff22ff8b8a727f
  limits-of-anonymous-voting: f1b2a7c223d83c7e
  questions: b2d0b5953300eb81
  can-a-coordinator-see-how-i-voted: e6b377ce90e14f72
  can-i-see-my-vote-after-submitting-it: 63c7e0162239d580
  can-i-change-or-withdraw-my-vote: 2196ee5fa2228e1b
  will-i-receive-an-email-confirming-my-vote: 5429ac356c3590b8
  does-a-public-poll-reveal-more-information: efed986596bce027
  is-anonymous-voting-suitable-for-every-election: 382a2a123c69fb78
title: Anonymní hlasování
title_source: 1bc4567506ad4d51
title_generated: e275d144949dd51a
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-26'
source_revision: cbf9a406fad0f7171cbff35e17f0f78e043a2184
source_file: docs/help/en/user_manual/polls/anonymous_voting/index.md
---

<!-- translation-section: introduction -->

# Anonymní hlasování

Anonymní hlasování, označované také jako slepé hlasování, odděluje záznam o tom, kdo hlasoval, od samotných hlasů. Po uzavření ankety může každý, kdo má přístup k výsledkům, vidět, kdo se zúčastnil. Nikdo používající Loomio ale nemůže spojit hlas s osobou, která ho odevzdala.

Tato stránka vysvětluje, jak anonymní hlasování funguje, jaké informace se uchovávají a jaké jsou meze této ochrany.

<!-- translation-section: how-anonymous-voting-protects-voters -->

## Jak anonymní hlasování chrání hlasující

Anonymní anketa uchovává dvě oddělené sady záznamů:

| Záznamy o účasti | Odevzdané hlasy |
| --- | --- |
| Kdo má právo hlasovat | Vybrané možnosti nebo bodová hodnocení |
| Kdo dostal pozvánku a od koho | Anketa, ke které hlas patří |
| Zda každá oprávněná osoba hlasovala | Žádné jméno ani uživatelský účet |
| Žádné vybrané možnosti ani bodová hodnocení | Žádné propojení se záznamem o účasti |

Tyto záznamy nespojuje žádný společný identifikátor. Odevzdané hlasy neobsahují ani časy odevzdání, podrobnosti o pozvánkách, důvody hlasování, přílohy nebo jiná metadata, která by mohla odhalit totožnost hlasujícího.

K tomuto oddělení dochází při uložení hlasu — ochrana nespočívá jen ve skrytí jmen v rozhraní.

![Nastavení Anonymní hlasování při vytváření ankety](anonymous_setting.png)

<!-- translation-section: while-voting-is-open -->

## Dokud je hlasování otevřené

Výsledky zůstávají až do uzavření ankety skryté všem, včetně správců vlákna, správců skupiny a správců instance.

Když někdo hlasuje:

- hlas se uloží bez jména a bez propojení se záznamem o účasti;
- v záznamu o účasti se označí, že daná osoba hlasovala;
- nevytvoří se žádná událost hlasování, oznámení, e-mail, komentář ani záznam aktivity;
- po odevzdání se nevrací žádná kopie vybraných možností; a
- na obrazovce se pouze potvrdí zaznamenání hlasu.

![Otevřená anonymní anketa potvrzující zaznamenání tvého hlasu se skrytými výsledky až do uzavření](anonymous_vote_recorded.png)

Záznam o účasti neuchovává přesný čas hlasování dané osoby a odevzdané hlasy nejsou seřazené podle času odevzdání.

<!-- translation-section: votes-cannot-be-changed -->

## Hlasy nelze měnit

Každá oprávněná osoba může hlasovat jednou. Odevzdaný anonymní hlas nelze znovu zobrazit, změnit, vzít zpět ani nahradit — nemůže to udělat ani správce.

Možnost načíst nebo nahradit vlastní hlas by vyžadovala propojení mezi danou osobou a jejím hlasem, kterému se anonymní hlasování záměrně vyhýbá.

Před odevzdáním své volby pečlivě zkontroluj.

<!-- translation-section: why-anonymous-votes-do-not-have-reasons -->

## Proč anonymní hlasy nemají důvody

Anonymní hlasy nemohou obsahovat důvod hlasování ani přílohu. Důvody mohou obsahovat jména, osobní údaje, charakteristický styl psaní nebo zmínky, které odhalují totožnost hlasujícího a mohly by usnadnit rozpoznání jednotlivých hlasů ve výsledcích.

Účastníci mohou o anketě dál diskutovat v jejím vlákně. Tyto komentáře jsou běžné příspěvky se jménem autora a nejsou propojené s anonymním hlasem.

<!-- translation-section: results-and-exports -->

## Výsledky a exporty

Po uzavření ankety Loomio vypočítá výsledky z oddělených hlasů a zobrazí souhrnné hodnoty pro daný typ ankety.

Loomio nezveřejňuje identifikátory hlasů, pořadí odevzdání ani časy odevzdání. Exporty anket ve formátech CSV a XLSX obsahují souhrnné výsledky a seznam účasti oprávněných hlasujících, nikoli samostatný řádek pro každý hlas. Jedinou výjimkou jsou uzavřené volby STV, které lze také exportovat ve formátu BLT pro přepočítání hlasů. Export BLT uvádí pořadí kandidátů na hlasovacích lístcích (shodné lístky jsou seskupené), bez totožnosti hlasujících a bez metadat hlasovacích lístků. Podrobný postup ověření najdeš na stránce [Ověřování výsledků anket](/en/user_manual/polls/auditing_results).

Když je u anonymní ankety zároveň zapnuté [vážené hlasování](/en/user_manual/polls/weighted_voting), můžeš před zahájením hlasování v sekci **Spravovat hlasující** upravovat jednotlivé váhy nebo hlasující odebírat. Po zahájení hlasování se váhy hlasů trvale uzamknou a každý odevzdaný hlas se přičte přímo k váženým součtům pro jednotlivé možnosti, místo aby se ukládal jako samostatný hlasovací lístek; hlasující přidaní během probíhajícího hlasování dostanou svou aktuální váhu hlasu ve skupině (nebo `1`, pokud nejsou členy skupiny). Po uzavření ankety zobrazují výsledky pouze vážené součty, bez počtu hlasujících u jednotlivých možností.

Anonymní anketu nelze po uzavření znovu otevřít.

<!-- translation-section: participation-verification -->

## Kdo se zúčastnil

Po uzavření anonymní ankety může každý, kdo má přístup k jejím výsledkům, vidět, kdo se zúčastnil. Dokud je hlasování otevřené, nikdo tuto informaci nevidí.

Seznam zobrazíš výběrem možnosti **Zobrazit hlasy**. Vždy ukazuje, kdo měl právo hlasovat, a nikdy neukazuje, jak nebo kdy kdo hlasoval. Informace o tom, zda jednotlivé osoby hlasovaly, se zobrazí jen při dostatečné účasti: musí být dosaženo alespoň kvóra ankety (pokud je nastavené), jinak musí hlasovat alespoň polovina oprávněných hlasujících, a vždy musí být odevzdány alespoň tři hlasy.

![Seznam účasti Zobrazit hlasy v uzavřené anonymní anketě zobrazující oprávněné hlasující bez odhalení jejich voleb](anonymous_view_votes.png)

Členové skupiny a hlasující v anketě také vidí, kdy se jednotlivé osoby připojily ke skupině a kdo je pozval. Správci skupiny navíc vidí e-mailové adresy, aby mohli rozlišit lidi se stejným jménem. U uzavřených vážených anonymních anket po dosažení prahu účasti vidí členové skupiny, hlasující v anketě i správci ankety uzamčenou váhu každého hlasujícího, takže kdokoli ve skupině může ověřit vážené součty; pod tímto prahem vidí každý hlasující jen svou vlastní váhu.

Protože každý s přístupem k výsledkům vidí, kdo hlasoval, může jednostranný výsledek odhalit, jak lidé hlasovali. Pokud například všechny hlasy znějí Souhlasím, všichni, kdo hlasovali, souhlasili.

Správci mohou přidávat oprávněné hlasující před zahájením hlasování i během něj, a to i poté, co už ostatní hlasovali. Hlasující lze z anonymní ankety odebrat pouze před zahájením hlasování.

<!-- translation-section: reminders -->

## Připomenutí

U anonymní ankety trvající alespoň 24 hodin dostanou oprávněné osoby, které dosud nehlasovaly, během posledních 24 hodin jedno automatické připomenutí.

Loomio vybírá příjemce pouze ze záznamů o účasti, bez kontroly odevzdaných hlasů.

Ankety s dobou hlasování kratší než 24 hodin toto automatické připomenutí neposílají.

<!-- translation-section: what-coordinators-and-administrators-can-see -->

## Co mohou správci vidět

Správce vlákna, správce skupiny nebo správce instance může mít v aplikaci přístup k těmto informacím:

- anketě a jejím oprávněným hlasujícím;
- tomu, zda každá oprávněná osoba hlasovala (pokud k tomu má daná role přístup a hlasoval dostatečný počet lidí); a
- souhrnným výsledkům po uzavření ankety.

V aplikaci nemohou zjistit:

- které volby patří konkrétní osobě;
- jednotlivé hlasy ani vzorce hlasování;
- kdy byl hlas odevzdán; ani
- důvod hlasování, přílohu, událost nebo oznámení propojené s hlasem.

<!-- translation-section: limits-of-anonymous-voting -->

## Meze anonymního hlasování

Anonymní hlasování brání uživatelům Loomia propojit hlas s hlasujícím. Nejde o kryptografickou ochranu před provozovatelem serveru, který může zkoumat databázi, zálohy, serverové protokoly, paměť procesů, síťový provoz nebo upravený kód.

Vodítka mohou poskytnout i samotné výsledky. Malá skupina, jednomyslné hlasování, jedinečná kombinace voleb, odlišné či velké váhy hlasů nebo komentáře sdílené mimo anketu mohou usnadnit odhad toho, jak konkrétní osoba hlasovala.

Než se spolehneš na anonymní hlasování na úrovni aplikace, zvaž velikost skupiny a citlivost rozhodnutí.

<!-- translation-section: questions -->

## Otázky

<!-- translation-section: can-a-coordinator-see-how-i-voted -->

### Může někdo vidět, jak hlasuji?

Ne. Nikdo používající Loomio tě nemůže spojit s tvým hlasem. Jakmile hlasuje dostatečný počet lidí, každý s přístupem k výsledkům uvidí, zda je u tebe zaznamenaná účast. Do dosažení této hranice zůstává skrytá i samotná informace o tom, zda už máš odevzdaný hlas.

<!-- translation-section: can-i-see-my-vote-after-submitting-it -->

### Můžu si po odeslání zobrazit svůj hlas?

Ne. Loomio potvrdí zaznamenání tvého hlasu a vymaže tvé volby z obrazovky. Tvůj hlas nemůže načíst bez vytvoření vazby, které se anonymní hlasování záměrně vyhýbá.

<!-- translation-section: can-i-change-or-withdraw-my-vote -->

### Můžu svůj hlas změnit nebo odvolat?

Ne. Protože mezi tebou a tvým hlasem neexistuje žádná vazba, Loomio nedokáže určit, který hlas má změnit nebo odstranit.

<!-- translation-section: will-i-receive-an-email-confirming-my-vote -->

### Dostanu e-mail s potvrzením svého hlasu?

Ne. Po odeslání hlasu se zobrazí pouze potvrzení na obrazovce a aktualizuje se tvůj záznam o účasti. Žádný e-mail se neodešle a nevytvoří se žádné oznámení ani záznam o aktivitě.

<!-- translation-section: does-a-public-poll-reveal-more-information -->

### Odhaluje veřejná anketa více informací?

Po uzavření veřejné ankety může kdokoli vidět její výsledky a to, kdo se hlasování zúčastnil. Jednotlivé hlasy ani podrobnosti o členství a pozvánkách vidět nemůže.

<!-- translation-section: is-anonymous-voting-suitable-for-every-election -->

### Je anonymní hlasování vhodné pro každé volby?

Ne. Odděluje hlasující od jejich hlasů na úrovni aplikace. Volby, které vyžadují ochranu před provozovateli serveru nebo nezávislé kryptografické ověření, potřebují systém vytvořený pro tyto požadavky.
