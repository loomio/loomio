---
title: Plantillas de discusión
source_revision: e644eea096d1edab6d0ad75029c649f2f098772c
source_file: docs/help/en/user_manual/discussions/templates/index.md
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-30'
sections:
  introduction: 9b2b30212a057b4b
  how-templates-are-used: 6bcbcf7d83cecae7
  choose-who-is-notified-by-default: efed718b93532a8f
  template-settings: ba3924bb6e9bb057
  example-bottle-trial-review: 2c5feb4748205c7d
  create-a-template: 2399eb2fe26ae39f
  manage-the-template-list: a65135a80a6893e4
  share-templates-between-groups: 2bff30bad2a0eb4a
  let-members-create-templates: 567aab3252edd71f
  templates-for-non-members: ebaf610bf85e81a9
  related: 6f4cc2ccf8e709d3
  save-an-existing-discussion-as-a-template: cc578f64df6c5ffb
generated:
  introduction: a3b7e43580c06c4b
  how-templates-are-used: 98c985dab2cee9c4
  choose-who-is-notified-by-default: 23fd6e6ae5ede0d6
  template-settings: 5a89a969bd348830
  example-bottle-trial-review: a15e7dd74cef369d
  create-a-template: e15342fcf6b7c01f
  manage-the-template-list: a60d3a88c3a84ada
  share-templates-between-groups: f9237707a9119bda
  let-members-create-templates: c3826ddda463342e
  templates-for-non-members: e6d4f754f53e8872
  related: 3d0a6f649a610afc
  save-an-existing-discussion-as-a-template: 07634ce71b7ebda5
title_source: 5ac608aa42806d13
title_generated: 6e52ea675fe98e39
---

<!-- translation-section: introduction -->

# Plantillas de discusión

Las plantillas de discusión ayudan a tu grupo a iniciar las discusiones de la misma manera cada vez. Una plantilla puede incluir un título, contexto, etiquetas e instrucciones para la persona que inicia la discusión. También establece valores predeterminados, como si se debe notificar a todo el grupo y qué encuestas sugerir.

Cada nueva discusión en un grupo parte de una plantilla. Cuando alguien selecciona **Iniciar discusión**, Loomio muestra las plantillas del grupo. Incluso **Plantilla en blanco** es una plantilla, por lo que tu grupo también puede cambiar sus valores predeterminados.

Las plantillas son útiles para procesos que tu grupo repite, como revisiones de proyectos, procesos de asesoramiento, preparación de reuniones, decisiones de financiación o aprobación de documentos. La persona que inicia la discusión puede editarlo todo antes de iniciarla.

<!-- translation-section: how-templates-are-used -->

## Cómo se usan las plantillas

1. Un miembro selecciona **Iniciar discusión** en la página del grupo.
2. Loomio muestra las plantillas visibles del grupo. Cada una muestra su título y subtítulo.
3. El miembro selecciona una plantilla. Loomio abre el formulario de nueva discusión con los datos de la plantilla.
4. La ayuda de la plantilla aparece en la parte superior del formulario como orientación.
5. El miembro edita el título, el contexto, las etiquetas y la lista de invitaciones, y luego selecciona **Iniciar discusión**.

![Lista de plantillas de discusión del grupo que muestra la plantilla Solicitud de financiación para regatas](list.png)

Cambiar una plantilla solo afecta a las discusiones iniciadas después del cambio. Las discusiones ya iniciadas a partir de ella conservan su contenido y configuración.

<!-- translation-section: choose-who-is-notified-by-default -->

## Elige quién recibe notificaciones de forma predeterminada

La configuración **Invitar** controla a quién invita de forma predeterminada el formulario de nueva discusión. Tiene dos opciones:

- **Todos en el grupo**: el grupo aparece en el campo **Invitar** del formulario de discusión y todos los miembros reciben una notificación cuando se inicia la discusión.
- **Ninguno**: el campo **Invitar** empieza vacío. Nadie recibe una notificación a menos que el autor añada personas.

Las plantillas incluidas en Loomio, entre ellas **Plantilla en blanco**, usan **Todos en el grupo**. Si tu grupo no quiere que cada nueva discusión notifique a todos los miembros, edita las plantillas que usa tu grupo y establece **Invitar** en **Ninguno**.

![Formulario de nueva discusión rellenado previamente con la plantilla Solicitud de financiación para regatas](use.png)

El autor siempre puede cambiar la lista de invitaciones antes de iniciar la discusión. Puede quitar al grupo para no notificar a nadie o añadir a personas concretas. Esta configuración solo afecta a las notificaciones. Los miembros del grupo pueden seguir encontrando y leyendo la discusión en el grupo, sea cual sea la opción que elijas.

El grupo solo se añade a la lista de invitaciones cuando el autor tiene permiso para notificar a todo el grupo. Los admins del grupo y los moderadores siempre pueden hacerlo. Los miembros pueden hacerlo cuando [Los miembros pueden notificar a todos en el grupo](/en/user_manual/groups/settings/permissions#members-can-notify-everyone-in-the-group) está activado.

<!-- translation-section: template-settings -->

## Configuración de la plantilla

Los admins del grupo y los moderadores pueden editar una plantilla desde el menú de acciones que aparece junto a ella en la lista de plantillas. El formulario tiene estas opciones de configuración:

![Formulario de configuración de plantilla de discusión para Solicitud de financiación para regatas](form.png)

- **Título de la plantilla**: el nombre breve que aparece en la lista de plantillas.
- **Subtítulo de plantilla**: una línea que explica cuándo usar la plantilla.
- **Ayuda con la plantilla**: instrucciones que aparecen en la parte superior del formulario de nueva discusión. Úsala para explicar el proceso y enlazar a recursos. No forma parte de la discusión.
- **Grupo**: si la plantilla inicia una discusión en el grupo o una discusión directa. Una discusión directa solo es visible para las personas invitadas a ella.
- **Título predeterminado**: un título que se rellena en cada nueva discusión. El autor puede editarlo.
- **Título de ejemplo**: un ejemplo que aparece en el campo del título cuando está vacío. Úsalo cuando un título predeterminado no encaje en todas las discusiones.
- **Etiquetas**: etiquetas que se aplican a cada nueva discusión. El autor puede quitarlas.
- **Contexto**: el texto inicial de la discusión. Usa encabezados, preguntas o enlaces para orientar lo que escriben las personas.
- **Invitar**: si se invita a todos en el grupo de forma predeterminada. Consulta [Elige quién recibe notificaciones de forma predeterminada](#choose-who-is-notified-by-default).
- **Plantillas de encuestas**: encuestas sugeridas para este proceso. Se muestran en el formulario de nueva discusión. También aparecen primero cuando alguien inicia una encuesta en la discusión. No se inician automáticamente.
- **Solo una encuesta a la vez**: impide que se inicie otra encuesta hasta que se haya cerrado la actual. Esta opción está desmarcada de forma predeterminada en las nuevas plantillas.
- **Límite de longitud de los comentarios**: una longitud máxima opcional para los comentarios.
- **Solo los admins pueden añadir archivos adjuntos**: restringe la incorporación de nuevos archivos e imágenes dentro del texto a los admins del grupo, moderadores y admins del hilo en las discusiones iniciadas a partir de esta plantilla.

Usa un título predeterminado solo cuando vaya a seguir siendo adecuado. En caso contrario, escribe un título de ejemplo que anime al autor a nombrar la revisión, el período, el documento o la decisión concreta.

<!-- translation-section: example-bottle-trial-review -->

## Ejemplo: solicitud de financiación para regatas

All Hands Sailing Club usa una plantilla estándar cada vez que una flota solicita financiación para una regata. Su plantilla se titula "Solicitud de financiación para regatas" y tiene un título predeterminado. Añade la etiqueta "Regatas y financiación". Su contexto incluye una tabla de resumen del presupuesto y pide una verificación de reservas por parte de la tesorería antes de votar. Recomienda una toma de pulso seguida de Consentimiento.

Esto funciona como plantilla porque el propósito y la información que se analiza se mantienen en cada ciclo. Solo cambian las observaciones y las decisiones.

<!-- translation-section: create-a-template -->

## Crea una plantilla

Los admins del grupo y los moderadores pueden seleccionar **Nueva plantilla** en la lista de plantillas. Elige un ejemplo de la galería de Loomio o empieza con una plantilla en blanco, luego adáptala y guárdala.

Puedes buscar o filtrar la galería. Un ejemplo no se añade a tu grupo hasta que lo guardas.

<!-- translation-section: save-an-existing-discussion-as-a-template -->

### Guarda una discusión existente como plantilla

Selecciona **Guardar como plantilla** en el menú de acciones situado debajo del contexto de una discusión. La nueva plantilla conserva el título, el contexto, las etiquetas y la configuración del hilo de la discusión. Añade un subtítulo a la plantilla, revisa el contenido y selecciona **Guardar plantilla**. La plantilla guardada aparece en la lista de plantillas del grupo.

Los admins del grupo y los moderadores pueden usar esta acción. Los miembros también pueden usarla cuando está activado [Los miembros pueden crear plantillas](/en/user_manual/groups/settings/permissions#members-can-create-templates). La acción está disponible para las discusiones de un grupo.

<!-- translation-section: manage-the-template-list -->

## Gestiona la lista de plantillas

Cuando se crea un grupo, Loomio añade un conjunto de plantillas adecuadas al tipo de grupo. Al principio, solo son visibles **Plantilla en blanco** y **Discusión práctica**. Las demás están ocultas y los admins pueden mostrarlas.

Los admins del grupo y los moderadores pueden usar el menú de acciones junto a una plantilla para:

- editar su contenido y configuración;
- ocultarla en la lista de plantillas;
- volver a mostrarla desde **Plantillas ocultas**;
- cambiar el orden de las plantillas visibles (solo admins del grupo);
- exportarla como archivo JSON; o
- eliminarla.

Ocultar una plantilla la conserva para usarla más adelante. Eliminar una plantilla no elimina las discusiones iniciadas a partir de ella.

<!-- translation-section: share-templates-between-groups -->

## Comparte plantillas entre grupos

Selecciona **Exportar json** en el menú de acciones de una plantilla para descargarla como archivo. Para usarla en otro grupo, selecciona **Nueva plantilla** y luego **Importar json**. El formulario se abre con el contenido importado para que puedas revisarlo antes de guardarlo.

Los enlaces a plantillas de encuestas personalizadas no se incluyen en el archivo. Exporta e importa esas plantillas de encuestas por separado.

<!-- translation-section: let-members-create-templates -->

## Permite que los miembros creen plantillas

De forma predeterminada, solo los admins del grupo y los moderadores pueden crear y editar plantillas. Un admin del grupo puede activar [Los miembros pueden crear plantillas](/en/user_manual/groups/settings/permissions#members-can-create-templates) en **Configuración del grupo** → **Permisos**.

Cuando esta opción está activada, los miembros pueden crear plantillas de discusión y de encuesta y gestionar las plantillas que hayan creado. Los admins del grupo y los moderadores pueden gestionar cualquier plantilla personalizada del grupo. La plantilla de un miembro aparece en la lista de plantillas del grupo en cuanto se guarda, así que acuerda con tu grupo cómo nombrar y revisar las plantillas antes de activar este permiso.

<!-- translation-section: templates-for-non-members -->

## Plantillas para personas que no son miembros

Si **Los no miembros pueden iniciar debates** está activado, las personas ajenas al grupo eligen en la misma lista de plantillas. Su formulario de discusión nunca invita al grupo de forma predeterminada. Consulta [Recoge aportaciones privadas](/en/user_manual/discussions/private_submissions).

<!-- translation-section: related -->

## Contenido relacionado

- [Plantillas de encuestas](/en/user_manual/polls/poll_templates)
