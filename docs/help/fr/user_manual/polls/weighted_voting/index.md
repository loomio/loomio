---
sections:
  introduction: 566ce8dda668a638
  set-members-vote-weights: 8bd2b5e12c62cc9a
  use-weighted-voting-in-a-poll: 3ef6a6c6f756931c
  results: f42cf4ba1a8fe022
generated:
  introduction: 05c6976a2059a073
  set-members-vote-weights: f3b5ea4575326a20
  use-weighted-voting-in-a-poll: e4bcc01fa7b34a52
  results: 33d0794ecc0dc190
title: Vote pondéré
title_source: 0b971991dfcacbab
title_generated: 2f371212e65b0c61
source_revision: 5afc0e1e6af2d772c11f3fd94efc0a183d7c61af
source_file: docs/help/en/user_manual/polls/weighted_voting/index.md
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-30'
---

<!-- translation-section: introduction -->

# Vote pondéré

Le vote pondéré permet à certains votes de compter davantage que d’autres en attribuant un poids du vote à chaque électeur. Par exemple :

- Une communauté résidentielle attribue un vote à chaque propriété. Un membre qui représente trois propriétés a un poids du vote de `3`.
- Une coopérative de travailleurs accorde le droit de vote après une période définie d’adhésion. Les membres plus récents reçoivent un poids du vote de `0`, ce qui leur permet de participer à la discussion et d’essayer de voter sans influencer le résultat.
- Une entreprise attribue des votes aux actionnaires selon leur participation au capital. Une personne qui détient 12,5 % des actions a un poids du vote de `12.5`.

<!-- translation-section: set-members-vote-weights -->

## Définir les poids des votes des membres

Un administrateur du groupe peut ouvrir l’onglet **Membres** du groupe, sélectionner **Actions** et choisir **Modifier les pondérations des votes**. Saisissez les poids des votes (`0` ou plus, avec jusqu’à trois décimales) à côté de chaque membre et sélectionnez **Sauvegarder les poids des votes**. Vous pouvez rechercher une personne par son nom ou son adresse e-mail, ou sélectionner **Définir tous les poids de vote** pour définir le poids du vote par défaut pour tout le monde dans le groupe.

![Poids des votes des membres du groupe](member-weights.png)

Le poids du vote d’un membre est copié dans chaque sondage auquel ce membre est ajouté. Le modifier par la suite n’affecte pas les sondages existants.

<!-- translation-section: use-weighted-voting-in-a-poll -->

## Utiliser le vote pondéré dans un sondage

Dans le formulaire du sondage, sélectionnez **Utiliser le vote pondéré**. Pour les sondages nominatifs, vous pouvez activer ou désactiver le vote pondéré après l’ouverture du vote (pour les sondages anonymes, il est verrouillé à l’ouverture du vote). Le désactiver réinitialise tous les poids des votes du sondage à `1`, et les poids des votes personnalisés pour ce sondage sont perdus.

Si votre groupe utilise le vote pondéré dans le cadre d’un processus régulier, activez **Utiliser le vote pondéré** dans un [modèle de sondage](/en/user_manual/polls/poll_templates). Les sondages créés à partir de ce modèle utiliseront le vote pondéré par défaut.

![Le paramètre Utiliser le vote pondéré dans un sondage](poll-setting.png)

Le vote pondéré fonctionne avec les types de sondages suivants : [Proposition](/en/user_manual/polls/proposals), [Choix multiple](/en/user_manual/polls/choose), [Vote à points](/en/user_manual/polls/allocate), [Sondage d’évaluation](/en/user_manual/polls/score) et [Classement par préférence](/en/user_manual/polls/rank).

Vous pouvez combiner le vote pondéré avec le [vote anonyme](/en/user_manual/polls/anonymous_voting) dans ces mêmes types de sondages. Lorsque ces deux paramètres sont activés, configurez le sondage comme suit :

1. À l’étape 1 (**Détails**), activez à la fois **Les votes sont anonymes** et **Utiliser le vote pondéré**.
2. À l’étape 2 (**Électeurs**), choisissez qui votera.
3. À l’étape 3 (**Ouverture et clôture**), sélectionnez **Enregistrer comme brouillon (ouvrir plus tard)** si vous devez ajuster les poids des votes individuels au-delà des valeurs par défaut de votre groupe.
4. Ouvrez **Gérer les électeurs** sur le brouillon du sondage pour ajuster les poids individuels, retirer des électeurs ou exporter la liste électorale pour vérification avant le début du vote, puis sélectionnez **Ouvrir le vote**.

Une fois le vote ouvert, les poids des votes sont verrouillés définitivement et chaque vote est ajouté directement aux totaux pondérés au lieu d’être enregistré comme un bulletin individuel. Les résultats affichent uniquement les totaux pondérés, sans le nombre d’électeurs par option.

Vous pouvez toujours ajouter des électeurs dans **Gérer les électeurs** lorsqu’un sondage pondéré anonyme est ouvert. Chaque électeur ajouté après l’ouverture reçoit son poids du vote actuel dans le groupe (ou `1` s’il n’est pas membre du groupe), et ce poids ne peut plus être modifié sur le sondage par la suite. Si une personne rejoint le groupe après l’ouverture du vote et a besoin d’un poids personnalisé, définissez son poids du vote sur la page **Membres** du groupe avant de l’ajouter au sondage, et laissez **Attribuer aussi un vote aux personnes qui rejoignent ce groupe plus tard** décoché afin qu’elle ne soit pas automatiquement ajoutée avec un poids de `1`.

Sélectionnez **Gérer les électeurs**, puis sélectionnez le poids du vote à côté du nom d’une personne pour modifier le poids du vote d’un électeur, ou sélectionnez **Définir tous les poids de vote** pour modifier celui de tous les électeurs. Vous pouvez copier le poids du vote de chaque membre depuis le groupe ou attribuer la même valeur à tout le monde. Les électeurs qui ne sont pas membres du groupe reçoivent un poids du vote de `1`. Pour les sondages pondérés anonymes, les poids des votes ne peuvent être modifiés qu’avant l’ouverture du vote.

![Électeurs d’un sondage avec des poids des votes individuels](poll-voter-weights.png)

<!-- translation-section: results -->

## Résultats

Pour les sondages nominatifs, les résultats affichent côte à côte les totaux non pondérés et les totaux pondérés :

- Les sondages Proposition et Choix multiple affichent **Votes** et **Votes pondérés**.
- Les sondages Vote à points, Sondage d’évaluation et Classement par préférence affichent **Points** et **Points pondérés**.

Pour les sondages pondérés anonymes, les résultats affichent uniquement les totaux pondérés et les pourcentages, afin que le nombre d’électeurs par option ne puisse pas être combiné avec les totaux pondérés pour identifier des électeurs individuels. Les sondages Vote à points et Classement par préférence omettent également les moyennes par option ; les sondages d’évaluation conservent les moyennes pondérées.

Le graphique affiche le résultat pondéré. Sélectionnez l’en-tête d’une colonne pour afficher les données de cette colonne dans le graphique. Pour les sondages nominatifs, toute personne qui peut voir les votes peut voir le poids du vote de chaque électeur. Pour les sondages pondérés anonymes clôturés, une fois qu’un nombre suffisant d’électeurs distincts ont participé, chaque membre du groupe, électeur du sondage et administrateur du sondage voit le poids du vote verrouillé de chaque électeur afin que chacun puisse vérifier les totaux ; en dessous de ce seuil, chaque électeur ne voit que son propre poids du vote. Consultez [Vérifier les résultats d’un sondage](/en/user_manual/polls/auditing_results) pour savoir comment vérifier les poids des votes attribués, exprimés et non exprimés.

Pour les sondages Proposition et Choix multiple, la ligne **N’a pas voté** affiche le nombre d’électeurs qui n’ont pas encore voté dans la colonne **Votes** et le poids total de leurs votes dans la colonne **Votes pondérés**. Ces colonnes et **% du poids des votes éligibles** incluent les personnes qui n’ont pas voté dans le graphique. **% du poids des votes exprimés** laisse la ligne **N’a pas voté** vide et l’exclut du graphique.

Les poids des votes s’appliquent également au [quorum](/en/user_manual/polls/quorum) et aux [exigences de part des votes](/en/user_manual/polls/vote_share_requirements).

Dans l’exemple ci-dessous, Mateo vote **D’accord** avec un poids du vote de `2`. Trois personnes votent **Désaccord**, avec des poids des votes de `1`, `0` et `0`. Deux personnes, dont les poids des votes sont de `2` et `1`, n’ont pas voté.

L’option Accord recueille un des quatre votes exprimés, mais deux tiers du poids des votes exprimés. La moitié du poids des votes admissibles a participé au vote : le quorum de 60 pour cent n’a donc pas été atteint.

![Résultat d’une proposition avec les votes et les votes pondérés](weighted-proposal-result.png)
