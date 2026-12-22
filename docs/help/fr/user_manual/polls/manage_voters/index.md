---
title: Gérer les électeurs
source_revision: 1a05b2922c155f10c3a3c2750afd7a24649fbb1a
source_file: docs/help/en/user_manual/polls/manage_voters/index.md
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-21'
sections:
  introduction: f7d810a69d1f052c
  invite-people-to-vote-in-a-poll: c559307ed1c2b261
  invite-guests-or-experts: f494b173ae42aad1
  remove-people-from-the-poll: d38ccacc0fb87c04
  remind-people-to-vote: 29d631b9a1237703
  view-notification-history: 60811e3a8660b052
  choose-an-audience: 85a3ee35d89be524
  check-your-recipients: 56d5d0f926eaec03
  new-members-setting: 26e335af35ddf358
  manage-voters-after-saving: 13bc32feee4ee9a8
  adding-voters-before-vs-after-opening: 3d0ee99cd271ccae
  remind: 2bec876826565be6
generated:
  introduction: 78b191934e2034a5
  invite-people-to-vote-in-a-poll: aea136554dcf7b0d
  invite-guests-or-experts: 6b9af5d9eceda4ec
  remove-people-from-the-poll: 03f4deddf6cd3212
  remind-people-to-vote: 2825ee987fcecbf3
  view-notification-history: 9646ef5dd85c3d15
  choose-an-audience: 6a50c988cf76e75f
  check-your-recipients: 4d63b2d1a65cc499
  new-members-setting: d2135ceaf5acf766
  manage-voters-after-saving: 3b71e141e871a86d
  adding-voters-before-vs-after-opening: c9ec986cc2e0d72c
  remind: 21c829ab49b76518
title_source: 10858faa0464257e
title_generated: 0ac6a84d78045aea
---

<!-- translation-section: introduction -->

# Gérer les électeurs

Choisissez qui peut voter à l’étape 2 (**Électeurs**) lors de la création d’une proposition ou d’un sondage, puis rouvrez **Gérer les électeurs** sur le sondage à tout moment par la suite pour consulter la liste des électeurs, ajouter ou retirer des personnes ou ajuster le poids du vote.

<!-- translation-section: invite-people-to-vote-in-a-poll -->

<a id="invite-people-to-vote"></a>
<a id="invite-people-to-vote-in-a-poll"></a>
<a id="add-voters-to-the-poll"></a>

## Choisir les électeurs

Lorsque vous créez un sondage, l’étape 2 (**Électeurs**) est préremplie avec le public d’électeurs par défaut du modèle — votre groupe (ou fil), ses [délégués](/en/user_manual/groups/delegated_voters), ou vide afin que vous puissiez choisir des personnes précises. Rien n’est enregistré ni envoyé avant l’étape 3 (**Ouverture et clôture**).

<!-- translation-section: choose-an-audience -->

### Choisir les destinataires

Sélectionnez le champ vide **Trouver ou inviter des électeurs** pour afficher des suggestions. Elles apparaissent dans cet ordre :

- votre groupe
- les **Délégués de** votre groupe, si votre groupe a des [électeurs délégués](/en/user_manual/groups/delegated_voters)
- les salons de discussion connectés, comme Slack ou Microsoft Teams
- les sous-groupes et le groupe parent
- les membres individuels

Dans un [fil direct](/en/user_manual/discussions/direct_discussions), la liste propose **Participants à la discussion** à la place d’un groupe.

![La fenêtre Gérer les électeurs avec des suggestions pour le groupe, ses délégués, un salon de discussion et un sous-groupe](proposal_invite.png)

<a id="invite-a-subgroup-to-vote"></a>

Sélectionnez un ensemble de destinataires pour inclure ces personnes en une seule fois. Par exemple, sélectionner **All Hands Sailing Club** inclut toutes les personnes de ce groupe. Vous pouvez également sélectionner un salon de discussion connecté pour y publier l’invitation — publier une invitation dans un salon de discussion n’ajoute pas ses membres aux électeurs.

<!-- translation-section: check-your-recipients -->

### Vérifier les personnes incluses

Après la sélection d’un ensemble de destinataires, le champ affiche son nom et le nombre de personnes qui seront incluses. Vérifiez ce nombre avant de continuer.

Sélectionnez le nom de l’ensemble de destinataires pour afficher les personnes qui le composent. Vous pouvez ensuite sélectionner **×** à côté d’une personne pour l’exclure de ce sondage. Cela ne la retire pas du groupe.

![Les destinataires du groupe affichés individuellement par leur nom, chacun avec une commande de retrait](proposal_invite_expand.png)

<!-- translation-section: invite-guests-or-experts -->

<a id="invite-guests-or-experts"></a>

### Ajouter des personnes par nom ou par adresse e-mail

Vous pouvez également saisir le nom d’une personne et la sélectionner dans les suggestions, ou saisir une adresse e-mail pour inviter une nouvelle personne. Vous pouvez ajouter plusieurs personnes à la fois.

![Une invitation adressée à un membre du groupe et à un invité par e-mail, avec un message prêt à être envoyé](proposal_invite_guest.png)

Les invités ont accès à ce sondage. Si le sondage se trouve dans un fil, ils peuvent également consulter ce fil et ses commentaires. L’invitation ne leur permet pas de publier des commentaires dans le fil, de voter dans ses autres sondages ni de consulter les autres fils du groupe.

<!-- translation-section: new-members-setting -->

### Attribution automatique du vote aux nouveaux membres

Lorsque le groupe de votre sondage (ou le fil, dans un fil direct) est sélectionné, l’option **Attribuer aussi un vote aux personnes qui rejoignent ce groupe plus tard** (ou **ce fil plus tard**) est cochée par défaut afin que les futurs membres reçoivent automatiquement le droit de voter. Décochez-la lorsque vous souhaitez une liste d’électeurs fixe, par exemple pour une élection avec date limite d’inscription. Lorsque vous invitez des délégués ou des personnes individuelles, les nouveaux membres du groupe ne reçoivent pas automatiquement le droit de voter.

Lors de la création d’un sondage, sélectionnez **Suivant : Ouverture et clôture** pour ouvrir le vote maintenant, planifier une heure d’ouverture ou choisir **Enregistrer comme brouillon (ouvrir plus tard)** (par exemple, si vous souhaitez ajuster des [poids du vote](/en/user_manual/polls/weighted_voting) personnalisés avant l’ouverture du vote). Voir [Étape 3 : Ouverture et clôture](../settings/#open-and-close).

<!-- translation-section: manage-voters-after-saving -->

<a id="engage-people-while-a-poll-is-running"></a>

## Gérer les électeurs sur un sondage enregistré

Sélectionnez **Gérer les électeurs** sur tout sondage en brouillon, planifié ou ouvert pour consulter la liste actuelle des électeurs, ajouter ou retirer des électeurs ou ajuster le poids du vote. Les électeurs existants apparaissent avec les personnes ajoutées le plus récemment en premier ; saisissez un nom dans **Trouver ou inviter des électeurs** pour filtrer la liste, ou utilisez les commandes de pagination pour parcourir les listes plus longues.

<!-- translation-section: adding-voters-before-vs-after-opening -->

### Ajouter des électeurs avant ou pendant l’ouverture du vote

- **Avant l’ouverture du vote (brouillon ou planifié) :** l’ajout de personnes dans **Gérer les électeurs** les ajoute discrètement sans envoyer de notifications (**Ajouter des électeurs**). Lorsque vous êtes prêt à notifier les électeurs et à lancer le vote, utilisez **Ouvrir le vote** ou **Ouverture et clôture** sur le sondage.
- **Pendant que le vote est ouvert :** sélectionnez des personnes ou des ensembles de destinataires, ajoutez un message facultatif expliquant l’objet de la décision, puis sélectionnez **Inviter**. Laissez **Envoyer des notifications** coché pour notifier les personnes que vous invitez, ou décochez-le pour les ajouter sans notification.

Lorsque le vote automatique pour les nouveaux membres est activé, les administrateurs du fil peuvent également le désactiver dans **Gérer les électeurs**.

<!-- translation-section: remove-people-from-the-poll -->

### Retirer des électeurs et modifier le poids du vote

Sélectionnez le bouton de corbeille à côté d’une personne et confirmez avec **Supprimer l'électeur** pour lui retirer le droit de voter dans ce sondage. Par exemple, une personne qui organise un vote du conseil peut se retirer si elle n’est pas autorisée à voter.

![La fenêtre Gérer les électeurs affichant les électeurs déjà présents, avec le bouton de corbeille d’un électeur mis en évidence](proposal_invite_remove.png)

Il est impossible de retirer des électeurs d’un sondage anonyme après l’ouverture du vote.

Dans les sondages avec [vote pondéré](/en/user_manual/polls/weighted_voting), les administrateurs du fil peuvent sélectionner le poids à côté du nom d’un électeur pour le modifier, ou sélectionner **Définir tous les poids de vote** pour réinitialiser le poids de tous les électeurs. Pour les sondages anonymes pondérés, le poids du vote ne peut être modifié qu’avant l’ouverture du vote.

<!-- translation-section: remind-people-to-vote -->

## Rappeler aux électeurs et consulter l’historique

<!-- translation-section: remind -->

### Rappeler aux personnes de voter

Sélectionnez **Rappel** sur un sondage ouvert, choisissez les destinataires (par exemple **Personnes en attente de vote**), ajoutez un message, puis sélectionnez **Rappel** pour l’envoyer.

Pour envoyer un rappel aux électeurs de plusieurs sondages ouverts à la fois, ouvrez l’onglet **Sondages**, sélectionnez les icônes des sondages que vous souhaitez inclure, puis choisissez **Rappel**. Vous pouvez envoyer un rappel aux personnes qui n’ont pas voté ou à toutes les personnes invitées à voter ; si l’un des sondages sélectionnés est anonyme, les rappels ne peuvent être envoyés qu’à toutes les personnes invitées à voter.

![Un rappel adressé aux personnes qui n’ont pas voté, avec un message concernant la date limite de la décision](proposal_remind.png)

<!-- translation-section: view-notification-history -->

### Consulter l’historique des notifications

Ouvrez le menu à trois points (**⋯**) du sondage et sélectionnez **Historique des notifications** pour voir qui a été invité, quand chaque invitation a été envoyée et si elle a été lue, lorsque cette information est disponible.

![L’historique des notifications affichant les destinataires d’une invitation à un sondage](../settings/proposal_notification_history.png)

<a id="close-early"></a>
<a id="reopen"></a>

Pour ouvrir, replanifier, clôturer de manière anticipée ou rouvrir un sondage, voir [Gérer un sondage](../settings/#open-reschedule-close-or-reopen).
