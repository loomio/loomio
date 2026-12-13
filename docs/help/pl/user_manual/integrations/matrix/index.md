---
sections:
  introduction: 31651f229b065ec2
generated:
  introduction: ea5894f340d8f167
title: Matrix
title_source: 76a2171c057b730f
title_generated: 76a2171c057b730f
source_revision: 3a3c2bb70baa89a79af7f7fdda4e36919affbcc2
source_file: docs/help/en/user_manual/integrations/matrix/index.md
translated:
  provider: codex/gpt-6.1-sol
  'on': '2026-12-09'
---

<!-- translation-section: introduction -->

# Integracja z Matrix

Loomio może wysyłać powiadomienia do pokoju Matrix, gdy pojawiają się nowe dyskusje, ankiety, komentarze, głosy i konkluzje. Aby dodać integrację czatu, musisz mieć uprawnienia administratora grupy.

W odróżnieniu od pozostałych integracji czatów w Loomio integracja z Matrix nie korzysta z webhooka. Loomio łączy się przez konto użytkownika Matrix, które działa jako bot i publikuje sformatowane wiadomości w twoim pokoju.

W tym przewodniku używamy klienta Element.

---

1. Utwórz konto użytkownika Matrix dla Loomio, zaloguj się na nie w Element i zaproś je do pokoju Matrix, w którym mają pojawiać się powiadomienia. Nie wylogowuj się z tej sesji — wylogowanie unieważnia token dostępu.

2. W swojej grupie Loomio otwórz **Ustawienia**, wybierz **Integracje czatów** i dodaj integrację czatu **Matryca**.

   ![Menu bota Matrix w Loomio](loomio-add-matrix-bot.png)

   ![Formularz bota Matrix w Loomio](loomio-matrix-bot-form.png)

3. W Element otwórz menu konta bota i wybierz **Wszystkie ustawienia**.

   ![Menu ustawień Matrix](matrix-settings-menu.png)

4. Otwórz **Pomoc i informacje** i przewiń do sekcji **Zaawansowane**.

   ![Ustawienia Matrix](matrix-settings.png)

5. Skopiuj **Token dostępu** i wklej go do formularza Loomio.

   ![Token dostępu Matrix](matrix-access-token.png)

6. Otwórz menu **Ustawienia** pokoju i przejdź do sekcji **Zaawansowane**.

   ![Ustawienia pokoju Matrix](matrix-room-settings.png)

7. Skopiuj **Wewnętrzny identyfikator pokoju**, wklej go do formularza Loomio i zapisz integrację.

   ![Identyfikator pokoju Matrix](matrix-room-id.png)
