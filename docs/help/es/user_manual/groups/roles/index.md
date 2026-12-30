---
sections:
  introduction: b6d629c0efab9558
  group-admin: 0b970a093d95bb70
  moderator: a09bae09a70e439a
  member: 174ae139773e17fb
  thread-admin: 42e588cfeaf9772b
  guest: b8651460ac9a5dc3
  comparing-roles: 39d7af57bcb956a7
  changing-roles: 312b5c692e5bf121
generated:
  introduction: bbae82e08560a8e9
  group-admin: a012b9ab2760c402
  moderator: dde65184a32e4d36
  member: 1c8f96c6934f3ef6
  thread-admin: 29a9fd7d6b561787
  guest: '063913991b25d0f7'
  comparing-roles: d75cd8c98b709bff
  changing-roles: 8f7a366797743bc2
title: Roles
title_source: c25337055464f8d3
title_generated: c25337055464f8d3
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-30'
source_revision: 5afc0e1e6af2d772c11f3fd94efc0a183d7c61af
source_file: docs/help/en/user_manual/groups/roles/index.md
---

<!-- translation-section: introduction -->

# Roles del grupo

Los grupos tienen tres roles de membresía: **admin del grupo**, **moderador** y **miembro**. Las discusiones y encuestas individuales también pueden incluir **admins del hilo** (que gestionan un único hilo) e **invitados** (personas que no son miembros y han sido invitadas a un hilo o una encuesta específicos). Los roles te permiten compartir responsabilidades de facilitación y moderación sin dar a todo el mundo control administrativo completo sobre el grupo.

Usa [Permisos del grupo](/en/user_manual/groups/settings/permissions) junto con los roles para configurar qué pueden hacer los miembros habituales y si los moderadores pueden gestionar la membresía.

<!-- translation-section: group-admin -->

## Admin del grupo

Los admins del grupo tienen control total sobre el grupo: perfil, privacidad, permisos, funciones, suscripciones, roles, eliminación de miembros, direcciones de correo electrónico del directorio de miembros, pesos del voto, votantes delegados, subgrupos, integraciones de chat, exportación de datos y eliminación del grupo. Los admins del grupo principal también gestionan las etiquetas de categoría de la organización.

Los admins del grupo también tienen todas las capacidades de moderador y de admin del hilo en cada hilo y encuesta del grupo. Recomendamos tener al menos dos admins del grupo para que siempre haya alguien que pueda gestionarlo.

<!-- translation-section: moderator -->

## Moderador

Los moderadores se encargan de la facilitación y la moderación diarias en todo el grupo. Tienen acceso de **admin del hilo** en cada hilo y encuesta del grupo, y siempre pueden iniciar discusiones y encuestas, notificar a todo el grupo, invitar a invitados (cuando el plan del grupo admite invitados), crear etiquetas al etiquetar elementos y crear, editar, ocultar o eliminar plantillas personalizadas de discusión y encuesta, incluso cuando esos permisos están desactivados para los miembros.

Los moderadores no pueden editar la configuración del grupo, la privacidad, los permisos, los roles, las suscripciones, los votantes delegados, los pesos del voto ni las integraciones de chat; ver las direcciones de correo electrónico de los miembros; reenviar invitaciones pendientes; exportar ni eliminar el grupo; reordenar plantillas ni ocultar las plantillas de encuesta predeterminadas integradas; ni renombrar, cambiar de color, combinar o eliminar etiquetas de categoría. Tampoco pueden crear subgrupos a menos que esté activada la opción [Los miembros pueden crear subgrupos](/en/user_manual/groups/settings/permissions#members-can-create-subgroups), y los moderadores del grupo principal no tienen acceso elevado en los subgrupos.

Los moderadores pueden descartar, restaurar o eliminar permanentemente cualquier comentario en un hilo desbloqueado. Solo pueden editar el comentario de otra persona cuando está activada la opción [Los admins pueden editar los comentarios de los miembros](/en/user_manual/groups/settings/permissions#admins-can-edit-members-comments).

En [Quién puede invitar a miembros y aprobar solicitudes](/en/user_manual/groups/settings/permissions#who-can-invite-members-and-approve-requests), los admins del grupo también pueden permitir que los moderadores inviten a personas, revisen solicitudes de ingreso, eliminen a miembros habituales y cancelen invitaciones pendientes. Solo los admins del grupo pueden eliminar a admins del grupo o a otros moderadores.

<!-- translation-section: member -->

## Miembro

Los miembros leen, comentan y votan en los hilos y encuestas del grupo. Usa [Permisos del grupo](/en/user_manual/groups/settings/permissions) para controlar qué pueden crear o gestionar los miembros, como iniciar discusiones, iniciar encuestas, notificar a todo el grupo, invitar a invitados o crear etiquetas y plantillas.

<!-- translation-section: thread-admin -->

## Admin del hilo

Un **admin del hilo** gestiona una única discusión o encuesta sin tener un rol a nivel de todo el grupo. Al iniciar un hilo te conviertes en admin del hilo en ese hilo, y los admins del grupo, los moderadores o los admins del hilo existentes pueden ascender a otros participantes a admin del hilo desde la lista de miembros del hilo.

Los admins del hilo pueden cambiar la configuración del hilo, fijar, mover, bloquear, desbloquear o eliminar ese hilo, mover elementos entre los hilos que administran, eliminar invitados, gestionar encuestas en el hilo y descartar, restaurar o eliminar permanentemente comentarios en él (y editar comentarios de otras personas cuando está activada la opción [Los admins pueden editar los comentarios de los miembros](/en/user_manual/groups/settings/permissions#admins-can-edit-members-comments)).

Si solo quieres que alguien facilite una discusión o encuesta específica en lugar de todo el grupo, hazlo admin del hilo en ese hilo en vez de moderador.

<!-- translation-section: guest -->

## Invitado

Un **invitado** es una persona ajena al grupo que es invitada a una discusión o encuesta específica, o que inicia una discusión cuando está activada la opción [Las personas que no son miembros pueden iniciar discusiones](/en/user_manual/groups/settings/permissions#non-members-can-start-discussions). Invitar a invitados a un hilo o encuesta del grupo requiere un plan que admita el acceso de invitados y depende de [Los miembros pueden invitar a invitados](/en/user_manual/groups/settings/permissions#members-can-invite-guests).

Los invitados pueden leer el hilo (incluidos los comentarios anteriores), publicar comentarios y respuestas, y votar en las encuestas a las que han sido invitados (incluidas las encuestas abiertas configuradas para emitir votos a los nuevos miembros del hilo). Su capacidad para editar o eliminar permanentemente sus propios comentarios sigue los permisos de comentarios del grupo.

Los invitados no se convierten en miembros del grupo, no pueden ver otros hilos privados ni el directorio de miembros del grupo, y no pueden invitar a personas, notificar a todo el grupo, crear etiquetas ni iniciar encuestas (a menos que se les haga admin del hilo en ese hilo). Los admins del grupo, los moderadores y los admins del hilo pueden eliminar a un invitado de un hilo en cualquier momento. Consulta [Invitar a personas a una discusión](/en/user_manual/discussions/inviting_people#what-guests-can-do).

<!-- translation-section: comparing-roles -->

## Comparación de roles

| Capacidad | Admin del grupo | Moderador | Miembro | Invitado |
| --- | --- | --- | --- | --- |
| Editar la configuración del grupo, roles, facturación, pesos del voto, delegados, integraciones de chat o exportar y eliminar el grupo | Siempre | No | No | No |
| Renombrar, cambiar de color, combinar o eliminar etiquetas de categoría | Admin del grupo principal | No | No | No |
| Crear subgrupos | Siempre | Configurable en [Permisos del grupo](/en/user_manual/groups/settings/permissions#members-can-create-subgroups) | Configurable en [Permisos del grupo](/en/user_manual/groups/settings/permissions#members-can-create-subgroups) | No |
| Eliminar admins del grupo o moderadores | Siempre | No | No | No |
| Eliminar miembros habituales y cancelar invitaciones pendientes | Siempre | Cuando tiene permiso para invitar a miembros | Solo sus propias invitaciones pendientes | No |
| Invitar a miembros y revisar solicitudes de ingreso | Siempre | Configurable en [Permisos del grupo](/en/user_manual/groups/settings/permissions#who-can-invite-members-and-approve-requests) | Configurable en [Permisos del grupo](/en/user_manual/groups/settings/permissions#who-can-invite-members-and-approve-requests) | No |
| Fijar, mover, bloquear o eliminar hilos, gestionar encuestas y descartar o eliminar comentarios | Siempre | Siempre | Solo admins del hilo (incluidos los hilos que inicias) | Solo admins del hilo |
| Editar los comentarios de otra persona | Cuando [Los admins pueden editar los comentarios de los miembros](/en/user_manual/groups/settings/permissions#admins-can-edit-members-comments) está activado | Cuando [Los admins pueden editar los comentarios de los miembros](/en/user_manual/groups/settings/permissions#admins-can-edit-members-comments) está activado | Solo admins del hilo, cuando la opción está activada | Solo admins del hilo, cuando la opción está activada |
| Iniciar hilos y encuestas, notificar a todo el grupo, invitar a invitados, crear etiquetas y plantillas personalizadas | Siempre | Siempre | Configurable en [Permisos del grupo](/en/user_manual/groups/settings/permissions) | No (excepto encuestas si es admin del hilo) |
| Leer, comentar y votar | Todos los hilos y encuestas del grupo | Todos los hilos y encuestas del grupo | Todos los hilos y encuestas del grupo | Solo los hilos y encuestas a los que ha sido invitado |

<!-- translation-section: changing-roles -->

## Cambiar el rol de un miembro

Para cambiar el rol de alguien, abre la pestaña **Integrantes** en la página del grupo, selecciona **Acciones** (o haz clic en los avatares de los miembros), elige uno o más miembros y selecciona **Rol → Admin**, **Moderador** o **Miembro**. Un grupo debe mantener al menos un admin del grupo.

Los admins del grupo y los moderadores también pueden seleccionarse a sí mismos y abrir **Rol** para pasar a un rol inferior. En un subgrupo no secreto, un admin del grupo principal que se une al subgrupo puede seleccionarse a sí mismo y elegir **Rol → Admin** para convertirse en admin del subgrupo.
