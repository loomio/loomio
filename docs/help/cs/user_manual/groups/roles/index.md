---
sections:
  introduction: b6d629c0efab9558
  group-admin: 0b970a093d95bb70
  moderator: a09bae09a70e439a
  member: 174ae139773e17fb
  thread-admin: 42e588cfeaf9772b
  guest: b8651460ac9a5dc3
  comparing-roles: 39d7af57bcb956a7
  changing-roles: 312b5c692e5bf121
generated:
  introduction: c3578713bf06e99f
  group-admin: eab05d8f23b02783
  moderator: 129fa9d2a1941c23
  member: 5220cb1fcc43ba94
  thread-admin: 2e7a95e581e67839
  guest: 8cd9877d7d1a58a9
  comparing-roles: 158f5504bad0aa7b
  changing-roles: e0a98b252388c16f
title: Role
title_source: c25337055464f8d3
title_generated: 14736a2eb9f4159f
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-30'
source_revision: 5afc0e1e6af2d772c11f3fd94efc0a183d7c61af
source_file: docs/help/en/user_manual/groups/roles/index.md
---

<!-- translation-section: introduction -->

# Role ve skupině

Skupiny mají tři členské role: **správce skupiny**, **moderátor** a **člen**. Do jednotlivých diskusí a anket se mohou zapojit také **správci vlákna** (kteří spravují jedno vlákno) a **hosté** (nečlenové pozvaní do konkrétního vlákna nebo ankety). Role ti umožňují sdílet odpovědnost za facilitaci a moderování, aniž by museli mít všichni plnou správcovskou kontrolu nad skupinou.

Použij [Oprávnění skupiny](/en/user_manual/groups/settings/permissions) společně s rolemi k nastavení toho, co mohou běžní členové dělat a zda mohou moderátoři spravovat členství.

<!-- translation-section: group-admin -->

## Správce skupiny

Správci skupiny mají plnou kontrolu nad skupinou: nad jejím profilem, soukromím, oprávněními, funkcemi, předplatným, rolemi, odebíráním členů, e-mailovými adresami v adresáři členů, váhami hlasů, delegovanými hlasujícími, podskupinami, integracemi chatu, exportem dat a smazáním skupiny. Správci nadřazené skupiny také spravují kategorizační štítky organizace.

Správci skupiny mají také veškeré možnosti moderátora a správce vlákna v každém vláknu a anketě ve skupině. Doporučujeme mít alespoň dva správce skupiny, aby skupinu mohl vždy někdo spravovat.

<!-- translation-section: moderator -->

## Moderátor

Moderátoři se starají o každodenní facilitaci a moderování v celé skupině. Mají přístup **správce vlákna** v každém vláknu a anketě ve skupině a mohou vždy zakládat diskuse a ankety, upozorňovat všechny ve skupině, zvát hosty (pokud tarif skupiny hosty podporuje), vytvářet štítky při štítkování položek a vytvářet, upravovat, skrývat nebo mazat vlastní šablony diskusí a anket – i když jsou tato oprávnění pro členy vypnutá.

Moderátoři nemohou upravovat nastavení skupiny, soukromí, oprávnění, role, předplatné, delegované hlasující, váhy hlasů ani integrace chatu; zobrazovat e-mailové adresy členů; znovu odesílat čekající pozvánky; exportovat ani mazat skupinu; měnit pořadí šablon ani skrývat vestavěné výchozí šablony anket; ani přejmenovávat, přebarvovat, slučovat nebo mazat kategorizační štítky. Moderátoři také nemohou vytvářet podskupiny, pokud není zapnuté nastavení [Členové mohou vytvářet podskupiny](/en/user_manual/groups/settings/permissions#members-can-create-subgroups), a moderátoři nadřazené skupiny nemají v podskupinách žádná rozšířená práva.

Moderátoři mohou v odemčeném vláknu skrýt, obnovit nebo trvale smazat jakýkoli komentář. Komentář jiné osoby mohou upravit pouze tehdy, když je zapnuté nastavení [Správci mohou upravovat komentáře členů](/en/user_manual/groups/settings/permissions#admins-can-edit-members-comments).

V nastavení [Kdo může zvát členy a schvalovat žádosti](/en/user_manual/groups/settings/permissions#who-can-invite-members-and-approve-requests) mohou správci skupiny moderátorům také povolit zvát lidi, posuzovat žádosti o vstup, odebírat běžné členy a rušit čekající pozvánky. Správce skupiny nebo jiné moderátory mohou odebrat pouze správci skupiny.

<!-- translation-section: member -->

## Člen

Členové čtou, komentují a hlasují ve skupinových vláknech a anketách. Pomocí [Oprávnění skupiny](/en/user_manual/groups/settings/permissions) určíš, co mohou členové vytvářet nebo spravovat, například zakládat diskuse, zakládat ankety, upozorňovat všechny ve skupině, zvát hosty nebo vytvářet štítky a šablony.

<!-- translation-section: thread-admin -->

## Správce vlákna

**Správce vlákna** spravuje jednu diskusi nebo anketu, aniž by měl roli pro celou skupinu. Založením vlákna se stáváš správcem tohoto vlákna a správci skupiny, moderátoři nebo stávající správci vlákna mohou ze seznamu členů vlákna povýšit další účastníky na správce vlákna.

Správci vlákna mohou měnit nastavení vlákna, připnout, přesunout, zamknout, odemknout nebo smazat toto vlákno, přesouvat položky mezi vlákny, která spravují, odebírat hosty, spravovat ankety ve vláknu a skrývat, obnovovat nebo trvale mazat komentáře v něm (a upravovat komentáře ostatních, pokud je zapnuté nastavení [Správci mohou upravovat komentáře členů](/en/user_manual/groups/settings/permissions#admins-can-edit-members-comments)).

Pokud chceš, aby někdo facilitoval jen konkrétní diskusi nebo anketu, a ne celou skupinu, udělej z něj správce tohoto vlákna místo moderátora.

<!-- translation-section: guest -->

## Host

**Host** je člověk mimo skupinu, který je pozván do konkrétní diskuse nebo ankety – nebo který založí diskusi, když je zapnuté nastavení [Nečlenové mohou zakládat diskuse](/en/user_manual/groups/settings/permissions#non-members-can-start-discussions). Pozvání hostů do skupinového vlákna nebo ankety vyžaduje tarif podporující přístup hostů a závisí na nastavení [Členové mohou zvát hosty](/en/user_manual/groups/settings/permissions#members-can-invite-guests).

Hosté mohou vlákno číst (včetně starších komentářů), přidávat komentáře a odpovědi a hlasovat v anketách, do kterých jsou pozváni (včetně otevřených anket nastavených tak, aby přidělovaly hlasy novým členům vlákna). Jejich možnost upravovat nebo trvale mazat vlastní komentáře se řídí oprávněními skupiny pro komentáře.

Hosté se nestávají členy skupiny, nevidí jiná soukromá vlákna ani adresář členů skupiny a nemohou zvát lidi, upozorňovat celou skupinu, vytvářet štítky ani zakládat ankety (pokud nejsou v daném vláknu určeni jako správci vlákna). Správci skupiny, moderátoři a správci vlákna mohou hosta z vlákna kdykoli odebrat. Viz [Pozvání lidí do diskuse](/en/user_manual/discussions/inviting_people#what-guests-can-do).

<!-- translation-section: comparing-roles -->

## Porovnání rolí

| Možnost | Správce skupiny | Moderátor | Člen | Host |
| --- | --- | --- | --- | --- |
| Upravovat nastavení skupiny, role, fakturaci, váhy hlasů, delegáty, integrace chatu nebo exportovat a mazat skupinu | Vždy | Ne | Ne | Ne |
| Přejmenovávat, přebarvovat, slučovat nebo mazat kategorizační štítky | Správce nadřazené skupiny | Ne | Ne | Ne |
| Vytvářet podskupiny | Vždy | Nastavitelné v [Oprávnění skupiny](/en/user_manual/groups/settings/permissions#members-can-create-subgroups) | Nastavitelné v [Oprávnění skupiny](/en/user_manual/groups/settings/permissions#members-can-create-subgroups) | Ne |
| Odebírat správce skupiny nebo moderátory | Vždy | Ne | Ne | Ne |
| Odebírat běžné členy a rušit čekající pozvánky | Vždy | Pokud má povoleno zvát členy | Pouze vlastní čekající pozvánky | Ne |
| Zvát členy a posuzovat žádosti o vstup | Vždy | Nastavitelné v [Oprávnění skupiny](/en/user_manual/groups/settings/permissions#who-can-invite-members-and-approve-requests) | Nastavitelné v [Oprávnění skupiny](/en/user_manual/groups/settings/permissions#who-can-invite-members-and-approve-requests) | Ne |
| Připínat, přesouvat, zamykat nebo mazat vlákna, spravovat ankety a skrývat nebo mazat komentáře | Vždy | Vždy | Pouze správci vlákna (včetně vláken, která založíš) | Pouze správci vlákna |
| Upravovat komentáře jiné osoby | Když je zapnuté [Správci mohou upravovat komentáře členů](/en/user_manual/groups/settings/permissions#admins-can-edit-members-comments) | Když je zapnuté [Správci mohou upravovat komentáře členů](/en/user_manual/groups/settings/permissions#admins-can-edit-members-comments) | Pouze správci vlákna, když je nastavení zapnuté | Pouze správci vlákna, když je nastavení zapnuté |
| Zakládat vlákna a ankety, upozorňovat všechny ve skupině, zvát hosty, vytvářet štítky a vlastní šablony | Vždy | Vždy | Nastavitelné v [Oprávnění skupiny](/en/user_manual/groups/settings/permissions) | Ne (kromě anket, pokud je správcem vlákna) |
| Číst, komentovat a hlasovat | Všechna vlákna a ankety skupiny | Všechna vlákna a ankety skupiny | Všechna vlákna a ankety skupiny | Pouze vlákna a ankety, do kterých je pozván |

<!-- translation-section: changing-roles -->

## Změna role člena

Chceš-li někomu změnit roli, otevři na stránce skupiny kartu **Členové**, zvol **Akce** (nebo klikni na avatary členů), vyber jednoho nebo více členů a zvol **Role → Správce**, **Moderátor** nebo **Člen**. Skupina musí mít vždy alespoň jednoho správce skupiny.

Správci skupiny a moderátoři mohou také vybrat sami sebe a otevřít **Role**, aby přešli na nižší roli. V netajné podskupině může správce nadřazené skupiny, který se k podskupině připojí, vybrat sám sebe a zvolit **Role → Správce**, čímž se stane správcem podskupiny.
