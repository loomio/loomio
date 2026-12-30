---
sections:
  introduction: b6d629c0efab9558
  group-admin: 0b970a093d95bb70
  moderator: a09bae09a70e439a
  member: 174ae139773e17fb
  thread-admin: 42e588cfeaf9772b
  guest: b8651460ac9a5dc3
  comparing-roles: 39d7af57bcb956a7
  changing-roles: 312b5c692e5bf121
generated:
  introduction: 7e0c8ab45dedd217
  group-admin: 9b06a20918accf35
  moderator: 0ecf1747d5057aee
  member: 0a285891fb669d97
  thread-admin: 4b68085c1d745123
  guest: 85da65f04981eba8
  comparing-roles: 3e2122fc013f7311
  changing-roles: 9243198601e14cd0
title: 역할
title_source: c25337055464f8d3
title_generated: 7258c17132926a4b
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-30'
source_revision: 5afc0e1e6af2d772c11f3fd94efc0a183d7c61af
source_file: docs/help/en/user_manual/groups/roles/index.md
---

<!-- translation-section: introduction -->

# 그룹 역할

그룹에는 **그룹 관리자**, **모더레이터**, **멤버**의 세 가지 멤버십 역할이 있습니다. 개별 토론과 투표에는 **스레드 관리자**(단일 스레드를 관리하는 사람)와 **게스트**(특정 스레드나 투표에 초대된 비멤버)도 참여할 수 있습니다. 역할을 사용하면 모든 사람에게 그룹에 대한 전체 관리 권한을 부여하지 않고도 진행 및 관리 책임을 나눌 수 있습니다.

역할과 함께 [그룹 권한](/en/user_manual/groups/settings/permissions)을 사용하여 일반 멤버가 할 수 있는 작업과 모더레이터가 멤버십을 관리할 수 있는지 여부를 설정하세요.

<!-- translation-section: group-admin -->

## 그룹 관리자

그룹 관리자는 프로필, 개인정보 보호, 권한, 기능, 구독, 역할, 멤버 제거, 멤버 디렉터리 이메일 주소, 투표 가중치, 위임 투표자, 하위 그룹, 채팅 연동, 데이터 내보내기, 그룹 삭제 등 그룹에 대한 모든 제어 권한을 가집니다. 상위 그룹 관리자는 조직의 카테고리 태그도 관리합니다.

그룹 관리자는 그룹 내 모든 스레드와 투표에서 모더레이터와 스레드 관리자의 모든 권한도 가집니다. 언제든지 누군가 그룹을 관리할 수 있도록 최소 두 명의 그룹 관리자를 두는 것이 좋습니다.

<!-- translation-section: moderator -->

## 모더레이터

모더레이터는 그룹 전반의 일상적인 진행과 관리를 담당합니다. 그룹 내 모든 스레드와 투표에 대해 **스레드 관리자** 권한을 가지며, 멤버에게 해당 권한이 꺼져 있더라도 항상 토론과 투표를 시작하고, 그룹의 모든 사람에게 알림을 보내며, 게스트를 초대하고(그룹 플랜이 게스트를 지원하는 경우), 항목에 태그를 지정하면서 새 태그를 만들고, 사용자 지정 토론 및 투표 템플릿을 생성, 편집, 숨기기 또는 삭제할 수 있습니다.

모더레이터는 그룹 설정, 개인정보 보호, 권한, 역할, 구독, 위임 투표자, 투표 가중치 또는 채팅 연동을 편집할 수 없으며, 멤버 이메일 주소 보기, 대기 중인 초대 다시 보내기, 그룹 내보내기 또는 삭제, 템플릿 순서 변경 또는 기본 내장 투표 템플릿 숨기기, 카테고리 태그 이름 바꾸기·색상 변경·병합·삭제도 할 수 없습니다. 또한 [멤버가 하위 그룹을 만들 수 있음](/en/user_manual/groups/settings/permissions#members-can-create-subgroups)이 활성화되어 있지 않으면 모더레이터도 하위 그룹을 만들 수 없으며, 상위 그룹 모더레이터는 하위 그룹에서 추가 권한을 갖지 않습니다.

모더레이터는 잠기지 않은 스레드의 모든 댓글을 버리거나 복원하거나 영구 삭제할 수 있습니다. 다른 사람의 댓글을 편집하는 것은 [관리자가 멤버의 댓글을 편집할 수 있음](/en/user_manual/groups/settings/permissions#admins-can-edit-members-comments)이 활성화된 경우에만 가능합니다.

[멤버를 초대하고 가입 요청을 승인할 수 있는 사람](/en/user_manual/groups/settings/permissions#who-can-invite-members-and-approve-requests) 설정에서 그룹 관리자는 모더레이터가 사람을 초대하고, 가입 요청을 검토하고, 일반 멤버를 제거하고, 대기 중인 초대를 취소하도록 허용할 수도 있습니다. 그룹 관리자나 다른 모더레이터를 제거할 수 있는 사람은 그룹 관리자뿐입니다.

<!-- translation-section: member -->

## 멤버

멤버는 그룹 스레드와 투표에서 내용을 읽고, 댓글을 달고, 투표합니다. [그룹 권한](/en/user_manual/groups/settings/permissions)을 사용하여 토론 시작, 투표 시작, 그룹의 모든 사람에게 알림 보내기, 게스트 초대, 태그 및 템플릿 생성 등 멤버가 만들거나 관리할 수 있는 항목을 제어하세요.

<!-- translation-section: thread-admin -->

## 스레드 관리자

**스레드 관리자**는 그룹 전체 역할을 맡지 않고 단일 토론이나 투표를 관리합니다. 스레드를 시작하면 해당 스레드의 스레드 관리자가 되며, 그룹 관리자, 모더레이터 또는 기존 스레드 관리자는 스레드의 멤버 목록에서 다른 참여자를 스레드 관리자로 승격할 수 있습니다.

스레드 관리자는 스레드 설정을 변경하고, 해당 스레드를 고정, 이동, 잠금, 잠금 해제 또는 삭제하며, 자신이 관리하는 스레드 간에 항목을 이동하고, 게스트를 제거하며, 스레드 내 투표를 관리하고, 댓글을 버리거나 복원하거나 영구 삭제할 수 있습니다([관리자가 멤버의 댓글을 편집할 수 있음](/en/user_manual/groups/settings/permissions#admins-can-edit-members-comments)이 활성화된 경우 다른 사람의 댓글도 편집할 수 있습니다).

그룹 전체가 아니라 특정 토론이나 투표만 진행하도록 맡기고 싶다면 모더레이터 대신 해당 스레드의 스레드 관리자로 지정하세요.

<!-- translation-section: guest -->

## 게스트

**게스트**는 특정 토론이나 투표에 초대된 그룹 외부의 사람, 또는 [비멤버가 토론을 시작할 수 있음](/en/user_manual/groups/settings/permissions#non-members-can-start-discussions)이 활성화되었을 때 토론을 시작한 사람입니다. 그룹 스레드나 투표에 게스트를 초대하려면 게스트 액세스를 지원하는 플랜이 필요하며 [멤버가 게스트를 초대할 수 있음](/en/user_manual/groups/settings/permissions#members-can-invite-guests) 설정에 따라 달라집니다.

게스트는 이전 댓글을 포함해 스레드를 읽고, 댓글과 답글을 작성하며, 초대된 투표(새 스레드 멤버에게 표를 부여하도록 설정된 진행 중인 투표 포함)에 투표할 수 있습니다. 자신의 댓글을 편집하거나 영구 삭제할 수 있는 권한은 그룹의 댓글 권한을 따릅니다.

게스트는 그룹 멤버가 되지 않으며, 다른 비공개 스레드나 그룹의 멤버 디렉터리를 볼 수 없고, 사람을 초대하거나 그룹 전체에 알림을 보내거나 태그를 만들거나 투표를 시작할 수 없습니다(해당 스레드의 스레드 관리자로 지정된 경우는 예외). 그룹 관리자, 모더레이터, 스레드 관리자는 언제든지 스레드에서 게스트를 제거할 수 있습니다. 자세한 내용은 [토론에 사람 초대하기](/en/user_manual/discussions/inviting_people#what-guests-can-do)를 참고하세요.

<!-- translation-section: comparing-roles -->

## 역할 비교

| 기능 | 그룹 관리자 | 모더레이터 | 멤버 | 게스트 |
| --- | --- | --- | --- | --- |
| 그룹 설정, 역할, 결제, 투표 가중치, 위임자, 채팅 연동 편집 또는 그룹 내보내기 및 삭제 | 항상 | 불가 | 불가 | 불가 |
| 카테고리 태그 이름 바꾸기, 색상 변경, 병합 또는 삭제 | 상위 그룹 관리자 | 불가 | 불가 | 불가 |
| 하위 그룹 생성 | 항상 | [그룹 권한](/en/user_manual/groups/settings/permissions#members-can-create-subgroups)에서 설정 가능 | [그룹 권한](/en/user_manual/groups/settings/permissions#members-can-create-subgroups)에서 설정 가능 | 불가 |
| 그룹 관리자 또는 모더레이터 제거 | 항상 | 불가 | 불가 | 불가 |
| 일반 멤버 제거 및 대기 중인 초대 취소 | 항상 | 멤버 초대가 허용된 경우 | 본인의 대기 중인 초대만 | 불가 |
| 멤버 초대 및 가입 요청 검토 | 항상 | [그룹 권한](/en/user_manual/groups/settings/permissions#who-can-invite-members-and-approve-requests)에서 설정 가능 | [그룹 권한](/en/user_manual/groups/settings/permissions#who-can-invite-members-and-approve-requests)에서 설정 가능 | 불가 |
| 스레드 고정, 이동, 잠금 또는 삭제, 투표 관리, 댓글 버리기 또는 삭제 | 항상 | 항상 | 스레드 관리자만(본인이 시작한 스레드 포함) | 스레드 관리자만 |
| 다른 사람의 댓글 편집 | [관리자가 멤버의 댓글을 편집할 수 있음](/en/user_manual/groups/settings/permissions#admins-can-edit-members-comments)이 켜진 경우 | [관리자가 멤버의 댓글을 편집할 수 있음](/en/user_manual/groups/settings/permissions#admins-can-edit-members-comments)이 켜진 경우 | 설정이 켜진 경우 스레드 관리자만 | 설정이 켜진 경우 스레드 관리자만 |
| 스레드 및 투표 시작, 그룹 전체 알림 보내기, 게스트 초대, 태그 및 사용자 지정 템플릿 생성 | 항상 | 항상 | [그룹 권한](/en/user_manual/groups/settings/permissions)에서 설정 가능 | 불가(스레드 관리자인 경우 투표는 예외) |
| 읽기, 댓글 달기, 투표 | 모든 그룹 스레드 및 투표 | 모든 그룹 스레드 및 투표 | 모든 그룹 스레드 및 투표 | 초대된 스레드 및 투표만 |

<!-- translation-section: changing-roles -->

## 멤버의 역할 변경

다른 사람의 역할을 변경하려면 그룹 페이지에서 **멤버** 탭을 열고 **작업**을 선택(또는 멤버의 아바타를 클릭)한 다음 한 명 이상의 멤버를 선택하고 **역할 → 관리자**, **모더레이터** 또는 **멤버**를 선택하세요. 그룹에는 최소 한 명의 그룹 관리자가 남아 있어야 합니다.

그룹 관리자와 모더레이터는 자신을 선택하고 **역할**을 열어 더 낮은 역할로 내려올 수도 있습니다. 비밀이 아닌 하위 그룹에서는 하위 그룹에 가입한 상위 그룹 관리자가 자신을 선택하고 **역할 → 관리자**를 선택해 하위 그룹 관리자가 될 수 있습니다.
