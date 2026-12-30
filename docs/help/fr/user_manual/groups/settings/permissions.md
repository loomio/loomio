---
title: Permissions
source_revision: e644eea096d1edab6d0ad75029c649f2f098772c
source_file: docs/help/en/user_manual/groups/settings/permissions.md
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-30'
sections:
  introduction: a826c12fd0d4284a
  who-can-invite-members-and-approve-requests: 2df007227ac7685d
  members-can-invite-guests: a064bf66b26ea1ec
  members-can-create-subgroups: 00b7d8553ef25b34
  members-can-start-new-discussions: dad4a05b48ba5a51
  non-members-can-start-discussions: 7bbef13f5220e866
  members-can-manage-discussions-and-comments: aa167ad7c75f11b8
  members-can-create-tags: 2a01490a6f01139b
  members-can-edit-their-own-comments: '1707441813826452'
  members-can-delete-their-own-comments: 15a15ebcf8ad0745
  members-can-start-polls: b482945ad12f9ffb
  members-can-notify-everyone-in-the-group: c18e3e53e2919589
  members-can-create-templates: de15c1f17c2d773f
  admins-can-edit-members-comments: 32b95a3a358558a2
  parent-group-members-can-see-private-threads: '028f2b471f23fd71'
generated:
  introduction: 53db7686adc3e625
  who-can-invite-members-and-approve-requests: d43e68666c7bff33
  members-can-invite-guests: f5c95896cf114664
  members-can-create-subgroups: 72e10706c1f3dcef
  members-can-start-new-discussions: d6e1a29776699ba7
  non-members-can-start-discussions: 67b01fa9f541ab83
  members-can-manage-discussions-and-comments: 2407ee221752411e
  members-can-create-tags: 8809e6a07f3b491c
  members-can-edit-their-own-comments: 5accd09793fe2cd2
  members-can-delete-their-own-comments: 25382a5f1f7202ee
  members-can-start-polls: c2faaddbeebc8848
  members-can-notify-everyone-in-the-group: 0a9a78d02a4cbca6
  members-can-create-templates: b8b10f278b0d5931
  admins-can-edit-members-comments: ed0bbc9d7e30a422
  parent-group-members-can-see-private-threads: 42f2e39aa1356ebf
title_source: abccc78cc93c0793
title_generated: abccc78cc93c0793
---

<!-- translation-section: introduction -->

# Permissions du groupe

Les permissions du groupe déterminent qui peut inviter des membres, ce que les membres peuvent créer ou gérer et (pour les groupes non secrets) si les personnes extérieures au groupe peuvent lancer des discussions. Sur la page du groupe, ouvrez **Paramètres** et choisissez **Permissions**.

![Paramètres de permissions du groupe](group_group_settings_permissions.png)

Les administrateurs du groupe conservent toujours un accès complet à la gestion, et les modérateurs conservent toujours un accès à l'animation et à la modération des fils. Consultez [Rôles du groupe](/en/user_manual/groups/roles) pour comparer les rôles **administrateur de groupe**, **modérateur**, **membre**, **administrateur de fil** et **invité**.

<!-- translation-section: who-can-invite-members-and-approve-requests -->

## Qui peut inviter des membres et approuver les demandes

Détermine qui peut inviter de nouvelles personnes à rejoindre le groupe, partager ou réinitialiser le lien d'invitation réutilisable du groupe, et approuver, refuser ou ignorer les demandes d'adhésion :

- **Administrateurs du groupe uniquement :** seuls les administrateurs du groupe peuvent inviter des membres et examiner les demandes d'adhésion.
- **Modérateurs et administrateurs du groupe :** les modérateurs peuvent également inviter des membres, examiner les demandes d'adhésion, retirer des membres ordinaires et annuler toute invitation en attente. Seuls les administrateurs du groupe peuvent retirer des administrateurs du groupe ou d'autres modérateurs, renvoyer des invitations en attente ou consulter l'historique d'envoi des invitations.
- **Tous les membres :** tout membre peut inviter de nouvelles personnes, examiner les demandes d'adhésion et annuler les invitations en attente qu'il a envoyées. Les modérateurs peuvent également retirer des membres ordinaires et annuler toute invitation en attente.

Consultez [Membres](/en/user_manual/groups/member_management) pour les processus d'invitation et de demande d'adhésion.

<!-- translation-section: members-can-invite-guests -->

## Les membres peuvent inviter des invités

Permet aux membres d'inviter des personnes extérieures au groupe en tant qu'invités à des discussions ou des sondages spécifiques lorsque le forfait du groupe prend en charge l'accès invité. Les invités peuvent participer uniquement aux fils ou aux sondages auxquels ils sont invités et ne peuvent pas voir les autres discussions privées du groupe.

Les administrateurs du groupe et les modérateurs peuvent toujours inviter des invités lorsque le forfait le permet. Consultez [Invité](/en/user_manual/groups/roles#guest) et [Inviter des personnes à une discussion](/en/user_manual/discussions/inviting_people#what-guests-can-do).

<!-- translation-section: members-can-notify-everyone-in-the-group -->

## Les membres peuvent notifier tout le monde dans le groupe

Permet aux membres de notifier tout le monde dans le groupe lors du démarrage ou de la modification d'une discussion, en utilisant **Inviter des personnes** sur un fil, ou en mentionnant le groupe (`@mentioning`) dans un commentaire. Les administrateurs du groupe et les modérateurs peuvent toujours notifier le groupe.

Ce paramètre ne s'applique pas aux sondages : toute personne pouvant démarrer un sondage peut inviter et notifier les électeurs de ce sondage.

<!-- translation-section: members-can-create-subgroups -->

## Les membres peuvent créer des sous-groupes

Disponible uniquement dans les groupes parents. Permet aux membres et aux modérateurs de créer de nouveaux sous-groupes sous le groupe parent et de devenir administrateurs de groupe des sous-groupes qu'ils créent. Lorsque cette option est désactivée, seuls les administrateurs du groupe parent peuvent créer des sous-groupes. Consultez [Sous-groupes](/en/user_manual/groups/subgroups).

<!-- translation-section: members-can-start-new-discussions -->

## Les membres peuvent lancer de nouvelles discussions

Permet aux membres de lancer de nouvelles discussions dans le groupe et de déplacer des fils vers le groupe depuis ailleurs. Lorsque cette option est désactivée, seuls les administrateurs du groupe et les modérateurs peuvent lancer de nouvelles discussions, tandis que les membres peuvent toujours lire, commenter et voter dans les fils existants.

<!-- translation-section: non-members-can-start-discussions -->

## Les non-membres peuvent lancer des discussions

Disponible uniquement dans les groupes ouverts et fermés (indisponible pour les groupes secrets). Permet aux utilisateurs Loomio connectés extérieurs au groupe de lancer une discussion à l'aide de l'un des modèles de discussion du groupe. L'auteur rejoint ce fil en tant qu'invité sans devenir membre du groupe ni obtenir l'accès aux autres discussions privées. Consultez [Recueillir des soumissions privées](/en/user_manual/discussions/private_submissions).

<!-- translation-section: members-can-manage-discussions-and-comments -->

## Les membres peuvent gérer les discussions et les commentaires

Permet aux membres de modifier le titre et le contexte de toute discussion non verrouillée du groupe, d'appliquer ou de retirer des tags de catégorie sur tout fil, commentaire, sondage ou conclusion, et de partager ou modifier des conclusions sur les sondages clôturés.

L'épinglage, le déplacement, le verrouillage, le déverrouillage ou la suppression de fils, la modification des paramètres de fil, le déplacement d'éléments entre fils et la mise à l'écart ou la suppression des commentaires d'autres personnes restent réservés aux administrateurs du groupe, aux modérateurs et aux [administrateurs de fil](/en/user_manual/groups/roles#thread-admin).

<!-- translation-section: members-can-create-tags -->

## Les membres peuvent créer des tags

Permet aux membres de créer de nouveaux tags de catégorie lorsqu'ils taguent des fils, des sondages, des conclusions ou des commentaires. Lorsque cette option est désactivée, les membres peuvent uniquement appliquer les tags existants de l'organisation et les tags par défaut des modèles du groupe, tandis que les administrateurs du groupe et les modérateurs peuvent toujours créer des tags en taguant.

Le renommage, le changement de couleur, la fusion et la suppression des tags de l'organisation sont toujours réservés aux administrateurs du groupe parent. Consultez [Tags de catégorie](/en/user_manual/discussions/tags).

<!-- translation-section: members-can-edit-their-own-comments -->

## Les membres peuvent modifier leurs propres commentaires

Permet aux membres de modifier leurs propres commentaires dans les fils non verrouillés à tout moment, tout en conservant un historique des révisions de chaque modification. Désactivez cette option si votre groupe souhaite que les commentaires restent inchangés après leur publication. Consultez [Commentaires](/en/user_manual/discussions/comments#edit-a-comment-and-view-changes).

<!-- translation-section: members-can-delete-their-own-comments -->

## Les membres peuvent supprimer leurs propres commentaires

Permet aux membres de supprimer définitivement leurs propres commentaires écartés lorsque personne n'y a répondu. Même lorsque cette option est désactivée, les membres peuvent toujours écarter et restaurer leurs propres commentaires, et les administrateurs du groupe, les modérateurs et les administrateurs de fil peuvent supprimer définitivement tout commentaire écarté sans réponse. Consultez [Commentaires](/en/user_manual/discussions/comments#discard-restore-or-delete-a-comment).

<!-- translation-section: members-can-start-polls -->

## Les membres peuvent lancer des sondages

Permet aux membres de lancer des propositions et des sondages dans les discussions du groupe ou directement dans le groupe. Les administrateurs du groupe, les modérateurs et les administrateurs de fil (dans leurs fils) peuvent toujours lancer des sondages.

<!-- translation-section: members-can-create-templates -->

## Les membres peuvent créer des modèles

Permet aux membres de créer des modèles de discussion et de sondage — y compris en enregistrant une discussion ou un sondage existant comme modèle — ainsi que de modifier, masquer ou supprimer les modèles qu'ils ont créés. Les administrateurs de groupe et les modérateurs peuvent toujours créer et gérer des modèles personnalisés, tandis que seuls les administrateurs de groupe peuvent réorganiser les modèles ou masquer les modèles de sondage par défaut intégrés. Consultez [Modèles de discussion](/en/user_manual/discussions/templates) et [Modèles de sondage](/en/user_manual/polls/poll_templates).

<!-- translation-section: admins-can-edit-members-comments -->

## Les administrateurs peuvent modifier les commentaires des membres

Permet aux administrateurs de groupe, aux modérateurs et aux administrateurs de fil de modifier les commentaires rédigés par d'autres personnes dans les fils déverrouillés, chaque modification étant enregistrée dans l'historique des modifications du commentaire. Désactivez cette option si votre groupe convient que seul l'auteur initial doit pouvoir modifier le texte de son commentaire.

Même lorsque cette option est désactivée, les administrateurs de groupe, les modérateurs et les administrateurs de fil peuvent toujours retirer, restaurer ou supprimer des commentaires.

<!-- translation-section: parent-group-members-can-see-private-threads -->

## Les membres du groupe parent peuvent voir les fils privés

Disponible dans les sous-groupes ayant la confidentialité **Fermé** ou **Visible pour le groupe parent**. Permet aux membres du groupe parent de lire les fils privés et les sondages du sous-groupe sans le rejoindre. Les lecteurs du groupe parent ne deviennent pas membres du sous-groupe et n'obtiennent pas le droit de commenter ou de voter, sauf s'ils y sont invités. Consultez [Sous-groupes](/en/user_manual/groups/subgroups#permissions).
