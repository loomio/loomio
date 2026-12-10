---
sections:
  introduction: 885a154beca10592
  example-scenario: 2c4be2012a2bcba4
generated:
  introduction: 2e1af74676cc8d26
  example-scenario: '09c4f8c16f5749f9'
title: Kvoorum
title_source: 18ed8b6c5ab90343
title_generated: a1af1f14c07eea54
source_revision: cdf628c1c79e57dfc0b4cf64686a47e456b454e9
source_file: docs/help/en/user_manual/polls/quorum/index.md
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-11'
---

<!-- translation-section: introduction -->

# Kvoorum

Kvoorum on minimaalne protsent hääleõiguslikest hääletajatest, kes peavad hääletuse läbiminekuks osalema. Kasuta seda siis, kui sinu otsustusprotsess nõuab minimaalset osalusmäära.

[Kaalutud hääletamise](/en/user_manual/polls/weighted_voting) puhul kasutab kvoorum häälte kaale. Näiteks Jamie hääle kaal on `2`, Samira kaal on `1` ja Alexi kaal on `1`. Kui hääletab ainult Jamie, on osalenud pool hääleõiguslikust häälte kaalust. Kui hääletab ka Samira, ulatub osalus 75 protsendini, mis täidab 60-protsendilise kvoorumi.

Hääletuse loomisel ava **Rohkem seadeid** ja sisesta nõutav protsent väljale **Kvoorum**. Jäta väli tühjaks, kui kvoorumit ei nõuta.

![Kvoorumi seade 60-protsendilise osaluskvoorumiga](./quorum-section.png)

Kvoorumi saad määrata ka [hääletuse mallis](/en/user_manual/polls/poll_templates/), nii et sellest mallist loodud hääletused kasutavad seda vaikimisi.

Kui hääletus sulgub kvoorumit saavutamata, näitab Loomio, et kvoorumit ei täidetud. Hääletust ei pikendata ega tühistata automaatselt – lõime administraator saab hääletuse uuesti avada (kui see on lubatud) või jagada järeldust, mis selgitab, mis saab edasi.

<!-- translation-section: example-scenario -->

## Näidisstsenaarium

Oatmilk Cooperative arutab kuuenädalast tagastatavate pudelite katset ja peab kinnitama katse eelarve.

Jamie valib **Alusta hääletust**, valib ettepaneku malli ning täidab pealkirja, üksikasjad, valikud, kestuse ja hääletajate seaded.

![Ettepaneku pealkiri, üksikasjad, valikud, kestus ja hääletajate seaded](proposal-options.png)

Jamie piirab hääletuse viie inimesega, kes vastutavad katse eelarve eest. Kuna ühistu nõuab oluliste otsuste puhul 60-protsendilist osalust, sisestab Jamie väljale **Kvoorum** väärtuse **60** ja alustab ettepanekut.

Enne kui keegi hääletab, näitab tulemuste paneel, et kvoorumit ei ole saavutatud.

![Ühtegi häält ei ole antud ja 60-protsendiline kvoorum ei ole veel saavutatud](pie-chart-0.png)

Jamie on nõus ja Samira on vastu. Graafik uueneb, kuid kaks viiest hääleõiguslikust hääletajast tähendab vaid 40-protsendilist osalust, seega ei ole kvoorumit veel saavutatud.

![Kaks viiest häälest on antud ja kvoorum ei ole veel saavutatud](pie-chart-40.png)

Seejärel on Alex nõus. Osalenud on kolm viiest hääleõiguslikust hääletajast, millega on 60-protsendiline kvoorum saavutatud. Nõude juures kuvatakse nüüd roheline linnuke. Jamie saab hääletuse varakult sulgeda või oodata ülejäänud hääletajaid.

![Kolm viiest häälest on antud ja 60-protsendiline kvoorum on saavutatud](pie-chart-60.png)
