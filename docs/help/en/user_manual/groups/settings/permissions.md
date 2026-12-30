<!-- translation-section: introduction -->

# Group permissions

Group permissions control who can invite members, what members can create or manage, and (for non-secret groups) whether non-members can start discussions. On the group page, open **Settings** and choose **Permissions**.

![Group permission settings](group_group_settings_permissions.png)

Group admins always keep full management access, and moderators always keep facilitation and thread-moderation access. See [Group roles](/en/user_manual/groups/roles) to compare **group admin**, **moderator**, **member**, **thread admin**, and **guest** roles.

<!-- translation-section: who-can-invite-members-and-approve-requests -->

## Who can invite members and approve requests

Controls who can invite new people to join the group, share or reset the reusable group invitation link, and approve, decline, or ignore join requests:

- **Group admins only:** Only group admins can invite members and review join requests.
- **Moderators and group admins:** Moderators can also invite members, review join requests, remove regular members, and cancel any pending invitation. Only group admins can remove group admins or other moderators, resend pending invitations, or view invitation delivery history.
- **All members:** Any member can invite new people, review join requests, and cancel pending invitations they sent. Moderators can also remove regular members and cancel any pending invitation.

See [Members](/en/user_manual/groups/member_management) for invitation and join-request workflows.

<!-- translation-section: members-can-invite-guests -->

## Members can invite guests

Allows members to invite people outside the group as guests to specific discussions or polls when the group's plan supports guest access. Guests can participate only in the threads or polls they are invited to and cannot see other private discussions in the group.

Group admins and moderators can always invite guests when the plan supports it. See [Guest](/en/user_manual/groups/roles#guest) and [Inviting people to a discussion](/en/user_manual/discussions/inviting_people#what-guests-can-do).

<!-- translation-section: members-can-notify-everyone-in-the-group -->

## Members can notify everyone in the group

Allows members to notify everyone in the group when starting or editing a discussion, using **Invite people** on a thread, or `@mentioning` the group in a comment. Group admins and moderators can always notify the group.

This setting does not apply to polls: anyone who can start a poll can invite and notify voters on that poll.

<!-- translation-section: members-can-create-subgroups -->

## Members can create subgroups

Available in parent groups only. Allows members and moderators to create new subgroups under the parent group and become group admins of the subgroups they create. When turned off, only parent-group admins can create subgroups. See [Subgroups](/en/user_manual/groups/subgroups).

<!-- translation-section: members-can-start-new-discussions -->

## Members can start new discussions

Allows members to start new discussions in the group and move threads into the group from elsewhere. When turned off, only group admins and moderators can start new discussions, while members can still read, comment, and vote in existing threads.

<!-- translation-section: non-members-can-start-discussions -->

## Non-members can start discussions

Available in Open and Closed groups only (unavailable for Secret groups). Allows signed-in Loomio users outside the group to start a discussion using one of the group's discussion templates. The submitter joins that thread as a guest without becoming a group member or gaining access to other private discussions. See [Collect private submissions](/en/user_manual/discussions/private_submissions).

<!-- translation-section: members-can-manage-discussions-and-comments -->

## Members can manage discussions and comments

Allows members to edit the title and context of any unlocked discussion in the group, apply or remove category tags on any thread, comment, poll, or outcome, and share or edit outcomes on closed polls.

Pinning, moving, locking, unlocking, or deleting threads, changing thread settings, moving items between threads, and discarding or deleting other people's comments remain restricted to group admins, moderators, and [thread admins](/en/user_manual/groups/roles#thread-admin).

<!-- translation-section: members-can-create-tags -->

## Members can create tags

Allows members to create new category tags when tagging threads, polls, outcomes, or comments. When turned off, members can only apply existing organization tags and default tags from the group's templates, while group admins and moderators can still create tags while tagging.

Renaming, recoloring, merging, and deleting organization tags is always restricted to parent-group admins. See [Category tags](/en/user_manual/discussions/tags).

<!-- translation-section: members-can-edit-their-own-comments -->

## Members can edit their own comments

Allows members to edit their own comments in unlocked threads at any time, keeping a revision history of each change. Turn this off if your group wants comments to stay unaltered after posting. See [Comments](/en/user_manual/discussions/comments#edit-a-comment-and-view-changes).

<!-- translation-section: members-can-delete-their-own-comments -->

## Members can delete their own comments

Allows members to permanently delete their own discarded comments when no one has replied to them. Even when turned off, members can still discard and restore their own comments, and group admins, moderators, and thread admins can permanently delete any discarded comment without replies. See [Comments](/en/user_manual/discussions/comments#discard-restore-or-delete-a-comment).

<!-- translation-section: members-can-start-polls -->

## Members can start polls

Allows members to start proposals and polls inside group discussions or directly in the group. Group admins, moderators, and thread admins (within their threads) can always start polls.

<!-- translation-section: members-can-create-templates -->

## Members can create templates

Allows members to create discussion and poll templates—including saving an existing discussion or poll as a template—and to edit, hide, or delete templates they authored. Group admins and moderators can always create and manage custom templates, while only group admins can reorder templates or hide built-in default poll templates. See [Discussion templates](/en/user_manual/discussions/templates) and [Poll templates](/en/user_manual/polls/poll_templates).

<!-- translation-section: admins-can-edit-members-comments -->

## Admins can edit members' comments

Allows group admins, moderators, and thread admins to edit comments written by other people in unlocked threads, with every change recorded in the comment's edit history. Turn this off if your group agrees that only the original author should be able to edit their comment text.

Even when turned off, group admins, moderators, and thread admins can still discard, restore, or delete comments.

<!-- translation-section: parent-group-members-can-see-private-threads -->

## Parent group members can see private threads

Available in subgroups with **Closed** or **Visible to parent group** privacy. Allows members of the parent group to read the subgroup's private threads and polls without joining the subgroup. Parent-group readers do not become subgroup members and do not gain commenting or voting rights unless invited. See [Subgroups](/en/user_manual/groups/subgroups#permissions).
