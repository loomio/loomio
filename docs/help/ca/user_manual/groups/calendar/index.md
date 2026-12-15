---
sections:
  introduction: c62d8e3cee8cc5b6
  subscribe: 99fdec315afe95c0
  privacy-and-updates: 50c85f8702c6be2e
  views: 77d7b2f225208407
  dashboard-calendar: 5e0beeda3e15a79f
  external-calendars: 1979845bfc76490a
generated:
  introduction: fffb41f1fa980aad
  subscribe: 844739e8454051e8
  privacy-and-updates: 7a2bfd53d47420d2
  views: 86924d37db64bee8
  dashboard-calendar: ec443000c6ba5f00
  external-calendars: 79d9f2b17e8db4f9
title: Calendari
title_source: d5d0a30b517e3bea
title_generated: c47191f0abc5791f
source_revision: '0877617ebb64acf8d0c2de766cd4cc22f0e57e00'
source_file: docs/help/en/user_manual/groups/calendar/index.md
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-15'
---

<!-- translation-section: introduction -->

# Calendari del grup

La pestanya **Calendari** reuneix els esdeveniments pròxims del teu grup, les dates límit de votació, les dates de revisió de les conclusions i qualsevol calendari extern que connectin els admins del grup. Obre qualsevol entrada de Loomio per anar directament a aquella enquesta o conclusió.

![Calendari del grup en vista de mes](group_calendar.png)

El Calendari està desactivat per defecte perquè els grups que no el necessiten mantinguin una interfície més senzilla. Els admins del grup el poden activar en qualsevol moment a **Configuració → Funcionalitats** (consulta [Configuració del grup](/en/user_manual/groups/settings#group-features)).

<!-- translation-section: views -->

## Vistes del calendari i creació d'esdeveniments

Canvia entre les vistes **Mes**, **Setmana**, **Dia**, **Any** i **Pròxims** des de la barra d'eines.

- **Mes, Setmana i Dia** mostren les entrades amb hora i de tot el dia en la teva zona horària personal.
- **Any** mostra tots 12 mesos alhora amb punts de colors els dies que tenen entrades; selecciona qualsevol mes o dia per ampliar-lo.
- **Pròxims** llista les pròximes entrades cronològicament.

![Calendari del grup en vista d'any](group_calendar_year.png)

Els membres que poden iniciar enquestes poden triar **Crea un esdeveniment** directament des de la barra d'eines del calendari per programar un nou [esdeveniment](/en/user_manual/polls/events).

<!-- translation-section: dashboard-calendar -->

## Calendari del tauler de control

Si pertanys com a mínim a un grup amb el Calendari activat, també apareix una pestanya **Calendari** al teu **Tauler de control**. Combina esdeveniments, dates límit de votació, dates de revisió de les conclusions i calendaris externs connectats de tots els teus grups activats en una sola vista, etiquetats pel nom del grup.

![Calendari del tauler de control de tots els grups](dashboard_calendar.png)

<!-- translation-section: subscribe -->

## Subscriu-te des de la teva aplicació de calendari

Tria **Subscriu-me** al calendari del grup i copia l'enllaç del teu calendari personal per afegir-lo com a subscripció activa a la teva aplicació de calendari:

![Subscriu-te al calendari del grup](group_calendar_subscribe.png)

- **Google Calendar:** Al lloc web, tria **Altres calendaris → Des d'un URL** i enganxa l'enllaç.
- **Outlook:** Tria **Afegeix un calendari → Subscriu-te des del web** i enganxa l'enllaç.
- **Apple Calendar:** Tria **Arxiu → Nova subscripció a un calendari** i enganxa l'enllaç.

Subscriu-te mitjançant l'enllaç perquè els canvis futurs se sincronitzin automàticament. Importar un fitxer `.ics` descarregat crea una còpia puntual que no rebrà actualitzacions.

El canal de subscripció és de només lectura. Les seves entrades enllacen de nou a Loomio, on pots participar en discussions i decisions. Per confirmar l'assistència a un esdeveniment, respon a la seva invitació de calendari o [vota a l'enquesta de l'esdeveniment](/en/user_manual/polls/events#confirm-attendance-and-calendar-rsvp).

<!-- translation-section: external-calendars -->

## Calendaris externs

Els admins del grup poden mostrar esdeveniments de calendaris externs (com ara un Google Calendar compartit, reserves d'una sala comunitària o canals de dies festius) juntament amb l'activitat de Loomio als calendaris del grup i del tauler de control.

Tria **Calendaris externs** a la barra d'eines del calendari, posa un nom i un color al canal i enganxa un enllaç `.ics` `https://` o `webcal://`.

![Gestiona els calendaris externs](group_calendar_external.png)

- Els calendaris externs s'actualitzen automàticament en segon pla cada 30 minuts, i els admins poden activar una actualització manual en qualsevol moment.
- Els URL dels canals sovint contenen testimonis privats, de manera que només són visibles per als admins del grup. Els membres ordinaris veuen el nom del calendari i els seus esdeveniments.
- Els esdeveniments de calendaris externs són de només lectura a la interfície del calendari de Loomio i no es reexporten mai al canal de subscripció `.ics` sortint del teu grup.

<!-- translation-section: privacy-and-updates -->

## Privadesa i actualitzacions

Mantén privat l'enllaç de subscripció del teu calendari personal: qualsevol persona amb l'enllaç pot llegir els detalls del calendari que exporta, inclòs el teu proveïdor de calendari. El canal conté només l'activitat a la qual tens accés actualment en aquest grup i omet les adreces electròniques dels participants, els vots i el contingut de les discussions.

Pots restablir l'enllaç en qualsevol moment des del quadre de diàleg **Subscriu-me**. L'enllaç antic deixa de funcionar immediatament i hauràs de subscriure-t'hi de nou amb el nou enllaç. Si abandones el grup, perds l'accés o desactives el Calendari, s'atura la recuperació futura del canal; les còpies que la teva aplicació de calendari ja tingui a la memòria cau hi poden romandre fins que s'eliminin.

La teva aplicació de calendari controla amb quina freqüència actualitza els canals subscrits, de manera que els canvis poden trigar a aparèixer. Continua confiant en les invitacions d'esdeveniments i les notificacions de Loomio per a les actualitzacions urgents.
