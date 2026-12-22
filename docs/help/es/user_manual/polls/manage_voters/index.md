---
title: Gestionar a los votantes
source_revision: 1a05b2922c155f10c3a3c2750afd7a24649fbb1a
source_file: docs/help/en/user_manual/polls/manage_voters/index.md
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-21'
sections:
  introduction: f7d810a69d1f052c
  invite-people-to-vote-in-a-poll: c559307ed1c2b261
  invite-guests-or-experts: f494b173ae42aad1
  remove-people-from-the-poll: d38ccacc0fb87c04
  remind-people-to-vote: 29d631b9a1237703
  view-notification-history: 60811e3a8660b052
  choose-an-audience: 85a3ee35d89be524
  check-your-recipients: 56d5d0f926eaec03
  new-members-setting: 26e335af35ddf358
  manage-voters-after-saving: 13bc32feee4ee9a8
  adding-voters-before-vs-after-opening: 3d0ee99cd271ccae
  remind: 2bec876826565be6
generated:
  introduction: 037d14b74c3eb6a0
  invite-people-to-vote-in-a-poll: 3ea328ab8d1bbf72
  invite-guests-or-experts: d7d3c0659e105915
  remove-people-from-the-poll: 74bfc88a4897a81b
  remind-people-to-vote: 8ed1085cdfbaf391
  view-notification-history: 211ac6682be041b9
  choose-an-audience: 94d899dd0ce61ca7
  check-your-recipients: 4898fcd3541f79c5
  new-members-setting: bdf6f854e042dfd0
  manage-voters-after-saving: 93a357a87a82a99d
  adding-voters-before-vs-after-opening: 3c48a41140dfc1a2
  remind: 8c761df9131d9199
title_source: 10858faa0464257e
title_generated: e9c1bdb2e9300008
---

<!-- translation-section: introduction -->

# Gestionar a los votantes

Elige quién puede votar en el paso 2 (**Votantes**) al crear una propuesta o encuesta, y vuelve a abrir **Gestionar a los votantes** en la encuesta en cualquier momento después para revisar los votantes, añadir o eliminar personas, o ajustar los pesos del voto.

<!-- translation-section: invite-people-to-vote-in-a-poll -->

<a id="invite-people-to-vote"></a>
<a id="invite-people-to-vote-in-a-poll"></a>
<a id="add-voters-to-the-poll"></a>

## Elige los votantes

Al crear una encuesta, el paso 2 (**Votantes**) empieza prellenado con la audiencia de votantes predeterminada de la plantilla: tu grupo (o hilo), sus [delegados](/en/user_manual/groups/delegated_voters), o vacío para que puedas elegir personas específicas. No se guarda ni se envía nada hasta el paso 3 (**Apertura y cierre**).

<!-- translation-section: choose-an-audience -->

### Elige a quién incluir

Selecciona el campo vacío **Buscar o invitar a los votantes** para ver sugerencias. Aparecen en este orden:

- tu grupo
- **Delegados de** tu grupo, si tu grupo tiene [votantes delegados](/en/user_manual/groups/delegated_voters)
- salas de chat conectadas, como Slack o Microsoft Teams
- subgrupos y el grupo principal
- miembros individuales

En un [hilo directo](/en/user_manual/discussions/direct_discussions), la lista ofrece **Todos en el hilo** en lugar de un grupo.

![La ventana Gestionar a los votantes con sugerencias del grupo, sus delegados, una sala de chat y un subgrupo](proposal_invite.png)

<a id="invite-a-subgroup-to-vote"></a>

Selecciona un conjunto de destinatarios para incluir a esas personas juntas. Por ejemplo, al seleccionar **All Hands Sailing Club**, se incluyen todas las personas de ese grupo. También puedes seleccionar una sala de chat conectada para publicar allí la invitación; publicar en una sala de chat no añade a sus miembros como votantes.

<!-- translation-section: check-your-recipients -->

### Comprueba quién está incluido

Después de seleccionar un conjunto de destinatarios, el campo muestra su nombre y cuántas personas se incluirán. Comprueba esta cifra antes de continuar.

Selecciona el nombre del conjunto de destinatarios para desplegar la lista de personas. Después puedes seleccionar **×** junto a una persona para excluirla de esta encuesta. Esto no la elimina del grupo.

![Los destinatarios del grupo desplegados como una lista de personas con sus nombres, cada una con un control para quitarla](proposal_invite_expand.png)

<!-- translation-section: invite-guests-or-experts -->

<a id="invite-guests-or-experts"></a>

### Añade personas por nombre o correo electrónico

También puedes escribir el nombre de una persona y seleccionarla entre las sugerencias, o introducir una dirección de correo electrónico para invitar a alguien nuevo. Puedes añadir a varias personas a la vez.

![Una invitación dirigida a un miembro del grupo y a una persona invitada por correo electrónico, con un mensaje listo para enviar](proposal_invite_guest.png)

Las personas invitadas reciben acceso a esta encuesta. Si la encuesta está dentro de un hilo, también pueden leer ese hilo y sus comentarios. La invitación no les permite comentar en el hilo, votar en otras encuestas del hilo ni ver otros hilos del grupo.

<!-- translation-section: new-members-setting -->

### Votos automáticos para nuevos miembros

Cuando se selecciona el propio grupo de tu encuesta (o el hilo, en un hilo directo), **Dar votos también a quienes se unan a este grupo después** (o **a este hilo después**) está marcada de forma predeterminada para que los futuros miembros reciban un voto automáticamente. Desmárcala cuando quieras un censo de votantes fijo, por ejemplo, para una elección con fecha límite. Al invitar a delegados o a personas individuales, los nuevos miembros del grupo no reciben un voto automáticamente.

Al crear una encuesta, selecciona **Siguiente: Apertura y cierre** para abrir la votación ahora, programar una hora de apertura o elegir **Guardar como borrador (abrir después)** (por ejemplo, si quieres ajustar [pesos del voto](/en/user_manual/polls/weighted_voting) personalizados antes de que se abra la votación). Consulta [Paso 3: Apertura y cierre](../settings/#open-and-close).

<!-- translation-section: manage-voters-after-saving -->

<a id="engage-people-while-a-poll-is-running"></a>

## Gestiona los votantes en una encuesta guardada

Selecciona **Gestionar a los votantes** en cualquier encuesta en borrador, programada o abierta para ver la lista actual de votantes, añadir o eliminar votantes, o ajustar los pesos del voto. Los votantes existentes aparecen con las personas añadidas más recientemente primero; escribe un nombre en **Buscar o invitar a los votantes** para filtrar la lista, o usa los controles de página para recorrer listas más largas.

<!-- translation-section: adding-voters-before-vs-after-opening -->

### Añadir votantes antes y mientras la votación está abierta

- **Antes de que se abra la votación (en borrador o programada):** Añadir personas en **Gestionar a los votantes** las añade en silencio sin enviar notificaciones (**Agregar votantes**). Cuando quieras notificar a los votantes e iniciar la votación, usa **Abrir votación** o **Apertura y cierre** en la encuesta.
- **Mientras la votación está abierta:** Selecciona personas o conjuntos de destinatarios, añade un mensaje opcional explicando qué están decidiendo y selecciona **Invitar**. Deja marcada **Enviar notificaciones** para notificar a las personas que estás invitando, o desmárcala para añadirlas sin notificación.

Cuando la votación automática para nuevos miembros está activada, los admins del hilo también pueden desactivarla en **Gestionar a los votantes**.

<!-- translation-section: remove-people-from-the-poll -->

### Elimina votantes y edita los pesos del voto

Selecciona el botón de la papelera junto a una persona y confirma **Eliminar votante** para quitarle el derecho a votar en esta encuesta. Por ejemplo, alguien que prepara una votación de una junta puede eliminarse a sí mismo si no tiene derecho a votar.

![La ventana Gestionar a los votantes con los votantes existentes y el botón de la papelera de un votante resaltado](proposal_invite_remove.png)

No se pueden eliminar votantes de una encuesta anónima después de que se abra la votación.

En las encuestas con [votación ponderada](/en/user_manual/polls/weighted_voting), los admins del hilo pueden seleccionar el peso junto al nombre de cualquier votante para editarlo, o seleccionar **Establecer todos los pesos de voto** para restablecer el peso de todos. En las encuestas ponderadas anónimas, los pesos del voto solo se pueden editar antes de que se abra la votación.

<!-- translation-section: remind-people-to-vote -->

## Envía recordatorios y consulta el historial

<!-- translation-section: remind -->

### Recuerda a las personas que voten

Selecciona **Recordar** en una encuesta abierta, elige los destinatarios (como **Personas sin votar**), añade un mensaje y selecciona **Recordar** para enviarlo.

Para recordar a los votantes en varias encuestas abiertas a la vez, abre la pestaña **Sondeos**, selecciona los iconos de las encuestas que quieras incluir y elige **Recordar**. Puedes enviar un recordatorio a las personas sin votar o a todas las personas invitadas a votar; si alguna encuesta seleccionada es anónima, los recordatorios solo se pueden enviar a todas las personas invitadas a votar.

![Un recordatorio dirigido a personas sin votar, con un mensaje sobre el plazo para tomar la decisión](proposal_remind.png)

<!-- translation-section: view-notification-history -->

### Consulta el historial de notificaciones

Abre el menú de tres puntos (**⋯**) de la encuesta y selecciona **Historial de notificaciones** para ver quién recibió una invitación, cuándo se envió cada invitación y si se leyó, cuando esa información esté disponible.

![Historial de notificaciones que muestra los destinatarios de una invitación a una encuesta](../settings/proposal_notification_history.png)

<a id="close-early"></a>
<a id="reopen"></a>

Para abrir, reprogramar, cerrar anticipadamente o reabrir una encuesta, consulta [Gestionar una encuesta](../settings/#open-reschedule-close-or-reopen).
