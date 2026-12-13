---
sections:
  introduction: 31651f229b065ec2
generated:
  introduction: 3557fe6d5bb13211
title: Matrix
title_source: 76a2171c057b730f
title_generated: 76a2171c057b730f
source_revision: cdf628c1c79e57dfc0b4cf64686a47e456b454e9
source_file: docs/help/en/user_manual/integrations/matrix/index.md
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-11'
---

<!-- translation-section: introduction -->

# Matrixi integratsioon

Loomio saab saata teavitusi Matrixi tuppa, kui lisatakse uusi arutelusid, hääletusi, kommentaare, hääli ja järeldusi. Vestlusintegratsiooni lisamiseks pead olema grupi administraator.

Erinevalt Loomio teistest vestlusintegratsioonidest ei kasuta Matrix veebihaaki. Selle asemel loob Loomio ühenduse Matrixi kasutajakonto kaudu, mis toimib botina ja postitab sinu tuppa vormindatud sõnumeid.

Selles juhendis kasutatakse Elementi klienti.

---

1. Loo Loomio jaoks Matrixi kasutajakonto, logi sellega Elementi sisse ja kutsu see konto Matrixi tuppa, kuhu soovid teavitusi saada. Hoia see seanss sisselogituna — väljalogimine muudab juurdepääsuloa kehtetuks.

2. Ava oma Loomio grupis **Seaded**, vali **Vestlusintegratsioonid** ja lisa **Matrixi** vestlusintegratsioon.

   ![Loomio Matrixi boti menüü](loomio-add-matrix-bot.png)

   ![Loomio Matrixi boti vorm](loomio-matrix-bot-form.png)

3. Ava Elementis boti konto menüü ja vali **Kõik seaded**.

   ![Matrixi seadete menüü](matrix-settings-menu.png)

4. Ava **Abi ja teave** ning keri jaotiseni **Täpsemad**.

   ![Matrixi seaded](matrix-settings.png)

5. Kopeeri **Juurdepääsuluba** ja kleebi see Loomio vormi.

   ![Matrixi juurdepääsuluba](matrix-access-token.png)

6. Ava toa menüü **Seaded** ja liigu jaotisesse **Täpsemad**.

   ![Matrixi toa seaded](matrix-room-settings.png)

7. Kopeeri **Sisemine toa ID**, kleebi see Loomio vormi ja salvesta integratsioon.

   ![Matrixi toa ID](matrix-room-id.png)
