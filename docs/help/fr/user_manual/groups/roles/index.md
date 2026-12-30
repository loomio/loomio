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
  introduction: 9b5d65631f8a7675
  group-admin: 19444a61476bca7a
  moderator: 8968e3b58042973c
  member: 7e7293d6ff7b0c86
  thread-admin: 81d89270cf83247a
  guest: 3666c47395f87024
  comparing-roles: 955aa703caab8ac1
  changing-roles: 84609a5df026ebde
title: Rôles
title_source: c25337055464f8d3
title_generated: 7fd503a3298f18de
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-30'
source_revision: 5afc0e1e6af2d772c11f3fd94efc0a183d7c61af
source_file: docs/help/en/user_manual/groups/roles/index.md
---

<!-- translation-section: introduction -->

# Rôles du groupe

Les groupes comportent trois rôles d'adhésion : **administrateur de groupe**, **modérateur** et **membre**. Les discussions et sondages individuels peuvent également impliquer des **administrateurs de fil** (qui gèrent un seul fil) et des **invités** (des personnes non membres invitées à un fil ou un sondage spécifique). Les rôles vous permettent de partager les responsabilités d'animation et de modération sans donner à tout le monde un contrôle administratif complet sur le groupe.

Utilisez les [Permissions du groupe](/en/user_manual/groups/settings/permissions) conjointement avec les rôles pour configurer ce que les membres ordinaires peuvent faire et si les modérateurs peuvent gérer les adhésions.

<!-- translation-section: group-admin -->

## Administrateur de groupe

Les administrateurs de groupe ont un contrôle total sur le groupe : profil, confidentialité, permissions, fonctionnalités, abonnements, rôles, suppression de membres, adresses e-mail de l'annuaire des membres, poids des votes, électeurs délégués, sous-groupes, intégrations de messagerie instantanée, exportation des données et suppression du groupe. Les administrateurs du groupe parent gèrent également les tags de catégorie de l'organisation.

Les administrateurs de groupe disposent également de toutes les capacités des modérateurs et des administrateurs de fil sur chaque fil et sondage du groupe. Nous vous recommandons d'avoir au moins deux administrateurs de groupe afin que quelqu'un puisse toujours gérer le groupe.

<!-- translation-section: moderator -->

## Modérateur

Les modérateurs assurent l'animation et la modération quotidiennes dans l'ensemble du groupe. Ils disposent d'un accès d'**administrateur de fil** sur chaque fil et sondage du groupe, et peuvent toujours lancer des discussions et des sondages, notifier tous les membres du groupe, inviter des invités (lorsque l'abonnement du groupe prend en charge les invités), créer des tags lors de l'ajout de tags à des éléments, ainsi que créer, modifier, masquer ou supprimer des modèles personnalisés de discussion et de sondage — même lorsque ces permissions sont désactivées pour les membres.

Les modérateurs ne peuvent pas modifier les paramètres du groupe, la confidentialité, les permissions, les rôles, les abonnements, les électeurs délégués, les poids des votes ou les intégrations de messagerie instantanée ; consulter les adresses e-mail des membres ; renvoyer des invitations en attente ; exporter ou supprimer le groupe ; réorganiser les modèles ou masquer les modèles de sondage intégrés par défaut ; ni renommer, recolorer, fusionner ou supprimer les tags de catégorie. Les modérateurs ne peuvent pas non plus créer de sous-groupes à moins que l'option [Les membres peuvent créer des sous-groupes](/en/user_manual/groups/settings/permissions#members-can-create-subgroups) ne soit activée, et les modérateurs du groupe parent ne disposent d'aucun accès privilégié dans les sous-groupes.

Les modérateurs peuvent rejeter, restaurer ou supprimer définitivement n'importe quel commentaire dans un fil non verrouillé. Ils ne peuvent modifier le commentaire d'une autre personne que lorsque l'option [Les administrateurs peuvent modifier les commentaires des membres](/en/user_manual/groups/settings/permissions#admins-can-edit-members-comments) est activée.

Dans [Qui peut inviter des membres et approuver les demandes](/en/user_manual/groups/settings/permissions#who-can-invite-members-and-approve-requests), les administrateurs de groupe peuvent également autoriser les modérateurs à inviter des personnes, examiner les demandes d'adhésion, retirer des membres ordinaires et annuler des invitations en attente. Seuls les administrateurs de groupe peuvent retirer des administrateurs de groupe ou d'autres modérateurs.

<!-- translation-section: member -->

## Membre

Les membres lisent, commentent et votent dans les fils et sondages du groupe. Utilisez les [Permissions du groupe](/en/user_manual/groups/settings/permissions) pour contrôler ce que les membres peuvent créer ou gérer, comme lancer des discussions, lancer des sondages, notifier tous les membres du groupe, inviter des invités ou créer des tags et des modèles.

<!-- translation-section: thread-admin -->

## Administrateur de fil

Un **administrateur de fil** gère une seule discussion ou un seul sondage sans détenir de rôle à l'échelle du groupe. Lancer un fil fait de vous un administrateur de fil sur ce fil, et les administrateurs de groupe, les modérateurs ou les administrateurs de fil existants peuvent promouvoir d'autres participants au rôle d'administrateur de fil depuis la liste des membres du fil.

Les administrateurs de fil peuvent modifier les paramètres du fil, épingler, déplacer, verrouiller, déverrouiller ou supprimer ce fil, déplacer des éléments entre les fils qu'ils administrent, retirer des invités, gérer les sondages dans le fil, et rejeter, restaurer ou supprimer définitivement les commentaires qu'il contient (et modifier les commentaires d'autres personnes lorsque l'option [Les administrateurs peuvent modifier les commentaires des membres](/en/user_manual/groups/settings/permissions#admins-can-edit-members-comments) est activée).

Si vous souhaitez uniquement qu'une personne anime une discussion ou un sondage spécifique plutôt que l'ensemble du groupe, nommez-la administrateur de fil sur ce fil plutôt que modérateur.

<!-- translation-section: guest -->

## Invité

Un **invité** est une personne extérieure au groupe qui est invitée à une discussion ou un sondage spécifique — ou qui lance une discussion lorsque l'option [Les non-membres peuvent lancer des discussions](/en/user_manual/groups/settings/permissions#non-members-can-start-discussions) est activée. Inviter des invités à un fil ou un sondage du groupe nécessite un abonnement qui prend en charge l'accès invité et dépend de l'option [Les membres peuvent inviter des invités](/en/user_manual/groups/settings/permissions#members-can-invite-guests).

Les invités peuvent lire le fil (y compris les commentaires antérieurs), publier des commentaires et des réponses, et voter dans les sondages auxquels ils sont invités (y compris les sondages ouverts configurés pour attribuer un vote aux nouveaux membres du fil). Leur possibilité de modifier ou de supprimer définitivement leurs propres commentaires suit les permissions de commentaire du groupe.

Les invités ne deviennent pas membres du groupe, ne peuvent pas voir d'autres fils privés ni l'annuaire des membres du groupe, et ne peuvent pas inviter de personnes, notifier l'ensemble du groupe, créer de tags ni lancer de sondages (sauf s'ils sont nommés administrateurs de fil sur ce fil). Les administrateurs de groupe, les modérateurs et les administrateurs de fil peuvent retirer un invité d'un fil à tout moment. Voir [Inviter des personnes à une discussion](/en/user_manual/discussions/inviting_people#what-guests-can-do).

<!-- translation-section: comparing-roles -->

## Comparaison des rôles

| Capacité | Administrateur de groupe | Modérateur | Membre | Invité |
| --- | --- | --- | --- | --- |
| Modifier les paramètres du groupe, les rôles, la facturation, les poids des votes, les délégués, les intégrations de messagerie instantanée, ou exporter et supprimer le groupe | Toujours | Non | Non | Non |
| Renommer, recolorer, fusionner ou supprimer des tags de catégorie | Administrateur du groupe parent | Non | Non | Non |
| Créer des sous-groupes | Toujours | Configurable dans [Permissions du groupe](/en/user_manual/groups/settings/permissions#members-can-create-subgroups) | Configurable dans [Permissions du groupe](/en/user_manual/groups/settings/permissions#members-can-create-subgroups) | Non |
| Retirer des administrateurs de groupe ou des modérateurs | Toujours | Non | Non | Non |
| Retirer des membres ordinaires et annuler des invitations en attente | Toujours | Lorsqu'autorisé à inviter des membres | Ses propres invitations en attente uniquement | Non |
| Inviter des membres et examiner les demandes d'adhésion | Toujours | Configurable dans [Permissions du groupe](/en/user_manual/groups/settings/permissions#who-can-invite-members-and-approve-requests) | Configurable dans [Permissions du groupe](/en/user_manual/groups/settings/permissions#who-can-invite-members-and-approve-requests) | Non |
| Épingler, déplacer, verrouiller ou supprimer des fils, gérer des sondages, et rejeter ou supprimer des commentaires | Toujours | Toujours | Administrateurs de fil uniquement (y compris les fils que vous lancez) | Administrateurs de fil uniquement |
| Modifier les commentaires d'une autre personne | Lorsque [Les administrateurs peuvent modifier les commentaires des membres](/en/user_manual/groups/settings/permissions#admins-can-edit-members-comments) est activé | Lorsque [Les administrateurs peuvent modifier les commentaires des membres](/en/user_manual/groups/settings/permissions#admins-can-edit-members-comments) est activé | Administrateurs de fil uniquement, lorsque le paramètre est activé | Administrateurs de fil uniquement, lorsque le paramètre est activé |
| Lancer des fils et des sondages, notifier tous les membres du groupe, inviter des invités, créer des tags et des modèles personnalisés | Toujours | Toujours | Configurable dans [Permissions du groupe](/en/user_manual/groups/settings/permissions) | Non (sauf les sondages si administrateur de fil) |
| Lire, commenter et voter | Tous les fils et sondages du groupe | Tous les fils et sondages du groupe | Tous les fils et sondages du groupe | Fils et sondages auxquels il est invité uniquement |

<!-- translation-section: changing-roles -->

## Modifier le rôle d'un membre

Pour modifier le rôle d'une personne, ouvrez l'onglet **Membres** sur la page du groupe, sélectionnez **Actions** (ou cliquez sur les avatars des membres), choisissez un ou plusieurs membres, puis sélectionnez **Rôle → Admin**, **Modérateur** ou **Membre**. Un groupe doit conserver au moins un administrateur de groupe.

Les administrateurs de groupe et les modérateurs peuvent également se sélectionner eux-mêmes et ouvrir **Rôle** pour passer à un rôle inférieur. Dans un sous-groupe non secret, un administrateur du groupe parent qui rejoint le sous-groupe peut se sélectionner lui-même et choisir **Rôle → Admin** pour devenir administrateur du sous-groupe.
