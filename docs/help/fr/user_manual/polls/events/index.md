---
sections:
  introduction: 958c4c9b9649f597
  schedule: bd69f316d2f0152c
  attendance: 9eb0de5f3b42648c
  changes: 12720ea0a416ae43
generated:
  introduction: a3d6b34ae0947dd2
  schedule: 7da1b32bdfc0bb68
  attendance: 28721e8dd96ddb45
  changes: 468e5d4feb1c6fe2
title: Réponse à un événement
title_source: f9d5e50989eec0cc
title_generated: 492c79bc18e0e889
source_revision: dbb3f4168778610efb3452d3a1bfa4e2796ca9de
source_file: docs/help/en/user_manual/polls/events/index.md
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-22'
---

<!-- translation-section: introduction -->

# Événements

Utilisez **Réponse à un événement** pour planifier un événement et confirmer qui y participera. Les Événements incluent une intégration complète d’agenda : les personnes invitées reçoivent des invitations d’agenda standard (`.ics`) et peuvent accepter, indiquer une réponse provisoire ou refuser directement depuis leur application d’agenda — ou répondre dans Loomio par **Participe**, **Peut-être** ou **Ne participe pas**.

Choisissez **Réponse à un événement** lors de la création d’un sondage, choisissez **Créer un événement** depuis le [calendrier du groupe ou du tableau de bord](/en/user_manual/groups/calendar), ou choisissez **Créer un événement** dans la [conclusion d’un sondage horaire](/en/user_manual/polls/meeting_polls#share-an-outcome). Un sondage horaire permet de trouver le meilleur créneau ; un Événement demande aux personnes de confirmer leur participation à l’horaire choisi.

<!-- translation-section: schedule -->

## Planifier un événement

![Planifier un événement](event_form.png)

Donnez à l’Événement un titre, une heure de début et de fin, ainsi qu’un lieu ou un lien de réunion. Choisissez le fuseau horaire de l’événement, ou sélectionnez **Toute la journée** pour un événement qui dure une ou plusieurs journées entières. Définissez une date limite de réponse ; par défaut, les réponses de participation sont clôturées au début de l’événement.

Les Événements utilisent les mêmes autorisations que les autres sondages. Les personnes qui peuvent lancer des sondages peuvent créer des Événements, et les administrateurs de fil peuvent les modifier ou les annuler. Les réponses de participation sont nominatives et ont toutes le même poids.

<!-- translation-section: attendance -->

## Confirmer la participation et réponse d’agenda

![Confirmer la participation à un sondage d’Événement](event_attendance.png)

Invitez des personnes à l’aide des contrôles d’électeurs de l’Événement. Chaque personne invitée reçoit une invitation d’agenda standard qui fonctionne avec Google Agenda, Calendrier Apple (iCloud), Outlook et Microsoft 365, Fastmail, Proton Mail, Yahoo, Zoho et d’autres applications d’agenda prenant en charge les réponses par e-mail (iMIP).

Lorsqu’une personne répond dans son application d’agenda, Loomio enregistre automatiquement son vote :

- **Accepter** enregistre **Participe**.
- **Provisoire / Peut-être** enregistre **Peut-être**.
- **Refuser** enregistre **Ne participe pas**.

Les personnes peuvent également répondre ou modifier leur réponse directement dans Loomio à l’aide des options **Participe**, **Peut-être** et **Ne participe pas**. Si une application d’agenda n’envoie pas de réponses par e-mail, utilisez le lien figurant dans l’invitation pour répondre dans Loomio.

**Sans réponse** signifie que Loomio n’a reçu aucune réponse de participation de cette personne. Cela n’indique pas si elle a reçu ou lu l’invitation. Les informations de distribution des e-mails sont distinctes de la participation.

La participation s’affiche sous forme de trois groupes — **Participe**, **Peut-être** et **Ne participe pas** — chacun indiquant un nombre et des avatars de participants, dont les noms s’affichent au survol ou au focus. Choisissez **Afficher plus** pour charger davantage d’avatars pour les groupes plus importants. **Sans réponse** apparaît séparément en dessous.

<!-- translation-section: changes -->

## Modifier ou annuler un événement

La modification du titre, du lieu, des détails ou de l’horaire de l’événement envoie des invitations d’agenda mises à jour à toutes les personnes qui en avaient déjà reçu une, ce qui met à jour l’entrée dans leur application d’agenda. Une modification de l’heure de début ou de fin demande de nouvelles confirmations de participation.

Choisissez **Annuler l’événement** pour annuler l’événement et envoyer des annulations d’agenda afin que l’événement soit marqué comme annulé dans les agendas des personnes invitées. Clôturer les réponses de participation de manière anticipée met fin aux réponses tout en maintenant l’événement planifié.

Si vous modifiez votre adresse e-mail dans Loomio, vos adresses personnelles d’invitation d’agenda sont automatiquement renouvelées afin que les réponses continuent de correspondre à votre adresse e-mail actuelle.

Les Événements apparaissent également sur les [calendriers du groupe et du tableau de bord](/en/user_manual/groups/calendar). S’abonner à un calendrier de groupe permet de suivre les activités à venir ; il reste toutefois nécessaire de répondre à chaque Événement (dans Loomio ou via son invitation d’agenda) pour confirmer sa participation.
