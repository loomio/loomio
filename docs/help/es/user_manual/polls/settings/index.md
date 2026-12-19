---
title: Configuración
source_revision: d93e440de695331315771f8508cf917397c142e9
source_file: docs/help/en/user_manual/polls/settings/index.md
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-19'
sections:
  introduction: 4dfc411e9ec40783
  setting-up-a-proposal-or-poll: 9e0347d976f79179
  proposal-and-poll-templates: a5eba2fc53c4cfff
  add-content: 6811509f271e7050
  voting-options: b47ac1f6083b1a21
  edit-voting-options: 62c5302c9244cb78
  opening-time: fb9825029ffac66d
  more-settings: '09680b2824446948'
  reminder: 673e6181f026afe0
  anonymous-voting: 70e89af6ff170bc8
  vote-reason: 7a344a90df78511e
  hide-results: a59502626d4b75c6
  managing-polls: 44d457c956ea2ae5
  edit-poll: d544d21f39ce060f
  notification-history: d74b1b46e1d493c9
  export-poll: d94d6cba846d9b25
  print: 2da2e01156057ab4
  delete: 6c23f5be74bf5b7f
  save-bookmark: 5415dd146c0190c1
  save-as-template: 2ddaebfb13ea40e4
  who-can-vote: ed1f0dd8bef42c67
  editing-settings-before-voting-opens: a3e52c6542c3eb4c
generated:
  introduction: badc90bcad849410
  setting-up-a-proposal-or-poll: bb36970da131d96f
  proposal-and-poll-templates: 10197aab41aa5db7
  add-content: b4ce56571a152c20
  voting-options: ec79e77b77b69122
  edit-voting-options: b217b6e8ddab8bd1
  opening-time: 4848dc6cb61a2a56
  more-settings: ac306169226707c3
  reminder: d7dbbd46c44a7c3f
  anonymous-voting: 9c3726403e3c457e
  vote-reason: 041b3ebfe08ffb26
  hide-results: 7b8c310824687b06
  managing-polls: b73099efa721cd7c
  edit-poll: 73cd4906ae869921
  notification-history: 3bfb70d0ef92e61a
  export-poll: 9f08faf1ee1fceb9
  print: c29b1e0b3e3de1ee
  delete: aa74be2430967472
  save-bookmark: defb9dd0afe73146
  save-as-template: d5d5dfb5712f7fd3
  who-can-vote: 0f7082ba8d823480
  editing-settings-before-voting-opens: 4b46d16d74cd1540
title_source: 74a883a037bc227f
title_generated: bb507137e3631379
needs_review:
  print: check the interface label "**Imprimir **" for "**Print**"
---

<!-- translation-section: introduction -->

# Configuración de propuestas y encuestas

Configura cómo funciona una propuesta o encuesta, quién puede votar y cómo aparecen los resultados. La mayoría de los ajustes están disponibles cuando creas o editas una encuesta.

<!-- translation-section: setting-up-a-proposal-or-poll -->

## Configurar una propuesta o encuesta

<!-- translation-section: proposal-and-poll-templates -->

### Plantillas de propuestas y encuestas

Elige la plantilla de propuesta o encuesta que quieras usar.

![El formulario de propuesta, desde el título y los detalles hasta las opciones de votación, la duración y el panel Más configuraciones contraído](proposal_new.png)

<!-- translation-section: add-content -->

<a id="add-content"></a>

### Título y detalles

- **Grupo:** Comprueba que esté seleccionado el grupo correcto para tu propuesta o encuesta.
- **Título:** Dale a tu propuesta o encuesta un título breve y claro.
- **Detalles:** Explica qué les pides a las personas que decidan y qué ocurre si se aprueba la propuesta.

Las plantillas incluyen indicaciones iniciales que puedes usar o reemplazar. Puedes adjuntar archivos, insertar imágenes y tablas, y agregar encabezados y listas con las [herramientas de formato](/en/user_manual/discussions/formatting) para compartir información de apoyo y facilitar la lectura de las propuestas más largas.

<!-- translation-section: voting-options -->

### Opciones de votación

Cada plantilla ofrece opciones de votación predeterminadas. Según la plantilla, puedes editar, eliminar, reordenar o agregar opciones para adaptarlas a tu proceso de decisión:

- Selecciona el icono del lápiz para editar una opción de votación.
- Selecciona el icono de la papelera para eliminar una opción de votación.
- Arrastra el control de arrastre para cambiar el orden de las opciones de votación.
- Selecciona **Agregar opción** para agregar una opción de votación cuando la plantilla permita opciones personalizadas.

<!-- translation-section: edit-voting-options -->

### Editar opciones de votación

Selecciona el icono del lápiz junto a una opción de votación para editarla:

- **Nombre de la opción:** Un nombre breve para la opción.
- **Icono:** Un icono para la opción, como un pulgar hacia arriba, un pulgar hacia abajo, Abstención o Bloqueo.
- **Significado:** Una frase que explique qué significa elegir esta opción.
- **Pregunta para el motivo:** Una pregunta que invite a los votantes a explicar lo que han elegido.
- **Requisito de participación en el voto** y **Excluir de los votos emitidos:** Disponibles en las propuestas para establecer umbrales de aprobación o rechazo, o para excluir una opción como **Abstenerse** de los votos emitidos. Consulta [Requisitos de participación en el voto](/en/user_manual/polls/vote_share_requirements/).

![El cuadro de diálogo Editar opción de votación que muestra Nombre de la opción, Icono, Significado y Pregunta para el motivo](proposal_edit_option.png)

<!-- translation-section: opening-time -->

### Duración

De forma predeterminada, la votación se abre inmediatamente cuando inicias la encuesta. Para programarla para más adelante, desmarca **La votación se abre inmediatamente** y elige una fecha y hora de apertura.

La programación te permite dar tiempo a las personas para discutir antes de que se abra la votación, o preparar encuestas y agregar votantes con antelación. Las personas pueden ver una encuesta programada antes de que se abra, pero no pueden votar hasta la hora de apertura. Puedes elegir si se notifica a los votantes cuando se abre la votación en [Gestionar a los votantes](/en/user_manual/polls/manage_voters).

Para abrir una encuesta programada antes de tiempo, selecciona **Editar encuesta**, marca **La votación se abre inmediatamente** y guarda los cambios.

- **Fecha y hora de cierre:** Elige cuándo se cierra la votación. Deja tiempo suficiente para que las personas voten; por ejemplo, programa el cierre antes de una reunión o evita los fines de semana para que los recordatorios lleguen en un momento útil. Puedes cerrar una encuesta antes de tiempo o ampliar el plazo de cierre mientras esté abierta.

<!-- translation-section: who-can-vote -->

### ¿Quién puede votar?

Después de iniciar o programar una encuesta, **Gestionar a los votantes** se abre automáticamente para que puedas emitir votos y, de forma opcional, notificar a los votantes. El campo de destinatarios aparece rellenado con la audiencia de votantes predeterminada de la plantilla: **Todos en el grupo** (o **Todos en el hilo** en un hilo directo), **Delegados**, o vacío para **Solo personas seleccionadas**.

Puedes ajustar quién recibe un voto antes de invitarlos, elegir si los nuevos miembros del grupo o del hilo reciben un voto automáticamente al invitar a tu propio grupo o hilo, y agregar o eliminar votantes más adelante. Consulta [Gestionar a los votantes](/en/user_manual/polls/manage_voters).

<!-- translation-section: more-settings -->

## Más configuraciones

Abre **Más configuraciones** para configurar los recordatorios, la votación anónima, los motivos de los votos, la visibilidad de los resultados, el [quórum](/en/user_manual/polls/quorum/), la [votación ponderada](/en/user_manual/polls/weighted_voting/) y **Mostrar opciones en orden aleatorio** (disponible en las encuestas de Elegir, Puntuar, Repartir y Ordenar para reducir el sesgo causado por el orden).

![El panel Más configuraciones expandido que muestra los recordatorios, la votación anónima, los motivos de los votos, la visibilidad de los resultados, el quórum y la votación ponderada](settings_advanced.png)

<!-- translation-section: reminder -->

### Recordatorio

Envía una notificación de «Cierre próximo» 24 horas antes de que se cierre la encuesta para fomentar la participación o dar a las personas la oportunidad de revisar el voto que han emitido.

Opciones:

- Nadie
- Autor
- Personas sin votar (de forma predeterminada)
- Todos los votantes

En una encuesta anónima que dura al menos 24 horas, Loomio envía automáticamente un recordatorio durante las últimas 24 horas a las personas que pueden votar y aún no lo han hecho. Este recordatorio no se puede cambiar en la configuración de la encuesta.

<!-- translation-section: anonymous-voting -->

### Votación anónima

Cuando está activada, Loomio almacena los votos por separado de las identidades de los votantes. Los resultados permanecen ocultos hasta que se cierra la votación, y los votantes no pueden agregar motivos del voto, revisar el voto que han enviado ni cambiarlo.

Consulta [Votación anónima](/en/user_manual/polls/anonymous_voting) para conocer cómo se separan las identidades de los votos, qué información se conserva y cuáles son los límites de esta protección.

> [!WARNING]
> Una vez que se abre la votación, no puedes activar ni desactivar la votación anónima. No puedes reabrir una encuesta anónima después de que se cierre.

<!-- translation-section: vote-reason -->

### Motivo del voto

Pide a los votantes que expliquen por qué han votado como lo han hecho. Los ajustes disponibles dependen de la plantilla:

- **Opcional:** Los votantes pueden elegir si dan un motivo del voto.
- **Requerido para estar en desacuerdo o bloquear:** Los votantes deben dar un motivo cuando eligen una opción con el icono En desacuerdo o Bloqueo.
- **Requerido para bloquear:** Los votantes deben dar un motivo cuando eligen una opción con el icono Bloqueo.
- **Requerido:** Cada votante debe dar un motivo.
- **Desactivado:** Elimina el campo del motivo del voto.

Los ajustes condicionales dependen del icono de votación, no del nombre de la opción, por lo que siguen aplicándose si cambias el nombre de En desacuerdo a Objeción. La plantilla de Consentimiento usa **Requerido para estar en desacuerdo o bloquear** de forma predeterminada, la plantilla de Consenso usa **Requerido para bloquear** y las demás plantillas usan **Opcional**. El autor de la encuesta puede cambiar este ajuste para una encuesta concreta.

**Limitar el motivo a un máximo de 500 caracteres:** Esta opción está marcada de forma predeterminada para mantener concisos los motivos de los votos. Desmárcala para permitir motivos más largos.

<!-- translation-section: hide-results -->

### Ocultar resultados

Oculta los resultados de la encuesta para que las personas puedan votar sin ver cómo han votado otras:

- **Hasta que se emita un voto:** Las personas pueden ver las opciones elegidas y los motivos de los votos después de emitir un voto propio.
- **Hasta que se cierre la votación:** Los resultados, las respuestas a los votos y las menciones en los motivos de los votos permanecen ocultos hasta que se cierra la encuesta. Puedes ampliar el plazo de cierre mientras la encuesta esté abierta, pero no puedes reabrirla después de que se cierre.

<!-- translation-section: editing-settings-before-voting-opens -->

### Editar la configuración antes de que se abra la votación

Antes de que se abra la votación, cualquier persona con permiso para editar la encuesta puede cambiar los detalles y la configuración, incluidas la votación anónima y la visibilidad de los resultados. Una vez que se abre la votación, la configuración de anonimato queda fija y los resultados ocultos hasta el cierre no se pueden revelar antes de tiempo.

<!-- translation-section: managing-polls -->

## Gestionar encuestas

Abre el menú de tres puntos en la parte inferior derecha de la encuesta.

![Una tarjeta de encuesta con su menú de gestión de tres puntos abierto](proposal_edit.png)

<!-- translation-section: edit-poll -->

### Editar encuesta

Selecciona **Editar encuesta** para cambiar el contenido o la configuración de la encuesta.

<!-- translation-section: save-as-template -->

### Guardar como plantilla

Selecciona **Guardar como plantilla** para reutilizar el contenido, las opciones de voto, las explicaciones y la configuración de la encuesta. Revisa el formulario con los campos ya rellenados, dale un nombre y un subtítulo a la plantilla y selecciona **Guardar plantilla**. Las personas del grupo podrán elegirla al iniciar una nueva encuesta.

Los admins del grupo pueden guardar plantillas. Los miembros también pueden guardarlas cuando **Los miembros pueden crear plantillas** está activado en los permisos del grupo. Consulta [Plantillas de encuestas](/en/user_manual/polls/poll_templates) para obtener más detalles.

<!-- translation-section: notification-history -->

### Historial de notificaciones

El **Historial de notificaciones** muestra quién recibió una notificación y si cada notificación se ha leído.

![La ventana modal del Historial de notificaciones que muestra quién recibió una notificación sobre una encuesta y si cada notificación se ha leído](proposal_notification_history.png)

<!-- translation-section: export-poll -->

### Exportar encuesta

Selecciona **Exportar** para descargar el estado y los resultados de la encuesta en un archivo de hoja de cálculo (.csv) para analizarlos o archivarlos.

<!-- translation-section: print -->

### Imprimir

Abre el menú de tres puntos del hilo y selecciona **Imprimir** para abrir una vista HTML imprimible de la discusión y sus encuestas. Puedes imprimirla o guardarla como PDF para publicarla o archivarla.

![Un informe HTML imprimible de una discusión y los resultados de su encuesta](proposal_print.png#width-80)

<!-- translation-section: delete -->

### Eliminar

Selecciona **Eliminar** y confirma para eliminar permanentemente la encuesta. Las encuestas eliminadas no se pueden restaurar. Queda un marcador de **Elemento eliminado** en el hilo.

<!-- translation-section: save-bookmark -->

### Guardar marcador

Selecciona **Guardar marcador** para añadir la encuesta a tus marcadores y acceder a ella rápidamente más adelante.
