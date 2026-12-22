---
sections:
  introduction: f7d810a69d1f052c
  invite-people-to-vote-in-a-poll: c559307ed1c2b261
  choose-an-audience: 85a3ee35d89be524
  check-your-recipients: 56d5d0f926eaec03
  invite-guests-or-experts: f494b173ae42aad1
  remove-people-from-the-poll: d38ccacc0fb87c04
  remind-people-to-vote: 29d631b9a1237703
  view-notification-history: 60811e3a8660b052
  new-members-setting: 26e335af35ddf358
  manage-voters-after-saving: 13bc32feee4ee9a8
  adding-voters-before-vs-after-opening: 3d0ee99cd271ccae
  remind: 2bec876826565be6
generated:
  introduction: f2ad8c2418adf739
  invite-people-to-vote-in-a-poll: 9ffcc46e1ccefc9a
  choose-an-audience: 7ca8c9c44612c477
  check-your-recipients: d8b9b611141e5b1b
  invite-guests-or-experts: c651ad4fe326417b
  remove-people-from-the-poll: 7514636fdf066f19
  remind-people-to-vote: 177b9fe609dd92c5
  view-notification-history: 23d4a9d1816fa3e1
  new-members-setting: cc790a965f0e5ed6
  manage-voters-after-saving: d57a3ca30cd3c0fb
  adding-voters-before-vs-after-opening: 44608daa658df14e
  remind: 3a47a1a26cd943ae
title: Správa hlasujících
title_source: 10858faa0464257e
title_generated: 49c82896dd029188
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-21'
source_revision: 1a05b2922c155f10c3a3c2750afd7a24649fbb1a
source_file: docs/help/en/user_manual/polls/manage_voters/index.md
---

<!-- translation-section: introduction -->

# Správa hlasujících

Vyber, kdo může hlasovat, v kroku 2 (**Hlasující**) při vytváření návrhu nebo ankety a kdykoli poté u ankety znovu otevři **Spravovat hlasující**, kde můžeš hlasující zkontrolovat, přidat nebo odebrat lidi, případně upravit váhy hlasů.

<!-- translation-section: invite-people-to-vote-in-a-poll -->

<a id="invite-people-to-vote"></a>
<a id="invite-people-to-vote-in-a-poll"></a>
<a id="add-voters-to-the-poll"></a>

## Vyber hlasující

Při vytváření ankety je krok 2 (**Hlasující**) předvyplněný výchozím okruhem hlasujících ze šablony – tvou skupinou (nebo vláknem), jejími [delegáty](/en/user_manual/groups/delegated_voters), nebo prázdný pro výběr konkrétních lidí. Nic se neuloží ani neodešle až do kroku 3 (**Otevření a uzavření**).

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

Vyber okruh příjemců, čímž tyto lidi zahrneš společně. Například výběrem **All Hands Sailing Club** zahrneš všechny v této skupině. Můžeš také vybrat propojenou chatovací místnost a zveřejnit v ní pozvánku – zveřejnění v chatovací místnosti nepřidá její členy mezi hlasující.

<!-- translation-section: check-your-recipients -->

### Zkontroluj, kdo je zahrnutý

Po výběru okruhu příjemců se v poli zobrazí jeho název a počet zahrnutých lidí. Než budeš pokračovat, tento počet zkontroluj.

Vyber název okruhu příjemců a rozbalí se seznam jednotlivých lidí. Potom můžeš výběrem **×** vedle konkrétní osoby tuto osobu z této ankety vynechat. Ze skupiny ji tím neodebereš.

![Okruh příjemců ze skupiny rozbalený na jednotlivé lidi, každý s ovládacím prvkem pro odebrání](proposal_invite_expand.png)

<!-- translation-section: invite-guests-or-experts -->

<a id="invite-guests-or-experts"></a>

### Přidej lidi podle jména nebo e-mailu

Můžeš také zadat jméno a vybrat osobu z návrhů nebo zadat e-mailovou adresu a pozvat někoho nového. Najednou můžeš přidat několik lidí.

![Pozvánka adresovaná členovi skupiny a hostovi přes e-mail se zprávou připravenou k odeslání](proposal_invite_guest.png)

Hosté získají přístup k této anketě. Pokud je anketa součástí vlákna, mohou si přečíst i toto vlákno a jeho komentáře. Pozvánka jim neumožňuje přidávat do vlákna komentáře, hlasovat v jeho dalších anketách ani vidět jiná vlákna skupiny.

<!-- translation-section: new-members-setting -->

### Automatické hlasy pro nové členy

Když je vybrána vlastní skupina ankety (nebo vlákno v přímém vlákně), možnost **Přidělit hlas také lidem, kteří se ke skupině připojí později** (nebo **k tomuto vláknu později**) je ve výchozím nastavení zaškrtnutá, takže budoucí členové automaticky získají hlas. Zruš její zaškrtnutí, pokud chceš pevný seznam hlasujících, například pro volby s rozhodným datem. Při pozvání delegátů nebo jednotlivých lidí noví členové skupiny hlas automaticky nezískají.

Při vytváření ankety vyber **Další: Otevření a uzavření**, pokud chceš hlasování otevřít hned nebo naplánovat čas otevření, případně zvol **Uložit jako koncept (otevřít později)** (například pokud chceš před otevřením hlasování upravit vlastní [váhy hlasu](/en/user_manual/polls/weighted_voting)). Viz [Krok 3: Otevření a uzavření](../settings/#open-and-close).

<!-- translation-section: manage-voters-after-saving -->

<a id="engage-people-while-a-poll-is-running"></a>

## Správa hlasujících u uložené ankety

U jakéhokoli konceptu, naplánované nebo otevřené ankety vyber **Spravovat hlasující** pro zobrazení aktuálního seznamu hlasujících, přidání nebo odebrání hlasujících či úpravu vah hlasů. Stávající hlasující se zobrazují od nejnověji přidaných; zadej jméno do pole **Najít nebo pozvat hlasující** pro filtrování seznamu nebo použij ovládací prvky stránkování k procházení delších seznamů.

<!-- translation-section: adding-voters-before-vs-after-opening -->

### Přidávání hlasujících před otevřením a během hlasování

- **Před otevřením hlasování (koncept nebo naplánovaná anketa):** Přidání lidí v **Spravovat hlasující** je přidá tiše bez odeslání oznámení (**Přidat hlasující**). Až budeš chtít hlasující upozornit a spustit hlasování, použij u ankety **Otevřít hlasování** nebo **Otevření a uzavření**.
- **Během otevřeného hlasování:** Vyber lidi nebo okruhy příjemců, přidej volitelnou zprávu vysvětlující, o čem se rozhoduje, a vyber **Pozvat**. Nech zaškrtnuté **Odeslat oznámení**, aby pozvaní lidé dostali upozornění, nebo zaškrtnutí zruš, pokud je chceš přidat bez oznámení.

Pokud je zapnuto automatické hlasování pro nové členy, správci vlákna ho mohou v **Spravovat hlasující** také vypnout.

<!-- translation-section: remove-people-from-the-poll -->

### Odeber hlasující a uprav váhy hlasů

Vyber tlačítko koše vedle konkrétní osoby a potvrď **Odebrat hlasujícího**, čímž této osobě odebereš možnost hlasovat v této anketě. Například při přípravě hlasování správní rady můžeš odebrat sebe, pokud nemáš hlasovací právo.

![Okno Spravovat hlasující se stávajícími hlasujícími a zvýrazněným tlačítkem koše u jednoho z nich](proposal_invite_remove.png)

Z anonymní ankety nelze hlasující odebrat po otevření hlasování.

V anketách s [váženým hlasováním](/en/user_manual/polls/weighted_voting) mohou správci vlákna vybrat váhu vedle jména kteréhokoli hlasujícího a upravit ji, nebo vybrat **Nastavit všechny váhy hlasu** a obnovit váhu všem. U anonymních anket s váženým hlasováním lze váhy hlasů upravovat pouze před otevřením hlasování.

<!-- translation-section: remind-people-to-vote -->

## Připomeň hlasujícím a zkontroluj historii

<!-- translation-section: remind -->

### Připomeň lidem hlasování

U otevřené ankety vyber **Připomenout**, vyber příjemce (například **Lidé, kteří ještě nehlasovali**), přidej zprávu a výběrem **Připomenout** ji odešli.

Pokud chceš připomenout hlasování ve více otevřených anketách najednou, otevři kartu **Ankety**, vyber ikony anket, které chceš zahrnout, a zvol **Připomenout**. Můžeš připomenout lidem, kteří nehlasovali, nebo všem pozvaným k hlasování; pokud je některá z vybraných anket anonymní, lze připomenutí odeslat pouze všem pozvaným k hlasování.

![Připomenutí adresované lidem, kteří nehlasovali, se zprávou o termínu rozhodnutí](proposal_remind.png)

<!-- translation-section: view-notification-history -->

### Zobraz historii oznámení

Otevři nabídku se třemi tečkami (**⋯**) u ankety a vyber **Historie oznámení**. Uvidíš, kdo dostal pozvánku, kdy byla každá pozvánka odeslána a zda byla přečtena, pokud je tato informace dostupná.

![Historie oznámení zobrazující příjemce pozvánky k anketě](../settings/proposal_notification_history.png)

<a id="close-early"></a>
<a id="reopen"></a>

Informace o otevření, přeplánování, předčasném uzavření nebo znovuotevření ankety najdeš v části [Správa ankety](../settings/#open-reschedule-close-or-reopen).
