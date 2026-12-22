---
sections:
  introduction: 958c4c9b9649f597
  schedule: bd69f316d2f0152c
  attendance: 9eb0de5f3b42648c
  changes: 12720ea0a416ae43
generated:
  introduction: 37277496e775308c
  schedule: 4d01a28e86217eb6
  attendance: c4cc55f9ee5536cc
  changes: 8ca7fce7582bc5eb
title: Asistencia al evento
title_source: f9d5e50989eec0cc
title_generated: f48a554198db7d0c
source_revision: dbb3f4168778610efb3452d3a1bfa4e2796ca9de
source_file: docs/help/en/user_manual/polls/events/index.md
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-22'
---

<!-- translation-section: introduction -->

# Eventos

Usa **Asistencia al evento** para programar un evento y confirmar quién asistirá. Los Eventos incluyen integración directa con calendarios: las personas invitadas reciben invitaciones de calendario estándar (`.ics`) y pueden aceptar, marcar como tentativo o rechazar directamente desde su aplicación de calendario, o responder en Loomio con **Voy**, **Quizás** o **No asiste**.

Elige **Asistencia al evento** al iniciar una encuesta, elige **Crear evento** desde el [calendario del grupo o del panel](/en/user_manual/groups/calendar), o elige **Crear un evento** en la [conclusión de una encuesta de horario](/en/user_manual/polls/meeting_polls#share-an-outcome). Una encuesta de horario encuentra el mejor momento; un Evento pide a las personas que confirmen su asistencia a la hora elegida.

<!-- translation-section: schedule -->

## Programar un evento

![Programar un evento](event_form.png)

Dale al Evento un título, hora de inicio y de finalización, y una ubicación o enlace de reunión. Elige la zona horaria del evento o selecciona **Todo el día** para un evento que dure uno o más días completos. Establece una fecha límite para responder; por defecto, la asistencia se cierra cuando comienza el evento.

Los Eventos usan los mismos permisos que otras encuestas. Las personas que pueden iniciar encuestas pueden crear Eventos, y los admins del hilo pueden editarlos o cancelarlos. Las respuestas de asistencia llevan nombre y tienen el mismo peso.

<!-- translation-section: attendance -->

## Confirmar asistencia y respuesta desde el calendario

![Confirmar asistencia en una encuesta de Evento](event_attendance.png)

Invita a las personas usando los controles de votantes del Evento. Cada persona invitada recibe una invitación de calendario estándar que funciona con Google Calendar, Apple Calendar (iCloud), Outlook y Microsoft 365, Fastmail, Proton Mail, Yahoo, Zoho y otras aplicaciones de calendario que admiten respuestas por correo electrónico (iMIP).

Cuando alguien responde en su aplicación de calendario, Loomio registra automáticamente su voto:

- **Aceptar** registra **Voy**.
- **Tentativo / Quizás** registra **Quizás**.
- **Rechazar** registra **No asiste**.

Las personas también pueden responder o cambiar su respuesta directamente en Loomio usando las opciones **Voy**, **Quizás** y **No asiste**. Si una aplicación de calendario no envía respuestas por correo electrónico, usa el enlace de la invitación para responder en Loomio.

**Sin respuesta** significa que Loomio no tiene una respuesta de asistencia de esa persona. No indica si recibió o leyó la invitación. La información de entrega del correo electrónico es independiente de la asistencia.

La asistencia aparece en tres grupos —**Voy**, **Quizás** y **No asiste**—, cada uno mostrando un recuento y los avatares de los participantes, con los nombres al pasar el cursor o enfocar. Elige **Mostrar más** para cargar avatares adicionales en grupos más grandes. **Sin respuesta** aparece por separado debajo.

<!-- translation-section: changes -->

## Cambiar o cancelar un evento

Editar el título, la ubicación, los detalles o el horario del evento envía invitaciones de calendario actualizadas a todas las personas que recibieron una anteriormente, actualizando la entrada en su aplicación de calendario. Un cambio en la hora de inicio o de finalización solicita nuevas confirmaciones de asistencia.

Elige **Cancelar evento** para cancelar el evento y enviar cancelaciones de calendario para que el evento quede marcado como cancelado en los calendarios de las personas invitadas. Cerrar la asistencia antes de tiempo detiene las respuestas mientras mantiene el evento programado.

Si cambias tu dirección de correo electrónico en Loomio, tus direcciones personales de invitación de calendario rotan automáticamente para que las respuestas sigan coincidiendo con tu dirección de correo electrónico actual.

Los Eventos también aparecen en los [calendarios del grupo y del panel](/en/user_manual/groups/calendar). Suscribirse a un calendario de grupo permite a las personas seguir el trabajo próximo; igualmente responden a cada Evento (en Loomio o mediante su invitación de calendario) para confirmar su asistencia.
