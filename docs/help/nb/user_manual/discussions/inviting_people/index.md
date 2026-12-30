---
sections:
  introduction: d7b020cbed90ea35
  open-invite-people: 14c56fa23c82d320
  choose-an-audience: 2566d18a119bc261
  check-your-recipients: d0c0086f072a82c9
  invite-by-name-or-email: 2d5b006d863d7491
  guest-access: 542a733af0be1ca3
  send-invitations-and-notifications: 9a2b42b6479c7241
  manage-thread-members: 30d7c1bf9ac4ab84
generated:
  introduction: b6df6e76a62d53c9
  open-invite-people: 673442bd5b95bae8
  choose-an-audience: 7e73b1127208e2ed
  check-your-recipients: ff1719287d601e6b
  invite-by-name-or-email: 66ac836d499e814c
  guest-access: '08eb4d2900249741'
  send-invitations-and-notifications: 13569196b0493ba9
  manage-thread-members: c4c4561f3aed89b2
title: Inviter personer
title_source: b926eb8921d85971
title_generated: 1425d9643f1eb379
source_revision: e644eea096d1edab6d0ad75029c649f2f098772c
source_file: docs/help/en/user_manual/discussions/inviting_people/index.md
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-30'
---

<!-- translation-section: introduction -->

# Inviter personer til en diskusjon

Inviter personer for å gjøre dem oppmerksomme på en diskusjon eller gi gjester tilgang til en bestemt tråd. Du kan invitere gruppen din, en undergruppe, hovedgruppen eller enkeltpersoner, og du kan legge ut invitasjoner i tilkoblede chatterom.

<!-- translation-section: open-invite-people -->

## Åpne Inviter folk

Velg **Inviter folk** i sidepanelet til høyre i tråden for å åpne **Administrer trådmedlemmer**.

<!-- translation-section: choose-an-audience -->

## Velg mottakere

Velg det tomme feltet **Finn eller inviter folk** for å se tilgjengelige grupper og kanaler:

- gruppen diskusjonen tilhører
- **Delegater for** en gruppe, hvis den har [delegerte velgere](/en/user_manual/groups/delegated_voters)
- tilkoblede chatterom, som Slack eller Microsoft Teams
- undergrupper og hovedgruppen

![Administrer trådmedlemmer med forslag til gruppen, dens delegater, et tilkoblet chatterom og en undergruppe](thread_invite.png)

### Inviter gruppen din

Velg gruppens navn for å varsle medlemmene om diskusjonen. De har allerede tilgang gjennom gruppemedlemskapet sitt.

### Inviter en undergruppe eller hovedgruppen

Når du velger en annen gruppe, inviterer du medlemmene til denne diskusjonen. Alle som ikke tilhører diskusjonens egen gruppe, blir med som gjester: De kan lese og delta i denne tråden uten å bli med i gruppen eller se gruppens andre private diskusjoner.

For eksempel kan undergruppen **Committee** invitere hovedgruppen sin, **All Hands Sailing Club**, til å gå gjennom sikkerhetsrutinene for vinteren. Klubbmedlemmer som ikke er med i komiteen, blir med som gjester bare i denne tråden.

![Hovedgruppen All Hands Sailing Club valgt som mottaker av en invitasjon til en diskusjon i Committee, med antall mottakere og invitasjonsmelding](thread_invite_parent_group.png)

### Inviter delegater

Velg **Delegater for** en gruppe for å invitere bare gruppens delegerte velgere. Dette er nyttig når du vil be dem som er ansvarlige for en beslutning, om å diskutere den først.

### Legg ut i et chatterom

Velg et tilkoblet chatterom for å legge ut invitasjonen via chatboten. Når du legger ut i et chatterom, får ikke medlemmene tilgang til en privat diskusjon. Inviter dem som gjester hvis de trenger tilgang. Se [Chatintegrasjoner](/en/user_manual/integrations/chatbots).

<!-- translation-section: check-your-recipients -->

## Kontroller hvem som er inkludert

Når du har valgt en gruppe eller kanal, kontroller antall mottakere under feltet. Velg gruppenavnet for å vise enkeltpersonene, og velg deretter **×** ved siden av dem du vil utelate. Dette fjerner dem ikke fra gruppen eller tar fra dem tilgang de allerede har.

![Mottakerlisten for hovedgruppen utvidet til å vise individuelle klubbmedlemmer, med en fjerningsknapp ved siden av hvert navn](thread_invite_expand.png)

<!-- translation-section: invite-by-name-or-email -->

## Inviter personer med navn eller e-postadresse

Skriv inn navnet til en person og velg personen fra listen, eller skriv inn en e-postadresse for å invitere noen nye. Du kan inkludere flere personer i samme invitasjon.

![En gjest valgt med e-postadresse i Administrer trådmedlemmer](invite_guest.png)

<!-- translation-section: guest-access -->

## Hva gjester kan gjøre

Gjester kan lese tråden, inkludert tidligere kommentarer, og legge ut kommentarer og svar. Å invitere noen til en tråd gjør dem ikke til gruppemedlemmer og gir dem ikke tilgang til andre private diskusjoner i gruppen.

Gjester får automatisk en stemme i åpne avstemninger som er satt opp til å gi stemmer til nye trådmedlemmer. For andre avstemninger, legg dem til separat via [Administrer velgere](/en/user_manual/polls/manage_voters).

Gruppeadministratorer og moderatorer kan invitere gjester når gruppens abonnement støtter gjestetilgang. Gruppemedlemmer kan også invitere gjester når [Medlemmer kan invitere gjester](/en/user_manual/groups/settings/permissions#members-can-invite-guests) er aktivert.

<!-- translation-section: send-invitations-and-notifications -->

## Send invitasjoner og varsler

Legg eventuelt til en melding som forklarer hvorfor du inviterer personene, og velg deretter **Inviter eller varsle**. Nye personer får en invitasjon. Personer som allerede har tilgang, får et varsel med meldingen din.

Mottakerne får et varsel i Loomio, og levering via e-post eller push avhenger av [varslingsinnstillingene](/en/user_manual/users/email_settings) deres. Å invitere personer gjør ikke at de abonnerer på e-post om hver nye kommentar. De kan velge sin egen varslingsinnstilling for tråden.

Åpne **Varslet** i trådens sidepanel for å se hvem som ble varslet, og om hvert varsel ble lest eller åpnet, når denne informasjonen er tilgjengelig. **Sett av** viser hvem som har åpnet tråden. Se [Varsler og medlemmer](/en/user_manual/discussions/using_discussions#notifications-and-members).

<!-- translation-section: manage-thread-members -->

## Finn eller fjern et trådmedlem

Bruk **Finn eller inviter folk** for å filtrere listen over nåværende trådmedlemmer. Tøm feltet for å vise hele listen igjen, og bruk sidekontrollene for lengre lister. Når du velger mottakere, erstattes medlemslisten midlertidig med invitasjonsmeldingen til du sender invitasjonen eller tømmer utvalget.

Gruppeadministratorer, moderatorer og trådadministratorer kan fjerne en gjest ved å åpne menyen med tre prikker (**⋯**) ved siden av navnet og velge **Fjern fra diskusjonen**. Gruppemedlemmer beholder tilgangen gjennom gruppemedlemskapet sitt.
