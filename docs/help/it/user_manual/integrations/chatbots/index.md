---
title: Integrazioni di chat
source_revision: d5292319e5aec268f9803c3573f75f68c894a0f5
source_file: docs/help/en/user_manual/integrations/chatbots/index.md
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-18'
sections:
  introduction: 46c095b75ad63f90
  what-it-looks-like-in-chat: 78614682ad80d1ef
  generate-a-webhook-url: ededdedfffbe6bcb
  set-up-a-chat-integration: 5ebbcc602e331061
  invite-to-poll: 611f636522ff3123
  automatic-notifications: f7f9d1423c621f05
generated:
  introduction: 365c87bc34b4caa4
  what-it-looks-like-in-chat: e82183b5e5632263
  generate-a-webhook-url: 9b59d0929d235fa2
  set-up-a-chat-integration: 76309432e091a8a5
  invite-to-poll: 823b29f5a82e53ca
  automatic-notifications: 06cd48172605c5a9
title_source: 0eca19d30c6d7d3c
title_generated: e4b2042ae11650a1
---

<!-- translation-section: introduction -->

# Integrazioni di chat

Loomio può inviare notifiche alla tua chat.

Gli strumenti di chat e Loomio funzionano bene insieme. Usa la chat per conversazioni rapide e aggiornamenti tempestivi. Sposta gli argomenti importanti su Loomio quando le persone hanno bisogno di tempo per partecipare, quando occorre prendere una decisione o quando il gruppo ha bisogno di una documentazione duratura.

Loomio supporta Slack, Discord, Microsoft Teams, Matrix e Mattermost.

Puoi inviare notifiche alla tua chat manualmente ogni volta che inviti persone a una conversazione o a un sondaggio. Puoi anche configurare notifiche automatiche per eventi specifici, per esempio quando qualcuno avvia una discussione.

<!-- translation-section: what-it-looks-like-in-chat -->

## Come appare nella chat

![Esempio di una notifica di Loomio pubblicata in un canale Slack](chatbot_in_slack.png)

<!-- translation-section: generate-a-webhook-url -->

## Collega il tuo servizio di chat

Segui la guida del tuo servizio di chat per ottenere un URL webhook (oppure, per Matrix, un token di accesso del bot e l'ID della stanza):

- [Slack](../slack/)
- [Microsoft Teams](../microsoft_teams/)
- [Discord](../discord/)
- [Matrix](../matrix/)
- [Mattermost](../mattermost/)

Puoi anche collegare altri servizi che accettano webhook in ingresso con formattazione HTML o Markdown, come Zapier o Rocket.Chat. Scegli l'integrazione di chat **Mattermost** in Loomio e inserisci il tuo URL webhook personalizzato.

<!-- translation-section: set-up-a-chat-integration -->

## Configura un'integrazione di chat

Devi essere un amministratore del gruppo per aggiungere o modificare le integrazioni di chat.

1. Dopo aver configurato il tuo servizio di chat (vedi sopra), apri **Configurazione** nella pagina del tuo gruppo in Loomio e seleziona **Integrazioni di chat**.
2. Aggiungi una nuova integrazione di chat per il tuo servizio, inserisci un nome (per esempio "All Hands Sailing Club chat") e incolla l'URL webhook.

   ![Il modulo di integrazione di chat che mostra il nome, l'URL webhook e le caselle di controllo per le notifiche automatiche](loomio-chatbot-form.png)

3. Seleziona gli eventi per cui vuoi inviare notifiche automatiche, oppure lasciali deselezionati se vuoi inviare notifiche solo manualmente, poi salva. Puoi modificare queste impostazioni in qualsiasi momento.

<!-- translation-section: invite-to-poll -->

### Invia una notifica manualmente

Per inviare alla tua chat una notifica su un sondaggio o una discussione, apri l'elemento e seleziona **Invita** (o un'altra azione di notifica come **Condividi risultati**, **Ricorda di votare** o **Sondaggio modificato**). Seleziona la tua integrazione di chat dall'elenco dei destinatari e invia la notifica.

![La finestra Gestisci elettori con un'integrazione di chat selezionata come destinatario e un messaggio di notifica pronto per l'invio](invite_to_vote_2.png)

<!-- translation-section: automatic-notifications -->

### Notifiche automatiche

Per inviare una notifica ogni volta che si verifica un evento specifico, modifica l'integrazione di chat e seleziona quell'evento.
