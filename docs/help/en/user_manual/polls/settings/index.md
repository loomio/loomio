<!-- translation-section: introduction -->

# Proposal and poll settings

Configure how a proposal or poll works, who can vote, and how results appear. Most settings are available when you create or edit a poll.

<!-- translation-section: setting-up-a-proposal-or-poll -->

## Setting up a proposal or poll

<!-- translation-section: proposal-and-poll-templates -->

### Proposal and poll templates

Choose the proposal or poll template you want to use.

![The proposal form, from its title and details through voting options and settings](proposal_new.png)

<!-- translation-section: add-content -->

<a id="add-content"></a>

### Title and details

- **Group:** Check that the right group is selected for your proposal or poll.
- **Title:** Give your proposal or poll a short, clear title.
- **Details:** Explain what you are asking people to decide and what happens if the proposal passes.

Templates include starter prompts that you can use or replace. You can attach files, insert images and tables, and add headings and lists with the [formatting tools](/en/user_manual/discussions/formatting) to share supporting information and keep longer proposals easy to read.

<!-- translation-section: voting-options -->

### Voting options

Each template provides default voting options. Depending on the template, you can edit, remove, reorder, or add options to match your decision process:

- Select the pencil icon to edit a voting option.
- Select the trash can icon to remove a voting option.
- Drag the handle to change the order of voting options.
- Select **Add option** to add a voting option when the template allows custom options.

<!-- translation-section: edit-voting-options -->

### Edit voting options

Select the pencil icon beside a voting option to edit it:

- **Option name:** A short name for the option.
- **Icon:** An icon for the option, such as thumbs up, thumbs down, abstain, or block.
- **Meaning:** A sentence explaining what choosing this option means.
- **Reason prompt:** A question prompting voters to explain their choice.
- **Vote share requirement** and **Count toward quorum only:** Available on proposals to set pass/fail thresholds or have an option such as **Abstain** count toward quorum without diluting the percentages of other options. See [Vote share requirements](/en/user_manual/polls/vote_share_requirements/).

![The Edit voting option dialog showing Option name, Icon, Meaning, and Reason prompt](proposal_edit_option.png)

<!-- translation-section: opening-time -->

### Duration

New polls are set up in three steps: **1. Details**, **2. Voters**, and **3. Open & close**. Nothing is saved until you complete step 3, so you can move back and forth freely while drafting.

In **Open & close**:

- **When does voting open?** Choose **Open voting now** to start right away, **Schedule opening time** to open voting later (optionally notifying voters when it opens), or **Save as draft (open later)** to save the poll unopened so you can collaborate on details or adjust vote weights before opening. People who can read the thread can see a draft or scheduled poll, but they cannot vote until voting opens.
- **When does voting close?** Choose when voting closes (prefilled from the template's default duration). Allow enough time for people to vote—for example, closing before a meeting or avoiding weekends so reminders arrive at a useful time.
- **Notifications:** When opening now, leave **Send notifications** checked to notify voters with an optional message, or uncheck it to open quietly.

A poll needs at least one voter and a future closing time before voting can open. To open a draft or scheduled poll, adjust its schedule, or change the closing time of an open poll, select **Open voting**, **Open & close**, or **Change closing time** from the poll.

<!-- translation-section: who-can-vote -->

### Who can vote?

In step 2 (**Voters**), the recipient field starts prefilled with the template's default voter audience—**Everyone in the group** (or **Everyone in the thread** in a direct thread), **Delegates**, or empty for **Selected people only**.

You can adjust who receives a vote before moving on to **Open & close**, choose whether new group or thread members automatically receive a vote when inviting your own group or thread, and add or remove voters later in [Manage voters](/en/user_manual/polls/manage_voters).

<!-- translation-section: more-settings -->

## Poll settings

Configure reminders, anonymous voting, vote reasons, result visibility, [quorum](/en/user_manual/polls/quorum/), [weighted voting](/en/user_manual/polls/weighted_voting/), and **Show options in random order** (available on Choose, Score, Allocate, and Rank polls to reduce order bias) directly in the poll form.

![Poll settings showing reminders, anonymous voting, vote reasons, result visibility, quorum, and weighted voting](settings_advanced.png)

<!-- translation-section: reminder -->

### Reminder

Send a "Closing soon" notification 24 hours before the poll closes to encourage participation or give people a chance to review their vote.

Options:

- Nobody
- Author
- People who haven't voted (default)
- All voters

For an anonymous poll lasting at least 24 hours, Loomio automatically reminds eligible people who have not voted during the final 24 hours. This reminder cannot be changed in poll settings.

<!-- translation-section: anonymous-voting -->

### Anonymous voting

When enabled, Loomio stores votes separately from voter identities. Results stay hidden until voting closes, and voters cannot add vote reasons, review their submitted vote, or change it.

See [Anonymous voting](/en/user_manual/polls/anonymous_voting) for how identities are separated from votes, what is retained, and the limits of this protection.

> [!WARNING]
> Once voting opens, you cannot turn anonymous voting on or off. You cannot reopen an anonymous poll after it closes.

<!-- translation-section: vote-reason -->

### Vote reason

Prompt voters to explain why they voted the way they did. Available settings depend on the template:

- **Optional:** Voters can choose whether to give a vote reason.
- **Required for disagree or block:** Voters must give a reason when they choose an option with the Disagree or Block icon.
- **Required for block:** Voters must give a reason when they choose an option with the Block icon.
- **Required:** Every voter must give a reason.
- **Disabled:** Removes the vote-reason field.

The conditional settings follow the voting icon rather than the option name, so they still apply if you rename Disagree to Objection. The Consent template defaults to **Required for disagree or block**, the Consensus template defaults to **Required for block**, and other templates default to **Optional**. The poll author can change this setting for an individual poll.

**Limit reason to maximum 500 characters:** Checked by default to keep vote reasons concise. Uncheck this to allow longer reasons.

<!-- translation-section: hide-results -->

### Hide results

Hide poll results so people can vote without seeing how others voted:

- **Until a vote is cast:** People can see vote choices and vote reasons after submitting their own vote.
- **Until voting closes:** Results, replies to votes, and mentions in vote reasons stay hidden until the poll closes. You can extend the closing time while the poll is open, but you cannot reopen it after it closes.

<!-- translation-section: editing-settings-before-voting-opens -->

### Editing settings before voting opens

Before voting opens, anyone with permission to edit the poll can change its details and settings, including anonymous voting and result visibility. Once voting opens, anonymity is locked and results hidden until closing cannot be revealed early.

<!-- translation-section: managing-polls -->

## Managing polls

Open the three-dot menu at the bottom right of the poll.

![A poll card with its three-dot management menu open](proposal_edit.png)

<!-- translation-section: edit-poll -->

### Edit poll

Select **Edit poll** to change the poll's content or settings.

<!-- translation-section: save-as-template -->

### Save as template

Select **Save as template** to reuse the poll's content, voting options, explanations, and settings. Review the prefilled form, give the template a name and subtitle, and select **Save template**. People in the group can then choose it when starting a new poll.

Group admins can save templates. Members can also save them when **Members can create templates** is enabled in group permissions. See [Poll templates](/en/user_manual/polls/poll_templates) for details.

<!-- translation-section: notification-history -->

### Notification history

**Notification history** shows who was notified and whether each notification has been read.

![The Notification history modal showing who was notified about a poll and whether each notification was read](proposal_notification_history.png)

<!-- translation-section: export-poll -->

### Export poll

Select **Export** to download poll status and results as a spreadsheet (.csv) file for analysis or archiving.

<!-- translation-section: print -->

### Print

Open the thread's three-dot menu and select **Print** to open a printable HTML view of the discussion and its polls. You can print it or save it as a PDF for publishing or archiving.

![A printable HTML report of a discussion and its poll results](proposal_print.png#width-80)

<!-- translation-section: delete -->

### Delete

Select **Delete** and confirm to permanently remove the poll. Deleted polls cannot be restored. An **Item removed** marker remains in the thread.

<!-- translation-section: save-bookmark -->

### Save bookmark

Select **Save bookmark** to add the poll to your bookmarks for quick access later.
