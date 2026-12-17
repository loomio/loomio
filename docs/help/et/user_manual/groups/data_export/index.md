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
  introduction: 222278c80ac3477f
  export-data: b3f47517908fca7d
  export-group-data-as-csv: 185d3214c619acd9
  export-group-data-as-html: d28ee3cd2886cdaf
  export-group-data-as-json: ceaf472cf19dcd2b
  print-thread-to-pdf: af4080692d4d1e4f
  import-your-group-data-on-another-loomio-server: f52d7a8d297cc080
  export-members-as-csv: 5fc6c6716f1cbb3a
  export-polls-as-csv: b247ab2c5a27c519
  export-group-data-as-xlsx: 261fd123204cd792
  what-group-exports-exclude: ec7b2a79cac99a15
  export-individual-poll: 37dd00b29da62328
title: Andmete eksport
title_source: 29049648f87b87f5
title_generated: c958c2cedcd9d699
source_revision: 333612a2c91a2016b447ce7f64aa59f11b4bf00f
source_file: docs/help/en/user_manual/groups/data_export/index.md
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-17'
---

<!-- translation-section: introduction -->

# Grupi andmete varundamine või eksport

<!-- seo-description: Ekspordi Loomio grupi liikmed, hääletused, täielikud XLSX- ja CSV-arhiivid, HTML-arhiivid, JSON-varukoopiad ning üksikute hääletuste tulemused. -->

Grupi andmete ekspordiga saad:

- Auditeerida arvutustabelis oma grupi liikmete nimekirja, rolle, tiitleid, delegaadi staatust ja hääle kaale.
- Eksportida otsuste registri kõigist hääletustest ja järeldustest oma grupis ja alamgruppides.
- Arhiveerida või analüüsida oma grupi lõimi, kommentaare, hääletusi ja hääli XLSX-töövihikuna, eraldi CSV-tabelitena või HTML-arhiivina.
- Eksportida üksiku hääletuse tulemused XLSX-, CSV- või BLT-vormingus.
- [Printida või salvestada lõime või hääletuse PDF-ina oma arhiivi jaoks.](#print-thread-to-pdf)
- Viia oma grupi koos kasutajate, lõimede, hääletuste ja failidega üle teise Loomio serverisse.

Seda funktsiooni saad kasutada Loomio majutatud teenusest [oma majutatud serverisse](https://github.com/loomio/loomio) kolimiseks. Kui haldad oma serverit ja soovid kolida Loomio hallatud majutusse USA-s, EL-is või Austraalias, [võta meiega ühendust](/contact).

[Võta meiega ühendust](/contact), kui soovid grupi üle viia aadressilt loomio.com piirkondlikku teenusesse (loomio.eu Euroopa jaoks või loomio.nz Austraalia ja Uus-Meremaa jaoks).

<!-- translation-section: export-data -->

## Ekspordi grupi andmed

Grupi andmeid saab eksportida ainult grupi administraator. Ava grupi lehel **Seaded** ja vali **Ekspordi grupi andmed**.

![Grupi andmete eksportimise tegevus Oatmilk Cooperative'i seadete lehel](group_export_group_data.png)

Loomio valmistab grupi ekspordid taustal ette ja saadab sulle e-postiga allalaadimislingi, kui fail on valmis. Lingid jäävad aktiivseks üheks nädalaks.

| Vorming | Väljund | Sobib kõige paremini |
| --- | --- | --- |
| **Liikmed (CSV)** | Üks `.csv`-fail | Liikmete, rollide, tiitlite, delegaatide ja hääle kaalude auditeerimiseks enne hääletust või üldkoosolekut |
| **Hääletused (CSV)** | Üks `.csv`-fail | Hääletuste, osalejate arvu, seadete ja järelduste otsuste registri ülevaatamiseks |
| **Kõik grupi andmed (XLSX)** | Üks `.xlsx`-töövihik (7 vahekaarti) | Kõigi grupi tabelite avamiseks LibreOffice'is, Google Sheetsis, Numbersis või Excelis ilma lahti pakkimata |
| **Kõik grupi andmed (CSV zip)** | `.zip`-fail ühe `.csv`-failiga tabeli kohta | Kogu grupi ajaloo analüüsimiseks skriptides või arvutustabelites ilma lahtri pikkuse piiranguta |
| **HTML** | Üks `.html`-fail | Oma grupi arutelude ja hääletuste loetava brauseriarhiivi salvestamiseks |
| **JSON** | Üks `.json`-fail | Oma grupi viimiseks oma majutatud Loomio serverisse või täieliku varukoopia tegemiseks |

<!-- translation-section: export-members-as-csv -->

### Ekspordi liikmed CSV-na

Vali **Ekspordi liikmed CSV-na**, et luua üks `.csv`-fail, mis loetleb kõik aktiivsed liikmesused grupis ja kaasatud alamgruppides, ühe liikme reaga grupi kohta. Kui fail on valmis, saadab Loomio sulle e-postiga allalaadimislingi, mis kehtib ühe nädala.

Kaasatud veerud:

- `Group ID` ja `Group name`
- `User ID`, `User name` ja `User email`
- `Admin` ja `Moderator`
- `Title`
- `Delegate`
- `Vote weight`
- `Created at` ja `Accepted at`

See on kasulik valimisteks või [kaalutud hääletamiseks](/en/user_manual/polls/weighted_voting) valmistumisel, kui soovid enne hääletuse avamist arvutustabelis kontrollida kõigi delegaadi staatust, rolli ja hääle kaalu.

<!-- translation-section: export-polls-as-csv -->

### Ekspordi hääletused CSV-na

Vali **Ekspordi hääletused CSV-na**, et luua üks `.csv`-vormingus otsuste register, mis hõlmab kõiki eksporditavaid hääletusi grupis ja kaasatud alamgruppides. Kui fail on valmis, saadab Loomio sulle e-postiga allalaadimislingi, mis kehtib ühe nädala.

Kaasatud veerud:

- `ID`, `Key`, `Group ID`, `Group name` ja `Topic ID`
- `Title`, `Poll type`, `Author ID` ja `Author name`
- `Opened at`, `Closing at` ja `Closed at`
- `Vote count cast` ja `Vote count eligible`
- `Weighted voting`, `Anonymous` ja `Hide results`
- `Outcome statement` ja `Poll URL`

Kui hääletus peidab tulemused kuni hääletamise sulgemiseni ja on endiselt avatud, jääb `Outcome statement` tühjaks kuni hääletuse sulgemiseni. Avatud anonüümsed hääletused jäetakse välja kuni nende sulgemiseni.

<!-- translation-section: export-group-data-as-xlsx -->

### Ekspordi kõik grupi andmed XLSX-ina

Vali **Ekspordi kõik grupi andmed XLSX-ina**, et luua taustal üks `.xlsx`-arvutustabeli töövihik. Kui fail on valmis, saadab Loomio sulle e-postiga allalaadimislingi, mis kehtib ühe nädala.

Töövihik sisaldab seitset vahekaarti (`Groups`, `Memberships`, `Discussions`, `Comments`, `Polls`, `Stances` ja `Outcomes`), millel on samad veerud nagu CSV zip-ekspordil, külmutatud paksus kirjas päiseread ning turvaliselt kirjutatud tekstilahtrid, nii et kasutaja teksti ei tõlgendata kunagi valemina. Kuna XLSX-vorming piirab üksikute lahtrite pikkust 32 767 tähemärgiga, kärbitakse väga pikki postitusi `.xlsx`-failis; kasuta CSV zip- või JSON-eksporti, kui vajad täielikku kärpimata teksti.

<!-- translation-section: export-group-data-as-csv -->

### Ekspordi kõik grupi andmed CSV-na (zip)

Vali **Ekspordi kõik grupi andmed CSV-na (zip)**, et valmistada ette taustaeksport. Kui see on valmis, saadab Loomio sulle e-postiga lingi (kehtib ühe nädala) `.zip`-arhiivi allalaadimiseks, mis sisaldab ühte eraldi `.csv`-faili iga tabeli kohta:

- `groups.csv` — grupp ja kaasatud alamgrupid (`ID`, `Key`, `Name`, `Description`, `Created at`)
- `memberships.csv` — aktiivsed liikmesused kaasatud gruppides, samade veergudega nagu **Ekspordi liikmed CSV-na**
- `discussions.csv` — säilinud arutelulõimed (`ID`, `Group ID`, `Group name`, `Topic ID`, `Author ID`, `Author name`, `Title`, `Description`, `Created at`); iseseisvad hääletused ilmuvad siia asemel failis `polls.csv`
- `comments.csv` — säilinud kommentaarid (`ID`, `Group ID`, `Topic ID`, `Author ID`, `Author name`, `Title`, `Body`, `Created at`)
- `polls.csv` — eksporditavad hääletused (`ID`, `Key`, `Group ID`, `Group name`, `Topic ID`, `Author ID`, `Author name`, `Title`, `Details`, `Poll type`, `Weighted voting`, `Anonymous`, `Hide results`, `Vote count cast`, `Vote count eligible`, `Opened at`, `Closing at`, `Closed at`, `Created at`)
- `stances.csv` — üksikud hääled (`ID`, `Poll ID`, `Participant ID`, `Author name`, `Weight`, `Reason`, `Latest`, `Cast at`, `Created at`, `Updated at`)
- `outcomes.csv` — salvestatud hääletuste järeldused (`ID`, `Poll ID`, `Author ID`, `Statement`, `Created at`, `Updated at`)

`Topic ID` seob samasse lõime kuuluvad read failides `discussions.csv`, `polls.csv` ja `comments.csv`. Kuna iga tabel on oma CSV-failis ühe päisereaga, saad iga faili avada otse LibreOffice'is, Google Sheetsis, Numbersis, Excelis või andmeskriptis ning seda sorteerida või filtreerida ilma käsitsi puhastamata.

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
- Peidetud hääletuspõhjendusi
- Otselõimi ja hääletusi, mis ei kuulu gruppi

<!-- translation-section: export-individual-poll -->

## Ekspordi üksik hääletus

Üksiku hääletuse üksikasjalike tulemuste ja kõigi häälte eksportimiseks ava hääletuse tegevuste menüü (`...`) ja vali **Ekspordi tulemused (XLSX)** või **Ekspordi tulemused (CSV)**. Igaüks, kes saab hääletust vaadata, saab selle eksportida kohe, kui tulemused on saadaval; hääletusi, mis on seadistatud peitma tulemusi kuni hääletamise sulgemiseni, saab eksportida alles pärast sulgemist.

**Ekspordi tulemused (XLSX)** laadib kohe alla ühe `.xlsx`-töövihiku kolme selge vahekaardiga:

- `Poll` — võti-väärtus kokkuvõte hääletuse metaandmetest, osalejate arvust, grupi ja lõime kontekstist, järeldusest ja URL-ist
- `Options` — iga valiku järjekoht, häälte arv, kaalumata skoor, kaalutud skoor, protsendid ja keskmine
- `Votes` — iga hääletaja rida veergudega `voter_id`, `voter_name`, `member_title`, `delegate`, `vote_weight`, `created_at`, `updated_at`, `cast_at`, `none_of_the_above`, `reason`, `reason_format` ja üks veerg iga hääletuse valiku kohta (`cast_at` on tühi inimestel, kes kutsuti hääletama, kuid pole veel häält andnud; tuvastavad ajatemplid ja hääle kaalud jäetakse anonüümsetel hääletustel välja)

**Ekspordi tulemused (CSV)** laadib alla samad kolm jaotist (`poll`, `poll_options`, `votes`) ühes `.csv`-failis.

Üksiku ülekantava hääle (STV) valimiste puhul saad hääletuse tegevuste menüüst valida ka **Ekspordi hääletussedelid (BLT)**, et laadida alla hääletussedelite mustrid OpenSTV `.blt`-vormingus sõltumatuks kontrollimiseks.

<!-- translation-section: print-thread-to-pdf -->

## Prindi lõim PDF-ina

Ühe lõime salvestamiseks oma arhiivi jaoks ava selle tegevuste menüü ja vali **Prindi**. Loomio loob HTML-lehe koos lõime kommentaaride, hääletuste, häälte, järelduste ja vormindusega. Kasuta oma brauseri printimistööriista selle printimiseks või PDF-ina salvestamiseks või kopeeri sisu mõnda teise dokumenti.

![Printimise tegevus tagastatavate pudelite arutelu jaoks](discussion_print_discussion.png#width-90)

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
