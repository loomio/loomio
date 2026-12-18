# Roadmap and open questions

Part of [Proposal: chat-native participation, vote delegation and STAR voting](README.md).

## Phased roadmap

Each phase can ship and be useful on its own. The order puts small, self-contained work first and the work with the most outside dependencies last.

| Phase | Work | Depends on |
| --- | --- | --- |
| 0 | Discuss with maintainers. Decide the architecture for interactive chat and the names (vote delegation, proxies). | — |
| 1 | [STAR voting](star-voting.md) as a new poll type | — |
| 2 | [Vote delegation](vote-delegation.md) in the web app: single proxy first, then liquid with chain and proxy limits | Security review |
| 3 | [Linking chat accounts to Loomio accounts](identity-linking.md) (two-sided confirmation, Connected accounts settings, recording which channel each action came from); interactive Slack and Discord: proposal cards with voting, optional comment mirroring, delegation commands | Phase 0 decisions; security review; Slack Marketplace listing |
| 4 | Native voting scopes in the mobile protocol; iMessage extension in the iOS app; native voting in the Android and desktop apps; voting by email with a confirmation page | Security review; App Store review |
| 5 | Linking WhatsApp accounts and verifying phone numbers; SMS reply codes; WhatsApp and SMS invitations, reminders and quick votes | Messaging provider accounts; cost decisions |
| 6 | IRV and Condorcet counting, recounts, amendments to proposals, multi-contest ballots, meeting mode ([Competitive landscape](competitive-landscape.md#gaps-worth-closing)) | Separate design discussions |

User-facing phases also need user-manual pages, screenshots and translations, following `docs/agents/user_manual.md`.

## Risks

- **Maintenance cost of chat apps.** Each interactive integration has its own API, review process, rate limits and changes. Loomio retired its Slack app once before. Mitigations:
  - start with two providers (Slack and Discord);
  - share one inbound service and one delivery channel across providers;
  - keep provider-specific code limited to signature checks and rendering.
- **Messaging costs.** WhatsApp templates and SMS are charged per message. Costs grow with group size and must be allocated somehow: included in a plan, passed through, or available only on self-hosted installations that bring their own provider account.
- **Content stored outside Loomio.** Content mirrored into chat platforms is subject to their retention and data residency, not Loomio's. This matters for groups that choose loomio.eu for data residency. Mirroring is opt-in for that reason.
- **Platform terms.** Meta, Apple and carriers set rules on business messaging and can change them. The proposal avoids unofficial integrations for this reason.
- **Concentrated power through delegation.** Long delegation chains can concentrate many votes in a few hands. Defaults (off, chain length 1, optional cap per proxy) and transparency (visible delegations and proxy votes) reduce this.

## Open questions for maintainers

1. **The earlier Slack app.** What made it costly to keep? Was it Slack's app review, account-linking friction, low use, or maintenance? Does the shared-service design in [Experience and architecture](experience-and-architecture.md) address it?
2. **Liquid delegation and deliberation.** Does standing liquid delegation fit Loomio's emphasis on discussion, or should Loomio offer only single proxies per meeting? Does showing a proxy's reasons to delegators make delegation more deliberative?
3. **Naming.** Are *vote delegation* and *proxy* the right terms alongside the existing *delegates*? Should *delegates* be renamed instead?
4. **Delegated votes at close.** Should delegated votes be calculated each time results are needed, recorded as stances when the poll closes, or both?
5. **Messaging costs.** How should WhatsApp and SMS costs work on hosted Loomio? Should these channels be available only to self-hosted installations at first?
6. **Edits to proposals.** If a proposal's text changes substantially after people have voted, should their votes be reset or flagged? This becomes more important when people vote from chat cards that showed the earlier text.
7. **Mobile scopes.** Should native voting be added to protocol version 1 or start version 2?
8. **Linking policy.** Is two-sided confirmation (browser and chat app) the right balance of safety and convenience? Should group admins be able to require it to be repeated periodically, or disable voting from particular channels such as SMS or Matrix?
9. **Members who use only a phone.** Loomio accounts need an email address today. Should a group admin be able to invite a member by phone number alone, with the phone as their only contact method? This affects account recovery, which `docs/system/authentication.md` bases on email.
