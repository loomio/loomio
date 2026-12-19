---
sections:
  introduction: 9b0d2d0cf0c8f5c8
  group-admin: a688a5dd6895966c
  moderator: 36f6712ddfc5efa9
  member: 173368788bd3c9b5
  comparing-roles: 3a01dbceb05dc358
  group-permissions: 5eacb8eb702f10d8
  changing-roles: a1fff77354081569
generated:
  introduction: 5b1d5d85569829c6
  group-admin: 577d81226e3d5559
  moderator: 4f06b95129d3513d
  member: ad0df88ab5d3796e
  comparing-roles: 05c19622d602e396
  group-permissions: 1a07160c577dcdf2
  changing-roles: 3a1eeff3c16b681f
title: Rollid ja õigused
title_source: 17060310ffb1e91b
title_generated: 803de3d0c994c051
source_revision: d93e440de695331315771f8508cf917397c142e9
source_file: docs/help/en/user_manual/groups/settings/permissions.md
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-19'
---

<!-- translation-section: introduction -->

# Rollid ja õigused

Gruppides on kolm rolli: **administraator**, **moderaator** ja **liige**.

<!-- translation-section: group-admin -->

## Administraator

Administraatoritel on täielik kontroll grupi üle: seaded, privaatsus, õigused, rollid, tellimused, liikmete nimekirja e-posti aadressid, hääle kaalud, vestlusrobotid, andmete eksportimine ja kustutamine.

Soovitame määrata vähemalt kaks administraatorit, et keegi saaks gruppi alati hallata.

<!-- translation-section: moderator -->

## Moderaator

Moderaatorid saavad alati alustada lõimi ja hääletusi, saata teadaandeid, kutsuda külalisi, luua silte ja malle ning muuta, teisaldada, kinnitada, sulgeda või eemaldada mis tahes lõime, kommentaari või hääletust grupis – isegi siis, kui need õigused on liikmetele välja lülitatud.

Moderaatorid ei saa muuta grupi seadeid, vaadata liikmete e-posti aadresse, määrata hääle kaalusid, hallata arveldust, gruppi eksportida või kustutada ega määrata teisi inimesi administraatoriks või moderaatoriks.

Allpool jaotises **Õigused** saavad administraatorid lubada moderaatoritel ka inimesi kutsuda, liitumistaotlusi üle vaadata ja liikmeid eemaldada. Ainult administraatorid saavad eemaldada administraatoreid või teisi moderaatoreid.

<!-- translation-section: member -->

## Liige

Liikmed loevad, kommenteerivad ja hääletavad grupi lõimedes ja hääletustes. Kasuta allpool toodud õiguste seadeid, et määrata, mida liikmed saavad luua või hallata.

<!-- translation-section: comparing-roles -->

## Rollide võrdlus

| Võimalus | Administraator | Moderaator | Liige |
| --- | --- | --- | --- |
| Muuta grupi seadeid, rolle, arveldust, hääle kaalusid, vestlusroboteid või eksportida ja kustutada gruppi | Alati | Ei | Ei |
| Eemaldada administraatoreid või moderaatoreid | Alati | Ei | Ei |
| Eemaldada liikmeid ja tühistada ootel kutseid | Alati | Kui on lubatud liikmeid kutsuda | Ainult oma kutsed |
| Kutsuda liikmeid ja kinnitada liitumistaotlusi | Alati | Seadistatav allpool | Seadistatav allpool |
| Muuta, teisaldada, kinnitada, sulgeda või eemaldada mis tahes lõime, kommentaari või hääletust | Alati | Alati | Ainult oma lõimed |
| Alustada lõimi ja hääletusi, saata teadaandeid, kutsuda külalisi, luua silte ja malle | Alati | Alati | Seadistatav allpool |
| Lugeda, kommenteerida ja hääletada grupi lõimedes ja hääletustes | Jah | Jah | Jah |

<!-- translation-section: group-permissions -->

## Grupi õigused

Ava grupi lehel **Seaded** ja vali **Õigused**, et määrata, kes saab liikmeid kutsuda, mida liikmed saavad teha ning (mittesalajaste gruppide puhul) kas mitteliikmed saavad arutelusid alustada.

![Grupi õiguste seaded](group_group_settings_permissions.png)

Kasuta seadet **Kes saab liikmeid kutsuda ja taotlusi kinnitada**, et valida, kas kutseid ja liitumistaotlusi haldavad **Kõik liikmed**, **Moderaatorid ja grupi administraatorid** või **Ainult grupi administraatorid**. Kui moderaatoritel on lubatud liikmeid kutsuda, saavad nad ka eemaldada liikmeid ja tühistada ootel kutseid (ainult administraatorid saavad eemaldada administraatoreid või moderaatoreid).

Muud õigused määravad, kas liikmed saavad:

- Kutsuda külalisi
- Teavitada kõiki grupis lõimest või gruppi `@mentioning` abil mainides (hääletuse autorid saavad alati kutsuda ja teavitada hääletajaid enda alustatud hääletustes)
- Luua alamgruppe
- Alustada ja hallata arutelusid
- Luua ja hallata silte
- Muuta või kustutada kommentaare, kui seade seda lubab
- Alustada ettepanekuid ja hääletusi
- Luua arutelu- ja hääletusmalle

Mittesalajaste gruppide puhul saavad administraatorid lubada ka mitteliikmetel arutelusid alustada. Mitteliige, kes alustab arutelu, saab selles lõimes külaliseks, kuid temast ei saa grupi liiget ega saa ta ligipääsu teistele privaatsetele aruteludele.

Seade **Administraatorid saavad muuta liikmete kommentaare** lubab administraatoritel muuta liikmete kirjutatud sisu. Lülita see sisse ainult siis, kui sinu grupp on kokku leppinud, et administraatorid võivad liikmete kommentaare muuta.

<!-- translation-section: changing-roles -->

## Liikme rolli muutmine

Kellegi rolli muutmiseks ava grupi lehel vahekaart **Liikmed**, vali üks või mitu liiget nende avataridel klõpsates ja vali **Roll → Administraator**, **Moderaator** või **Liige**. Grupis peab olema vähemalt üks administraator.

Administraatorid ja moderaatorid saavad valida ka oma avatari ja avada menüü **Roll**, et astuda madalamale rollile. Mittesalajases alamgrupis saab alamgrupiga liitunud põhigrupi administraator valida oma avatari ja valida **Roll → Administraator**, et saada alamgrupi administraatoriks.
