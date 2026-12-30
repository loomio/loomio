<!-- translation-section: introduction -->

# Using threads

A discussion keeps its context, comments, polls, and outcomes together in one thread. This page explains how to participate in a thread and use its navigation, settings, and actions.

<!-- translation-section: thread-anatomy -->

## Thread anatomy

A typical thread looks like this:

![Regatta Funding Approval thread showing title, tags, context, budget table, comments, proposal, and right sidebar](thread_navigation.png)

The main parts of a thread are:

- **Group name** — Links back to the group or subgroup the thread belongs to.
- **Access settings** — Shows who can see the thread. A group discussion is visible to group members and anyone invited to it, based on the group's privacy settings.
- **Category tags** — Labels beneath the title that group related discussions.
- **Discussion context** — The opening post at the top of the thread, with controls to react or edit.
- **Comments and polls** — Replies, polls, and outcomes posted beneath the context, each with its own interaction and action controls.
- **Right sidebar** — Shortcuts to milestones (**Jump to**), notification settings, **Seen by** and **Notified** lists, and thread actions.

<!-- translation-section: discussion-context -->

## Discussion context

The **context** stays at the top of the thread and frames the conversation or decision.

You write the context when starting a discussion and can update it with the pencil icon (**Edit**). As the conversation progresses, you can update the context with new background information, an agenda, or the final outcome.

The formatting bar below the text field lets you format text, attach files, insert images, and embed videos. See [Format text and attach files](/en/user_manual/discussions/formatting/).

<!-- translation-section: notify-people-about-context-changes -->

### Notify people about context changes

When you edit the context, use **What's changed?** to summarize your update and choose who to notify.

![Editing a discussion context with a change summary and notification recipients](../notifying_people/thread_editcontext.png)

The thread records that you edited the context, and the people you notify receive your summary.

<!-- translation-section: navigation -->

## Navigation

The **Jump to** section in the right sidebar helps you move through a thread:

- The thread title at the top goes to the discussion context, followed by `H1`–`H3` headings from the context.
- Milestone links jump directly to pinned comments, polls, and outcomes.
- **New to you** appears when the thread has unread activity.
- **Latest** appears when newer activity exists beyond the loaded items.
- **Add a comment** and **Start a vote** jump to the composer at the bottom of the thread.

Comments with an `H1`–`H3` heading, polls, and proposals appear as milestone links automatically. Select any item in **Jump to** to move directly to it.

![Jump to navigation in the right sidebar showing headings, milestones, and unread activity](thread_timeline_1.png)

When you post a comment, poll, vote, or outcome, Loomio marks your own item as read.

<!-- translation-section: notifications-and-members -->

## Notifications and members

The right sidebar controls your email notifications for the thread and shows who has been invited, who has seen the thread, and who has been notified.

<!-- translation-section: email-notifications-for-this-thread -->

### Email notifications for this thread

Select your current notification setting to choose whether Loomio emails you about all activity, only activity that specifically notifies you, or no activity. Choosing all activity can generate many emails in a busy thread.

<!-- translation-section: invite-people -->

### Invite people

Select **Invite people** in the right sidebar to invite people or notify them about the thread. See [Inviting people to a discussion](/en/user_manual/discussions/inviting_people) for details on groups, subgroups, parent groups, guests, and chat rooms.

<!-- translation-section: seen-by -->

### Seen by

**Seen by** shows who has opened the thread and when. Use it to check whether key people have seen important information.

![Seen by window listing club members who have read the thread](../notifying_people/thread_seenby.png)

<!-- translation-section: notified -->

### Notified

**Notified** opens the thread's notification history, including invitations, mentions, and replies. It shows who was notified and whether each notification was read when that information is available.

![Discussion notification history](../notifying_people/thread_notified.png)

<!-- translation-section: thread-settings-and-display -->

<a id="thread-settings-and-display"></a>

## Thread settings

Group admins, moderators, and thread admins can select **Thread settings** to control how replies are arranged and set other discussion options.

![Thread settings with layout, poll limits, attachment permissions, and a comment length limit](thread_layout_options.png)

### Layout

Choose **Chronological** to list items in the order they were posted, or **Nested** to group replies under the item they respond to. This changes the layout for everyone in the thread.

<a id="allow-multiple-polls-at-the-same-time"></a>

### Only one poll at a time

When checked, no one can start another poll until the current poll closes. This is unchecked by default for new threads. Threads started from a discussion template inherit that template's setting.

### Only admins can add attachments

Enable this setting to limit new files and inline images to group admins, moderators, and thread admins throughout the thread, including poll responses and email replies. Existing attachments stay available, and participants can still edit their text or remove attachments.

Discussion and poll templates can set this for new threads. See [Discussion templates](/en/user_manual/discussions/templates) and [Poll templates](/en/user_manual/polls/poll_templates).

### Comment length limit

Set a maximum number of characters per comment to keep replies concise. Leave it blank for no limit. The limit applies to everyone, including group admins, moderators, and thread admins.

<!-- translation-section: actions -->

## Actions

The right sidebar lists actions for the whole thread. You can also act on one or more threads from any **Threads** list by selecting **Actions** above the list (or selecting a thread's author avatar or poll icon) to reveal checkboxes and the batch action toolbar. Selecting every thread on the page lets you extend the selection to all matching threads under the current filters, and most actions offer an **Undo** button in the confirmation message.

The actions you see depend on your role and permissions. Group admins, moderators, and thread admins can manage threads, and group settings control what members can edit or tag. See [Group roles](/en/user_manual/groups/roles) and [Group permissions](/en/user_manual/groups/settings/permissions).

<!-- translation-section: print -->

### Print

Select **Print** to open a print-friendly view of the thread. Use your browser's print dialog to save it as a PDF.

<!-- translation-section: markdown -->

### Markdown

Select **Markdown** to export the thread as structured Markdown. Choose **Copy Markdown** to copy it to your clipboard, or **Download Markdown** to save a `.md` file for meeting minutes, archives, documents, or AI tools.

The export starts with YAML front matter listing the thread key, URL, group, dates, and tags. It then includes the discussion context and every comment, poll, vote, and outcome in threaded order. Each poll appears as a section, and comments, votes, and outcomes appear as block quotes showing the author, timestamp, item number, and reactions.

Loomio follows the thread's visibility rules. Hidden results and hidden vote reasons are omitted, and voters stay anonymous in anonymous polls. If an open poll hides results until you vote, vote first—**Markdown** and **Print** are unavailable until you do.

For example, a discussion containing a comment, reactions, a proposal, two votes, a reply, and an outcome produces this Markdown:

```markdown
---
key: "ah2026rc"
url: "https://www.loomio.com/d/ah2026rc/regatta-funding-approval-2026-regional-coastal-championships"
group: "All Hands Sailing Club"
created: "2026-04-12T08:00:00Z"
last_activity: "2026-04-12T10:15:00Z"
tags: ["Regatta & Funding"]
---

# Discussion: Regatta Funding Approval: 2026 Regional Coastal Championships ($5,000) · Mateo Silva · 2026-04-12 08:00

Fourteen club dinghies and four keelboat crews (46 sailors total) have qualified for the **2026 Regional Coastal Championships**.

| Item | Cost |
| --- | --- |
| Regatta entry fees (14 dinghies + 4 keelboats) | $1,900 |
| Multi-boat trailer haulage & slipway crane fees | $1,450 |
| Coach & rescue RIB fuel + race marks | $450 |
| Youth & hardship sailor travel grants (8 × $150) | $1,200 |
| **Total** | **$5,000** |
| *Less confirmed Harbourfront Chandlery sponsorship* | *-$2,200* |
| **Net request from Club Regatta Reserve** | **$2,800** |

> **Ryan Tane** · 2026-04-12 09:15 · #1 · 👏 Jo Callaghan, Mateo Silva
>
> Treasurer check complete: the $2,200 Harbourfront Chandlery sponsorship is already in our account, so drawing $2,800 leaves **$8,600** in the Regatta Reserve — safely above our $8,000 emergency rescue-boat & moorings floor.

## Proposal: Motion: Approve $2,800 from Club Regatta Reserve for Regional Championships · Mateo Silva · 2026-04-12 09:30 · #2

- **Status:** Closed 2026-04-17T09:30:00Z
- **Options:** Agree; Abstain; Disagree

Approve $5,000 total regatta budget ($2,200 confirmed Harbourfront Chandlery sponsorship + $2,800 from Club Regatta Reserve), including 8 × $150 youth/hardship travel grants.

### Current results

| Option | Votes | % of votes cast | % of eligible voters | Voters |
| --- | --- | --- | --- | --- |
| Agree | 8 | 100% | 80% | Mateo Silva, Ryan Tane, Jo Callaghan, Mei-Ling Zhou, Priya Nair, Sam Patel, Tessa Korhonen, Hannah Brooks |
| Abstain | 0 | 0% | 0% | No voters |
| Disagree | 0 | 0% | 0% | No voters |

> **Ryan Tane** voted **Agree** · 2026-04-12 09:40 · #3
>
> Leaves $8,600 in reserve — above our $8,000 floor.

> **Priya Nair** voted **Agree** · 2026-04-12 10:05 · #4
>
> Thank you for including the 8 travel grants!

> **Jo Callaghan** shared an outcome · 2026-04-17 09:35 · #5
>
> Approved $2,800 from the Club Regatta Reserve alongside the $2,200 Harbourfront Chandlery sponsorship. Ryan will release early-bird entry fees and the 8 youth travel grants by Friday.
```

Headings and labels use your selected language. Participant content stays in its original language.

<!-- translation-section: pin-or-unpin-a-thread -->

### Pin or unpin a thread

Pinned threads stay at the top of the group page. Groups often pin welcome discussions, news, and announcements.

Select one or more threads from the group's **Threads** list and choose **Pin** (or open a thread and select **Pin thread**). Pinned threads are ordered by when they were pinned. To reorder them, unpin and pin them again.

Select **Unpin** to return a thread to normal activity order.

<!-- translation-section: move-a-thread -->

### Move a thread

Select **Move thread** from a thread's sidebar—or select one or more threads on a **Threads** list and choose **Move**—to move threads to another group, a subgroup, or a direct thread. Moved threads become visible to members of the destination group and anyone invited to them.

Before moving, Loomio shows how many people would lose access. You can choose to keep them as guests without sending notifications:

- **Moving to another group or subgroup:** Keeping people as guests requires permission to invite guests in the destination group. Existing guests keep access.
- **Converting to a direct thread:** People who have already participated keep access automatically. Choosing the guest option keeps other current members and guests too. You and the thread creator become thread admins.

![Move thread dialog showing All Hands Sailing Club and its subgroups in the destination picker](../discussion_management/move_thread_select.png)

>[!Tip]
>Start a draft as a direct discussion or in a private subgroup, then move it to the group when it is ready.

To move specific items rather than the whole thread, see [Moving items between threads](/en/user_manual/discussions/moving_items/).

<!-- translation-section: lock-or-unlock-a-thread -->

### Lock or unlock a thread

Lock a thread to archive it as-is. No one can post, edit, or invite people in a locked thread. All active polls must close before you can lock a thread.

Select **Lock thread** under **Actions**, or select one or more threads on the **Threads** list and choose **Lock**. Locked threads move out of the open discussions list and carry a **Locked** tag.

To find locked threads, open the discussion filter on the group page and select **Locked**. Open a thread and select **Unlock thread**, or select locked threads in the list and choose **Unlock**, to reopen them for comments and changes.

<!-- translation-section: delete-a-thread -->

### Delete a thread

Deleting a thread removes it from the group. Lock the thread instead if you want to keep it archived for reference.

Select **Delete thread** in the thread sidebar and confirm, or select one or more threads on the **Threads** list and choose **Delete**. When deleting from the thread list, you can select **Undo** in the confirmation banner to restore the deleted threads.
