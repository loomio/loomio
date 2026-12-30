---
title: Configuración
source_revision: e644eea096d1edab6d0ad75029c649f2f098772c
source_file: docs/help/en/user_manual/polls/settings/index.md
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-30'
sections:
  introduction: 9115902e6fca447b
  add-content: e3c7c62bb0425b9d
  voting-options: 21a5a182cf6ae979
  edit-voting-options: a72bf7042ff1898c
  reminder: be3d4e7f9c1e3e29
  anonymous-voting: e95c834d072182a3
  vote-reason: b5e9bad6c0539705
  hide-results: 70edb487a1a04223
  managing-polls: ba0aa9f0f1421ef5
  edit-poll: c3ad4afdb94744ec
  notification-history: d74b1b46e1d493c9
  export-poll: 9fbe3cf82d6ad8fe
  print: 2da2e01156057ab4
  delete: a5b07b52a329787f
  save-bookmark: 5415dd146c0190c1
  save-as-template: 324025a4cf6ef89d
  editing-settings-before-voting-opens: 7dcdb6a4c3f2fd78
  step-1-details: a787b535329cc1a7
  poll-settings: 232775bd14deff83
  weighted-voting: e58747a73ac730f0
  quorum: 4a03e782f0049b22
  shuffle-options: 4384f5e093ba1536
  step-2-voters: 8a64396289cdeed7
  step-3-open-and-close: c89120bde7b824b4
  open-change-closing-time-close-and-reopen: a12679ecceeceae5
generated:
  introduction: a3809919fbc250a4
  add-content: 1cf82942a86417e8
  voting-options: 59756df51daf3893
  edit-voting-options: 1c232a00f41896c6
  reminder: 75da00e44a53b50b
  anonymous-voting: 68183ad02624bb81
  vote-reason: 296c434736ab2e26
  hide-results: aaed75ae32777108
  managing-polls: 4ccebe0969539e41
  edit-poll: ed97ae67bbf4bf1f
  notification-history: 3bfb70d0ef92e61a
  export-poll: be4ab646cefca7de
  print: c29b1e0b3e3de1ee
  delete: 400b1d1bcfebb135
  save-bookmark: defb9dd0afe73146
  save-as-template: 79c1c69187789016
  editing-settings-before-voting-opens: edfa713aa2883957
  step-1-details: d7b254a5d4335b97
  poll-settings: 7c3deed6d958598e
  weighted-voting: e361269438e84a0b
  quorum: dcedd6b699d87027
  shuffle-options: daadb5931276175e
  step-2-voters: 53454e448b9f08ff
  step-3-open-and-close: fc1e9262ee957878
  open-change-closing-time-close-and-reopen: a37d8d5dc47fb88d
title_source: 74a883a037bc227f
title_generated: bb507137e3631379
needs_review:
  print: check the interface label "**Imprimir **" for "**Print**"
---

<!-- translation-section: introduction -->

# Configuración de propuestas y encuestas

La creación de una propuesta o encuesta sigue tres pasos:

1. **Detalles**: título, detalles, opciones de votación y configuración de la encuesta.
2. **Votantes**: quién puede votar.
3. **Apertura y cierre**: cuándo se abre y se cierra la votación, y si se notifica a los votantes.

Nada se guarda ni se envía hasta que terminas el paso 3, así que puedes avanzar y retroceder libremente mientras configuras tu votación.

Una vez guardada una encuesta, los admins del hilo pueden volver a abrir sus detalles, gestionar los votantes o ajustar el horario de apertura y cierre desde la tarjeta de la encuesta.

<!-- translation-section: step-1-details -->

## Paso 1: Detalles

Empieza eligiendo una plantilla de propuesta o encuesta y luego revisa su título, detalles, opciones de votación y configuración de la encuesta.

![El formulario de propuesta, desde el título y los detalles hasta las opciones de votación y la configuración](proposal_new.png)

<!-- translation-section: add-content -->

<a id="add-content"></a>

### Título y detalles

- **Grupo:** Comprueba que esté seleccionado el grupo correcto al crear una encuesta independiente.
- **Título:** Dale a tu propuesta o encuesta un título breve y claro.
- **Detalles:** Explica qué les pides a las personas que decidan y qué ocurre si se aprueba la propuesta.

Las plantillas incluyen indicaciones iniciales que puedes usar o reemplazar. Puedes adjuntar archivos, insertar imágenes y tablas, y agregar encabezados y listas con las [herramientas de formato](/en/user_manual/discussions/formatting) para compartir información de apoyo y facilitar la lectura de las propuestas más largas.

<!-- translation-section: voting-options -->

### Opciones de votación

Cada plantilla ofrece opciones de votación predeterminadas. Según la plantilla, puedes editar, eliminar, reordenar o añadir opciones para adaptarlas a tu proceso de decisión:

- Selecciona el icono del lápiz para editar una opción de votación.
- Selecciona el icono de la papelera para eliminar una opción de votación.
- Arrastra el control de arrastre para cambiar el orden de las opciones de votación.
- Selecciona **Añadir opción** para añadir una opción de votación cuando la plantilla permita opciones personalizadas.

<!-- translation-section: edit-voting-options -->

### Editar opciones de votación

Selecciona el icono del lápiz junto a una opción de votación para editarla:

- **Nombre de la opción:** Un nombre breve para la opción.
- **Icono:** Un icono para la opción, como un pulgar hacia arriba, un pulgar hacia abajo, Abstención o Bloqueo.
- **Significado:** Una frase que explique qué significa elegir esta opción.
- **Pregunta para el motivo:** Una pregunta que invite a los votantes a explicar lo que han elegido.
- **Requisito de participación en el voto** y **Contar solo para el quórum:** Disponibles en las propuestas para establecer umbrales de aprobación o rechazo, o para que una opción como **Abstenerse** cuente para el quórum sin diluir los porcentajes de las demás opciones. Consulta [Requisitos de participación en el voto](/en/user_manual/polls/vote_share_requirements/).

![El cuadro de diálogo Editar opción de votación que muestra Nombre de la opción, Icono, Significado y Pregunta para el motivo](proposal_edit_option.png)

<!-- translation-section: poll-settings -->

### Configuración de la encuesta

Configura cómo se registran, cuentan y muestran los votos directamente debajo de las opciones de votación en el paso 1.

![Configuración de la encuesta que muestra la votación anónima, la votación ponderada, el quórum, los recordatorios, la visibilidad de los resultados y los motivos del voto](settings_advanced.png)

<!-- translation-section: anonymous-voting -->

#### Votación anónima

Cuando está activada, Loomio almacena los votos por separado de las identidades de los votantes. Los resultados permanecen ocultos hasta que se cierra la votación, y los votantes no pueden agregar motivos del voto, revisar el voto que han enviado ni cambiarlo.

Consulta [Votación anónima](/en/user_manual/polls/anonymous_voting) para conocer cómo se separan las identidades de los votos, qué información se conserva y cuáles son los límites de esta protección.

> [!WARNING]
> Una vez que se abre la votación, no puedes activar ni desactivar la votación anónima. No puedes reabrir una encuesta anónima después de que se cierre.

<!-- translation-section: weighted-voting -->

#### Votación ponderada

Activa **Usar votación ponderada** para asignar diferentes pesos del voto a los votantes. Los resultados muestran tanto los totales simples como los ponderados (o solo los totales ponderados cuando se combina con la votación anónima). Consulta [Votación ponderada](/en/user_manual/polls/weighted_voting/).

<!-- translation-section: quorum -->

#### Quórum

Establece el porcentaje mínimo de votantes con derecho a voto (o de peso del voto elegible) que debe participar para que el resultado sea válido. Déjalo en blanco si no necesitas un quórum. Consulta [Quórum](/en/user_manual/polls/quorum/).

<!-- translation-section: reminder -->

#### Recordatorio

Envía una notificación de «Cierre próximo» 24 horas antes de que se cierre la encuesta para fomentar la participación o dar a las personas la oportunidad de revisar el voto que han emitido.

Opciones:

- Nadie
- Autor
- Personas sin votar (de forma predeterminada)
- Todos los votantes

En una encuesta anónima que dura al menos 24 horas, Loomio envía automáticamente un recordatorio durante las últimas 24 horas a las personas que pueden votar y aún no lo han hecho. Este recordatorio no se puede cambiar en la configuración de la encuesta.

<!-- translation-section: hide-results -->

#### Ocultar resultados

Oculta los resultados de la encuesta para que las personas puedan votar sin ver cómo han votado otras:

- **No ocultar resultados:** Los votos y los motivos aparecen a medida que las personas votan.
- **Hasta que se emita un voto:** Las personas pueden ver las opciones elegidas y los motivos de los votos después de emitir un voto propio.
- **Hasta que se cierre la votación:** Los resultados, las respuestas a los votos y las menciones en los motivos de los votos permanecen ocultos hasta que se cierra la encuesta. Puedes ampliar el plazo de cierre mientras la encuesta esté abierta, pero no puedes reabrirla después de que se cierre.

<!-- translation-section: shuffle-options -->

#### Mezclar opciones

Selecciona **Mostrar opciones en orden aleatorio** (disponible en encuestas de Opción múltiple, Votación por puntos, Encuesta de valoración, Votación preferencial y Elección) para reducir el sesgo por el orden.

<!-- translation-section: vote-reason -->

#### Motivo del voto

Pide a los votantes que expliquen por qué han votado como lo han hecho. Los ajustes disponibles dependen de la plantilla:

- **Opcional:** Los votantes pueden elegir si dan un motivo del voto.
- **Requerido para estar en desacuerdo o bloquear:** Los votantes deben dar un motivo cuando eligen una opción con el icono En desacuerdo o Bloqueo.
- **Requerido para bloquear:** Los votantes deben dar un motivo cuando eligen una opción con el icono Bloqueo.
- **Requerido:** Cada votante debe dar un motivo.
- **Desactivado:** Elimina el campo del motivo del voto.

Los ajustes condicionales dependen del icono de votación, no del nombre de la opción, por lo que siguen aplicándose si cambias el nombre de En desacuerdo a Objeción. La plantilla de Consentimiento usa **Requerido para estar en desacuerdo o bloquear** de forma predeterminada, la plantilla de Consenso usa **Requerido para bloquear** y las demás plantillas usan **Opcional**. El autor de la encuesta puede cambiar este ajuste para una encuesta concreta.

**Limitar el motivo a un máximo de 500 caracteres:** Esta opción está marcada de forma predeterminada para mantener concisos los motivos de los votos. Desmárcala para permitir motivos más largos.

Cuando tus detalles y tu configuración estén listos, selecciona **Siguiente: Votantes**.

<!-- translation-section: step-2-voters -->

<a id="who-can-vote"></a>

## Paso 2: Votantes

Elige quién recibirá un voto. El campo **Buscar o invitar a los votantes** aparece prellenado con la audiencia de votantes predeterminada de la plantilla: **Todos en el grupo** (o **Todos en el hilo** en un hilo directo), **Delegados**, o en blanco para **Solo personas seleccionadas**.

![Paso 2 al crear una encuesta que muestra el paso Votantes con All Hands Sailing Club seleccionado](proposal_voters.png)

Puedes ajustar las audiencias, expandir un grupo para quitar personas o añadir personas por nombre o correo electrónico. Cuando está seleccionado el grupo o hilo de tu encuesta, **Dar votos también a quienes se unan a este grupo después** (o **a este hilo después**) viene marcado de forma predeterminada; desmárcalo si quieres una lista fija de votantes.

Consulta [Gestionar votantes](/en/user_manual/polls/manage_voters) para ver todos los detalles sobre cómo elegir audiencias, invitar a invitados y ajustar el peso del voto de cada persona.

Selecciona **Siguiente: Apertura y cierre** cuando todo esté listo para configurar los horarios y las notificaciones.

<!-- translation-section: step-3-open-and-close -->

<a id="open-and-close"></a>
<a id="duration"></a>

## Paso 3: Apertura y cierre

Decide cuándo se abre la votación, cuándo se cierra y si quieres notificar a los votantes.

![Paso 3 al crear una encuesta que muestra los ajustes de horarios y notificaciones de Apertura y cierre](proposal_open_and_close.png)

- **¿Cuándo se abre la votación?**
  - **Abrir votación ahora:** Guarda la encuesta y abre la votación de inmediato.
  - **Programar hora de apertura:** Guarda la encuesta y abre la votación automáticamente en la fecha y hora que elijas. Deja marcada la opción **Notificar a los votantes cuando se abre la votación** para notificarles automáticamente cuando se abra, o desmárcala para abrirla sin avisar.
  - **Guardar como borrador (abrir después):** Guarda la encuesta sin abrir y sin hora de apertura definida. Úsalo cuando quieras colaborar en los detalles, invitar votantes poco a poco o ajustar pesos del voto personalizados antes de que se abra la votación.
- **¿Cuándo se cierra la votación?** Se rellena de forma predeterminada según la duración de la plantilla y se muestra en tu zona horaria local. Da suficiente tiempo para que la gente vote; por ejemplo, cierra antes de una reunión o evita fines de semana para que los recordatorios lleguen en un momento útil.
- **Enviar notificaciones:** Al abrir la votación ahora, deja marcada la opción **Enviar notificaciones** para notificar a los votantes que seleccionaste y, si quieres, añade un mensaje breve explicando qué están decidiendo. Desmárcala para abrir la votación sin enviar notificaciones.

Una encuesta necesita al menos un votante y una fecha de cierre futura antes de poder abrir la votación.

<!-- translation-section: editing-settings-before-voting-opens -->

### Antes de que se abra la votación

Las personas que pueden leer el hilo pueden ver una encuesta en borrador o programada, pero no pueden votar hasta que se abra la votación. Antes de que se abra la votación, cualquier persona con permiso para editar la encuesta aún puede cambiar sus detalles, opciones y configuración —incluidas la votación anónima y la visibilidad de los resultados— y los admins del hilo pueden añadir o quitar votantes y editar el peso del voto de cada persona en [Gestionar votantes](/en/user_manual/polls/manage_voters).

Una vez que se abre la votación, la votación anónima queda bloqueada, los resultados ocultos hasta el cierre no se pueden revelar antes de tiempo y, en las encuestas anónimas, la eliminación de votantes y los pesos del voto quedan bloqueados de forma permanente.

<!-- translation-section: managing-polls -->

## Gestionar una encuesta

Usa los botones de acción de la tarjeta de la encuesta o abre su menú de tres puntos (**⋯**) en la parte inferior derecha.

![Una tarjeta de encuesta con su menú de gestión de tres puntos abierto](proposal_edit.png)

<!-- translation-section: edit-poll -->

### Editar encuesta

Selecciona **Editar** (en la barra de acciones para encuestas en borrador, o dentro del menú de tres puntos) para cambiar el título, los detalles, las opciones o la configuración de la encuesta.

<!-- translation-section: open-change-closing-time-close-and-reopen -->

<a id="close-early"></a>
<a id="reopen"></a>

### Abrir, reprogramar, cerrar o reabrir

- **Abrir votación / Apertura y cierre:** En una encuesta en borrador o programada, abre la votación de inmediato, programa una hora de apertura o ajusta la hora de cierre y las notificaciones de apertura.
- **Cambiar hora de cierre:** En una encuesta abierta, amplía o adelanta la fecha y hora de cierre.
- **Cerrar antes:** Termina la votación de inmediato cuando todas las personas hayan votado o la encuesta ya no necesite permanecer abierta.
- **Reabrir:** En una encuesta cerrada, establece una nueva fecha y hora de cierre para permitir votar de nuevo. Las encuestas que mantienen los resultados ocultos hasta que se cierra la votación, incluidas las encuestas anónimas, no se pueden reabrir; puedes ampliar su fecha de cierre mientras siguen abiertas.

<!-- translation-section: save-as-template -->

### Guardar como plantilla

Selecciona **Guardar como plantilla** para reutilizar el contenido, las opciones de voto, las explicaciones y la configuración de la encuesta. Revisa el formulario con los campos ya rellenados, dale un nombre y un subtítulo a la plantilla y selecciona **Guardar plantilla**. Las personas del grupo podrán elegirla al iniciar una nueva encuesta.

Los admins del grupo y los moderadores pueden guardar plantillas. Los miembros también pueden guardarlas cuando [Los miembros pueden crear plantillas](/en/user_manual/groups/settings/permissions#members-can-create-templates) está activado. Consulta [Plantillas de encuestas](/en/user_manual/polls/poll_templates) para obtener más detalles.

<!-- translation-section: notification-history -->

### Historial de notificaciones

El **Historial de notificaciones** muestra quién recibió una notificación y si cada notificación se ha leído.

![La ventana modal del Historial de notificaciones que muestra quién recibió una notificación sobre una encuesta y si cada notificación se ha leído](proposal_notification_history.png)

<!-- translation-section: export-poll -->

### Exportar resultados

Selecciona **Exportar resultados (XLSX)** o **Exportar resultados (CSV)** para descargar el estado y los resultados de la encuesta como una hoja de cálculo para analizarlos o archivarlos. Las elecciones STV cerradas también se pueden exportar en formato BLT para hacer recuentos.

<!-- translation-section: print -->

### Imprimir

Abre el menú de tres puntos del hilo y selecciona **Imprimir** para abrir una vista HTML imprimible de la discusión y sus encuestas. Puedes imprimirla o guardarla como PDF para publicarla o archivarla.

![Un informe HTML imprimible de una discusión y los resultados de su encuesta](proposal_print.png#width-80)

<!-- translation-section: delete -->

### Eliminar

Selecciona **Eliminar sondeo** y confirma para eliminar permanentemente la encuesta. Las encuestas eliminadas no se pueden restaurar. Queda un marcador de **Elemento eliminado** en el hilo.

<!-- translation-section: save-bookmark -->

### Guardar marcador

Selecciona **Guardar marcador** para añadir la encuesta a tus marcadores y acceder a ella rápidamente más adelante.
