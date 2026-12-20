---
title: 定足数
source_revision: 1a05b2922c155f10c3a3c2750afd7a24649fbb1a
source_file: docs/help/en/user_manual/polls/quorum/index.md
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-21'
sections:
  introduction: 0dc1d52da1b95d96
  example-scenario: a9523607967e6165
generated:
  introduction: a1a995a7b3596535
  example-scenario: b9a6617ec6daddd4
title_source: 18ed8b6c5ab90343
title_generated: cc555d51b9c1ff66
---

<!-- translation-section: introduction -->

# 定足数

定足数とは、アンケートが可決されるために参加する必要がある、投票資格を持つ人の最低割合です。意思決定の手続きで一定の参加率が求められる場合に使用します。

[加重投票](/en/user_manual/polls/weighted_voting)では、定足数の計算に票の重みを使用します。例えば、Mateoの票の重みが`2`、Ryanの票の重みが`1`、Joの票の重みが`1`の場合、Mateoだけが投票すると、投票資格を持つ人の票の重みの合計の半分が参加したことになります。Ryanも投票すると、参加率は75％となり、60％の定足数を満たします。

アンケートを作成する際に、**定足数**で**以上**または**を超える**を選択して、必要な割合を入力します。ちょうどその割合に達すれば定足数を満たす場合（例：60％以上）は**以上**を、その割合を厳密に上回る必要がある場合（例：厳密な過半数として50％超）は**を超える**を使用します。定足数が不要な場合は、割合を空白のままにします。

![参加率の定足数を60％に設定した定足数の設定](./quorum-section.png)

[アンケートテンプレート](/en/user_manual/polls/poll_templates/)にも定足数を設定できます。そのテンプレートから作成するアンケートには、設定した定足数が初期設定として適用されます。

定足数に達しないままアンケートが締め切られると、Loomioは定足数を満たさなかったことを表示します。アンケートが自動的に延長または取り消されることはありません。スレッド管理者は、許可されている場合はアンケートを再開するか、今後の対応を説明する結論を共有できます。

<!-- translation-section: example-scenario -->

## 利用例

All Hands Sailing Clubでは、Regional Coastal Championshipsに向けてClub Regatta Reserveから2,800ドルを支出することについて投票しています。

Mateoは**投票を開始する**を選択し、提案テンプレートを選んで、タイトル、詳細、選択肢を入力します。**定足数**で**以上**を選んで**60**と入力し、**有権者の管理**でレガッタの資金を担当する5人の委員会メンバーを招待して、**開始と締め切り**で投票期間を設定します。

MateoとRyanが賛成に投票します。グラフは更新されますが、投票資格を持つ5人のうち2人の参加では参加率は40％なので、まだ定足数に達していません。

![5人のうち2人が投票し、まだ定足数に達していない状態](pie-chart-40.png)

続いてJoが賛成に投票します。投票資格を持つ5人のうち3人が参加し、60％の定足数に達しました。定足数の要件に緑色のチェックマークが表示されます。Mateoはアンケートを早めに締め切ることも、残りの投票者の投票を待つこともできます。

![5人のうち3人が投票し、60％の定足数に達した状態](pie-chart-60.png)
