---
sections:
  introduction: f7d810a69d1f052c
  invite-people-to-vote-in-a-poll: c559307ed1c2b261
  choose-an-audience: 85a3ee35d89be524
  check-your-recipients: 56d5d0f926eaec03
  invite-guests-or-experts: f494b173ae42aad1
  remove-people-from-the-poll: d38ccacc0fb87c04
  remind-people-to-vote: 29d631b9a1237703
  view-notification-history: 60811e3a8660b052
  new-members-setting: 26e335af35ddf358
  manage-voters-after-saving: 13bc32feee4ee9a8
  adding-voters-before-vs-after-opening: 3d0ee99cd271ccae
  remind: 2bec876826565be6
generated:
  introduction: ac7bb5a4caf1746d
  invite-people-to-vote-in-a-poll: 8da17e59502eb030
  choose-an-audience: e1c593deaee4f0f4
  check-your-recipients: b3ca28d7d033102a
  invite-guests-or-experts: 3896bb3e2737f61b
  remove-people-from-the-poll: 67a0f6cc8888d34d
  remind-people-to-vote: f437b9f0e59a1176
  view-notification-history: 3f9bbcbc85e669d1
  new-members-setting: a2c6f71210de568d
  manage-voters-after-saving: 2e81969f4d205135
  adding-voters-before-vs-after-opening: e01ffe3c55501449
  remind: c893bd36448ae31f
title: 투표자 관리
title_source: 10858faa0464257e
title_generated: 401fbabba5aca6af
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-21'
source_revision: 1a05b2922c155f10c3a3c2750afd7a24649fbb1a
source_file: docs/help/en/user_manual/polls/manage_voters/index.md
---

<!-- translation-section: introduction -->

# 투표자 관리

제안이나 투표를 만들 때 2단계(**투표자**)에서 투표할 수 있는 사람을 선택하고, 이후 언제든지 투표에서 **투표자 관리**를 다시 열어 투표자를 확인하거나 사람을 추가 및 제외하거나 투표 가중치를 조정할 수 있습니다.

<!-- translation-section: invite-people-to-vote-in-a-poll -->

<a id="invite-people-to-vote"></a>
<a id="invite-people-to-vote-in-a-poll"></a>
<a id="add-voters-to-the-poll"></a>

## 투표자 선택

투표를 만들 때 2단계(**투표자**)에는 템플릿의 기본 투표자 대상(그룹 또는 스레드, [위임 투표자](/en/user_manual/groups/delegated_voters), 또는 특정 사람을 직접 선택할 수 있도록 비워 둔 상태)이 미리 입력되어 있습니다. 3단계(**시작 및 마감**)에 도달하기 전에는 아무것도 저장되거나 전송되지 않습니다.

<!-- translation-section: choose-an-audience -->

### 초대 대상 선택

비어 있는 **투표자 찾기 또는 초대** 입력란을 선택하면 추천 목록이 표시됩니다. 다음 순서로 표시됩니다.

- 소속 그룹
- 그룹에 [위임 투표자](/en/user_manual/groups/delegated_voters)가 있는 경우 해당 그룹의 **위임 투표자**
- Slack이나 Microsoft Teams 등 연결된 채팅방
- 하위 그룹 및 상위 그룹
- 개별 멤버

[다이렉트 스레드](/en/user_manual/discussions/direct_discussions)에서는 그룹 대신 **스레드의 모든 참여자**가 목록에 표시됩니다.

![그룹, 그룹의 위임 투표자, 채팅방, 하위 그룹이 추천 목록에 표시된 투표자 관리 창](proposal_invite.png)

<a id="invite-a-subgroup-to-vote"></a>

대상을 선택하면 해당 사람들을 한꺼번에 포함할 수 있습니다. 예를 들어 **All Hands Sailing Club**을 선택하면 해당 그룹의 모든 사람이 포함됩니다. 연결된 채팅방을 선택해 그곳에 초대를 게시할 수도 있습니다. 채팅방에 초대를 게시해도 채팅방 멤버가 투표자로 추가되지는 않습니다.

<!-- translation-section: check-your-recipients -->

### 포함된 사람 확인

대상을 선택하면 입력란에 대상 이름과 포함될 사람 수가 표시됩니다. 계속하기 전에 이 인원수를 확인하세요.

대상 이름을 선택하면 개별 사람들의 목록으로 펼쳐집니다. 사람 옆의 **×**를 선택하면 이 투표에서 제외할 수 있습니다. 해당 사람이 그룹에서 제외되지는 않습니다.

![대상 그룹이 개별 사람들의 이름으로 펼쳐져 있고 각 사람 옆에 제외 버튼이 표시된 화면](proposal_invite_expand.png)

<!-- translation-section: invite-guests-or-experts -->

<a id="invite-guests-or-experts"></a>

### 이름이나 이메일로 사람 추가

이름을 입력하고 추천 목록에서 선택하거나, 이메일 주소를 입력해 새로운 사람을 초대할 수도 있습니다. 한 번에 여러 사람을 추가할 수 있습니다.

![그룹 멤버와 이메일 주소로 지정한 게스트에게 보낼 초대와 전송할 메시지가 준비된 화면](proposal_invite_guest.png)

게스트는 이 투표에 접근할 수 있습니다. 투표가 스레드에 있으면 해당 스레드와 댓글도 읽을 수 있습니다. 이 초대로는 해당 스레드에 댓글을 작성하거나, 스레드의 다른 투표에 참여하거나, 그룹의 다른 스레드를 볼 수 있는 권한이 부여되지 않습니다.

<!-- translation-section: new-members-setting -->

### 새 멤버에게 자동 투표권 부여

투표가 속한 그룹(또는 다이렉트 스레드의 경우 스레드)을 선택하면 나중에 참여하는 멤버에게 자동으로 투표권이 부여되도록 **나중에 이 그룹에 참여하는 사람에게도 투표권 부여**(또는 **이 스레드에 나중에 참여하는 사람**)가 기본적으로 선택되어 있습니다. 기준일이 있는 선거처럼 고정된 투표자 명부가 필요할 때는 선택을 해제하세요. 위임 투표자나 개별 사람을 초대하는 경우에는 새 그룹 멤버에게 자동으로 투표권이 부여되지 않습니다.

투표를 만들 때 **다음: 시작 및 마감**을 선택해 지금 투표를 시작하거나 시작 시간을 예약하거나, 투표가 시작되기 전에 맞춤 [투표 가중치](/en/user_manual/polls/weighted_voting)를 조정하려는 경우 등에는 **임시 저장 (나중에 시작)**을 선택할 수 있습니다. 자세한 내용은 [3단계: 시작 및 마감](../settings/#open-and-close)을 참고하세요.

<!-- translation-section: manage-voters-after-saving -->

<a id="engage-people-while-a-poll-is-running"></a>

## 저장된 투표에서 투표자 관리

임시 저장, 예약됨 또는 진행 중인 투표에서 **투표자 관리**를 선택하면 현재 투표자 목록을 보거나 투표자를 추가 및 제외하거나 투표 가중치를 조정할 수 있습니다. 기존 투표자는 가장 최근에 추가된 사람부터 표시됩니다. **투표자 찾기 또는 초대**에 이름을 입력해 목록을 필터링하거나 페이지 이동 컨트롤을 사용해 긴 목록을 탐색할 수 있습니다.

<!-- translation-section: adding-voters-before-vs-after-opening -->

### 투표 시작 전과 진행 중 투표자 추가

- **투표 시작 전(임시 저장 또는 예약됨):** **투표자 관리**에서 사람을 추가하면 알림을 보내지 않고 조용히 추가됩니다(**투표자 추가**). 투표자에게 알리고 투표를 시작할 준비가 되면 투표에서 **투표 시작** 또는 **시작 및 마감**을 사용하세요.
- **투표 진행 중:** 사람이나 대상을 선택하고 무엇을 결정하는지 설명하는 메시지를 필요에 따라 추가한 다음 **초대**를 선택하세요. 초대하는 사람에게 알리려면 **알림 보내기**를 선택한 상태로 두고, 알림 없이 추가하려면 선택을 해제하세요.

새 멤버에 대한 자동 투표권 부여가 켜져 있는 경우 스레드 관리자는 **투표자 관리**에서 이를 끌 수도 있습니다.

<!-- translation-section: remove-people-from-the-poll -->

### 투표자 제외 및 투표 가중치 수정

사람 옆의 휴지통 버튼을 선택하고 **투표자 제외**를 확인하면 이 투표에서 해당 사람의 투표 권한이 사라집니다. 예를 들어 이사회 투표를 준비하는 사람이 투표 권한이 없다면 자신을 제외할 수 있습니다.

![기존 투표자 목록과 특정 투표자의 휴지통 버튼이 강조 표시된 투표자 관리 창](proposal_invite_remove.png)

익명 투표에서는 투표가 시작된 후 투표자를 제외할 수 없습니다.

[가중 투표](/en/user_manual/polls/weighted_voting)를 사용하는 투표에서는 스레드 관리자가 투표자 이름 옆의 가중치를 선택해 수정하거나 **전체 투표 가중치 설정**을 선택해 모든 사람의 가중치를 재설정할 수 있습니다. 익명 가중 투표에서는 투표 시작 전에만 투표 가중치를 수정할 수 있습니다.

<!-- translation-section: remind-people-to-vote -->

## 투표자 알림 및 기록 확인

<!-- translation-section: remind -->

### 투표 참여 알림 보내기

진행 중인 투표에서 **알림 보내기**를 선택하고 **아직 투표하지 않은 사람** 등의 수신 대상을 고른 다음 메시지를 추가하고 **알림 보내기**를 선택해 전송하세요.

진행 중인 여러 투표의 투표자에게 한꺼번에 알림을 보내려면 **투표** 탭을 열고 포함할 투표의 투표 아이콘을 선택한 다음 **알림 보내기**를 선택하세요. 아직 투표하지 않은 사람이나 투표에 초대된 모든 사람에게 알림을 보낼 수 있으며, 선택한 투표 중에 익명 투표가 포함되어 있으면 투표에 초대된 모든 사람에게만 알림을 보낼 수 있습니다.

![아직 투표하지 않은 사람들에게 보낼 알림과 결정 기한에 관한 메시지가 표시된 화면](proposal_remind.png)

<!-- translation-section: view-notification-history -->

### 알림 기록 보기

투표의 점 세 개 메뉴(**⋯**)를 열고 **알림 기록**을 선택하면 초대받은 사람과 각 초대를 보낸 시점을 확인할 수 있습니다. 읽음 정보가 제공되는 경우 읽음 여부도 확인할 수 있습니다.

![투표 초대 수신자가 표시된 알림 기록](../settings/proposal_notification_history.png)

<a id="close-early"></a>
<a id="reopen"></a>

투표를 시작하거나 일정을 변경하거나 조기 마감하거나 다시 열려면 [투표 관리](../settings/#open-reschedule-close-or-reopen)를 참고하세요.
