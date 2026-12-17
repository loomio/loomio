---
title: Gestion des membres
source_revision: 3bf04f599c3613a82b760ca15304d9e8c4c1506c
source_file: docs/help/en/user_manual/groups/member_management/index.md
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-17'
sections:
  introduction: 560d611ab45e50e2
  administering-your-group: e0c9239263131492
  managing-subgroups: 966bb5bd7e4ca6fb
  removing-members: 427303277a0ecb7f
  leaving-group: 69332aeda981c679
  set-title: eb9a52e3d6c21d43
  member-email-addresses: 0e800419a7bdacc6
generated:
  introduction: 8c0fdac4e9e529c6
  administering-your-group: fd6394ccbc24cef0
  managing-subgroups: 3e67a18df6529c69
  removing-members: 96190842f40418bc
  leaving-group: 6952c4b9cf52388f
  set-title: 040a7509d74c0576
  member-email-addresses: 40f5508af2f6d264
title_source: 23ac3a7fe9ee72a2
title_generated: b31caad0ffc3a452
---

<!-- translation-section: introduction -->

# Gestion des membres

L’onglet **Membres** sur la page du groupe vous permet de consulter l’annuaire des membres, de filtrer et rechercher des personnes, et de gérer les paramètres d’adhésion :

- **[Rôles et permissions](/en/user_manual/groups/settings/permissions) :** attribuez le rôle **Admin**, **Modérateur** ou **Membre** depuis le menu des actions d’une personne, et comparez ce que chaque rôle peut faire.
- **[Inviter des personnes](/en/user_manual/groups/inviting_people) :** invitez de nouveaux membres par e-mail ou par lien partageable, renvoyez les invitations en attente et examinez les demandes d’adhésion.
- **[Électeurs délégués](/en/user_manual/groups/delegated_voters) :** désignez des membres comme délégués afin qu’ils puissent être invités en tant que groupe d’électeurs.
- **[Vote pondéré](/en/user_manual/polls/weighted_voting) :** utilisez **Modifier les pondérations des votes** pour définir le poids du vote par défaut des membres.
- **Rôles dans le groupe, adresses e-mail et retrait :** définissez le rôle des membres dans le groupe, recherchez des personnes par adresse e-mail ou retirez-les du groupe à l’aide des actions ci-dessous.

![Menu des actions sur un membre sur la page des membres de la coopérative Oatmilk](member_management.png)

<!-- translation-section: administering-your-group -->

## Administrer votre groupe

Un groupe Loomio comporte trois rôles : **administrateur du groupe**, **modérateur** et **membre**. Consultez [Rôles et permissions](/en/user_manual/groups/settings/permissions) pour une comparaison complète de ce que chaque rôle peut faire.

Les administrateurs du groupe peuvent ajouter et retirer des membres, gérer les permissions des membres, modifier les paramètres de confidentialité du groupe, gérer les abonnements, consulter les adresses e-mail des membres et exporter les données du groupe. Les modérateurs peuvent démarrer des fils et des sondages et modérer tout fil ou commentaire du groupe sans disposer d’un accès d’administration du groupe.

La personne qui crée un groupe est administrateur du groupe par défaut. Nous vous recommandons d’avoir au moins deux administrateurs du groupe afin que quelqu’un puisse toujours gérer le groupe. Un groupe peut avoir autant d’administrateurs du groupe et de modérateurs que nécessaire.

Pour modifier le rôle d’une personne, ouvrez le menu des actions à côté de son nom dans l’onglet **Membres** et choisissez **Membre**, **Modérateur** ou **Admin**.

![Action Nommer admin dans le menu d’un membre](member_make_admin.png)

<!-- translation-section: managing-subgroups -->

## Gérer les sous-groupes

Les administrateurs d’un groupe parent peuvent rejoindre tout sous-groupe non secret, puis se nommer administrateurs de ce sous-groupe.

Sélectionnez **Rejoindre le groupe** sur la page du sous-groupe.

![Bouton Rejoindre le groupe dans un sous-groupe fermé de la coopérative Oatmilk](member_join_subgroup.png)

Une fois membre du sous-groupe, ouvrez le menu des actions à côté de votre nom dans son onglet **Membres** et sélectionnez **Admin**.

>[!Note]
>Cela ne s’applique pas aux [sous-groupes **Secret**](/en/user_manual/groups/subgroups#permissions).

<!-- translation-section: removing-members -->

## Retirer des membres

Les administrateurs du groupe peuvent retirer n’importe qui du groupe. Les modérateurs qui ont la permission d’inviter des membres et d’approuver les demandes d’adhésion peuvent également retirer des membres ordinaires et annuler les invitations en attente, mais seuls les administrateurs du groupe peuvent retirer des administrateurs du groupe ou des modérateurs.

Pour retirer une personne, ouvrez le menu des actions à côté de son nom et sélectionnez **Retirer du groupe**.

![Action Retirer du groupe dans le menu d’un membre](member_remove.png)

Lorsqu’une personne est retirée d’un groupe :

- Elle perd l’accès au groupe et à ses sous-groupes et ne reçoit plus de notifications du groupe.
- Ses commentaires et ses votes existants restent inchangés.
- Les sondages privés disparaissent de son tableau de bord et de sa liste des votes. Les sondages publics restent consultables, mais elle ne peut pas voter à moins d’être à nouveau invitée. Quitter le groupe pendant qu’un sondage est clôturé ne permet pas de conserver le droit de vote si ce sondage est rouvert.

Vous pouvez ajouter à nouveau les membres retirés au groupe ultérieurement. Lorsqu’ils rejoignent à nouveau le groupe, leur accès et leurs votes existants dans les sondages en cours sont rétablis.

<!-- translation-section: leaving-group -->

## Quitter le groupe

Pour quitter un groupe, ouvrez **Paramètres** sur la page du groupe et sélectionnez **Quitter le groupe**.

Quitter le groupe a les mêmes effets sur l’accès au groupe et à ses sous-groupes qu’un retrait par un administrateur du groupe.

![Action Quitter le groupe sur la page des paramètres de la coopérative Oatmilk](member_leave_group.png)

<!-- translation-section: set-title -->

## Définir un rôle

Le rôle indiqué pour un membre précise sa fonction dans le groupe ou l’organisation qu’il représente. Vous ou un administrateur du groupe pouvez définir ou modifier votre rôle en sélectionnant **Définir un rôle** dans le menu des actions à côté de votre nom dans l’onglet **Membres**.

![Action Définir un rôle dans le menu d’un membre](member_set_title.png)

Vous pouvez avoir des rôles différents dans les différents sous-groupes.

<!-- translation-section: member-email-addresses -->

## Adresses e-mail des membres

Seuls les administrateurs du groupe peuvent consulter les adresses e-mail des membres.

Pour consulter toutes les adresses e-mail des membres du groupe et de ses sous-groupes, [exportez les données du groupe](/en/user_manual/groups/data_export) au format CSV et ouvrez le fichier dans Microsoft Excel ou Google Sheets.

Vous pouvez également rechercher des membres par adresse e-mail dans l’onglet **Membres** pour trouver une personne précise et gérer son appartenance au groupe.
