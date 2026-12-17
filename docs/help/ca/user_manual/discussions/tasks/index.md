---
sections:
  introduction: 1ebb4ca7303b08b6
  add-a-checklist: d14d992eb2736e47
  checklists-views: 19f776bd13c84877
  working-with-items: ab69c75e639a4118
  intended-limits: e493e96ae1ac227d
generated:
  introduction: dc15825d564454d7
  add-a-checklist: 63134903f9a21db7
  checklists-views: 1fbc9079cf10a012
  working-with-items: 510520e05b68acfe
  intended-limits: 9473829dea0f3e8a
title: Llistes de comprovació
title_source: 4d03ed9d62c879a9
title_generated: 25b25f20b0400508
source_revision: 40c4188d88caa57bdf3a78d639031a03fcee385d
source_file: docs/help/en/user_manual/discussions/tasks/index.md
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-17'
---

<!-- translation-section: introduction -->

# Llistes de comprovació

Les llistes de comprovació et permeten afegir caselles de verificació interactives dins de discussions, comentaris, enquestes i conclusions, i després veure els elements oberts d'un grup o els que tens assignats.

Les llistes de comprovació viuen dins de les teves publicacions en lloc d'estar en un gestor de tasques separat. El seu punt fort és mantenir els seguiments acordats al costat del context on es van decidir, com ara actes de reunions, propers passos en la conclusió d'una enquesta, llistes de preparació d'esdeveniments o el registre de qui s'ha ofert voluntari per a una acció.

<!-- translation-section: add-a-checklist -->

## Afegeix una llista de comprovació

Mentre escrius una discussió, enquesta, conclusió o comentari, desplega la barra d'eines de format i selecciona **Llista de comprovació**; tot seguit escriu cada element al costat de la seva casella de verificació.

![](tasklist1.png)

Si escrius en Markdown, pots crear llistes de comprovació directament amb la sintaxi estàndard de caselles de verificació:

```markdown
- [ ] Open item
- [x] Completed item
- [-] Dismissed item
```

Menciona un membre del grup amb **@** dins d'un element de la llista de comprovació per assignar-l'hi. Mencionar algú li envia una notificació com sempre i afegeix l'element a la seva vista personal de **Llistes de comprovació**.

![](tasklist2.png)

<!-- translation-section: checklists-views -->

## Vistes de les llistes de comprovació

Loomio recull els elements de les llistes de comprovació dels fils desbloquejats en dues vistes, agrupats pel fil, l'enquesta o el comentari al qual pertanyen:

- **Tots els grups → Llistes de comprovació** mostra els elements de les llistes de comprovació de tots els teus grups on t'han **@mencionat**.
- **Pàgina del grup → Llistes de comprovació** mostra els elements de les llistes de comprovació de tot el grup (i opcionalment dels subgrups), amb filtres per estat (**Per fer**, **Fetes**, **Descartades** o **Tots**), persona, subgrup, etiqueta de categoria i cerca.

Cada element enllaça directament a la publicació original perquè puguis llegir el context que l'envolta. Quan un fil es bloqueja, els elements de les seves llistes de comprovació desapareixen automàticament de les vistes actives de Llistes de comprovació, però es mantenen intactes al fil.

Els admins del grup poden activar o desactivar la pestanya Llistes de comprovació a **Configuració → Funcionalitats**.

![](task_list.png)

<!-- translation-section: working-with-items -->

## Completar, descartar i editar elements

![](taskdone.png)

Els elements de les llistes de comprovació tenen tres estats, tots desats directament al contingut de la publicació:

- **Obert (`[ ]`):** apareix a **Per fer** i compta per al comptador d'elements oberts.
- **Fet (`[x]`):** selecciona la casella de verificació al costat d'un element mentre edites, mentre llegeixes la publicació o des de la vista **Llistes de comprovació**. Torna-la a seleccionar per reobrir l'element.
- **Descartat (`[-]`):** selecciona **Descarta** en un element obert a la vista **Llistes de comprovació** quan l'element ja no sigui necessari. L'element continua visible a la publicació ratllat en lloc d'esborrar les notes de la reunió, i deixa de comptar com a obert. Selecciona **Restaurar** a la vista **Llistes de comprovació** (o selecciona la casella descartada a la publicació) per reobrir-lo.

### Permisos i historial

- **Marcar o descartar:** Qualsevol persona que pugui editar la publicació —o qualsevol persona **@mencionada** en aquell element de la llista de comprovació— pot marcar-lo com a fet, reobrir-lo o descartar-lo. Això vol dir que algú a qui s'ha assignat un element en el comentari d'un altre membre pot completar-lo o descartar-lo sense necessitar permís per editar aquell comentari.
- **Editar o suprimir:** A la vista **Llistes de comprovació**, selecciona **Edita** en una targeta per modificar o suprimir elements de la llista de comprovació a la discussió, enquesta o comentari original. El botó **Edita** només apareix quan tens permís per editar aquella publicació.
- **Historial de revisions:** Com que els estats de la llista de comprovació viuen al contingut de la publicació, marcar, descartar, editar o suprimir un element queda registrat a l'historial de revisions de la publicació.

Les llistes de comprovació també es mantenen a les notificacions per correu electrònic (`☐`, `☑`, `⊘`), a les integracions de xat i a les exportacions en Markdown.

<!-- translation-section: intended-limits -->

## Límits previstos

Les llistes de comprovació són deliberadament lleugeres perquè Loomio continuï centrat en la discussió i la presa de decisions en lloc de convertir-se en un sistema de gestió de projectes.

- No hi ha dates de venciment, correus electrònics de recordatori automàtics, prioritats, dependències, taulers Kanban ni fluxos de treball de tasques recurrents.
- Les llistes de comprovació funcionen millor per a llistes curtes de seguiments concrets vinculats a un fil o a una decisió.
- Si el teu equip necessita fer el seguiment de projectes o esprints, mantén la decisió i la conclusió general a Loomio i enllaça a la teva eina dedicada de gestió de projectes. Consulta [Integracions](/en/user_manual/integrations) per veure com encaixa Loomio amb altres eines.
