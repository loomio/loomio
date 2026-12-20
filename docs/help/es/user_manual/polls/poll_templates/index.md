---
title: Plantillas de sondeo
source_revision: 71806cdae01715d0b92e9b60aa406876cea145fc
source_file: docs/help/en/user_manual/polls/poll_templates/index.md
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-21'
sections:
  introduction: c2a55b2c0f589e31
  who-can-manage-templates: 2f0ab3bdaf9d093a
  create-a-poll-template: 0fafc6275b6c9153
  template-title-subtitle-and-help: 5a3f6c78e32fb066
  voting-method: ebecce52dbc94749
  example-title-details-and-tags: 0f0d84a8b9b6ecb2
  response-options: 23c2535aeeb6fe69
  duration-and-settings: 97c3efd93eddffa0
  manage-the-template-list: 6cf67eb9842fc1b3
  save-a-poll-as-a-template: f7ef585046189deb
  start-a-new-template: 2befd7a648b200f3
  configure-the-template: 3c475f5b34fb061d
  edit-a-default-template: 1b5ee9581264bcc9
generated:
  introduction: 419cbefe34024663
  who-can-manage-templates: 03b8ad97797ecd2b
  create-a-poll-template: dbea0ec62c363542
  template-title-subtitle-and-help: fcbd55cf1d5f0295
  voting-method: 1b9fd2c7dd741f88
  example-title-details-and-tags: 0652eba8176a1f5c
  response-options: 30f13bf59d5de108
  duration-and-settings: 21616b2c90ea38c2
  manage-the-template-list: 680017e1166a6026
  save-a-poll-as-a-template: 4f23641b2b6f0a9d
  start-a-new-template: 8d4bfe0ac68a95a3
  configure-the-template: b476327afffa1755
  edit-a-default-template: b119b9af8f415a63
title_source: 114cca246e357304
title_generated: ab9dd5c48dbfb316
---

<!-- translation-section: introduction -->

# Plantillas de encuesta

Las plantillas de encuesta son puntos de partida reutilizables que aparecen cuando alguien selecciona **Iniciar una votación** o **Nuevo sondeo**. Una plantilla combina un método de votación con instrucciones, opciones de respuesta y ajustes predefinidos.

Usa esta página para configurar qué plantillas están disponibles para un grupo o crear una para tu propio proceso. Para elegir una plantilla para una votación concreta, consulta [Propuestas](../proposals/) o [Encuestas](../proposal_types/). Para facilitar un proceso de decisión completo, consulta [Tomar decisiones](/guides/making-decisions/).

Al iniciar una votación, elige una plantilla de la sección **Propuestas** o **Sondeos**.

La plantilla proporciona una introducción, contenido de ejemplo, opciones y ajustes. Revísalos y edítalos para tu decisión antes de iniciar la votación. Editar una nueva votación no modifica la plantilla.

<!-- translation-section: create-a-poll-template -->

## Crea una plantilla de encuesta

<!-- translation-section: save-a-poll-as-a-template -->

### Guardar como plantilla

Para reutilizar una propuesta o encuesta existente, abre su menú de acciones y selecciona **Guardar como plantilla**.

Las fechas de votación, los votantes, los votos, los resultados y la conclusión de la encuesta no se guardan en la plantilla.

<!-- translation-section: start-a-new-template -->

### Inicia una nueva plantilla

Abre la lista de plantillas y selecciona **Nueva plantilla**. Empieza con un ejemplo o una plantilla en blanco y luego elige el grupo que la usará.

![La lista de plantillas de encuesta con el botón Nueva plantilla resaltado](proposal_template_setting.png)

<!-- translation-section: edit-a-default-template -->

### Editar una plantilla predeterminada

Para adaptar una plantilla predeterminada como **Consentimiento**, abre el menú de acciones y selecciona **Editar plantilla**. Esta opción está disponible para los admins del grupo. Al guardar, se crea una plantilla personalizada para tu grupo y se oculta la versión predeterminada de la lista de plantillas del grupo.

<!-- translation-section: configure-the-template -->

## Configuración de la plantilla

Dale a la plantilla un nombre y un subtítulo que describan cuándo usarla. Ajusta los demás campos para que la plantilla esté lista para reutilizarse y luego selecciona **Guardar plantilla**. La plantilla aparecerá cuando alguien inicie una nueva propuesta o encuesta.

![El formulario de la plantilla de encuesta Moción de financiación de la regata con el título, el subtítulo, el texto de ayuda y el método de votación](poll_template_new.png)

En las encuestas independientes, **Solo los admins pueden añadir archivos adjuntos** permite que únicamente los admins del hilo y los admins del grupo añadan archivos nuevos e imágenes insertadas en el texto, incluso en las respuestas y sus réplicas. Las encuestas dentro de un hilo existente siguen la configuración de archivos adjuntos de ese hilo. Los cambios en una plantilla solo afectan a las encuestas futuras.

<!-- translation-section: template-title-subtitle-and-help -->

### Título, subtítulo y ayuda de la plantilla

Usa el título y el subtítulo para explicar cuándo elegir la plantilla. Incluye las instrucciones del proceso, las reglas de decisión y los enlaces a recursos en **Ayuda con la plantilla**.

<!-- translation-section: voting-method -->

### Método de votación

Elige qué necesitan expresar los participantes y cómo debe calcularse el resultado:

- **Propuesta**: responde a un enunciado usando posiciones definidas;
- **Opción múltiple**: selecciona una o varias opciones;
- **Encuesta de horario**: indica tu disponibilidad;
- **Asistencia al evento**: programa un evento y confirma quién asistirá;
- **Votación por puntos**: asigna una cantidad limitada de puntos;
- **Encuesta de puntuación**: puntúa cada opción en una escala;
- **Votación preferencial**: ordena las opciones según tus preferencias; y
- **Elección**: ordena los candidatos en una elección por voto único transferible (STV).

Cambiar el método de votación modifica los campos disponibles en la plantilla y la forma de calcular el resultado.

<!-- translation-section: example-title-details-and-tags -->

### Título, detalles y etiquetas de ejemplo

Usa indicaciones para el título y los detalles de ejemplo cuando cada votación necesite contenido diferente. Añade etiquetas de categoría predeterminadas solo cuando sean pertinentes cada vez que se use la plantilla.

<!-- translation-section: response-options -->

### Opciones de respuesta

Métodos como Propuesta y Opción múltiple te permiten configurar las opciones de respuesta. Selecciona el icono del lápiz junto a una opción para editar:

- **Nombre de la opción**: la etiqueta breve de la respuesta;
- **Icono**: su marcador visual;
- **Significado**: lo que comunica seleccionar la opción; y
- **Mensaje de motivo**: la pregunta que aparece cuando alguien explica su voto.

Define las opciones para que los participantes puedan distinguirlas sin tener que adivinar. Los significados deben corresponder a las reglas de decisión que tu grupo usa realmente.

<!-- translation-section: duration-and-settings -->

### Duración y ajustes

Establece una duración predeterminada adecuada para la mayoría de los usos de la plantilla. Quien crea la votación puede cambiar la hora de cierre de una votación concreta.

Usa **¿Quién puede votar?** para elegir qué audiencia queda preseleccionada en el paso 2 (**Votantes**) cada vez que alguien inicia una votación a partir de esta plantilla: **Todos en el grupo**, **Delegados** o **Solo personas seleccionadas**. Consulta [Gestionar votantes](../manage_voters/).

Otros ajustes predeterminados controlan la visibilidad de los resultados, la votación anónima, la [votación ponderada](../weighted_voting/), los requisitos para explicar el motivo del voto, los recordatorios, el [quórum](../quorum/), los [requisitos de proporción de votos](../vote_share_requirements/) y el comportamiento específico del método. Consulta [Ajustes de propuestas y encuestas](../settings/) para obtener más detalles.

<!-- translation-section: manage-the-template-list -->

## Gestión de plantillas

Usa el menú de acciones junto a una plantilla para:

- **Editar** su contenido reutilizable y sus valores predeterminados;
- **Mover** la plantilla a otra posición de la lista;
- **Esconder** la plantilla para que no aparezca cuando alguien inicia una votación; o
- **Eliminar** una plantilla personalizada que ya no se necesite.

![La lista de plantillas del grupo con el menú de acciones de Moción de financiación de la regata abierto](template_manage.png)

Selecciona **Mostrar plantillas ocultas** para revisar o restaurar las plantillas ocultas. Puedes ocultar o adaptar las plantillas predeterminadas para tu grupo, pero no puedes eliminarlas.

Modificar una plantilla no altera las propuestas ni las encuestas que ya se hayan iniciado a partir de ella.

<!-- translation-section: who-can-manage-templates -->

### Quién puede gestionar las plantillas

Los admins del grupo pueden crear y gestionar todas las plantillas de encuesta de su grupo. Pueden activar **Los miembros pueden crear plantillas** en **Configuración del grupo** → **Permisos**. Cuando esta opción está activada, los miembros pueden crear plantillas y gestionar las que han creado.
