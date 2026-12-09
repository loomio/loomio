---
sections:
  introduction: 36b06c5b4604ac74
  preventing-unauthorized-emails: f4b8d2eaf0d79f01
generated:
  introduction: cab7e92b7e9fda04
  preventing-unauthorized-emails: 1fa760ea1b3b4f71
title: Adres e-mail
title_source: f2488fd4ef4adbc6
title_generated: 61b796e91d6a4e85
source_revision: 3a3c2bb70baa89a79af7f7fdda4e36919affbcc2
source_file: docs/help/en/user_manual/groups/email/index.md
translated:
  provider: codex/gpt-6.1-sol
  'on': '2026-12-09'
---

<!-- translation-section: introduction -->

# Wyślij e-mail, aby rozpocząć wątek w swojej grupie

Każda grupa w Loomio ma własny adres e-mail. Możesz wysłać lub przekazać e-mail na ten adres, aby rozpocząć nowy wątek w grupie.

Adres e-mail grupy znajdziesz w sekcji **Ustawienia** na stronie grupy:

![Lokalizacja adresu e-mail w sekcji Ustawienia na stronie grupy](email_email_button.png)

Gdy wyślesz e-mail na ten adres, Loomio utworzy nowy wątek. Temat wiadomości stanie się tytułem wątku, treść wiadomości stanie się opisem wątku, a wszystkie załączone pliki zostaną dodane do wątku.

Loomio używa adresu z pola „Od” wiadomości, aby dopasować nadawcę do członka grupy i ustawić go jako autora wątku.

<!-- translation-section: preventing-unauthorized-emails -->

## Zapobieganie nieautoryzowanym wiadomościom e-mail

Aby zapobiec rozpoczynaniu wątków przez osoby spoza grupy, Loomio wymaga, by adres z pola „Od” przychodzącej wiadomości był zgodny z adresem e-mail członka grupy.

Jeśli członek grupy wyśle wiadomość z nierozpoznanego adresu, Loomio wstrzyma wiadomość i powiadomi administratorów grupy. Administrator grupy może zatwierdzić wiadomość i dodać adres jako alias tego członka lub zablokować kolejne wiadomości z tego adresu.

Po dodaniu aliasu kolejne wiadomości z tego adresu od razu rozpoczynają nowe wątki.

![Przyciski zatwierdzania i odrzucania wiadomości z nierozpoznanego adresu e-mail](email_unreleased_emails.png)
