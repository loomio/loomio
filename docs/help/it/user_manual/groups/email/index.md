---
title: Indirizzo email
source_revision: d5292319e5aec268f9803c3573f75f68c894a0f5
source_file: docs/help/en/user_manual/groups/email/index.md
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-18'
sections:
  introduction: e70a3cdc7f72aa5c
  preventing-unauthorized-emails: f4b8d2eaf0d79f01
generated:
  introduction: c3503056cd0005c3
  preventing-unauthorized-emails: 7ce5e307bcd94da4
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

Se un membro invia un'email da un indirizzo non riconosciuto, Loomio trattiene l'email e avvisa gli amministratori del gruppo. Un amministratore del gruppo può approvare l'email e aggiungere l'indirizzo come alias per quel membro, oppure rifiutare le email successive provenienti da quell'indirizzo.

Una volta aggiunto un alias, le email successive provenienti da quell'indirizzo avviano immediatamente nuove conversazioni.

![Pulsanti per approvare o rifiutare un'email non riconosciuta](email_unreleased_emails.png)
