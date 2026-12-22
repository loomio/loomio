---
title: Kiezers beheren
source_revision: 1a05b2922c155f10c3a3c2750afd7a24649fbb1a
source_file: docs/help/en/user_manual/polls/manage_voters/index.md
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-21'
sections:
  introduction: f7d810a69d1f052c
  invite-people-to-vote-in-a-poll: c559307ed1c2b261
  invite-guests-or-experts: f494b173ae42aad1
  remove-people-from-the-poll: d38ccacc0fb87c04
  remind-people-to-vote: 29d631b9a1237703
  view-notification-history: 60811e3a8660b052
  choose-an-audience: 85a3ee35d89be524
  check-your-recipients: 56d5d0f926eaec03
  new-members-setting: 26e335af35ddf358
  manage-voters-after-saving: 13bc32feee4ee9a8
  adding-voters-before-vs-after-opening: 3d0ee99cd271ccae
  remind: 2bec876826565be6
generated:
  introduction: a16d74ef9624af5e
  invite-people-to-vote-in-a-poll: 6c8daa909e7339fa
  invite-guests-or-experts: 1b0b06fe28d7e748
  remove-people-from-the-poll: d2f92f6c5cfe7810
  remind-people-to-vote: 51a902becd24ed88
  view-notification-history: 87c6c34885744adf
  choose-an-audience: 4455661cd9c7140e
  check-your-recipients: d67057da6eff0f25
  new-members-setting: ca76014ea7154542
  manage-voters-after-saving: fd7a7b9661d1071a
  adding-voters-before-vs-after-opening: bbb1bb5519767923
  remind: 07a9869d6180dcd3
title_source: 10858faa0464257e
title_generated: 287e0109694865f8
---

<!-- translation-section: introduction -->

# Kiezers beheren

Kies wie kan stemmen in stap 2 (**Kiezers**) bij het aanmaken van een voorstel of peiling, en heropen **Kiezers beheren** op de peiling op elk gewenst moment daarna om kiezers te bekijken, mensen toe te voegen of te verwijderen, of stemgewichten aan te passen.

<!-- translation-section: invite-people-to-vote-in-a-poll -->

<a id="invite-people-to-vote"></a>
<a id="invite-people-to-vote-in-a-poll"></a>
<a id="add-voters-to-the-poll"></a>

## Kies kiezers

Wanneer je een peiling aanmaakt, begint stap 2 (**Kiezers**) vooraf ingevuld met het standaard kiezerspubliek van het sjabloon: jouw groep (of thread), de [afgevaardigden](/en/user_manual/groups/delegated_voters) ervan, of leeg zodat je specifieke mensen kunt kiezen. Er wordt niets opgeslagen of verstuurd tot stap 3 (**Openen & sluiten**).

<!-- translation-section: choose-an-audience -->

### Kies een doelgroep

Selecteer het lege veld **Zoek of nodig kiezers uit** om suggesties te bekijken. Ze verschijnen in deze volgorde:

- jouw groep
- **Afgevaardigden van** jouw groep, als jouw groep [afgevaardigde kiezers](/en/user_manual/groups/delegated_voters) heeft
- gekoppelde chatruimtes, zoals Slack of Microsoft Teams
- subgroepen en de hoofdgroep
- individuele leden

In een [directe thread](/en/user_manual/discussions/direct_discussions) biedt de lijst **Iedereen in de thread** aan in plaats van een groep.

![Het venster Kiezers beheren met suggesties voor de groep, haar afgevaardigden, een chatruimte en een subgroep](proposal_invite.png)

<a id="invite-a-subgroup-to-vote"></a>

Selecteer een doelgroep om die mensen samen op te nemen. Als je bijvoorbeeld **All Hands Sailing Club** selecteert, wordt iedereen in die groep opgenomen. Je kunt ook een gekoppelde chatruimte selecteren om de uitnodiging daar te plaatsen—als je een uitnodiging in een chatruimte plaatst, worden de leden ervan niet als kiezers toegevoegd.

<!-- translation-section: check-your-recipients -->

### Controleer wie er is opgenomen

Nadat je een doelgroep hebt geselecteerd, toont het veld de naam en het aantal mensen dat wordt opgenomen. Controleer dit aantal voordat je verdergaat.

Selecteer de naam van de doelgroep om de afzonderlijke personen weer te geven. Je kunt vervolgens **×** naast een persoon selecteren om die persoon buiten deze peiling te laten. Hiermee verwijder je die persoon niet uit de groep.

![De doelgroep van de groep uitgeklapt tot afzonderlijke personen, elk met een knop om die persoon te verwijderen](proposal_invite_expand.png)

<!-- translation-section: invite-guests-or-experts -->

<a id="invite-guests-or-experts"></a>

### Voeg mensen toe op naam of e-mailadres

Je kunt ook de naam van een persoon typen en die persoon uit de suggesties selecteren, of een e-mailadres invoeren om iemand nieuw uit te nodigen. Je kunt meerdere mensen tegelijk toevoegen.

![Een uitnodiging aan een groepslid en een gast via e-mail, met een bericht dat klaarstaat om te versturen](proposal_invite_guest.png)

Gasten krijgen toegang tot deze peiling. Als de peiling in een thread staat, kunnen ze ook die thread en de reacties lezen. De uitnodiging geeft hen geen toestemming om in de thread te reageren, in andere peilingen in die thread te stemmen of andere threads in de groep te bekijken.

<!-- translation-section: new-members-setting -->

### Automatisch stemmen voor nieuwe leden

Wanneer de eigen groep van je peiling (of thread, in een directe thread) is geselecteerd, staat **Geef ook stemmen aan mensen die later lid worden van deze groep** (of **later deelnemen aan deze thread**) standaard aangevinkt, zodat toekomstige leden automatisch een stem ontvangen. Vink dit uit als je een vaste kiezerslijst wilt, bijvoorbeeld voor een verkiezing met een peildatum. Wanneer je afgevaardigden of individuele personen uitnodigt, ontvangen nieuwe groepsleden niet automatisch een stem.

Selecteer bij het aanmaken van een peiling **Volgende: Openen & sluiten** om het stemmen nu te openen, een openingstijd in te plannen of **Opslaan als concept (later openen)** te kiezen (bijvoorbeeld als je aangepaste [stemgewichten](/en/user_manual/polls/weighted_voting) wilt instellen voordat het stemmen opent). Zie [Stap 3: Openen & sluiten](../settings/#open-and-close).

<!-- translation-section: manage-voters-after-saving -->

<a id="engage-people-while-a-poll-is-running"></a>

## Kiezers beheren op een opgeslagen peiling

Selecteer **Kiezers beheren** op een concept-, geplande of open peiling om de huidige kiezerslijst te bekijken, kiezers toe te voegen of te verwijderen, of stemgewichten aan te passen. Bestaande kiezers verschijnen met de meest recent toegevoegde mensen bovenaan; typ een naam in **Zoek of nodig kiezers uit** om de lijst te filteren, of gebruik de paginaknoppen om door langere lijsten te bladeren.

<!-- translation-section: adding-voters-before-vs-after-opening -->

### Kiezers toevoegen voor versus tijdens het stemmen

- **Voordat het stemmen opent (concept of gepland):** Mensen toevoegen in **Kiezers beheren** voegt hen stilzwijgend toe zonder meldingen te versturen (**Kiezers toevoegen**). Wanneer je klaar bent om kiezers op de hoogte te brengen en het stemmen te starten, gebruik je **Stemmen openen** of **Openen & sluiten** op de peiling.
- **Terwijl het stemmen open is:** Selecteer mensen of doelgroepen, voeg een optioneel bericht toe waarin je uitlegt waarover ze beslissen, en selecteer **Uitnodigen**. Laat **Meldingen verzenden** aangevinkt om de mensen die je uitnodigt een melding te sturen, of vink dit uit om hen zonder melding toe te voegen.

Wanneer automatisch stemmen voor nieuwe leden is ingeschakeld, kunnen thread admins dit ook uitschakelen in **Kiezers beheren**.

<!-- translation-section: remove-people-from-the-poll -->

### Kiezers verwijderen en stemgewichten aanpassen

Selecteer de prullenbakknop naast een persoon en bevestig met **Verwijder kiezer** om de stem van die persoon in deze peiling in te trekken. Iemand die bijvoorbeeld een peiling voor een bestuur opzet, kan zichzelf verwijderen als die niet bevoegd is om te stemmen.

![Het venster Kiezers beheren met bestaande kiezers, waarbij de prullenbakknop van een kiezer is gemarkeerd](proposal_invite_remove.png)

Kiezers kunnen niet meer uit een anonieme peiling worden verwijderd nadat het stemmen is geopend.

Bij peilingen met [gewogen stemmen](/en/user_manual/polls/weighted_voting) kunnen thread admins het stemgewicht naast de naam van een kiezer selecteren om het aan te passen, of **Alle stemgewichten instellen** selecteren om ieders stemgewicht opnieuw in te stellen. Bij anonieme gewogen peilingen kunnen stemgewichten alleen worden aangepast voordat het stemmen opent.

<!-- translation-section: remind-people-to-vote -->

## Herinner kiezers en bekijk de geschiedenis

<!-- translation-section: remind -->

### Herinner mensen eraan om te stemmen

Selecteer **Herinneren** bij een open peiling, kies de ontvangers (zoals **Mensen die nog niet gestemd hebben**), voeg een bericht toe en selecteer **Herinneren** om het te versturen.

Om kiezers in meerdere open peilingen tegelijk te herinneren, open je het tabblad **Peilingen**, selecteer je de peilingpictogrammen voor de peilingen die je wilt opnemen en kies je **Herinneren**. Je kunt mensen herinneren die nog niet gestemd hebben of iedereen die is uitgenodigd om te stemmen; als een geselecteerde peiling anoniem is, kunnen herinneringen alleen worden verstuurd naar iedereen die is uitgenodigd om te stemmen.

![Een herinnering aan mensen die nog niet gestemd hebben, met een bericht over de uiterste datum voor het besluit](proposal_remind.png)

<!-- translation-section: view-notification-history -->

### Bekijk de meldingsgeschiedenis

Open het menu met drie puntjes (**⋯**) van de peiling en selecteer **Meldingsgeschiedenis** om te zien wie is uitgenodigd, wanneer elke uitnodiging is verstuurd en of deze is gelezen, als die informatie beschikbaar is.

![Meldingsgeschiedenis met de ontvangers van een uitnodiging voor een peiling](../settings/proposal_notification_history.png)

<a id="close-early"></a>
<a id="reopen"></a>

Zie [Een peiling beheren](../settings/#open-reschedule-close-or-reopen) om een peiling te openen, opnieuw in te plannen, vroegtijdig te sluiten of te heropenen.
