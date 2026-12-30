---
title: Tietojen vienti
source_revision: 91c24b9851f6fb6c8fa8c97c0aadb950becc05ca
source_file: docs/help/en/user_manual/groups/data_export/index.md
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-30'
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
  introduction: d8f48b2a8f591e79
  export-data: eac98627b525f421
  export-group-data-as-csv: 0e9c34d348865cbb
  export-group-data-as-html: b0237407429cc415
  export-group-data-as-json: 3b9e6724b8d85b09
  import-your-group-data-on-another-loomio-server: 10048b848153b1b8
  export-members-as-csv: c404808b2d5c5128
  export-polls-as-csv: 505435161052b77b
  export-group-data-as-xlsx: 497fb6709b01d142
  what-group-exports-exclude: 632c051d9cad7a2e
  export-individual-poll: 461e9f8e46e41e73
title_source: 29049648f87b87f5
title_generated: b1e3420f6c63b367
needs_review:
  export-data: check the interface label "**asetukset**" for "**Settings**"
---

<!-- translation-section: introduction -->

# Ryhmän tietojen varmuuskopiointi tai vienti

<!-- seo-description: Vie Loomio-ryhmän jäsenet, kyselyt, täydet XLSX- ja CSV-arkistot, HTML-arkistot, JSON-varmuuskopiot sekä yksittäisten kyselyjen tulokset. -->

Ryhmän tietojen vientitoiminnolla voit:

- Tarkistaa ryhmäsi jäsenluettelon, roolit, tittelit, edustajastatukset ja äänipainot taulukkolaskentaohjelmassa.
- Viedä päätösrekisterin kaikista ryhmäsi ja alaryhmiesi kyselyistä ja johtopäätöksistä.
- Arkistoida tai analysoida ryhmäsi ketjuja, kommentteja, kyselyjä ja ääniä XLSX-työkirjana, erillisinä CSV-taulukkoina tai HTML-arkistona.
- Viedä yksittäisen kyselyn tulokset XLSX-, CSV- tai BLT-muodossa.
- [Tulostaa ketjun tai tallentaa sen PDF- tai Markdown-muodossa](/en/user_manual/discussions/using_discussions#print) arkistoosi.
- Siirtää ryhmäsi käyttäjineen, ketjuineen, kyselyineen ja tiedostoineen toiselle Loomio-palvelimelle.

Voit käyttää tätä toimintoa siirtyäksesi **loomio.com**-palvelun (Loomion ensisijainen ylläpidetty palvelu, joka sijaitsee Saksassa EU:ssa), valitsemallasi alueella sijaitsevan oman [Private Loomio](/private-host/) -instanssin tai oman [itse ylläpitämäsi palvelimen](https://github.com/loomio/loomio) välillä.

Jos ylläpidät omaa palvelinta ja haluat siirtyä Loomion hallinnoimaan ylläpitoon, tai jos organisaatiosi tarvitsee oman Private Loomio -instanssin tai Uuden-Seelannin hallituksen ylläpidon `loomio.nz`-palvelussa, [ota meihin yhteyttä](/contact).

<!-- translation-section: export-data -->

## Vie ryhmätiedot

Vain ryhmän ylläpitäjä voi viedä ryhmätietoja. Siirry ryhmän sivulla **asetuksiin** ja valitse **Vie ryhmätiedot**.

![Vie ryhmätiedot -sivu, jossa näkyvät CSV-, XLSX-, HTML- ja JSON-latausvaihtoehdot](group_export_group_data.png)

Loomio valmistelee ryhmän viennit taustalla ja lähettää sinulle latauslinkin sähköpostitse, kun tiedosto on valmis. Linkit ovat voimassa viikon ajan.

| Muoto | Tuloste | Paras käyttötarkoitus |
| --- | --- | --- |
| **Jäsenet (CSV)** | Yksi `.csv`-tiedosto | Jäsenten, roolien, tittelien, edustajien ja äänipainojen tarkistaminen ennen äänestystä tai vuosikokousta |
| **Kyselyt (CSV)** | Yksi `.csv`-tiedosto | Kyselyjen, osallistujamäärien, asetusten ja johtopäätösten päätösrekisterin tarkastelu |
| **Kaikki ryhmätiedot (XLSX)** | Yksi `.xlsx`-työkirja (7 välilehteä) | Kaikkien ryhmän taulukoiden avaaminen LibreOfficessa, Google Sheetsissä, Numbersissa tai Excelissä ilman purkamista |
| **Kaikki ryhmätiedot (CSV zip)** | `.zip`-arkisto, jossa on yksi `.csv`-tiedosto taulukkoa kohden | Koko ryhmän historian analysointi komentosarjoissa tai taulukkolaskentaohjelmissa ilman solun pituusrajoitusta |
| **HTML** | Yksi `.html`-tiedosto | Luettavan selainarkiston tallentaminen ryhmäsi keskusteluista ja kyselyistä |
| **JSON** | Yksi `.json`-tiedosto | Ryhmäsi siirtäminen itse ylläpidetylle Loomio-palvelimelle tai täydellisen varmuuskopion ottaminen |

<!-- translation-section: export-members-as-csv -->

### Vie jäsenet CSV-muodossa

Valitse **Vie jäsenet CSV-muodossa** luodaksesi yhden `.csv`-tiedoston, jossa luetellaan jokainen aktiivinen jäsenyys ryhmässä ja mukana olevissa alaryhmissä, yksi jäsenrivi ryhmää kohden. Kun tiedosto on valmis, Loomio lähettää sinulle sähköpostitse latauslinkin, joka on voimassa viikon ajan.

Mukana olevat sarakkeet:

- `Group ID` ja `Group name`
- `User ID`, `User name` ja `User email`
- `Admin` ja `Moderator`
- `Title`
- `Delegate`
- `Vote weight`
- `Created at` ja `Accepted at`

Tämä on hyödyllistä, kun valmistaudut vaaliin tai [painotettuun äänestykseen](/en/user_manual/polls/weighted_voting) ja haluat tarkistaa kaikkien edustajastatuksen, roolin ja äänipainon taulukkolaskentaohjelmassa ennen kyselyn avaamista.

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

Jos kysely piilottaa tulokset äänestyksen sulkemiseen saakka ja on yhä avoinna, `Outcome statement` jätetään tyhjäksi, kunnes kysely suljetaan. Avoimet anonyymit kyselyt jätetään pois, kunnes ne suljetaan.

<!-- translation-section: export-group-data-as-xlsx -->

### Vie kaikki ryhmätiedot XLSX-muodossa

Valitse **Vie kaikki ryhmätiedot XLSX-muodossa** luodaksesi yhden `.xlsx`-työkirjan taustalla. Kun tiedosto on valmis, Loomio lähettää sinulle sähköpostitse latauslinkin, joka on voimassa viikon ajan.

Työkirja sisältää seitsemän välilehteä (`Groups`, `Memberships`, `Discussions`, `Comments`, `Polls`, `Stances` ja `Outcomes`), joissa on samat sarakkeet kuin CSV zip -viennissä, kiinnitetyt lihavoidut otsikkorivit sekä turvallisesti kirjoitetut tekstisolut, jotta käyttäjien tekstiä ei koskaan suoriteta kaavana. Koska XLSX-muoto rajoittaa yksittäisten solujen pituuden 32 767 merkkiin, hyvin pitkät viestit katkaistaan `.xlsx`-tiedostossa; käytä CSV zip- tai JSON-vientiä, kun tarvitset täyden katkaisemattoman tekstin.

<!-- translation-section: export-group-data-as-csv -->

### Vie kaikki ryhmätiedot CSV-muodossa (zip)

Valitse **Vie kaikki ryhmätiedot CSV-muodossa (zip)** valmistellaksesi taustaviennin. Kun se valmistuu, Loomio lähettää sinulle sähköpostitse linkin (voimassa viikon ajan), josta voit ladata `.zip`-arkiston, jossa on yksi erillinen `.csv`-tiedosto jokaista taulukkoa varten:

- `groups.csv` — ryhmä ja mukana olevat alaryhmät (`ID`, `Key`, `Name`, `Description`, `Created at`)
- `memberships.csv` — aktiiviset jäsenyydet mukana olevissa ryhmissä samoilla sarakkeilla kuin **Vie jäsenet CSV-muodossa**
- `discussions.csv` — säilytetyt keskusteluketjut (`ID`, `Group ID`, `Group name`, `Topic ID`, `Author ID`, `Author name`, `Title`, `Description`, `Created at`); erilliset kyselyt näkyvät `polls.csv`-tiedostossa eivätkä tässä
- `comments.csv` — säilytetyt kommentit (`ID`, `Group ID`, `Topic ID`, `Author ID`, `Author name`, `Title`, `Body`, `Created at`)
- `polls.csv` — vietävissä olevat kyselyt (`ID`, `Key`, `Group ID`, `Group name`, `Topic ID`, `Author ID`, `Author name`, `Title`, `Details`, `Poll type`, `Weighted voting`, `Anonymous`, `Hide results`, `Vote count cast`, `Vote count eligible`, `Opened at`, `Closing at`, `Closed at`, `Created at`)
- `stances.csv` — yksittäiset äänet (`ID`, `Poll ID`, `Participant ID`, `Author name`, `Weight`, `Reason`, `Latest`, `Cast at`, `Created at`, `Updated at`)
- `outcomes.csv` — kirjatut kyselyjen johtopäätökset (`ID`, `Poll ID`, `Author ID`, `Statement`, `Created at`, `Updated at`)

`Topic ID` yhdistää samaan ketjuun kuuluvat rivit tiedostoissa `discussions.csv`, `polls.csv` ja `comments.csv`. Koska jokainen taulukko on omassa CSV-tiedostossaan yhdellä otsikkorivillä, voit avata minkä tahansa tiedoston suoraan LibreOfficessa, Google Sheetsissä, Numbersissa, Excelissä tai tietojenkäsittelyskriptissä ja lajitella tai suodattaa sen ilman manuaalista siivousta.

<!-- translation-section: export-group-data-as-html -->

### Vie ryhmätiedot HTML-muodossa

Valitse **Vie ryhmätiedot HTML-muodossa** luodaksesi yhden luettavan HTML-arkiston taustalla. Kun tiedosto on valmis, Loomio lähettää sinulle sähköpostitse latauslinkin, joka on voimassa viikon ajan. Voit avata tiedoston offline-tilassa missä tahansa verkkoselaimessa.

<!-- translation-section: export-group-data-as-json -->

### Vie ryhmän tiedot JSON-muodossa

Käytä JSON-muotoa ottaaksesi täydellisen varmuuskopion tai siirtääksesi ryhmäsi tiedot itse ylläpitämällesi Loomio-palvelimelle. Loomio valmistelee viennin taustalla ja lähettää sinulle sähköpostitse latauslinkin, joka on voimassa viikon ajan.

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
- Ääniä tai johtopäätöksiä avoimista kyselyistä, jotka on asetettu piilottamaan tulokset äänestyksen sulkemiseen saakka (CSV-, XLSX- ja HTML-vienneissä)
- Peitettyjä äänien perusteluja
- Suoria ketjuja ja kyselyjä, jotka eivät kuulu ryhmään

<!-- translation-section: export-individual-poll -->

## Vie yksittäinen kysely

Viedäksesi yksittäisen kyselyn yksityiskohtaiset tulokset ja jokaisen äänen avaa kyselyn toimintovalikko (`...`) ja valitse **Vie tulokset (XLSX)** tai **Vie tulokset (CSV)**. Kuka tahansa kyselyn näkevä voi viedä sen, kun tulokset ovat saatavilla; kyselyt, jotka on asetettu piilottamaan tulokset äänestyksen sulkemiseen saakka, voidaan viedä vasta sulkemisen jälkeen.

**Vie tulokset (XLSX)** lataa heti yhden `.xlsx`-työkirjan, jossa on kolme selkeää välilehteä:

- `Poll` — avain–arvo-yhteenveto kyselyn metatiedoista, osallistujamääristä, ryhmän ja ketjun kontekstista, johtopäätöksestä ja URL-osoitteesta
- `Options` — kunkin vaihtoehdon sijoitus, äänimäärä, painottamaton pistemäärä, painotettu pistemäärä, prosenttiosuudet ja keskiarvo
- `Votes` — jokaisen äänestäjän rivi, jossa on `voter_id`, `voter_name`, `member_title`, `delegate`, `vote_weight`, `created_at`, `updated_at`, `cast_at`, `none_of_the_above`, `reason`, `reason_format` sekä yksi sarake kutakin kyselyn vaihtoehtoa kohden (`cast_at` on tyhjä henkilöillä, jotka on kutsuttu äänestämään mutta eivät ole vielä äänestäneet; tunnistavat aikaleimat ja äänipainot jätetään pois anonyymeistä kyselyistä)

**Vie tulokset (CSV)** lataa samat kolme osiota (`poll`, `poll_options`, `votes`) yhdessä `.csv`-tiedostossa.

Siirtoäänivaaleissa (STV) voit myös valita kyselyn toimintovalikosta **Vientiäänestysliput (BLT)** ladataksesi äänestysliput OpenSTV `.blt` -muodossa riippumatonta tarkistusta varten.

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
