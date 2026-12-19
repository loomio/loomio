---
title: Ruoli e permessi
source_revision: d93e440de695331315771f8508cf917397c142e9
source_file: docs/help/en/user_manual/groups/settings/permissions.md
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-19'
sections:
  introduction: 9b0d2d0cf0c8f5c8
  group-admin: a688a5dd6895966c
  moderator: 36f6712ddfc5efa9
  member: 173368788bd3c9b5
  comparing-roles: 3a01dbceb05dc358
  group-permissions: 5eacb8eb702f10d8
  changing-roles: a1fff77354081569
generated:
  introduction: 07f88224783ff9d4
  group-admin: d041d8150bdb7b1e
  moderator: 0bde4fa029632676
  member: eac7aab7b982d3b1
  comparing-roles: db80a47003796a5d
  group-permissions: 229c1baee5861ce1
  changing-roles: a1c9d2f4c0f641d9
title_source: 17060310ffb1e91b
title_generated: d04d82262516bcb3
---

<!-- translation-section: introduction -->

# Ruoli e permessi

I gruppi hanno tre ruoli: **amministratore**, **moderatore** e **membro**.

<!-- translation-section: group-admin -->

## Amministratore

Gli amministratori hanno il pieno controllo sul gruppo: impostazioni, privacy, permessi, ruoli, abbonamenti, indirizzi email nell'elenco dei membri, pesi di voto, chatbot, esportazione dei dati ed eliminazione.

Ti consigliamo di avere almeno due amministratori in modo che ci sia sempre qualcuno che possa gestire il gruppo.

<!-- translation-section: moderator -->

## Moderatore

I moderatori possono sempre avviare conversazioni e sondaggi, inviare annunci, invitare ospiti, creare tag e modelli, e modificare, spostare, fissare in alto, chiudere o rimuovere qualsiasi conversazione, commento o sondaggio nel gruppo, anche quando questi permessi sono disattivati per i membri.

I moderatori non possono modificare le impostazioni del gruppo, visualizzare gli indirizzi email dei membri, impostare i pesi di voto, gestire la fatturazione, esportare o eliminare il gruppo, o rendere altre persone amministratori o moderatori.

Sotto **Permessi** qui sotto, gli amministratori possono anche consentire ai moderatori di invitare persone, esaminare le richieste di iscrizione e rimuovere membri. Solo gli amministratori possono rimuovere amministratori o altri moderatori.

<!-- translation-section: member -->

## Membro

I membri leggono, commentano e votano nelle conversazioni e nei sondaggi del gruppo. Usa le impostazioni dei permessi qui sotto per controllare ciò che i membri possono creare o gestire.

<!-- translation-section: comparing-roles -->

## Confronto tra i ruoli

| Funzionalità | Amministratore | Moderatore | Membro |
| --- | --- | --- | --- |
| Modificare impostazioni del gruppo, ruoli, fatturazione, pesi di voto, chatbot o esportare ed eliminare il gruppo | Sempre | No | No |
| Rimuovere amministratori o moderatori | Sempre | No | No |
| Rimuovere membri e annullare inviti in sospeso | Sempre | Quando autorizzato a invitare membri | Solo i propri inviti |
| Invitare membri e approvare le richieste di iscrizione | Sempre | Configurabile sotto | Configurabile sotto |
| Modificare, spostare, fissare in alto, chiudere o rimuovere qualsiasi conversazione, commento o sondaggio | Sempre | Sempre | Solo le proprie conversazioni |
| Avviare conversazioni e sondaggi, inviare annunci, invitare ospiti, creare tag e modelli | Sempre | Sempre | Configurabile sotto |
| Leggere, commentare e votare nelle conversazioni e nei sondaggi del gruppo | Sì | Sì | Sì |

<!-- translation-section: group-permissions -->

## Permessi del gruppo

Nella pagina del gruppo, apri **Configurazione** e scegli **Permessi** per controllare chi può invitare membri, cosa possono fare i membri e (per i gruppi non segreti) se le persone che non sono membri possono avviare discussioni.

![Impostazioni dei permessi del gruppo](group_group_settings_permissions.png)

Usa **Chi può invitare membri e approvare le richieste** per scegliere se gli inviti e le richieste di iscrizione sono gestiti da **Tutti i membri**, **Moderatori e amministratori del gruppo** o **Solo amministratori del gruppo**. Quando i moderatori sono autorizzati a invitare membri, possono anche rimuovere membri e annullare gli inviti in sospeso (solo gli amministratori possono rimuovere amministratori o moderatori).

Altri permessi stabiliscono se i membri possono:

- Invitare ospiti
- Avvisare tutti nel gruppo di una conversazione o usando `@mentioning` per il gruppo (gli autori dei sondaggi possono sempre invitare e avvisare gli elettori nei sondaggi che avviano)
- Creare sottogruppi
- Avviare e gestire discussioni
- Creare e gestire tag
- Modificare o eliminare commenti quando l'impostazione lo consente
- Avviare proposte e sondaggi
- Creare modelli di discussione e di sondaggio

Per i gruppi non segreti, gli amministratori possono anche consentire alle persone che non sono membri di avviare discussioni. Una persona che non è membro e avvia una discussione diventa ospite di quella conversazione, ma non diventa membro del gruppo né ottiene accesso ad altre discussioni private.

L'impostazione **Gli amministratori possono modificare i commenti dei membri** consente agli amministratori di modificare i contenuti scritti dai membri. Abilitala solo se il tuo gruppo ha concordato che gli amministratori debbano poter modificare i commenti dei membri.

<!-- translation-section: changing-roles -->

## Modificare il ruolo di un membro

Per cambiare il ruolo di qualcuno, apri la scheda **Membri** nella pagina del gruppo, seleziona uno o più membri cliccando sui loro avatar e scegli **Ruolo → Amministratore**, **Moderatore** o **Membro**. Un gruppo deve mantenere almeno un amministratore.

Gli amministratori e i moderatori possono anche selezionare il proprio avatar e aprire **Ruolo** per passare a un ruolo inferiore. In un sottogruppo non segreto, un amministratore del gruppo principale che si unisce al sottogruppo può selezionare il proprio avatar e scegliere **Ruolo → Amministratore** per diventare amministratore del sottogruppo.
