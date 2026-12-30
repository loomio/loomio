---
sections:
  introduction: b6d629c0efab9558
  group-admin: 0b970a093d95bb70
  moderator: a09bae09a70e439a
  member: 174ae139773e17fb
  thread-admin: 42e588cfeaf9772b
  guest: b8651460ac9a5dc3
  comparing-roles: 39d7af57bcb956a7
  changing-roles: 312b5c692e5bf121
generated:
  introduction: 0d4ddb9ad3d6faa9
  group-admin: 6edbd1eb839fc051
  moderator: 9582f8011d5fff7b
  member: d2f2dabbd39130cb
  thread-admin: acc679fc90360172
  guest: 30f570ff24dc3577
  comparing-roles: e51d7f1810909edf
  changing-roles: c9c54d8ac28693c2
title: Ruoli
title_source: c25337055464f8d3
title_generated: c700279ac0f2122b
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-30'
source_revision: 5afc0e1e6af2d772c11f3fd94efc0a183d7c61af
source_file: docs/help/en/user_manual/groups/roles/index.md
---

<!-- translation-section: introduction -->

# Ruoli del gruppo

I gruppi hanno tre ruoli di appartenenza: **amministratore del gruppo**, **moderatore** e **membro**. Le singole discussioni e i sondaggi possono coinvolgere anche gli **amministratori della conversazione** (che gestiscono una singola conversazione) e gli **ospiti** (non membri invitati a una discussione o a un sondaggio specifico). I ruoli ti permettono di condividere le responsabilità di facilitazione e moderazione senza dare a tutti il pieno controllo amministrativo sul gruppo.

Usa i [Permessi del gruppo](/en/user_manual/groups/settings/permissions) insieme ai ruoli per configurare cosa possono fare i membri normali e se i moderatori possono gestire le appartenenze.

<!-- translation-section: group-admin -->

## Amministratore del gruppo

Gli amministratori del gruppo hanno il pieno controllo sul gruppo: profilo, privacy, permessi, funzionalità, abbonamenti, ruoli, rimozione dei membri, indirizzi email nell'elenco dei membri, pesi del voto, elettori delegati, sottogruppi, integrazioni chat, esportazione dei dati ed eliminazione del gruppo. Gli amministratori del gruppo principale gestiscono anche i tag di categoria dell'organizzazione.

Gli amministratori del gruppo hanno inoltre tutte le capacità dei moderatori e degli amministratori della conversazione in ogni conversazione e sondaggio del gruppo. Consigliamo di avere almeno due amministratori del gruppo in modo che qualcuno possa sempre gestirlo.

<!-- translation-section: moderator -->

## Moderatore

I moderatori si occupano della facilitazione e della moderazione quotidiana in tutto il gruppo. Hanno accesso come **amministratore della conversazione** in ogni conversazione e sondaggio del gruppo e possono sempre avviare discussioni e sondaggi, inviare notifiche a tutti nel gruppo, invitare ospiti (quando il piano del gruppo supporta gli ospiti), creare tag mentre aggiungono tag agli elementi e creare, modificare, nascondere o eliminare modelli personalizzati di discussioni e sondaggi, anche quando questi permessi sono disattivati per i membri.

I moderatori non possono modificare le impostazioni del gruppo, la privacy, i permessi, i ruoli, gli abbonamenti, gli elettori delegati, i pesi del voto o le integrazioni chat; visualizzare gli indirizzi email dei membri; reinviare inviti in sospeso; esportare o eliminare il gruppo; riordinare i modelli o nascondere i modelli di sondaggio predefiniti; oppure rinominare, cambiare colore, unire o eliminare i tag di categoria. I moderatori inoltre non possono creare sottogruppi a meno che non sia attiva l'opzione [I membri possono creare sottogruppi](/en/user_manual/groups/settings/permissions#members-can-create-subgroups), e i moderatori del gruppo principale non hanno accesso elevato nei sottogruppi.

I moderatori possono scartare, ripristinare o eliminare definitivamente qualsiasi commento in una conversazione non bloccata. Possono modificare il commento di un'altra persona solo quando è attiva l'opzione [Gli amministratori possono modificare i commenti dei membri](/en/user_manual/groups/settings/permissions#admins-can-edit-members-comments).

In [Chi può invitare membri e approvare richieste](/en/user_manual/groups/settings/permissions#who-can-invite-members-and-approve-requests), gli amministratori del gruppo possono anche consentire ai moderatori di invitare persone, esaminare le richieste di adesione, rimuovere i membri normali e annullare gli inviti in sospeso. Solo gli amministratori del gruppo possono rimuovere altri amministratori del gruppo o moderatori.

<!-- translation-section: member -->

## Membro

I membri leggono, commentano e votano nelle conversazioni e nei sondaggi del gruppo. Usa i [Permessi del gruppo](/en/user_manual/groups/settings/permissions) per controllare cosa possono creare o gestire i membri, come avviare discussioni, avviare sondaggi, inviare notifiche a tutti nel gruppo, invitare ospiti o creare tag e modelli.

<!-- translation-section: thread-admin -->

## Amministratore della conversazione

Un **amministratore della conversazione** gestisce una singola discussione o un singolo sondaggio senza avere un ruolo a livello di gruppo. Quando avvii una conversazione ne diventi automaticamente amministratore, e gli amministratori del gruppo, i moderatori o gli amministratori della conversazione esistenti possono promuovere altri partecipanti ad amministratori della conversazione dall'elenco dei membri della conversazione.

Gli amministratori della conversazione possono modificare le impostazioni della conversazione, fissare in alto, spostare, bloccare, riaprire o eliminare quella conversazione, spostare elementi tra le conversazioni che amministrano, rimuovere gli ospiti, gestire i sondaggi nella conversazione e scartare, ripristinare o eliminare definitivamente i commenti al suo interno (e modificare i commenti di altre persone quando l'opzione [Gli amministratori possono modificare i commenti dei membri](/en/user_manual/groups/settings/permissions#admins-can-edit-members-comments) è abilitata).

Se vuoi che qualcuno faciliti solo una discussione o un sondaggio specifici anziché l'intero gruppo, rendilo amministratore di quella conversazione invece che moderatore.

<!-- translation-section: guest -->

## Ospite

Un **ospite** è una persona esterna al gruppo che viene invitata a una discussione o a un sondaggio specifico, oppure che avvia una discussione quando è attiva l'opzione [I non membri possono avviare discussioni](/en/user_manual/groups/settings/permissions#non-members-can-start-discussions). Invitare ospiti a una conversazione o a un sondaggio del gruppo richiede un piano che supporti l'accesso agli ospiti e dipende da [I membri possono invitare ospiti](/en/user_manual/groups/settings/permissions#members-can-invite-guests).

Gli ospiti possono leggere la conversazione (inclusi i commenti precedenti), pubblicare commenti e risposte e votare nei sondaggi a cui sono invitati (inclusi i sondaggi aperti impostati per assegnare il diritto di voto ai nuovi membri della conversazione). La loro possibilità di modificare o eliminare definitivamente i propri commenti segue i permessi relativi ai commenti del gruppo.

Gli ospiti non diventano membri del gruppo, non possono vedere altre conversazioni private o l'elenco dei membri del gruppo e non possono invitare persone, inviare notifiche all'intero gruppo, creare tag o avviare sondaggi (a meno che non vengano resi amministratori della conversazione per quella conversazione). Gli amministratori del gruppo, i moderatori e gli amministratori della conversazione possono rimuovere un ospite da una conversazione in qualsiasi momento. Vedi [Invitare persone a una discussione](/en/user_manual/discussions/inviting_people#what-guests-can-do).

<!-- translation-section: comparing-roles -->

## Confronto tra i ruoli

| Funzionalità | Amministratore del gruppo | Moderatore | Membro | Ospite |
| --- | --- | --- | --- | --- |
| Modificare le impostazioni del gruppo, i ruoli, la fatturazione, i pesi di voto, i delegati, le integrazioni chat o esportare ed eliminare il gruppo | Sempre | No | No | No |
| Rinominare, cambiare colore, unire o eliminare i tag di categoria | Amministratore del gruppo principale | No | No | No |
| Creare sottogruppi | Sempre | Configurabile in [Permessi del gruppo](/en/user_manual/groups/settings/permissions#members-can-create-subgroups) | Configurabile in [Permessi del gruppo](/en/user_manual/groups/settings/permissions#members-can-create-subgroups) | No |
| Rimuovere amministratori del gruppo o moderatori | Sempre | No | No | No |
| Rimuovere membri normali e annullare gli inviti in sospeso | Sempre | Quando autorizzato a invitare membri | Solo i propri inviti in sospeso | No |
| Invitare membri ed esaminare le richieste di adesione | Sempre | Configurabile in [Permessi del gruppo](/en/user_manual/groups/settings/permissions#who-can-invite-members-and-approve-requests) | Configurabile in [Permessi del gruppo](/en/user_manual/groups/settings/permissions#who-can-invite-members-and-approve-requests) | No |
| Fissare in alto, spostare, bloccare o eliminare conversazioni, gestire sondaggi e scartare o eliminare commenti | Sempre | Sempre | Solo amministratori della conversazione (incluse le conversazioni che avvii) | Solo amministratori della conversazione |
| Modificare i commenti di altre persone | Quando [Gli amministratori possono modificare i commenti dei membri](/en/user_manual/groups/settings/permissions#admins-can-edit-members-comments) è abilitata | Quando [Gli amministratori possono modificare i commenti dei membri](/en/user_manual/groups/settings/permissions#admins-can-edit-members-comments) è abilitata | Solo amministratori della conversazione, quando l'impostazione è abilitata | Solo amministratori della conversazione, quando l'impostazione è abilitata |
| Avviare conversazioni e sondaggi, inviare notifiche a tutto il gruppo, invitare ospiti, creare tag e modelli personalizzati | Sempre | Sempre | Configurabile in [Permessi del gruppo](/en/user_manual/groups/settings/permissions) | No (eccetto i sondaggi se amministratore della conversazione) |
| Leggere, commentare e votare | Tutte le conversazioni e tutti i sondaggi del gruppo | Tutte le conversazioni e tutti i sondaggi del gruppo | Tutte le conversazioni e tutti i sondaggi del gruppo | Solo le conversazioni e i sondaggi a cui è stato invitato |

<!-- translation-section: changing-roles -->

## Modificare il ruolo di un membro

Per modificare il ruolo di qualcuno, apri la scheda **Membri** nella pagina del gruppo, seleziona **Azioni** (o clicca sugli avatar dei membri), scegli uno o più membri e seleziona **Ruolo → Amministratore**, **Moderatore** o **Membro**. Un gruppo deve mantenere almeno un amministratore del gruppo.

Gli amministratori del gruppo e i moderatori possono anche selezionare sé stessi e aprire **Ruolo** per passare a un ruolo inferiore. In un sottogruppo non segreto, un amministratore del gruppo principale che si unisce al sottogruppo può selezionare sé stesso e scegliere **Ruolo → Amministratore** per diventare amministratore del sottogruppo.
