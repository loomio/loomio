---
title: チャット連携
source_revision: d5292319e5aec268f9803c3573f75f68c894a0f5
source_file: docs/help/en/user_manual/integrations/chatbots/index.md
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-18'
sections:
  introduction: 46c095b75ad63f90
  what-it-looks-like-in-chat: 78614682ad80d1ef
  generate-a-webhook-url: ededdedfffbe6bcb
  set-up-a-chat-integration: 5ebbcc602e331061
  invite-to-poll: 611f636522ff3123
  automatic-notifications: f7f9d1423c621f05
generated:
  introduction: 6c617201d66f192b
  what-it-looks-like-in-chat: 5c4f4b06d32ecfdc
  generate-a-webhook-url: ec36889a83521485
  set-up-a-chat-integration: 32e8b3171b951c00
  invite-to-poll: 7a191fda84dde069
  automatic-notifications: 227a13a1e6d7ae9b
title_source: 0eca19d30c6d7d3c
title_generated: 603b48500dacd1b4
---

<!-- translation-section: introduction -->

# チャット連携

Loomioからチャットルームに通知を送信できます。

チャットツールとLoomioは組み合わせて使えます。短いやり取りやタイムリーな情報共有にはチャットを使います。参加するための時間が必要な場合、決定を行う必要がある場合、グループで記録を長く残す必要がある場合は、重要な話題をLoomioに移します。

LoomioはSlack、Discord、Microsoft Teams、Matrix、Mattermostに対応しています。

スレッドやアンケートに参加者を招待する際に、チャットルームへ手動で通知を送信できます。また、ディスカッションの開始など、特定のイベントが発生したときに通知を自動送信するように設定することもできます。

<!-- translation-section: what-it-looks-like-in-chat -->

## チャットでの表示例

![Slackチャンネル内に投稿されたLoomio通知の例](chatbot_in_slack.png)

<!-- translation-section: generate-a-webhook-url -->

## チャットサービスを接続する

利用するチャットサービスのガイドに従い、Webhook URL（Matrixの場合はボットのアクセストークンとルームID）を取得します。

- [Slack](../slack/)
- [Microsoft Teams](../microsoft_teams/)
- [Discord](../discord/)
- [Matrix](../matrix/)
- [Mattermost](../mattermost/)

ZapierやRocket.Chatなど、HTMLまたはMarkdown形式の受信Webhookに対応するほかのサービスも接続できます。Loomioで**最重要**のチャット連携を選択し、独自のWebhook URLを入力します。

<!-- translation-section: set-up-a-chat-integration -->

## チャット連携を設定する

チャット連携を追加または編集するには、グループ管理者である必要があります。

1. チャットサービスを設定した後（上記参照）、Loomioのグループページで**設定**を開き、**チャット連携**を選択します。
2. 利用するサービスのチャット連携を新しく追加し、名前（「All Hands Sailing Club chat」など）を入力して、Webhook URLを貼り付けます。

   ![名前、Webhook URL、および自動通知のチェックボックスが表示されたチャット連携フォーム](loomio-chatbot-form.png)

3. 自動通知を送信したいイベントを選択して保存します。手動でのみ通知を送信する場合は、イベントを選択せずに保存します。この設定はいつでも変更できます。

<!-- translation-section: invite-to-poll -->

### 手動で通知を送信する

アンケートやディスカッションについてチャットルームに通知するには、該当する項目を開き、**招待する**（または**結論を共有する**、**投票をリマインドする**、**アンケートの編集**などの通知操作）を選択します。送信先の一覧からチャット連携を選択し、通知を送信します。

![チャット連携が送信先に選択され、通知メッセージの送信準備が整った「投票者を管理」モーダル](invite_to_vote_2.png)

<!-- translation-section: automatic-notifications -->

### 自動通知

特定のイベントが発生するたびに通知を送信するには、チャット連携を編集し、そのイベントを選択します。
