---
title: Matrix
source_revision: d5292319e5aec268f9803c3573f75f68c894a0f5
source_file: docs/help/en/user_manual/integrations/matrix/index.md
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-18'
sections:
  introduction: 05db94a7441846a1
generated:
  introduction: 8708913a25ddd3e0
title_source: 76a2171c057b730f
title_generated: 76a2171c057b730f
---

<!-- translation-section: introduction -->

# Matrix-Integration

Loomio kann Benachrichtigungen an einen Matrix-Raum senden, wenn neue Diskussionen, Abstimmungen, Kommentare, Stimmen und Fazits hinzugefügt werden. Du musst Gruppenadmin sein, um eine Chat-Integration hinzuzufügen.

Anders als die anderen Chat-Integrationen von Loomio verwendet Matrix keinen Webhook. Stattdessen verbindet sich Loomio über ein Matrix-Konto, das als Bot dient und formatierte Nachrichten in deinem Raum veröffentlicht.

Diese Anleitung verwendet den Element-Client.

---

1. Erstelle ein Matrix-Konto für Loomio, melde dich damit in Element an und lade dieses Konto in den Matrix-Raum ein, in dem die Benachrichtigungen erscheinen sollen. Lass diese Sitzung angemeldet — beim Abmelden wird das Zugangstoken ungültig.

2. Öffne in deiner Loomio-Gruppe **Einstellungen**, wähle **Chat-Integrationen** und füge eine **Matrix**-Chat-Integration hinzu.

   ![Das Formular für die Matrix-Chat-Integration mit den Feldern für Name, Homeserver-URL, Zugangstoken und Raum-ID](loomio-matrix-bot-form.png)

3. Öffne in Element das Menü des Bot-Kontos und wähle **Alle Einstellungen**.

   ![Matrix-Einstellungsmenü](matrix-settings-menu.png)

4. Öffne **Hilfe & Über** und scrolle zum Abschnitt **Erweitert**.

   ![Matrix-Einstellungen](matrix-settings.png)

5. Kopiere das **Zugangstoken** und füge es in das Loomio-Formular ein.

   ![Matrix-Zugangstoken](matrix-access-token.png)

6. Öffne das Menü **Einstellungen** des Raums und gehe zu **Erweitert**.

   ![Matrix-Raumeinstellungen](matrix-room-settings.png)

7. Kopiere die **Interne Raum-ID**, füge sie in das Loomio-Formular ein und speichere die Integration.

   ![Matrix-Raum-ID](matrix-room-id.png)
