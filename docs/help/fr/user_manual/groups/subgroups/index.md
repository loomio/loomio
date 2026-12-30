---
title: Sous-groupes
source_revision: e644eea096d1edab6d0ad75029c649f2f098772c
source_file: docs/help/en/user_manual/groups/subgroups/index.md
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-30'
sections:
  introduction: 49a0477eb751de0d
  add-a-subgroup: 8a631b3b657f6deb
  subgroup-settings: 737225cc4bebe7e8
  privacy: 07ec94be54263e88
  permissions: f1ac4d6f3caafbf5
  find-subgroups: 227cfafaa888bf28
  invite-to-a-subgroup: 62cbfc6751a7c65a
  simultaneously-invite-people-to-subgroups-and-parent-group: 34753576900578d3
  administer-a-subgroup: cc226f28a97b90cf
  delete-a-subgroup: 4cc93cd908d342b9
generated:
  introduction: 373fda6eac34f52f
  add-a-subgroup: 89a26107613572e4
  subgroup-settings: bdd0548ab28d965d
  privacy: 3e03a28d7e780a32
  permissions: af288e6bc94d135c
  find-subgroups: 377a9ddbb19d1c9f
  invite-to-a-subgroup: 156a812022a9dbe5
  simultaneously-invite-people-to-subgroups-and-parent-group: 24fb87538b90aa32
  administer-a-subgroup: 32345acf814989c8
  delete-a-subgroup: 57f1009f9c0fd293
title_source: 9f81e728f70cae3e
title_generated: 93b587493dbb8010
---

<!-- translation-section: introduction -->

# Sous-groupes

Les sous-groupes offrent aux comités, aux conseils d’administration ou aux équipes de travail leur propre espace dédié au sein d’un groupe parent. Utilisez un **sous-groupe** lorsqu’une équipe a besoin de sa propre liste de membres ou de son propre niveau de confidentialité ; utilisez des [tags de catégorie](/en/user_manual/discussions/tags) pour organiser les sujets visibles par tout le groupe, ou des [électeurs délégués](/en/user_manual/groups/delegated_voters) lorsque tout le monde discute ensemble mais qu’une partie seulement vote.

Les sous-groupes fonctionnent comme les groupes ordinaires et disposent de la plupart des mêmes fonctionnalités et paramètres. Une personne peut appartenir à un sous-groupe, comme un conseil d’administration, sans appartenir au groupe parent.

<!-- translation-section: add-a-subgroup -->

## Ajouter un sous-groupe

>[!Note]
>Les [paramètres de permission](/en/user_manual/groups/settings/permissions#members-can-create-subgroups) du groupe parent déterminent qui peut ajouter des sous-groupes. Par défaut, seuls les administrateurs du groupe parent peuvent créer des sous-groupes.

Pour créer un sous-groupe, ouvrez la page de votre groupe parent, sélectionnez **Nouveau sous-groupe** dans la barre latérale, saisissez un nom, choisissez un paramètre de confidentialité, puis sélectionnez **Créer un sous-groupe**.

![Formulaire de création d’un sous-groupe pour l’équipe Race and Safety Team](subgroups_new.png)

Lorsque le sous-groupe est prêt, [invitez des personnes](/en/user_manual/groups/member_management) à le rejoindre. Vous pouvez modifier le [profil](/en/user_manual/groups/settings/profile), la [confidentialité](/en/user_manual/groups/settings/privacy) et les [permissions](/en/user_manual/groups/settings/permissions) du sous-groupe depuis **Paramètres** sur la page du sous-groupe, et attribuer des [rôles](/en/user_manual/groups/roles) dans son onglet **Membres**.

<!-- translation-section: subgroup-settings -->

## Paramètres du sous-groupe

<!-- translation-section: privacy -->

### Confidentialité

Les sous-groupes prennent en charge les mêmes options de confidentialité et d’adhésion que les groupes parents (consultez [Confidentialité des groupes](/en/user_manual/groups/settings/privacy) pour les définitions complètes), ainsi qu’une option propre aux sous-groupes : **Visible pour le groupe parent**, qui permet aux membres du groupe parent de trouver le sous-groupe tandis que ses fils restent privés pour les membres du sous-groupe et les invités.

Lorsque le groupe parent est privé, les sous-groupes peuvent uniquement être **Visible pour le groupe parent** ou **Secret**. Modifiez la confidentialité ou les règles d’adhésion d’un sous-groupe à tout moment dans **Paramètres → Confidentialité**.

<!-- translation-section: permissions -->

### Permissions

Activez [Les membres du groupe parent peuvent voir les fils privés](/en/user_manual/groups/settings/permissions#parent-group-members-can-see-private-threads) dans **Permissions** pour permettre aux membres du groupe parent de lire les fils du sous-groupe sans le rejoindre. Ces lecteurs n’obtiennent ni le droit de vote ni le statut de membre du sous-groupe.

![Paramètre permettant aux membres du groupe parent de voir les fils privés du sous-groupe](subgroups_private_threads_settings.png)

<!-- translation-section: find-subgroups -->

## Trouver des sous-groupes

Sélectionnez le nom de votre groupe parent dans la barre latérale pour voir ses sous-groupes. Sur les pages **Fils**, **Sondages**, **Membres**, **Fichiers**, **Tâches** et **Signets** d’un groupe parent, utilisez le filtre **Sous-groupes** pour passer de **Ce groupe uniquement** à **Mes sous-groupes** ou à **Tous les sous-groupes**, ou pour accéder directement à un sous-groupe.

![Sous-groupes de All Hands Sailing Club affichés dans la barre latérale](subgroups_find_subgroups.png)

<!-- translation-section: invite-to-a-subgroup -->

## Inviter dans un sous-groupe

Vous pouvez [inviter des personnes dans un sous-groupe](/en/user_manual/groups/member_management) de la même manière que dans un groupe parent. Si elles appartiennent déjà au groupe parent ou à un autre sous-groupe dont vous faites partie, saisissez leur nom ou sélectionnez ce groupe, puis développez sa liste de membres pour afficher chaque personne individuellement et retirez les personnes que vous ne souhaitez pas inviter.

<!-- translation-section: simultaneously-invite-people-to-subgroups-and-parent-group -->

### Inviter simultanément des personnes dans des sous-groupes et dans le groupe parent

Lorsque vous sélectionnez **Inviter** dans l’onglet **Membres** de votre groupe parent, cochez les sous-groupes que vous souhaitez faire rejoindre aux personnes invitées en même temps.

![Sélection du groupe parent et du sous-groupe dans le formulaire d’invitation](group_invite_email_subgroups.png)

<!-- translation-section: administer-a-subgroup -->

## Administrer un sous-groupe

Les sous-groupes peuvent avoir leurs propres administrateurs de groupe, distincts des administrateurs du groupe parent.

Un administrateur du groupe parent peut rejoindre n’importe quel sous-groupe non secret et se nommer administrateur de ce sous-groupe. Sélectionnez **Rejoindre le groupe** sur la page du sous-groupe, puis sélectionnez votre avatar dans son onglet **Membres** et choisissez **Rôle → Admin**.

>[!Note]
>Cela ne s’applique pas aux [sous-groupes **Secret**](#privacy).

<!-- translation-section: delete-a-subgroup -->

## Supprimer un sous-groupe

Les administrateurs du groupe peuvent supprimer un sous-groupe de la même manière qu’ils [suppriment un groupe](/en/user_manual/groups/deleting_your_group). Avant de supprimer le sous-groupe, assurez-vous d’être sur sa page et non sur celle du groupe parent.
