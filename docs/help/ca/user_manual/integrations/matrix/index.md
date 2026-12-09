---
sections:
  introduction: 31651f229b065ec2
generated:
  introduction: 0b2a8625d336f7b4
title: Matrix
title_source: 76a2171c057b730f
title_generated: 76a2171c057b730f
source_revision: 193d8527ef01974a0182b345e261d711114e73dd
source_file: docs/help/en/user_manual/integrations/matrix/index.md
translated:
  provider: codex/gpt-6.1-sol
  'on': '2026-12-09'
---

<!-- translation-section: introduction -->

# Integració amb Matrix

Loomio pot enviar notificacions a una sala de Matrix quan hi ha discussions, enquestes, comentaris, vots i conclusions nous. Has de ser admin del grup per afegir una integració de xat.

A diferència de les altres integracions de xat de Loomio, Matrix no fa servir cap webhook. Loomio es connecta a través d'un compte d'usuari de Matrix que actua com a bot i publica missatges amb format a la teva sala.

Aquesta guia fa servir el client Element.

---

1. Crea un compte d'usuari de Matrix per a Loomio, inicia-hi sessió a Element i convida aquest compte a la sala de Matrix on vols que apareguin les notificacions. Mantén aquesta sessió oberta: si tanques la sessió, la fitxa d'accés deixa de ser vàlida.

2. Al teu grup de Loomio, obre **Configuració**, tria **Integracions de xat** i afegeix una integració de xat de **Matriu**.

   ![Menú del bot de Matrix a Loomio](loomio-add-matrix-bot.png)

   ![Formulari del bot de Matrix a Loomio](loomio-matrix-bot-form.png)

3. A Element, obre el menú del compte del bot i tria **Totes les configuracions**.

   ![Menú de configuració de Matrix](matrix-settings-menu.png)

4. Obre **Ajuda i informació** i desplaça't fins a la secció **Avançat**.

   ![Configuració de Matrix](matrix-settings.png)

5. Copia la **Fitxa d'accés** i enganxa-la al formulari de Loomio.

   ![Fitxa d'accés de Matrix](matrix-access-token.png)

6. Obre el menú **Configuració** de la sala i ves a **Avançat**.

   ![Configuració de la sala de Matrix](matrix-room-settings.png)

7. Copia l'**ID intern de la sala**, enganxa'l al formulari de Loomio i desa la integració.

   ![ID de la sala de Matrix](matrix-room-id.png)
