---
title: Adatok exportálása
source_revision: 5e8f23aec8033885137faf1f5e07a260b1dacce4
source_file: docs/help/en/user_manual/groups/data_export/index.md
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-22'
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
  introduction: 53bfe8380017a92f
  export-data: 75223775eb35e67b
  export-group-data-as-csv: a92b9e4cf674d697
  export-group-data-as-html: e7b5b5143652108f
  export-group-data-as-json: 91030ec41bc47c1e
  import-your-group-data-on-another-loomio-server: 80e5fcd8e05ed2d0
  export-members-as-csv: 275c324193dc857e
  export-polls-as-csv: a44cf845974affca
  export-group-data-as-xlsx: 0bbc2504a6739167
  what-group-exports-exclude: a38c2531cf6a5fa3
  export-individual-poll: 9398a191cf73a382
title_source: 29049648f87b87f5
title_generated: 5469a70f111d4c58
---

<!-- translation-section: introduction -->

# Csoportadatok biztonsági mentése vagy exportálása

<!-- seo-description: Loomio-csoportok tagjainak, szavazásainak, teljes XLSX- és CSV-archívumainak, HTML-archívumainak, JSON-biztonsági mentéseinek és egyedi szavazási eredményeinek exportálása. -->

A csoportadatok exportálásával a következőket teheted:

- Ellenőrizheted a csoportod taglistáját, szerepköreit, tisztségeit, küldötti státuszait és szavazati súlyait egy táblázatkezelőben.
- Exportálhatsz egy döntési nyilvántartást a csoportod és alcsoportjaid összes szavazásáról és következtetéséről.
- Archiválhatod vagy elemezheted a csoportod szálait, hozzászólásait, szavazásait és szavazatait XLSX-munkafüzetként, különálló CSV-táblákként vagy HTML-archívumként.
- Exportálhatod egy-egy szavazás eredményeit XLSX-, CSV- vagy BLT-formátumban.
- [Kinyomtathatsz vagy PDF vagy Markdown formátumban menthetsz egy szálat](/en/user_manual/discussions/using_discussions#print) a nyilvántartásodhoz.
- Átköltöztetheted a csoportodat a felhasználóival, szálaival, szavazásaival és fájljaival együtt egy másik Loomio-szerverre.

Ezzel a funkcióval a Loomio tárhelyszolgáltatásáról [saját üzemeltetésű szerverre](https://github.com/loomio/loomio) költözhetsz. Ha saját szervert üzemeltetsz, és a Loomio felügyelt tárhelyszolgáltatására szeretnél költözni az USA-ban, az EU-ban vagy Ausztráliában, [lépj kapcsolatba velünk](/contact).

[Lépj kapcsolatba velünk](/contact), ha egy csoportot a loomio.com-ról valamelyik regionális szolgáltatásra szeretnél áthelyezni (Európában a loomio.eu-ra, Ausztráliában és Új-Zélandon pedig a loomio.nz-re).

<!-- translation-section: export-data -->

## Csoportadatok exportálása

Csak a csoport adminja exportálhatja a csoport adatait. Nyisd meg a **Beállítások** oldalt a csoport oldalán, és válaszd ki a **Csoport adatok letöltése** lehetőséget.

![A Csoport adatok letöltése oldal a CSV, XLSX, HTML és JSON letöltési lehetőségekkel](group_export_group_data.png)

A Loomio a háttérben elkészíti a csoportexportokat, és amikor a fájl elkészült, e-mailben elküldi neked a letöltési linket. A linkek egy hétig aktívak.

| Formátum | Kimenet | Mire a legjobb |
| --- | --- | --- |
| **Tagok (CSV)** | Egyetlen `.csv` fájl | A tagok, szerepkörök, tisztségek, küldöttek és szavazati súlyok ellenőrzésére szavazás vagy közgyűlés előtt |
| **Szavazások (CSV)** | Egyetlen `.csv` fájl | A szavazások, részvételi adatok, beállítások és következtetések döntési nyilvántartásának áttekintésére |
| **Összes csoportadat (XLSX)** | Egyetlen `.xlsx` munkafüzet (7 munkalap) | Az összes csoporttábla megnyitására LibreOffice-ban, Google Táblázatokban, Numbersban vagy Excelben kicsomagolás nélkül |
| **Összes csoportadat (CSV zip)** | Táblánként egy `.csv` fájlt tartalmazó `.zip` | A teljes csoporttörténet elemzésére szkriptekben vagy táblázatkezelőkben cellahossz-korlát nélkül |
| **HTML (zip)** | Egymáshoz kapcsolt `.html` oldalakat tartalmazó `.zip` | A csoportod, alcsoportjaid, szálaid, szavazásaid és tagjaid offline böngészésére webböngészőben vagy oldalak nyomtatására |
| **JSON** | Egyetlen `.json` fájl | A csoportod áthelyezésére saját üzemeltetésű Loomio-szerverre vagy teljes biztonsági mentés készítésére |

<!-- translation-section: export-members-as-csv -->

### Tagok exportálása CSV-ként

Válaszd ki a **Tagok exportálása CSV-ként** lehetőséget egyetlen `.csv` fájl létrehozásához, amely felsorolja a csoport és a bevont alcsoportok minden aktív tagságát, csoportonként egy tagsorral. Amikor elkészült, a Loomio e-mailben elküld neked egy egy hétig érvényes letöltési linket.

A fájlban szereplő oszlopok:

- `Group ID` és `Group name`
- `User ID`, `User name` és `User email`
- `Admin` és `Moderator`
- `Title`
- `Delegate`
- `Vote weight`
- `Created at` és `Accepted at`

Ez akkor hasznos, ha választásra vagy [súlyozott szavazásra](/en/user_manual/polls/weighted_voting) készülsz, és a szavazás megnyitása előtt táblázatkezelőben szeretnéd ellenőrizni mindenki küldötti státuszát, szerepkörét és szavazati súlyát.

<!-- translation-section: export-polls-as-csv -->

### Szavazások exportálása CSV-ként

Válaszd ki a **Szavazások exportálása CSV-ként** lehetőséget egyetlen `.csv` döntési nyilvántartás létrehozásához, amely lefedi a csoport és a bevont alcsoportok összes exportálható szavazását. Amikor elkészült, a Loomio e-mailben elküld neked egy egy hétig érvényes letöltési linket.

A fájlban szereplő oszlopok:

- `ID`, `Key`, `Group ID`, `Group name` és `Topic ID`
- `Title`, `Poll type`, `Author ID` és `Author name`
- `Opened at`, `Closing at` és `Closed at`
- `Vote count cast` és `Vote count eligible`
- `Weighted voting`, `Anonymous` és `Hide results`
- `Outcome statement` és `Poll URL`

Ha egy szavazás elrejti az eredményeket a szavazás lezárásáig, és még nyitva van, az `Outcome statement` oszlop üres marad a szavazás lezárásáig. A nyitott névtelen szavazások a lezárásukig kimaradnak az exportból.

<!-- translation-section: export-group-data-as-xlsx -->

### Összes csoportadat exportálása XLSX-ként

Válaszd ki az **Összes csoportadat exportálása XLSX-ként** lehetőséget, hogy a háttérben létrejöjjön egyetlen `.xlsx` munkafüzet. Amikor elkészült, a Loomio e-mailben elküld neked egy egy hétig érvényes letöltési linket.

A munkafüzet hét munkalapot tartalmaz (`Groups`, `Memberships`, `Discussions`, `Comments`, `Polls`, `Stances` és `Outcomes`), ugyanazokkal az oszlopokkal, mint a CSV zip export, rögzített félkövér fejlécsorokkal, és biztonságosan írt szöveges cellákkal, hogy a felhasználói szöveg soha ne értékelődjön ki képletként. Mivel az XLSX formátum az egyes cellákat 32 767 karakterre korlátozza, a nagyon hosszú bejegyzések csonkolódnak az `.xlsx` fájlban; használd a CSV zip vagy a JSON exportot, ha a teljes, csonkolatlan szövegre van szükséged.

<!-- translation-section: export-group-data-as-csv -->

### Összes csoportadat exportálása CSV-ként (zip)

Válaszd ki az **Összes csoportadat exportálása CSV-ként (zip)** lehetőséget a háttérben futó export előkészítéséhez. Amikor elkészült, a Loomio e-mailben elküld neked egy egy hétig érvényes linket egy `.zip` archívum letöltéséhez, amely minden táblához egy külön `.csv` fájlt tartalmaz:

- `groups.csv` — a csoport és a bevont alcsoportok (`ID`, `Key`, `Name`, `Description`, `Created at`)
- `memberships.csv` — aktív tagságok a bevont csoportokban, ugyanazokkal az oszlopokkal, mint a **Tagok exportálása CSV-ként** esetében
- `discussions.csv` — megőrzött beszélgetési szálak (`ID`, `Group ID`, `Group name`, `Topic ID`, `Author ID`, `Author name`, `Title`, `Description`, `Created at`); az önálló szavazások nem itt, hanem a `polls.csv` fájlban szerepelnek
- `comments.csv` — megőrzött hozzászólások (`ID`, `Group ID`, `Topic ID`, `Author ID`, `Author name`, `Title`, `Body`, `Created at`)
- `polls.csv` — exportálható szavazások (`ID`, `Key`, `Group ID`, `Group name`, `Topic ID`, `Author ID`, `Author name`, `Title`, `Details`, `Poll type`, `Weighted voting`, `Anonymous`, `Hide results`, `Vote count cast`, `Vote count eligible`, `Opened at`, `Closing at`, `Closed at`, `Created at`)
- `stances.csv` — egyedi szavazatok (`ID`, `Poll ID`, `Participant ID`, `Author name`, `Weight`, `Reason`, `Latest`, `Cast at`, `Created at`, `Updated at`)
- `outcomes.csv` — rögzített szavazási következtetések (`ID`, `Poll ID`, `Author ID`, `Statement`, `Created at`, `Updated at`)

A `Topic ID` köti össze az azonos szálhoz tartozó sorokat a `discussions.csv`, a `polls.csv` és a `comments.csv` fájlok között. Mivel minden tábla saját CSV-fájlban van egyetlen fejlécsorral, bármelyik fájlt közvetlenül megnyithatod LibreOffice-ban, Google Táblázatokban, Numbersban, Excelben vagy egy adatelemző szkriptben, és kézi tisztítás nélkül rendezheted vagy szűrheted.

<!-- translation-section: export-group-data-as-html -->

### Csoportarchívum exportálása HTML-ként (zip)

Válaszd ki az **Exportálja a csoportadatokat HTML-ként** lehetőséget, hogy a háttérben létrejöjjön a csoportod böngészhető offline HTML-archívuma. Amikor elkészült, a Loomio e-mailben elküld neked egy egy hétig érvényes letöltési linket.

Csomagold ki a letöltött fájlt, és nyisd meg az `index.html` fájlt bármelyik webböngészőben. Az archívum tükrözi a csoportod elrendezését, és egymáshoz kapcsolt oldalakat tartalmaz a következőkhöz:

- A fő csoport és minden belefoglalt alcsoport, lapokkal és élő szűréssel a **Szálak**, **Szavazások**, **Tagok** és **Alcsoportok** számára
- Minden megőrzött beszélgetési szál (`threads/`), beleértve a teljes, nem lapozott tevékenységfolyamot, a hozzászólásokat, a beágyazott szavazási eredményeket és az egyes szavazásokra mutató linkeket
- Minden exportálható szavazás (`polls/`), amely megmutatja a szavazási szabályokat, eredményeket, következtetéseket, az egyéni szavazatokat és indoklásokat (a nem névtelen szavazásoknál), valamint az önálló szavazásokhoz fűzött hozzászólásokat

Az archívum oldalai ugyanazt a nyomtatható elrendezést használják, amelyet akkor kapsz, amikor a Loomióban a **Nyomtatás** lehetőséget választod egy szálnál vagy szavazásnál. A tagok e-mail-címei nem szerepelnek a tagjegyzékben.

<!-- translation-section: export-group-data-as-json -->

### Csoportadatok exportálása JSON-ként

Használd a JSON-formátumot teljes biztonsági mentés készítéséhez vagy a csoportod adatainak áthelyezéséhez egy saját üzemeltetésű Loomio-szerverre. A Loomio a háttérben elkészíti az exportot, és e-mailben elküld neked egy egy hétig érvényes letöltési linket.

A JSON-export a következőket tartalmazza:

- A csoportot, a tagjait és a tagsági kérelmeket
- Az exportban szereplő csoportok szálait, hozzászólásait, reakcióit, címkéit, sablonjait, értesítéseit és kapcsolódó rekordjait
- A szavazásokat, lehetőségeket, szavazatokat és következtetéseket; a névtelen szavazások csak a lezárásuk után kerülnek bele
- Azokat az alcsoportokat, amelyeknek tagja vagy
- A nyílt, zárt és a szülőcsoport számára látható alcsoportokat, ha a szülőcsoportjukat annak adminjaként exportálod, akkor is, ha nem vagy tagja ezeknek az alcsoportoknak
- Az exportban szereplő tartalomhoz csatolt fájlokra és képekre mutató hivatkozásokat

<!-- translation-section: what-group-exports-exclude -->

### Mit nem tartalmaznak a csoportexportok

A tagok adatvédelmének és a szavazás integritásának védelme érdekében a csoportexportok (CSV, XLSX, HTML és JSON) nem tartalmazzák a következőket:

- Azokat a titkos alcsoportokat, amelyeknek nem vagy tagja, beleértve a tagságukat és a tartalmukat
- A törölt vagy törlésre váró alcsoportokat és rekordokat
- A még le nem zárt névtelen szavazásokat
- Az olyan nyitott szavazások szavazatait és következtetéseit, amelyeknél be van állítva az eredmények elrejtése a szavazás lezárásáig (CSV-, XLSX- és HTML-exportokban)
- A kitakart szavazati indoklásokat
- A csoporthoz nem tartozó közvetlen szálakat és szavazásokat

<!-- translation-section: export-individual-poll -->

## Egyedi szavazás exportálása

Egyetlen szavazás részletes eredményeinek és minden egyes szavazatának exportálásához nyisd meg a szavazás műveletek menüjét (`...`), és válaszd ki a **Nyomtatás**, az **Eredmények exportálása (XLSX)** vagy az **Eredmények exportálása (CSV)** lehetőséget. Bárki kinyomtathatja a szavazást, aki megtekintheti, és bárki exportálhatja XLSX vagy CSV formátumban, aki megtekintheti, amint az eredményei elérhetők; azok a szavazások, amelyek a szavazás lezárásáig elrejtik az eredményeket, a lezárásig elrejtik az eredményeket és a szavazatokat.

Az **Eredmények exportálása (XLSX)** azonnal letölt egyetlen `.xlsx` munkafüzetet három áttekinthető munkalappal:

- `Poll` — kulcs-érték összefoglaló a szavazás metaadatairól, részvételi számairól, csoport- és szálleírásáról, következtetéséről és URL-jéről
- `Options` — az egyes lehetőségek helyezése, szavazatszáma, súlyozatlan pontszáma, súlyozott pontszáma, százalékos arányai és átlaga
- `Votes` — minden szavazóhoz egy sor a `voter_id`, `voter_name`, `member_title`, `delegate`, `vote_weight`, `created_at`, `updated_at`, `cast_at`, `none_of_the_above`, `reason`, `reason_format` oszlopokkal, valamint szavazási lehetőségenként egy-egy oszloppal (a `cast_at` üres azoknál, akiket meghívtak szavazni, de még nem adtak le szavazatot; a névtelen szavazásoknál az azonosításra alkalmas időbélyegek és szavazati súlyok kimaradnak)

Az **Eredmények exportálása (CSV)** ugyanezt a három szakaszt (`poll`, `poll_options`, `votes`) tölti le egyetlen `.csv` fájlban.

Egyetlen átruházható szavazat (STV) típusú választásoknál az **Export szavazólapok (BLT)** lehetőséget is kiválaszthatod a szavazás műveletek menüjéből, amellyel OpenSTV `.blt` formátumban töltheted le a szavazólap-mintákat független ellenőrzéshez.

<!-- translation-section: import-your-group-data-on-another-loomio-server -->

## Csoportadatok importálása egy másik Loomio-szerverre

Ez a szakasz a saját Loomio-szervert üzemeltető adminisztrátoroknak szól. A beállítási útmutatót a [Loomio kódtárában](https://github.com/loomio/loomio) találod.

1. Másold a `.json` fájlt a konténer `import` mappájába:

```sh
scp your-group-data.json username@some-domain.org:loomio-deploy/import
```

2. Nyisd meg a Rails-konzolt a futó konténerben:

```sh
docker exec -ti loomio-app rails console
```

3. Futtasd az importálási szolgáltatást:

```ruby
GroupExportService.import('/import/your-group-data.json')
```
