---
sections:
  introduction: a942059340e917db
  group-admin: c00d20577c6c3feb
  moderator: 901bf6ff8725a46a
  member: f238a89b656efd8a
  comparing-roles: 7cec607ff17b2022
  group-permissions: 97aca667443b670b
  changing-roles: 2c61f2fc9dbadbd3
generated:
  introduction: 5f98a79cd75fc021
  group-admin: 6e4d6ccec777b43b
  moderator: 1fde4d87e17d655f
  member: 166361697a854475
  comparing-roles: 9555006946ec79d4
  group-permissions: 013f321f01d7ea73
  changing-roles: 0b8919e9964f05fe
title: Rollid ja õigused
title_source: 17060310ffb1e91b
title_generated: 803de3d0c994c051
source_revision: 3bf04f599c3613a82b760ca15304d9e8c4c1506c
source_file: docs/help/en/user_manual/groups/settings/permissions.md
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-17'
---

<!-- translation-section: introduction -->

# Rollid ja õigused

Gruppides on kolm liikmerolli: **grupi administraator**, **moderaator** ja **liige**. Rollid ja õigused töötavad koos, et saaksid jagada arutelude juhtimise ja modereerimise ülesandeid ilma kõigile täielikku halduskontrolli andmata.

<!-- translation-section: group-admin -->

## Grupi administraator

Grupi administraatoritel on täielik kontroll grupi üle, sealhulgas selle profiili, privaatsuse, õiguste, tellimuste, liikmerollide, administraatorite või moderaatorite eemaldamise, liikmete nimekirja e-posti aadresside, hääle kaalude, vestlusrobotite, andmete eksportimise ja kustutamise üle. Grupi administraatorid saavad teha ka kõiki toiminguid, mis on kättesaadavad moderaatoritele ja liikmetele.

Soovitame määrata vähemalt kaks grupi administraatorit, et keegi saaks gruppi alati hallata.

<!-- translation-section: moderator -->

## Moderaator

Moderaatorid toetavad igapäevaseid arutelusid ja otsuste tegemist kogu grupis. Moderaatoril on **lõime administraatori** õigused igas grupi lõimes ja hääletuses ning ta saab alati alustada lõimi, alustada hääletusi, saata teadaandeid, kutsuda külalisi, luua silte ja luua malle – isegi siis, kui need õigused on tavaliikmetele välja lülitatud.

Moderaatorid ei saa muuta grupi seadeid ega õigusi, muuta teiste inimeste rolle, eemaldada grupi administraatoreid ega teisi moderaatoreid, vaadata liikmete nimekirjas e-posti aadresse, määrata grupi hääle kaalusid, hallata arveldust ega gruppi eksportida või kustutada. Enamik sisu eemaldamise toiminguid lõimedes ja hääletustes peidab üksused, mitte ei kustuta neid jäädavalt, hoides modereerimise madala riskiga.

Vaikimisi saavad ainult grupi administraatorid kutsuda uusi liikmeid, kinnitada liitumistaotlusi ja eemaldada liikmeid. Grupi administraatorid saavad allpool toodud õiguste seadetes lubada moderaatoritel (või kõigil liikmetel) hallata kutseid ja liitumistaotlusi; kui moderaatoritel on see õigus, saavad nad ka eemaldada tavaliikmeid ja tühistada ootel kutseid.

Kui soovid, et keegi haldaks ainult ühte arutelu või hääletust, mitte kogu gruppi, määra ta grupi moderaatori asemel selle lõime **lõime administraatoriks**.

<!-- translation-section: member -->

## Liige

Liikmed osalevad aruteludes, kommentaarides ja hääletustes. Seda, mida liikmed saavad luua või hallata – näiteks lõimede alustamist, hääletuste alustamist, arutelude muutmist või teadaannete saatmist –, juhivad allpool toodud õiguste seaded.

<!-- translation-section: comparing-roles -->

## Rollide võrdlus

| Võimalus | Grupi administraator | Moderaator | Liige |
| --- | --- | --- | --- |
| Hallata grupi seadeid, privaatsust, õigusi, rolle, arveldust, vestlusroboteid, hääle kaalusid või eksportida ja kustutada gruppi | Alati | Ei | Ei |
| Eemaldada grupi administraatoreid või moderaatoreid | Alati | Ei | Ei |
| Eemaldada tavaliikmeid ja tühistada ootel kutseid | Alati | Kui on lubatud liikmeid kutsuda | Ainult oma kutsed |
| Kutsuda liikmeid ja kinnitada liitumistaotlusi | Alati | Seadistatav allpool | Seadistatav allpool |
| Modereerida mis tahes lõime, kommentaari või hääletust grupis (lõime administraator kõikjal) | Alati | Alati | Ainult oma lõimed |
| Alustada lõimi ja hääletusi, saata teadaandeid, lisada külalisi, luua silte ja malle | Alati | Alati | Seadistatav allpool |
| Lugeda, kommenteerida ja hääletada grupi lõimedes ja hääletustes | Jah | Jah | Jah |

<!-- translation-section: group-permissions -->

## Grupi õigused

Ava grupi lehel **Seaded** ja vali **Õigused**, et määrata, kes saab liikmeid kutsuda, mida tavaliikmed saavad teha ning (mittesalajaste gruppide puhul) kas mitteliikmed saavad arutelusid alustada.

![Grupi õiguste seaded](group_group_settings_permissions.png)

Kasuta seadet **Kes saab liikmeid kutsuda ja taotlusi kinnitada**, et valida, kas kutseid ja liitumistaotlusi haldavad **Kõik liikmed**, **Moderaatorid ja grupi administraatorid** või **Ainult grupi administraatorid**. Kui moderaatoritel on lubatud liikmeid kutsuda, saavad nad ka eemaldada tavaliikmeid ja tühistada ootel kutseid (ainult grupi administraatorid saavad eemaldada grupi administraatoreid või moderaatoreid).

Muud õigused määravad, kas tavaliikmed saavad:

- Kutsuda külalisi
- Saata teadaandeid
- Luua alamgruppe
- Alustada ja hallata arutelusid
- Luua ja hallata silte
- Muuta või kustutada kommentaare, kui seade seda lubab
- Alustada ettepanekuid ja hääletusi
- Luua arutelu- ja hääletusmalle

Mittesalajaste gruppide puhul saavad grupi administraatorid lubada ka mitteliikmetel arutelusid alustada. Mitteliige, kes alustab arutelu, saab selles lõimes külaliseks, kuid temast ei saa grupi liiget ega saa ta ligipääsu teistele privaatsetele aruteludele.

Seade **Administraatorid saavad muuta liikmete kommentaare** lubab grupi administraatoritel muuta liikmete kirjutatud sisu. Lülita see sisse ainult siis, kui sinu grupp on kokku leppinud, et grupi administraatorid võivad liikmete kommentaare muuta.

<!-- translation-section: changing-roles -->

## Liikme rolli muutmine

Kellegi rolli muutmiseks ava grupi lehel vahekaart **Liikmed**, ava tema nime kõrval olev toimingute menüü ja vali jaotises **Roll** suvand **Administraator**, **Moderaator** või **Liige**.

Grupi administraatorid ja moderaatorid saavad avada ka oma toimingute menüü, et astuda madalamale rollile. Mittesalajases alamgrupis saab alamgrupiga liitunud põhigrupi administraator avada oma toimingute menüü ja valida **Administraator**, et saada alamgrupi administraatoriks.
