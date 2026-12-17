# Improved group and poll spreadsheet exports

Group admins now have dedicated CSV exports for members and polls, a single-file XLSX workbook (`.xlsx`) option with one tab per table, and full group CSV exports packaged as a zip of separate tables. Individual polls can also be exported as a three-tab XLSX workbook.

## Export members and polls as CSV

Group admins can request standalone `members.csv` and `polls.csv` exports from **Settings** → **Export group data**. Loomio prepares each file in the background and emails a download link valid for one week.

- **Members (CSV)** lists active memberships across the group and visible subgroups, including group name, member name, email, admin and moderator roles, title, delegate status, vote weight, and join dates.
- **Polls (CSV)** provides a decision register summarizing each poll's group, type, author, dates, participation counts, voting settings, outcome statement, and direct URL.

## Full group XLSX and CSV zip exports

- **Export all group data as XLSX** emails a single `.xlsx` workbook containing seven tabs (`Groups`, `Memberships`, `Discussions`, `Comments`, `Polls`, `Stances`, and `Outcomes`) so you can open, sort, and filter every table directly in LibreOffice, Google Sheets, Numbers, or Excel without unzipping.
- **Export all group data as CSV (zip)** now emails a `.zip` file containing one separate `.csv` file per table instead of stacking every table into one CSV file, with no spreadsheet cell-length limits.

Group spreadsheet and HTML exports follow the same privacy boundaries as JSON exports: secret subgroups you do not belong to, deleted records, open anonymous polls, and votes from open polls with results hidden until closing are excluded.

## Individual poll XLSX and CSV improvements

From a poll's actions menu (`...`), **Export results (XLSX)** downloads a three-tab `.xlsx` workbook (`Poll`, `Options`, and `Votes`) immediately. Both XLSX and CSV poll exports now include `cast_at` and `none_of_the_above` columns in the votes table so invited voters who have not voted can be distinguished clearly from voters who selected "None of the above".
