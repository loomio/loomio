<!-- translation-section: introduction -->

# Proposal and poll settings

Creating a proposal or poll follows three steps:

1. **Details** — title, details, voting options, and poll settings.
2. **Voters** — who can vote.
3. **Open & close** — when voting opens and closes, and whether to notify voters.

Nothing is saved or sent until you finish step 3, so you can move back and forth freely while setting up your vote.

After a poll is saved, thread admins can reopen its details, manage voters, or adjust its opening and closing schedule from the poll card.

<!-- translation-section: step-1-details -->

## Step 1: Details

Start by choosing a proposal or poll template, then review its title, details, voting options, and poll settings.

![The proposal form, from its title and details through voting options and settings](proposal_new.png)

<!-- translation-section: add-content -->

<a id="add-content"></a>

### Title and details

- **Group:** Check that the right group is selected when creating a standalone poll.
- **Title:** Give your proposal or poll a short, clear title.
- **Details:** Explain what you are asking people to decide and what happens if the proposal passes.

Templates include starter prompts that you can use or replace. You can attach files, insert images and tables, and add headings and lists with the [formatting tools](/en/user_manual/discussions/formatting) to share supporting information and keep longer proposals easy to read.

<!-- translation-section: voting-options -->

### Voting options

Each template provides default voting options. Depending on the template, you can edit, remove, reorder, or add options to match your decision process:

- Select the pencil icon to edit a voting option.
- Select the trash can icon to remove a voting option.
- Drag the handle to change the order of voting options.
- Select **Add an option** to add a voting option when the template allows custom options.

<!-- translation-section: edit-voting-options -->

### Edit voting options

Select the pencil icon beside a voting option to edit it:

- **Option name:** A short name for the option.
- **Icon:** An icon for the option, such as thumbs up, thumbs down, abstain, or block.
- **Meaning:** A sentence explaining what choosing this option means.
- **Reason prompt:** A question prompting voters to explain their choice.
- **Vote share requirement** and **Count toward quorum only:** Available on proposals to set pass/fail thresholds or have an option such as **Abstain** count toward quorum without diluting the percentages of other options. See [Vote share requirements](/en/user_manual/polls/vote_share_requirements/).

![The Edit voting option dialog showing Option name, Icon, Meaning, and Reason prompt](proposal_edit_option.png)

<!-- translation-section: poll-settings -->

### Poll settings

Configure how votes are recorded, counted, and shown directly below the voting options in step 1.

![Poll settings showing anonymous voting, weighted voting, quorum, reminders, result visibility, and vote reasons](settings_advanced.png)

<!-- translation-section: anonymous-voting -->

#### Anonymous voting

When enabled, Loomio stores votes separately from voter identities. Results stay hidden until voting closes, and voters cannot add vote reasons, review their submitted vote, or change it.

See [Anonymous voting](/en/user_manual/polls/anonymous_voting) for how identities are separated from votes, what is retained, and the limits of this protection.

> [!WARNING]
> Once voting opens, you cannot turn anonymous voting on or off. You cannot reopen an anonymous poll after it closes.

<!-- translation-section: weighted-voting -->

#### Weighted voting

Enable **Use weighted voting** to give voters different vote weights. Results show both plain and weighted totals (or weighted totals only when combined with anonymous voting). See [Weighted voting](/en/user_manual/polls/weighted_voting/).

<!-- translation-section: quorum -->

#### Quorum

Set the minimum percentage of eligible voters (or eligible vote weight) that must participate for the result to be valid. Leave it blank if you do not need a quorum. See [Quorum](/en/user_manual/polls/quorum/).

<!-- translation-section: reminder -->

#### Reminder

Send a "Closing soon" notification 24 hours before the poll closes to encourage participation or give people a chance to review their vote.

Options:

- Nobody
- Author
- People who haven't voted (default)
- All voters

For an anonymous poll lasting at least 24 hours, Loomio automatically reminds eligible people who have not voted during the final 24 hours. This reminder cannot be changed in poll settings.

<!-- translation-section: hide-results -->

#### Hide results

Hide poll results so people can vote without seeing how others voted:

- **Do not hide results:** Votes and reasons appear as people vote.
- **Until a vote is cast:** People can see vote choices and vote reasons after submitting their own vote.
- **Until voting closes:** Results, replies to votes, and mentions in vote reasons stay hidden until the poll closes. You can extend the closing time while the poll is open, but you cannot reopen it after it closes.

<!-- translation-section: shuffle-options -->

#### Shuffle options

Select **Show options in random order** (available on Multiple choice, Dot vote, Rating poll, Ranked choice, and Election polls) to reduce order bias.

<!-- translation-section: vote-reason -->

#### Vote reason

Prompt voters to explain why they voted the way they did. Available settings depend on the template:

- **Optional:** Voters can choose whether to give a vote reason.
- **Required for disagree or block:** Voters must give a reason when they choose an option with the Disagree or Block icon.
- **Required for block:** Voters must give a reason when they choose an option with the Block icon.
- **Required:** Every voter must give a reason.
- **Disabled:** Removes the vote-reason field.

The conditional settings follow the voting icon rather than the option name, so they still apply if you rename Disagree to Objection. The Consent template defaults to **Required for disagree or block**, the Consensus template defaults to **Required for block**, and other templates default to **Optional**. The poll author can change this setting for an individual poll.

**Limit reason to maximum 500 characters:** Checked by default to keep vote reasons concise. Uncheck this to allow longer reasons.

When your details and settings are ready, select **Next: Voters**.

<!-- translation-section: step-2-voters -->

<a id="who-can-vote"></a>

## Step 2: Voters

Choose who will receive a vote. The **Find or invite voters** field starts prefilled with the template's default voter audience—**Everyone in the group** (or **Everyone in the thread** in a direct thread), **Delegates**, or blank for **Selected people only**.

![Step 2 of creating a poll showing the Voters step with All Hands Sailing Club selected](proposal_voters.png)

You can adjust audiences, expand a group to remove individuals, or add people by name or email address. When your poll's own group or thread is selected, **Also issue votes to people who join this group later** (or **this thread later**) is checked by default; uncheck it for a fixed voter roll.

See [Manage voters](/en/user_manual/polls/manage_voters) for full details on choosing audiences, inviting guests, and adjusting individual vote weights.

Select **Next: Open & close** when you are ready to set timing and notifications.

<!-- translation-section: step-3-open-and-close -->

<a id="open-and-close"></a>
<a id="duration"></a>

## Step 3: Open & close

Decide when voting opens, when it closes, and whether to notify voters.

![Step 3 of creating a poll showing Open and close timing and notification settings](proposal_open_and_close.png)

- **When does voting open?**
  - **Open voting now:** Saves the poll and opens voting immediately.
  - **Schedule opening time:** Saves the poll and opens voting automatically at the date and time you choose. Leave **Notify voters when voting opens** checked to notify them automatically when it opens, or uncheck it to open quietly.
  - **Save as draft (open later):** Saves the poll unopened with no opening time set. Use this when you want to collaborate on details, invite voters gradually, or adjust custom vote weights before voting opens.
- **When does voting close?** Prefilled from the template's default duration and shown in your local time zone. Allow enough time for people to vote—for example, closing before a meeting or avoiding weekends so reminders arrive at a useful time.
- **Send notifications:** When opening voting now, leave **Send notifications** checked to notify the voters you selected, and optionally add a short message explaining what they are deciding. Uncheck it to open voting without sending notifications.

A poll needs at least one voter and a future closing time before voting can open.

<!-- translation-section: editing-settings-before-voting-opens -->

### Before voting opens

People who can read the thread can see a draft or scheduled poll, but they cannot vote until voting opens. Before voting opens, anyone with permission to edit the poll can still change its details, options, and settings—including anonymous voting and result visibility—and thread admins can add or remove voters and edit individual vote weights in [Manage voters](/en/user_manual/polls/manage_voters).

Once voting opens, anonymous voting is locked, results hidden until closing cannot be revealed early, and on anonymous polls voter removal and vote weights are locked permanently.

<!-- translation-section: managing-polls -->

## Managing a poll

Use the action buttons on the poll card or open its three-dot menu (**⋯**) at the bottom right.

![A poll card with its three-dot management menu open](proposal_edit.png)

<!-- translation-section: edit-poll -->

### Edit poll

Select **Edit** (on the action bar for draft polls, or inside the three-dot menu) to change the poll's title, details, options, or settings.

<!-- translation-section: open-change-closing-time-close-and-reopen -->

<a id="close-early"></a>
<a id="reopen"></a>

### Open, reschedule, close, or reopen

- **Open voting / Open & close:** On a draft or scheduled poll, open voting immediately, schedule an opening time, or adjust the closing time and opening notifications.
- **Change closing time:** On an open poll, extend or bring forward the closing date and time.
- **Close early:** End voting right away when everyone has voted or the poll no longer needs to stay open.
- **Reopen:** On a closed poll, set a new closing date and time to allow voting again. Polls that hide results until voting closes, including anonymous polls, cannot be reopened; you can extend their closing time while they are still open.

<!-- translation-section: save-as-template -->

### Save as template

Select **Save as template** to reuse the poll's content, voting options, explanations, and settings. Review the prefilled form, give the template a name and subtitle, and select **Save template**. People in the group can then choose it when starting a new poll.

Group admins and moderators can save templates. Members can also save them when [Members can create templates](/en/user_manual/groups/settings/permissions#members-can-create-templates) is enabled. See [Poll templates](/en/user_manual/polls/poll_templates) for details.

<!-- translation-section: notification-history -->

### Notification history

**Notification history** shows who was notified and whether each notification has been read.

![The Notification history modal showing who was notified about a poll and whether each notification was read](proposal_notification_history.png)

<!-- translation-section: export-poll -->

### Export results

Select **Export results (XLSX)** or **Export results (CSV)** to download poll status and results as a spreadsheet for analysis or archiving. Closed STV elections can also be exported in BLT format for recounting.

<!-- translation-section: print -->

### Print

Open the thread's three-dot menu and select **Print** to open a printable HTML view of the discussion and its polls. You can print it or save it as a PDF for publishing or archiving.

![A printable HTML report of a discussion and its poll results](proposal_print.png#width-80)

<!-- translation-section: delete -->

### Delete

Select **Delete poll** and confirm to permanently remove the poll. Deleted polls cannot be restored. An **Item removed** marker remains in the thread.

<!-- translation-section: save-bookmark -->

### Save bookmark

Select **Save bookmark** to add the poll to your bookmarks for quick access later.
