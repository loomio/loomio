---
title: Démarrer des fils par e-mail
source_revision: d0dcdcc1f030f43de8892459818dea2526e7b19d
source_file: docs/help/en/user_manual/groups/email/index.md
translated:
  provider: codex/gemini-4-neon-low
  'on': '2027-01-03'
sections:
  introduction: 948c5e493211955f
  preventing-unauthorized-emails: 147ba98aecb5d9d5
generated:
  introduction: 52274931fb2c2814
  preventing-unauthorized-emails: 0721f92c09192849
title_source: 237fd6ba6dc97991
title_generated: 6311beb4d9c1ae26
---

<!-- translation-section: introduction -->

# Démarrer des fils par e-mail

Chaque groupe Loomio dispose d’une adresse e-mail à laquelle vous pouvez envoyer ou transférer des e-mails pour créer un nouveau fil.

Ouvrez **Paramètres** sur la page du groupe et sélectionnez **Démarrer des fils par e-mail** (ou accédez à `/<your-group-handle>/settings/email`) pour afficher et copier l’adresse.

![Emplacement de Démarrer des fils par e-mail dans Paramètres sur la page du groupe](email_email_button.png)

Lorsque vous envoyez ou transférez un e-mail à cette adresse, Loomio crée un nouveau fil de discussion dans le groupe. L’objet de l’e-mail devient le titre du fil, le corps de l’e-mail devient sa description et les fichiers joints sont inclus. L’envoi d’un e-mail à cette adresse démarre toujours un fil de discussion plutôt qu’un sondage.

Loomio associe l’adresse de l’expéditeur de l’e-mail (champ « De ») à un membre du groupe et définit ce membre comme auteur du fil.

Pour modifier ou raccourcir l’adresse, un administrateur du groupe peut modifier l’identifiant du groupe dans [Profil du groupe](/en/user_manual/groups/settings/profile#handle).

<!-- translation-section: preventing-unauthorized-emails -->

## Empêcher les e-mails non autorisés

Pour empêcher les personnes qui ne sont pas membres de créer des fils, Loomio exige que l’adresse de l’expéditeur d’un e-mail reçu (champ « De ») corresponde à l’adresse e-mail d’un membre du groupe ou à un alias approuvé pour ce groupe.

Si quelqu’un envoie un e-mail depuis une adresse non reconnue, Loomio met l’e-mail en attente et avertit les administrateurs du groupe. Sur la page **Paramètres** → **Démarrer des fils par e-mail** du groupe, les administrateurs du groupe voient **E-mails inédits** et **Alias et adresses ignorées**. Sélectionnez un e-mail en attente et choisissez **Approuver** pour le publier et ajouter l’adresse de l’expéditeur comme alias pour un membre du groupe, ou sélectionnez un ou plusieurs e-mails et choisissez **Bloquer l'adresse** pour rejeter les futurs e-mails provenant de ces adresses.

Une fois un alias approuvé pour un groupe, les futurs e-mails provenant de cette adresse créent immédiatement des fils. Les administrateurs du groupe peuvent supprimer un alias ou débloquer une adresse à tout moment depuis **Alias et adresses ignorées** sur la même page.

![Boutons Approuver et Bloquer l'adresse dans la barre d’actions pour un e-mail sélectionné provenant d’une adresse non reconnue](email_unreleased_emails.png)
