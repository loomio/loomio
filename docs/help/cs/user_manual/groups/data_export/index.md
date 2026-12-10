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
  introduction: 8abde008c33984d7
  export-data: 163c22ee1302c517
  export-group-data-as-csv: 5e59a11b55d37a82
  export-group-data-as-html: a3c9e0651db9fc28
  export-group-data-as-json: 8b750de3a050ebc2
  print-thread-to-pdf: ba90201ab95c63df
  import-your-group-data-on-another-loomio-server: 984661359f65fcd6
title: Export dat
title_source: 29049648f87b87f5
title_generated: aedd32619b6969c5
source_revision: c3468cd2cca41e549a30703466c65aedc94e697e
source_file: docs/help/en/user_manual/groups/data_export/index.md
translated:
  provider: codex/gpt-6.1-sol
  'on': '2026-12-10'
---

<!-- translation-section: introduction -->

# Zálohování nebo export dat skupiny

Export dat skupiny ti umožní:

- Stáhnout údaje o členech a zkontrolovat členství ve skupině.
- Archivovat nebo analyzovat vlákna, komentáře a ankety své skupiny.
- Otevřít výsledky anket v tabulkovém procesoru nebo skriptu.
- [Vytisknout vlákno nebo anketu nebo je uložit jako PDF pro vlastní záznamy.](#print-thread-to-pdf)
- Přesunout svou skupinu včetně uživatelů, vláken, anket a souborů na jiný server Loomio.

Pomocí této funkce můžeš přejít z hostované služby Loomio na [vlastní server](https://github.com/loomio/loomio). Pokud provozuješ vlastní server a chceš přejít na spravovaný hosting Loomio v USA, EU nebo Austrálii, [kontaktuj nás](/contact).

[Kontaktuj nás](/contact), pokud chceš převést skupinu z loomio.com na regionální službu (loomio.eu pro Evropu nebo loomio.nz pro Austrálii a Nový Zéland).

<!-- translation-section: export-data -->

## Export dat

Data skupiny může exportovat pouze správce skupiny. Na stránce skupiny otevři **Nastavení** a vyber **Exportovat data skupiny**.

![Akce Exportovat data skupiny na stránce nastavení skupiny Oatmilk Cooperative](group_export_group_data.png)

Loomio připraví export na pozadí a po dokončení ti e-mailem pošle odkaz ke stažení. Odkaz platí jeden týden.

<!-- translation-section: export-group-data-as-csv -->

### Export dat skupiny ve formátu CSV

Pomocí formátu CSV můžeš prohlížet data skupiny včetně údajů o členech a jejich aktivitě v tabulkovém procesoru, například v Microsoft Excelu nebo Tabulkách Google.

<!-- translation-section: export-group-data-as-html -->

### Export dat skupiny ve formátu HTML

Pomocí formátu HTML si ulož čitelnou kopii diskusí a anket své skupiny pro účely archivace.

<!-- translation-section: export-group-data-as-json -->

### Export dat skupiny ve formátu JSON

Pomocí formátu JSON přesuň data své skupiny na vlastní server Loomio.

Export ve formátu JSON zahrnuje:

- Skupinu, její členy a žádosti o členství
- Vlákna, komentáře, reakce, štítky, šablony, oznámení a související záznamy ze zahrnutých skupin
- Ankety, možnosti, hlasy a závěry; anonymní anketa je zahrnuta až po uzavření
- Podskupiny, do kterých patříš
- Otevřené podskupiny, uzavřené podskupiny a podskupiny viditelné pro nadřazenou skupinu, pokud jako správce nadřazené skupiny exportuješ tuto nadřazenou skupinu, i když do těchto podskupin nepatříš
- Odkazy na soubory a obrázky připojené k zahrnutému obsahu

Export ve formátu JSON nezahrnuje:

- Tajné podskupiny, do kterých nepatříš, včetně jejich členství a obsahu
- Podskupiny čekající na smazání
- Anonymní ankety, které ještě nejsou uzavřené
- Přímá vlákna a ankety, které nepatří do skupiny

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
