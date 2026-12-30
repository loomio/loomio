---
sections:
  introduction: 812c7e397f7970b1
  export-data: 7e81f4bf0050bfbf
  export-group-data-as-csv: 4a803b2e44f0007b
  export-group-data-as-html: 03bbf2a09c22367a
  export-group-data-as-json: a08f1e1a5edff744
  import-your-group-data-on-another-loomio-server: 33d49c6c25be163b
  export-members-as-csv: b1e513c5000db570
  export-polls-as-csv: 2932610806bf37f7
  export-group-data-as-xlsx: '092b5c47c4f66482'
  what-group-exports-exclude: d63c9e2cd2a4d129
  export-individual-poll: c56bc28372511dab
generated:
  introduction: a4c06ebf1f643f7e
  export-data: cf69a4555c653efa
  export-group-data-as-csv: 8d4e8f667fb79208
  export-group-data-as-html: d28ee3cd2886cdaf
  export-group-data-as-json: ceaf472cf19dcd2b
  import-your-group-data-on-another-loomio-server: f52d7a8d297cc080
  export-members-as-csv: 9c161a8a4ad2c9ff
  export-polls-as-csv: fabafe42f795cf1e
  export-group-data-as-xlsx: d0b83eab9dccdd5f
  what-group-exports-exclude: 5ece6665f50f2980
  export-individual-poll: 20e892d91cc7604a
title: Andmete eksport
title_source: 29049648f87b87f5
title_generated: c958c2cedcd9d699
source_revision: 91c24b9851f6fb6c8fa8c97c0aadb950becc05ca
source_file: docs/help/en/user_manual/groups/data_export/index.md
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-30'
---

<!-- translation-section: introduction -->

# Grupi andmete varundamine või eksport

<!-- seo-description: Ekspordi Loomio grupi liikmed, hääletused, täielikud XLSX- ja CSV-arhiivid, HTML-arhiivid, JSON-varukoopiad ja üksikute hääletuste tulemused. -->

Grupi andmete ekspordiga saad:

- Auditeerida oma grupi liikmete nimekirja, rolle, ametinimetusi, delegaadi staatust ja hääle kaale arvutustabelis.
- Eksportida otsuste registri kõigist oma grupi ja alamgruppide hääletustest ning järeldustest.
- Arhiveerida või analüüsida oma grupi lõimi, kommentaare, hääletusi ja hääli XLSX-töövihikuna, eraldi CSV-tabelitena või HTML-arhiivina.
- Eksportida üksiku hääletuse tulemused XLSX-, CSV- või BLT-vormingus.
- [Printida või salvestada lõime PDF-ina või Markdownina](/en/user_manual/discussions/using_discussions#print) oma arhiivi jaoks.
- Viia oma grupi koos kasutajate, lõimede, hääletuste ja failidega üle teise Loomio serverisse.

Seda funktsiooni saad kasutada liikumiseks **loomio.com**-i (Loomio peamine majutatud teenus, mida majutatakse Saksamaal EL-is), sinu valitud piirkonnas asuva eraldiseisva [Private Loomio](/private-host/) eksemplari või sinu enda [ise majutatud serveri](https://github.com/loomio/loomio) vahel.

Kui haldad ise majutatud serverit ja soovid kolida Loomio hallatud majutusse või kui sinu organisatsioon vajab eraldiseisvat Private Loomio eksemplari või Uus-Meremaa valitsuse majutust domeenil `loomio.nz`, [võta meiega ühendust](/contact).

<!-- translation-section: export-data -->

## Ekspordi grupi andmed

Grupi andmeid saab eksportida ainult grupi administraator. Ava grupi lehel **Seaded** ja vali **Ekspordi grupi andmed**.

![Grupi andmete ekspordi leht, millel on CSV, XLSX, HTML ja JSON allalaadimisvalikud](group_export_group_data.png)

Loomio valmistab grupi ekspordid taustal ette ja saadab sulle e-postiga allalaadimislingi, kui fail on valmis. Lingid jäävad aktiivseks üheks nädalaks.

| Vorming | Väljund | Parim kasutusotstarve |
| --- | --- | --- |
| **Liikmed (CSV)** | Üks `.csv`-fail | Liikmete, rollide, ametinimetuste, delegaatide ja hääle kaalude auditeerimine enne hääletust või üldkoosolekut |
| **Hääletused (CSV)** | Üks `.csv`-fail | Hääletuste, osalusarvude, seadete ja järelduste otsuste registri ülevaatamine |
| **Kõik grupi andmed (XLSX)** | Üks `.xlsx`-töövihik (7 vahelehte) | Kõigi grupi tabelite avamine LibreOffice'is, Google Sheetsis, Numbersis või Excelis ilma lahtipakkimata |
| **Kõik grupi andmed (CSV zip)** | `.zip`-arhiiv, milles on üks `.csv` tabeli kohta | Kogu grupi ajaloo analüüsimine skriptides või arvutustabelites ilma lahtri pikkuse piiranguta |
| **HTML** | Üks `.html`-fail | Oma grupi arutelude ja hääletuste loetava brauseriarhiivi salvestamine |
| **JSON** | Üks `.json`-fail | Oma grupi viimine oma majutatud Loomio serverisse või täieliku varukoopia tegemine |

<!-- translation-section: export-members-as-csv -->

### Ekspordi liikmed CSV-na

Vali **Ekspordi liikmed CSV-na**, et luua üks `.csv`-fail, mis loetleb kõik aktiivsed liikmesused grupis ja kõigis kaasatud alamgruppides, ühe liikme reaga grupi kohta. Kui fail on valmis, saadab Loomio sulle e-postiga allalaadimislingi, mis kehtib ühe nädala.

Kaasatud veerud:

- `Group ID` ja `Group name`
- `User ID`, `User name` ja `User email`
- `Admin` ja `Moderator`
- `Title`
- `Delegate`
- `Vote weight`
- `Created at` ja `Accepted at`

See on kasulik, kui valmistud valimisteks või [kaalutud hääletamiseks](/en/user_manual/polls/weighted_voting) ja soovid enne hääletuse avamist arvutustabelis kontrollida kõigi delegaadi staatust, rolli ja hääle kaalu.

<!-- translation-section: export-polls-as-csv -->

### Ekspordi hääletused CSV-na

Vali **Ekspordi hääletused CSV-na**, et luua üks `.csv`-otsuste register, mis hõlmab kõiki eksporditavaid hääletusi kogu grupis ja kõigis kaasatud alamgruppides. Kui fail on valmis, saadab Loomio sulle e-postiga allalaadimislingi, mis kehtib ühe nädala.

Kaasatud veerud:

- `ID`, `Key`, `Group ID`, `Group name` ja `Topic ID`
- `Title`, `Poll type`, `Author ID` ja `Author name`
- `Opened at`, `Closing at` ja `Closed at`
- `Vote count cast` ja `Vote count eligible`
- `Weighted voting`, `Anonymous` ja `Hide results`
- `Outcome statement` ja `Poll URL`

Kui hääletus peidab tulemused kuni hääletamise sulgemiseni ja on endiselt avatud, jäetakse `Outcome statement` tühjaks kuni hääletuse sulgemiseni. Avatud anonüümsed hääletused jäetakse välja kuni nende sulgemiseni.

<!-- translation-section: export-group-data-as-xlsx -->

### Ekspordi kõik grupi andmed XLSX-ina

Vali **Ekspordi kõik grupi andmed XLSX-ina**, et luua taustal üks `.xlsx`-arvutustabeli töövihik. Kui fail on valmis, saadab Loomio sulle e-postiga allalaadimislingi, mis kehtib ühe nädala.

Töövihik sisaldab seitset vahelehte (`Groups`, `Memberships`, `Discussions`, `Comments`, `Polls`, `Stances` ja `Outcomes`) samade veergudega nagu CSV zip-ekspordis, külmutatud paksus kirjas päiseridu ja turvaliselt kirjutatud tekstilahtreid, et kasutaja teksti ei käivitataks kunagi valemina. Kuna XLSX-vorming piirab üksikute lahtrite pikkuse 32 767 tähemärgini, kärbitakse väga pikad postitused `.xlsx`-failis; kasuta CSV zip- või JSON-eksporti, kui vajad täielikku kärpimata teksti.

<!-- translation-section: export-group-data-as-csv -->

### Ekspordi kõik grupi andmed CSV-na (zip)

Vali **Ekspordi kõik grupi andmed CSV-na (zip)**, et valmistada taustal ette eksport. Kui see on valmis, saadab Loomio sulle e-postiga lingi (kehtib ühe nädala) `.zip`-arhiivi allalaadimiseks, mis sisaldab iga tabeli kohta ühte eraldi `.csv`-faili:

- `groups.csv` — grupp ja kaasatud alamgrupid (`ID`, `Key`, `Name`, `Description`, `Created at`)
- `memberships.csv` — aktiivsed liikmesused kaasatud gruppides samade veergudega nagu **Ekspordi liikmed CSV-na**
- `discussions.csv` — säilitatud arutelulõimed (`ID`, `Group ID`, `Group name`, `Topic ID`, `Author ID`, `Author name`, `Title`, `Description`, `Created at`); eraldiseisvad hääletused asuvad siinse faili asemel failis `polls.csv`
- `comments.csv` — säilitatud kommentaarid (`ID`, `Group ID`, `Topic ID`, `Author ID`, `Author name`, `Title`, `Body`, `Created at`)
- `polls.csv` — eksporditavad hääletused (`ID`, `Key`, `Group ID`, `Group name`, `Topic ID`, `Author ID`, `Author name`, `Title`, `Details`, `Poll type`, `Weighted voting`, `Anonymous`, `Hide results`, `Vote count cast`, `Vote count eligible`, `Opened at`, `Closing at`, `Closed at`, `Created at`)
- `stances.csv` — üksikud hääled (`ID`, `Poll ID`, `Participant ID`, `Author name`, `Weight`, `Reason`, `Latest`, `Cast at`, `Created at`, `Updated at`)
- `outcomes.csv` — salvestatud hääletuste järeldused (`ID`, `Poll ID`, `Author ID`, `Statement`, `Created at`, `Updated at`)

`Topic ID` seob read, mis kuuluvad samasse lõime failide `discussions.csv`, `polls.csv` ja `comments.csv` lõikes. Kuna iga tabel on omaette CSV-failis ühe päisereaga, saad avada mis tahes faili otse LibreOffice'is, Google Sheetsis, Numbersis, Excelis või andmeskriptis ning seda ilma käsitsi korrastamata sortida või filtreerida.

<!-- translation-section: export-group-data-as-html -->

### Ekspordi grupi andmed HTML-ina

Vali **Ekspordi grupi andmed HTML-ina**, et luua taustal üks loetav HTML-arhiiv. Kui fail on valmis, saadab Loomio sulle e-postiga allalaadimislingi, mis kehtib ühe nädala. Saad faili avada võrguühenduseta mis tahes veebibrauseris.

<!-- translation-section: export-group-data-as-json -->

### Ekspordi grupi andmed JSON-vormingus

Kasuta JSON-vormingut täieliku varukoopia tegemiseks või oma grupi andmete viimiseks oma majutatud Loomio serverisse. Loomio koostab ekspordi taustal ja saadab sulle e-postiga allalaadimislingi, mis kehtib ühe nädala.

JSON-eksport sisaldab:

- Gruppi, selle liikmeid ja liitumistaotlusi
- Lõimi, kommentaare, reaktsioone, silte, malle, teavitusi ja seotud kirjeid kaasatud gruppidest
- Hääletusi, valikuid, hääli ja järeldusi; anonüümne hääletus kaasatakse alles pärast selle sulgemist
- Alamgruppe, kuhu sa kuulud
- Avatud, suletud ja põhigrupile nähtavaid alamgruppe, kui ekspordid nende põhigrupi põhigrupi administraatorina, isegi kui sa nendesse alamgruppidesse ei kuulu
- Viiteid kaasatud sisule lisatud failidele ja piltidele

<!-- translation-section: what-group-exports-exclude -->

### Mida grupi ekspordid ei sisalda

Liikmete privaatsuse ja hääletamise usaldusväärsuse kaitsmiseks ei sisalda grupi ekspordid (CSV, XLSX, HTML ja JSON):

- Salajasi alamgruppe, kuhu sa ei kuulu, sealhulgas nende liikmeskonda ja sisu
- Alamgruppe või kirjeid, mis on kustutatud või ootavad kustutamist
- Anonüümseid hääletusi, mis ei ole suletud
- Hääli või järeldusi avatud hääletustest, mis on seadistatud peitma tulemusi kuni hääletamise sulgemiseni (CSV-, XLSX- ja HTML-ekspordis)
- Varjatud hääle põhjendusi
- Otselõimi ja hääletusi, mis ei kuulu gruppi

<!-- translation-section: export-individual-poll -->

## Ekspordi üksik hääletus

Ühe hääletuse üksikasjalike tulemuste ja iga hääle eksportimiseks ava hääletuse tegevuste menüü (`...`) ja vali **Ekspordi tulemused (XLSX)** või **Ekspordi tulemused (CSV)**. Igaüks, kes saab hääletust vaadata, saab selle eksportida niipea, kui selle tulemused on saadaval; hääletusi, mis on seadistatud peitma tulemusi kuni hääletamise sulgemiseni, saab eksportida alles pärast sulgemist.

**Ekspordi tulemused (XLSX)** laadib kohe alla ühe `.xlsx`-töövihiku kolme puhta vahelehega:

- `Poll` — võti-väärtus kokkuvõte hääletuse metaandmetest, osalusarvudest, grupi ja lõime kontekstist, järeldusest ja URL-ist
- `Options` — iga valiku koht, häälte arv, kaalumata skoor, kaalutud skoor, protsendid ja keskmine
- `Votes` — iga hääletaja rida veergudega `voter_id`, `voter_name`, `member_title`, `delegate`, `vote_weight`, `created_at`, `updated_at`, `cast_at`, `none_of_the_above`, `reason`, `reason_format` ja üks veerg iga hääletuse valiku kohta (`cast_at` on tühi inimestel, keda kutsuti hääletama, kuid kes ei ole häält andnud; tuvastavad ajatemplid ja hääle kaalud jäetakse anonüümsetel hääletustel välja)

**Ekspordi tulemused (CSV)** laadib alla samad kolm jaotist (`poll`, `poll_options`, `votes`) ühes `.csv`-failis.

Üksiku ülekantava hääle (STV) valimiste puhul saad hääletuse tegevuste menüüst valida ka **Ekspordi hääletussedelid (BLT)**, et laadida alla hääletussedelite mustrid OpenSTV `.blt`-vormingus sõltumatuks kontrollimiseks.

<!-- translation-section: import-your-group-data-on-another-loomio-server -->

## Impordi oma grupi andmed teises Loomio serveris

See jaotis on mõeldud administraatoritele, kes haldavad oma majutatud Loomio serverit. Seadistusjuhised leiad [Loomio repositooriumist](https://github.com/loomio/loomio).

1. Kopeeri `.json`-fail konteineri kausta `import`:

```sh
scp your-group-data.json username@some-domain.org:loomio-deploy/import
```

2. Ava töötavas konteineris Railsi konsool:

```sh
docker exec -ti loomio-app rails console
```

3. Käivita imporditeenus:

```ruby
GroupExportService.import('/import/your-group-data.json')
```
