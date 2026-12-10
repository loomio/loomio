---
sections:
  introduction: 988679ffd3d29834
  export-data: '024783a0614721d2'
  export-group-data-as-csv: c0845f09bff828f2
  export-group-data-as-html: 659fd5e14956b00e
  export-group-data-as-json: 4c2131f4518b7469
  print-thread-to-pdf: 1a1d0598f4277ba1
  import-your-group-data-on-another-loomio-server: 33d49c6c25be163b
generated:
  introduction: cb9b5293941a236f
  export-data: 7fc10d122293ba1d
  export-group-data-as-csv: 3514903d0fdcd587
  export-group-data-as-html: b6a15504cc304266
  export-group-data-as-json: 929e66c963a5ed35
  print-thread-to-pdf: af4080692d4d1e4f
  import-your-group-data-on-another-loomio-server: f52d7a8d297cc080
title: Andmete eksport
title_source: 29049648f87b87f5
title_generated: c958c2cedcd9d699
source_revision: cdf628c1c79e57dfc0b4cf64686a47e456b454e9
source_file: docs/help/en/user_manual/groups/data_export/index.md
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-11'
---

<!-- translation-section: introduction -->

# Grupi andmete varundamine või eksport

Grupi andmete ekspordiga saad:

- Laadida alla liikmete andmed grupi liikmeskonna auditeerimiseks.
- Arhiveerida või analüüsida oma grupi lõimi, kommentaare ja hääletusi.
- Avada hääletuste tulemused arvutustabelis või skriptis.
- [Printida või salvestada lõime või hääletuse PDF-ina oma arhiivi jaoks.](#print-thread-to-pdf)
- Viia oma grupi koos kasutajate, lõimede, hääletuste ja failidega üle teise Loomio serverisse.

Seda funktsiooni saad kasutada Loomio majutatud teenusest [oma majutatud serverisse](https://github.com/loomio/loomio) kolimiseks. Kui haldad oma serverit ja soovid kolida Loomio hallatud majutusse USA-s, EL-is või Austraalias, [võta meiega ühendust](/contact).

[Võta meiega ühendust](/contact), kui soovid grupi üle viia aadressilt loomio.com piirkondlikku teenusesse (loomio.eu Euroopa jaoks või loomio.nz Austraalia ja Uus-Meremaa jaoks).

<!-- translation-section: export-data -->

## Ekspordi andmed

Grupi andmeid saab eksportida ainult grupi administraator. Ava grupi lehel **Seaded** ja vali **Ekspordi grupi andmed**.

![Grupi andmete eksportimise tegevus Oatmilk Cooperative'i seadete lehel](group_export_group_data.png)

Loomio valmistab ekspordi taustal ette ja saadab sulle e-postiga allalaadimislingi, kui see on valmis. Link jääb aktiivseks üheks nädalaks.

<!-- translation-section: export-group-data-as-csv -->

### Ekspordi grupi andmed CSV-vormingus

Kasuta CSV-vormingut grupi andmete, sealhulgas liikmete üksikasjade ja tegevuse uurimiseks arvutustabelis, näiteks Microsoft Excelis või Google Sheetsis.

<!-- translation-section: export-group-data-as-html -->

### Ekspordi grupi andmed HTML-vormingus

Kasuta HTML-vormingut oma grupi arutelude ja hääletuste loetava koopia salvestamiseks arhiveerimise eesmärgil.

<!-- translation-section: export-group-data-as-json -->

### Ekspordi grupi andmed JSON-vormingus

Kasuta JSON-vormingut oma grupi andmete viimiseks oma majutatud Loomio serverisse.

JSON-eksport sisaldab:

- Gruppi, selle liikmeid ja liitumistaotlusi
- Lõimi, kommentaare, reaktsioone, silte, malle, teavitusi ja seotud kirjeid kaasatud gruppidest
- Hääletusi, valikuid, hääli ja järeldusi; anonüümne hääletus kaasatakse alles pärast selle sulgemist
- Alamgruppe, kuhu sa kuulud
- Avatud, suletud ja põhigrupile nähtavaid alamgruppe, kui ekspordid nende põhigrupi põhigrupi administraatorina, isegi kui sa nendesse alamgruppidesse ei kuulu
- Viiteid kaasatud sisule lisatud failidele ja piltidele

JSON-eksport ei sisalda:

- Salajasi alamgruppe, kuhu sa ei kuulu, sealhulgas nende liikmeskonda ja sisu
- Kustutamist ootavaid alamgruppe
- Anonüümseid hääletusi, mis ei ole suletud
- Otselõimi ja hääletusi, mis ei kuulu gruppi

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
