---
title: Subgrupos
source_revision: e644eea096d1edab6d0ad75029c649f2f098772c
source_file: docs/help/en/user_manual/groups/subgroups/index.md
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-30'
sections:
  introduction: 49a0477eb751de0d
  add-a-subgroup: 8a631b3b657f6deb
  subgroup-settings: 737225cc4bebe7e8
  privacy: 07ec94be54263e88
  permissions: f1ac4d6f3caafbf5
  find-subgroups: 227cfafaa888bf28
  invite-to-a-subgroup: 62cbfc6751a7c65a
  simultaneously-invite-people-to-subgroups-and-parent-group: 34753576900578d3
  administer-a-subgroup: cc226f28a97b90cf
  delete-a-subgroup: 4cc93cd908d342b9
generated:
  introduction: 5f5ccdd7247b9c65
  add-a-subgroup: 1a0a5677afdbd9d9
  subgroup-settings: cfb7850bde221463
  privacy: f3a52f3a13e5350c
  permissions: e4289e998a0b21d8
  find-subgroups: 9aa73e2638eefc70
  invite-to-a-subgroup: 285f7df5090c35af
  simultaneously-invite-people-to-subgroups-and-parent-group: e9b051d9b07dde99
  administer-a-subgroup: 8fe832c7eb876e1c
  delete-a-subgroup: 207dbb02102fb0a2
title_source: 9f81e728f70cae3e
title_generated: d54ff4541651eb81
needs_review:
  add-a-subgroup: check the interface label "**Configuración **" for "**Settings**"
---

<!-- translation-section: introduction -->

# Subgrupos

Los subgrupos ofrecen a comités, juntas directivas o equipos de trabajo su propio espacio dedicado dentro de un grupo principal. Usa un **subgrupo** cuando un equipo necesite su propia lista de miembros o un límite de privacidad; usa [etiquetas de categoría](/en/user_manual/discussions/tags) para organizar temas que todas las personas del grupo puedan ver, o [votantes delegados](/en/user_manual/groups/delegated_voters) cuando todos participan en la discusión pero solo un subconjunto vota.

Los subgrupos funcionan como los grupos habituales y tienen la mayoría de las mismas funciones y ajustes. Una persona puede pertenecer a un subgrupo, como una junta directiva, sin pertenecer al grupo principal.

<!-- translation-section: add-a-subgroup -->

## Añadir un subgrupo

>[!Note]
>Los [ajustes de permisos](/en/user_manual/groups/settings/permissions#members-can-create-subgroups) del grupo principal determinan quién puede añadir subgrupos. De forma predeterminada, solo los admins del grupo principal pueden crear subgrupos.

Para crear un subgrupo, abre la página de tu grupo principal, selecciona **Nuevo subgrupo** en la barra lateral, introduce un nombre, elige un ajuste de privacidad y selecciona **Crear subgrupos**.

![Formulario de nuevo subgrupo para el equipo de regatas y seguridad](subgroups_new.png)

Cuando el subgrupo esté listo, [invita a personas](/en/user_manual/groups/member_management) a unirse. Puedes cambiar el [perfil](/en/user_manual/groups/settings/profile), la [privacidad](/en/user_manual/groups/settings/privacy) y los [permisos](/en/user_manual/groups/settings/permissions) del subgrupo desde **Configuración** en la página del subgrupo, y asignar [roles](/en/user_manual/groups/roles) en su pestaña **Integrantes**.

<!-- translation-section: subgroup-settings -->

## Ajustes del subgrupo

<!-- translation-section: privacy -->

### Privacidad

Los subgrupos admiten las mismas opciones de privacidad y de unión que los grupos principales (consulta [Privacidad del grupo](/en/user_manual/groups/settings/privacy) para ver las definiciones completas), además de una opción específica para subgrupos: **Visible para el grupo principal**, con la que los miembros del grupo principal pueden encontrar el subgrupo mientras sus hilos permanecen privados para los miembros del subgrupo y los invitados.

Cuando el grupo principal es privado, los subgrupos solo pueden ser **Visible para el grupo principal** o **Secreto**. Cambia la privacidad o las reglas de unión de un subgrupo en cualquier momento en **Configuración → Privacidad**.

<!-- translation-section: permissions -->

### Permisos

Activa [Los miembros del grupo principal pueden ver los hilos privados](/en/user_manual/groups/settings/permissions#parent-group-members-can-see-private-threads) en **Permisos** para permitir que los miembros del grupo principal lean los hilos del subgrupo sin unirse. Estas personas no obtienen el derecho a votar ni pasan a ser miembros del subgrupo.

![Opción que permite a los miembros del grupo principal ver los hilos privados del subgrupo](subgroups_private_threads_settings.png)

<!-- translation-section: find-subgroups -->

## Encontrar subgrupos

Selecciona el nombre de tu grupo principal en la barra lateral para ver los subgrupos que contiene. En las páginas **Hilos**, **Sondeos**, **Integrantes**, **Archivos**, **Tareas** y **Marcadores** de un grupo principal, usa el filtro **Subgrupos** para alternar entre **Solo este grupo**, **Mis subgrupos** y **Todos los subgrupos**, o ir directamente a un subgrupo.

![Subgrupos de All Hands Sailing Club en la barra lateral](subgroups_find_subgroups.png)

<!-- translation-section: invite-to-a-subgroup -->

## Invitar a un subgrupo

Puedes [invitar a personas a un subgrupo](/en/user_manual/groups/member_management) de la misma manera que las invitas a un grupo principal. Si ya pertenecen al grupo principal o a otro subgrupo al que tú también perteneces, escribe el nombre de la persona o selecciona ese grupo. Después, despliega la lista de personas del grupo y elimina a quienes no quieras invitar.

<!-- translation-section: simultaneously-invite-people-to-subgroups-and-parent-group -->

### Invitar a personas a los subgrupos y al grupo principal al mismo tiempo

Cuando selecciones **Invitar** en la pestaña **Integrantes** de tu grupo principal, marca las casillas de los subgrupos a los que quieras que las personas invitadas se unan al mismo tiempo.

![Selección del grupo principal y del subgrupo en el formulario de invitación](group_invite_email_subgroups.png)

<!-- translation-section: administer-a-subgroup -->

## Administrar un subgrupo

Los subgrupos pueden tener admins del grupo propios, distintos de los admins del grupo principal.

Un admin del grupo principal puede unirse a cualquier subgrupo que no sea secreto y asignarse el rol de admin de ese subgrupo. Selecciona **Unirse al grupo** en la página del subgrupo, luego selecciona tu avatar en su pestaña **Integrantes** y elige **Rol → Admin**.

>[!Note]
>Esto no se aplica a los [subgrupos **Secreto**](#privacy).

<!-- translation-section: delete-a-subgroup -->

## Eliminar un subgrupo

Los admins del grupo pueden eliminar un subgrupo de la misma manera que [eliminan un grupo](/en/user_manual/groups/deleting_your_group). Antes de eliminarlo, asegúrate de estar en la página del subgrupo y no en la del grupo principal.
