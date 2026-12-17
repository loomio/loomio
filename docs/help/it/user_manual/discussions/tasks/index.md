---
title: Checklist
source_revision: 40c4188d88caa57bdf3a78d639031a03fcee385d
source_file: docs/help/en/user_manual/discussions/tasks/index.md
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-17'
sections:
  introduction: 1ebb4ca7303b08b6
  add-a-checklist: d14d992eb2736e47
  checklists-views: 19f776bd13c84877
  working-with-items: ab69c75e639a4118
  intended-limits: e493e96ae1ac227d
generated:
  introduction: 821630999c381512
  add-a-checklist: 76dcaf647366ca1e
  checklists-views: 0ecb053771cf0dd7
  working-with-items: b70aa3c01f3d04fa
  intended-limits: ac1b79ec7ccea517
title_source: 4d03ed9d62c879a9
title_generated: 7346030400bf2031
---

<!-- translation-section: introduction -->

# Checklist

Le checklist ti permettono di aggiungere caselle di controllo interattive all'interno di discussioni, commenti, sondaggi e conclusioni, e poi di visualizzare gli elementi aperti in un gruppo o assegnati a te.

Le checklist vivono all'interno dei tuoi post invece che in un gestore di compiti separato. Il loro punto di forza è mantenere le azioni concordate accanto al contesto in cui sono state decise, come i verbali delle riunioni, i passi successivi nella conclusione di un sondaggio, gli elenchi per la preparazione di un evento o l'indicazione di chi si è offerto volontario per un'azione.

<!-- translation-section: add-a-checklist -->

## Aggiungi una checklist

Mentre scrivi una discussione, un sondaggio, una conclusione o un commento, espandi la barra degli strumenti di formattazione e seleziona **Checklist**, poi scrivi ogni elemento accanto alla sua casella di controllo.

![](tasklist1.png)

Se scrivi in Markdown, puoi creare checklist direttamente usando la sintassi standard delle caselle di controllo:

```markdown
- [ ] Open item
- [x] Completed item
- [-] Dismissed item
```

Menziona un membro del gruppo con **@** all'interno di un elemento della checklist per assegnarglielo. Menzionare qualcuno gli invia una notifica come di consueto e aggiunge l'elemento alla sua vista personale **Checklist**.

![](tasklist2.png)

<!-- translation-section: checklists-views -->

## Viste Checklist

Loomio raccoglie gli elementi delle checklist dalle conversazioni non bloccate in due viste, raggruppati per la conversazione, il sondaggio o il commento a cui appartengono:

- **Tutti i gruppi → Checklist** mostra gli elementi delle checklist dei tuoi gruppi in cui sei stato **@menzionato**.
- **Pagina del gruppo → Checklist** mostra gli elementi delle checklist del gruppo (e facoltativamente dei sottogruppi), con filtri per stato (**Da fare**, **Eseguiti**, **Ignorati** o **Tutto**), persona, sottogruppo, tag di categoria e ricerca.

Ogni elemento rimanda direttamente al post di origine così puoi leggere il contesto circostante. Quando una conversazione viene bloccata, i suoi elementi della checklist scompaiono automaticamente dalle viste Checklist attive pur rimanendo intatti nella conversazione.

Gli amministratori del gruppo possono attivare o disattivare la scheda Checklist in **Impostazioni → Funzionalità**.

![](task_list.png)

<!-- translation-section: working-with-items -->

## Completare, ignorare e modificare gli elementi

![](taskdone.png)

Gli elementi delle checklist hanno tre stati, tutti salvati direttamente nel contenuto del post:

- **Aperto (`[ ]`):** appare sotto **Da fare** e viene conteggiato nel badge degli elementi aperti.
- **Fatto (`[x]`):** seleziona la casella di controllo accanto a un elemento mentre modifichi, mentre leggi il post o dalla vista **Checklist**. Selezionala di nuovo per riaprire l'elemento.
- **Ignorato (`[-]`):** seleziona **Ignora** su un elemento aperto nella vista **Checklist** quando non è più necessario. L'elemento rimane visibile barrato nel post invece di cancellare gli appunti della riunione, e non viene più conteggiato come aperto. Seleziona **Ripristina** nella vista **Checklist** (oppure seleziona la sua casella ignorata nel post) per riaprirlo.

### Permessi e cronologia

- **Spuntare o ignorare:** Chiunque possa modificare il post — o chiunque sia **@menzionato** in quell'elemento della checklist — può segnarlo come completato, riaprirlo o ignorarlo. Questo significa che una persona a cui è stato assegnato un elemento nel commento di un altro membro può completarlo o ignorarlo senza avere il permesso di modificare quel commento.
- **Modificare o eliminare:** Nella vista **Checklist**, seleziona **Modifica** su una scheda per modificare o eliminare gli elementi della checklist nella discussione, nel sondaggio o nel commento di origine. Il pulsante **Modifica** appare solo quando hai il permesso di modificare quel post.
- **Cronologia delle revisioni:** Poiché gli stati delle checklist risiedono nel contenuto del post, spuntare, ignorare, modificare o eliminare un elemento viene registrato nella cronologia delle revisioni del post.

Le checklist vengono riportate anche nelle notifiche email (`☐`, `☑`, `⊘`), nelle integrazioni chat e nelle esportazioni Markdown.

<!-- translation-section: intended-limits -->

## Limiti intenzionali

Le checklist sono volutamente leggere affinché Loomio rimanga concentrato sulla discussione e sul processo decisionale invece di diventare un sistema di gestione progetti.

- Non ci sono scadenze, email di promemoria automatiche, priorità, dipendenze, bacheche Kanban o flussi di lavoro per compiti ricorrenti.
- Le checklist funzionano meglio per brevi elenchi di azioni concrete legate a una conversazione o a una decisione.
- Se il tuo team ha bisogno di monitorare progetti o sprint, mantieni la decisione e la conclusione ad alto livello su Loomio e inserisci un link al tuo strumento dedicato di gestione progetti. Consulta [Integrazioni](/en/user_manual/integrations) per scoprire come Loomio si affianca ad altri strumenti.
