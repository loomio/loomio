---
sections:
  introduction: 1ebb4ca7303b08b6
  add-a-checklist: d6bdf10fa968fe57
  checklists-views: b9d2b04272de5769
  working-with-items: d74545d03e449a0c
  intended-limits: 2957594922ce7fe1
generated:
  introduction: 7940c3016bea1c9c
  add-a-checklist: 71baa0073e26cd93
  checklists-views: b2a0bbea31b2bd63
  working-with-items: 0a2eeb02686bfabf
  intended-limits: a207700a12b2fff7
title: Tjeklister
title_source: 4d03ed9d62c879a9
title_generated: d61596e0f6a7a4c6
source_revision: 4b9b6ff229566ea03eb7e82e56e253145d4aeb91
source_file: docs/help/en/user_manual/discussions/tasks/index.md
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-20'
---

<!-- translation-section: introduction -->

# Tjeklister

Med tjeklister kan du tilføje interaktive afkrydsningsfelter i diskussioner, kommentarer, afstemninger og konklusioner og derefter se åbne punkter på tværs af en gruppe eller punkter, der er tildelt til dig.

Tjeklister ligger direkte i dine indlæg i stedet for i en separat opgavehåndtering. De fungerer bedst til at holde aftalte opfølgninger tæt på den kontekst, hvor de blev besluttet — for eksempel mødereferater, næste skridt i en afstemningskonklusion, forberedelseslister til arrangementer eller en oversigt over, hvem der meldte sig til en opgave.

<!-- translation-section: add-a-checklist -->

## Tilføj en tjekliste

Når du skriver en diskussion, afstemning, konklusion eller kommentar, kan du udvide formateringsværktøjslinjen, vælge **Tjekliste** og skrive hvert punkt ved siden af dets afkrydsningsfelt.

Hvis du skriver i Markdown, kan du oprette tjeklister direkte med standard afkrydsningssyntaks:

```markdown
- [ ] Open item
- [x] Completed item
- [-] Dismissed item
```

Nævn et gruppemedlem med **@** i et tjeklistepunkt for at tildele punktet til vedkommende. Når du nævner nogen, får de en notifikation som normalt, og punktet tilføjes til deres personlige visning **Tjeklister**.

Inkluder en eller flere datoer i formatet `YYYY-MM-DD` (for eksempel `2026-12-18`, eller både en påmindelsesdato og en forfaldsdato) i et tildelt tjeklistepunkt for at planlægge en notifikation kl. 07:00 på hver dato i den tildelte brugers tidszone, men kun hvis punktet ikke er markeret som udført eller afvist. Notifikationer følger brugerens notifikationsindstillinger for tråd, gruppe og konto, datoer skrevet i andre formater (såsom `Dec 18`) planlægger ikke påmindelser, og grupper, hvor Tjeklister er slået fra, ignorerer datopåmindelser.

![Redigeringsværktøjslinje, der fremhæver Tjekliste med et tildelt regatta-tjeklistepunkt](tasklist2.png)

<!-- translation-section: checklists-views -->

## Visninger for tjeklister

Loomio samler tjeklistepunkter fra ulåste tråde i to visninger, grupperet efter den tråd, afstemning eller kommentar, de tilhører:

- **Alle grupper → Tjeklister** viser som standard tjeklistepunkter på tværs af dine grupper, hvor du er **@nævnt**, med et filter til at skifte til **Fra mine indlæg** eller **Tildelt eller fra mine indlæg**.
- **Gruppeside → Tjeklister** viser tjeklistepunkter på tværs af gruppen (og eventuelt undergrupper) med filtre for status (**Skal gøres**, **Udført**, **Afvist** eller **Alle**), person, undergruppe, kategoritag og søgning.

Hvert punkt linker direkte tilbage til kildeindlægget, så du kan læse den omkringliggende kontekst. Tråde og indlæg med tjeklister viser også en kompakt fuldførelsestæller (såsom **2/5**) på forhåndsvisninger af tråde, overskrifter på punkter og Tjeklister-kort, som tæller åbne og udførte punkter, mens afviste punkter udelades. Når en tråd låses, forsvinder dens tjeklistepunkter automatisk fra de aktive Tjeklister-visninger, mens de forbliver intakte i tråden.

Gruppeadmins kan slå fanen Tjeklister til eller fra under **Indstillinger → Funktioner**.

![Oversigtssiden Tjeklister, der viser åbne og udførte regatta-punkter med filtre](task_list.png)

<!-- translation-section: working-with-items -->

## Udfør, afvis og rediger punkter

![Gengivet trådkontekst, der viser et udført og afkrydset tjeklistepunkt](taskdone.png)

Tjeklistepunkter har tre tilstande, som alle gemmes direkte i indlæggets indhold:

- **Åben (`[ ]`):** vises under **Skal gøres** og tæller med i mærket for åbne punkter.
- **Udført (`[x]`):** marker afkrydsningsfeltet ud for et punkt, mens du redigerer, mens du læser indlægget, eller fra visningen **Tjeklister**. Marker det igen for at genåbne punktet.
- **Afvist (`[-]`):** vælg **Afvis** på et åbent punkt i visningen **Tjeklister**, når et punkt ikke længere er nødvendigt. Punktet forbliver synligt i indlægget som gennemstreget i stedet for at slette mødereferater og tæller ikke længere som åbent. Vælg **Gendan** i visningen **Tjeklister** (eller marker dets afviste felt i indlægget) for at genåbne det.

### Tilladelser og historik

- **Afkrydsning eller afvisning:** Alle, der kan redigere indlægget — eller alle, der er **@nævnt** i det pågældende tjeklistepunkt — kan markere det som udført, genåbne det eller afvise det. Det betyder, at en person, der får tildelt et punkt i et andet medlems kommentar, kan udføre eller afvise det uden at have tilladelse til at redigere kommentaren.
- **Redigering eller sletning:** I visningen **Tjeklister** kan du vælge **Rediger** på et kort for at ændre eller slette tjeklistepunkter i den oprindelige diskussion, afstemning eller kommentar. Knappen **Rediger** vises kun, når du har tilladelse til at redigere indlægget.
- **Revisionshistorik:** Fordi tjeklistetilstande gemmes i indlæggets indhold, registreres afkrydsning, afvisning, redigering og sletning af et punkt i indlæggets revisionshistorik.

Tjeklister følger også med i e-mailnotifikationer (`☐`, `☑`, `⊘`), chatintegrationer og Markdown-eksporter.

<!-- translation-section: intended-limits -->

## Tilsigtede begrænsninger

Tjeklister er bevidst enkle, så Loomio forbliver fokuseret på diskussion og beslutningstagning i stedet for at blive et projektstyringssystem.

- Der er ingen datovælgere, brugerdefinerede påmindelsesplaner, prioriteter, afhængigheder, Kanban-tavler eller tilbagevendende opgaveflows.
- Tjeklister fungerer bedst til korte lister over konkrete opfølgninger knyttet til en tråd eller beslutning.
- Hvis dit team har brug for projekt- eller sprintstyring, kan I beholde beslutningen og den overordnede konklusion i Loomio og linke til jeres dedikerede projektstyringsværktøj. Se [Integrationer](/en/user_manual/integrations) for, hvordan Loomio fungerer sammen med andre værktøjer.
