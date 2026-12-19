---
title: Paramètres
source_revision: d93e440de695331315771f8508cf917397c142e9
source_file: docs/help/en/user_manual/polls/settings/index.md
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-19'
sections:
  introduction: 4dfc411e9ec40783
  setting-up-a-proposal-or-poll: 9e0347d976f79179
  proposal-and-poll-templates: a5eba2fc53c4cfff
  add-content: 6811509f271e7050
  voting-options: b47ac1f6083b1a21
  edit-voting-options: 62c5302c9244cb78
  opening-time: fb9825029ffac66d
  more-settings: '09680b2824446948'
  reminder: 673e6181f026afe0
  anonymous-voting: 70e89af6ff170bc8
  vote-reason: 7a344a90df78511e
  hide-results: a59502626d4b75c6
  managing-polls: 44d457c956ea2ae5
  edit-poll: d544d21f39ce060f
  notification-history: d74b1b46e1d493c9
  export-poll: d94d6cba846d9b25
  print: 2da2e01156057ab4
  delete: 6c23f5be74bf5b7f
  save-bookmark: 5415dd146c0190c1
  save-as-template: 2ddaebfb13ea40e4
  who-can-vote: ed1f0dd8bef42c67
  editing-settings-before-voting-opens: a3e52c6542c3eb4c
generated:
  introduction: d9b826b2e2836442
  setting-up-a-proposal-or-poll: ed8004c6ef8f091b
  proposal-and-poll-templates: 78c20230b9753225
  add-content: 6ee567bf02350f36
  voting-options: e9aea39b70c7f5b9
  edit-voting-options: 8fe73dfd859d29cc
  opening-time: 6765ad9347577891
  more-settings: 8603d652d37fb3f3
  reminder: c751f226855469bb
  anonymous-voting: b45e891100e43205
  vote-reason: 46bc52651740b30a
  hide-results: 4c1845ce0ff4fd99
  managing-polls: 937e9c9ae0494484
  edit-poll: 438d6b4e90130845
  notification-history: 7a86d878bb101040
  export-poll: 690d4069eacb6708
  print: e390f67ae0ed6a68
  delete: b21442c2f2a9ad12
  save-bookmark: 5ffb19128edd91dd
  save-as-template: fc2e224f60a58d37
  who-can-vote: 6e838b27a4c8484f
  editing-settings-before-voting-opens: c84812232005542c
title_source: 74a883a037bc227f
title_generated: '01923df7a446c42f'
---

<!-- translation-section: introduction -->

# Paramètres des propositions et des sondages

Configurez le fonctionnement d’une proposition ou d’un sondage, les personnes autorisées à voter et l’affichage des résultats. La plupart des paramètres sont disponibles lorsque vous créez ou modifiez un sondage.

<!-- translation-section: setting-up-a-proposal-or-poll -->

## Configurer une proposition ou un sondage

<!-- translation-section: proposal-and-poll-templates -->

### Modèles de propositions et de sondages

Choisissez le modèle de proposition ou de sondage que vous souhaitez utiliser.

![Le formulaire de proposition, du titre et des détails aux options de vote, à la durée et au panneau Plus de paramètres replié](proposal_new.png)

<!-- translation-section: add-content -->

<a id="add-content"></a>

### Titre et détails

- **Groupe :** Vérifiez que le bon groupe est sélectionné pour votre proposition ou votre sondage.
- **Titre :** Donnez à votre proposition ou à votre sondage un titre court et clair.
- **Détails :** Expliquez ce que vous demandez aux personnes de décider et ce qui se passera si la proposition est adoptée.

Les modèles contiennent des indications de départ que vous pouvez utiliser ou remplacer. Vous pouvez joindre des fichiers, insérer des images et des tableaux, et ajouter des titres et des listes avec les [outils de mise en forme](/en/user_manual/discussions/formatting) pour partager des informations complémentaires et faciliter la lecture des propositions plus longues.

<!-- translation-section: voting-options -->

### Options de vote

Chaque modèle propose des options de vote par défaut. Selon le modèle, vous pouvez modifier, supprimer, réorganiser ou ajouter des options pour les adapter à votre processus de décision :

- Sélectionnez l’icône de crayon pour modifier une option de vote.
- Sélectionnez l’icône de corbeille pour supprimer une option de vote.
- Faites glisser la poignée pour changer l’ordre des options de vote.
- Sélectionnez **Ajouter une option** pour ajouter une option de vote lorsque le modèle permet des options personnalisées.

<!-- translation-section: edit-voting-options -->

### Modifier les options de vote

Sélectionnez l’icône de crayon à côté d’une option de vote pour la modifier :

- **Nom de l’option :** Un nom court pour l’option.
- **Icône :** Une icône pour l’option, comme un pouce levé, un pouce baissé, une abstention ou un blocage.
- **Signification :** Une phrase qui explique ce que signifie le choix de cette option.
- **Question sur la raison du vote :** Une question qui invite les électeurs à expliquer leur choix.
- **Exigence en matière de parts de vote** et **Exclure des votes exprimés :** Disponibles sur les propositions pour définir des seuils d’adoption ou de rejet, ou pour exclure une option telle que **Abstention** des votes exprimés. Consultez [Exigences en matière de parts de vote](/en/user_manual/polls/vote_share_requirements/).

![La boîte de dialogue Modifier l’option de vote affichant Nom de l’option, Icône, Signification et Question sur la raison du vote](proposal_edit_option.png)

<!-- translation-section: opening-time -->

### Durée

Par défaut, le vote est ouvert immédiatement lorsque vous démarrez le sondage. Pour programmer son ouverture à une date ultérieure, décochez **Le vote est ouvert immédiatement** et choisissez une date et une heure d’ouverture.

La programmation permet de laisser aux personnes le temps de discuter avant l’ouverture du vote, ou de préparer des sondages et d’ajouter des électeurs à l’avance. Les personnes peuvent consulter un sondage programmé avant son ouverture, mais ne peuvent pas voter avant l’heure d’ouverture. Vous pouvez choisir si les électeurs reçoivent une notification à l’ouverture du vote dans [Gérer les électeurs](/en/user_manual/polls/manage_voters).

Pour ouvrir un sondage programmé avant l’heure prévue, sélectionnez **Modifier le sondage**, cochez **Le vote est ouvert immédiatement** et enregistrez.

- **Date et heure de clôture :** Choisissez quand le vote se termine. Laissez suffisamment de temps aux personnes pour voter, par exemple en programmant la clôture avant une réunion ou en évitant les week-ends afin que les rappels arrivent au moment opportun. Vous pouvez clôturer un sondage plus tôt ou repousser son heure de clôture tant qu’il est ouvert.

<!-- translation-section: who-can-vote -->

### Qui peut voter ?

Après avoir démarré ou programmé un sondage, **Gérer les électeurs** s’ouvre automatiquement afin que vous puissiez attribuer des votes et, si vous le souhaitez, envoyer une notification aux électeurs. Le champ des destinataires est prérempli avec le public d’électeurs par défaut du modèle : **Tout le monde dans le groupe** (ou **Participants à la discussion** dans un fil direct), **Délégués**, ou vide pour **Personnes sélectionnées uniquement**.

Vous pouvez ajuster qui reçoit un vote avant de les inviter, choisir si les nouveaux membres du groupe ou du fil reçoivent automatiquement un vote lorsque vous invitez votre propre groupe ou fil, et ajouter ou retirer des électeurs ultérieurement. Consultez [Gérer les électeurs](/en/user_manual/polls/manage_voters).

<!-- translation-section: more-settings -->

## Plus de paramètres

Ouvrez **Plus de paramètres** pour configurer les rappels, le vote anonyme, les raisons du vote, la visibilité des résultats, le [quorum](/en/user_manual/polls/quorum/), le [vote pondéré](/en/user_manual/polls/weighted_voting/) et **Afficher les options dans un ordre aléatoire** (disponible pour les sondages Choisir, Noter, Répartir et Classer afin de réduire le biais lié à l’ordre des options).

![Le panneau Plus de paramètres déplié affichant les rappels, le vote anonyme, les raisons du vote, la visibilité des résultats, le quorum et le vote pondéré](settings_advanced.png)

<!-- translation-section: reminder -->

### Rappel

Envoyez une notification « Clôture prochaine » 24 heures avant la clôture du sondage pour encourager la participation ou permettre aux personnes de reconsidérer leur vote.

Options :

- Personne
- Auteur
- Personnes en attente (par défaut)
- Tous les électeurs

Pour un sondage anonyme d’une durée d’au moins 24 heures, Loomio envoie automatiquement un rappel aux personnes ayant le droit de voter qui n’ont pas encore voté, au cours des dernières 24 heures. Ce rappel ne peut pas être modifié dans les paramètres du sondage.

<!-- translation-section: anonymous-voting -->

### Vote anonyme

Lorsque cette option est activée, Loomio enregistre les votes séparément de l’identité des électeurs. Les résultats restent masqués jusqu’à la clôture du vote, et les électeurs ne peuvent pas ajouter de raison du vote, consulter le vote qu’ils ont soumis ou le modifier.

Consultez [Vote anonyme](/en/user_manual/polls/anonymous_voting) pour savoir comment l’identité des électeurs est séparée des votes, quelles informations sont conservées et quelles sont les limites de cette protection.

> [!WARNING]
> Une fois le vote ouvert, vous ne pouvez plus activer ou désactiver le vote anonyme. Vous ne pouvez pas rouvrir un sondage anonyme après sa clôture.

<!-- translation-section: vote-reason -->

### Raison du vote

Invitez les électeurs à expliquer pourquoi ils ont voté comme ils l’ont fait. Les paramètres disponibles dépendent du modèle :

- **Facultatif :** Les électeurs peuvent choisir de donner ou non une raison du vote.
- **Nécessaire pour être en désaccord ou bloquer :** Les électeurs doivent donner une raison lorsqu’ils choisissent une option avec l’icône Désaccord ou Blocage.
- **Requis en cas de veto :** Les électeurs doivent donner une raison lorsqu’ils choisissent une option avec l’icône Blocage.
- **Requis :** Chaque électeur doit donner une raison.
- **Désactivé :** Supprime le champ de raison du vote.

Les paramètres conditionnels dépendent de l’icône de vote plutôt que du nom de l’option, et s’appliquent donc toujours si vous renommez Désaccord en Objection. Le modèle Consentement utilise par défaut **Nécessaire pour être en désaccord ou bloquer**, le modèle Consensus utilise par défaut **Requis en cas de veto**, et les autres modèles utilisent par défaut **Facultatif**. L’auteur du sondage peut modifier ce paramètre pour un sondage donné.

**Limiter la raison à 500 caractères maximum :** Cette case est cochée par défaut pour que les raisons du vote restent concises. Décochez-la pour autoriser des raisons plus longues.

<!-- translation-section: hide-results -->

### Masquer les résultats

Masquez les résultats du sondage pour que les personnes puissent voter sans voir comment les autres ont voté :

- **Jusqu’à ce qu’un vote soit exprimé :** Les personnes peuvent voir les choix de vote et les raisons du vote après avoir soumis leur propre vote.
- **Jusqu’à la clôture du vote :** Les résultats, les réponses aux votes et les mentions dans les raisons du vote restent masqués jusqu’à la clôture du sondage. Vous pouvez repousser l’heure de clôture tant que le sondage est ouvert, mais vous ne pouvez pas le rouvrir après sa clôture.

<!-- translation-section: editing-settings-before-voting-opens -->

### Modifier les paramètres avant l’ouverture du vote

Avant l’ouverture du vote, toute personne autorisée à modifier le sondage peut modifier ses détails et ses paramètres, notamment le vote anonyme et la visibilité des résultats. Une fois le vote ouvert, le paramètre d’anonymat ne peut plus être modifié et les résultats masqués jusqu’à la clôture ne peuvent pas être révélés à l’avance.

<!-- translation-section: managing-polls -->

## Gérer les sondages

Ouvrez le menu à trois points en bas à droite du sondage.

![Une carte de sondage avec son menu de gestion à trois points ouvert](proposal_edit.png)

<!-- translation-section: edit-poll -->

### Modifier le sondage

Sélectionnez **Modifier le sondage** pour modifier le contenu ou les paramètres du sondage.

<!-- translation-section: save-as-template -->

### Enregistrer comme modèle

Sélectionnez **Enregistrer comme modèle** pour réutiliser le contenu, les options de vote, les explications et les paramètres du sondage. Vérifiez le formulaire prérempli, donnez un nom et un sous-titre au modèle, puis sélectionnez **Enregistrer le modèle**. Les personnes du groupe peuvent ensuite le choisir lors de la création d’un nouveau sondage.

Les administrateurs du groupe peuvent enregistrer des modèles. Les membres peuvent également le faire lorsque **Les membres peuvent créer des modèles** est activé dans les permissions du groupe. Consultez [Modèles de sondage](/en/user_manual/polls/poll_templates) pour plus de détails.

<!-- translation-section: notification-history -->

### Historique des notifications

L’**Historique des notifications** indique qui a reçu une notification et si chaque notification a été lue.

![La fenêtre Historique des notifications indiquant qui a reçu une notification pour un sondage et si chaque notification a été lue](proposal_notification_history.png)

<!-- translation-section: export-poll -->

### Exporter le sondage

Sélectionnez **Exporter** pour télécharger l’état et les résultats du sondage dans un fichier de tableur (.csv) afin de les analyser ou de les archiver.

<!-- translation-section: print -->

### Imprimer

Ouvrez le menu à trois points du fil et sélectionnez **Imprimer** pour ouvrir une vue HTML imprimable de la discussion et de ses sondages. Vous pouvez l’imprimer ou l’enregistrer au format PDF pour la publier ou l’archiver.

![Un rapport HTML imprimable d’une discussion et des résultats de ses sondages](proposal_print.png#width-80)

<!-- translation-section: delete -->

### Supprimer

Sélectionnez **Supprimer** et confirmez pour supprimer définitivement le sondage. Les sondages supprimés ne peuvent pas être restaurés. Un marqueur **Elément supprimé** reste dans le fil.

<!-- translation-section: save-bookmark -->

### Enregistrer le signet

Sélectionnez **Enregistrer le signet** pour ajouter le sondage à vos signets et y accéder rapidement par la suite.
