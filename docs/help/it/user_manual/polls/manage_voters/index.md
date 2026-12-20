---
title: Gestisci gli elettori
source_revision: 1a05b2922c155f10c3a3c2750afd7a24649fbb1a
source_file: docs/help/en/user_manual/polls/manage_voters/index.md
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-21'
sections:
  introduction: f7d810a69d1f052c
  invite-people-to-vote-in-a-poll: c559307ed1c2b261
  invite-guests-or-experts: f494b173ae42aad1
  remove-people-from-the-poll: d38ccacc0fb87c04
  remind-people-to-vote: 29d631b9a1237703
  view-notification-history: 60811e3a8660b052
  choose-an-audience: 85a3ee35d89be524
  check-your-recipients: 56d5d0f926eaec03
  new-members-setting: 26e335af35ddf358
  manage-voters-after-saving: 13bc32feee4ee9a8
  adding-voters-before-vs-after-opening: 3d0ee99cd271ccae
  remind: 2bec876826565be6
generated:
  introduction: 231ddc4d796962a4
  invite-people-to-vote-in-a-poll: 1f526e11313dcbf3
  invite-guests-or-experts: e5b61a4e85e2a8b3
  remove-people-from-the-poll: b0ac4ec92141867f
  remind-people-to-vote: a3009ff1a25535e0
  view-notification-history: 7cff147f55362c27
  choose-an-audience: 3285a2eba02cc393
  check-your-recipients: 5e493167579fd269
  new-members-setting: 06c6761392b30e14
  manage-voters-after-saving: 2c3351de82727b1a
  adding-voters-before-vs-after-opening: b1889bde18d9bd88
  remind: 14d8f8300dbe3032
title_source: 10858faa0464257e
title_generated: 7d4b9a38d73d8e7a
---

<!-- translation-section: introduction -->

# Gestisci gli elettori

Scegli chi può votare nel passaggio 2 (**Elettori**) quando crei una proposta o un sondaggio, e riapri **Gestisci gli elettori** sul sondaggio in qualsiasi momento successivo per verificare gli elettori, aggiungere o rimuovere persone o modificare i pesi di voto.

<!-- translation-section: invite-people-to-vote-in-a-poll -->

<a id="invite-people-to-vote"></a>
<a id="invite-people-to-vote-in-a-poll"></a>
<a id="add-voters-to-the-poll"></a>

## Scegli gli elettori

Quando crei un sondaggio, il passaggio 2 (**Elettori**) è già precompilato con il pubblico di elettori predefinito del modello: il tuo gruppo (o la tua conversazione), i suoi [delegati](/en/user_manual/groups/delegated_voters), oppure vuoto per consentirti di scegliere persone specifiche. Nulla viene salvato o inviato fino al passaggio 3 (**Apertura e chiusura**).

<!-- translation-section: choose-an-audience -->

### Scegli i destinatari

Seleziona il campo vuoto **Trovare o invitare gli elettori** per vedere i suggerimenti. Appaiono in questo ordine:

- il tuo gruppo
- i **Delegati del** tuo gruppo, se il gruppo ha [elettori delegati](/en/user_manual/groups/delegated_voters)
- le chat collegate, come Slack o Microsoft Teams
- i sottogruppi e il gruppo principale
- i singoli membri

In una [conversazione diretta](/en/user_manual/discussions/direct_discussions), l'elenco propone **Tutti nella conversazione** al posto di un gruppo.

![La finestra Gestisci gli elettori con suggerimenti per il gruppo, i suoi delegati, una chat e un sottogruppo](proposal_invite.png)

<a id="invite-a-subgroup-to-vote"></a>

Seleziona un insieme di destinatari per includere quelle persone insieme. Ad esempio, selezionando **All Hands Sailing Club** includi tutte le persone di quel gruppo. Puoi anche selezionare una chat collegata per pubblicare lì l'invito: pubblicare un invito in una chat non aggiunge i suoi membri come elettori.

<!-- translation-section: check-your-recipients -->

### Controlla chi è incluso

Dopo aver selezionato un insieme di destinatari, il campo ne mostra il nome e il numero di persone che verranno incluse. Controlla questo numero prima di continuare.

Seleziona il nome dei destinatari per visualizzare le singole persone. Puoi quindi selezionare **×** accanto a una persona per escluderla da questo sondaggio. Questo non la rimuove dal gruppo.

![I destinatari del gruppo visualizzati come singole persone, ciascuna con un comando di rimozione](proposal_invite_expand.png)

<!-- translation-section: invite-guests-or-experts -->

<a id="invite-guests-or-experts"></a>

### Aggiungi persone per nome o email

Puoi anche digitare il nome di una persona e selezionarla dai suggerimenti, oppure inserire un indirizzo email per invitare una nuova persona. Puoi aggiungere più persone contemporaneamente.

![Un invito indirizzato a un membro del gruppo e a un ospite tramite email, con un messaggio pronto per l'invio](proposal_invite_guest.png)

Gli ospiti ricevono accesso a questo sondaggio. Se il sondaggio si trova all'interno di una conversazione, possono anche leggere quella conversazione e i suoi commenti. L'invito non permette loro di commentare nella conversazione, votare negli altri sondaggi della conversazione o vedere altre conversazioni del gruppo.

<!-- translation-section: new-members-setting -->

### Voti automatici per i nuovi membri

Quando è selezionato il gruppo del sondaggio (o la conversazione, in una conversazione diretta), l'opzione **Assegna voti anche a chi si unisce a questo gruppo in seguito** (o **a questa conversazione in seguito**) è selezionata per impostazione predefinita, così i futuri membri ricevono automaticamente un voto. Deselezionala se vuoi un elenco fisso di elettori, ad esempio per un'elezione con una data limite. Quando inviti delegati o singole persone, i nuovi membri del gruppo non ricevono automaticamente un voto.

Quando crei un sondaggio, seleziona **Avanti: Apertura e chiusura** per aprire la votazione ora, programmare un orario di apertura o scegliere **Salva come bozza (apri più tardi)** (ad esempio, se vuoi modificare i [pesi di voto](/en/user_manual/polls/weighted_voting) personalizzati prima dell'apertura della votazione). Consulta [Passaggio 3: Apertura e chiusura](../settings/#open-and-close).

<!-- translation-section: manage-voters-after-saving -->

<a id="engage-people-while-a-poll-is-running"></a>

## Gestisci gli elettori di un sondaggio salvato

Seleziona **Gestisci gli elettori** in qualsiasi sondaggio in bozza, programmato o aperto per visualizzare l'elenco attuale degli elettori, aggiungere o rimuovere elettori o modificare i pesi di voto. Gli elettori esistenti appaiono con le persone aggiunte più di recente in cima; digita un nome in **Trovare o invitare gli elettori** per filtrare l'elenco o usa i controlli di pagina per scorrere gli elenchi più lunghi.

<!-- translation-section: adding-voters-before-vs-after-opening -->

### Aggiungere elettori prima e durante l'apertura della votazione

- **Prima dell'apertura della votazione (bozza o programmato):** aggiungere persone in **Gestisci gli elettori** le inserisce senza inviare notifiche (**Aggiungi elettori**). Quando sei pronto a inviare le notifiche agli elettori e avviare la votazione, usa **Apri la votazione** o **Apertura e chiusura** sul sondaggio.
- **Mentre la votazione è aperta:** seleziona persone o destinatari, aggiungi un messaggio facoltativo per spiegare cosa stanno decidendo e seleziona **Invita**. Lascia selezionata l'opzione **Invia notifiche** per avvisare le persone che stai invitando, oppure deselezionala per aggiungerle senza notifica.

Quando il voto automatico per i nuovi membri è attivo, gli amministratori della conversazione possono anche disattivarlo in **Gestisci gli elettori**.

<!-- translation-section: remove-people-from-the-poll -->

### Rimuovi elettori e modifica i pesi di voto

Seleziona il pulsante con il cestino accanto a una persona e conferma **Rimuovere l'elettore** per toglierle il diritto di voto in questo sondaggio. Ad esempio, chi prepara un sondaggio per un consiglio può rimuovere sé stesso se non ha diritto di voto.

![La finestra Gestisci gli elettori con gli elettori già presenti e il pulsante con il cestino di un elettore evidenziato](proposal_invite_remove.png)

Non è possibile rimuovere elettori da un sondaggio anonimo dopo l'apertura della votazione.

Nei sondaggi con [voto ponderato](/en/user_manual/polls/weighted_voting), gli amministratori della conversazione possono selezionare il peso accanto al nome di qualsiasi elettore per modificarlo, oppure selezionare **Imposta tutti i pesi di voto** per reimpostare il peso di tutti. Nei sondaggi anonimi ponderati, i pesi di voto possono essere modificati solo prima dell'apertura della votazione.

<!-- translation-section: remind-people-to-vote -->

## Ricorda agli elettori e controlla la cronologia

<!-- translation-section: remind -->

### Ricorda alle persone di votare

Seleziona **Ricorda** in un sondaggio aperto, scegli i destinatari (ad esempio **Persone in attesa**), aggiungi un messaggio e seleziona **Ricorda** per inviarlo.

Per inviare un promemoria agli elettori di più sondaggi aperti contemporaneamente, apri la scheda **Sondaggi**, seleziona le icone dei sondaggi che vuoi includere e scegli **Ricorda**. Puoi inviare il promemoria alle persone in attesa o a tutti gli invitati a votare; se uno dei sondaggi selezionati è anonimo, i promemoria possono essere inviati solo a tutti gli invitati a votare.

![Un promemoria indirizzato alle persone in attesa, con un messaggio sulla scadenza della decisione](proposal_remind.png)

<!-- translation-section: view-notification-history -->

### Visualizza la cronologia delle notifiche

Apri il menu con i tre puntini (**⋯**) del sondaggio e seleziona **Cronologia delle notifiche** per vedere chi è stato invitato, quando è stato inviato ciascun invito e se è stato letto, quando questa informazione è disponibile.

![Cronologia delle notifiche con i destinatari di un invito a un sondaggio](../settings/proposal_notification_history.png)

<a id="close-early"></a>
<a id="reopen"></a>

Per aprire, riprogrammare, chiudere in anticipo o riaprire un sondaggio, consulta [Gestire un sondaggio](../settings/#open-reschedule-close-or-reopen).
