---
sections:
  introduction: e70a3cdc7f72aa5c
  preventing-unauthorized-emails: e58e75c9c03f2c86
generated:
  introduction: ea91e3237bd839ab
  preventing-unauthorized-emails: 656121048f142824
title: Adreça electrònica
title_source: f2488fd4ef4adbc6
title_generated: 65bf492b9c8cb463
source_revision: 4b9b6ff229566ea03eb7e82e56e253145d4aeb91
source_file: docs/help/en/user_manual/groups/email/index.md
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-20'
---

<!-- translation-section: introduction -->

# Adreça electrònica del grup

Cada grup de Loomio té la seva pròpia adreça electrònica. Pots enviar o reenviar un correu electrònic a aquesta adreça per iniciar un fil nou al grup.

Pots trobar l'adreça electrònica del grup a **Configuració**, a la pàgina del grup:

![Ubicació de l'adreça electrònica a Configuració, a la pàgina del grup](email_email_button.png)

Quan envies un correu a aquesta adreça, Loomio crea un fil nou. L'assumpte del correu es converteix en el títol del fil, el cos es converteix en la descripció del fil i els fitxers adjunts s'afegeixen al fil.

Loomio fa servir l'adreça del camp «De» del correu per identificar el remitent com a membre del grup i assignar-li l'autoria del fil.

<!-- translation-section: preventing-unauthorized-emails -->

## Evitar correus electrònics no autoritzats

Per evitar que persones que no són membres iniciïn fils, Loomio requereix que l'adreça del camp «De» d'un correu entrant coincideixi amb l'adreça electrònica d'un membre del grup.

Si un membre envia un correu des d'una adreça no reconeguda, Loomio reté el correu i avisa els admins del grup. A la pàgina **Correus electrònics rebuts** del grup, fes clic en un correu retingut per seleccionar-lo i tria **Aprova** per afegir l'adreça com a àlies d'aquest membre, o selecciona un o més correus i tria **Bloquejar l'adreça** per rebutjar els correus futurs d'aquestes adreces.

Un cop afegit l'àlies, els correus futurs d'aquesta adreça inicien fils immediatament.

![Botons Aprova i Bloquejar l'adreça a la barra d'accions per a un correu electrònic no reconegut seleccionat](email_unreleased_emails.png)
