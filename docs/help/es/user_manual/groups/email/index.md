---
title: Iniciar hilos por correo electrónico
source_revision: d0dcdcc1f030f43de8892459818dea2526e7b19d
source_file: docs/help/en/user_manual/groups/email/index.md
translated:
  provider: codex/gemini-4-neon-low
  'on': '2027-01-03'
sections:
  introduction: 948c5e493211955f
  preventing-unauthorized-emails: 147ba98aecb5d9d5
generated:
  introduction: 3cd9f723beec74ab
  preventing-unauthorized-emails: 3e9c7b45cbbb9129
title_source: 237fd6ba6dc97991
title_generated: dc335b4429e42915
needs_review:
  introduction: check the interface label "**Configuración **" for "**Settings**"
  preventing-unauthorized-emails: check the interface label "**Configuración **" for "**Settings**"; check the interface label "**Aprobar **" for "**Approve**"
---

<!-- translation-section: introduction -->

# Iniciar hilos por correo electrónico

Cada grupo de Loomio tiene una dirección de correo electrónico a la que puedes enviar o reenviar correos para iniciar un nuevo hilo.

Abre **Configuración** en la página del grupo y selecciona **Iniciar hilos por correo electrónico** (o visita `/<your-group-handle>/settings/email`) para ver y copiar la dirección.

![Ubicación de Iniciar hilos por correo electrónico en Configuración en la página del grupo](email_email_button.png)

Cuando envías o reenvías un correo a esta dirección, Loomio crea un nuevo hilo de discusión en el grupo. El asunto del correo se convierte en el título del hilo, el cuerpo se convierte en la descripción del hilo y se incluyen los archivos adjuntos. Enviar un correo a esta dirección siempre inicia un hilo de discusión en lugar de una encuesta.

Loomio relaciona la dirección del campo "De" del correo con un miembro del grupo y establece a ese miembro como autor del hilo.

Para cambiar o acortar la dirección, un admin del grupo puede editar el identificador del grupo en [Perfil del grupo](/en/user_manual/groups/settings/profile#handle).

<!-- translation-section: preventing-unauthorized-emails -->

## Evitar correos no autorizados

Para evitar que personas que no son miembros inicien hilos, Loomio exige que la dirección del campo "De" de un correo entrante coincida con la dirección de correo electrónico de un miembro del grupo o con un alias aprobado para ese grupo.

Si alguien envía un correo desde una dirección no reconocida, Loomio retiene el correo y avisa a los admins del grupo. En la página **Configuración** → **Iniciar hilos por correo electrónico** del grupo, los admins del grupo ven **Correos electrónicos inéditos** y **Alias y direcciones ignoradas**. Selecciona un correo retenido y elige **Aprobar** para liberarlo y añadir la dirección del remitente como alias de un miembro del grupo, o selecciona uno o más correos y elige **Dirección de bloque** para rechazar futuros correos de esas direcciones.

Una vez que se aprueba un alias para un grupo, los futuros correos de esa dirección inician hilos inmediatamente. Los admins del grupo pueden eliminar un alias o desbloquear una dirección en cualquier momento desde **Alias y direcciones ignoradas** en la misma página.

![Botones Aprobar y Dirección de bloque en la barra de acciones para un correo seleccionado de una dirección no reconocida](email_unreleased_emails.png)
