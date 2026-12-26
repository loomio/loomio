---
sections:
  introduction: 6d86b14bb22d38f7
  before-voting-opens: 6e862fda91c88605
  who-can-audit: c52a5739e25323a3
  scope-of-audit: 0fbf2477c62a6e0e
  auditing-tools: 73716a88edc8134b
  checking-eligibility-and-weights: 0f97ce697e4741e4
  reconciling-totals: 4e22e8592cffd52f
  checking-the-vote-count: bca3333a05230f5c
generated:
  introduction: 77a953267221bb86
  before-voting-opens: a2743117f58a10ea
  who-can-audit: bd92f13ac132f9ef
  scope-of-audit: '064988012d4174cd'
  auditing-tools: 8cfc04af162c5cbb
  checking-eligibility-and-weights: 553533fcfc2ee416
  reconciling-totals: d9237620db46e6b6
  checking-the-vote-count: 158898dc47acdb5b
title: Auditer les résultats d'un sondage
title_source: e2e498696f185576
title_generated: 6994f8728c18812a
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-26'
source_revision: 91894722aa3afead977454fbe8ace22bc9db91c8
source_file: docs/help/en/user_manual/polls/auditing_results/index.md
---

<!-- translation-section: introduction -->

# Auditer les résultats d'un sondage

<!-- seo-description: Comment vérifier les électeurs éligibles, les poids des votes verrouillés, les totaux de participation et les résultats pour les sondages nominatifs, anonymes, pondérés et STV dans Loomio. -->

Un audit aide un groupe, un conseil ou un scrutateur à vérifier qu'un vote s'est déroulé équitablement et que le résultat publié est cohérent. Dans Loomio, un audit répond à quatre questions pratiques :

- **Éligibilité :** Les bonnes personnes figuraient-elles sur la liste électorale, et quelqu'un a-t-il été ajouté après l'ouverture du vote ?
- **Poids des votes :** Chaque électeur disposait-il du bon poids du vote, et les poids ont-ils été verrouillés dès le début du vote ?
- **Rapprochement :** Les totaux attribués, exprimés et non exprimés (tant pour les électeurs que pour le poids du vote) concordent-ils ?
- **Vérification du dépouillement :** Que pouvez-vous vérifier vous-même dans un tableur ou un outil de dépouillement STV, et quelles informations Loomio masque-t-il pour protéger l'anonymat des électeurs ?

La portée d'un audit dépend du fait que le sondage soit nominatif ou [anonyme](/en/user_manual/polls/anonymous_voting), que le [vote pondéré](/en/user_manual/polls/weighted_voting) soit activé, et qu'il s'agisse d'une [Élection (STV)](/en/user_manual/polls/stv).

<!-- translation-section: auditing-tools -->

## Outils d'audit

La plupart des audits s'appuient sur deux endroits dans Loomio — la page **Votes** et les exports tableur du sondage — ainsi que sur deux exports facultatifs pour la vérification avant le vote et les élections STV :

- **La page Votes (`View votes`) :** Affiche les totaux attribués, exprimés et en attente (y compris les totaux de poids du vote sur les sondages pondérés), répertorie chaque électeur éligible en indiquant qui l'a invité et quand il a rejoint, signale toute personne ajoutée après l'ouverture du vote (**Ajouté après l'ouverture**), et vous permet de rechercher ou de filtrer par **A voté** et **N’a pas voté**.
- **Exports tableur (`XLSX` et `CSV`) :** Disponibles via **Exporter les résultats** sur **Voir les votes** ou dans le menu **...** du sondage après la clôture du vote (ou lorsque les résultats sont visibles sur les sondages nominatifs). Chaque fichier contient trois sections ou feuilles : **Sondage** (paramètres, heures d'ouverture et de clôture, quorum, et totaux attribués, exprimés et non exprimés), **Options** (les résultats calculés), et **Votes** (sondages nominatifs) ou **Électeurs** (sondages anonymes clôturés) afin que vous puissiez vérifier les sommes directement dans Excel ou Google Sheets.
- **Export de la liste électorale avant le vote (`XLSX` et `CSV`) :** Disponible pour les administrateurs du sondage via **Exporter la liste électorale** dans le menu **...** du sondage sur les sondages anonymes ou pondérés avant l'ouverture des résultats, afin qu'un scrutateur ou un second administrateur puisse vérifier les électeurs éligibles et les poids des votes configurés avant le début du vote. Il n'indique jamais si une personne a voté ni aucun résultat.
- **Export des bulletins BLT (Élection / STV uniquement) :** Disponible via **Exporter les résultats** sur **Voir les votes** ou dans le menu **...** du sondage après la clôture d'une élection STV. Répertorie les classements de candidats regroupés sans l'identité des électeurs afin que chacun puisse recompter l'élection dans un outil de dépouillement STV indépendant.

![Carte d'un sondage pondéré clôturé mettant en évidence Voir les votes et Exporter les résultats dans le menu du sondage](poll-audit-entry.png)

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
2. Ouvrez **Gérer les électeurs** pour vérifier les électeurs éligibles, ajuster les poids des votes individuels et confirmer le poids total des votes attribués.
3. Ouvrez le menu **...** du sondage, sélectionnez **Exporter la liste électorale**, puis téléchargez le fichier **XLSX** ou **CSV** afin de conserver une copie des électeurs éligibles et de leurs poids configurés avant le début du vote.
4. Demandez à un scrutateur ou à un second administrateur de vérifier la liste exportée et de confirmer le poids total des votes attribués.
5. Ouvrez le vote une fois la liste approuvée.

![Boîte de dialogue Exporter la liste électorale affichant les options de téléchargement XLSX et CSV pour la vérification avant le vote](pre-vote-voter-roll.png)

Dans les sondages anonymes, l'anonymat, le vote pondéré, la suppression d'électeurs et les poids des votes existants sont verrouillés définitivement dès l'ouverture du vote. Les administrateurs peuvent toujours ajouter des électeurs pendant que le vote est ouvert et exporter la liste électorale à jour à tout moment avant la clôture ; la liste électorale exportée avant la clôture n'indique jamais si une personne a voté ni aucun résultat.

<!-- translation-section: checking-eligibility-and-weights -->

## Vérifier l'éligibilité et les poids des votes

La vérification de la liste électorale fonctionne de la même manière pour tous les sondages — nominatifs ou anonymes, pondérés ou non pondérés.

Ouvrez **Voir les votes** ou téléchargez l'export **XLSX** (ou **CSV**) du sondage clôturé et examinez la feuille **Votes** (sondages nominatifs) ou la feuille **Électeurs** (sondages anonymes) :

- Confirmez que chaque ligne correspond à un électeur éligible, et vérifiez qui l'a invité et quand il a été ajouté.
- Examinez toute personne marquée **Ajouté après l'ouverture** (`added_after_open = TRUE` dans l'export) pour confirmer que les ajouts tardifs étaient prévus.
- Sur les sondages pondérés, confirmez le `vote_weight` de chaque électeur. Si vous avez exporté une liste électorale avant l'ouverture du vote, comparez-la à l'export clôturé pour confirmer que les poids des électeurs existants n'ont pas changé.

![Page Votes d'un sondage pondéré anonyme clôturé affichant les totaux attribués, exprimés et non exprimés, Exporter les résultats, les poids des votes verrouillés et un badge Ajouté après l'ouverture](votes-page-audit.png)

<!-- translation-section: reconciling-totals -->

## Rapprocher les totaux attribués, exprimés et non exprimés

Le rapprochement de la participation fonctionne de la même manière pour tous les types de sondage. Dans l'export **XLSX** ou **CSV**, comparez la feuille **Votes** (ou **Électeurs**) aux lignes de synthèse de la feuille **Sondage** :

- **Nombre d'électeurs (tous les sondages) :** Comptez les lignes ayant voté — les lignes comportant un horodatage `cast_at` sur les sondages nominatifs, ou `vote_cast = TRUE` sur les sondages anonymes clôturés une fois le seuil de participation atteint — ainsi que les lignes n'ayant pas voté. Confirmez qu'elles correspondent à `vote_count_cast` et `vote_count_uncast`, et que `vote_count_cast + vote_count_uncast = vote_count_eligible`.
- **Poids des votes (sondages pondérés) :** Additionnez `vote_weight` pour les lignes exprimées et les lignes non exprimées, confirmez qu'elles correspondent à `vote_weight_cast` et `vote_weight_uncast`, et confirmez que `vote_weight_cast + vote_weight_uncast = vote_weight_eligible`.

Par exemple, si trois électeurs ayant des poids de `2`, `1` et `1` votent et qu'un électeur ayant un poids de `2` ne vote pas, la feuille des électeurs totalise un poids exprimé de `4` et un poids non exprimé de `2` (`6` éligibles), ce qui correspond à `vote_weight_cast = 4`, `vote_weight_uncast = 2` et `vote_weight_eligible = 6` sur la feuille **Sondage**.

<!-- translation-section: checking-the-vote-count -->

## Vérifier le décompte des votes

La manière de vérifier les totaux des options sur la feuille **Options** dépend du fait que le sondage soit nominatif, anonyme ou une Élection (STV).

### Sondages nominatifs (non pondérés et pondérés)

Les sondages nominatifs enregistrent l'identité de chaque électeur ainsi que ses choix, ses horodatages et son poids du vote sur la feuille **Votes**. Vous pouvez recompter l'ensemble du sondage directement dans un tableur : recalculez le total de chaque option à partir des colonnes par option de la feuille **Votes** (en multipliant chaque choix par `vote_weight` sur les sondages pondérés) et comparez vos totaux à ceux de la feuille **Options**.

### Sondages anonymes (non pondérés et pondérés)

Les sondages anonymes n'incluent pas de bulletins individuels dans les exports. Sur les sondages anonymes non pondérés, les bulletins sont enregistrés sans l'identité des électeurs, sans horodatage ni ordre de soumission. Sur les sondages anonymes pondérés, Loomio n'enregistre jamais de bulletins pondérés individuels ni le nombre d'électeurs par option — enregistrer un bulletin avec un poids distinctif (tel que `12.375`) ou associer le nombre d'électeurs par option aux totaux pondérés pourrait révéler comment certains électeurs ont voté. À la place, chaque vote est ajouté directement aux totaux pondérés des options choisies au moment de sa soumission.

Plutôt que de recompter des bulletins individuels, rapprochez la feuille **Options** du **total exprimé** du sondage — `vote_count_cast` sur les sondages non pondérés, ou `vote_weight_cast` sur les sondages pondérés (en comparant avec la colonne pondérée `score`) :

- **Proposition et Choix multiple à réponse unique :** La somme des totaux des options plus **Aucune des réponses ci-dessus** (`vote_weight_none_of_the_above` sur les sondages pondérés, si activé) est égale au total exprimé.
- **Choix multiple à réponses multiples :** Le total de chaque option est au plus égal au total exprimé, et la somme de toutes les options se situe entre `choice_count_min × cast total` et `choice_count_max × cast total`.
- **Vote à points :** La somme de toutes les options est au plus égale à `points_per_voter × cast total`.
- **Sondage par notation :** Le score total de chaque option se situe entre `score_min × cast total` et `score_max × cast total` (et sur les sondages pondérés, sa moyenne pondérée `average` se situe entre `score_min` et `score_max`).
- **Classement par préférence :** Lorsque chaque électeur classe le même nombre d'options `n`, la somme de toutes les options est égale à `cast total × n × (n + 1) ÷ 2`.

Pour poursuivre l'exemple pondéré ci-dessus, si `vote_weight_cast` est égal à `4` dans une proposition, la somme des votes pondérés répartis entre Accord, Désaccord et Abstention sur la feuille **Options** sera égale à `4`.

### Sondages Élection (STV)

Les sondages [Élection (STV)](/en/user_manual/polls/stv) sont toujours non pondérés et peuvent être recomptés de manière indépendante à partir des bulletins exportés :

1. Sélectionnez **Exporter les résultats** sur **Voir les votes** ou dans le menu **...** du sondage et téléchargez l'export **BLT**. Le fichier BLT répertorie les classements de candidats regroupés par motif identique avec le nombre de bulletins, sans identité des électeurs, identifiant de bulletin ni ordre de soumission.
2. Confirmez que la somme du nombre de bulletins dans le fichier BLT est égale à `vote_count_cast` sur la feuille **Sondage**.
3. Chargez le fichier BLT dans un outil de dépouillement STV indépendant configuré avec les mêmes sièges, la même méthode de dépouillement (Scottish STV ou Meek STV) et le même quota (Droop ou Hare) pour vérifier les candidats élus et les transferts tour par tour.

<!-- translation-section: scope-of-audit -->

## Ce qu'un audit Loomio prouve et ne prouve pas

Un audit Loomio permet aux administrateurs et aux membres de vérifier de manière indépendante :

- qui était autorisé à voter, qui l'a invité et si quelqu'un a été ajouté après l'ouverture ;
- les poids de vote exacts verrouillés pour chaque électeur ;
- que les nombres d'électeurs et les poids de vote attribués, exprimés et non exprimés concordent ;
- que les totaux des options et les calculs du quorum concordent avec la participation exprimée ; et
- pour les élections STV, qu'un recomptage indépendant des classements BLT exportés produit les mêmes élus.

Dans les sondages anonymes, Loomio assure une séparation au niveau applicatif entre l'identité des électeurs et les choix soumis. Il ne fournit pas de preuves cryptographiques (telles que des reçus vérifiables de bout en bout) protégeant contre un opérateur de serveur ayant un accès direct à la base de données, aux sauvegardes ou au code en cours d'exécution. Les organisations soumises à des exigences légales de vérification cryptographique ont besoin d'un système de vote conçu spécifiquement pour ce modèle.
