---
sections:
  introduction: c62d8e3cee8cc5b6
  subscribe: 99fdec315afe95c0
  privacy-and-updates: 50c85f8702c6be2e
  views: 77d7b2f225208407
  dashboard-calendar: 5e0beeda3e15a79f
  external-calendars: 1979845bfc76490a
generated:
  introduction: ac6da922da9a2a2f
  subscribe: c4ebc0bef9e2289c
  privacy-and-updates: 8217e465b4e011da
  views: 45efbeae925977c6
  dashboard-calendar: bfc319de7d8145a2
  external-calendars: 3cbf71c44daa33c2
title: Calendario
title_source: d5d0a30b517e3bea
title_generated: 68de201e0ef3fd85
source_revision: '0877617ebb64acf8d0c2de766cd4cc22f0e57e00'
source_file: docs/help/en/user_manual/groups/calendar/index.md
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-15'
---

<!-- translation-section: introduction -->

# Calendario del grupo

La pestaña **Calendario** reúne los próximos eventos de tu grupo, los plazos de votación, las fechas de revisión de conclusiones y cualquier calendario externo que conecten los admins del grupo. Abre cualquier entrada de Loomio para ir directamente a esa encuesta o conclusión.

![Calendario del grupo en vista Mes](group_calendar.png)

El calendario está desactivado de forma predeterminada para que los grupos que no lo necesitan mantengan una interfaz más sencilla. Los admins del grupo pueden activarlo en cualquier momento en **Configuración → Funcionalidades** (consulta [Configuración del grupo](/en/user_manual/groups/settings#group-features)).

<!-- translation-section: views -->

## Vistas del calendario y creación de eventos

Cambia entre las vistas **Mes**, **Semana**, **Día**, **Año** y **Próximos** desde la barra de herramientas.

- **Mes, Semana y Día** muestran entradas con horario y de todo el día en tu zona horaria personal.
- **Año** muestra los 12 meses a la vez con puntos de colores en los días que tienen entradas; selecciona cualquier mes o día para acercarlo.
- **Próximos** enumera las próximas entradas en orden cronológico.

![Calendario del grupo en vista Año](group_calendar_year.png)

Los miembros que pueden iniciar encuestas pueden elegir **Crear evento** directamente desde la barra de herramientas del calendario para programar un nuevo [evento](/en/user_manual/polls/events).

<!-- translation-section: dashboard-calendar -->

## Calendario del panel

Si perteneces al menos a un grupo con el calendario activado, también aparece una pestaña **Calendario** en tu **Panel**. Combina eventos, plazos de votación, fechas de revisión de conclusiones y calendarios externos conectados de todos tus grupos habilitados en una sola vista, etiquetados por nombre del grupo.

![Calendario del panel entre grupos](dashboard_calendar.png)

<!-- translation-section: subscribe -->

## Suscríbete en tu aplicación de calendario

Elige **Subscribirse** en el calendario del grupo y luego copia tu enlace personal del calendario para agregarlo como una suscripción en vivo en tu aplicación de calendario:

![Subscribirse al calendario del grupo](group_calendar_subscribe.png)

- **Google Calendar:** En el sitio web, elige **Otros calendarios → Desde una URL** y pega el enlace.
- **Outlook:** Elige **Agregar calendario → Suscribirse desde la web** y pega el enlace.
- **Apple Calendar:** Elige **Archivo → Nueva suscripción a un calendario** y pega el enlace.

Suscríbete usando el enlace para que los cambios futuros se sincronicen automáticamente. Importar un archivo `.ics` descargado crea una copia fija única que no recibirá actualizaciones.

El feed de suscripción es de solo lectura. Sus entradas enlazan de vuelta a Loomio, donde puedes participar en discusiones y decisiones. Para confirmar tu asistencia a un evento, responde a su invitación de calendario o [vota en la encuesta del evento](/en/user_manual/polls/events#confirm-attendance-and-calendar-rsvp).

<!-- translation-section: external-calendars -->

## Calendarios externos

Los admins del grupo pueden mostrar eventos de calendarios externos (como un Google Calendar compartido, reservas de una sala comunitaria o feeds de días festivos) junto con la actividad de Loomio en los calendarios del grupo y del panel.

Elige **Calendarios externos** desde la barra de herramientas del calendario, dale un nombre y un color al feed y pega un enlace `.ics` con `https://` o `webcal://`.

![Administrar calendarios externos](group_calendar_external.png)

- Los calendarios externos se actualizan automáticamente en segundo plano cada 30 minutos y los admins pueden iniciar una actualización manual en cualquier momento.
- Las URL de los feeds suelen contener tokens privados, por lo que solo son visibles para los admins del grupo. Los miembros comunes ven el nombre del calendario y sus eventos.
- Los eventos de calendarios externos son de solo lectura en la interfaz del calendario de Loomio y nunca se vuelven a exportar en el feed de suscripción `.ics` saliente de tu grupo.

<!-- translation-section: privacy-and-updates -->

## Privacidad y actualizaciones

Mantén en privado tu enlace personal de suscripción al calendario: cualquier persona con el enlace puede leer los detalles del calendario que exporta, incluido tu proveedor de calendario. El feed contiene solo la actividad a la que puedes acceder actualmente en ese grupo y omite las direcciones de correo electrónico de los participantes, los votos y el contenido de las discusiones.

Puedes restablecer tu enlace en cualquier momento desde el cuadro de diálogo **Subscribirse**. El enlace anterior deja de funcionar de inmediato y tendrás que suscribirte de nuevo con el nuevo. Salir del grupo, perder el acceso o desactivar el calendario detiene futuras consultas del feed; las copias que ya estén en caché en tu aplicación de calendario pueden permanecer allí hasta que las elimines.

Tu aplicación de calendario controla con qué frecuencia actualiza los feeds suscritos, por lo que los cambios pueden tardar en aparecer. Sigue confiando en las invitaciones a eventos y las notificaciones de Loomio para las actualizaciones urgentes.
