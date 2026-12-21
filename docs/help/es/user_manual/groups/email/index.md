---
title: Dirección de correo electrónico
source_revision: 4b9b6ff229566ea03eb7e82e56e253145d4aeb91
source_file: docs/help/en/user_manual/groups/email/index.md
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-20'
sections:
  introduction: e70a3cdc7f72aa5c
  preventing-unauthorized-emails: e58e75c9c03f2c86
generated:
  introduction: 2b8f069dd226c8e3
  preventing-unauthorized-emails: 3d4d73dabf3dcb5c
title_source: f2488fd4ef4adbc6
title_generated: 8bd6a0c76042ef57
needs_review:
  introduction: check the interface label "**Configuración **" for "**Settings**"
  preventing-unauthorized-emails: check the interface label "**Aprobar **" for "**Approve**"
---

<!-- translation-section: introduction -->

# Dirección de correo electrónico del grupo

Cada grupo de Loomio tiene su propia dirección de correo electrónico. Puedes enviar o reenviar un correo a esta dirección para iniciar un nuevo hilo en el grupo.

Puedes encontrar la dirección de correo electrónico del grupo en **Configuración** en la página del grupo:

![Ubicación de la dirección de correo electrónico en Configuración en la página del grupo](email_email_button.png)

Cuando envías un correo a esta dirección, Loomio crea un nuevo hilo. El asunto del correo se convierte en el título del hilo, el cuerpo se convierte en la descripción del hilo y los archivos adjuntos se añaden al hilo.

Loomio utiliza la dirección del campo "De" del correo para identificar al remitente como miembro del grupo y establecerlo como autor del hilo.

<!-- translation-section: preventing-unauthorized-emails -->

## Evitar correos no autorizados

Para evitar que personas que no son miembros inicien hilos, Loomio exige que la dirección del campo "De" de un correo entrante coincida con la dirección de correo electrónico de un miembro del grupo.

Si un miembro envía un correo desde una dirección no reconocida, Loomio retiene el correo y avisa a los admins del grupo. En la página **Correos recibidos** del grupo, haz clic en un correo retenido para seleccionarlo y luego elige **Aprobar** para añadir la dirección como alias de ese miembro, o selecciona uno o más correos y elige **Dirección de bloque** para rechazar los correos posteriores de esas direcciones.

Una vez añadido el alias, los futuros correos de esa dirección inician hilos inmediatamente.

![Botones Aprobar y Dirección de bloque en la barra de acciones para un correo seleccionado de una dirección no reconocida](email_unreleased_emails.png)
