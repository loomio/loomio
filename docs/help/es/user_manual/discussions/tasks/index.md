---
title: Listas de tareas
source_revision: 4b9b6ff229566ea03eb7e82e56e253145d4aeb91
source_file: docs/help/en/user_manual/discussions/tasks/index.md
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-20'
sections:
  introduction: 1ebb4ca7303b08b6
  add-a-checklist: d6bdf10fa968fe57
  checklists-views: b9d2b04272de5769
  working-with-items: d74545d03e449a0c
  intended-limits: 2957594922ce7fe1
generated:
  introduction: 36849ddc541956d9
  add-a-checklist: ec98b0616eb9317d
  checklists-views: 14d5e4ddf98dd54f
  working-with-items: 0123474d81c5e5ad
  intended-limits: 432c7ec15a329f57
title_source: 4d03ed9d62c879a9
title_generated: afac9570d0cf96bd
---

<!-- translation-section: introduction -->

# Listas de tareas

Las listas de tareas te permiten añadir casillas de verificación interactivas dentro de discusiones, comentarios, encuestas y conclusiones, y luego ver los elementos pendientes de un grupo o asignados a ti.

Las listas de tareas viven dentro de tus publicaciones en lugar de en un gestor de tareas separado. Su punto fuerte es mantener los seguimientos acordados junto al contexto en el que se decidieron, como actas de reuniones, próximos pasos en la conclusión de una encuesta, listas de preparación de eventos o el registro de quién se ofreció para una acción.

<!-- translation-section: add-a-checklist -->

## Añadir una lista de tareas

Mientras escribes una discusión, encuesta, conclusión o comentario, despliega la barra de herramientas de formato y selecciona **Lista de tareas**; después escribe cada elemento junto a su casilla de verificación.

Si escribes en Markdown, puedes crear listas de tareas directamente con la sintaxis estándar de casillas de verificación:

```markdown
- [ ] Open item
- [x] Completed item
- [-] Dismissed item
```

Menciona a un miembro del grupo con **@** dentro de un elemento de la lista de tareas para asignárselo. Al mencionar a alguien, se le notifica como de costumbre y el elemento se añade a su vista personal de **Listas de tareas**.

Incluye una o más fechas en el formato `YYYY-MM-DD` (por ejemplo, `2026-12-18`, o tanto una fecha de recordatorio como una fecha límite) en un elemento asignado de la lista de tareas para programar una notificación a las 7:00 a. m. en cada fecha en la zona horaria del usuario asignado, solo si el elemento no está marcado como completado ni descartado. Las notificaciones siguen las preferencias de notificación del usuario para el hilo, el grupo y la cuenta; las fechas escritas en otros formatos (como `Dec 18`) no programan recordatorios, y los grupos que tienen desactivadas las Listas de tareas ignoran los recordatorios por fecha.

![Barra de herramientas del editor destacando Lista de tareas con un elemento asignado de la lista de tareas de la regata](tasklist2.png)

<!-- translation-section: checklists-views -->

## Vistas de Listas de tareas

Loomio reúne los elementos de listas de tareas de los hilos desbloqueados en dos vistas, agrupados por el hilo, la encuesta o el comentario al que pertenecen:

- **Todos los grupos → Listas de tareas** muestra de forma predeterminada los elementos de listas de tareas de tus grupos en los que se te **@menciona**, con un filtro para cambiar a **De mis publicaciones** o **Asignadas o de mis publicaciones**.
- **Página del grupo → Listas de tareas** muestra los elementos de listas de tareas del grupo (y opcionalmente de los subgrupos), con filtros por estado (**Por hacer**, **Hechas**, **Descartadas** o **Todo**), persona, subgrupo, etiqueta de categoría y búsqueda.

Cada elemento enlaza directamente a la publicación original para que puedas leer el contexto que lo rodea. Los hilos y las publicaciones con listas de tareas también muestran un contador compacto de progreso (como **2/5**) en las vistas previas de los hilos, los encabezados de elementos y las tarjetas de Listas de tareas, contando los elementos pendientes y completados pero excluyendo los descartados. Cuando se bloquea un hilo, sus elementos de listas de tareas desaparecen automáticamente de las vistas activas de Listas de tareas, pero permanecen intactos en el hilo.

Los admins del grupo pueden activar o desactivar la pestaña Listas de tareas en **Configuración → Funcionalidades**.

![Página de Listas de tareas del panel mostrando elementos pendientes y completados de la regata con filtros](task_list.png)

<!-- translation-section: working-with-items -->

## Completar, descartar y editar elementos

![Contexto de hilo renderizado mostrando un elemento de lista de tareas completado y marcado](taskdone.png)

Los elementos de una lista de tareas tienen tres estados, todos almacenados directamente en el contenido de la publicación:

- **Pendiente (`[ ]`):** aparece en **Por hacer** y cuenta para el indicador de elementos pendientes.
- **Hecho (`[x]`):** selecciona la casilla de verificación junto a un elemento mientras editas, mientras lees la publicación o desde la vista **Listas de tareas**. Selecciónala de nuevo para reabrir el elemento.
- **Descartado (`[-]`):** selecciona **Descartar** en un elemento pendiente en la vista **Listas de tareas** cuando ya no sea necesario. El elemento sigue visible tachado en la publicación en lugar de borrar las notas de la reunión, y deja de contar como pendiente. Selecciona **Restaurar** en la vista **Listas de tareas** (o selecciona su casilla descartada en la publicación) para reabrirlo.

### Permisos e historial

- **Marcar o descartar:** Cualquier persona que pueda editar la publicación —o cualquier persona **@mencionada** en ese elemento de la lista de tareas— puede marcarlo como hecho, reabrirlo o descartarlo. Esto significa que alguien a quien se le asignó un elemento en el comentario de otro miembro puede completarlo o descartarlo sin necesitar permiso para editar ese comentario.
- **Editar o eliminar:** En la vista **Listas de tareas**, selecciona **Editar** en una tarjeta para modificar o eliminar elementos de la lista de tareas en la discusión, encuesta o comentario original. El botón **Editar** solo aparece cuando tienes permiso para editar esa publicación.
- **Historial de revisiones:** Como los estados de las listas de tareas viven en el contenido de la publicación, marcar, descartar, editar o eliminar un elemento queda registrado en el historial de revisiones de la publicación.

Las listas de tareas también se incluyen en las notificaciones por correo electrónico (`☐`, `☑`, `⊘`), las integraciones de chat y las exportaciones en Markdown.

<!-- translation-section: intended-limits -->

## Límites previstos

Las listas de tareas son intencionadamente ligeras para que Loomio siga centrado en la discusión y la toma de decisiones en lugar de convertirse en un sistema de gestión de proyectos.

- No hay selectores de fecha, horarios de recordatorio personalizados, prioridades, dependencias, tableros Kanban ni flujos de trabajo de tareas recurrentes.
- Las listas de tareas funcionan mejor para listas cortas de seguimientos concretos vinculados a un hilo o una decisión.
- Si tu equipo necesita seguimiento de proyectos o sprints, mantén la decisión y la conclusión general en Loomio y enlaza a tu herramienta dedicada de gestión de proyectos. Consulta [Integraciones](/en/user_manual/integrations) para ver cómo encaja Loomio junto a otras herramientas.
