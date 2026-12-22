---
sections:
  introduction: 958c4c9b9649f597
  schedule: bd69f316d2f0152c
  attendance: 9eb0de5f3b42648c
  changes: 12720ea0a416ae43
generated:
  introduction: 957c48c16f68fb78
  schedule: b8459b0eb2d60edf
  attendance: 563368e2e2663ba9
  changes: 1bf38cb76a048138
title: RSVP evento
title_source: f9d5e50989eec0cc
title_generated: 9e44a2346d391056
source_revision: dbb3f4168778610efb3452d3a1bfa4e2796ca9de
source_file: docs/help/en/user_manual/polls/events/index.md
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-22'
---

<!-- translation-section: introduction -->

# Eventi

Usa **RSVP evento** per programmare un evento e confermare chi parteciperà. Gli Eventi includono un'integrazione completa con il calendario: gli invitati ricevono inviti di calendario standard (`.ics`) e possono accettare, indicare una risposta provvisoria o rifiutare direttamente dalla propria app di calendario, oppure rispondere in Loomio con **Partecipo**, **Forse** o **Non partecipa**.

Scegli **RSVP evento** quando avvii un sondaggio, scegli **Crea evento** dal [calendario del gruppo o della dashboard](/en/user_manual/groups/calendar) oppure scegli **Crea un evento** nella [conclusione di un sondaggio appuntamento](/en/user_manual/polls/meeting_polls#share-an-outcome). Un sondaggio appuntamento trova l'orario migliore; un Evento chiede alle persone di confermare la partecipazione all'orario scelto.

<!-- translation-section: schedule -->

## Programma un evento

![Programma un evento](event_form.png)

Assegna all'Evento un titolo, gli orari di inizio e fine e un luogo o un link alla riunione. Scegli il fuso orario dell'evento oppure seleziona **Tutto il giorno** per un evento che dura uno o più giorni interi. Imposta una scadenza per le risposte; per impostazione predefinita, la conferma di partecipazione si chiude all'inizio dell'evento.

Gli Eventi usano gli stessi permessi degli altri sondaggi. Le persone che possono avviare sondaggi possono creare Eventi, e gli amministratori della conversazione possono modificarli o annullarli. Le risposte di partecipazione sono nominative e hanno tutte lo stesso peso.

<!-- translation-section: attendance -->

## Conferma la partecipazione e RSVP dal calendario

![Conferma la partecipazione a un sondaggio Evento](event_attendance.png)

Invita le persone usando i controlli degli elettori dell'Evento. Ogni invitato riceve un invito di calendario standard che funziona con Google Calendar, Apple Calendar (iCloud), Outlook e Microsoft 365, Fastmail, Proton Mail, Yahoo, Zoho e altre app di calendario che supportano le risposte via email (iMIP).

Quando qualcuno risponde nella propria app di calendario, Loomio registra automaticamente il suo voto:

- **Accetta** registra **Partecipo**.
- **Provvisorio / Forse** registra **Forse**.
- **Rifiuta** registra **Non partecipa**.

Le persone possono anche rispondere o modificare la propria risposta direttamente in Loomio usando le opzioni **Partecipo**, **Forse** e **Non partecipa**. Se un'app di calendario non invia risposte via email, usa il link nell'invito per rispondere in Loomio.

**Nessuna risposta** significa che Loomio non ha alcuna risposta di partecipazione da parte di quella persona. Non indica se ha ricevuto o letto l'invito. Le informazioni sul recapito delle email sono separate dalla partecipazione.

La partecipazione viene mostrata in tre gruppi — **Partecipo**, **Forse** e **Non partecipa** — ciascuno con un conteggio e gli avatar dei partecipanti, con i nomi visibili al passaggio del cursore o con il focus. Scegli **Mostra di più** per caricare altri avatar per i gruppi più numerosi. **Nessuna risposta** appare separatamente sotto.

<!-- translation-section: changes -->

## Modifica o annulla un evento

La modifica del titolo, del luogo, dei dettagli o del programma dell'evento invia inviti di calendario aggiornati a tutti coloro che ne avevano già ricevuto uno, aggiornando la voce nella loro app di calendario. Una modifica all'orario di inizio o di fine richiede nuove conferme di partecipazione.

Scegli **Annulla evento** per annullare l'evento e inviare gli annullamenti del calendario in modo che l'evento venga segnato come annullato nei calendari degli invitati. Chiudere in anticipo la partecipazione interrompe le risposte mantenendo l'evento programmato.

Se cambi il tuo indirizzo email in Loomio, i tuoi indirizzi personali per gli inviti di calendario ruotano automaticamente in modo che le risposte continuino a corrispondere al tuo indirizzo email attuale.

Gli Eventi appaiono anche nei [calendari del gruppo e della dashboard](/en/user_manual/groups/calendar). Iscriversi a un calendario del gruppo permette alle persone di seguire le attività imminenti; devono comunque rispondere a ciascun Evento (in Loomio o tramite il relativo invito di calendario) per confermare la partecipazione.
