---
sections:
  introduction: e70a3cdc7f72aa5c
  preventing-unauthorized-emails: e58e75c9c03f2c86
generated:
  introduction: 31bca5da3bb2299c
  preventing-unauthorized-emails: 87349b925bff5324
title: Adres e-mail
title_source: f2488fd4ef4adbc6
title_generated: 61b796e91d6a4e85
source_revision: 4b9b6ff229566ea03eb7e82e56e253145d4aeb91
source_file: docs/help/en/user_manual/groups/email/index.md
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-20'
---

<!-- translation-section: introduction -->

# Adres e-mail grupy

Każda grupa w Loomio ma własny adres e-mail. Możesz wysłać lub przekazać e-mail na ten adres, aby rozpocząć nowy wątek w grupie.

Adres e-mail grupy znajdziesz w sekcji **Ustawienia** na stronie grupy:

![Lokalizacja adresu e-mail w sekcji Ustawienia na stronie grupy](email_email_button.png)

Gdy wyślesz e-mail na ten adres, Loomio utworzy nowy wątek. Temat wiadomości stanie się tytułem wątku, treść wiadomości stanie się opisem wątku, a wszystkie załączone pliki zostaną dodane do wątku.

Loomio używa adresu z pola „Od” wiadomości, aby dopasować nadawcę do członka grupy i ustawić go jako autora wątku.

<!-- translation-section: preventing-unauthorized-emails -->

## Zapobieganie nieautoryzowanym wiadomościom e-mail

Aby zapobiec rozpoczynaniu wątków przez osoby spoza grupy, Loomio wymaga, by adres z pola „Od” przychodzącej wiadomości był zgodny z adresem e-mail członka grupy.

Jeśli członek grupy wyśle wiadomość z nierozpoznanego adresu, Loomio wstrzyma wiadomość i powiadomi administratorów grupy. Na stronie grupy **Odebrane wiadomości e-mail** kliknij wstrzymaną wiadomość, aby ją zaznaczyć, a następnie wybierz **Zatwierdź**, aby dodać adres jako alias tego członka, albo zaznacz jedną lub więcej wiadomości i wybierz **Zablokuj adres**, aby odrzucać kolejne wiadomości z tych adresów.

Po dodaniu aliasu kolejne wiadomości z tego adresu od razu rozpoczynają nowe wątki.

![Przyciski Zatwierdź i Zablokuj adres na pasku akcji dla zaznaczonej wiadomości z nierozpoznanego adresu e-mail](email_unreleased_emails.png)
