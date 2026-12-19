<!-- translation-section: introduction -->

# Roles and permissions

Groups have three roles: **admin**, **moderator**, and **member**.

<!-- translation-section: group-admin -->

## Admin

Admins have full control over the group: settings, privacy, permissions, roles, subscriptions, member directory emails, vote weights, chatbots, data export, and deletion.

We recommend having at least two admins so someone can always manage the group.

<!-- translation-section: moderator -->

## Moderator

Moderators can always start threads and polls, send announcements, invite guests, create tags and templates, and edit, move, pin, close, or remove any thread, comment, or poll in the group—even when those permissions are turned off for members.

Moderators cannot edit group settings, view member email addresses, set vote weights, manage billing, export or delete the group, or make other people admins or moderators.

Under **Permissions** below, admins can also allow moderators to invite people, review join requests, and remove members. Only admins can remove admins or other moderators.

<!-- translation-section: member -->

## Member

Members read, comment, and vote in group threads and polls. Use the permission settings below to control what members can create or manage.

<!-- translation-section: comparing-roles -->

## Comparing roles

| Capability | Admin | Moderator | Member |
| --- | --- | --- | --- |
| Edit group settings, roles, billing, vote weights, chatbots, or export and delete the group | Always | No | No |
| Remove admins or moderators | Always | No | No |
| Remove members and cancel pending invitations | Always | When allowed to invite members | Own invitations only |
| Invite members and approve join requests | Always | Configurable below | Configurable below |
| Edit, move, pin, close, or remove any thread, comment, or poll | Always | Always | Own threads only |
| Start threads and polls, announce, invite guests, create tags and templates | Always | Always | Configurable below |
| Read, comment, and vote in group threads and polls | Yes | Yes | Yes |

<!-- translation-section: group-permissions -->

## Group permissions

On the group page, open **Settings** and choose **Permissions** to control who can invite members, what members can do, and (for non-secret groups) whether non-members can start discussions.

![Group permission settings](group_group_settings_permissions.png)

Use **Who can invite members and approve requests** to choose whether invitations and join requests are handled by **All members**, **Moderators and group admins**, or **Group admins only**. When moderators are allowed to invite members, they can also remove members and cancel pending invitations (only admins can remove admins or moderators).

Other permissions control whether members can:

- Invite guests
- Notify everyone in the group about a thread or by `@mentioning` the group (poll authors can always invite and notify voters on polls they start)
- Create subgroups
- Start and manage discussions
- Create and manage tags
- Edit or delete comments where the setting permits
- Start proposals and polls
- Create discussion and poll templates

For non-secret groups, admins can also allow non-members to start discussions. A non-member who starts a discussion becomes a guest on that thread, but does not become a group member or gain access to other private discussions.

The **Admins can edit members' comments** setting lets admins edit content written by members. Turn this on only if your group has agreed that admins should be able to change members' comments.

<!-- translation-section: changing-roles -->

## Changing a member's role

To change someone's role, open the **Members** tab on the group page, select one or more members by clicking their avatars, and choose **Role → Admin**, **Moderator**, or **Member**. A group must keep at least one admin.

Admins and moderators can also select their own avatar and open **Role** to step down to a lower role. In a non-secret subgroup, a parent group admin who joins the subgroup can select their own avatar and choose **Role → Admin** to become a subgroup admin.
