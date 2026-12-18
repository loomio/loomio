---
sections:
  introduction: 05db94a7441846a1
generated:
  introduction: c70c81d15e84d60a
title: Matrix
title_source: 76a2171c057b730f
title_generated: 76a2171c057b730f
source_revision: d5292319e5aec268f9803c3573f75f68c894a0f5
source_file: docs/help/en/user_manual/integrations/matrix/index.md
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-18'
---

<!-- translation-section: introduction -->

# Integracja z Matrix

Loomio może wysyłać powiadomienia do pokoju Matrix, gdy pojawiają się nowe dyskusje, ankiety, komentarze, głosy i konkluzje. Aby dodać integrację czatu, musisz mieć uprawnienia administratora grupy.

W odróżnieniu od pozostałych integracji czatów w Loomio integracja z Matrix nie korzysta z webhooka. Loomio łączy się przez konto użytkownika Matrix, które działa jako bot i publikuje sformatowane wiadomości w twoim pokoju.

W tym przewodniku używamy klienta Element.

---

1. Utwórz konto użytkownika Matrix dla Loomio, zaloguj się na nie w Element i zaproś je do pokoju Matrix, w którym mają pojawiać się powiadomienia. Nie wylogowuj się z tej sesji — wylogowanie unieważnia token dostępu.

2. W swojej grupie Loomio otwórz **Ustawienia**, wybierz **Integracje czatów** i dodaj integrację czatu **Matryca**.

   ![Formularz integracji czatu Matrix z polami nazwy, adresu URL serwera domowego, tokenu dostępu i identyfikatora pokoju](loomio-matrix-bot-form.png)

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
