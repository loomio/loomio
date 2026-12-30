---
title: Modèles de sondage
source_revision: e644eea096d1edab6d0ad75029c649f2f098772c
source_file: docs/help/en/user_manual/polls/poll_templates/index.md
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-30'
sections:
  introduction: 6369d1f51634d37d
  who-can-manage-templates: 6f967b2e58443784
  create-a-poll-template: 0fafc6275b6c9153
  template-title-subtitle-and-help: 21d104c88e7e0730
  voting-method: e595e2b3c2f6d56c
  example-title-details-and-tags: 593ed99e29c34990
  response-options: 6385d94edae805b2
  duration-and-settings: ef808a63ad199637
  manage-the-template-list: c24f258c750fcfed
  save-a-poll-as-a-template: 8c3c4cd3127a2d75
  start-a-new-template: 59c0a1a61246a7a4
  configure-the-template: ab42ea306fb376f1
  edit-a-default-template: '055408064ba78e41'
generated:
  introduction: 4fb6a043fd229ec3
  who-can-manage-templates: 8b6e2c720e3bcb83
  create-a-poll-template: 1334d2e3d3d73853
  template-title-subtitle-and-help: 2baf9de199a249a2
  voting-method: 394634df7005ce86
  example-title-details-and-tags: 60e8e06707cb2649
  response-options: b07cc4d94cb0cde6
  duration-and-settings: 5e14465a9236b434
  manage-the-template-list: 74dbf35fd7f604d0
  save-a-poll-as-a-template: 0131473e22409b72
  start-a-new-template: aa0e4ed10ba86b0c
  configure-the-template: 8933a3afbb958ae7
  edit-a-default-template: 00f74a0200052e9a
title_source: 114cca246e357304
title_generated: cd672e826498e8c7
---

<!-- translation-section: introduction -->

# Modèles de sondage

Chaque sondage Loomio suit le même déroulement : inviter les électeurs, envoyer des rappels, recueillir les votes et les raisons, clôturer le sondage et partager une conclusion. Un **modèle de sondage** regroupe tous les paramètres d’une décision récurrente dans un point de départ réutilisable : méthode de vote, texte indicatif du titre, détails de l’invite, options de réponse, durée, rappels, public d’électeurs, quorum et seuils d’adoption.

Lorsqu’une personne sélectionne **Lancer un vote** ou **Nouveau sondage**, elle voit les modèles actifs de votre groupe. Les nouveaux groupes commencent avec trois modèles par défaut — **Proposition**, **Choix multiples** et **Sondage horaire** — afin de rester simples à prendre en main. Choisir un modèle préremplit les consignes, les options et les paramètres enregistrés, que vous pouvez adapter pour ce vote précis sans modifier le modèle lui-même.

Utilisez cette page pour enregistrer les propres processus de décision de votre groupe comme modèles, ajouter d’autres méthodes depuis la **Galerie de modèles de sondage** ou organiser la liste des modèles de votre groupe. Pour comparer d’abord les méthodes de vote, consultez [Propositions et sondages](/en/user_manual/polls/intro_to_decisions).

<!-- translation-section: create-a-poll-template -->

## Créer un modèle de sondage

<!-- translation-section: save-a-poll-as-a-template -->

### Enregistrer un sondage réel comme modèle

La façon la plus simple de créer des modèles pour votre groupe consiste à partir d’une décision réelle qui a bien fonctionné. Commencez avec un modèle par défaut comme **Proposition**, ajustez les détails, les options de réponse, la durée, le quorum ou les rappels pour un véritable vote, puis menez-le avec votre groupe.

Une fois le sondage clôturé et la conclusion partagée, **Enregistrer comme modèle** apparaît directement dans la barre d’actions du sondage (pour les sondages qui n’ont pas déjà été créés à partir d’un modèle personnalisé). Vous pouvez aussi sélectionner **Enregistrer comme modèle** à tout moment dans le menu d’actions (`...`) de n’importe quel sondage.

L’enregistrement à partir d’un sondage copie ses paramètres et options réutilisables, calcule la durée par défaut à partir de la durée réelle du sondage et déplace le titre du sondage dans **Texte indicatif du titre** afin que vous ne réutilisiez pas par erreur un titre ponctuel dans les votes suivants. Les dates du vote, les électeurs, les votes, les résultats et la conclusion ne sont pas enregistrés. Donnez au modèle un nom réutilisable, généralisez tout détail propre à cette décision, puis sélectionnez **Enregistrer le modèle**.

<!-- translation-section: start-a-new-template -->

### Parcourir la Galerie de modèles de sondage ou partir de zéro

Sélectionnez **Parcourir d'autres modèles** sous les modèles de votre groupe pour ouvrir la **Galerie de modèles de sondage**. Depuis la galerie, vous pouvez :

- cliquer sur n’importe quel modèle de **Proposition** prédéfini (**Proposition**, **Prise de température**, **Consentement**, **Consensus** ou **Majorité**) ou sur une méthode de **Sondage** (**Choix multiples**, **Sondage horaire**, **Classement par préférence**, **Sondage par notation**, **Vote à points**, **Élection** ou **Réponse à un événement**) pour lancer immédiatement un vote ponctuel ;
- sélectionner **Ajouter au groupe** à côté d’un modèle de la galerie pour le consulter, le personnaliser et en enregistrer une copie dans la liste des modèles de votre groupe ;
- sélectionner **Nouveau modèle** en haut de la galerie pour créer un modèle personnalisé de zéro ; ou
- sélectionner **Importer JSON** en bas de la galerie pour importer un modèle exporté depuis un autre groupe.

![La liste des modèles de sondage avec le bouton Nouveau modèle mis en évidence](proposal_template_setting.png)

<!-- translation-section: edit-a-default-template -->

### Modifier un modèle par défaut

Pour adapter l’un des modèles par défaut de votre groupe (par exemple pour ajouter une règle de quorum ou modifier la durée par défaut de **Proposition**), ouvrez son menu d’actions (`...`) et sélectionnez **Modifier le modèle**. L’enregistrement crée un modèle personnalisé pour votre groupe et remplace la version par défaut dans la liste de votre groupe.

<!-- translation-section: configure-the-template -->

## Paramètres du modèle

Donnez au modèle un nom et un sous-titre qui indiquent clairement quand le choisir. Ajustez les autres champs pour que le modèle reflète la manière dont votre groupe prend ce type de décision, puis sélectionnez **Enregistrer le modèle**.

![Le formulaire du modèle de sondage Motion de financement de la régate affichant le titre, le sous-titre, le texte d’aide et la méthode de vote](poll_template_new.png)

Pour les sondages autonomes, le paramètre **Seuls les administrateurs peuvent ajouter des pièces jointes** réserve l’ajout de nouveaux fichiers et d’images intégrées (y compris dans les réponses au sondage et les réponses aux commentaires) aux administrateurs du groupe, aux modérateurs et aux administrateurs du fil. Les sondages dans un fil existant suivent le paramètre de pièces jointes de ce fil. La modification d’un modèle ne s’applique qu’aux futurs sondages.

<!-- translation-section: template-title-subtitle-and-help -->

### Titre, sous-titre et aide du modèle

Utilisez le nom et le sous-titre du modèle pour expliquer quand choisir ce modèle depuis **Lancer un vote**. Ajoutez les consignes sur le processus, les règles de décision et les liens vers les politiques du groupe dans **Aide sur les modèles** : ce texte s’affiche en haut du formulaire de sondage lorsqu’une personne utilise le modèle.

<!-- translation-section: voting-method -->

### Méthode de vote

Choisissez comment les participants répondent et comment Loomio calcule le résultat :

- [Proposition](/en/user_manual/polls/proposals) : répondre à un énoncé ou à une ligne de conduite à l’aide de positions définies ;
- [Choix multiples](/en/user_manual/polls/choose) : choisir une ou plusieurs options dans une liste ;
- [Sondage horaire](/en/user_manual/polls/meeting_polls) : indiquer ses disponibilités sur des créneaux horaires ;
- [Classement par préférence](/en/user_manual/polls/rank) : classer des options par ordre de préférence ;
- [Sondage par notation](/en/user_manual/polls/score) : noter chaque option sur une échelle numérique ;
- [Vote à points](/en/user_manual/polls/allocate) : répartir un budget limité de points ;
- [Élection](/en/user_manual/polls/stv) : classer les candidats dans une élection au scrutin à vote unique transférable (STV) ; et
- [Réponse à un événement](/en/user_manual/polls/events) : planifier un événement et confirmer qui y participe.

Changer la méthode de vote met à jour les champs et les règles de résultat disponibles dans le modèle.

<!-- translation-section: example-title-details-and-tags -->

### Titre par défaut, exemple de titre, détails et tags

Laissez **titre par défaut** vide et utilisez **Exemple de titre** pour donner un modèle lorsque chaque vote nécessite un titre différent. Utilisez **Détails** pour les consignes ou rubriques récurrentes (comme le contexte, la décision et l’impact) qui aident les auteurs à rédiger des propositions claires. Ajoutez des tags de catégorie par défaut uniquement s’ils s’appliquent à chaque utilisation du modèle.

<!-- translation-section: response-options -->

### Options de réponse

Les méthodes telles que Proposition et Choix multiples vous permettent de définir des options de réponse prédéfinies. Sélectionnez l’icône de crayon à côté d’une option pour modifier :

- **Nom de l’option** : le libellé court de la réponse ;
- **Icône** : son repère visuel ;
- **Signification** : ce que le choix de l’option exprime ;
- **Invite de raison** : la question affichée lorsqu’une personne explique son vote ; et
- **Règles de résultat** : des [exigences de part des votes](/en/user_manual/polls/vote_share_requirements) facultatives ou **Exclure des votes exprimés** (utilisé sur **Abstention** afin que les abstentions comptent pour le quorum sans diluer la part des votes).

Définissez les options pour que les participants puissent les distinguer sans avoir à deviner, et adaptez la formulation aux règles de décision que votre groupe utilise réellement.

<!-- translation-section: duration-and-settings -->

### Durée et paramètres

Définissez une durée par défaut adaptée à la plupart des utilisations du modèle. Les auteurs peuvent toujours modifier l’heure de clôture pour un vote particulier.

Utilisez **Qui peut voter ?** pour choisir quel public est présélectionné à l’étape 2 (**Électeurs**) chaque fois qu’une personne lance un vote à partir de ce modèle : **Tout le monde dans le groupe**, **Délégués** ou **Personnes sélectionnées uniquement**. Consultez [Gérer les électeurs](/en/user_manual/polls/manage_voters).

D’autres paramètres par défaut déterminent la visibilité des résultats, le [vote anonyme](/en/user_manual/polls/anonymous_voting), le [vote pondéré](/en/user_manual/polls/weighted_voting), l’obligation de fournir une raison du vote, les rappels, le [quorum](/en/user_manual/polls/quorum), les [exigences de part des votes](/en/user_manual/polls/vote_share_requirements) et le fonctionnement propre à chaque méthode. Consultez [Paramètres des propositions et des sondages](/en/user_manual/polls/settings) pour en savoir plus.

<!-- translation-section: manage-the-template-list -->

## Gérer les modèles

Depuis **Lancer un vote** ou **Nouveau sondage**, ouvrez le menu d’actions (`...`) à côté d’un modèle pour :

- **Modifier le modèle** afin de mettre à jour son contenu réutilisable et ses paramètres par défaut ;
- **Faire une copie** afin de décliner un modèle personnalisé pour un processus similaire ;
- **Exporter JSON** afin de sauvegarder le modèle ou de le partager avec un autre groupe ;
- **Réarranger** afin de faire glisser les modèles dans l’ordre le plus utilisé par votre groupe ; ou
- **Retirer** afin de retirer le modèle de la liste des modèles de votre groupe.

![La liste des modèles du groupe avec le menu d’actions du modèle Motion de financement de la régate ouvert](template_manage.png)

Retirer un modèle permet de garder la liste **Lancer un vote** de votre groupe ciblée sans perdre votre travail :

- Les modèles intégrés retirés restent disponibles dans la **Galerie de modèles de sondage**, sous **Décisions** ou **Sondages**, si vous souhaitez les rajouter plus tard.
- Les modèles personnalisés retirés restent sous **Modèles personnalisés** dans la **Galerie de modèles de sondage**, où vous pouvez sélectionner **Ajouter au groupe** pour les restaurer ou sélectionner l’icône de suppression pour les supprimer définitivement.

Modifier, retirer ou supprimer un modèle n’altère jamais les propositions ou les sondages déjà lancés à partir de celui-ci.

<!-- translation-section: who-can-manage-templates -->

### Qui peut gérer les modèles

Les administrateurs de groupe et les modérateurs peuvent créer et gérer des modèles de sondage dans leur groupe, tandis que les administrateurs de groupe gèrent la visibilité et l’ordre des modèles par défaut. Les administrateurs de groupe peuvent également activer [Les membres peuvent créer des modèles](/en/user_manual/groups/settings/permissions#members-can-create-templates) dans **Paramètres de groupe** → **Permissions** afin que les membres puissent créer des modèles et gérer ceux dont ils sont les auteurs.
