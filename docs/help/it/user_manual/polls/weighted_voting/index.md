---
sections:
  introduction: 566ce8dda668a638
  set-members-vote-weights: 8bd2b5e12c62cc9a
  use-weighted-voting-in-a-poll: 3ef6a6c6f756931c
  results: f42cf4ba1a8fe022
generated:
  introduction: 3e93dcac18860419
  set-members-vote-weights: 66ad49f0b79396ff
  use-weighted-voting-in-a-poll: 9fac541d456b3f32
  results: e605a3f63e1b9f17
title: Voto ponderato
title_source: 0b971991dfcacbab
title_generated: bf17af91b8f4e433
source_revision: 5afc0e1e6af2d772c11f3fd94efc0a183d7c61af
source_file: docs/help/en/user_manual/polls/weighted_voting/index.md
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-30'
---

<!-- translation-section: introduction -->

# Voto ponderato

Il voto ponderato permette ad alcuni voti di contare più di altri assegnando a ogni elettore un peso del voto. Per esempio:

- Una comunità abitativa assegna un voto a ogni proprietà. Un membro che rappresenta tre proprietà ha un peso del voto di `3`.
- Una cooperativa di lavoratori concede il diritto di voto dopo un periodo prestabilito di appartenenza alla cooperativa. I membri più recenti ricevono un peso del voto di `0`, così possono partecipare alla discussione e provare a votare senza influire sul risultato.
- Un'azienda assegna agli azionisti voti in proporzione alla loro quota di partecipazione. Chi possiede il 12,5% delle azioni ha un peso del voto di `12.5`.

<!-- translation-section: set-members-vote-weights -->

## Imposta i pesi di voto dei membri

Un amministratore del gruppo può aprire la scheda **Membri** del gruppo, selezionare **Azioni** e scegliere **Modifica i pesi di voto**. Inserisci i pesi di voto (`0` o superiori, con un massimo di tre cifre decimali) accanto a ciascun membro e seleziona **Salva i pesi di voto**. Puoi cercare per nome o email per trovare una persona, oppure selezionare **Imposta tutti i pesi di voto** per impostare il peso del voto predefinito per tutti nel gruppo.

![Pesi di voto dei membri del gruppo](member-weights.png)

Il peso del voto di un membro viene copiato in ogni sondaggio quando il membro viene aggiunto. Modificarlo in seguito non influisce sui sondaggi esistenti.

<!-- translation-section: use-weighted-voting-in-a-poll -->

## Usa il voto ponderato in un sondaggio

Nel modulo del sondaggio, seleziona **Usa il voto ponderato**. Nei sondaggi non anonimi, puoi attivare o disattivare il voto ponderato dopo l'apertura della votazione (nei sondaggi anonimi si blocca all'apertura della votazione). Disattivandolo, tutti i pesi di voto nel sondaggio vengono reimpostati a `1` e tutti i pesi personalizzati per quel sondaggio vengono persi.

Se il tuo gruppo usa il voto ponderato per un processo regolare, attiva **Usa il voto ponderato** in un [modello di sondaggio](/en/user_manual/polls/poll_templates). I sondaggi avviati da quel modello useranno il voto ponderato per impostazione predefinita.

![L'impostazione Usa il voto ponderato in un sondaggio](poll-setting.png)

Il voto ponderato funziona con questi tipi di sondaggio: [Proposta](/en/user_manual/polls/proposals), [Scelta multipla](/en/user_manual/polls/choose), [Voto a punti](/en/user_manual/polls/allocate), [Sondaggio di valutazione](/en/user_manual/polls/score) e [Classifica delle preferenze](/en/user_manual/polls/rank).

Puoi combinare il voto ponderato con il [voto anonimo](/en/user_manual/polls/anonymous_voting) negli stessi tipi di sondaggio. Quando entrambe le impostazioni sono attive, configura il sondaggio in questo modo:

1. Nel passaggio 1 (**Dettagli**), attiva sia **I voti sono anonimi** sia **Usa il voto ponderato**.
2. Nel passaggio 2 (**Elettori**), scegli chi voterà.
3. Nel passaggio 3 (**Apertura e chiusura**), seleziona **Salva come bozza (apri più tardi)** se devi modificare i singoli pesi di voto rispetto ai valori predefiniti del tuo gruppo.
4. Apri **Gestisci gli elettori** nella bozza del sondaggio per modificare i singoli pesi, rimuovere elettori o esportare l'elenco degli elettori per la verifica prima dell'inizio della votazione, poi seleziona **Apri la votazione**.

Una volta aperta la votazione, i pesi di voto si bloccano definitivamente e ogni voto viene sommato direttamente nei totali ponderati anziché essere salvato come scheda individuale. I risultati mostrano solo i totali ponderati, senza il numero di elettori per opzione.

Puoi comunque aggiungere elettori in **Gestisci gli elettori** mentre un sondaggio anonimo ponderato è aperto. Ogni elettore aggiunto dopo l'apertura riceve il proprio peso del voto attuale nel gruppo (o `1` se non è un membro del gruppo), e quel peso non può essere modificato successivamente nel sondaggio. Se qualcuno si unisce al gruppo dopo l'apertura della votazione e ha bisogno di un peso personalizzato, imposta il suo peso nella pagina **Membri** del gruppo prima di aggiungerlo al sondaggio e lascia deselezionata l'opzione **Assegna voti anche a chi si unisce a questo gruppo in seguito** in modo che non venga aggiunto automaticamente con un peso di `1`.

Seleziona **Gestisci gli elettori**, poi seleziona il peso del voto accanto al nome di un elettore per modificarlo, oppure seleziona **Imposta tutti i pesi di voto** per modificare quello di tutti. Puoi copiare dal gruppo il peso del voto di ciascun membro oppure dare a tutti lo stesso valore. Gli elettori che non sono membri del gruppo ricevono un peso del voto di `1`. Nei sondaggi anonimi ponderati, i pesi di voto possono essere modificati solo prima dell'apertura della votazione.

![Elettori in un sondaggio con pesi di voto individuali](poll-voter-weights.png)

<!-- translation-section: results -->

## Risultati

Nei sondaggi non anonimi, i risultati mostrano i totali non ponderati e i totali ponderati affiancati:

- I sondaggi Proposta e Scelta multipla mostrano **Voti** e **Voti ponderati**.
- I sondaggi Voto a punti, Sondaggio di valutazione e Classifica delle preferenze mostrano **Punti** e **Punti ponderati**.

Nei sondaggi anonimi con voto ponderato, i risultati mostrano solo i totali ponderati e le percentuali, così il numero di elettori per opzione non può essere combinato con i totali ponderati per identificare i singoli elettori. I sondaggi Voto a punti e Classifica delle preferenze omettono anche le medie per opzione; i sondaggi di valutazione mantengono le medie ponderate.

Il grafico mostra il risultato ponderato. Seleziona l'intestazione di una colonna per visualizzare nel grafico i dati di quella colonna. Nei sondaggi non anonimi, chiunque possa vedere i voti può vedere il peso del voto di ogni elettore. Nei sondaggi anonimi ponderati chiusi, una volta che hanno partecipato abbastanza elettori distinti, ogni membro del gruppo, elettore del sondaggio e amministratore del sondaggio vede il peso del voto bloccato di ciascun elettore in modo che chiunque possa verificare i totali; sotto quella soglia, ogni elettore vede solo il proprio peso del voto. Consulta [Verifica dei risultati del sondaggio](/en/user_manual/polls/auditing_results) per sapere come verificare i pesi di voto assegnati, espressi e non espressi.

Nei sondaggi Proposta e Scelta multipla, **Non ha votato** mostra il numero di elettori che non hanno ancora votato nella colonna **Voti** e il loro peso del voto complessivo nella colonna **Voti ponderati**. Queste colonne e **% del peso dei voti aventi diritto** includono nel grafico chi non ha votato. **% del peso dei voti espressi** lascia vuota la voce **Non ha votato** e la esclude dal grafico.

I pesi di voto si applicano anche al [quorum](/en/user_manual/polls/quorum) e ai [requisiti sulla quota di voti](/en/user_manual/polls/vote_share_requirements).

Nell'esempio qui sotto, Mateo vota **Accordo** con peso `2`. Tre persone votano **Disaccordo**, con pesi `1`, `0` e `0`. Due persone, con pesi `2` e `1`, non hanno votato.

Accordo ha uno dei quattro voti espressi, ma due terzi del peso dei voti espressi. Ha partecipato metà del peso dei voti aventi diritto, quindi il quorum del 60 percento non è stato raggiunto.

![Il risultato di una proposta con voti e voti ponderati](weighted-proposal-result.png)
