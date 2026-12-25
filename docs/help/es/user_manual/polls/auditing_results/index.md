---
sections:
  introduction: 05ae0f035d460a8e
  before-voting-opens: f56fb30c73868f11
  who-can-audit: c52a5739e25323a3
  named-polls: 1c031f4364750ee4
  anonymous-unweighted-polls: d645049b156b2894
  anonymous-weighted-polls: b1c780398a60ccaf
  stv-elections: 346cdb2c4af823b4
  scope-of-audit: 0fbf2477c62a6e0e
  auditing-tools: a19d0b541fb1e397
generated:
  introduction: 231d47a3051a6870
  before-voting-opens: d11482352a5beacd
  who-can-audit: 6e28a07ae0b90de7
  named-polls: f03e0d047892742f
  anonymous-unweighted-polls: 314ef6e3e2d81f29
  anonymous-weighted-polls: 902599a9e60484e2
  stv-elections: 63a34eed1bd64103
  scope-of-audit: 027f70d028ff006f
  auditing-tools: '08bda63a7461c0fd'
title: Auditar los resultados de una encuesta
title_source: e2e498696f185576
title_generated: 1158146eb956b3aa
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-26'
source_revision: d3547696230b4d7f4ecefb4154ac0b1b979c96d6
source_file: docs/help/en/user_manual/polls/auditing_results/index.md
---

<!-- translation-section: introduction -->

# Auditar los resultados de una encuesta

<!-- seo-description: Cómo verificar los votantes con derecho a voto, los pesos del voto bloqueados, los totales de participación y los resultados de encuestas nominales, anónimas, ponderadas y STV en Loomio. -->

Loomio ofrece a miembros y administradores herramientas integradas para comprobar quién tenía derecho a votar, confirmar que los totales emitidos, votados y sin votar cuadran y verificar los resultados publicados.

Hasta dónde puede llegar una auditoría depende de si la encuesta es nominal o [anónima](/en/user_manual/polls/anonymous_voting), de si está activada la [votación ponderada](/en/user_manual/polls/weighted_voting) y de si se trata de una [Elección (STV)](/en/user_manual/polls/stv).

<!-- translation-section: auditing-tools -->

## Herramientas de auditoría

La mayoría de las auditorías utilizan dos lugares en Loomio —la página **Votos** y las exportaciones de hojas de cálculo de la encuesta—, junto con dos exportaciones opcionales para la revisión previa a la votación y las elecciones STV:

- **La página Votos (`View votes`):** Muestra los totales emitidos, votados y sin votar (incluidos los totales de peso del voto en las encuestas ponderadas), enumera a cada votante con derecho a voto junto con quién lo invitó y cuándo se unió, marca a cualquier persona añadida tras abrir la votación (**Añadido tras abrir**) y te permite buscar o filtrar por **Votó** y **No votó**.
- **Exportaciones de hojas de cálculo (`XLSX` y `CSV`):** Disponibles desde **Ver votos** o el menú de la encuesta después de que se cierre la votación (o mientras los resultados sean visibles en las encuestas nominales). Cada archivo contiene tres secciones u hojas: **Encuesta** (configuración, horas de apertura y cierre, quórum y totales emitidos, votados y sin votar), **Opciones** (los resultados calculados) y **Votos** (encuestas nominales) o **Votantes** (encuestas anónimas cerradas) para que puedas comprobar las sumas directamente en Excel o Google Sheets.
- **Exportación de la lista de votantes previa a la votación (`XLSX` y `CSV`):** Disponible para los admins de la encuesta en **Gestionar a los votantes** antes de que se cierre la encuesta, para que una persona escrutadora o un segundo administrador pueda revisar los votantes con derecho a voto y los pesos del voto configurados antes de que comience la votación. Nunca incluye si alguien ha votado ni ningún resultado.
- **Exportación de papeletas BLT (solo Elección / STV):** Disponible desde **Ver votos** o el menú de la encuesta después de que se cierre una elección STV. Muestra las clasificaciones de candidatos agrupadas sin identidades de votantes para que cualquiera pueda hacer un recuento de la elección en una herramienta independiente de conteo STV.

<!-- translation-section: who-can-audit -->

## Quién puede auditar

Cualquier persona que pueda ver los resultados de una encuesta cerrada puede abrir **Ver votos** y descargar su exportación **XLSX** o **CSV** (y la exportación **BLT** en elecciones STV).

- **Estado de participación (quién votó):** En las encuestas anónimas, si cada persona votó (`vote_cast`) solo se muestra cuando han participado suficientes personas distintas: al menos el quórum de la encuesta (medido en votantes), o en su defecto al menos la mitad de los votantes con derecho a voto, y nunca menos de tres votantes.
- **Pesos del voto individuales:** En las encuestas ponderadas nominales, toda persona que pueda ver los votos ve el peso de cada votante. En las encuestas ponderadas anónimas cerradas, los admins y los miembros tienen el mismo acceso a los resultados y a los datos de auditoría: una vez alcanzado el umbral de participación, cada miembro del grupo, votante de la encuesta y admin de la encuesta ve el peso bloqueado de cada votante para que cualquiera pueda actuar como escrutador y verificar las sumas ponderadas. Por debajo de ese umbral, cada votante ve solo su propio peso. Quienes visitan una encuesta pública sin ser miembros del grupo ni votantes ven solo los nombres.
- **Direcciones de correo electrónico:** Se muestran solo a los admins del grupo, para distinguir a personas con el mismo nombre.

<!-- translation-section: before-voting-opens -->

## Antes de que se abra la votación

Para votaciones formales, comités o asambleas generales anuales, prepara y guarda la lista de votantes antes de que empiece la votación:

1. Crea la encuesta y elige **Guardar como borrador (abrir después)** o programa una hora de apertura futura en el paso 3 (**Apertura y cierre**).
2. Abre **Gestionar a los votantes** para comprobar los votantes con derecho a voto y ajustar cualquier peso del voto individual.
3. Selecciona **Exportar lista de votantes (XLSX)** o **Exportar lista de votantes (CSV)** para guardar una copia de los votantes con derecho a voto y sus pesos configurados antes de que comience la votación.
4. Pide a una persona escrutadora o a un segundo administrador que revise la lista exportada y confirme el peso total del voto emitido.
5. Abre la votación cuando haya acuerdo sobre la lista.

En las encuestas anónimas, el anonimato, la votación ponderada, la eliminación de votantes y los pesos del voto existentes se bloquean de forma permanente en cuanto se abre la votación. Los admins pueden seguir añadiendo votantes mientras la votación está abierta y pueden exportar la lista de votantes actual en cualquier momento antes del cierre; la lista de votantes previa al cierre nunca incluye si alguien ha votado ni ningún resultado.

<!-- translation-section: named-polls -->

## Auditar encuestas nominales

Las encuestas nominales registran la identidad de cada votante junto con sus elecciones, marcas de tiempo y peso del voto.

1. Descarga la exportación **XLSX** (o **CSV**) después de que se cierre la encuesta.
2. En la hoja **Votos**, confirma que cada fila corresponde a un votante con derecho a voto y comprueba su `vote_weight` (en encuestas ponderadas).
3. Cuenta las filas con marca de tiempo `cast_at` y confirma que el total coincide con `vote_count_cast` en la hoja **Encuesta**. En encuestas ponderadas, suma `vote_weight` para las filas con voto emitido y sin votar y confirma que coinciden con `vote_weight_cast` y `vote_weight_uncast`.
4. Recalcula el total de cada opción directamente desde las columnas por opción de la hoja **Votos** (multiplicando cada elección por `vote_weight` en encuestas ponderadas) y compáralo con la hoja **Opciones**.

<!-- translation-section: anonymous-unweighted-polls -->

## Auditar encuestas anónimas no ponderadas

Las encuestas anónimas no ponderadas almacenan papeletas desvinculadas sin identidades de votantes, marcas de tiempo ni orden de envío. Las exportaciones incluyen la lista de participación y los totales agregados por opción, sin papeletas individuales.

1. Descarga la exportación **XLSX** (o **CSV**) después de que se cierre la encuesta.
2. En la hoja **Votantes**, confirma el censo con derecho a voto y revisa cualquier votante marcado con `added_after_open`.
3. Cuando se alcanza el umbral de participación, cuenta las filas con `vote_cast = TRUE` y `vote_cast = FALSE` y verifica que coinciden con `vote_count_cast`, `vote_count_uncast` y `vote_count_eligible` en la hoja **Encuesta**.
4. En la hoja **Opciones**, cuadra los totales de las opciones con `vote_count_cast`:
   - **Propuesta** y **Opción múltiple de respuesta única:** La suma de los recuentos de votos de las opciones más **Ninguna de las anteriores** (si está activada) es igual a `vote_count_cast`.
   - **Opción múltiple de varias respuestas:** El recuento de cada opción es como máximo `vote_count_cast`, y el total de selecciones se sitúa entre los límites mínimo y máximo de elecciones de la encuesta multiplicados por `vote_count_cast`.
   - **Votación por puntos:** El total de puntos entre todas las opciones es como máximo `points_per_voter × vote_count_cast`.
   - **Encuesta de valoración:** La puntuación total de cada opción se sitúa entre `score_min × vote_count_cast` y `score_max × vote_count_cast`.
   - **Votación preferencial:** Cuando cada votante ordena el mismo número de opciones `n`, el total de puntos entre todas las opciones es igual a `vote_count_cast × n × (n + 1) ÷ 2`.

<!-- translation-section: anonymous-weighted-polls -->

## Auditar encuestas anónimas ponderadas

En las encuestas anónimas ponderadas, Loomio nunca almacena papeletas ponderadas individuales ni recuentos de votantes por opción. Almacenar una papeleta junto con un peso distintivo (como `12.375`) o emparejar recuentos de votantes por opción con totales ponderados podría revelar cómo votaron personas concretas. En su lugar, cada voto se suma directamente a los totales ponderados de las opciones elegidas en el momento del envío.

1. Compara la lista de votantes previa a la apertura (si se exportó antes de abrir la votación) con la hoja **Votantes** de la exportación **XLSX** o **CSV** cerrada para confirmar que los pesos existentes no cambiaron e identificar a cualquier votante añadido tarde (`added_after_open = TRUE`).
2. En la hoja **Votantes**, verifica tanto el recuento de personas como las sumas de pesos:
   - Cuenta las filas con `vote_cast = TRUE` y `vote_cast = FALSE` frente a `vote_count_cast` y `vote_count_uncast` en la hoja **Encuesta**.
   - Suma `vote_weight` donde `vote_cast = TRUE` y confirma que es igual a `vote_weight_cast`.
   - Suma `vote_weight` donde `vote_cast = FALSE` y confirma que es igual a `vote_weight_uncast`.
   - Confirma que `vote_weight_cast + vote_weight_uncast = vote_weight_eligible`.
3. En la hoja **Opciones**, cuadra la columna ponderada `score` con `vote_weight_cast`:
   - **Propuesta** y **Opción múltiple de respuesta única:** La suma de las puntuaciones ponderadas de las opciones más `vote_weight_none_of_the_above` (si está activada) es igual a `vote_weight_cast`.
   - **Opción múltiple de varias respuestas:** La puntuación ponderada de cada opción es como máximo `vote_weight_cast`, y la suma de las puntuaciones ponderadas de las opciones se sitúa dentro de `[choice_count_min, choice_count_max] × vote_weight_cast`.
   - **Votación por puntos:** La suma de las puntuaciones ponderadas de las opciones es como máximo `points_per_voter × vote_weight_cast`.
   - **Encuesta de valoración:** El promedio ponderado `average` de cada opción se sitúa entre `score_min` y `score_max`, y su puntuación ponderada `score` se sitúa entre `score_min × vote_weight_cast` y `score_max × vote_weight_cast`.
   - **Votación preferencial:** Cuando cada votante ordena el mismo número de opciones `n`, la suma de las puntuaciones ponderadas de las opciones es igual a `vote_weight_cast × n × (n + 1) ÷ 2`.

Por ejemplo, si tres votantes con pesos `2`, `1` y `1` votan en una Propuesta (y un votante con peso `2` no vota), la hoja **Votantes** suma `4` de peso votado y `2` de peso sin votar (`6` con derecho a voto), y los votos ponderados de la hoja **Opciones** entre De acuerdo, En desacuerdo y Abstención suman `4`.

<!-- translation-section: stv-elections -->

## Auditar encuestas de Elección (STV)

Las encuestas de [Elección (STV)](/en/user_manual/polls/stv) son siempre no ponderadas y se pueden auditar en dos pasos: verificar la lista del censo y después volver a contar las papeletas de forma independiente.

1. Descarga la exportación **XLSX** (o **CSV**) y comprueba la hoja **Votantes** (o la hoja **Votos** en elecciones nominales) para confirmar el derecho a voto y verificar que `vote_count_cast + vote_count_uncast = vote_count_eligible`.
2. Descarga la exportación **BLT** desde **Ver votos** o el menú de la encuesta. El archivo BLT enumera las ordenaciones de candidaturas agrupadas por patrón idéntico con el recuento de papeletas, sin identidades de votantes, identificadores de papeleta ni orden de envío.
3. Confirma que la suma de los recuentos de papeletas en el archivo BLT es igual a `vote_count_cast` en la hoja **Encuesta**.
4. Carga el archivo BLT en una herramienta independiente de recuento STV configurada con los mismos puestos, método de recuento (STV escocés o STV Meek) y cuota (Droop o Hare) para verificar las candidaturas elegidas y las transferencias ronda por ronda.

<!-- translation-section: scope-of-audit -->

## Qué demuestra y qué no demuestra una auditoría de Loomio

Una auditoría de Loomio permite a los admins y miembros verificar de forma independiente:

- quién tenía derecho a votar, quién le invitó y si se añadió a alguien tras abrir la votación;
- los pesos del voto exactos bloqueados para cada votante;
- que los recuentos de votantes y los pesos del voto emitidos, votados y sin votar cuadran;
- que los totales de las opciones y los cálculos de quórum cuadran con la participación registrada; y
- en elecciones STV, que un recuento independiente de las ordenaciones BLT exportadas produce las mismas candidaturas ganadoras.

En las encuestas anónimas, Loomio ofrece separación a nivel de aplicación entre las identidades de los votantes y las elecciones enviadas. No ofrece pruebas criptográficas (como recibos verificables de extremo a extremo) que protejan frente a un operador del servidor con acceso directo a la base de datos, las copias de seguridad o el código en ejecución. Las organizaciones con requisitos legales de verificación criptográfica necesitan un sistema de votación diseñado específicamente para ese modelo.
