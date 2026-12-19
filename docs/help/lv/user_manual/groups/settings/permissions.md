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
  introduction: 41a2364c0ddaeb96
  group-admin: 5677f851a7a79b51
  moderator: d8741c6bfaf812b1
  member: f6f07c608f8b4f64
  comparing-roles: d5dc72eead4b8fe1
  group-permissions: 354e1c3c044f484a
  changing-roles: c5cbf520b937e667
title: Lomas un atļaujas
title_source: 17060310ffb1e91b
title_generated: 65452bf4178de23d
source_revision: d93e440de695331315771f8508cf917397c142e9
source_file: docs/help/en/user_manual/groups/settings/permissions.md
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-19'
---

<!-- translation-section: introduction -->

# Lomas un atļaujas

Grupām ir trīs lomas: **administrators**, **moderators** un **dalībnieks**.

<!-- translation-section: group-admin -->

## Administrators

Administratoriem ir pilna kontrole pār grupu: iestatījumi, privātums, atļaujas, lomas, abonementi, dalībnieku saraksta e-pasta adreses, balsu svari, tērzēšanas roboti, datu eksportēšana un dzēšana.

Iesakām izveidot vismaz divus administratorus, lai vienmēr būtu kāds, kurš var pārvaldīt grupu.

<!-- translation-section: moderator -->

## Moderators

Moderatori vienmēr var sākt pavedienus un aptaujas, sūtīt paziņojumus, uzaicināt viesus, izveidot birkas un veidnes, kā arī rediģēt, pārvietot, piespraust, slēgt vai noņemt jebkuru pavedienu, komentāru vai aptauju grupā — pat tad, ja šīs atļaujas dalībniekiem ir izslēgtas.

Moderatori nevar rediģēt grupas iestatījumus, skatīt dalībnieku e-pasta adreses, iestatīt balsu svarus, pārvaldīt norēķinus, eksportēt vai dzēst grupu, kā arī padarīt citas personas par administratoriem vai moderatoriem.

Sadaļā **Atļaujas** tālāk administratori var arī atļaut moderatoriem ielūgt personas, pārskatīt pievienošanās pieprasījumus un noņemt dalībniekus. Tikai administratori var noņemt administratorus vai citus moderatorus.

<!-- translation-section: member -->

## Dalībnieks

Dalībnieki lasa, komentē un balso grupas pavedienos un aptaujās. Izmanto tālāk esošos atļauju iestatījumus, lai noteiktu, ko dalībnieki var izveidot vai pārvaldīt.

<!-- translation-section: comparing-roles -->

## Lomu salīdzinājums

| Iespēja | Administrators | Moderators | Dalībnieks |
| --- | --- | --- | --- |
| Rediģēt grupas iestatījumus, lomas, norēķinus, balsu svarus, tērzēšanas robotus vai eksportēt un dzēst grupu | Vienmēr | Nē | Nē |
| Noņemt administratorus vai moderatorus | Vienmēr | Nē | Nē |
| Noņemt dalībniekus un atcelt gaidošos ielūgumus | Vienmēr | Ja atļauts ielūgt dalībniekus | Tikai savus ielūgumus |
| Ielūgt dalībniekus un apstiprināt pievienošanās pieprasījumus | Vienmēr | Konfigurējams tālāk | Konfigurējams tālāk |
| Rediģēt, pārvietot, piespraust, slēgt vai noņemt jebkuru pavedienu, komentāru vai aptauju | Vienmēr | Vienmēr | Tikai savus pavedienus |
| Sākt pavedienus un aptaujas, sūtīt paziņojumus, uzaicināt viesus, izveidot birkas un veidnes | Vienmēr | Vienmēr | Konfigurējams tālāk |
| Lasīt, komentēt un balsot grupas pavedienos un aptaujās | Jā | Jā | Jā |

<!-- translation-section: group-permissions -->

## Grupas atļaujas

Grupas lapā atver **Iestatījumi** un izvēlies **Atļaujas**, lai noteiktu, kurš var ielūgt dalībniekus, ko var darīt dalībnieki un — grupās, kas nav slepenas — vai personas, kas nav dalībnieki, var sākt diskusijas.

![Grupas atļauju iestatījumi](group_group_settings_permissions.png)

Izmanto **Kurš var ielūgt dalībniekus un apstiprināt pieprasījumus**, lai izvēlētos, vai ielūgumus un pievienošanās pieprasījumus pārvalda **Visi dalībnieki**, **Moderatori un grupas administratori** vai **Tikai grupas administratori**. Kad moderatoriem ir atļauts ielūgt dalībniekus, viņi var arī noņemt dalībniekus un atcelt gaidošos ielūgumus (tikai administratori var noņemt administratorus vai moderatorus).

Citas atļaujas nosaka, vai dalībnieki var:

- Uzaicināt viesus
- Paziņot visiem grupā par pavedienu vai pieminēt grupu ar `@mentioning` (aptauju autori vienmēr var ielūgt un informēt balsotājus par pašu sāktajām aptaujām)
- Izveidot apakšgrupas
- Sākt un pārvaldīt diskusijas
- Izveidot un pārvaldīt birkas
- Rediģēt vai dzēst komentārus, ja iestatījums to atļauj
- Sākt priekšlikumus un aptaujas
- Izveidot diskusiju un aptauju veidnes

Grupās, kas nav slepenas, administratori var arī atļaut sākt diskusijas personām, kas nav dalībnieki. Persona, kas nav dalībnieks un sāk diskusiju, kļūst par viesi šajā pavedienā, bet nekļūst par grupas dalībnieku un neiegūst piekļuvi citām privātām diskusijām.

Iestatījums **Administratori var rediģēt dalībnieku komentārus** ļauj administratoriem rediģēt dalībnieku rakstīto saturu. Ieslēdz to tikai tad, ja tava grupa ir vienojusies, ka administratori drīkst mainīt dalībnieku komentārus.

<!-- translation-section: changing-roles -->

## Dalībnieka lomas maiņa

Lai mainītu kāda lomu, grupas lapā atver cilni **Dalībnieki**, atlasi vienu vai vairākus dalībniekus, noklikšķinot uz viņu avatāriem, un izvēlies **Loma → Administrators**, **Moderators** vai **Dalībnieks**. Grupā jāpaliek vismaz vienam administratoram.

Administratori un moderatori var arī atlasīt savu avatāru un atvērt **Loma**, lai pārietu uz zemāku lomu. Apakšgrupā, kas nav slepena, pamatgrupas administrators, kurš pievienojas apakšgrupai, var atlasīt savu avatāru un izvēlēties **Loma → Administrators**, lai kļūtu par apakšgrupas administratoru.
