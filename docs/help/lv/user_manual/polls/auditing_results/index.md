---
sections:
  introduction: 05ae0f035d460a8e
  before-voting-opens: f56fb30c73868f11
  who-can-audit: c52a5739e25323a3
  named-polls: 1c031f4364750ee4
  anonymous-unweighted-polls: d645049b156b2894
  anonymous-weighted-polls: b1c780398a60ccaf
  stv-elections: 346cdb2c4af823b4
  scope-of-audit: 0fbf2477c62a6e0e
  auditing-tools: a19d0b541fb1e397
generated:
  introduction: 49a048fce11feb15
  before-voting-opens: 600bbb9b5de9fe21
  who-can-audit: c5895c241cc3f9ae
  named-polls: f4872af4f2a4945b
  anonymous-unweighted-polls: b5dac8b1c1201b69
  anonymous-weighted-polls: 5cdd1069ac1563bc
  stv-elections: e275a06eb40f1381
  scope-of-audit: 1c6c10e913437217
  auditing-tools: 4d9f0cf9448ab0b1
title: Aptaujas rezultātu audits
title_source: e2e498696f185576
title_generated: 360cf911840cea3b
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-26'
source_revision: d3547696230b4d7f4ecefb4154ac0b1b979c96d6
source_file: docs/help/en/user_manual/polls/auditing_results/index.md
---

<!-- translation-section: introduction -->

# Aptaujas rezultātu audits

<!-- seo-description: Kā pārbaudīt balsstiesīgos balsotājus, fiksētos balss svarus, dalības kopsummas un rezultātus atklātās, anonīmās, svērtajās un STV aptaujās Loomio. -->

Loomio nodrošina dalībniekiem un administratoriem iebūvētus rīkus, lai pārbaudītu, kam bija tiesības balsot, pārliecinātos, ka izsniegto, nodoto un nenodoto balsu kopsummas sakrīt, un pārbaudītu publicētos rezultātus.

Tas, cik dziļi var veikt auditu, ir atkarīgs no tā, vai aptauja ir atklāta vai [anonīma](/en/user_manual/polls/anonymous_voting), vai ir ieslēgta [svērtā balsošana](/en/user_manual/polls/weighted_voting) un vai aptauja ir [STV vēlēšanas](/en/user_manual/polls/stv).

<!-- translation-section: auditing-tools -->

## Audita rīki

Lielākā daļa auditu izmanto divas vietas Loomio — lapu **Balsis** un aptaujas izklājlapu eksportus — kopā ar diviem papildu eksportiem pārbaudei pirms balsošanas un STV vēlēšanām:

- **Lapa "Balsis" (`View votes`):** Parāda izsniegto, nodoto un nenodoto balsu kopsummas (tostarp balss svaru kopsummas svērtajās aptaujās), uzskaita katru balsstiesīgo balsotāju kopā ar to, kurš viņu uzaicināja un kad viņš pievienojās, atzīmē ikvienu, kurš pievienots pēc balsošanas sākuma (**Pievienots pēc sākuma**), un ļauj meklēt vai filtrēt pēc **Balsojis** un **Nav balsojis**.
- **Izklājlapu eksporti (`XLSX` un `CSV`):** Pieejami sadaļā **Skatīt balsis** vai aptaujas izvēlnē pēc balsošanas slēgšanas (vai kamēr atklātās aptaujās rezultāti ir redzami). Katrā failā ir trīs sadaļas vai lapas: **Aptauja** (iestatījumi, atvēršanas un slēgšanas laiki, kvorums un izsniegto, nodoto un nenodoto balsu kopsummas), **Varianti** (aprēķinātie rezultāti) un **Balsis** (atklātās aptaujās) vai **Balsotāji** (slēgtās anonīmās aptaujās), lai vari pārbaudīt summas tieši programmā Excel vai Google Sheets.
- **Balsotāju saraksta eksports pirms balsošanas (`XLSX` un `CSV`):** Pieejams aptaujas administratoriem sadaļā **Pārvaldīt balsotājus** pirms aptaujas slēgšanas, lai balsu skaitītājs vai otrs administrators varētu pārskatīt balsstiesīgos balsotājus un iestatītos balss svarus pirms balsošanas sākuma. Tajā nekad nav iekļauta informācija par to, vai kāds ir balsojis, nedz arī kādi rezultāti.
- **BLT biļetenu eksports (tikai STV vēlēšanām):** Pieejams sadaļā **Skatīt balsis** vai aptaujas izvēlnē pēc STV vēlēšanu slēgšanas. Uzskaita sagrupētus kandidātu vērtējumus bez balsotāju identitātes, lai ikviens varētu pārrēķināt vēlēšanas neatkarīgā STV skaitīšanas rīkā.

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
2. Atver **Pārvaldīt balsotājus**, lai pārbaudītu balsstiesīgos balsotājus un pielāgotu individuālos balss svarus.
3. Izvēlies **Eksportēt balsotāju sarakstu (XLSX)** vai **Eksportēt balsotāju sarakstu (CSV)**, lai saglabātu balsstiesīgo balsotāju un viņu iestatīto svaru kopiju pirms balsošanas sākuma.
4. Lūdz balsu skaitītājam vai otram administratoram pārskatīt eksportēto sarakstu un apstiprināt kopējo izsniegto balss svaru.
5. Atver balsošanu, kad saraksts ir saskaņots.

Anonīmās aptaujās anonimitāte, svērtā balsošana, balsotāju noņemšana un esošie balss svari tiek neatgriezeniski fiksēti brīdī, kad balsošana tiek atvērta. Administratori joprojām var pievienot balsotājus balsošanas laikā un jebkurā brīdī pirms slēgšanas eksportēt pašreizējo balsotāju sarakstu; pirms slēgšanas eksportētajā balsotāju sarakstā nekad nav iekļauta informācija par to, vai kāds ir balsojis, nedz arī kādi rezultāti.

<!-- translation-section: named-polls -->

## Atklātu aptauju audits

Atklātās aptaujās tiek saglabāta katra balsotāja identitāte kopā ar viņa izvēlēm, laika zīmogiem un balss svaru.

1. Kad aptauja ir slēgta, lejupielādē **XLSX** (vai **CSV**) eksportu.
2. Lapā **Balsis** pārliecinies, ka katra rinda atbilst balsstiesīgam balsotājam, un pārbaudi viņa `vote_weight` (svērtajās aptaujās).
3. Saskaiti rindas ar laika zīmogu `cast_at` un pārliecinies, ka kopskaits atbilst `vote_count_cast` lapā **Aptauja**. Svērtajās aptaujās saskaiti `vote_weight` nodotajām un nenodotajām rindām un pārliecinies, ka tās atbilst `vote_weight_cast` un `vote_weight_uncast`.
4. Pārrēķini katra varianta kopsummu tieši no variantu kolonnām lapā **Balsis** (svērtajās aptaujās reizinot katru izvēli ar `vote_weight`) un salīdzini ar lapu **Varianti**.

<!-- translation-section: anonymous-unweighted-polls -->

## Anonīmu nesvērtu aptauju audits

Anonīmās nesvērtās aptaujās tiek saglabāti atdalīti biļeteni bez balsotāju identitātēm, laika zīmogiem vai iesniegšanas secības. Eksportos ir iekļauts dalības saraksts un apkopotās variantu kopsummas bez individuāliem biļeteniem.

1. Kad aptauja ir slēgta, lejupielādē **XLSX** (vai **CSV**) eksportu.
2. Lapā **Balsotāji** pārbaudi balsstiesīgo kopumu un visus balsotājus ar atzīmi `added_after_open`.
3. Kad ir sasniegts dalības slieksnis, saskaiti `vote_cast = TRUE` un `vote_cast = FALSE` rindas un pārbaudi, vai tās atbilst `vote_count_cast`, `vote_count_uncast` un `vote_count_eligible` lapā **Aptauja**.
4. Lapā **Varianti** salīdzini variantu kopsummas ar `vote_count_cast`:
   - **Priekšlikums** un **vienas izvēles aptauja:** Variantu balsu skaita summa plus **Neviens no iepriekšējiem** (ja ieslēgts) ir vienāda ar `vote_count_cast`.
   - **Vairāku izvēļu aptauja:** Katra varianta balsu skaits ir ne lielāks par `vote_count_cast`, un kopējais izvēļu skaits atrodas robežās starp aptaujas minimālo un maksimālo izvēļu skaitu, kas reizināts ar `vote_count_cast`.
   - **Punktu sadale:** Kopējais punktu skaits visos variantos ir ne lielāks par `points_per_voter × vote_count_cast`.
   - **Vērtēšanas aptauja:** Katra varianta kopējais rezultāts atrodas starp `score_min × vote_count_cast` un `score_max × vote_count_cast`.
   - **Sarindošana:** Ja katrs balsotājs sarindo vienādu variantu skaitu `n`, kopējais punktu skaits visos variantos ir vienāds ar `vote_count_cast × n × (n + 1) ÷ 2`.

<!-- translation-section: anonymous-weighted-polls -->

## Anonīmu svērtu aptauju audits

Anonīmās svērtās aptaujās Loomio nekad nesaglabā individuālus svērtos biļetenus vai balsotāju skaitu pa variantiem. Biļetena saglabāšana kopā ar atšķirīgu svaru (piemēram, `12.375`) vai balsotāju skaita pa variantiem apvienošana ar svērtajām kopsummām varētu atklāt, kā balsoja konkrēti balsotāji. Tā vietā katra balss iesniegšanas brīdī tiek tieši pieskaitīta izvēlēto variantu svērtajām kopsummām.

1. Salīdzini pirms atvēršanas saglabāto balsotāju sarakstu (ja tas tika eksportēts pirms balsošanas sākuma) ar lapu **Balsotāji** slēgtās aptaujas **XLSX** vai **CSV** eksportā, lai pārliecinātos, ka esošie svari nav mainījušies, un identificētu vēlāk pievienotos balsotājus (`added_after_open = TRUE`).
2. Lapā **Balsotāji** pārbaudi gan balsotāju skaitu, gan svaru summas:
   - Saskaiti `vote_cast = TRUE` un `vote_cast = FALSE` rindas un salīdzini ar `vote_count_cast` un `vote_count_uncast` lapā **Aptauja**.
   - Saskaiti `vote_weight` rindām, kur `vote_cast = TRUE`, un pārliecinies, ka summa ir vienāda ar `vote_weight_cast`.
   - Saskaiti `vote_weight` rindām, kur `vote_cast = FALSE`, un pārliecinies, ka summa ir vienāda ar `vote_weight_uncast`.
   - Pārliecinies, ka `vote_weight_cast + vote_weight_uncast = vote_weight_eligible`.
3. Lapā **Varianti** salīdzini svērto `score` kolonnu ar `vote_weight_cast`:
   - **Priekšlikums** un **vienas izvēles aptauja:** Variantu svērto rezultātu summa plus `vote_weight_none_of_the_above` (ja ieslēgts) ir vienāda ar `vote_weight_cast`.
   - **Vairāku izvēļu aptauja:** Katra varianta svērtais rezultāts ir ne lielāks par `vote_weight_cast`, un variantu svērto rezultātu summa atrodas robežās `[choice_count_min, choice_count_max] × vote_weight_cast`.
   - **Punktu sadale:** Variantu svērto rezultātu summa ir ne lielāka par `points_per_voter × vote_weight_cast`.
   - **Vērtēšanas aptauja:** Katra varianta svērtais `average` atrodas starp `score_min` un `score_max`, un tā svērtais `score` atrodas starp `score_min × vote_weight_cast` un `score_max × vote_weight_cast`.
   - **Sarindošana:** Ja katrs balsotājs sarindo vienādu variantu skaitu `n`, variantu svērto rezultātu summa ir vienāda ar `vote_weight_cast × n × (n + 1) ÷ 2`.

Piemēram, ja priekšlikumā balso trīs balsotāji ar svariem `2`, `1` un `1` (un viens balsotājs ar svaru `2` nebalso), lapā **Balsotāji** nodotais svars summējas uz `4`, bet nenodotais uz `2` (`6` balsstiesīgais svars), un lapā **Varianti** svērtās balsis par Piekrītu, Nepiekrītu un Atturos summējas uz `4`.

<!-- translation-section: stv-elections -->

## STV vēlēšanu aptauju audits

[STV vēlēšanu](/en/user_manual/polls/stv) aptaujas vienmēr ir nesvērtas, un tās var auditēt divos soļos: pārbaudīt balsotāju sarakstu un pēc tam neatkarīgi pārskaitīt biļetenus.

1. Lejupielādē **XLSX** (vai **CSV**) eksportu un pārbaudi lapu **Balsotāji** (vai lapu **Balsis** atklātās vēlēšanās), lai apstiprinātu balsstiesības un pārbaudītu `vote_count_cast + vote_count_uncast = vote_count_eligible`.
2. Lejupielādē **BLT** eksportu no **Skatīt balsis** vai aptaujas izvēlnes. BLT failā ir uzskaitīti kandidātu sarindojumi, kas sagrupēti pēc vienādām kombinācijām ar biļetenu skaitu, bez balsotāju identitātēm, biļetenu ID vai iesniegšanas secības.
3. Pārliecinies, ka biļetenu skaita summa BLT failā ir vienāda ar `vote_count_cast` lapā **Aptauja**.
4. Ielādē BLT failu neatkarīgā STV skaitīšanas rīkā, kas konfigurēts ar tādu pašu vietu skaitu, skaitīšanas metodi (Scottish STV vai Meek STV) un kvotu (Droop vai Hare), lai pārbaudītu ievēlētos kandidātus un balsu pārnešanu pa kārtām.

<!-- translation-section: scope-of-audit -->

## Ko Loomio audits pierāda un ko nepierāda

Loomio audits ļauj administratoriem un dalībniekiem neatkarīgi pārbaudīt:

- kam bija tiesības balsot, kas viņus uzaicināja un vai kāds tika pievienots pēc sākuma;
- precīzus balss svarus, kas fiksēti katram balsotājam;
- ka izsniegto, nodoto un nenodoto balsotāju skaits un balss svari sakrīt;
- ka variantu kopsummas un kvoruma aprēķini sakrīt ar nodoto dalību; un
- STV vēlēšanās, ka neatkarīga eksportēto BLT sarindojumu pārskaitīšana dod tos pašus uzvarētājus.

Anonīmās aptaujās Loomio nodrošina lietotnes līmeņa nodalījumu starp balsotāju identitātēm un iesniegtajām izvēlēm. Tas nenodrošina kriptogrāfiskus pierādījumus (piemēram, pilnībā pārbaudāmas kvītis), kas pasargātu pret servera operatoru ar tiešu piekļuvi datubāzei, dublējumkopijām vai strādājošajam kodam. Organizācijām, kurām ar likumu noteiktas prasības pēc kriptogrāfiskas pārbaudes, ir nepieciešama balsošanas sistēma, kas izstrādāta tieši šim modelim.
