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
  introduction: 85bcf8268b227342
  when-to-use-stv: 285e04454d3e72c1
  creating-an-stv-election: a48e7a346240358f
  number-of-seats: fb422306a13dd119
  counting-method: 1dda63a6a1d24921
  quota-type: cb2f2b11322c2ae0
  how-voting-works: 9d829c50e8f5bad2
  how-counting-works: 847d41dd01572b9d
  understanding-results: a40b1cf548e68e6c
  method-and-quota: b91e00cf6e436934
  elected-candidates: f9adabcdc035d1f5
  round-by-round-details: b567f21f0a4e1564
  share-an-outcome: 053c56bf6580e0ec
  exporting-ballots: 9473ec840b7c57d4
title: STV rinkimai
title_source: cd3e1a4cdc2456a6
title_generated: 121cc043e3151fbb
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-11'
source_revision: cdf628c1c79e57dfc0b4cf64686a47e456b454e9
source_file: docs/help/en/user_manual/polls/stv/index.md
---

<!-- translation-section: introduction -->

# STV rinkimai

**Vieno perkeliamo balso (STV)** sistema yra reitinguojamas balsavimo būdas, skirtas išrinkti vieną ar daugiau laimėtojų iš kandidatų sąrašo. Rinkimuose su keliais laimėtojais jis užtikrina proporcinį atstovavimą, todėl išrinkti kandidatai atspindi balsuotojų požiūrių įvairovę. Esant vienam laimėtojui, jis veikia kaip momentinio pakartotinio balsavimo sistema.

<!-- translation-section: when-to-use-stv -->

## Kada naudoti STV

Naudok STV rinkimus, kai reikia:

- Išrinkti **komitetą, valdybą arba delegatų sąrašą** iš pasiūlytų kandidatų
- Užtikrinti **proporcinį atstovavimą**, kad mažumos galėtų laimėti vietas proporcingai savo palaikymui
- Išrinkti **vieną laimėtoją** momentinio pakartotinio balsavimo būdu, kai balsai už mažiausiai surinkusią parinktį perkeliami į balsuotojų atsarginius pasirinkimus, kol viena parinktis pasiekia daugumą

>[!NOTE]
>STV **nėra** tas pats kaip Loomio [Reitingavimo apklausa](/en/user_manual/polls/rank). Reitingavimas susumuoja taškus už visus pasirinkimus, kad sudarytų bendrą pirmumo tvarką. STV naudoja pašalinimo turus ir balsų perkėlimą bei tinka tiek vieno, tiek kelių laimėtojų rinkimams.

<!-- translation-section: creating-an-stv-election -->

## STV rinkimų kūrimas

Kurdamas apklausą kaip apklausos tipą pasirink **STV rinkimai**, tada pridėk kandidatus kaip apklausos parinktis. Apklausą gali pritaikyti nustatydamas **vietų skaičių**, **skaičiavimo metodą** ir **kvotos tipą**.

Šiame pavyzdyje „Oatmilk Cooperative“ renka tris žmones daugkartinės pakuotės bandymui prižiūrėti. Formoje paaiškinamas vaidmuo, išvardijami penki kandidatai ir naudojamas Škotijos STV su Droop kvota.

![](form.png)

<!-- translation-section: number-of-seats -->

### Vietų skaičius

Kiek laimėtojų turi būti išrinkta. Turi būti bent 1 ir mažiau nei kandidatų skaičius. Nustatyk 1 vieno laimėtojo momentinio pakartotinio balsavimo rinkimams.

<!-- translation-section: counting-method -->

### Skaičiavimo metodas

Yra du balsų skaičiavimo metodai:

Škotijos STV
  : Rekomenduojama. Svertinis įtraukusis Gregory metodas (WIGM), nuo 2007 m. naudojamas Škotijos vietos rinkimuose. Aiškios, paprastos taisyklės. Geriausiai tinka daugumai organizacijų.
  
Meek STV
  : Tikslesnis metodas, kurį gali suskaičiuoti tik kompiuteris. Kai kandidatas išrenkamas, Meek metodas toliau perkelia kiekvieno balso dalį, kurios jam nereikia, į vėlesnius balsuotojo pasirinkimus, įskaitant balsus, kurie jį pasiekia vėliau skaičiuojant. Kai kandidatas pašalinamas, balsai perskaičiuojami taip, tarsi tas kandidatas niekada nebūtų kandidatavęs. Prarandama mažiau balsų nei naudojant Škotijos STV, tačiau skaičiavimo negalima patikrinti rankiniu būdu.

<!-- translation-section: quota-type -->

### Kvotos tipas

Kvota yra mažiausias balsų skaičius, kurio kandidatui reikia vietai laimėti. Ji gali būti:

Droop
  : Rekomenduojama. Standartinė STV rinkimų kvota, naudojama Airijoje, Australijoje ir Škotijoje. Tai mažiausia kvota, kurią gali pasiekti ne daugiau kandidatų, nei yra vietų. Balsuotojų grupė, pirmiausia reitinguojanti savo kandidatus, laimi bent tiek vietų, kiek kvotų turi. Ji apskaičiuojama taip:
\\[ floor(\frac{votes}{(seats + 1)}) + 1 \\]

Hare
  : Didesnė kvota. Daug balsų turinčios grupės jų panaudoja daugiau kiekvienai laimėtai vietai, todėl mažesnės grupės turi daugiau galimybių laimėti paskutines vietas. Ji apskaičiuojama taip:
    \\[ \frac{votes}{seats}\\]

Abiejose formulėse *votes* yra biuletenių, kuriuose sureitinguotas bent vienas kandidatas, skaičius.

Meek STV apskaičiuoja kvotą neapvalindamas, kaip votes ÷ (seats + 1) Droop atveju. Jis perskaičiuoja kvotą kiekviename ture pagal kandidatų dar turimus balsus, o kandidatas turi ją viršyti, kad būtų išrinktas.
  
  >[!TIP]
  > Droop visada duos mažesnį balsų skaičių nei Hare. Esant 100 balsų ir keturioms vietoms, Droop kvota yra 21, o Hare kvota – 25. Esant 100 balsų ir vienai vietai, Droop kvota yra 51 (dauguma, daugiau nei 50 %), o Hare kvota – 100, todėl Droop yra tinkamas pasirinkimas vieno laimėtojo rinkimams.

<!-- translation-section: how-voting-works -->

## Kaip veikia balsavimas

Šiame pavyzdyje „Oatmilk Cooperative“ renka tris žmones daugkartinės pakuotės bandymui prižiūrėti. Balsuotojai nuvelka kandidatus virš linijos ir sureitinguoja juos pirmumo tvarka:

![](stv-vote-in-progress.png)

- **1 vieta** = labiausiai pageidaujamas kandidatas
- **2 vieta** = antrasis pasirinkimas
- Toliau reitinguok tiek kandidatų, kiek nori

Balsuotojai privalo sureitinguoti bent vieną kandidatą, bet nebūtina reitinguoti visų. Kandidatų, kuriuos balsuotojas gali sureitinguoti, skaičiaus neriboja vietų skaičius: net vieno laimėtojo rinkimuose balsuotojai gali sureitinguoti atsarginius pasirinkimus iki visų kandidatų. Nesureitinguoti kandidatai negaus jokio to balsuotojo palaikymo.

STV apklausose nėra integruotos parinkties „Susilaikau“. Nariai, norintys susilaikyti, gali tiesiog nebalsuoti. Venk pridėti „Susilaikau“ kaip kandidato parinktį, nebent reikia fiksuoti susilaikymus biuletenyje, nes Loomio ją skaičiuoja kaip bet kurį kitą kandidatą: ją reitinguojantys biuleteniai įskaičiuojami į kvotą, o jei pakankamai balsuotojų ją sureitinguoja pirmą, ji gali pralenkti ar įveikti kitas parinktis.

<!-- translation-section: how-counting-works -->

## Kaip veikia skaičiavimas
Skaičiavimas atliekamas taip:

1. Apskaičiuojama **kvota** (mažiausias balsų skaičius, reikalingas vietai laimėti).
2. Suskaičiuojami kiekvieno kandidato **pirmieji pasirinkimai**.
3. Kiekvienas kandidatas, pasiekęs kvotą, yra **išrenkamas**. Jo balsų perteklius (viršijantis kvotą) **perkeliamas** į tolesnius balsuotojų pasirinkimus trupmenine verte, pradedant nuo didžiausio pertekliaus. Balsai perkeliami tik dar skaičiavime dalyvaujantiems kandidatams.
4. Jei nebelieka pertekliaus, kurį būtų galima perkelti, **pašalinamas mažiausiai balsų turintis kandidatas**. Jo balsai perkeliami į tolesnius balsuotojų pasirinkimus visa verte.
5. Kai likusių kandidatų skaičius susilygina su likusių vietų skaičiumi, jie visi išrenkami, net jei nepasiekė kvotos.
6. Priešingu atveju skaičiavimas kartojamas nuo 3 žingsnio, kol užpildomos visos vietos.

Trupmeninė vertė paskirsto tik tuos balsus, kurių laimėtojui nereikia. Pavyzdžiui, jei kvota yra 26, o kandidatas turi 40 balsų, jo perteklius yra 14. Kiekvienas iš 40 jo biuletenių pereina prie kito pasirinkimo, turėdamas 14 ÷ 40 = 0,35 balso vertę.

Škotijos STV metode kiekvieno perkelto balso vertė suapvalinama žemyn iki penkių skaitmenų po kablelio, kaip Škotijos savivaldybių rinkimuose.

Jei du ar daugiau kandidatų turi mažiausiai balsų, pašalinamas tas, kuris turėjo mažiau balsų artimiausiame ankstesniame ture.

>[!TIP]
>Biuletenis skaičiuojamas tik tol, kol jame yra sureitinguotas dar skaičiavime dalyvaujantis kandidatas. Kai tokių nebelieka, biuletenis tampa „išsemtas“ ir nebeskaičiuojamas.

<!-- translation-section: understanding-results -->

## Rezultatų supratimas

Uždarius apklausą, rezultatai pateikiami keliose skiltyse. Šiuose rinkimuose Samira Patel, Alex Morgan ir Morgan Price užima tris komiteto vietas:

![](stv-results-summary.png)

<!-- translation-section: method-and-quota -->

### Metodas ir kvota

Viršuje matysi skaičiavimo metodą (Škotijos STV arba Meek STV) ir kvotos tipą (Droop arba Hare) kartu su kvota – balsų skaičiumi, kurio kandidatui reikėjo vietai laimėti.

<!-- translation-section: elected-candidates -->

### Išrinkti kandidatai

Laimėtojų suvestinės lentelė su penkiais stulpeliais:

| Stulpelis | Reikšmė |
|--------|---------|
| **Kandidatas** | Išrinkto kandidato vardas ir pavardė |
| **Išrinkimo turas** | Kuriame skaičiavimo ture pasiekė kvotą ir laimėjo vietą. 1 turas reiškia, kad laimėjo vien iš pirmųjų pasirinkimų; vėlesni turai reiškia, kad prireikė perkeltų balsų iš pašalintų ar perteklių turėjusių kandidatų. |
| **Pirmieji pasirinkimai** | Kiek balsuotojų šį kandidatą pasirinko pirmuoju. Tai rodo tiesioginį kandidato palaikymą prieš bet kokį balsų perkėlimą. |
| **Galutinis balsų skaičius** | Kandidato balsų skaičius išrinkimo momentu. Dėl balsų perkėlimo jis dažnai būna didesnis nei pirmųjų pasirinkimų skaičius. |
| **Perteklius** | Kiek kandidato galutinis balsų skaičius viršijo kvotą (galutinis balsų skaičius minus kvota). Didesnis perteklius reiškia stipresnį palaikymą nei reikėjo laimėti. Škotijos STV metode šis perteklius perskirstomas tolesniems balsuotojų pasirinkimams. |

Kartais ankstesni turai negali išspręsti lygiųjų. Jei lygiosios nekeičia to, kas išrenkamas, skaičiavimas tęsiamas. Jei keičia, skaičiavimas tame ture sustoja. Kandidatai, kurie laimi nepriklausomai nuo to, kaip išsprendžiamos lygiosios, rodomi kaip išrinkti. Kandidatai, kurie gali laimėti arba pralaimėti priklausomai nuo lygiųjų, rodomi atskiroje lentelėje. Loomio rodo juos kaip surinkusius po lygiai, užuot parinkęs vieną atsitiktinai.

<!-- translation-section: round-by-round-details -->

### Išsami informacija pagal turus

Išskleisk **Išsami informacija pagal turus**, kad pamatytum balsų perkėlimus ir pašalinimus. Kiekviena eilutė yra kandidatas, o kiekvienas stulpelis – skaičiavimo turas. Kiekvienas skaičius yra balsai, kuriuos kandidatas turėjo to turo pradžioje:

![](stv-results.png)

Žalia spalva rodo, kada kandidatas buvo išrinktas, raudona – kada buvo pašalintas, o oranžinė – kada surinko po lygiai.

<!-- translation-section: share-an-outcome -->

## Pasidalyk išvada

Kai rinkimai bus uždaryti, pasidalyk išvada. Įvardyk išrinktus žmones ir nurodyk, kada prasideda jų pareigos. Daugiau apie tai, kaip veikia išvados, skaityk skyriuje [Pasidalyk išvada](/en/user_manual/polls/intro_to_decisions#5-share-an-outcome).

![Išvada, kurioje įvardyti išrinkti komiteto nariai](outcome.png)

<!-- translation-section: exporting-ballots -->

## Biuletenių eksportavimas

Uždarius rinkimus, rezultatus galintys matyti žmonės gali eksportuoti biuletenius BLT formatu nepriklausomam perskaičiavimui arba auditui. Eksportuotame faile yra kandidatų reitingavimai, o vienodi reitingavimai sujungiami į vieną eilutę su biuletenių skaičiumi. Anoniminiuose rinkimuose jame nėra balsuotojų tapatybių, biuletenių identifikatorių, pateikimo laiko ar pateikimo tvarkos.
