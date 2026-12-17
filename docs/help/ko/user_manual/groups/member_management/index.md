---
sections:
  introduction: 560d611ab45e50e2
  administering-your-group: e0c9239263131492
  managing-subgroups: 966bb5bd7e4ca6fb
  removing-members: 427303277a0ecb7f
  leaving-group: 69332aeda981c679
  set-title: eb9a52e3d6c21d43
  member-email-addresses: 0e800419a7bdacc6
generated:
  introduction: af4c2d80871f59b2
  administering-your-group: 965ab6b782f28ae5
  managing-subgroups: 72de2564c4d73c51
  removing-members: efaa29bf1bd48712
  leaving-group: 03b4f713b1ec1248
  set-title: d0af8f9d496c2dcf
  member-email-addresses: 656ec59383c0b084
title: 멤버 관리
title_source: 23ac3a7fe9ee72a2
title_generated: 18362c237b482d80
source_revision: 3bf04f599c3613a82b760ca15304d9e8c4c1506c
source_file: docs/help/en/user_manual/groups/member_management/index.md
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-17'
---

<!-- translation-section: introduction -->

# 멤버 관리

그룹 페이지의 **멤버** 탭에서 멤버 디렉터리를 보고, 사람을 필터링하고 검색하며, 멤버십 설정을 관리할 수 있습니다.

- **[역할 및 권한](/en/user_manual/groups/settings/permissions):** 멤버의 작업 메뉴에서 **관리자**, **모더레이터**, 또는 **멤버**를 지정하고 각 역할이 할 수 있는 작업을 비교해 보세요.
- **[사람 초대하기](/en/user_manual/groups/inviting_people):** 이메일이나 공유 가능한 링크로 새 멤버를 초대하고, 대기 중인 초대를 다시 보내고, 가입 요청을 검토하세요.
- **[대리 투표자](/en/user_manual/groups/delegated_voters):** 멤버를 대리인으로 지정하여 투표 대상으로 초대할 수 있도록 하세요.
- **[가중 투표](/en/user_manual/polls/weighted_voting):** **투표 가중치 편집**을 사용하여 멤버의 기본 투표 가중치를 설정하세요.
- **직함, 이메일 및 제외:** 아래 작업을 사용하여 멤버의 직함을 설정하거나, 이메일 주소로 검색하거나, 그룹에서 멤버를 제외하세요.

![Oatmilk Cooperative 멤버 페이지의 멤버 작업 메뉴](member_management.png)

<!-- translation-section: administering-your-group -->

## 그룹 관리

Loomio 그룹에는 **그룹 관리자**, **모더레이터**, **멤버**의 세 가지 역할이 있습니다. 각 역할이 할 수 있는 작업의 전체 비교는 [역할 및 권한](/en/user_manual/groups/settings/permissions)을 참조하세요.

그룹 관리자는 멤버를 추가하거나 제외하고, 멤버 권한을 관리하고, 그룹 공개 범위 설정을 변경하고, 구독을 관리하고, 멤버의 이메일 주소를 확인하고, 그룹 데이터를 내보낼 수 있습니다. 모더레이터는 그룹 관리 권한 없이도 스레드와 투표를 시작하고 그룹 내 모든 스레드나 댓글을 관리할 수 있습니다.

그룹을 만든 사람은 기본적으로 그룹 관리자가 됩니다. 항상 그룹을 관리할 사람이 있도록 그룹 관리자를 두 명 이상 두는 것을 권장합니다. 그룹 관리자와 모더레이터 수에는 제한이 없습니다.

멤버의 역할을 변경하려면 **멤버** 탭에서 해당 멤버의 이름 옆에 있는 작업 메뉴를 열고 **멤버**, **모더레이터**, 또는 **관리자**를 선택하세요.

![멤버 메뉴의 관리자 지정 항목](member_make_admin.png)

<!-- translation-section: managing-subgroups -->

## 하위 그룹 관리

상위 그룹의 그룹 관리자는 비밀 하위 그룹을 제외한 모든 하위 그룹에 가입한 후 자신을 해당 하위 그룹의 그룹 관리자로 지정할 수 있습니다.

하위 그룹 페이지에서 **그룹 가입**을 선택하세요.

![Oatmilk Cooperative 비공개 하위 그룹의 그룹 가입 버튼](member_join_subgroup.png)

하위 그룹의 멤버가 되면 해당 하위 그룹의 **멤버** 탭에서 본인의 이름 옆에 있는 작업 메뉴를 열고 **관리자**를 선택하세요.

>[!Note]
>이 권한은 [**비밀** 하위 그룹](/en/user_manual/groups/subgroups#permissions)에는 적용되지 않습니다.

<!-- translation-section: removing-members -->

## 멤버 제외

그룹 관리자는 그룹의 모든 사람을 제외할 수 있습니다. 멤버를 초대하고 가입 요청을 승인할 권한이 있는 모더레이터도 일반 멤버를 제외하고 대기 중인 초대를 취소할 수 있지만, 그룹 관리자나 모더레이터는 그룹 관리자만 제외할 수 있습니다.

멤버를 제외하려면 해당 멤버의 이름 옆에 있는 작업 메뉴를 열고 **그룹에서 제외**를 선택하세요.

![멤버 메뉴의 그룹에서 제외 항목](member_remove.png)

그룹에서 제외되면 다음과 같은 변화가 생깁니다.

- 해당 멤버는 그룹과 하위 그룹에 접근할 수 없으며, 그룹 알림을 더 이상 받지 않습니다.
- 기존 댓글과 행사한 표는 그대로 유지됩니다.
- 비공개 투표는 해당 멤버의 대시보드와 투표 목록에서 사라집니다. 공개 투표는 계속 읽을 수 있지만, 다시 초대받기 전까지 투표할 수 없습니다. 투표가 마감된 상태에서 그룹을 탈퇴한 경우에도 해당 투표를 다시 열면 투표 권한이 유지되지 않습니다.

제외한 멤버는 나중에 다시 추가할 수 있습니다. 다시 가입하면 접근 권한과 진행 중인 투표에서 행사한 기존 표가 복원됩니다.

<!-- translation-section: leaving-group -->

## 그룹 탈퇴

그룹에서 탈퇴하려면 그룹 페이지에서 **설정**을 열고 **그룹 탈퇴**를 선택하세요.

탈퇴하면 그룹 관리자가 그룹에서 제외했을 때와 마찬가지로 그룹 및 하위 그룹 접근 권한이 사라집니다.

![Oatmilk Cooperative 설정 페이지의 그룹 탈퇴 항목](member_leave_group.png)

<!-- translation-section: set-title -->

## 직함 설정

멤버의 직함은 그룹 내 역할이나 대표하는 조직을 나타냅니다. 본인이나 그룹 관리자는 **멤버** 탭에서 본인의 이름 옆에 있는 작업 메뉴의 **직함 설정**을 선택해 직함을 설정하거나 변경할 수 있습니다.

![멤버 메뉴의 직함 설정 항목](member_set_title.png)

하위 그룹마다 서로 다른 직함을 사용할 수 있습니다.

<!-- translation-section: member-email-addresses -->

## 멤버 이메일 주소

그룹 관리자만 멤버의 이메일 주소를 볼 수 있습니다.

그룹과 하위 그룹에 속한 모든 멤버의 이메일 주소를 확인하려면 [그룹 데이터를 내보내어](/en/user_manual/groups/data_export) CSV 파일로 저장한 다음 Microsoft Excel이나 Google 스프레드시트에서 여세요.

**멤버** 탭에서 이메일 주소로 멤버를 검색하여 특정 멤버를 찾고 관리할 수도 있습니다.
