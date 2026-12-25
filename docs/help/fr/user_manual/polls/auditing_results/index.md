---
sections:
  introduction: 05ae0f035d460a8e
  before-voting-opens: f56fb30c73868f11
  who-can-audit: c52a5739e25323a3
  named-polls: 1c031f4364750ee4
  anonymous-unweighted-polls: d645049b156b2894
  anonymous-weighted-polls: b1c780398a60ccaf
  stv-elections: 346cdb2c4af823b4
  scope-of-audit: 0fbf2477c62a6e0e
  auditing-tools: a19d0b541fb1e397
generated:
  introduction: 7a9732bffeb1af18
  before-voting-opens: 98d261bc74647680
  who-can-audit: bd92f13ac132f9ef
  named-polls: 6b4de54507c04c4f
  anonymous-unweighted-polls: 663427b9bd9a7329
  anonymous-weighted-polls: 570a8a1d496d0d00
  stv-elections: 48bf28c775aca7b6
  scope-of-audit: '064988012d4174cd'
  auditing-tools: 4bd2ffb4effa4a55
title: Auditer les résultats d'un sondage
title_source: e2e498696f185576
title_generated: 6994f8728c18812a
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-26'
source_revision: d3547696230b4d7f4ecefb4154ac0b1b979c96d6
source_file: docs/help/en/user_manual/polls/auditing_results/index.md
---

<!-- translation-section: introduction -->

# Auditer les résultats d'un sondage

<!-- seo-description: Comment vérifier les électeurs éligibles, les poids de vote verrouillés, les totaux de participation et les résultats pour les sondages nominatifs, anonymes, pondérés et STV dans Loomio. -->

Loomio met à la disposition des membres et des administrateurs des outils intégrés pour vérifier qui était autorisé à voter, confirmer que les totaux des votes attribués, exprimés et non exprimés concordent, et vérifier les résultats publiés.

La portée d'un audit dépend du fait que le sondage soit nominatif ou [anonyme](/en/user_manual/polls/anonymous_voting), que le [vote pondéré](/en/user_manual/polls/weighted_voting) soit activé, et qu'il s'agisse d'une [Élection (STV)](/en/user_manual/polls/stv).

<!-- translation-section: auditing-tools -->

## Outils d'audit

La plupart des audits s'appuient sur deux endroits dans Loomio — la page **Votes** et les exports tableur du sondage — ainsi que sur deux exports facultatifs pour la vérification avant le vote et les élections STV :

- **La page Votes (`View votes`) :** Affiche les totaux des votes attribués, exprimés et en attente (y compris les totaux de poids de vote sur les sondages pondérés), répertorie chaque électeur éligible en indiquant qui l'a invité et quand il a rejoint, signale toute personne ajoutée après l'ouverture du vote (**Ajouté après l'ouverture**), et vous permet de rechercher ou de filtrer par **A voté** et **N’a pas voté**.
- **Exports tableur (`XLSX` et `CSV`) :** Disponibles depuis **Voir les votes** ou le menu du sondage après la clôture du vote (ou lorsque les résultats sont visibles sur les sondages nominatifs). Chaque fichier contient trois sections ou feuilles : **Sondage** (paramètres, heures d'ouverture et de clôture, quorum, et totaux des votes attribués, exprimés et non exprimés), **Options** (les résultats calculés), et **Votes** (sondages nominatifs) ou **Électeurs** (sondages anonymes clôturés) afin que vous puissiez vérifier les sommes directement dans Excel ou Google Sheets.
- **Export de la liste électorale avant le vote (`XLSX` et `CSV`) :** Disponible pour les administrateurs du sondage dans **Gérer les électeurs** avant la clôture d'un sondage, afin qu'un scrutateur ou un second administrateur puisse vérifier les électeurs éligibles et les poids de vote configurés avant le début du vote. Il n'indique jamais si une personne a voté ni aucun résultat.
- **Export des bulletins BLT (Élection / STV uniquement) :** Disponible depuis **Voir les votes** ou le menu du sondage après la clôture d'une élection STV. Répertorie les classements de candidats regroupés sans l'identité des électeurs afin que chacun puisse recompter l'élection dans un outil de dépouillement STV indépendant.

<!-- translation-section: who-can-audit -->

## Qui peut auditer

Toute personne autorisée à consulter les résultats d'un sondage clôturé peut ouvrir **Voir les votes** et télécharger son export **XLSX** ou **CSV** (ainsi que l'export **BLT** pour les élections STV).

- **Statut de participation (qui a voté) :** Dans les sondages anonymes, l'indication précisant si chaque personne a voté (`vote_cast`) n'est affichée qu'une fois qu'un nombre suffisant de personnes distinctes ont participé : au moins le quorum du sondage (mesuré en nombre d'électeurs), sinon au moins la moitié des électeurs éligibles, et jamais moins de trois électeurs.
- **Poids de vote individuels :** Dans les sondages pondérés nominatifs, toute personne pouvant voir les votes voit le poids du vote de chaque électeur. Dans les sondages pondérés anonymes clôturés, les administrateurs et les membres disposent du même accès aux résultats et aux données d'audit : une fois le seuil de participation atteint, chaque membre du groupe, électeur du sondage et administrateur du sondage voit le poids verrouillé de chaque électeur afin que chacun puisse agir en tant que scrutateur et vérifier les sommes pondérées. En dessous de ce seuil, chaque électeur ne voit que son propre poids. Les visiteurs qui ne sont ni membres du groupe ni électeurs sur un sondage public ne voient que les noms.
- **Adresses e-mail :** Affichées uniquement aux administrateurs du groupe, pour distinguer les personnes portant le même nom.

<!-- translation-section: before-voting-opens -->

## Avant l'ouverture du vote

Pour les votes formels, les comités ou les assemblées générales annuelles, préparez et enregistrez la liste électorale avant le début du vote :

1. Créez le sondage et choisissez **Enregistrer comme brouillon (ouvrir plus tard)** ou planifiez une heure d'ouverture ultérieure à l'étape 3 (**Ouverture et clôture**).
2. Ouvrez **Gérer les électeurs** pour vérifier les électeurs éligibles et ajuster les poids de vote individuels.
3. Sélectionnez **Exporter la liste électorale (XLSX)** ou **Exporter la liste électorale (CSV)** afin de conserver une copie des électeurs éligibles et de leurs poids configurés avant le début du vote.
4. Demandez à un scrutateur ou à un second administrateur de vérifier la liste exportée et de confirmer le poids de vote total attribué.
5. Ouvrez le vote une fois la liste approuvée.

Dans les sondages anonymes, l'anonymat, le vote pondéré, la suppression d'électeurs et les poids de vote existants sont verrouillés définitivement dès l'ouverture du vote. Les administrateurs peuvent toujours ajouter des électeurs pendant que le vote est ouvert et exporter la liste électorale à jour à tout moment avant la clôture ; la liste électorale exportée avant la clôture n'indique jamais si une personne a voté ni aucun résultat.

<!-- translation-section: named-polls -->

## Auditer les sondages nominatifs

Les sondages nominatifs enregistrent l'identité de chaque électeur ainsi que ses choix, son horodatage et le poids de son vote.

1. Téléchargez l'export **XLSX** (ou **CSV**) après la clôture du sondage.
2. Dans la feuille **Votes**, confirmez que chaque ligne correspond à un électeur éligible et vérifiez son `vote_weight` (pour les sondages pondérés).
3. Comptez les lignes comportant un horodatage `cast_at` et confirmez que le total correspond à `vote_count_cast` dans la feuille **Sondage**. Pour les sondages pondérés, faites la somme de `vote_weight` pour les lignes exprimées et non exprimées, et confirmez qu'elles correspondent à `vote_weight_cast` et `vote_weight_uncast`.
4. Recalculez le total de chaque option directement à partir des colonnes par option de la feuille **Votes** (en multipliant chaque choix par `vote_weight` pour les sondages pondérés) et comparez-le avec la feuille **Options**.

<!-- translation-section: anonymous-unweighted-polls -->

## Auditer les sondages anonymes non pondérés

Les sondages anonymes non pondérés stockent des bulletins détachés, sans identité d'électeur, sans horodatage et sans ordre de soumission. Les exports contiennent la liste de participation et les totaux agrégés par option, sans bulletins individuels.

1. Téléchargez l'export **XLSX** (ou **CSV**) après la clôture du sondage.
2. Dans la feuille **Électeurs**, confirmez le corps électoral éligible et vérifiez tous les électeurs marqués `added_after_open`.
3. Lorsque le seuil de participation est atteint, comptez les lignes `vote_cast = TRUE` et `vote_cast = FALSE` et vérifiez qu'elles correspondent à `vote_count_cast`, `vote_count_uncast` et `vote_count_eligible` dans la feuille **Sondage**.
4. Dans la feuille **Options**, rapprochez les totaux des options de `vote_count_cast` :
   - **Proposition** et **Choix multiple à choix unique :** La somme des votes par option plus **Aucune des réponses ci-dessus** (si cette option est activée) est égale à `vote_count_cast`.
   - **Choix multiple à choix multiples :** Le total de chaque option est au plus égal à `vote_count_cast`, et le nombre total de sélections se situe entre les limites minimale et maximale de choix du sondage multipliées par `vote_count_cast`.
   - **Vote à points :** Le nombre total de points répartis sur l'ensemble des options est au plus égal à `points_per_voter × vote_count_cast`.
   - **Sondage d'évaluation :** Le score total de chaque option se situe entre `score_min × vote_count_cast` et `score_max × vote_count_cast`.
   - **Classement par préférence :** Lorsque chaque électeur classe le même nombre d'options `n`, le total des points sur l'ensemble des options est égal à `vote_count_cast × n × (n + 1) ÷ 2`.

<!-- translation-section: anonymous-weighted-polls -->

## Auditer les sondages anonymes pondérés

Dans les sondages anonymes pondérés, Loomio ne stocke jamais de bulletins pondérés individuels ni de décomptes d'électeurs par option. Stocker un bulletin associé à un poids distinctif (tel que `12.375`) ou associer des effectifs par option à des totaux pondérés pourrait révéler le vote de certains électeurs. Au lieu de cela, chaque vote est directement ajouté aux totaux pondérés des options choisies au moment de sa soumission.

1. Comparez la liste électorale exportée avant l'ouverture (si elle a été exportée avant le début du vote) avec la feuille **Électeurs** de l'export **XLSX** ou **CSV** clôturé afin de confirmer que les poids existants n'ont pas changé et d'identifier tout électeur ajouté tardivement (`added_after_open = TRUE`).
2. Dans la feuille **Électeurs**, vérifiez à la fois le nombre d'électeurs et les sommes des poids :
   - Comptez les lignes `vote_cast = TRUE` et `vote_cast = FALSE` et comparez-les à `vote_count_cast` et `vote_count_uncast` dans la feuille **Sondage**.
   - Faites la somme de `vote_weight` pour les lignes où `vote_cast = TRUE` et confirmez qu'elle est égale à `vote_weight_cast`.
   - Faites la somme de `vote_weight` pour les lignes où `vote_cast = FALSE` et confirmez qu'elle est égale à `vote_weight_uncast`.
   - Confirmez que `vote_weight_cast + vote_weight_uncast = vote_weight_eligible`.
3. Dans la feuille **Options**, rapprochez la colonne pondérée `score` de `vote_weight_cast` :
   - **Proposition** et **Choix multiple à choix unique :** La somme des scores pondérés des options plus `vote_weight_none_of_the_above` (si cette option est activée) est égale à `vote_weight_cast`.
   - **Choix multiple à choix multiples :** Le score pondéré de chaque option est au plus égal à `vote_weight_cast`, et la somme des scores pondérés des options se situe dans l'intervalle `[choice_count_min, choice_count_max] × vote_weight_cast`.
   - **Vote à points :** La somme des scores pondérés des options est au plus égale à `points_per_voter × vote_weight_cast`.
   - **Sondage d'évaluation :** La moyenne pondérée `average` de chaque option se situe entre `score_min` et `score_max`, et son `score` pondéré se situe entre `score_min × vote_weight_cast` et `score_max × vote_weight_cast`.
   - **Classement par préférence :** Lorsque chaque électeur classe le même nombre d'options `n`, la somme des scores pondérés des options est égale à `vote_weight_cast × n × (n + 1) ÷ 2`.

Par exemple, si trois électeurs ayant des poids de `2`, `1` et `1` votent sur une Proposition (et qu'un électeur ayant un poids de `2` ne vote pas), la feuille **Électeurs** totalise un poids exprimé de `4` et un poids non exprimé de `2` (`6` éligibles), et les votes pondérés de la feuille **Options** répartis entre Accord, Désaccord et Abstention totalisent `4`.

<!-- translation-section: stv-elections -->

## Auditer les sondages Élection (STV)

Les sondages [Élection (STV)](/en/user_manual/polls/stv) sont toujours non pondérés et peuvent être audités en deux étapes : vérifier la liste électorale, puis recompter indépendamment les bulletins.

1. Téléchargez l'export **XLSX** (ou **CSV**) et vérifiez la feuille **Électeurs** (ou la feuille **Votes** pour les élections nominatives) afin de confirmer l'éligibilité et de vérifier que `vote_count_cast + vote_count_uncast = vote_count_eligible`.
2. Téléchargez l'export **BLT** depuis **Voir les votes** ou le menu du sondage. Le fichier BLT liste les classements des candidats regroupés par ordre identique avec le nombre de bulletins correspondants, sans identité d'électeur, sans identifiant de bulletin ni ordre de soumission.
3. Confirmez que la somme des nombres de bulletins dans le fichier BLT est égale à `vote_count_cast` dans la feuille **Sondage**.
4. Importez le fichier BLT dans un outil indépendant de dépouillement STV configuré avec les mêmes sièges, la même méthode de dépouillement (STV écossais ou STV de Meek) et le même quota (Droop ou Hare) afin de vérifier les candidats élus et les transferts tour par tour.

<!-- translation-section: scope-of-audit -->

## Ce qu'un audit Loomio prouve et ne prouve pas

Un audit Loomio permet aux administrateurs et aux membres de vérifier de manière indépendante :

- qui était autorisé à voter, qui l'a invité et si quelqu'un a été ajouté après l'ouverture ;
- les poids de vote exacts verrouillés pour chaque électeur ;
- que les nombres d'électeurs et les poids de vote attribués, exprimés et non exprimés concordent ;
- que les totaux des options et les calculs du quorum concordent avec la participation exprimée ; et
- pour les élections STV, qu'un recomptage indépendant des classements BLT exportés produit les mêmes élus.

Dans les sondages anonymes, Loomio assure une séparation au niveau applicatif entre l'identité des électeurs et les choix soumis. Il ne fournit pas de preuves cryptographiques (telles que des reçus vérifiables de bout en bout) protégeant contre un opérateur de serveur ayant un accès direct à la base de données, aux sauvegardes ou au code en cours d'exécution. Les organisations soumises à des exigences légales de vérification cryptographique ont besoin d'un système de vote conçu spécifiquement pour ce modèle.
