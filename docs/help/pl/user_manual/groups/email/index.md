---
sections:
  introduction: 948c5e493211955f
  preventing-unauthorized-emails: 147ba98aecb5d9d5
generated:
  introduction: 9a08c8a57022ed7e
  preventing-unauthorized-emails: 2f1bd03a408db472
title: Rozpoczynaj wątki przez e-mail
title_source: 237fd6ba6dc97991
title_generated: 6e3ec471709e2b49
source_revision: d0dcdcc1f030f43de8892459818dea2526e7b19d
source_file: docs/help/en/user_manual/groups/email/index.md
translated:
  provider: codex/gemini-4-neon-low
  'on': '2027-01-03'
---

<!-- translation-section: introduction -->

# Rozpoczynaj wątki przez e-mail

Każda grupa w Loomio ma adres e-mail, na który możesz wysłać lub przekazać wiadomość, aby rozpocząć nowy wątek.

Otwórz **Ustawienia** na stronie grupy i wybierz **Rozpoczynaj wątki przez e-mail** (lub przejdź pod adres `/<your-group-handle>/settings/email`), aby wyświetlić i skopiować ten adres.

![Lokalizacja opcji Rozpoczynaj wątki przez e-mail w sekcji Ustawienia na stronie grupy](email_email_button.png)

Gdy wyślesz lub przekażesz wiadomość e-mail na ten adres, Loomio utworzy nowy wątek dyskusji w grupie. Temat wiadomości stanie się tytułem wątku, treść wiadomości stanie się opisem wątku, a załączone pliki zostaną dołączone. Wysłanie wiadomości na ten adres zawsze rozpoczyna wątek dyskusji, a nie ankietę.

Loomio dopasowuje adres z pola „Od” wiadomości do członka grupy i ustawia tę osobę jako autora wątku.

Aby zmienić lub skrócić ten adres, administrator grupy może edytować identyfikator grupy w sekcji [Profil grupy](/en/user_manual/groups/settings/profile#handle).

<!-- translation-section: preventing-unauthorized-emails -->

## Zapobieganie nieautoryzowanym wiadomościom e-mail

Aby zapobiec rozpoczynaniu wątków przez osoby spoza grupy, Loomio wymaga, by adres z pola „Od” przychodzącej wiadomości był zgodny z adresem e-mail członka grupy lub zatwierdzonym aliasem dla tej grupy.

Jeśli ktoś wyśle wiadomość z nierozpoznanego adresu, Loomio wstrzyma ją i powiadomi administratorów grupy. Na stronie grupy **Ustawienia** → **Rozpoczynaj wątki przez e-mail** administratorzy grupy widzą sekcje **Niepublikowane e-maile** oraz **Aliasy i ignorowane adresy**. Zaznacz wstrzymaną wiadomość i wybierz **Zatwierdź**, aby ją opublikować i dodać adres nadawcy jako alias dla członka grupy, albo zaznacz jedną lub więcej wiadomości i wybierz **Zablokuj adres**, aby odrzucać przyszłe wiadomości z tych adresów.

Po zatwierdzeniu aliasu dla grupy przyszłe wiadomości z tego adresu od razu rozpoczynają wątki. Administratorzy grupy mogą w dowolnym momencie usunąć alias lub odblokować adres w sekcji **Aliasy i ignorowane adresy** na tej samej stronie.

![Przyciski Zatwierdź i Zablokuj adres na pasku akcji dla zaznaczonej wiadomości z nierozpoznanego adresu e-mail](email_unreleased_emails.png)
