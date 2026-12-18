---
sections:
  introduction: bfe672c0f61b33dd
  eligible-voters-and-votes-cast: 3da20b2702f969f3
  different-vote-share-requirements: 0707fe507dfba2b9
  detailed-example: 53178bd6f88ae9b1
generated:
  introduction: 3d3d82176a5309af
  eligible-voters-and-votes-cast: 3cb6b7e88be7e126
  different-vote-share-requirements: 3938a092993f9c1e
  detailed-example: 6600fcbe151d6fc8
title: Häälte osakaalu nõuded
title_source: a654891ca817844e
title_generated: e02f2971f81bc9a8
source_revision: d5292319e5aec268f9803c3573f75f68c894a0f5
source_file: docs/help/en/user_manual/polls/vote_share_requirements/index.md
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-18'
---

<!-- translation-section: introduction -->

# Häälte osakaalu nõuded

Määra valikule häälte osakaalu nõue, kui ettepaneku vastuvõtmiseks on vaja minimaalset toetusprotsenti või kui vastuseis peab jääma alla maksimaalse protsendi.

Võid ühendada häälte osakaalu nõuded [kvoorumiga](/en/user_manual/polls/quorum/), et nõuda nii piisavat osalemist kui ka kindlat häälte jaotust.

Ettepaneku vormis vali valiku kõrval olev muutmisikoon.

<!-- translation-section: eligible-voters-and-votes-cast -->

## Hääleõiguslikud hääletajad ja antud hääled

Protsent võib põhineda kas väärtusel **Antud hääled** või **Hääleõiguslikud hääletajad**.

**Hääleõiguslikud hääletajad** tähendab kõiki, kellel on õigus ettepanekus hääletada. **Antud hääled** tähendab ainult esitatud hääli.

Nõue, et 75 protsenti hääleõiguslikest hääletajatest peab olema nõus, täitub ainult siis, kui vähemalt 75 protsenti kõigist hääleõiguslikest hääletajatest valib selle valiku.

Nõue, et 60 protsenti antud häältest peab olema nõus, täitub siis, kui 60 protsenti esitatud häältest toetab seda valikut, sõltumata üldisest osalusest. Lisa kvoorum, kui sinu protsess nõuab ka minimaalset osalustaset.

[Kaalutud hääletamise](/en/user_manual/polls/weighted_voting) korral kasutavad mõlemad alused hääle kaalu. **Antud hääle kaal** võrdleb valiku kaalutud kogusummat kogu antud hääle kaaluga. **Hääleõiguslik hääle kaal** võrdleb seda kõigi hääleõiguslike hääletajate kaaluga, sealhulgas inimestega, kes ei ole hääletanud. Näiteks võib üks hääletaja, kellel on 70 hääle kaalu 100 hääleõiguslikust hääle kaalust, täita 60-protsendilise nõusoleku nõude, mis põhineb hääleõiguslikul hääle kaalul.

<!-- translation-section: different-vote-share-requirements -->

## Erinevad häälte osakaalu nõuded

Ettepanekul võib olla nõudeid rohkem kui ühele valikule. Näiteks:

- Nõusolek peab olema vähemalt 75 protsenti hääleõiguslikest hääletajatest.
- Erapooletuks jäämine ei tohi ületada 30 protsenti antud häältest.
- Blokeerimine ei tohi ületada 0 protsenti antud häältest.

Valiku seadmine väärtusele **Mitte rohkem kui 0%** on levinud muster. See tähendab, et ettepanekut ei saa vastu võtta, kui keegi selle valiku valib. Kasuta seda valikul **Blokeerin**, et üksainus blokeerimine peataks ettepaneku.

Kaalutud hääletamise korral ületab 0-protsendilise nõude ainult positiivse hääle kaaluga blokeerimine. Blokeerimine kaaluga `0` ei lisa tulemusele kaalu.

Nõudeid saad lisada ka [hääletuse mallile](/en/user_manual/polls/poll_templates/), nii et sellest mallist loodud uued ettepanekud kasutavad neid vaikimisi.

<!-- translation-section: detailed-example -->

## Üksikasjalik näide

All Hands Sailing Club hääletab põhikirja ettepaneku üle, millega määratakse 2026.–2027. aasta liikmemaksuks 165 $ tavaliikmele ja 75 $ üliõpilastele ning majanduslikes raskustes liikmetele. Viis komitee liiget on hääleõiguslikud.

Klubi põhikiri nõuab, et vähemalt 75 protsenti hääleõiguslikest hääletajatest oleks nõus. Ryan muudab ettepaneku valikut **Nõus**, lubab selle häälte osakaalu nõude ja määrab selleks **Vähemalt 75% hääleõiguslikest hääletajatest**.

![Valik Nõus, mis nõuab vähemalt 75 protsenti hääleõiguslikest hääletajatest ning näitab hääleõiguslike hääletajate ja antud häälte valijat](./agree-vote-option.png)

Ryan määrab ka 60-protsendilise kvoorumi. Ryan ja Jo hääletavad nõusoleku poolt. Kõik esitatud hääled toetavad ettepanekut, kuid need moodustavad ainult 40 protsenti hääleõiguslikest hääletajatest, seega ei ole kumbki nõue täidetud.

![Kaks viiest inimesest on hääletanud nõusoleku poolt ja kumbki nõue ei ole täidetud](./first-vote-breakdown.png)

Seejärel on Hannah ja Tessa nõus, samal ajal kui Liam on vastu. Kõik viis inimest on hääletanud, saavutades kvoorumi, ja neli viiest hääleõiguslikust hääletajast on nõus. 80-protsendiline nõusolek ületab 75-protsendilise häälte osakaalu nõude, nii et mõlema nõude juures kuvatakse roheline linnuke.

![Kõik viis inimest on hääletanud ja mõlemad nõuded on täidetud](./final-vote-breakdown.png)
