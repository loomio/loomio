---
title: Roles y permisos
source_revision: 3bf04f599c3613a82b760ca15304d9e8c4c1506c
source_file: docs/help/en/user_manual/groups/settings/permissions.md
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-17'
sections:
  introduction: a942059340e917db
  group-admin: c00d20577c6c3feb
  moderator: 901bf6ff8725a46a
  member: f238a89b656efd8a
  comparing-roles: 7cec607ff17b2022
  group-permissions: 97aca667443b670b
  changing-roles: 2c61f2fc9dbadbd3
generated:
  introduction: b5c5ba57b7dfce4c
  group-admin: fe5aa632d32b6b2f
  moderator: 84d670dfa6c15ecd
  member: 8187d619e7552c28
  comparing-roles: 73aef59559f25d8c
  group-permissions: d0d3bb10bb10d5af
  changing-roles: e0848398cce4ad3c
title_source: 17060310ffb1e91b
title_generated: b204a18d73d9ecd8
---

<!-- translation-section: introduction -->

# Roles y permisos

Los grupos tienen tres roles de membresía: **admin del grupo**, **moderador** y **miembro**. Los roles y los permisos trabajan juntos para que puedas compartir las tareas de facilitación y moderación sin dar a todo el mundo control administrativo total.

<!-- translation-section: group-admin -->

## Admin del grupo

Los admins del grupo tienen control total sobre el grupo, incluidos su perfil, privacidad, permisos, suscripciones, roles de los miembros, eliminación de admins o moderadores, direcciones de correo electrónico del directorio de miembros, pesos del voto, chatbots, exportación de datos y eliminación del grupo. Los admins del grupo también pueden realizar todas las acciones disponibles para moderadores y miembros.

Recomendamos tener al menos dos admins del grupo para que siempre haya alguien que pueda gestionar el grupo.

<!-- translation-section: moderator -->

## Moderador

Los moderadores facilitan las discusiones cotidianas y la toma de decisiones en todo el grupo. Un moderador tiene permisos de **admin del hilo** en cada hilo y encuesta del grupo, y siempre puede iniciar hilos, iniciar encuestas, enviar anuncios, invitar a invitados, crear etiquetas y crear plantillas, incluso cuando esos permisos estén desactivados para los miembros regulares.

Los moderadores no pueden cambiar la configuración ni los permisos del grupo, cambiar los roles de otras personas, eliminar a admins del grupo ni a otros moderadores, ver las direcciones de correo electrónico de los miembros en el directorio, establecer los pesos del voto del grupo, gestionar la facturación ni exportar o eliminar el grupo. La mayoría de las acciones para retirar contenido en hilos y encuestas descartan los elementos en lugar de borrarlos de forma permanente, lo que mantiene la moderación con un riesgo bajo.

De forma predeterminada, solo los admins del grupo pueden invitar a nuevos miembros, aprobar solicitudes de ingreso y eliminar miembros. Los admins del grupo pueden permitir que los moderadores (o todos los miembros) gestionen las invitaciones y las solicitudes de ingreso en la configuración de permisos de abajo; cuando los moderadores tienen este permiso, también pueden eliminar a miembros regulares y cancelar invitaciones pendientes.

Si solo quieres que alguien gestione una única discusión o encuesta en lugar de todo el grupo, conviértelo en **admin del hilo** en ese hilo en vez de moderador del grupo.

<!-- translation-section: member -->

## Miembro

Los miembros participan en discusiones, comentarios y encuestas. Lo que los miembros pueden crear o gestionar —como iniciar hilos, iniciar encuestas, editar discusiones o enviar anuncios— se controla mediante la configuración de permisos de abajo.

<!-- translation-section: comparing-roles -->

## Comparación de roles

| Capacidad | Admin del grupo | Moderador | Miembro |
| --- | --- | --- | --- |
| Gestionar la configuración del grupo, la privacidad, los permisos, los roles, la facturación, los chatbots, los pesos del voto, o exportar y eliminar el grupo | Siempre | No | No |
| Eliminar admins del grupo o moderadores | Siempre | No | No |
| Eliminar miembros regulares y cancelar invitaciones pendientes | Siempre | Cuando tiene permiso para invitar miembros | Solo sus propias invitaciones |
| Invitar miembros y aprobar solicitudes de ingreso | Siempre | Configurable abajo | Configurable abajo |
| Moderar cualquier hilo, comentario o encuesta del grupo (admin del hilo en todas partes) | Siempre | Siempre | Solo sus propios hilos |
| Iniciar hilos y encuestas, enviar anuncios, añadir invitados, crear etiquetas y plantillas | Siempre | Siempre | Configurable abajo |
| Leer, comentar y votar en los hilos y encuestas del grupo | Sí | Sí | Sí |

<!-- translation-section: group-permissions -->

## Permisos del grupo

En la página del grupo, abre **Configuración ** y elige **Permisos** para controlar quién puede invitar miembros, qué pueden hacer los miembros regulares y (en los grupos que no son secretos) si las personas que no son miembros pueden iniciar discusiones.

![Configuración de permisos del grupo](group_group_settings_permissions.png)

Usa **Quién puede invitar miembros y aprobar solicitudes** para elegir si las invitaciones y solicitudes de ingreso las gestionan **Todos los miembros**, **Moderadores y admins del grupo** o **Solo admins del grupo**. Cuando los moderadores tienen permiso para invitar miembros, también pueden eliminar miembros regulares y cancelar invitaciones pendientes (solo los administradores del grupo pueden eliminar administradores del grupo o moderadores).

Otros permisos controlan si los miembros regulares pueden:

- Invitar a invitados
- Enviar anuncios
- Crear subgrupos
- Iniciar y gestionar discusiones
- Crear y gestionar etiquetas
- Editar o eliminar comentarios cuando la configuración lo permita
- Iniciar propuestas y encuestas
- Crear plantillas de discusiones y encuestas

En los grupos que no son secretos, los administradores del grupo también pueden permitir que las personas que no son miembros inicien discusiones. Una persona que no es miembro y que inicia una discusión se convierte en invitada de ese hilo, pero no se convierte en miembro del grupo ni obtiene acceso a otras discusiones privadas.

La opción **Los administradores pueden editar comentarios de los miembros** permite a los administradores del grupo editar el contenido escrito por los miembros. Actívala solo si tu grupo ha acordado que los administradores del grupo deben poder modificar los comentarios de los miembros.

<!-- translation-section: changing-roles -->

## Cambiar el rol de un miembro

Para cambiar el rol de alguien, abre la pestaña **Integrantes** en la página del grupo, abre el menú de acciones junto a su nombre y elige **Admin**, **Moderador** o **Miembro** en **Rol**.

Los admins del grupo y los moderadores también pueden abrir su propio menú de acciones para pasar a un rol inferior. En un subgrupo que no es secreto, un admin del grupo principal que se una al subgrupo puede abrir su propio menú de acciones y seleccionar **Admin** para convertirse en admin del subgrupo.
