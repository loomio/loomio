# STAR voting

Part of [Proposal: chat-native participation, vote delegation and STAR voting](README.md). See also [Competitive landscape](competitive-landscape.md).

## What it is

STAR stands for Score Then Automatic Runoff. Each person scores every option from 0 to 5 stars. Counting has two rounds ([STAR Voting technical specifications](https://www.starvoting.org/technical_specifications), [Wikipedia](https://en.wikipedia.org/wiki/STAR_voting)):

1. **Scoring round:** add up each option's scores. The two options with the highest totals are the finalists.
2. **Automatic runoff:** for each ballot, the finalist that ballot scored higher gets one vote. The finalist preferred by more ballots wins. A ballot that scores both finalists equally counts as having no preference.

The scores reward options that many people like, as Score voting does. The runoff means that a voter's preference between the two finalists decides the result, so inflating scores gains nothing.

## Why Loomio should offer it

Loomio's Score poll adds up scores and the highest total wins. That rewards strategic voting: giving the favourite option 5 and everything else 0. STAR keeps the expressive ballot and removes most of that incentive. Accord offered it alongside its other voting methods. Implementing it is small and self-contained, which makes it a good first phase.

## Tie-breaks

Tie-breaks follow the STAR Voting technical specifications:

- **A tie for a place in the runoff** goes to the option preferred (scored higher) by more voters.
- **A tie in the runoff** goes to the option with the higher total score.
- If a tie remains, it is reported as a tie. A person decides, as with other Loomio polls, and records it in the outcome.

## Design

- **Poll type:** add `star` to `config/poll_types.yml`. Its ballot reuses the Score interface, with a fixed range of 0 to 5.
- **Counting:** a `StarCountService`, following the same pattern as `StvCountService` (`app/services/stv_count_service.rb`). It stores both rounds in `custom_fields`, as STV stores its rounds.
- **Anonymous polls:** supported. `AnonymousBallotChoice` keeps the score for each ballot, which the runoff needs.
- **Vote weights:** supported. A ballot's weight applies in both rounds.
- **Vote delegation:** supported. A delegator's ballot copies their proxy's scores (see [Vote delegation](vote-delegation.md)).
- **Results:** show the scoring-round totals, the two finalists, and the runoff count, with the number of ballots that preferred each finalist and the number with no preference. The Markdown summary used by chat integrations and exports goes through `PollMarkdownResultsService`.
- **Export:** include each ballot's scores in the CSV export.
- **Chat:** in Slack and Discord, one select menu per option, from 0 to 5. In WhatsApp, SMS and iMessage cards without the app, send a link to the web ballot.

## Later: multi-winner STAR

The STAR specifications also define Bloc STAR, which fills several seats from a single scoring round, and Proportional STAR, which has a scoring round for each seat. These could sit alongside STV for elections. They are not part of the first phase.
