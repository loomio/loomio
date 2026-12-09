---
sections:
  introduction: 6cccb1690d444dd2
  apply-tags: dfa06440d6c97396
  create-tags: 97aa7a1a0f420951
  template-tags: 3ddcc6c204aa843f
  edit-tags: bb9dfb8a5abe7a27
  edit-tag-in-thread-or-poll: b71467aa1248d110
  tag-contributions: b42bdd723f9d5ddc
  find-tagged-contributions: 98ec0cbfdec75f7f
  global-search: f0642d120d74931f
generated:
  introduction: 1577022867a01470
  apply-tags: aa31a643c2b537a8
  create-tags: abd889f724a75af8
  template-tags: c59cf760a0928690
  edit-tags: 457ab3135a8aa076
  edit-tag-in-thread-or-poll: f9e69b4382f19ff2
  tag-contributions: 223ede5ebfefdb24
  find-tagged-contributions: 2bbe733ef84b9e9e
  global-search: 36b056ff139bb505
title: Kategoritaggar
title_source: c86f6830bf302394
title_generated: 4c4ef2b2cb1fc96a
source_revision: 3a3c2bb70baa89a79af7f7fdda4e36919affbcc2
source_file: docs/help/en/user_manual/discussions/tags/index.md
translated:
  provider: codex/gpt-6.1-sol
  'on': '2026-12-09'
---

<!-- translation-section: introduction -->

# Kategoritaggar

Kategoritaggar hjälper dig att hitta diskussioner, omröstningar, slutsatser och kommentarer om ett ämne eller arbetsområde.

Taggar tillhör hela organisationen. En tagg som skapas i en huvudgrupp delas med dess undergrupper, så att du kan följa relaterat arbete i flera grupper. Loomio visar taggar i alfabetisk ordning med en färgad punkt bredvid varje namn.

På **Alla grupper** eller en gruppsida väljer du **Taggar** ovanför listan med trådar, omröstningar eller uppgifter och väljer en tagg för att visa innehåll med den taggen. Skriv i filterfältet för att söka i en lång lista.

![](tags_view.png)

<!-- translation-section: apply-tags -->

## Använd taggar

Du kan tagga dina egna diskussioner, omröstningar, slutsatser och kommentarer. Gruppadminer, trådadminer och personer med behörighet att redigera diskussionens kontext kan tagga allt innehåll i en olåst tråd. I direkta trådar kan alla deltagare tagga allt innehåll.

När du startar en tråd eller omröstning väljer du fältet **Taggar** och väljer en eller flera taggar.

![](tags_add_new.png)

Börja skriva för att filtrera listan. Välj en tagg igen, eller välj **×** på taggen, för att ta bort den.

<!-- translation-section: create-tags -->

## Skapa taggar

Vem som kan skapa taggar beror på roller och behörigheter i gruppen:

- **Huvudgruppens adminer** kan alltid skapa taggar för huvudgruppen och dess undergrupper.
- **Undergruppens adminer** kan skapa taggar när de taggar innehåll i sin undergrupp.
- **Gruppmedlemmar** som kan tagga innehåll kan också skapa taggar när **Medlemmar kan skapa taggar** är aktiverat (aktiverat som standard). Om en gruppadmin inaktiverar inställningen kan medlemmar bara använda organisationens befintliga taggar och standardtaggar från mallar i den gruppen.

För att skapa en tagg när du startar en tråd eller omröstning skriver du namnet i fältet **Taggar** och trycker på Enter.

![skapa en ny tagg](tags_create_new.png)

![ny tagg skapad](tags_created_new.png)

Använd korta namn som är lätta att känna igen, till exempel Ekonomi, Styrning, Förpackningar eller Kafésamarbeten.

<!-- translation-section: template-tags -->

## Taggar i mallar

Mallar för diskussioner och omröstningar lagrar namn på standardtaggar. Alla som kan skapa eller redigera en mall kan ändra dess standardtaggar. När du sparar en mall läggs namnen inte till i organisationens tagglista, och om du byter namn på eller raderar en av organisationens taggar ändras inte mallarnas standardtaggar.

När någon startar en diskussion eller omröstning från en mall använder Loomio organisationens matchande taggar eller skapar nya om författaren har behörighet:

- **Medlemmar som kan skapa taggar** behåller alla mallens standardtaggar.
- **Medlemmar utan behörighet att skapa taggar** behåller organisationens befintliga taggar och alla standardtaggar som anges i mallar i gruppen där innehållet skapas. Taggnamn från en annan grupps mall som saknar motsvarighet utelämnas.

<!-- translation-section: edit-tags -->

## Redigera taggar

Bara huvudgruppens adminer kan byta namn eller färg på taggar, slå ihop dem eller radera dem. Ändringarna gäller i hela organisationen, inklusive alla undergrupper.

Öppna **Taggar** på gruppsidan och välj **Redigera taggar**, eller öppna **Inställningar** och välj **Kategoritaggar**.

![redigera kategoritaggar](tags_edit_new.png)

Välj pennikonen bredvid en tagg för att redigera den.

![redigera kategoritaggar](tags_edit_new_pencil.png)

Ändra taggens namn eller välj en färg och välj sedan **Spara**.

![redigera taggens färg](tags_edit_name.png)

För att slå ihop en tagg med en annan väljer du ikonen för sammanslagning bredvid taggen och väljer den tagg du vill behålla. Allt innehåll med den gamla taggen får den valda taggen.

För att radera en tagg väljer du **Radera** (eller papperskorgsikonen). Då tas taggen bort från alla diskussioner, omröstningar, slutsatser och kommentarer i organisationen.

![radera tagg](tags_delete.png)

<!-- translation-section: edit-tag-in-thread-or-poll -->

### Redigera taggar i en tråd eller omröstning

För att ändra taggar i en befintlig tråd eller omröstning öppnar du den och väljer taggknappen bredvid de nuvarande taggarna nära rubriken.

Välj taggar för att lägga till eller ta bort dem. Ändringarna sparas direkt.

I väljaren visas taggar som används i den aktuella gruppen, oanvända taggar i organisationen och innehållets valda taggar. I en organisation med flera grupper väljer du **Visa taggar från andra grupper** för att ta med taggar som bara används i andra grupper, eller **Visa taggar som används i den här gruppen** för att begränsa listan igen.

![redigera taggar i en tråd](tags_thread_edit.png)

<!-- translation-section: tag-contributions -->

## Tagga inlägg

Öppna trepunktsmenyn (**⋯**) på en omröstning, slutsats eller kommentar och välj **Använd taggar**. Lägg till eller ta bort taggar i väljaren. Ändringarna sparas direkt. När ett inlägg har taggar visas taggarna och taggknappen till höger på raden med författarens namn.

Taggarna gäller det innehåll du väljer. Röster och röstsedlar kan inte taggas.

<!-- translation-section: find-tagged-contributions -->

## Hitta taggade inlägg

När en kommentar, omröstning eller slutsats i en tråd har en tagg visas avsnittet **Taggar** i trådens sidofält (eller i navigationspanelen på mobilen).

Välj en tagg för att filtrera tråden så att den visar matchande innehåll och de inlägg som innehållet svarar på. För att återgå till hela tråden väljer du **×** i filterfältet, väljer taggen igen eller väljer **Klar** i sidofältet.

![Taggar i trådens sidofält](tags_thread_sidebar.png)

<!-- translation-section: global-search -->

## Sök efter tagg

På **Alla grupper**, en gruppsida eller en persons profilsida väljer du en tagg i menyn **Taggar** för att bläddra bland innehåll med den taggen.

För att begränsa urvalet ytterligare väljer du ikonen **Sök** i samma filterfält och anger sökord för att söka i taggade diskussioner, kommentarer, omröstningar, röster och slutsatser. Rensa taggfiltret eller välj **×** i sökfältet för att återgå till hela listan.
