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
  introduction: 13c5088a7208102c
  group-admin: d535abe79b4d64dd
  moderator: 69a0c9f685331a29
  member: 84a5dbb30507270e
  comparing-roles: 0a1d87190448b18e
  group-permissions: 2556b949144c679b
  changing-roles: c7dc37d4f13e43be
title: Rols i permisos
title_source: 17060310ffb1e91b
title_generated: 3b345e57900ff954
source_revision: d93e440de695331315771f8508cf917397c142e9
source_file: docs/help/en/user_manual/groups/settings/permissions.md
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-19'
---

<!-- translation-section: introduction -->

# Rols i permisos

Els grups tenen tres rols: **admin**, **moderador** i **membre**.

<!-- translation-section: group-admin -->

## Admin

Els admins tenen el control complet sobre el grup: configuració, privadesa, permisos, rols, subscripcions, adreces de correu electrònic del directori de membres, pesos dels vots, chatbots, exportació de dades i supressió.

Recomanem tenir almenys dos admins perquè sempre hi hagi algú que pugui gestionar el grup.

<!-- translation-section: moderator -->

## Moderador

Els moderadors sempre poden iniciar fils i enquestes, enviar anuncis, convidar convidats, crear etiquetes i plantilles, i editar, moure, fixar, tancar o eliminar qualsevol fil, comentari o enquesta del grup, fins i tot quan aquests permisos estan desactivats per als membres.

Els moderadors no poden editar la configuració del grup, veure les adreces de correu electrònic dels membres, establir pesos dels vots, gestionar la facturació, exportar o suprimir el grup, ni fer admins o moderadors altres persones.

A **Permisos** més avall, els admins també poden permetre que els moderadors convidin persones, revisin sol·licituds d'accés i eliminin membres. Només els admins poden eliminar admins o altres moderadors.

<!-- translation-section: member -->

## Membre

Els membres llegeixen, comenten i voten als fils i enquestes del grup. Utilitza la configuració de permisos que hi ha a continuació per controlar què poden crear o gestionar els membres.

<!-- translation-section: comparing-roles -->

## Comparació de rols

| Capacitat | Admin | Moderador | Membre |
| --- | --- | --- | --- |
| Editar la configuració del grup, els rols, la facturació, els pesos dels vots, els chatbots, o exportar i suprimir el grup | Sempre | No | No |
| Eliminar admins o moderadors | Sempre | No | No |
| Eliminar membres i cancel·lar invitacions pendents | Sempre | Quan té permís per convidar membres | Només les pròpies invitacions |
| Convidar membres i aprovar sol·licituds d'accés | Sempre | Configurable a continuació | Configurable a continuació |
| Editar, moure, fixar, tancar o eliminar qualsevol fil, comentari o enquesta | Sempre | Sempre | Només als propis fils |
| Iniciar fils i enquestes, enviar anuncis, convidar convidats, crear etiquetes i plantilles | Sempre | Sempre | Configurable a continuació |
| Llegir, comentar i votar als fils i enquestes del grup | Sí | Sí | Sí |

<!-- translation-section: group-permissions -->

## Permisos del grup

A la pàgina del grup, obre **Configuració** i tria **Permisos** per controlar qui pot convidar membres, què poden fer els membres i (en els grups que no són secrets) si les persones que no en són membres poden iniciar discussions.

![Configuració dels permisos del grup](group_group_settings_permissions.png)

Utilitza **Qui pot convidar membres i aprovar sol·licituds** per triar si les invitacions i les sol·licituds d'accés les gestionen **Tots els membres**, **Moderadors i admins del grup** o **Només admins del grup**. Quan els moderadors tenen permís per convidar membres, també poden eliminar membres i cancel·lar invitacions pendents (només els admins poden eliminar admins o moderadors).

Altres permisos controlen si els membres poden:

- Convidar convidats
- Notificar tothom del grup sobre un fil o fent `@mentioning` al grup (els autors d'enquestes sempre poden convidar i notificar els votants a les enquestes que inicien)
- Crear subgrups
- Iniciar i gestionar discussions
- Crear i gestionar etiquetes
- Editar o suprimir comentaris quan la configuració ho permet
- Iniciar propostes i enquestes
- Crear plantilles de discussió i d'enquesta

En els grups que no són secrets, els admins també poden permetre que les persones que no en són membres iniciïn discussions. Una persona que no és membre i inicia una discussió es converteix en convidada d'aquell fil, però no es converteix en membre del grup ni obté accés a altres discussions privades.

L'opció **Els administradors poden editar els comentaris dels membres** permet als admins editar contingut escrit pels membres. Activa-la només si el teu grup ha acordat que els admins han de poder modificar els comentaris dels membres.

<!-- translation-section: changing-roles -->

## Canviar el rol d'un membre

Per canviar el rol d'algú, obre la pestanya **Membres** a la pàgina del grup, selecciona un o més membres fent clic als seus avatars i tria **Rol → Admin**, **Moderador** o **Membre**. Un grup ha de mantenir com a mínim un admin.

Els admins i els moderadors també poden seleccionar el seu propi avatar i obrir **Rol** per baixar a un rol inferior. En un subgrup que no és secret, un admin del grup principal que s'uneix al subgrup pot seleccionar el seu propi avatar i triar **Rol → Admin** per convertir-se en admin del subgrup.
