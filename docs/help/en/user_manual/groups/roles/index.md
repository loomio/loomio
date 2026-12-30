<!-- translation-section: introduction -->

# Group roles

Groups have three membership roles: **group admin**, **moderator**, and **member**. Individual discussions and polls can also involve **thread admins** (who manage a single thread) and **guests** (non-members invited to a specific thread or poll). Roles let you share facilitation and moderation responsibilities without giving everyone full administrative control over the group.

Use [Group permissions](/en/user_manual/groups/settings/permissions) alongside roles to configure what regular members can do and whether moderators can manage membership.

<!-- translation-section: group-admin -->

## Group admin

Group admins have full control over the group: profile, privacy, permissions, features, subscriptions, roles, member removal, member directory email addresses, vote weights, delegated voters, subgroups, chat integrations, data export, and group deletion. Parent-group admins also manage the organization's category tags.

Group admins also have all moderator and thread admin capabilities on every thread and poll in the group. We recommend having at least two group admins so someone can always manage the group.

<!-- translation-section: moderator -->

## Moderator

Moderators handle day-to-day facilitation and moderation across the group. They have **thread admin** access on every thread and poll in the group, and can always start discussions and polls, notify everyone in the group, invite guests (when the group's plan supports guests), create tags while tagging items, and create, edit, hide, or delete custom discussion and poll templates—even when those permissions are turned off for members.

Moderators cannot edit group settings, privacy, permissions, roles, subscriptions, delegated voters, vote weights, or chat integrations; view member email addresses; resend pending invitations or view invitation delivery history; export or delete the group; reorder templates or hide built-in default poll templates; or rename, recolor, merge, or delete category tags. Moderators also cannot create subgroups unless [Members can create subgroups](/en/user_manual/groups/settings/permissions#members-can-create-subgroups) is enabled, and parent-group moderators have no elevated access in subgroups.

Moderators can discard, restore, or permanently delete any comment in an unlocked thread. They can edit another person's comment only when [Admins can edit members' comments](/en/user_manual/groups/settings/permissions#admins-can-edit-members-comments) is enabled.

Under [Who can invite members and approve requests](/en/user_manual/groups/settings/permissions#who-can-invite-members-and-approve-requests), group admins can also allow moderators to invite people, review join requests, remove regular members, and cancel pending invitations. Only group admins can remove group admins or other moderators.

<!-- translation-section: member -->

## Member

Members read, comment, and vote in group threads and polls. Use [Group permissions](/en/user_manual/groups/settings/permissions) to control what members can create or manage, such as starting discussions, starting polls, notifying everyone in the group, inviting guests, or creating tags and templates.

<!-- translation-section: thread-admin -->

## Thread admin

A **thread admin** manages a single discussion or poll without holding a group-wide role. Starting a thread makes you a thread admin on that thread, and group admins, moderators, or existing thread admins can promote other participants to thread admin from the thread's member list.

Thread admins can change thread settings, pin, move, lock, unlock, or delete that thread, move items between threads they administer, remove guests, manage polls in the thread, and discard, restore, or permanently delete comments in it (and edit other people's comments when [Admins can edit members' comments](/en/user_manual/groups/settings/permissions#admins-can-edit-members-comments) is enabled).

If you only want someone to facilitate a specific discussion or poll rather than the whole group, make them a thread admin on that thread instead of a moderator.

<!-- translation-section: guest -->

## Guest

A **guest** is someone outside the group who is invited to a specific discussion or poll—or who starts a discussion when [Non-members can start discussions](/en/user_manual/groups/settings/permissions#non-members-can-start-discussions) is enabled. Inviting guests to a group thread or poll requires a plan that supports guest access and depends on [Members can invite guests](/en/user_manual/groups/settings/permissions#members-can-invite-guests).

Guests can read the thread (including earlier comments), post comments and replies, and vote in polls they are invited to (including open polls set to issue votes to new thread members). Their ability to edit or permanently delete their own comments follows the group's comment permissions.

Guests do not become group members, cannot see other private threads or the group's member directory, and cannot invite people, notify the whole group, create tags, or start polls (unless made a thread admin on that thread). Group admins, moderators, and thread admins can remove a guest from a thread at any time. See [Inviting people to a discussion](/en/user_manual/discussions/inviting_people#what-guests-can-do).

<!-- translation-section: comparing-roles -->

## Comparing roles

| Capability | Group admin | Moderator | Member | Guest |
| --- | --- | --- | --- | --- |
| Edit group settings, roles, billing, vote weights, delegates, chat integrations, or export and delete the group | Always | No | No | No |
| Rename, recolor, merge, or delete category tags | Parent-group admin | No | No | No |
| Create subgroups | Always | Configurable in [Group permissions](/en/user_manual/groups/settings/permissions#members-can-create-subgroups) | Configurable in [Group permissions](/en/user_manual/groups/settings/permissions#members-can-create-subgroups) | No |
| Remove group admins or moderators | Always | No | No | No |
| Remove regular members and cancel pending invitations | Always | When allowed to invite members | Own pending invitations only | No |
| Invite members and review join requests | Always | Configurable in [Group permissions](/en/user_manual/groups/settings/permissions#who-can-invite-members-and-approve-requests) | Configurable in [Group permissions](/en/user_manual/groups/settings/permissions#who-can-invite-members-and-approve-requests) | No |
| Pin, move, lock, or delete threads, manage polls, and discard or delete comments | Always | Always | Thread admins only (including threads you start) | Thread admins only |
| Edit another person's comments | When [Admins can edit members' comments](/en/user_manual/groups/settings/permissions#admins-can-edit-members-comments) is on | When [Admins can edit members' comments](/en/user_manual/groups/settings/permissions#admins-can-edit-members-comments) is on | Thread admins only, when setting is on | Thread admins only, when setting is on |
| Start threads and polls, notify everyone in the group, invite guests, create tags and custom templates | Always | Always | Configurable in [Group permissions](/en/user_manual/groups/settings/permissions) | No (except polls if thread admin) |
| Read, comment, and vote | All group threads and polls | All group threads and polls | All group threads and polls | Invited threads and polls only |

<!-- translation-section: changing-roles -->

## Changing a member's role

To change someone's role, open the **Members** tab on the group page, select one or more members by clicking their avatars, and choose **Role → Admin**, **Moderator**, or **Member**. A group must keep at least one group admin.

Group admins and moderators can also select their own avatar and open **Role** to step down to a lower role. In a non-secret subgroup, a parent-group admin who joins the subgroup can select their own avatar and choose **Role → Admin** to become a subgroup admin.
