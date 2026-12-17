---
title: タイムポーリング
source_revision: d5292319e5aec268f9803c3573f75f68c894a0f5
source_file: docs/help/en/user_manual/polls/meeting_polls/index.md
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-18'
sections:
  introduction: 404ec4352752e9d8
  time-poll: 5f8f610e8120e655
  voting: 494d64c410952c30
  outcome: 7162d3c30d912e3e
generated:
  introduction: 3c5bead73c36b258
  time-poll: 1c7bcdfd66736314
  voting: 9b04b0707b93172b
  outcome: 4a273a387acc709a
title_source: 8e2a07d7257fbc04
title_generated: ff7640acbf589312
---

<!-- translation-section: introduction -->

# 日程調整

**日程調整**を使って、グループの他のLoomioでの活動と一緒に、会議やイベントの日時を決めます。参加者には、それぞれのタイムゾーンで日時の選択肢が表示されます。

<!-- translation-section: time-poll -->

## アンケートを設定する

日程調整のタイトルと詳細を入力します。自分のタイムゾーンで日時の選択肢を入力し、会議の所要時間を設定します。

選択肢を決める際は、全員が参加できる日時を選べるよう、異なるタイムゾーンにいる人にも配慮します。

![会議の所要時間と日時の選択肢を設定する日程調整の画面](timepoll_options.png)

<!-- translation-section: voting -->

### 投票

参加者は、各日時の選択肢について、参加できる、必要であれば参加できる、参加できない、のいずれかを選びます。投票の理由を追加して、参加の都合を説明したり、別の日時を提案したりすることもできます。どの選択肢も都合が合わない場合は、アンケートを編集して新しい日時を追加できます。

![日程調整で各日時の選択肢に対する参加可否を入力する画面](timepoll_vote.png)

投票が進むにつれて結果が更新され、各日時に誰が参加できるかが表示されます。

<!-- translation-section: outcome -->

### 結論を共有する

日程調整を締め切ったら、最適な日時を選び、結論を共有します。結論の仕組みについては、[結論を共有する](/en/user_manual/polls/intro_to_decisions#5-share-an-outcome)を参照してください。

![選択した会議の時間、会議名、位置、声明を入力する日程調整の結論フォーム](timepoll_outcome.png)

- **通知する**: 会議やイベントに招待する人を追加します。
- **会議の時間**: 最適な日時を選択します。選択肢には[プロフィールのタイムゾーン](/en/user_manual/users/user_profile#time-zone)が使われます。
- **会議名**: 会議に名前を付けます。Loomioは、既定で日程調整のタイトルを使います。
- **位置**: 会場の所在地またはオンライン会議のリンクを追加します。
- **声明**: 決定を要約し、会議に関する案内を追加します。

結論には、選択した日時、会議名、所要時間、位置、声明が記録されます。出席確認を求めるには、結論で**イベントを作成**を選択します。これにより、選択した日時と位置が入力された別の[イベントアンケート](/en/user_manual/polls/events)が開きます。都合の回答は日程調整に残り、出欠の回答はイベントに紐づきます。

![選択した日時、位置、「イベントを作成」ボタンが表示された公開済みの日程調整の結論](timepoll_calendar.png)
