---
title: Exportación de datos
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
  introduction: 026b5b92ab262b20
  export-data: 4e343595d8660748
  export-group-data-as-csv: 8b62bb38be7297a2
  export-group-data-as-html: d66df04dc489d526
  export-group-data-as-json: 5d1e33a525a65f73
  print-thread-to-pdf: 27ad86f2b69a4008
  import-your-group-data-on-another-loomio-server: 17b887f468586379
  export-members-as-csv: e5d79fff6d968255
  export-polls-as-csv: e3cf09ff4c1916f1
  export-group-data-as-xlsx: bc39e89efc0b641c
  what-group-exports-exclude: cb866f963d6fb70d
  export-individual-poll: 9984e47ea8402438
title_source: 29049648f87b87f5
title_generated: e5c1f8189ac77167
needs_review:
  export-data: check the interface label "**Configuración **" for "**Settings**"
---

<!-- translation-section: introduction -->

# Copia de seguridad o exportación de datos del grupo

<!-- seo-description: Exporta miembros y encuestas de grupos de Loomio, archivos completos en XLSX y CSV, archivos HTML, copias de seguridad en JSON y resultados de encuestas individuales. -->

Con la exportación de datos del grupo puedes:

- Auditar la lista de miembros, roles, títulos, estado de delegado y pesos del voto de tu grupo en una hoja de cálculo.
- Exportar un registro de decisiones con todas las encuestas y conclusiones de tu grupo y subgrupos.
- Archivar o analizar los hilos, comentarios, encuestas y votos de tu grupo como un libro XLSX, tablas CSV separadas o un archivo HTML.
- Exportar los resultados de una encuesta individual en formato XLSX, CSV o BLT.
- [Imprimir o guardar un hilo o una encuesta en PDF para tus archivos.](#print-thread-to-pdf)
- Trasladar tu grupo, incluidos sus usuarios, hilos, encuestas y archivos, a otro servidor de Loomio.

Puedes usar esta función para pasar del servicio alojado de Loomio a un [servidor propio](https://github.com/loomio/loomio). Si gestionas tu propio servidor y quieres trasladarte al alojamiento gestionado de Loomio en Estados Unidos, la Unión Europea o Australia, [contacta con nosotros](/contact).

[Contacta con nosotros](/contact) si quieres trasladar un grupo de loomio.com a un servicio regional (loomio.eu para Europa o loomio.nz para Australia y Nueva Zelanda).

<!-- translation-section: export-data -->

## Exportar datos del grupo

Solo un admin del grupo puede exportar los datos del grupo. Abre **Configuración** en la página del grupo y selecciona **Exportar la data grupal**.

![Acción Exportar la data grupal en la página de configuración de Oatmilk Cooperative](group_export_group_data.png)

Loomio prepara las exportaciones del grupo en segundo plano y te envía por correo electrónico un enlace de descarga cuando el archivo está listo. Los enlaces permanecen activos durante una semana.

| Formato | Salida | Ideal para |
| --- | --- | --- |
| **Miembros (CSV)** | Un único archivo `.csv` | Auditar miembros, roles, títulos, delegados y pesos del voto antes de una votación o asamblea general |
| **Encuestas (CSV)** | Un único archivo `.csv` | Revisar un registro de decisiones con encuestas, cifras de participación, configuración y conclusiones |
| **Todos los datos del grupo (XLSX)** | Un único libro `.xlsx` (7 pestañas) | Abrir todas las tablas del grupo en LibreOffice, Google Sheets, Numbers o Excel sin descomprimir |
| **Todos los datos del grupo (CSV zip)** | Archivo `.zip` con un `.csv` por tabla | Analizar todo el historial del grupo en scripts u hojas de cálculo sin límite de longitud por celda |
| **HTML** | Un único archivo `.html` | Guardar un archivo legible en el navegador con las discusiones y encuestas de tu grupo |
| **JSON** | Un único archivo `.json` | Trasladar tu grupo a un servidor propio de Loomio o hacer una copia de seguridad completa |

<!-- translation-section: export-members-as-csv -->

### Exportar miembros en CSV

Selecciona **Exportar miembros como CSV** para generar un único archivo `.csv` que enumera cada membresía activa en el grupo y en cualquier subgrupo incluido, con una fila de miembro por grupo. Cuando esté listo, Loomio te enviará por correo electrónico un enlace de descarga válido durante una semana.

Columnas incluidas:

- `Group ID` y `Group name`
- `User ID`, `User name` y `User email`
- `Admin` y `Moderator`
- `Title`
- `Delegate`
- `Vote weight`
- `Created at` y `Accepted at`

Esto es útil cuando te preparas para una elección o una [votación ponderada](/en/user_manual/polls/weighted_voting) y quieres verificar el estado de delegado, el rol y el peso del voto de cada persona en una hoja de cálculo antes de abrir la encuesta.

<!-- translation-section: export-polls-as-csv -->

### Exportar encuestas en CSV

Selecciona **Exportar encuestas como CSV** para generar un único archivo `.csv` con el registro de decisiones que cubre cada encuesta exportable del grupo y de cualquier subgrupo incluido. Cuando esté listo, Loomio te enviará por correo electrónico un enlace de descarga válido durante una semana.

Columnas incluidas:

- `ID`, `Key`, `Group ID`, `Group name` y `Topic ID`
- `Title`, `Poll type`, `Author ID` y `Author name`
- `Opened at`, `Closing at` y `Closed at`
- `Vote count cast` y `Vote count eligible`
- `Weighted voting`, `Anonymous` y `Hide results`
- `Outcome statement` y `Poll URL`

Si una encuesta oculta los resultados hasta que se cierre la votación y sigue abierta, `Outcome statement` se deja en blanco hasta que la encuesta se cierre. Las encuestas anónimas abiertas se omiten hasta que se cierren.

<!-- translation-section: export-group-data-as-xlsx -->

### Exportar todos los datos del grupo en XLSX

Selecciona **Exportar todos los datos del grupo como XLSX** para generar un único libro de hoja de cálculo `.xlsx` en segundo plano. Cuando esté listo, Loomio te enviará por correo electrónico un enlace de descarga válido durante una semana.

El libro contiene siete pestañas (`Groups`, `Memberships`, `Discussions`, `Comments`, `Polls`, `Stances` y `Outcomes`) con las mismas columnas que la exportación en CSV zip, filas de encabezado inmovilizadas en negrita y celdas de texto escritas de forma segura para que el texto de los usuarios nunca se evalúe como una fórmula. Como el formato XLSX limita las celdas individuales a 32.767 caracteres, las publicaciones muy largas se truncan en `.xlsx`; usa la exportación en CSV zip o JSON cuando necesites el texto completo sin truncar.

<!-- translation-section: export-group-data-as-csv -->

### Exportar todos los datos del grupo en CSV (zip)

Selecciona **Exportar todos los datos del grupo como CSV (zip)** para preparar una exportación en segundo plano. Cuando termine, Loomio te enviará por correo electrónico un enlace (válido durante una semana) para descargar un archivo `.zip` que contiene un archivo `.csv` separado para cada tabla:

- `groups.csv` — el grupo y los subgrupos incluidos (`ID`, `Key`, `Name`, `Description`, `Created at`)
- `memberships.csv` — membresías activas en los grupos incluidos, con las mismas columnas que **Exportar miembros como CSV**
- `discussions.csv` — hilos de discusión conservados (`ID`, `Group ID`, `Group name`, `Topic ID`, `Author ID`, `Author name`, `Title`, `Description`, `Created at`); las encuestas independientes aparecen en `polls.csv` en lugar de aquí
- `comments.csv` — comentarios conservados (`ID`, `Group ID`, `Topic ID`, `Author ID`, `Author name`, `Title`, `Body`, `Created at`)
- `polls.csv` — encuestas exportables (`ID`, `Key`, `Group ID`, `Group name`, `Topic ID`, `Author ID`, `Author name`, `Title`, `Details`, `Poll type`, `Weighted voting`, `Anonymous`, `Hide results`, `Vote count cast`, `Vote count eligible`, `Opened at`, `Closing at`, `Closed at`, `Created at`)
- `stances.csv` — votos individuales (`ID`, `Poll ID`, `Participant ID`, `Author name`, `Weight`, `Reason`, `Latest`, `Cast at`, `Created at`, `Updated at`)
- `outcomes.csv` — conclusiones registradas de las encuestas (`ID`, `Poll ID`, `Author ID`, `Statement`, `Created at`, `Updated at`)

`Topic ID` vincula las filas que pertenecen al mismo hilo en `discussions.csv`, `polls.csv` y `comments.csv`. Como cada tabla está en su propio archivo CSV con una sola fila de encabezado, puedes abrir cualquier archivo directamente en LibreOffice, Google Sheets, Numbers, Excel o un script de datos y ordenarlo o filtrarlo sin limpieza manual.

<!-- translation-section: export-group-data-as-html -->

### Exportar datos del grupo en HTML

Selecciona **Exportar datos del grupo como HTML** para generar un único archivo HTML legible en segundo plano. Cuando esté listo, Loomio te enviará por correo electrónico un enlace de descarga válido durante una semana. Puedes abrir el archivo sin conexión en cualquier navegador web.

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
- Subgrupos o registros que hayan sido eliminados o estén pendientes de eliminación
- Encuestas anónimas que no se han cerrado
- Votos o conclusiones de encuestas abiertas configuradas para ocultar los resultados hasta que se cierre la votación (en exportaciones CSV, XLSX y HTML)
- Motivos de voto censurados
- Hilos directos y encuestas que no pertenecen al grupo

<!-- translation-section: export-individual-poll -->

## Exportar una encuesta individual

Para exportar los resultados detallados y cada voto de una sola encuesta, abre el menú de acciones de la encuesta (`...`) y selecciona **Exportar resultados (XLSX)** o **Exportar resultados (CSV)**. Cualquier persona que pueda ver la encuesta puede exportarla una vez que sus resultados estén disponibles; las encuestas configuradas para ocultar los resultados hasta que se cierre la votación solo pueden exportarse después de cerrarse.

**Exportar resultados (XLSX)** descarga inmediatamente un único libro `.xlsx` con tres pestañas ordenadas:

- `Poll` — resumen clave-valor de los metadatos de la encuesta, recuentos de participación, contexto del grupo y del hilo, conclusión y URL
- `Options` — rango, recuento de votos, puntuación sin ponderar, puntuación ponderada, porcentajes y promedio de cada opción
- `Votes` — una fila por votante con `voter_id`, `voter_name`, `member_title`, `delegate`, `vote_weight`, `created_at`, `updated_at`, `cast_at`, `none_of_the_above`, `reason`, `reason_format` y una columna por opción de la encuesta (`cast_at` queda en blanco para las personas invitadas a votar que no han emitido un voto; las marcas de tiempo identificativas y los pesos del voto se omiten en las encuestas anónimas)

**Exportar resultados (CSV)** descarga las mismas tres secciones (`poll`, `poll_options`, `votes`) en un solo archivo `.csv`.

Para las elecciones por Voto Único Transferible (STV), también puedes seleccionar **Papeletas de exportación (BLT)** en el menú de acciones de la encuesta para descargar los patrones de papeletas en formato OpenSTV `.blt` para su verificación independiente.

<!-- translation-section: print-thread-to-pdf -->

## Imprimir un hilo en PDF

Para guardar un hilo en tus archivos, abre el menú de acciones del hilo y selecciona **Imprimir **. Loomio genera una página HTML con los comentarios, encuestas, votos, conclusiones y formato del hilo. Usa la herramienta de impresión de tu navegador para imprimirla o guardarla como PDF, o copia el contenido en otro documento.

![Acción Imprimir para la discusión sobre botellas retornables](discussion_print_discussion.png#width-90)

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
