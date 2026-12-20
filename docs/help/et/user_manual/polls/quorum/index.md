---
sections:
  introduction: 0dc1d52da1b95d96
  example-scenario: a9523607967e6165
generated:
  introduction: 054d1bf53be23065
  example-scenario: c7a55dfe68b01479
title: Kvoorum
title_source: 18ed8b6c5ab90343
title_generated: a1af1f14c07eea54
source_revision: 1a05b2922c155f10c3a3c2750afd7a24649fbb1a
source_file: docs/help/en/user_manual/polls/quorum/index.md
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-21'
---

<!-- translation-section: introduction -->

# Kvoorum

Kvoorum on minimaalne protsent hääleõiguslikest hääletajatest, kes peavad hääletuse läbiminekuks osalema. Kasuta seda siis, kui sinu otsustusprotsess nõuab minimaalset osalusmäära.

[Kaalutud hääletamise](/en/user_manual/polls/weighted_voting) puhul kasutab kvoorum häälte kaale. Näiteks Mateo hääle kaal on `2`, Ryani kaal on `1` ja Jo kaal on `1`. Kui hääletab ainult Mateo, on osalenud pool hääleõiguslikust häälte kaalust. Kui hääletab ka Ryan, ulatub osalus 75 protsendini, mis täidab 60-protsendilise kvoorumi.

Hääletuse loomisel vali jaotises **Kvoorum** **Vähemalt** või **Rohkem kui** ning sisesta nõutav protsent. Kasuta valikut **Vähemalt**, kui täpse protsendi saavutamine täidab kvoorumi (näiteks 60 protsenti või rohkem), või **Rohkem kui**, kui osalus peab olema protsendist rangelt suurem (näiteks rohkem kui 50 protsenti range enamuse jaoks). Jäta protsent tühjaks, kui kvoorumit ei nõuta.

![Kvoorumi seade 60-protsendilise osaluskvoorumiga](./quorum-section.png)

Kvoorumi saad määrata ka [hääletuse mallis](/en/user_manual/polls/poll_templates/), nii et sellest mallist loodud hääletused kasutavad seda vaikimisi.

Kui hääletus sulgub kvoorumit saavutamata, näitab Loomio, et kvoorumit ei täidetud. Hääletust ei pikendata ega tühistata automaatselt – lõime administraator saab hääletuse uuesti avada (kui see on lubatud) või jagada järeldust, mis selgitab, mis saab edasi.

<!-- translation-section: example-scenario -->

## Näidisstsenaarium

All Hands Sailing Club hääletab 2800 dollari eraldamise üle klubi regatireservist piirkondlike rannikumeistrivõistluste jaoks.

Mateo valib **Alusta hääletust**, valib ettepaneku malli, täidab pealkirja, üksikasjad ja valikud, sisestab jaotises **Kvoorum** väärtuse **60** koos valikuga **Vähemalt**, kutsub jaotises **Halda hääletajaid** osalema viis komitee liiget, kes vastutavad regati rahastamise eest, ning määrab hääletusajad jaotises **Avamine ja sulgemine**.

Mateo ja Ryan on nõus. Graafik uueneb, kuid kaks viiest hääleõiguslikust hääletajast tähendab vaid 40-protsendilist osalust, seega ei ole kvoorumit veel saavutatud.

![Kaks viiest häälest on antud ja kvoorum ei ole veel saavutatud](pie-chart-40.png)

Seejärel on Jo nõus. Osalenud on kolm viiest hääleõiguslikust hääletajast, millega on 60-protsendiline kvoorum saavutatud. Nõude juures kuvatakse nüüd roheline linnuke. Mateo saab hääletuse varakult sulgeda või oodata ülejäänud hääletajaid.

![Kolm viiest häälest on antud ja 60-protsendiline kvoorum on saavutatud](pie-chart-60.png)
