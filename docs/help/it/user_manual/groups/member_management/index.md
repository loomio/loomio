---
title: Gestione dei membri
source_revision: 3bf04f599c3613a82b760ca15304d9e8c4c1506c
source_file: docs/help/en/user_manual/groups/member_management/index.md
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-17'
sections:
  introduction: 560d611ab45e50e2
  administering-your-group: e0c9239263131492
  managing-subgroups: 966bb5bd7e4ca6fb
  removing-members: 427303277a0ecb7f
  leaving-group: 69332aeda981c679
  set-title: eb9a52e3d6c21d43
  member-email-addresses: 0e800419a7bdacc6
generated:
  introduction: 8b6cd58b825f5da5
  administering-your-group: dccf593c82c645d4
  managing-subgroups: 66c2363fde81e17a
  removing-members: 6a1c7f0f983154fd
  leaving-group: 111ae2f67f9a379d
  set-title: a95b964553997113
  member-email-addresses: 1dfd13726221e7ea
title_source: 23ac3a7fe9ee72a2
title_generated: fef4e1fa861e8473
---

<!-- translation-section: introduction -->

# Gestione dei membri

La scheda **Membri** nella pagina del gruppo è il luogo in cui puoi visualizzare l'elenco dei membri, filtrare e cercare le persone e gestire le impostazioni di iscrizione:

- **[Ruoli e permessi](/en/user_manual/groups/settings/permissions):** assegna **Amministratore**, **Moderatore** o **Membro** dal menu delle azioni di una persona e confronta cosa può fare ciascun ruolo.
- **[Invitare persone](/en/user_manual/groups/inviting_people):** invita nuovi membri tramite email o link condivisibile, invia nuovamente gli inviti in sospeso ed esamina le richieste di iscrizione.
- **[Elettori delegati](/en/user_manual/groups/delegated_voters):** contrassegna i membri come delegati in modo che possano essere invitati come pubblico votante.
- **[Voto ponderato](/en/user_manual/polls/weighted_voting):** usa **Modifica i pesi di voto** per impostare i pesi di voto predefiniti per i membri.
- **Titoli, email e rimozione:** imposta i titoli dei membri, cerca per indirizzo email o rimuovi persone dal gruppo utilizzando le azioni seguenti.

![Menu delle azioni per un membro nella pagina dei membri di Oatmilk Cooperative](member_management.png)

<!-- translation-section: administering-your-group -->

## Amministrare il tuo gruppo

Un gruppo Loomio ha tre ruoli: **amministratore del gruppo**, **moderatore** e **membro**. Consulta [Ruoli e permessi](/en/user_manual/groups/settings/permissions) per un confronto completo di ciò che può fare ciascun ruolo.

Gli amministratori del gruppo possono aggiungere e rimuovere membri, gestire i permessi dei membri, modificare le impostazioni di privacy del gruppo, gestire gli abbonamenti, vedere gli indirizzi email dei membri ed esportare i dati del gruppo. I moderatori possono avviare conversazioni e sondaggi e moderare qualsiasi conversazione o commento nel gruppo senza avere accesso all'amministrazione del gruppo.

Chi crea un gruppo diventa amministratore del gruppo per impostazione predefinita. Ti consigliamo di avere almeno due amministratori del gruppo, in modo che ci sia sempre qualcuno in grado di gestirlo. Un gruppo può avere tutti gli amministratori del gruppo e i moderatori di cui hai bisogno.

Per cambiare il ruolo di una persona, apri il menu delle azioni accanto al suo nome nella scheda **Membri** e scegli **Membro**, **Moderatore** o **Amministratore**.

![Azione Rendi amministratore nel menu di un membro](member_make_admin.png)

<!-- translation-section: managing-subgroups -->

## Gestire i sottogruppi

Gli amministratori del gruppo principale possono iscriversi a qualsiasi sottogruppo non segreto e poi rendersi amministratori del sottogruppo.

Seleziona **Iscriviti al gruppo** nella pagina del sottogruppo.

![Pulsante Iscriviti al gruppo in un sottogruppo chiuso di Oatmilk Cooperative](member_join_subgroup.png)

Una volta che sei membro del sottogruppo, apri il menu delle azioni accanto al tuo nome nella scheda **Membri** e seleziona **Amministratore**.

>[!Note]
>Questo non si applica ai [sottogruppi con privacy **Segreto**](/en/user_manual/groups/subgroups#permissions).

<!-- translation-section: removing-members -->

## Rimuovere i membri

Gli amministratori del gruppo possono rimuovere chiunque dal gruppo. I moderatori che hanno il permesso di invitare membri e approvare le richieste di iscrizione possono anche rimuovere i membri normali e annullare gli inviti in sospeso, ma solo gli amministratori del gruppo possono rimuovere altri amministratori del gruppo o moderatori.

Per rimuovere una persona, apri il menu delle azioni accanto al suo nome e seleziona **Rimuovi dal gruppo**.

![Azione Rimuovi dal gruppo nel menu di un membro](member_remove.png)

Quando una persona viene rimossa da un gruppo:

- Perde l'accesso al gruppo e ai suoi sottogruppi e smette di ricevere le notifiche del gruppo.
- I suoi commenti e voti esistenti rimangono invariati.
- I sondaggi privati scompaiono dalla sua dashboard e dal suo elenco dei sondaggi da votare. I sondaggi pubblici rimangono leggibili, ma la persona non può votare a meno che non venga invitata di nuovo. Lasciare il gruppo mentre un sondaggio è chiuso non conserva il diritto di voto se il sondaggio viene riaperto.

Puoi aggiungere nuovamente i membri rimossi in un secondo momento. Rientrare nel gruppo ripristina il loro accesso e i voti già espressi nei sondaggi attivi.

<!-- translation-section: leaving-group -->

## Lasciare un gruppo

Per lasciare un gruppo, apri **Configurazione** nella pagina del gruppo e seleziona **Lascia il gruppo**.

Lasciare il gruppo ha gli stessi effetti sull'accesso al gruppo e ai sottogruppi della rimozione da parte di un amministratore del gruppo.

![Azione Lascia il gruppo nella pagina di configurazione di Oatmilk Cooperative](member_leave_group.png)

<!-- translation-section: set-title -->

## Imposta titolo

Il titolo di un membro indica il suo ruolo nel gruppo o l'organizzazione che rappresenta. Tu o un amministratore del gruppo potete impostare o modificare il tuo titolo selezionando **Imposta titolo** dal menu delle azioni accanto al tuo nome nella scheda **Membri**.

![Azione Imposta titolo nel menu di un membro](member_set_title.png)

Puoi avere titoli diversi in sottogruppi diversi.

<!-- translation-section: member-email-addresses -->

## Indirizzi email dei membri

Solo gli amministratori del gruppo possono vedere gli indirizzi email dei membri.

Per consultare tutti gli indirizzi email dei membri del gruppo e dei suoi sottogruppi, [esporta i dati del gruppo](/en/user_manual/groups/data_export) come file CSV e aprilo in Microsoft Excel o Fogli Google.

Puoi anche cercare i membri per indirizzo email nella scheda **Membri** per trovare e gestire una persona specifica.
