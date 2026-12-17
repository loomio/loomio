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
  introduction: d222e0597442f216
  administering-your-group: 146874ccf4bcdc71
  managing-subgroups: 5d4f5b8b92309e4a
  removing-members: 7097b3b64d84c0e7
  leaving-group: dd1b5a815bba18e7
  set-title: 1a289d729a3e0853
  member-email-addresses: 9c5a06a097a41fb2
title: Gestió de membres
title_source: 23ac3a7fe9ee72a2
title_generated: c4a12eb5705514be
source_revision: 3bf04f599c3613a82b760ca15304d9e8c4c1506c
source_file: docs/help/en/user_manual/groups/member_management/index.md
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-17'
---

<!-- translation-section: introduction -->

# Gestió de membres

La pestanya **Membres** de la pàgina del grup és on pots veure el directori de membres, filtrar i cercar persones, i gestionar la configuració dels membres:

- **[Rols i permisos](/en/user_manual/groups/settings/permissions):** Assigna **Admin**, **Moderador** o **Membre** des del menú d'accions d'una persona i compara què pot fer cada rol.
- **[Convidar persones](/en/user_manual/groups/inviting_people):** Convida nous membres per correu electrònic o mitjançant un enllaç per compartir, torna a enviar invitacions pendents i revisa les sol·licituds d'unió.
- **[Votants delegats](/en/user_manual/groups/delegated_voters):** Marca membres com a delegats perquè puguin ser convidats com a audiència de votació.
- **[Vot ponderat](/en/user_manual/polls/weighted_voting):** Fes servir **Edita el pes dels vots** per establir el pes del vot per defecte dels membres.
- **Títols, correus electrònics i eliminació:** Estableix títols de membres, cerca per adreça electrònica o elimina persones del grup amb les accions següents.

![Menú d'accions d'un membre a la pàgina de membres d'Oatmilk Cooperative](member_management.png)

<!-- translation-section: administering-your-group -->

## Administració del teu grup

Un grup de Loomio té tres rols: **admin del grup**, **moderador** i **membre**. Consulta [Rols i permisos](/en/user_manual/groups/settings/permissions) per veure una comparació completa del que pot fer cada rol.

Els admins del grup poden afegir i eliminar membres, gestionar els permisos dels membres, canviar la configuració de privadesa del grup, gestionar les subscripcions, veure les adreces electròniques dels membres i exportar les dades del grup. Els moderadors poden iniciar fils i enquestes i moderar qualsevol fil o comentari del grup sense tenir accés a l'administració del grup.

La persona que crea un grup n'és admin per defecte. Recomanem tenir almenys dos admins del grup perquè sempre hi hagi algú que pugui gestionar-lo. Un grup pot tenir tants admins del grup i moderadors com necessitis.

Per canviar el rol d'algú, obre el menú d'accions al costat del seu nom a la pestanya **Membres** i tria **Membre**, **Moderador** o **Admin**.

![Acció Converteix en admin al menú d'un membre](member_make_admin.png)

<!-- translation-section: managing-subgroups -->

## Gestió de subgrups

Els admins del grup principal poden unir-se a qualsevol subgrup que no sigui secret i després convertir-se en admins del subgrup.

Tria **Uneix-te al grup** a la pàgina del subgrup.

![Botó per unir-se al grup en un subgrup tancat d'Oatmilk Cooperative](member_join_subgroup.png)

Un cop siguis membre del subgrup, obre el menú d'accions al costat del teu nom a la pestanya **Membres** i tria **Admin**.

>[!Note]
>Això no s'aplica als [subgrups amb privadesa **Secret**](/en/user_manual/groups/subgroups#permissions).

<!-- translation-section: removing-members -->

## Eliminació de membres

Els admins del grup poden eliminar qualsevol persona del grup. Els moderadors que tenen permís per convidar membres i aprovar sol·licituds d'unió també poden eliminar membres habituals i cancel·lar invitacions pendents, però només els admins del grup poden eliminar admins del grup o moderadors.

Per eliminar algú, obre el menú d'accions al costat del seu nom i tria **Eliminar del grup**.

![Acció Eliminar del grup al menú d'un membre](member_remove.png)

Quan s'elimina una persona d'un grup:

- La persona perd l'accés al grup i als seus subgrups, i deixa de rebre notificacions del grup.
- Els seus comentaris i vots existents es conserven.
- Les enquestes privades desapareixen del seu tauler i de la seva llista de votacions. Pot continuar llegint les enquestes públiques, però no hi pot votar tret que se la torni a convidar. Sortir del grup mentre una enquesta està tancada no conserva el dret de vot si es reobre.

Pots tornar a afegir els membres eliminats més endavant. Quan es tornen a unir al grup, recuperen l'accés i els seus vots existents a les enquestes actives.

<!-- translation-section: leaving-group -->

## Sortir d'un grup

Per sortir d'un grup, obre **Configuració** a la pàgina del grup i tria **Abandona el grup**.

Sortir del grup té el mateix efecte sobre l'accés al grup i als subgrups que ser eliminat per un admin del grup.

![Acció Abandona el grup a la pàgina de configuració d'Oatmilk Cooperative](member_leave_group.png)

<!-- translation-section: set-title -->

## Estableix un títol

El títol d'un membre mostra el seu rol al grup o l'organització que representa. Tu o un admin del grup podeu establir o canviar el teu títol triant **Estableix un títol** al menú d'accions al costat del teu nom a la pestanya **Membres**.

![Acció Estableix un títol al menú d'un membre](member_set_title.png)

Pots tenir títols diferents en subgrups diferents.

<!-- translation-section: member-email-addresses -->

## Adreces electròniques dels membres

Només els admins del grup poden veure les adreces electròniques dels membres.

Per consultar totes les adreces electròniques dels membres del grup i dels seus subgrups, [exporta les dades del grup](/en/user_manual/groups/data_export) com a fitxer CSV i obre'l amb Microsoft Excel o Google Sheets.

També pots cercar membres per adreça electrònica a la pestanya **Membres** per trobar i gestionar una persona concreta.
