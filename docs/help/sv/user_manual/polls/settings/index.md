---
sections:
  introduction: 4dfc411e9ec40783
  setting-up-a-proposal-or-poll: 9e0347d976f79179
  proposal-and-poll-templates: a5eba2fc53c4cfff
  add-content: 6811509f271e7050
  voting-options: b47ac1f6083b1a21
  edit-voting-options: 62c5302c9244cb78
  opening-time: fb9825029ffac66d
  who-can-vote: ed1f0dd8bef42c67
  more-settings: '09680b2824446948'
  reminder: 673e6181f026afe0
  anonymous-voting: 70e89af6ff170bc8
  vote-reason: 7a344a90df78511e
  hide-results: a59502626d4b75c6
  editing-settings-before-voting-opens: a3e52c6542c3eb4c
  managing-polls: 44d457c956ea2ae5
  edit-poll: d544d21f39ce060f
  save-as-template: 2ddaebfb13ea40e4
  notification-history: d74b1b46e1d493c9
  export-poll: d94d6cba846d9b25
  print: 2da2e01156057ab4
  delete: 6c23f5be74bf5b7f
  save-bookmark: 5415dd146c0190c1
generated:
  introduction: 73b32078b20d8f61
  setting-up-a-proposal-or-poll: ec0f28bb2181b179
  proposal-and-poll-templates: 9e33f17c5f968116
  add-content: 321d57252d4094b0
  voting-options: 3763f1f88920aafe
  edit-voting-options: 9ffbf89d6269b188
  opening-time: 3165f3122c643cd9
  who-can-vote: a6a3a124093b30b3
  more-settings: 3d241a114637136b
  reminder: 9b8f46928149c9ee
  anonymous-voting: 87b768ce01077ce0
  vote-reason: 9aaf08f98a59e27b
  hide-results: 492728f0d8ec521c
  editing-settings-before-voting-opens: e96301e9c2a43b63
  managing-polls: d9e1ca9b56e2bb90
  edit-poll: 68990f47d36706e0
  save-as-template: 5ce51486179e5049
  notification-history: 5cb018011a486021
  export-poll: e9acbac51d822b34
  print: 84b719225f0ccf01
  delete: 22d7e3f9d2cd4227
  save-bookmark: 2ef7103a3895adbd
title: Inställningar
title_source: 74a883a037bc227f
title_generated: 8a545ebb6beb86ab
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-19'
needs_review:
  more-settings: use "kvorum" instead of "quorum" for "quorum"
source_revision: d93e440de695331315771f8508cf917397c142e9
source_file: docs/help/en/user_manual/polls/settings/index.md
---

<!-- translation-section: introduction -->

# Inställningar för förslag och omröstningar

Ställ in hur ett förslag eller en omröstning fungerar, vem som kan rösta och hur resultaten visas. De flesta inställningar är tillgängliga när du skapar eller redigerar en omröstning.

<!-- translation-section: setting-up-a-proposal-or-poll -->

## Skapa ett förslag eller en omröstning

<!-- translation-section: proposal-and-poll-templates -->

### Mallar för förslag och omröstningar

Välj den mall för förslag eller omröstning som du vill använda.

![Formuläret för förslag, från titel och detaljer till röstningsalternativ, varaktighet och den hopfällda panelen Fler inställningar](proposal_new.png)

<!-- translation-section: add-content -->

<a id="add-content"></a>

### Titel och detaljer

- **Grupp:** Kontrollera att rätt grupp är vald för ditt förslag eller din omröstning.
- **Titel:** Ge ditt förslag eller din omröstning en kort och tydlig titel.
- **Detaljer:** Förklara vad du ber deltagarna att besluta om och vad som händer om förslaget antas.

Mallar innehåller inledande frågor och anvisningar som du kan använda eller ersätta. Du kan bifoga filer, infoga bilder och tabeller och lägga till rubriker och listor med [formateringsverktygen](/en/user_manual/discussions/formatting) för att dela underlag och göra längre förslag lättlästa.

<!-- translation-section: voting-options -->

### Röstningsalternativ

Varje mall har förinställda röstningsalternativ. Beroende på mallen kan du redigera, ta bort, ändra ordning på eller lägga till alternativ så att de passar din beslutsprocess:

- Välj pennikonen för att redigera ett röstningsalternativ.
- Välj papperskorgsikonen för att ta bort ett röstningsalternativ.
- Dra i handtaget för att ändra ordningen på röstningsalternativen.
- Välj **Lägg till alternativ** för att lägga till ett röstningsalternativ när mallen tillåter egna alternativ.

<!-- translation-section: edit-voting-options -->

### Redigera röstningsalternativ

Välj pennikonen bredvid ett röstningsalternativ för att redigera det:

- **Alternativets namn:** Ett kort namn på alternativet.
- **Ikon:** En ikon för alternativet, till exempel tummen upp, tummen ner, Avstår eller Veto.
- **Betydelse:** En mening som förklarar vad det innebär att välja alternativet.
- **Fråga om anledning:** En fråga som uppmanar väljare att förklara sitt val.
- **Krav på röstandel** och **Uteslut från avgivna röster:** Tillgängligt för förslag för att ange tröskelvärden för godkännande/avslag eller utesluta ett alternativ som **Avstå** från avgivna röster. Se [Krav på röstandel](/en/user_manual/polls/vote_share_requirements/).

![Dialogrutan Redigera röstningsalternativ som visar Alternativets namn, Ikon, Betydelse och Fråga om anledning](proposal_edit_option.png)

<!-- translation-section: opening-time -->

### Varaktighet

Som standard öppnar röstningen omedelbart när du startar omröstningen. Om du vill schemalägga den till senare avmarkerar du **Röstningen öppnar omedelbart** och väljer ett startdatum och en starttid.

Med schemaläggning kan du ge deltagarna tid att diskutera innan röstningen öppnar, eller förbereda omröstningar och lägga till väljare i förväg. Deltagarna kan se en schemalagd omröstning innan den öppnar, men de kan inte rösta förrän vid starttiden. Du kan välja om väljarna ska meddelas när röstningen öppnar i [Hantera väljare](/en/user_manual/polls/manage_voters).

För att öppna en schemalagd omröstning i förtid väljer du **Redigera omröstning**, markerar **Röstningen öppnar omedelbart** och sparar.

- **Slutdatum och tid:** Välj när röstningen stänger. Ge deltagarna tillräckligt med tid att rösta, till exempel genom att stänga före ett möte eller undvika helger så att påminnelser kommer vid en lämplig tidpunkt. Du kan stänga en omröstning i förtid eller förlänga röstningstiden medan den är öppen.

<!-- translation-section: who-can-vote -->

### Vem kan rösta?

När du har startat eller schemalagt en omröstning öppnas **Hantera väljare** automatiskt så att du kan dela ut röster och välja om du vill meddela väljarna. Mottagarfältet är förifyllt med mallens standardmålgrupp för väljare – **Alla i gruppen** (eller **Alla i tråden** i en direkt tråd), **Delegater**, eller tomt för **Endast utvalda personer**.

Du kan justera vilka som får en röst innan du bjuder in dem, välja om nya grupp- eller trådmedlemmar automatiskt ska få en röst när du bjuder in din egen grupp eller tråd, samt lägga till eller ta bort väljare senare. Se [Hantera väljare](/en/user_manual/polls/manage_voters).

<!-- translation-section: more-settings -->

## Fler inställningar

Öppna **Fler inställningar** för att konfigurera påminnelser, anonym röstning, anledningar till röster, resultatens synlighet, [kvorum](/en/user_manual/polls/quorum/), [viktad röstning](/en/user_manual/polls/weighted_voting/) och **Visa alternativ i slumpmässig ordning** (tillgängligt för omröstningar med Val, Poäng, Fördelning och Rangordning för att minska påverkan av alternativens ordning).

![Den expanderade panelen Fler inställningar som visar påminnelser, anonym röstning, anledningar till röster, resultatens synlighet, kvorum och viktad röstning](settings_advanced.png)

<!-- translation-section: reminder -->

### Påminnelse

Skicka en notis med texten ”Stänger snart” 24 timmar innan omröstningen stänger för att uppmuntra deltagande eller ge deltagarna möjlighet att se över sin röst.

Alternativ:

- Ingen
- Författaren
- Personer som inte har röstat (standard)
- Alla väljare

I en anonym omröstning som pågår i minst 24 timmar påminner Loomio automatiskt röstberättigade personer som inte har röstat under de sista 24 timmarna. Den här påminnelsen kan inte ändras i omröstningens inställningar.

<!-- translation-section: anonymous-voting -->

### Anonym röstning

När anonym röstning är aktiverad lagrar Loomio röster separat från väljarnas identiteter. Resultaten förblir dolda tills röstningen stänger, och väljarna kan inte ange anledningar till sina röster, granska sin inskickade röst eller ändra den.

Se [Anonym röstning](/en/user_manual/polls/anonymous_voting) för information om hur identiteter hålls åtskilda från röster, vad som sparas och vilka begränsningar skyddet har.

> [!WARNING]
> När röstningen har öppnat kan du inte aktivera eller inaktivera anonym röstning. Du kan inte återöppna en anonym omröstning efter att den har stängts.

<!-- translation-section: vote-reason -->

### Anledning till rösten

Be väljarna förklara varför de röstade som de gjorde. Vilka inställningar som är tillgängliga beror på mallen:

- **Valfritt:** Väljarna kan välja om de vill ange en anledning till sin röst.
- **Krävs för att inte godkänna eller blockera:** Väljarna måste ange en anledning när de väljer ett alternativ med ikonen Håller inte med eller Veto.
- **Krävs vid blockering:** Väljarna måste ange en anledning när de väljer ett alternativ med ikonen Veto.
- **Obligatoriskt:** Varje väljare måste ange en anledning.
- **Inaktiverat:** Tar bort fältet för anledning till rösten.

De villkorade inställningarna följer röstningsikonen snarare än alternativets namn, så de gäller även om du byter namn på Håller inte med till Invändning. Mallen Samtycke har **Krävs för att inte godkänna eller blockera** som standard, mallen Konsensus har **Krävs vid blockering** som standard och övriga mallar har **Valfritt** som standard. Omröstningens författare kan ändra den här inställningen för en enskild omröstning.

**Begränsa anledningen till högst 500 tecken:** Markerat som standard för att hålla anledningarna kortfattade. Avmarkera detta för att tillåta längre anledningar.

<!-- translation-section: hide-results -->

### Dölj resultat

Dölj omröstningens resultat så att personer kan rösta utan att se hur andra har röstat:

- **Tills en röst har lagts:** Personer kan se röstval och anledningar till röster efter att ha lämnat sin egen röst.
- **Tills röstningen stänger:** Resultat, svar på röster och omnämnanden i anledningar till röster förblir dolda tills omröstningen stänger. Du kan förlänga tiden medan omröstningen är öppen, men du kan inte återöppna den efter att den har stängt.

<!-- translation-section: editing-settings-before-voting-opens -->

### Redigera inställningar innan röstningen öppnar

Innan röstningen öppnar kan alla som har behörighet att redigera omröstningen ändra dess innehåll och inställningar, inklusive anonym röstning och resultatens synlighet. När röstningen öppnar låses inställningen för anonymitet, och resultat som är dolda tills omröstningen stänger kan inte visas i förtid.

<!-- translation-section: managing-polls -->

## Hantera omröstningar

Öppna menyn med tre punkter längst ned till höger i omröstningen.

![Ett omröstningskort med hanteringsmenyn med tre punkter öppen](proposal_edit.png)

<!-- translation-section: edit-poll -->

### Redigera omröstning

Välj **Redigera omröstning** för att ändra omröstningens innehåll eller inställningar.

<!-- translation-section: save-as-template -->

### Spara som mall

Välj **Spara som mall** för att återanvända omröstningens innehåll, röstalternativ, förklaringar och inställningar. Granska det förifyllda formuläret, ge mallen ett namn och en underrubrik och välj **Spara mall**. Personer i gruppen kan sedan välja den när de startar en ny omröstning.

Gruppadmins kan spara mallar. Medlemmar kan också spara dem när **Medlemmar kan skapa mallar** är aktiverat i gruppens behörigheter. Se [Omröstningsmallar](/en/user_manual/polls/poll_templates) för mer information.

<!-- translation-section: notification-history -->

### Aviseringshistorik

**Aviseringshistorik** visar vilka som har fått notiser och om varje notis har lästs.

![Modalen Aviseringshistorik som visar vilka som fått notiser om en omröstning och om varje notis har lästs](proposal_notification_history.png)

<!-- translation-section: export-poll -->

### Exportera omröstning

Välj **Exportera** för att ladda ned omröstningens status och resultat som en kalkylbladsfil (.csv) för analys eller arkivering.

<!-- translation-section: print -->

### Skriv ut

Öppna trådens meny med tre punkter och välj **Skriva ut** för att öppna en utskriftsvänlig HTML-vy av diskussionen och dess omröstningar. Du kan skriva ut den eller spara den som PDF för publicering eller arkivering.

![En utskriftsvänlig HTML-rapport över en diskussion och dess omröstningsresultat](proposal_print.png#width-80)

<!-- translation-section: delete -->

### Radera

Välj **Radera** och bekräfta för att ta bort omröstningen permanent. Raderade omröstningar kan inte återställas. Markeringen **Objektet har tagits bort** finns kvar i tråden.

<!-- translation-section: save-bookmark -->

### Spara bokmärke

Välj **Spara bokmärke** för att lägga till omröstningen bland dina bokmärken så att du snabbt hittar den senare.
