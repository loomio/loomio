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
  introduction: 41a33c06ee192a7c
  export-data: 87326f0f2642f47b
  export-group-data-as-csv: 27ed6aece526e3b4
  export-group-data-as-html: 5e8ee19f6d20512d
  export-group-data-as-json: e82ea2060066faa6
  import-your-group-data-on-another-loomio-server: fa72278964992125
  export-members-as-csv: 3e7db36669d46cff
  export-polls-as-csv: 328344e263c07f96
  export-group-data-as-xlsx: '05966722e9c264ac'
  what-group-exports-exclude: 8da9cfa05380b960
  export-individual-poll: b765f4f7f8d3a175
title: Exportació de dades
title_source: 29049648f87b87f5
title_generated: 90049bb80eb29983
source_revision: 91c24b9851f6fb6c8fa8c97c0aadb950becc05ca
source_file: docs/help/en/user_manual/groups/data_export/index.md
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-30'
---

<!-- translation-section: introduction -->

# Còpia de seguretat o exportació de les dades del grup

<!-- seo-description: Exporta els membres d'un grup de Loomio, les enquestes, arxius complets en XLSX i CSV, arxius HTML, còpies de seguretat en JSON i els resultats d'enquestes individuals. -->

Amb l'exportació de dades del grup, pots:

- Auditar la llista de membres del teu grup, els rols, els càrrecs, l'estat de delegat i els pesos dels vots en un full de càlcul.
- Exportar un registre de decisions amb totes les enquestes i conclusions del teu grup i dels subgrups.
- Arxivar o analitzar els fils, els comentaris, les enquestes i els vots del teu grup com un llibre XLSX, taules CSV separades o un arxiu HTML.
- Exportar els resultats d'una enquesta individual en format XLSX, CSV o BLT.
- [Imprimir o desar un fil en PDF o Markdown](/en/user_manual/discussions/using_discussions#print) per conservar-ne una còpia.
- Traslladar el teu grup, inclosos els usuaris, els fils, les enquestes i els fitxers, a un altre servidor de Loomio.

Pots fer servir aquesta funció per traslladar-te entre **loomio.com** (el servei allotjat principal de Loomio, allotjat a Alemanya, a la UE), una instància dedicada de [Private Loomio](/private-host/) a la regió que triïs o el teu [servidor autoallotjat](https://github.com/loomio/loomio).

Si gestiones un servidor autoallotjat i vols passar a l'allotjament gestionat de Loomio, o si la teva organització necessita una instància dedicada de Private Loomio o l'allotjament del govern de Nova Zelanda a `loomio.nz`, [contacta amb nosaltres](/contact).

<!-- translation-section: export-data -->

## Exporta dades del grup

Només un admin del grup pot exportar les dades del grup. Obre **Configuració** a la pàgina del grup i tria **Exporta dades del grup**.

![Pàgina d'exportació de dades del grup que mostra les opcions de descàrrega en CSV, XLSX, HTML i JSON](group_export_group_data.png)

Loomio prepara les exportacions del grup en segon pla i t'envia un enllaç de descàrrega per correu electrònic quan el fitxer està a punt. Els enllaços es mantenen actius durant una setmana.

| Format | Sortida | Ideal per a |
| --- | --- | --- |
| **Membres (CSV)** | Un sol fitxer `.csv` | Auditar membres, rols, càrrecs, delegats i pesos dels vots abans d'una votació o assemblea general |
| **Enquestes (CSV)** | Un sol fitxer `.csv` | Revisar un registre de decisions d'enquestes, recomptes de participació, configuracions i conclusions |
| **Totes les dades del grup (XLSX)** | Un sol llibre `.xlsx` (7 pestanyes) | Obrir totes les taules del grup a LibreOffice, Google Sheets, Numbers o Excel sense descomprimir |
| **Totes les dades del grup (CSV zip)** | `.zip` amb un `.csv` per taula | Analitzar tot l'historial del grup en scripts o fulls de càlcul sense límit de longitud per cel·la |
| **HTML** | Un sol fitxer `.html` | Desar un arxiu llegible al navegador de les discussions i les enquestes del teu grup |
| **JSON** | Un sol fitxer `.json` | Traslladar el teu grup a un servidor propi de Loomio o fer una còpia de seguretat completa |

<!-- translation-section: export-members-as-csv -->

### Exporta els membres com a CSV

Tria **Exporta els membres com a CSV** per generar un sol fitxer `.csv` amb cada afiliació activa del grup i dels subgrups inclosos, amb una fila de membre per grup. Quan estigui a punt, Loomio t'enviarà un enllaç de descàrrega vàlid durant una setmana.

Columnes incloses:

- `Group ID` i `Group name`
- `User ID`, `User name` i `User email`
- `Admin` i `Moderator`
- `Title`
- `Delegate`
- `Vote weight`
- `Created at` i `Accepted at`

Això és útil quan prepares unes eleccions o un [vot ponderat](/en/user_manual/polls/weighted_voting) i vols verificar l'estat de delegat, el rol i el pes del vot de tothom en un full de càlcul abans d'obrir l'enquesta.

<!-- translation-section: export-polls-as-csv -->

### Exporta les enquestes com a CSV

Tria **Exporta les enquestes com a CSV** per generar un sol registre de decisions `.csv` que inclogui totes les enquestes exportables del grup i dels subgrups inclosos. Quan estigui a punt, Loomio t'enviarà un enllaç de descàrrega vàlid durant una setmana.

Columnes incloses:

- `ID`, `Key`, `Group ID`, `Group name` i `Topic ID`
- `Title`, `Poll type`, `Author ID` i `Author name`
- `Opened at`, `Closing at` i `Closed at`
- `Vote count cast` i `Vote count eligible`
- `Weighted voting`, `Anonymous` i `Hide results`
- `Outcome statement` i `Poll URL`

Si una enquesta amaga els resultats fins que es tanca la votació i encara és oberta, `Outcome statement` queda en blanc fins que l'enquesta es tanqui. Les enquestes anònimes obertes s'ometen fins que es tanquin.

<!-- translation-section: export-group-data-as-xlsx -->

### Exporta totes les dades del grup com a XLSX

Tria **Exporta totes les dades del grup com a XLSX** per generar un sol llibre de full de càlcul `.xlsx` en segon pla. Quan estigui a punt, Loomio t'enviarà un enllaç de descàrrega vàlid durant una setmana.

El llibre conté set pestanyes (`Groups`, `Memberships`, `Discussions`, `Comments`, `Polls`, `Stances` i `Outcomes`) amb les mateixes columnes que l'exportació CSV zip, files de capçalera immobilitzades en negreta i cel·les de text escrites de manera segura perquè el text dels usuaris no s'avaluï mai com una fórmula. Com que el format XLSX limita les cel·les individuals a 32.767 caràcters, les publicacions molt llargues es trunquen a `.xlsx`; fes servir l'exportació CSV zip o JSON quan necessitis el text complet sense truncar.

<!-- translation-section: export-group-data-as-csv -->

### Exporta totes les dades del grup com a CSV (zip)

Tria **Exporta totes les dades del grup com a CSV (zip)** per preparar una exportació en segon pla. Quan acabi, Loomio t'enviarà un enllaç (vàlid durant una setmana) per descarregar un arxiu `.zip` que conté un fitxer `.csv` separat per a cada taula:

- `groups.csv` — el grup i els subgrups inclosos (`ID`, `Key`, `Name`, `Description`, `Created at`)
- `memberships.csv` — afiliacions actives als grups inclosos, amb les mateixes columnes que **Exporta els membres com a CSV**
- `discussions.csv` — fils de discussions conservats (`ID`, `Group ID`, `Group name`, `Topic ID`, `Author ID`, `Author name`, `Title`, `Description`, `Created at`); les enquestes independents apareixen a `polls.csv` en lloc d'aquí
- `comments.csv` — comentaris conservats (`ID`, `Group ID`, `Topic ID`, `Author ID`, `Author name`, `Title`, `Body`, `Created at`)
- `polls.csv` — enquestes exportables (`ID`, `Key`, `Group ID`, `Group name`, `Topic ID`, `Author ID`, `Author name`, `Title`, `Details`, `Poll type`, `Weighted voting`, `Anonymous`, `Hide results`, `Vote count cast`, `Vote count eligible`, `Opened at`, `Closing at`, `Closed at`, `Created at`)
- `stances.csv` — vots individuals (`ID`, `Poll ID`, `Participant ID`, `Author name`, `Weight`, `Reason`, `Latest`, `Cast at`, `Created at`, `Updated at`)
- `outcomes.csv` — conclusions registrades de les enquestes (`ID`, `Poll ID`, `Author ID`, `Statement`, `Created at`, `Updated at`)

`Topic ID` enllaça les files que pertanyen al mateix fil entre `discussions.csv`, `polls.csv` i `comments.csv`. Com que cada taula és al seu propi fitxer CSV amb una sola fila de capçalera, pots obrir qualsevol fitxer directament a LibreOffice, Google Sheets, Numbers, Excel o un script de dades i ordenar-lo o filtrar-lo sense neteja manual.

<!-- translation-section: export-group-data-as-html -->

### Exporta dades del grup com a HTML

Tria **Exporta dades del grup com a HTML** per generar un sol arxiu HTML llegible en segon pla. Quan estigui a punt, Loomio t'enviarà un enllaç de descàrrega vàlid durant una setmana. Pots obrir el fitxer fora de línia en qualsevol navegador web.

<!-- translation-section: export-group-data-as-json -->

### Exporta dades del grup com a JSON

Fes servir el format JSON per fer una còpia de seguretat completa o traslladar les dades del teu grup a un servidor propi de Loomio. Loomio genera l'exportació en segon pla i t'envia un enllaç de descàrrega vàlid durant una setmana.

L'exportació JSON inclou:

- El grup, els seus membres i les sol·licituds d'afiliació
- Els fils, els comentaris, les reaccions, les etiquetes, les plantilles, les notificacions i els registres relacionats dels grups inclosos
- Les enquestes, les opcions, els vots i les conclusions; una enquesta anònima només s'inclou quan ja s'ha tancat
- Els subgrups dels quals formes part
- Els subgrups oberts, tancats i visibles per al grup principal quan exportes el seu grup principal com a admin del grup principal, encara que no formis part d'aquests subgrups
- Les referències als fitxers i les imatges adjunts al contingut inclòs

<!-- translation-section: what-group-exports-exclude -->

### Què exclouen les exportacions del grup

Per protegir la privadesa dels membres i la integritat de la votació, les exportacions del grup (CSV, XLSX, HTML i JSON) no inclouen:

- Els subgrups secrets dels quals no formes part, inclosos els seus membres i el seu contingut
- Els subgrups o registres que s'han suprimit o estan pendents de supressió
- Les enquestes anònimes que no s'han tancat
- Els vots o les conclusions d'enquestes obertes configurades per amagar els resultats fins que es tanqui la votació (a les exportacions CSV, XLSX i HTML)
- Els motius de vot ocultats
- Els fils directes i les enquestes que no pertanyen al grup

<!-- translation-section: export-individual-poll -->

## Exporta una enquesta individual

Per exportar els resultats detallats i cada vot d'una sola enquesta, obre el menú d'accions de l'enquesta (`...`) i tria **Exporta els resultats (XLSX)** o **Exporta els resultats (CSV)**. Qualsevol persona que pugui veure l'enquesta la pot exportar un cop els resultats estiguin disponibles; les enquestes configurades per amagar els resultats fins que es tanqui la votació només es poden exportar després de tancar-se.

**Exporta els resultats (XLSX)** descarrega immediatament un sol llibre `.xlsx` amb tres pestanyes netes:

- `Poll` — resum clau-valor de les metadades de l'enquesta, els recomptes de participació, el context del grup i del fil, la conclusió i l'URL
- `Options` — posició de cada opció, recompte de vots, puntuació no ponderada, puntuació ponderada, percentatges i mitjana
- `Votes` — cada fila de votant amb `voter_id`, `voter_name`, `member_title`, `delegate`, `vote_weight`, `created_at`, `updated_at`, `cast_at`, `none_of_the_above`, `reason`, `reason_format` i una columna per cada opció de l'enquesta (`cast_at` queda en blanc per a les persones convidades a votar que encara no han emès cap vot; les marques de temps identificatives i els pesos dels vots s'ometen a les enquestes anònimes)

**Exporta els resultats (CSV)** descarrega les mateixes tres seccions (`poll`, `poll_options`, `votes`) en un sol fitxer `.csv`.

Per a les eleccions de vot únic transferible (STV), també pots triar **Exportació de paperetes (BLT)** al menú d'accions de l'enquesta per descarregar els patrons de paperetes en format OpenSTV `.blt` per fer una verificació independent.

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
