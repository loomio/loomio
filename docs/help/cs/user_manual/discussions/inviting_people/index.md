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
  introduction: 88c8e8b3d9adcca1
  open-invite-people: 913fdcfc66b161f9
  choose-an-audience: bea4714b12f24121
  check-your-recipients: d778f3c3039fbe78
  invite-by-name-or-email: f43ef91c5301c31d
  guest-access: e50b3fe8232558d0
  send-invitations-and-notifications: d890d27da58f8e8a
  manage-thread-members: 1b098f0d0f001de2
title: Zvaní lidí
title_source: b926eb8921d85971
title_generated: 41fc2cbeb413b917
source_revision: e644eea096d1edab6d0ad75029c649f2f098772c
source_file: docs/help/en/user_manual/discussions/inviting_people/index.md
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-30'
---

<!-- translation-section: introduction -->

# Zvaní lidí do diskuse

Pozvi lidi, abys je upozornil na diskusi nebo hostům poskytl přístup ke konkrétnímu vláknu. Můžeš pozvat svou skupinu, podskupinu, nadřazenou skupinu nebo jednotlivé lidi a zveřejňovat pozvánky v propojených chatovacích místnostech.

<!-- translation-section: open-invite-people -->

## Otevři nabídku Pozvat lidi

V pravém postranním panelu vlákna vyber **Pozvat lidi**. Otevře se **Spravovat členy vlákna**.

<!-- translation-section: choose-an-audience -->

## Vyber příjemce

Vyber prázdné pole **Najít nebo pozvat lidi** a zobrazí se dostupné skupiny a kanály:

- skupina, do které diskuse patří
- **Delegáti skupiny**, pokud má skupina [delegované hlasující](/en/user_manual/groups/delegated_voters)
- propojené chatovací místnosti, například ve Slacku nebo Microsoft Teams
- podskupiny a nadřazená skupina

![Spravovat členy vlákna s návrhy skupiny, jejích delegátů, propojené chatovací místnosti a podskupiny](thread_invite.png)

### Pozvi svou skupinu

Vyber název své skupiny a upozorni její členy na diskusi. Přístup už mají díky členství ve skupině.

### Pozvi podskupinu nebo nadřazenou skupinu

Výběrem jiné skupiny pozveš její členy do této diskuse. Každý, kdo nepatří do skupiny, ve které diskuse probíhá, se připojí jako host: může číst toto vlákno a zapojit se do něj, aniž by se přidal do skupiny nebo viděl její ostatní soukromé diskuse.

Například podskupina **Committee** může pozvat svou nadřazenou skupinu **All Hands Sailing Club** k posouzení zimního bezpečnostního protokolu. Členové klubu mimo výbor se připojí jako hosté pouze k tomuto vláknu.

![Nadřazená skupina All Hands Sailing Club vybraná k pozvání do diskuse podskupiny Committee, s počtem příjemců a textem pozvánky](thread_invite_parent_group.png)

### Pozvi delegáty

Vyber **Delegáti skupiny** u příslušné skupiny a pozvi pouze její delegované hlasující. To se hodí, když chceš, aby lidé odpovědní za rozhodnutí nejprve věc prodiskutovali.

### Zveřejni pozvánku v chatovací místnosti

Vyber propojenou chatovací místnost a zveřejni v ní pozvánku prostřednictvím jejího chatbota. Zveřejnění pozvánky v chatovací místnosti nedává jejím členům přístup k soukromé diskusi; pokud potřebují přístup, pozvi je jako hosty. Viz [Integrace s chatem](/en/user_manual/integrations/chatbots).

<!-- translation-section: check-your-recipients -->

## Zkontroluj, kdo je mezi příjemci

Po výběru skupiny nebo kanálu zkontroluj počet příjemců pod polem. Vyber název skupiny a rozbal její seznam na jednotlivé lidi. Potom vyber **×** vedle každého, koho chceš vynechat. Tím je neodebereš ze skupiny ani jim neodebereš přístup, který už mají.

![Seznam příjemců z nadřazené skupiny rozbalený na jednotlivé členy klubu, s ovládacím prvkem pro odebrání vedle každého jména](thread_invite_expand.png)

<!-- translation-section: invite-by-name-or-email -->

## Pozvi lidi podle jména nebo e-mailu

Napiš jméno člověka a vyber ho ze seznamu, nebo zadej e-mailovou adresu a pozvi někoho nového. Do stejné pozvánky můžeš zahrnout více lidí.

![Host vybraný podle e-mailové adresy ve Správě členů vlákna](invite_guest.png)

<!-- translation-section: guest-access -->

## Co mohou hosté dělat

Hosté mohou číst vlákno včetně dřívějších komentářů a přidávat komentáře a odpovědi. Pozváním do vlákna se člověk nestává členem skupiny ani nezískává přístup k ostatním soukromým diskusím ve skupině.

Hosté automaticky získají hlas v otevřených anketách, které jsou nastavené tak, aby přidělovaly hlasy novým členům vlákna. U ostatních anket je přidej samostatně přes [Správu hlasujících](/en/user_manual/polls/manage_voters).

Správci skupiny a moderátoři mohou zvát hosty, pokud tarif skupiny podporuje přístup hostů. Členové skupiny mohou také zvát hosty, pokud je povoleno [Členové mohou zvát hosty](/en/user_manual/groups/settings/permissions#members-can-invite-guests).

<!-- translation-section: send-invitations-and-notifications -->

## Odešli pozvánky a oznámení

Přidej volitelnou zprávu s vysvětlením, proč lidi zveš, a potom vyber **Pozvat nebo upozornit**. Noví lidé dostanou pozvánku; lidé, kteří už mají přístup, dostanou oznámení s tvou zprávou.

Příjemci dostanou oznámení v Loomiu. Doručení e-mailem nebo prostřednictvím push oznámení závisí na jejich [nastavení oznámení](/en/user_manual/users/email_settings). Pozvání lidi nepřihlásí k odběru e-mailů o každém dalším komentáři; nastavení oznámení pro vlákno si mohou zvolit sami.

V postranním panelu vlákna otevři **Upozornění lidé** a zjisti, kdo dostal oznámení, a pokud je tento údaj dostupný, zda bylo oznámení přečteno nebo otevřeno. **Zobrazeno uživateli** ukazuje, kdo vlákno otevřel. Viz [Oznámení a členové](/en/user_manual/discussions/using_discussions#notifications-and-members).

<!-- translation-section: manage-thread-members -->

## Najdi nebo odeber člena vlákna

Pomocí pole **Najít nebo pozvat lidi** filtruj seznam současných členů vlákna. Vymaž obsah pole a znovu se zobrazí celý seznam. U delších seznamů použij ovládací prvky stránkování. Výběr příjemců dočasně nahradí seznam členů zprávou pozvánky, dokud pozvánku neodešleš nebo výběr nezrušíš.

Správci skupiny, moderátoři a správci vlákna mohou odebrat hosta otevřením nabídky se třemi tečkami (**⋯**) vedle jeho jména a výběrem **Odebrat z diskuse**. Členům skupiny zůstává přístup díky členství ve skupině.
