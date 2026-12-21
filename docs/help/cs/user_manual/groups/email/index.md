---
sections:
  introduction: e70a3cdc7f72aa5c
  preventing-unauthorized-emails: e58e75c9c03f2c86
generated:
  introduction: f885af156f0dd17f
  preventing-unauthorized-emails: 4b1aabff3f0fa58c
title: E-mailová adresa
title_source: f2488fd4ef4adbc6
title_generated: 80d515880691eb37
source_revision: 4b9b6ff229566ea03eb7e82e56e253145d4aeb91
source_file: docs/help/en/user_manual/groups/email/index.md
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-20'
---

<!-- translation-section: introduction -->

# E-mailová adresa skupiny

Každá skupina v Loomiu má vlastní e-mailovou adresu. Na tuto adresu můžeš poslat nebo přeposlat e-mail a založit tak nové vlákno ve skupině.

E-mailovou adresu skupiny najdeš v **Nastavení** na stránce skupiny:

![Umístění e-mailové adresy v Nastavení na stránce skupiny](email_email_button.png)

Když na tuto adresu pošleš e-mail, Loomio vytvoří nové vlákno. Předmět e-mailu se stane názvem vlákna, tělo e-mailu jeho popisem a všechny přiložené soubory se přidají do vlákna.

Loomio podle adresy v poli „Od“ přiřadí odesílatele ke členovi skupiny a nastaví tohoto člena jako autora vlákna.

<!-- translation-section: preventing-unauthorized-emails -->

## Ochrana před neoprávněnými e-maily

Aby vlákna nemohli zakládat lidé, kteří nejsou členy skupiny, Loomio vyžaduje, aby adresa v poli „Od“ příchozího e-mailu odpovídala e-mailové adrese některého člena skupiny.

Pokud člen pošle e-mail z nerozpoznané adresy, Loomio e-mail pozdrží a upozorní správce skupiny. Na stránce skupiny **Přijaté e-maily** kliknutím vyber pozdržený e-mail a zvol **Schválit**, čímž adresu přidáš jako alias daného člena, nebo vyber jeden či více e-mailů a zvol **Zablokovat adresu**, čímž odmítneš další e-maily z těchto adres.

Po přidání aliasu budou další e-maily z této adresy okamžitě zakládat vlákna.

![Tlačítka Schválit a Zablokovat adresu na liště akcí pro vybraný e-mail z nerozpoznané adresy](email_unreleased_emails.png)
