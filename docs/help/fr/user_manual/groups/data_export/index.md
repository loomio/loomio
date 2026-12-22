---
title: Exportation des données
source_revision: 5e8f23aec8033885137faf1f5e07a260b1dacce4
source_file: docs/help/en/user_manual/groups/data_export/index.md
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-22'
sections:
  introduction: 994b7a3a487231a6
  export-data: 1e1795ba0dc9676c
  export-group-data-as-csv: 4a803b2e44f0007b
  export-group-data-as-html: e3a2df469f63c1ca
  export-group-data-as-json: a08f1e1a5edff744
  import-your-group-data-on-another-loomio-server: 33d49c6c25be163b
  export-members-as-csv: b1e513c5000db570
  export-polls-as-csv: 2932610806bf37f7
  export-group-data-as-xlsx: '092b5c47c4f66482'
  what-group-exports-exclude: d63c9e2cd2a4d129
  export-individual-poll: 5d4a0c8236b802b9
generated:
  introduction: 613be7f37382c4ba
  export-data: 715a9ab0962d83fd
  export-group-data-as-csv: d5afecd24a713a22
  export-group-data-as-html: f13c1e4bde128eb0
  export-group-data-as-json: 40656a819a2fdc5f
  import-your-group-data-on-another-loomio-server: 4e51f699094f70f8
  export-members-as-csv: 930d8489e70e9f9e
  export-polls-as-csv: 278e7b2cb972105a
  export-group-data-as-xlsx: bf95b631b35c07c5
  what-group-exports-exclude: d0174ad08c692410
  export-individual-poll: 7f7b7775ed8b614b
title_source: 29049648f87b87f5
title_generated: 0221a14f9fad8a33
needs_review:
  export-group-data-as-html: check the interface label "** Exporter les données du groupe au format HTML**" for "**Export group archive as HTML (zip)**"
---

<!-- translation-section: introduction -->

# Sauvegarde ou exportation des données du groupe

<!-- seo-description: Exportez les membres et les sondages d’un groupe Loomio, des archives complètes XLSX et CSV, des archives HTML, des sauvegardes JSON et les résultats d’un sondage individuel. -->

L’exportation des données du groupe vous permet de :

- Vérifier la liste des membres de votre groupe, leurs rôles, leurs titres, leur statut de délégué et le poids de leur vote dans un tableur.
- Exporter un registre des décisions regroupant tous les sondages et toutes les conclusions de votre groupe et de ses sous-groupes.
- Archiver ou analyser les fils, les commentaires, les sondages et les votes de votre groupe sous forme de classeur XLSX, de tableaux CSV séparés ou d’archive HTML.
- Exporter les résultats d’un sondage individuel aux formats XLSX, CSV ou BLT.
- [Imprimer ou enregistrer un fil au format PDF ou Markdown](/en/user_manual/discussions/using_discussions#print) pour vos archives.
- Transférer votre groupe, y compris ses utilisateurs, fils, sondages et fichiers, vers un autre serveur Loomio.

Vous pouvez utiliser cette fonctionnalité pour passer du service d’hébergement de Loomio à un [serveur auto-hébergé](https://github.com/loomio/loomio). Si vous gérez votre propre serveur et souhaitez passer à l’hébergement géré de Loomio aux États-Unis, dans l’Union européenne ou en Australie, [contactez-nous](/contact).

[Contactez-nous](/contact) si vous souhaitez transférer un groupe de loomio.com vers un service régional (loomio.eu pour l’Europe ou loomio.nz pour l’Australie et la Nouvelle-Zélande).

<!-- translation-section: export-data -->

## Exporter les données du groupe

Seul un administrateur du groupe peut exporter les données du groupe. Ouvrez **Paramètres** sur la page du groupe et sélectionnez **Exporter les données de votre groupe**.

![Page d’exportation des données du groupe affichant les options de téléchargement CSV, XLSX, HTML et JSON](group_export_group_data.png)

Loomio prépare les exportations de groupe en arrière-plan et vous envoie un lien de téléchargement par e-mail lorsque le fichier est prêt. Les liens restent actifs pendant une semaine.

| Format | Fichier généré | Usage recommandé |
| --- | --- | --- |
| **Membres (CSV)** | Fichier `.csv` unique | Vérifier les membres, les rôles, les titres, les délégués et le poids du vote avant un vote ou une assemblée générale |
| **Sondages (CSV)** | Fichier `.csv` unique | Consulter un registre des décisions comprenant les sondages, les chiffres de participation, les paramètres et les conclusions |
| **Toutes les données du groupe (XLSX)** | Classeur `.xlsx` unique (7 onglets) | Ouvrir tous les tableaux du groupe dans LibreOffice, Google Sheets, Numbers ou Excel sans décompresser d’archive |
| **Toutes les données du groupe (CSV zip)** | Archive `.zip` contenant un fichier `.csv` par tableau | Analyser l’historique complet du groupe dans des scripts ou des tableurs sans limite de longueur de cellule |
| **HTML (zip)** | Archive `.zip` de pages `.html` liées | Parcourir votre groupe, vos sous-groupes, vos fils, vos sondages et vos membres hors ligne dans un navigateur web ou imprimer des pages |
| **JSON** | Fichier `.json` unique | Transférer votre groupe vers un serveur Loomio auto-hébergé ou effectuer une sauvegarde complète |

<!-- translation-section: export-members-as-csv -->

### Exporter les membres au format CSV

Sélectionnez **Exporter les membres au format CSV** pour générer un fichier `.csv` unique répertoriant chaque adhésion active dans le groupe et les sous-groupes inclus, avec une ligne par membre et par groupe. Lorsque le fichier est prêt, Loomio vous envoie par e-mail un lien de téléchargement valable pendant une semaine.

Colonnes incluses :

- `Group ID` et `Group name`
- `User ID`, `User name` et `User email`
- `Admin` et `Moderator`
- `Title`
- `Delegate`
- `Vote weight`
- `Created at` et `Accepted at`

Cette option est utile lorsque vous préparez une élection ou un [vote pondéré](/en/user_manual/polls/weighted_voting) et souhaitez vérifier le statut de délégué, le rôle et le poids du vote de chacun dans un tableur avant d’ouvrir le sondage.

<!-- translation-section: export-polls-as-csv -->

### Exporter les sondages au format CSV

Sélectionnez **Exporter les sondages au format CSV** pour générer un registre des décisions au format `.csv` unique couvrant chaque sondage exportable du groupe et des sous-groupes inclus. Lorsque le fichier est prêt, Loomio vous envoie par e-mail un lien de téléchargement valable pendant une semaine.

Colonnes incluses :

- `ID`, `Key`, `Group ID`, `Group name` et `Topic ID`
- `Title`, `Poll type`, `Author ID` et `Author name`
- `Opened at`, `Closing at` et `Closed at`
- `Vote count cast` et `Vote count eligible`
- `Weighted voting`, `Anonymous` et `Hide results`
- `Outcome statement` et `Poll URL`

Si un sondage masque les résultats jusqu’à la clôture du vote et qu’il est encore ouvert, la colonne `Outcome statement` reste vide jusqu’à sa clôture. Les sondages anonymes ouverts sont omis jusqu’à leur clôture.

<!-- translation-section: export-group-data-as-xlsx -->

### Exporter toutes les données du groupe au format XLSX

Sélectionnez **Exporter toutes les données du groupe au format XLSX** pour générer un classeur `.xlsx` unique en arrière-plan. Lorsque le fichier est prêt, Loomio vous envoie par e-mail un lien de téléchargement valable pendant une semaine.

Le classeur contient sept onglets (`Groups`, `Memberships`, `Discussions`, `Comments`, `Polls`, `Stances` et `Outcomes`) reprenant les mêmes colonnes que l’exportation CSV zip, avec des lignes d’en-tête figées en gras et des cellules de texte encodées de manière sûre afin que le texte des utilisateurs ne soit jamais évalué comme une formule. Comme le format XLSX limite chaque cellule à 32 767 caractères, les messages très longs sont tronqués dans `.xlsx` ; utilisez l’exportation CSV zip ou JSON lorsque vous avez besoin du texte complet sans troncature.

<!-- translation-section: export-group-data-as-csv -->

### Exporter toutes les données du groupe au format CSV (zip)

Sélectionnez **Exporter toutes les données du groupe au format CSV (zip)** pour préparer une exportation en arrière-plan. Une fois celle-ci terminée, Loomio vous envoie par e-mail un lien (valable pendant une semaine) permettant de télécharger une archive `.zip` contenant un fichier `.csv` distinct pour chaque tableau :

- `groups.csv` — le groupe et les sous-groupes inclus (`ID`, `Key`, `Name`, `Description`, `Created at`)
- `memberships.csv` — les adhésions actives dans les groupes inclus, avec les mêmes colonnes que **Exporter les membres au format CSV**
- `discussions.csv` — les fils de discussion conservés (`ID`, `Group ID`, `Group name`, `Topic ID`, `Author ID`, `Author name`, `Title`, `Description`, `Created at`) ; les sondages autonomes apparaissent dans `polls.csv` plutôt qu’ici
- `comments.csv` — les commentaires conservés (`ID`, `Group ID`, `Topic ID`, `Author ID`, `Author name`, `Title`, `Body`, `Created at`)
- `polls.csv` — les sondages exportables (`ID`, `Key`, `Group ID`, `Group name`, `Topic ID`, `Author ID`, `Author name`, `Title`, `Details`, `Poll type`, `Weighted voting`, `Anonymous`, `Hide results`, `Vote count cast`, `Vote count eligible`, `Opened at`, `Closing at`, `Closed at`, `Created at`)
- `stances.csv` — les votes individuels (`ID`, `Poll ID`, `Participant ID`, `Author name`, `Weight`, `Reason`, `Latest`, `Cast at`, `Created at`, `Updated at`)
- `outcomes.csv` — les conclusions enregistrées des sondages (`ID`, `Poll ID`, `Author ID`, `Statement`, `Created at`, `Updated at`)

`Topic ID` relie les lignes appartenant au même fil entre `discussions.csv`, `polls.csv` et `comments.csv`. Comme chaque tableau dispose de son propre fichier CSV avec une seule ligne d’en-tête, vous pouvez ouvrir n’importe quel fichier directement dans LibreOffice, Google Sheets, Numbers, Excel ou un script de traitement de données, et le trier ou le filtrer sans nettoyage manuel.

<!-- translation-section: export-group-data-as-html -->

### Exporter l’archive du groupe au format HTML (zip)

Sélectionnez **Exporter les données du groupe au format HTML** pour générer en arrière-plan une archive HTML consultable hors ligne de votre groupe. Lorsqu’elle est prête, Loomio vous envoie par e-mail un lien de téléchargement valable une semaine.

Décompressez le fichier téléchargé et ouvrez `index.html` dans n’importe quel navigateur web. L’archive reproduit la mise en page de votre groupe avec des pages liées pour :

- Le groupe principal et chaque sous-groupe inclus, avec des onglets et un filtrage en direct pour **Fils**, **Sondages**, **Membres** et **Sous-groupes**
- Chaque fil de discussion conservé (`threads/`), y compris son flux d’activité complet sans pagination, ses commentaires, les résultats des sondages intégrés et les liens vers chaque sondage
- Chaque sondage exportable (`polls/`), affichant les règles de vote, les résultats, les conclusions, les votes individuels et les raisons (pour les sondages non anonymes), ainsi que les commentaires sur les sondages autonomes

Les pages de l’archive utilisent la même mise en page imprimable que celle obtenue lorsque vous choisissez **Imprimer** sur un fil ou un sondage dans Loomio. Les adresses e-mail des membres sont omises de l’annuaire des membres.

<!-- translation-section: export-group-data-as-json -->

### Exporter les données du groupe au format JSON

Utilisez le format JSON pour effectuer une sauvegarde complète ou transférer les données de votre groupe vers un serveur Loomio auto-hébergé. Loomio génère l’exportation en arrière-plan et vous envoie par e-mail un lien de téléchargement valable pendant une semaine.

L’exportation JSON comprend :

- Le groupe, ses membres et les demandes d’adhésion
- Les fils, commentaires, réactions, tags, modèles, notifications et enregistrements associés des groupes inclus
- Les sondages, options, votes et conclusions ; un sondage anonyme n’est inclus qu’après sa clôture
- Les sous-groupes auxquels vous appartenez
- Les sous-groupes ouverts, fermés et visibles par le groupe parent lorsque vous exportez leur groupe parent en tant qu’administrateur de celui-ci, même si vous n’appartenez pas à ces sous-groupes
- Les références aux fichiers et images joints au contenu inclus

<!-- translation-section: what-group-exports-exclude -->

### Ce que les exportations de groupe excluent

Pour protéger la confidentialité des membres et l’intégrité des votes, les exportations de groupe (CSV, XLSX, HTML et JSON) ne comprennent pas :

- Les sous-groupes secrets auxquels vous n’appartenez pas, y compris leurs membres et leur contenu
- Les sous-groupes ou enregistrements supprimés ou en attente de suppression
- Les sondages anonymes qui ne sont pas encore clôturés
- Les votes ou conclusions des sondages ouverts configurés pour masquer les résultats jusqu’à la clôture du vote (dans les exportations CSV, XLSX et HTML)
- Les raisons de vote masquées
- Les fils directs et les sondages qui n’appartiennent pas au groupe

<!-- translation-section: export-individual-poll -->

## Exporter un sondage individuel

Pour exporter les résultats détaillés et chaque vote d’un sondage donné, ouvrez le menu d’actions du sondage (`...`) et sélectionnez **Imprimer**, **Exporter les résultats (XLSX)** ou **Exporter les résultats (CSV)**. Toute personne autorisée à consulter le sondage peut l’imprimer, et toute personne autorisée à le consulter peut exporter les fichiers XLSX ou CSV dès que ses résultats sont disponibles ; les sondages configurés pour masquer les résultats jusqu’à la clôture du vote masquent les résultats et les votes jusqu’à la clôture.

**Exporter les résultats (XLSX)** télécharge immédiatement un classeur `.xlsx` unique composé de trois onglets structurés :

- `Poll` — résumé clé-valeur des métadonnées du sondage, des chiffres de participation, du contexte du groupe et du fil, de la conclusion et de l’URL
- `Options` — classement de chaque option, nombre de votes, score non pondéré, score pondéré, pourcentages et moyenne
- `Votes` — une ligne par électeur avec `voter_id`, `voter_name`, `member_title`, `delegate`, `vote_weight`, `created_at`, `updated_at`, `cast_at`, `none_of_the_above`, `reason`, `reason_format` et une colonne par option du sondage (`cast_at` est vide pour les personnes invitées à voter qui n’ont pas encore voté ; les horodatages identifiants et les poids de vote sont omis dans les sondages anonymes)

**Exporter les résultats (CSV)** télécharge ces mêmes trois sections (`poll`, `poll_options`, `votes`) dans un fichier `.csv` unique.

Pour les élections au scrutin à vote unique transférable (STV), vous pouvez également sélectionner **Bulletins d'exportation (BLT)** dans le menu d’actions du sondage afin de télécharger les bulletins au format OpenSTV `.blt` pour une vérification indépendante.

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
