---
title: Permisos
source_revision: e644eea096d1edab6d0ad75029c649f2f098772c
source_file: docs/help/en/user_manual/groups/settings/permissions.md
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-30'
sections:
  introduction: a826c12fd0d4284a
  who-can-invite-members-and-approve-requests: 2df007227ac7685d
  members-can-invite-guests: a064bf66b26ea1ec
  members-can-notify-everyone-in-the-group: c18e3e53e2919589
  members-can-create-subgroups: 00b7d8553ef25b34
  members-can-start-new-discussions: dad4a05b48ba5a51
  non-members-can-start-discussions: 7bbef13f5220e866
  members-can-manage-discussions-and-comments: aa167ad7c75f11b8
  members-can-create-tags: 2a01490a6f01139b
  members-can-edit-their-own-comments: '1707441813826452'
  members-can-delete-their-own-comments: 15a15ebcf8ad0745
  members-can-start-polls: b482945ad12f9ffb
  members-can-create-templates: de15c1f17c2d773f
  admins-can-edit-members-comments: 32b95a3a358558a2
  parent-group-members-can-see-private-threads: '028f2b471f23fd71'
generated:
  introduction: 9792e936e2de2036
  who-can-invite-members-and-approve-requests: 62262614f601db9d
  members-can-invite-guests: ec72c7832078b81d
  members-can-notify-everyone-in-the-group: ab56230bb813e79d
  members-can-create-subgroups: c1d0de74a5b796b2
  members-can-start-new-discussions: ce73762d67b84e4e
  non-members-can-start-discussions: f3fe80eda0a697b1
  members-can-manage-discussions-and-comments: 5dbaaded05c21348
  members-can-create-tags: d6847d63d5832d28
  members-can-edit-their-own-comments: 80ae9a4d70d59601
  members-can-delete-their-own-comments: 9e50821cf22c8f27
  members-can-start-polls: 110afcf53e8d4c91
  members-can-create-templates: 356f75d8c60fd28a
  admins-can-edit-members-comments: 3a0383bd667dd18e
  parent-group-members-can-see-private-threads: 0ca405ecbd6a5c75
title_source: abccc78cc93c0793
title_generated: e8d94ecbab5499b1
needs_review:
  introduction: check the interface label "**Configuración **" for "**Settings**"
---

<!-- translation-section: introduction -->

# Permisos del grupo

Los permisos del grupo controlan quién puede invitar miembros, qué pueden crear o gestionar los miembros y (en grupos que no son secretos) si quienes no son miembros pueden iniciar discusiones. En la página del grupo, abre **Configuración** y elige **Permisos**.

![Configuración de permisos del grupo](group_group_settings_permissions.png)

Los admins del grupo siempre conservan el acceso completo de gestión, y los moderadores siempre conservan el acceso de facilitación y moderación de hilos. Consulta [Roles del grupo](/en/user_manual/groups/roles) para comparar los roles de **admin del grupo**, **moderador**, **miembro**, **admin del hilo** e **invitado**.

<!-- translation-section: who-can-invite-members-and-approve-requests -->

## Quién puede invitar miembros y aprobar solicitudes

Controla quién puede invitar a nuevas personas a unirse al grupo, compartir o restablecer el enlace reutilizable de invitación del grupo, y aprobar, rechazar o ignorar solicitudes de ingreso:

- **Solo admins del grupo:** Solo los admins del grupo pueden invitar miembros y revisar solicitudes de ingreso.
- **Moderadores y admins del grupo:** Los moderadores también pueden invitar miembros, revisar solicitudes de ingreso, eliminar miembros regulares y cancelar cualquier invitación pendiente. Solo los admins del grupo pueden eliminar a otros admins del grupo o moderadores, reenviar invitaciones pendientes o ver el historial de entrega de invitaciones.
- **Todos los miembros:** Cualquier miembro puede invitar a nuevas personas, revisar solicitudes de ingreso y cancelar las invitaciones pendientes que haya enviado. Los moderadores también pueden eliminar miembros regulares y cancelar cualquier invitación pendiente.

Consulta [Miembros](/en/user_manual/groups/member_management) para conocer los flujos de trabajo de invitaciones y solicitudes de ingreso.

<!-- translation-section: members-can-invite-guests -->

## Los miembros pueden invitar invitados

Permite a los miembros invitar a personas ajenas al grupo como invitados a discusiones o encuestas específicas cuando el plan del grupo admite el acceso de invitados. Los invitados solo pueden participar en los hilos o encuestas a los que son invitados y no pueden ver otras discusiones privadas del grupo.

Los admins del grupo y los moderadores siempre pueden invitar invitados cuando el plan lo admite. Consulta [Invitado](/en/user_manual/groups/roles#guest) e [Invitar personas a una discusión](/en/user_manual/discussions/inviting_people#what-guests-can-do).

<!-- translation-section: members-can-notify-everyone-in-the-group -->

## Los miembros pueden notificar a todos en el grupo

Permite a los miembros notificar a todos en el grupo al iniciar o editar una discusión, al usar **Invitar personas** en un hilo o al mencionar al grupo con `@mentioning` en un comentario. Los admins del grupo y los moderadores siempre pueden notificar al grupo.

Esta configuración no se aplica a las encuestas: cualquier persona que pueda iniciar una encuesta puede invitar y notificar a los votantes en esa encuesta.

<!-- translation-section: members-can-create-subgroups -->

## Los miembros pueden crear subgrupos

Disponible solo en grupos principales. Permite a los miembros y moderadores crear nuevos subgrupos dentro del grupo principal y convertirse en admins del grupo de los subgrupos que creen. Cuando está desactivado, solo los admins del grupo principal pueden crear subgrupos. Consulta [Subgrupos](/en/user_manual/groups/subgroups).

<!-- translation-section: members-can-start-new-discussions -->

## Los miembros pueden iniciar nuevas discusiones

Permite a los miembros iniciar nuevas discusiones en el grupo y mover hilos al grupo desde otro lugar. Cuando está desactivado, solo los admins del grupo y los moderadores pueden iniciar nuevas discusiones, mientras que los miembros aún pueden leer, comentar y votar en los hilos existentes.

<!-- translation-section: non-members-can-start-discussions -->

## Las personas que no son miembros pueden iniciar discusiones

Disponible solo en grupos abiertos y cerrados (no disponible para grupos secretos). Permite a los usuarios de Loomio con sesión iniciada que no pertenecen al grupo iniciar una discusión usando una de las plantillas de discusión del grupo. Quien la envía se une a ese hilo como invitado sin convertirse en miembro del grupo ni obtener acceso a otras discusiones privadas. Consulta [Recopilar envíos privados](/en/user_manual/discussions/private_submissions).

<!-- translation-section: members-can-manage-discussions-and-comments -->

## Los miembros pueden gestionar discusiones y comentarios

Permite a los miembros editar el título y el contexto de cualquier discusión desbloqueada del grupo, aplicar o quitar etiquetas de categoría en cualquier hilo, comentario, encuesta o conclusión, y compartir o editar conclusiones en encuestas cerradas.

Fijar, mover, bloquear, desbloquear o eliminar hilos, cambiar la configuración de los hilos, mover elementos entre hilos y descartar o eliminar comentarios de otras personas sigue estando restringido a los admins del grupo, moderadores y [admins del hilo](/en/user_manual/groups/roles#thread-admin).

<!-- translation-section: members-can-create-tags -->

## Los miembros pueden crear etiquetas

Permite a los miembros crear nuevas etiquetas de categoría al etiquetar hilos, encuestas, conclusiones o comentarios. Cuando está desactivado, los miembros solo pueden aplicar las etiquetas existentes de la organización y las etiquetas predeterminadas de las plantillas del grupo, mientras que los admins del grupo y los moderadores aún pueden crear etiquetas al etiquetar.

Cambiar el nombre, cambiar el color, combinar y eliminar etiquetas de la organización está siempre restringido a los admins del grupo principal. Consulta [Etiquetas de categoría](/en/user_manual/discussions/tags).

<!-- translation-section: members-can-edit-their-own-comments -->

## Los miembros pueden editar sus propios comentarios

Permite a los miembros editar sus propios comentarios en hilos desbloqueados en cualquier momento, manteniendo un historial de revisiones de cada cambio. Desactiva esta opción si tu grupo quiere que los comentarios permanezcan inalterados después de publicarse. Consulta [Comentarios](/en/user_manual/discussions/comments#edit-a-comment-and-view-changes).

<!-- translation-section: members-can-delete-their-own-comments -->

## Los miembros pueden eliminar sus propios comentarios

Permite a los miembros eliminar permanentemente sus propios comentarios descartados cuando nadie ha respondido a ellos. Incluso cuando está desactivado, los miembros aún pueden descartar y restaurar sus propios comentarios, y los admins del grupo, moderadores y admins del hilo pueden eliminar permanentemente cualquier comentario descartado sin respuestas. Consulta [Comentarios](/en/user_manual/discussions/comments#discard-restore-or-delete-a-comment).

<!-- translation-section: members-can-start-polls -->

## Los miembros pueden iniciar encuestas

Permite a los miembros iniciar propuestas y encuestas dentro de las discusiones del grupo o directamente en el grupo. Los admins del grupo, moderadores y admins del hilo (dentro de sus hilos) siempre pueden iniciar encuestas.

<!-- translation-section: members-can-create-templates -->

## Los miembros pueden crear plantillas

Permite a los miembros crear plantillas de discusión y de encuesta —incluido guardar una discusión o encuesta existente como plantilla— y editar, ocultar o eliminar las plantillas que hayan creado. Los admins del grupo y los moderadores siempre pueden crear y gestionar plantillas personalizadas, mientras que solo los admins del grupo pueden reordenar plantillas u ocultar las plantillas de encuesta predeterminadas integradas. Consulta [Plantillas de discusión](/en/user_manual/discussions/templates) y [Plantillas de encuesta](/en/user_manual/polls/poll_templates).

<!-- translation-section: admins-can-edit-members-comments -->

## Los admins pueden editar los comentarios de los miembros

Permite a los admins del grupo, moderadores y admins del hilo editar comentarios escritos por otras personas en hilos desbloqueados, registrando cada cambio en el historial de ediciones del comentario. Desactiva esta opción si tu grupo acuerda que solo el autor original debería poder editar el texto de su comentario.

Incluso cuando está desactivada, los admins del grupo, moderadores y admins del hilo pueden seguir descartando, restaurando o eliminando comentarios.

<!-- translation-section: parent-group-members-can-see-private-threads -->

## Los miembros del grupo principal pueden ver los hilos privados

Disponible en subgrupos con privacidad **Cerrado** o **Visible para el grupo principal**. Permite a los miembros del grupo principal leer los hilos privados y las encuestas del subgrupo sin unirse al subgrupo. Los lectores del grupo principal no se convierten en miembros del subgrupo y no obtienen derechos para comentar o votar a menos que sean invitados. Consulta [Subgrupos](/en/user_manual/groups/subgroups#permissions).
