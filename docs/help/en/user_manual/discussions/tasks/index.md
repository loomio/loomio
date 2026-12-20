<!-- translation-section: introduction -->

# Checklists

Checklists let you add interactive checkboxes inside discussions, comments, polls, and outcomes, then view open items across a group or assigned to you.

Checklists live inside your posts rather than in a separate task manager. Their sweet spot is keeping agreed follow-ups next to the context where they were decided — such as meeting minutes, next steps in a poll outcome, event preparation lists, or recording who volunteered for an action.

<!-- translation-section: add-a-checklist -->

## Add a checklist

While writing a discussion, poll, outcome, or comment, expand the formatting toolbar and select **Checklist**, then type each item beside its checkbox.

If you write in Markdown, you can create checklists directly using standard checkbox syntax:

```markdown
- [ ] Open item
- [x] Completed item
- [-] Dismissed item
```

Mention a group member with **@** inside a checklist item to assign it to them. Mentioning someone notifies them as usual and adds the item to their personal **Checklists** view.

Include one or more dates in the format `YYYY-MM-DD` (for example, `2026-12-18`, or both a reminder date and a due date) in an assigned checklist item to schedule a notification at 7:00 am on each date in the assigned user's timezone, only if the item is not marked as complete or dismissed. Notifications follow the user's thread, group, and account notification preferences, dates written in other formats (such as `Dec 18`) do not schedule reminders, and groups with Checklists turned off ignore date reminders.

![Editor toolbar highlighting Checklist with an assigned regatta checklist item](tasklist2.png)

<!-- translation-section: checklists-views -->

## Checklists views

Loomio gathers checklist items from unlocked threads into two views, grouped by the thread, poll, or comment they belong to:

- **All groups → Checklists** defaults to checklist items across your groups where you are **@mentioned**, with a filter to switch to **From my posts** or **Assigned or from my posts**.
- **Group page → Checklists** shows checklist items across the group (and optionally subgroups), with filters for status (**To do**, **Done**, **Dismissed**, or **All**), person, subgroup, category tag, and search.

Each item links straight back to the source post so you can read the surrounding context. Threads and posts with checklists also display a compact completion counter (such as **2/5**) on thread previews, item headers, and Checklists cards, counting open and completed items while excluding dismissed ones. When a thread is locked, its checklist items drop out of active Checklists views automatically while remaining intact in the thread.

Group admins can turn the Checklists tab on or off in **Settings → Features**.

![Dashboard Checklists page showing open and completed regatta items with filters](task_list.png)

<!-- translation-section: working-with-items -->

## Completing, dismissing, and editing items

![Rendered thread context showing a completed checklist item checked off](taskdone.png)

Checklist items have three states, all stored directly in the post's content:

- **Open (`[ ]`):** appears under **To do** and counts toward the open items badge.
- **Done (`[x]`):** select the checkbox beside an item while editing, while reading the post, or from the **Checklists** view. Select it again to reopen the item.
- **Dismissed (`[-]`):** select **Dismiss** on an open item in the **Checklists** view when an item is no longer needed. The item stays visible in the post as struck-through rather than erasing meeting notes, and no longer counts as open. Select **Restore** in the **Checklists** view (or select its dismissed box in the post) to reopen it.

### Permissions and history

- **Ticking or dismissing:** Anyone who can edit the post — or anyone **@mentioned** in that checklist item — can mark it done, reopen it, or dismiss it. This means someone assigned an item in another member's comment can complete or dismiss it without needing permission to edit that comment.
- **Editing or deleting:** On the **Checklists** view, select **Edit** on a card to modify or delete checklist items in the source discussion, poll, or comment. The **Edit** button appears only when you have permission to edit that post.
- **Revision history:** Because checklist states live in the post's content, ticking, dismissing, editing, or deleting an item is recorded in the post's revision history.

Checklists also carry through to email notifications (`☐`, `☑`, `⊘`), chat integrations, and Markdown exports.

<!-- translation-section: intended-limits -->

## Intended limits

Checklists are intentionally lightweight so Loomio stays focused on discussion and decision-making rather than becoming a project management system.

- There are no date pickers, custom reminder schedules, priorities, dependencies, Kanban boards, or recurring task workflows.
- Checklists work best for short lists of concrete follow-ups tied to a thread or decision.
- If your team needs project or sprint tracking, keep the decision and high-level outcome in Loomio and link to your dedicated project-management tool. See [Integrations](/en/user_manual/integrations) for how Loomio fits alongside other tools.
