---
sections:
  introduction: 49a0477eb751de0d
  add-a-subgroup: 8a631b3b657f6deb
  subgroup-settings: 737225cc4bebe7e8
  privacy: 07ec94be54263e88
  permissions: f1ac4d6f3caafbf5
  find-subgroups: 227cfafaa888bf28
  invite-to-a-subgroup: 62cbfc6751a7c65a
  simultaneously-invite-people-to-subgroups-and-parent-group: 34753576900578d3
  administer-a-subgroup: cc226f28a97b90cf
  delete-a-subgroup: 4cc93cd908d342b9
generated:
  introduction: 0fc8ec9a51535804
  add-a-subgroup: 919d75dcbf8bdcf1
  subgroup-settings: e930404d0f6aa343
  privacy: 56e06409f7e1a755
  permissions: 1933c5538d0007fa
  find-subgroups: 0ed0080f1cd22cdd
  invite-to-a-subgroup: efe56cd9e124d116
  simultaneously-invite-people-to-subgroups-and-parent-group: ca07c7b03fed95d7
  administer-a-subgroup: 2765fc8bd0cd5807
  delete-a-subgroup: a51c428f5cc025aa
title: 하위 그룹
title_source: 9f81e728f70cae3e
title_generated: 34581ed54e06ef7d
source_revision: e644eea096d1edab6d0ad75029c649f2f098772c
source_file: docs/help/en/user_manual/groups/subgroups/index.md
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-30'
---

<!-- translation-section: introduction -->

# 하위 그룹

하위 그룹은 위원회, 이사회, 실무 팀에 상위 그룹 내 전용 공간을 제공합니다. 팀에 별도의 멤버 목록이나 공개 범위 경계가 필요할 때 **하위 그룹**을 사용하세요. 그룹의 모든 멤버가 볼 수 있는 주제를 정리할 때는 [카테고리 태그](/en/user_manual/discussions/tags)를, 모두가 함께 토론하되 일부만 투표해야 할 때는 [위임 투표자](/en/user_manual/groups/delegated_voters)를 사용하세요.

하위 그룹은 일반 그룹과 같은 방식으로 작동하며, 기능과 설정도 대부분 같습니다. 상위 그룹에 속하지 않아도 이사회와 같은 하위 그룹에 속할 수 있습니다.

<!-- translation-section: add-a-subgroup -->

## 하위 그룹 추가

>[!Note]
>하위 그룹을 추가할 수 있는 사람은 상위 그룹의 [권한 설정](/en/user_manual/groups/settings/permissions#members-can-create-subgroups)으로 정합니다. 기본적으로 상위 그룹 관리자만 하위 그룹을 만들 수 있습니다.

하위 그룹을 만들려면 상위 그룹 페이지를 열고 사이드바에서 **새 하위 그룹**을 선택한 다음, 이름을 입력하고 공개 범위를 선택한 뒤 **하위 그룹 만들기**를 선택하세요.

![Race and Safety Team의 새 하위 그룹 양식](subgroups_new.png)

하위 그룹이 준비되면 가입할 [사람들을 초대하세요](/en/user_manual/groups/member_management). 하위 그룹 페이지의 **설정**에서 하위 그룹의 [프로필](/en/user_manual/groups/settings/profile), [공개 범위](/en/user_manual/groups/settings/privacy), [권한](/en/user_manual/groups/settings/permissions)을 변경할 수 있으며, **멤버** 탭에서 [역할](/en/user_manual/groups/roles)을 지정할 수 있습니다.

<!-- translation-section: subgroup-settings -->

## 하위 그룹 설정

<!-- translation-section: privacy -->

### 공개 범위

하위 그룹은 상위 그룹과 동일한 공개 범위 및 가입 옵션을 지원하며(자세한 정의는 [그룹 공개 범위](/en/user_manual/groups/settings/privacy) 참고), 하위 그룹 전용 옵션인 **상위 그룹에 공개**도 제공합니다. 이 옵션에서는 상위 그룹 멤버가 하위 그룹을 찾을 수 있지만 스레드는 하위 그룹 멤버와 초대받은 게스트에게만 비공개로 유지됩니다.

상위 그룹이 비공개인 경우 하위 그룹은 **상위 그룹에 공개** 또는 **비밀**로만 설정할 수 있습니다. **설정 → 공개 범위**에서 언제든지 하위 그룹의 공개 범위나 가입 규칙을 변경할 수 있습니다.

<!-- translation-section: permissions -->

### 권한

상위 그룹 멤버가 하위 그룹에 가입하지 않고도 하위 그룹의 스레드를 읽을 수 있도록 하려면 **권한**에서 [상위 그룹 멤버가 비공개 스레드를 볼 수 있습니다](/en/user_manual/groups/settings/permissions#parent-group-members-can-see-private-threads)를 활성화하세요. 이 권한으로 스레드를 읽는 사람에게는 투표권이나 하위 그룹 멤버 자격이 부여되지 않습니다.

![상위 그룹 멤버가 하위 그룹의 비공개 스레드를 볼 수 있도록 하는 설정](subgroups_private_threads_settings.png)

<!-- translation-section: find-subgroups -->

## 하위 그룹 찾기

사이드바에서 상위 그룹 이름을 선택하면 해당 그룹의 하위 그룹을 볼 수 있습니다. 상위 그룹의 **스레드**, **투표**, **멤버**, **파일**, **할 일**, **북마크** 페이지에서 **하위 그룹** 필터를 사용해 **이 그룹만**, **내 하위 그룹**, **모든 하위 그룹** 중에서 표시 범위를 선택하거나 특정 하위 그룹으로 바로 이동하세요.

![사이드바에 표시된 All Hands Sailing Club의 하위 그룹 목록](subgroups_find_subgroups.png)

<!-- translation-section: invite-to-a-subgroup -->

## 하위 그룹에 초대

상위 그룹에 초대하는 것과 같은 방법으로 [하위 그룹에 사람들을 초대할 수 있습니다](/en/user_manual/groups/member_management). 초대할 사람이 이미 상위 그룹이나 본인이 속한 다른 하위 그룹의 멤버라면, 이름을 입력하거나 해당 그룹을 선택한 다음 개별 사람들로 펼쳐 초대하지 않을 사람을 제외하세요.

<!-- translation-section: simultaneously-invite-people-to-subgroups-and-parent-group -->

### 하위 그룹과 상위 그룹에 동시에 초대

상위 그룹의 **멤버** 탭에서 **초대**를 선택할 때, 초대받은 사람들이 동시에 가입할 하위 그룹의 체크박스를 선택하세요.

![초대 양식에서 상위 그룹과 하위 그룹 선택](group_invite_email_subgroups.png)

<!-- translation-section: administer-a-subgroup -->

## 하위 그룹 관리

하위 그룹에는 상위 그룹의 그룹 관리자와 별도로 자체 그룹 관리자를 둘 수 있습니다.

상위 그룹 관리자는 비밀이 아닌 모든 하위 그룹에 가입하여 자신을 해당 하위 그룹의 그룹 관리자로 지정할 수 있습니다. 하위 그룹 페이지에서 **그룹 가입**을 선택한 다음, **멤버** 탭에서 본인 아바타를 선택하고 **역할 → 관리자**를 선택하세요.

>[!Note]
>이 기능은 [**비밀** 하위 그룹](#privacy)에는 적용되지 않습니다.

<!-- translation-section: delete-a-subgroup -->

## 하위 그룹 삭제

그룹 관리자는 [그룹을 삭제](/en/user_manual/groups/deleting_your_group)하는 것과 같은 방법으로 하위 그룹을 삭제할 수 있습니다. 삭제하기 전에 상위 그룹 페이지가 아닌 하위 그룹 페이지에 있는지 확인하세요.
