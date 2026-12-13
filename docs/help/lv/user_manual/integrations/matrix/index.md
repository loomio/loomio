---
sections:
  introduction: 31651f229b065ec2
generated:
  introduction: d87572733e08d222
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

# Matrix integrācija

Loomio var sūtīt paziņojumus uz Matrix telpu, kad rodas jaunas diskusijas, aptaujas, komentāri, balsis un secinājumi. Lai pievienotu tērzēšanas integrāciju, tev jābūt grupas administratoram.

Atšķirībā no citām Loomio tērzēšanas integrācijām Matrix neizmanto tīmekļa aizķeri (webhook). Tā vietā Loomio izveido savienojumu, izmantojot Matrix lietotāja kontu, kas darbojas kā bots un publicē formatētus ziņojumus tavā telpā.

Šajā ceļvedī tiek izmantots Element klients.

---

1. Izveido Matrix lietotāja kontu priekš Loomio, pieraksties tajā Element lietotnē un uzaicini šo kontu uz Matrix telpu, kurā vēlies saņemt paziņojumus. Saglabā šo sesiju pierakstītu — izrakstīšanās padara piekļuves pilnvaru nederīgu.

2. Savā Loomio grupā atver **Iestatījumi**, izvēlies **Tērzēšanas integrācijas** un pievieno **Matrix** tērzēšanas integrāciju.

   ![Loomio Matrix bota izvēlne](loomio-add-matrix-bot.png)

   ![Loomio Matrix bota veidlapa](loomio-matrix-bot-form.png)

3. Element lietotnē atver bota konta izvēlni un izvēlies **Visi iestatījumi**.

   ![Matrix iestatījumu izvēlne](matrix-settings-menu.png)

4. Atver **Palīdzība un par** un ritini līdz sadaļai **Papildu**.

   ![Matrix iestatījumi](matrix-settings.png)

5. Nokopē **Piekļuves pilnvara** un ielīmē to Loomio veidlapā.

   ![Matrix piekļuves pilnvara](matrix-access-token.png)

6. Atver telpas izvēlni **Iestatījumi** un dodies uz **Papildu**.

   ![Matrix telpas iestatījumi](matrix-room-settings.png)

7. Nokopē **Iekšējais telpas ID**, ielīmē to Loomio veidlapā un saglabā integrāciju.

   ![Matrix telpas ID](matrix-room-id.png)
