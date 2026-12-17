---
sections:
  introduction: 1ebb4ca7303b08b6
  add-a-checklist: d14d992eb2736e47
  checklists-views: 19f776bd13c84877
  working-with-items: ab69c75e639a4118
  intended-limits: e493e96ae1ac227d
generated:
  introduction: a79d6043be713609
  add-a-checklist: 39bac0883cb848b6
  checklists-views: 3fe7bdfb2cadca0d
  working-with-items: f5ce7de3c299b572
  intended-limits: 6f63c6aa092b2ca0
title: Sjekklister
title_source: 4d03ed9d62c879a9
title_generated: 3c26a3ea2e4d3ff2
source_revision: 40c4188d88caa57bdf3a78d639031a03fcee385d
source_file: docs/help/en/user_manual/discussions/tasks/index.md
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-17'
---

<!-- translation-section: introduction -->

# Sjekklister

Med sjekklister kan du legge til interaktive avkrysningsbokser i diskusjoner, kommentarer, avstemninger og konklusjoner, og deretter se åpne punkter på tvers av en gruppe eller punkter som er tildelt deg.

Sjekklister ligger inne i innleggene dine i stedet for i et eget oppgaveverktøy. De passer best til å holde avtalte oppfølgingspunkter samlet med konteksten der de ble besluttet – som møtereferater, neste steg i en avstemningskonklusjon, forberedelseslister til arrangementer eller oversikt over hvem som meldte seg frivillig til en oppgave.

<!-- translation-section: add-a-checklist -->

## Legg til en sjekkliste

Når du skriver en diskusjon, avstemning, konklusjon eller kommentar, utvider du formateringsverktøylinjen og velger **Sjekkliste**, og skriver deretter hvert punkt ved siden av avkrysningsboksen.

![](tasklist1.png)

Hvis du skriver i Markdown, kan du opprette sjekklister direkte med standard avkrysningsboks-syntaks:

```markdown
- [ ] Open item
- [x] Completed item
- [-] Dismissed item
```

Omtal et gruppemedlem med **@** i et sjekklistepunkt for å tildele det til personen. Å omtale noen varsler dem som vanlig og legger punktet til i deres personlige **Sjekklister**-visning.

![](tasklist2.png)

<!-- translation-section: checklists-views -->

## Sjekklister-visninger

Loomio samler sjekklistepunkter fra ulåste tråder i to visninger, gruppert etter tråden, avstemningen eller kommentaren de tilhører:

- **Alle grupper → Sjekklister** viser sjekklistepunkter på tvers av gruppene dine der du er **@omtalt**.
- **Gruppeside → Sjekklister** viser sjekklistepunkter på tvers av gruppen (og eventuelt undergrupper), med filtre for status (**Å gjøre**, **Fullført**, **Avvist** eller **Alle**), person, undergruppe, kategoritagg og søk.

Hvert punkt lenker direkte tilbake til kildeinnlegget slik at du kan lese konteksten rundt. Når en tråd låses, forsvinner sjekklistepunktene automatisk fra aktive Sjekklister-visninger, samtidig som de forblir intakte i tråden.

Gruppeadministratorer kan slå Sjekklister-fanen av eller på i **Innstillinger → Funksjoner**.

![](task_list.png)

<!-- translation-section: working-with-items -->

## Fullføre, avvise og redigere punkter

![](taskdone.png)

Sjekklistepunkter har tre tilstander, som alle lagres direkte i innholdet i innlegget:

- **Åpen (`[ ]`):** vises under **Å gjøre** og teller med i merket for åpne punkter.
- **Fullført (`[x]`):** velg avkrysningsboksen ved siden av et punkt mens du redigerer, mens du leser innlegget, eller fra **Sjekklister**-visningen. Velg den igjen for å gjenåpne punktet.
- **Avvist (`[-]`):** velg **Avvis** på et åpent punkt i **Sjekklister**-visningen når et punkt ikke lenger er nødvendig. Punktet forblir synlig i innlegget som gjennomstreket i stedet for å slette møtenotater, og teller ikke lenger som åpent. Velg **Gjenopprett** i **Sjekklister**-visningen (eller velg den avviste boksen i innlegget) for å gjenåpne det.

### Tillatelser og historikk

- **Krysse av eller avvise:** Alle som kan redigere innlegget – eller alle som er **@omtalt** i det aktuelle sjekklistepunktet – kan merke det som fullført, gjenåpne det eller avvise det. Dette betyr at noen som er tildelt et punkt i et annet medlems kommentar kan fullføre eller avvise det uten å ha tillatelse til å redigere selve kommentaren.
- **Redigere eller slette:** I **Sjekklister**-visningen velger du **Rediger** på et kort for å endre eller slette sjekklistepunkter i den opprinnelige diskusjonen, avstemningen eller kommentaren. **Rediger**-knappen vises bare når du har tillatelse til å redigere det innlegget.
- **Endringshistorikk:** Fordi tilstandene til sjekklister lagres i innholdet i innlegget, blir det å krysse av, avvise, redigere eller slette et punkt registrert i innleggets endringshistorikk.

Sjekklister følger også med i e-postvarsler (`☐`, `☑`, `⊘`), chat-integrasjoner og Markdown-eksporter.

<!-- translation-section: intended-limits -->

## Tiltenkte begrensninger

Sjekklister er bevisst enkle slik at Loomio forblir fokusert på diskusjon og beslutningstaking i stedet for å bli et prosjektstyringssystem.

- Det finnes ingen forfallsdatoer, automatiske påminnelses-e-poster, prioriteringer, avhengigheter, Kanban-tavler eller gjentakende oppgaveflyter.
- Sjekklister fungerer best for korte lister med konkrete oppfølgingspunkter knyttet til en tråd eller beslutning.
- Hvis teamet ditt trenger prosjekt- eller sprintsporing, behold beslutningen og den overordnede konklusjonen i Loomio og lenk til det dedikerte prosjektstyringsverktøyet ditt. Se [Integrasjoner](/en/user_manual/integrations) for hvordan Loomio fungerer sammen med andre verktøy.
