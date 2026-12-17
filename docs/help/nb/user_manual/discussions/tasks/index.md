---
sections:
  introduction: 1ebb4ca7303b08b6
  add-a-checklist: f115b641c3808867
  checklists-views: 1e818eb79103c275
  working-with-items: d74545d03e449a0c
  intended-limits: e493e96ae1ac227d
generated:
  introduction: 92c1edfe590c26ff
  add-a-checklist: e64de17c01d271bf
  checklists-views: 5ddbaa8e1f739bb1
  working-with-items: aa59ee8d7d491ba8
  intended-limits: f5dfa5ab2284b735
title: Sjekklister
title_source: 4d03ed9d62c879a9
title_generated: 3c26a3ea2e4d3ff2
source_revision: bcff84cbbb66218abcdfc5cfc1fd59d5f051347c
source_file: docs/help/en/user_manual/discussions/tasks/index.md
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-18'
---

<!-- translation-section: introduction -->

# Sjekklister

Med sjekklister kan du legge til interaktive avkrysningsbokser i diskusjoner, kommentarer, avstemninger og konklusjoner, og deretter se åpne punkter på tvers av en gruppe eller som er tildelt deg.

Sjekklister ligger inne i innleggene dine i stedet for i en egen oppgavebehandler. De passer best til å holde avtalte oppfølgingspunkter samlet med konteksten der de ble besluttet – som møtereferater, neste steg i en konklusjon fra en avstemning, forberedelseslister til arrangementer eller oversikt over hvem som har meldt seg frivillig til en oppgave.

<!-- translation-section: add-a-checklist -->

## Legg til en sjekkliste

Når du skriver en diskusjon, avstemning, konklusjon eller kommentar, åpner du formateringsverktøylinjen og velger **Sjekkliste**, og skriver deretter hvert punkt ved siden av avkrysningsboksen.

Hvis du skriver i Markdown, kan du opprette sjekklister direkte med standard syntaks for avkrysningsbokser:

```markdown
- [ ] Open item
- [x] Completed item
- [-] Dismissed item
```

Omtal et gruppemedlem med **@** inne i et sjekklistepunkt for å tildele det til dem. Å omtale noen varsler dem som vanlig og legger punktet til i deres personlige **Sjekklister**-visning.

![Redigeringsverktøylinje som fremhever Sjekkliste med et tildelt sjekklistepunkt for regatta](tasklist2.png)

<!-- translation-section: checklists-views -->

## Sjekklistevisninger

Loomio samler sjekklistepunkter fra ulåste tråder i to visninger, gruppert etter tråden, avstemningen eller kommentaren de tilhører:

- **Alle grupper → Sjekklister** viser sjekklistepunkter på tvers av gruppene dine der du er **@omtalt**.
- **Gruppeside → Sjekklister** viser sjekklistepunkter på tvers av gruppen (og eventuelt undergrupper), med filtre for status (**Å gjøre**, **Fullført**, **Avvist** eller **Alle**), person, undergruppe, kategoritagg og søk.

Hvert punkt lenker direkte tilbake til kildeinnlegget slik at du kan lese konteksten rundt. Når en tråd låses, forsvinner sjekklistepunktene automatisk fra aktive Sjekklister-visninger, men forblir intakte i tråden.

Gruppeadminer kan slå Sjekklister-fanen av eller på i **Innstillinger → Funksjoner**.

![Oversiktens Sjekklister-side som viser åpne og fullførte regattapunkter med filtre](task_list.png)

<!-- translation-section: working-with-items -->

## Fullføre, avvise og redigere punkter

![Vist trådkontekst som viser et fullført sjekklistepunkt som er krysset av](taskdone.png)

Sjekklistepunkter har tre tilstander, som alle lagres direkte i innleggets innhold:

- **Åpen (`[ ]`):** vises under **Å gjøre** og teller med i merket for åpne punkter.
- **Fullført (`[x]`):** velg avkrysningsboksen ved siden av et punkt mens du redigerer, mens du leser innlegget, eller fra **Sjekklister**-visningen. Velg den igjen for å gjenåpne punktet.
- **Avvist (`[-]`):** velg **Avvis** på et åpent punkt i **Sjekklister**-visningen når et punkt ikke lenger er nødvendig. Punktet forblir synlig i innlegget som gjennomstreket i stedet for å slette møtenotater, og teller ikke lenger som åpent. Velg **Gjenopprett** i **Sjekklister**-visningen (eller velg den avviste boksen i innlegget) for å gjenåpne det.

### Tillatelser og historikk

- **Krysse av eller avvise:** Alle som kan redigere innlegget – eller alle som er **@omtalt** i det sjekklistepunktet – kan merke det som fullført, gjenåpne det eller avvise det. Det betyr at noen som er tildelt et punkt i et annet medlems kommentar kan fullføre eller avvise det uten å ha tillatelse til å redigere den kommentaren.
- **Redigere eller slette:** I **Sjekklister**-visningen velger du **Rediger** på et kort for å endre eller slette sjekklistepunkter i kildediskusjonen, avstemningen eller kommentaren. **Rediger**-knappen vises bare når du har tillatelse til å redigere det innlegget.
- **Revisjonshistorikk:** Fordi tilstandene til sjekklisten ligger i innleggets innhold, blir avkryssing, avvisning, redigering eller sletting av et punkt registrert i innleggets revisjonshistorikk.

Sjekklister følger også med til e-postvarsler (`☐`, `☑`, `⊘`), chatintegrasjoner og Markdown-eksporter.

<!-- translation-section: intended-limits -->

## Tiltenkte begrensninger

Sjekklister er med hensikt laget enkle slik at Loomio forblir fokusert på diskusjon og beslutningstaking i stedet for å bli et prosjektstyringssystem.

- Det finnes ingen frister, automatiske påminnelses-e-poster, prioriteringer, avhengigheter, Kanban-tavler eller gjentakende oppgaveflyter.
- Sjekklister fungerer best for korte lister med konkrete oppfølgingspunkter knyttet til en tråd eller beslutning.
- Hvis teamet ditt trenger prosjekt- eller sprintsporing, behold beslutningen og den overordnede konklusjonen i Loomio og lenk til det dedikerte prosjektstyringsverktøyet ditt. Se [Integrasjoner](/en/user_manual/integrations) for hvordan Loomio fungerer sammen med andre verktøy.
