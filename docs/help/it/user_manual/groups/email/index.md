---
title: Indirizzo email
source_revision: 4b9b6ff229566ea03eb7e82e56e253145d4aeb91
source_file: docs/help/en/user_manual/groups/email/index.md
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-20'
sections:
  introduction: e70a3cdc7f72aa5c
  preventing-unauthorized-emails: e58e75c9c03f2c86
generated:
  introduction: c3503056cd0005c3
  preventing-unauthorized-emails: 4af96849b5af6551
title_source: f2488fd4ef4adbc6
title_generated: 5df4aa5fa0b18311
---

<!-- translation-section: introduction -->

# Indirizzo email del gruppo

Ogni gruppo Loomio ha un proprio indirizzo email. Puoi inviare o inoltrare un'email a questo indirizzo per avviare una nuova conversazione nel gruppo.

Puoi trovare l'indirizzo email del gruppo sotto **Configurazione** nella pagina del gruppo:

![Posizione dell'indirizzo email sotto Configurazione nella pagina del gruppo](email_email_button.png)

Quando invii un'email a questo indirizzo, Loomio crea una nuova conversazione. L'oggetto dell'email diventa il titolo della conversazione, il corpo diventa la descrizione della conversazione e gli eventuali file allegati vengono aggiunti alla conversazione.

Loomio usa l'indirizzo nel campo "Da" dell'email per identificare il mittente come membro del gruppo e impostarlo come autore della conversazione.

<!-- translation-section: preventing-unauthorized-emails -->

## Impedire l'invio di email non autorizzate

Per impedire a chi non è membro del gruppo di avviare conversazioni, Loomio richiede che l'indirizzo nel campo "Da" di un'email in arrivo corrisponda all'indirizzo email di un membro del gruppo.

Se un membro invia un'email da un indirizzo non riconosciuto, Loomio trattiene l'email e avvisa gli amministratori del gruppo. Nella pagina **Email ricevute** del gruppo, fai clic su un'email trattenuta per selezionarla, poi scegli **Approva** per aggiungere l'indirizzo come alias per quel membro, oppure seleziona una o più email e scegli **Blocca indirizzo** per rifiutare le email successive provenienti da quegli indirizzi.

Una volta aggiunto un alias, le email successive provenienti da quell'indirizzo avviano immediatamente nuove conversazioni.

![Pulsanti Approva e Blocca indirizzo nella barra delle azioni per un'email non riconosciuta selezionata](email_unreleased_emails.png)
