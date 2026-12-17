---
title: Rôles et permissions
source_revision: 3bf04f599c3613a82b760ca15304d9e8c4c1506c
source_file: docs/help/en/user_manual/groups/settings/permissions.md
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-17'
sections:
  introduction: a942059340e917db
  group-admin: c00d20577c6c3feb
  moderator: 901bf6ff8725a46a
  member: f238a89b656efd8a
  comparing-roles: 7cec607ff17b2022
  group-permissions: 97aca667443b670b
  changing-roles: 2c61f2fc9dbadbd3
generated:
  introduction: f195f81fe85a9a08
  group-admin: 5b2dbb86d07fa55d
  moderator: f4f3deca87e7d42a
  member: c153e1438a8205b9
  comparing-roles: 05c4f36fa6ea22ee
  group-permissions: 2f67a8de17743eae
  changing-roles: ffd51e1ed445fec6
title_source: 17060310ffb1e91b
title_generated: 4e3c17bf2a8ca34f
---

<!-- translation-section: introduction -->

# Rôles et permissions

Les groupes disposent de trois rôles de membre : **administrateur de groupe**, **modérateur** et **membre**. Les rôles et les permissions fonctionnent ensemble afin que vous puissiez partager les tâches d’animation et de modération sans donner à tout le monde un contrôle administratif complet.

<!-- translation-section: group-admin -->

## Administrateur de groupe

Les administrateurs de groupe ont un contrôle complet sur le groupe, y compris son profil, sa confidentialité, ses permissions, ses abonnements, les rôles des membres, la suppression d’administrateurs ou de modérateurs, les adresses e-mail de l’annuaire des membres, les poids du vote, les chatbots, l’exportation des données et la suppression du groupe. Les administrateurs de groupe peuvent également effectuer toutes les actions disponibles pour les modérateurs et les membres.

Nous vous recommandons d’avoir au moins deux administrateurs de groupe afin que quelqu’un puisse toujours gérer le groupe.

<!-- translation-section: moderator -->

## Modérateur

Les modérateurs facilitent les discussions et la prise de décision au quotidien dans l’ensemble du groupe. Un modérateur dispose des permissions d’**administrateur de fil** sur chaque fil et chaque sondage du groupe, et peut toujours démarrer des fils, démarrer des sondages, envoyer des annonces, inviter des invités, créer des tags et créer des modèles — même lorsque ces permissions sont désactivées pour les membres ordinaires.

Les modérateurs ne peuvent pas modifier les paramètres ou les permissions du groupe, changer le rôle d’autres personnes, retirer des administrateurs de groupe ou d’autres modérateurs, consulter les adresses e-mail des membres dans l’annuaire, définir les poids du vote du groupe, gérer la facturation, ni exporter ou supprimer le groupe. La plupart des actions de suppression de contenu dans les fils et les sondages mettent les éléments au rebut plutôt que de les effacer définitivement, ce qui limite les risques liés à la modération.

Par défaut, seuls les administrateurs de groupe peuvent inviter de nouveaux membres, approuver les demandes d’adhésion et retirer des membres. Les administrateurs de groupe peuvent autoriser les modérateurs (ou tous les membres) à gérer les invitations et les demandes d’adhésion dans les paramètres de permissions ci-dessous ; lorsque les modérateurs disposent de cette permission, ils peuvent également retirer des membres ordinaires et annuler les invitations en attente.

Si vous souhaitez seulement qu’une personne gère une discussion ou un sondage en particulier plutôt que l’ensemble du groupe, nommez-la **administrateur de fil** sur ce fil plutôt que modérateur du groupe.

<!-- translation-section: member -->

## Membre

Les membres participent aux discussions, aux commentaires et aux sondages. Ce que les membres peuvent créer ou gérer — comme démarrer des fils, démarrer des sondages, modifier des discussions ou envoyer des annonces — est contrôlé par les paramètres de permissions ci-dessous.

<!-- translation-section: comparing-roles -->

## Comparaison des rôles

| Capacité | Administrateur de groupe | Modérateur | Membre |
| --- | --- | --- | --- |
| Gérer les paramètres du groupe, la confidentialité, les permissions, les rôles, la facturation, les chatbots, les poids du vote, ou exporter et supprimer le groupe | Toujours | Non | Non |
| Retirer des administrateurs de groupe ou des modérateurs | Toujours | Non | Non |
| Retirer des membres ordinaires et annuler les invitations en attente | Toujours | Lorsqu’il est autorisé à inviter des membres | Ses propres invitations uniquement |
| Inviter des membres et approuver les demandes d’adhésion | Toujours | Configurable ci-dessous | Configurable ci-dessous |
| Modérer n’importe quel fil, commentaire ou sondage du groupe (administrateur de fil partout) | Toujours | Toujours | Ses propres fils uniquement |
| Démarrer des fils et des sondages, publier des annonces, ajouter des invités, créer des tags et des modèles | Toujours | Toujours | Configurable ci-dessous |
| Lire, commenter et voter dans les fils et les sondages du groupe | Oui | Oui | Oui |

<!-- translation-section: group-permissions -->

## Permissions du groupe

Sur la page du groupe, ouvrez **Paramètres** et choisissez **Permissions** pour contrôler qui peut inviter des membres, ce que les membres ordinaires peuvent faire et (pour les groupes qui ne sont pas secrets) si les personnes qui ne sont pas membres peuvent démarrer des discussions.

![Paramètres des permissions du groupe](group_group_settings_permissions.png)

Utilisez **Qui peut inviter des membres et approuver les demandes** pour choisir si les invitations et les demandes d’adhésion sont gérées par **Tous les membres**, **Modérateurs et administrateurs de groupe** ou **Administrateurs de groupe uniquement**. Lorsque les modérateurs sont autorisés à inviter des membres, ils peuvent également retirer des membres ordinaires et annuler les invitations en attente (seuls les administrateurs de groupe peuvent retirer des administrateurs de groupe ou des modérateurs).

Les autres permissions déterminent si les membres ordinaires peuvent :

- Inviter des invités
- Envoyer des annonces
- Créer des sous-groupes
- Démarrer et gérer des discussions
- Créer et gérer des tags
- Modifier ou supprimer des commentaires lorsque le paramètre le permet
- Démarrer des propositions et des sondages
- Créer des modèles de discussion et de sondage

Pour les groupes qui ne sont pas secrets, les administrateurs du groupe peuvent également autoriser les personnes qui ne sont pas membres à démarrer des discussions. Une personne qui démarre une discussion sans être membre devient invitée sur ce fil, mais ne devient pas membre du groupe et n’obtient pas accès aux autres discussions privées.

Le paramètre **Les administrateurs peuvent modifier les commentaires des membres** permet aux administrateurs du groupe de modifier le contenu rédigé par les membres. Activez-le uniquement si votre groupe a convenu que les administrateurs du groupe doivent pouvoir modifier les commentaires des membres.

<!-- translation-section: changing-roles -->

## Modifier le rôle d’un membre

Pour modifier le rôle d’une personne, ouvrez l’onglet **Membres** sur la page du groupe, ouvrez le menu d’actions à côté de son nom, puis choisissez **Admin**, **Modérateur** ou **Membre** sous **Rôle**.

Les administrateurs de groupe et les modérateurs peuvent également ouvrir leur propre menu d’actions pour passer à un rôle inférieur. Dans un sous-groupe qui n’est pas secret, un administrateur du groupe parent qui rejoint le sous-groupe peut ouvrir son propre menu d’actions et sélectionner **Admin** pour devenir administrateur du sous-groupe.
