---
sections:
  introduction: 1ebb4ca7303b08b6
  add-a-checklist: d14d992eb2736e47
  checklists-views: 19f776bd13c84877
  working-with-items: ab69c75e639a4118
  intended-limits: e493e96ae1ac227d
generated:
  introduction: 8f1b6d065690a521
  add-a-checklist: dacf3ba2a7c2c115
  checklists-views: 34fbff8de378854e
  working-with-items: 050ae5ac7251f16e
  intended-limits: 9b96d6a17e986d2e
title: Checklistor
title_source: 4d03ed9d62c879a9
title_generated: 7f1874c21bbac4c5
source_revision: 40c4188d88caa57bdf3a78d639031a03fcee385d
source_file: docs/help/en/user_manual/discussions/tasks/index.md
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-17'
---

<!-- translation-section: introduction -->

# Checklistor

Med checklistor kan du lägga till interaktiva kryssrutor i diskussioner, kommentarer, omröstningar och slutsatser, och sedan se öppna punkter i en grupp eller sådana som är tilldelade till dig.

Checklistor finns direkt i dina inlägg i stället för i en separat uppgiftshanterare. De passar bäst för att hålla överenskomna uppföljningar nära den kontext där de beslutades – till exempel mötesprotokoll, nästa steg i en omröstnings slutsats, förberedelselistor inför evenemang eller för att notera vem som anmält sig frivillig för en åtgärd.

<!-- translation-section: add-a-checklist -->

## Lägg till en checklista

När du skriver en diskussion, omröstning, slutsats eller kommentar, fäll ut formateringsverktygsfältet och välj **Checklista**, och skriv sedan varje punkt bredvid dess kryssruta.

![](tasklist1.png)

Om du skriver i Markdown kan du skapa checklistor direkt med vanlig kryssrutesyntax:

```markdown
- [ ] Open item
- [x] Completed item
- [-] Dismissed item
```

Nämn en gruppmedlem med **@** i en checklistepunkt för att tilldela den till personen. När du nämner någon får personen en notis som vanligt och punkten läggs till i personens egen vy **Checklistor**.

![](tasklist2.png)

<!-- translation-section: checklists-views -->

## Vyer för checklistor

Loomio samlar checklistepunkter från olåsta trådar i två vyer, grupperade efter den tråd, omröstning eller kommentar de hör till:

- **Alla grupper → Checklistor** visar checklistepunkter från alla dina grupper där du är **@nämnd**.
- **Gruppsida → Checklistor** visar checklistepunkter i hela gruppen (och valfritt även undergrupper), med filter för status (**Att göra**, **Klar**, **Avfärdad** eller **Alla**), person, undergrupp, kategoritagg och sökning.

Varje punkt länkar direkt tillbaka till ursprungsinlägget så att du kan läsa den omgivande kontexten. När en tråd låses försvinner dess checklistepunkter automatiskt från aktiva vyer för Checklistor samtidigt som de finns kvar oförändrade i tråden.

Gruppadmins kan slå på eller av fliken Checklistor under **Inställningar → Funktioner**.

![](task_list.png)

<!-- translation-section: working-with-items -->

## Markera som klar, avfärda och redigera punkter

![](taskdone.png)

Checklistepunkter har tre tillstånd som alla lagras direkt i inläggets innehåll:

- **Öppen (`[ ]`):** visas under **Att göra** och räknas med i brickan för öppna punkter.
- **Klar (`[x]`):** markera kryssrutan bredvid en punkt när du redigerar, när du läser inlägget eller i vyn **Checklistor**. Markera den igen för att återöppna punkten.
- **Avfärdad (`[-]`):** välj **Avfärda** på en öppen punkt i vyn **Checklistor** när punkten inte längre behövs. Punkten ligger kvar synlig i inlägget som genomstruken i stället för att radera mötesanteckningar, och räknas inte längre som öppen. Välj **Återställ** i vyn **Checklistor** (eller markera dess avfärdade ruta i inlägget) för att återöppna den.

### Behörigheter och historik

- **Bocka av eller avfärda:** Alla som kan redigera inlägget – eller alla som är **@nämnda** i den aktuella checklistepunkten – kan markera den som klar, återöppna den eller avfärda den. Det innebär att någon som tilldelats en punkt i en annan medlems kommentar kan klarmarkera eller avfärda den utan att behöva behörighet att redigera kommentaren.
- **Redigera eller ta bort:** I vyn **Checklistor**, välj **Redigera** på ett kort för att ändra eller ta bort checklistepunkter i den ursprungliga diskussionen, omröstningen eller kommentaren. Knappen **Redigera** visas bara om du har behörighet att redigera inlägget.
- **Ändringshistorik:** Eftersom checklistors tillstånd lagras i inläggets innehåll registreras avbockning, avfärdande, redigering och borttagning av en punkt i inläggets ändringshistorik.

Checklistor följer även med i e-postnotiser (`☐`, `☑`, `⊘`), chattintegrationer och Markdown-exporter.

<!-- translation-section: intended-limits -->

## Avsiktliga begränsningar

Checklistor är medvetet enkla så att Loomio förblir fokuserat på diskussion och beslutsfattande i stället för att bli ett projektledningssystem.

- Det finns inga förfallodatum, automatiska påminnelsemejl, prioriteringar, beroenden, Kanban-tavlor eller arbetsflöden för återkommande uppgifter.
- Checklistor fungerar bäst för korta listor med konkreta uppföljningar kopplade till en tråd eller ett beslut.
- Om ditt team behöver projekt- eller sprintuppföljning, behåll beslutet och den övergripande slutsatsen i Loomio och länka till ert dedikerade projektledningsverktyg. Se [Integrationer](/en/user_manual/integrations) för hur Loomio fungerar tillsammans med andra verktyg.
