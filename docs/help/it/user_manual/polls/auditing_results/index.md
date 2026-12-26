---
sections:
  introduction: 6d86b14bb22d38f7
  before-voting-opens: 6e862fda91c88605
  who-can-audit: c52a5739e25323a3
  scope-of-audit: 0fbf2477c62a6e0e
  auditing-tools: 73716a88edc8134b
  checking-eligibility-and-weights: 0f97ce697e4741e4
  reconciling-totals: 4e22e8592cffd52f
  checking-the-vote-count: bca3333a05230f5c
generated:
  introduction: 91c21a98e0e13a36
  before-voting-opens: df16b5d6dc23d4f4
  who-can-audit: 2c59827122256904
  scope-of-audit: 12c1a9b73425ba0a
  auditing-tools: 4c7bbbd4a54caf3e
  checking-eligibility-and-weights: 4c6741ff3788ec0a
  reconciling-totals: 6b83990c03505bab
  checking-the-vote-count: 7e6c2dc32337c615
title: Verifica dei risultati dei sondaggi
title_source: e2e498696f185576
title_generated: ba25b3fd5a3b3ade
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-26'
source_revision: 91894722aa3afead977454fbe8ace22bc9db91c8
source_file: docs/help/en/user_manual/polls/auditing_results/index.md
---

<!-- translation-section: introduction -->

# Verifica dei risultati dei sondaggi

<!-- seo-description: Come verificare gli elettori aventi diritto, i pesi di voto bloccati, i totali di partecipazione e i risultati per i sondaggi palesi, anonimi, ponderati ed STV in Loomio. -->

Una verifica aiuta un gruppo, un consiglio o uno scrutatore a controllare che una votazione si sia svolta correttamente e che il risultato pubblicato torni. In Loomio, una verifica risponde a quattro domande pratiche:

- **Diritto di voto:** C'erano le persone giuste nell'elenco elettori e qualcuno è stato aggiunto dopo l'apertura del voto?
- **Pesi:** Ogni elettore aveva il giusto peso del voto e i pesi sono stati bloccati una volta iniziato il voto?
- **Quadratura:** I totali emessi, espressi e non espressi (sia per gli elettori sia per il peso del voto) tornano?
- **Controllo del conteggio:** Cosa puoi verificare tu stesso in un foglio di calcolo o in un calcolatore STV e cosa omette Loomio per proteggere l'anonimato degli elettori?

Fin dove può arrivare una verifica dipende dal fatto che il sondaggio sia palese o [anonimo](/en/user_manual/polls/anonymous_voting), che il [voto ponderato](/en/user_manual/polls/weighted_voting) sia abilitato e che il sondaggio sia un'[Elezione (STV)](/en/user_manual/polls/stv).

<!-- translation-section: auditing-tools -->

## Strumenti di verifica

La maggior parte delle verifiche utilizza due sezioni di Loomio — la pagina **Voti** e le esportazioni in formato foglio di calcolo del sondaggio — insieme a due esportazioni facoltative per il controllo precedente al voto e per le elezioni STV:

- **La pagina Voti (`View votes`):** Mostra i totali dei voti emessi, espressi e in attesa (inclusi i totali del peso del voto nei sondaggi ponderati), elenca ogni elettore avente diritto con chi lo ha invitato e quando si è unito, contrassegna chiunque sia stato aggiunto dopo l'apertura del voto (**Aggiunto dopo l'apertura**) e ti consente di cercare o filtrare per **Ha votato** e **Non ha votato**.
- **Esportazioni in formato foglio di calcolo (`XLSX` e `CSV`):** Disponibili tramite **Esporta risultati** su **Visualizza i voti** o nel menu **...** del sondaggio dopo la chiusura del voto (oppure mentre i risultati sono visibili nei sondaggi palesi). Ogni file contiene tre sezioni o fogli: **Sondaggio** (impostazioni, orari di apertura e chiusura, quorum e totali emessi, espressi e non espressi), **Opzioni** (i risultati calcolati) e **Voti** (sondaggi palesi) o **Elettori** (sondaggi anonimi chiusi), così puoi controllare le somme direttamente in Excel o Google Fogli.
- **Esportazione dell'elenco elettori precedente al voto (`XLSX` e `CSV`):** Disponibile per gli amministratori del sondaggio tramite **Esporta elenco elettori** nel menu **...** del sondaggio nei sondaggi anonimi o ponderati prima che i risultati siano aperti, così che uno scrutatore o un secondo amministratore possa esaminare gli elettori aventi diritto e i pesi di voto configurati prima che inizi il voto. Non include mai se qualcuno ha votato né alcun risultato.
- **Esportazione delle schede BLT (solo Elezione / STV):** Disponibile tramite **Esporta risultati** su **Visualizza i voti** o nel menu **...** del sondaggio dopo la chiusura di un'elezione STV. Elenca le classifiche dei candidati raggruppate senza le identità degli elettori, così chiunque può riconteggiare l'elezione in uno strumento di conteggio STV indipendente.

![Una scheda di un sondaggio ponderato chiuso con Visualizza i voti ed Esporta risultati evidenziati nel menu del sondaggio](poll-audit-entry.png)

<!-- translation-section: who-can-audit -->

## Chi può effettuare la verifica

Chiunque possa visualizzare i risultati di un sondaggio chiuso può aprire **Visualizza i voti** e scaricarne l'esportazione **XLSX** o **CSV** (e l'esportazione **BLT** per le elezioni STV).

- **Stato di partecipazione (chi ha votato):** Nei sondaggi anonimi, l'indicazione se ciascuna persona ha votato (`vote_cast`) viene mostrata solo quando ha partecipato un numero sufficiente di persone distinte: almeno il quorum del sondaggio (misurato in elettori), altrimenti almeno la metà degli elettori aventi diritto, e mai meno di tre elettori.
- **Pesi di voto individuali:** Nei sondaggi ponderati palesi, chiunque possa visualizzare i voti vede il peso di ciascun elettore. Nei sondaggi ponderati anonimi chiusi, amministratori e membri hanno lo stesso accesso ai risultati e ai dati di verifica: una volta raggiunta la soglia di partecipazione, ogni membro del gruppo, elettore del sondaggio e amministratore del sondaggio vede il peso bloccato di ogni elettore, così che chiunque possa agire come scrutatore e verificare le somme ponderate. Al di sotto di tale soglia, ogni elettore vede solo il proprio peso. I visitatori che non sono né membri del gruppo né elettori in un sondaggio pubblico vedono solo i nomi.
- **Indirizzi email:** Mostrati solo agli amministratori del gruppo, per distinguere le persone con lo stesso nome.

<!-- translation-section: before-voting-opens -->

## Prima dell'apertura delle votazioni

Per votazioni formali, comitati o assemblee generali annuali, prepara e salva l'elenco degli elettori prima che inizi il voto:

1. Crea il sondaggio e scegli **Salva come bozza (apri più tardi)** oppure programma un orario di apertura futuro al passaggio 3 (**Apertura e chiusura**).
2. Apri **Gestisci gli elettori** per controllare gli elettori aventi diritto, modificare eventuali pesi di voto individuali e confermare il peso del voto totale emesso.
3. Apri il menu **...** del sondaggio, seleziona **Esporta elenco elettori** e scarica il file **XLSX** o **CSV** per salvare una copia degli elettori aventi diritto e dei relativi pesi configurati prima dell'inizio del voto.
4. Fai esaminare l'elenco esportato a uno scrutatore o a un secondo amministratore e fai confermare il peso del voto totale emesso.
5. Apri il voto quando l'elenco è stato approvato.

![La finestra di dialogo Esporta elenco elettori che mostra le opzioni di download XLSX e CSV per il controllo precedente al voto](pre-vote-voter-roll.png)

Nei sondaggi anonimi, l'anonimato, il voto ponderato, le rimozioni di elettori e i pesi di voto esistenti vengono bloccati in modo permanente una volta aperto il voto. Gli amministratori possono comunque aggiungere elettori mentre il voto è aperto e possono esportare l'elenco elettori corrente in qualsiasi momento prima della chiusura; l'elenco elettori precedente alla chiusura non include mai se qualcuno ha votato né alcun risultato.

<!-- translation-section: checking-eligibility-and-weights -->

## Controllare il diritto di voto e i pesi di voto

Il controllo dell'elenco elettori funziona allo stesso modo in ogni sondaggio — palese o anonimo, ponderato o non ponderato.

Apri **Visualizza i voti** o scarica l'esportazione **XLSX** (o **CSV**) del sondaggio chiuso ed esamina il foglio **Voti** (sondaggi palesi) o il foglio **Elettori** (sondaggi anonimi):

- Conferma che ogni riga corrisponda a un elettore avente diritto e controlla chi lo ha invitato e quando è stato aggiunto.
- Esamina chiunque sia contrassegnato come **Aggiunto dopo l'apertura** (`added_after_open = TRUE` nell'esportazione) per confermare che le aggiunte tardive fossero previste.
- Nei sondaggi ponderati, conferma il `vote_weight` di ciascun elettore. Se hai esportato un elenco elettori precedente al voto prima dell'apertura, confrontalo con l'esportazione del sondaggio chiuso per confermare che i pesi degli elettori esistenti non siano cambiati.

![La pagina Voti di un sondaggio anonimo ponderato chiuso che mostra i totali emessi, espressi e non espressi, Esporta risultati, i pesi di voto bloccati e un badge Aggiunto dopo l'apertura](votes-page-audit.png)

<!-- translation-section: reconciling-totals -->

## Verificare la quadratura dei totali emessi, espressi e non espressi

La verifica della partecipazione funziona allo stesso modo per tutti i tipi di sondaggio. Nell'esportazione **XLSX** o **CSV**, confronta il foglio **Voti** (o **Elettori**) con le righe di riepilogo nel foglio **Sondaggio**:

- **Conteggio degli elettori (tutti i sondaggi):** Conta le righe di chi ha votato — le righe con una marca temporale `cast_at` nei sondaggi palesi, oppure `vote_cast = TRUE` nei sondaggi anonimi chiusi una volta raggiunta la soglia di partecipazione — e le righe di chi non ha votato. Conferma che corrispondano a `vote_count_cast` e `vote_count_uncast`, e che `vote_count_cast + vote_count_uncast = vote_count_eligible`.
- **Pesi di voto (sondaggi ponderati):** Somma `vote_weight` per le righe espresse e per quelle non espresse, conferma che corrispondano a `vote_weight_cast` e `vote_weight_uncast`, e conferma che `vote_weight_cast + vote_weight_uncast = vote_weight_eligible`.

Ad esempio, se tre elettori con pesi `2`, `1` e `1` esprimono il voto e un elettore con peso `2` non vota, il foglio degli elettori somma a `4` di peso espresso e `2` di peso non espresso (`6` aventi diritto), corrispondendo a `vote_weight_cast = 4`, `vote_weight_uncast = 2` e `vote_weight_eligible = 6` nel foglio **Sondaggio**.

<!-- translation-section: checking-the-vote-count -->

## Controllare il conteggio dei voti

Il modo in cui verifichi i totali delle opzioni nel foglio **Opzioni** dipende dal fatto che il sondaggio sia palese, anonimo o un'Elezione (STV).

### Sondaggi palesi (non ponderati e ponderati)

I sondaggi palesi registrano l'identità di ciascun elettore insieme alle sue scelte, alle marche temporali e al peso del voto nel foglio **Voti**. Puoi riconteggiare l'intero sondaggio direttamente in un foglio di calcolo: ricalcola il totale di ciascuna opzione dalle colonne per opzione del foglio **Voti** (moltiplicando ogni scelta per `vote_weight` nei sondaggi ponderati) e confronta i tuoi totali con il foglio **Opzioni**.

### Sondaggi anonimi (non ponderati e ponderati)

I sondaggi anonimi non includono le singole schede nelle esportazioni. Nei sondaggi anonimi non ponderati, le schede vengono salvate senza identità degli elettori, marche temporali né ordine di invio. Nei sondaggi anonimi ponderati, Loomio non salva affatto le singole schede ponderate né i conteggi degli elettori per opzione — salvare una scheda insieme a un peso distintivo (come `12.375`) o abbinare i conteggi degli elettori per opzione ai totali ponderati potrebbe rivelare come hanno votato specifici elettori. Invece, ogni voto viene aggiunto direttamente ai totali ponderati delle opzioni scelte al momento dell'invio.

Invece di riconteggiare le singole schede, verifica la quadratura del foglio **Opzioni** rispetto al **totale espresso** del sondaggio — `vote_count_cast` nei sondaggi non ponderati o `vote_weight_cast` nei sondaggi ponderati (confrontandolo con la colonna ponderata `score`):

- **Proposta e Scelta multipla a risposta singola:** La somma dei totali delle opzioni più **Nessuna delle precedenti** (`vote_weight_none_of_the_above` nei sondaggi ponderati, se abilitata) è uguale al totale espresso.
- **Scelta multipla a risposta multipla:** Il totale di ciascuna opzione è al massimo pari al totale espresso e la somma di tutte le opzioni è compresa tra `choice_count_min × cast total` e `choice_count_max × cast total`.
- **Voto a punti:** La somma di tutte le opzioni è al massimo pari a `points_per_voter × cast total`.
- **Sondaggio di valutazione:** Il punteggio totale di ciascuna opzione è compreso tra `score_min × cast total` e `score_max × cast total` (e nei sondaggi ponderati, la sua media ponderata `average` è compresa tra `score_min` e `score_max`).
- **Classifica delle preferenze:** Quando ogni elettore ordina lo stesso numero di opzioni `n`, la somma di tutte le opzioni è uguale a `cast total × n × (n + 1) ÷ 2`.

Continuando l'esempio ponderato precedente, se `vote_weight_cast` è `4` in una Proposta, i voti ponderati tra Accordo, Disaccordo e Astensione nel foglio **Opzioni** sommeranno a `4`.

### Sondaggi Elezione (STV)

I sondaggi [Elezione (STV)](/en/user_manual/polls/stv) sono sempre non ponderati e possono essere riconteggiati in modo indipendente dalle schede esportate:

1. Seleziona **Esporta risultati** su **Visualizza i voti** o nel menu **...** del sondaggio e scarica l'esportazione **BLT**. Il file BLT elenca le classifiche dei candidati raggruppate per schema identico con il numero di schede, senza identità degli elettori, ID delle schede né ordine di invio.
2. Conferma che la somma dei conteggi delle schede nel file BLT sia uguale a `vote_count_cast` nel foglio **Sondaggio**.
3. Carica il file BLT in uno strumento di conteggio STV indipendente configurato con gli stessi seggi, metodo di conteggio (Scottish STV o Meek STV) e quota (Droop o Hare) per verificare i candidati eletti e i trasferimenti turno per turno.

<!-- translation-section: scope-of-audit -->

## Cosa dimostra e cosa non dimostra una verifica di Loomio

Una verifica di Loomio consente ad amministratori e membri di verificare in modo indipendente:

- chi aveva diritto di voto, chi l'ha invitato e se qualcuno è stato aggiunto dopo l'apertura;
- gli esatti pesi di voto bloccati per ciascun elettore;
- che i conteggi degli elettori e i pesi di voto emessi, espressi e non espressi coincidano;
- che i totali delle opzioni e i calcoli del quorum coincidano con la partecipazione espressa; e
- per le elezioni STV, che un riconteggio indipendente delle classifiche BLT esportate produca gli stessi vincitori.

Nei sondaggi anonimi, Loomio fornisce una separazione a livello applicativo tra le identità degli elettori e le scelte inviate. Non fornisce prove crittografiche (come ricevute verificabili end-to-end) che proteggano da un operatore del server con accesso diretto al database, ai backup o al codice in esecuzione. Le organizzazioni con requisiti legali per la verifica crittografica necessitano di un sistema di voto progettato specificamente per quel modello.
