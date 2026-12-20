---
title: メールアドレス
source_revision: 4b9b6ff229566ea03eb7e82e56e253145d4aeb91
source_file: docs/help/en/user_manual/groups/email/index.md
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-20'
sections:
  introduction: e70a3cdc7f72aa5c
  preventing-unauthorized-emails: e58e75c9c03f2c86
generated:
  introduction: cc28d9fb01236269
  preventing-unauthorized-emails: 8682fc8d4c90082d
title_source: f2488fd4ef4adbc6
title_generated: dd4433300c45394f
---

<!-- translation-section: introduction -->

# グループのメールアドレス

Loomioの各グループには専用のメールアドレスがあります。このアドレスにメールを送信または転送すると、グループに新しいスレッドを作成できます。

グループのメールアドレスは、グループページの**設定**で確認できます。

![グループページの設定にあるメールアドレスの表示位置](email_email_button.png)

このアドレスにメールを送信すると、Loomioが新しいスレッドを作成します。メールの件名がスレッドのタイトルになり、本文がスレッドの説明になります。添付ファイルもスレッドに追加されます。

Loomioはメールの差出人（From）アドレスをもとに送信者をグループのメンバーと照合し、そのメンバーをスレッドの作成者に設定します。

<!-- translation-section: preventing-unauthorized-emails -->

## 許可されていないメールを防ぐ

メンバー以外によるスレッドの作成を防ぐため、Loomioでは受信メールの差出人（From）アドレスがグループのメンバーのメールアドレスと一致することを必須としています。

メンバーが認識されていないアドレスからメールを送信すると、Loomioはメールを保留し、グループ管理者に通知します。グループの**受信メール**ページで、保留中のメールをクリックして選択し、**承認**を選ぶとそのアドレスが該当メンバーのエイリアスとして追加されます。また、1件以上のメールを選択して**ブロックアドレス**を選ぶと、それらのアドレスからの今後のメールを拒否できます。

エイリアスを追加すると、以降はそのアドレスからのメールですぐにスレッドが作成されます。

![選択した認識されていないメールのアクションバーにある「承認」ボタンと「ブロックアドレス」ボタン](email_unreleased_emails.png)
