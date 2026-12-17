---
title: Quorum
source_revision: d5292319e5aec268f9803c3573f75f68c894a0f5
source_file: docs/help/en/user_manual/polls/quorum/index.md
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-18'
sections:
  introduction: 1fbd8870fffa4778
  example-scenario: 3d9a26fb11dffb60
generated:
  introduction: e8330f5582282a10
  example-scenario: d720c0adcf1d3fae
title_source: 18ed8b6c5ab90343
title_generated: 18ed8b6c5ab90343
---

<!-- translation-section: introduction -->

# Quorum

Un quorum est le pourcentage minimum d’électeurs habilités à voter qui doivent participer pour qu’un sondage soit valide. Utilisez-le lorsque votre processus de décision exige un niveau minimum de participation.

Avec le [vote pondéré](/en/user_manual/polls/weighted_voting), le quorum tient compte du poids des votes. Par exemple, Mateo a un poids du vote de `2`, Ryan de `1` et Jo de `1`. Si seul Mateo vote, la moitié du poids total des votes des électeurs habilités à voter est représentée. Si Ryan vote également, la participation atteint 75 %, ce qui satisfait un quorum de 60 %.

Lors de la création d’un sondage, ouvrez **Plus de paramètres** et saisissez le pourcentage requis dans **Quorum**. Laissez le champ vide si aucun quorum n’est requis.

![Le paramètre Quorum avec un quorum de participation de 60 %](./quorum-section.png)

Vous pouvez également définir un quorum dans un [modèle de sondage](/en/user_manual/polls/poll_templates/) afin que les sondages créés à partir de ce modèle l’utilisent par défaut.

Si un sondage est clôturé sans atteindre le quorum, Loomio indique que le quorum n’a pas été atteint. Le sondage n’est pas automatiquement prolongé ni annulé. Un administrateur du fil peut rouvrir le sondage (si cela est autorisé) ou partager une conclusion expliquant la suite.

<!-- translation-section: example-scenario -->

## Exemple de scénario

Le club de voile All Hands vote sur l’utilisation de 2 800 $ issus de la réserve des régates du club pour les championnats côtiers régionaux.

Mateo sélectionne **Lancer un vote**, choisit un modèle de proposition, renseigne le titre, les détails, les options et la durée, puis limite le vote aux cinq membres du comité responsables du financement des régates. Comme le club exige une participation de 60 % pour les dépenses issues de la réserve, Mateo saisit **60** dans **Quorum** sous **Plus de paramètres** et lance la proposition.

Mateo et Ryan votent Accord. Le graphique se met à jour, mais deux électeurs sur les cinq habilités à voter ne représentent que 40 % de participation ; le quorum n’est donc pas encore atteint.

![Deux votes exprimés sur cinq et quorum pas encore atteint](pie-chart-40.png)

Jo vote ensuite Accord. Trois des cinq électeurs habilités à voter ont participé, atteignant ainsi le quorum de 60 %. Une coche verte indique désormais que l’exigence est satisfaite. Mateo peut clôturer le sondage avant la date prévue ou attendre les électeurs restants.

![Trois votes exprimés sur cinq et quorum de 60 % atteint](pie-chart-60.png)
