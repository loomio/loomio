---
title: Gérer les électeurs
source_revision: d93e440de695331315771f8508cf917397c142e9
source_file: docs/help/en/user_manual/polls/manage_voters/index.md
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-19'
sections:
  introduction: ea21036eb694c27f
  invite-people-to-vote-in-a-poll: b17a019d31f661d9
  invite-guests-or-experts: 8cad53202bef398e
  engage-people-while-a-poll-is-running: d0eb90b4b53003bc
  add-voters-to-the-poll: 17ff9099cc6d4e17
  remove-people-from-the-poll: 1a2a5015e5c1b152
  remind-people-to-vote: 8cd3732f96027e4d
  view-notification-history: 72cd5a6688cb36d2
  close-early: e09d92a63b72c516
  reopen: f80ab5f17351d679
  choose-an-audience: 1e834ad50b699686
  check-your-recipients: a3c7d47cd2674aed
  send-the-invitations: cba897c1771abe8c
generated:
  introduction: 2813553f859b1160
  invite-people-to-vote-in-a-poll: 8f544fef68e99009
  invite-guests-or-experts: 4e1d2142cfe857aa
  engage-people-while-a-poll-is-running: 5a7160dd9a19ddc1
  add-voters-to-the-poll: 00db756015197e6b
  remove-people-from-the-poll: 4f45a23b80cf98b6
  remind-people-to-vote: 01c8c9fe6b409e04
  view-notification-history: 8a995565ea2c81a5
  close-early: 3f5ff776a28eedad
  reopen: '039906f9baba0d98'
  choose-an-audience: ff729af74c509cc5
  check-your-recipients: 616b3505344f86e0
  send-the-invitations: ceca8788d5d5ff86
title_source: 10858faa0464257e
title_generated: 0ac6a84d78045aea
---

<!-- translation-section: introduction -->

# Gérer les électeurs

Utilisez **Gérer les électeurs** pour donner à des personnes le droit de voter et les inviter à participer à une proposition ou à un sondage.

<!-- translation-section: invite-people-to-vote-in-a-poll -->

<a id="invite-people-to-vote-in-a-poll"></a>
<a id="add-voters-to-the-poll"></a>

## Inviter des personnes à voter

Après le lancement ou la programmation d’un sondage, **Gérer les électeurs** s’ouvre automatiquement, prérempli avec le public d’électeurs par défaut du modèle — votre groupe (ou fil), ses [délégués](/en/user_manual/groups/delegated_voters), ou vide afin que vous puissiez choisir des personnes précises. Si vous fermez la fenêtre sans ajouter d’électeurs, le sondage affiche une invite pour rouvrir **Gérer les électeurs** et attribuer des votes. Vous pouvez également l’ouvrir à tout moment en sélectionnant **Gérer les électeurs** sur le sondage.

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

Sélectionnez un ensemble de destinataires pour inviter ces personnes en une seule fois. Par exemple, sélectionner **All Hands Sailing Club** inclut toutes les personnes de ce groupe. Vous pouvez également sélectionner un salon de discussion connecté pour y publier l’invitation — publier une invitation dans un salon de discussion n’ajoute pas ses membres aux électeurs.

<!-- translation-section: check-your-recipients -->

### Vérifier les personnes incluses

Après la sélection d’un ensemble de destinataires, le champ affiche son nom et le nombre de personnes incluses. Vérifiez ce nombre avant d’envoyer l’invitation.

Sélectionnez le nom de l’ensemble de destinataires pour afficher les personnes qui le composent. Vous pouvez ensuite sélectionner **×** à côté d’une personne pour l’exclure de cette invitation. Cela ne la retire pas du groupe.

![Les destinataires du groupe affichés individuellement par leur nom, chacun avec une commande de retrait](proposal_invite_expand.png)

<!-- translation-section: invite-guests-or-experts -->

<a id="invite-guests-or-experts"></a>

### Ajouter des personnes par nom ou par adresse e-mail

Vous pouvez également saisir le nom d’une personne et la sélectionner dans les suggestions, ou saisir une adresse e-mail pour inviter une nouvelle personne. Vous pouvez ajouter plusieurs personnes à la même invitation.

![Une invitation adressée à un membre du groupe et à un invité par e-mail, avec un message prêt à être envoyé](proposal_invite_guest.png)

Les invités ont accès à ce sondage. Si le sondage se trouve dans un fil, ils peuvent également consulter ce fil et ses commentaires. L’invitation ne leur permet pas de publier des commentaires dans le fil, de voter dans ses autres sondages ni de consulter les autres fils du groupe.

<!-- translation-section: send-the-invitations -->

### Envoyer les invitations

Lorsque le groupe propre à votre sondage (ou le fil, dans un fil direct) est sélectionné, l’option **Attribuer aussi un vote aux personnes qui rejoignent ce groupe plus tard** (ou **ce fil plus tard**) est cochée par défaut afin que les futurs membres reçoivent automatiquement un vote. Décochez-la lorsque vous souhaitez une liste électorale fixe, par exemple pour une élection avec date limite d’inscription. Lorsque vous invitez des délégués ou des personnes individuellement, les nouveaux membres du groupe ne reçoivent pas automatiquement de vote.

Ajoutez un message expliquant ce que vous demandez aux personnes de décider, puis sélectionnez **Inviter**. Laissez **Envoyer des notifications** coché pour avertir les personnes que vous invitez, ou décochez cette option pour ajouter des électeurs sans envoyer de notification — par exemple, lorsque vous souhaitez ajuster le [poids du vote](/en/user_manual/polls/weighted_voting) avant d’avertir les électeurs.

Pour un sondage programmé (y compris un sondage anonyme programmé), laissez **Avertir les électeurs de l'ouverture des bureaux de vote** coché pour avertir automatiquement les électeurs à l’heure d’ouverture, ou décochez cette option pour ouvrir le vote sans notification, puis sélectionnez **Ajouter des électeurs**.

<!-- translation-section: engage-people-while-a-poll-is-running -->

<a id="engage-people-while-a-poll-is-running"></a>

## Après l’invitation

<!-- translation-section: add-voters-to-the-poll -->

### Ajouter d’autres électeurs

Vous pouvez rouvrir **Gérer les électeurs** pour ajouter des personnes à tout moment, y compris avant l’ouverture d’un sondage programmé. Lorsque l’attribution automatique d’un vote aux nouveaux membres est activée, vous pouvez également la désactiver ici, et pour les sondages programmés vous pouvez modifier si les électeurs sont avertis à l’ouverture du vote. La fenêtre affiche également les électeurs déjà présents, en commençant par les personnes ajoutées le plus récemment. Saisissez un nom pour rechercher une personne, ou utilisez les commandes de pagination pour parcourir une liste plus longue.

<!-- translation-section: remove-people-from-the-poll -->

### Retirer des personnes du sondage

Sélectionnez le bouton de corbeille à côté d’une personne et confirmez avec **Supprimer l'électeur** pour lui retirer le droit de voter dans ce sondage. Par exemple, une personne qui organise un vote du conseil peut se retirer si elle n’est pas autorisée à voter.

![La fenêtre Gérer les électeurs affichant les électeurs déjà présents, avec le bouton de corbeille d’un électeur mis en évidence](proposal_invite_remove.png)

Il est impossible de retirer des personnes d’un sondage anonyme. Dans les sondages utilisant des [poids du vote](/en/user_manual/polls/weighted_voting), les administrateurs du fil peuvent également consulter et modifier ces poids ici.

<!-- translation-section: remind-people-to-vote -->

### Rappeler aux personnes de voter

Sélectionnez **Rappel** sur le sondage, choisissez les destinataires (par exemple **Personnes en attente de vote**), ajoutez un message, puis sélectionnez **Rappel** pour l’envoyer.

Pour envoyer un rappel aux électeurs de plusieurs sondages ouverts à la fois, ouvrez l’onglet **Sondages**, sélectionnez les icônes des sondages que vous souhaitez inclure, puis choisissez **Rappel**. Vous pouvez envoyer un rappel aux personnes qui n’ont pas voté ou à toutes les personnes invitées à voter ; si l’un des sondages sélectionnés est anonyme, les rappels ne peuvent être envoyés qu’à toutes les personnes invitées à voter.

![Un rappel adressé aux personnes qui n’ont pas voté, avec un message concernant la date limite de la décision](proposal_remind.png)

<!-- translation-section: view-notification-history -->

### Consulter l’historique des notifications

Ouvrez le menu à trois points (**⋯**) du sondage et sélectionnez **Historique des notifications** pour voir qui a été invité, quand chaque invitation a été envoyée et si elle a été lue, lorsque cette information est disponible.

![L’historique des notifications affichant les destinataires d’une invitation à un sondage](../settings/proposal_notification_history.png)

<!-- translation-section: close-early -->

### Clôturer un sondage de manière anticipée

Sélectionnez **Clôture anticipée** lorsque tout le monde a voté ou que le sondage n’a plus besoin de rester ouvert.

<!-- translation-section: reopen -->

### Rouvrir un sondage

Sélectionnez **Rouvrir** sur un sondage clôturé, puis définissez une nouvelle date de clôture et une nouvelle heure. Les sondages qui masquent les résultats jusqu’à la clôture du vote, y compris les sondages anonymes, ne peuvent pas être rouverts ; vous pouvez reporter leur heure de clôture tant qu’ils sont encore ouverts.
