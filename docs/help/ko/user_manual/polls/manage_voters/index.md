---
sections:
  introduction: ea21036eb694c27f
  invite-people-to-vote-in-a-poll: 33932fd94c96350f
  choose-an-audience: 1e834ad50b699686
  check-your-recipients: a3c7d47cd2674aed
  invite-guests-or-experts: 8cad53202bef398e
  send-the-invitations: f12fc1806394f916
  engage-people-while-a-poll-is-running: d0eb90b4b53003bc
  add-voters-to-the-poll: 621bd4bf8ed67895
  remove-people-from-the-poll: 1a2a5015e5c1b152
  remind-people-to-vote: 8cd3732f96027e4d
  view-notification-history: 72cd5a6688cb36d2
  close-early: e09d92a63b72c516
  reopen: f80ab5f17351d679
generated:
  introduction: 1c79730ef31e530e
  invite-people-to-vote-in-a-poll: b12a013e50b94968
  choose-an-audience: 53c9319b6db7230e
  check-your-recipients: 9686674523eecf4b
  invite-guests-or-experts: 7e31985a432ee11a
  send-the-invitations: 901d5a64aba8d8ad
  engage-people-while-a-poll-is-running: 5f41139b394172bb
  add-voters-to-the-poll: 0bd385b43f248253
  remove-people-from-the-poll: 07b647288b2f0199
  remind-people-to-vote: 28c75d6a66102766
  view-notification-history: 470c3c13c21e5f03
  close-early: 6cc2c8c8d4c7f130
  reopen: 71f0d78d23e4ec0d
title: 투표자 관리
title_source: 10858faa0464257e
title_generated: 401fbabba5aca6af
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-19'
source_revision: c20aaceb71dd07bcf29cbbc057d212d47616934b
source_file: docs/help/en/user_manual/polls/manage_voters/index.md
---

<!-- translation-section: introduction -->

# 투표자 관리

**투표자 관리**에서 사람들에게 투표 권한을 부여하고 제안이나 투표에 참여하도록 초대하세요.

<!-- translation-section: invite-people-to-vote-in-a-poll -->

<a id="invite-people-to-vote-in-a-poll"></a>
<a id="add-voters-to-the-poll"></a>

## 투표 참여 초대

**선택한 사람만**으로 투표를 시작하면 **투표자 관리** 창이 자동으로 열립니다. 투표에서 **투표자 관리**를 선택해 열 수도 있습니다.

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

초대 대상을 선택하면 해당 사람들을 한꺼번에 초대할 수 있습니다. 예를 들어 **All Hands Sailing Club**을 선택하면 해당 그룹의 모든 사람이 포함됩니다. 연결된 채팅방을 선택해 그곳에 초대를 게시할 수도 있습니다. 채팅방에 초대를 게시해도 채팅방 멤버가 투표자로 추가되지는 않습니다.

<!-- translation-section: check-your-recipients -->

### 포함된 사람 확인

초대 대상을 선택하면 입력란에 대상 이름과 포함된 사람 수가 표시됩니다. 초대를 보내기 전에 이 인원수를 확인하세요.

초대 대상 이름을 선택하면 개별 사람들의 목록으로 펼쳐집니다. 사람 옆의 **×**를 선택하면 이번 초대에서 제외할 수 있습니다. 해당 사람이 그룹에서 제외되지는 않습니다.

![초대 대상 그룹이 개별 사람들의 이름으로 펼쳐져 있고 각 사람 옆에 제외 버튼이 표시된 화면](proposal_invite_expand.png)

<!-- translation-section: invite-guests-or-experts -->

<a id="invite-guests-or-experts"></a>

### 이름이나 이메일로 사람 추가

이름을 입력하고 추천 목록에서 선택하거나, 이메일 주소를 입력해 새로운 사람을 초대할 수도 있습니다. 하나의 초대에 여러 사람을 추가할 수 있습니다.

![그룹 멤버와 이메일 주소로 지정한 게스트에게 보낼 초대와 전송할 메시지가 준비된 화면](proposal_invite_guest.png)

게스트는 이 투표에 접근할 수 있습니다. 투표가 스레드에 있으면 해당 스레드와 댓글도 읽을 수 있습니다. 이 초대로는 해당 스레드에 댓글을 작성하거나, 스레드의 다른 투표에 참여하거나, 그룹의 다른 스레드를 볼 수 있는 권한이 부여되지 않습니다.

<!-- translation-section: send-the-invitations -->

### 초대 보내기

사람들에게 어떤 결정을 요청하는지 설명하는 메시지를 추가한 다음 **초대**를 선택하세요. 초대하는 사람들에게 알리려면 **알림 보내기**를 선택한 상태로 두고, 알림을 보내지 않고 투표자를 추가하려면 선택을 해제하세요.

예약된 투표에서는 **투표자 추가**를 선택하세요. 투표가 시작되면 초대가 전달됩니다.

<!-- translation-section: engage-people-while-a-poll-is-running -->

<a id="engage-people-while-a-poll-is-running"></a>

## 초대 후

<!-- translation-section: add-voters-to-the-poll -->

### 투표자 추가

예약된 투표가 시작되기 전을 포함해 언제든지 **투표자 관리**를 다시 열어 사람들을 추가할 수 있습니다. 이 창에는 기존 투표자도 최근에 추가된 사람부터 표시됩니다. 이름을 입력해 사람을 찾거나, 목록이 길면 페이지 이동 버튼으로 살펴보세요.

<!-- translation-section: remove-people-from-the-poll -->

### 투표자 제외

사람 옆의 휴지통 버튼을 선택하고 **투표자 제외**를 확인하면 이 투표에서 해당 사람의 투표 권한이 사라집니다. 예를 들어 이사회 투표를 준비하는 사람이 투표 권한이 없다면 자신을 제외할 수 있습니다.

![기존 투표자 목록과 특정 투표자의 휴지통 버튼이 강조 표시된 투표자 관리 창](proposal_invite_remove.png)

익명 투표에서는 투표자를 제외할 수 없습니다. [투표 가중치](/en/user_manual/polls/weighted_voting)를 사용하는 투표에서는 스레드 관리자가 여기에서 가중치를 확인하고 수정할 수도 있습니다.

<!-- translation-section: remind-people-to-vote -->

### 투표 참여 알림 보내기

투표에서 **알림 보내기**를 선택하고, **아직 투표하지 않은 사람** 등의 수신 대상을 고른 다음 메시지를 추가하고 **알림 보내기**를 선택해 전송하세요.

진행 중인 여러 투표의 투표자에게 한꺼번에 알림을 보내려면 **투표** 탭을 열고 포함할 투표의 투표 아이콘을 선택한 다음 **알림 보내기**를 선택하세요. 아직 투표하지 않은 사람이나 투표에 초대된 모든 사람에게 알림을 보낼 수 있으며, 선택한 투표 중에 익명 투표가 포함되어 있으면 투표에 초대된 모든 사람에게만 알림을 보낼 수 있습니다.

![아직 투표하지 않은 사람들에게 보낼 알림과 결정 기한에 관한 메시지가 표시된 화면](proposal_remind.png)

<!-- translation-section: view-notification-history -->

### 알림 기록 보기

투표의 점 세 개 메뉴(**⋯**)를 열고 **알림 기록**을 선택하면 초대받은 사람과 각 초대를 보낸 시점을 확인할 수 있습니다. 읽음 정보가 제공되는 경우 읽음 여부도 확인할 수 있습니다.

![투표 초대 수신자가 표시된 알림 기록](../settings/proposal_notification_history.png)

<!-- translation-section: close-early -->

### 조기 마감

모두가 투표했거나 더 이상 투표를 열어 둘 필요가 없으면 **조기 마감**을 선택하세요.

<!-- translation-section: reopen -->

### 다시 열기

마감된 투표에서 **다시 열기**를 선택하고 새 마감일과 시간을 설정하세요. 익명 투표를 포함하여 투표가 마감될 때까지 결과를 숨기는 투표는 다시 열 수 없습니다. 이러한 투표는 마감되기 전에 마감 시간을 연장할 수 있습니다.
