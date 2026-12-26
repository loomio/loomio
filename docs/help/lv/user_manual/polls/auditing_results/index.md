---
sections:
  introduction: 6d86b14bb22d38f7
  before-voting-opens: 6e862fda91c88605
  who-can-audit: c52a5739e25323a3
  scope-of-audit: 0fbf2477c62a6e0e
  auditing-tools: 73716a88edc8134b
  checking-eligibility-and-weights: 0f97ce697e4741e4
  reconciling-totals: 4e22e8592cffd52f
  checking-the-vote-count: bca3333a05230f5c
generated:
  introduction: b60ee0059eefec26
  before-voting-opens: 50576f179c038f2a
  who-can-audit: c5895c241cc3f9ae
  scope-of-audit: 1c6c10e913437217
  auditing-tools: 87deb46c77abdaf8
  checking-eligibility-and-weights: 56c2276b47df3ab2
  reconciling-totals: 5fd8e5540de637e4
  checking-the-vote-count: 0372b3e28a39488b
title: Aptaujas rezultātu audits
title_source: e2e498696f185576
title_generated: 360cf911840cea3b
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-26'
source_revision: 91894722aa3afead977454fbe8ace22bc9db91c8
source_file: docs/help/en/user_manual/polls/auditing_results/index.md
---

<!-- translation-section: introduction -->

# Aptaujas rezultātu audits

<!-- seo-description: Kā pārbaudīt balsstiesīgos balsotājus, fiksētos balss svarus, dalības kopsummas un rezultātus atklātās, anonīmās, svērtajās un STV aptaujās Loomio. -->

Audits palīdz grupai, valdei vai balsu skaitītājam pārliecināties, ka balsošana notika godīgi un publicētie rezultāti sakrīt. Loomio audits atbild uz četriem praktiskiem jautājumiem:

- **Balsstiesības:** Vai balsotāju sarakstā bija īstie cilvēki un vai kāds tika pievienots pēc balsošanas sākuma?
- **Svari:** Vai katram balsotājam bija pareizais balss svars un vai svari tika fiksēti, tiklīdz sākās balsošana?
- **Saskaņošana:** Vai izsniegto, nodoto un nenodoto balsu kopsummas (gan balsotājiem, gan balss svaram) sakrīt?
- **Skaitīšanas pārbaude:** Ko vari pārbaudīt pats izklājlapā vai STV skaitītājā, un ko Loomio slēpj, lai aizsargātu balsotāju anonimitāti?

Tas, cik dziļi var veikt auditu, ir atkarīgs no tā, vai aptauja ir atklāta vai [anonīma](/en/user_manual/polls/anonymous_voting), vai ir ieslēgta [svērtā balsošana](/en/user_manual/polls/weighted_voting) un vai aptauja ir [STV vēlēšanas](/en/user_manual/polls/stv).

<!-- translation-section: auditing-tools -->

## Audita rīki

Lielākā daļa auditu izmanto divas vietas Loomio — lapu **Balsis** un aptaujas izklājlapu eksportus — kopā ar diviem papildu eksportiem pārbaudei pirms balsošanas un STV vēlēšanām:

- **Lapa "Balsis" (`View votes`):** Parāda izsniegto, nodoto un nenodoto balsu kopsummas (tostarp balss svaru kopsummas svērtajās aptaujās), uzskaita katru balsstiesīgo balsotāju kopā ar to, kurš viņu uzaicināja un kad viņš pievienojās, atzīmē ikvienu, kurš pievienots pēc balsošanas sākuma (**Pievienots pēc sākuma**), un ļauj meklēt vai filtrēt pēc **Balsojis** un **Nav balsojis**.
- **Izklājlapu eksporti (`XLSX` un `CSV`):** Pieejami, izmantojot **Eksportēt rezultātus** sadaļā **Skatīt balsis** vai aptaujas izvēlnē **...** pēc balsošanas slēgšanas (vai kamēr atklātās aptaujās rezultāti ir redzami). Katrā failā ir trīs sadaļas vai lapas: **Aptauja** (iestatījumi, atvēršanas un slēgšanas laiki, kvorums un izsniegto, nodoto un nenodoto balsu kopsummas), **Varianti** (aprēķinātie rezultāti) un **Balsis** (atklātās aptaujās) vai **Balsotāji** (slēgtās anonīmās aptaujās), lai vari pārbaudīt summas tieši programmā Excel vai Google Sheets.
- **Balsotāju saraksta eksports pirms balsošanas (`XLSX` un `CSV`):** Pieejams aptaujas administratoriem, izmantojot **Eksportēt balsotāju sarakstu** aptaujas izvēlnē **...** anonīmās vai svērtajās aptaujās pirms rezultātu atvēršanas, lai balsu skaitītājs vai otrs administrators varētu pārskatīt balsstiesīgos balsotājus un iestatītos balss svarus pirms balsošanas sākuma. Tajā nekad nav iekļauta informācija par to, vai kāds ir balsojis, nedz arī kādi rezultāti.
- **BLT biļetenu eksports (tikai STV vēlēšanām):** Pieejams, izmantojot **Eksportēt rezultātus** sadaļā **Skatīt balsis** vai aptaujas izvēlnē **...** pēc STV vēlēšanu slēgšanas. Uzskaita sagrupētus kandidātu vērtējumus bez balsotāju identitātes, lai ikviens varētu pārrēķināt vēlēšanas neatkarīgā STV skaitīšanas rīkā.

![Slēgtas svērtās aptaujas kartīte ar izceltu pogu Skatīt balsis un Eksportēt rezultātus aptaujas izvēlnē](poll-audit-entry.png)

<!-- translation-section: who-can-audit -->

## Kas var veikt auditu

Ikviens, kurš var skatīt slēgtas aptaujas rezultātus, var atvērt **Skatīt balsis** un lejupielādēt tās **XLSX** vai **CSV** eksportu (un **BLT** eksportu STV vēlēšanām).

- **Dalības statuss (kas balsoja):** Anonīmās aptaujās tas, vai katrs cilvēks ir balsojis (`vote_cast`), tiek rādīts tikai tad, kad ir piedalījušies pietiekami daudzi dažādi cilvēki: vismaz aptaujas kvorums (mērīts balsotājos), pretējā gadījumā vismaz puse no balsstiesīgajiem balsotājiem, un nekad mazāk par trim balsotājiem.
- **Individuālie balss svari:** Atklātās svērtajās aptaujās ikviens, kurš var skatīt balsis, redz katra balsotāja svaru. Slēgtās anonīmās svērtajās aptaujās administratoriem un dalībniekiem ir vienāda piekļuve rezultātiem un audita datiem: tiklīdz ir sasniegts dalības slieksnis, katrs grupas dalībnieks, aptaujas balsotājs un aptaujas administrators redz katra balsotāja fiksēto svaru, lai ikviens varētu rīkoties kā balsu skaitītājs un pārbaudīt svērtās summas. Zem šī sliekšņa katrs balsotājs redz tikai savu svaru. Apmeklētāji, kuri publiskā aptaujā nav ne grupas dalībnieki, ne balsotāji, redz tikai vārdus.
- **E-pasta adreses:** Tiek rādītas tikai grupas administratoriem, lai atšķirtu cilvēkus ar vienādu vārdu.

<!-- translation-section: before-voting-opens -->

## Pirms balsošanas sākuma

Oficiālām balsošanām, komitejām vai ikgadējām kopsapulcēm sagatavo un saglabā balsotāju sarakstu pirms balsošanas sākuma:

1. Izveido aptauju un izvēlies **Saglabāt kā melnrakstu (atvērt vēlāk)** vai 3. solī (**Atvēršana un slēgšana**) ieplāno atvēršanas laiku nākotnē.
2. Atver **Pārvaldīt balsotājus**, lai pārbaudītu balsstiesīgos balsotājus, pielāgotu individuālos balss svarus un apstiprinātu kopējo izsniegto balss svaru.
3. Atver aptaujas izvēlni **...**, izvēlies **Eksportēt balsotāju sarakstu** un lejupielādē **XLSX** vai **CSV** failu, lai saglabātu balsstiesīgo balsotāju un viņu iestatīto svaru kopiju pirms balsošanas sākuma.
4. Lūdz balsu skaitītājam vai otram administratoram pārskatīt eksportēto sarakstu un apstiprināt kopējo izsniegto balss svaru.
5. Atver balsošanu, kad saraksts ir saskaņots.

![Dialoglodziņš Eksportēt balsotāju sarakstu ar XLSX un CSV lejupielādes iespējām pārbaudei pirms balsošanas](pre-vote-voter-roll.png)

Anonīmās aptaujās anonimitāte, svērtā balsošana, balsotāju noņemšana un esošie balss svari tiek neatgriezeniski fiksēti brīdī, kad balsošana tiek atvērta. Administratori joprojām var pievienot balsotājus balsošanas laikā un jebkurā brīdī pirms slēgšanas eksportēt pašreizējo balsotāju sarakstu; pirms slēgšanas eksportētajā balsotāju sarakstā nekad nav iekļauta informācija par to, vai kāds ir balsojis, nedz arī kādi rezultāti.

<!-- translation-section: checking-eligibility-and-weights -->

## Balsstiesību un balss svaru pārbaude

Balsotāju saraksta pārbaude darbojas vienādi katrā aptaujā — atklātā vai anonīmā, svērtā vai nesvērtā.

Atver **Skatīt balsis** vai lejupielādē slēgtās aptaujas **XLSX** (vai **CSV**) eksportu un pārskati lapu **Balsis** (atklātās aptaujās) vai lapu **Balsotāji** (anonīmās aptaujās):

- Apstiprini, ka katra rinda atbilst balsstiesīgam balsotājam, un pārbaudi, kurš viņu uzaicināja un kad viņš tika pievienots.
- Pārskati ikvienu, kurš atzīmēts ar **Pievienots pēc sākuma** (eksportā `added_after_open = TRUE`), lai pārliecinātos, ka vēlāki papildinājumi bija paredzēti.
- Svērtajās aptaujās apstiprini katra balsotāja `vote_weight`. Ja pirms balsošanas sākuma eksportēji balsotāju sarakstu, salīdzini to ar slēgto eksportu, lai pārliecinātos, ka esošo balsotāju svari nav mainījušies.

![Lapa Balsis slēgtā anonīmā svērtajā aptaujā, kurā redzamas izsniegto, nodoto un nenodoto balsu kopsummas, Eksportēt rezultātus, fiksētie balss svari un nozīmīte Pievienots pēc sākuma](votes-page-audit.png)

<!-- translation-section: reconciling-totals -->

## Izsniegto, nodoto un nenodoto balsu kopsummu saskaņošana

Dalības saskaņošana darbojas vienādi visos aptauju veidos. **XLSX** vai **CSV** eksportā salīdzini lapu **Balsis** (vai **Balsotāji**) ar kopsavilkuma rindām lapā **Aptauja**:

- **Balsotāju skaits (visās aptaujās):** Saskaiti rindas, kurās ir balsots — rindas ar laika zīmogu `cast_at` atklātās aptaujās vai `vote_cast = TRUE` slēgtās anonīmās aptaujās, kad sasniegts dalības slieksnis — un rindas, kurās nav balsots. Pārliecinies, ka tās atbilst `vote_count_cast` un `vote_count_uncast`, un ka `vote_count_cast + vote_count_uncast = vote_count_eligible`.
- **Balss svari (svērtajās aptaujās):** Sasummē `vote_weight` nodotajām un nenodotajām rindām, pārliecinies, ka tās atbilst `vote_weight_cast` un `vote_weight_uncast`, un apstiprini, ka `vote_weight_cast + vote_weight_uncast = vote_weight_eligible`.

Piemēram, ja trīs balsotāji ar svariem `2`, `1` un `1` nodod balsis, bet viens balsotājs ar svaru `2` nebalso, balsotāju lapā summa ir `4` nodotais svars un `2` nenodotais svars (`6` balsstiesīgais), kas atbilst `vote_weight_cast = 4`, `vote_weight_uncast = 2` un `vote_weight_eligible = 6` lapā **Aptauja**.

<!-- translation-section: checking-the-vote-count -->

## Balsu skaita pārbaude

Tas, kā pārbaudīt variantu kopsummas lapā **Varianti**, ir atkarīgs no tā, vai aptauja ir atklāta, anonīma vai STV vēlēšanas.

### Atklātas aptaujas (nesvērtās un svērtās)

Atklātās aptaujās lapā **Balsis** tiek saglabāta katra balsotāja identitāte kopā ar viņa izvēlēm, laika zīmogiem un balss svaru. Vari pārrēķināt visu aptauju tieši izklājlapā: aprēķini katra varianta kopsummu no atsevišķo variantu kolonnām lapā **Balsis** (svērtajās aptaujās reizinot katru izvēli ar `vote_weight`) un salīdzini savas kopsummas ar lapu **Varianti**.

### Anonīmas aptaujas (nesvērtās un svērtās)

Anonīmo aptauju eksportos nav iekļauti individuāli biļeteni. Anonīmās nesvērtajās aptaujās biļeteni tiek glabāti bez balsotāju identitātes, laika zīmogiem vai iesniegšanas secības. Anonīmās svērtajās aptaujās Loomio vispār neglabā individuālus svērtos biļetenus vai balsotāju skaitu pa variantiem — biļetena glabāšana kopā ar raksturīgu svaru (piemēram, `12.375`) vai balsotāju skaita apvienošana ar svērtajām kopsummām varētu atklāt, kā balsoja konkrēti balsotāji. Tā vietā katra balss iesniegšanas brīdī tiek tieši pieskaitīta izvēlēto variantu svērtajām kopsummām.

Tā vietā, lai pārrēķinātu individuālus biļetenus, saskaņo lapu **Varianti** ar aptaujas **nodoto kopsummu** — `vote_count_cast` nesvērtajās aptaujās vai `vote_weight_cast` svērtajās aptaujās (salīdzinot ar svērto kolonnu `score`):

- **Priekšlikums un vienas izvēles vairākizvēļu aptauja:** Variantu kopsummu un **Neviens no iepriekšējiem** (`vote_weight_none_of_the_above` svērtajās aptaujās, ja ieslēgts) summa ir vienāda ar nodoto kopsummu.
- **Vairāku izvēļu vairākizvēļu aptauja:** Katra varianta kopsumma ir ne lielāka par nodoto kopsummu, un visu variantu summa ir starp `choice_count_min × cast total` un `choice_count_max × cast total`.
- **Punktu sadale:** Visu variantu summa ir ne lielāka par `points_per_voter × cast total`.
- **Vērtēšanas aptauja:** Katra varianta kopējais punktu skaits ir starp `score_min × cast total` un `score_max × cast total` (un svērtajās aptaujās tā svērtais `average` ir starp `score_min` un `score_max`).
- **Sarindošana:** Ja katrs balsotājs sarindo vienādu variantu skaitu `n`, visu variantu summa ir vienāda ar `cast total × n × (n + 1) ÷ 2`.

Turpinot iepriekš minēto svērto piemēru, ja priekšlikumā `vote_weight_cast` ir `4`, tad svērtās balsis variantiem Piekrītu, Nepiekrītu un Atturos lapā **Varianti** summā veidos `4`.

### STV vēlēšanu aptaujas

[STV vēlēšanu](/en/user_manual/polls/stv) aptaujas vienmēr ir nesvērtas, un tās var neatkarīgi pārrēķināt no eksportētajiem biļeteniem:

1. Izvēlies **Eksportēt rezultātus** sadaļā **Skatīt balsis** vai aptaujas izvēlnē **...** un lejupielādē **BLT** eksportu. BLT failā kandidātu sarindojumi ir sagrupēti pēc vienāda modeļa ar biļetenu skaitu, bez balsotāju identitātes, biļetenu ID vai iesniegšanas secības.
2. Pārliecinies, ka biļetenu skaita summa BLT failā ir vienāda ar `vote_count_cast` lapā **Aptauja**.
3. Ielādē BLT failu neatkarīgā STV skaitīšanas rīkā, kas konfigurēts ar tām pašām vietām, skaitīšanas metodi (Skotijas STV vai Mīka STV) un kvotu (Drūpa vai Hēra), lai pārbaudītu ievēlētos kandidātus un balsu pārnesi pa kārtām.

<!-- translation-section: scope-of-audit -->

## Ko Loomio audits pierāda un ko nepierāda

Loomio audits ļauj administratoriem un dalībniekiem neatkarīgi pārbaudīt:

- kam bija tiesības balsot, kas viņus uzaicināja un vai kāds tika pievienots pēc sākuma;
- precīzus balss svarus, kas fiksēti katram balsotājam;
- ka izsniegto, nodoto un nenodoto balsotāju skaits un balss svari sakrīt;
- ka variantu kopsummas un kvoruma aprēķini sakrīt ar nodoto dalību; un
- STV vēlēšanās, ka neatkarīga eksportēto BLT sarindojumu pārskaitīšana dod tos pašus uzvarētājus.

Anonīmās aptaujās Loomio nodrošina lietotnes līmeņa nodalījumu starp balsotāju identitātēm un iesniegtajām izvēlēm. Tas nenodrošina kriptogrāfiskus pierādījumus (piemēram, pilnībā pārbaudāmas kvītis), kas pasargātu pret servera operatoru ar tiešu piekļuvi datubāzei, dublējumkopijām vai strādājošajam kodam. Organizācijām, kurām ar likumu noteiktas prasības pēc kriptogrāfiskas pārbaudes, ir nepieciešama balsošanas sistēma, kas izstrādāta tieši šim modelim.
