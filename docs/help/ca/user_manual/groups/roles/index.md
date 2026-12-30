---
sections:
  introduction: b6d629c0efab9558
  group-admin: 0b970a093d95bb70
  moderator: a09bae09a70e439a
  member: 174ae139773e17fb
  thread-admin: 42e588cfeaf9772b
  guest: b8651460ac9a5dc3
  comparing-roles: 39d7af57bcb956a7
  changing-roles: 312b5c692e5bf121
generated:
  introduction: c4fba1ff0e96b624
  group-admin: 3f5e6bee20592fb1
  moderator: af2aa2905767c91e
  member: 7d88d8ca12e7d66d
  thread-admin: 362a972d64beffd7
  guest: 373a7906c508a845
  comparing-roles: f724d996d11ee92d
  changing-roles: 46409744adbfc1b8
title: Rols
title_source: c25337055464f8d3
title_generated: f86c8c257373db75
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-30'
source_revision: 5afc0e1e6af2d772c11f3fd94efc0a183d7c61af
source_file: docs/help/en/user_manual/groups/roles/index.md
---

<!-- translation-section: introduction -->

# Rols del grup

Els grups tenen tres rols de pertinença: **admin del grup**, **moderador** i **membre**. Les discussions i enquestes individuals també poden incloure **admins del fil** (que gestionen un sol fil) i **convidats** (persones que no són membres convidades a un fil o enquesta concret). Els rols et permeten compartir les responsabilitats de facilitació i moderació sense donar a tothom el control administratiu complet sobre el grup.

Utilitza [Permisos del grup](/en/user_manual/groups/settings/permissions) juntament amb els rols per configurar què poden fer els membres normals i si els moderadors poden gestionar els membres.

<!-- translation-section: group-admin -->

## Admin del grup

Els admins del grup tenen control total sobre el grup: perfil, privadesa, permisos, funcions, subscripcions, rols, eliminació de membres, adreces de correu electrònic del directori de membres, pesos del vot, votants delegats, subgrups, integracions de xat, exportació de dades i eliminació del grup. Els admins del grup principal també gestionen les etiquetes de categoria de l'organització.

Els admins del grup també tenen totes les capacitats de moderador i d'admin del fil en cada fil i enquesta del grup. Recomanem tenir almenys dos admins del grup perquè sempre hi hagi algú que pugui gestionar el grup.

<!-- translation-section: moderator -->

## Moderador

Els moderadors s'encarreguen de la facilitació i moderació diàries a tot el grup. Tenen accés d'**admin del fil** en cada fil i enquesta del grup, i sempre poden iniciar discussions i enquestes, notificar tothom al grup, convidar convidats (quan el pla del grup admet convidats), crear etiquetes mentre etiqueten elements, i crear, editar, amagar o suprimir plantilles personalitzades de discussions i enquestes, fins i tot quan aquests permisos estan desactivats per als membres.

Els moderadors no poden editar la configuració del grup, la privadesa, els permisos, els rols, les subscripcions, els votants delegats, els pesos del vot ni les integracions de xat; veure les adreces de correu electrònic dels membres; reenviar invitacions pendents; exportar o suprimir el grup; reordenar plantilles ni amagar plantilles d'enquesta predeterminades integrades; ni canviar el nom, canviar el color, fusionar o suprimir etiquetes de categoria. Els moderadors tampoc poden crear subgrups llevat que [Els membres poden crear subgrups](/en/user_manual/groups/settings/permissions#members-can-create-subgroups) estigui activat, i els moderadors del grup principal no tenen accés elevat als subgrups.

Els moderadors poden descartar, restaurar o suprimir permanentment qualsevol comentari en un fil desbloquejat. Només poden editar el comentari d'una altra persona quan [Els admins poden editar els comentaris dels membres](/en/user_manual/groups/settings/permissions#admins-can-edit-members-comments) està activat.

A [Qui pot convidar membres i aprovar sol·licituds](/en/user_manual/groups/settings/permissions#who-can-invite-members-and-approve-requests), els admins del grup també poden permetre que els moderadors convidin persones, revisin sol·licituds d'accés, eliminin membres normals i cancel·lin invitacions pendents. Només els admins del grup poden eliminar admins del grup o altres moderadors.

<!-- translation-section: member -->

## Membre

Els membres llegeixen, comenten i voten als fils i enquestes del grup. Utilitza [Permisos del grup](/en/user_manual/groups/settings/permissions) per controlar què poden crear o gestionar els membres, com ara iniciar discussions, iniciar enquestes, notificar tothom al grup, convidar convidats o crear etiquetes i plantilles.

<!-- translation-section: thread-admin -->

## Admin del fil

Un **admin del fil** gestiona una sola discussió o enquesta sense tenir un rol a tot el grup. Iniciar un fil et converteix en admin del fil d'aquest fil, i els admins del grup, els moderadors o els admins del fil existents poden promoure altres participants a admin del fil des de la llista de membres del fil.

Els admins del fil poden canviar la configuració del fil, fixar, moure, bloquejar, desbloquejar o suprimir aquest fil, moure elements entre fils que administren, eliminar convidats, gestionar enquestes del fil i descartar, restaurar o suprimir permanentment comentaris que hi hagi (i editar comentaris d'altres persones quan [Els admins poden editar els comentaris dels membres](/en/user_manual/groups/settings/permissions#admins-can-edit-members-comments) està activat).

Si només vols que algú faciliti una discussió o enquesta concreta en lloc de tot el grup, fes-lo admin del fil en aquest fil en lloc de moderador.

<!-- translation-section: guest -->

## Convidat

Un **convidat** és algú extern al grup que és convidat a una discussió o enquesta concreta, o que inicia una discussió quan [Les persones que no són membres poden iniciar discussions](/en/user_manual/groups/settings/permissions#non-members-can-start-discussions) està activat. Convidar convidats a un fil o enquesta del grup requereix un pla que admeti l'accés de convidats i depèn de [Els membres poden convidar convidats](/en/user_manual/groups/settings/permissions#members-can-invite-guests).

Els convidats poden llegir el fil (inclosos els comentaris anteriors), publicar comentaris i respostes, i votar a les enquestes a les quals estan convidats (incloses les enquestes obertes configurades per emetre vots als nous membres del fil). La seva capacitat per editar o suprimir permanentment els seus propis comentaris segueix els permisos de comentaris del grup.

Els convidats no es converteixen en membres del grup, no poden veure altres fils privats ni el directori de membres del grup, i no poden convidar persones, notificar tot el grup, crear etiquetes ni iniciar enquestes (llevat que se'ls faci admin del fil en aquest fil). Els admins del grup, els moderadors i els admins del fil poden eliminar un convidat d'un fil en qualsevol moment. Consulta [Convidar persones a una discussió](/en/user_manual/discussions/inviting_people#what-guests-can-do).

<!-- translation-section: comparing-roles -->

## Comparació de rols

| Capacitat | Admin del grup | Moderador | Membre | Convidat |
| --- | --- | --- | --- | --- |
| Editar la configuració del grup, els rols, la facturació, els pesos del vot, els delegats, les integracions de xat, o exportar i suprimir el grup | Sempre | No | No | No |
| Canviar el nom, canviar el color, fusionar o suprimir etiquetes de categoria | Admin del grup principal | No | No | No |
| Crear subgrups | Sempre | Configurable a [Permisos del grup](/en/user_manual/groups/settings/permissions#members-can-create-subgroups) | Configurable a [Permisos del grup](/en/user_manual/groups/settings/permissions#members-can-create-subgroups) | No |
| Eliminar admins del grup o moderadors | Sempre | No | No | No |
| Eliminar membres normals i cancel·lar invitacions pendents | Sempre | Quan té permís per convidar membres | Només les pròpies invitacions pendents | No |
| Convidar membres i revisar sol·licituds d'accés | Sempre | Configurable a [Permisos del grup](/en/user_manual/groups/settings/permissions#who-can-invite-members-and-approve-requests) | Configurable a [Permisos del grup](/en/user_manual/groups/settings/permissions#who-can-invite-members-and-approve-requests) | No |
| Fixar, moure, bloquejar o suprimir fils, gestionar enquestes i descartar o suprimir comentaris | Sempre | Sempre | Només admins del fil (inclosos els fils que inicies) | Només admins del fil |
| Editar comentaris d'una altra persona | Quan [Els admins poden editar els comentaris dels membres](/en/user_manual/groups/settings/permissions#admins-can-edit-members-comments) està activat | Quan [Els admins poden editar els comentaris dels membres](/en/user_manual/groups/settings/permissions#admins-can-edit-members-comments) està activat | Només admins del fil, quan l'opció està activada | Només admins del fil, quan l'opció està activada |
| Iniciar fils i enquestes, notificar tothom al grup, convidar convidats, crear etiquetes i plantilles personalitzades | Sempre | Sempre | Configurable a [Permisos del grup](/en/user_manual/groups/settings/permissions) | No (excepte enquestes si és admin del fil) |
| Llegir, comentar i votar | Tots els fils i enquestes del grup | Tots els fils i enquestes del grup | Tots els fils i enquestes del grup | Només fils i enquestes als quals està convidat |

<!-- translation-section: changing-roles -->

## Canviar el rol d'un membre

Per canviar el rol d'algú, obre la pestanya **Membres** a la pàgina del grup, selecciona **Accions** (o fes clic als avatars dels membres), tria un o més membres i selecciona **Rol → Admin**, **Moderador** o **Membre**. Un grup ha de mantenir almenys un admin del grup.

Els admins del grup i els moderadors també poden seleccionar-se a si mateixos i obrir **Rol** per baixar a un rol inferior. En un subgrup no secret, un admin del grup principal que s'uneixi al subgrup pot seleccionar-se a si mateix i triar **Rol → Admin** per convertir-se en admin del subgrup.
