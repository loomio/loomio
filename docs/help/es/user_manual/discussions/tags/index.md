---
title: Etiquetas de categoría
source_revision: e644eea096d1edab6d0ad75029c649f2f098772c
source_file: docs/help/en/user_manual/discussions/tags/index.md
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-30'
sections:
  introduction: 554c8d31c12cd411
  apply-tags: 5015231a2f0676d9
  create-tags: 69db1ae32e190b2f
  edit-tags: cbb1fea902d930a3
  edit-tag-in-thread-or-poll: 5c3e8fb59721d63d
  template-tags: 3ddcc6c204aa843f
  tag-contributions: b42bdd723f9d5ddc
  find-tagged-contributions: 98ec0cbfdec75f7f
  global-search: f0642d120d74931f
generated:
  introduction: 83de9751384864a5
  apply-tags: 6ca877326b6286f9
  create-tags: 1dcccc6398933cb6
  edit-tags: 1ccda79bcb23ffb0
  edit-tag-in-thread-or-poll: 2a10fed7a9b9e28a
  template-tags: 7d9be3238e7b7aba
  tag-contributions: 97e2d7bf59e9faa0
  find-tagged-contributions: ab2eb8f8dda2cf69
  global-search: c471d7b0ea8812f2
title_source: c86f6830bf302394
title_generated: d4f492cef22ddd95
needs_review:
  edit-tags: check the interface label "**Configuración **" for "**Settings**"; check the interface label "**Etiquetas por categorías **" for "**Category tags**"
---

<!-- translation-section: introduction -->

# Etiquetas de categoría

Las etiquetas de categoría te ayudan a encontrar discusiones, encuestas, conclusiones y comentarios sobre un tema o área de trabajo.

Las etiquetas pertenecen a toda la organización. Una etiqueta creada en un grupo principal se comparte con sus subgrupos, para que puedas hacer un seguimiento del trabajo relacionado entre grupos. Loomio muestra las etiquetas en orden alfabético con un punto de color junto a cada nombre.

En **Todos los grupos** o en la página de un grupo, selecciona **Etiquetas**, encima de la lista de hilos, encuestas o tareas, y elige una etiqueta para mostrar los elementos con esa etiqueta. Escribe en el campo de filtro para buscar en una lista larga.

![Menú de filtro de etiquetas del grupo mostrando las etiquetas de All Hands Sailing Club y Editar etiquetas](tags_view.png)

<!-- translation-section: apply-tags -->

## Aplicar etiquetas

Puedes etiquetar tus propias discusiones, encuestas, conclusiones y comentarios. Los admins del grupo, los moderadores, los admins del hilo y las personas con permiso para editar el contexto de la discusión pueden etiquetar cualquier elemento en un hilo desbloqueado. En los hilos directos, todos los participantes pueden etiquetar cualquier elemento.

Al iniciar un hilo o una encuesta, selecciona el campo **Etiquetas** y elige una o varias etiquetas. Empieza a escribir para filtrar la lista. Selecciona una etiqueta de nuevo, o selecciona **×** en la etiqueta, para quitarla.

<!-- translation-section: create-tags -->

## Crear etiquetas

Quién puede crear etiquetas depende de los roles y permisos del grupo:

- Los **admins del grupo principal** siempre pueden crear etiquetas para el grupo principal y sus subgrupos.
- Los **admins de subgrupo y moderadores** pueden crear etiquetas al etiquetar contenido en su grupo.
- Los **Integrantes del grupo** que pueden etiquetar contenido también pueden crear etiquetas mientras [Los miembros pueden crear etiquetas](/en/user_manual/groups/settings/permissions#members-can-create-tags) esté activado (activado de forma predeterminada). Si un admin del grupo lo desactiva, los miembros solo pueden usar las etiquetas existentes de la organización y las etiquetas predeterminadas de las plantillas de ese grupo.

Para crear una etiqueta al iniciar un hilo o una encuesta, escribe el nombre en el campo **Etiquetas** y pulsa Enter.

![Añadiendo una etiqueta del club y escribiendo una nueva etiqueta Boatyard en el campo Etiquetas](tags_create_new.png)

Usa nombres cortos y reconocibles, como Finanzas, Gobernanza, Regatas o Flota del club.

<!-- translation-section: template-tags -->

## Etiquetas en las plantillas

Las plantillas de discusiones y encuestas guardan nombres de etiquetas predeterminadas. Cualquier persona que pueda crear o editar una plantilla puede cambiar sus etiquetas predeterminadas. Guardar una plantilla no añade esos nombres a la lista de etiquetas de la organización, y cambiar el nombre de una etiqueta de la organización o eliminarla no modifica los valores predeterminados de las plantillas.

Cuando alguien inicia una discusión o una encuesta a partir de una plantilla, Loomio aplica las etiquetas coincidentes de la organización o crea otras nuevas si el autor tiene permiso:

- Los **miembros que pueden crear etiquetas** conservan todas las etiquetas predeterminadas de la plantilla.
- Los **miembros sin permiso para crear etiquetas** conservan las etiquetas existentes de la organización y las etiquetas predeterminadas definidas por las plantillas del grupo de destino. Se descartan los nombres de etiquetas de una plantilla de otro grupo que no coincidan.

<!-- translation-section: edit-tags -->

## Editar etiquetas

Solo los admins del grupo principal pueden cambiar el nombre o el color de las etiquetas, fusionarlas o eliminarlas. Los cambios se aplican en toda la organización, incluidos todos los subgrupos.

En la página del grupo, abre **Etiquetas** y selecciona **Editar etiquetas**, o abre **Configuración** y selecciona **Etiquetas por categorías**.

Selecciona el icono del lápiz junto a una etiqueta para cambiar su nombre o elegir un color y luego selecciona **Guardar**.

![Ventana modal para gestionar etiquetas de categoría editando el nombre y el color de una etiqueta](tags_edit_name.png)

Para fusionar una etiqueta con otra, selecciona el icono de fusión junto a ella y elige la etiqueta que quieras conservar. Todos los elementos con la etiqueta anterior pasan a tener la etiqueta elegida.

Para eliminar una etiqueta, selecciona **Eliminar** (o el icono de la papelera). Esto quita la etiqueta de todas las discusiones, encuestas, conclusiones y comentarios de la organización.

<!-- translation-section: edit-tag-in-thread-or-poll -->

### Editar etiquetas en un hilo o una encuesta

Para cambiar las etiquetas de un hilo o una encuesta existente, ábrelo y selecciona el botón de etiquetas junto a las etiquetas actuales, cerca del título.

Selecciona etiquetas para añadirlas o quitarlas. Los cambios se guardan inmediatamente.

El selector muestra las etiquetas utilizadas en el grupo actual, las etiquetas de la organización que no se utilizan y las etiquetas seleccionadas para el elemento. En una organización con varios grupos, selecciona **Muestra etiquetas de otros grupos** para incluir las etiquetas utilizadas solo en otros grupos, o **Mostrar etiquetas utilizadas en este grupo** para volver a reducir la lista.

![Selector de etiquetas integrado abierto en el encabezado de un hilo](tags_thread_edit.png)

<!-- translation-section: tag-contributions -->

## Etiquetar contribuciones

Abre el menú de tres puntos (**⋯**) de una encuesta, una conclusión o un comentario y selecciona **Aplicar etiquetas**. Añade o quita etiquetas en el selector; los cambios se guardan inmediatamente. Cuando una contribución tiene etiquetas, estas y el botón de etiquetas aparecen a la derecha de la línea del autor.

Las etiquetas se aplican al elemento que seleccionas. Los votos y las papeletas no se pueden etiquetar.

<!-- translation-section: find-tagged-contributions -->

## Encontrar contribuciones etiquetadas

Cuando un comentario, una encuesta o una conclusión dentro de un hilo tiene una etiqueta, aparece una sección **Etiquetas** en la barra lateral del hilo (o en el panel de navegación en el móvil).

Selecciona una etiqueta para filtrar el hilo y mostrar los elementos coincidentes y los elementos a los que responden. Para volver al hilo completo, selecciona **×** en la barra de filtro, selecciona la etiqueta de nuevo o selecciona **Limpiar** en la barra lateral.

![Etiquetas en la barra lateral del hilo](tags_thread_sidebar.png)

<!-- translation-section: global-search -->

## Buscar por etiqueta

En **Todos los grupos**, en la página de un grupo o en el perfil de una persona, elige una etiqueta del menú **Etiquetas** para explorar los elementos con esa etiqueta.

Para acotar más la búsqueda, selecciona el icono **Buscar** en la misma barra de filtros e introduce palabras clave para buscar en discusiones, comentarios, encuestas, votos y conclusiones con esa etiqueta. Quita el filtro de etiquetas o selecciona **×** en el campo de búsqueda para volver a la lista completa.
