---
sections:
  introduction: 948c5e493211955f
  preventing-unauthorized-emails: 147ba98aecb5d9d5
generated:
  introduction: 797c51b74640107d
  preventing-unauthorized-emails: f816c348b88eaad5
title: Sākt pavedienus pa e-pastu
title_source: 237fd6ba6dc97991
title_generated: 856d13d6e8392556
source_revision: d0dcdcc1f030f43de8892459818dea2526e7b19d
source_file: docs/help/en/user_manual/groups/email/index.md
translated:
  provider: codex/gemini-4-neon-low
  'on': '2027-01-03'
---

<!-- translation-section: introduction -->

# Sākt pavedienus pa e-pastu

Katrai Loomio grupai ir e-pasta adrese, uz kuru tu vari nosūtīt vai pārsūtīt e-pastus, lai sāktu jaunu pavedienu.

Grupas lapā atver **Iestatījumi** un atlasi **Sākt pavedienus pa e-pastu** (vai apmeklē `/<your-group-handle>/settings/email`), lai skatītu un kopētu adresi.

![Sadaļas Sākt pavedienus pa e-pastu atrašanās vieta grupas lapas sadaļā Iestatījumi](email_email_button.png)

Kad tu nosūti vai pārsūti e-pastu uz šo adresi, Loomio grupā izveido jaunu diskusijas pavedienu. E-pasta temats kļūst par pavediena nosaukumu, pamatteksts kļūst par pavediena aprakstu, un pievienotie faili tiek iekļauti. Nosūtot e-pastu uz šo adresi, vienmēr tiek sākts diskusijas pavediens, nevis aptauja.

Loomio sasaista e-pasta adresi laukā "No" ar grupas dalībnieku un iestata šo dalībnieku kā pavediena autoru.

Lai mainītu vai saīsinātu adresi, grupas administrators var rediģēt grupas identifikatoru sadaļā [Grupas profils](/en/user_manual/groups/settings/profile#handle).

<!-- translation-section: preventing-unauthorized-emails -->

## Neautorizētu e-pastu novēršana

Lai neļautu personām, kas nav dalībnieki, sākt pavedienus, Loomio pieprasa, lai ienākošā e-pasta adrese laukā "No" atbilstu kāda grupas dalībnieka e-pasta adresei vai šai grupai apstiprinātam aizstājvārdam.

Ja kāds nosūta e-pastu no neatpazītas adreses, Loomio aiztur e-pastu un paziņo grupas administratoriem. Grupas lapā **Iestatījumi** → **Sākt pavedienus pa e-pastu** grupas administratori redz sadaļas **Nepublicētie e-pasti** un **Aizstājvārdi un ignorētās adreses**. Atlasi aizturētu e-pastu un izvēlies **Apstiprināt**, lai to publicētu un pievienotu sūtītāja adresi kā aizstājvārdu kādam grupas dalībniekam, vai atlasi vienu vai vairākus e-pastus un izvēlies **Bloķēt adresi**, lai noraidītu turpmākus e-pastus no šīm adresēm.

Kad aizstājvārds ir apstiprināts grupai, turpmākie e-pasti no šīs adreses uzreiz sāk pavedienus. Grupas administratori jebkurā laikā var noņemt aizstājvārdu vai atbloķēt adresi sadaļā **Aizstājvārdi un ignorētās adreses** tajā pašā lapā.

![Pogas Apstiprināt un Bloķēt adresi darbību joslā atlasītam neatpazītam e-pastam](email_unreleased_emails.png)
