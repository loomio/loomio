---
sections:
  introduction: 948c5e493211955f
  preventing-unauthorized-emails: 147ba98aecb5d9d5
generated:
  introduction: e6af571c023e1a9d
  preventing-unauthorized-emails: '094eac30bf67f0cc'
title: Zakládat vlákna e-mailem
title_source: 237fd6ba6dc97991
title_generated: c9244260d06528ad
source_revision: d0dcdcc1f030f43de8892459818dea2526e7b19d
source_file: docs/help/en/user_manual/groups/email/index.md
translated:
  provider: codex/gemini-4-neon-low
  'on': '2027-01-03'
---

<!-- translation-section: introduction -->

# Zakládat vlákna e-mailem

Každá skupina v Loomiu má e-mailovou adresu, na kterou můžeš poslat nebo přeposlat e-mail a založit tak nové vlákno.

Otevři **Nastavení** na stránce skupiny a vyber **Zakládat vlákna e-mailem** (nebo přejdi na `/<your-group-handle>/settings/email`), kde si můžeš adresu zobrazit a zkopírovat.

![Umístění položky Zakládat vlákna e-mailem v Nastavení na stránce skupiny](email_email_button.png)

Když na tuto adresu pošleš nebo přepošleš e-mail, Loomio vytvoří ve skupině nové diskusní vlákno. Předmět e-mailu se stane názvem vlákna, tělo e-mailu jeho popisem a přiložené soubory se připojí k vláknu. Odesláním e-mailu na tuto adresu se vždy založí diskusní vlákno, nikoli anketa.

Loomio spáruje adresu v poli „Od“ se členem skupiny a nastaví tohoto člena jako autora vlákna.

Pokud chce správce skupiny adresu změnit nebo zkrátit, může upravit identifikátor skupiny v sekci [Profil skupiny](/en/user_manual/groups/settings/profile#handle).

<!-- translation-section: preventing-unauthorized-emails -->

## Ochrana před neoprávněnými e-maily

Aby vlákna nemohli zakládat lidé, kteří nejsou členy skupiny, Loomio vyžaduje, aby adresa v poli „Od“ příchozího e-mailu odpovídala e-mailové adrese některého člena skupiny nebo schválenému aliasu pro danou skupinu.

Pokud někdo pošle e-mail z nerozpoznané adresy, Loomio e-mail pozdrží a upozorní správce skupiny. Na stránce skupiny **Nastavení** → **Zakládat vlákna e-mailem** vidí správci skupiny sekce **Neschválené e-maily** a **Aliasy a ignorované adresy**. Vyber pozdržený e-mail a zvol **Schválit**, čímž e-mail uvolníš a přidáš adresu odesílatele jako alias člena skupiny, nebo vyber jeden či více e-mailů a zvol **Zablokovat adresu**, čímž odmítneš další e-maily z těchto adres.

Jakmile je alias pro skupinu schválen, další e-maily z této adresy zakládají vlákna okamžitě. Správci skupiny mohou alias kdykoli odebrat nebo adresu odblokovat v sekci **Aliasy a ignorované adresy** na stejné stránce.

![Tlačítka Schválit a Zablokovat adresu na liště akcí pro vybraný e-mail z nerozpoznané adresy](email_unreleased_emails.png)
