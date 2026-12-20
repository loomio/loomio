---
title: Listes de tâches
source_revision: 4b9b6ff229566ea03eb7e82e56e253145d4aeb91
source_file: docs/help/en/user_manual/discussions/tasks/index.md
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-20'
sections:
  introduction: 1ebb4ca7303b08b6
  add-a-checklist: d6bdf10fa968fe57
  checklists-views: b9d2b04272de5769
  working-with-items: d74545d03e449a0c
  intended-limits: 2957594922ce7fe1
generated:
  introduction: bfcb1c8b30c16df7
  add-a-checklist: b70d96134db83a66
  checklists-views: 9d86a48a8d12be01
  working-with-items: 647590473d56bee0
  intended-limits: e20c6ff2d8ac4333
title_source: 4d03ed9d62c879a9
title_generated: 9d3dbe96ef522aa9
---

<!-- translation-section: introduction -->

# Listes de tâches

Les listes de tâches vous permettent d’ajouter des cases à cocher interactives dans les discussions, les commentaires, les sondages et les conclusions, puis de consulter les éléments ouverts dans un groupe ou ceux qui vous sont attribués.

Les listes de tâches se trouvent directement dans vos publications plutôt que dans un gestionnaire de tâches séparé. Elles sont particulièrement utiles pour garder les actions de suivi convenues à côté du contexte dans lequel elles ont été décidées — par exemple des comptes rendus de réunion, les prochaines étapes dans la conclusion d’un sondage, des listes de préparation d’événement ou le suivi des personnes qui se sont portées volontaires pour une action.

<!-- translation-section: add-a-checklist -->

## Ajouter une liste de tâches

Lorsque vous rédigez une discussion, un sondage, une conclusion ou un commentaire, développez la barre d’outils de mise en forme et sélectionnez **Liste de tâches**, puis saisissez chaque élément à côté de sa case à cocher.

Si vous écrivez en Markdown, vous pouvez créer des listes de tâches directement à l’aide de la syntaxe standard des cases à cocher :

```markdown
- [ ] Open item
- [x] Completed item
- [-] Dismissed item
```

Mentionnez un membre du groupe avec **@** dans un élément de liste de tâches pour le lui attribuer. Mentionner une personne la notifie comme d’habitude et ajoute l’élément à sa vue personnelle **Listes de tâches**.

Incluez une ou plusieurs dates au format `YYYY-MM-DD` (par exemple, `2026-12-18`, ou à la fois une date de rappel et une date d’échéance) dans un élément de liste de tâches attribué pour programmer une notification à 7 h 00 à chaque date dans le fuseau horaire de la personne à qui l’élément est attribué, uniquement si l’élément n’est pas marqué comme terminé ou ignoré. Les notifications suivent les préférences de notification du fil, du groupe et du compte de l’utilisateur, les dates écrites dans d’autres formats (comme `Dec 18`) ne programment pas de rappels, et les groupes dans lesquels les listes de tâches sont désactivées ignorent les rappels de date.

![Barre d’outils de l’éditeur mettant en évidence Liste de tâches avec un élément de liste attribué pour une régate](tasklist2.png)

<!-- translation-section: checklists-views -->

## Vues des listes de tâches

Loomio rassemble les éléments des listes de tâches provenant des fils non verrouillés dans deux vues, regroupés selon le fil, le sondage ou le commentaire auquel ils appartiennent :

- **Tous les groupes → Listes de tâches** affiche par défaut les éléments de liste de tâches de l’ensemble de vos groupes dans lesquels vous êtes **@mentionné**, avec un filtre permettant de passer à **De mes publications** ou **Assignés ou de mes publications**.
- **Page du groupe → Listes de tâches** affiche les éléments de liste de tâches du groupe (et éventuellement des sous-groupes), avec des filtres par statut (**À faire**, **Terminées**, **Ignorées** ou **Tous**), personne, sous-groupe, tag de catégorie et recherche.

Chaque élément renvoie directement vers la publication source afin que vous puissiez lire le contexte environnant. Les fils et publications contenant des listes de tâches affichent également un compteur d’avancement compact (tel que **2/5**) sur les aperçus de fils, les en-têtes d’éléments et les cartes Listes de tâches, comptant les éléments ouverts et terminés tout en excluant les éléments ignorés. Lorsqu’un fil est verrouillé, ses éléments de liste de tâches disparaissent automatiquement des vues actives des listes de tâches tout en restant intacts dans le fil.

Les administrateurs du groupe peuvent activer ou désactiver l’onglet Listes de tâches dans **Paramètres → Fonctionnalités**.

![Page Listes de tâches du tableau de bord affichant des éléments ouverts et terminés pour une régate avec des filtres](task_list.png)

<!-- translation-section: working-with-items -->

## Terminer, ignorer et modifier des éléments

![Contexte de fil affiché montrant un élément de liste de tâches coché](taskdone.png)

Les éléments de liste de tâches ont trois états, tous enregistrés directement dans le contenu de la publication :

- **Ouvert (`[ ]`) :** apparaît sous **À faire** et est comptabilisé dans le badge des éléments ouverts.
- **Terminé (`[x]`) :** cochez la case à côté d’un élément lors de la modification, lors de la lecture de la publication ou depuis la vue **Listes de tâches**. Cliquez de nouveau dessus pour rouvrir l’élément.
- **Ignoré (`[-]`) :** sélectionnez **Ignorer** sur un élément ouvert dans la vue **Listes de tâches** lorsqu’un élément n’est plus nécessaire. L’élément reste visible barré dans la publication plutôt que d’effacer des notes de réunion, et n’est plus compté comme ouvert. Sélectionnez **Restaurer** dans la vue **Listes de tâches** (ou sélectionnez sa case ignorée dans la publication) pour le rouvrir.

### Permissions et historique

- **Cocher ou ignorer :** toute personne pouvant modifier la publication — ou toute personne **@mentionnée** dans cet élément de liste de tâches — peut le marquer comme terminé, le rouvrir ou l’ignorer. Ainsi, une personne à qui un élément est attribué dans le commentaire d’un autre membre peut le terminer ou l’ignorer sans avoir besoin de l’autorisation de modifier ce commentaire.
- **Modifier ou supprimer :** dans la vue **Listes de tâches**, sélectionnez **Modifier** sur une carte pour modifier ou supprimer des éléments de liste de tâches dans la discussion, le sondage ou le commentaire source. Le bouton **Modifier** n’apparaît que si vous avez l’autorisation de modifier cette publication.
- **Historique des révisions :** comme les états des listes de tâches sont enregistrés dans le contenu de la publication, le fait de cocher, d’ignorer, de modifier ou de supprimer un élément est consigné dans l’historique des révisions de la publication.

Les listes de tâches sont également reprises dans les notifications par e-mail (`☐`, `☑`, `⊘`), les intégrations de messagerie instantanée et les exports Markdown.

<!-- translation-section: intended-limits -->

## Limites voulues

Les listes de tâches sont volontairement légères afin que Loomio reste centré sur la discussion et la prise de décision plutôt que de devenir un système de gestion de projet.

- Il n’y a ni sélecteurs de date, ni calendriers de rappel personnalisés, ni priorités, ni dépendances, ni tableaux Kanban, ni flux de tâches récurrentes.
- Les listes de tâches conviennent particulièrement aux courtes listes d’actions de suivi concrètes liées à un fil ou à une décision.
- Si votre équipe a besoin d’un suivi de projet ou de sprint, conservez la décision et la conclusion générale dans Loomio et ajoutez un lien vers votre outil dédié de gestion de projet. Consultez [Intégrations](/en/user_manual/integrations) pour découvrir comment Loomio s’articule avec d’autres outils.
