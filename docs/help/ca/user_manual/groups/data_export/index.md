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
  introduction: f81d41d4f923ccb8
  export-data: 79bed00e7292ff35
  export-group-data-as-csv: 239cd75584ab8220
  export-group-data-as-html: 81a2db8e79d8f099
  export-group-data-as-json: 033a96dfc14a68d3
  print-thread-to-pdf: b16c1eb02463851c
  import-your-group-data-on-another-loomio-server: fa72278964992125
title: Exportació de dades
title_source: 29049648f87b87f5
title_generated: 90049bb80eb29983
source_revision: 193d8527ef01974a0182b345e261d711114e73dd
source_file: docs/help/en/user_manual/groups/data_export/index.md
translated:
  provider: codex/gpt-6.1-sol
  'on': '2026-12-09'
---

<!-- translation-section: introduction -->

# Còpia de seguretat o exportació de les dades del grup

Amb l'exportació de dades del grup, pots:

- Descarregar les dades dels membres per revisar qui forma part del grup.
- Arxivar o analitzar els fils, els comentaris i les enquestes del teu grup.
- Obrir els resultats de les enquestes en un full de càlcul o un script.
- [Imprimir fils o enquestes o desar-los en PDF per conservar-ne una còpia.](#print-thread-to-pdf)
- Traslladar el teu grup, inclosos els usuaris, els fils, les enquestes i els fitxers, a un altre servidor de Loomio.

Pots fer servir aquesta funció per passar del servei allotjat de Loomio a un [servidor propi](https://github.com/loomio/loomio). Si gestiones el teu propi servidor i vols passar a l'allotjament gestionat de Loomio als EUA, a la UE o a Austràlia, [contacta amb nosaltres](/contact).

[Contacta amb nosaltres](/contact) si vols traslladar un grup de loomio.com a un servei regional (loomio.eu per a Europa, o loomio.nz per a Austràlia i Nova Zelanda).

<!-- translation-section: export-data -->

## Exporta dades

Només un admin del grup pot exportar les dades del grup. Obre **Configuració** a la pàgina del grup i tria **Exporta dades del grup**.

![Acció d'exportar dades del grup a la pàgina de configuració d'Oatmilk Cooperative](group_export_group_data.png)

Loomio prepara l'exportació en segon pla i t'envia un enllaç de descàrrega per correu electrònic quan està a punt. L'enllaç es manté actiu durant una setmana.

<!-- translation-section: export-group-data-as-csv -->

### Exporta les dades del grup en format CSV

Fes servir el format CSV per consultar les dades del grup, inclosos els detalls i l'activitat dels membres, en un full de càlcul com ara Microsoft Excel o Google Sheets.

<!-- translation-section: export-group-data-as-html -->

### Exporta les dades del grup en format HTML

Fes servir el format HTML per desar una còpia llegible de les discussions i les enquestes del teu grup per arxivar-les.

<!-- translation-section: export-group-data-as-json -->

### Exporta les dades del grup en format JSON

Fes servir el format JSON per traslladar les dades del teu grup a un servidor propi de Loomio.

L'exportació JSON inclou:

- El grup, els seus membres i les sol·licituds d'afiliació
- Els fils, els comentaris, les reaccions, les etiquetes, les plantilles, les notificacions i els registres relacionats dels grups inclosos
- Les enquestes, les opcions, els vots i les conclusions; una enquesta anònima només s'inclou quan ja s'ha tancat
- Els subgrups dels quals formes part
- Els subgrups oberts, tancats i visibles per al grup principal quan exportes el seu grup principal com a admin del grup principal, encara que no formis part d'aquests subgrups
- Les referències als fitxers i les imatges adjunts al contingut inclòs

L'exportació JSON no inclou:

- Els subgrups secrets dels quals no formes part, inclosos els seus membres i el seu contingut
- Els subgrups pendents de supressió
- Les enquestes anònimes que no s'han tancat
- Els fils directes i les enquestes que no pertanyen al grup

<!-- translation-section: print-thread-to-pdf -->

## Imprimeix un fil en PDF

Per desar un fil i conservar-ne una còpia, obre'n el menú d'accions i tria **Imprimeix**. Loomio genera una pàgina HTML amb els comentaris, les enquestes, els vots, les conclusions i el format del fil. Fes servir l'eina d'impressió del navegador per imprimir-la o desar-la com a PDF, o copia'n el contingut en un altre document.

![Acció d'imprimir la discussió sobre les ampolles retornables](discussion_print_discussion.png#width-90)

<!-- translation-section: import-your-group-data-on-another-loomio-server -->

## Importa les dades del teu grup en un altre servidor de Loomio

Aquesta secció s'adreça als administradors que gestionen un servidor propi de Loomio. Per consultar les instruccions de configuració, ves al [repositori de Loomio](https://github.com/loomio/loomio).

1. Copia el fitxer `.json` a la carpeta `import` del contenidor:

```sh
scp your-group-data.json username@some-domain.org:loomio-deploy/import
```

2. Obre la consola de Rails al contenidor en execució:

```sh
docker exec -ti loomio-app rails console
```

3. Executa el servei d'importació:

```ruby
GroupExportService.import('/import/your-group-data.json')
```
