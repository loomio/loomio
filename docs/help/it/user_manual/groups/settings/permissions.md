---
title: Ruoli e permessi
source_revision: 3bf04f599c3613a82b760ca15304d9e8c4c1506c
source_file: docs/help/en/user_manual/groups/settings/permissions.md
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-17'
sections:
  introduction: a942059340e917db
  group-admin: c00d20577c6c3feb
  moderator: 901bf6ff8725a46a
  member: f238a89b656efd8a
  comparing-roles: 7cec607ff17b2022
  group-permissions: 97aca667443b670b
  changing-roles: 2c61f2fc9dbadbd3
generated:
  introduction: 98fe4c024df98567
  group-admin: 9294fd1248d49006
  moderator: f8cea09132c5d7d1
  member: ab7399d4f84bb277
  comparing-roles: e1bdcb1a501b35fd
  group-permissions: 857be948eff14493
  changing-roles: d7a113518f23d4c2
title_source: 17060310ffb1e91b
title_generated: d04d82262516bcb3
---

<!-- translation-section: introduction -->

# Ruoli e permessi

I gruppi hanno tre ruoli per i membri: **amministratore del gruppo**, **moderatore** e **membro**. Ruoli e permessi lavorano insieme in modo da poter condividere le attività di facilitazione e moderazione senza concedere a tutti il pieno controllo amministrativo.

<!-- translation-section: group-admin -->

## Amministratore del gruppo

Gli amministratori del gruppo hanno il pieno controllo sul gruppo, inclusi il profilo, la privacy, i permessi, gli abbonamenti, i ruoli dei membri, la rimozione di amministratori o moderatori, gli indirizzi email nell'elenco dei membri, i pesi di voto, i chatbot, l'esportazione dei dati e l'eliminazione. Gli amministratori del gruppo possono anche eseguire ogni azione disponibile per moderatori e membri.

Ti consigliamo di avere almeno due amministratori del gruppo in modo che ci sia sempre qualcuno che possa gestire il gruppo.

<!-- translation-section: moderator -->

## Moderatore

I moderatori facilitano le discussioni quotidiane e il processo decisionale in tutto il gruppo. Un moderatore dispone dei permessi di **amministratore della conversazione** su ogni conversazione e sondaggio del gruppo, e può sempre avviare conversazioni, avviare sondaggi, inviare annunci, invitare ospiti, creare tag e creare modelli, anche quando questi permessi sono disattivati per i membri ordinari.

I moderatori non possono modificare le impostazioni o i permessi del gruppo, cambiare i ruoli di altre persone, rimuovere amministratori del gruppo o altri moderatori, visualizzare gli indirizzi email dei membri nell'elenco, impostare i pesi di voto del gruppo, gestire la fatturazione o esportare o eliminare il gruppo. La maggior parte delle azioni di rimozione dei contenuti nelle conversazioni e nei sondaggi scarta gli elementi invece di cancellarli definitivamente, mantenendo la moderazione a basso rischio.

Per impostazione predefinita, solo gli amministratori del gruppo possono invitare nuovi membri, approvare le richieste di iscrizione e rimuovere i membri. Gli amministratori del gruppo possono consentire ai moderatori (o a tutti i membri) di gestire gli inviti e le richieste di iscrizione nelle impostazioni dei permessi qui sotto; quando i moderatori hanno questo permesso, possono anche rimuovere i membri ordinari e annullare gli inviti in sospeso.

Se desideri che qualcuno gestisca solo una singola discussione o un singolo sondaggio anziché l'intero gruppo, rendilo **amministratore della conversazione** su quella conversazione invece che moderatore del gruppo.

<!-- translation-section: member -->

## Membro

I membri partecipano a discussioni, commenti e sondaggi. Ciò che i membri possono creare o gestire, come avviare conversazioni, avviare sondaggi, modificare discussioni o inviare annunci, è controllato dalle impostazioni dei permessi qui sotto.

<!-- translation-section: comparing-roles -->

## Confronto tra i ruoli

| Funzionalità | Amministratore del gruppo | Moderatore | Membro |
| --- | --- | --- | --- |
| Gestire impostazioni del gruppo, privacy, permessi, ruoli, fatturazione, chatbot, pesi di voto o esportare ed eliminare il gruppo | Sempre | No | No |
| Rimuovere amministratori del gruppo o moderatori | Sempre | No | No |
| Rimuovere membri ordinari e annullare inviti in sospeso | Sempre | Quando autorizzato a invitare membri | Solo i propri inviti |
| Invitare membri e approvare le richieste di iscrizione | Sempre | Configurabile sotto | Configurabile sotto |
| Moderare qualsiasi conversazione, commento o sondaggio nel gruppo (amministratore della conversazione ovunque) | Sempre | Sempre | Solo le proprie conversazioni |
| Avviare conversazioni e sondaggi, inviare annunci, aggiungere ospiti, creare tag e modelli | Sempre | Sempre | Configurabile sotto |
| Leggere, commentare e votare nelle conversazioni e nei sondaggi del gruppo | Sì | Sì | Sì |

<!-- translation-section: group-permissions -->

## Permessi del gruppo

Nella pagina del gruppo, apri **Configurazione** e scegli **Permessi** per controllare chi può invitare membri, cosa possono fare i membri ordinari e (per i gruppi non segreti) se le persone che non sono membri possono avviare discussioni.

![Impostazioni dei permessi del gruppo](group_group_settings_permissions.png)

Usa **Chi può invitare membri e approvare le richieste** per scegliere se gli inviti e le richieste di iscrizione sono gestiti da **Tutti i membri**, **Moderatori e amministratori del gruppo** o **Solo amministratori del gruppo**. Quando i moderatori sono autorizzati a invitare membri, possono anche rimuovere i membri ordinari e annullare gli inviti in sospeso (solo gli amministratori del gruppo possono rimuovere amministratori del gruppo o moderatori).

Altri permessi stabiliscono se i membri ordinari possono:

- Invitare ospiti
- Inviare annunci
- Creare sottogruppi
- Avviare e gestire discussioni
- Creare e gestire tag
- Modificare o eliminare commenti quando l'impostazione lo consente
- Avviare proposte e sondaggi
- Creare modelli di discussione e di sondaggio

Per i gruppi non segreti, gli amministratori del gruppo possono anche consentire alle persone che non sono membri di avviare discussioni. Una persona che non è membro e avvia una discussione diventa ospite di quella conversazione, ma non diventa membro del gruppo né ottiene accesso ad altre discussioni private.

L'impostazione **Gli amministratori possono modificare i commenti dei membri** consente agli amministratori del gruppo di modificare i contenuti scritti dai membri. Abilitala solo se il tuo gruppo ha concordato che gli amministratori del gruppo debbano poter modificare i commenti dei membri.

<!-- translation-section: changing-roles -->

## Modificare il ruolo di un membro

Per cambiare il ruolo di qualcuno, apri la scheda **Membri** nella pagina del gruppo, apri il menu delle azioni accanto al suo nome e scegli **Amministratore**, **Moderatore** o **Membro** sotto **Ruolo**.

Gli amministratori del gruppo e i moderatori possono anche aprire il proprio menu delle azioni per passare a un ruolo inferiore. In un sottogruppo non segreto, un amministratore del gruppo principale che si unisce al sottogruppo può aprire il proprio menu delle azioni e selezionare **Amministratore** per diventare amministratore del sottogruppo.
