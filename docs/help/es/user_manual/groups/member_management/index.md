---
title: Gestión de integrantes
source_revision: 3bf04f599c3613a82b760ca15304d9e8c4c1506c
source_file: docs/help/en/user_manual/groups/member_management/index.md
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-17'
sections:
  introduction: 560d611ab45e50e2
  administering-your-group: e0c9239263131492
  managing-subgroups: 966bb5bd7e4ca6fb
  removing-members: 427303277a0ecb7f
  leaving-group: 69332aeda981c679
  set-title: eb9a52e3d6c21d43
  member-email-addresses: 0e800419a7bdacc6
generated:
  introduction: 5e2c0cf4ec2f7947
  administering-your-group: 5363f06a80eaa003
  managing-subgroups: 7ab403baef609677
  removing-members: 02adc9f59c725cc6
  leaving-group: 67b09c1f3ae14e17
  set-title: 00c0c2432fade0f1
  member-email-addresses: 5071f8a179794ef8
title_source: 23ac3a7fe9ee72a2
title_generated: c8901090fb721909
---

<!-- translation-section: introduction -->

# Gestión de integrantes

En la pestaña **Integrantes** de la página del grupo puedes ver el directorio de miembros, filtrar y buscar personas y gestionar la configuración de membresía:

- **[Roles y permisos](/en/user_manual/groups/settings/permissions):** Asigna **Admin**, **Moderador** o **Miembro** desde el menú de acciones de una persona y compara lo que puede hacer cada rol.
- **[Invitar personas](/en/user_manual/groups/inviting_people):** Invita a nuevos miembros por correo electrónico o mediante un enlace para compartir, reenvía invitaciones pendientes y revisa las solicitudes de ingreso.
- **[Votantes delegados](/en/user_manual/groups/delegated_voters):** Marca a los miembros como delegados para poder invitarlos como público votante.
- **[Votación ponderada](/en/user_manual/polls/weighted_voting):** Usa **Editar ponderaciones de voto** para establecer el peso del voto predeterminado de los miembros.
- **Títulos, correos electrónicos y eliminación:** Establece títulos para los miembros, busca por dirección de correo electrónico o elimina personas del grupo con las acciones que se muestran a continuación.

![Menú de acciones de un miembro en la página de integrantes de Oatmilk Cooperative](member_management.png)

<!-- translation-section: administering-your-group -->

## Administrar tu grupo

Un grupo de Loomio tiene tres roles: **admin del grupo**, **moderador** y **miembro**. Consulta [Roles y permisos](/en/user_manual/groups/settings/permissions) para ver una comparación completa de lo que puede hacer cada rol.

Los admins del grupo pueden añadir y eliminar miembros, gestionar los permisos de los miembros, cambiar la configuración de privacidad del grupo, gestionar las suscripciones, ver las direcciones de correo electrónico de los miembros y exportar los datos del grupo. Los moderadores pueden iniciar hilos y encuestas y moderar cualquier hilo o comentario del grupo sin tener acceso de administración del grupo.

La persona que crea un grupo se convierte en admin del grupo de forma predeterminada. Te recomendamos que haya al menos dos admins del grupo para que siempre haya alguien que pueda gestionarlo. Un grupo puede tener tantos admins del grupo y moderadores como necesites.

Para cambiar el rol de una persona, abre el menú de acciones junto a su nombre en la pestaña **Integrantes** y elige **Miembro**, **Moderador** o **Admin**.

![Acción Convertir en admin en el menú de un miembro](member_make_admin.png)

<!-- translation-section: managing-subgroups -->

## Gestionar subgrupos

Los admins del grupo principal pueden unirse a cualquier subgrupo no secreto y después convertirse en admins de ese subgrupo.

Selecciona **Unirse al grupo** en la página del subgrupo.

![Botón Unirse al grupo en un subgrupo cerrado de Oatmilk Cooperative](member_join_subgroup.png)

Una vez que seas miembro del subgrupo, abre el menú de acciones junto a tu nombre en la pestaña **Integrantes** del subgrupo y selecciona **Admin**.

>[!Note]
>Esto no se aplica a los [subgrupos de tipo **Secreto**](/en/user_manual/groups/subgroups#permissions).

<!-- translation-section: removing-members -->

## Eliminar miembros

Los admins del grupo pueden eliminar a cualquier persona del grupo. Los moderadores que tienen permiso para invitar miembros y aprobar solicitudes de ingreso también pueden eliminar a miembros regulares y cancelar invitaciones pendientes, pero solo los admins del grupo pueden eliminar a otros admins del grupo o a moderadores.

Para eliminar a alguien, abre el menú de acciones junto a su nombre y selecciona **Eliminar del grupo**.

![Acción Eliminar del grupo en el menú de un miembro](member_remove.png)

Cuando se elimina a una persona de un grupo:

- La persona pierde el acceso al grupo y a sus subgrupos, y deja de recibir notificaciones del grupo.
- Sus comentarios y votos existentes se conservan.
- Las encuestas privadas desaparecen de su panel y de su lista de votaciones. Las encuestas públicas siguen siendo accesibles para su lectura, pero la persona no puede votar a menos que vuelva a recibir una invitación. Salir del grupo mientras una encuesta está cerrada no conserva el derecho a votar si se reabre.

Puedes volver a añadir a los miembros eliminados más adelante. Al volver a unirse, recuperan el acceso y sus votos existentes en las encuestas activas.

<!-- translation-section: leaving-group -->

## Salir del grupo

Para salir de un grupo, abre **Configuración ** en la página del grupo y selecciona **Salir del grupo**.

Salir del grupo tiene el mismo efecto sobre el acceso al grupo y a sus subgrupos que la eliminación por parte de un admin del grupo.

![Acción Salir del grupo en la página de configuración de Oatmilk Cooperative](member_leave_group.png)

<!-- translation-section: set-title -->

## Añadir título

El título de un miembro indica su función en el grupo o la organización a la que representa. Tú o un admin del grupo podéis añadir o cambiar tu título seleccionando **Añadir título del grupo** en el menú de acciones junto a tu nombre en la pestaña **Integrantes**.

![Acción Añadir título del grupo en el menú de un miembro](member_set_title.png)

Puedes tener títulos diferentes en distintos subgrupos.

<!-- translation-section: member-email-addresses -->

## Direcciones de correo electrónico de los miembros

Solo los admins del grupo pueden ver las direcciones de correo electrónico de los miembros.

Para revisar todas las direcciones de correo electrónico de los miembros del grupo y de sus subgrupos, [exporta los datos del grupo](/en/user_manual/groups/data_export) como archivo CSV y ábrelo en Microsoft Excel o Google Sheets.

También puedes buscar miembros por su dirección de correo electrónico en la pestaña **Integrantes** para encontrar y gestionar a una persona concreta.
