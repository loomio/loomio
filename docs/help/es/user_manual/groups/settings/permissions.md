---
title: Roles y permisos
source_revision: d93e440de695331315771f8508cf917397c142e9
source_file: docs/help/en/user_manual/groups/settings/permissions.md
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-19'
sections:
  introduction: 9b0d2d0cf0c8f5c8
  group-admin: a688a5dd6895966c
  moderator: 36f6712ddfc5efa9
  member: 173368788bd3c9b5
  comparing-roles: 3a01dbceb05dc358
  group-permissions: 5eacb8eb702f10d8
  changing-roles: a1fff77354081569
generated:
  introduction: 37a749b3dbd45d5c
  group-admin: dc679ea05c9e551b
  moderator: a2dac2e8c3167f0c
  member: 045faec90ff005a8
  comparing-roles: 6fe4052a0f38bd29
  group-permissions: a2a2031eb272e05c
  changing-roles: 766a5af55095bab7
title_source: 17060310ffb1e91b
title_generated: b204a18d73d9ecd8
needs_review:
  group-permissions: check the interface label "**Configuración **" for "**Settings**"
---

<!-- translation-section: introduction -->

# Roles y permisos

Los grupos tienen tres roles: **admin**, **moderador** y **miembro**.

<!-- translation-section: group-admin -->

## Admin

Los admins tienen control total sobre el grupo: configuración, privacidad, permisos, roles, suscripciones, correos electrónicos del directorio de miembros, pesos del voto, chatbots, exportación de datos y eliminación.

Recomendamos tener al menos dos admins para que siempre haya alguien que pueda gestionar el grupo.

<!-- translation-section: moderator -->

## Moderador

Los moderadores siempre pueden iniciar hilos y encuestas, enviar anuncios, invitar a invitados, crear etiquetas y plantillas, y editar, mover, fijar, cerrar o eliminar cualquier hilo, comentario o encuesta del grupo, incluso cuando esos permisos estén desactivados para los miembros.

Los moderadores no pueden editar la configuración del grupo, ver las direcciones de correo electrónico de los miembros, establecer pesos del voto, gestionar la facturación, exportar o eliminar el grupo ni hacer admins o moderadores a otras personas.

En **Permisos** abajo, los admins también pueden permitir que los moderadores inviten a personas, revisen solicitudes de ingreso y eliminen miembros. Solo los admins pueden eliminar a admins o a otros moderadores.

<!-- translation-section: member -->

## Miembro

Los miembros leen, comentan y votan en los hilos y encuestas del grupo. Usa la configuración de permisos de abajo para controlar qué pueden crear o gestionar los miembros.

<!-- translation-section: comparing-roles -->

## Comparación de roles

| Capacidad | Admin | Moderador | Miembro |
| --- | --- | --- | --- |
| Editar la configuración del grupo, los roles, la facturación, los pesos del voto, los chatbots, o exportar y eliminar el grupo | Siempre | No | No |
| Eliminar admins o moderadores | Siempre | No | No |
| Eliminar miembros y cancelar invitaciones pendientes | Siempre | Cuando tiene permiso para invitar miembros | Solo sus propias invitaciones |
| Invitar miembros y aprobar solicitudes de ingreso | Siempre | Configurable abajo | Configurable abajo |
| Editar, mover, fijar, cerrar o eliminar cualquier hilo, comentario o encuesta | Siempre | Siempre | Solo sus propios hilos |
| Iniciar hilos y encuestas, enviar anuncios, invitar a invitados, crear etiquetas y plantillas | Siempre | Siempre | Configurable abajo |
| Leer, comentar y votar en los hilos y encuestas del grupo | Sí | Sí | Sí |

<!-- translation-section: group-permissions -->

## Permisos del grupo

En la página del grupo, abre **Configuración** y elige **Permisos** para controlar quién puede invitar miembros, qué pueden hacer los miembros y (en los grupos que no son secretos) si las personas que no son miembros pueden iniciar discusiones.

![Configuración de permisos del grupo](group_group_settings_permissions.png)

Usa **Quién puede invitar miembros y aprobar solicitudes** para elegir si las invitaciones y solicitudes de ingreso las gestionan **Todos los miembros**, **Moderadores y admins del grupo** o **Solo admins del grupo**. Cuando los moderadores tienen permiso para invitar miembros, también pueden eliminar miembros y cancelar invitaciones pendientes (solo los admins pueden eliminar admins o moderadores).

Otros permisos controlan si los miembros pueden:

- Invitar a invitados
- Notificar a todas las personas del grupo sobre un hilo o mediante `@mentioning` al grupo (quienes crean una encuesta siempre pueden invitar y notificar a los votantes en las encuestas que inician)
- Crear subgrupos
- Iniciar y gestionar discusiones
- Crear y gestionar etiquetas
- Editar o eliminar comentarios cuando la configuración lo permita
- Iniciar propuestas y encuestas
- Crear plantillas de discusiones y encuestas

En los grupos que no son secretos, los admins también pueden permitir que las personas que no son miembros inicien discusiones. Una persona que no es miembro y que inicia una discusión se convierte en invitada de ese hilo, pero no se convierte en miembro del grupo ni obtiene acceso a otras discusiones privadas.

La opción **Los administradores pueden editar comentarios de los miembros** permite a los admins editar el contenido escrito por los miembros. Actívala solo si tu grupo ha acordado que los admins deben poder modificar los comentarios de los miembros.

<!-- translation-section: changing-roles -->

## Cambiar el rol de un miembro

Para cambiar el rol de alguien, abre la pestaña **Integrantes** en la página del grupo, selecciona uno o más miembros haciendo clic en sus avatares y elige **Rol → Admin**, **Moderador** o **Miembro**. Un grupo debe conservar al menos un admin.

Los admins y los moderadores también pueden seleccionar su propio avatar y abrir **Rol** para pasar a un rol inferior. En un subgrupo que no es secreto, un admin del grupo principal que se una al subgrupo puede seleccionar su propio avatar y elegir **Rol → Admin** para convertirse en admin del subgrupo.
