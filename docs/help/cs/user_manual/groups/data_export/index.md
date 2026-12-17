---
sections:
  introduction: 073cd0dcd48cfc5f
  export-data: a0995b894c3738ff
  export-group-data-as-csv: 4a803b2e44f0007b
  export-group-data-as-html: 03bbf2a09c22367a
  export-group-data-as-json: a08f1e1a5edff744
  print-thread-to-pdf: 1a1d0598f4277ba1
  import-your-group-data-on-another-loomio-server: 33d49c6c25be163b
  export-members-as-csv: b1e513c5000db570
  export-polls-as-csv: 2932610806bf37f7
  export-group-data-as-xlsx: '092b5c47c4f66482'
  what-group-exports-exclude: d63c9e2cd2a4d129
  export-individual-poll: c56bc28372511dab
generated:
  introduction: 1d33b42d64a0fabb
  export-data: '02039dbaee3d3f16'
  export-group-data-as-csv: 1dcd1f7e5f74aa18
  export-group-data-as-html: ac20cfb34f370831
  export-group-data-as-json: f3b04fb9cb573b0b
  print-thread-to-pdf: ba90201ab95c63df
  import-your-group-data-on-another-loomio-server: 984661359f65fcd6
  export-members-as-csv: 165fcb7f65006096
  export-polls-as-csv: 71f4f5eb579a4d75
  export-group-data-as-xlsx: 100056f7aaa98b14
  what-group-exports-exclude: 01ca2d1fb313ecb2
  export-individual-poll: 819ea8dabe5e1cac
title: Export dat
title_source: 29049648f87b87f5
title_generated: aedd32619b6969c5
source_revision: 333612a2c91a2016b447ce7f64aa59f11b4bf00f
source_file: docs/help/en/user_manual/groups/data_export/index.md
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-17'
---

<!-- translation-section: introduction -->

# Zálohování nebo export dat skupiny

<!-- seo-description: Exportuj členy skupiny Loomio, ankety, úplné archivy XLSX a CSV, archivy HTML, zálohy JSON a výsledky jednotlivých anket. -->

Export dat skupiny ti umožní:

- Zkontrolovat v tabulkovém procesoru seznam členů skupiny, jejich role, tituly, status delegáta a váhy hlasů.
- Exportovat přehled rozhodnutí ze všech anket a závěrů v celé skupině i podskupinách.
- Archivovat nebo analyzovat vlákna, komentáře, ankety a hlasy své skupiny jako sešit XLSX, samostatné tabulky CSV nebo archiv HTML.
- Exportovat výsledky jednotlivé ankety jako XLSX, CSV nebo BLT.
- [Vytisknout vlákno nebo anketu nebo je uložit jako PDF pro vlastní záznamy.](#print-thread-to-pdf)
- Přesunout svou skupinu včetně uživatelů, vláken, anket a souborů na jiný server Loomio.

Pomocí této funkce můžeš přejít z hostované služby Loomio na [vlastní server](https://github.com/loomio/loomio). Pokud provozuješ vlastní server a chceš přejít na spravovaný hosting Loomio v USA, EU nebo Austrálii, [kontaktuj nás](/contact).

[Kontaktuj nás](/contact), pokud chceš převést skupinu z loomio.com na regionální službu (loomio.eu pro Evropu nebo loomio.nz pro Austrálii a Nový Zéland).

<!-- translation-section: export-data -->

## Export dat skupiny

Data skupiny může exportovat pouze správce skupiny. Na stránce skupiny otevři **Nastavení** a vyber **Exportovat data skupiny**.

![Akce Exportovat data skupiny na stránce nastavení skupiny Oatmilk Cooperative](group_export_group_data.png)

Loomio připraví exporty skupiny na pozadí a po dokončení ti e-mailem pošle odkaz ke stažení. Odkazy platí jeden týden.

| Formát | Výstup | Nejvhodnější pro |
| --- | --- | --- |
| **Členové (CSV)** | Jeden soubor `.csv` | Kontrolu členů, rolí, titulů, delegátů a vah hlasů před hlasováním nebo valnou hromadou |
| **Ankety (CSV)** | Jeden soubor `.csv` | Přehled rozhodnutí v anketách, počty účastníků, nastavení a závěry |
| **Všechna data skupiny (XLSX)** | Jeden sešit `.xlsx` (7 listů) | Otevření všech tabulek skupiny v LibreOffice, Tabulkách Google, Numbers nebo Excelu bez rozbalování |
| **Všechna data skupiny (CSV zip)** | Archiv `.zip` s jedním souborem `.csv` na tabulku | Analýzu celé historie skupiny ve skriptech nebo tabulkových procesorech bez limitu délky buňky |
| **HTML** | Jeden soubor `.html` | Uložení čitelného archivu diskusí a anket skupiny pro prohlížeč |
| **JSON** | Jeden soubor `.json` | Přesun skupiny na vlastní server Loomio nebo vytvoření úplné zálohy |

<!-- translation-section: export-members-as-csv -->

### Export členů jako CSV

Vyber **Exportovat členy jako CSV** a vygeneruj jeden soubor `.csv` se seznamem všech aktivních členství ve skupině a zahrnutých podskupinách, s jedním řádkem na člena a skupinu. Až bude soubor připraven, Loomio ti e-mailem pošle odkaz ke stažení platný jeden týden.

Zahrnuté sloupce:

- `Group ID` a `Group name`
- `User ID`, `User name` a `User email`
- `Admin` a `Moderator`
- `Title`
- `Delegate`
- `Vote weight`
- `Created at` a `Accepted at`

To se hodí při přípravě voleb nebo [váženého hlasování](/en/user_manual/polls/weighted_voting), když si chceš před otevřením ankety v tabulkovém procesoru ověřit status delegáta, roli a váhu hlasu každého člena.

<!-- translation-section: export-polls-as-csv -->

### Export anket jako CSV

Vyber **Exportovat ankety jako CSV** a vygeneruj jeden soubor `.csv` s přehledem rozhodnutí ze všech exportovatelných anket ve skupině a zahrnutých podskupinách. Až bude soubor připraven, Loomio ti e-mailem pošle odkaz ke stažení platný jeden týden.

Zahrnuté sloupce:

- `ID`, `Key`, `Group ID`, `Group name` a `Topic ID`
- `Title`, `Poll type`, `Author ID` a `Author name`
- `Opened at`, `Closing at` a `Closed at`
- `Vote count cast` a `Vote count eligible`
- `Weighted voting`, `Anonymous` a `Hide results`
- `Outcome statement` a `Poll URL`

Pokud anketa skrývá výsledky do uzavření hlasování a je stále otevřená, sloupec `Outcome statement` zůstane prázdný až do jejího uzavření. Otevřené anonymní ankety jsou vynechány, dokud se neuzavřou.

<!-- translation-section: export-group-data-as-xlsx -->

### Export všech dat skupiny jako XLSX

Vyber **Exportovat všechna data skupiny jako XLSX** a nech na pozadí vygenerovat jeden tabulkový sešit `.xlsx`. Až bude soubor připraven, Loomio ti e-mailem pošle odkaz ke stažení platný jeden týden.

Sešit obsahuje sedm listů (`Groups`, `Memberships`, `Discussions`, `Comments`, `Polls`, `Stances` a `Outcomes`) se stejnými sloupci jako export CSV zip, ukotvené tučné řádky záhlaví a bezpečně zapsané textové buňky, aby se text uživatelů nikdy nevyhodnocoval jako vzorec. Protože formát XLSX omezuje jednotlivé buňky na 32 767 znaků, velmi dlouhé příspěvky jsou v `.xlsx` zkráceny; pokud potřebuješ celý nezkrácený text, použij export CSV zip nebo JSON.

<!-- translation-section: export-group-data-as-csv -->

### Export všech dat skupiny jako CSV (zip)

Vyber **Exportovat všechna data skupiny jako CSV (zip)** a spusť přípravu exportu na pozadí. Po dokončení ti Loomio e-mailem pošle odkaz (platný jeden týden) ke stažení archivu `.zip`, který obsahuje jeden samostatný soubor `.csv` pro každou tabulku:

- `groups.csv` — skupina a zahrnuté podskupiny (`ID`, `Key`, `Name`, `Description`, `Created at`)
- `memberships.csv` — aktivní členství v zahrnutých skupinách se stejnými sloupci jako **Exportovat členy jako CSV**
- `discussions.csv` — uchovaná diskusní vlákna (`ID`, `Group ID`, `Group name`, `Topic ID`, `Author ID`, `Author name`, `Title`, `Description`, `Created at`); samostatné ankety jsou uvedeny v `polls.csv`, nikoli zde
- `comments.csv` — uchované komentáře (`ID`, `Group ID`, `Topic ID`, `Author ID`, `Author name`, `Title`, `Body`, `Created at`)
- `polls.csv` — exportovatelné ankety (`ID`, `Key`, `Group ID`, `Group name`, `Topic ID`, `Author ID`, `Author name`, `Title`, `Details`, `Poll type`, `Weighted voting`, `Anonymous`, `Hide results`, `Vote count cast`, `Vote count eligible`, `Opened at`, `Closing at`, `Closed at`, `Created at`)
- `stances.csv` — jednotlivé hlasy (`ID`, `Poll ID`, `Participant ID`, `Author name`, `Weight`, `Reason`, `Latest`, `Cast at`, `Created at`, `Updated at`)
- `outcomes.csv` — zaznamenané závěry anket (`ID`, `Poll ID`, `Author ID`, `Statement`, `Created at`, `Updated at`)

`Topic ID` propojuje řádky patřící do stejného vlákna napříč soubory `discussions.csv`, `polls.csv` a `comments.csv`. Protože každá tabulka je ve vlastním souboru CSV s jedním řádkem záhlaví, můžeš libovolný soubor otevřít přímo v LibreOffice, Tabulkách Google, Numbers, Excelu nebo v datovém skriptu a řadit či filtrovat jej bez ručních úprav.

<!-- translation-section: export-group-data-as-html -->

### Export dat skupiny jako HTML

Vyber **Exportovat data skupiny jako HTML** a nech na pozadí vygenerovat jeden čitelný archiv HTML. Až bude soubor připraven, Loomio ti e-mailem pošle odkaz ke stažení platný jeden týden. Soubor můžeš otevřít offline v libovolném webovém prohlížeči.

<!-- translation-section: export-group-data-as-json -->

### Export dat skupiny jako JSON

Pomocí formátu JSON vytvoř úplnou zálohu nebo přesuň data své skupiny na vlastní server Loomio. Loomio sestaví export na pozadí a e-mailem ti pošle odkaz ke stažení platný jeden týden.

Export ve formátu JSON zahrnuje:

- Skupinu, její členy a žádosti o členství
- Vlákna, komentáře, reakce, štítky, šablony, oznámení a související záznamy ze zahrnutých skupin
- Ankety, možnosti, hlasy a závěry; anonymní anketa je zahrnuta až po uzavření
- Podskupiny, do kterých patříš
- Otevřené podskupiny, uzavřené podskupiny a podskupiny viditelné pro nadřazenou skupinu, pokud jako správce nadřazené skupiny exportuješ tuto nadřazenou skupinu, i když do těchto podskupin nepatříš
- Odkazy na soubory a obrázky připojené k zahrnutému obsahu

<!-- translation-section: what-group-exports-exclude -->

### Co exporty skupiny nezahrnují

Pro ochranu soukromí členů a integrity hlasování exporty skupiny (CSV, XLSX, HTML a JSON) nezahrnují:

- Tajné podskupiny, do kterých nepatříš, včetně jejich členství a obsahu
- Podskupiny nebo záznamy, které byly smazány nebo čekají na smazání
- Anonymní ankety, které ještě nejsou uzavřené
- Hlasy nebo závěry z otevřených anket nastavených tak, aby skrývaly výsledky do uzavření hlasování (v exportech CSV, XLSX a HTML)
- Skryté důvody hlasů
- Přímá vlákna a ankety, které nepatří do skupiny

<!-- translation-section: export-individual-poll -->

## Export jednotlivé ankety

Chceš-li exportovat podrobné výsledky a každý hlas pro jednu anketu, otevři nabídku akcí ankety (`...`) a vyber **Exportovat výsledky (XLSX)** nebo **Exportovat výsledky (CSV)**. Anketu může exportovat každý, kdo ji může zobrazit, jakmile jsou k dispozici její výsledky; ankety nastavené tak, aby skrývaly výsledky do uzavření hlasování, lze exportovat až po uzavření.

**Exportovat výsledky (XLSX)** okamžitě stáhne jeden sešit `.xlsx` se třemi přehlednými listy:

- `Poll` — souhrn metadat ankety ve formátu klíč–hodnota, počty účastníků, kontext skupiny a vlákna, závěr a URL
- `Options` — pořadí každé možnosti, počet hlasů, nevážené skóre, vážené skóre, procenta a průměr
- `Votes` — řádek pro každého hlasujícího se sloupci `voter_id`, `voter_name`, `member_title`, `delegate`, `vote_weight`, `created_at`, `updated_at`, `cast_at`, `none_of_the_above`, `reason`, `reason_format` a jedním sloupcem pro každou možnost ankety (`cast_at` je prázdné u osob, které byly pozvány k hlasování, ale nehlasovaly; u anonymních anket jsou vynechána identifikační časová razítka a váhy hlasů)

**Exportovat výsledky (CSV)** stáhne stejné tři sekce (`poll`, `poll_options`, `votes`) v jednom souboru `.csv`.

U voleb metodou jednoho přenosného hlasu (STV) můžeš z nabídky akcí ankety vybrat také **Exportovat hlasovací lístky (BLT)** a stáhnout hlasovací lístky ve formátu OpenSTV `.blt` pro nezávislé ověření.

<!-- translation-section: print-thread-to-pdf -->

## Tisk vlákna do PDF

Pokud si chceš uložit jednotlivé vlákno pro vlastní záznamy, otevři jeho nabídku akcí a vyber **Tisknout**. Loomio vytvoří stránku HTML s komentáři, anketami, hlasy, závěry a formátováním vlákna. Pomocí nástroje pro tisk v prohlížeči ji vytiskni nebo ulož jako PDF, případně zkopíruj obsah do jiného dokumentu.

![Akce Tisknout u diskuse o vratných lahvích](discussion_print_discussion.png#width-90)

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
