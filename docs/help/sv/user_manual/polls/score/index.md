---
sections:
  introduction: 2d2ee7470b7af3e9
  when-to-use-score: c77f6021d2718aee
  example-score-possible-trial-locations: 8f31d3fe88f9a7c9
  set-up-the-poll: 8f118328fb4ff15c
  vote: 49bfd579dac63a42
  read-the-results: 887d7fa32c0d99d3
  share-an-outcome: 68aa5006bdc12a03
generated:
  introduction: 9dfe9b0794d1e5fb
  when-to-use-score: c53637702bd6315e
  example-score-possible-trial-locations: b9f9abae2727833f
  set-up-the-poll: ae7d5cb8a5e6caae
  vote: 2488429e073b1fa7
  read-the-results: 1bc2bffba96d3986
  share-an-outcome: e3c4ad637d37bbce
title: Poäng
title_source: 38e5a46cbc5ad328
title_generated: 2f8ebf16dfb212bc
source_revision: d5292319e5aec268f9803c3573f75f68c894a0f5
source_file: docs/help/en/user_manual/polls/score/index.md
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-18'
needs_review:
  when-to-use-score: use "Val" instead of "Välja" for "Choose"; use "Poäng" instead of "Göra" for "Score"
---

<!-- translation-section: introduction -->

# Poäng

Poäng mäter hur deltagarna bedömer varje alternativ på en gemensam numerisk skala. Till skillnad från Val ber metoden deltagarna att bedöma varje alternativ, vilket visar både vad de föredrar och hur starkt de föredrar det.

<!-- translation-section: when-to-use-score -->

## När du ska använda Poäng

Använd Poäng när varje alternativ kan bedömas oberoende utifrån samma fråga. Det fungerar bra för att:

- bedöma hur klar varje del av ett projekt är;
- bedöma hur viktiga olika principer är;
- mäta intresset för möjliga mötesämnen;
- utvärdera bidragsansökningar utifrån ett gemensamt kriterium; eller
- jämföra hur lämpliga olika förslag är.

Definiera vad skalans lägsta och högsta värde betyder, så att alla tolkar siffrorna på samma sätt. Använd [Val](/en/user_manual/polls/choose/) när deltagarna bara behöver välja alternativ, eller [Fördelning](/en/user_manual/polls/allocate/) när deltagarna måste göra avvägningar inom en begränsad budget.

<!-- translation-section: example-score-possible-trial-locations -->

## Exempel: poängsätt regattaplatser

All Hands Sailing Club väljer en värdplats för Spring Inter-Club Regatta. Klubben ber medlemmarna att poängsätta fyra platser från 0 (**olämplig**) till 10 (**idealisk**) med hänsyn till vindskydd, sjösättningsrampens kapacitet, parkering för båttrailers och tillgänglighet för åskådare.

<!-- translation-section: set-up-the-poll -->

## Skapa omröstningen

Formulera en fråga som gäller på samma sätt för varje alternativ. Lägg till det som ska bedömas, ange **Minsta poäng** och **Maxpoäng** och förklara skalans ändpunkter i beskrivningen. Du kan lägga till en förklaring av varje alternativ för att tydliggöra vad bedömningen omfattar.

![Formuläret för poängomröstning som visar fyra platser samt intervallet för minsta poäng och maxpoäng](form.png)

Välj en skala som deltagarna kan använda konsekvent. En skala från 0 till 5 går snabbt att använda; en skala från 0 till 10 ger utrymme för finare skillnader. Använd den kortaste skalan som passar din fråga – ett större intervall ger inte alltid bättre resultat.

Du kan använda anonym röstning eller visa alternativen i slumpmässig ordning för att minska påverkan från andra deltagare och från alternativens ordning.

<!-- translation-section: vote -->

## Rösta

Deltagarna flyttar ett skjutreglage för att poängsätta varje alternativ. I det här exemplet ger väljaren **Sheltered Inner Bay** 9 poäng, **Outer Harbour Course** 7, **East Point Marina** 8 och **South Cove Beach** 5.

![Poängsättning av fyra regattaplatser med skjutreglage och en anledning till rösten](voting.png)

En anledning till rösten förklarar hur väljaren använde skalan. Det hjälper gruppen att avgöra om en låg poäng speglar en faktisk invändning eller brist på information.

<!-- translation-section: read-the-results -->

## Läs resultaten

För varje alternativ visar resultaten:

- **Poäng**: summan av alla poäng;
- **Betyda**: medelpoängen; och
- **Väljare**: hur många som poängsatte alternativet.

![Resultat från poängomröstningen som visar totalpoäng, medelpoäng och antal väljare för varje plats](results.png)

I det här exemplet har **Sheltered Inner Bay** den högsta medelpoängen på 8,5, följt av **Outer Harbour Course** på 7,5 och **East Point Marina** på 7, medan **South Cove Beach** har den lägsta medelpoängen på 5,25.

Jämför bara medelpoäng när alternativen har ungefär lika många väljare. Läs anledningarna till rösterna innan du bedömer en liten skillnad som betydelsefull.

<!-- translation-section: share-an-outcome -->

## Dela en slutsats

Dela en slutsats när omröstningen stängs. Beskriv vilka åtgärder som följer av poängen och hur eventuella lika poäng avgörs. Se [Dela en slutsats](/en/user_manual/polls/intro_to_decisions#5-share-an-outcome) för att läsa om hur slutsatser fungerar.
