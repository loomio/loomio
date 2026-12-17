---
title: Listas de tareas
source_revision: 40c4188d88caa57bdf3a78d639031a03fcee385d
source_file: docs/help/en/user_manual/discussions/tasks/index.md
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-17'
sections:
  introduction: 1ebb4ca7303b08b6
  add-a-checklist: d14d992eb2736e47
  checklists-views: 19f776bd13c84877
  working-with-items: ab69c75e639a4118
  intended-limits: e493e96ae1ac227d
generated:
  introduction: 8b662de4b0351e65
  add-a-checklist: 0411241ad9b1ecbb
  checklists-views: cc1a87010dba777f
  working-with-items: 277dabfca9ee261a
  intended-limits: be4b28d05a2f3143
title_source: 4d03ed9d62c879a9
title_generated: afac9570d0cf96bd
---

<!-- translation-section: introduction -->

# Listas de tareas

Las listas de tareas te permiten añadir casillas de verificación interactivas dentro de discusiones, comentarios, encuestas y conclusiones, y luego ver los elementos abiertos en un grupo o asignados a ti.

Las listas de tareas viven dentro de tus publicaciones en lugar de en un gestor de tareas separado. Su punto fuerte es mantener los seguimientos acordados junto al contexto en el que se decidieron, como actas de reuniones, próximos pasos en la conclusión de una encuesta, listas de preparación de eventos o el registro de quién se ofreció para una acción.

<!-- translation-section: add-a-checklist -->

## Añadir una lista de tareas

Mientras escribes una discusión, encuesta, conclusión o comentario, despliega la barra de herramientas de formato y selecciona **Lista de tareas**, luego escribe cada elemento junto a su casilla.

![](tasklist1.png)

Si escribes en Markdown, puedes crear listas de tareas directamente usando la sintaxis estándar de casillas de verificación:

```markdown
- [ ] Open item
- [x] Completed item
- [-] Dismissed item
```

Menciona a un miembro del grupo con **@** dentro de un elemento de la lista de tareas para asignárselo. Mencionar a alguien le envía una notificación como de costumbre y añade el elemento a su vista personal de **Listas de tareas**.

![](tasklist2.png)

<!-- translation-section: checklists-views -->

## Vistas de Listas de tareas

Loomio reúne los elementos de las listas de tareas de los hilos desbloqueados en dos vistas, agrupados por el hilo, la encuesta o el comentario al que pertenecen:

- **Todos los grupos → Listas de tareas** muestra los elementos de listas de tareas de tus grupos en los que te han **@mencionado**.
- **Página del grupo → Listas de tareas** muestra los elementos de listas de tareas del grupo (y opcionalmente de los subgrupos), con filtros por estado (**Por hacer**, **Hechas**, **Descartadas** o **Todo**), persona, subgrupo, etiqueta de categoría y búsqueda.

Cada elemento enlaza directamente a la publicación original para que puedas leer el contexto que lo rodea. Cuando se bloquea un hilo, los elementos de su lista de tareas desaparecen automáticamente de las vistas activas de Listas de tareas, aunque permanecen intactos en el hilo.

Los admins del grupo pueden activar o desactivar la pestaña Listas de tareas en **Ajustes → Funciones**.

![](task_list.png)

<!-- translation-section: working-with-items -->

## Completar, descartar y editar elementos

![](taskdone.png)

Los elementos de una lista de tareas tienen tres estados, todos almacenados directamente en el contenido de la publicación:

- **Abierto (`[ ]`):** aparece en **Por hacer** y cuenta para el indicador de elementos abiertos.
- **Hecho (`[x]`):** selecciona la casilla junto a un elemento mientras editas, mientras lees la publicación o desde la vista **Listas de tareas**. Selecciónala de nuevo para reabrir el elemento.
- **Descartado (`[-]`):** selecciona **Descartar** en un elemento abierto en la vista **Listas de tareas** cuando ya no sea necesario. El elemento sigue visible tachado en la publicación en lugar de borrar las notas de la reunión, y deja de contar como abierto. Selecciona **Restaurar** en la vista **Listas de tareas** (o selecciona su casilla descartada en la publicación) para reabrirlo.

### Permisos e historial

- **Marcar o descartar:** Cualquier persona que pueda editar la publicación —o cualquier persona **@mencionada** en ese elemento de la lista de tareas— puede marcarlo como hecho, reabrirlo o descartarlo. Esto significa que alguien a quien se le asigna un elemento en el comentario de otro miembro puede completarlo o descartarlo sin necesidad de tener permiso para editar ese comentario.
- **Editar o eliminar:** En la vista **Listas de tareas**, selecciona **Editar** en una tarjeta para modificar o eliminar elementos de la lista de tareas en la discusión, encuesta o comentario original. El botón **Editar** solo aparece cuando tienes permiso para editar esa publicación.
- **Historial de revisiones:** Como los estados de la lista de tareas viven en el contenido de la publicación, marcar, descartar, editar o eliminar un elemento queda registrado en el historial de revisiones de la publicación.

Las listas de tareas también se reflejan en las notificaciones por correo electrónico (`☐`, `☑`, `⊘`), las integraciones de chat y las exportaciones en Markdown.

<!-- translation-section: intended-limits -->

## Límites previstos

Las listas de tareas son intencionadamente ligeras para que Loomio siga centrado en la discusión y la toma de decisiones en lugar de convertirse en un sistema de gestión de proyectos.

- No hay fechas de vencimiento, correos electrónicos de recordatorio automáticos, prioridades, dependencias, tableros Kanban ni flujos de tareas recurrentes.
- Las listas de tareas funcionan mejor para listas cortas de seguimientos concretos vinculados a un hilo o a una decisión.
- Si tu equipo necesita seguimiento de proyectos o sprints, mantén la decisión y la conclusión general en Loomio y enlaza a tu herramienta dedicada de gestión de proyectos. Consulta [Integraciones](/en/user_manual/integrations) para ver cómo encaja Loomio junto con otras herramientas.
