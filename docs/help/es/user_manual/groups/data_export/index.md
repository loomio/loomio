---
title: Exportación de datos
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
  introduction: a0409ccf46c388d1
  export-data: 24d8e7fe81713332
  export-group-data-as-csv: e57945f1e329c1cd
  export-group-data-as-html: 9f8383206ca49edb
  export-group-data-as-json: 5d1e33a525a65f73
  import-your-group-data-on-another-loomio-server: 17b887f468586379
  export-members-as-csv: bf7d40f72b40af6c
  export-polls-as-csv: ffaf8adb95b8d0f2
  export-group-data-as-xlsx: e36e8b98894899d0
  what-group-exports-exclude: be744f66545ed111
  export-individual-poll: 818fe30c5b255bbb
title_source: 29049648f87b87f5
title_generated: e5c1f8189ac77167
needs_review:
  export-data: check the interface label "**Configuración **" for "**Settings**"
  export-group-data-as-html: check the interface label "**Imprimir **" for "**Print**"
  export-individual-poll: check the interface label "**Imprimir **" for "**Print**"
---

<!-- translation-section: introduction -->

# Copia de seguridad o exportación de datos del grupo

<!-- seo-description: Exporta los miembros, las encuestas, los archivos completos en XLSX y CSV, los archivos HTML, las copias de seguridad en JSON y los resultados de encuestas individuales de tu grupo de Loomio. -->

Con la exportación de datos del grupo puedes:

- Auditar la lista de miembros, roles, títulos, estado de delegado y pesos del voto de tu grupo en una hoja de cálculo.
- Exportar un registro de decisiones de todas las encuestas y conclusiones de tu grupo y subgrupos.
- Archivar o analizar los hilos, comentarios, encuestas y votos de tu grupo como un libro XLSX, tablas CSV separadas o un archivo HTML.
- Exportar los resultados de una encuesta individual en formato XLSX, CSV o BLT.
- [Imprimir o guardar un hilo en PDF o Markdown](/en/user_manual/discussions/using_discussions#print) para tus archivos.
- Trasladar tu grupo, incluidos sus usuarios, hilos, encuestas y archivos, a otro servidor de Loomio.

Puedes usar esta función para pasar del servicio alojado de Loomio a un [servidor propio](https://github.com/loomio/loomio). Si gestionas tu propio servidor y quieres trasladarte al alojamiento gestionado de Loomio en Estados Unidos, la Unión Europea o Australia, [contacta con nosotros](/contact).

[Contacta con nosotros](/contact) si quieres trasladar un grupo de loomio.com a un servicio regional (loomio.eu para Europa o loomio.nz para Australia y Nueva Zelanda).

<!-- translation-section: export-data -->

## Exportar datos del grupo

Solo un admin del grupo puede exportar los datos del grupo. Abre **Configuración** en la página del grupo y selecciona **Exportar la data grupal**.

![Página Exportar la data grupal que muestra las opciones de descarga en CSV, XLSX, HTML y JSON](group_export_group_data.png)

Loomio prepara las exportaciones del grupo en segundo plano y te envía por correo electrónico un enlace de descarga cuando el archivo está listo. Los enlaces permanecen activos durante una semana.

| Formato | Salida | Ideal para |
| --- | --- | --- |
| **Miembros (CSV)** | Un solo archivo `.csv` | Auditar miembros, roles, títulos, delegados y pesos de los votos antes de una votación o asamblea general |
| **Encuestas (CSV)** | Un solo archivo `.csv` | Revisar un registro de decisiones con encuestas, recuentos de participación, configuración y conclusiones |
| **Todos los datos del grupo (XLSX)** | Un solo libro `.xlsx` (7 pestañas) | Abrir todas las tablas del grupo en LibreOffice, Google Sheets, Numbers o Excel sin descomprimir |
| **Todos los datos del grupo (CSV zip)** | `.zip` con un `.csv` por tabla | Analizar todo el historial del grupo en scripts u hojas de cálculo sin límite de longitud de celda |
| **HTML (zip)** | `.zip` con páginas `.html` enlazadas | Explorar tu grupo, subgrupos, hilos, encuestas y miembros sin conexión en un navegador web o imprimir páginas |
| **JSON** | Un solo archivo `.json` | Trasladar tu grupo a un servidor propio de Loomio o hacer una copia de seguridad completa |

<!-- translation-section: export-members-as-csv -->

### Exportar miembros como CSV

Selecciona **Exportar miembros como CSV** para generar un único archivo `.csv` con cada membresía activa en el grupo y en los subgrupos incluidos, con una fila por miembro y grupo. Cuando esté listo, Loomio te enviará por correo electrónico un enlace de descarga válido durante una semana.

Columnas incluidas:

- `Group ID` y `Group name`
- `User ID`, `User name` y `User email`
- `Admin` y `Moderator`
- `Title`
- `Delegate`
- `Vote weight`
- `Created at` y `Accepted at`

Esto es útil cuando preparas una elección o una [votación ponderada](/en/user_manual/polls/weighted_voting) y quieres verificar el estado de delegado, el rol y el peso del voto de cada persona en una hoja de cálculo antes de abrir la encuesta.

<!-- translation-section: export-polls-as-csv -->

### Exportar encuestas como CSV

Selecciona **Exportar encuestas como CSV** para generar un único archivo `.csv` con un registro de decisiones que abarca cada encuesta exportable del grupo y de los subgrupos incluidos. Cuando esté listo, Loomio te enviará por correo electrónico un enlace de descarga válido durante una semana.

Columnas incluidas:

- `ID`, `Key`, `Group ID`, `Group name` y `Topic ID`
- `Title`, `Poll type`, `Author ID` y `Author name`
- `Opened at`, `Closing at` y `Closed at`
- `Vote count cast` y `Vote count eligible`
- `Weighted voting`, `Anonymous` y `Hide results`
- `Outcome statement` y `Poll URL`

Si una encuesta oculta los resultados hasta que se cierre la votación y sigue abierta, `Outcome statement` queda en blanco hasta que la encuesta se cierre. Las encuestas anónimas abiertas se omiten hasta que se cierren.

<!-- translation-section: export-group-data-as-xlsx -->

### Exportar todos los datos del grupo como XLSX

Selecciona **Exportar todos los datos del grupo como XLSX** para generar un único libro de hoja de cálculo `.xlsx` en segundo plano. Cuando esté listo, Loomio te enviará por correo electrónico un enlace de descarga válido durante una semana.

El libro contiene siete pestañas (`Groups`, `Memberships`, `Discussions`, `Comments`, `Polls`, `Stances` y `Outcomes`) con las mismas columnas que la exportación en CSV zip, filas de encabezado inmovilizadas en negrita y celdas de texto escritas de forma segura para que el texto de los usuarios nunca se evalúe como una fórmula. Como el formato XLSX limita las celdas individuales a 32 767 caracteres, las publicaciones muy largas se truncan en `.xlsx`; usa la exportación en CSV zip o JSON cuando necesites el texto completo sin truncar.

<!-- translation-section: export-group-data-as-csv -->

### Exportar todos los datos del grupo como CSV (zip)

Selecciona **Exportar todos los datos del grupo como CSV (zip)** para preparar una exportación en segundo plano. Cuando termine, Loomio te enviará por correo electrónico un enlace (válido durante una semana) para descargar un archivo `.zip` que contiene un archivo `.csv` separado para cada tabla:

- `groups.csv` — el grupo y los subgrupos incluidos (`ID`, `Key`, `Name`, `Description`, `Created at`)
- `memberships.csv` — membresías activas en los grupos incluidos, con las mismas columnas que **Exportar miembros como CSV**
- `discussions.csv` — hilos de discusión conservados (`ID`, `Group ID`, `Group name`, `Topic ID`, `Author ID`, `Author name`, `Title`, `Description`, `Created at`); las encuestas independientes aparecen en `polls.csv` en lugar de aquí
- `comments.csv` — comentarios conservados (`ID`, `Group ID`, `Topic ID`, `Author ID`, `Author name`, `Title`, `Body`, `Created at`)
- `polls.csv` — encuestas exportables (`ID`, `Key`, `Group ID`, `Group name`, `Topic ID`, `Author ID`, `Author name`, `Title`, `Details`, `Poll type`, `Weighted voting`, `Anonymous`, `Hide results`, `Vote count cast`, `Vote count eligible`, `Opened at`, `Closing at`, `Closed at`, `Created at`)
- `stances.csv` — votos individuales (`ID`, `Poll ID`, `Participant ID`, `Author name`, `Weight`, `Reason`, `Latest`, `Cast at`, `Created at`, `Updated at`)
- `outcomes.csv` — conclusiones registradas de encuestas (`ID`, `Poll ID`, `Author ID`, `Statement`, `Created at`, `Updated at`)

`Topic ID` vincula las filas que pertenecen al mismo hilo en `discussions.csv`, `polls.csv` y `comments.csv`. Como cada tabla está en su propio archivo CSV con una sola fila de encabezado, puedes abrir cualquier archivo directamente en LibreOffice, Google Sheets, Numbers, Excel o un script de datos y ordenarlo o filtrarlo sin limpieza manual.

<!-- translation-section: export-group-data-as-html -->

### Exportar el archivo del grupo como HTML (zip)

Selecciona **Exportar datos del grupo como HTML** para generar en segundo plano un archivo HTML navegable sin conexión de tu grupo. Cuando esté listo, Loomio te enviará por correo electrónico un enlace de descarga válido durante una semana.

Descomprime la descarga y abre `index.html` en cualquier navegador web. El archivo refleja el diseño de tu grupo con páginas enlazadas para:

- El grupo principal y cada subgrupo incluido, con pestañas y filtrado en tiempo real para **Hilos**, **Sondeos**, **Integrantes** y **Subgrupos**
- Cada hilo de discusión conservado (`threads/`), incluido su flujo de actividad completo sin paginar, comentarios, resultados de encuestas incrustados y enlaces a cada encuesta
- Cada encuesta exportable (`polls/`), con las reglas de votación, resultados, conclusiones, votos individuales y motivos (en encuestas no anónimas), y comentarios en encuestas independientes

Las páginas del archivo usan el mismo diseño imprimible que obtienes al elegir **Imprimir** en un hilo o encuesta en Loomio. Las direcciones de correo electrónico de los miembros se omiten del directorio de miembros.

<!-- translation-section: export-group-data-as-json -->

### Exportar datos del grupo en JSON

Usa JSON para hacer una copia de seguridad completa o trasladar los datos de tu grupo a un servidor propio de Loomio. Loomio genera la exportación en segundo plano y te envía por correo electrónico un enlace de descarga válido durante una semana.

La exportación en JSON incluye:

- El grupo, sus miembros y las solicitudes de ingreso
- Hilos, comentarios, reacciones, etiquetas, plantillas, notificaciones y registros relacionados de los grupos incluidos
- Encuestas, opciones, votos y conclusiones; una encuesta anónima solo se incluye después de haberse cerrado
- Subgrupos a los que perteneces
- Subgrupos abiertos, cerrados y visibles para el grupo principal cuando exportas el grupo principal como admin de ese grupo principal, aunque no pertenezcas a esos subgrupos
- Referencias a los archivos e imágenes adjuntos al contenido incluido

<!-- translation-section: what-group-exports-exclude -->

### Qué excluyen las exportaciones del grupo

Para proteger la privacidad de los miembros y la integridad de las votaciones, las exportaciones del grupo (CSV, XLSX, HTML y JSON) no incluyen:

- Subgrupos secretos a los que no perteneces, incluidos sus miembros y contenido
- Subgrupos o registros que se han eliminado o están pendientes de eliminación
- Encuestas anónimas que no se han cerrado
- Votos o conclusiones de encuestas abiertas configuradas para ocultar los resultados hasta que se cierre la votación (en exportaciones CSV, XLSX y HTML)
- Motivos de voto ocultados
- Hilos directos y encuestas que no pertenecen al grupo

<!-- translation-section: export-individual-poll -->

## Exportar una encuesta individual

Para exportar resultados detallados y cada voto de una sola encuesta, abre el menú de acciones de la encuesta (`...`) y selecciona **Imprimir**, **Exportar resultados (XLSX)** o **Exportar resultados (CSV)**. Cualquier persona que pueda ver la encuesta puede imprimirla, y cualquier persona que pueda verla puede exportar en XLSX o CSV una vez que sus resultados estén disponibles; las encuestas configuradas para ocultar los resultados hasta que se cierre la votación ocultan los resultados y los votos hasta el cierre.

**Exportar resultados (XLSX)** descarga de inmediato un único libro `.xlsx` con tres pestañas ordenadas:

- `Poll` — resumen en formato clave-valor de los metadatos de la encuesta, recuentos de participación, contexto del grupo y del hilo, conclusión y URL
- `Options` — posición, recuento de votos, puntuación sin ponderar, puntuación ponderada, porcentajes y promedio de cada opción
- `Votes` — fila de cada votante con `voter_id`, `voter_name`, `member_title`, `delegate`, `vote_weight`, `created_at`, `updated_at`, `cast_at`, `none_of_the_above`, `reason`, `reason_format` y una columna por opción de la encuesta (`cast_at` queda en blanco para las personas invitadas a votar que no han emitido un voto; las marcas de tiempo identificativas y los pesos del voto se omiten en las encuestas anónimas)

**Exportar resultados (CSV)** descarga las mismas tres secciones (`poll`, `poll_options`, `votes`) en un único archivo `.csv`.

En las elecciones de Voto Único Transferible (STV), también puedes seleccionar **Papeletas de exportación (BLT)** en el menú de acciones de la encuesta para descargar los patrones de papeletas en formato OpenSTV `.blt` para una verificación independiente.

<!-- translation-section: import-your-group-data-on-another-loomio-server -->

## Importar los datos de tu grupo en otro servidor de Loomio

Esta sección está dirigida a administradores que gestionan un servidor propio de Loomio. Para consultar las instrucciones de configuración, visita el [repositorio de Loomio](https://github.com/loomio/loomio).

1. Copia el archivo `.json` a la carpeta `import` del contenedor:

```sh
scp your-group-data.json username@some-domain.org:loomio-deploy/import
```

2. Abre la consola de Rails en el contenedor en ejecución:

```sh
docker exec -ti loomio-app rails console
```

3. Ejecuta el servicio de importación:

```ruby
GroupExportService.import('/import/your-group-data.json')
```
