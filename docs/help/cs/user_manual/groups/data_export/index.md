---
sections:
  introduction: 994b7a3a487231a6
  export-data: 1e1795ba0dc9676c
  export-group-data-as-csv: 4a803b2e44f0007b
  export-group-data-as-html: e3a2df469f63c1ca
  export-group-data-as-json: a08f1e1a5edff744
  import-your-group-data-on-another-loomio-server: 33d49c6c25be163b
  export-members-as-csv: b1e513c5000db570
  export-polls-as-csv: 2932610806bf37f7
  export-group-data-as-xlsx: '092b5c47c4f66482'
  what-group-exports-exclude: d63c9e2cd2a4d129
  export-individual-poll: 5d4a0c8236b802b9
generated:
  introduction: 0a3932330a2e7392
  export-data: b63141f6324c240b
  export-group-data-as-csv: 8a4b4bf0951b03d4
  export-group-data-as-html: 7607916aada1c628
  export-group-data-as-json: 7adaf9e0393518cf
  import-your-group-data-on-another-loomio-server: 984661359f65fcd6
  export-members-as-csv: 283bcb3f68c2de50
  export-polls-as-csv: 161ffb09a67b3e39
  export-group-data-as-xlsx: 69f2063945db245c
  what-group-exports-exclude: 3e6a28515c9f0057
  export-individual-poll: 6d2e05f377327ca5
title: Export dat
title_source: 29049648f87b87f5
title_generated: aedd32619b6969c5
source_revision: 5e8f23aec8033885137faf1f5e07a260b1dacce4
source_file: docs/help/en/user_manual/groups/data_export/index.md
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-22'
---

<!-- translation-section: introduction -->

# Zálohování nebo export dat skupiny

<!-- seo-description: Exportuj členy skupiny Loomio, ankety, úplné archivy XLSX a CSV, archivy HTML, zálohy JSON a výsledky jednotlivých anket. -->

Export dat skupiny ti umožní:

- Zkontrolovat seznam členů skupiny, jejich role, funkce, stav delegáta a váhy hlasů v tabulkovém procesoru.
- Exportovat registr rozhodnutí všech anket a závěrů napříč skupinou a podskupinami.
- Archivovat nebo analyzovat vlákna, komentáře, ankety a hlasy své skupiny jako sešit XLSX, samostatné tabulky CSV nebo archiv HTML.
- Exportovat výsledky jednotlivé ankety ve formátu XLSX, CSV nebo BLT.
- [Vytisknout vlákno nebo ho uložit jako PDF či Markdown](/en/user_manual/discussions/using_discussions#print) pro vlastní záznamy.
- Přesunout svou skupinu včetně uživatelů, vláken, anket a souborů na jiný server Loomio.

Pomocí této funkce můžeš přejít z hostované služby Loomio na [vlastní server](https://github.com/loomio/loomio). Pokud provozuješ vlastní server a chceš přejít na spravovaný hosting Loomio v USA, EU nebo Austrálii, [kontaktuj nás](/contact).

[Kontaktuj nás](/contact), pokud chceš převést skupinu z loomio.com na regionální službu (loomio.eu pro Evropu nebo loomio.nz pro Austrálii a Nový Zéland).

<!-- translation-section: export-data -->

## Exportovat data skupiny

Data skupiny může exportovat pouze správce skupiny. Na stránce skupiny otevři **Nastavení** a vyber **Exportovat data skupiny**.

![Stránka Exportovat data skupiny s možnostmi stažení ve formátech CSV, XLSX, HTML a JSON](group_export_group_data.png)

Loomio připraví export dat skupiny na pozadí a po dokončení ti e-mailem pošle odkaz ke stažení. Odkazy zůstávají aktivní jeden týden.

| Formát | Výstup | Nejvhodnější pro |
| --- | --- | --- |
| **Členové (CSV)** | Jeden soubor `.csv` | Kontrolu členů, rolí, funkcí, delegátů a vah hlasů před hlasováním nebo valnou hromadou |
| **Ankety (CSV)** | Jeden soubor `.csv` | Prohlížení registru rozhodnutí anket, počtů účastníků, nastavení a závěrů |
| **Všechna data skupiny (XLSX)** | Jeden sešit `.xlsx` (7 listů) | Otevření všech tabulek skupiny v LibreOffice, Tabulkách Google, Numbers nebo Excelu bez rozbalování |
| **Všechna data skupiny (CSV zip)** | Archiv `.zip` s jedním souborem `.csv` pro každou tabulku | Analýzu celé historie skupiny ve skriptech nebo tabulkových procesorech bez omezení délky buňky |
| **HTML (zip)** | Archiv `.zip` propojených stránek `.html` | Offline prohlížení skupiny, podskupin, vláken, anket a členů ve webovém prohlížeči nebo tisk stránek |
| **JSON** | Jeden soubor `.json` | Přesun skupiny na vlastní server Loomio nebo vytvoření úplné zálohy |

<!-- translation-section: export-members-as-csv -->

### Exportovat členy jako CSV

Vyber **Exportovat členy jako CSV** a vygeneruj jeden soubor `.csv` se seznamem všech aktivních členství ve skupině a zahrnutých podskupinách, s jedním řádkem člena na skupinu. Jakmile bude připraven, Loomio ti e-mailem pošle odkaz ke stažení platný jeden týden.

Zahrnuté sloupce:

- `Group ID` a `Group name`
- `User ID`, `User name` a `User email`
- `Admin` a `Moderator`
- `Title`
- `Delegate`
- `Vote weight`
- `Created at` a `Accepted at`

To je užitečné při přípravě na volby nebo [vážené hlasování](/en/user_manual/polls/weighted_voting), když si chceš před otevřením ankety v tabulkovém procesoru ověřit stav delegáta, roli a váhu hlasu každého člena.

<!-- translation-section: export-polls-as-csv -->

### Exportovat ankety jako CSV

Vyber **Exportovat ankety jako CSV** a vygeneruj jeden soubor `.csv` s registrem rozhodnutí, který obsahuje každou exportovatelnou anketu napříč skupinou a zahrnutými podskupinami. Jakmile bude připraven, Loomio ti e-mailem pošle odkaz ke stažení platný jeden týden.

Zahrnuté sloupce:

- `ID`, `Key`, `Group ID`, `Group name` a `Topic ID`
- `Title`, `Poll type`, `Author ID` a `Author name`
- `Opened at`, `Closing at` a `Closed at`
- `Vote count cast` a `Vote count eligible`
- `Weighted voting`, `Anonymous` a `Hide results`
- `Outcome statement` a `Poll URL`

Pokud anketa skrývá výsledky až do uzavření hlasování a je stále otevřená, sloupec `Outcome statement` zůstane prázdný, dokud se anketa neuzavře. Otevřené anonymní ankety jsou až do uzavření vynechány.

<!-- translation-section: export-group-data-as-xlsx -->

### Exportovat všechna data skupiny jako XLSX

Vyber **Exportovat všechna data skupiny jako XLSX** a na pozadí se vygeneruje jeden tabulkový sešit `.xlsx`. Jakmile bude připraven, Loomio ti e-mailem pošle odkaz ke stažení platný jeden týden.

Sešit obsahuje sedm listů (`Groups`, `Memberships`, `Discussions`, `Comments`, `Polls`, `Stances` a `Outcomes`) se stejnými sloupci jako export CSV zip, ukotvené tučné řádky záhlaví a textové buňky zapsané bezpečně tak, aby se text uživatelů nikdy nevyhodnocoval jako vzorec. Protože formát XLSX omezuje jednotlivé buňky na 32 767 znaků, velmi dlouhé příspěvky jsou v `.xlsx` zkráceny; pokud potřebuješ celý nezkrácený text, použij export CSV zip nebo JSON.

<!-- translation-section: export-group-data-as-csv -->

### Exportovat všechna data skupiny jako CSV (zip)

Vyber **Exportovat všechna data skupiny jako CSV (zip)** a připrav export na pozadí. Po dokončení ti Loomio e-mailem pošle odkaz (platný jeden týden) ke stažení archivu `.zip` obsahujícího jeden samostatný soubor `.csv` pro každou tabulku:

- `groups.csv` — skupina a zahrnuté podskupiny (`ID`, `Key`, `Name`, `Description`, `Created at`)
- `memberships.csv` — aktivní členství napříč zahrnutými skupinami se stejnými sloupci jako v **Exportovat členy jako CSV**
- `discussions.csv` — uchovaná diskusní vlákna (`ID`, `Group ID`, `Group name`, `Topic ID`, `Author ID`, `Author name`, `Title`, `Description`, `Created at`); samostatné ankety jsou uvedeny v `polls.csv` namísto zde
- `comments.csv` — uchované komentáře (`ID`, `Group ID`, `Topic ID`, `Author ID`, `Author name`, `Title`, `Body`, `Created at`)
- `polls.csv` — exportovatelné ankety (`ID`, `Key`, `Group ID`, `Group name`, `Topic ID`, `Author ID`, `Author name`, `Title`, `Details`, `Poll type`, `Weighted voting`, `Anonymous`, `Hide results`, `Vote count cast`, `Vote count eligible`, `Opened at`, `Closing at`, `Closed at`, `Created at`)
- `stances.csv` — jednotlivé hlasy (`ID`, `Poll ID`, `Participant ID`, `Author name`, `Weight`, `Reason`, `Latest`, `Cast at`, `Created at`, `Updated at`)
- `outcomes.csv` — zaznamenané závěry anket (`ID`, `Poll ID`, `Author ID`, `Statement`, `Created at`, `Updated at`)

`Topic ID` propojuje řádky, které patří ke stejnému vláknu napříč soubory `discussions.csv`, `polls.csv` a `comments.csv`. Protože každá tabulka je ve vlastním souboru CSV s jedním řádkem záhlaví, můžeš jakýkoli soubor otevřít přímo v LibreOffice, Tabulkách Google, Numbers, Excelu nebo datovém skriptu a řadit či filtrovat ho bez ručních úprav.

<!-- translation-section: export-group-data-as-html -->

### Exportovat data skupiny jako HTML

Vyber **Exportovat data skupiny jako HTML** a na pozadí se vygeneruje offline HTML archiv tvé skupiny, který si můžeš prohlížet. Jakmile bude připraven, Loomio ti e-mailem pošle odkaz ke stažení platný jeden týden.

Stažený soubor rozbal a otevři `index.html` v libovolném webovém prohlížeči. Archiv kopíruje rozvržení tvé skupiny s propojenými stránkami pro:

- Hlavní skupinu a každou zahrnutou podskupinu se záložkami a živým filtrováním pro **Vlákna**, **Ankety**, **Členové** a **Podskupiny**
- Každé ponechané diskusní vlákno (`threads/`), včetně jeho kompletního nestránkovaného přehledu aktivit, komentářů, vložených výsledků anket a odkazů na každou anketu
- Každou exportovatelnou anketu (`polls/`), která zobrazuje pravidla hlasování, výsledky, závěry, jednotlivé hlasy a důvody (u neanonymních anket) a komentáře u samostatných anket

Stránky v archivu používají stejné rozvržení pro tisk, jaké získáš po zvolení možnosti **Tisknout** u vlákna nebo ankety v Loomiu. E-mailové adresy členů jsou v adresáři členů vynechány.

<!-- translation-section: export-group-data-as-json -->

### Export dat skupiny ve formátu JSON

Pomocí formátu JSON vytvoř úplnou zálohu nebo přesuň data své skupiny na vlastní server Loomio. Loomio sestaví export na pozadí a e-mailem ti pošle odkaz ke stažení platný jeden týden.

Export ve formátu JSON zahrnuje:

- Skupinu, její členy a žádosti o členství
- Vlákna, komentáře, reakce, štítky, šablony, oznámení a související záznamy ze zahrnutých skupin
- Ankety, možnosti, hlasy a závěry; anonymní anketa je zahrnuta až po uzavření
- Podskupiny, do kterých patříš
- Otevřené podskupiny, uzavřené podskupiny a podskupiny viditelné pro nadřazenou skupinu, pokud jako správce nadřazené skupiny exportuješ tuto nadřazenou skupinu, i když do těchto podskupin nepatříš
- Odkazy na soubory a obrázky připojené k zahrnutému obsahu

<!-- translation-section: what-group-exports-exclude -->

### Co exporty skupin nezahrnují

Z důvodu ochrany soukromí členů a integrity hlasování exporty skupin (CSV, XLSX, HTML a JSON) nezahrnují:

- Tajné podskupiny, do kterých nepatříš, včetně jejich členství a obsahu
- Podskupiny nebo záznamy, které byly smazány nebo čekají na smazání
- Anonymní ankety, které ještě nejsou uzavřené
- Hlasy nebo závěry z otevřených anket nastavených tak, aby skrývaly výsledky až do uzavření hlasování (v exportech CSV, XLSX a HTML)
- Skryté důvody hlasů
- Přímá vlákna a ankety, které nepatří do skupiny

<!-- translation-section: export-individual-poll -->

## Exportovat jednotlivou anketu

Chceš-li exportovat podrobné výsledky a každý hlas pro jednu anketu, otevři nabídku akcí ankety (`...`) a vyber **Tisknout**, **Exportovat výsledky (XLSX)** nebo **Exportovat výsledky (CSV)**. Kdokoli, kdo může anketu zobrazit, ji může vytisknout, a kdokoli, kdo ji může zobrazit, může exportovat XLSX nebo CSV, jakmile jsou její výsledky dostupné; ankety nastavené tak, aby skrývaly výsledky až do uzavření hlasování, skrývají výsledky i hlasy až do uzavření.

**Exportovat výsledky (XLSX)** okamžitě stáhne jeden sešit `.xlsx` se třemi přehlednými listy:

- `Poll` — souhrn párů klíč–hodnota pro metadata ankety, počty účastníků, kontext skupiny a vlákna, závěr a URL
- `Options` — pořadí každé možnosti, počet hlasů, nevážené skóre, vážené skóre, procenta a průměr
- `Votes` — řádek každého hlasujícího se sloupci `voter_id`, `voter_name`, `member_title`, `delegate`, `vote_weight`, `created_at`, `updated_at`, `cast_at`, `none_of_the_above`, `reason`, `reason_format` a jedním sloupcem pro každou možnost ankety (`cast_at` je prázdné pro lidi, kteří byli pozváni k hlasování, ale hlas neodevzdali; u anonymních anket jsou identifikační časová razítka a váhy hlasů vynechány)

**Exportovat výsledky (CSV)** stáhne stejné tři sekce (`poll`, `poll_options`, `votes`) v jednom souboru `.csv`.

U voleb s jedním přenosným hlasem (STV) můžeš v nabídce akcí ankety také vybrat **Exportovat hlasovací lístky (BLT)** a stáhnout vzory hlasovacích lístků ve formátu OpenSTV `.blt` pro nezávislé ověření.

<!-- translation-section: import-your-group-data-on-another-loomio-server -->

## Import dat tvé skupiny na jiný server Loomio

Tato část je určena správcům, kteří provozují vlastní server Loomio. Pokyny k nastavení najdeš v [repozitáři Loomio](https://github.com/loomio/loomio).

1. Zkopíruj soubor `.json` do složky `import` v kontejneru:

```sh
scp your-group-data.json username@some-domain.org:loomio-deploy/import
```

2. Otevři konzoli Rails v běžícím kontejneru:

```sh
docker exec -ti loomio-app rails console
```

3. Spusť službu pro import:

```ruby
GroupExportService.import('/import/your-group-data.json')
```
