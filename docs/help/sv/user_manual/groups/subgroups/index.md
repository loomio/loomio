---
sections:
  introduction: 49a0477eb751de0d
  add-a-subgroup: 8a631b3b657f6deb
  subgroup-settings: 737225cc4bebe7e8
  privacy: 07ec94be54263e88
  permissions: f1ac4d6f3caafbf5
  find-subgroups: 227cfafaa888bf28
  invite-to-a-subgroup: 62cbfc6751a7c65a
  simultaneously-invite-people-to-subgroups-and-parent-group: 34753576900578d3
  administer-a-subgroup: cc226f28a97b90cf
  delete-a-subgroup: 4cc93cd908d342b9
generated:
  introduction: '08a3a14b92c4546c'
  add-a-subgroup: e1daa5783bc59b87
  subgroup-settings: 962ff25ffc9fbef5
  privacy: ff7b3d2b753bd192
  permissions: d195ed6f7b29641b
  find-subgroups: a03ae865b913d24d
  invite-to-a-subgroup: 83b3c9ddd18e2b2c
  simultaneously-invite-people-to-subgroups-and-parent-group: e3b26b5716226677
  administer-a-subgroup: c632dee27b5cbe79
  delete-a-subgroup: e33e4cb22bd7f3e2
title: Undergrupper
title_source: 9f81e728f70cae3e
title_generated: 27acd230d3a121e4
source_revision: e644eea096d1edab6d0ad75029c649f2f098772c
source_file: docs/help/en/user_manual/groups/subgroups/index.md
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-30'
---

<!-- translation-section: introduction -->

# Undergrupper

Undergrupper ger kommittéer, styrelser eller arbetsgrupper ett eget utrymme inom en huvudgrupp. Använd en **undergrupp** när ett team behöver en egen medlemslista eller integritetsgräns; använd [kategoritaggar](/en/user_manual/discussions/tags) för att organisera ämnen som alla i gruppen kan se, eller [delegerade väljare](/en/user_manual/groups/delegated_voters) när alla diskuterar tillsammans men bara en delmängd röstar.

Undergrupper fungerar som vanliga grupper och har de flesta av samma funktioner och inställningar. En person kan tillhöra en undergrupp, till exempel en styrelse, utan att tillhöra huvudgruppen.

<!-- translation-section: add-a-subgroup -->

## Lägg till en undergrupp

>[!Note]
>Vem som kan lägga till undergrupper styrs av huvudgruppens [behörighetsinställningar](/en/user_manual/groups/settings/permissions#members-can-create-subgroups). Som standard kan bara huvudgruppens admin skapa undergrupper.

För att skapa en undergrupp öppnar du huvudgruppens sida, väljer **Ny undergrupp** i sidofältet, anger ett namn, väljer en integritetsinställning och väljer **Starta undergrupp**.

![Formulär för att skapa undergruppen Race and Safety Team](subgroups_new.png)

När undergruppen är klar kan du [bjuda in personer](/en/user_manual/groups/member_management) att gå med. Du kan ändra undergruppens [profil](/en/user_manual/groups/settings/profile), [integritet](/en/user_manual/groups/settings/privacy) och [behörigheter](/en/user_manual/groups/settings/permissions) via **Inställningar** på undergruppens sida, och tilldela [roller](/en/user_manual/groups/roles) på fliken **Medlemmar**.

<!-- translation-section: subgroup-settings -->

## Inställningar för undergrupper

<!-- translation-section: privacy -->

### Integritet

Undergrupper stöder samma alternativ för integritet och medlemskap som huvudgrupper (se [Gruppens integritet](/en/user_manual/groups/settings/privacy) för fullständiga definitioner), plus ett alternativ som bara gäller undergrupper: **Synlig för huvudgruppen**, där huvudgruppens medlemmar kan hitta undergruppen medan dess trådar förblir privata för undergruppens medlemmar och inbjudna gäster.

När huvudgruppen är privat kan undergrupper bara vara **Synlig för huvudgruppen** eller **Hemlig**. Ändra en undergrupps integritet eller regler för att gå med när som helst under **Inställningar → Integritet**.

<!-- translation-section: permissions -->

### Behörigheter

Aktivera [Huvudgruppens medlemmar kan se privata trådar](/en/user_manual/groups/settings/permissions#parent-group-members-can-see-private-threads) under **Behörigheter** för att låta huvudgruppens medlemmar läsa undergruppens trådar utan att gå med. Dessa läsare får varken rösträtt eller medlemskap i undergruppen.

![Inställningen som låter huvudgruppens medlemmar se privata trådar i undergruppen](subgroups_private_threads_settings.png)

<!-- translation-section: find-subgroups -->

## Hitta undergrupper

Välj huvudgruppens namn i sidofältet för att se dess undergrupper. På huvudgruppens sidor **Trådar**, **Omröstningar**, **Medlemmar**, **Filer**, **Uppgifter** och **Bokmärken** använder du filtret **Undergrupper** för att växla mellan **Bara den här gruppen**, **Mina undergrupper** och **Alla undergrupper**, eller gå direkt till en undergrupp.

![Undergrupper i All Hands Sailing Club listade i sidofältet](subgroups_find_subgroups.png)

<!-- translation-section: invite-to-a-subgroup -->

## Bjud in till en undergrupp

Du kan [bjuda in personer till en undergrupp](/en/user_manual/groups/member_management) på samma sätt som du bjuder in dem till en huvudgrupp. Om de redan tillhör huvudgruppen eller en annan undergrupp som du är med i skriver du deras namn eller väljer den gruppen. Expandera sedan gruppen till enskilda personer och ta bort dem du inte vill bjuda in.

<!-- translation-section: simultaneously-invite-people-to-subgroups-and-parent-group -->

### Bjud in personer till undergrupper och huvudgruppen samtidigt

När du väljer **Bjud in** på huvudgruppens flik **Medlemmar** markerar du de undergrupper som du vill att de inbjudna personerna ska gå med i samtidigt.

![Val av huvudgrupp och undergrupp i inbjudningsformuläret](group_invite_email_subgroups.png)

<!-- translation-section: administer-a-subgroup -->

## Administrera en undergrupp

Undergrupper kan ha egna gruppadmin som är andra personer än huvudgruppens admin.

En admin i huvudgruppen kan gå med i alla undergrupper som inte är hemliga och göra sig själv till admin i undergruppen. Välj **Gå med i grupp** på undergruppens sida, välj sedan din avatar på fliken **Medlemmar** och välj **Roll → Admin**.

>[!Note]
>Detta gäller inte [undergrupper med inställningen **Hemlig**](#privacy).

<!-- translation-section: delete-a-subgroup -->

## Ta bort en undergrupp

Gruppadmin kan ta bort en undergrupp på samma sätt som de [tar bort en grupp](/en/user_manual/groups/deleting_your_group). Kontrollera att du är på undergruppens sida, inte huvudgruppens sida, innan du tar bort den.
