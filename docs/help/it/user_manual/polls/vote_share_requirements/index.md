---
title: Requisiti di quota di voto
source_revision: d5292319e5aec268f9803c3573f75f68c894a0f5
source_file: docs/help/en/user_manual/polls/vote_share_requirements/index.md
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-18'
sections:
  introduction: bfe672c0f61b33dd
  eligible-voters-and-votes-cast: 3da20b2702f969f3
  different-vote-share-requirements: 0707fe507dfba2b9
  detailed-example: 53178bd6f88ae9b1
generated:
  introduction: faf4b0923d9fd93a
  eligible-voters-and-votes-cast: 0454eed32bdc193b
  different-vote-share-requirements: cb76971b875f9388
  detailed-example: 8ef22f18704da712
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

La percentuale può essere calcolata sui **Voti espressi** o sugli **Elettori aventi diritto**.

**Elettori aventi diritto** indica tutte le persone che possono votare sulla proposta. **Voti espressi** indica solo i voti che sono stati inviati.

Un requisito di accordo del 75 percento degli elettori aventi diritto è soddisfatto solo quando almeno il 75 percento di tutti gli elettori aventi diritto sceglie quell'opzione.

Un requisito di accordo del 60 percento dei voti espressi è soddisfatto quando il 60 percento dei voti inviati sostiene l'opzione, indipendentemente dalla partecipazione complessiva. Aggiungi un quorum quando il tuo processo richiede anche un livello minimo di partecipazione.

Con il [voto ponderato](/en/user_manual/polls/weighted_voting), entrambe le basi di calcolo usano i pesi di voto. **Peso dei voti espressi** confronta il totale ponderato dell'opzione con il peso totale dei voti espressi. **Peso dei voti aventi diritto** confronta il peso degli elettori che scelgono l'opzione con il peso di tutti gli elettori aventi diritto, comprese le persone che non hanno votato. Per esempio, un elettore che detiene 70 unità su un peso totale di 100 dei voti aventi diritto può soddisfare un requisito di accordo del 60 percento basato sul peso dei voti aventi diritto.

<!-- translation-section: different-vote-share-requirements -->

## Diversi requisiti di quota di voto

Una proposta può avere requisiti su più di un'opzione. Per esempio:

- Accordo deve raggiungere almeno il 75 percento degli elettori aventi diritto.
- Astensione non deve superare il 30 percento dei voti espressi.
- Blocco non deve superare lo 0 percento dei voti espressi.

Impostare un'opzione su **Non più dello 0%** è una pratica comune. Significa che la proposta non può essere approvata se qualcuno sceglie quell'opzione. Usa questa impostazione su **Blocco** affinché un singolo blocco fermi la proposta.

Con il voto ponderato, solo un blocco con un peso del voto positivo supera un requisito dello 0 percento. Un blocco con peso `0` non aggiunge peso al risultato.

Puoi anche aggiungere requisiti a un [modello di sondaggio](/en/user_manual/polls/poll_templates/) affinché le nuove proposte create da quel modello li usino per impostazione predefinita.

<!-- translation-section: detailed-example -->

## Esempio dettagliato

All Hands Sailing Club sta votando una mozione statutaria per fissare la quota associativa annuale 2026–27 a 165 $ (tariffa standard) e 75 $ (studenti e tariffa agevolata). Cinque membri del comitato hanno diritto di voto.

Lo statuto del club richiede che almeno il 75 percento degli elettori aventi diritto esprima accordo. Ryan modifica l'opzione **Favorevole** della proposta, attiva il relativo requisito di quota di voto e lo imposta su **Almeno il 75% degli Elettori aventi diritto**.

![L'opzione Accordo con un requisito di almeno il 75 percento degli elettori aventi diritto, con il selettore tra Elettori aventi diritto e Voti espressi](./agree-vote-option.png)

Ryan imposta anche un quorum del 60 percento. Ryan e Jo votano Accordo. Tutti i voti inviati sostengono la proposta, ma rappresentano solo il 40 percento degli elettori aventi diritto, quindi nessuno dei due requisiti è soddisfatto.

![Due persone su cinque hanno votato Accordo e nessuno dei due requisiti è soddisfatto](./first-vote-breakdown.png)

Hannah e Tessa votano poi Accordo, mentre Liam vota Disaccordo. Tutte e cinque le persone hanno votato, raggiungendo il quorum, e quattro elettori aventi diritto su cinque hanno espresso accordo. L'accordo dell'80 percento supera il requisito di quota di voto del 75 percento, quindi entrambi i requisiti mostrano un segno di spunta verde.

![Tutte e cinque le persone hanno votato ed entrambi i requisiti sono soddisfatti](./final-vote-breakdown.png)
