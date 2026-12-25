---
sections:
  introduction: 05ae0f035d460a8e
  before-voting-opens: f56fb30c73868f11
  who-can-audit: c52a5739e25323a3
  named-polls: 1c031f4364750ee4
  anonymous-unweighted-polls: d645049b156b2894
  anonymous-weighted-polls: b1c780398a60ccaf
  stv-elections: 346cdb2c4af823b4
  scope-of-audit: 0fbf2477c62a6e0e
  auditing-tools: a19d0b541fb1e397
generated:
  introduction: 153737163e333b5c
  before-voting-opens: b2ece3531465c5d3
  who-can-audit: 2c59827122256904
  named-polls: 17d700db212bcf72
  anonymous-unweighted-polls: 9da1dd3843dae12d
  anonymous-weighted-polls: ff67745b97c3f479
  stv-elections: 07a7bf6e39bcd9a3
  scope-of-audit: 12c1a9b73425ba0a
  auditing-tools: 6d45e587970782f8
title: Verifica dei risultati dei sondaggi
title_source: e2e498696f185576
title_generated: ba25b3fd5a3b3ade
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-26'
source_revision: d3547696230b4d7f4ecefb4154ac0b1b979c96d6
source_file: docs/help/en/user_manual/polls/auditing_results/index.md
---

<!-- translation-section: introduction -->

# Verifica dei risultati dei sondaggi

<!-- seo-description: Come verificare gli elettori aventi diritto, i pesi di voto bloccati, i totali di partecipazione e i risultati per i sondaggi palesi, anonimi, ponderati ed STV in Loomio. -->

Loomio offre a membri e amministratori strumenti integrati per controllare chi aveva diritto di voto, confermare che i totali dei voti emessi, espressi e non espressi coincidano e verificare i risultati pubblicati.

Fin dove può arrivare una verifica dipende dal fatto che il sondaggio sia palese o [anonimo](/en/user_manual/polls/anonymous_voting), che il [voto ponderato](/en/user_manual/polls/weighted_voting) sia abilitato e che il sondaggio sia un'[Elezione (STV)](/en/user_manual/polls/stv).

<!-- translation-section: auditing-tools -->

## Strumenti di verifica

La maggior parte delle verifiche utilizza due sezioni di Loomio — la pagina **Voti** e le esportazioni in formato foglio di calcolo del sondaggio — insieme a due esportazioni facoltative per il controllo precedente al voto e per le elezioni STV:

- **La pagina Voti (`View votes`):** Mostra i totali dei voti emessi, espressi e in attesa (inclusi i totali del peso del voto nei sondaggi ponderati), elenca ogni elettore avente diritto con chi lo ha invitato e quando si è unito, contrassegna chiunque sia stato aggiunto dopo l'apertura del voto (**Aggiunto dopo l'apertura**) e ti consente di cercare o filtrare per **Ha votato** e **Non ha votato**.
- **Esportazioni in formato foglio di calcolo (`XLSX` e `CSV`):** Disponibili da **Visualizza i voti** o dal menu del sondaggio dopo la chiusura del voto (oppure mentre i risultati sono visibili nei sondaggi palesi). Ogni file contiene tre sezioni o fogli: **Sondaggio** (impostazioni, orari di apertura e chiusura, quorum e totali emessi, espressi e non espressi), **Opzioni** (i risultati calcolati) e **Voti** (sondaggi palesi) o **Elettori** (sondaggi anonimi chiusi), così puoi controllare le somme direttamente in Excel o Google Fogli.
- **Esportazione dell'elenco elettori precedente al voto (`XLSX` e `CSV`):** Disponibile per gli amministratori del sondaggio in **Gestisci gli elettori** prima della chiusura di un sondaggio, così che uno scrutatore o un secondo amministratore possa esaminare gli elettori aventi diritto e i pesi di voto configurati prima che inizi il voto. Non include mai se qualcuno ha votato né alcun risultato.
- **Esportazione delle schede BLT (solo Elezione / STV):** Disponibile da **Visualizza i voti** o dal menu del sondaggio dopo la chiusura di un'elezione STV. Elenca le classifiche dei candidati raggruppate senza le identità degli elettori, così chiunque può riconteggiare l'elezione in uno strumento di conteggio STV indipendente.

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
2. Apri **Gestisci gli elettori** per controllare gli elettori aventi diritto e modificare eventuali pesi di voto individuali.
3. Seleziona **Esporta elenco elettori (XLSX)** o **Esporta elenco elettori (CSV)** per salvare una copia degli elettori aventi diritto e dei relativi pesi configurati prima dell'inizio del voto.
4. Fai esaminare l'elenco esportato a uno scrutatore o a un secondo amministratore e fai confermare il peso del voto totale emesso.
5. Apri il voto quando l'elenco è stato approvato.

Nei sondaggi anonimi, l'anonimato, il voto ponderato, le rimozioni di elettori e i pesi di voto esistenti vengono bloccati in modo permanente una volta aperto il voto. Gli amministratori possono comunque aggiungere elettori mentre il voto è aperto e possono esportare l'elenco elettori corrente in qualsiasi momento prima della chiusura; l'elenco elettori precedente alla chiusura non include mai se qualcuno ha votato né alcun risultato.

<!-- translation-section: named-polls -->

## Verifica dei sondaggi palesi

I sondaggi palesi registrano l'identità di ciascun elettore insieme alle sue scelte, ai timestamp e al peso del voto.

1. Scarica l'esportazione **XLSX** (o **CSV**) dopo la chiusura del sondaggio.
2. Nel foglio **Voti**, conferma che ogni riga corrisponda a un elettore avente diritto e controlla il relativo `vote_weight` (per i sondaggi ponderati).
3. Conta le righe con un timestamp `cast_at` e conferma che il totale corrisponda a `vote_count_cast` nel foglio **Sondaggio**. Per i sondaggi ponderati, somma `vote_weight` per le righe con voto espresso e non espresso e conferma che corrispondano a `vote_weight_cast` e `vote_weight_uncast`.
4. Ricalcola il totale di ciascuna opzione direttamente dalle colonne per opzione nel foglio **Voti** (moltiplicando ogni scelta per `vote_weight` nei sondaggi ponderati) e confrontalo con il foglio **Opzioni**.

<!-- translation-section: anonymous-unweighted-polls -->

## Verifica dei sondaggi anonimi non ponderati

I sondaggi anonimi non ponderati archiviano schede scollegate senza identità degli elettori, timestamp né ordine di invio. Le esportazioni includono l'elenco di partecipazione e i totali aggregati per opzione, senza le singole schede.

1. Scarica l'esportazione **XLSX** (o **CSV**) dopo la chiusura del sondaggio.
2. Nel foglio **Elettori**, conferma l'elettorato avente diritto e controlla eventuali elettori contrassegnati con `added_after_open`.
3. Quando la soglia di partecipazione è soddisfatta, conta le righe con `vote_cast = TRUE` e `vote_cast = FALSE` e verifica che corrispondano a `vote_count_cast`, `vote_count_uncast` e `vote_count_eligible` nel foglio **Sondaggio**.
4. Nel foglio **Opzioni**, fai quadrare i totali delle opzioni con `vote_count_cast`:
   - **Proposta** e **Scelta multipla a scelta singola:** La somma dei conteggi dei voti delle opzioni più **Nessuna delle precedenti** (se abilitata) è uguale a `vote_count_cast`.
   - **Scelta multipla a più scelte:** Il conteggio di ciascuna opzione è al massimo pari a `vote_count_cast`, e le selezioni totali rientrano nei limiti minimo e massimo di scelta del sondaggio moltiplicati per `vote_count_cast`.
   - **Voto a punti:** I punti totali su tutte le opzioni sono al massimo `points_per_voter × vote_count_cast`.
   - **Sondaggio di valutazione:** Il punteggio totale di ciascuna opzione è compreso tra `score_min × vote_count_cast` e `score_max × vote_count_cast`.
   - **Classifica delle preferenze:** Quando ogni elettore classifica lo stesso numero di opzioni `n`, i punti totali su tutte le opzioni sono uguali a `vote_count_cast × n × (n + 1) ÷ 2`.

<!-- translation-section: anonymous-weighted-polls -->

## Verifica dei sondaggi anonimi ponderati

Nei sondaggi anonimi ponderati, Loomio non memorizza mai singole schede ponderate né conteggi di elettori per opzione. Memorizzare una scheda insieme a un peso distintivo (come `12.375`) o abbinare i conteggi di elettori per opzione ai totali ponderati potrebbe rivelare come hanno votato specifici elettori. Invece, ogni voto viene aggiunto direttamente ai totali ponderati delle opzioni scelte al momento dell'invio.

1. Confronta l'elenco elettori precedente all'apertura (se esportato prima dell'apertura del voto) con il foglio **Elettori** nell'esportazione **XLSX** o **CSV** del sondaggio chiuso per confermare che i pesi esistenti non siano cambiati e identificare eventuali elettori aggiunti dopo l'apertura (`added_after_open = TRUE`).
2. Nel foglio **Elettori**, verifica sia il conteggio degli elettori sia le somme dei pesi:
   - Conta le righe con `vote_cast = TRUE` e `vote_cast = FALSE` confrontandole con `vote_count_cast` e `vote_count_uncast` nel foglio **Sondaggio**.
   - Somma `vote_weight` dove `vote_cast = TRUE` e conferma che sia uguale a `vote_weight_cast`.
   - Somma `vote_weight` dove `vote_cast = FALSE` e conferma che sia uguale a `vote_weight_uncast`.
   - Conferma che `vote_weight_cast + vote_weight_uncast = vote_weight_eligible`.
3. Nel foglio **Opzioni**, fai quadrare la colonna ponderata `score` con `vote_weight_cast`:
   - **Proposta** e **Scelta multipla a scelta singola:** La somma dei punteggi ponderati delle opzioni più `vote_weight_none_of_the_above` (se abilitata) è uguale a `vote_weight_cast`.
   - **Scelta multipla a più scelte:** Il punteggio ponderato di ciascuna opzione è al massimo pari a `vote_weight_cast`, e la somma dei punteggi ponderati delle opzioni rientra in `[choice_count_min, choice_count_max] × vote_weight_cast`.
   - **Voto a punti:** La somma dei punteggi ponderati delle opzioni è al massimo `points_per_voter × vote_weight_cast`.
   - **Sondaggio di valutazione:** La media ponderata `average` di ciascuna opzione è compresa tra `score_min` e `score_max`, e il suo punteggio ponderato `score` è compreso tra `score_min × vote_weight_cast` e `score_max × vote_weight_cast`.
   - **Classifica delle preferenze:** Quando ogni elettore classifica lo stesso numero di opzioni `n`, la somma dei punteggi ponderati delle opzioni è uguale a `vote_weight_cast × n × (n + 1) ÷ 2`.

Ad esempio, se tre elettori con pesi `2`, `1` e `1` votano in una Proposta (e un elettore con peso `2` non vota), il foglio **Elettori** totalizza `4` di peso espresso e `2` di peso non espresso (`6` aventi diritto), e i voti ponderati del foglio **Opzioni** tra Accordo, Disaccordo e Astensione sommano a `4`.

<!-- translation-section: stv-elections -->

## Verifica dei sondaggi Elezione (STV)

I sondaggi [Elezione (STV)](/en/user_manual/polls/stv) sono sempre non ponderati e possono essere verificati in due passaggi: verifica dell'elenco degli elettori e successivo riconteggio indipendente delle schede.

1. Scarica l'esportazione **XLSX** (o **CSV**) e controlla il foglio **Elettori** (o il foglio **Voti** per le elezioni palesi) per confermare l'idoneità e verificare che `vote_count_cast + vote_count_uncast = vote_count_eligible`.
2. Scarica l'esportazione **BLT** da **Visualizza i voti** o dal menu del sondaggio. Il file BLT elenca le classifiche dei candidati raggruppate per schema identico con il relativo numero di schede, senza identità degli elettori, ID delle schede né ordine di invio.
3. Conferma che la somma dei conteggi delle schede nel file BLT sia uguale a `vote_count_cast` nel foglio **Sondaggio**.
4. Carica il file BLT in uno strumento indipendente di conteggio STV configurato con gli stessi seggi, lo stesso metodo di conteggio (Scottish STV o Meek STV) e la stessa quota (Droop o Hare) per verificare i candidati eletti e i trasferimenti turno per turno.

<!-- translation-section: scope-of-audit -->

## Cosa dimostra e cosa non dimostra una verifica di Loomio

Una verifica di Loomio consente ad amministratori e membri di verificare in modo indipendente:

- chi aveva diritto di voto, chi l'ha invitato e se qualcuno è stato aggiunto dopo l'apertura;
- gli esatti pesi di voto bloccati per ciascun elettore;
- che i conteggi degli elettori e i pesi di voto emessi, espressi e non espressi coincidano;
- che i totali delle opzioni e i calcoli del quorum coincidano con la partecipazione espressa; e
- per le elezioni STV, che un riconteggio indipendente delle classifiche BLT esportate produca gli stessi vincitori.

Nei sondaggi anonimi, Loomio fornisce una separazione a livello applicativo tra le identità degli elettori e le scelte inviate. Non fornisce prove crittografiche (come ricevute verificabili end-to-end) che proteggano da un operatore del server con accesso diretto al database, ai backup o al codice in esecuzione. Le organizzazioni con requisiti legali per la verifica crittografica necessitano di un sistema di voto progettato specificamente per quel modello.
