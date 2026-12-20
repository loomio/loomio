<!-- translation-section: introduction -->

# Vote share requirements

Set a vote share requirement on an option when a proposal needs a minimum percentage of support, or must stay below a maximum percentage of opposition, to pass.

You can combine vote share requirements with a [quorum](/en/user_manual/polls/quorum/) to require both sufficient participation and a specific distribution of votes.

In the proposal form, select the edit icon beside an option.

<!-- translation-section: eligible-voters-and-votes-cast -->

## Eligible voters and votes cast

The percentage can be based on either **Votes cast** or **Eligible voters**, using one of four comparisons: **At least**, **More than**, **No more than**, or **Less than**.

**Eligible voters** means everyone who is able to vote in the proposal. **Votes cast** means only the votes that have been submitted.

A requirement of **At least 75%** of eligible voters passes when 75 percent or more of all eligible voters choose that option. A requirement of **More than 50%** of votes cast requires strictly more than half of submitted votes, so an exact 50–50 split does not pass.

A requirement based on votes cast evaluates only submitted votes, regardless of overall turnout. Add a [quorum](/en/user_manual/polls/quorum/) when your process also requires a minimum level of participation.

With [weighted voting](/en/user_manual/polls/weighted_voting), both bases use vote weights. **Vote weight cast** compares an option's weighted total to all vote weight cast. **Eligible vote weight** compares it to the weight of all eligible voters, including people who have not voted. For example, one voter with 70 of 100 eligible vote weight can meet a 60 percent agreement requirement based on eligible vote weight.

<!-- translation-section: exclude-from-votes-cast -->

## Exclude an option from votes cast

Check **Count toward quorum only** on an **Abstain** option when your rules count abstentions toward participation and quorum without diluting the percentage of votes cast for other options.

For example, in a proposal with **Yes**, **No**, and **Abstain**, excluding **Abstain** from votes cast and setting **Yes** to **More than 50% of Votes cast** means the proposal passes whenever more people vote **Yes** than **No**, regardless of how many choose **Abstain**. Anyone who votes **Abstain** still counts toward participation and quorum.

An option excluded from votes cast cannot itself be tested against **Votes cast** (or **Vote weight cast**), though it can still be tested against **Eligible voters** (or **Eligible vote weight**).

<!-- translation-section: different-vote-share-requirements -->

## Different vote share requirements

A proposal can have requirements on more than one option. For example:

- Agreement must be at least 75 percent of eligible voters.
- Abstention must be no more than 30 percent of votes cast.
- Block must be no more than 0 percent of votes cast.

Setting an option to **No more than 0%** is a common pattern. It means the proposal cannot pass if anyone chooses that option. Use it on **Block** so a single block stops the proposal. The built-in **Majority** template uses **More than 50% of Votes cast** on **Yes**.

With weighted voting, only a block with a positive vote weight exceeds a 0 percent requirement. A block with weight `0` adds no weight to the result.

You can also add requirements to a [poll template](/en/user_manual/polls/poll_templates/) so new proposals created from that template use them by default.

<!-- translation-section: detailed-example -->

## Detailed example

All Hands Sailing Club is voting on a bylaw motion to set 2026–27 annual dues at $165 standard and $75 student and hardship. Five committee members are eligible to vote.

The club's bylaws require a **60 percent quorum** (at least three of five members voting) and **at least 75 percent of votes cast** in agreement. Ryan edits the proposal's **Agree** option, enables its vote share requirement, and sets it to **At least 75% of Votes cast**.

![The Agree option requiring at least 75 percent of votes cast, showing the Votes cast and Eligible voters selector](./agree-vote-option.png)

Ryan also sets a 60 percent quorum. Ryan and Jo vote in agreement. **Agree** reaches 100 percent of votes cast—passing the 75 percent vote share requirement—but participation is only 40 percent, so the 60 percent quorum is not yet reached.

![Two of five people have voted in agreement, meeting the 75 percent vote share requirement but not the 60 percent quorum](./first-vote-breakdown.png)

Hannah and Tessa then agree, while Liam disagrees. All five people have voted (100 percent participation, meeting the 60 percent quorum), and four of five votes cast agree (80 percent, exceeding the 75 percent vote share requirement), so both requirements show green check marks.

![All five people have voted and both requirements are reached](./final-vote-breakdown.png)
