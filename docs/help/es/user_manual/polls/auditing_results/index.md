---
sections:
  introduction: 6d86b14bb22d38f7
  before-voting-opens: 6e862fda91c88605
  who-can-audit: c52a5739e25323a3
  scope-of-audit: 0fbf2477c62a6e0e
  auditing-tools: 73716a88edc8134b
  checking-eligibility-and-weights: 0f97ce697e4741e4
  reconciling-totals: 4e22e8592cffd52f
  checking-the-vote-count: bca3333a05230f5c
generated:
  introduction: acc9fc354ae9a454
  before-voting-opens: dda9e6d03b92b228
  who-can-audit: 6e28a07ae0b90de7
  scope-of-audit: 027f70d028ff006f
  auditing-tools: '022499cca3a91bc5'
  checking-eligibility-and-weights: 2f0c1602c3d80b26
  reconciling-totals: a9d750c0bba33ac2
  checking-the-vote-count: 22bcfcfc804e16c8
title: Auditar los resultados de una encuesta
title_source: e2e498696f185576
title_generated: 1158146eb956b3aa
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-26'
source_revision: 91894722aa3afead977454fbe8ace22bc9db91c8
source_file: docs/help/en/user_manual/polls/auditing_results/index.md
---

<!-- translation-section: introduction -->

# Auditar los resultados de una encuesta

<!-- seo-description: Cómo verificar los votantes con derecho a voto, los pesos del voto bloqueados, los totales de participación y los resultados de encuestas nominales, anónimas, ponderadas y STV en Loomio. -->

Una auditoría ayuda a un grupo, junta o persona escrutadora a verificar que una votación se realizó de forma justa y que el resultado publicado cuadra. En Loomio, una auditoría responde a cuatro preguntas prácticas:

- **Elegibilidad:** ¿Estaban las personas correctas en la lista de votantes y se añadió a alguien después de que se abriera la votación?
- **Pesos:** ¿Tenía cada votante el peso del voto correcto y se bloquearon los pesos una vez iniciada la votación?
- **Conciliación:** ¿Cuadran los totales emitidos, votados y sin votar (tanto de votantes como de peso del voto)?
- **Comprobación del recuento:** ¿Qué puedes verificar por tu cuenta en una hoja de cálculo o un contador STV y qué omite Loomio para proteger el anonimato de los votantes?

Hasta dónde puede llegar una auditoría depende de si la encuesta es nominal o [anónima](/en/user_manual/polls/anonymous_voting), de si está activada la [votación ponderada](/en/user_manual/polls/weighted_voting) y de si se trata de una [Elección (STV)](/en/user_manual/polls/stv).

<!-- translation-section: auditing-tools -->

## Herramientas de auditoría

La mayoría de las auditorías utilizan dos lugares en Loomio —la página **Votos** y las exportaciones de hojas de cálculo de la encuesta—, junto con dos exportaciones opcionales para la revisión previa a la votación y las elecciones STV:

- **La página Votos (`View votes`):** Muestra los totales emitidos, votados y sin votar (incluidos los totales de peso del voto en las encuestas ponderadas), enumera a cada votante con derecho a voto junto con quién lo invitó y cuándo se unió, marca a cualquier persona añadida tras abrir la votación (**Añadido tras abrir**) y te permite buscar o filtrar por **Votó** y **No votó**.
- **Exportaciones de hojas de cálculo (`XLSX` y `CSV`):** Disponibles mediante **Exportar resultados** en **Ver votos** o en el menú **...** de la encuesta después de que se cierre la votación (o mientras los resultados sean visibles en las encuestas nominales). Cada archivo contiene tres secciones u hojas: **Encuesta** (configuración, horas de apertura y cierre, quórum y totales emitidos, votados y sin votar), **Opciones** (los resultados calculados) y **Votos** (encuestas nominales) o **Votantes** (encuestas anónimas cerradas) para que puedas comprobar las sumas directamente en Excel o Google Sheets.
- **Exportación de la lista de votantes previa a la votación (`XLSX` y `CSV`):** Disponible para los admins de la encuesta mediante **Exportar lista de votantes** en el menú **...** de la encuesta en encuestas anónimas o ponderadas antes de que se abran los resultados, para que una persona escrutadora o un segundo administrador pueda revisar los votantes con derecho a voto y los pesos del voto configurados antes de que comience la votación. Nunca incluye si alguien ha votado ni ningún resultado.
- **Exportación de papeletas BLT (solo Elección / STV):** Disponible mediante **Exportar resultados** en **Ver votos** o en el menú **...** de la encuesta después de que se cierre una elección STV. Muestra las clasificaciones de candidatos agrupadas sin identidades de votantes para que cualquiera pueda hacer un recuento de la elección en una herramienta independiente de conteo STV.

![Tarjeta de una encuesta ponderada cerrada con Ver votos y Exportar resultados resaltados en el menú de la encuesta](poll-audit-entry.png)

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
2. Abre **Gestionar a los votantes** para comprobar los votantes con derecho a voto, ajustar cualquier peso del voto individual y confirmar el peso total del voto emitido.
3. Abre el menú **...** de la encuesta, selecciona **Exportar lista de votantes** y descarga el archivo **XLSX** o **CSV** para guardar una copia de los votantes con derecho a voto y sus pesos configurados antes de que comience la votación.
4. Pide a una persona escrutadora o a un segundo administrador que revise la lista exportada y confirme el peso total del voto emitido.
5. Abre la votación cuando haya acuerdo sobre la lista.

![El cuadro de diálogo Exportar lista de votantes que muestra las opciones de descarga en XLSX y CSV para la revisión previa a la votación](pre-vote-voter-roll.png)

En las encuestas anónimas, el anonimato, la votación ponderada, la eliminación de votantes y los pesos del voto existentes se bloquean de forma permanente en cuanto se abre la votación. Los admins pueden seguir añadiendo votantes mientras la votación está abierta y pueden exportar la lista de votantes actual en cualquier momento antes del cierre; la lista de votantes previa al cierre nunca incluye si alguien ha votado ni ningún resultado.

<!-- translation-section: checking-eligibility-and-weights -->

## Comprobar la elegibilidad y los pesos del voto

Comprobar la lista de votantes funciona de la misma manera en todas las encuestas, ya sean nominales o anónimas, ponderadas o no ponderadas.

Abre **Ver votos** o descarga la exportación en **XLSX** (o **CSV**) de la encuesta cerrada y revisa la hoja **Votos** (encuestas nominales) o la hoja **Votantes** (encuestas anónimas):

- Confirma que cada fila corresponde a un votante con derecho a voto y comprueba quién lo invitó y cuándo se añadió.
- Revisa a cualquier persona marcada como **Añadido tras abrir** (`added_after_open = TRUE` en la exportación) para confirmar que las incorporaciones tardías eran esperadas.
- En las encuestas ponderadas, confirma el `vote_weight` de cada votante. Si exportaste una lista de votantes previa a la votación antes de que se abriera, compárala con la exportación de cierre para confirmar que los pesos de los votantes existentes no cambiaron.

![La página Votos de una encuesta anónima ponderada cerrada que muestra los totales emitidos, votados y sin votar, Exportar resultados, los pesos del voto bloqueados y una insignia de Añadido tras abrir](votes-page-audit.png)

<!-- translation-section: reconciling-totals -->

## Conciliar los totales emitidos, votados y sin votar

Conciliar la participación funciona de la misma manera en todos los tipos de encuesta. En la exportación en **XLSX** o **CSV**, compara la hoja **Votos** (o **Votantes**) con las filas de resumen de la hoja **Encuesta**:

- **Recuento de votantes (todas las encuestas):** Cuenta las filas que votaron —las filas con una marca de tiempo `cast_at` en las encuestas nominales, o `vote_cast = TRUE` en las encuestas anónimas cerradas una vez alcanzado el umbral de participación— y las filas que no votaron. Confirma que coinciden con `vote_count_cast` y `vote_count_uncast`, y que `vote_count_cast + vote_count_uncast = vote_count_eligible`.
- **Pesos del voto (encuestas ponderadas):** Suma `vote_weight` de las filas que votaron y de las que no votaron, confirma que coinciden con `vote_weight_cast` y `vote_weight_uncast`, y confirma que `vote_weight_cast + vote_weight_uncast = vote_weight_eligible`.

Por ejemplo, si tres votantes con pesos `2`, `1` y `1` emiten su voto y un votante con peso `2` no vota, la hoja de votantes suma `4` de peso votado y `2` de peso sin votar (`6` con derecho a voto), lo que coincide con `vote_weight_cast = 4`, `vote_weight_uncast = 2` y `vote_weight_eligible = 6` en la hoja **Encuesta**.

<!-- translation-section: checking-the-vote-count -->

## Comprobar el recuento de votos

La forma de verificar los totales de cada opción en la hoja **Opciones** depende de si la encuesta es nominal, anónima o una Elección (STV).

### Encuestas nominales (no ponderadas y ponderadas)

Las encuestas nominales registran la identidad de cada votante junto con sus elecciones, marcas de tiempo y peso del voto en la hoja **Votos**. Puedes volver a contar toda la encuesta directamente en una hoja de cálculo: recalcula el total de cada opción a partir de las columnas por opción de la hoja **Votos** (multiplicando cada elección por `vote_weight` en las encuestas ponderadas) y compara tus totales con la hoja **Opciones**.

### Encuestas anónimas (no ponderadas y ponderadas)

Las encuestas anónimas no incluyen papeletas individuales en las exportaciones. En las encuestas anónimas no ponderadas, las papeletas se almacenan sin identidades de votantes, marcas de tiempo ni orden de envío. En las encuestas anónimas ponderadas, Loomio nunca almacena papeletas ponderadas individuales ni recuentos de votantes por opción, ya que almacenar una papeleta junto con un peso distintivo (como `12.375`) o emparejar los recuentos por opción con los totales ponderados podría revelar cómo votaron determinados votantes. En su lugar, cada voto se suma directamente a los totales ponderados de las opciones elegidas en el momento del envío.

En lugar de volver a contar papeletas individuales, concilia la hoja **Opciones** con el **total emitido** de la encuesta: `vote_count_cast` en las encuestas no ponderadas, o `vote_weight_cast` en las encuestas ponderadas (comparando con la columna ponderada `score`):

- **Propuesta y Opción múltiple de respuesta única:** La suma de los totales de las opciones más **Ninguna de las anteriores** (`vote_weight_none_of_the_above` en las encuestas ponderadas, si está activada) es igual al total emitido.
- **Opción múltiple de varias respuestas:** El total de cada opción es como máximo el total emitido, y la suma de todas las opciones se sitúa entre `choice_count_min × cast total` y `choice_count_max × cast total`.
- **Votación por puntos:** La suma de todas las opciones es como máximo `points_per_voter × cast total`.
- **Encuesta de valoración:** La puntuación total de cada opción se sitúa entre `score_min × cast total` y `score_max × cast total` (y en las encuestas ponderadas, su `average` ponderado se sitúa entre `score_min` y `score_max`).
- **Votación preferencial:** Cuando cada votante ordena el mismo número de opciones `n`, la suma de todas las opciones es igual a `cast total × n × (n + 1) ÷ 2`.

Siguiendo con el ejemplo ponderado anterior, si `vote_weight_cast` es `4` en una propuesta, los votos ponderados entre De acuerdo, En desacuerdo y Abstención en la hoja **Opciones** sumarán `4`.

### Encuestas de Elección (STV)

Las encuestas de [Elección (STV)](/en/user_manual/polls/stv) son siempre no ponderadas y se pueden volver a contar de forma independiente a partir de las papeletas exportadas:

1. Selecciona **Exportar resultados** en **Ver votos** o en el menú **...** de la encuesta y descarga la exportación **BLT**. El archivo BLT enumera las clasificaciones de candidatos agrupadas por patrón idéntico con recuentos de papeletas, sin identidades de votantes, identificadores de papeletas ni orden de envío.
2. Confirma que la suma de los recuentos de papeletas en el archivo BLT es igual a `vote_count_cast` en la hoja **Encuesta**.
3. Carga el archivo BLT en una herramienta independiente de conteo STV configurada con los mismos puestos, método de recuento (Scottish STV o Meek STV) y cuota (Droop o Hare) para verificar los candidatos elegidos y las transferencias ronda por ronda.

<!-- translation-section: scope-of-audit -->

## Qué demuestra y qué no demuestra una auditoría de Loomio

Una auditoría de Loomio permite a los admins y miembros verificar de forma independiente:

- quién tenía derecho a votar, quién le invitó y si se añadió a alguien tras abrir la votación;
- los pesos del voto exactos bloqueados para cada votante;
- que los recuentos de votantes y los pesos del voto emitidos, votados y sin votar cuadran;
- que los totales de las opciones y los cálculos de quórum cuadran con la participación registrada; y
- en elecciones STV, que un recuento independiente de las ordenaciones BLT exportadas produce las mismas candidaturas ganadoras.

En las encuestas anónimas, Loomio ofrece separación a nivel de aplicación entre las identidades de los votantes y las elecciones enviadas. No ofrece pruebas criptográficas (como recibos verificables de extremo a extremo) que protejan frente a un operador del servidor con acceso directo a la base de datos, las copias de seguridad o el código en ejecución. Las organizaciones con requisitos legales de verificación criptográfica necesitan un sistema de votación diseñado específicamente para ese modelo.
