---
sections:
  introduction: c62d8e3cee8cc5b6
  subscribe: 99fdec315afe95c0
  privacy-and-updates: 50c85f8702c6be2e
  views: 77d7b2f225208407
  dashboard-calendar: 5e0beeda3e15a79f
  external-calendars: 1979845bfc76490a
generated:
  introduction: 497ce1d074041e71
  subscribe: 9dd14d62448a1e70
  privacy-and-updates: a8e1127ebd7255d3
  views: 616d9b6107fdaef1
  dashboard-calendar: dcd06ac9faaa0e5f
  external-calendars: 508036052adfb662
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

# Calendario del gruppo

La scheda **Calendario** raccoglie gli Eventi in programma del tuo gruppo, le scadenze di voto, le date di revisione delle conclusioni e tutti i calendari esterni collegati dagli amministratori del gruppo. Apri qualsiasi voce di Loomio per passare direttamente a quel sondaggio o a quella conclusione.

![Calendario del gruppo nella vista Mese](group_calendar.png)

Il Calendario è disattivato per impostazione predefinita, così i gruppi che non ne hanno bisogno mantengono un'interfaccia più semplice. Gli amministratori del gruppo possono attivarlo in qualsiasi momento in **Impostazioni → Funzionalità** (vedi [Impostazioni del gruppo](/en/user_manual/groups/settings#group-features)).

<!-- translation-section: views -->

## Viste del calendario e creazione di eventi

Passa tra le viste **Mese**, **Settimana**, **Giorno**, **Anno** e **Prossimi** dalla barra degli strumenti.

- **Mese, Settimana e Giorno** mostrano le voci con orario e quelle per l'intera giornata nel tuo fuso orario personale.
- **Anno** mostra tutti i 12 mesi contemporaneamente con puntini colorati nei giorni che contengono voci; seleziona qualsiasi mese o giorno per ingrandirlo.
- **Prossimi** elenca le voci in programma in ordine cronologico.

![Calendario del gruppo nella vista Anno](group_calendar_year.png)

I membri che possono avviare sondaggi possono scegliere **Crea evento** direttamente dalla barra degli strumenti del calendario per programmare un nuovo [Evento](/en/user_manual/polls/events).

<!-- translation-section: dashboard-calendar -->

## Calendario della dashboard

Se appartieni ad almeno un gruppo con il Calendario attivato, nella tua **Dashboard** appare anche una scheda **Calendario**. Combina gli Eventi, le scadenze di voto, le date di revisione delle conclusioni e i calendari esterni collegati di tutti i tuoi gruppi abilitati in un'unica vista, etichettati con il nome del gruppo.

![Calendario della dashboard tra i gruppi](dashboard_calendar.png)

<!-- translation-section: subscribe -->

## Iscriviti nella tua app calendario

Scegli **Iscriviti** nel calendario del gruppo, quindi copia il link del tuo calendario personale per aggiungerlo come iscrizione attiva nella tua app calendario:

![Iscriviti al calendario del gruppo](group_calendar_subscribe.png)

- **Google Calendar:** Sul sito web, scegli **Altri calendari → Da URL** e incolla il link.
- **Outlook:** Scegli **Aggiungi calendario → Sottoscrivi dal Web** e incolla il link.
- **Apple Calendar:** Scegli **File → Nuova iscrizione a calendario** e incolla il link.

Iscriviti usando il link in modo che le modifiche future si sincronizzino automaticamente. L'importazione di un file `.ics` scaricato crea un'istantanea una tantum che non riceverà aggiornamenti.

Il feed di iscrizione è di sola lettura. Le sue voci rimandano a Loomio, dove puoi partecipare a discussioni e decisioni. Per confermare la partecipazione a un Evento, rispondi al relativo invito di calendario o [vota nel sondaggio dell'Evento](/en/user_manual/polls/events#confirm-attendance-and-calendar-rsvp).

<!-- translation-section: external-calendars -->

## Calendari esterni

Gli amministratori del gruppo possono mostrare gli eventi di calendari esterni (come un Google Calendar condiviso, prenotazioni di sale comuni o feed di festività pubbliche) insieme al lavoro di Loomio nei calendari del gruppo e della dashboard.

Scegli **Calendari esterni** dalla barra degli strumenti del calendario, assegna al feed un nome e un colore e incolla un link `.ics` `https://` o `webcal://`.

![Gestisci i calendari esterni](group_calendar_external.png)

- I calendari esterni si aggiornano automaticamente in background ogni 30 minuti e gli amministratori possono avviare un aggiornamento manuale in qualsiasi momento.
- Gli URL dei feed contengono spesso token privati, quindi sono visibili solo agli amministratori del gruppo. I membri normali vedono il nome del calendario e i suoi eventi.
- Gli eventi dei calendari esterni sono di sola lettura nell'interfaccia del calendario di Loomio e non vengono mai riesportati nel feed di iscrizione `.ics` in uscita del tuo gruppo.

<!-- translation-section: privacy-and-updates -->

## Privacy e aggiornamenti

Mantieni privato il link di iscrizione del tuo calendario personale: chiunque abbia il link può leggere i dettagli del calendario che esporta, incluso il tuo fornitore del calendario. Il feed contiene solo il lavoro a cui puoi attualmente accedere in quel gruppo e omette gli indirizzi email dei partecipanti, i voti e il contenuto delle discussioni.

Puoi reimpostare il tuo link in qualsiasi momento dalla finestra di dialogo **Iscriviti**. Il vecchio link smette di funzionare immediatamente e dovrai iscriverti nuovamente con quello nuovo. Lasciare il gruppo, perdere l'accesso o disattivare il Calendario interrompe il recupero futuro del feed; le copie già memorizzate nella cache dalla tua app calendario possono rimanere lì fino alla rimozione.

La tua app calendario controlla la frequenza di aggiornamento dei feed sottoscritti, quindi le modifiche possono richiedere tempo per apparire. Continua a fare affidamento sugli inviti agli Eventi e sulle notifiche di Loomio per gli aggiornamenti urgenti.
