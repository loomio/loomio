---
sections:
  introduction: 566ce8dda668a638
  set-members-vote-weights: 8bd2b5e12c62cc9a
  use-weighted-voting-in-a-poll: 3ef6a6c6f756931c
  results: f42cf4ba1a8fe022
generated:
  introduction: 2f86728a42519ef4
  set-members-vote-weights: 16f9d4eb8ce76ba1
  use-weighted-voting-in-a-poll: 7d4258bc06370033
  results: 6c4754e132480853
title: Kaalutud hääletamine
title_source: 0b971991dfcacbab
title_generated: 63e691652570e686
source_revision: 5afc0e1e6af2d772c11f3fd94efc0a183d7c61af
source_file: docs/help/en/user_manual/polls/weighted_voting/index.md
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-30'
---

<!-- translation-section: introduction -->

# Kaalutud hääletamine

Kaalutud hääletamine laseb mõnel häälel lugeda rohkem kui teistel, määrates igale hääletajale hääle kaalu. Näiteks:

- Korteriühistu annab igale korteriomandile ühe hääle. Liikmel, kes esindab kolme omandit, on hääle kaal `3`.
- Tööühistu annab hääleõiguse pärast kindlat liikmelisuse perioodi. Uuemad liikmed saavad hääle kaaluks `0`, et nad saaksid arutelus osaleda ja hääletamist proovida ilma tulemust mõjutamata.
- Ettevõte annab osanikele hääli vastavalt nende osalusele. Isikul, kellele kuulub 12,5% osakutest, on hääle kaal `12.5`.

<!-- translation-section: set-members-vote-weights -->

## Liikmete hääle kaalude määramine

Grupi administraator saab avada grupi vahekaardi **Liikmed**, valida **Tegevused** ja seejärel **Muuda hääle kaale**. Sisesta kaalud (`0` või suurem, kuni kolm kümnendkohta) iga liikme kõrvale ja vali **Salvesta hääle kaalud**. Saad otsida kedagi nime või e-posti aadressi järgi või valida **Määra kõigi hääle kaalud**, et määrata kõigile grupi liikmetele vaikimisi hääle kaal.

![Grupi liikmete hääle kaalud](member-weights.png)

Liikme hääle kaal kopeeritakse igasse hääletusse siis, kui ta lisatakse. Selle hilisem muutmine ei mõjuta olemasolevaid hääletusi.

<!-- translation-section: use-weighted-voting-in-a-poll -->

## Kaalutud hääletamise kasutamine hääletuses

Vali hääletuse vormis **Kasuta kaalutud hääletamist**. Nimelistes hääletustes saad kaalutud hääletamise sisse või välja lülitada ka pärast hääletamise avamist (anonüümsetes hääletustes lukustub see hääletamise avamisel). Selle väljalülitamine lähtestab iga hääle kaalu hääletuses väärtusele `1` ja kõik selle hääletuse kohandatud kaalud lähevad kaduma.

Kui su grupp kasutab kaalutud hääletamist korduva protsessi jaoks, luba **Kasuta kaalutud hääletamist** [hääletuse mallis](/en/user_manual/polls/poll_templates). Sellest mallist alustatud hääletused kasutavad vaikimisi kaalutud hääletamist.

![Seade Kasuta kaalutud hääletamist hääletuses](poll-setting.png)

Kaalutud hääletamine töötab järgmiste hääletusetüüpidega: [Ettepanek](/en/user_manual/polls/proposals), [Valikvastustega hääletus](/en/user_manual/polls/choose), [Punktide jagamine](/en/user_manual/polls/allocate), [Hindamishääletus](/en/user_manual/polls/score) ja [Järjestamine](/en/user_manual/polls/rank).

Saad kombineerida kaalutud hääletamist [anonüümse hääletamisega](/en/user_manual/polls/anonymous_voting) samades hääletusetüüpides. Kui mõlemad seaded on lubatud, seadista hääletus järgmiselt:

1. Esimeses sammus (**Üksikasjad**) luba nii **Hääled on anonüümsed** kui ka **Kasuta kaalutud hääletamist**.
2. Teises sammus (**Hääletajad**) vali, kes hääletavad.
3. Kolmandas sammus (**Avamine ja sulgemine**) vali **Salvesta mustandina (ava hiljem)**, kui sul on vaja kohandada individuaalseid hääle kaale lisaks grupi vaikeseadetele.
4. Ava mustandhääletuses **Halda hääletajaid**, et kohandada individuaalseid kaale, eemaldada hääletajaid või eksportida hääletajate nimekiri enne hääletamise algust ülevaatamiseks, ning vali seejärel **Ava hääletamine**.

Kui hääletamine avaneb, lukustuvad hääle kaalud jäädavalt ja iga hääl lisatakse otse kaalutud kogusummadesse, mitte ei salvestata üksiku hääletussedelina. Tulemused näitavad ainult kaalutud kogusummasid ilma valikupõhiste hääletajate arvudeta.

Saad endiselt lisada hääletajaid vaates **Halda hääletajaid**, kui anonüümne kaalutud hääletus on avatud. Iga pärast avamist lisatud hääletaja saab oma praeguse grupi hääle kaalu (või `1`, kui ta ei ole grupi liige) ning seda kaalu ei saa hääletuses hiljem muuta. Kui keegi liitub grupiga pärast hääletamise avamist ja vajab kohandatud kaalu, määra tema kaal grupi lehel **Liikmed** enne tema hääletusse lisamist ning jäta valik **Anna hääl ka neile, kes liituvad selle grupiga hiljem** märkimata, et teda ei lisataks automaatselt kaaluga `1`.

Vali **Halda hääletajaid** ja seejärel kellegi nime kõrval olev kaal, et muuta ühe hääletaja kaalu, või vali **Määra kõigi hääle kaalud**, et muuta kõigi kaalu. Saad kopeerida iga liikme kaalu grupist või anda kõigile sama väärtuse. Hääletajad, kes ei ole grupi liikmed, saavad kaaluks `1`. Anonüümsetes kaalutud hääletustes saab hääle kaale muuta ainult enne hääletamise avamist.

![Hääletajad hääletuses individuaalsete hääle kaaludega](poll-voter-weights.png)

<!-- translation-section: results -->

## Tulemused

Nimeliste hääletuste puhul näitavad tulemused tavalisi ja kaalutud kogusummasid kõrvuti:

- Ettepaneku ja valikvastustega hääletused näitavad veerge **Hääled** ja **Kaalutud hääled**.
- Punktide jagamise, hindamishääletuse ja järjestamise hääletused näitavad veerge **Punktid** ja **Kaalutud punktid**.

Anonüümsete kaalutud hääletuste puhul näitavad tulemused ainult kaalutud kogusummasid ja protsente, nii et valikupõhiseid hääletajate arve ei saa üksikute hääletajate tuvastamiseks kaalutud kogusummadega kombineerida. Punktide jagamise ja järjestamise hääletused jätavad välja ka valikupõhised keskmised; hindamishääletused säilitavad kaalutud keskmised.

Diagramm kuvab kaalutud tulemust. Vali mõni veerupäis, et kuvada diagrammil hoopis see veerg. Nimelistes hääletustes näevad kõik, kes näevad hääli, ka iga hääletaja kaalu. Suletud anonüümsetes kaalutud hääletustes näevad iga hääletaja lukustatud kaalu kõik grupi liikmed, hääletuse hääletajad ja hääletuse administraatorid, kui osalenud on piisavalt erinevaid hääletajaid, et igaüks saaks kogusummasid kontrollida; allpool seda lävendit näeb iga hääletaja ainult oma kaalu. Vaata jaotist [Hääletuse tulemuste auditeerimine](/en/user_manual/polls/auditing_results), et näha, kuidas kontrollida välja antud, antud ja kasutamata hääle kaale.

Ettepaneku ja valikvastustega hääletustes näitab **Ei ole hääletanud** ülejäänud hääletajate arvu veerus **Hääled** ja ülejäänud kaalu veerus **Kaalutud hääled**. Need veerud ja **% hääleõiguslikust hääle kaalust** hõlmavad diagrammil ka inimesi, kes ei ole hääletanud. **% antud hääle kaalust** jätab rea **Ei ole hääletanud** tühjaks ja jätab selle diagrammilt välja.

Hääle kaalud kehtivad ka [kvoorumi](/en/user_manual/polls/quorum) ja [häälte osakaalu nõuete](/en/user_manual/polls/vote_share_requirements) puhul.

Allolevas näites hääletab Mateo **Nõus** kaaluga `2`. Kolm inimest hääletavad **Vastu** kaaludega `1`, `0` ja `0`. Kaks inimest kaaludega `2` ja `1` ei ole hääletanud.

Valikul Nõus on üks neljast antud häälest, kuid kaks kolmandikku antud hääle kaalust. Osalenud on pool hääleõiguslikust hääle kaalust, seega ei ole 60-protsendiline kvoorum täidetud.

![Ettepaneku tulemus häälte ja kaalutud häältega](weighted-proposal-result.png)
