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
  introduction: 1f81d83673c12ace
  group-admin: f0d73ef32dcbe4dd
  moderator: 4859ac09a7398515
  member: bde78a406713e2ee
  comparing-roles: 3765e78f1b95c58b
  group-permissions: 38bf0533c8d3ff6a
  changing-roles: 8c168aae6f25f87d
title: Vaidmenys ir leidimai
title_source: 17060310ffb1e91b
title_generated: 72130f6079099614
source_revision: 3bf04f599c3613a82b760ca15304d9e8c4c1506c
source_file: docs/help/en/user_manual/groups/settings/permissions.md
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-17'
---

<!-- translation-section: introduction -->

# Vaidmenys ir leidimai

Grupėse yra trys narystės vaidmenys: **grupės administratorius**, **moderatorius** ir **narys**. Vaidmenys ir leidimai veikia kartu, kad galėtum pasidalyti moderavimo ir diskusijų vedimo pareigomis nesuteikiant visiems visiškos administracinės kontrolės.

<!-- translation-section: group-admin -->

## Grupės administratorius

Grupės administratoriai turi visišką grupės kontrolę, įskaitant jos profilį, privatumą, leidimus, prenumeratas, narių vaidmenis, administratorių ar moderatorių pašalinimą, narių sąrašo el. pašto adresus, balsų svorius, pokalbių robotus, duomenų eksportavimą ir grupės ištrynimą. Grupės administratoriai taip pat gali atlikti visus veiksmus, prieinamus moderatoriams ir nariams.

Rekomenduojame turėti bent du grupės administratorius, kad visada būtų kas nors, galintis valdyti grupę.

<!-- translation-section: moderator -->

## Moderatorius

Moderatoriai padeda vesti kasdienes diskusijas ir priimti sprendimus visoje grupėje. Moderatorius turi **gijos administratoriaus** leidimus kiekvienoje grupės gijoje ir apklausoje ir visada gali pradėti gijas, pradėti apklausas, siųsti pranešimus, kviesti svečius, kurti žymas ir kurti šablonus – net kai šie leidimai įprastiems nariams yra išjungti.

Moderatoriai negali keisti grupės nustatymų ar leidimų, keisti kitų žmonių vaidmenų, šalinti grupės administratorių ar kitų moderatorių, matyti narių el. pašto adresų sąraše, nustatyti grupės balsų svorių, tvarkyti atsiskaitymų arba eksportuoti ar ištrinti grupės. Dauguma turinio šalinimo veiksmų gijose ir apklausose elementus pašalina į archyvą, o ne ištrina visam laikui, todėl moderavimas yra mažos rizikos.

Pagal numatytuosius nustatymus tik grupės administratoriai gali kviesti naujus narius, tvirtinti prisijungimo prašymus ir šalinti narius. Grupės administratoriai gali leisti moderatoriams (arba visiems nariams) tvarkyti kvietimus ir prisijungimo prašymus žemiau esančiuose leidimų nustatymuose; kai moderatoriai turi šį leidimą, jie taip pat gali šalinti įprastus narius ir atšaukti laukiančius kvietimus.

Jei nori, kad kas nors valdytų tik vieną diskusiją ar apklausą, o ne visą grupę, skirk jam **gijos administratoriaus** vaidmenį toje gijoje, o ne grupės moderatoriaus.

<!-- translation-section: member -->

## Narys

Nariai dalyvauja diskusijose, komentaruose ir apklausose. Ką nariai gali kurti ar valdyti – pavyzdžiui, pradėti gijas, pradėti apklausas, redaguoti diskusijas ar siųsti pranešimus – nustatoma žemiau esančiuose leidimų nustatymuose.

<!-- translation-section: comparing-roles -->

## Vaidmenų palyginimas

| Galimybė | Grupės administratorius | Moderatorius | Narys |
| --- | --- | --- | --- |
| Valdyti grupės nustatymus, privatumą, leidimus, vaidmenis, atsiskaitymus, pokalbių robotus, balsų svorius arba eksportuoti ir ištrinti grupę | Visada | Ne | Ne |
| Šalinti grupės administratorius arba moderatorius | Visada | Ne | Ne |
| Šalinti įprastus narius ir atšaukti laukiančius kvietimus | Visada | Kai leidžiama kviesti narius | Tik savo kvietimus |
| Kviesti narius ir tvirtinti prisijungimo prašymus | Visada | Konfigūruojama žemiau | Konfigūruojama žemiau |
| Moderuoti bet kurią grupės giją, komentarą ar apklausą (gijos administratorius visur) | Visada | Visada | Tik savo gijose |
| Pradėti gijas ir apklausas, siųsti pranešimus, pridėti svečių, kurti žymas ir šablonus | Visada | Visada | Konfigūruojama žemiau |
| Skaityti, komentuoti ir balsuoti grupės gijose ir apklausose | Taip | Taip | Taip |

<!-- translation-section: group-permissions -->

## Grupės leidimai

Grupės puslapyje atidaryk **Nustatymai** ir pasirink **Leidimai**, kad nustatytum, kas gali kviesti narius, ką gali daryti įprasti nariai ir (neslaptose grupėse) ar ne nariai gali pradėti diskusijas.

![Grupės leidimų nustatymai](group_group_settings_permissions.png)

Naudok nustatymą **Kas gali kviesti narius ir tvirtinti prašymus**, kad pasirinktum, ar kvietimus ir prisijungimo prašymus tvarko **Visi nariai**, **Moderatoriai ir grupės administratoriai**, ar **Tik grupės administratoriai**. Kai moderatoriams leidžiama kviesti narius, jie taip pat gali šalinti įprastus narius ir atšaukti laukiančius kvietimus (šalinti grupės administratorius ar moderatorius gali tik grupės administratoriai).

Kiti leidimai nustato, ar įprasti nariai gali:

- Kviesti svečių
- Siųsti pranešimus
- Kurti pogrupius
- Pradėti ir valdyti diskusijas
- Kurti ir valdyti žymas
- Redaguoti arba trinti komentarus, kai tai leidžia nustatymas
- Pradėti pasiūlymus ir apklausas
- Kurti diskusijų ir apklausų šablonus

Neslaptose grupėse grupės administratoriai taip pat gali leisti ne nariams pradėti diskusijas. Diskusiją pradėjęs ne narys tampa tos gijos svečiu, tačiau netampa grupės nariu ir negauna prieigos prie kitų privačių diskusijų.

Nustatymas **Administratoriai gali redaguoti narių komentarus** leidžia grupės administratoriams redaguoti narių parašytą turinį. Įjunk jį tik tada, jei tavo grupė sutarė, kad grupės administratoriai gali keisti narių komentarus.

<!-- translation-section: changing-roles -->

## Nario vaidmens keitimas

Norint pakeisti kieno nors vaidmenį, grupės puslapyje atidaryk skirtuką **Nariai**, atidaryk veiksmų meniu šalia jo vardo ir skiltyje **Vaidmuo** pasirink **Administratorius**, **Moderatorius** arba **Narys**.

Grupės administratoriai ir moderatoriai taip pat gali atidaryti savo veiksmų meniu ir pereiti į žemesnį vaidmenį. Neslaptame pogrupyje pagrindinės grupės administratorius, prisijungęs prie pogrupio, gali atidaryti savo veiksmų meniu ir pasirinkti **Administratorius**, kad taptų pogrupio administratoriumi.
