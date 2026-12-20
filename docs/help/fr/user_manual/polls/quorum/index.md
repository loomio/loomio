---
title: Quorum
source_revision: d93e440de695331315771f8508cf917397c142e9
source_file: docs/help/en/user_manual/polls/quorum/index.md
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-19'
sections:
  introduction: 636ef6d4a8c3243e
  example-scenario: 4d7f0deadb9e92ec
generated:
  introduction: 61eca6fae7454f5b
  example-scenario: a78ab6a6bb994685
title_source: 18ed8b6c5ab90343
title_generated: 18ed8b6c5ab90343
---

<!-- translation-section: introduction -->

# Quorum

Un quorum est le pourcentage minimum d’électeurs habilités à voter qui doivent participer pour qu’un sondage soit valide. Utilisez-le lorsque votre processus de décision exige un niveau minimum de participation.

Avec le [vote pondéré](/en/user_manual/polls/weighted_voting), le quorum tient compte du poids des votes. Par exemple, Mateo a un poids du vote de `2`, Ryan de `1` et Jo de `1`. Si seul Mateo vote, la moitié du poids total des votes des électeurs habilités à voter est représentée. Si Ryan vote également, la participation atteint 75 %, ce qui satisfait un quorum de 60 %.

Lors de la création d’un sondage, ouvrez **Plus de paramètres**, choisissez **Au moins** ou **Plus de** sous **Quorum**, puis saisissez le pourcentage requis. Utilisez **Au moins** lorsque l’atteinte du pourcentage exact satisfait le quorum (par exemple, 60 % ou plus), ou **Plus de** lorsque la participation doit être strictement supérieure au pourcentage (par exemple, plus de 50 % pour une majorité stricte). Laissez le champ vide si aucun quorum n’est requis.

![Le paramètre Quorum avec un quorum de participation de 60 %](./quorum-section.png)

Vous pouvez également définir un quorum dans un [modèle de sondage](/en/user_manual/polls/poll_templates/) afin que les sondages créés à partir de ce modèle l’utilisent par défaut.

Si un sondage est clôturé sans atteindre le quorum, Loomio indique que le quorum n’a pas été atteint. Le sondage n’est pas automatiquement prolongé ni annulé. Un administrateur du fil peut rouvrir le sondage (si cela est autorisé) ou partager une conclusion expliquant la suite.

<!-- translation-section: example-scenario -->

## Exemple de scénario

Le club de voile All Hands vote sur l’utilisation de 2 800 $ issus de la réserve des régates du club pour les championnats côtiers régionaux.

Mateo sélectionne **Lancer un vote**, choisit un modèle de proposition, renseigne le titre, les détails, les options et la durée, saisit **60** avec **Au moins** dans **Quorum** sous **Plus de paramètres**, lance la proposition et invite les cinq membres du comité responsables du financement des régates dans **Gérer les électeurs**.

Mateo et Ryan votent Accord. Le graphique se met à jour, mais deux électeurs sur les cinq habilités à voter ne représentent que 40 % de participation ; le quorum n’est donc pas encore atteint.

![Deux votes exprimés sur cinq et quorum pas encore atteint](pie-chart-40.png)

Jo vote ensuite Accord. Trois des cinq électeurs habilités à voter ont participé, atteignant ainsi le quorum de 60 %. Une coche verte indique désormais que l’exigence est satisfaite. Mateo peut clôturer le sondage avant la date prévue ou attendre les électeurs restants.

![Trois votes exprimés sur cinq et quorum de 60 % atteint](pie-chart-60.png)
