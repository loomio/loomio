---
sections:
  introduction: 05db94a7441846a1
generated:
  introduction: 9302ff26be5319fc
title: Matrix
title_source: 76a2171c057b730f
title_generated: 76a2171c057b730f
source_revision: d5292319e5aec268f9803c3573f75f68c894a0f5
source_file: docs/help/en/user_manual/integrations/matrix/index.md
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-18'
---

<!-- translation-section: introduction -->

# Matrixi liidestus

Loomio saab saata teavitusi Matrixi tuppa, kui lisatakse uusi arutelusid, hääletusi, kommentaare, hääli ja järeldusi. Vestlusliidestuse lisamiseks pead olema grupi administraator.

Erinevalt Loomio teistest vestlusliidestustest ei kasuta Matrix veebihaaki. Selle asemel loob Loomio ühenduse Matrixi kasutajakonto kaudu, mis toimib botina ja postitab sinu tuppa vormindatud sõnumeid.

Selles juhendis kasutatakse Elementi klienti.

---

1. Loo Loomio jaoks Matrixi kasutajakonto, logi sellega Elementi sisse ja kutsu see konto Matrixi tuppa, kuhu soovid teavitusi saada. Hoia see seanss sisselogituna — väljalogimine muudab juurdepääsutõendi kehtetuks.

2. Ava oma Loomio grupis **Seaded**, vali **Vestlusliidestused** ja lisa vestlusliidestus **Matrix**.

   ![Matrixi vestlusliidestuse vorm, millel on nime, koduserveri URL-i, juurdepääsutõendi ja toa ID väljad](loomio-matrix-bot-form.png)

3. Ava Elementis boti konto menüü ja vali **Kõik seaded**.

   ![Matrixi seadete menüü](matrix-settings-menu.png)

4. Ava **Abi ja teave** ning keri jaotiseni **Täpsemad**.

   ![Matrixi seaded](matrix-settings.png)

5. Kopeeri **Juurdepääsutõend** ja kleebi see Loomio vormi.

   ![Matrixi juurdepääsutõend](matrix-access-token.png)

6. Ava toa menüü **Seaded** ja liigu jaotisesse **Täpsemad**.

   ![Matrixi toa seaded](matrix-room-settings.png)

7. Kopeeri **Sisemine toa ID**, kleebi see Loomio vormi ja salvesta liidestus.

   ![Matrixi toa ID](matrix-room-id.png)
