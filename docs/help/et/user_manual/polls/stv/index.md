---
sections:
  introduction: 85c5630174750c70
  when-to-use-stv: afa3242074d43135
  creating-an-stv-election: 49e6b5f98e0be653
  number-of-seats: 2a5074b9749c32ea
  counting-method: b7ff2dce779d15c1
  quota-type: cc4e99132e1ac8ab
  how-voting-works: fe80f797ed3a81cb
  how-counting-works: 794084f981b2cf3f
  understanding-results: 1bc25e0f669fdaf0
  method-and-quota: 90113296c3d59816
  elected-candidates: 7ac0bae756fa5608
  round-by-round-details: e56f85e9e615c724
  share-an-outcome: fb4f8a3fd4f4322a
  exporting-ballots: e8609ddd8913e9c6
generated:
  introduction: 5e4933b1b6b83fc9
  when-to-use-stv: 70287599ca00d1f1
  creating-an-stv-election: 71c4e374c48355bb
  number-of-seats: 549be8778b3a8e46
  counting-method: 512668a4f91674d9
  quota-type: 5147e97195362ca1
  how-voting-works: bd8d564d381d34ad
  how-counting-works: 5a73024904d07fb4
  understanding-results: 836a282c81782849
  method-and-quota: 9e0872ae8f139980
  elected-candidates: 03d78b9a7a0850e5
  round-by-round-details: 2258a1f7d14ee513
  share-an-outcome: 632b7a2a33ce3fac
  exporting-ballots: eefc500d84a537d5
title: Valimised
title_source: 4e5c805d417e4c1e
title_generated: 643a58b6793045cc
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-26'
source_revision: cbf9a406fad0f7171cbff35e17f0f78e043a2184
source_file: docs/help/en/user_manual/polls/stv/index.md
---

<!-- translation-section: introduction -->

# Valimised

Loomio **Valimised**-hääletus kasutab **üksiku ülekantava hääle meetodit (STV)**, mis on järjestamisel põhinev hääletusviis kandidaatide seast ühe või mitme võitja valimiseks. Mitme võitjaga valimistel tagab see proportsionaalse esindatuse, nii et valitud kandidaadid peegeldavad hääletajate vaadete mitmekesisust. Ühe võitja puhul toimib see kohese järelvalimisena (instant-runoff voting).

<!-- translation-section: when-to-use-stv -->

## Millal valimisi kasutada

Kasuta valimisi, kui pead:

- Valima nominentide seast **komisjoni, juhatuse või delegaatide koosseisu**
- Tagama **proportsionaalse esindatuse**, kus vähemusrühmad saavad oma toetusele vastava arvu kohti
- Valima **ühe võitja** kohese järelvalimisega, kus kõige vähem hääli saanud valiku hääled kantakse üle hääletajate järgmistele eelistustele, kuni üks valik saavutab enamuse

>[!NOTE]
>STV ei ole **sama**, mis Loomio [järjestamishääletus](/en/user_manual/polls/rank). Järjestamine liidab kõigi valikute punktid, et saada üldine eelistusjärjekord. STV kasutab väljalangemisvoore ja häälte ülekandmist ning sobib nii ühe kui ka mitme võitjaga valimisteks.

<!-- translation-section: creating-an-stv-election -->

## Valimiste loomine

Hääletuse alustamisel vali hääletuse tüübiks **Valimised** ja lisa kandidaadid hääletuse valikutena. Saad valimisi kohandada, määrates **kohtade arvu**, **lugemismeetodi** ja **kvoodi tüübi**.

Selles näites valib All Hands Sailing Club kolm komisjoni liiget kaheaastaseks ametiajaks. Vorm selgitab rolli, loetleb viis kandidaati ning kasutab Šoti STV-d Droopi kvoodiga.

![Valimiste vorm, mis näitab kolme kohta, Šoti STV-d, Droopi kvooti ja viit kandidaati](form.png)

<!-- translation-section: number-of-seats -->

### Kohtade arv

Mitu võitjat tuleb valida. Peab olema vähemalt 1 ja väiksem kui kandidaatide arv. Ühe võitjaga kohese järelvalimise jaoks määra väärtuseks 1.

<!-- translation-section: counting-method -->

### Lugemismeetod

Häälte lugemiseks on kaks meetodit:

Šoti STV
  : Soovitatav. Kaalutud kaasav Gregory meetod (WIGM), mida kasutatakse Šotimaa kohalikel valimistel alates 2007. aastast. Selgelt määratletud ja lihtsad reeglid. Parim valik enamikule organisatsioonidele.
  
Meeki STV
  : Täpsem meetod, mida saab arvutada ainult arvuti abil. Kui kandidaat on valitud, kannab Meek iga hääle ülejääva osa edasi hääletaja järgmistele eelistustele, sealhulgas ka hääled, mis jõuavad kandidaadini hilisemates voorudes. Kui kandidaat on välja langenud, loetakse hääled uuesti, nagu see kandidaat poleks kunagi kandideerinud. Kaotsi läheb vähem hääli kui Šoti STV puhul, kuid lugemist ei saa käsitsi kontrollida.

<!-- translation-section: quota-type -->

### Kvoodi tüüp

Kvoot on minimaalne häälte arv, mida kandidaat koha võitmiseks vajab. See võib olla:

Droop
  : Soovitatav. STV-valimiste standardkvoot, mida kasutatakse Iirimaal, Austraalias ja Šotimaal. See on väikseim kvoot, mille suudab saavutada kõige rohkem nii palju kandidaate, kui on kohti. Hääletajate rühm, kes järjestab oma kandidaadid esimesteks, võidab vähemalt nii palju kohti, kui mitu kvooti neil on. Seda arvutatakse järgmiselt:
\\[ floor(\frac{votes}{(seats + 1)}) + 1 \\]

Hare
  : Suurem kvoot. Suurema häälte arvuga rühmad kulutavad iga võidetud koha peale rohkem hääli, nii et väiksematel rühmadel on suurem tõenäosus võita viimased kohad. Seda arvutatakse järgmiselt:
    \\[ \frac{votes}{seats}\\]

Mõlemas valemis tähistab *votes* nende hääletussedelite arvu, millel on järjestatud vähemalt üks kandidaat.

Meeki STV arvutab kvoodi ümardamata kujul, Droopi puhul votes ÷ (seats + 1). See arvutab kvoodi igas voorus uuesti kandidaatidele jäänud häälte põhjal ning valituks osutumiseks peab kandidaat kvoodi ületama.
  
  >[!TIP]
  > Droopi kvoot annab alati väiksema häälte arvu kui Hare'i kvoot. 100 hääle ja nelja koha puhul on Droopi kvoot 21 ja Hare'i kvoot 25. 100 hääle ja ühe koha puhul on Droopi kvoot 51 (enamus, üle 50%) ja Hare'i kvoot 100, seega on Droop õige valik ühe võitjaga valimisteks.

<!-- translation-section: how-voting-works -->

## Kuidas hääletamine toimib

Selles näites valib All Hands Sailing Club kolm liiget oma vabatahtlikku komisjoni. Hääletajad lohistavad kandidaadid joone kohale ja järjestavad nad eelistusjärjekorras:

![STV hääletussedel, kus kandidaadid on lohistatud joone kohale eelistusjärjekorras](stv-vote-in-progress.png)

- **1. koht** = enim eelistatud kandidaat
- **2. koht** = teine valik
- Jätka nii paljude kandidaatide järjestamist, kui soovid

Hääletajad peavad järjestama vähemalt ühe kandidaadi, kuid ei pea järjestama kõiki kandidaate. Järjestatavate kandidaatide arv ei ole piiratud kohtade arvuga: isegi ühe võitjaga valimistel saavad hääletajad järjestada varuvalikutena kasvõi kõik kandidaadid. Järjestamata kandidaadid ei saa sellelt hääletajalt mingit toetust.

STV-hääletustel ei ole sisseehitatud Erapooletu valikut. Liikmed, kes soovivad erapooletuks jääda, võivad lihtsalt mitte hääletada. Väldi „Erapooletu“ lisamist kandidaadina, välja arvatud juhul, kui pead erapooletuks jäämised hääletussedelil fikseerima, sest Loomio loeb seda nagu iga teist kandidaati: seda järjestavad sedelid lähevad kvoodi arvestusse ja kui piisavalt hääletajaid paneb selle esimeseks, võib see teisi valikuid edestada või võita.

<!-- translation-section: how-counting-works -->

## Kuidas häälte lugemine toimib
Lugemine toimub järgmiselt:

1. Arvutatakse **kvoot** (minimaalne häälte arv koha võitmiseks).
2. Iga kandidaadi jaoks loetakse kokku **esimesed eelistused**.
3. Iga kandidaat, kes saavutab kvoodi, on **valitud**. Tema ülejääkhääled (üle kvoodi) **kantakse üle** hääletajate järgmistele eelistustele murdosalise väärtusega, alustades suurimast ülejäägist. Hääled kantakse üle ainult kandidaatidele, kes on veel lugemises.
4. Kui ülekandmiseks pole ülejääki, on **kõige vähem hääli saanud kandidaat välja langenud**. Tema hääled kantakse üle hääletajate järgmistele eelistustele täisväärtusega.
5. Kui allesjäänud kandidaatide arv võrdub allesjäänud kohtade arvuga, osutuvad nad kõik valituks, isegi kui nad pole kvooti saavutanud.
6. Vastasel juhul korratakse lugemist alates 3. sammust, kuni kõik kohad on täidetud.

Murdosaline väärtus jagab edasi ainult need hääled, mida võitja ei vaja. Näiteks kui kvoot on 26 ja kandidaadil on 40 häält, on tema ülejääk 14. Iga tema 40 hääletussedelist liigub järgmisele eelistusele väärtusega 14 ÷ 40 = 0,35 häält.

Šoti STV puhul ümardatakse iga ülekantud hääle väärtus allapoole viie komakohani, nagu Šotimaa kohalikel valimistel.

Kui kahel või enamal kandidaadil on võrdselt kõige vähem hääli, langeb välja see, kellel oli kõige hilisemas varasemas voorus vähem hääli.

>[!TIP]
>Hääletussedel loeb ainult seni, kuni sellel on järjestatud vähemalt üks veel lugemises olev kandidaat. Kui ühtegi pole jäänud, on sedel „ammendunud“ ja enam ei loe.

<!-- translation-section: understanding-results -->

## Tulemuste mõistmine

Pärast hääletuse sulgemist kuvatakse tulemused mitmes jaotises. Selles valimises täidavad kolm komisjoni kohta Mei-Ling Zhou, Priya Nair ja Mateo Silva:

![STV tulemuste kokkuvõte, mis näitab Šoti STV-d, Droopi kvooti ja kolme valitud kandidaati](stv-results-summary.png)

<!-- translation-section: method-and-quota -->

### Meetod ja kvoot

Ülaosas näed lugemismeetodit (Šoti STV või Meeki STV) ja kvoodi tüüpi (Droop või Hare) koos kvoodiga — häälte arvuga, mida kandidaat koha võitmiseks vajas.

<!-- translation-section: elected-candidates -->

### Valitud kandidaadid

Võitjate kokkuvõttetabel viie veeruga:

| Veerg | Tähendus |
|--------|---------|
| **Kandidaat** | Valitud kandidaadi nimi |
| **Valimise voor** | Millises lugemisvoorus ta saavutas kvoodi ja võitis koha. 1. voor tähendab, et ta võitis juba esimeste eelistustega; hilisemad voorud tähendavad, et ta vajas välja langenud või ülejäägiga kandidaatidelt ülekantud hääli. |
| **Esimesed eelistused** | Mitu hääletajat järjestas selle kandidaadi oma esimeseks valikuks. See näitab kandidaadi otsest toetust enne häälte ülekandmist. |
| **Lõpptulemus** | Kandidaadi häälte arv valituks osutumise hetkel. Häälte ülekandmise tõttu on see sageli suurem kui tema esimesed eelistused. |
| **Ülejääk** | Kui palju ületas kandidaadi lõpptulemus kvooti (lõpptulemus miinus kvoot). Suurem ülejääk näitab tugevamat toetust üle võitmiseks vajaliku piiri. Šoti STV puhul jagatakse see ülejääk edasi hääletajate järgmistele eelistustele. |

Mõnikord ei suuda varasemad voorud viiki lahendada. Kui viik ei muuda seda, kes valituks osutub, jätkub lugemine. Kui muudab, peatub lugemine selles voorus. Kandidaadid, kes võidavad olenemata viigi lahendusest, kuvatakse valituna. Kandidaadid, kes võivad olenevalt viigist võita või kaotada, kuvatakse eraldi tabelis. Loomio näitab neid viigis olevatena ega vali üht juhuslikult.

<!-- translation-section: round-by-round-details -->

### Voorude üksikasjad

Laienda jaotis **Voorude üksikasjad**, et näha häälte ülekandmisi ja väljalangemisi. Iga rida on kandidaat ja iga veerg on lugemisvoor. Iga number näitab kandidaadi käes olnud hääli selle vooru alguses:

![Laiendatud STV voorude üksikasjade tabel, mis näitab ülejäägi ülekandmisi ja väljalangemisvoore](stv-results.png)

Roheline esiletõst näitab, millal kandidaat valiti, punane näitab, millal ta välja langes, ja oranž näitab viiki.

<!-- translation-section: share-an-outcome -->

## Jaga järeldust

Kui valimised sulguvad, jaga järeldust. Nimeta valitud inimesed ja ütle, millal nende roll algab. Vaata jaotisest [Jaga järeldust](/en/user_manual/polls/intro_to_decisions#5-share-an-outcome), kuidas järeldused toimivad.

<!-- translation-section: exporting-ballots -->

## Hääletussedelite eksportimine

Pärast valimiste sulgemist saavad inimesed, kellel on õigus tulemusi vaadata, eksportida hääletussedelid BLT-vormingus sõltumatuks ülelugemiseks või auditiks. Eksport sisaldab kandidaatide paremusjärjestusi ning koondab identsed paremusjärjestused ühele reale koos hääletussedelite arvuga. Anonüümsete valimiste puhul ei sisalda see hääletajate isikuandmeid, hääletussedelite identifikaatoreid, esitamisaegu ega esitamisjärjekorda. Vaata juhendist [Hääletuse tulemuste auditeerimine](/en/user_manual/polls/auditing_results#auditing-election-stv-polls), kuidas hääletajate nimekirja ja BLT-eksporti auditis kombineerida.
