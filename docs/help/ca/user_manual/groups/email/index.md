---
sections:
  introduction: 36b06c5b4604ac74
  preventing-unauthorized-emails: f4b8d2eaf0d79f01
generated:
  introduction: 2532634e298eb771
  preventing-unauthorized-emails: 54a10609eb3e9aed
title: Adreça electrònica
title_source: f2488fd4ef4adbc6
title_generated: 65bf492b9c8cb463
source_revision: 193d8527ef01974a0182b345e261d711114e73dd
source_file: docs/help/en/user_manual/groups/email/index.md
translated:
  provider: codex/gpt-6.1-sol
  'on': '2026-12-09'
---

<!-- translation-section: introduction -->

# Envia un correu electrònic per iniciar un fil al teu grup

Cada grup de Loomio té la seva pròpia adreça electrònica. Pots enviar o reenviar un correu electrònic a aquesta adreça per iniciar un fil nou al grup.

Pots trobar l'adreça electrònica del grup a **Configuració**, a la pàgina del grup:

![Ubicació de l'adreça electrònica a Configuració, a la pàgina del grup](email_email_button.png)

Quan envies un correu a aquesta adreça, Loomio crea un fil nou. L'assumpte del correu es converteix en el títol del fil, el cos es converteix en la descripció del fil i els fitxers adjunts s'afegeixen al fil.

Loomio fa servir l'adreça del camp «De» del correu per identificar el remitent com a membre del grup i assignar-li l'autoria del fil.

<!-- translation-section: preventing-unauthorized-emails -->

## Evitar correus electrònics no autoritzats

Per evitar que persones que no són membres iniciïn fils, Loomio requereix que l'adreça del camp «De» d'un correu entrant coincideixi amb l'adreça electrònica d'un membre del grup.

Si un membre envia un correu des d'una adreça no reconeguda, Loomio reté el correu i avisa els admins del grup. Un admin del grup pot aprovar el correu i afegir l'adreça com a àlies d'aquest membre, o rebutjar els correus futurs d'aquesta adreça.

Un cop afegit l'àlies, els correus futurs d'aquesta adreça inicien fils immediatament.

![Botons per aprovar i rebutjar un correu electrònic no reconegut](email_unreleased_emails.png)
