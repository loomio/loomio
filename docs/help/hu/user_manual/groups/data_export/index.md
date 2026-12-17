---
title: Adatok exportálása
source_revision: 333612a2c91a2016b447ce7f64aa59f11b4bf00f
source_file: docs/help/en/user_manual/groups/data_export/index.md
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-17'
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
  introduction: a7abf8826188f5d5
  export-data: 6a2ab4ce72eda4ab
  export-group-data-as-csv: e691f0cb432f7dc8
  export-group-data-as-html: 95fa1c4d337f1c20
  export-group-data-as-json: d9e8c1eb9eaf1a80
  print-thread-to-pdf: 60eff96097bbe7e7
  import-your-group-data-on-another-loomio-server: 80e5fcd8e05ed2d0
  export-members-as-csv: b075aca1843998f3
  export-polls-as-csv: d4cf5af7fc22d107
  export-group-data-as-xlsx: 578e3201f56b3269
  what-group-exports-exclude: 137e989004b8dea0
  export-individual-poll: 04f9c7d73f944ff6
title_source: 29049648f87b87f5
title_generated: 5469a70f111d4c58
---

<!-- translation-section: introduction -->

# Csoportadatok biztonsági mentése vagy exportálása

<!-- seo-description: Exportálj Loomio-csoporttagokat, szavazásokat, teljes XLSX- és CSV-archívumokat, HTML-archívumokat, JSON biztonsági mentéseket és egyedi szavazási eredményeket. -->

A csoportadatok exportálásával a következőket teheted:

- Ellenőrizheted a csoportod taglistáját, szerepköreit, címeit, küldötti státuszait és szavazati súlyait egy táblázatkezelőben.
- Exportálhatsz egy döntési nyilvántartást a csoportod és alcsoportjaid összes szavazásáról és következtetéséről.
- Archiválhatod vagy elemezheted a csoportod szálait, hozzászólásait, szavazásait és szavazatait XLSX-munkafüzetként, külön CSV-táblákként vagy HTML-archívumként.
- Exportálhatod egy-egy szavazás eredményeit XLSX-, CSV- vagy BLT-formátumban.
- [Kinyomtathatsz vagy PDF-ként menthetsz egy szálat vagy szavazást a nyilvántartásodhoz.](#print-thread-to-pdf)
- Átköltöztetheted a csoportodat a felhasználóival, szálaival, szavazásaival és fájljaival együtt egy másik Loomio-szerverre.

Ezzel a funkcióval a Loomio tárhelyszolgáltatásáról [saját üzemeltetésű szerverre](https://github.com/loomio/loomio) költözhetsz. Ha saját szervert üzemeltetsz, és a Loomio felügyelt tárhelyszolgáltatására szeretnél költözni az USA-ban, az EU-ban vagy Ausztráliában, [lépj kapcsolatba velünk](/contact).

[Lépj kapcsolatba velünk](/contact), ha egy csoportot a loomio.com-ról valamelyik regionális szolgáltatásra szeretnél áthelyezni: Európában a loomio.eu-ra, Ausztráliában és Új-Zélandon pedig a loomio.nz-re.

<!-- translation-section: export-data -->

## Csoportadatok exportálása

Csak a csoport adminja exportálhatja a csoport adatait. Nyisd meg a **Beállítások** oldalt a csoport oldalán, és válaszd ki a **Csoport adatok letöltése** lehetőséget.

![Csoport adatok letöltése művelet az Oatmilk Cooperative beállítási oldalán](group_export_group_data.png)

A Loomio a háttérben elkészíti a csoportexportokat, és amikor a fájl elkészült, e-mailben elküldi neked a letöltési linket. A linkek egy hétig maradnak aktívak.

| Formátum | Kimenet | Mire a legjobb |
| --- | --- | --- |
| **Tagok (CSV)** | Egyetlen `.csv` fájl | Tagok, szerepkörök, címek, küldöttek és szavazati súlyok ellenőrzése szavazás vagy közgyűlés előtt |
| **Szavazások (CSV)** | Egyetlen `.csv` fájl | Szavazások, részvételi adatok, beállítások és következtetések döntési nyilvántartásának áttekintése |
| **Összes csoportadat (XLSX)** | Egyetlen `.xlsx` munkafüzet (7 munkalap) | Az összes csoporttábla megnyitása LibreOffice-ban, Google Táblázatokban, Numbersben vagy Excelben kicsomagolás nélkül |
| **Összes csoportadat (CSV zip)** | `.zip` fájl, táblánként egy `.csv` fájllal | A csoport teljes történetének elemzése szkriptekben vagy táblázatkezelőkben cellahossz-korlát nélkül |
| **HTML** | Egyetlen `.html` fájl | A csoportod beszélgetéseinek és szavazásainak olvasható, böngészőben megnyitható archívumként való mentése |
| **JSON** | Egyetlen `.json` fájl | A csoportod átköltöztetése saját üzemeltetésű Loomio-szerverre vagy teljes biztonsági mentés készítése |

<!-- translation-section: export-members-as-csv -->

### Tagok exportálása CSV-ként

Válaszd a **Tagok exportálása CSV-ként** lehetőséget egyetlen `.csv` fájl létrehozásához, amely felsorolja az összes aktív tagságot a csoportban és a beleértett alcsoportokban, csoportonként egy tagi sorral. Amikor elkészült, a Loomio e-mailben elküld neked egy egy hétig érvényes letöltési linket.

A fájl a következő oszlopokat tartalmazza:

- `Group ID` és `Group name`
- `User ID`, `User name` és `User email`
- `Admin` és `Moderator`
- `Title`
- `Delegate`
- `Vote weight`
- `Created at` és `Accepted at`

Ez akkor hasznos, ha választásra vagy [súlyozott szavazásra](/en/user_manual/polls/weighted_voting) készülsz, és a szavazás megnyitása előtt egy táblázatkezelőben szeretnéd ellenőrizni mindenki küldötti státuszát, szerepkörét és szavazati súlyát.

<!-- translation-section: export-polls-as-csv -->

### Szavazások exportálása CSV-ként

Válaszd a **Szavazások exportálása CSV-ként** lehetőséget egyetlen `.csv` döntési nyilvántartás létrehozásához, amely lefedi a csoport és a beleértett alcsoportok minden exportálható szavazását. Amikor elkészült, a Loomio e-mailben elküld neked egy egy hétig érvényes letöltési linket.

A fájl a következő oszlopokat tartalmazza:

- `ID`, `Key`, `Group ID`, `Group name` és `Topic ID`
- `Title`, `Poll type`, `Author ID` és `Author name`
- `Opened at`, `Closing at` és `Closed at`
- `Vote count cast` és `Vote count eligible`
- `Weighted voting`, `Anonymous` és `Hide results`
- `Outcome statement` és `Poll URL`

Ha egy szavazás elrejti az eredményeket a szavazás lezárásáig és még nyitva van, a `Outcome statement` mező üres marad a szavazás lezárásáig. A nyitott névtelen szavazások a lezárásukig kimaradnak az exportból.

<!-- translation-section: export-group-data-as-xlsx -->

### Összes csoportadat exportálása XLSX-ként

Válaszd az **Összes csoportadat exportálása XLSX-ként** lehetőséget egyetlen `.xlsx` táblázatkezelő-munkafüzet háttérben történő létrehozásához. Amikor elkészült, a Loomio e-mailben elküld neked egy egy hétig érvényes letöltési linket.

A munkafüzet hét munkalapot tartalmaz (`Groups`, `Memberships`, `Discussions`, `Comments`, `Polls`, `Stances` és `Outcomes`) a CSV zip exporttal megegyező oszlopokkal, rögzített félkövér fejlécsorokkal, valamint biztonságosan írt szövegcellákkal, így a felhasználói szöveg soha nem fut le képletként. Mivel az XLSX-formátum az egyes cellákat 32 767 karakterre korlátozza, a nagyon hosszú bejegyzések csonkulnak a `.xlsx` fájlban; használd a CSV zip vagy a JSON exportot, ha teljes, csonkítatlan szövegre van szükséged.

<!-- translation-section: export-group-data-as-csv -->

### Összes csoportadat exportálása CSV-ként (zip)

Válaszd az **Összes csoportadat exportálása CSV-ként (zip)** lehetőséget egy háttérben futó export előkészítéséhez. Amikor befejeződött, a Loomio e-mailben elküld neked egy (egy hétig érvényes) linket egy `.zip` archívum letöltéséhez, amely minden táblához egy-egy külön `.csv` fájlt tartalmaz:

- `groups.csv` — a csoport és a beleértett alcsoportok (`ID`, `Key`, `Name`, `Description`, `Created at`)
- `memberships.csv` — aktív tagságok a beleértett csoportokban, a **Tagok exportálása CSV-ként** exporttal megegyező oszlopokkal
- `discussions.csv` — megtartott beszélgetési szálak (`ID`, `Group ID`, `Group name`, `Topic ID`, `Author ID`, `Author name`, `Title`, `Description`, `Created at`); az önálló szavazások nem itt, hanem a `polls.csv` fájlban jelennek meg
- `comments.csv` — megtartott hozzászólások (`ID`, `Group ID`, `Topic ID`, `Author ID`, `Author name`, `Title`, `Body`, `Created at`)
- `polls.csv` — exportálható szavazások (`ID`, `Key`, `Group ID`, `Group name`, `Topic ID`, `Author ID`, `Author name`, `Title`, `Details`, `Poll type`, `Weighted voting`, `Anonymous`, `Hide results`, `Vote count cast`, `Vote count eligible`, `Opened at`, `Closing at`, `Closed at`, `Created at`)
- `stances.csv` — egyedi szavazatok (`ID`, `Poll ID`, `Participant ID`, `Author name`, `Weight`, `Reason`, `Latest`, `Cast at`, `Created at`, `Updated at`)
- `outcomes.csv` — rögzített szavazási következtetések (`ID`, `Poll ID`, `Author ID`, `Statement`, `Created at`, `Updated at`)

A `Topic ID` köti össze az ugyanabba a szálba tartozó sorokat a `discussions.csv`, a `polls.csv` és a `comments.csv` fájlok között. Mivel minden tábla saját, egyetlen fejlécsorral rendelkező CSV-fájlban van, bármelyik fájlt közvetlenül megnyithatod LibreOffice-ban, Google Táblázatokban, Numbersben, Excelben vagy egy adatszkriptben, és kézi tisztítás nélkül rendezheted vagy szűrheted.

<!-- translation-section: export-group-data-as-html -->

### Csoportadatok exportálása HTML-ként

Válaszd az **Exportálja a csoportadatokat HTML-ként** lehetőséget egyetlen olvasható HTML-archívum háttérben történő létrehozásához. Amikor elkészült, a Loomio e-mailben elküld neked egy egy hétig érvényes letöltési linket. A fájlt bármelyik webböngészőben megnyithatod offline is.

<!-- translation-section: export-group-data-as-json -->

### Csoportadatok exportálása JSON-ként

Használd a JSON-formátumot teljes biztonsági mentés készítéséhez vagy a csoportod adatainak áthelyezéséhez egy saját üzemeltetésű Loomio-szerverre. A Loomio a háttérben állítja össze az exportot, és e-mailben elküld neked egy egy hétig érvényes letöltési linket.

A JSON-export a következőket tartalmazza:

- A csoportot, a tagjait és a tagsági kérelmeket
- Az exportban szereplő csoportok szálait, hozzászólásait, reakcióit, címkéit, sablonjait, értesítéseit és kapcsolódó rekordjait
- A szavazásokat, lehetőségeket, szavazatokat és következtetéseket; a névtelen szavazások csak a lezárásuk után kerülnek bele
- Azokat az alcsoportokat, amelyeknek tagja vagy
- A nyílt, zárt és a szülőcsoport számára látható alcsoportokat, ha a szülőcsoportjukat annak adminjaként exportálod, akkor is, ha nem vagy tagja ezeknek az alcsoportoknak
- Az exportban szereplő tartalomhoz csatolt fájlokra és képekre mutató hivatkozásokat

<!-- translation-section: what-group-exports-exclude -->

### Mit nem tartalmaznak a csoportexportok

A tagok adatvédelme és a szavazás integritása érdekében a csoportexportok (CSV, XLSX, HTML és JSON) nem tartalmazzák a következőket:

- Azokat a titkos alcsoportokat, amelyeknek nem vagy tagja, beleértve a tagságukat és a tartalmukat
- A törölt vagy törlésre váró alcsoportokat és rekordokat
- A még le nem zárt névtelen szavazásokat
- Az olyan nyitott szavazások szavazatait és következtetéseit, amelyeknél az eredmények a szavazás lezárásáig rejtve vannak (CSV-, XLSX- és HTML-exportokban)
- A kitakart szavazati indoklásokat
- A csoporthoz nem tartozó közvetlen szálakat és szavazásokat

<!-- translation-section: export-individual-poll -->

## Egyedi szavazás exportálása

Egyetlen szavazás részletes eredményeinek és minden egyes szavazatának exportálásához nyisd meg a szavazás műveletek menüjét (`...`), és válaszd az **Eredmények exportálása (XLSX)** vagy az **Eredmények exportálása (CSV)** lehetőséget. Bárki exportálhatja a szavazást, aki megtekintheti, amint az eredményei elérhetők; azok a szavazások, amelyeknél az eredmények a szavazás lezárásáig rejtve vannak, csak a lezárás után exportálhatók.

Az **Eredmények exportálása (XLSX)** azonnal letölt egyetlen `.xlsx` munkafüzetet három áttekinthető munkalappal:

- `Poll` — kulcs-érték összefoglaló a szavazás metaadatairól, a részvételi adatokról, a csoport- és szálleírásról, a következtetésről és az URL-ről
- `Options` — az egyes lehetőségek rangsora, szavazatszáma, súlyozatlan pontszáma, súlyozott pontszáma, százalékos arányai és átlaga
- `Votes` — szavazónként egy sor a `voter_id`, `voter_name`, `member_title`, `delegate`, `vote_weight`, `created_at`, `updated_at`, `cast_at`, `none_of_the_above`, `reason`, `reason_format` oszlopokkal, valamint a szavazás minden lehetőségéhez egy-egy oszloppal (a `cast_at` üres azoknál, akiket meghívtak szavazni, de még nem adtak le szavazatot; a névtelen szavazásoknál az azonosításra alkalmas időbélyegek és a szavazati súlyok kimaradnak)

Az **Eredmények exportálása (CSV)** ugyanezt a három szakaszt (`poll`, `poll_options`, `votes`) tölti le egyetlen `.csv` fájlban.

Az egyetlen átruházható szavazat (STV) típusú választásoknál a szavazás műveletek menüjéből az **Export szavazólapok (BLT)** lehetőséget is választhatod, amellyel OpenSTV `.blt` formátumban töltheted le a szavazólap-mintákat független ellenőrzéshez.

<!-- translation-section: print-thread-to-pdf -->

## Szál nyomtatása PDF-be

Ha meg szeretnél őrizni egy szálat, nyisd meg a műveleti menüjét, és válaszd ki a **Nyomtatás** lehetőséget. A Loomio létrehoz egy HTML-oldalt a szál hozzászólásaival, szavazásaival, szavazataival, következtetéseivel és formázásával. A böngésződ nyomtatási eszközével nyomtasd ki vagy mentsd PDF-ként, vagy másold át a tartalmát egy másik dokumentumba.

![Nyomtatás művelet a visszaváltható palackokról szóló beszélgetésnél](discussion_print_discussion.png#width-90)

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
