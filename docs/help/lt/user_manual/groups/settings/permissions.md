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
  introduction: e7d94076a4420fd0
  group-admin: 75eadd355529f705
  moderator: 14b18631f8ac5367
  member: 80aa387b6293983e
  comparing-roles: 7e7c8485e52cb262
  group-permissions: 2291eedbb5b21ed4
  changing-roles: f1c88b8f796e5160
title: Vaidmenys ir leidimai
title_source: 17060310ffb1e91b
title_generated: 72130f6079099614
source_revision: d93e440de695331315771f8508cf917397c142e9
source_file: docs/help/en/user_manual/groups/settings/permissions.md
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-19'
---

<!-- translation-section: introduction -->

# Vaidmenys ir leidimai

Grupėse yra trys vaidmenys: **administratorius**, **moderatorius** ir **narys**.

<!-- translation-section: group-admin -->

## Administratorius

Administratoriai turi visišką grupės kontrolę: nustatymus, privatumą, leidimus, vaidmenis, prenumeratas, narių sąrašo el. pašto adresus, balsų svorius, pokalbių robotus, duomenų eksportavimą ir ištrynimą.

Rekomenduojame turėti bent du administratorius, kad visada būtų kas nors, galintis valdyti grupę.

<!-- translation-section: moderator -->

## Moderatorius

Moderatoriai visada gali pradėti gijas ir apklausas, siųsti pranešimus, kviesti svečius, kurti žymas ir šablonus bei redaguoti, perkelti, prisegti, uždaryti arba pašalinti bet kurią grupės giją, komentarą ar apklausą – net kai šie leidimai nariams yra išjungti.

Moderatoriai negali redaguoti grupės nustatymų, matyti narių el. pašto adresų, nustatyti balsų svorių, tvarkyti atsiskaitymų, eksportuoti ar ištrinti grupės arba skirti kitų žmonių administratoriais ar moderatoriais.

Žemiau esančioje skiltyje **Leidimai** administratoriai taip pat gali leisti moderatoriams kviesti žmones, peržiūrėti prisijungimo prašymus ir šalinti narius. Šalinti administratorius ar kitus moderatorius gali tik administratoriai.

<!-- translation-section: member -->

## Narys

Nariai skaito, komentuoja ir balsuoja grupės gijose bei apklausose. Naudok žemiau esančius leidimų nustatymus, kad valdytum, ką nariai gali kurti ar tvarkyti.

<!-- translation-section: comparing-roles -->

## Vaidmenų palyginimas

| Galimybė | Administratorius | Moderatorius | Narys |
| --- | --- | --- | --- |
| Redaguoti grupės nustatymus, vaidmenis, atsiskaitymus, balsų svorius, pokalbių robotus arba eksportuoti ir ištrinti grupę | Visada | Ne | Ne |
| Šalinti administratorius arba moderatorius | Visada | Ne | Ne |
| Šalinti narius ir atšaukti laukiančius kvietimus | Visada | Kai leidžiama kviesti narius | Tik savo kvietimus |
| Kviesti narius ir tvirtinti prisijungimo prašymus | Visada | Konfigūruojama žemiau | Konfigūruojama žemiau |
| Redaguoti, perkelti, prisegti, uždaryti arba pašalinti bet kurią giją, komentarą ar apklausą | Visada | Visada | Tik savo gijose |
| Pradėti gijas ir apklausas, siųsti pranešimus, kviesti svečius, kurti žymas ir šablonus | Visada | Visada | Konfigūruojama žemiau |
| Skaityti, komentuoti ir balsuoti grupės gijose ir apklausose | Taip | Taip | Taip |

<!-- translation-section: group-permissions -->

## Grupės leidimai

Grupės puslapyje atidaryk **Nustatymai** ir pasirink **Leidimai**, kad nustatytum, kas gali kviesti narius, ką gali daryti nariai ir (neslaptose grupėse) ar ne nariai gali pradėti diskusijas.

![Grupės leidimų nustatymai](group_group_settings_permissions.png)

Naudok nustatymą **Kas gali kviesti narius ir tvirtinti prašymus**, kad pasirinktum, ar kvietimus ir prisijungimo prašymus tvarko **Visi nariai**, **Moderatoriai ir grupės administratoriai**, ar **Tik grupės administratoriai**. Kai moderatoriams leidžiama kviesti narius, jie taip pat gali šalinti narius ir atšaukti laukiančius kvietimus (šalinti administratorius ar moderatorius gali tik administratoriai).

Kiti leidimai nustato, ar nariai gali:

- Kviesti svečių
- Pranešti visiems grupėje apie giją arba paminint grupę su `@mentioning` (apklausų autoriai visada gali kviesti balsuotojus ir jiems pranešti apie savo pradėtas apklausas)
- Kurti pogrupius
- Pradėti ir valdyti diskusijas
- Kurti ir valdyti žymas
- Redaguoti arba trinti komentarus, kai tai leidžia nustatymas
- Pradėti pasiūlymus ir apklausas
- Kurti diskusijų ir apklausų šablonus

Neslaptose grupėse administratoriai taip pat gali leisti ne nariams pradėti diskusijas. Diskusiją pradėjęs ne narys tampa tos gijos svečiu, tačiau netampa grupės nariu ir negauna prieigos prie kitų privačių diskusijų.

Nustatymas **Administratoriai gali redaguoti narių komentarus** leidžia administratoriams redaguoti narių parašytą turinį. Įjunk jį tik tada, jei tavo grupė sutarė, kad administratoriai gali keisti narių komentarus.

<!-- translation-section: changing-roles -->

## Nario vaidmens keitimas

Norint pakeisti kieno nors vaidmenį, grupės puslapyje atidaryk skirtuką **Nariai**, spustelėk vieno ar kelių narių avatarus, kad juos pažymėtum, ir pasirink **Vaidmuo → Administratorius**, **Moderatorius** arba **Narys**. Grupėje turi likti bent vienas administratorius.

Administratoriai ir moderatoriai taip pat gali pažymėti savo avatarą ir atidaryti **Vaidmuo**, kad pereitų į žemesnį vaidmenį. Neslaptame pogrupyje pagrindinės grupės administratorius, prisijungęs prie pogrupio, gali pažymėti savo avatarą ir pasirinkti **Vaidmuo → Administratorius**, kad taptų pogrupio administratoriumi.
