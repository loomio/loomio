---
sections:
  introduction: 1ebb4ca7303b08b6
  add-a-checklist: d14d992eb2736e47
  checklists-views: 19f776bd13c84877
  working-with-items: ab69c75e639a4118
  intended-limits: e493e96ae1ac227d
generated:
  introduction: 6c2ae29595110268
  add-a-checklist: 0e722a3bd0f4a547
  checklists-views: 0abbc9e0e13320fc
  working-with-items: e743bd356b1c46ef
  intended-limits: 458338b3b93713a0
title: Tjeklister
title_source: 4d03ed9d62c879a9
title_generated: d61596e0f6a7a4c6
source_revision: 40c4188d88caa57bdf3a78d639031a03fcee385d
source_file: docs/help/en/user_manual/discussions/tasks/index.md
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-17'
---

<!-- translation-section: introduction -->

# Tjeklister

Med tjeklister kan du tilføje interaktive afkrydsningsfelter i diskussioner, kommentarer, afstemninger og konklusioner og derefter se åbne punkter på tværs af en gruppe eller punkter, der er tildelt dig.

Tjeklister ligger direkte i dine indlæg i stedet for i et separat opgaveværktøj. De egner sig bedst til at holde aftalte opfølgninger tæt på den kontekst, hvor de blev besluttet — for eksempel mødereferater, næste skridt i konklusionen på en afstemning, forberedelseslister til arrangementer eller en oversigt over, hvem der har meldt sig til en opgave.

<!-- translation-section: add-a-checklist -->

## Tilføj en tjekliste

Når du skriver en diskussion, en afstemning, en konklusion eller en kommentar, skal du udvide formateringsværktøjslinjen og vælge **Tjekliste**, og derefter skrive hvert punkt ved siden af dets afkrydsningsfelt.

![](tasklist1.png)

Hvis du skriver i Markdown, kan du oprette tjeklister direkte med standard syntaks for afkrydsningsfelter:

```markdown
- [ ] Open item
- [x] Completed item
- [-] Dismissed item
```

Nævn et gruppemedlem med **@** i et tjeklistepunkt for at tildele det til personen. Når du nævner nogen, får de en notifikation som normalt, og punktet bliver tilføjet til deres personlige visning **Tjeklister**.

![](tasklist2.png)

<!-- translation-section: checklists-views -->

## Visninger for Tjeklister

Loomio samler tjeklistepunkter fra ulåste tråde i to visninger, grupperet efter den tråd, afstemning eller kommentar, de tilhører:

- **Alle grupper → Tjeklister** viser tjeklistepunkter på tværs af dine grupper, hvor du er **@nævnt**.
- **Gruppeside → Tjeklister** viser tjeklistepunkter på tværs af gruppen (og eventuelt undergrupper) med filtre for status (**Skal gøres**, **Udført**, **Afvist** eller **Alle**), person, undergruppe, kategoritag og søgning.

Hvert punkt linker direkte tilbage til det oprindelige indlæg, så du kan læse den omkringliggende kontekst. Når en tråd låses, forsvinder dens tjeklistepunkter automatisk fra de aktive Tjeklister-visninger, mens de forbliver bevaret i tråden.

Gruppeadmins kan slå fanen Tjeklister til eller fra under **Indstillinger → Funktioner**.

![](task_list.png)

<!-- translation-section: working-with-items -->

## Fuldføre, afvise og redigere punkter

![](taskdone.png)

Tjeklistepunkter har tre tilstande, som alle gemmes direkte i indlæggets indhold:

- **Åben (`[ ]`):** vises under **Skal gøres** og tæller med i mærket for åbne punkter.
- **Udført (`[x]`):** marker afkrydsningsfeltet ved siden af et punkt, mens du redigerer, mens du læser indlægget, eller fra visningen **Tjeklister**. Vælg det igen for at genåbne punktet.
- **Afvist (`[-]`):** vælg **Afvis** på et åbent punkt i visningen **Tjeklister**, når et punkt ikke længere er nødvendigt. Punktet forbliver synligt i indlægget som gennemstreget i stedet for at slette mødenoter og tæller ikke længere som åbent. Vælg **Gendan** i visningen **Tjeklister** (eller vælg det afviste felt i indlægget) for at genåbne det.

### Tilladelser og historik

- **Afkrydsning eller afvisning:** Alle, der kan redigere indlægget — eller alle, der er **@nævnt** i det pågældende tjeklistepunkt — kan markere det som udført, genåbne det eller afvise det. Det betyder, at en person, der får tildelt et punkt i et andet medlems kommentar, kan fuldføre eller afvise det uden at have tilladelse til at redigere kommentaren.
- **Redigering eller sletning:** I visningen **Tjeklister** kan du vælge **Rediger** på et kort for at ændre eller slette tjeklistepunkter i den oprindelige diskussion, afstemning eller kommentar. Knappen **Rediger** vises kun, når du har tilladelse til at redigere indlægget.
- **Revisionshistorik:** Fordi tjeklistetilstande ligger i indlæggets indhold, bliver afkrydsning, afvisning, redigering og sletning af et punkt registreret i indlæggets revisionshistorik.

Tjeklister følger også med i e-mailnotifikationer (`☐`, `☑`, `⊘`), chatintegrationer og Markdown-eksporter.

<!-- translation-section: intended-limits -->

## Tilsigtede begrænsninger

Tjeklister er bevidst enkle, så Loomio forbliver fokuseret på diskussion og beslutningstagning i stedet for at blive et projektstyringssystem.

- Der er ingen forfaldsdatoer, automatiske påmindelsesmails, prioriteter, afhængigheder, Kanban-tavler eller tilbagevendende opgaveflows.
- Tjeklister fungerer bedst til korte lister over konkrete opfølgninger knyttet til en tråd eller beslutning.
- Hvis dit team har brug for projekt- eller sprintsporing, kan du beholde beslutningen og den overordnede konklusion i Loomio og linke til jeres dedikerede projektstyringsværktøj. Se [Integrationer](/en/user_manual/integrations) for, hvordan Loomio fungerer sammen med andre værktøjer.
