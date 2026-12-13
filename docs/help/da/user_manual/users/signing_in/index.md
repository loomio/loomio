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
  introduction: e36083f3b171dc95
  sign-in-with-a-passkey: 6659cde0f4c531a3
  sign-in-with-email-and-password: a845f1a16434b937
  get-a-sign-in-code: 64a41d8632211a31
  create-an-account: 6d32a3f0b94a10fe
  sign-in-with-google: 5167ad66a0b49aa1
  other-loomio-sites: 75552801febcc614
  sign-out: 5d34d27aea62ab5a
title: Log ind
title_source: 824a1d703ce676bb
title_generated: 7ee8bd85146cc299
source_revision: 193d8527ef01974a0182b345e261d711114e73dd
source_file: docs/help/en/user_manual/users/signing_in/index.md
translated:
  provider: codex/gpt-6.1-sol
  'on': '2026-12-09'
---

<!-- translation-section: introduction -->

# Log ind

På Loomio.com kan du logge ind med en adgangsnøgle, din e-mailadresse og adgangskode, en loginkode sendt via e-mail eller Google. Vælg den metode, der passer dig bedst.

![Loomios loginformular med adgangsnøgle, e-mailadresse, adgangskode og kode sendt via e-mail](sign_in_email.png)

<!-- translation-section: sign-in-with-a-passkey -->

## Log ind med en adgangsnøgle

Vælg **Brug en adgangsnøgle** – du behøver ikke at indtaste en e-mailadresse først. Din browser eller enhed viser dine tilgængelige Loomio-adgangsnøgler og beder dig låse en af dem op med din skærmlås, dit fingeraftryk, ansigtsgenkendelse, din pinkode eller en sikkerhedsnøgle.

Du kan tilføje, navngive og fjerne adgangsnøgler under **Brugerindstillinger → Adgangsnøgler**. Af sikkerhedshensyn kan Loomio bede dig logge ind igen, før du ændrer dem. Giv hver adgangsnøgle et tydeligt navn, f.eks. “Arbejdscomputer” eller “Telefon”. Adgangsnøgler hører til det Loomio-websted, hvor du oprettede dem, og kan synkroniseres mellem enheder via din enhed eller adgangskodeadministrator.

<!-- translation-section: sign-in-with-email-and-password -->

## Log ind med e-mailadresse og adgangskode

Indtast din e-mailadresse og adgangskode, og vælg **Log ind**. For at beskytte dit privatliv viser Loomio den samme fejlmeddelelse, uanset om e-mailadressen eller adgangskoden er forkert.

Hvis du endnu ikke har tilføjet en adgangsnøgle, tilbyder Loomio at tilføje en, når du har logget ind. Du kan afvise opfordringen, og Loomio husker dit valg.

Hvis du ikke har en adgangskode eller ikke kan huske den, skal du vælge **Send mig en kode** i stedet.

<!-- translation-section: get-a-sign-in-code -->

## Få en loginkode

Vælg **Send mig en kode**, indtast din e-mailadresse, og indsend formularen. For at beskytte dit privatliv viser Loomio den samme bekræftelse, uanset om adressen er knyttet til en konto eller ej.

Hvis adressen er knyttet til din konto, sender Loomio dig en sekscifret kode via e-mail. Gå tilbage til loginformularen, indtast koden, og vælg **Log ind**. Koder udløber efter 24 timer og kan kun bruges én gang. Hvis e-mailen ikke kommer frem, skal du tjekke din spammappe og sikre dig, at du har indtastet den e-mailadresse, der er knyttet til din konto.

![Loomios formular til indtastning af en sekscifret loginkode](sign_in_code.png)

Når du har logget ind med en kode, tilbyder Loomio at oprette eller ændre din adgangskode eller tilføje en adgangsnøgle, hvis din browser understøtter adgangsnøgler. Du kan springe dette over og fortsætte med at bruge koder sendt via e-mail.

<!-- translation-section: create-an-account -->

## Opret en konto

Vælg **Opret konto**, og følg trinnene for at bekræfte din e-mailadresse.

For at beskytte dit privatliv skal du bruge den samme e-mailadresse, som du modtog din invitation til gruppen på. Hvis du har konti med flere forskellige e-mailadresser, kan du [sammenlægge dine konti](/en/user_manual/users/merge_accounts).

<!-- translation-section: sign-in-with-google -->

## Log ind med Google

Vælg **Log ind med Google**, og log ind med din Google-konto. Hvis en eksisterende Loomio-konto bruger den e-mailadresse, knytter Loomio Google til den. Ellers opretter Loomio en ny konto til dig.

<!-- translation-section: other-loomio-sites -->

## Andre Loomio-websteder

Organisationer, der selv hoster deres Loomio-websted, kan konfigurere forskellige loginmetoder. Et websted kan tilbyde adgangskoder, koder sendt via e-mail, adgangsnøgler, Google, SAML eller en anden OAuth-udbyder side om side.

Nogle websteder kræver en invitation, før du kan oprette en konto. På disse websteder vises **Opret konto** kun, når du følger et invitationslink.

Nogle private websteder kræver, at du logger ind via din organisations system til enkeltlogon (SSO). Disse websteder tilbyder ikke Loomio-adgangskoder, koder sendt via e-mail eller adgangsnøgler og lader dig ikke oprette en særskilt Loomio-konto. Hvis din organisation bruger adgangsnøgler, bruger du dem via organisationens loginskærm.

<!-- translation-section: sign-out -->

## Log ud

Åbn sidepanelet, vælg dit navn, og vælg derefter **Log ud**. På en delt computer skal du altid logge ud, når du er færdig, i stedet for blot at lukke browserfanen.

Når du logger ud, afsluttes sessionen i den pågældende browser med det samme. Til brug ved sikkerhedsundersøgelser gemmer Loomio som standard sessionens IP-adresse, browseroplysninger samt start- og sluttidspunkt i 60 dage (dem, der driver private websteder, kan ændre denne periode). Hvis du sletter din konto permanent, fjernes denne sessionshistorik.
