---
sections:
  introduction: 948c5e493211955f
  preventing-unauthorized-emails: 147ba98aecb5d9d5
generated:
  introduction: bb2defa46ca8f91c
  preventing-unauthorized-emails: fa5013d10cf3aa72
title: Inicia fils per correu electrònic
title_source: 237fd6ba6dc97991
title_generated: 123f51418b2302bf
source_revision: d0dcdcc1f030f43de8892459818dea2526e7b19d
source_file: docs/help/en/user_manual/groups/email/index.md
translated:
  provider: codex/gemini-4-neon-low
  'on': '2027-01-03'
---

<!-- translation-section: introduction -->

# Inicia fils per correu electrònic

Cada grup de Loomio té una adreça electrònica a la qual pots enviar o reenviar correus electrònics per iniciar un fil nou.

Obre **Configuració** a la pàgina del grup i selecciona **Inicia fils per correu electrònic** (o visita `/<your-group-handle>/settings/email`) per veure i copiar l'adreça.

![Ubicació d'Inicia fils per correu electrònic a Configuració, a la pàgina del grup](email_email_button.png)

Quan envies o reenvies un correu electrònic a aquesta adreça, Loomio crea un fil de la discussió nou al grup. L'assumpte del correu es converteix en el títol del fil, el cos es converteix en la descripció del fil i s'hi inclouen els fitxers adjunts. Enviar un correu a aquesta adreça sempre inicia un fil de la discussió i no una enquesta.

Loomio fa coincidir l'adreça del camp «De» del correu amb un membre del grup i assigna a aquest membre l'autoria del fil.

Per canviar o escurçar l'adreça, un admin del grup pot editar l'identificador del grup a [Perfil del grup](/en/user_manual/groups/settings/profile#handle).

<!-- translation-section: preventing-unauthorized-emails -->

## Evitar correus electrònics no autoritzats

Per evitar que persones que no són membres iniciïn fils, Loomio requereix que l'adreça del camp «De» d'un correu entrant coincideixi amb l'adreça electrònica d'un membre del grup o amb un àlies aprovat per a aquest grup.

Si algú envia un correu des d'una adreça no reconeguda, Loomio reté el correu i avisa els admins del grup. A la pàgina **Configuració** → **Inicia fils per correu electrònic** del grup, els admins del grup veuen **Correus electrònics no publicats** i **Àlies i adreces ignorades**. Selecciona un correu retingut i tria **Aprova** per publicar-lo i afegir l'adreça del remitent com a àlies d'un membre del grup, o selecciona un o més correus i tria **Bloquejar l'adreça** per rebutjar els correus futurs d'aquestes adreces.

Un cop aprovat un àlies per a un grup, els correus futurs d'aquesta adreça inicien fils immediatament. Els admins del grup poden eliminar un àlies o desbloquejar una adreça en qualsevol moment des d'**Àlies i adreces ignorades** a la mateixa pàgina.

![Botons Aprova i Bloquejar l'adreça a la barra d'accions per a un correu electrònic no reconegut seleccionat](email_unreleased_emails.png)
