---
sections:
  introduction: b1e47b79e1cf4c0c
  simple-poll: d437badaa5e1ff1b
  score-poll: d1c99e30207c139e
  dot-vote: 03577c30860a5c31
  ranked-choice: 7e607a1e888492bd
  time-poll: 2d3a0a815016193b
  stv-election: 9441a2e75914e095
  event-rsvp: a5d00460f660076b
generated:
  introduction: d89ea72c8835cd64
  simple-poll: c801bd2fe79d2a4e
  score-poll: caeb60bf7a746b23
  dot-vote: b431ea91ad35d8cd
  ranked-choice: 4e62dd0b659d6382
  time-poll: c380c3d55c59f9ce
  stv-election: 2437305d11e3acfb
  event-rsvp: 52969428b6b8deb3
title: 투표
title_source: 996729458535904a
title_generated: eb8dc84bf3cfa371
source_revision: 71806cdae01715d0b92e9b60aa406876cea145fc
source_file: docs/help/en/user_manual/polls/proposal_types/index.md
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-21'
---

<!-- translation-section: introduction -->

# 투표

투표는 선택, 참석 가능 여부, 참석 응답, 점수 배분, 평점, 순위 또는 선거 표를 수집합니다. 참여자가 무엇을 표현해야 하는지와 결과를 어떻게 활용할지에 따라 투표 방식을 선택하세요. 특정 문장이나 행동 방침에 대한 의견을 받아야 할 때는 [제안](/en/user_manual/polls/proposals/)을 사용하세요.

![객관식 투표, 일정 투표, 이벤트 참석 확인, 점 배분 투표, 평점 투표, 선호 순위 투표, 선거가 표시된 템플릿 선택기의 투표 섹션](poll_templates_list.png)

| 하려는 일 | 방식 | 결과 집계 방식 |
| --- | --- | --- |
| 인기 있는 선택지를 찾거나 후보 목록 좁히기 | [객관식 투표](/en/user_manual/polls/choose) | 선택지별로 선택된 수를 집계합니다 |
| 회의 시간 정하기 | [일정 투표](/en/user_manual/polls/meeting_polls) | 시간별로 참석 가능 여부를 보여 줍니다 |
| 예정된 시간의 참석 여부 확인하기 | [이벤트 참석 확인](/en/user_manual/polls/events) | 참석, 미정, 불참 응답을 기록합니다 |
| 제한된 점수로 우선순위 정하기 | [점 배분 투표](/en/user_manual/polls/allocate) | 선택지별로 배분된 점수를 합산합니다 |
| 선택지에 대한 지지 강도 비교하기 | [평점 투표](/en/user_manual/polls/score) | 동일한 척도로 매긴 점수를 종합합니다 |
| 선호도에 따라 선택지 순서 정하기 | [선호 순위 투표](/en/user_manual/polls/rank) | 순위를 점수 기반 순서로 종합합니다 |
| 지지 비율에 따라 한 명 이상의 당선자 선출하기 | [선거](/en/user_manual/polls/stv) | 단기이양식(STV)으로 순위표를 집계합니다 |

<!-- translation-section: simple-poll -->

<a id="simple-poll"></a>

## 객관식 투표

[객관식 투표](/en/user_manual/polls/choose/)에서는 참여자가 하나 이상의 선택지를 선택할 수 있습니다. 가장 인기 있는 선택지를 찾거나 후보 목록을 좁힐 때 사용하세요.

<!-- translation-section: time-poll -->

## 일정 투표

[일정 투표](/en/user_manual/polls/meeting_polls/)에서는 참여자가 참석 가능한 시간을 표시할 수 있습니다. 서로 다른 시간대에 있는 사람들과 회의나 행사 일정을 정할 때 사용하세요.

<!-- translation-section: event-rsvp -->

## 이벤트 참석 확인

[이벤트 참석 확인](/en/user_manual/polls/events/)은 캘린더 초대(`.ics`)가 포함된 이벤트를 예약하고 사람들에게 참석, 미정, 불참 여부를 확인하도록 요청합니다.

<!-- translation-section: dot-vote -->

<a id="dot-vote"></a>

## 점 배분 투표

[점 배분 투표](/en/user_manual/polls/allocate/)에서는 각 참여자에게 선택지에 배분할 수 있는 일정한 점수가 주어집니다. 한 가지를 선택하면 다른 것에 쓸 관심이나 자원이 줄어드는 상황에서 우선순위를 정할 때 사용하세요.

<!-- translation-section: score-poll -->

<a id="score-poll"></a>

## 평점 투표

[평점 투표](/en/user_manual/polls/score/)에서는 참여자가 모든 선택지를 동일한 숫자 척도로 평가할 수 있습니다. 선택지 간 지지 강도, 준비 상태, 적합성 또는 중요도를 비교할 때 사용하세요.

<!-- translation-section: ranked-choice -->

## 선호 순위 투표

[선호 순위 투표](/en/user_manual/polls/rank/)에서는 참여자가 선호도에 따라 선택지의 순서를 정할 수 있습니다. 그룹 전체의 선호 순서를 파악하거나 가장 선호하는 선택지 하나를 고를 때 사용하세요.

<!-- translation-section: stv-election -->

## 선거

[선거](/en/user_manual/polls/stv/)는 단기이양식(STV)을 사용하여 참여자가 후보의 선호 순위를 매길 수 있습니다. 위원회, 이사회 또는 대의원을 비례적으로 선출하거나 즉석 결선 투표로 단일 당선자를 선출할 때 사용하세요.
