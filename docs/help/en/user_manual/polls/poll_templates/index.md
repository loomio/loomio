<!-- translation-section: introduction -->

# Poll templates

Every Loomio poll shares the same workflow—inviting voters, sending reminders, collecting votes and reasons, closing, and sharing an outcome. A **poll template** packages all the settings for a recurring decision into a reusable starting point: its voting method, title placeholder, prompt details, response options, duration, reminders, voter audience, quorum, and pass thresholds.

When someone selects **Start a vote** or **New poll**, they see your group's active templates. New groups start with three defaults—**Proposal**, **Multiple choice**, and **Time poll**—so getting started stays simple. Choosing a template fills in its saved guidance, options, and settings, which you can adjust for that specific vote without changing the template itself.

Use this page to save your group's own decision processes as templates, add more methods from the **Poll template gallery**, or organize your group's template list. To compare voting methods first, see [Proposals and polls](/en/user_manual/polls/intro_to_decisions).

<!-- translation-section: create-a-poll-template -->

## Create a poll template

<!-- translation-section: save-a-poll-as-a-template -->

### Save a real poll as a template

The easiest way to build templates for your group is from a real decision that worked well. Start with a default template like **Proposal**, adjust the details, response options, duration, quorum, or reminders for an actual vote, and run it with your group.

Once the poll closes and you share an outcome, **Save as template** appears directly in the poll's action bar (for polls not already created from a custom template). You can also select **Save as template** from any poll's action menu (`...`) at any time.

Saving from a poll copies its reusable settings and options, calculates the default duration from how long the poll ran, and moves the poll's title into **Title placeholder** so you do not accidentally carry a one-off title into future votes. Voting dates, voters, votes, results, and the outcome are not saved. Give the template a reusable name, generalize any decision-specific details, and select **Save template**.

<!-- translation-section: start-a-new-template -->

### Browse the Poll template gallery or start from scratch

Select **Browse more templates** under your group's templates to open the **Poll template gallery**. From the gallery, you can:

- click any curated **Proposal** template (**Proposal**, **Sense check**, **Consent**, **Consensus**, or **Majority**) or **Poll** method (**Multiple choice**, **Time poll**, **Ranked choice**, **Rating poll**, **Dot vote**, **Election**, or **Event RSVP**) to start a one-off vote immediately;
- select **Add to group** beside any gallery template to review, customize, and save a copy into your group's template list;
- select **New template** at the top of the gallery to build a custom template from scratch; or
- select **Import JSON** at the bottom of the gallery to import a template exported from another group.

![The poll template list with the New template button highlighted](proposal_template_setting.png)

<!-- translation-section: edit-a-default-template -->

### Edit a default template

To adapt one of your group's default templates (such as adding a quorum rule or changing the default duration on **Proposal**), open its action menu (`...`) and select **Edit template**. Saving creates a custom template for your group and replaces the default version in your group's list.

<!-- translation-section: configure-the-template -->

## Template settings

Give the template a name and subtitle that make it obvious when to choose it. Adjust any other fields so the template reflects how your group makes that kind of decision, then select **Save template**.

![The Regatta funding motion poll template form showing title, subtitle, help text, and voting method](poll_template_new.png)

For standalone polls, **Only admins can add attachments** restricts new files and inline images (including in responses and replies) to group admins, moderators, and thread admins. Polls inside an existing thread follow that thread's attachment setting. Changing a template affects future polls only.

<!-- translation-section: template-title-subtitle-and-help -->

### Template title, subtitle, and help

Use the template name and subtitle to explain when someone should pick this template from **Start a vote**. Put process guidance, decision rules, and links to group policies in **Template help**—it appears at the top of the poll form when someone uses the template.

<!-- translation-section: voting-method -->

### Voting method

Choose how participants respond and how Loomio calculates the result:

- [Proposal](/en/user_manual/polls/proposals): respond to a statement or course of action using defined positions;
- [Multiple choice](/en/user_manual/polls/choose): pick one or more options from a list;
- [Time poll](/en/user_manual/polls/meeting_polls): indicate availability across time slots;
- [Ranked choice](/en/user_manual/polls/rank): order options by preference;
- [Rating poll](/en/user_manual/polls/score): rate every option on a numeric scale;
- [Dot vote](/en/user_manual/polls/allocate): allocate a limited budget of points;
- [Election](/en/user_manual/polls/stv): rank candidates in a Single Transferable Vote (STV) election; and
- [Event RSVP](/en/user_manual/polls/events): schedule an event and confirm who is attending.

Changing the voting method updates the fields and result rules available in the template.

<!-- translation-section: example-title-details-and-tags -->

### Default title, title placeholder, details, and tags

Leave **Default title** blank and use **Title placeholder** for an example when every vote needs a different title. Use **Details** for recurring prompts or headings (such as background, decision, and impact) that help authors write clear proposals. Add default category tags only when they apply every time the template is used.

<!-- translation-section: response-options -->

### Response options

Methods such as Proposal and Multiple choice let you define preset response options. Select the pencil icon beside an option to edit:

- **Option name**: the short response label;
- **Icon**: its visual marker;
- **Meaning**: what selecting the option communicates;
- **Reason prompt**: the question shown when someone explains their vote; and
- **Result rules**: optional [vote share requirements](/en/user_manual/polls/vote_share_requirements) or **Exclude from votes cast** (used on **Abstain** so abstentions count toward quorum without diluting the vote share).

Define options so participants can tell them apart without guessing, and match the wording to the decision rules your group actually uses.

<!-- translation-section: duration-and-settings -->

### Duration and settings

Set a default duration that fits most uses of the template. Authors can still adjust the closing time for an individual vote.

Use **Who can vote?** to choose which audience is preselected in step 2 (**Voters**) whenever someone starts a vote from this template: **Everyone in the group**, **Delegates**, or **Selected people only**. See [Manage voters](/en/user_manual/polls/manage_voters).

Other defaults control result visibility, [anonymous voting](/en/user_manual/polls/anonymous_voting), [weighted voting](/en/user_manual/polls/weighted_voting), vote-reason requirements, reminders, [quorum](/en/user_manual/polls/quorum), [vote share requirements](/en/user_manual/polls/vote_share_requirements), and method-specific behavior. See [Proposal and poll settings](/en/user_manual/polls/settings) for details.

<!-- translation-section: manage-the-template-list -->

## Managing templates

From **Start a vote** or **New poll**, open the action menu (`...`) beside a template to:

- **Edit template** to update its reusable content and defaults;
- **Make a copy** to branch a custom template for a similar process;
- **Export JSON** to back up or share the template with another group;
- **Rearrange** to drag templates into the order your group uses most; or
- **Remove** to take the template out of your group's template list.

![The group's template list with the Regatta funding motion action menu open](template_manage.png)

Removing a template keeps your group's **Start a vote** list focused without losing your work:

- Removed built-in templates remain available in the **Poll template gallery** under **Proposals** or **Polls** if you want to add them later.
- Removed custom templates stay under **Custom templates** in the **Poll template gallery**, where you can select **Add to group** to restore them or select the delete icon to delete them permanently.

Editing, removing, or deleting a template never alters proposals or polls already started from it.

<!-- translation-section: who-can-manage-templates -->

### Who can manage templates

Group admins and moderators can create and manage poll templates in their group, while group admins manage default template visibility and ordering. Group admins can also enable [Members can create templates](/en/user_manual/groups/settings/permissions#members-can-create-templates) under **Group settings** → **Permissions** so members can create templates and manage the ones they authored.
