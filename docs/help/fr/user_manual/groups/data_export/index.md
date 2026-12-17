---
title: Exportation des données
source_revision: 333612a2c91a2016b447ce7f64aa59f11b4bf00f
source_file: docs/help/en/user_manual/groups/data_export/index.md
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-17'
sections:
  introduction: 073cd0dcd48cfc5f
  export-data: a0995b894c3738ff
  export-group-data-as-csv: 4a803b2e44f0007b
  export-group-data-as-html: 03bbf2a09c22367a
  export-group-data-as-json: a08f1e1a5edff744
  print-thread-to-pdf: 1a1d0598f4277ba1
  import-your-group-data-on-another-loomio-server: 33d49c6c25be163b
  export-members-as-csv: b1e513c5000db570
  export-polls-as-csv: 2932610806bf37f7
  export-group-data-as-xlsx: '092b5c47c4f66482'
  what-group-exports-exclude: d63c9e2cd2a4d129
  export-individual-poll: c56bc28372511dab
generated:
  introduction: c97718accd2dd191
  export-data: 36478bfd7a3a2632
  export-group-data-as-csv: 4d1b4800e4bcc426
  export-group-data-as-html: f504417b454fe077
  export-group-data-as-json: d373f0ae1571f9e2
  print-thread-to-pdf: f8599de97c28e855
  import-your-group-data-on-another-loomio-server: 4e51f699094f70f8
  export-members-as-csv: a9d95f3a85a6e2cb
  export-polls-as-csv: '03287b27fa8c23be'
  export-group-data-as-xlsx: f15aca2d39e77f5e
  what-group-exports-exclude: e1da925c8f3117ff
  export-individual-poll: a613f16db570fedf
title_source: 29049648f87b87f5
title_generated: 0221a14f9fad8a33
needs_review:
  export-group-data-as-html: check the interface label "** Exporter les données du groupe au format HTML**" for "**Export group data as HTML**"
---

<!-- translation-section: introduction -->

# Sauvegarde ou exportation des données du groupe

<!-- seo-description: Exportez les membres et les sondages d’un groupe Loomio, des archives complètes XLSX et CSV, des archives HTML, des sauvegardes JSON et les résultats de sondages individuels. -->

L’exportation des données du groupe vous permet de :

- Vérifier la liste des membres de votre groupe, leurs rôles, titres, statuts de délégué et poids de vote dans un tableur.
- Exporter un registre des décisions regroupant tous les sondages et conclusions de votre groupe et de vos sous-groupes.
- Archiver ou analyser les fils, les commentaires, les sondages et les votes de votre groupe sous forme de classeur XLSX, de tables CSV distinctes ou d’archive HTML.
- Exporter les résultats d’un sondage individuel au format XLSX, CSV ou BLT.
- [Imprimer un fil ou un sondage, ou l’enregistrer au format PDF, pour vos archives.](#print-thread-to-pdf)
- Transférer votre groupe, y compris ses utilisateurs, fils, sondages et fichiers, vers un autre serveur Loomio.

Vous pouvez utiliser cette fonctionnalité pour passer du service d’hébergement de Loomio à un [serveur auto-hébergé](https://github.com/loomio/loomio). Si vous gérez votre propre serveur et souhaitez passer à l’hébergement géré de Loomio aux États-Unis, dans l’Union européenne ou en Australie, [contactez-nous](/contact).

[Contactez-nous](/contact) si vous souhaitez transférer un groupe de loomio.com vers un service régional (loomio.eu pour l’Europe ou loomio.nz pour l’Australie et la Nouvelle-Zélande).

<!-- translation-section: export-data -->

## Exporter les données du groupe

Seul un administrateur du groupe peut exporter les données du groupe. Ouvrez **Paramètres** sur la page du groupe et sélectionnez **Exporter les données de votre groupe**.

![Action d’exportation des données du groupe sur la page des paramètres d’Oatmilk Cooperative](group_export_group_data.png)

Loomio prépare les exportations du groupe en arrière-plan et vous envoie un lien de téléchargement par e-mail lorsque le fichier est prêt. Les liens restent actifs pendant une semaine.

| Format | Fichier généré | Idéal pour |
| --- | --- | --- |
| **Membres (CSV)** | Un seul fichier `.csv` | Vérifier les membres, les rôles, les titres, les délégués et les poids de vote avant un vote ou une assemblée générale |
| **Sondages (CSV)** | Un seul fichier `.csv` | Consulter un registre des décisions des sondages, les chiffres de participation, les paramètres et les conclusions |
| **Toutes les données du groupe (XLSX)** | Un seul classeur `.xlsx` (7 onglets) | Ouvrir toutes les tables du groupe dans LibreOffice, Google Sheets, Numbers ou Excel sans décompresser |
| **Toutes les données du groupe (CSV zip)** | Archive `.zip` contenant un `.csv` par table | Analyser l’historique complet du groupe dans des scripts ou des tableurs sans limite de longueur de cellule |
| **HTML** | Un seul fichier `.html` | Enregistrer une archive lisible dans un navigateur des discussions et sondages de votre groupe |
| **JSON** | Un seul fichier `.json` | Transférer votre groupe vers un serveur Loomio auto-hébergé ou effectuer une sauvegarde complète |

<!-- translation-section: export-members-as-csv -->

### Exporter les membres au format CSV

Sélectionnez **Exporter les membres au format CSV** pour générer un seul fichier `.csv` répertoriant chaque adhésion active dans le groupe et les sous-groupes inclus, avec une ligne par membre et par groupe. Lorsqu’il est prêt, Loomio vous envoie par e-mail un lien de téléchargement valable une semaine.

Colonnes incluses :

- `Group ID` et `Group name`
- `User ID`, `User name` et `User email`
- `Admin` et `Moderator`
- `Title`
- `Delegate`
- `Vote weight`
- `Created at` et `Accepted at`

Cela est utile lorsque vous préparez une élection ou un [vote pondéré](/en/user_manual/polls/weighted_voting) et que vous souhaitez vérifier le statut de délégué, le rôle et le poids du vote de chaque personne dans un tableur avant d’ouvrir le sondage.

<!-- translation-section: export-polls-as-csv -->

### Exporter les sondages au format CSV

Sélectionnez **Exporter les sondages au format CSV** pour générer un seul registre des décisions `.csv` couvrant chaque sondage exportable dans le groupe et les sous-groupes inclus. Lorsqu’il est prêt, Loomio vous envoie par e-mail un lien de téléchargement valable une semaine.

Colonnes incluses :

- `ID`, `Key`, `Group ID`, `Group name` et `Topic ID`
- `Title`, `Poll type`, `Author ID` et `Author name`
- `Opened at`, `Closing at` et `Closed at`
- `Vote count cast` et `Vote count eligible`
- `Weighted voting`, `Anonymous` et `Hide results`
- `Outcome statement` et `Poll URL`

Si un sondage masque les résultats jusqu’à la clôture du vote et qu’il est encore ouvert, `Outcome statement` reste vide jusqu’à la clôture du sondage. Les sondages anonymes ouverts sont omis jusqu’à leur clôture.

<!-- translation-section: export-group-data-as-xlsx -->

### Exporter toutes les données du groupe au format XLSX

Sélectionnez **Exporter toutes les données du groupe au format XLSX** pour générer un seul classeur `.xlsx` en arrière-plan. Lorsqu’il est prêt, Loomio vous envoie par e-mail un lien de téléchargement valable une semaine.

Le classeur contient sept onglets (`Groups`, `Memberships`, `Discussions`, `Comments`, `Polls`, `Stances` et `Outcomes`) avec les mêmes colonnes que l’exportation CSV zip, des lignes d’en-tête figées en gras et des cellules de texte écrites de manière sécurisée afin que le texte des utilisateurs ne soit jamais évalué comme une formule. Comme le format XLSX limite chaque cellule à 32 767 caractères, les publications très longues sont tronquées dans `.xlsx` ; utilisez l’exportation CSV zip ou JSON lorsque vous avez besoin du texte complet non tronqué.

<!-- translation-section: export-group-data-as-csv -->

### Exporter toutes les données du groupe au format CSV (zip)

Sélectionnez **Exporter toutes les données du groupe au format CSV (zip)** pour préparer une exportation en arrière-plan. Une fois terminée, Loomio vous envoie par e-mail un lien (valable une semaine) pour télécharger une archive `.zip` contenant un fichier `.csv` distinct pour chaque table :

- `groups.csv` — le groupe et les sous-groupes inclus (`ID`, `Key`, `Name`, `Description`, `Created at`)
- `memberships.csv` — les adhésions actives dans les groupes inclus, avec les mêmes colonnes que **Exporter les membres au format CSV**
- `discussions.csv` — les fils de discussion conservés (`ID`, `Group ID`, `Group name`, `Topic ID`, `Author ID`, `Author name`, `Title`, `Description`, `Created at`) ; les sondages autonomes apparaissent dans `polls.csv` plutôt qu’ici
- `comments.csv` — les commentaires conservés (`ID`, `Group ID`, `Topic ID`, `Author ID`, `Author name`, `Title`, `Body`, `Created at`)
- `polls.csv` — les sondages exportables (`ID`, `Key`, `Group ID`, `Group name`, `Topic ID`, `Author ID`, `Author name`, `Title`, `Details`, `Poll type`, `Weighted voting`, `Anonymous`, `Hide results`, `Vote count cast`, `Vote count eligible`, `Opened at`, `Closing at`, `Closed at`, `Created at`)
- `stances.csv` — les votes individuels (`ID`, `Poll ID`, `Participant ID`, `Author name`, `Weight`, `Reason`, `Latest`, `Cast at`, `Created at`, `Updated at`)
- `outcomes.csv` — les conclusions de sondage enregistrées (`ID`, `Poll ID`, `Author ID`, `Statement`, `Created at`, `Updated at`)

`Topic ID` relie les lignes qui appartiennent au même fil dans `discussions.csv`, `polls.csv` et `comments.csv`. Comme chaque table se trouve dans son propre fichier CSV avec une seule ligne d’en-tête, vous pouvez ouvrir n’importe quel fichier directement dans LibreOffice, Google Sheets, Numbers, Excel ou un script de données et le trier ou le filtrer sans nettoyage manuel.

<!-- translation-section: export-group-data-as-html -->

### Exporter les données du groupe au format HTML

Sélectionnez **Exporter les données du groupe au format HTML** pour générer une archive HTML lisible unique en arrière-plan. Lorsqu’elle est prête, Loomio vous envoie par e-mail un lien de téléchargement valable une semaine. Vous pouvez ouvrir le fichier hors ligne dans n’importe quel navigateur web.

<!-- translation-section: export-group-data-as-json -->

### Exporter les données du groupe au format JSON

Utilisez le format JSON pour effectuer une sauvegarde complète ou transférer les données de votre groupe vers un serveur Loomio auto-hébergé. Loomio prépare l’exportation en arrière-plan et vous envoie par e-mail un lien de téléchargement valable une semaine.

L’exportation JSON comprend :

- Le groupe, ses membres et les demandes d’adhésion
- Les fils, commentaires, réactions, tags, modèles, notifications et enregistrements associés des groupes inclus
- Les sondages, options, votes et conclusions ; un sondage anonyme n’est inclus qu’après sa clôture
- Les sous-groupes auxquels vous appartenez
- Les sous-groupes ouverts, fermés et visibles par le groupe parent lorsque vous exportez leur groupe parent en tant qu’administrateur de celui-ci, même si vous n’appartenez pas à ces sous-groupes
- Les références aux fichiers et images joints au contenu inclus

<!-- translation-section: what-group-exports-exclude -->

### Ce que les exportations de groupe excluent

Pour protéger la confidentialité des membres et l’intégrité du vote, les exportations de groupe (CSV, XLSX, HTML et JSON) ne comprennent pas :

- Les sous-groupes secrets auxquels vous n’appartenez pas, y compris leurs membres et leur contenu
- Les sous-groupes ou enregistrements qui ont été supprimés ou sont en attente de suppression
- Les sondages anonymes qui ne sont pas encore clôturés
- Les votes ou conclusions des sondages ouverts configurés pour masquer les résultats jusqu’à la clôture du vote (dans les exportations CSV, XLSX et HTML)
- Les raisons de vote masquées
- Les fils directs et les sondages qui n’appartiennent pas au groupe

<!-- translation-section: export-individual-poll -->

## Exporter un sondage individuel

Pour exporter les résultats détaillés et chaque vote d’un sondage donné, ouvrez le menu d’actions du sondage (`...`) et sélectionnez **Exporter les résultats (XLSX)** ou **Exporter les résultats (CSV)**. Toute personne pouvant consulter le sondage peut l’exporter dès que ses résultats sont disponibles ; les sondages configurés pour masquer les résultats jusqu’à la clôture du vote ne peuvent être exportés qu’après leur clôture.

**Exporter les résultats (XLSX)** télécharge immédiatement un seul classeur `.xlsx` comportant trois onglets clairs :

- `Poll` — résumé clé-valeur des métadonnées du sondage, des chiffres de participation, du contexte du groupe et du fil, de la conclusion et de l’URL
- `Options` — le rang de chaque option, le nombre de votes, le score non pondéré, le score pondéré, les pourcentages et la moyenne
- `Votes` — une ligne par électeur avec `voter_id`, `voter_name`, `member_title`, `delegate`, `vote_weight`, `created_at`, `updated_at`, `cast_at`, `none_of_the_above`, `reason`, `reason_format` et une colonne par option du sondage (`cast_at` est vide pour les personnes invitées à voter qui n’ont pas voté ; les horodatages permettant d’identifier les électeurs et les poids de vote sont omis sur les sondages anonymes)

**Exporter les résultats (CSV)** télécharge les mêmes trois sections (`poll`, `poll_options`, `votes`) dans un seul fichier `.csv`.

Pour les élections par scrutin à vote unique transférable (STV), vous pouvez également sélectionner **Bulletins d'exportation (BLT)** dans le menu d’actions du sondage pour télécharger les bulletins au format OpenSTV `.blt` en vue d’une vérification indépendante.

<!-- translation-section: print-thread-to-pdf -->

## Imprimer un fil au format PDF

Pour conserver une copie d’un fil dans vos archives, ouvrez son menu des actions et sélectionnez **Imprimer**. Loomio génère une page HTML contenant les commentaires, les sondages, les votes, les conclusions et la mise en forme du fil. Utilisez l’outil d’impression de votre navigateur pour l’imprimer ou l’enregistrer au format PDF, ou copiez le contenu dans un autre document.

![Action d’impression de la discussion sur les bouteilles consignées](discussion_print_discussion.png#width-90)

<!-- translation-section: import-your-group-data-on-another-loomio-server -->

## Importer les données de votre groupe sur un autre serveur Loomio

Cette section s’adresse aux administrateurs qui gèrent un serveur Loomio auto-hébergé. Pour les instructions d’installation, consultez le [dépôt Loomio](https://github.com/loomio/loomio).

1. Copiez le fichier `.json` dans le dossier `import` du conteneur :

```sh
scp your-group-data.json username@some-domain.org:loomio-deploy/import
```

2. Ouvrez la console Rails dans le conteneur en cours d’exécution :

```sh
docker exec -ti loomio-app rails console
```

3. Exécutez le service d’importation :

```ruby
GroupExportService.import('/import/your-group-data.json')
```
