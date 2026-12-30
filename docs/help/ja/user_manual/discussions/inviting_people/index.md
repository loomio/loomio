---
sections:
  introduction: d7b020cbed90ea35
  open-invite-people: 14c56fa23c82d320
  choose-an-audience: 2566d18a119bc261
  check-your-recipients: d0c0086f072a82c9
  invite-by-name-or-email: 2d5b006d863d7491
  guest-access: 542a733af0be1ca3
  send-invitations-and-notifications: 9a2b42b6479c7241
  manage-thread-members: 30d7c1bf9ac4ab84
generated:
  introduction: c191191d674f8982
  open-invite-people: c6d9c6718c117e86
  choose-an-audience: a77d30089625ea9f
  check-your-recipients: 2137b31cfe9b6b52
  invite-by-name-or-email: d4e59ce8857c92eb
  guest-access: f351d9e11f82f474
  send-invitations-and-notifications: edd20a6f9c771d47
  manage-thread-members: c7294364e5d1be64
title: メンバーの招待
title_source: b926eb8921d85971
title_generated: de2ef3d27ecab0cd
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-30'
source_revision: e644eea096d1edab6d0ad75029c649f2f098772c
source_file: docs/help/en/user_manual/discussions/inviting_people/index.md
---

<!-- translation-section: introduction -->

# ディスカッションにメンバーを招待する

ディスカッションを知らせたり、特定のスレッドへのアクセスをゲストに許可したりするには、招待を送ります。グループ、サブグループ、親グループ、個人を招待できるほか、連携しているチャットルームに招待を投稿できます。

<!-- translation-section: open-invite-people -->

## メンバーを招待する画面を開く

スレッドの右側のサイドバーで**メンバーを招待する**を選択すると、**スレッドメンバーを管理する**画面が開きます。

<!-- translation-section: choose-an-audience -->

## 招待先を選択する

空の**人を探したり招待したりする**欄を選択すると、利用できるグループやチャンネルが表示されます。

- ディスカッションが属するグループ
- [代理投票者](/en/user_manual/groups/delegated_voters)が設定されている場合は、グループの**代理投票者**
- SlackやMicrosoft Teamsなど、連携しているチャットルーム
- サブグループと親グループ

![グループ、その代理投票者、連携しているチャットルーム、サブグループが候補として表示された「スレッドメンバーを管理する」画面](thread_invite.png)

### グループを招待する

グループ名を選択すると、そのメンバーにディスカッションを通知できます。メンバーはグループに所属しているため、すでにアクセスできます。

### サブグループや親グループを招待する

別のグループを選択すると、そのメンバーをこのディスカッションに招待できます。ディスカッションが属するグループのメンバーではない人は、ゲストとして参加します。グループに参加したり、そのグループのほかの非公開ディスカッションを閲覧したりすることなく、このスレッドを閲覧して参加できます。

例えば、サブグループの**Committee**は、親グループの**All Hands Sailing Club**を招待して、冬季の安全手順を確認してもらうことができます。委員会に所属していないクラブのメンバーは、そのスレッドに限りゲストとして参加します。

![Committeeのディスカッションへの招待先として親グループのAll Hands Sailing Clubを選択し、送信先の人数と招待メッセージが表示された画面](thread_invite_parent_group.png)

### 代理投票者を招待する

グループの**代理投票者**を選択すると、その代理投票者だけを招待できます。決定を担当する人たちに、事前に話し合ってもらいたい場合に役立ちます。

### チャットルームに投稿する

連携しているチャットルームを選択すると、チャットボットを通じて招待を投稿できます。チャットルームに投稿しても、そのメンバーが非公開ディスカッションにアクセスできるようにはなりません。アクセスが必要な人は、ゲストとして招待します。[チャット連携](/en/user_manual/integrations/chatbots)を参照してください。

<!-- translation-section: check-your-recipients -->

## 招待先に含まれる人を確認する

グループやチャンネルを選択したら、入力欄の下にある送信先の人数を確認します。グループ名を選択して個人の一覧を展開し、今回の招待から除外したい人の横にある**×**を選択します。この操作でグループから削除されたり、すでに持っているアクセス権が失われたりすることはありません。

![親グループの招待先をクラブの個人メンバーに展開し、それぞれの名前の横に削除ボタンがある画面](thread_invite_expand.png)

<!-- translation-section: invite-by-name-or-email -->

## 名前やメールアドレスで招待する

名前を入力して一覧から選択するか、メールアドレスを入力して新しい人を招待します。1回の招待に複数の人を含めることができます。

![「スレッドメンバーを管理する」画面でメールアドレスによって選択されたゲスト](invite_guest.png)

<!-- translation-section: guest-access -->

## ゲストができること

ゲストは過去のコメントを含むスレッドを閲覧し、コメントや返信を投稿できます。スレッドに招待しても、その人がグループのメンバーになったり、グループのほかの非公開ディスカッションにアクセスできるようになったりすることはありません。

新しいスレッドメンバーに投票権を付与する設定になっている実施中のアンケートでは、ゲストに自動的に投票権が付与されます。その他のアンケートでは、[投票者の管理](/en/user_manual/polls/manage_voters)から個別に追加します。

グループのプランがゲストアクセスに対応している場合、グループ管理者とモデレーターはゲストを招待できます。[メンバーがゲストを招待できる](/en/user_manual/groups/settings/permissions#members-can-invite-guests)が有効になっている場合は、グループのメンバーもゲストを招待できます。

<!-- translation-section: send-invitations-and-notifications -->

## 招待と通知を送信する

必要に応じて招待の理由を説明するメッセージを追加し、**招待または通知する**を選択します。新しく招待される人には招待が届き、すでにアクセスできる人にはメッセージ付きの通知が届きます。

送信先の人にはLoomio内で通知が届きます。メールやプッシュ通知の配信は、それぞれの[通知設定](/en/user_manual/users/email_settings)によって異なります。招待しても、その後のすべてのコメントについてメールが届く設定にはなりません。スレッドの通知設定は各自で選択できます。

スレッドのサイドバーにある**通知済み**を開くと、通知を受けた人を確認できます。情報が取得できる場合は、各通知が読まれたか、開かれたかも確認できます。**で見られる**には、スレッドを開いた人が表示されます。[通知とメンバー](/en/user_manual/discussions/using_discussions#notifications-and-members)を参照してください。

<!-- translation-section: manage-thread-members -->

## スレッドメンバーを検索または削除する

**人を探したり招待したりする**欄で、現在のスレッドメンバーの一覧を絞り込みます。入力欄を空にすると一覧全体が再び表示されます。人数が多い場合は、ページ切り替えボタンで一覧を確認できます。送信先を選択すると、送信するか選択を解除するまで、メンバー一覧の代わりに招待メッセージの入力欄が表示されます。

グループ管理者、モデレーター、およびスレッド管理者は、ゲストの名前の横にある3点メニュー（**⋯**）を開き、**ディスカッションから削除**を選択して、そのゲストを削除できます。グループのメンバーは、グループに所属しているため引き続きアクセスできます。
