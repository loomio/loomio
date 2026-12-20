---
title: Rôles et permissions
source_revision: d93e440de695331315771f8508cf917397c142e9
source_file: docs/help/en/user_manual/groups/settings/permissions.md
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-19'
sections:
  introduction: 9b0d2d0cf0c8f5c8
  group-admin: a688a5dd6895966c
  moderator: 36f6712ddfc5efa9
  member: 173368788bd3c9b5
  comparing-roles: 3a01dbceb05dc358
  group-permissions: 5eacb8eb702f10d8
  changing-roles: a1fff77354081569
generated:
  introduction: 2e9da67c7207fc7f
  group-admin: 975c4604b882ab1c
  moderator: 8e8b62b5dcb6d401
  member: 74b68f69803aa115
  comparing-roles: 88171158b0203e31
  group-permissions: 4f654428ff2ea396
  changing-roles: 9551a3f30f2cd123
title_source: 17060310ffb1e91b
title_generated: 4e3c17bf2a8ca34f
---

<!-- translation-section: introduction -->

# Rôles et permissions

Les groupes disposent de trois rôles : **administrateur**, **modérateur** et **membre**.

<!-- translation-section: group-admin -->

## Administrateur

Les administrateurs ont un contrôle complet sur le groupe : paramètres, confidentialité, permissions, rôles, abonnements, adresses e-mail de l’annuaire des membres, poids du vote, chatbots, exportation des données et suppression.

Nous vous recommandons d’avoir au moins deux administrateurs afin que quelqu’un puisse toujours gérer le groupe.

<!-- translation-section: moderator -->

## Modérateur

Les modérateurs peuvent toujours démarrer des fils et des sondages, envoyer des annonces, inviter des invités, créer des tags et des modèles, ainsi que modifier, déplacer, épingler, clôturer ou supprimer n’importe quel fil, commentaire ou sondage du groupe — même lorsque ces permissions sont désactivées pour les membres.

Les modérateurs ne peuvent pas modifier les paramètres du groupe, consulter les adresses e-mail des membres, définir les poids du vote, gérer la facturation, exporter ou supprimer le groupe, ni nommer d’autres personnes administrateurs ou modérateurs.

Sous **Permissions** ci-dessous, les administrateurs peuvent également autoriser les modérateurs à inviter des personnes, examiner les demandes d’adhésion et retirer des membres. Seuls les administrateurs peuvent retirer des administrateurs ou d’autres modérateurs.

<!-- translation-section: member -->

## Membre

Les membres lisent, commentent et votent dans les fils et les sondages du groupe. Utilisez les paramètres de permissions ci-dessous pour contrôler ce que les membres peuvent créer ou gérer.

<!-- translation-section: comparing-roles -->

## Comparaison des rôles

| Capacité | Administrateur | Modérateur | Membre |
| --- | --- | --- | --- |
| Modifier les paramètres du groupe, les rôles, la facturation, les poids du vote, les chatbots, ou exporter et supprimer le groupe | Toujours | Non | Non |
| Retirer des administrateurs ou des modérateurs | Toujours | Non | Non |
| Retirer des membres et annuler les invitations en attente | Toujours | Lorsqu’il est autorisé à inviter des membres | Ses propres invitations uniquement |
| Inviter des membres et approuver les demandes d’adhésion | Toujours | Configurable ci-dessous | Configurable ci-dessous |
| Modifier, déplacer, épingler, clôturer ou supprimer n’importe quel fil, commentaire ou sondage | Toujours | Toujours | Ses propres fils uniquement |
| Démarrer des fils et des sondages, publier des annonces, inviter des invités, créer des tags et des modèles | Toujours | Toujours | Configurable ci-dessous |
| Lire, commenter et voter dans les fils et les sondages du groupe | Oui | Oui | Oui |

<!-- translation-section: group-permissions -->

## Permissions du groupe

Sur la page du groupe, ouvrez **Paramètres** et choisissez **Permissions** pour contrôler qui peut inviter des membres, ce que les membres peuvent faire et (pour les groupes qui ne sont pas secrets) si les personnes qui ne sont pas membres peuvent démarrer des discussions.

![Paramètres des permissions du groupe](group_group_settings_permissions.png)

Utilisez **Qui peut inviter des membres et approuver les demandes** pour choisir si les invitations et les demandes d’adhésion sont gérées par **Tous les membres**, **Modérateurs et administrateurs de groupe** ou **Administrateurs de groupe uniquement**. Lorsque les modérateurs sont autorisés à inviter des membres, ils peuvent également retirer des membres et annuler les invitations en attente (seuls les administrateurs peuvent retirer des administrateurs ou des modérateurs).

Les autres permissions déterminent si les membres peuvent :

- Inviter des invités
- Notifier tout le monde dans le groupe à propos d’un fil ou en mentionnant le groupe avec `@mentioning` (les auteurs de sondage peuvent toujours inviter et notifier les électeurs sur les sondages qu’ils démarrent)
- Créer des sous-groupes
- Démarrer et gérer des discussions
- Créer et gérer des tags
- Modifier ou supprimer des commentaires lorsque le paramètre le permet
- Démarrer des propositions et des sondages
- Créer des modèles de discussion et de sondage

Pour les groupes qui ne sont pas secrets, les administrateurs peuvent également autoriser les personnes qui ne sont pas membres à démarrer des discussions. Une personne qui démarre une discussion sans être membre devient invitée sur ce fil, mais ne devient pas membre du groupe et n’obtient pas accès aux autres discussions privées.

Le paramètre **Les administrateurs peuvent modifier les commentaires des membres** permet aux administrateurs de modifier le contenu rédigé par les membres. Activez-le uniquement si votre groupe a convenu que les administrateurs doivent pouvoir modifier les commentaires des membres.

<!-- translation-section: changing-roles -->

## Modifier le rôle d’un membre

Pour modifier le rôle d’une personne, ouvrez l’onglet **Membres** sur la page du groupe, sélectionnez un ou plusieurs membres en cliquant sur leur avatar, puis choisissez **Rôle → Admin**, **Modérateur** ou **Membre**. Un groupe doit conserver au moins un administrateur.

Les administrateurs et les modérateurs peuvent également sélectionner leur propre avatar et ouvrir **Rôle** pour passer à un rôle inférieur. Dans un sous-groupe qui n’est pas secret, un administrateur du groupe parent qui rejoint le sous-groupe peut sélectionner son propre avatar et choisir **Rôle → Admin** pour devenir administrateur du sous-groupe.
