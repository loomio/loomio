---
title: Gestisci gli elettori
source_revision: d93e440de695331315771f8508cf917397c142e9
source_file: docs/help/en/user_manual/polls/manage_voters/index.md
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-19'
sections:
  introduction: ea21036eb694c27f
  invite-people-to-vote-in-a-poll: b17a019d31f661d9
  invite-guests-or-experts: 8cad53202bef398e
  engage-people-while-a-poll-is-running: d0eb90b4b53003bc
  add-voters-to-the-poll: 17ff9099cc6d4e17
  remove-people-from-the-poll: 1a2a5015e5c1b152
  remind-people-to-vote: 8cd3732f96027e4d
  view-notification-history: 72cd5a6688cb36d2
  close-early: e09d92a63b72c516
  reopen: f80ab5f17351d679
  choose-an-audience: 1e834ad50b699686
  check-your-recipients: a3c7d47cd2674aed
  send-the-invitations: cba897c1771abe8c
generated:
  introduction: 2246b1dffee143a1
  invite-people-to-vote-in-a-poll: da6fda264c2255b5
  invite-guests-or-experts: 480f3e1f1d8b37b0
  engage-people-while-a-poll-is-running: a756d6afc5095bd7
  add-voters-to-the-poll: 6b6fa3be4c8ccf31
  remove-people-from-the-poll: fb595fdcf94d6727
  remind-people-to-vote: 1c229122cda8f552
  view-notification-history: 26ef70d1ce3ab958
  close-early: aebe094ccc27a73f
  reopen: 86e7684e11835b57
  choose-an-audience: 8fbb7ba6d4bb3659
  check-your-recipients: 0662cce29b56b599
  send-the-invitations: ddba6b830484824a
title_source: 10858faa0464257e
title_generated: 7d4b9a38d73d8e7a
---

<!-- translation-section: introduction -->

# Gestisci gli elettori

Usa **Gestisci gli elettori** per dare alle persone il diritto di voto e invitarle a partecipare a una proposta o a un sondaggio.

<!-- translation-section: invite-people-to-vote-in-a-poll -->

<a id="invite-people-to-vote-in-a-poll"></a>
<a id="add-voters-to-the-poll"></a>

## Invita le persone a votare

Dopo aver avviato o programmato un sondaggio, si apre automaticamente **Gestisci gli elettori**, precompilata con il pubblico di elettori predefinito del modello: il tuo gruppo (o la tua conversazione), i suoi [delegati](/en/user_manual/groups/delegated_voters), oppure vuota per consentirti di scegliere persone specifiche. Se chiudi la finestra senza aggiungere elettori, il sondaggio mostra un avviso per riaprire **Gestisci gli elettori** e assegnare i voti. Puoi aprirla anche in qualsiasi momento selezionando **Gestisci gli elettori** nel sondaggio.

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

Seleziona un insieme di destinatari per invitare quelle persone insieme. Ad esempio, selezionando **All Hands Sailing Club** includi tutte le persone di quel gruppo. Puoi anche selezionare una chat collegata per pubblicare lì l'invito: pubblicare un invito in una chat non aggiunge i suoi membri come elettori.

<!-- translation-section: check-your-recipients -->

### Controlla chi è incluso

Dopo aver selezionato un insieme di destinatari, il campo ne mostra il nome e il numero di persone incluse. Controlla questo numero prima di inviare l'invito.

Seleziona il nome dei destinatari per visualizzare le singole persone. Puoi quindi selezionare **×** accanto a una persona per escluderla da questo invito. Questo non la rimuove dal gruppo.

![I destinatari del gruppo visualizzati come singole persone, ciascuna con un comando di rimozione](proposal_invite_expand.png)

<!-- translation-section: invite-guests-or-experts -->

<a id="invite-guests-or-experts"></a>

### Aggiungi persone per nome o email

Puoi anche digitare il nome di una persona e selezionarla dai suggerimenti, oppure inserire un indirizzo email per invitare una nuova persona. Puoi aggiungere più persone allo stesso invito.

![Un invito indirizzato a un membro del gruppo e a un ospite tramite email, con un messaggio pronto per l'invio](proposal_invite_guest.png)

Gli ospiti ricevono accesso a questo sondaggio. Se il sondaggio si trova all'interno di una conversazione, possono anche leggere quella conversazione e i suoi commenti. L'invito non permette loro di commentare nella conversazione, votare negli altri sondaggi della conversazione o vedere altre conversazioni del gruppo.

<!-- translation-section: send-the-invitations -->

### Invia gli inviti

Quando è selezionato il gruppo del sondaggio (o la conversazione, in una conversazione diretta), l'opzione **Assegna voti anche a chi si unisce a questo gruppo in seguito** (o **a questa conversazione in seguito**) è selezionata per impostazione predefinita, così i futuri membri ricevono automaticamente un voto. Deselezionala quando vuoi un elenco fisso di elettori, ad esempio per un'elezione con una data limite. Quando inviti delegati o singole persone, i nuovi membri del gruppo non ricevono automaticamente un voto.

Aggiungi un messaggio che spieghi cosa chiedi alle persone di decidere, poi seleziona **Invita**. Lascia selezionato **Invia notifiche** per avvisare le persone che stai invitando, oppure deselezionalo per aggiungere elettori senza inviare una notifica, ad esempio quando vuoi modificare i [pesi di voto](/en/user_manual/polls/weighted_voting) prima di avvisare gli elettori.

Per un sondaggio programmato (incluso un sondaggio anonimo programmato), lascia selezionato **Avvisare gli elettori quando si aprono le votazioni** per avvisare automaticamente gli elettori all'orario di apertura, oppure deselezionalo per aprire le votazioni senza inviare notifiche, poi seleziona **Aggiungi elettori**.

<!-- translation-section: engage-people-while-a-poll-is-running -->

<a id="engage-people-while-a-poll-is-running"></a>

## Dopo aver invitato le persone

<!-- translation-section: add-voters-to-the-poll -->

### Aggiungi altri elettori

Puoi riaprire **Gestisci gli elettori** per aggiungere persone in qualsiasi momento, anche prima dell'apertura di un sondaggio programmato. Quando l'assegnazione automatica dei voti ai nuovi membri è attiva, puoi anche disattivarla qui e, per i sondaggi programmati, puoi cambiare l'impostazione per avvisare gli elettori all'apertura delle votazioni. La finestra elenca anche gli elettori già presenti, mostrando per prime le persone aggiunte più di recente. Digita un nome per trovare una persona oppure usa i controlli di paginazione per scorrere un elenco più lungo.

<!-- translation-section: remove-people-from-the-poll -->

### Rimuovi persone dal sondaggio

Seleziona il pulsante con il cestino accanto a una persona e conferma **Rimuovere l'elettore** per toglierle il diritto di voto in questo sondaggio. Ad esempio, chi prepara un sondaggio per un consiglio può rimuovere sé stesso se non ha diritto di voto.

![La finestra Gestisci gli elettori con gli elettori già presenti e il pulsante con il cestino di un elettore evidenziato](proposal_invite_remove.png)

Non è possibile rimuovere persone da un sondaggio anonimo. Nei sondaggi con [pesi di voto](/en/user_manual/polls/weighted_voting), gli amministratori della conversazione possono anche verificare e modificare i pesi qui.

<!-- translation-section: remind-people-to-vote -->

### Ricorda alle persone di votare

Seleziona **Ricorda** nel sondaggio, scegli i destinatari (ad esempio **Persone in attesa**), aggiungi un messaggio e seleziona **Ricorda** per inviarlo.

Per inviare un promemoria agli elettori di più sondaggi aperti contemporaneamente, apri la scheda **Sondaggi**, seleziona le icone dei sondaggi che vuoi includere e scegli **Ricorda**. Puoi inviare il promemoria alle persone in attesa o a tutti gli invitati a votare; se uno dei sondaggi selezionati è anonimo, i promemoria possono essere inviati solo a tutti gli invitati a votare.

![Un promemoria indirizzato alle persone in attesa, con un messaggio sulla scadenza della decisione](proposal_remind.png)

<!-- translation-section: view-notification-history -->

### Visualizza la cronologia delle notifiche

Apri il menu con i tre puntini (**⋯**) del sondaggio e seleziona **Cronologia delle notifiche** per vedere chi è stato invitato, quando è stato inviato ciascun invito e se è stato letto, quando questa informazione è disponibile.

![Cronologia delle notifiche con i destinatari di un invito a un sondaggio](../settings/proposal_notification_history.png)

<!-- translation-section: close-early -->

### Chiudi in anticipo

Seleziona **Chiudi in anticipo** quando tutti hanno votato o il sondaggio non ha più bisogno di rimanere aperto.

<!-- translation-section: reopen -->

### Riapri

Seleziona **Riapri** su un sondaggio chiuso e imposta una nuova data di chiusura con il relativo orario. I sondaggi che nascondono i risultati fino alla chiusura della votazione, inclusi i sondaggi anonimi, non possono essere riaperti; puoi posticipare il loro orario di chiusura mentre sono ancora aperti.
