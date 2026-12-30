---
title: Votantes delegados
source_revision: 5afc0e1e6af2d772c11f3fd94efc0a183d7c61af
source_file: docs/help/en/user_manual/groups/delegated_voters/index.md
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-30'
sections:
  introduction: f3af3d8c76e44eda
generated:
  introduction: dceff37e47bcdc66
title_source: 71bebf9802e7d67d
title_generated: 29ba657b9117d7ae
---

<!-- translation-section: introduction -->

# Votantes delegados

Usa delegados cuando todas las personas de un grupo deban compartir el mismo espacio de discusión, pero solo un conjunto definido de miembros, como directores o representantes elegidos, deba votar. Esto es más sencillo que mantener un subgrupo separado solo para distinguir a los votantes de quienes no pueden votar.

Usa un subgrupo privado cuando esos miembros también necesiten discusiones, archivos o una lista de miembros que los demás miembros no deban ver.

Solo un admin del grupo puede asignar o quitar la condición de delegado. En la pestaña **Integrantes** de la página de tu grupo, selecciona **Acciones** (o selecciona los avatares de los miembros), elige a uno o más miembros y selecciona **Hacer delegado** (o **Quitar delegado** para quitar la designación).

![Acción Hacer delegado en la barra de herramientas de selección de miembros](member_make_delegate.png)

Para hacer que los delegados sean los votantes predeterminados en un proceso de decisión recurrente, configura **¿Quién puede votar?** en **Delegados** en una [plantilla de encuesta](/en/user_manual/polls/poll_templates). Cada vez que alguien inicie una votación desde esa plantilla, **Delegados de [nombre del grupo]** aparecerá preseleccionado en **Gestionar a los votantes**.

![¿Quién puede votar? configurado en Delegados en una plantilla de encuesta](poll_invited_people_only.png)

Para cualquier encuesta individual, cuando se abra **Gestionar a los votantes** después de iniciar la encuesta, quita el grupo preseleccionado y selecciona **Delegados de [nombre del grupo]**.

![Opción Delegados de All Hands Sailing Club en Gestionar a los votantes](poll_invite_delegates_group.png)

Para ver a todos los delegados de un grupo, abre la pestaña **Integrantes** y selecciona **Delegados** en el menú de filtros.
