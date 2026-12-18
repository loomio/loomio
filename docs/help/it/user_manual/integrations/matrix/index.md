---
title: Matrix
source_revision: d5292319e5aec268f9803c3573f75f68c894a0f5
source_file: docs/help/en/user_manual/integrations/matrix/index.md
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-18'
sections:
  introduction: 05db94a7441846a1
generated:
  introduction: a1d0db293b216107
title_source: 76a2171c057b730f
title_generated: 76a2171c057b730f
---

<!-- translation-section: introduction -->

# Integrazione con Matrix

Loomio può inviare notifiche a una stanza Matrix quando vengono create nuove discussioni e nuovi sondaggi, pubblicati commenti, espressi voti e pubblicate conclusioni. Devi essere un amministratore del gruppo per aggiungere un'integrazione di chat.

A differenza delle altre integrazioni di chat di Loomio, Matrix non usa un webhook. Loomio si connette tramite un account utente Matrix che funge da bot e pubblica messaggi formattati nella tua stanza.

Questa guida usa il client Element.

---

1. Crea un account utente Matrix per Loomio, accedi con questo account in Element e invitalo nella stanza Matrix in cui vuoi ricevere le notifiche. Mantieni aperta questa sessione: uscire dall'account invalida il token di accesso.

2. Nel tuo gruppo Loomio, apri **Configurazione**, seleziona **Integrazioni di chat** e aggiungi un'integrazione di chat **Matrix**.

   ![Il modulo di integrazione di chat Matrix con i campi nome, URL dell'homeserver, token di accesso e ID della stanza](loomio-matrix-bot-form.png)

3. In Element, apri il menu dell'account del bot e seleziona **Tutte le impostazioni**.

   ![Menu delle impostazioni di Matrix](matrix-settings-menu.png)

4. Apri **Aiuto e informazioni** e scorri fino alla sezione **Avanzate**.

   ![Impostazioni di Matrix](matrix-settings.png)

5. Copia l'**Access Token** e incollalo nel modulo di Loomio.

   ![Token di accesso di Matrix](matrix-access-token.png)

6. Apri il menu **Configurazione** della stanza e vai a **Avanzate**.

   ![Impostazioni della stanza Matrix](matrix-room-settings.png)

7. Copia l'**ID interno della stanza**, incollalo nel modulo di Loomio e salva l'integrazione.

   ![ID della stanza Matrix](matrix-room-id.png)
