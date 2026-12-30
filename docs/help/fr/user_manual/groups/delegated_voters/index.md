---
title: Membres délégués au vote
source_revision: 5afc0e1e6af2d772c11f3fd94efc0a183d7c61af
source_file: docs/help/en/user_manual/groups/delegated_voters/index.md
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-30'
sections:
  introduction: f3af3d8c76e44eda
generated:
  introduction: 3ad12caf1da765a4
title_source: 71bebf9802e7d67d
title_generated: 318a12845c98f263
---

<!-- translation-section: introduction -->

# Membres délégués au vote

Utilisez les délégués lorsque tous les membres d’un groupe doivent partager le même espace de discussion, mais que seuls certains membres, comme les membres du conseil d’administration ou les représentants élus, doivent pouvoir voter. C’est plus simple que de gérer un sous-groupe distinct dans le seul but de séparer les électeurs des personnes sans droit de vote.

Utilisez plutôt un sous-groupe privé lorsque ces membres ont également besoin de discussions, de fichiers ou d’une liste des membres auxquels les autres membres ne doivent pas avoir accès.

Seul un administrateur du groupe peut attribuer ou retirer le statut de délégué. Dans l’onglet **Membres** de la page de votre groupe, sélectionnez **Actions** (ou sélectionnez l’avatar des membres), choisissez un ou plusieurs membres, puis sélectionnez **Nommer délégué** (ou **Retirer le rôle de délégué** pour retirer cette désignation).

![Action Nommer délégué dans la barre d’outils de sélection des membres](member_make_delegate.png)

Pour faire des délégués les électeurs par défaut d’un processus de décision récurrent, définissez **Qui peut voter ?** sur **Délégués** dans un [modèle de sondage](/en/user_manual/polls/poll_templates). Chaque fois qu’une personne lance un vote à partir de ce modèle, **Délégués de [nom du groupe]** est présélectionné dans **Gérer les électeurs**.

![Paramètre Qui peut voter défini sur Délégués dans un modèle de sondage](poll_invited_people_only.png)

Pour un sondage individuel, lorsque **Gérer les électeurs** s’ouvre après le lancement du sondage, retirez le groupe présélectionné et sélectionnez **Délégués de [nom du groupe]**.

![Option Délégués de All Hands Sailing Club dans Gérer les électeurs](poll_invite_delegates_group.png)

Pour consulter la liste de tous les délégués d’un groupe, ouvrez l’onglet **Membres** et sélectionnez **Délégués** dans le menu de filtrage.
