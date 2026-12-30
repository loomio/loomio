---
sections:
  introduction: a826c12fd0d4284a
  who-can-invite-members-and-approve-requests: 2df007227ac7685d
  members-can-invite-guests: a064bf66b26ea1ec
  members-can-notify-everyone-in-the-group: c18e3e53e2919589
  members-can-create-subgroups: 00b7d8553ef25b34
  members-can-start-new-discussions: dad4a05b48ba5a51
  non-members-can-start-discussions: 7bbef13f5220e866
  members-can-manage-discussions-and-comments: aa167ad7c75f11b8
  members-can-create-tags: 2a01490a6f01139b
  members-can-edit-their-own-comments: '1707441813826452'
  members-can-delete-their-own-comments: 15a15ebcf8ad0745
  members-can-start-polls: b482945ad12f9ffb
  members-can-create-templates: de15c1f17c2d773f
  admins-can-edit-members-comments: 32b95a3a358558a2
  parent-group-members-can-see-private-threads: '028f2b471f23fd71'
generated:
  introduction: d4f6beaf329cc7a3
  who-can-invite-members-and-approve-requests: 2af3d7a7e9b16df6
  members-can-invite-guests: c0e95289e473dcf0
  members-can-notify-everyone-in-the-group: b04fbb85fa16f8c7
  members-can-create-subgroups: eacdd40ec19d5318
  members-can-start-new-discussions: abdc8f4879dd7c0d
  non-members-can-start-discussions: 7264ddc94c2322fe
  members-can-manage-discussions-and-comments: 478d176ecabba79c
  members-can-create-tags: 2c14bf26f69be74a
  members-can-edit-their-own-comments: d8c2a026a4b40701
  members-can-delete-their-own-comments: 1f79632e25b7b7e1
  members-can-start-polls: 06707e2d7c095e67
  members-can-create-templates: bd02e8743879c3f4
  admins-can-edit-members-comments: dd4668b35640f648
  parent-group-members-can-see-private-threads: 25010b8684076fb6
title: Permisos
title_source: abccc78cc93c0793
title_generated: e8d94ecbab5499b1
source_revision: e644eea096d1edab6d0ad75029c649f2f098772c
source_file: docs/help/en/user_manual/groups/settings/permissions.md
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-30'
---

<!-- translation-section: introduction -->

# Permisos del grup

Els permisos del grup controlen qui pot convidar membres, què poden crear o gestionar els membres i (en els grups que no són secrets) si les persones que no en són membres poden iniciar discussions. A la pàgina del grup, obre **Configuració** i tria **Permisos**.

![Configuració dels permisos del grup](group_group_settings_permissions.png)

Els admins del grup mantenen sempre l'accés complet de gestió, i els moderadors mantenen sempre l'accés de facilitació i moderació de fils. Consulta [Rols del grup](/en/user_manual/groups/roles) per comparar els rols d'**admin del grup**, **moderador**, **membre**, **admin del fil** i **convidat**.

<!-- translation-section: who-can-invite-members-and-approve-requests -->

## Qui pot convidar membres i aprovar sol·licituds

Controla qui pot convidar persones noves a unir-se al grup, compartir o restablir l'enllaç d'invitació reutilitzable del grup i aprovar, rebutjar o ignorar sol·licituds d'unió:

- **Només admins del grup:** Només els admins del grup poden convidar membres i revisar sol·licituds d'unió.
- **Moderadors i admins del grup:** Els moderadors també poden convidar membres, revisar sol·licituds d'unió, eliminar membres habituals i cancel·lar qualsevol invitació pendent. Només els admins del grup poden eliminar admins del grup o altres moderadors, reenviar invitacions pendents o veure l'historial d'enviaments d'invitacions.
- **Tots els membres:** Qualsevol membre pot convidar persones noves, revisar sol·licituds d'unió i cancel·lar les invitacions pendents que hagi enviat. Els moderadors també poden eliminar membres habituals i cancel·lar qualsevol invitació pendent.

Consulta [Membres](/en/user_manual/groups/member_management) per als fluxos d'invitació i de sol·licituds d'unió.

<!-- translation-section: members-can-invite-guests -->

## Els membres poden convidar convidats

Permet als membres convidar persones externes al grup com a convidats a discussions o enquestes concretes quan el pla del grup admet l'accés de convidats. Els convidats només poden participar als fils o enquestes als quals han estat convidats i no poden veure altres discussions privades del grup.

Els admins del grup i els moderadors sempre poden convidar convidats quan el pla ho admet. Consulta [Convidat](/en/user_manual/groups/roles#guest) i [Convidar persones a una discussió](/en/user_manual/discussions/inviting_people#what-guests-can-do).

<!-- translation-section: members-can-notify-everyone-in-the-group -->

## Els membres poden notificar tothom al grup

Permet als membres notificar tothom al grup en iniciar o editar una discussió, en utilitzar **Convida gent** en un fil o en fer `@mentioning` al grup en un comentari. Els admins del grup i els moderadors sempre poden notificar el grup.

Aquesta configuració no s'aplica a les enquestes: qualsevol persona que pugui iniciar una enquesta pot convidar i notificar votants en aquella enquesta.

<!-- translation-section: members-can-create-subgroups -->

## Els membres poden crear subgrups

Només disponible als grups principals. Permet als membres i moderadors crear subgrups nous dins del grup principal i convertir-se en admins del grup dels subgrups que creïn. Quan està desactivat, només els admins del grup principal poden crear subgrups. Consulta [Subgrups](/en/user_manual/groups/subgroups).

<!-- translation-section: members-can-start-new-discussions -->

## Els membres poden iniciar discussions noves

Permet als membres iniciar discussions noves al grup i moure fils cap al grup des d'un altre lloc. Quan està desactivat, només els admins del grup i els moderadors poden iniciar discussions noves, mentre que els membres encara poden llegir, comentar i votar als fils existents.

<!-- translation-section: non-members-can-start-discussions -->

## Les persones que no són membres poden iniciar discussions

Només disponible en grups oberts i tancats (no disponible per a grups secrets). Permet als usuaris de Loomio amb sessió iniciada que no pertanyen al grup iniciar una discussió utilitzant una de les plantilles de discussió del grup. La persona que envia la proposta s'uneix a aquell fil com a convidat sense convertir-se en membre del grup ni obtenir accés a altres discussions privades. Consulta [Recollir enviaments privats](/en/user_manual/discussions/private_submissions).

<!-- translation-section: members-can-manage-discussions-and-comments -->

## Els membres poden gestionar discussions i comentaris

Permet als membres editar el títol i el context de qualsevol discussió no bloquejada del grup, aplicar o eliminar etiquetes de categoria a qualsevol fil, comentari, enquesta o conclusió, i compartir o editar conclusions en enquestes tancades.

Fixar, moure, bloquejar, desbloquejar o eliminar fils, canviar la configuració dels fils, moure elements entre fils i descartar o eliminar comentaris d'altres persones continua restringit als admins del grup, moderadors i [admins del fil](/en/user_manual/groups/roles#thread-admin).

<!-- translation-section: members-can-create-tags -->

## Els membres poden crear etiquetes

Permet als membres crear etiquetes de categoria noves en etiquetar fils, enquestes, conclusions o comentaris. Quan està desactivat, els membres només poden aplicar etiquetes existents de l'organització i etiquetes predeterminades de les plantilles del grup, mentre que els admins del grup i els moderadors encara poden crear etiquetes mentre etiqueten.

Canviar el nom, canviar el color, combinar i eliminar etiquetes de l'organització està sempre restringit als admins del grup principal. Consulta [Etiquetes de categoria](/en/user_manual/discussions/tags).

<!-- translation-section: members-can-edit-their-own-comments -->

## Els membres poden editar els seus propis comentaris

Permet als membres editar els seus propis comentaris en fils no bloquejats en qualsevol moment, mantenint un historial de revisions de cada canvi. Desactiva-ho si el teu grup vol que els comentaris es mantinguin inalterats un cop publicats. Consulta [Comentaris](/en/user_manual/discussions/comments#edit-a-comment-and-view-changes).

<!-- translation-section: members-can-delete-their-own-comments -->

## Els membres poden eliminar els seus propis comentaris

Permet als membres eliminar permanentment els seus propis comentaris descartats quan ningú no hi ha respost. Fins i tot quan està desactivat, els membres encara poden descartar i restaurar els seus propis comentaris, i els admins del grup, moderadors i admins del fil poden eliminar permanentment qualsevol comentari descartat sense respostes. Consulta [Comentaris](/en/user_manual/discussions/comments#discard-restore-or-delete-a-comment).

<!-- translation-section: members-can-start-polls -->

## Els membres poden iniciar enquestes

Permet als membres iniciar propostes i enquestes dins de les discussions del grup o directament al grup. Els admins del grup, els moderadors i els admins del fil (dins dels seus fils) sempre poden iniciar enquestes.

<!-- translation-section: members-can-create-templates -->

## Els membres poden crear plantilles

Permet als membres crear plantilles de discussió i d'enquesta —incloent-hi desar una discussió o una enquesta existent com a plantilla— i editar, amagar o eliminar les plantilles que han creat. Els admins del grup i els moderadors sempre poden crear i gestionar plantilles personalitzades, mentre que només els admins del grup poden reordenar les plantilles o amagar les plantilles d'enquesta predeterminades integrades. Consulta [Plantilles de discussió](/en/user_manual/discussions/templates) i [Plantilles d'enquesta](/en/user_manual/polls/poll_templates).

<!-- translation-section: admins-can-edit-members-comments -->

## Els admins poden editar els comentaris dels membres

Permet als admins del grup, als moderadors i als admins del fil editar els comentaris escrits per altres persones en fils desbloquejats, i cada canvi queda registrat a l'historial d'edició del comentari. Desactiva aquesta opció si el teu grup acorda que només l'autor original hauria de poder editar el text del seu comentari.

Encara que estigui desactivada, els admins del grup, els moderadors i els admins del fil poden continuar descartant, restaurant o eliminant comentaris.

<!-- translation-section: parent-group-members-can-see-private-threads -->

## Els membres del grup principal poden veure els fils privats

Disponible en subgrups amb privadesa **Tancat** o **Visible al grup principal**. Permet als membres del grup principal llegir els fils privats i les enquestes del subgrup sense unir-se al subgrup. Els lectors del grup principal no es converteixen en membres del subgrup ni obtenen drets per comentar o votar tret que se'ls convidi. Consulta [Subgrups](/en/user_manual/groups/subgroups#permissions).
