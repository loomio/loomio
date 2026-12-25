# Browsable HTML group archive and unified Print views

The group HTML export now produces a browsable offline HTML archive (`.zip`) matching Loomio's layout, and printing a thread or poll in the app uses the same canonical HTML views included in the archive.

## Browsable HTML group archive (zip)

Select **Export group archive as HTML (zip)** from **Settings** → **Export group data** to receive a zip archive you can unzip and open offline at `index.html`:

- **Group and subgroup pages:** Mirrors the group layout with tabs and live filtering for **Threads**, **Polls**, **Members**, and **Subgroups**. Member email addresses are omitted from the directory.
- **Linked thread and poll pages:** Every kept discussion thread opens with its full unpaginated activity stream, and every exportable poll opens with its rules, results, outcomes, cast votes and reasons, and standalone poll comments.
- **Same privacy boundaries:** Secret subgroups you do not belong to, deleted records, open anonymous polls, hidden results and votes on open polls set to hide results until closing, and redacted vote reasons are excluded.

## Unified Print views for threads, polls, and groups

Choosing **Print** on a thread or any poll (standalone or inside a discussion) now opens the same printable HTML layout used in the offline archive, with complete unpaginated discussion streams, poll results, and cast votes.
