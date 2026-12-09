---
sections:
  introduction: 46c095b75ad63f90
  what-it-looks-like-in-chat: f317dcdbffe349dc
  generate-a-webhook-url: ededdedfffbe6bcb
  set-up-a-chat-integration: 5a727120f9967d49
  invite-to-poll: ffa06cde4354b243
  automatic-notifications: 21e1f83202af63e1
generated:
  introduction: a2eba0f51f5a89b5
  what-it-looks-like-in-chat: b5fb695dae231260
  generate-a-webhook-url: 18b983a18c32751c
  set-up-a-chat-integration: cb09489cf4d5831e
  invite-to-poll: d2d4f44fa96c5dfa
  automatic-notifications: 7c4f479a05f6c06b
title: Integracje czatów
title_source: 0eca19d30c6d7d3c
title_generated: b2914f0835705a8c
source_revision: 3a3c2bb70baa89a79af7f7fdda4e36919affbcc2
source_file: docs/help/en/user_manual/integrations/chatbots/index.md
translated:
  provider: codex/gpt-6.1-sol
  'on': '2026-12-09'
---

<!-- translation-section: introduction -->

# Integracje czatów

Loomio może wysyłać powiadomienia do twojego pokoju czatu.

Czat i Loomio dobrze się uzupełniają. Korzystaj z czatu do szybkich rozmów i przekazywania bieżących informacji. Przenoś ważne tematy do Loomio, gdy uczestnicy potrzebują czasu na udział, gdy trzeba podjąć decyzję lub gdy grupa potrzebuje trwałego zapisu.

Loomio obsługuje Slack, Discord, Microsoft Teams, Matrix i Mattermost.

Możesz ręcznie wysyłać powiadomienia do pokoju czatu, gdy zapraszasz osoby do wątku lub ankiety. Możesz też skonfigurować automatyczne powiadomienia o określonych zdarzeniach, na przykład gdy ktoś rozpocznie dyskusję.

<!-- translation-section: what-it-looks-like-in-chat -->

## Jak to wygląda na czacie

![](chatbot_in_slack.png)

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

   ![](loomio-group-settings.png)

   ![](loomio-settings-chatbots.png)

2. Dodaj nową integrację czatu dla swojej usługi, wpisz nazwę (na przykład „Discord #general”) i wklej adres URL webhooka.

   ![](loomio-chatbot-form.png)

3. Zaznacz zdarzenia, o których chcesz automatycznie wysyłać powiadomienia, lub pozostaw je niezaznaczone, jeśli chcesz wysyłać powiadomienia tylko ręcznie. Następnie zapisz. Możesz zmienić te ustawienia w dowolnym momencie.

<!-- translation-section: invite-to-poll -->

### Wyślij powiadomienie ręcznie

Aby powiadomić osoby w pokoju czatu o ankiecie lub dyskusji, otwórz ją i wybierz **Zaproś** (lub inną czynność wysyłającą powiadomienie, taką jak **Udostępnij konkluzję**, **Przypominamy o głosowaniu** lub **Ankieta edytowana**). Wybierz swoją integrację czatu z listy odbiorców i wyślij powiadomienie.

![](invite_button_on_proposal.png)

![](invite_to_vote_1.png)

![](invite_to_vote_2.png)

![](chatbot_in_slack.png)

<!-- translation-section: automatic-notifications -->

### Automatyczne powiadomienia

Aby wysyłać powiadomienie za każdym razem, gdy wystąpi określone zdarzenie, edytuj integrację czatu i zaznacz to zdarzenie.

![](chatbot_enable_automatic_notifications.png)
