<!-- translation-section: introduction -->

# Roles and permissions

Groups have three membership roles: **group admin**, **moderator**, and **member**. Roles and permissions work together so you can share facilitation and moderation duties without giving everyone full administrative control.

<!-- translation-section: group-admin -->

## Group admin

Group admins have full control over the group, including its profile, privacy, permissions, subscriptions, member roles, removing admins or moderators, member directory email addresses, vote weights, chatbots, data export, and deletion. Group admins can also perform every action available to moderators and members.

We recommend having at least two group admins so someone can always manage the group.

<!-- translation-section: moderator -->

## Moderator

Moderators facilitate day-to-day discussions and decision making across the group. A moderator has **thread admin** permissions on every thread and poll in the group, and can always start threads, start polls, send announcements, invite guests, create tags, and create templates—even when those permissions are turned off for regular members.

Moderators cannot change group settings or permissions, change other people's roles, remove group admins or other moderators, view member email addresses in the directory, set group vote weights, manage billing, or export or delete the group. Most content removal actions in threads and polls discard items rather than erasing them permanently, keeping moderation low-risk.

By default, only group admins can invite new members, approve join requests, and remove members. Group admins can allow moderators (or all members) to handle invitations and join requests in the permission settings below; when moderators have this permission, they can also remove regular members and cancel pending invitations.

If you only want someone to manage a single discussion or poll rather than the whole group, make them a **thread admin** on that thread instead of a group moderator.

<!-- translation-section: member -->

## Member

Members participate in discussions, comments, and polls. What members can create or manage—such as starting threads, starting polls, editing discussions, or sending announcements—is controlled by the permission settings below.

<!-- translation-section: comparing-roles -->

## Comparing roles

| Capability | Group admin | Moderator | Member |
| --- | --- | --- | --- |
| Manage group settings, privacy, permissions, roles, billing, chatbots, vote weights, or export and delete the group | Always | No | No |
| Remove group admins or moderators | Always | No | No |
| Remove regular members and cancel pending invitations | Always | When allowed to invite members | Own invitations only |
| Invite members and approve join requests | Always | Configurable below | Configurable below |
| Moderate any thread, comment, or poll in the group (thread admin everywhere) | Always | Always | Own threads only |
| Start threads and polls, announce, add guests, create tags and templates | Always | Always | Configurable below |
| Read, comment, and vote in group threads and polls | Yes | Yes | Yes |

<!-- translation-section: group-permissions -->

## Group permissions

On the group page, open **Settings** and choose **Permissions** to control who can invite members, what regular members can do, and (for non-secret groups) whether non-members can start discussions.

![Group permission settings](group_group_settings_permissions.png)

Use **Who can invite members and approve requests** to choose whether invitations and join requests are handled by **All members**, **Moderators and group admins**, or **Group admins only**. When moderators are allowed to invite members, they can also remove regular members and cancel pending invitations (only group admins can remove group admins or moderators).

Other permissions control whether regular members can:

- Invite guests
- Send announcements
- Create subgroups
- Start and manage discussions
- Create and manage tags
- Edit or delete comments where the setting permits
- Start proposals and polls
- Create discussion and poll templates

For non-secret groups, group admins can also allow non-members to start discussions. A non-member who starts a discussion becomes a guest on that thread, but does not become a group member or gain access to other private discussions.

The **Admins can edit members' comments** setting lets group admins edit content written by members. Turn this on only if your group has agreed that group admins should be able to change members' comments.

<!-- translation-section: changing-roles -->

## Changing a member's role

To change someone's role, open the **Members** tab on the group page, open the actions menu beside their name, and choose **Admin**, **Moderator**, or **Member** under **Role**.

Group admins and moderators can also open their own actions menu to step down to a lower role. In a non-secret subgroup, a parent group admin who joins the subgroup can open their own actions menu and select **Admin** to become a subgroup admin.
