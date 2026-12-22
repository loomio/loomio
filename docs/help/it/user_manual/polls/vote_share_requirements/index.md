---
title: Requisiti di quota di voto
source_revision: 71806cdae01715d0b92e9b60aa406876cea145fc
source_file: docs/help/en/user_manual/polls/vote_share_requirements/index.md
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-21'
sections:
  introduction: bfe672c0f61b33dd
  eligible-voters-and-votes-cast: 7c8fcdebbd66f6db
  different-vote-share-requirements: 82feaa7a04c57c6c
  detailed-example: 6d0ad050c296a5ae
  exclude-from-votes-cast: acfd9289bb6199b7
generated:
  introduction: faf4b0923d9fd93a
  eligible-voters-and-votes-cast: 411372fd31b6070d
  different-vote-share-requirements: 4617ef87a78ba9b6
  detailed-example: 78dddee6a3d68f01
  exclude-from-votes-cast: 60a573fc47a64585
title_source: a654891ca817844e
title_generated: d852e35efaa49f9a
---

<!-- translation-section: introduction -->

# Requisiti di quota di voto

Imposta un requisito di quota di voto su un'opzione quando, per essere approvata, una proposta deve ricevere una percentuale minima di sostegno o rimanere al di sotto di una percentuale massima di opposizione.

Puoi combinare i requisiti di quota di voto con un [quorum](/en/user_manual/polls/quorum/) per richiedere sia una partecipazione sufficiente sia una determinata distribuzione dei voti.

Nel modulo della proposta, seleziona l'icona di modifica accanto a un'opzione.

<!-- translation-section: eligible-voters-and-votes-cast -->

## Elettori aventi diritto e voti espressi

La percentuale può essere calcolata sui **Voti espressi** o sugli **Elettori aventi diritto**, usando uno di quattro confronti: **Almeno**, **Più di**, **Non più di** o **Meno di**.

**Elettori aventi diritto** indica tutte le persone che possono votare sulla proposta. **Voti espressi** indica solo i voti che sono stati inviati.

Un requisito di **Almeno il 75%** degli elettori aventi diritto è soddisfatto quando il 75 percento o più di tutti gli elettori aventi diritto sceglie quell'opzione. Un requisito di **Più del 50%** dei voti espressi richiede strettamente più della metà dei voti inviati, quindi una parità esatta 50–50 non è sufficiente.

Un requisito basato sui voti espressi valuta solo i voti inviati, indipendentemente dalla partecipazione complessiva. Aggiungi un [quorum](/en/user_manual/polls/quorum/) quando il tuo processo richiede anche un livello minimo di partecipazione.

Con il [voto ponderato](/en/user_manual/polls/weighted_voting), entrambe le basi di calcolo usano i pesi di voto. **Peso dei voti espressi** confronta il totale ponderato dell'opzione con tutto il peso dei voti espressi. **Peso dei voti aventi diritto** lo confronta con il peso di tutti gli elettori aventi diritto, comprese le persone che non hanno votato. Per esempio, un elettore con 70 su 100 di peso dei voti aventi diritto può soddisfare un requisito di accordo del 60 percento basato sul peso dei voti aventi diritto.

<!-- translation-section: exclude-from-votes-cast -->

## Escludi un'opzione dai voti espressi

Spunta **Conta solo per il quorum** su un'opzione **Astenuto** quando le tue regole contano le astensioni per la partecipazione e il quorum senza diluire la percentuale dei voti espressi per le altre opzioni.

Per esempio, in una proposta con **Sì**, **No** e **Astenuto**, escludere **Astenuto** dai voti espressi e impostare **Sì** su **Più del 50% dei Voti espressi** significa che la proposta viene approvata ogni volta che più persone votano **Sì** rispetto a **No**, indipendentemente da quante scelgono **Astenuto**. Chi vota **Astenuto** conta comunque per la partecipazione e il quorum.

Un'opzione esclusa dai voti espressi non può essere verificata rispetto ai **Voti espressi** (o al **Peso dei voti espressi**), ma può comunque essere verificata rispetto agli **Elettori aventi diritto** (o al **Peso dei voti aventi diritto**).

<!-- translation-section: different-vote-share-requirements -->

## Diversi requisiti di quota di voto

Una proposta può avere requisiti su più di un'opzione. Per esempio:

- Accordo deve raggiungere almeno il 75 percento degli elettori aventi diritto.
- Astensione non deve superare il 30 percento dei voti espressi.
- Blocco non deve superare lo 0 percento dei voti espressi.

Impostare un'opzione su **Non più dello 0%** è una pratica comune. Significa che la proposta non può essere approvata se qualcuno sceglie quell'opzione. Usa questa impostazione su **Blocco** affinché un singolo blocco fermi la proposta. Il modello predefinito **Maggioranza** usa **Più del 50% dei Voti espressi** su **Sì**.

Con il voto ponderato, solo un blocco con un peso del voto positivo supera un requisito dello 0 percento. Un blocco con peso `0` non aggiunge peso al risultato.

Puoi anche aggiungere requisiti a un [modello di sondaggio](/en/user_manual/polls/poll_templates/) affinché le nuove proposte create da quel modello li usino per impostazione predefinita.

<!-- translation-section: detailed-example -->

## Esempio dettagliato

All Hands Sailing Club sta votando una mozione statutaria per fissare la quota associativa annuale 2026–27 a 165 $ (tariffa standard) e 75 $ (studenti e tariffa agevolata). Cinque membri del comitato hanno diritto di voto.

Lo statuto del club richiede un **quorum del 60 percento** (almeno tre membri su cinque devono votare) e **almeno il 75 percento dei voti espressi** in accordo. Ryan modifica l'opzione **Favorevole** della proposta, attiva il relativo requisito di quota di voto e lo imposta su **Almeno il 75% dei Voti espressi**.

![L'opzione Accordo con un requisito di almeno il 75 percento dei voti espressi, con il selettore tra Voti espressi ed Elettori aventi diritto](./agree-vote-option.png)

Ryan imposta anche un quorum del 60 percento. Ryan e Jo votano Accordo. **Favorevole** raggiunge il 100 percento dei voti espressi — superando il requisito di quota di voto del 75 percento — ma la partecipazione è solo del 40 percento, quindi il quorum del 60 percento non è ancora raggiunto.

![Due persone su cinque hanno votato Accordo, soddisfacendo il requisito di quota di voto del 75 percento ma non il quorum del 60 percento](./first-vote-breakdown.png)

Hannah e Tessa votano poi Accordo, mentre Liam vota Disaccordo. Tutte e cinque le persone hanno votato (partecipazione del 100 percento, soddisfacendo il quorum del 60 percento) e quattro dei cinque voti espressi sono in accordo (80 percento, superando il requisito di quota di voto del 75 percento), quindi entrambi i requisiti mostrano un segno di spunta verde.

![Tutte e cinque le persone hanno votato ed entrambi i requisiti sono soddisfatti](./final-vote-breakdown.png)
