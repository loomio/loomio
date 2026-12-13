---
sections:
  introduction: 17b273381bad13de
  when-to-use-stv: d71b1619a6348f95
  creating-an-stv-election: 2d475191d922803f
  number-of-seats: 2a5074b9749c32ea
  counting-method: b7ff2dce779d15c1
  quota-type: cc4e99132e1ac8ab
  how-voting-works: a7c4734c1c1fc12c
  how-counting-works: 794084f981b2cf3f
  understanding-results: 8442813a9c097112
  method-and-quota: 90113296c3d59816
  elected-candidates: 7ac0bae756fa5608
  round-by-round-details: c0ccc83e51dcaa1a
  share-an-outcome: 6a02aed173b368b9
  exporting-ballots: 582555dd13633bf0
generated:
  introduction: 4b6d1d876dba0294
  when-to-use-stv: 457dcb07076068ca
  creating-an-stv-election: 0d7d06b3979d5b69
  number-of-seats: 2709b02a346fd367
  counting-method: 808874fa3fc70054
  quota-type: '0780d13b834270fa'
  how-voting-works: 8e6155bf869ea096
  how-counting-works: cd20baaca7a4647b
  understanding-results: 4afba5f4dab6b8ec
  method-and-quota: 86819279aa042a11
  elected-candidates: 9f90e96701160fff
  round-by-round-details: b5e7d683c33b27fc
  share-an-outcome: a17aeb4af800c568
  exporting-ballots: 57583a00d5b2f4ef
title: STV vēlēšanas
title_source: cd3e1a4cdc2456a6
title_generated: aac933a6a8929ccc
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-11'
source_revision: cdf628c1c79e57dfc0b4cf64686a47e456b454e9
source_file: docs/help/en/user_manual/polls/stv/index.md
---

<!-- translation-section: introduction -->

# STV vēlēšanas

**Vienas nododamās balss sistēma (STV)** ir sarindošanas balsošanas metode viena vai vairāku uzvarētāju ievēlēšanai no kandidātu saraksta. Vēlēšanās ar vairākiem uzvarētājiem tā nodrošina proporcionālu pārstāvniecību, gādājot, lai ievēlētie kandidāti atspoguļotu balsotāju uzskatu dažādību. Vēlēšanās ar vienu uzvarētāju tā darbojas kā tūlītējas otrās kārtas balsošana.

<!-- translation-section: when-to-use-stv -->

## Kad izmantot STV

Izmanto STV vēlēšanas, kad tev nepieciešams:

- Ievēlēt **komiteju, valdi vai delegātu sarakstu** no izvirzīto kandidātu loka
- Nodrošināt **proporcionālu pārstāvniecību**, kur mazākuma grupas var iegūt vietas proporcionāli savam atbalstam
- Izvēlēties **vienu uzvarētāju** ar tūlītējas otrās kārtas balsošanu, kur balsis par vismazāk atbalstīto variantu tiek nodotas balsotāju nākamajām izvēlēm, līdz viens variants iegūst vairākumu

>[!NOTE]
>STV **nav** tas pats, kas Loomio [Sarindošanas aptauja](/en/user_manual/polls/rank). Sarindošana saskaita punktus visām izvēlēm, lai izveidotu kopējo prioritāšu secību. STV izmanto izslēgšanas kārtas un balsu nodošanu, un darbojas gan vēlēšanās ar vienu uzvarētāju, gan ar vairākiem uzvarētājiem.

<!-- translation-section: creating-an-stv-election -->

## STV vēlēšanu izveide

Uzsākot aptauju, kā aptaujas veidu izvēlies **STV vēlēšanas** un pēc tam pievieno kandidātus kā aptaujas variantus. Tu vari pielāgot aptauju, iestatot **vietu skaitu**, **skaitīšanas metodi** un **kvotas veidu**.

Šajā piemērā Oatmilk Cooperative ievēl trīs cilvēkus, kas pārraudzīs atkārtoti lietojamā iepakojuma izmēģinājumu. Veidlapa izskaidro šo lomu, uzskaita piecus kandidātus un izmanto Skotijas STV ar Drūpa kvotu.

![](form.png)

<!-- translation-section: number-of-seats -->

### Vietu skaits

Cik uzvarētāju jāievēl. Jābūt vismaz 1 un mazāk par kandidātu skaitu. Iestati 1, lai rīkotu viena uzvarētāja tūlītējas otrās kārtas vēlēšanas.

<!-- translation-section: counting-method -->

### Skaitīšanas metode

Ir pieejamas divas balsu skaitīšanas metodes:

Skotijas STV
  : Ieteicams. Svērtā iekļaujošā Gregorija metode (WIGM), ko Skotijas pašvaldību vēlēšanās izmanto kopš 2007. gada. Skaidri definēti, vienkārši noteikumi. Vislabāk piemērota lielākajai daļai organizāciju.
  
Mīka STV
  : Precīzāka metode, ko spēj saskaitīt tikai dators. Kad kandidāts tiek ievēlēts, Mīka metode turpina nodot katras balss lieko daļu balsotāja nākamajām izvēlēm, tostarp tām balsīm, kas pie kandidāta nonāk vēlāk skaitīšanas gaitā. Kad kandidāts tiek izslēgts, balsis tiek pārrēķinātas tā, it kā šis kandidāts nekad nebūtu kandidējis. Zūd mazāk balsu nekā Skotijas STV, taču skaitīšanu nevar pārbaudīt ar roku.

<!-- translation-section: quota-type -->

### Kvotas veids

Kvota ir minimālais balsu skaits, kas kandidātam nepieciešams, lai iegūtu vietu. Tā var būt:

Drūpa
  : Ieteicams. Standarta kvota STV vēlēšanām, ko izmanto Īrijā, Austrālijā un Skotijā. Tā ir mazākā kvota, ko var sasniegt ne vairāk kandidātu, nekā ir vietu. Balsotāju grupa, kas savus kandidātus sarindo pirmajās vietās, iegūst vismaz tik vietu, cik kvotu tai ir. To aprēķina šādi:
\\[ floor(\frac{votes}{(seats + 1)}) + 1 \\]

Hēra
  : Lielāka kvota. Grupas ar lielu balsu skaitu iztērē vairāk balsu par katru iegūto vietu, tāpēc mazākām grupām ir lielāka iespēja iegūt pēdējās vietas. To aprēķina šādi:
    \\[ \frac{votes}{seats}\\]

Abās formulās *votes* ir to biļetenu skaits, kuros ir sarindots vismaz viens kandidāts.

Mīka STV aprēķina kvotu bez noapaļošanas — Drūpa kvotai kā votes ÷ (seats + 1). Tā pārrēķina kvotu katrā kārtā no balsīm, kas vēl atrodas pie kandidātiem, un kandidātam kvota ir jāpārsniedz, lai tiktu ievēlēts.
  
  >[!TIP]
  > Drūpa kvota vienmēr būs mazāks balsu skaits nekā Hēra kvota. Ar 100 balsīm un četrām vietām Drūpa kvota ir 21, bet Hēra kvota ir 25. Ar 100 balsīm un vienu vietu Drūpa kvota ir 51 (vairākums, vairāk nekā 50%), bet Hēra kvota ir 100, tāpēc Drūpa kvota ir pareizā izvēle vēlēšanām ar vienu uzvarētāju.

<!-- translation-section: how-voting-works -->

## Kā darbojas balsošana

Šajā piemērā Oatmilk Cooperative ievēl trīs cilvēkus, kas pārraudzīs atkārtoti lietojamā iepakojuma izmēģinājumu. Balsotāji velk kandidātus virs līnijas un sarindo tos prioritāšu secībā:

![](stv-vote-in-progress.png)

- **1. vieta** = visvēlamākais kandidāts
- **2. vieta** = otrā izvēle
- Turpini sarindot tik daudz kandidātu, cik vēlies

Balsotājiem jāsašķiro vismaz viens kandidāts, taču nav jāsarindo visi kandidāti. Kandidātu skaits, ko balsotājs var sarindot, nav ierobežots ar vietu skaitu: pat viena uzvarētāja vēlēšanās balsotāji var sarindot rezerves izvēles līdz pat visiem kandidātiem. Nesarindotie kandidāti nesaņems nekādu šī balsotāja atbalstu.

STV aptaujās nav iebūvēta varianta "Atturos". Dalībnieki, kuri vēlas atturēties, var vienkārši nebalsot. Izvairies pievienot "Atturos" kā kandidāta variantu, ja vien tev nav nepieciešams reģistrēt atturēšanos biļetenā, jo Loomio to skaita kā jebkuru citu kandidātu: biļeteni, kuros tas ir sarindots, tiek ieskaitīti kvotā, un, ja pietiekami daudz balsotāju to sarindo pirmajā vietā, tas var apsteigt vai uzvarēt citus variantus.

<!-- translation-section: how-counting-works -->

## Kā darbojas skaitīšana
Skaitīšana notiek šādi:

1. Tiek aprēķināta **kvota** (minimālais balsu skaits, kas nepieciešams vietas iegūšanai).
2. Katram kandidātam tiek saskaitītas **pirmās izvēles**.
3. Katrs kandidāts, kurš sasniedz kvotu, tiek **ievēlēts**. Viņa pārpalikuma balsis (virs kvotas) tiek **nodotas** balsotāju nākamajām izvēlēm ar daļēju vērtību, sākot ar lielāko pārpalikumu. Balsis tiek nodotas tikai tiem kandidātiem, kuri vēl piedalās skaitīšanā.
4. Ja vairs nav pārpalikuma, ko nodot, kandidāts ar **vismazāk balsīm tiek izslēgts**. Viņa balsis tiek nodotas balsotāju nākamajām izvēlēm pilnā vērtībā.
5. Kad atlikušo kandidātu skaits ir vienāds ar atlikušo vietu skaitu, viņi visi tiek ievēlēti, pat ja nav sasnieguši kvotu.
6. Pretējā gadījumā skaitīšana atkārtojas no 3. soļa, līdz visas vietas ir aizpildītas.

Daļējā vērtība sadala tikai tās balsis, kuras uzvarētājam nav nepieciešamas. Piemēram, ja kvota ir 26 un kandidātam ir 40 balsis, viņa pārpalikums ir 14. Katrs no viņa 40 biļeteniem pāriet pie nākamās izvēles ar vērtību 14 ÷ 40 = 0,35 no balss.

Skotijas STV katras nodotās balss vērtība tiek noapaļota uz leju līdz piecām zīmēm aiz komata, tāpat kā Skotijas pašvaldību vēlēšanās.

Ja diviem vai vairākiem kandidātiem ir vismazāk balsu, tiek izslēgts tas, kuram bija mazāk balsu pēdējā iepriekšējā kārtā.

>[!TIP]
>Biļetens tiek skaitīts tikai tik ilgi, kamēr tajā ir sarindots kāds kandidāts, kurš vēl piedalās skaitīšanā. Kad tādu vairs nav, biļetens ir "izsmelts" un vairs netiek skaitīts.

<!-- translation-section: understanding-results -->

## Rezultātu izpratne

Kad aptauja tiek slēgta, rezultāti tiek rādīti vairākās sadaļās. Šajās vēlēšanās trīs komitejas vietas iegūst Samira Patel, Alex Morgan un Morgan Price:

![](stv-results-summary.png)

<!-- translation-section: method-and-quota -->

### Metode un kvota

Augšpusē redzēsi skaitīšanas metodi (Skotijas STV vai Mīka STV) un kvotas veidu (Drūpa vai Hēra) kopā ar kvotu — balsu skaitu, kas kandidātam bija nepieciešams vietas iegūšanai.

<!-- translation-section: elected-candidates -->

### Ievēlētie kandidāti

Uzvarētāju kopsavilkuma tabula ar piecām kolonnām:

| Kolonna | Nozīme |
|--------|---------|
| **Kandidāts** | Ievēlētā kandidāta vārds |
| **Ievēlēšanas kārta** | Kurā skaitīšanas kārtā kandidāts sasniedza kvotu un ieguva vietu. 1. kārta nozīmē, ka viņš uzvarēja tikai ar pirmajām izvēlēm; augstākas kārtas nozīmē, ka viņam bija nepieciešamas nodotās balsis no izslēgtajiem kandidātiem vai pārpalikuma. |
| **Pirmās izvēles** | Cik balsotāju sarindoja šo kandidātu kā savu pirmo izvēli. Tas parāda kandidāta tiešo atbalstu pirms jebkādas balsu nodošanas. |
| **Galīgais balsu skaits** | Kandidāta balsu skaits brīdī, kad viņš tika ievēlēts. Balsu nodošanas dēļ tas bieži ir lielāks nekā pirmo izvēļu skaits. |
| **Pārpalikums** | Par cik kandidāta galīgais balsu skaits pārsniedza kvotu (galīgais balsu skaits mīnus kvota). Lielāks pārpalikums nozīmē spēcīgāku atbalstu virs uzvarai nepieciešamā. Skotijas STV šis pārpalikums tiek pārdalīts balsotāju nākamajām izvēlēm. |

Dažkārt iepriekšējās kārtas nevar izšķirt neizšķirtu rezultātu. Ja neizšķirts nemaina to, kurš tiek ievēlēts, skaitīšana turpinās. Ja maina, skaitīšana šajā kārtā apstājas. Kandidāti, kuri uzvar neatkarīgi no tā, kā neizšķirts tiek izšķirts, tiek parādīti kā ievēlēti. Kandidāti, kuri varētu uzvarēt vai zaudēt atkarībā no neizšķirta, tiek parādīti atsevišķā tabulā. Loomio parāda viņus kā neizšķirtā esošus, nevis izvēlas kādu nejauši.

<!-- translation-section: round-by-round-details -->

### Detalizēti pa kārtām

Izvērs **Detalizēti pa kārtām**, lai redzētu balsu nodošanu un izslēgšanas. Katra rinda ir kandidāts, un katra kolonna ir skaitīšanas kārta. Katrs skaitlis ir balsis, kas kandidātam bija šīs kārtas sākumā:

![](stv-results.png)

Zaļais izcēlums parāda, kad kandidāts tika ievēlēts, sarkanais — kad viņš tika izslēgts, bet oranžais — kad bija neizšķirts.

<!-- translation-section: share-an-outcome -->

## Kopīgo secinājumu

Kad vēlēšanas tiek slēgtas, kopīgo secinājumu. Nosauc ievēlētos cilvēkus un norādi, kad sākas viņu pienākumu pildīšana. Skati [Kopīgo secinājumu](/en/user_manual/polls/intro_to_decisions#5-share-an-outcome), lai uzzinātu, kā darbojas secinājumi.

![Secinājums, kurā nosaukti ievēlētie komitejas dalībnieki](outcome.png)

<!-- translation-section: exporting-ballots -->

## Vēlēšanu biļetenu eksportēšana

Pēc tam, kad vēlēšanas tiek slēgtas, cilvēki, kuri var skatīt rezultātus, var eksportēt vēlēšanu biļetenus BLT formātā neatkarīgai pārskaitīšanai vai auditam. Eksportētais fails satur kandidātu sarindojumus un apvieno identiskus sarindojumus vienā rindā ar biļetenu skaitu. Anonīmās vēlēšanās tajā nav iekļauta balsotāju identitāte, biļetenu identifikatori, iesniegšanas laiks vai iesniegšanas secība.
