---
sections:
  introduction: 948c5e493211955f
  preventing-unauthorized-emails: 147ba98aecb5d9d5
generated:
  introduction: b80554dc5961a81a
  preventing-unauthorized-emails: 5f627551c48ea567
title: Alusta lõimi e-kirjaga
title_source: 237fd6ba6dc97991
title_generated: f1d8ca7411374e08
source_revision: d0dcdcc1f030f43de8892459818dea2526e7b19d
source_file: docs/help/en/user_manual/groups/email/index.md
translated:
  provider: codex/gemini-4-neon-low
  'on': '2027-01-03'
---

<!-- translation-section: introduction -->

# Alusta lõimi e-kirjaga

Igal Loomio grupil on e-posti aadress, millele saad uue lõime alustamiseks e-kirju saata või edastada.

Ava grupi lehel **Seaded** ja vali **Alusta lõimi e-kirjaga** (või külasta aadressi `/<your-group-handle>/settings/email`), et aadressi vaadata ja kopeerida.

![Jaotise Alusta lõimi e-kirjaga asukoht grupi lehe jaotises Seaded](email_email_button.png)

Kui saadad või edastad sellele aadressile e-kirja, loob Loomio grupis uue arutelulõime. E-kirja teemast saab lõime pealkiri, sisust saab lõime kirjeldus ja manustatud failid lisatakse kaasa. Sellele aadressile e-kirja saatmine alustab alati arutelulõime, mitte hääletuse.

Loomio seob e-kirja saatja aadressi ("From") grupi liikmega ja määrab selle liikme lõime autoriks.

Aadressi muutmiseks või lühendamiseks saab grupi administraator muuta grupi lühinime lehel [Grupi profiil](/en/user_manual/groups/settings/profile#handle).

<!-- translation-section: preventing-unauthorized-emails -->

## Volitamata e-kirjade vältimine

Et takistada mitteliikmetel lõimede alustamist, nõuab Loomio, et saabuva e-kirja saatja aadress ("From") kattuks grupi liikme e-posti aadressiga või selle grupi jaoks kinnitatud aliasega.

Kui keegi saadab e-kirja tundmatult aadressilt, peab Loomio e-kirja kinni ja teavitab grupi administraatoreid. Grupi lehel **Seaded** → **Alusta lõimi e-kirjaga** näevad grupi administraatorid jaotisi **Avaldamata e-kirjad** ja **Aliased ja eiratud aadressid**. Vali kinnipeetud e-kiri ja vali **Kinnita**, et see avaldada ja lisada saatja aadress grupi liikme aliasena, või vali üks või mitu e-kirja ja vali **Blokeeri aadress**, et lükata tagasi tulevased e-kirjad nendelt aadressidelt.

Kui alias on grupi jaoks kinnitatud, alustavad sellelt aadressilt saabuvad tulevased e-kirjad lõimi kohe. Grupi administraatorid saavad aliase eemaldada või aadressi blokeeringu igal ajal tühistada samal lehel jaotises **Aliased ja eiratud aadressid**.

![Nupud Kinnita ja Blokeeri aadress valitud tundmatu e-kirja toiminguribal](email_unreleased_emails.png)
