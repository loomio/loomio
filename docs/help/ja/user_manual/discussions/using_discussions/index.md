---
title: スレッドの使い方
source_revision: 5afc0e1e6af2d772c11f3fd94efc0a183d7c61af
source_file: docs/help/en/user_manual/discussions/using_discussions/index.md
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-30'
sections:
  introduction: f04bfcfd5d767c24
  thread-anatomy: 4faed23bcbb87d83
  discussion-context: 618e73dc73c11ff4
  notify-people-about-context-changes: 4742a1773412e7ab
  navigation: 6e0afb64268e0910
  notifications-and-members: 21bb3b5d392c31c2
  email-notifications-for-this-thread: a24de41ee093fc34
  invite-people: 4759f5db4b8b6c31
  seen-by: 00fa6c0e7b7ebb35
  notified: cdfc025813eb6d6b
  actions: d485dae0586c632d
  print: f6630386810b976f
  markdown: e253021cb31612fb
  thread-settings-and-display: 0bcb189d028248a4
  pin-or-unpin-a-thread: 1552f7bc52cddac9
  move-a-thread: c4cccf5d107e33c6
  lock-or-unlock-a-thread: a176946bd11047ef
  delete-a-thread: ac241ce8262e4da4
generated:
  introduction: 6cde0ae4f6ae3034
  thread-anatomy: 58af0428f225a87b
  discussion-context: 4637f13711e6e411
  notify-people-about-context-changes: 0ccc07c771ca37c4
  navigation: 601476cbb4c3caf4
  notifications-and-members: a88f9b3596e05958
  email-notifications-for-this-thread: b4dc8e6a486af1e4
  invite-people: 2d41f8db28d39218
  seen-by: 8fe681d253db7ed2
  notified: 307e1a84b8c040c3
  actions: cc8c8c56b0d9f300
  print: ded472530e395a6d
  markdown: ff651098b9b25caa
  thread-settings-and-display: dc4a330b00f56446
  pin-or-unpin-a-thread: b704748866cc93df
  move-a-thread: b6ee71622384ac01
  lock-or-unlock-a-thread: 23531c766cff3f9e
  delete-a-thread: 31404aa9c78c6b41
title_source: 99e2d1eb313f35c4
title_generated: 1a2d46d8965028c7
needs_review:
  markdown: check the interface label "**合計**" for "**Total**"; check the interface label "**賛成**" for "**Agree**"; check the interface label "**賛成**" for "**Agree**"
---

<!-- translation-section: introduction -->

# スレッドの使い方

ディスカッションでは、背景説明、コメント、アンケート、結論を1つのスレッドにまとめます。このページでは、スレッドへの参加方法と、ナビゲーション、設定、操作の使い方を説明します。

<!-- translation-section: thread-anatomy -->

## スレッドの構成

一般的なスレッドは次のように表示されます。

![タイトル、タグ、背景説明、予算表、コメント、提案、右側のサイドバーが表示されたRegatta Funding Approvalスレッド](thread_navigation.png)

スレッドの主な構成要素は次のとおりです。

- **グループ名** — スレッドが属するグループまたはサブグループに戻るリンクです。
- **アクセス設定** — スレッドを閲覧できる人を示します。グループのディスカッションは、グループのプライバシー設定に従って、グループのメンバーと、そのディスカッションに招待された人が閲覧できます。
- **カテゴリタグ** — タイトルの下に表示されるラベルで、関連するディスカッションをまとめます。
- **ディスカッションの背景説明** — スレッドの先頭にある投稿で、リアクションや編集の操作があります。
- **コメントとアンケート** — 背景説明の下に投稿される返信、アンケート、結論です。それぞれにリアクションなどの操作があります。
- **右側のサイドバー** — 節目へのショートカット（**ジャンプ**）、通知設定、**で見られる**と**通知済み**の一覧、スレッドの操作があります。

<!-- translation-section: discussion-context -->

## ディスカッションの背景説明

**背景説明**はスレッドの先頭にあり、会話や決定の目的と前提を説明します。

ディスカッションを開始するときに背景説明を書き、鉛筆アイコン（**編集**）で更新できます。会話が進むにつれて、新しい背景情報、議題、最終的な結論を背景説明に追加できます。

テキスト入力欄の下にある書式設定バーでは、テキストの書式設定、ファイルの添付、画像の挿入、動画の埋め込みができます。[テキストの書式設定とファイルの添付](/en/user_manual/discussions/formatting/)を参照してください。

<!-- translation-section: notify-people-about-context-changes -->

### 背景説明の変更を通知する

背景説明を編集するときは、**何が変わったのでしょうか？**に更新内容の要約を入力し、通知する人を選択します。

![変更内容の要約と通知先を指定してディスカッションの背景説明を編集する画面](../notifying_people/thread_editcontext.png)

スレッドには、背景説明を編集したことが記録され、通知先に選んだ人には要約が届きます。

<!-- translation-section: navigation -->

## ナビゲーション

右側のサイドバーの**ジャンプ**から、スレッド内を移動できます。

- 上部のスレッドタイトルはディスカッションの背景説明に移動し、その下に背景説明内の`H1`–`H3`の見出しが並びます。
- 節目のリンクは、固定されたコメント、アンケート、結論に直接移動します。
- **あなたにとって新しい**は、スレッドに未読のアクティビティがあるときに表示されます。
- **最新**は、読み込まれている項目よりも新しいアクティビティがあるときに表示されます。
- **コメントを追加する**と**投票を開始する**は、スレッド下部の入力欄に移動します。

`H1`–`H3`の見出しを含むコメント、アンケート、提案は、節目のリンクとして自動的に表示されます。**ジャンプ**内の項目を選択すると、その項目に直接移動します。

![見出し、節目、未読のアクティビティが表示された右側サイドバーのジャンプナビゲーション](thread_timeline_1.png)

コメント、アンケート、投票、結論を投稿すると、Loomioは本人が投稿した項目を既読にします。

<!-- translation-section: notifications-and-members -->

## 通知とメンバー

右側のサイドバーでは、スレッドのメール通知を設定できるほか、招待された人、スレッドを見た人、通知された人を確認できます。

<!-- translation-section: email-notifications-for-this-thread -->

### このスレッドのメール通知

現在の通知設定を選択すると、すべてのアクティビティについてメールを受け取る、自分が通知先に指定されたアクティビティのみ受け取る、メールを受け取らない、のいずれかを選べます。すべてのアクティビティについてメールを受け取る設定では、活発なスレッドから多くのメールが届く場合があります。

<!-- translation-section: invite-people -->

### 人を招待する

右側のサイドバーの**メンバーを招待する**を選択すると、人を招待したり、スレッドについて通知したりできます。グループ、サブグループ、親グループ、ゲスト、チャットルームについて詳しくは、[ディスカッションに人を招待する](/en/user_manual/discussions/inviting_people)を参照してください。

<!-- translation-section: seen-by -->

### 閲覧した人

**で見られる**には、スレッドを開いた人と、その日時が表示されます。重要な情報を関係者が見たかどうかを確認できます。

![スレッドを閲覧したクラブメンバーを一覧表示する閲覧状況ウィンドウ](../notifying_people/thread_seenby.png)

<!-- translation-section: notified -->

### 通知済み

**通知済み**を選択すると、招待、メンション、返信を含むスレッドの通知履歴が開きます。通知された人が表示され、既読情報が確認できる場合は、各通知が読まれたかどうかも表示されます。

![ディスカッションの通知履歴](../notifying_people/thread_notified.png)

<!-- translation-section: thread-settings-and-display -->

<a id="thread-settings-and-display"></a>

## スレッド設定

グループ管理者、モデレーター、スレッド管理者は、**スレッド設定**を選択して返信の配置を変更したり、ディスカッションのその他の設定を行ったりできます。

![レイアウト、アンケートの制限、添付権限、コメントの文字数制限を含むスレッド設定](thread_layout_options.png)

### レイアウト

**年代順**を選択すると項目が投稿順に表示され、**入れ子構造**を選択すると返信が返信先の項目の下にまとめて表示されます。この変更は、スレッドを利用する全員のレイアウトに適用されます。

<a id="allow-multiple-polls-at-the-same-time"></a>

### 同時に実施できるアンケートは1つのみ

チェックを入れると、現在のアンケートが締め切られるまで、誰も別のアンケートを開始できなくなります。新しいスレッドでは、既定でチェックが外れています。ディスカッションのテンプレートから開始したスレッドには、そのテンプレートの設定が適用されます。

### 管理者のみ添付可能

この設定を有効にすると、アンケートへの回答やメールでの返信を含め、スレッド全体で新しいファイルや本文中の画像を追加できるのは、グループ管理者、モデレーター、スレッド管理者のみになります。既存の添付ファイルは引き続き利用でき、参加者は自分の文章の編集や添付ファイルの削除を引き続き行えます。

ディスカッションやアンケートのテンプレートで、新しいスレッドに適用するこの設定を指定できます。[ディスカッションのテンプレート](/en/user_manual/discussions/templates)と[アンケートのテンプレート](/en/user_manual/polls/poll_templates)を参照してください。

### コメントの文字数制限

返信を簡潔にするために、コメントごとの最大文字数を設定できます。制限しない場合は空欄にします。この制限は、グループ管理者、モデレーター、スレッド管理者を含む全員に適用されます。

<!-- translation-section: actions -->

## 操作

右側のサイドバーには、スレッド全体に対する操作が一覧表示されます。また、どの**スレッド**一覧からでも、一覧の上にある**操作**を選択する（またはスレッドの作成者のアバターやアンケートアイコンを選択する）とチェックボックスと一括操作ツールバーが表示され、1つ以上のスレッドをまとめて操作できます。ページ上のすべてのスレッドを選択すると、現在のフィルターに一致するすべてのスレッドに選択範囲を広げることができ、ほとんどの操作では確認メッセージに**元に戻す**ボタンが表示されます。

表示される操作は役割と権限によって異なります。グループ管理者、モデレーター、スレッド管理者はスレッドを管理でき、メンバーが編集やタグ付けを行える範囲はグループの設定によって決まります。[グループの役割](/en/user_manual/groups/roles)と[グループの権限](/en/user_manual/groups/settings/permissions)を参照してください。

<!-- translation-section: print -->

### 印刷

**印刷する**を選択すると、スレッドを印刷に適した表示で開きます。ブラウザーの印刷ダイアログを使うと、PDFとして保存できます。

<!-- translation-section: markdown -->

### Markdown

**Markdown**を選択すると、スレッドを構造化されたMarkdownとしてエクスポートできます。**マークダウンをコピー**を選択するとクリップボードにコピーでき、**Markdownをダウンロード**を選択すると、議事録、記録の保存、文書、AIツールなどに使う`.md`ファイルとして保存できます。

エクスポートした文書の冒頭には、スレッドのキー、URL、グループ、日時、タグを含むYAMLフロントマターがあります。その後に、ディスカッションの背景説明とすべてのコメント、アンケート、投票、結論が、スレッドの順序と入れ子構造に沿って含まれます。各アンケートは一つのセクションになり、コメント、投票、結論は、投稿者、投稿日時、項目番号、リアクションを示す引用形式で表示されます。

Loomioは、スレッドの公開範囲のルールを適用します。非表示の結果や投票の理由は含まれず、匿名アンケートでは投票者を特定できる情報は表示されません。投票するまで結果が非表示になる受付中のアンケートがある場合は、先に投票してください。投票するまで、**Markdown**と**印刷する**は利用できません。

例えば、コメント、リアクション、提案、2件の投票、返信、結論を含むディスカッションからは、次のMarkdownが生成されます。

```markdown
---
key: "ah2026rc"
url: "https://www.loomio.com/d/ah2026rc/regatta-funding-approval-2026-regional-coastal-championships"
group: "All Hands Sailing Club"
created: "2026-04-12T08:00:00Z"
last_activity: "2026-04-12T10:15:00Z"
tags: ["Regatta & Funding"]
---

# Discussion: Regatta Funding Approval: 2026 Regional Coastal Championships ($5,000) · Mateo Silva · 2026-04-12 08:00

Fourteen club dinghies and four keelboat crews (46 sailors total) have qualified for the **2026 Regional Coastal Championships**.

| Item | Cost |
| --- | --- |
| Regatta entry fees (14 dinghies + 4 keelboats) | $1,900 |
| Multi-boat trailer haulage & slipway crane fees | $1,450 |
| Coach & rescue RIB fuel + race marks | $450 |
| Youth & hardship sailor travel grants (8 × $150) | $1,200 |
| **Total** | **$5,000** |
| *Less confirmed Harbourfront Chandlery sponsorship* | *-$2,200* |
| **Net request from Club Regatta Reserve** | **$2,800** |

> **Ryan Tane** · 2026-04-12 09:15 · #1 · 👏 Jo Callaghan, Mateo Silva
>
> Treasurer check complete: the $2,200 Harbourfront Chandlery sponsorship is already in our account, so drawing $2,800 leaves **$8,600** in the Regatta Reserve — safely above our $8,000 emergency rescue-boat & moorings floor.

## Proposal: Motion: Approve $2,800 from Club Regatta Reserve for Regional Championships · Mateo Silva · 2026-04-12 09:30 · #2

- **Status:** Closed 2026-04-17T09:30:00Z
- **Options:** Agree; Abstain; Disagree

Approve $5,000 total regatta budget ($2,200 confirmed Harbourfront Chandlery sponsorship + $2,800 from Club Regatta Reserve), including 8 × $150 youth/hardship travel grants.

### Current results

| Option | Votes | % of votes cast | % of eligible voters | Voters |
| --- | --- | --- | --- | --- |
| Agree | 8 | 100% | 80% | Mateo Silva, Ryan Tane, Jo Callaghan, Mei-Ling Zhou, Priya Nair, Sam Patel, Tessa Korhonen, Hannah Brooks |
| Abstain | 0 | 0% | 0% | No voters |
| Disagree | 0 | 0% | 0% | No voters |

> **Ryan Tane** voted **Agree** · 2026-04-12 09:40 · #3
>
> Leaves $8,600 in reserve — above our $8,000 floor.

> **Priya Nair** voted **Agree** · 2026-04-12 10:05 · #4
>
> Thank you for including the 8 travel grants!

> **Jo Callaghan** shared an outcome · 2026-04-17 09:35 · #5
>
> Approved $2,800 from the Club Regatta Reserve alongside the $2,200 Harbourfront Chandlery sponsorship. Ryan will release early-bird entry fees and the 8 youth travel grants by Friday.
```

見出しとラベルには、選択した言語が使われます。参加者が書いた内容は、元の言語のままです。

<!-- translation-section: pin-or-unpin-a-thread -->

### スレッドのピン留めと解除

ピン留めされたスレッドは、グループページの上部に表示されます。グループでは、新しいメンバーを迎えるディスカッション、ニュース、お知らせなどをよくピン留めします。

グループの**スレッド**一覧から1つ以上のスレッドを選択して**ピン留め**を選ぶか、スレッドを開いて**スレッドを固定**を選択します。ピン留めされたスレッドは、ピン留めした日時の順に並びます。順序を変更するには、ピン留めを外してから再度ピン留めします。

**ピン留めを外す**を選択すると、スレッドは通常のアクティビティに基づく表示順に戻ります。

<!-- translation-section: move-a-thread -->

### スレッドの移動

スレッドのサイドバーから**スレッドを移動**を選択するか、**スレッド**一覧で1つ以上のスレッドを選択して**移動**を選ぶと、スレッドを別のグループやサブグループに移動したり、ダイレクトスレッドに変更したりできます。移動されたスレッドは、移動先のグループのメンバーと、そのスレッドに招待された人が閲覧できるようになります。

移動する前に、Loomioはアクセスできなくなる人数を表示します。通知を送信せずに、その人たちをゲストとして残すことができます。

- **別のグループやサブグループへの移動：** ゲストとして残すには、移動先のグループでゲストを招待する権限が必要です。既存のゲストは引き続きアクセスできます。
- **ダイレクトスレッドへの変更：** 参加したことがある人は、自動的に引き続きアクセスできます。ゲストとして残す設定を選択すると、その他の現在のメンバーとゲストも引き続きアクセスできます。変更を行った人とスレッドの作成者がスレッド管理者になります。

![移動先の一覧にAll Hands Sailing Clubとそのサブグループが表示されたスレッド移動ダイアログ](../discussion_management/move_thread_select.png)

>[!Tip]
>ダイレクトスレッドのディスカッション、または非公開のサブグループで下書きを作成し、準備ができたらグループに移動します。

スレッド全体ではなく、特定の項目を移動する方法については、[スレッド間での項目の移動](/en/user_manual/discussions/moving_items/)を参照してください。

<!-- translation-section: lock-or-unlock-a-thread -->

### スレッドのロックと解除

スレッドをロックすると、そのままの状態で保存できます。ロックされたスレッドでは、誰も投稿、編集、招待を行えません。スレッドをロックできるのは、実施中のアンケートがすべて締め切られた後です。

**行動**の下にある**スレッドをロック**を選択するか、**スレッド**一覧で1つ以上のスレッドを選択して**ロック**を選びます。ロックされたスレッドは、進行中のディスカッションの一覧から除外され、**ロック済み**のタグが付きます。

ロックされたスレッドを探すには、グループページでディスカッションのフィルターを開き、**ロック済み**を選択します。スレッドを開いて**スレッドのロックを解除**を選択するか、一覧でロックされたスレッドを選択して**ロック解除**を選ぶと、再びコメントや変更ができるようになります。

<!-- translation-section: delete-a-thread -->

### スレッドの削除

スレッドを削除するとグループから削除されます。後で参照できるように保存しておきたい場合は、削除ではなくスレッドをロックしてください。

スレッドのサイドバーで**スレッドの削除**を選択して確定するか、**スレッド**一覧で1つ以上のスレッドを選択して**削除**を選びます。スレッド一覧から削除した場合は、確認バナーの**元に戻す**を選択して、削除したスレッドを復元できます。
