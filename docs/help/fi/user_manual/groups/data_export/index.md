---
title: Tietojen vienti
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
  introduction: 4a4fc69234135f62
  export-data: 5221b26f1f8d9bef
  export-group-data-as-csv: 11c9323d3d5a86d5
  export-group-data-as-html: 4329fe622509f5ab
  export-group-data-as-json: 46970f039547b099
  print-thread-to-pdf: 5e59a906833be96a
  import-your-group-data-on-another-loomio-server: 10048b848153b1b8
  export-members-as-csv: 8c8433ba77a4fa9b
  export-polls-as-csv: ebede51fe1ed2680
  export-group-data-as-xlsx: 716b41395c3b50d5
  what-group-exports-exclude: f56f72cf916fb6c4
  export-individual-poll: 16101e6a874bd254
title_source: 29049648f87b87f5
title_generated: b1e3420f6c63b367
---

<!-- translation-section: introduction -->

# Ryhmän tietojen varmuuskopiointi tai vienti

<!-- seo-description: Vie Loomio-ryhmän jäsenet, kyselyt, täydelliset XLSX- ja CSV-arkistot, HTML-arkistot, JSON-varmuuskopiot sekä yksittäisten kyselyjen tulokset. -->

Ryhmän tietojen vientitoiminnolla voit:

- Tarkistaa ryhmäsi jäsenluettelon, roolit, tittelit, edustajastatuksen ja äänipainot taulukkolaskentaohjelmassa.
- Viedä päätösrekisterin kaikista ryhmäsi ja alaryhmiesi kyselyistä ja johtopäätöksistä.
- Arkistoida tai analysoida ryhmäsi ketjuja, kommentteja, kyselyjä ja ääniä XLSX-työkirjana, erillisinä CSV-taulukkoina tai HTML-arkistona.
- Viedä yksittäisen kyselyn tulokset XLSX-, CSV- tai BLT-muodossa.
- [Tulostaa ketjun tai kyselyn tai tallentaa sen PDF-tiedostona arkistoosi.](#print-thread-to-pdf)
- Siirtää ryhmäsi käyttäjineen, ketjuineen, kyselyineen ja tiedostoineen toiselle Loomio-palvelimelle.

Voit käyttää tätä toimintoa siirtyäksesi Loomion ylläpitämästä palvelusta [itse ylläpitämällesi palvelimelle](https://github.com/loomio/loomio). Jos ylläpidät omaa palvelinta ja haluat siirtyä Loomion ylläpitämään palveluun Yhdysvalloissa, EU:ssa tai Australiassa, [ota meihin yhteyttä](/contact).

[Ota meihin yhteyttä](/contact), jos haluat siirtää ryhmän loomio.com-palvelusta alueelliseen palveluun (loomio.eu Euroopassa tai loomio.nz Australiassa ja Uudessa-Seelannissa).

<!-- translation-section: export-data -->

## Vie ryhmän tiedot

Vain ryhmän ylläpitäjä voi viedä ryhmän tiedot. Avaa ryhmän sivulla **asetukset** ja valitse **Vie ryhmätiedot**.

![Vie ryhmätiedot -toiminto Oatmilk Cooperative -ryhmän asetussivulla](group_export_group_data.png)

Loomio valmistelee ryhmäviennit taustalla ja lähettää sinulle latauslinkin sähköpostitse, kun tiedosto on valmis. Linkit ovat käytettävissä viikon ajan.

| Muoto | Tuloste | Paras käyttötarkoitus |
| --- | --- | --- |
| **Jäsenet (CSV)** | Yksi `.csv`-tiedosto | Jäsenten, roolien, tittelien, edustajien ja äänipainojen tarkistaminen ennen äänestystä tai vuosikokousta |
| **Kyselyt (CSV)** | Yksi `.csv`-tiedosto | Kyselyjen, osallistujamäärien, asetusten ja johtopäätösten päätösrekisterin tarkastelu |
| **Kaikki ryhmätiedot (XLSX)** | Yksi `.xlsx`-työkirja (7 välilehteä) | Kaikkien ryhmätaulukoiden avaaminen LibreOfficessa, Google Sheetsissä, Numbersissa tai Excelissä ilman purkamista |
| **Kaikki ryhmätiedot (CSV-zip)** | `.zip`-arkisto, jossa yksi `.csv`-tiedosto taulukkoa kohti | Koko ryhmähistorian analysointi komentosarjoissa tai taulukkolaskentaohjelmissa ilman solun pituusrajoitusta |
| **HTML** | Yksi `.html`-tiedosto | Luettavan selainarkiston tallentaminen ryhmäsi keskusteluista ja kyselyistä |
| **JSON** | Yksi `.json`-tiedosto | Ryhmän siirtäminen itse ylläpitämällesi Loomio-palvelimelle tai täydellisen varmuuskopion ottaminen |

<!-- translation-section: export-members-as-csv -->

### Vie jäsenet CSV-muodossa

Valitse **Vie jäsenet CSV-muodossa** luodaksesi yhden `.csv`-tiedoston, joka listaa kaikki aktiiviset jäsenyydet ryhmässä ja mukana olevissa alaryhmissä, yksi jäsenrivi ryhmää kohti. Kun tiedosto on valmis, Loomio lähettää sinulle sähköpostitse latauslinkin, joka on voimassa viikon ajan.

Mukana olevat sarakkeet:

- `Group ID` ja `Group name`
- `User ID`, `User name` ja `User email`
- `Admin` ja `Moderator`
- `Title`
- `Delegate`
- `Vote weight`
- `Created at` ja `Accepted at`

Tämä on hyödyllistä, kun valmistaudut vaaliin tai [painotettuun äänestykseen](/en/user_manual/polls/weighted_voting) ja haluat tarkistaa jokaisen edustajastatuksen, roolin ja äänipainon taulukkolaskentaohjelmassa ennen kyselyn avaamista.

<!-- translation-section: export-polls-as-csv -->

### Vie kyselyt CSV-muodossa

Valitse **Vie kyselyt CSV-muodossa** luodaksesi yhden `.csv`-päätösrekisterin, joka kattaa kaikki vietävissä olevat kyselyt ryhmässä ja mukana olevissa alaryhmissä. Kun tiedosto on valmis, Loomio lähettää sinulle sähköpostitse latauslinkin, joka on voimassa viikon ajan.

Mukana olevat sarakkeet:

- `ID`, `Key`, `Group ID`, `Group name` ja `Topic ID`
- `Title`, `Poll type`, `Author ID` ja `Author name`
- `Opened at`, `Closing at` ja `Closed at`
- `Vote count cast` ja `Vote count eligible`
- `Weighted voting`, `Anonymous` ja `Hide results`
- `Outcome statement` ja `Poll URL`

Jos kysely piilottaa tulokset äänestyksen sulkeutumiseen asti ja on edelleen avoinna, `Outcome statement` jätetään tyhjäksi, kunnes kysely sulkeutuu. Avoimet anonyymit kyselyt jätetään pois, kunnes ne sulkeutuvat.

<!-- translation-section: export-group-data-as-xlsx -->

### Vie kaikki ryhmätiedot XLSX-muodossa

Valitse **Vie kaikki ryhmätiedot XLSX-muodossa** luodaksesi yhden `.xlsx`-taulukkolaskentatyökirjan taustalla. Kun tiedosto on valmis, Loomio lähettää sinulle sähköpostitse latauslinkin, joka on voimassa viikon ajan.

Työkirja sisältää seitsemän välilehteä (`Groups`, `Memberships`, `Discussions`, `Comments`, `Polls`, `Stances` ja `Outcomes`), joissa on samat sarakkeet kuin CSV-zip-viennissä, kiinnitetyt lihavoidut otsikkorivit sekä turvallisesti kirjoitetut tekstisolut, jotta käyttäjien tekstiä ei koskaan tulkita kaavaksi. Koska XLSX-muoto rajoittaa yksittäisten solujen pituuden 32 767 merkkiin, hyvin pitkät viestit katkaistaan `.xlsx`-tiedostossa; käytä CSV-zip- tai JSON-vientiä, kun tarvitset koko katkaisemattoman tekstin.

<!-- translation-section: export-group-data-as-csv -->

### Vie kaikki ryhmätiedot CSV-muodossa (zip)

Valitse **Vie kaikki ryhmätiedot CSV-muodossa (zip)** valmistellaksesi taustaviennin. Kun vienti on valmis, Loomio lähettää sinulle sähköpostitse linkin (voimassa viikon ajan), josta voit ladata `.zip`-arkiston, jossa on yksi erillinen `.csv`-tiedosto kutakin taulukkoa kohti:

- `groups.csv` — ryhmä ja mukana olevat alaryhmät (`ID`, `Key`, `Name`, `Description`, `Created at`)
- `memberships.csv` — aktiiviset jäsenyydet mukana olevissa ryhmissä samoilla sarakkeilla kuin **Vie jäsenet CSV-muodossa**
- `discussions.csv` — säilytetyt keskusteluketjut (`ID`, `Group ID`, `Group name`, `Topic ID`, `Author ID`, `Author name`, `Title`, `Description`, `Created at`); itsenäiset kyselyt näkyvät tiedostossa `polls.csv` tämän tiedoston sijaan
- `comments.csv` — säilytetyt kommentit (`ID`, `Group ID`, `Topic ID`, `Author ID`, `Author name`, `Title`, `Body`, `Created at`)
- `polls.csv` — vietävissä olevat kyselyt (`ID`, `Key`, `Group ID`, `Group name`, `Topic ID`, `Author ID`, `Author name`, `Title`, `Details`, `Poll type`, `Weighted voting`, `Anonymous`, `Hide results`, `Vote count cast`, `Vote count eligible`, `Opened at`, `Closing at`, `Closed at`, `Created at`)
- `stances.csv` — yksittäiset äänet (`ID`, `Poll ID`, `Participant ID`, `Author name`, `Weight`, `Reason`, `Latest`, `Cast at`, `Created at`, `Updated at`)
- `outcomes.csv` — kirjatut kyselyjen johtopäätökset (`ID`, `Poll ID`, `Author ID`, `Statement`, `Created at`, `Updated at`)

`Topic ID` yhdistää samaan ketjuun kuuluvat rivit tiedostojen `discussions.csv`, `polls.csv` ja `comments.csv` välillä. Koska jokainen taulukko on omassa CSV-tiedostossaan yhdellä otsikkorivillä, voit avata minkä tahansa tiedoston suoraan LibreOfficessa, Google Sheetsissä, Numbersissa, Excelissä tai komentosarjassa ja lajitella tai suodattaa sen ilman manuaalista siivousta.

<!-- translation-section: export-group-data-as-html -->

### Vie ryhmätiedot HTML-muodossa

Valitse **Vie ryhmätiedot HTML-muodossa** luodaksesi yhden luettavan HTML-arkiston taustalla. Kun tiedosto on valmis, Loomio lähettää sinulle sähköpostitse latauslinkin, joka on voimassa viikon ajan. Voit avata tiedoston ilman verkkoyhteyttä missä tahansa verkkoselaimessa.

<!-- translation-section: export-group-data-as-json -->

### Vie ryhmän tiedot JSON-muodossa

Käytä JSON-muotoa ottaaksesi täydellisen varmuuskopion tai siirtääksesi ryhmäsi tiedot itse ylläpitämällesi Loomio-palvelimelle. Loomio muodostaa viennin taustalla ja lähettää sinulle sähköpostitse latauslinkin, joka on voimassa viikon ajan.

JSON-vienti sisältää:

- Ryhmän, sen jäsenet ja jäsenyyspyynnöt
- Mukana olevien ryhmien ketjut, kommentit, reaktiot, tunnisteet, mallit, ilmoitukset ja niihin liittyvät tietueet
- Kyselyt, vaihtoehdot, äänet ja johtopäätökset; anonyymi kysely sisällytetään vasta sen sulkeuduttua
- Alaryhmät, joihin kuulut
- Avoimet, suljetut ja pääryhmälle näkyvät alaryhmät, kun viet niiden pääryhmän tiedot pääryhmän ylläpitäjänä, vaikka et kuuluisi kyseisiin alaryhmiin
- Viittaukset mukana olevaan sisältöön liitettyihin tiedostoihin ja kuviin

<!-- translation-section: what-group-exports-exclude -->

### Mitä ryhmäviennit eivät sisällä

Jäsenten yksityisyyden ja äänestyksen luotettavuuden suojaamiseksi ryhmäviennit (CSV, XLSX, HTML ja JSON) eivät sisällä:

- Salaisia alaryhmiä, joihin et kuulu, eikä niiden jäsenyyksiä tai sisältöä
- Poistettuja tai poistamista odottavia alaryhmiä tai tietueita
- Anonyymejä kyselyjä, joita ei ole suljettu
- Ääniä tai johtopäätöksiä avoimista kyselyistä, jotka on asetettu piilottamaan tulokset äänestyksen sulkeutumiseen asti (CSV-, XLSX- ja HTML-vienneissä)
- Peitettyjä äänien perusteluja
- Suoria ketjuja ja kyselyjä, jotka eivät kuulu ryhmään

<!-- translation-section: export-individual-poll -->

## Vie yksittäinen kysely

Viedäksesi yksittäisen kyselyn yksityiskohtaiset tulokset ja jokaisen äänen avaa kyselyn toimintovalikko (`...`) ja valitse **Vie tulokset (XLSX)** tai **Vie tulokset (CSV)**. Kuka tahansa kyselyn näkevä voi viedä sen heti, kun tulokset ovat saatavilla; kyselyt, jotka on asetettu piilottamaan tulokset äänestyksen sulkeutumiseen asti, voi viedä vasta sulkeutumisen jälkeen.

**Vie tulokset (XLSX)** lataa heti yhden `.xlsx`-työkirjan, jossa on kolme selkeää välilehteä:

- `Poll` — avain-arvo-yhteenveto kyselyn metatiedoista, osallistujamääristä, ryhmän ja ketjun kontekstista, johtopäätöksestä ja URL-osoitteesta
- `Options` — kunkin vaihtoehdon sijoitus, äänimäärä, painottamaton pistemäärä, painotettu pistemäärä, prosenttiosuudet ja keskiarvo
- `Votes` — jokaisen äänestäjän rivi, jossa on `voter_id`, `voter_name`, `member_title`, `delegate`, `vote_weight`, `created_at`, `updated_at`, `cast_at`, `none_of_the_above`, `reason`, `reason_format` sekä yksi sarake kutakin kyselyn vaihtoehtoa kohti (`cast_at` on tyhjä henkilöillä, jotka on kutsuttu äänestämään mutta eivät ole vielä äänestäneet; tunnistavat aikaleimat ja äänipainot jätetään pois anonyymeistä kyselyistä)

**Vie tulokset (CSV)** lataa samat kolme osiota (`poll`, `poll_options`, `votes`) yhdessä `.csv`-tiedostossa.

Siirtoäänivaaleissa (STV) voit myös valita kyselyn toimintovalikosta **Vientiäänestysliput (BLT)** ladataksesi äänestysliput OpenSTV `.blt` -muodossa riippumatonta tarkistusta varten.

<!-- translation-section: print-thread-to-pdf -->

## Tulosta ketju PDF-tiedostoksi

Jos haluat tallentaa yksittäisen ketjun arkistoosi, avaa sen toimintovalikko ja valitse **Tulosta**. Loomio luo HTML-sivun, joka sisältää ketjun kommentit, kyselyt, äänet, johtopäätökset ja muotoilun. Tulosta sivu tai tallenna se PDF-tiedostoksi selaimesi tulostustoiminnolla tai kopioi sisältö toiseen asiakirjaan.

![Tulosta-toiminto palautettavia pulloja koskevassa keskustelussa](discussion_print_discussion.png#width-90)

<!-- translation-section: import-your-group-data-on-another-loomio-server -->

## Tuo ryhmäsi tiedot toiselle Loomio-palvelimelle

Tämä osio on tarkoitettu itse ylläpidetyn Loomio-palvelimen ylläpitäjille. Käyttöönotto-ohjeet löydät [Loomion koodivarastosta](https://github.com/loomio/loomio).

1. Kopioi `.json`-tiedosto kontin `import`-kansioon:

```sh
scp your-group-data.json username@some-domain.org:loomio-deploy/import
```

2. Avaa Rails-konsoli käynnissä olevassa kontissa:

```sh
docker exec -ti loomio-app rails console
```

3. Suorita tuontipalvelu:

```ruby
GroupExportService.import('/import/your-group-data.json')
```
