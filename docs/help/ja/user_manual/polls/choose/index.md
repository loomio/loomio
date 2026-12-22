---
title: 多肢選択
source_revision: 71806cdae01715d0b92e9b60aa406876cea145fc
source_file: docs/help/en/user_manual/polls/choose/index.md
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-21'
sections:
  introduction: 289415c221723e45
  when-to-use-choose: '09f04e9f7f9ff38e'
  example-set-a-planning-meeting-agenda: bebdc8e2adb7bdd0
  set-up-the-poll: cfe78e99eb7e0614
  vote: 075e7e10014f6754
  read-the-results: 392108f0ed0e6916
  share-an-outcome: 24ba9ecf805d20c8
generated:
  introduction: f8b6881db9fcd86f
  when-to-use-choose: 44887e28ce74e0b6
  example-set-a-planning-meeting-agenda: 0c751f20d4dcfdbe
  set-up-the-poll: efe74b2290e8ef1b
  vote: 6302090cbdfdef5c
  read-the-results: f57b54dea2dc3c96
  share-an-outcome: 8eaaf84b2428fa05
title_source: 79fefc32357d38fa
title_generated: 7ec99940a6e29cf6
---

<!-- translation-section: introduction -->

# 多肢選択

多肢選択は、最も人気のある選択肢を見つけたり、候補を絞り込んだりするためのシンプルなアンケートです。参加者は、設定された上限と下限に応じて、1つ以上の選択肢を選びます。

<!-- translation-section: when-to-use-choose -->

## 多肢選択を使う場面

選択肢がそれぞれ明確に異なり、各選択肢を何人が選んだかを数える必要がある場合に、多肢選択を使います。次のような用途に適しています。

- 候補の中から会場を1つ選ぶ場合
- 議題を最大3つ選ぶ場合
- 次のラウンドに進めるデザインを決める場合
- メンバーがどのサービスを利用する予定か確認する場合

多肢選択では、選んだ選択肢を記録しますが、好みの強さや優先順位は記録しません。各選択肢への支持の強さを測るには[スコア投票](/en/user_manual/polls/score/)、予算に限りがある場合は[ドット投票](/en/user_manual/polls/allocate/)、優先順位が重要な場合は[ランク投票](/en/user_manual/polls/rank/)を使います。

<!-- translation-section: example-set-a-planning-meeting-agenda -->

## 例：委員会の議題を決める

All Hands Sailing Clubでは、来週の委員会でどの議題に最も時間を割くかを決める必要があります。このアンケートでは、各メンバーに最大2つの議題を選んでもらいます。詳細には結果の使い方を説明し、各選択肢には、他の選択肢との違いが分かるだけの情報を記載しています。

<!-- translation-section: set-up-the-poll -->

## アンケートを設定する

アンケートのタイトルには、具体的な質問を記載します。**詳細**には、参加者が考慮すべきことと、結果をどのように使うかを説明します。各選択肢を追加してから、**最小限の選択肢**と**最大限の選択肢**を設定します。

![タイトル、詳細、選択肢、最小限の選択肢と最大限の選択肢が表示された多肢選択アンケートのフォーム](form.png)

参加者が必ず1つだけ選ぶ必要がある場合は、下限と上限を両方とも1に設定します。候補を絞り込みたい場合は、上限を増やします。ほぼすべての選択肢を選べるほど上限を大きくすると、結果が判断に役立ちにくくなるため、避けます。

選択肢の横にある鉛筆アイコンを選択して、意味や補足説明を追加します。短い選択肢名が複数の意味に解釈される可能性がある場合に役立ちます。

最初の選択肢が有利になるのを避けるため、アンケートフォームで**選択肢をランダムな順序で表示する**をオンにします。

<!-- translation-section: vote -->

## 投票する

参加者は、選択数の下限と上限の範囲内で、希望する選択肢を選びます。この例では、投票者は**冬季レース日程**と**ユース奨学金の基準**を選び、なぜ両方で委員会の合意が必要かを説明する投票理由を記載します。

![2つの議題を選択し、投票理由を入力した多肢選択アンケートの投票画面](voting.png)

投票理由では、その選択肢がなぜ重要なのか、参加者がどのような作業を含むと考えているのかを説明できます。決定に理由が重要な場合は、アンケートを開始する前に、投票理由を必須にする設定を行います。

<!-- translation-section: read-the-results -->

## 結果を確認する

結果には、すべての票に対して各選択肢が獲得した票の割合、その選択肢を選んだ投票者の数、未投票の人が表示されます。各参加者は2つの選択肢を選べるため、この割合は人数の割合ではなく、票数の割合を表します。

![各議題の得票割合と投票者数が表示された多肢選択アンケートの結果](results.png)

この例では、**冬季レース日程**が4票、**ユース奨学金の基準**が3票、**スリップウェイのウインチ修理**が2票、**金曜夕方のBBQ当番表**が1票を獲得しています。この結果は、冬季レース日程とユース奨学金の基準に最も多くの議題時間を割くことを支持しています。

<!-- translation-section: share-an-outcome -->

## 結論を共有する

アンケートが締め切られたら、結論を共有します。同数の場合の扱いも含め、グループが投票の集計をもとに何をするかを説明します。結論の仕組みについては、[結論を共有する](/en/user_manual/polls/intro_to_decisions#5-share-an-outcome)を参照してください。
