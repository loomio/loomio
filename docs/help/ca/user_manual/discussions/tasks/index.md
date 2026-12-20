---
sections:
  introduction: 1ebb4ca7303b08b6
  add-a-checklist: d6bdf10fa968fe57
  checklists-views: b9d2b04272de5769
  working-with-items: d74545d03e449a0c
  intended-limits: 2957594922ce7fe1
generated:
  introduction: e311c833f836a057
  add-a-checklist: c2b5ca4f63a229ad
  checklists-views: 4379da026aeb9e6f
  working-with-items: 38e96a6f3f2ba9a8
  intended-limits: 77692269b645e11e
title: Llistes de comprovació
title_source: 4d03ed9d62c879a9
title_generated: 25b25f20b0400508
source_revision: 4b9b6ff229566ea03eb7e82e56e253145d4aeb91
source_file: docs/help/en/user_manual/discussions/tasks/index.md
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-20'
---

<!-- translation-section: introduction -->

# Llistes de comprovació

Les llistes de comprovació et permeten afegir caselles de selecció interactives dins de discussions, comentaris, enquestes i conclusions, i després veure els elements oberts d'un grup o els que tens assignats.

Les llistes de comprovació viuen dins de les teves publicacions en lloc d'estar en un gestor de tasques separat. El seu punt fort és mantenir els seguiments acordats al costat del context on es van decidir, com ara actes de reunions, passos següents a la conclusió d'una enquesta, llistes de preparació d'esdeveniments o el registre de qui s'ha ofert voluntari per a una acció.

<!-- translation-section: add-a-checklist -->

## Afegeix una llista de comprovació

Mentre escrius una discussió, una enquesta, una conclusió o un comentari, desplega la barra d'eines de format i selecciona **Llista de comprovació**; després escriu cada element al costat de la seva casella.

Si escrius en Markdown, pots crear llistes de comprovació directament amb la sintaxi estàndard de caselles:

```markdown
- [ ] Open item
- [x] Completed item
- [-] Dismissed item
```

Menciona un membre del grup amb **@** dins d'un element de la llista de comprovació per assignar-l'hi. Mencionar algú li envia una notificació com sempre i afegeix l'element a la seva vista personal de **Llistes de comprovació**.

Inclou una o més dates en el format `YYYY-MM-DD` (per exemple, `2026-12-18`, o tant una data de recordatori com una data límit) en un element assignat de la llista de comprovació per programar una notificació a les 7:00 del matí de cada data en la zona horària de l'usuari assignat, només si l'element no està marcat com a completat o descartat. Les notificacions segueixen les preferències de notificació del fil, del grup i del compte de l'usuari; les dates escrites en altres formats (com ara `Dec 18`) no programen recordatoris, i els grups amb Llistes de comprovació desactivat ignoren els recordatoris de data.

![Barra d'eines de l'editor destacant Llista de comprovació amb un element assignat d'una llista de regata](tasklist2.png)

<!-- translation-section: checklists-views -->

## Vistes de llistes de comprovació

Loomio recull els elements de les llistes de comprovació dels fils desbloquejats en dues vistes, agrupats pel fil, l'enquesta o el comentari al qual pertanyen:

- **Tots els grups → Llistes de comprovació** mostra per defecte els elements de llistes de comprovació de tots els teus grups on estàs **@mencionat**, amb un filtre per canviar a **De les meves publicacions** o **Assignades o de les meves publicacions**.
- **Pàgina del grup → Llistes de comprovació** mostra els elements de llistes de comprovació de tot el grup (i opcionalment dels subgrups), amb filtres per estat (**Per fer**, **Fetes**, **Descartades** o **Tots**), persona, subgrup, etiqueta de categoria i cerca.

Cada element enllaça directament a la publicació original perquè puguis llegir el context que l'envolta. Els fils i les publicacions amb llistes de comprovació també mostren un comptador compacte de compleció (com ara **2/5**) a les previsualitzacions de fils, a les capçaleres dels elements i a les targetes de Llistes de comprovació, comptant els elements oberts i completats i excloent els descartats. Quan un fil es bloqueja, els elements de les seves llistes de comprovació surten automàticament de les vistes actives de Llistes de comprovació mentre romanen intactes al fil.

Els admins del grup poden activar o desactivar la pestanya Llistes de comprovació a **Configuració → Funcionalitats**.

![Pàgina de Llistes de comprovació del tauler que mostra elements oberts i completats d'una regata amb filtres](task_list.png)

<!-- translation-section: working-with-items -->

## Completar, descartar i editar elements

![Context renderitzat d'un fil que mostra un element completat d'una llista de comprovació marcat](taskdone.png)

Els elements d'una llista de comprovació tenen tres estats, tots desats directament al contingut de la publicació:

- **Obert (`[ ]`):** apareix a **Per fer** i compta per a la insígnia d'elements oberts.
- **Fet (`[x]`):** selecciona la casella al costat d'un element mentre edites, mentre llegeixes la publicació o des de la vista **Llistes de comprovació**. Torna-la a seleccionar per reobrir l'element.
- **Descartat (`[-]`):** selecciona **Descarta** en un element obert a la vista **Llistes de comprovació** quan ja no calgui. L'element continua visible a la publicació ratllat en lloc d'esborrar les notes de la reunió, i deixa de comptar com a obert. Selecciona **Restaurar** a la vista **Llistes de comprovació** (o selecciona la seva casella descartada a la publicació) per reobrir-lo.

### Permisos i historial

- **Marcar o descartar:** Qualsevol persona que pugui editar la publicació —o qualsevol persona **@mencionada** en aquell element de la llista de comprovació— pot marcar-lo com a fet, reobrir-lo o descartar-lo. Això vol dir que algú a qui li han assignat un element al comentari d'un altre membre pot completar-lo o descartar-lo sense necessitar permís per editar aquell comentari.
- **Editar o eliminar:** A la vista **Llistes de comprovació**, selecciona **Edita** en una targeta per modificar o eliminar elements de la llista de comprovació a la discussió, l'enquesta o el comentari original. El botó **Edita** només apareix quan tens permís per editar aquella publicació.
- **Historial de revisions:** Com que els estats de la llista de comprovació viuen al contingut de la publicació, marcar, descartar, editar o eliminar un element queda registrat a l'historial de revisions de la publicació.

Les llistes de comprovació també es transfereixen a les notificacions per correu electrònic (`☐`, `☑`, `⊘`), les integracions de xat i les exportacions en Markdown.

<!-- translation-section: intended-limits -->

## Límits previstos

Les llistes de comprovació són deliberadament lleugeres perquè Loomio continuï centrat en la discussió i la presa de decisions en lloc de convertir-se en un sistema de gestió de projectes.

- No hi ha selectors de data, horaris de recordatori personalitzats, prioritats, dependències, taulers Kanban ni fluxos de tasques recurrents.
- Les llistes de comprovació funcionen millor per a llistes curtes de seguiments concrets vinculats a un fil o una decisió.
- Si el teu equip necessita fer seguiment de projectes o esprints, mantén la decisió i la conclusió general a Loomio i enllaça a la teva eina dedicada de gestió de projectes. Consulta [Integracions](/en/user_manual/integrations) per veure com encaixa Loomio amb altres eines.
