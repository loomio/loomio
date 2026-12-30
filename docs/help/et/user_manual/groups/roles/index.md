---
sections:
  introduction: b6d629c0efab9558
  group-admin: 0b970a093d95bb70
  moderator: a09bae09a70e439a
  member: 174ae139773e17fb
  thread-admin: 42e588cfeaf9772b
  guest: b8651460ac9a5dc3
  comparing-roles: 39d7af57bcb956a7
  changing-roles: 312b5c692e5bf121
generated:
  introduction: d3a4ea8874ba7847
  group-admin: 87e03cc8e593a5fd
  moderator: 43b551ff81e04873
  member: 73f47bef0546603b
  thread-admin: 42ccf0c7d0d754ca
  guest: f95ee21d5904d09b
  comparing-roles: 6b5cbe52a2a4df61
  changing-roles: 5cd81b70aed619b2
title: Rollid
title_source: c25337055464f8d3
title_generated: a62ca214fb68a31f
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-30'
source_revision: 5afc0e1e6af2d772c11f3fd94efc0a183d7c61af
source_file: docs/help/en/user_manual/groups/roles/index.md
---

<!-- translation-section: introduction -->

# Grupi rollid

Gruppidel on kolm liikmerolli: **grupi administraator**, **moderaator** ja **liige**. Üksikutes aruteludes ja hääletustes võivad osaleda ka **lõime administraatorid** (kes haldavad ühte lõime) ja **külalised** (mitteliikmed, kes on kutsutud kindlasse lõime või hääletusse). Rollid võimaldavad jagada modereerimis- ja haldusülesandeid ilma kõigile grupi üle täielikku administratiivset kontrolli andmata.

Kasuta koos rollidega [grupi õigusi](/en/user_manual/groups/settings/permissions), et määrata, mida tavalised liikmed saavad teha ja kas moderaatorid saavad liikmesust hallata.

<!-- translation-section: group-admin -->

## Grupi administraator

Grupi administraatoritel on täielik kontroll grupi üle: profiil, privaatsus, õigused, funktsioonid, tellimused, rollid, liikmete eemaldamine, liikmete kataloogi e-posti aadressid, hääle kaalud, volitatud hääletajad, alamgrupid, vestlusintegratsioonid, andmete eksport ja grupi kustutamine. Ülemgrupi administraatorid haldavad ka organisatsiooni kategooriasilte.

Grupi administraatoritel on ka kõik moderaatori ja lõime administraatori õigused grupi igas lõimes ja hääletuses. Soovitame määrata vähemalt kaks grupi administraatorit, et keegi saaks alati gruppi hallata.

<!-- translation-section: moderator -->

## Moderaator

Moderaatorid tegelevad igapäevase modereerimise ja haldamisega kogu grupis. Neil on **lõime administraatori** õigused grupi igas lõimes ja hääletuses ning nad saavad alati alustada arutelusid ja hääletusi, teavitada kõiki grupi liikmeid, kutsuda külalisi (kui grupi pakett toetab külalisi), luua silte üksuste sildistamisel ning luua, muuta, peita või kustutada kohandatud arutelu- ja hääletusmalle – isegi siis, kui need õigused on liikmete jaoks välja lülitatud.

Moderaatorid ei saa muuta grupi seadeid, privaatsust, õigusi, rolle, tellimusi, volitatud hääletajaid, hääle kaalusid ega vestlusintegratsioone; vaadata liikmete e-posti aadresse; saata uuesti ootel kutseid; gruppi eksportida ega kustutada; muuta mallide järjekorda ega peita sisseehitatud vaikehääletusmalle; ega nimetada ümber, muuta värvi, ühendada ega kustutada kategooriasilte. Moderaatorid ei saa ka luua alamgruppe, kui säte [Liikmed saavad luua alamgruppe](/en/user_manual/groups/settings/permissions#members-can-create-subgroups) pole lubatud, ning ülemgrupi moderaatoritel pole alamgruppides laiendatud õigusi.

Moderaatorid saavad lukustamata lõimes mis tahes kommentaari kõrvaldada, taastada või jäädavalt kustutada. Teise inimese kommentaari saavad nad muuta ainult siis, kui säte [Administraatorid saavad muuta liikmete kommentaare](/en/user_manual/groups/settings/permissions#admins-can-edit-members-comments) on lubatud.

Sätte [Kes saab kutsuda liikmeid ja kinnitada taotlusi](/en/user_manual/groups/settings/permissions#who-can-invite-members-and-approve-requests) all saavad grupi administraatorid lubada moderaatoritel ka inimesi kutsuda, liitumistaotlusi üle vaadata, tavalisi liikmeid eemaldada ja ootel kutseid tühistada. Ainult grupi administraatorid saavad eemaldada grupi administraatoreid või teisi moderaatoreid.

<!-- translation-section: member -->

## Liige

Liikmed loevad, kommenteerivad ja hääletavad grupi lõimedes ja hääletustes. Kasuta [grupi õigusi](/en/user_manual/groups/settings/permissions), et määrata, mida liikmed saavad luua või hallata, näiteks arutelude alustamine, hääletuste alustamine, kõigi grupi liikmete teavitamine, külaliste kutsumine või siltide ja mallide loomine.

<!-- translation-section: thread-admin -->

## Lõime administraator

**Lõime administraator** haldab ühte arutelu või hääletust ilma grupiülest rolli omamata. Lõime alustamine teeb sind selle lõime administraatoriks ning grupi administraatorid, moderaatorid või olemasolevad lõime administraatorid saavad lõime liikmete loendist teisi osalejaid lõime administraatoriks ülendada.

Lõime administraatorid saavad muuta lõime seadeid, seda lõime kinnitada, teisaldada, lukustada, avada või kustutada, teisaldada üksusi enda hallatavate lõimede vahel, eemaldada külalisi, hallata lõimes olevaid hääletusi ning selles kommentaare kõrvaldada, taastada või jäädavalt kustutada (ja muuta teiste inimeste kommentaare, kui säte [Administraatorid saavad muuta liikmete kommentaare](/en/user_manual/groups/settings/permissions#admins-can-edit-members-comments) on lubatud).

Kui soovid, et keegi haldaks ainult kindlat arutelu või hääletust, mitte kogu gruppi, määra ta moderaatori asemel selle lõime administraatoriks.

<!-- translation-section: guest -->

## Külaline

**Külaline** on inimene väljastpoolt gruppi, kes on kutsutud kindlasse arutellu või hääletusse – või kes alustab arutelu, kui säte [Mitteliikmed saavad alustada arutelusid](/en/user_manual/groups/settings/permissions#non-members-can-start-discussions) on lubatud. Külaliste kutsumine grupi lõime või hääletusse nõuab külaliste juurdepääsu toetavat paketti ja sõltub sättest [Liikmed saavad kutsuda külalisi](/en/user_manual/groups/settings/permissions#members-can-invite-guests).

Külalised saavad lugeda lõime (sealhulgas varasemaid kommentaare), postitada kommentaare ja vastuseid ning hääletada hääletustes, kuhu nad on kutsutud (sealhulgas avatud hääletustes, mis annavad hääleõiguse uutele lõime liikmetele). Nende võimalus oma kommentaare muuta või jäädavalt kustutada järgib grupi kommentaariõigusi.

Külalised ei saa grupi liikmeteks, ei näe teisi privaatseid lõimi ega grupi liikmete kataloogi ning ei saa inimesi kutsuda, kogu gruppi teavitada, silte luua ega hääletusi alustada (kui neid pole määratud selle lõime administraatoriks). Grupi administraatorid, moderaatorid ja lõime administraatorid saavad külalise lõimest igal ajal eemaldada. Vaata [Inimeste kutsumine arutellu](/en/user_manual/discussions/inviting_people#what-guests-can-do).

<!-- translation-section: comparing-roles -->

## Rollide võrdlus

| Võimalus | Grupi administraator | Moderaator | Liige | Külaline |
| --- | --- | --- | --- | --- |
| Muuta grupi seadeid, rolle, arveldust, hääle kaalusid, volitatud hääletajaid, vestlusintegratsioone või eksportida ja kustutada gruppi | Alati | Ei | Ei | Ei |
| Nimetada ümber, muuta värvi, ühendada või kustutada kategooriasilte | Ülemgrupi administraator | Ei | Ei | Ei |
| Luua alamgruppe | Alati | Seadistatav [grupi õigustes](/en/user_manual/groups/settings/permissions#members-can-create-subgroups) | Seadistatav [grupi õigustes](/en/user_manual/groups/settings/permissions#members-can-create-subgroups) | Ei |
| Eemaldada grupi administraatoreid või moderaatoreid | Alati | Ei | Ei | Ei |
| Eemaldada tavalisi liikmeid ja tühistada ootel kutseid | Alati | Kui on lubatud liikmeid kutsuda | Ainult enda ootel kutsed | Ei |
| Kutsuda liikmeid ja vaadata üle liitumistaotlusi | Alati | Seadistatav [grupi õigustes](/en/user_manual/groups/settings/permissions#who-can-invite-members-and-approve-requests) | Seadistatav [grupi õigustes](/en/user_manual/groups/settings/permissions#who-can-invite-members-and-approve-requests) | Ei |
| Kinnitada, teisaldada, lukustada või kustutada lõimi, hallata hääletusi ning kõrvaldada või kustutada kommentaare | Alati | Alati | Ainult lõime administraatorid (sh enda alustatud lõimed) | Ainult lõime administraatorid |
| Muuta teise inimese kommentaare | Kui säte [Administraatorid saavad muuta liikmete kommentaare](/en/user_manual/groups/settings/permissions#admins-can-edit-members-comments) on sees | Kui säte [Administraatorid saavad muuta liikmete kommentaare](/en/user_manual/groups/settings/permissions#admins-can-edit-members-comments) on sees | Ainult lõime administraatorid, kui säte on sees | Ainult lõime administraatorid, kui säte on sees |
| Alustada lõimi ja hääletusi, teavitada kõiki grupi liikmeid, kutsuda külalisi, luua silte ja kohandatud malle | Alati | Alati | Seadistatav [grupi õigustes](/en/user_manual/groups/settings/permissions) | Ei (v.a hääletused, kui on lõime administraator) |
| Lugeda, kommenteerida ja hääletada | Kõik grupi lõimed ja hääletused | Kõik grupi lõimed ja hääletused | Kõik grupi lõimed ja hääletused | Ainult kutsutud lõimed ja hääletused |

<!-- translation-section: changing-roles -->

## Liikme rolli muutmine

Kellegi rolli muutmiseks ava grupi lehel vahekaart **Liikmed**, vali **Tegevused** (või klõpsa liikmete avataridel), vali üks või mitu liiget ja vali **Roll → Administraator**, **Moderaator** või **Liige**. Grupis peab alles jääma vähemalt üks grupi administraator.

Grupi administraatorid ja moderaatorid saavad valida ka iseenda ja avada menüü **Roll**, et astuda madalamale rollile. Mittesalajases alamgrupis saab alamgrupiga liitunud ülemgrupi administraator valida iseenda ja valida **Roll → Administraator**, et saada alamgrupi administraatoriks.
