---
sections:
  introduction: 15eb32ac962bc715
  sign-in-with-a-passkey: 21c9e194bde3de1e
  sign-in-with-email-and-password: 4918f19e6c5c0e8e
  get-a-sign-in-code: 2857b8b8be3a9bee
  create-an-account: 9ac55c48d388b8a9
  sign-in-with-google: 22b4cd3763d09a34
  other-loomio-sites: 37ad63f50883c4b4
  sign-out: b4ab119ac81aad77
generated:
  introduction: aa10b6f0916f8bb7
  sign-in-with-a-passkey: 3fbeabdd3770e6a2
  sign-in-with-email-and-password: 8f132f825726aa24
  get-a-sign-in-code: 170029bc4df20733
  create-an-account: 362ebeab28117c59
  sign-in-with-google: '0628e54702bfba69'
  other-loomio-sites: 1ed5b59291710644
  sign-out: 2cc550bde45b5fc3
title: Logge inn
title_source: 824a1d703ce676bb
title_generated: 92de0db42f5885f0
source_revision: c3468cd2cca41e549a30703466c65aedc94e697e
source_file: docs/help/en/user_manual/users/signing_in/index.md
translated:
  provider: codex/gpt-6.1-sol
  'on': '2026-12-10'
---

<!-- translation-section: introduction -->

# Logge inn

På Loomio.com kan du logge inn med en tilgangsnøkkel, e-postadressen og passordet ditt, en innloggingskode sendt på e-post eller Google. Velg metoden som passer best for deg.

![Loomios innloggingsskjema med alternativer for tilgangsnøkkel, e-post, passord og kode sendt på e-post](sign_in_email.png)

<!-- translation-section: sign-in-with-a-passkey -->

## Logg inn med en tilgangsnøkkel

Velg **Bruk en tilgangsnøkkel** – du trenger ikke å skrive inn en e-postadresse først. Nettleseren eller enheten din viser de tilgjengelige Loomio-tilgangsnøklene dine og ber deg låse opp en av dem med skjermlås, fingeravtrykk, ansiktsgjenkjenning, PIN-kode eller sikkerhetsnøkkel.

Du kan legge til, navngi og fjerne tilgangsnøkler under **Brukerinnstillinger → Tilgangsnøkler**. Av sikkerhetshensyn kan Loomio be deg logge inn på nytt før du endrer dem. Gi hver tilgangsnøkkel et tydelig navn, for eksempel «Jobb-PC» eller «Telefon». Tilgangsnøkler tilhører Loomio-nettstedet der du opprettet dem, og kan synkroniseres mellom enheter via enheten eller passordbehandleren din.

<!-- translation-section: sign-in-with-email-and-password -->

## Logg inn med e-post og passord

Skriv inn e-postadressen og passordet ditt, og velg **Logg inn**. Av personvernhensyn viser Loomio den samme feilmeldingen enten e-postadressen eller passordet er feil.

Hvis du ikke har lagt til en tilgangsnøkkel ennå, tilbyr Loomio å legge til en etter at du har logget inn. Du kan avvise forespørselen, og Loomio husker valget ditt.

Hvis du ikke har et passord eller ikke husker det, velger du **Send meg en kode** i stedet.

<!-- translation-section: get-a-sign-in-code -->

## Få en innloggingskode

Velg **Send meg en kode**, skriv inn e-postadressen din og send inn skjemaet. Av personvernhensyn viser Loomio den samme bekreftelsen uansett om adressen tilhører en konto eller ikke.

Hvis adressen tilhører kontoen din, sender Loomio deg en sekssifret kode på e-post. Gå tilbake til innloggingsskjemaet, skriv inn koden og velg **Logg inn**. Koder utløper etter 24 timer og kan bare brukes én gang. Hvis e-posten ikke kommer, sjekk søppelpostmappen og kontroller at du skrev inn e-postadressen som er knyttet til kontoen din.

![Loomios skjema for å skrive inn en sekssifret innloggingskode](sign_in_code.png)

Etter at du har logget inn med en kode, tilbyr Loomio deg å opprette eller endre passordet ditt, eller legge til en tilgangsnøkkel hvis nettleseren din støtter det. Du kan hoppe over dette og fortsette å bruke koder sendt på e-post.

<!-- translation-section: create-an-account -->

## Opprett en konto

Velg **Opprett konto** og følg trinnene for å bekrefte e-postadressen din.

Av personvernhensyn bør du bruke den samme e-postadressen som gruppeinvitasjonen ble sendt til. Hvis du har kontoer med flere e-postadresser, kan du [slå sammen kontoene dine](/en/user_manual/users/merge_accounts).

<!-- translation-section: sign-in-with-google -->

## Logg inn med Google

Velg **Logg inn med Google** og logg inn med Google-kontoen din. Hvis en eksisterende Loomio-konto bruker denne e-postadressen, knytter Loomio Google til den. Ellers oppretter Loomio en ny konto for deg.

<!-- translation-section: other-loomio-sites -->

## Andre Loomio-nettsteder

Organisasjoner som drifter sitt eget Loomio-nettsted, kan konfigurere ulike innloggingsmetoder. Et nettsted kan tilby passord, koder sendt på e-post, tilgangsnøkler, Google, SAML eller en annen OAuth-leverandør side om side.

Noen nettsteder krever en invitasjon før du kan opprette en konto. På disse nettstedene vises **Opprett konto** bare når du følger en invitasjonslenke.

Noen private nettsteder krever at du logger inn via organisasjonens system for engangspålogging (SSO). Disse nettstedene tilbyr ikke Loomio-passord, koder sendt på e-post eller tilgangsnøkler, og lar deg ikke opprette en egen Loomio-konto. Hvis organisasjonen din bruker tilgangsnøkler, bruker du dem via organisasjonens innloggingsside.

<!-- translation-section: sign-out -->

## Logg ut

Åpne sidepanelet, velg navnet ditt og velg deretter **Logg ut**. På en delt datamaskin bør du alltid logge ut når du er ferdig, i stedet for bare å lukke nettleserfanen.

Når du logger ut, avsluttes økten i den nettleseren umiddelbart. For å kunne undersøke sikkerhetshendelser lagrer Loomio som standard øktens IP-adresse, nettleseropplysninger og start- og sluttidspunkt i 60 dager (de som drifter private nettsteder, kan endre denne perioden). Hvis du sletter kontoen din permanent, slettes også denne økthistorikken.
