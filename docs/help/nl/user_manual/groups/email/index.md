---
title: Start threads via e-mail
source_revision: d0dcdcc1f030f43de8892459818dea2526e7b19d
source_file: docs/help/en/user_manual/groups/email/index.md
translated:
  provider: codex/gemini-4-neon-low
  'on': '2027-01-03'
sections:
  introduction: 948c5e493211955f
  preventing-unauthorized-emails: 147ba98aecb5d9d5
generated:
  introduction: 6ed1a9ebf24ab15a
  preventing-unauthorized-emails: 17df90bc2b62d874
title_source: 237fd6ba6dc97991
title_generated: 67548ad07e366ccf
---

<!-- translation-section: introduction -->

# Start threads via e-mail

Elke Loomio-groep heeft een e-mailadres waarnaar je e-mails kunt sturen of doorsturen om een nieuwe thread te starten.

Open **Instellingen** op de groepspagina en selecteer **Start threads via e-mail** (of ga naar `/<your-group-handle>/settings/email`) om het adres te bekijken en te kopiëren.

![Locatie van Start threads via e-mail onder Instellingen op de groepspagina](email_email_button.png)

Als je een e-mail naar dit adres stuurt of doorstuurt, maakt Loomio een nieuwe discussiethread in de groep aan. Het onderwerp van de e-mail wordt de titel van de thread, de tekst van de e-mail wordt de beschrijving van de thread en bijgevoegde bestanden worden meegenomen. E-mailen naar dit adres start altijd een discussiethread en geen peiling.

Loomio koppelt het afzenderadres van de e-mail aan een groepslid en stelt dat lid in als auteur van de thread.

Om het adres te wijzigen of in te korten, kan een groepsadmin de handle van de groep bewerken in [Groepsprofiel](/en/user_manual/groups/settings/profile#handle).

<!-- translation-section: preventing-unauthorized-emails -->

## Ongeautoriseerde e-mails voorkomen

Om te voorkomen dat mensen die geen lid zijn threads starten, vereist Loomio dat het afzenderadres van een binnenkomende e-mail overeenkomt met het e-mailadres van een groepslid of een goedgekeurde alias voor die groep.

Als iemand een e-mail vanaf een onbekend adres stuurt, houdt Loomio de e-mail vast en brengt de groepsadmins op de hoogte. Op de pagina **Instellingen** → **Start threads via e-mail** van de groep zien groepsadmins **Niet-vrijgegeven e-mails** en **Aliassen en genegeerde adressen**. Selecteer een vastgehouden e-mail en kies **Goedkeuren** om deze vrij te geven en het adres van de afzender als alias voor een groepslid toe te voegen, of selecteer een of meer e-mails en kies **Blokkeer adres** om toekomstige e-mails van die adressen te weigeren.

Zodra een alias voor een groep is goedgekeurd, starten toekomstige e-mails vanaf dat adres direct threads. Groepsadmins kunnen op elk moment een alias verwijderen of een adres deblokkeren via **Aliassen en genegeerde adressen** op dezelfde pagina.

![Knoppen Goedkeuren en Blokkeer adres in de actiebalk voor een geselecteerde e-mail van een onbekend adres](email_unreleased_emails.png)
