---
title: Listes de tâches
source_revision: 40c4188d88caa57bdf3a78d639031a03fcee385d
source_file: docs/help/en/user_manual/discussions/tasks/index.md
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-17'
sections:
  introduction: 1ebb4ca7303b08b6
  add-a-checklist: d14d992eb2736e47
  checklists-views: 19f776bd13c84877
  working-with-items: ab69c75e639a4118
  intended-limits: e493e96ae1ac227d
generated:
  introduction: cdd3a2382ec177b4
  add-a-checklist: 91e6accdac7ac59a
  checklists-views: 0cff88d93393bd44
  working-with-items: 88e1024480bd1835
  intended-limits: bc2e661931e405f9
title_source: 4d03ed9d62c879a9
title_generated: 9d3dbe96ef522aa9
---

<!-- translation-section: introduction -->

# Listes de tâches

Les listes de tâches vous permettent d’ajouter des cases à cocher interactives dans les discussions, les commentaires, les sondages et les conclusions, puis d’afficher les éléments ouverts dans un groupe ou ceux qui vous sont attribués.

Les listes de tâches vivent directement dans vos publications plutôt que dans un gestionnaire de tâches séparé. Elles sont idéales pour conserver les actions de suivi convenues à côté du contexte dans lequel elles ont été décidées — par exemple des comptes rendus de réunion, les prochaines étapes dans la conclusion d’un sondage, des listes de préparation d’événement ou le suivi des personnes volontaires pour une action.

<!-- translation-section: add-a-checklist -->

## Ajouter une liste de tâches

Lorsque vous rédigez une discussion, un sondage, une conclusion ou un commentaire, développez la barre d’outils de mise en forme et sélectionnez **Liste de tâches**, puis saisissez chaque élément à côté de sa case à cocher.

![](tasklist1.png)

Si vous rédigez en Markdown, vous pouvez créer des listes de tâches directement à l’aide de la syntaxe standard des cases à cocher :

```markdown
- [ ] Open item
- [x] Completed item
- [-] Dismissed item
```

Mentionnez un membre du groupe avec **@** dans un élément de liste de tâches pour le lui attribuer. Mentionner une personne la notifie comme d’habitude et ajoute l’élément à sa vue personnelle **Listes de tâches**.

![](tasklist2.png)

<!-- translation-section: checklists-views -->

## Vues Listes de tâches

Loomio rassemble les éléments de liste de tâches provenant des fils non verrouillés dans deux vues, regroupés selon le fil, le sondage ou le commentaire auquel ils appartiennent :

- **Tous les groupes → Listes de tâches** affiche les éléments de liste de tâches de tous vos groupes dans lesquels vous êtes **@mentionné**.
- **Page du groupe → Listes de tâches** affiche les éléments de liste de tâches du groupe (et éventuellement des sous-groupes), avec des filtres par statut (**À faire**, **Terminées**, **Ignorées** ou **Tous**), par personne, par sous-groupe, par tag de catégorie et par recherche.

Chaque élément renvoie directement à la publication d’origine afin que vous puissiez lire le contexte environnant. Lorsqu’un fil est verrouillé, ses éléments de liste de tâches disparaissent automatiquement des vues Listes de tâches actives tout en restant intacts dans le fil.

Les administrateurs du groupe peuvent activer ou désactiver l’onglet Listes de tâches dans **Paramètres → Fonctionnalités**.

![](task_list.png)

<!-- translation-section: working-with-items -->

## Terminer, ignorer et modifier des éléments

![](taskdone.png)

Les éléments de liste de tâches ont trois états, tous enregistrés directement dans le contenu de la publication :

- **Ouvert (`[ ]`) :** apparaît sous **À faire** et est comptabilisé dans le badge des éléments ouverts.
- **Terminé (`[x]`) :** cochez la case à côté d’un élément lors de la modification, lors de la lecture de la publication ou depuis la vue **Listes de tâches**. Sélectionnez-la de nouveau pour rouvrir l’élément.
- **Ignoré (`[-]`) :** sélectionnez **Ignorer** sur un élément ouvert dans la vue **Listes de tâches** lorsqu’il n’est plus nécessaire. L’élément reste visible et barré dans la publication plutôt que d’effacer des notes de réunion, et n’est plus comptabilisé comme ouvert. Sélectionnez **Restaurer** dans la vue **Listes de tâches** (ou sélectionnez sa case ignorée dans la publication) pour le rouvrir.

### Permissions et historique

- **Cocher ou ignorer :** toute personne autorisée à modifier la publication — ou toute personne **@mentionnée** dans cet élément de liste de tâches — peut le marquer comme terminé, le rouvrir ou l’ignorer. Ainsi, une personne à qui un élément est attribué dans le commentaire d’un autre membre peut le terminer ou l’ignorer sans avoir la permission de modifier ce commentaire.
- **Modifier ou supprimer :** dans la vue **Listes de tâches**, sélectionnez **Modifier** sur une carte pour modifier ou supprimer des éléments de liste de tâches dans la discussion, le sondage ou le commentaire d’origine. Le bouton **Modifier** n’apparaît que si vous avez la permission de modifier cette publication.
- **Historique des révisions :** comme l’état des listes de tâches est stocké dans le contenu de la publication, cocher, ignorer, modifier ou supprimer un élément est enregistré dans l’historique des révisions de la publication.

Les listes de tâches sont également reprises dans les notifications par e-mail (`☐`, `☑`, `⊘`), les intégrations de messagerie instantanée et les exports Markdown.

<!-- translation-section: intended-limits -->

## Limites prévues

Les listes de tâches sont volontairement légères afin que Loomio reste centré sur la discussion et la prise de décision plutôt que de devenir un système de gestion de projet.

- Il n’y a pas de dates d’échéance, d’e-mails de rappel automatiques, de priorités, de dépendances, de tableaux Kanban ni de workflows de tâches récurrentes.
- Les listes de tâches conviennent surtout aux courtes listes de suivis concrets liés à un fil ou à une décision.
- Si votre équipe a besoin d’un suivi de projet ou de sprint, conservez la décision et la conclusion générale dans Loomio et ajoutez un lien vers votre outil dédié de gestion de projet. Consultez [Intégrations](/en/user_manual/integrations) pour voir comment Loomio s’intègre à d’autres outils.
