---
title: メールでスレッドを開始
source_revision: d0dcdcc1f030f43de8892459818dea2526e7b19d
source_file: docs/help/en/user_manual/groups/email/index.md
translated:
  provider: codex/gemini-4-neon-low
  'on': '2027-01-03'
sections:
  introduction: 948c5e493211955f
  preventing-unauthorized-emails: 147ba98aecb5d9d5
generated:
  introduction: 0b6262edfd6d547e
  preventing-unauthorized-emails: dcf0004839e600c9
title_source: 237fd6ba6dc97991
title_generated: eae2ed1d4020389e
---

<!-- translation-section: introduction -->

# メールでスレッドを開始

Loomioの各グループにはメールアドレスがあり、そのアドレスにメールを送信または転送することで新しいスレッドを開始できます。

グループページで**設定**を開き、**メールでスレッドを開始**を選択する（または`/<your-group-handle>/settings/email`にアクセスする）と、アドレスを確認してコピーできます。

![グループページの「設定」にある「メールでスレッドを開始」の表示位置](email_email_button.png)

このアドレスにメールを送信または転送すると、Loomioはグループに新しいディスカッションのスレッドを作成します。メールの件名がスレッドのタイトル、本文がスレッドの説明となり、添付ファイルも含まれます。このアドレスにメールを送信すると、アンケートではなく常にディスカッションのスレッドが開始されます。

Loomioはメールの差出人（From）アドレスをグループメンバーと照合し、そのメンバーをスレッドの作成者に設定します。

アドレスを変更または短縮するには、グループ管理者が[グループプロフィール](/en/user_manual/groups/settings/profile#handle)でグループのハンドルを編集します。

<!-- translation-section: preventing-unauthorized-emails -->

## 許可されていないメールを防ぐ

メンバー以外によるスレッドの開始を防ぐため、Loomioでは受信メールの差出人（From）アドレスがグループメンバーのメールアドレス、またはそのグループで承認されたエイリアスと一致することを必須としています。

認識されていないアドレスからメールが送信されると、Loomioはメールを保留し、グループ管理者に通知します。グループの**設定** → **メールでスレッドを開始**ページには、**未公開メール**と**エイリアスと無視されるアドレス**が表示されます。保留中のメールを選択して**承認**を選ぶと、メールが公開され、送信者のアドレスがグループメンバーのエイリアスとして追加されます。また、1件以上のメールを選択して**ブロックアドレス**を選ぶと、それらのアドレスからの今後のメールを拒否できます。

グループでエイリアスが承認されると、以降はそのアドレスからのメールですぐにスレッドが開始されます。グループ管理者は、同じページの**エイリアスと無視されるアドレス**からいつでもエイリアスを削除したり、アドレスのブロックを解除したりできます。

![選択した認識されていないメールのアクションバーにある「承認」ボタンと「ブロックアドレス」ボタン](email_unreleased_emails.png)
