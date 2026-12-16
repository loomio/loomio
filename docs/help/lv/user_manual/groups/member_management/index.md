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
  introduction: 9e64ea5eb7e5ccd5
  administering-your-group: 418e1b200d809f16
  managing-subgroups: 70092edc565a9efb
  removing-members: 149a9909788b25da
  leaving-group: aa4d8044ad4dbc37
  set-title: b1768ece1323fe13
  member-email-addresses: 50654a13513386df
title: Dalībnieku pārvaldība
title_source: 23ac3a7fe9ee72a2
title_generated: 96075ab326cda394
source_revision: 3bf04f599c3613a82b760ca15304d9e8c4c1506c
source_file: docs/help/en/user_manual/groups/member_management/index.md
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-17'
---

<!-- translation-section: introduction -->

# Dalībnieku pārvaldība

Grupas lapas cilnē **Dalībnieki** vari skatīt dalībnieku sarakstu, filtrēt un meklēt cilvēkus, kā arī pārvaldīt dalības iestatījumus:

- **[Lomas un atļaujas](/en/user_manual/groups/settings/permissions):** Piešķir lomu **Administrators**, **Moderators** vai **Dalībnieks** personas darbību izvēlnē un salīdzini, ko katra loma var darīt.
- **[Cilvēku uzaicināšana](/en/user_manual/groups/inviting_people):** Uzaicini jaunus dalībniekus pa e-pastu vai ar kopīgojamu saiti, atkārtoti nosūti neapstiprinātos ielūgumus un pārskati pievienošanās pieprasījumus.
- **[Deleģētie balsotāji](/en/user_manual/groups/delegated_voters):** Atzīmē dalībniekus kā delegātus, lai viņus varētu uzaicināt kā balsošanas auditoriju.
- **[Svērtā balsošana](/en/user_manual/polls/weighted_voting):** Izmanto **Rediģēt balsu svarus**, lai iestatītu noklusējuma balsu svarus dalībniekiem.
- **Amati, e-pasta adreses un izņemšana:** Iestati dalībnieku amatus, meklē pēc e-pasta adreses vai izņem cilvēkus no grupas, izmantojot tālāk norādītās darbības.

![Dalībnieka darbību izvēlne Oatmilk Cooperative dalībnieku lapā](member_management.png)

<!-- translation-section: administering-your-group -->

## Grupas administrēšana

Loomio grupā ir trīs lomas: **grupas administrators**, **moderators** un **dalībnieks**. Pilnu salīdzinājumu par to, ko katra loma var darīt, skati sadaļā [Lomas un atļaujas](/en/user_manual/groups/settings/permissions).

Grupas administratori var pievienot un izņemt dalībniekus, pārvaldīt dalībnieku atļaujas, mainīt grupas privātuma iestatījumus, pārvaldīt abonementus, skatīt dalībnieku e-pasta adreses un eksportēt grupas datus. Moderatori var sākt pavedienus un aptaujas un moderēt jebkuru pavedienu vai komentāru grupā bez piekļuves grupas administrēšanai.

Persona, kas izveido grupu, pēc noklusējuma ir grupas administrators. Iesakām, lai grupā būtu vismaz divi grupas administratori, tā nodrošinot, ka kāds vienmēr var pārvaldīt grupu. Grupā var būt tik daudz grupas administratoru un moderatoru, cik nepieciešams.

Lai mainītu kāda lomu, atver darbību izvēlni blakus viņa vārdam cilnē **Dalībnieki** un izvēlies **Dalībnieks**, **Moderators** vai **Administrators**.

![Darbība Padarīt par administratoru dalībnieka izvēlnē](member_make_admin.png)

<!-- translation-section: managing-subgroups -->

## Apakšgrupu pārvaldība

Pamatgrupas administratori var pievienoties jebkurai apakšgrupai, kas nav slepena, un pēc tam padarīt sevi par apakšgrupas administratoru.

Apakšgrupas lapā izvēlies **Pievienoties grupai**.

![Poga Pievienoties grupai slēgtā Oatmilk Cooperative apakšgrupā](member_join_subgroup.png)

Kad esi apakšgrupas dalībnieks, tās cilnē **Dalībnieki** atver darbību izvēlni blakus savam vārdam un izvēlies **Administrators**.

>[!Note]
>Tas neattiecas uz [apakšgrupām ar statusu **Slepens**](/en/user_manual/groups/subgroups#permissions).

<!-- translation-section: removing-members -->

## Dalībnieku izņemšana

Grupas administratori var izņemt no grupas jebkuru dalībnieku. Moderatori, kuriem ir atļauja uzaicināt dalībniekus un apstiprināt pievienošanās pieprasījumus, var arī izņemt parastos dalībniekus un atcelt neapstiprinātos ielūgumus, taču tikai grupas administratori var izņemt grupas administratorus vai moderatorus.

Lai kādu izņemtu, atver darbību izvēlni blakus viņa vārdam un izvēlies **Izņemt no grupas**.

![Darbība Izņemt no grupas dalībnieka izvēlnē](member_remove.png)

Izņemot no grupas:

- Persona zaudē piekļuvi grupai un tās apakšgrupām un vairs nesaņem grupas paziņojumus.
- Viņas esošie komentāri un balsis paliek neskarti.
- Privātās aptaujas pazūd no viņas pārskata un balsojumu saraksta. Publiskās aptaujas joprojām ir lasāmas, taču viņa nevar balsot, ja vien netiek uzaicināta atpakaļ. Grupas pamešana, kamēr aptauja ir slēgta, nesaglabā balsstiesības, ja tā tiek atvērta no jauna.

Izņemtos dalībniekus vēlāk vari pievienot atpakaļ. Atkārtota pievienošanās atjauno viņu piekļuvi un esošās balsis aktīvajās aptaujās.

<!-- translation-section: leaving-group -->

## Grupas pamešana

Lai pamestu grupu, grupas lapā atver **Iestatījumi** un izvēlies **Pamest grupu**.

Grupas pamešanai ir tāda pati ietekme uz piekļuvi grupai un apakšgrupām kā tad, ja tevi izņem grupas administrators.

![Darbība Pamest grupu Oatmilk Cooperative iestatījumu lapā](member_leave_group.png)

<!-- translation-section: set-title -->

## Amata iestatīšana

Dalībnieka amats parāda viņa lomu grupā vai organizāciju, kuru viņš pārstāv. Tu vai grupas administrators varat iestatīt vai mainīt tavu amatu, cilnē **Dalībnieki** blakus tavam vārdam esošajā darbību izvēlnē izvēloties **Iestatīt amatu**.

![Darbība Iestatīt amatu dalībnieka izvēlnē](member_set_title.png)

Dažādās apakšgrupās tev var būt dažādi amati.

<!-- translation-section: member-email-addresses -->

## Dalībnieku e-pasta adreses

Dalībnieku e-pasta adreses var redzēt tikai grupas administratori.

Lai pārskatītu visas dalībnieku e-pasta adreses grupā un tās apakšgrupās, [eksportē grupas datus](/en/user_manual/groups/data_export) kā CSV failu un atver to programmā Microsoft Excel vai Google Sheets.

Cilnē **Dalībnieki** vari arī meklēt dalībniekus pēc e-pasta adreses, lai atrastu un pārvaldītu konkrētu personu.
