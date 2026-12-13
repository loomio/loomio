---
sections:
  introduction: bc7d2de9abc2ea86
  administering-your-group: 7ae1b105c20977fc
  managing-subgroups: 2e4bdee3283e8ef8
  removing-members: d70807bdd968d594
  leaving-group: 69332aeda981c679
  set-title: eb9a52e3d6c21d43
  member-email-addresses: 0e800419a7bdacc6
generated:
  introduction: 56969595a53796d1
  administering-your-group: fe52cc25cc717c72
  managing-subgroups: ee5565725c7221ae
  removing-members: d45f0cc8b54a22ee
  leaving-group: 2ce032c5b1fad640
  set-title: 247eab5a16e4c19a
  member-email-addresses: 16b0e1946f7c60c3
title: Liikmete haldamine
title_source: 23ac3a7fe9ee72a2
title_generated: 63f5a16a3a94cb62
source_revision: cdf628c1c79e57dfc0b4cf64686a47e456b454e9
source_file: docs/help/en/user_manual/groups/member_management/index.md
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-11'
---

<!-- translation-section: introduction -->

# Liikmete haldamine

Grupi administraatorid haldavad liikmeid grupi lehe vahekaardil **Liikmed**. Ava liikme nime kõrval olev tegevuste menüü, et määrata tema tiitel, teha temast grupi administraator, määrata ta delegaadiks või eemaldada ta grupist.

![Liikme tegevuste menüü Oatmilk Cooperative liikmete lehel](member_management.png)

<!-- translation-section: administering-your-group -->

## Grupi haldamine

Loomio grupis on kaks rolli: **liige** ja **grupi administraator**.

Grupi administraatorid saavad lisada ja eemaldada liikmeid, hallata liikmete õigusi, muuta grupi privaatsusseadeid, hallata tellimusi, vaadata liikmete e-posti aadresse ja eksportida grupi andmeid.

Grupi looja on vaikimisi grupi administraator. Soovitame määrata vähemalt kaks grupi administraatorit, et keegi saaks alati gruppi hallata. Grupis võib olla nii palju grupi administraatoreid, kui vaja.

Liikme edutamiseks ava tema nime kõrval olev tegevuste menüü vahekaardil **Liikmed** ja vali **Tee administraatoriks**.

![Tegevus Tee administraatoriks liikme menüüs](member_make_admin.png)

<!-- translation-section: managing-subgroups -->

## Alamgruppide haldamine

Põhigrupi administraatorid saavad liituda iga mittesalajase alamgrupiga ja seejärel teha end alamgrupi administraatoriks.

Vali alamgrupi lehel **Liitu grupiga**.

![Nupp Liitu grupiga suletud Oatmilk Cooperative'i alamgrupis](member_join_subgroup.png)

Kui oled alamgrupi liige, ava selle vahekaardil **Liikmed** oma nime kõrval olev tegevuste menüü ja vali **Tee administraatoriks**.

>[!Note]
>See ei kehti [**Salajane** tüüpi alamgruppide](/en/user_manual/groups/subgroups#permissions) kohta.

<!-- translation-section: removing-members -->

## Liikmete eemaldamine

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
