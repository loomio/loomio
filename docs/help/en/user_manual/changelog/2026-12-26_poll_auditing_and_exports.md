# Poll auditing tools and voter roll exports

You can now reconcile issued, cast, and uncast votes directly on the **Votes** page and in poll **XLSX** and **CSV** exports:

- **Reconciliation summary on the Votes page:** Shows issued, cast, and not-voted counts (and vote weights on weighted polls), flags voters added after voting opened, lets you filter closed anonymous polls by **Voted** or **Not voted** once the participation threshold is met, and provides direct **Export XLSX**, **Export CSV**, and **Export BLT** actions.
- **Complete XLSX and CSV exports for anonymous polls:** Closed anonymous poll exports now include poll timing, quorum, and weighted totals on the **Poll** sheet and populate the **Voters** sheet with the eligible participation roll (respecting role visibility and the participation threshold).
- **Equal member auditing on anonymous weighted polls:** Admins and members have the same access to closed results and audit data. Once a weighted anonymous poll closes and reaches the participation threshold, every group member, poll voter, and poll admin sees each voter's locked vote weight on the **Votes** page and in exports so anyone can scrutineer the weighted sums; below that threshold, each voter sees only their own weight.
- **Pre-vote voter roll export:** Poll admins can export the eligible voter roll and configured vote weights as XLSX or CSV from **Manage voters** before voting opens (or while open, without voting status or results) for scrutineer review.
- **Auditing guide:** A new [Auditing poll results](/en/user_manual/polls/auditing_results) page in the user manual walks through how to audit named, anonymous unweighted, anonymous weighted, and STV election polls.
