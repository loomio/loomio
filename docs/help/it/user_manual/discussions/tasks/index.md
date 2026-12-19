---
title: Checklist
source_revision: 4b9b6ff229566ea03eb7e82e56e253145d4aeb91
source_file: docs/help/en/user_manual/discussions/tasks/index.md
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-20'
sections:
  introduction: 1ebb4ca7303b08b6
  add-a-checklist: d6bdf10fa968fe57
  checklists-views: b9d2b04272de5769
  working-with-items: d74545d03e449a0c
  intended-limits: 2957594922ce7fe1
generated:
  introduction: 10848bcfe0af5884
  add-a-checklist: 3ab6d598a88a0a26
  checklists-views: 66bc45620b19a21a
  working-with-items: 9472ff405d3a17fc
  intended-limits: 12c3347fbb73b705
title_source: 4d03ed9d62c879a9
title_generated: 7346030400bf2031
---

<!-- translation-section: introduction -->

# Checklist

Le checklist ti permettono di aggiungere caselle di controllo interattive all'interno di discussioni, commenti, sondaggi e conclusioni, per poi visualizzare le voci aperte in un gruppo o assegnate a te.

Le checklist vivono all'interno dei tuoi post anziché in un gestore di compiti separato. Il loro punto di forza è mantenere le azioni concordate accanto al contesto in cui sono state decise, come verbali di riunione, prossimi passi nella conclusione di un sondaggio, elenchi per la preparazione di un evento o l'indicazione di chi si è offerto volontario per un'azione.

<!-- translation-section: add-a-checklist -->

## Aggiungere una checklist

Mentre scrivi una discussione, un sondaggio, una conclusione o un commento, espandi la barra degli strumenti di formattazione e seleziona **Checklist**, quindi digita ogni voce accanto alla relativa casella di controllo.

Se scrivi in Markdown, puoi creare checklist direttamente usando la sintassi standard delle caselle di controllo:

```markdown
- [ ] Open item
- [x] Completed item
- [-] Dismissed item
```

Menziona un membro del gruppo con **@** all'interno di una voce della checklist per assegnargliela. Menzionare qualcuno gli invia una notifica come di consueto e aggiunge la voce alla sua vista personale **Checklist**.

Includi una o più date nel formato `YYYY-MM-DD` (ad esempio, `2026-12-18`, oppure sia una data di promemoria sia una data di scadenza) in una voce della checklist assegnata per programmare una notifica alle 7:00 di ciascuna data nel fuso orario dell'utente assegnato, solo se la voce non è contrassegnata come completata o ignorata. Le notifiche seguono le preferenze di notifica della conversazione, del gruppo e dell'account dell'utente; le date scritte in altri formati (come `Dec 18`) non programmano promemoria e i gruppi in cui le Checklist sono disattivate ignorano i promemoria per le date.

![Barra degli strumenti dell'editor che evidenzia Checklist con una voce della checklist della regata assegnata](tasklist2.png)

<!-- translation-section: checklists-views -->

## Viste delle checklist

Loomio raccoglie le voci delle checklist dalle conversazioni sbloccate in due viste, raggruppate per la conversazione, il sondaggio o il commento a cui appartengono:

- **Tutti i gruppi → Checklist** mostra per impostazione predefinita le voci delle checklist nei tuoi gruppi in cui sei stato **@menzionato**, con un filtro per passare a **Dai miei post** o **Assegnati o dai miei post**.
- **Pagina del gruppo → Checklist** mostra le voci delle checklist in tutto il gruppo (e facoltativamente nei sottogruppi), con filtri per stato (**Da fare**, **Eseguiti**, **Ignorati** o **Tutte**), persona, sottogruppo, tag di categoria e ricerca.

Ogni voce rimanda direttamente al post di origine così puoi leggere il contesto circostante. Le conversazioni e i post con checklist mostrano anche un contatore compatto di completamento (come **2/5**) nelle anteprime delle conversazioni, nelle intestazioni delle voci e nelle schede Checklist, contando le voci aperte e completate ed escludendo quelle ignorate. Quando una conversazione viene bloccata, le voci della sua checklist scompaiono automaticamente dalle viste attive delle Checklist pur rimanendo intatte nella conversazione.

Gli amministratori del gruppo possono attivare o disattivare la scheda Checklist in **Impostazioni → Funzionalità**.

![Pagina Checklist della dashboard che mostra voci aperte e completate della regata con i filtri](task_list.png)

<!-- translation-section: working-with-items -->

## Completare, ignorare e modificare le voci

![Contesto della conversazione visualizzato che mostra una voce completata della checklist contrassegnata](taskdone.png)

Le voci delle checklist hanno tre stati, tutti salvati direttamente nel contenuto del post:

- **Aperta (`[ ]`):** appare sotto **Da fare** e contribuisce al conteggio del badge delle voci aperte.
- **Fatto (`[x]`):** seleziona la casella di controllo accanto a una voce durante la modifica, durante la lettura del post o dalla vista **Checklist**. Selezionala di nuovo per riaprire la voce.
- **Ignorati (`[-]`):** seleziona **Ignora** su una voce aperta nella vista **Checklist** quando una voce non è più necessaria. La voce rimane visibile nel post come barrata invece di cancellare gli appunti della riunione e non conta più come aperta. Seleziona **Ripristina** nella vista **Checklist** (oppure seleziona la sua casella ignorata nel post) per riaprirla.

### Permessi e cronologia

- **Contrassegnare o ignorare:** chiunque possa modificare il post — o chiunque sia **@menzionato** in quella voce della checklist — può contrassegnarla come completata, riaprirla o ignorarla. Ciò significa che una persona a cui è stata assegnata una voce nel commento di un altro membro può completarla o ignorarla senza aver bisogno del permesso di modificare quel commento.
- **Modificare o eliminare:** nella vista **Checklist**, seleziona **Modifica** su una scheda per modificare o eliminare le voci della checklist nella discussione, nel sondaggio o nel commento di origine. Il pulsante **Modifica** appare solo quando hai il permesso di modificare quel post.
- **Cronologia delle revisioni:** poiché gli stati delle checklist risiedono nel contenuto del post, contrassegnare, ignorare, modificare o eliminare una voce viene registrato nella cronologia delle revisioni del post.

Le checklist vengono riportate anche nelle notifiche email (`☐`, `☑`, `⊘`), nelle integrazioni di chat e nelle esportazioni Markdown.

<!-- translation-section: intended-limits -->

## Limiti intenzionali

Le checklist sono intenzionalmente leggere affinché Loomio rimanga concentrato sulla discussione e sul processo decisionale, invece di diventare un sistema di gestione dei progetti.

- Non ci sono selettori di data, pianificazioni personalizzate dei promemoria, priorità, dipendenze, bacheche Kanban o flussi di lavoro per compiti ricorrenti.
- Le checklist funzionano al meglio per brevi elenchi di azioni concrete legate a una conversazione o a una decisione.
- Se il tuo team ha bisogno di monitorare progetti o sprint, mantieni la decisione e la conclusione ad alto livello in Loomio e inserisci un link al tuo strumento dedicato di gestione dei progetti. Vedi [Integrazioni](/en/user_manual/integrations) per scoprire come Loomio si integra con altri strumenti.
