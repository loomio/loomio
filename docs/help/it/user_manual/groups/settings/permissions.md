---
title: Permessi
source_revision: e644eea096d1edab6d0ad75029c649f2f098772c
source_file: docs/help/en/user_manual/groups/settings/permissions.md
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-30'
sections:
  introduction: a826c12fd0d4284a
  who-can-invite-members-and-approve-requests: 2df007227ac7685d
  members-can-invite-guests: a064bf66b26ea1ec
  members-can-notify-everyone-in-the-group: c18e3e53e2919589
  members-can-create-subgroups: 00b7d8553ef25b34
  members-can-start-new-discussions: dad4a05b48ba5a51
  non-members-can-start-discussions: 7bbef13f5220e866
  members-can-manage-discussions-and-comments: aa167ad7c75f11b8
  members-can-create-tags: 2a01490a6f01139b
  members-can-edit-their-own-comments: '1707441813826452'
  members-can-delete-their-own-comments: 15a15ebcf8ad0745
  members-can-start-polls: b482945ad12f9ffb
  members-can-create-templates: de15c1f17c2d773f
  admins-can-edit-members-comments: 32b95a3a358558a2
  parent-group-members-can-see-private-threads: '028f2b471f23fd71'
generated:
  introduction: 235dd40a9745fda4
  who-can-invite-members-and-approve-requests: 755298f5375909a1
  members-can-invite-guests: 9cf5e2014cd0afaf
  members-can-notify-everyone-in-the-group: '08090679422bae95'
  members-can-create-subgroups: 71048bc2549e710c
  members-can-start-new-discussions: 89d3279648e80fad
  non-members-can-start-discussions: c6475876f7f6e6f0
  members-can-manage-discussions-and-comments: 7aa82994b4d2703a
  members-can-create-tags: cfa9f74d1943a3dc
  members-can-edit-their-own-comments: d10086040003e129
  members-can-delete-their-own-comments: 29cb9f72529585c6
  members-can-start-polls: ad13f6159937ef95
  members-can-create-templates: 3a98db592dd0afd7
  admins-can-edit-members-comments: f3cce0a18bfba30d
  parent-group-members-can-see-private-threads: 34361c621fe42287
title_source: abccc78cc93c0793
title_generated: d365c63ccd088393
---

<!-- translation-section: introduction -->

# Permessi del gruppo

I permessi del gruppo controllano chi può invitare membri, cosa i membri possono creare o gestire e (per i gruppi non segreti) se chi non è membro può avviare discussioni. Nella pagina del gruppo, apri **Configurazione** e scegli **Permessi**.

![Impostazioni dei permessi del gruppo](group_group_settings_permissions.png)

Gli amministratori del gruppo mantengono sempre l'accesso completo alla gestione e i moderatori mantengono sempre l'accesso alla facilitazione e alla moderazione delle conversazioni. Vedi [Ruoli del gruppo](/en/user_manual/groups/roles) per confrontare i ruoli di **amministratore del gruppo**, **moderatore**, **membro**, **amministratore della conversazione** e **ospite**.

<!-- translation-section: who-can-invite-members-and-approve-requests -->

## Chi può invitare membri e approvare richieste

Controlla chi può invitare nuove persone a unirsi al gruppo, condividere o reimpostare il link di invito riutilizzabile del gruppo e approvare, rifiutare o ignorare le richieste di adesione:

- **Solo amministratori del gruppo:** solo gli amministratori del gruppo possono invitare membri ed esaminare le richieste di adesione.
- **Moderatori e amministratori del gruppo:** anche i moderatori possono invitare membri, esaminare le richieste di adesione, rimuovere i membri normali e annullare qualsiasi invito in sospeso. Solo gli amministratori del gruppo possono rimuovere amministratori del gruppo o altri moderatori, inviare nuovamente inviti in sospeso o visualizzare la cronologia di consegna degli inviti.
- **Tutti i membri:** qualsiasi membro può invitare nuove persone, esaminare le richieste di adesione e annullare gli inviti in sospeso che ha inviato. Anche i moderatori possono rimuovere i membri normali e annullare qualsiasi invito in sospeso.

Vedi [Membri](/en/user_manual/groups/member_management) per i flussi di lavoro relativi a inviti e richieste di adesione.

<!-- translation-section: members-can-invite-guests -->

## I membri possono invitare ospiti

Consente ai membri di invitare persone esterne al gruppo come ospiti a specifiche discussioni o sondaggi quando il piano del gruppo supporta l'accesso per gli ospiti. Gli ospiti possono partecipare solo alle conversazioni o ai sondaggi a cui sono invitati e non possono vedere altre discussioni private nel gruppo.

Gli amministratori del gruppo e i moderatori possono sempre invitare ospiti quando il piano lo supporta. Vedi [Ospite](/en/user_manual/groups/roles#guest) e [Invitare persone a una discussione](/en/user_manual/discussions/inviting_people#what-guests-can-do).

<!-- translation-section: members-can-notify-everyone-in-the-group -->

## I membri possono inviare notifiche a tutto il gruppo

Consente ai membri di inviare notifiche a tutto il gruppo quando avviano o modificano una discussione, usano **Invita persone** in una conversazione o menzionano il gruppo (`@mentioning`) in un commento. Gli amministratori del gruppo e i moderatori possono sempre inviare notifiche al gruppo.

Questa impostazione non si applica ai sondaggi: chiunque possa avviare un sondaggio può invitare e notificare gli elettori in quel sondaggio.

<!-- translation-section: members-can-create-subgroups -->

## I membri possono creare sottogruppi

Disponibile solo nei gruppi principali. Consente ai membri e ai moderatori di creare nuovi sottogruppi nel gruppo principale e diventare amministratori del gruppo dei sottogruppi che creano. Quando è disattivata, solo gli amministratori del gruppo principale possono creare sottogruppi. Vedi [Sottogruppi](/en/user_manual/groups/subgroups).

<!-- translation-section: members-can-start-new-discussions -->

## I membri possono avviare nuove discussioni

Consente ai membri di avviare nuove discussioni nel gruppo e di spostare conversazioni nel gruppo da altrove. Quando è disattivata, solo gli amministratori del gruppo e i moderatori possono avviare nuove discussioni, mentre i membri possono comunque leggere, commentare e votare nelle conversazioni esistenti.

<!-- translation-section: non-members-can-start-discussions -->

## Chi non è membro può avviare discussioni

Disponibile solo nei gruppi Aperti e Chiusi (non disponibile per i gruppi Segreti). Consente agli utenti Loomio che hanno effettuato l'accesso ma sono esterni al gruppo di avviare una discussione usando uno dei modelli di discussione del gruppo. Chi invia la discussione si unisce a quella conversazione come ospite senza diventare membro del gruppo né ottenere accesso ad altre discussioni private. Vedi [Raccogliere contributi privati](/en/user_manual/discussions/private_submissions).

<!-- translation-section: members-can-manage-discussions-and-comments -->

## I membri possono gestire discussioni e commenti

Consente ai membri di modificare il titolo e il contesto di qualsiasi discussione sbloccata nel gruppo, applicare o rimuovere tag di categoria su qualsiasi conversazione, commento, sondaggio o conclusione e condividere o modificare le conclusioni sui sondaggi chiusi.

Fissare in alto, spostare, bloccare, sbloccare o eliminare conversazioni, modificare le impostazioni della conversazione, spostare elementi tra conversazioni e scartare o eliminare i commenti di altre persone restano riservati agli amministratori del gruppo, ai moderatori e agli [amministratori della conversazione](/en/user_manual/groups/roles#thread-admin).

<!-- translation-section: members-can-create-tags -->

## I membri possono creare tag

Consente ai membri di creare nuovi tag di categoria quando applicano tag a conversazioni, sondaggi, conclusioni o commenti. Quando è disattivata, i membri possono applicare solo i tag esistenti dell'organizzazione e i tag predefiniti dei modelli del gruppo, mentre gli amministratori del gruppo e i moderatori possono comunque creare tag mentre li applicano.

Rinominare, cambiare colore, unire ed eliminare i tag dell'organizzazione è sempre riservato agli amministratori del gruppo principale. Vedi [Tag di categoria](/en/user_manual/discussions/tags).

<!-- translation-section: members-can-edit-their-own-comments -->

## I membri possono modificare i propri commenti

Consente ai membri di modificare i propri commenti nelle conversazioni sbloccate in qualsiasi momento, mantenendo una cronologia delle revisioni di ogni modifica. Disattiva questa opzione se il tuo gruppo vuole che i commenti restino inalterati dopo la pubblicazione. Vedi [Commenti](/en/user_manual/discussions/comments#edit-a-comment-and-view-changes).

<!-- translation-section: members-can-delete-their-own-comments -->

## I membri possono eliminare i propri commenti

Consente ai membri di eliminare definitivamente i propri commenti scartati quando nessuno ha risposto. Anche quando è disattivata, i membri possono comunque scartare e ripristinare i propri commenti, e gli amministratori del gruppo, i moderatori e gli amministratori della conversazione possono eliminare definitivamente qualsiasi commento scartato senza risposte. Vedi [Commenti](/en/user_manual/discussions/comments#discard-restore-or-delete-a-comment).

<!-- translation-section: members-can-start-polls -->

## I membri possono avviare sondaggi

Consente ai membri di avviare proposte e sondaggi all'interno delle discussioni del gruppo o direttamente nel gruppo. Gli amministratori del gruppo, i moderatori e gli amministratori della conversazione (all'interno delle loro conversazioni) possono sempre avviare sondaggi.

<!-- translation-section: members-can-create-templates -->

## I membri possono creare modelli

Consente ai membri di creare modelli di discussione e di sondaggio — incluso il salvataggio di una discussione o di un sondaggio esistente come modello — e di modificare, nascondere o eliminare i modelli che hanno creato. Gli amministratori del gruppo e i moderatori possono sempre creare e gestire modelli personalizzati, mentre solo gli amministratori del gruppo possono riordinare i modelli o nascondere i modelli di sondaggio predefiniti integrati. Consulta [Modelli di discussione](/en/user_manual/discussions/templates) e [Modelli di sondaggio](/en/user_manual/polls/poll_templates).

<!-- translation-section: admins-can-edit-members-comments -->

## Gli amministratori possono modificare i commenti dei membri

Consente agli amministratori del gruppo, ai moderatori e agli amministratori della conversazione di modificare i commenti scritti da altre persone nelle conversazioni sbloccate, con ogni modifica registrata nella cronologia delle modifiche del commento. Disattiva questa opzione se il tuo gruppo concorda sul fatto che solo l'autore originale debba poter modificare il testo del proprio commento.

Anche quando è disattivata, gli amministratori del gruppo, i moderatori e gli amministratori della conversazione possono comunque scartare, ripristinare o eliminare i commenti.

<!-- translation-section: parent-group-members-can-see-private-threads -->

## I membri del gruppo principale possono vedere le conversazioni private

Disponibile nei sottogruppi con privacy **Chiuso** o **Visibile al gruppo principale**. Consente ai membri del gruppo principale di leggere le conversazioni e i sondaggi privati del sottogruppo senza unirsi al sottogruppo. I lettori del gruppo principale non diventano membri del sottogruppo e non ottengono il diritto di commentare o votare a meno che non vengano invitati. Consulta [Sottogruppi](/en/user_manual/groups/subgroups#permissions).
