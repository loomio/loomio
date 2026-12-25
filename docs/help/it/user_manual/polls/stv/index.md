---
title: Elezione
source_revision: 1de7c0a3b40114e2b45d8096cc3ef0799fd05ab7
source_file: docs/help/en/user_manual/polls/stv/index.md
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-26'
sections:
  introduction: 85c5630174750c70
  when-to-use-stv: afa3242074d43135
  creating-an-stv-election: 49e6b5f98e0be653
  number-of-seats: 2a5074b9749c32ea
  counting-method: b7ff2dce779d15c1
  quota-type: cc4e99132e1ac8ab
  how-voting-works: fe80f797ed3a81cb
  how-counting-works: 794084f981b2cf3f
  understanding-results: 1bc25e0f669fdaf0
  method-and-quota: 90113296c3d59816
  elected-candidates: 7ac0bae756fa5608
  round-by-round-details: e56f85e9e615c724
  exporting-ballots: e8609ddd8913e9c6
  share-an-outcome: fb4f8a3fd4f4322a
generated:
  introduction: a9e731b3500bf8fb
  when-to-use-stv: 764552f019adbd0f
  creating-an-stv-election: 9f2f89f5e4ea2409
  number-of-seats: 9dd4b102a88a3ff7
  counting-method: 1e567367c1d5be0b
  quota-type: 2202377fa7f8f030
  how-voting-works: 3492c16224395868
  how-counting-works: 1b18cc74d52c618c
  understanding-results: a7378d14e7e3a08b
  method-and-quota: 51433d3e7cc0a9c4
  elected-candidates: e9c91eea9fdae683
  round-by-round-details: 344b846352fe7fb8
  exporting-ballots: 1b51faec3dd0da18
  share-an-outcome: 811bc1d8c56787f3
title_source: 4e5c805d417e4c1e
title_generated: 3b672f25704600c2
---

<!-- translation-section: introduction -->

# Elezione

Il sondaggio **Elezione** di Loomio usa il **voto singolo trasferibile (STV)**, un metodo di voto basato sull'ordine di preferenza per eleggere una o più persone tra un insieme di candidati. Nelle elezioni con più eletti offre una rappresentanza proporzionale, garantendo che i candidati eletti riflettano la diversità di opinioni degli elettori. Quando si elegge una sola persona, funziona come un ballottaggio istantaneo.

<!-- translation-section: when-to-use-stv -->

## Quando usare Elezione

Usa un'Elezione quando devi:

- Eleggere un **comitato, un consiglio o una delegazione** tra le persone candidate
- Garantire una **rappresentanza proporzionale**, in cui le minoranze possano ottenere seggi in proporzione al sostegno ricevuto
- Eleggere una **sola persona** con un ballottaggio istantaneo, in cui i voti per l'opzione con meno voti vengono trasferiti alle scelte successive degli elettori finché un'opzione raggiunge la maggioranza

>[!NOTE]
>STV **non** è lo stesso del [sondaggio classifica delle preferenze](/en/user_manual/polls/rank) di Loomio. La classifica delle preferenze somma i punti di tutte le scelte per ottenere un ordine di preferenza complessivo. STV usa turni di eliminazione e trasferimenti di voti e funziona sia per le elezioni con un solo eletto sia per quelle con più eletti.

<!-- translation-section: creating-an-stv-election -->

## Creare un'Elezione

Quando avvii un sondaggio, seleziona **Elezione** come tipo di sondaggio, poi aggiungi i candidati come opzioni del sondaggio. Puoi personalizzare l'elezione impostando il **numero di seggi**, il **metodo di conteggio** e il **tipo di quota**.

In questo esempio, All Hands Sailing Club sta eleggendo tre membri del comitato per un mandato di due anni. Il modulo spiega il ruolo, elenca cinque candidati e usa Scottish STV con la quota Droop.

![Il modulo Elezione che mostra tre seggi, Scottish STV, la quota Droop e cinque candidati](form.png)

<!-- translation-section: number-of-seats -->

### Numero di seggi

Il numero di persone da eleggere. Deve essere almeno 1 e inferiore al numero di candidati. Imposta questo valore su 1 per un'elezione con un solo eletto e ballottaggio istantaneo.

<!-- translation-section: counting-method -->

### Metodo di conteggio

Sono disponibili due metodi per contare i voti:

Scottish STV
  : Consigliato. Il metodo Gregory inclusivo ponderato (WIGM), usato nelle elezioni locali scozzesi dal 2007. Ha regole ben definite e semplici. È il più adatto alla maggior parte delle organizzazioni.
  
Meek STV
  : Un metodo più preciso, il cui conteggio può essere eseguito solo da un computer. Quando un candidato viene eletto, Meek continua a trasferire la parte di ciascun voto che non gli serve alle preferenze successive dell'elettore, compresi i voti che gli arrivano più avanti nel conteggio. Quando un candidato viene eliminato, i voti vengono ricontati come se quel candidato non si fosse mai presentato. Rispetto a Scottish STV, si disperdono meno voti, ma il conteggio non può essere verificato a mano.

<!-- translation-section: quota-type -->

### Tipo di quota

La quota è il numero minimo di voti necessario a un candidato per ottenere un seggio. Può essere:

Droop
  : Consigliata. La quota standard per le elezioni STV, usata in Irlanda, Australia e Scozia. È la quota più piccola che può essere raggiunta da un numero di candidati non superiore al numero di seggi. Un gruppo di elettori che mette i propri candidati ai primi posti ottiene almeno tanti seggi quante sono le quote di voti di cui dispone. Si calcola così:
\\[ floor(\frac{votes}{(seats + 1)}) + 1 \\]

Hare
  : Una quota più alta. I gruppi con molti voti ne usano di più per ogni seggio che ottengono, quindi i gruppi più piccoli hanno maggiori probabilità di ottenere gli ultimi seggi. Si calcola così:
    \\[ \frac{votes}{seats}\\]

In entrambe le formule, *votes* è il numero di schede che indicano almeno un candidato in ordine di preferenza.

Meek STV calcola la quota senza arrotondamenti, usando votes ÷ (seats + 1) per Droop. Ricalcola la quota a ogni turno in base ai voti ancora attribuiti ai candidati, e un candidato deve superarla per essere eletto.
  
  >[!TIP]
  > La quota Droop corrisponde sempre a un numero di voti inferiore alla quota Hare. Con 100 voti e quattro seggi, la quota Droop è 21 e la quota Hare è 25. Con 100 voti e un seggio, la quota Droop è 51 (una maggioranza, superiore al 50%) e la quota Hare è 100, quindi Droop è la scelta adatta alle elezioni con un solo eletto.

<!-- translation-section: how-voting-works -->

## Come si vota

In questo esempio, All Hands Sailing Club sta eleggendo tre membri per il proprio comitato di volontari. Gli elettori trascinano i candidati sopra la linea e li classificano in ordine di preferenza:

![Una scheda STV con i candidati trascinati sopra la linea in ordine di preferenza](stv-vote-in-progress.png)

- **Preferenza 1** = candidato preferito
- **Preferenza 2** = seconda scelta
- Continua a classificare tutti i candidati che desideri

Gli elettori devono classificare almeno un candidato, ma non devono necessariamente classificarli tutti. Il numero di candidati che un elettore può classificare non è limitato dal numero di seggi: anche in un'elezione con un solo eletto, gli elettori possono indicare scelte alternative fino a includere tutti i candidati. I candidati non classificati non ricevono alcun sostegno da quell'elettore.

I sondaggi STV non hanno un'opzione Astensione integrata. I membri che desiderano astenersi possono semplicemente non votare. Evita di aggiungere "Astensione" come opzione tra i candidati, a meno che tu non abbia bisogno di registrare le astensioni sulla scheda, perché Loomio la conteggia come qualsiasi altro candidato: le schede che la includono nell'ordine di preferenza contribuiscono al calcolo della quota e, se un numero sufficiente di elettori la indica come prima scelta, può restare in gara più a lungo di altre opzioni o sconfiggerle.

<!-- translation-section: how-counting-works -->

## Come funziona il conteggio
Il conteggio si svolge così:

1. Viene calcolata una **quota** (il numero minimo di voti necessario per ottenere un seggio).
2. Vengono contate le **Prime preferenze** per ciascun candidato.
3. Ogni candidato che raggiunge la quota viene **eletto**. I suoi voti in eccesso (oltre la quota) vengono **trasferiti** alle preferenze successive degli elettori con un valore frazionario, partendo dal surplus più grande. I voti vengono trasferiti solo ai candidati ancora in conteggio.
4. Se non rimane alcun surplus da trasferire, il candidato con il **minor numero di voti viene eliminato**. I suoi voti vengono trasferiti alle preferenze successive degli elettori con il loro valore intero.
5. Quando il numero di candidati rimasti è uguale al numero di seggi ancora da assegnare, vengono tutti eletti, anche se non hanno raggiunto la quota.
6. Altrimenti, il conteggio riprende dal punto 3 finché tutti i seggi sono assegnati.

Il valore frazionario distribuisce solo i voti che non servono a un candidato eletto. Per esempio, se la quota è 26 e un candidato ha 40 voti, il suo surplus è 14. Ciascuna delle sue 40 schede passa alla preferenza successiva con un valore di 14 ÷ 40 = 0,35 voti.

In Scottish STV, il valore di ogni voto trasferito viene arrotondato per difetto a cinque cifre decimali, come nelle elezioni dei consigli locali scozzesi.

Se due o più candidati hanno il minor numero di voti, viene eliminato quello che aveva meno voti nel turno precedente più recente in cui i loro conteggi erano diversi.

>[!TIP]
>Una scheda conta solo finché indica una preferenza per un candidato ancora in conteggio. Quando non ne rimane nessuno, la scheda è "esaurita" e non conta più.

<!-- translation-section: understanding-results -->

## Comprendere i risultati

Dopo la chiusura del sondaggio, i risultati vengono visualizzati in diverse sezioni. In questa elezione, Mei-Ling Zhou, Priya Nair e Mateo Silva ottengono i tre seggi del comitato:

![Riepilogo dei risultati STV che mostra Scottish STV, la quota Droop e i tre candidati eletti](stv-results-summary.png)

<!-- translation-section: method-and-quota -->

### Metodo e quota

In alto vedrai il metodo di conteggio (Scottish STV o Meek STV) e il tipo di quota (Droop o Hare), insieme alla quota: il numero di voti necessario a un candidato per ottenere un seggio.

<!-- translation-section: elected-candidates -->

### Candidati eletti

Una tabella riepilogativa degli eletti con cinque colonne:

| Colonna | Significato |
|--------|---------|
| **Candidato** | Il nome del candidato eletto |
| **Round eletto** | Il turno di conteggio in cui il candidato ha raggiunto la quota e ottenuto un seggio. Il turno 1 indica che è stato eletto con le sole prime preferenze; i turni successivi indicano che ha avuto bisogno di voti trasferiti da candidati eliminati o con un surplus. |
| **Prime preferenze** | Il numero di elettori che hanno indicato questo candidato come prima scelta. Mostra il sostegno diretto al candidato prima di qualsiasi trasferimento di voti. |
| **Conteggio finale** | Il conteggio dei voti del candidato al momento della sua elezione. A causa dei trasferimenti di voti, è spesso superiore al numero delle sue prime preferenze. |
| **Surplus** | Di quanto il conteggio finale del candidato ha superato la quota (conteggio finale meno quota). Un surplus maggiore indica un sostegno più forte rispetto a quello necessario per essere eletto. In Scottish STV, questo surplus viene ridistribuito alle preferenze successive degli elettori. |

A volte i turni precedenti non permettono di risolvere una parità. Se la parità non cambia chi viene eletto, il conteggio prosegue. Se invece lo cambia, il conteggio si ferma a quel turno. I candidati che vengono eletti comunque si risolva la parità sono indicati come eletti. I candidati che potrebbero essere eletti o meno a seconda di come si risolve la parità sono mostrati in una tabella separata. Loomio li indica come a pari merito anziché sceglierne uno a caso.

<!-- translation-section: round-by-round-details -->

### Dettagli turno per turno

Espandi **Dettagli round per round** per vedere i trasferimenti di voti e le eliminazioni. Ogni riga rappresenta un candidato e ogni colonna un turno di conteggio. Ogni numero indica i voti attribuiti al candidato all'inizio di quel turno:

![Tabella espansa dei dettagli turno per turno STV che mostra i trasferimenti di surplus e i turni di eliminazione](stv-results.png)

L'evidenziazione verde indica quando un candidato è stato eletto, quella rossa quando è stato eliminato e quella arancione quando si è trovato a pari merito.

<!-- translation-section: share-an-outcome -->

## Condividi una conclusione

Quando le elezioni si chiudono, condividi una conclusione. Indica i nomi delle persone elette e quando inizia il loro incarico. Consulta [Condividi una conclusione](/en/user_manual/polls/intro_to_decisions#5-share-an-outcome) per sapere come funzionano le conclusioni.

<!-- translation-section: exporting-ballots -->

## Esportare le schede

Dopo la chiusura delle elezioni, le persone che possono visualizzare i risultati possono esportare le schede in formato BLT per un riconteggio o una verifica indipendente. L'esportazione contiene le preferenze ordinate per i candidati e raggruppa gli ordinamenti identici in un'unica riga con il numero di schede corrispondenti. Per le elezioni anonime, non contiene le identità degli elettori, gli identificativi delle schede, gli orari di invio o l'ordine di invio. Consulta [Verifica dei risultati del sondaggio](/en/user_manual/polls/auditing_results#auditing-election-stv-polls) per sapere come combinare l'elenco degli elettori e l'esportazione BLT in una verifica.
