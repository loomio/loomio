<!-- translation-section: introduction -->

# Manage voters

Choose who can vote in step 2 (**Voters**) when creating a proposal or poll, and reopen **Manage voters** on the poll at any time afterwards to review voters, add or remove people, or adjust vote weights.

<!-- translation-section: invite-people-to-vote-in-a-poll -->

<a id="invite-people-to-vote"></a>
<a id="invite-people-to-vote-in-a-poll"></a>
<a id="add-voters-to-the-poll"></a>

## Choose voters

When creating a poll, step 2 (**Voters**) starts prefilled with the template's default voter audience—your group (or thread), its [delegates](/en/user_manual/groups/delegated_voters), or blank so you can pick specific people. Nothing is saved or sent until step 3 (**Open & close**).

<!-- translation-section: choose-an-audience -->

### Choose an audience

Select the empty **Find or invite voters** field to see suggestions. They appear in this order:

- your group
- **Delegates of** your group, if your group has [delegated voters](/en/user_manual/groups/delegated_voters)
- connected chat rooms, such as Slack or Microsoft Teams
- subgroups and the parent group
- individual members

In a [direct thread](/en/user_manual/discussions/direct_discussions), the list offers **Everyone in the thread** instead of a group.

![The Manage voters window with suggestions for the group, its delegates, a chat room, and a subgroup](proposal_invite.png)

<a id="invite-a-subgroup-to-vote"></a>

Select an audience to include those people together. For example, selecting **All Hands Sailing Club** includes everyone in that group. You can also select a connected chat room to post the invitation there—posting to a chat room does not add its members as voters.

<!-- translation-section: check-your-recipients -->

### Check who is included

After you select an audience, the field shows its name and how many people will be included. Check this count before continuing.

Select the audience name to expand it into individual people. You can then select **×** beside a person to leave them out of this poll. This does not remove them from the group.

![The group audience expanded into named people, each with a remove control](proposal_invite_expand.png)

<!-- translation-section: invite-guests-or-experts -->

<a id="invite-guests-or-experts"></a>

### Add people by name or email

You can also type a person's name and select them from the suggestions, or enter an email address to invite someone new. You can add several people at once.

![An invitation addressed to a group member and a guest by email, with a message ready to send](proposal_invite_guest.png)

Guests receive access to this poll. If the poll is inside a thread, they can also read that thread and its comments. The invitation does not let them comment in the thread, vote in its other polls, or see other group threads.

<!-- translation-section: new-members-setting -->

### Automatic votes for new members

When your poll's own group (or thread, in a direct thread) is selected, **Also issue votes to people who join this group later** (or **this thread later**) is checked by default so future members automatically receive a vote. Uncheck it when you want a fixed voter roll, such as for a cutoff-date election. When inviting delegates or individual people, new group members do not automatically receive a vote.

When creating a poll, select **Next: Open & close** to open voting now, schedule an opening time, or choose **Save as draft (open later)** (for example, if you want to adjust custom [vote weights](/en/user_manual/polls/weighted_voting) before voting opens). See [Step 3: Open & close](../settings/#open-and-close).

<!-- translation-section: manage-voters-after-saving -->

<a id="engage-people-while-a-poll-is-running"></a>

## Manage voters on a saved poll

Select **Manage voters** on any draft, scheduled, or open poll to view the current voter list, add or remove voters, or adjust vote weights. Existing voters appear with the most recently added people first; type a name in **Find or invite voters** to filter the list, or use the page controls to browse longer lists.

<!-- translation-section: adding-voters-before-vs-after-opening -->

### Adding voters before vs. while voting is open

- **Before voting opens (draft or scheduled):** Adding people in **Manage voters** adds them quietly without sending notifications (**Add voters**). When you are ready to notify voters and start voting, use **Open voting** or **Open & close** on the poll.
- **While voting is open:** Select people or audiences, add an optional message explaining what they are deciding, and select **Invite**. Leave **Send notifications** checked to notify the people you are inviting, or uncheck it to add them without notification.

When automatic voting for new members is enabled, thread admins can also turn it off in **Manage voters**.

<!-- translation-section: remove-people-from-the-poll -->

### Remove voters and edit vote weights

Select the trash button beside a person and confirm **Remove voter** to take away their vote in this poll. For example, someone setting up a board vote can remove themselves if they are not entitled to vote.

![The Manage voters window showing existing voters, with a voter's trash button highlighted](proposal_invite_remove.png)

Voters cannot be removed from an anonymous poll after voting opens.

In polls with [weighted voting](/en/user_manual/polls/weighted_voting), thread admins can select the weight beside any voter's name to edit it, or select **Set all vote weights** to reset everyone's weight. On anonymous weighted polls, vote weights can only be edited before voting opens.

<!-- translation-section: remind-people-to-vote -->

## Remind voters and check history

<!-- translation-section: remind -->

### Remind people to vote

Select **Remind** on an open poll, choose the recipients (such as **People who haven't voted**), add a message, and select **Remind** to send it.

To remind voters across several open polls at once, open the **Polls** tab, select the poll icons for the polls you want to include, and choose **Remind**. You can remind people who have not voted or everyone invited to vote; if any selected poll is anonymous, reminders can only be sent to everyone invited to vote.

![A reminder addressed to people who have not voted, with a message about the decision deadline](proposal_remind.png)

<!-- translation-section: view-notification-history -->

### View notification history

Open the poll's three-dot menu (**⋯**) and select **Notification history** to see who was invited, when each invitation was sent, and whether it was read when that information is available.

![Notification history showing the recipients of a poll invitation](../settings/proposal_notification_history.png)

<a id="close-early"></a>
<a id="reopen"></a>

To open, reschedule, close early, or reopen a poll, see [Managing a poll](../settings/#open-reschedule-close-or-reopen).
