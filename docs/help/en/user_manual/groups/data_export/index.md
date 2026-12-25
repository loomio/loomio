<!-- translation-section: introduction -->

# Group data backup or export

<!-- seo-description: Export Loomio group members, polls, full XLSX and CSV archives, HTML archives, JSON backups, and individual poll results. -->

With group data export, you can:

- Audit your group's member roster, roles, titles, delegate status, and vote weights in a spreadsheet.
- Export a decision register of all polls and outcomes across your group and subgroups.
- Archive or analyze your group's threads, comments, polls, and votes as an XLSX workbook, separate CSV tables, or an HTML archive.
- Export results from an individual poll as XLSX, CSV, or BLT.
- [Print or save a thread as PDF or Markdown](/en/user_manual/discussions/using_discussions#print) for your records.
- Move your group, including its users, threads, polls, and files, to another Loomio server.

You can use this feature to move from Loomio's hosted service to a [self-hosted server](https://github.com/loomio/loomio). If you run your own server and want to move to Loomio's managed hosting in the USA, EU, or Australia, [contact us](/contact).

[Contact us](/contact) if you want to transfer a group from loomio.com to a regional service (loomio.eu for Europe, or loomio.nz for Australia and New Zealand).

<!-- translation-section: export-data -->

## Export group data

Only a group admin can export group data. Open **Settings** on the group page and select **Export group data**.

![Export group data page showing CSV, XLSX, HTML, and JSON download options](group_export_group_data.png)

Loomio prepares group exports in the background and emails you a download link when the file is ready. Links stay active for one week.

| Format | Output | Best for |
| --- | --- | --- |
| **Members (CSV)** | Single `.csv` file | Auditing members, roles, titles, delegates, and vote weights before a vote or AGM |
| **Polls (CSV)** | Single `.csv` file | Reviewing a decision register of polls, participation counts, settings, and outcomes |
| **All group data (XLSX)** | Single `.xlsx` workbook (7 tabs) | Opening all group tables in LibreOffice, Google Sheets, Numbers, or Excel without unzipping |
| **All group data (CSV zip)** | `.zip` of one `.csv` per table | Analyzing full group history in scripts or spreadsheets with no cell-length limit |
| **HTML (zip)** | `.zip` of linked `.html` pages | Browsing your group, subgroups, threads, polls, and members offline in a web browser or printing pages |
| **JSON** | Single `.json` file | Moving your group to a self-hosted Loomio server or taking a complete backup |

<!-- translation-section: export-members-as-csv -->

### Export members as CSV

Select **Export members as CSV** to generate a single `.csv` file listing every active membership in the group and any included subgroups, with one member row per group. When it is ready, Loomio emails you a download link valid for one week.

Columns included:

- `Group ID` and `Group name`
- `User ID`, `User name`, and `User email`
- `Admin` and `Moderator`
- `Title`
- `Delegate`
- `Vote weight`
- `Created at` and `Accepted at`

This is useful when preparing for an election or [weighted vote](/en/user_manual/polls/weighted_voting) and you want to verify everyone's delegate status, role, and vote weight in a spreadsheet before opening the poll.

<!-- translation-section: export-polls-as-csv -->

### Export polls as CSV

Select **Export polls as CSV** to generate a single `.csv` decision register covering every exportable poll across the group and any included subgroups. When it is ready, Loomio emails you a download link valid for one week.

Columns included:

- `ID`, `Key`, `Group ID`, `Group name`, and `Topic ID`
- `Title`, `Poll type`, `Author ID`, and `Author name`
- `Opened at`, `Closing at`, and `Closed at`
- `Vote count cast` and `Vote count eligible`
- `Weighted voting`, `Anonymous`, and `Hide results`
- `Outcome statement` and `Poll URL`

If a poll hides results until voting closes and is still open, `Outcome statement` is left blank until the poll closes. Open anonymous polls are omitted until they close.

<!-- translation-section: export-group-data-as-xlsx -->

### Export all group data as XLSX

Select **Export all group data as XLSX** to generate a single `.xlsx` spreadsheet workbook in the background. When it is ready, Loomio emails you a download link valid for one week.

The workbook contains seven tabs (`Groups`, `Memberships`, `Discussions`, `Comments`, `Polls`, `Stances`, and `Outcomes`) with the same columns as the CSV zip export, frozen bold header rows, and text cells written safely so user text is never evaluated as a formula. Because the XLSX format limits individual cells to 32,767 characters, very long posts are truncated in `.xlsx`; use the CSV zip or JSON export when you need full untruncated text.

<!-- translation-section: export-group-data-as-csv -->

### Export all group data as CSV (zip)

Select **Export all group data as CSV (zip)** to prepare a background export. When it finishes, Loomio emails you a link (valid for one week) to download a `.zip` archive containing one separate `.csv` file for each table:

- `groups.csv` — the group and included subgroups (`ID`, `Key`, `Name`, `Description`, `Created at`)
- `memberships.csv` — active memberships across included groups, with the same columns as **Export members as CSV**
- `discussions.csv` — kept discussion threads (`ID`, `Group ID`, `Group name`, `Topic ID`, `Author ID`, `Author name`, `Title`, `Description`, `Created at`); standalone polls appear in `polls.csv` rather than here
- `comments.csv` — kept comments (`ID`, `Group ID`, `Topic ID`, `Author ID`, `Author name`, `Title`, `Body`, `Created at`)
- `polls.csv` — exportable polls (`ID`, `Key`, `Group ID`, `Group name`, `Topic ID`, `Author ID`, `Author name`, `Title`, `Details`, `Poll type`, `Weighted voting`, `Anonymous`, `Hide results`, `Vote count cast`, `Vote count eligible`, `Opened at`, `Closing at`, `Closed at`, `Created at`)
- `stances.csv` — individual votes (`ID`, `Poll ID`, `Participant ID`, `Author name`, `Weight`, `Reason`, `Latest`, `Cast at`, `Created at`, `Updated at`)
- `outcomes.csv` — recorded poll outcomes (`ID`, `Poll ID`, `Author ID`, `Statement`, `Created at`, `Updated at`)

`Topic ID` links rows that belong to the same thread across `discussions.csv`, `polls.csv`, and `comments.csv`. Because each table is in its own CSV file with a single header row, you can open any file directly in LibreOffice, Google Sheets, Numbers, Excel, or a data script and sort or filter it without manual cleanup.

<!-- translation-section: export-group-data-as-html -->

### Export group archive as HTML (zip)

Select **Export group archive as HTML (zip)** to generate a browsable offline HTML archive of your group in the background. When it is ready, Loomio emails you a download link valid for one week.

Unzip the download and open `index.html` in any web browser. The archive mirrors your group's layout with linked pages for:

- The main group and each included subgroup, with tabs and live filtering for **Threads**, **Polls**, **Members**, and **Subgroups**
- Every kept discussion thread (`threads/`), including its full unpaginated activity stream, comments, embedded poll results, and links to each poll
- Every exportable poll (`polls/`), showing voting rules, results, outcomes, individual votes and reasons (for non-anonymous polls), and comments on standalone polls

Pages in the archive use the same printable layout you get when choosing **Print** on a thread or poll in Loomio. Member email addresses are omitted from the member directory.

<!-- translation-section: export-group-data-as-json -->

### Export group data as JSON

Use JSON to take a complete backup or move your group data to a self-hosted Loomio server. Loomio builds the export in the background and emails you a download link valid for one week.

The JSON export includes:

- The group, its members, and membership requests
- Threads, comments, reactions, tags, templates, notifications, and related records from included groups
- Polls, options, votes, and outcomes; an anonymous poll is included only after it has closed
- Subgroups you belong to
- Open, Closed, and Visible to parent group subgroups when you export their parent group as a parent group admin, even if you do not belong to those subgroups
- References to files and images attached to the included content

<!-- translation-section: what-group-exports-exclude -->

### What group exports exclude

To protect member privacy and voting integrity, group exports (CSV, XLSX, HTML, and JSON) do not include:

- Secret subgroups you do not belong to, including their membership and content
- Subgroups or records that have been deleted or are awaiting deletion
- Anonymous polls that have not closed
- Votes or outcomes from open polls configured to hide results until voting is closed (in CSV, XLSX, and HTML exports)
- Redacted vote reasons
- Direct threads and polls that do not belong to the group

<!-- translation-section: export-individual-poll -->

## Export an individual poll

To export detailed results and every vote for a single poll, open the poll's actions menu (`...`) and select **Print**, **Export results (XLSX)**, or **Export results (CSV)**. Anyone who can view the poll can print it, and anyone who can view it can export XLSX or CSV once its results are available; polls set to hide results until voting is closed hide results and votes until closing.

**Export results (XLSX)** downloads a single `.xlsx` workbook immediately with three clean tabs:

- `Poll` — key-value summary of poll metadata, participation counts, group and thread context, outcome, and URL
- `Options` — each option's rank, vote count, unweighted score, weighted score, percentages, and average
- `Votes` — each voter row with `voter_id`, `voter_name`, `member_title`, `delegate`, `vote_weight`, `created_at`, `updated_at`, `cast_at`, `none_of_the_above`, `reason`, `reason_format`, and one column per poll option (`cast_at` is blank for people who were invited to vote but have not cast a vote; identifying timestamps and vote weights are omitted on anonymous polls)

**Export results (CSV)** downloads the same three sections (`poll`, `poll_options`, `votes`) in a single `.csv` file.

For Single Transferable Vote (STV) elections, you can also select **Export ballots (BLT)** from the poll's actions menu to download ballot patterns in OpenSTV `.blt` format for independent verification.

<!-- translation-section: import-your-group-data-on-another-loomio-server -->

## Import your group data on another Loomio server

This section is for administrators running a self-hosted Loomio server. For setup instructions, see the [Loomio repository](https://github.com/loomio/loomio).

1. Copy the `.json` file to the container's `import` folder:

```sh
scp your-group-data.json username@some-domain.org:loomio-deploy/import
```

2. Open the Rails console in the running container:

```sh
docker exec -ti loomio-app rails console
```

3. Run the import service:

```ruby
GroupExportService.import('/import/your-group-data.json')
```
