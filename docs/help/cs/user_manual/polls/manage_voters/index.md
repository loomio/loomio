---
sections:
  introduction: ea21036eb694c27f
  invite-people-to-vote-in-a-poll: b17a019d31f661d9
  choose-an-audience: 1e834ad50b699686
  check-your-recipients: a3c7d47cd2674aed
  invite-guests-or-experts: 8cad53202bef398e
  send-the-invitations: cba897c1771abe8c
  engage-people-while-a-poll-is-running: d0eb90b4b53003bc
  add-voters-to-the-poll: 17ff9099cc6d4e17
  remove-people-from-the-poll: 1a2a5015e5c1b152
  remind-people-to-vote: 8cd3732f96027e4d
  view-notification-history: 72cd5a6688cb36d2
  close-early: e09d92a63b72c516
  reopen: f80ab5f17351d679
generated:
  introduction: 445b7b4961a5adca
  invite-people-to-vote-in-a-poll: 718b931df625c4d6
  choose-an-audience: 3b3c7ff6ef2a5160
  check-your-recipients: ee6521085cf67d7d
  invite-guests-or-experts: 65a99cd8ad5474ba
  send-the-invitations: d33e12cbe1e24516
  engage-people-while-a-poll-is-running: c0d3bfe1a0cd2e64
  add-voters-to-the-poll: cbce9dd2e79ce710
  remove-people-from-the-poll: 0adac3e418018e5a
  remind-people-to-vote: d93a3b55857511e4
  view-notification-history: 2f5c97311903b60d
  close-early: 11c98d8b12214099
  reopen: d17eb44b94d8c207
title: Správa hlasujících
title_source: 10858faa0464257e
title_generated: 49c82896dd029188
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-19'
source_revision: d93e440de695331315771f8508cf917397c142e9
source_file: docs/help/en/user_manual/polls/manage_voters/index.md
---

<!-- translation-section: introduction -->

# Správa hlasujících

Pomocí **Správy hlasujících** umožni lidem hlasovat a pozvi je k účasti v návrhu nebo anketě.

<!-- translation-section: invite-people-to-vote-in-a-poll -->

<a id="invite-people-to-vote-in-a-poll"></a>
<a id="add-voters-to-the-poll"></a>

## Pozvi lidi k hlasování

Po spuštění nebo naplánování ankety se automaticky otevře okno **Spravovat hlasující**, předvyplněné výchozím okruhem hlasujících ze šablony – tvou skupinou (nebo vláknem), jejími [delegáty](/en/user_manual/groups/delegated_voters), nebo prázdné pro výběr konkrétních lidí. Pokud okno zavřeš bez přidání hlasujících, anketa zobrazí výzvu k opětovnému otevření okna **Spravovat hlasující** a přidělení hlasů. Otevřít ho můžeš také kdykoli výběrem **Spravovat hlasující** u ankety.

<!-- translation-section: choose-an-audience -->

### Vyber příjemce

Vyber prázdné pole **Najít nebo pozvat hlasující** a zobrazí se návrhy. Zobrazují se v tomto pořadí:

- tvoje skupina
- **Delegáti skupiny**, pokud tvoje skupina má [delegované hlasující](/en/user_manual/groups/delegated_voters)
- propojené chatovací místnosti, například ve Slacku nebo Microsoft Teams
- podskupiny a nadřazená skupina
- jednotliví členové

V [přímém vlákně](/en/user_manual/discussions/direct_discussions) seznam místo skupiny nabízí možnost **Všichni ve vlákně**.

![Okno Spravovat hlasující s návrhy skupiny, jejích delegátů, chatovací místnosti a podskupiny](proposal_invite.png)

<a id="invite-a-subgroup-to-vote"></a>

Vyber okruh příjemců a pozvi tyto lidi společně. Například výběrem **All Hands Sailing Club** zahrneš všechny v této skupině. Můžeš také vybrat propojenou chatovací místnost a zveřejnit v ní pozvánku — zveřejnění v chatovací místnosti nepřidá její členy mezi hlasující.

<!-- translation-section: check-your-recipients -->

### Zkontroluj, kdo je zahrnutý

Po výběru okruhu příjemců se v poli zobrazí jeho název a počet zahrnutých lidí. Před odesláním pozvánky tento počet zkontroluj.

Vyber název okruhu příjemců a rozbalí se seznam jednotlivých lidí. Potom můžeš výběrem **×** vedle konkrétní osoby tuto osobu z pozvánky vynechat. Ze skupiny ji tím neodebereš.

![Okruh příjemců ze skupiny rozbalený na jednotlivé lidi, každý s ovládacím prvkem pro odebrání](proposal_invite_expand.png)

<!-- translation-section: invite-guests-or-experts -->

<a id="invite-guests-or-experts"></a>

### Přidej lidi podle jména nebo e-mailu

Můžeš také zadat jméno a vybrat osobu z návrhů nebo zadat e-mailovou adresu a pozvat někoho nového. Do stejné pozvánky můžeš přidat několik lidí.

![Pozvánka adresovaná členovi skupiny a hostovi přes e-mail se zprávou připravenou k odeslání](proposal_invite_guest.png)

Hosté získají přístup k této anketě. Pokud je anketa součástí vlákna, mohou si přečíst i toto vlákno a jeho komentáře. Pozvánka jim neumožňuje přidávat do vlákna komentáře, hlasovat v jeho dalších anketách ani vidět jiná vlákna skupiny.

<!-- translation-section: send-the-invitations -->

### Odešli pozvánky

Když je vybrána vlastní skupina ankety (nebo vlákno v přímém vlákně), možnost **Přidělit hlas také lidem, kteří se ke skupině připojí později** (nebo **k tomuto vláknu později**) je ve výchozím nastavení zaškrtnutá, takže budoucí členové automaticky dostanou hlas. Zruš její zaškrtnutí, když chceš pevný seznam hlasujících, například pro volby s rozhodným datem. Při pozvání delegátů nebo jednotlivých lidí noví členové skupiny hlas automaticky nedostanou.

Přidej zprávu vysvětlující, o čem mají lidé rozhodnout, a potom vyber **Pozvat**. Nech zaškrtnuté **Odeslat oznámení**, aby pozvaní lidé dostali oznámení, nebo tuto možnost zruš a přidej hlasující bez odeslání oznámení – například když chceš před upozorněním hlasujících upravit [váhy hlasů](/en/user_manual/polls/weighted_voting).

U naplánované ankety (včetně naplánované anonymní ankety) nech zaškrtnuté **Upozornit hlasující při zahájení hlasování**, aby byli hlasující při zahájení automaticky upozorněni, nebo zaškrtnutí zruš, pokud chceš hlasování otevřít tiše, a potom vyber **Přidat hlasující**.

<!-- translation-section: engage-people-while-a-poll-is-running -->

<a id="engage-people-while-a-poll-is-running"></a>

## Po pozvání lidí

<!-- translation-section: add-voters-to-the-poll -->

### Přidej další hlasující

Okno **Spravovat hlasující** můžeš kdykoli znovu otevřít a přidat lidi, a to i před zahájením naplánované ankety. Když je zapnuté automatické přidělování hlasů novým členům, můžeš ho zde také vypnout, a u naplánovaných anket můžeš změnit, zda mají být hlasující upozorněni při zahájení hlasování. Okno také zobrazuje stávající hlasující, přičemž naposledy přidaní lidé jsou uvedeni jako první. Zadej jméno a vyhledej konkrétní osobu nebo pomocí ovládacích prvků stránkování procházej delší seznam.

<!-- translation-section: remove-people-from-the-poll -->

### Odeber lidi z ankety

Vyber tlačítko koše vedle konkrétní osoby a potvrď **Odebrat hlasujícího**, čímž této osobě odebereš možnost hlasovat v této anketě. Například při přípravě hlasování správní rady můžeš odebrat sebe, pokud nemáš hlasovací právo.

![Okno Správa hlasujících se stávajícími hlasujícími a zvýrazněným tlačítkem koše u jednoho z nich](proposal_invite_remove.png)

Z anonymní ankety nelze lidi odebrat. V anketách s [váhami hlasů](/en/user_manual/polls/weighted_voting) zde mohou správci vlákna také kontrolovat a upravovat váhy.

<!-- translation-section: remind-people-to-vote -->

### Připomeň lidem hlasování

U ankety vyber **Připomenout**, vyber příjemce (například **Lidé, kteří ještě nehlasovali**), přidej zprávu a výběrem **Připomenout** ji odešli.

Pokud chceš připomenout hlasování ve více otevřených anketách najednou, otevři kartu **Ankety**, vyber ikony anket, které chceš zahrnout, a zvol **Připomenout**. Můžeš připomenout lidem, kteří nehlasovali, nebo všem pozvaným k hlasování; pokud je některá z vybraných anket anonymní, lze připomenutí odeslat pouze všem pozvaným k hlasování.

![Připomenutí adresované lidem, kteří nehlasovali, se zprávou o termínu rozhodnutí](proposal_remind.png)

<!-- translation-section: view-notification-history -->

### Zobraz historii oznámení

Otevři nabídku se třemi tečkami (**⋯**) u ankety a vyber **Historie oznámení**. Uvidíš, kdo dostal pozvánku, kdy byla každá pozvánka odeslána a zda byla přečtena, pokud je tato informace dostupná.

![Historie oznámení zobrazující příjemce pozvánky k anketě](../settings/proposal_notification_history.png)

<!-- translation-section: close-early -->

### Uzavři anketu předčasně

Vyber **Uzavřít předčasně**, když už všichni hlasovali nebo anketa už nemusí zůstat otevřená.

<!-- translation-section: reopen -->

### Znovu otevřít

U uzavřené ankety vyber **Znovu otevřít** a nastav nové datum uzavření a čas. Ankety, které skrývají výsledky až do uzavření hlasování, včetně anonymních anket, nelze znovu otevřít; dokud jsou otevřené, můžeš prodloužit dobu hlasování.
