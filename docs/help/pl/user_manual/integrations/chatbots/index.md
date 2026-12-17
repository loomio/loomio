---
sections:
  introduction: 46c095b75ad63f90
  what-it-looks-like-in-chat: 78614682ad80d1ef
  generate-a-webhook-url: ededdedfffbe6bcb
  set-up-a-chat-integration: 5ebbcc602e331061
  invite-to-poll: 611f636522ff3123
  automatic-notifications: f7f9d1423c621f05
generated:
  introduction: a2eba0f51f5a89b5
  what-it-looks-like-in-chat: 47a6598b7d5eb635
  generate-a-webhook-url: 18b983a18c32751c
  set-up-a-chat-integration: '0668716dfb1022ae'
  invite-to-poll: 4241958c73ccaf05
  automatic-notifications: a83f9b358fda3c60
title: Integracje czatów
title_source: 0eca19d30c6d7d3c
title_generated: b2914f0835705a8c
source_revision: d5292319e5aec268f9803c3573f75f68c894a0f5
source_file: docs/help/en/user_manual/integrations/chatbots/index.md
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-18'
---

<!-- translation-section: introduction -->

# Integracje czatów

Loomio może wysyłać powiadomienia do twojego pokoju czatu.

Czat i Loomio dobrze się uzupełniają. Korzystaj z czatu do szybkich rozmów i przekazywania bieżących informacji. Przenoś ważne tematy do Loomio, gdy uczestnicy potrzebują czasu na udział, gdy trzeba podjąć decyzję lub gdy grupa potrzebuje trwałego zapisu.

Loomio obsługuje Slack, Discord, Microsoft Teams, Matrix i Mattermost.

Możesz ręcznie wysyłać powiadomienia do pokoju czatu, gdy zapraszasz osoby do wątku lub ankiety. Możesz też skonfigurować automatyczne powiadomienia o określonych zdarzeniach, na przykład gdy ktoś rozpocznie dyskusję.

<!-- translation-section: what-it-looks-like-in-chat -->

## Jak to wygląda na czacie

![Przykład powiadomienia z Loomio opublikowanego na kanale Slack](chatbot_in_slack.png)

<!-- translation-section: generate-a-webhook-url -->

## Połącz swoją usługę czatu

Postępuj zgodnie z instrukcją dla swojej usługi czatu, aby uzyskać adres URL webhooka (lub, w przypadku Matrix, token dostępu bota i identyfikator pokoju):

- [Slack](../slack/)
- [Microsoft Teams](../microsoft_teams/)
- [Discord](../discord/)
- [Matrix](../matrix/)
- [Mattermost](../mattermost/)

Możesz też połączyć inne usługi, które przyjmują przychodzące webhooki z formatowaniem HTML lub Markdown, takie jak Zapier lub Rocket.Chat. Wybierz w Loomio integrację czatu **Najważniejsze** i wpisz własny adres URL webhooka.

<!-- translation-section: set-up-a-chat-integration -->

## Skonfiguruj integrację czatu

Aby dodawać lub edytować integracje czatów, musisz mieć uprawnienia administratora grupy.

1. Po skonfigurowaniu usługi czatu (patrz wyżej) otwórz **Ustawienia** na stronie swojej grupy w Loomio i wybierz **Integracje czatów**.
2. Dodaj nową integrację czatu dla swojej usługi, wpisz nazwę (na przykład „Czat All Hands Sailing Club”) i wklej adres URL webhooka.

   ![Formularz integracji czatu pokazujący nazwę, adres URL webhooka oraz pola wyboru automatycznych powiadomień](loomio-chatbot-form.png)

3. Zaznacz zdarzenia, o których chcesz automatycznie wysyłać powiadomienia, lub pozostaw je niezaznaczone, jeśli chcesz wysyłać powiadomienia tylko ręcznie. Następnie zapisz. Możesz zmienić te ustawienia w dowolnym momencie.

<!-- translation-section: invite-to-poll -->

### Wyślij powiadomienie ręcznie

Aby powiadomić osoby w pokoju czatu o ankiecie lub dyskusji, otwórz ją i wybierz **Zaproś** (lub inną czynność wysyłającą powiadomienie, taką jak **Udostępnij konkluzję**, **Przypominamy o głosowaniu** lub **Ankieta edytowana**). Wybierz swoją integrację czatu z listy odbiorców i wyślij powiadomienie.

![Okno zarządzania głosującymi z wybraną integracją czatu jako odbiorcą i gotową do wysłania treścią powiadomienia](invite_to_vote_2.png)

<!-- translation-section: automatic-notifications -->

### Automatyczne powiadomienia

Aby wysyłać powiadomienie za każdym razem, gdy wystąpi określone zdarzenie, edytuj integrację czatu i zaznacz to zdarzenie.
