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
  introduction: ab25b8ece7f75174
  group-admin: 841687f502114158
  moderator: 8a52e62cb7308355
  member: 834f285cea85d702
  comparing-roles: 31c689cc80afbcba
  group-permissions: 8646b1771bcf21a9
  changing-roles: e92f7b9a97d4a914
title: Lomas un atļaujas
title_source: 17060310ffb1e91b
title_generated: 65452bf4178de23d
source_revision: 3bf04f599c3613a82b760ca15304d9e8c4c1506c
source_file: docs/help/en/user_manual/groups/settings/permissions.md
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-17'
---

<!-- translation-section: introduction -->

# Lomas un atļaujas

Grupām ir trīs dalības lomas: **grupas administrators**, **moderators** un **dalībnieks**. Lomas un atļaujas darbojas kopā, lai tu varētu dalīt diskusiju vadīšanas un moderēšanas pienākumus, nepiešķirot visiem pilnu administratīvo kontroli.

<!-- translation-section: group-admin -->

## Grupas administrators

Grupas administratoriem ir pilna kontrole pār grupu, tostarp pār tās profilu, privātumu, atļaujām, abonementiem, dalībnieku lomām, administratoru vai moderatoru noņemšanu, dalībnieku saraksta e-pasta adresēm, balsu svariem, tērzēšanas robotiem, datu eksportēšanu un grupas dzēšanu. Grupas administratori var veikt arī visas darbības, kas pieejamas moderatoriem un dalībniekiem.

Iesakām izveidot vismaz divus grupas administratorus, lai vienmēr būtu kāds, kurš var pārvaldīt grupu.

<!-- translation-section: moderator -->

## Moderators

Moderatori vada ikdienas diskusijas un lēmumu pieņemšanu visā grupā. Moderatoram ir **pavediena administratora** atļaujas katrā grupas pavedienā un aptaujā, un viņš vienmēr var sākt pavedienus, sākt aptaujas, sūtīt paziņojumus, uzaicināt viesus, izveidot birkas un izveidot veidnes — pat tad, ja šīs atļaujas parastajiem dalībniekiem ir izslēgtas.

Moderatori nevar mainīt grupas iestatījumus vai atļaujas, mainīt citu personu lomas, noņemt grupas administratorus vai citus moderatorus, skatīt dalībnieku e-pasta adreses sarakstā, iestatīt grupas balsu svarus, pārvaldīt norēķinus, kā arī eksportēt vai dzēst grupu. Lielākā daļa satura noņemšanas darbību pavedienos un aptaujās vienumus atmet, nevis dzēš neatgriezeniski, tāpēc moderēšana ir ar zemu risku.

Pēc noklusējuma tikai grupas administratori var ielūgt jaunus dalībniekus, apstiprināt pievienošanās pieprasījumus un noņemt dalībniekus. Grupas administratori tālāk esošajos atļauju iestatījumos var atļaut moderatoriem (vai visiem dalībniekiem) pārvaldīt ielūgumus un pievienošanās pieprasījumus; kad moderatoriem ir šī atļauja, viņi var arī noņemt parastos dalībniekus un atcelt gaidošos ielūgumus.

Ja vēlies, lai kāds pārvaldītu tikai vienu diskusiju vai aptauju, nevis visu grupu, padari viņu par **pavediena administratoru** attiecīgajā pavedienā, nevis par grupas moderatoru.

<!-- translation-section: member -->

## Dalībnieks

Dalībnieki piedalās diskusijās, komentāros un aptaujās. To, ko dalībnieki var izveidot vai pārvaldīt — piemēram, sākt pavedienus, sākt aptaujas, rediģēt diskusijas vai sūtīt paziņojumus —, nosaka tālāk esošie atļauju iestatījumi.

<!-- translation-section: comparing-roles -->

## Lomu salīdzinājums

| Iespēja | Grupas administrators | Moderators | Dalībnieks |
| --- | --- | --- | --- |
| Pārvaldīt grupas iestatījumus, privātumu, atļaujas, lomas, norēķinus, tērzēšanas robotus, balsu svarus vai eksportēt un dzēst grupu | Vienmēr | Nē | Nē |
| Noņemt grupas administratorus vai moderatorus | Vienmēr | Nē | Nē |
| Noņemt parastos dalībniekus un atcelt gaidošos ielūgumus | Vienmēr | Ja atļauts ielūgt dalībniekus | Tikai savus ielūgumus |
| Ielūgt dalībniekus un apstiprināt pievienošanās pieprasījumus | Vienmēr | Konfigurējams tālāk | Konfigurējams tālāk |
| Moderēt jebkuru pavedienu, komentāru vai aptauju grupā (pavediena administrators visur) | Vienmēr | Vienmēr | Tikai savus pavedienus |
| Sākt pavedienus un aptaujas, sūtīt paziņojumus, pievienot viesus, izveidot birkas un veidnes | Vienmēr | Vienmēr | Konfigurējams tālāk |
| Lasīt, komentēt un balsot grupas pavedienos un aptaujās | Jā | Jā | Jā |

<!-- translation-section: group-permissions -->

## Grupas atļaujas

Grupas lapā atver **Iestatījumi** un izvēlies **Atļaujas**, lai noteiktu, kurš var ielūgt dalībniekus, ko var darīt parastie dalībnieki un — grupās, kas nav slepenas — vai personas, kas nav dalībnieki, var sākt diskusijas.

![Grupas atļauju iestatījumi](group_group_settings_permissions.png)

Izmanto **Kurš var ielūgt dalībniekus un apstiprināt pieprasījumus**, lai izvēlētos, vai ielūgumus un pievienošanās pieprasījumus pārvalda **Visi dalībnieki**, **Moderatori un grupas administratori** vai **Tikai grupas administratori**. Kad moderatoriem ir atļauts ielūgt dalībniekus, viņi var arī noņemt parastos dalībniekus un atcelt gaidošos ielūgumus (tikai grupas administratori var noņemt grupas administratorus vai moderatorus).

Citas atļaujas nosaka, vai parastie dalībnieki var:

- Uzaicināt viesus
- Sūtīt paziņojumus
- Izveidot apakšgrupas
- Sākt un pārvaldīt diskusijas
- Izveidot un pārvaldīt birkas
- Rediģēt vai dzēst komentārus, ja iestatījums to atļauj
- Sākt priekšlikumus un aptaujas
- Izveidot diskusiju un aptauju veidnes

Grupās, kas nav slepenas, grupas administratori var arī atļaut sākt diskusijas personām, kas nav dalībnieki. Persona, kas nav dalībnieks un sāk diskusiju, kļūst par viesi šajā pavedienā, bet nekļūst par grupas dalībnieku un neiegūst piekļuvi citām privātām diskusijām.

Iestatījums **Administratori var rediģēt dalībnieku komentārus** ļauj grupas administratoriem rediģēt dalībnieku rakstīto saturu. Ieslēdz to tikai tad, ja tava grupa ir vienojusies, ka grupas administratori drīkst mainīt dalībnieku komentārus.

<!-- translation-section: changing-roles -->

## Dalībnieka lomas maiņa

Lai mainītu kāda lomu, grupas lapā atver cilni **Dalībnieki**, atver darbību izvēlni blakus viņa vārdam un sadaļā **Loma** izvēlies **Administrators**, **Moderators** vai **Dalībnieks**.

Grupas administratori un moderatori var arī atvērt savu darbību izvēlni, lai pārietu uz zemāku lomu. Apakšgrupā, kas nav slepena, pamatgrupas administrators, kurš pievienojas apakšgrupai, var atvērt savu darbību izvēlni un atlasīt **Administrators**, lai kļūtu par apakšgrupas administratoru.
