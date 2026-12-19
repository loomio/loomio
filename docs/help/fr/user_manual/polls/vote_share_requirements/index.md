---
title: Exigences de répartition des votes
source_revision: d93e440de695331315771f8508cf917397c142e9
source_file: docs/help/en/user_manual/polls/vote_share_requirements/index.md
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-19'
sections:
  introduction: bfe672c0f61b33dd
  eligible-voters-and-votes-cast: 7c8fcdebbd66f6db
  different-vote-share-requirements: 82feaa7a04c57c6c
  detailed-example: 53178bd6f88ae9b1
  exclude-from-votes-cast: c5ad27129c142f8e
generated:
  introduction: f75abda6751b0803
  eligible-voters-and-votes-cast: e79bdc7418280a96
  different-vote-share-requirements: 0f5f596e9eec9684
  detailed-example: 1b3c5e704bf7e5d9
  exclude-from-votes-cast: a25f55d57711cc44
title_source: a654891ca817844e
title_generated: '4123971380273484'
---

<!-- translation-section: introduction -->

# Exigences de répartition des votes

Définissez une exigence de répartition des votes pour une option lorsqu’une proposition doit recueillir un pourcentage minimum de soutien, ou rester en dessous d’un pourcentage maximum d’opposition, pour être adoptée.

Vous pouvez combiner les exigences de répartition des votes avec un [quorum](/en/user_manual/polls/quorum/) pour exiger à la fois une participation suffisante et une répartition précise des votes.

Dans le formulaire de proposition, cliquez sur l’icône de modification à côté d’une option.

<!-- translation-section: eligible-voters-and-votes-cast -->

## Électeurs éligibles et votes exprimés

Le pourcentage peut être calculé à partir des **Votes exprimés** ou des **Électeurs éligibles**, à l’aide de l’une des quatre comparaisons suivantes : **Au moins**, **Plus de**, **Pas plus de** ou **Moins de**.

**Électeurs éligibles** désigne toutes les personnes qui peuvent voter sur la proposition. **Votes exprimés** désigne uniquement les votes qui ont été soumis.

Une exigence d’**Au moins 75 %** des électeurs éligibles est satisfaite lorsque 75 pour cent ou plus de l’ensemble des électeurs éligibles choisissent cette option. Une exigence de **Plus de 50 %** des votes exprimés nécessite strictement plus de la moitié des votes soumis ; une répartition exacte à 50–50 ne suffit donc pas.

Une exigence fondée sur les votes exprimés évalue uniquement les votes soumis, quel que soit le taux de participation global. Ajoutez un [quorum](/en/user_manual/polls/quorum/) lorsque votre processus exige également un niveau minimum de participation.

Avec le [vote pondéré](/en/user_manual/polls/weighted_voting), les deux bases de calcul utilisent les poids des votes. **Poids des votes exprimés** compare le total pondéré de l’option au poids total des votes exprimés. **Poids des votes éligibles** compare ce total au poids total des votes de tous les électeurs éligibles, y compris les personnes qui n’ont pas voté. Par exemple, un électeur dont le poids du vote est de 70 sur un total de 100 pour l’ensemble des électeurs éligibles peut satisfaire à lui seul une exigence de 60 pour cent d’accord fondée sur le poids des votes éligibles.

<!-- translation-section: exclude-from-votes-cast -->

## Exclure une option des votes exprimés

Cochez **Exclure des votes exprimés** pour une option de réponse — le plus souvent **Abstention** — lorsque vos règles comptent les abstentions dans la participation et le quorum, mais les écartent du calcul du pourcentage des votes exprimés.

Par exemple, dans une proposition comportant **Oui**, **Non** et **Abstention**, le fait d’exclure **Abstention** des votes exprimés et de définir **Oui** sur **Plus de 50 % des Votes exprimés** signifie que la proposition est adoptée dès lors que plus de personnes votent **Oui** que **Non**, quel que soit le nombre de personnes qui choisissent **Abstention**. Toute personne qui vote **Abstention** compte toujours dans la participation et le quorum.

Une option exclue des votes exprimés ne peut pas elle-même être comparée aux **Votes exprimés** (ni au **Poids des votes exprimés**), mais elle peut toujours être comparée aux **Électeurs éligibles** (ou au **Poids des votes éligibles**).

<!-- translation-section: different-vote-share-requirements -->

## Différentes exigences de répartition des votes

Une proposition peut comporter des exigences pour plusieurs options. Par exemple :

- L’accord doit représenter au moins 75 pour cent des électeurs éligibles.
- L’abstention doit représenter au maximum 30 pour cent des votes exprimés.
- Le blocage doit représenter au maximum 0 pour cent des votes exprimés.

Définir une option sur **Pas plus de 0 %** est une pratique courante. Cela signifie que la proposition ne peut pas être adoptée si une personne choisit cette option. Appliquez ce réglage à **Blocage** pour qu’un seul blocage empêche l’adoption de la proposition. Le modèle intégré **Majorité** utilise **Plus de 50 % des Votes exprimés** sur **Oui**.

Avec le vote pondéré, seul un blocage dont le poids du vote est positif dépasse une exigence de 0 pour cent. Un blocage dont le poids du vote est de `0` n’ajoute aucun poids au résultat.

Vous pouvez également ajouter des exigences à un [modèle de sondage](/en/user_manual/polls/poll_templates/) pour que les nouvelles propositions créées à partir de ce modèle les utilisent par défaut.

<!-- translation-section: detailed-example -->

## Exemple détaillé

All Hands Sailing Club vote sur une motion statutaire visant à fixer la cotisation annuelle 2026–27 à 165 $ au tarif standard et à 75 $ au tarif étudiant et solidaire. Cinq membres du comité sont éligibles au vote.

Les statuts du club exigent qu’au moins 75 pour cent des électeurs éligibles expriment leur accord. Ryan modifie l’option **D’accord** de la proposition, active son exigence de répartition des votes et la définit sur **Au moins 75 % des Électeurs éligibles**.

![L’option Accord exigeant l’accord d’au moins 75 pour cent des électeurs éligibles, montrant le sélecteur Électeurs éligibles et Votes exprimés](./agree-vote-option.png)

Ryan définit également un quorum de 60 pour cent. Ryan et Jo votent Accord. Tous les votes soumis soutiennent la proposition, mais ils ne représentent que 40 pour cent des électeurs éligibles. Aucune des deux exigences n’est donc satisfaite.

![Deux personnes sur cinq ont voté Accord et aucune des deux exigences n’est satisfaite](./first-vote-breakdown.png)

Hannah et Tessa votent ensuite Accord, tandis que Liam vote Désaccord. Les cinq personnes ont voté, ce qui permet d’atteindre le quorum, et quatre électeurs éligibles sur cinq ont exprimé leur accord. Le taux d’accord de 80 pour cent dépasse l’exigence de répartition des votes de 75 pour cent. Les deux exigences affichent donc des coches vertes.

![Les cinq personnes ont voté et les deux exigences sont satisfaites](./final-vote-breakdown.png)
