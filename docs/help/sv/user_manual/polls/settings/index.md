---
sections:
  introduction: 9115902e6fca447b
  add-content: e3c7c62bb0425b9d
  voting-options: 21a5a182cf6ae979
  edit-voting-options: a72bf7042ff1898c
  reminder: be3d4e7f9c1e3e29
  anonymous-voting: e95c834d072182a3
  vote-reason: b5e9bad6c0539705
  hide-results: 70edb487a1a04223
  editing-settings-before-voting-opens: 7dcdb6a4c3f2fd78
  managing-polls: ba0aa9f0f1421ef5
  edit-poll: c3ad4afdb94744ec
  save-as-template: 324025a4cf6ef89d
  notification-history: d74b1b46e1d493c9
  export-poll: 9fbe3cf82d6ad8fe
  print: 2da2e01156057ab4
  delete: a5b07b52a329787f
  save-bookmark: 5415dd146c0190c1
  step-1-details: a787b535329cc1a7
  poll-settings: 232775bd14deff83
  weighted-voting: e58747a73ac730f0
  quorum: 4a03e782f0049b22
  shuffle-options: 4384f5e093ba1536
  step-2-voters: 8a64396289cdeed7
  step-3-open-and-close: c89120bde7b824b4
  open-change-closing-time-close-and-reopen: a12679ecceeceae5
generated:
  introduction: ea19e382cbc3f2e9
  add-content: df03fbc394709786
  voting-options: 1ff9eaac73b5ab58
  edit-voting-options: bb69c2ef8183217c
  reminder: 33bafe19bb4af540
  anonymous-voting: 8911401e9c35ed8d
  vote-reason: 135f73881e625896
  hide-results: b955fe4c2b7b66b5
  editing-settings-before-voting-opens: 2aadcffe16acb426
  managing-polls: 94a749e679a8e6c9
  edit-poll: 7b2a714e8d252cc6
  save-as-template: 698d3154917f7115
  notification-history: 5cb018011a486021
  export-poll: eee76bd7dd70f270
  print: 84b719225f0ccf01
  delete: 434b679e3976c776
  save-bookmark: 2ef7103a3895adbd
  step-1-details: 234597d5fd48a052
  poll-settings: c040159a3bb7e68a
  weighted-voting: 023fc5a5c187c6ec
  quorum: f3e0601765fb4100
  shuffle-options: 5240e56c41dead8c
  step-2-voters: 9eab12f2ba3120ab
  step-3-open-and-close: cf69fa1a61c75c70
  open-change-closing-time-close-and-reopen: 64b30ed69b66a1e7
title: Inställningar
title_source: 74a883a037bc227f
title_generated: 8a545ebb6beb86ab
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-30'
needs_review:
  quorum: use "kvorum" instead of "quorum" for "quorum"
source_revision: e644eea096d1edab6d0ad75029c649f2f098772c
source_file: docs/help/en/user_manual/polls/settings/index.md
---

<!-- translation-section: introduction -->

# Inställningar för förslag och omröstningar

Att skapa ett förslag eller en omröstning sker i tre steg:

1. **Detaljer** – titel, detaljer, röstningsalternativ och omröstningsinställningar.
2. **Väljare** – vem som kan rösta.
3. **Öppna och stäng** – när omröstningen öppnar och stänger samt om väljarna ska få notiser.

Ingenting sparas eller skickas förrän du har slutfört steg 3, så du kan gå fram och tillbaka fritt medan du ställer in din omröstning.

När en omröstning har sparats kan trådadministratörer öppna dess detaljer igen, hantera väljare eller justera schemat för öppning och stängning från omröstningskortet.

<!-- translation-section: step-1-details -->

## Steg 1: Detaljer

Börja med att välja en mall för förslag eller omröstning och granska sedan dess titel, detaljer, röstningsalternativ och inställningar för omröstningen.

![Formuläret för förslag, från titel och detaljer till röstningsalternativ och inställningar](proposal_new.png)

<!-- translation-section: add-content -->

<a id="add-content"></a>

### Titel och detaljer

- **Grupp:** Kontrollera att rätt grupp är vald när du skapar en fristående omröstning.
- **Titel:** Ge ditt förslag eller din omröstning en kort och tydlig titel.
- **Detaljer:** Förklara vad du ber deltagarna att besluta om och vad som händer om förslaget antas.

Mallar innehåller inledande frågor och anvisningar som du kan använda eller ersätta. Du kan bifoga filer, infoga bilder och tabeller och lägga till rubriker och listor med [formateringsverktygen](/en/user_manual/discussions/formatting) för att dela underlag och göra längre förslag lättlästa.

<!-- translation-section: voting-options -->

### Röstningsalternativ

Varje mall har förinställda röstningsalternativ. Beroende på mallen kan du redigera, ta bort, ändra ordning på eller lägga till alternativ så att de passar din beslutsprocess:

- Välj pennikonen för att redigera ett röstningsalternativ.
- Välj papperskorgsikonen för att ta bort ett röstningsalternativ.
- Dra i handtaget för att ändra ordningen på röstningsalternativen.
- Välj **Lägg till ett alternativ** för att lägga till ett röstningsalternativ när mallen tillåter egna alternativ.

<!-- translation-section: edit-voting-options -->

### Redigera röstningsalternativ

Välj pennikonen bredvid ett röstningsalternativ för att redigera det:

- **Alternativets namn:** Ett kort namn på alternativet.
- **Ikon:** En ikon för alternativet, till exempel tummen upp, tummen ner, Avstår eller Veto.
- **Betydelse:** En mening som förklarar vad det innebär att välja alternativet.
- **Fråga om anledning:** En fråga som uppmanar väljare att förklara sitt val.
- **Krav på röstandel** och **Räkna endast mot kvorum:** Tillgängligt för förslag för att ange tröskelvärden för godkännande/avslag eller låta ett alternativ som **Avstå** räknas mot kvorum utan att späda ut procentandelarna för andra alternativ. Se [Krav på röstandel](/en/user_manual/polls/vote_share_requirements/).

![Dialogrutan Redigera röstningsalternativ som visar Alternativets namn, Ikon, Betydelse och Fråga om anledning](proposal_edit_option.png)

<!-- translation-section: poll-settings -->

### Inställningar för omröstningen

Ställ in hur röster registreras, räknas och visas direkt under röstningsalternativen i steg 1.

![Omröstningsinställningar som visar anonym röstning, viktad röstning, kvorum, påminnelser, synlighet för resultat och anledningar till röster](settings_advanced.png)

<!-- translation-section: anonymous-voting -->

#### Anonym röstning

När anonym röstning är aktiverad lagrar Loomio röster separat från väljarnas identiteter. Resultaten förblir dolda tills röstningen stänger, och väljarna kan inte ange anledningar till sina röster, granska sin inskickade röst eller ändra den.

Se [Anonym röstning](/en/user_manual/polls/anonymous_voting) för information om hur identiteter hålls åtskilda från röster, vad som sparas och vilka begränsningar skyddet har.

> [!WARNING]
> När röstningen har öppnat kan du inte aktivera eller inaktivera anonym röstning. Du kan inte återöppna en anonym omröstning efter att den har stängts.

<!-- translation-section: weighted-voting -->

#### Viktad röstning

Aktivera **Använd viktad röstning** för att ge väljare olika röstvikter. Resultaten visar både vanliga och viktade summor (eller enbart viktade summor i kombination med anonym röstning). Se [Viktad röstning](/en/user_manual/polls/weighted_voting/).

<!-- translation-section: quorum -->

#### Kvorum

Ange den lägsta procentandelen röstberättigade väljare (eller röstberättigad röstvikt) som måste delta för att resultatet ska vara giltigt. Lämna fältet tomt om du inte behöver något kvorum. Se [Kvorum](/en/user_manual/polls/quorum/).

<!-- translation-section: reminder -->

#### Påminnelse

Skicka en notis med texten ”Stänger snart” 24 timmar innan omröstningen stänger för att uppmuntra deltagande eller ge deltagarna möjlighet att se över sin röst.

Alternativ:

- Ingen
- Författaren
- Personer som inte har röstat (standard)
- Alla väljare

I en anonym omröstning som pågår i minst 24 timmar påminner Loomio automatiskt röstberättigade personer som inte har röstat under de sista 24 timmarna. Den här påminnelsen kan inte ändras i omröstningens inställningar.

<!-- translation-section: hide-results -->

#### Dölj resultat

Dölj omröstningens resultat så att personer kan rösta utan att se hur andra har röstat:

- **Dölj inte resultat:** Röster och anledningar visas allteftersom personer röstar.
- **Tills en röst har lagts:** Personer kan se röstval och anledningar till röster efter att ha lämnat sin egen röst.
- **Tills röstningen stänger:** Resultat, svar på röster och omnämnanden i anledningar till röster förblir dolda tills omröstningen stänger. Du kan förlänga tiden medan omröstningen är öppen, men du kan inte återöppna den efter att den har stängt.

<!-- translation-section: shuffle-options -->

#### Blanda alternativ

Välj **Visa alternativ i slumpmässig ordning** (tillgängligt för omröstningarna Flerval, Prickomröstning, Betygsomröstning, Rangordning och Val) för att minska ordningseffekter.

<!-- translation-section: vote-reason -->

#### Anledning till rösten

Be väljarna förklara varför de röstade som de gjorde. Vilka inställningar som är tillgängliga beror på mallen:

- **Valfritt:** Väljarna kan välja om de vill ange en anledning till sin röst.
- **Krävs för att inte godkänna eller blockera:** Väljarna måste ange en anledning när de väljer ett alternativ med ikonen Håller inte med eller Veto.
- **Krävs vid blockering:** Väljarna måste ange en anledning när de väljer ett alternativ med ikonen Veto.
- **Obligatoriskt:** Varje väljare måste ange en anledning.
- **Inaktiverat:** Tar bort fältet för anledning till rösten.

De villkorade inställningarna följer röstningsikonen snarare än alternativets namn, så de gäller även om du byter namn på Håller inte med till Invändning. Mallen Samtycke har **Krävs för att inte godkänna eller blockera** som standard, mallen Konsensus har **Krävs vid blockering** som standard och övriga mallar har **Valfritt** som standard. Omröstningens författare kan ändra den här inställningen för en enskild omröstning.

**Begränsa anledningen till högst 500 tecken:** Markerat som standard för att hålla anledningarna kortfattade. Avmarkera detta för att tillåta längre anledningar.

När dina detaljer och inställningar är klara väljer du **Nästa: Väljare**.

<!-- translation-section: step-2-voters -->

<a id="who-can-vote"></a>

## Steg 2: Väljare

Välj vem som ska få en röst. Fältet **Hitta eller bjud in väljare** är förifyllt med mallens standardmålgrupp för väljare – **Alla i gruppen** (eller **Alla i tråden** i en direkt tråd), **Delegater** eller tomt för **Endast valda personer**.

![Steg 2 i att skapa en omröstning som visar steget Väljare med All Hands Sailing Club valt](proposal_voters.png)

Du kan justera målgrupper, expandera en grupp för att ta bort enskilda personer eller lägga till personer med namn eller e-postadress. När omröstningens egen grupp eller tråd är vald är **Ge även röster till personer som går med i denna grupp senare** (eller **i denna tråd senare**) ikryssad som standard; avmarkera den om du vill ha en fast röstlängd.

Se [Hantera väljare](/en/user_manual/polls/manage_voters) för fullständig information om att välja målgrupper, bjuda in gäster och justera individuella röstvikter.

Välj **Nästa: Öppna och stäng** när du är redo att ställa in tider och notiser.

<!-- translation-section: step-3-open-and-close -->

<a id="open-and-close"></a>
<a id="duration"></a>

## Steg 3: Öppna och stäng

Bestäm när omröstningen öppnar, när den stänger och om väljarna ska få notiser.

![Steg 3 i att skapa en omröstning som visar tids- och notisinställningarna för Öppna och stäng](proposal_open_and_close.png)

- **När öppnar omröstningen?**
  - **Öppna röstningen nu:** Sparar omröstningen och öppnar röstningen direkt.
  - **Schemalägg öppningstid:** Sparar omröstningen och öppnar röstningen automatiskt vid det datum och den tid du väljer. Låt **Meddela väljarna när röstningen öppnar** vara ikryssad för att skicka notiser automatiskt när den öppnar, eller avmarkera den för att öppna utan notiser.
  - **Spara som utkast (öppna senare):** Sparar omröstningen oöppnad utan någon inställd öppningstid. Använd detta när du vill samarbeta om detaljerna, bjuda in väljare stegvis eller justera anpassade röstvikter innan röstningen öppnar.
- **När stänger omröstningen?** Förifylld utifrån mallens standardlängd och visas i din lokala tidszon. Ge tillräckligt med tid för att människor ska hinna rösta – till exempel genom att stänga före ett möte eller undvika helger så att påminnelser kommer vid en bra tidpunkt.
- **Skicka aviseringar:** När du öppnar röstningen nu, låt **Skicka aviseringar** vara ikryssad för att skicka notiser till de väljare du valt, och lägg eventuellt till ett kort meddelande som förklarar vad de ska besluta om. Avmarkera den för att öppna röstningen utan att skicka notiser.

En omröstning måste ha minst en väljare och en sluttid i framtiden innan röstningen kan öppna.

<!-- translation-section: editing-settings-before-voting-opens -->

### Innan röstningen öppnar

Personer som kan läsa tråden kan se en omröstning som är sparad som utkast eller schemalagd, men de kan inte rösta förrän röstningen öppnar. Innan röstningen öppnar kan alla som har behörighet att redigera omröstningen fortfarande ändra dess innehåll, alternativ och inställningar – inklusive anonym röstning och resultatens synlighet – och trådadmins kan lägga till eller ta bort väljare samt redigera individuella röstvikter i [Hantera väljare](/en/user_manual/polls/manage_voters).

När röstningen öppnar låses anonym röstning, dolda resultat som hålls dolda tills omröstningen stänger kan inte visas i förtid, och i anonyma omröstningar låses borttagning av väljare och röstvikter permanent.

<!-- translation-section: managing-polls -->

## Hantera en omröstning

Använd åtgärdsknapparna på omröstningskortet eller öppna menyn med tre punkter (**⋯**) längst ned till höger.

![Ett omröstningskort med hanteringsmenyn med tre punkter öppen](proposal_edit.png)

<!-- translation-section: edit-poll -->

### Redigera omröstning

Välj **Redigera** (i åtgärdsfältet för utkast eller i menyn med tre punkter) för att ändra omröstningens titel, beskrivning, alternativ eller inställningar.

<!-- translation-section: open-change-closing-time-close-and-reopen -->

<a id="close-early"></a>
<a id="reopen"></a>

### Öppna, ändra tid, stäng eller återöppna

- **Öppna röstning / Öppna och stäng:** För ett utkast eller en schemalagd omröstning kan du öppna röstningen direkt, schemalägga en öppningstid eller justera sluttid och öppningsnotiser.
- **Ändra sluttid:** För en öppen omröstning kan du förlänga eller tidigarelägga slutdatum och tid.
- **Stäng i förtid:** Avsluta röstningen direkt när alla har röstat eller omröstningen inte längre behöver vara öppen.
- **Återöppna:** För en stängd omröstning kan du ange ett nytt slutdatum och en ny tid för att tillåta röstning igen. Omröstningar som har dolda resultat tills röstningen stänger, inklusive anonyma omröstningar, kan inte återöppnas; du kan förlänga deras sluttid medan de fortfarande är öppna.

<!-- translation-section: save-as-template -->

### Spara som mall

Välj **Spara som mall** för att återanvända omröstningens innehåll, röstalternativ, förklaringar och inställningar. Granska det förifyllda formuläret, ge mallen ett namn och en underrubrik och välj **Spara mall**. Personer i gruppen kan sedan välja den när de startar en ny omröstning.

Gruppadmins och moderatorer kan spara mallar. Medlemmar kan också spara dem när [Medlemmar kan skapa mallar](/en/user_manual/groups/settings/permissions#members-can-create-templates) är aktiverat. Se [Omröstningsmallar](/en/user_manual/polls/poll_templates) för mer information.

<!-- translation-section: notification-history -->

### Aviseringshistorik

**Aviseringshistorik** visar vilka som har fått notiser och om varje notis har lästs.

![Modalen Aviseringshistorik som visar vilka som fått notiser om en omröstning och om varje notis har lästs](proposal_notification_history.png)

<!-- translation-section: export-poll -->

### Exportera resultat

Välj **Exportera resultat (XLSX)** eller **Exportera resultat (CSV)** för att ladda ned omröstningens status och resultat som ett kalkylblad för analys eller arkivering. Stängda STV-val kan även exporteras i BLT-format för omräkning.

<!-- translation-section: print -->

### Skriv ut

Öppna trådens meny med tre punkter och välj **Skriva ut** för att öppna en utskriftsvänlig HTML-vy av diskussionen och dess omröstningar. Du kan skriva ut den eller spara den som PDF för publicering eller arkivering.

![En utskriftsvänlig HTML-rapport över en diskussion och dess omröstningsresultat](proposal_print.png#width-80)

<!-- translation-section: delete -->

### Ta bort

Välj **Ta bort omröstning** och bekräfta för att ta bort omröstningen permanent. Borttagna omröstningar kan inte återställas. Markeringen **Objektet har tagits bort** finns kvar i tråden.

<!-- translation-section: save-bookmark -->

### Spara bokmärke

Välj **Spara bokmärke** för att lägga till omröstningen bland dina bokmärken så att du snabbt hittar den senare.
