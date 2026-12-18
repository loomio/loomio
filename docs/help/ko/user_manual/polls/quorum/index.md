---
sections:
  introduction: 1fbd8870fffa4778
  example-scenario: 3d9a26fb11dffb60
generated:
  introduction: 85e041c2722d62ba
  example-scenario: 7d7dc1e227454070
title: 정족수
title_source: 18ed8b6c5ab90343
title_generated: 0c00db34647264a6
source_revision: d5292319e5aec268f9803c3573f75f68c894a0f5
source_file: docs/help/en/user_manual/polls/quorum/index.md
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-18'
---

<!-- translation-section: introduction -->

# 정족수

정족수는 투표가 통과하려면 투표 자격이 있는 사람 중 최소한 참여해야 하는 비율입니다. 의사 결정 절차상 최소 참여율이 필요할 때 사용하세요.

[가중 투표](/en/user_manual/polls/weighted_voting)에서는 투표 가중치를 기준으로 정족수를 계산합니다. 예를 들어 Mateo의 투표 가중치가 `2`, Ryan의 투표 가중치가 `1`, Jo의 투표 가중치가 `1`이라고 가정합니다. Mateo만 투표하면 투표 자격이 있는 사람들의 전체 투표 가중치 중 절반이 참여한 것입니다. Ryan도 투표하면 참여율이 75퍼센트에 도달하여 60퍼센트 정족수를 충족합니다.

투표를 만들 때 **추가 설정**을 열고 **정족수**에 필요한 비율을 입력하세요. 정족수가 필요하지 않으면 입력란을 비워 두세요.

![참여율 정족수를 60퍼센트로 설정한 정족수 설정](./quorum-section.png)

[투표 템플릿](/en/user_manual/polls/poll_templates/)에도 정족수를 설정할 수 있습니다. 그러면 해당 템플릿으로 만든 투표에 기본으로 적용됩니다.

정족수를 충족하지 못한 채 투표가 마감되면 Loomio는 정족수가 충족되지 않았다고 표시합니다. 투표는 자동으로 연장되거나 취소되지 않습니다. 스레드 관리자는 허용되는 경우 투표를 다시 열거나, 이후 진행 사항을 설명하는 결론을 공유할 수 있습니다.

<!-- translation-section: example-scenario -->

## 예시 상황

All Hands 요트 클럽은 지역 연안 선수권 대회를 위해 클럽 레가타 적립금에서 2,800달러를 지출하는 안건에 대해 투표하고 있습니다.

Mateo는 **투표 시작**을 선택하고 제안 템플릿을 고른 다음 제목, 세부 내용, 선택지, 기간을 입력하고, 레가타 자금을 담당하는 위원회 멤버 다섯 명만 투표할 수 있도록 제한합니다. 클럽은 적립금 지출에 60퍼센트의 참여를 요구하므로 Mateo는 **추가 설정** 아래의 **정족수**에 **60**을 입력하고 제안을 시작합니다.

Mateo와 Ryan이 동의에 투표합니다. 차트가 업데이트되지만 투표 자격이 있는 다섯 명 중 두 명만 참여하여 참여율이 40퍼센트에 불과하므로 정족수가 아직 충족되지 않았습니다.

![다섯 명 중 두 명이 투표하여 정족수가 아직 충족되지 않은 상태](pie-chart-40.png)

이어서 Jo가 동의에 투표합니다. 투표 자격이 있는 다섯 명 중 세 명이 참여하여 60퍼센트 정족수를 충족합니다. 이제 정족수 요건 옆에 녹색 체크 표시가 나타납니다. Mateo는 투표를 조기에 마감하거나 나머지 투표자들을 기다릴 수 있습니다.

![다섯 명 중 세 명이 투표하여 60퍼센트 정족수가 충족된 상태](pie-chart-60.png)
