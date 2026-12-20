---
title: Adresse e-mail
source_revision: 4b9b6ff229566ea03eb7e82e56e253145d4aeb91
source_file: docs/help/en/user_manual/groups/email/index.md
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-20'
sections:
  introduction: e70a3cdc7f72aa5c
  preventing-unauthorized-emails: e58e75c9c03f2c86
generated:
  introduction: 957e1b3f39df37a3
  preventing-unauthorized-emails: 23f91329136bd7ea
title_source: f2488fd4ef4adbc6
title_generated: 8f9a920a57efeddf
---

<!-- translation-section: introduction -->

# Adresse e-mail du groupe

Chaque groupe Loomio dispose de sa propre adresse e-mail. Vous pouvez envoyer ou transférer un e-mail à cette adresse pour créer un nouveau fil dans le groupe.

Vous pouvez consulter l’adresse e-mail du groupe dans **Paramètres** sur la page du groupe :

![Emplacement de l’adresse e-mail dans Paramètres sur la page du groupe](email_email_button.png)

Lorsque vous envoyez un e-mail à cette adresse, Loomio crée un nouveau fil. L’objet de l’e-mail devient le titre du fil, le corps de l’e-mail devient sa description et les fichiers joints sont ajoutés au fil.

Loomio utilise l’adresse de l’expéditeur de l’e-mail (champ « De ») pour identifier le membre du groupe correspondant et le définir comme auteur du fil.

<!-- translation-section: preventing-unauthorized-emails -->

## Empêcher les e-mails non autorisés

Pour empêcher les personnes qui ne sont pas membres du groupe de créer des fils, Loomio exige que l’adresse de l’expéditeur d’un e-mail reçu (champ « De ») corresponde à l’adresse e-mail d’un membre du groupe.

Si un membre envoie un e-mail depuis une adresse non reconnue, Loomio met l’e-mail en attente et avertit les administrateurs du groupe. Sur la page **E-mails reçus** du groupe, cliquez sur un e-mail en attente pour le sélectionner, puis choisissez **Approuver** pour ajouter cette adresse comme alias pour ce membre, ou sélectionnez un ou plusieurs e-mails et choisissez **Bloquer l'adresse** pour rejeter les futurs e-mails provenant de ces adresses.

Une fois l’alias ajouté, les futurs e-mails provenant de cette adresse créent immédiatement des fils.

![Boutons Approuver et Bloquer l'adresse dans la barre d’actions pour un e-mail sélectionné provenant d’une adresse non reconnue](email_unreleased_emails.png)
