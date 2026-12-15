---
sections:
  introduction: c62d8e3cee8cc5b6
  subscribe: 99fdec315afe95c0
  privacy-and-updates: 50c85f8702c6be2e
  views: 77d7b2f225208407
  dashboard-calendar: 5e0beeda3e15a79f
  external-calendars: 1979845bfc76490a
generated:
  introduction: 4657f63b62ffc1d7
  subscribe: 4ef492703183c5b1
  privacy-and-updates: 3c5e1bc609fd79a6
  views: fa69a2eee36db575
  dashboard-calendar: d0b72be0e1d57ecb
  external-calendars: c0254e7c9c0803ec
title: Calendrier
title_source: d5d0a30b517e3bea
title_generated: b65d9008e899b623
source_revision: '0877617ebb64acf8d0c2de766cd4cc22f0e57e00'
source_file: docs/help/en/user_manual/groups/calendar/index.md
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-15'
---

<!-- translation-section: introduction -->

# Calendrier du groupe

L’onglet **Calendrier** rassemble les événements à venir de votre groupe, les dates limites de vote, les dates de révision des conclusions ainsi que tous les calendriers externes connectés par les administrateurs de votre groupe. Ouvrez n’importe quelle entrée Loomio pour accéder directement à ce sondage ou à cette conclusion.

![Calendrier du groupe en vue Mois](group_calendar.png)

Le calendrier est désactivé par défaut afin que les groupes qui n’en ont pas besoin conservent une interface plus simple. Les administrateurs du groupe peuvent l’activer à tout moment sous **Paramètres → Fonctionnalités** (voir [Paramètres du groupe](/en/user_manual/groups/settings#group-features)).

<!-- translation-section: views -->

## Vues du calendrier et création d’événements

Basculez entre les vues **Mois**, **Semaine**, **Jour**, **Année** et **À venir** depuis la barre d’outils.

- **Mois, Semaine et Jour** affichent les entrées avec horaire et sur la journée entière dans votre fuseau horaire personnel.
- **Année** affiche les 12 mois à la fois avec des points de couleur sur les jours comportant des entrées ; sélectionnez un mois ou un jour pour zoomer.
- **À venir** répertorie les entrées à venir par ordre chronologique.

![Calendrier du groupe en vue Année](group_calendar_year.png)

Les membres autorisés à lancer des sondages peuvent choisir **Créer un événement** directement depuis la barre d’outils du calendrier pour planifier un nouvel [événement](/en/user_manual/polls/events).

<!-- translation-section: dashboard-calendar -->

## Calendrier du tableau de bord

Si vous appartenez à au moins un groupe où le calendrier est activé, un onglet **Calendrier** apparaît également sur votre **Tableau de bord**. Il regroupe les événements, les dates limites de vote, les dates de révision des conclusions et les calendriers externes connectés de tous vos groupes activés dans une seule vue, avec le nom du groupe indiqué.

![Calendrier du tableau de bord regroupant les groupes](dashboard_calendar.png)

<!-- translation-section: subscribe -->

## S’abonner dans votre application de calendrier

Choisissez **S’inscrire** sur le calendrier du groupe, puis copiez votre lien de calendrier personnel pour l’ajouter en tant qu’abonnement synchronisé dans votre application de calendrier :

![S’abonner au calendrier du groupe](group_calendar_subscribe.png)

- **Google Agenda :** Sur le site web, choisissez **Autres agendas → À partir de l’URL** et collez le lien.
- **Outlook :** Choisissez **Ajouter un calendrier → S’abonner à partir du web** et collez le lien.
- **Calendrier Apple :** Choisissez **Fichier → Nouvel abonnement à un calendrier** et collez le lien.

Abonnez-vous à l’aide du lien afin que les modifications futures soient synchronisées automatiquement. L’importation d’un fichier `.ics` téléchargé crée un instantané ponctuel qui ne recevra pas de mises à jour.

Le flux d’abonnement est en lecture seule. Ses entrées renvoient vers Loomio, où vous pouvez participer aux discussions et aux décisions. Pour confirmer votre présence à un événement, répondez à son invitation de calendrier ou [votez dans le sondage de l’événement](/en/user_manual/polls/events#confirm-attendance-and-calendar-rsvp).

<!-- translation-section: external-calendars -->

## Calendriers externes

Les administrateurs du groupe peuvent afficher des événements provenant de calendriers externes (tels qu’un Google Agenda partagé, des réservations de salle municipale ou des flux de jours fériés) aux côtés des activités Loomio dans les calendriers du groupe et du tableau de bord.

Choisissez **Calendriers externes** dans la barre d’outils du calendrier, donnez un nom et une couleur au flux, puis collez un lien `.ics` en `https://` ou `webcal://`.

![Gérer les calendriers externes](group_calendar_external.png)

- Les calendriers externes s’actualisent automatiquement en arrière-plan toutes les 30 minutes, et les administrateurs peuvent déclencher une actualisation manuelle à tout moment.
- Les URL de flux contiennent souvent des jetons privés ; elles ne sont donc visibles que par les administrateurs du groupe. Les membres ordinaires voient le nom du calendrier et ses événements.
- Les événements des calendriers externes sont en lecture seule dans l’interface du calendrier Loomio et ne sont jamais réexportés dans le flux d’abonnement `.ics` sortant de votre groupe.

<!-- translation-section: privacy-and-updates -->

## Confidentialité et mises à jour

Gardez votre lien d’abonnement personnel au calendrier privé : toute personne disposant du lien peut lire les détails du calendrier qu’il exporte, y compris votre fournisseur de calendrier. Le flux contient uniquement les éléments auxquels vous avez actuellement accès dans ce groupe et omet les adresses e-mail des participants, les votes et le contenu des discussions.

Vous pouvez réinitialiser votre lien à tout moment depuis la boîte de dialogue **S’inscrire**. L’ancien lien cesse de fonctionner immédiatement et vous devrez vous abonner à nouveau avec le nouveau lien. Quitter le groupe, perdre l’accès ou désactiver le calendrier interrompt les récupérations futures du flux ; les copies déjà mises en cache par votre application de calendrier peuvent y rester jusqu’à leur suppression.

Votre application de calendrier contrôle la fréquence d’actualisation des flux auxquels vous êtes abonné, les modifications peuvent donc mettre du temps à apparaître. Continuez à vous fier aux invitations aux événements et aux notifications Loomio pour les mises à jour urgentes.
