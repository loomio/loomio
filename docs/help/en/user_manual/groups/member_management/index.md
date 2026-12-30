<!-- translation-section: introduction -->

# Members

The **Members** tab on your group page is where you view and search the member directory, invite new people, review join requests, and manage membership.

- **[Group roles](/en/user_manual/groups/roles):** Select one or more members on the **Members** tab and use **Role** to assign **Admin**, **Moderator**, or **Member**, and compare what each role can do.
- **[Group permissions](/en/user_manual/groups/settings/permissions):** Control who can invite members, review join requests, and create or manage group content.
- **[Delegated voters](/en/user_manual/groups/delegated_voters):** Mark members as delegates so they can be invited as a voting audience.
- **[Weighted voting](/en/user_manual/polls/weighted_voting):** Use **Edit vote weights** to set default vote weights for members.

Click a member's row on the **Members** tab to view their profile, or select their avatar to reveal checkboxes and the action toolbar. You can act on a single person, select several people, or extend a full-page selection to all matching members under the current filters. Role, title, and delegate changes include an **Undo** button in the confirmation banner.

![Member selection toolbar on the All Hands Sailing Club members page](member_management.png)

<!-- translation-section: send-invitations-via-email -->

## Send invitations via email

Select **Invite** on the **Members** tab (or on the **Members** card on the group page) to send an email with a single-use invitation link. The recipient can join with an existing Loomio account or create a new one.

![Email invitation form with recipient addresses, subgroup checkboxes, and invitation message](group_invite_email.png)

<!-- translation-section: invite-many-at-once -->

### Invite many at once

You can invite up to 100 people at once by entering or pasting email addresses separated by commas or spaces.

When inviting people to a group in an organization, you can also select the parent group or related subgroups you belong to. Expand a selected group into individual people to remove anyone you do not want to invite. People who are already members are excluded automatically.

>[!Tip]
>You can copy a column of email addresses from Google Sheets or Microsoft Excel and paste it directly into the invitation field.

When you select **Invite**, Loomio sends each address a unique, single-use invitation link in your current language.

<!-- translation-section: invite-people-to-subgroups -->

### Invite people to subgroups

When inviting people to a parent group, you can add them to one or more subgroups at the same time. Check the subgroups you want them to join when they accept the invitation.

<!-- translation-section: share-a-link-to-your-group -->

## Share a link to your group

Select **Share** to generate a reusable invitation link for a newsletter, chat channel, email, or website. Turn on **Include intro message** to copy a short message along with the link.

![Shareable invitation link modal with reusable link and copy button](group_invite_sharable_link.png)

To stop people from joining with an existing link, select **Reset the link**. This invalidates the old link and creates a new one.

<!-- translation-section: request-to-join-group -->

## Request to join group

People can request to join an Open or Closed group from its group URL, such as `https://www.loomio.com/group-name`. Visitors see the public group details and select **Join group** to answer the joining prompt and submit their request.

The joining prompt lets applicants introduce themselves and explain why they want to join.

![Request to join form with an applicant introducing themselves to All Hands Sailing Club](group_request_to_join.png)

Under [Group privacy](/en/user_manual/groups/settings/privacy#how-people-join), choose **Request to join** to require review of membership requests. You can also customize the joining prompt in group settings.

<!-- translation-section: review-membership-requests -->

### Review membership requests

Group admins—and moderators or members allowed under [Who can invite members and approve requests](/en/user_manual/groups/settings/permissions#who-can-invite-members-and-approve-requests)—can review requests under **Membership requests** on the **Members** tab. Select one or more pending requests to open the action toolbar (or use the select button above the list).

![Membership requests panel highlighting the Approve, Decline, and Ignore toolbar](group_review_request_to_join.png)

From the toolbar, you can:

- **Approve** to add the applicant as a member and notify them.
- **Decline** to send a shared explanation by email and notification; the applicant can submit a new request later.
- **Ignore** to close the request without notifying the applicant or allowing another request (with an **Undo** option in the confirmation banner).

<!-- translation-section: managing-invitations -->

## Managing invitations

Open the filter menu on the **Members** tab and select **Invitations** to see pending invitations. Select one or more pending invitations by clicking their avatars to manage them from the action toolbar.

![Pending invitation toolbar showing resend, role, title, history, and remove options](group_invite_actions.png)

You can also assign a role or set a title (for example, "Race Officer") before someone accepts.

<!-- translation-section: invitation-notification-history -->

### Invitation delivery history

If someone does not receive their invitation email, a group admin can check its delivery status. Select that person's avatar on the **Members** tab and choose **History** to see when invitations were sent and any recorded delivery problems.

<!-- translation-section: re-send-invitations -->

### Resend invitations

If people lost or missed their invitation email, select one or more pending invitations on the **Members** tab and choose **Resend**.

<!-- translation-section: cancelling-invitations -->

### Canceling invitations

If you entered the wrong email address or no longer want to invite someone, select one or more pending invitations on the **Members** tab and choose **Remove**.

<!-- translation-section: set-title -->

## Set title

A member's title shows their role in the group or the organization they represent. Select your avatar on the **Members** tab and choose **Set title** to update your own title. Group admins can select one or more members and choose **Set title** to set or clear titles for multiple people at once.

![Set title modal showing a member's role title in All Hands Sailing Club](member_set_title_modal.png)

You can have different titles in different subgroups.

<!-- translation-section: member-email-addresses -->

## Member email addresses

Only group admins can see member email addresses.

To review all member email addresses across the group and its subgroups, [export the group data](/en/user_manual/groups/data_export) as a CSV file and open it in Microsoft Excel or Google Sheets.

You can also search for members by email address on the **Members** tab to find and manage a specific person.

<!-- translation-section: removing-members -->

## Removing members

Group admins can remove anyone from the group. Moderators who have permission under [Who can invite members and approve requests](/en/user_manual/groups/settings/permissions#who-can-invite-members-and-approve-requests) can also remove regular members and cancel pending invitations, but only group admins can remove group admins or moderators.

To remove one or more people, select their avatars on the **Members** tab and choose **Remove**. In a parent group with subgroups, you can also select accepted members and choose **Add to subgroup** to add them to a subgroup together.

When removed from a group:

- The person loses access to the group and its subgroups, and stops receiving group notifications.
- Their existing comments and votes remain in place.
- Private polls disappear from their dashboard and voting list. Public polls remain readable, but they cannot vote unless invited back. Leaving while a poll is closed does not preserve voting rights if it is reopened.

You can add removed members back later. Rejoining restores their access and existing votes in active polls.

<!-- translation-section: leaving-group -->

## Leaving a group

To leave a group, open **Settings** on the group page and select **Leave group**.

Leaving has the same effect on group and subgroup access as being removed by a group admin.
