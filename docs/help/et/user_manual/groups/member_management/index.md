---
sections:
  introduction: 560d611ab45e50e2
  administering-your-group: e0c9239263131492
  managing-subgroups: 966bb5bd7e4ca6fb
  removing-members: 427303277a0ecb7f
  leaving-group: 69332aeda981c679
  set-title: eb9a52e3d6c21d43
  member-email-addresses: 0e800419a7bdacc6
generated:
  introduction: 5766ba6d440af69a
  administering-your-group: 0aec3778c637ba6a
  managing-subgroups: e305c54113b77e58
  removing-members: d79755584381d782
  leaving-group: 2ce032c5b1fad640
  set-title: 247eab5a16e4c19a
  member-email-addresses: 16b0e1946f7c60c3
title: Liikmete haldamine
title_source: 23ac3a7fe9ee72a2
title_generated: 63f5a16a3a94cb62
source_revision: 3bf04f599c3613a82b760ca15304d9e8c4c1506c
source_file: docs/help/en/user_manual/groups/member_management/index.md
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-17'
---

<!-- translation-section: introduction -->

# Liikmete haldamine

Grupi lehe vahekaardil **Liikmed** saad vaadata liikmete nimekirja, filtreerida ja otsida inimesi ning hallata liikmelisuse seadeid:

- **[Rollid ja õigused](/en/user_manual/groups/settings/permissions):** Määra inimese tegevuste menüüst rolliks **Administraator**, **Moderaator** või **Liige** ning võrdle, mida iga roll teha saab.
- **[Inimeste kutsumine](/en/user_manual/groups/inviting_people):** Kutsu uusi liikmeid e-posti või jagatava lingi kaudu, saada ootel kutsed uuesti ja vaata üle liitumistaotlused.
- **[Delegeeritud hääletajad](/en/user_manual/groups/delegated_voters):** Märgi liikmed delegaatideks, et neid saaks kutsuda hääletajate sihtrühmana.
- **[Kaalutud hääletamine](/en/user_manual/polls/weighted_voting):** Kasuta valikut **Muuda hääle kaale**, et määrata liikmetele vaikimisi hääle kaalud.
- **Tiitlid, e-posti aadressid ja eemaldamine:** Määra liikmete tiitleid, otsi e-posti aadressi järgi või eemalda inimesi grupist allpool kirjeldatud tegevuste abil.

![Liikme tegevuste menüü Oatmilk Cooperative'i liikmete lehel](member_management.png)

<!-- translation-section: administering-your-group -->

## Grupi haldamine

Loomio grupis on kolm rolli: **grupi administraator**, **moderaator** ja **liige**. Täieliku võrdluse selle kohta, mida iga roll teha saab, leiad lehelt [Rollid ja õigused](/en/user_manual/groups/settings/permissions).

Grupi administraatorid saavad lisada ja eemaldada liikmeid, hallata liikmete õigusi, muuta grupi privaatsusseadeid, hallata tellimusi, vaadata liikmete e-posti aadresse ja eksportida grupi andmeid. Moderaatorid saavad alustada lõimi ja hääletusi ning modereerida kõiki grupi lõimi ja kommentaare ilma grupi haldusõiguseta.

Grupi looja on vaikimisi grupi administraator. Soovitame määrata vähemalt kaks grupi administraatorit, et keegi saaks alati gruppi hallata. Grupis võib olla nii palju grupi administraatoreid ja moderaatoreid, kui vaja.

Kellegi rolli muutmiseks ava tema nime kõrval olev tegevuste menüü vahekaardil **Liikmed** ja vali **Liige**, **Moderaator** või **Administraator**.

![Tegevus Tee administraatoriks liikme menüüs](member_make_admin.png)

<!-- translation-section: managing-subgroups -->

## Alamgruppide haldamine

Põhigrupi administraatorid saavad liituda iga mittesalajase alamgrupiga ja seejärel teha end alamgrupi administraatoriks.

Vali alamgrupi lehel **Liitu grupiga**.

![Nupp Liitu grupiga suletud Oatmilk Cooperative'i alamgrupis](member_join_subgroup.png)

Kui oled alamgrupi liige, ava selle vahekaardil **Liikmed** oma nime kõrval olev tegevuste menüü ja vali **Administraator**.

>[!Note]
>See ei kehti [**Salajane** tüüpi alamgruppide](/en/user_manual/groups/subgroups#permissions) kohta.

<!-- translation-section: removing-members -->

## Liikmete eemaldamine

Grupi administraatorid saavad grupist eemaldada igaühe. Moderaatorid, kellel on õigus kutsuda liikmeid ja kinnitada liitumistaotlusi, saavad samuti eemaldada tavaliikmeid ja tühistada ootel kutseid, kuid ainult grupi administraatorid saavad eemaldada grupi administraatoreid või moderaatoreid.

Kellegi eemaldamiseks ava tema nime kõrval olev tegevuste menüü ja vali **Eemalda grupist**.

![Tegevus Eemalda grupist liikme menüüs](member_remove.png)

Grupist eemaldamisel:

- Inimene kaotab ligipääsu grupile ja selle alamgruppidele ning ei saa enam grupi teavitusi.
- Tema olemasolevad kommentaarid ja hääled jäävad alles.
- Privaatsed hääletused kaovad tema töölaualt ja hääletuste loendist. Avalikud hääletused jäävad loetavaks, kuid ta ei saa hääletada, kui teda tagasi ei kutsuta. Lahkumine ajal, mil hääletus on suletud, ei säilita hääletamisõigust, kui hääletus uuesti avatakse.

Saad eemaldatud liikmed hiljem uuesti lisada. Uuesti liitumine taastab nende ligipääsu ja olemasolevad hääled aktiivsetes hääletustes.

<!-- translation-section: leaving-group -->

## Grupist lahkumine

Grupist lahkumiseks ava grupi lehel **Seaded** ja vali **Lahku grupist**.

Lahkumisel on grupi ja alamgruppide ligipääsule sama mõju nagu grupi administraatori poolt eemaldamisel.

![Tegevus Lahku grupist Oatmilk Cooperative seadete lehel](member_leave_group.png)

<!-- translation-section: set-title -->

## Määra tiitel

Liikme tiitel näitab tema rolli grupis või organisatsiooni, mida ta esindab. Sina või grupi administraator saate sinu tiitli määrata või seda muuta, valides vahekaardil **Liikmed** sinu nime kõrval olevast tegevuste menüüst **Määra tiitel**.

![Tegevus Määra tiitel liikme menüüs](member_set_title.png)

Sul võivad erinevates alamgruppides olla erinevad tiitlid.

<!-- translation-section: member-email-addresses -->

## Liikmete e-posti aadressid

Ainult grupi administraatorid näevad liikmete e-posti aadresse.

Kõigi grupi ja selle alamgruppide liikmete e-posti aadresside ülevaatamiseks [ekspordi grupi andmed](/en/user_manual/groups/data_export) CSV-failina ja ava see Microsoft Excelis või Google Sheetsis.

Saad ka vahekaardil **Liikmed** otsida liikmeid e-posti aadressi järgi, et leida ja hallata konkreetset inimest.
