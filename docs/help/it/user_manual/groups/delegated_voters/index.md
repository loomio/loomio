---
title: Delegati con diritto di voto
source_revision: 5afc0e1e6af2d772c11f3fd94efc0a183d7c61af
source_file: docs/help/en/user_manual/groups/delegated_voters/index.md
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-30'
sections:
  introduction: f3af3d8c76e44eda
generated:
  introduction: 86f3f91ebe02bc76
title_source: 71bebf9802e7d67d
title_generated: d7fe219b55c6c09c
---

<!-- translation-section: introduction -->

# Delegati con diritto di voto

Usa i delegati quando tutti i membri di un gruppo devono condividere lo stesso spazio di discussione, ma solo un insieme definito di membri, come i membri del consiglio di amministrazione o i rappresentanti eletti, deve poter votare. È più semplice che mantenere un sottogruppo separato al solo scopo di distinguere chi ha diritto di voto da chi non lo ha.

Usa invece un sottogruppo privato quando quei membri hanno anche bisogno di discussioni, file o un elenco dei membri che gli altri membri non devono vedere.

Solo un amministratore del gruppo può assegnare o revocare lo stato di delegato. Nella scheda **Membri** della pagina del tuo gruppo, seleziona **Azioni** (oppure seleziona gli avatar dei membri), scegli uno o più membri e seleziona **Rendi delegato** (o **Rimuovi delegato** per rimuovere la designazione).

![Azione Rendi delegato nella barra degli strumenti di selezione dei membri](member_make_delegate.png)

Per rendere i delegati gli elettori predefiniti per un processo decisionale ricorrente, imposta **Chi può votare?** su **Delegati** in un [modello di sondaggio](/en/user_manual/polls/poll_templates). Ogni volta che qualcuno avvia un voto da quel modello, **Delegati di [nome del gruppo]** è preselezionato in **Gestisci gli elettori**.

![Chi può votare impostato su Delegati in un modello di sondaggio](poll_invited_people_only.png)

Per ogni singolo sondaggio, quando si apre **Gestisci gli elettori** dopo aver avviato il sondaggio, rimuovi il gruppo preselezionato e seleziona **Delegati di [nome del gruppo]**.

![Opzione Delegati di All Hands Sailing Club in Gestisci gli elettori](poll_invite_delegates_group.png)

Per vedere tutti i delegati di un gruppo, apri la scheda **Membri** e seleziona **Delegati** dal menu dei filtri.
