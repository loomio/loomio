---
title: Integrantes
source_revision: d5292319e5aec268f9803c3573f75f68c894a0f5
source_file: docs/help/en/user_manual/groups/member_management/index.md
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-18'
sections:
  introduction: c3332a7f31fd933f
  removing-members: 94afe17a706cb773
  leaving-group: c4c0a65af228ad0b
  set-title: b860d251a5d7e6e8
  member-email-addresses: 0e800419a7bdacc6
  send-invitations-via-email: 904c499356067344
  invite-many-at-once: b16b041c438139ef
  invite-people-to-subgroups: 6c2ac41cc7ac721d
  share-a-link-to-your-group: 3206f1085da2d300
  request-to-join-group: f168a33680677781
  review-membership-requests: adb2b38a2093dabe
  managing-invitations: b169967a7433ee8c
  invitation-notification-history: edfe660cfce18887
  re-send-invitations: eeaab3068492c3d1
  cancelling-invitations: 90a59e1905eafbf6
generated:
  introduction: 353bd8af12c6c534
  removing-members: 4165976220cd0b42
  leaving-group: e8e6f4edb79ba95e
  set-title: 664bb4243eff054d
  member-email-addresses: 5071f8a179794ef8
  send-invitations-via-email: 5a7930e70c40fcad
  invite-many-at-once: 8ae3a39afcf2dfc8
  invite-people-to-subgroups: e8fa784c1e2a3e71
  share-a-link-to-your-group: 9c3915e8a36a3b90
  request-to-join-group: 692ec0e354846ef6
  review-membership-requests: 2d3189dfd11d72ea
  managing-invitations: '084dc177f4090712'
  invitation-notification-history: bf5b7828d4afcbf4
  re-send-invitations: da97e05d28c4369c
  cancelling-invitations: bad179f4860cb8c3
title_source: 1044a4c056d0d685
title_generated: 8f3231f2c4bec749
needs_review:
  review-membership-requests: check the interface label "**Aprobar **" for "**Approve**"
  leaving-group: check the interface label "**Configuración **" for "**Settings**"
---

<!-- translation-section: introduction -->

# Integrantes

En la pestaña **Integrantes** de la página de tu grupo puedes ver y buscar en el directorio de miembros, invitar a nuevas personas, revisar solicitudes de ingreso y gestionar la membresía.

- **[Roles y permisos](/en/user_manual/groups/settings/permissions):** Asigna **Admin**, **Moderador** o **Miembro** desde el menú de acciones de una persona y compara lo que puede hacer cada rol.
- **[Votantes delegados](/en/user_manual/groups/delegated_voters):** Marca a los miembros como delegados para poder invitarlos como público votante.
- **[Votación ponderada](/en/user_manual/polls/weighted_voting):** Usa **Editar ponderaciones de voto** para establecer el peso del voto predeterminado de los miembros.

![Menú de acciones de un miembro en la página de integrantes de All Hands Sailing Club](member_management.png)

<!-- translation-section: send-invitations-via-email -->

## Enviar invitaciones por correo electrónico

Selecciona **Invitar** en la pestaña **Integrantes** (o en la tarjeta **Integrantes** de la página del grupo) para enviar un correo electrónico con un enlace de invitación de un solo uso. El destinatario puede unirse con una cuenta de Loomio existente o crear una nueva.

![Formulario de invitación por correo electrónico con direcciones de destinatarios, casillas de subgrupos y mensaje de invitación](group_invite_email.png)

<!-- translation-section: invite-many-at-once -->

### Invitar a muchas personas a la vez

Puedes invitar hasta 100 personas a la vez introduciendo o pegando direcciones de correo electrónico separadas por comas o espacios.

Al invitar personas a un grupo dentro de una organización, también puedes seleccionar el grupo principal o subgrupos relacionados a los que perteneces. Expande un grupo seleccionado para ver las personas individuales y quitar a cualquiera que no quieras invitar. Las personas que ya son miembros se excluyen automáticamente.

>[!Tip]
>Puedes copiar una columna de direcciones de correo electrónico desde Google Sheets o Microsoft Excel y pegarla directamente en el campo de invitación.

Cuando seleccionas **Invitar**, Loomio envía a cada dirección un enlace de invitación único de un solo uso en tu idioma actual.

<!-- translation-section: invite-people-to-subgroups -->

### Invitar personas a subgrupos

Al invitar personas a un grupo principal, puedes añadirlas a uno o más subgrupos al mismo tiempo. Marca los subgrupos a los que quieres que se unan cuando acepten la invitación.

<!-- translation-section: share-a-link-to-your-group -->

## Compartir un enlace a tu grupo

Selecciona **Compartir** para generar un enlace de invitación reutilizable para un boletín, canal de chat, correo electrónico o sitio web. Activa **Incluir mensaje de presentación** para copiar un mensaje breve junto con el enlace.

![Ventana modal de enlace de invitación compartible con enlace reutilizable y botón de copiar](group_invite_sharable_link.png)

Para evitar que la gente se una con un enlace existente, selecciona **Restablecer el enlace**. Esto invalida el enlace anterior y crea uno nuevo.

<!-- translation-section: request-to-join-group -->

## Solicitar unirse al grupo

Las personas pueden solicitar unirse a un grupo abierto o a un grupo cerrado desde la URL del grupo, como `https://www.loomio.com/group-name`. Quienes visiten la página verán los detalles públicos del grupo y seleccionarán **Unirse al grupo** para responder a la pregunta de ingreso y enviar su solicitud.

La pregunta de ingreso permite a quienes solicitan unirse presentarse y explicar por qué quieren formar parte del grupo.

![Formulario de solicitud de ingreso con una persona presentándose ante All Hands Sailing Club](group_request_to_join.png)

En [Privacidad del grupo](/en/user_manual/groups/settings/privacy#how-people-join), elige **Solicitar unirse** para requerir la revisión de las solicitudes de ingreso. También puedes personalizar la pregunta de ingreso en la configuración del grupo.

<!-- translation-section: review-membership-requests -->

### Revisar solicitudes de ingreso

Los admins del grupo y los miembros con permiso para añadir miembros pueden revisar las solicitudes en **Solicitudes de ingreso** dentro de la pestaña **Integrantes**.

![Panel de solicitudes de ingreso destacando las acciones Aprobar y Rechazar](group_review_request_to_join.png)

Para cada solicitud, puedes:

- **Aprobar** para añadir a la persona solicitante como miembro y notificarle.
- **Ignorar** para cerrar la solicitud sin notificar a la persona solicitante ni permitir otra solicitud.
- **Rechazar** para enviar una explicación por correo electrónico y notificación; la persona solicitante podrá enviar una nueva solicitud más adelante.

<!-- translation-section: managing-invitations -->

## Gestionar invitaciones

Abre el menú de filtros en la pestaña **Integrantes** y selecciona **Invitaciones** para ver las invitaciones pendientes. Usa el menú de acciones junto a una invitación para gestionarla.

![Menú de acciones de una invitación pendiente que muestra las opciones de historial de entrega, reenviar y cancelar](group_invite_actions.png)

También puedes hacer admin del grupo a una persona invitada o establecer su título (por ejemplo, "Oficial de regata") antes de que acepte.

<!-- translation-section: invitation-notification-history -->

### Historial de entrega de invitaciones

Si alguien no recibe su correo electrónico de invitación, un admin del grupo puede comprobar el estado de entrega. Abre el menú de acciones junto a su nombre en la pestaña **Integrantes** y selecciona **Historial de entrega de invitaciones** para ver cuándo se enviaron las invitaciones y cualquier problema de entrega registrado.

<!-- translation-section: re-send-invitations -->

### Reenviar invitaciones

Si alguien perdió o no vio su correo electrónico de invitación, abre el menú de acciones junto a su nombre en la pestaña **Integrantes** y selecciona **Reenviar la invitación**.

<!-- translation-section: cancelling-invitations -->

### Cancelar invitaciones

Si introdujiste una dirección de correo electrónico incorrecta o ya no quieres invitar a alguien, abre el menú de acciones junto a su invitación en la pestaña **Integrantes** y selecciona **Cancelar la invitación**.

<!-- translation-section: set-title -->

## Añadir título

El título de un miembro indica su función en el grupo o la organización a la que representa. Tú o un admin del grupo podéis añadir o cambiar tu título seleccionando **Añadir título del grupo** en el menú de acciones junto a tu nombre en la pestaña **Integrantes**.

![Ventana modal de añadir título que muestra el título de rol de un miembro en All Hands Sailing Club](member_set_title_modal.png)

Puedes tener títulos diferentes en distintos subgrupos.

<!-- translation-section: member-email-addresses -->

## Direcciones de correo electrónico de los miembros

Solo los admins del grupo pueden ver las direcciones de correo electrónico de los miembros.

Para revisar todas las direcciones de correo electrónico de los miembros del grupo y de sus subgrupos, [exporta los datos del grupo](/en/user_manual/groups/data_export) como archivo CSV y ábrelo en Microsoft Excel o Google Sheets.

También puedes buscar miembros por su dirección de correo electrónico en la pestaña **Integrantes** para encontrar y gestionar a una persona concreta.

<!-- translation-section: removing-members -->

## Eliminar miembros

Los admins del grupo pueden eliminar a cualquier persona del grupo. Los moderadores que tienen permiso para invitar miembros y aprobar solicitudes de ingreso también pueden eliminar a miembros regulares y cancelar invitaciones pendientes, pero solo los admins del grupo pueden eliminar a otros admins del grupo o a moderadores.

Para eliminar a alguien, abre el menú de acciones junto a su nombre y selecciona **Eliminar del grupo**.

Cuando se elimina a una persona de un grupo:

- La persona pierde el acceso al grupo y a sus subgrupos, y deja de recibir notificaciones del grupo.
- Sus comentarios y votos existentes se conservan.
- Las encuestas privadas desaparecen de su panel y de su lista de votaciones. Las encuestas públicas siguen siendo accesibles para su lectura, pero la persona no puede votar a menos que vuelva a recibir una invitación. Salir del grupo mientras una encuesta está cerrada no conserva el derecho a votar si se reabre.

Puedes volver a añadir a los miembros eliminados más adelante. Al volver a unirse, recuperan el acceso y sus votos existentes en las encuestas activas.

<!-- translation-section: leaving-group -->

## Salir del grupo

Para salir de un grupo, abre **Configuración** en la página del grupo y selecciona **Salir del grupo**.

Salir del grupo tiene el mismo efecto sobre el acceso al grupo y a sus subgrupos que la eliminación por parte de un admin del grupo.
