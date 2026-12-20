---
title: Quorum
source_revision: 1a05b2922c155f10c3a3c2750afd7a24649fbb1a
source_file: docs/help/en/user_manual/polls/quorum/index.md
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-21'
sections:
  introduction: 0dc1d52da1b95d96
  example-scenario: a9523607967e6165
generated:
  introduction: 9762c8bef689ad74
  example-scenario: 44be98dc8a17d535
title_source: 18ed8b6c5ab90343
title_generated: 18ed8b6c5ab90343
---

<!-- translation-section: introduction -->

# Quorum

Il quorum è la percentuale minima di elettori aventi diritto che devono partecipare affinché un sondaggio possa essere approvato. Usalo quando il tuo processo decisionale richiede un livello minimo di partecipazione.

Con il [voto ponderato](/en/user_manual/polls/weighted_voting), il quorum si basa sui pesi di voto. Per esempio, Mateo ha un peso del voto di `2`, Ryan di `1` e Jo di `1`. Se vota solo Mateo, ha partecipato la metà del peso totale dei voti degli elettori aventi diritto. Se vota anche Ryan, la partecipazione raggiunge il 75 percento, soddisfacendo un quorum del 60 percento.

Quando crei un sondaggio, scegli **Almeno** o **Più di** sotto **Quorum** e inserisci la percentuale richiesta. Usa **Almeno** quando il raggiungimento della percentuale esatta soddisfa il quorum (per esempio, il 60 percento o più), oppure **Più di** quando la partecipazione deve essere strettamente superiore alla percentuale (per esempio, più del 50 percento per una maggioranza assoluta). Lascia vuota la percentuale quando non è richiesto alcun quorum.

![L'impostazione Quorum con un quorum di partecipazione del 60 percento](./quorum-section.png)

Puoi anche impostare un quorum in un [modello di sondaggio](/en/user_manual/polls/poll_templates/) affinché i sondaggi creati da quel modello lo utilizzino per impostazione predefinita.

Se un sondaggio si chiude senza raggiungere il quorum, Loomio mostra che il quorum non è stato raggiunto. Il sondaggio non viene prorogato né annullato automaticamente: un amministratore della conversazione può riaprire il sondaggio (se consentito) o condividere una conclusione che spieghi cosa succede dopo.

<!-- translation-section: example-scenario -->

## Scenario di esempio

All Hands Sailing Club sta votando su 2.800 $ provenienti dalla Club Regatta Reserve per i Regional Coastal Championships.

Mateo seleziona **Inizia una votazione**, sceglie un modello di proposta, compila il titolo, i dettagli e le opzioni, inserisce **60** con **Almeno** sotto **Quorum**, invita i cinque membri del comitato responsabili dei finanziamenti per le regate in **Gestisci gli elettori** e imposta gli orari di votazione in **Apertura e chiusura**.

Mateo e Ryan votano Accordo. Il grafico si aggiorna, ma due elettori aventi diritto su cinque rappresentano solo il 40 percento di partecipazione, quindi il quorum non è ancora raggiunto.

![Due voti espressi su cinque e quorum non ancora raggiunto](pie-chart-40.png)

Jo vota poi Accordo. Tre elettori aventi diritto su cinque hanno partecipato, raggiungendo il quorum del 60 percento. Il requisito ora mostra un segno di spunta verde. Mateo può chiudere il sondaggio in anticipo o aspettare gli elettori rimanenti.

![Tre voti espressi su cinque e quorum del 60 percento raggiunto](pie-chart-60.png)
