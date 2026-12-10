---
sections:
  introduction: 36b06c5b4604ac74
  preventing-unauthorized-emails: f4b8d2eaf0d79f01
generated:
  introduction: 62f6f2c10f0ad1a2
  preventing-unauthorized-emails: eca5e4056477761e
title: E-mailová adresa
title_source: f2488fd4ef4adbc6
title_generated: 80d515880691eb37
source_revision: c3468cd2cca41e549a30703466c65aedc94e697e
source_file: docs/help/en/user_manual/groups/email/index.md
translated:
  provider: codex/gpt-6.1-sol
  'on': '2026-12-10'
---

<!-- translation-section: introduction -->

# Pošli e-mail a založ vlákno ve své skupině

Každá skupina v Loomiu má vlastní e-mailovou adresu. Na tuto adresu můžeš poslat nebo přeposlat e-mail a založit tak nové vlákno ve skupině.

E-mailovou adresu skupiny najdeš v **Nastavení** na stránce skupiny:

![Umístění e-mailové adresy v Nastavení na stránce skupiny](email_email_button.png)

Když na tuto adresu pošleš e-mail, Loomio vytvoří nové vlákno. Předmět e-mailu se stane názvem vlákna, tělo e-mailu jeho popisem a všechny přiložené soubory se přidají do vlákna.

Loomio podle adresy v poli „Od“ přiřadí odesílatele ke členovi skupiny a nastaví tohoto člena jako autora vlákna.

<!-- translation-section: preventing-unauthorized-emails -->

## Ochrana před neoprávněnými e-maily

Aby vlákna nemohli zakládat lidé, kteří nejsou členy skupiny, Loomio vyžaduje, aby adresa v poli „Od“ příchozího e-mailu odpovídala e-mailové adrese některého člena skupiny.

Pokud člen pošle e-mail z nerozpoznané adresy, Loomio e-mail pozdrží a upozorní správce skupiny. Správce skupiny může e-mail schválit a přidat adresu jako alias daného člena, nebo odmítnout další e-maily z této adresy.

Po přidání aliasu budou další e-maily z této adresy okamžitě zakládat vlákna.

![Tlačítka pro schválení a odmítnutí e-mailu z nerozpoznané adresy](email_unreleased_emails.png)
