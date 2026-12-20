---
sections:
  introduction: 1ebb4ca7303b08b6
  add-a-checklist: d6bdf10fa968fe57
  checklists-views: b9d2b04272de5769
  working-with-items: d74545d03e449a0c
  intended-limits: 2957594922ce7fe1
generated:
  introduction: 1a04e8b6bca0b1d2
  add-a-checklist: 5a98fe86415bcb34
  checklists-views: 05bee48907f48671
  working-with-items: ac9e4cdb2beb3d1b
  intended-limits: 02d193dd5ef2ecc4
title: Checklistor
title_source: 4d03ed9d62c879a9
title_generated: 7f1874c21bbac4c5
source_revision: 4b9b6ff229566ea03eb7e82e56e253145d4aeb91
source_file: docs/help/en/user_manual/discussions/tasks/index.md
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-20'
---

<!-- translation-section: introduction -->

# Checklistor

Med checklistor kan du lägga till interaktiva kryssrutor i diskussioner, kommentarer, omröstningar och slutsatser, och sedan se öppna punkter i en grupp eller som är tilldelade dig.

Checklistor finns direkt i dina inlägg i stället för i en separat uppgiftshanterare. De passar bäst för att hålla överenskomna uppföljningar nära den kontext där de beslutades – som mötesprotokoll, nästa steg i en omröstningsslutsats, förberedelselistor inför evenemang eller att anteckna vem som anmälde sig frivillig för en åtgärd.

<!-- translation-section: add-a-checklist -->

## Lägg till en checklista

När du skriver en diskussion, omröstning, slutsats eller kommentar, expandera formateringsverktygsfältet och välj **Checklista**, och skriv sedan varje punkt bredvid dess kryssruta.

Om du skriver i Markdown kan du skapa checklistor direkt med vanlig kryssrutesyntax:

```markdown
- [ ] Open item
- [x] Completed item
- [-] Dismissed item
```

Nämn en gruppmedlem med **@** i en checklistepunkt för att tilldela den till personen. Att nämna någon skickar en notis som vanligt och lägger till punkten i personens personliga vy **Checklistor**.

Lägg till ett eller flera datum i formatet `YYYY-MM-DD` (till exempel `2026-12-18`, eller både ett påminnelsedatum och ett förfallodatum) i en tilldelad checklistepunkt för att schemalägga en notis kl. 07:00 på varje datum i den tilldelade användarens tidszon, men bara om punkten inte är markerad som klar eller avfärdad. Notiser följer användarens notisinställningar för tråd, grupp och konto, datum skrivna i andra format (som `Dec 18`) schemalägger inte påminnelser, och grupper som har Checklistor avstängt ignorerar datumpåminnelser.

![Redigeringsverktygsfält som markerar Checklista med en tilldelad checklistepunkt för regattan](tasklist2.png)

<!-- translation-section: checklists-views -->

## Vyer för checklistor

Loomio samlar checklistepunkter från olåsta trådar i två vyer, grupperade efter den tråd, omröstning eller kommentar de tillhör:

- **Alla grupper → Checklistor** visar som standard checklistepunkter i alla dina grupper där du är **@nämnd**, med ett filter för att byta till **Från mina inlägg** eller **Tilldelade eller från mina inlägg**.
- **Gruppsida → Checklistor** visar checklistepunkter i hela gruppen (och valfritt undergrupper), med filter för status (**Att göra**, **Klar**, **Avfärdad** eller **Alla**), person, undergrupp, kategoritagg och sökning.

Varje punkt länkar direkt tillbaka till källinlägget så att du kan läsa den omgivande kontexten. Trådar och inlägg med checklistor visar också en kompakt framstegsräknare (till exempel **2/5**) på trådförhandsvisningar, rubriker och kort i Checklistor, som räknar öppna och klara punkter och exkluderar avfärdade. När en tråd låses försvinner dess checklistepunkter automatiskt från aktiva vyer för Checklistor samtidigt som de finns kvar i tråden.

Gruppadmins kan slå på eller av fliken Checklistor under **Inställningar → Funktioner**.

![Översiktens sida Checklistor som visar öppna och klara regattapunkter med filter](task_list.png)

<!-- translation-section: working-with-items -->

## Klarmarkera, avfärda och redigera punkter

![Renderad trådkontext som visar en klar checklistepunkt som bockats av](taskdone.png)

Checklistepunkter har tre lägen som alla sparas direkt i inläggets innehåll:

- **Öppen (`[ ]`):** visas under **Att göra** och räknas med i brickan för öppna punkter.
- **Klar (`[x]`):** välj kryssrutan bredvid en punkt när du redigerar, när du läser inlägget eller i vyn **Checklistor**. Välj den igen för att återöppna punkten.
- **Avfärdad (`[-]`):** välj **Avfärda** på en öppen punkt i vyn **Checklistor** när en punkt inte längre behövs. Punkten förblir synlig i inlägget som genomstruken i stället för att radera mötesanteckningar, och räknas inte längre som öppen. Välj **Återställ** i vyn **Checklistor** (eller välj dess avfärdade ruta i inlägget) för att återöppna den.

### Behörigheter och historik

- **Bocka av eller avfärda:** Alla som kan redigera inlägget – eller alla som är **@nämnda** i den checklistepunkten – kan markera den som klar, återöppna den eller avfärda den. Det innebär att någon som tilldelats en punkt i en annan medlems kommentar kan klarmarkera eller avfärda den utan att behöva behörighet att redigera kommentaren.
- **Redigera eller ta bort:** I vyn **Checklistor** väljer du **Redigera** på ett kort för att ändra eller ta bort checklistepunkter i den ursprungliga diskussionen, omröstningen eller kommentaren. Knappen **Redigera** visas bara när du har behörighet att redigera det inlägget.
- **Revisionshistorik:** Eftersom checklistelägen sparas i inläggets innehåll registreras varje gång en punkt bockas av, avfärdas, redigeras eller tas bort i inläggets revisionshistorik.

Checklistor följer också med till e-postnotiser (`☐`, `☑`, `⊘`), chattintegrationer och Markdown-exporter.

<!-- translation-section: intended-limits -->

## Avsedda begränsningar

Checklistor är avsiktligt enkla så att Loomio förblir fokuserat på diskussion och beslutsfattande i stället för att bli ett projektledningssystem.

- Det finns inga datumväljare, anpassade påminnelsescheman, prioriteringar, beroenden, Kanban-tavlor eller återkommande uppgiftsflöden.
- Checklistor fungerar bäst för korta listor med konkreta uppföljningar kopplade till en tråd eller ett beslut.
- Om ditt team behöver projekt- eller sprintuppföljning, behåll beslutet och den övergripande slutsatsen i Loomio och länka till ditt dedikerade projektledningsverktyg. Se [Integrationer](/en/user_manual/integrations) för hur Loomio fungerar tillsammans med andra verktyg.
