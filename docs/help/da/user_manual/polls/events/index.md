---
sections:
  introduction: 958c4c9b9649f597
  schedule: bd69f316d2f0152c
  attendance: 9eb0de5f3b42648c
  changes: 12720ea0a416ae43
generated:
  introduction: 954da6850acb7150
  schedule: 9e7a5f601a7e119a
  attendance: 3d6a2d9fd5260b5a
  changes: 07effe53558f46eb
title: Begivenhedstilmelding
title_source: f9d5e50989eec0cc
title_generated: 49cec3f833ba66c5
source_revision: dbb3f4168778610efb3452d3a1bfa4e2796ca9de
source_file: docs/help/en/user_manual/polls/events/index.md
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-22'
---

<!-- translation-section: introduction -->

# Begivenheder

Brug **Begivenhedstilmelding** til at planlægge en begivenhed og bekræfte, hvem der kommer. Begivenheder har fuld kalenderintegration: inviterede modtager standard kalenderinvitationer (`.ics`) og kan acceptere, markere som foreløbig eller afvise direkte fra deres kalenderapp – eller svare i Loomio med **Deltager**, **Måske** eller **Deltager ikke**.

Vælg **Begivenhedstilmelding**, når du starter en afstemning, vælg **Opret begivenhed** i [gruppe- eller oversigtskalenderen](/en/user_manual/groups/calendar), eller vælg **Opret en begivenhed** på en [konklusion for en tidsafstemning](/en/user_manual/polls/meeting_polls#share-an-outcome). En tidsafstemning finder det bedste tidspunkt; en begivenhed beder folk om at bekræfte deltagelse på det valgte tidspunkt.

<!-- translation-section: schedule -->

## Planlæg en begivenhed

![Planlæg en begivenhed](event_form.png)

Giv begivenheden en titel, start- og sluttidspunkt samt en lokation eller et mødelink. Vælg begivenhedens tidszone, eller vælg **Hele dagen** for en begivenhed, der varer en eller flere hele dage. Angiv en svarfrist; som standard lukker tilmeldingen, når begivenheden starter.

Begivenheder bruger de samme tilladelser som andre afstemninger. Folk, der kan starte afstemninger, kan oprette begivenheder, og trådadmins kan redigere eller aflyse dem. Deltagelsessvar er med navn og har samme vægt.

<!-- translation-section: attendance -->

## Bekræft deltagelse og kalendersvar

![Bekræft deltagelse i en begivenhedsafstemning](event_attendance.png)

Inviter folk ved hjælp af begivenhedens vælgerindstillinger. Hver inviteret modtager en standard kalenderinvitation, der fungerer med Google Kalender, Apple Kalender (iCloud), Outlook og Microsoft 365, Fastmail, Proton Mail, Yahoo, Zoho og andre kalenderapps, der understøtter e-mailsvar (iMIP).

Når nogen svarer i deres kalenderapp, registrerer Loomio automatisk deres stemme:

- **Acceptere** registrerer **Deltager**.
- **Foreløbig / Måske** registrerer **Måske**.
- **Nedgang** registrerer **Deltager ikke**.

Folk kan også svare eller ændre deres svar direkte i Loomio ved hjælp af mulighederne **Deltager**, **Måske** og **Deltager ikke**. Hvis en kalenderapp ikke sender e-mailsvar, kan du bruge linket i invitationen til at svare i Loomio.

**Intet svar** betyder, at Loomio ikke har noget deltagelsessvar fra personen. Det angiver ikke, om de har modtaget eller læst invitationen. Oplysninger om e-maillevering er adskilt fra deltagelse.

Deltagelse vises som tre grupper — **Deltager**, **Måske** og **Deltager ikke** — som hver viser et antal og deltageravatarer, med navne når du holder markøren over eller fokuserer. Vælg **Vis flere** for at indlæse flere avatarer i større grupper. **Intet svar** vises separat nedenfor.

<!-- translation-section: changes -->

## Ændr eller aflys en begivenhed

Redigering af begivenhedens titel, lokation, detaljer eller tidsplan sender opdaterede kalenderinvitationer til alle, der tidligere har modtaget en, så posten opdateres i deres kalenderapp. En ændring af start- eller sluttidspunktet beder om nye deltagelsesbekræftelser.

Vælg **Aflys begivenhed** for at aflyse begivenheden og sende kalenderaflysninger, så begivenheden markeres som aflyst i de inviteredes kalendere. Hvis du lukker deltagelsen tidligt, afsluttes svarene, mens begivenheden forbliver planlagt.

Hvis du ændrer din e-mailadresse i Loomio, roteres dine personlige kalenderinvitationsadresser automatisk, så svar fortsat matcher din aktuelle e-mailadresse.

Begivenheder vises også i [gruppe- og oversigtskalenderne](/en/user_manual/groups/calendar). Ved at abonnere på en gruppekalender kan folk følge kommende arbejde; de skal stadig svare på hver begivenhed (i Loomio eller via dens kalenderinvitation) for at bekræfte deltagelse.
