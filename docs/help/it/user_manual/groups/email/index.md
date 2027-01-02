---
title: Avvia conversazioni via email
source_revision: d0dcdcc1f030f43de8892459818dea2526e7b19d
source_file: docs/help/en/user_manual/groups/email/index.md
translated:
  provider: codex/gemini-4-neon-low
  'on': '2027-01-03'
sections:
  introduction: 948c5e493211955f
  preventing-unauthorized-emails: 147ba98aecb5d9d5
generated:
  introduction: '0198554c09a57f70'
  preventing-unauthorized-emails: 89b60b1bc3ccc1fe
title_source: 237fd6ba6dc97991
title_generated: d40d995dd13f46ce
---

<!-- translation-section: introduction -->

# Avvia conversazioni via email

Ogni gruppo Loomio ha un indirizzo email a cui puoi inviare o inoltrare email per avviare una nuova conversazione.

Apri **Configurazione** nella pagina del gruppo e seleziona **Avvia conversazioni via email** (oppure visita `/<your-group-handle>/settings/email`) per visualizzare e copiare l'indirizzo.

![Posizione di Avvia conversazioni via email sotto Configurazione nella pagina del gruppo](email_email_button.png)

Quando invii o inoltri un'email a questo indirizzo, Loomio crea una nuova conversazione della discussione nel gruppo. L'oggetto dell'email diventa il titolo della conversazione, il corpo diventa la descrizione della conversazione e i file allegati vengono inclusi. Inviare un'email a questo indirizzo avvia sempre una conversazione della discussione anziché un sondaggio.

Loomio abbina l'indirizzo "Da" dell'email a un membro del gruppo e imposta quel membro come autore della conversazione.

Per modificare o abbreviare l'indirizzo, un amministratore del gruppo può modificare l'handle del gruppo in [Profilo del gruppo](/en/user_manual/groups/settings/profile#handle).

<!-- translation-section: preventing-unauthorized-emails -->

## Impedire l'invio di email non autorizzate

Per impedire a chi non è membro del gruppo di avviare conversazioni, Loomio richiede che l'indirizzo "Da" di un'email in arrivo corrisponda all'indirizzo email di un membro del gruppo o a un alias approvato per quel gruppo.

Se qualcuno invia un'email da un indirizzo non riconosciuto, Loomio trattiene l'email e avvisa gli amministratori del gruppo. Nella pagina **Configurazione** → **Avvia conversazioni via email** del gruppo, gli amministratori del gruppo vedono **E-mail inedite** e **Alias e indirizzi ignorati**. Seleziona un'email trattenuta e scegli **Approva** per pubblicarla e aggiungere l'indirizzo del mittente come alias per un membro del gruppo, oppure seleziona una o più email e scegli **Blocca indirizzo** per rifiutare le email future provenienti da quegli indirizzi.

Una volta approvato un alias per un gruppo, le email future provenienti da quell'indirizzo avviano immediatamente nuove conversazioni. Gli amministratori del gruppo possono rimuovere un alias o sbloccare un indirizzo in qualsiasi momento da **Alias e indirizzi ignorati** nella stessa pagina.

![Pulsanti Approva e Blocca indirizzo nella barra delle azioni per un'email non riconosciuta selezionata](email_unreleased_emails.png)
