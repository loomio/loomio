---
sections:
  introduction: 9b2b30212a057b4b
  how-templates-are-used: 6bcbcf7d83cecae7
  choose-who-is-notified-by-default: efed718b93532a8f
  template-settings: ba3924bb6e9bb057
  example-bottle-trial-review: 2c5feb4748205c7d
  create-a-template: 2399eb2fe26ae39f
  save-an-existing-discussion-as-a-template: cc578f64df6c5ffb
  manage-the-template-list: a65135a80a6893e4
  share-templates-between-groups: 2bff30bad2a0eb4a
  let-members-create-templates: 567aab3252edd71f
  templates-for-non-members: ebaf610bf85e81a9
  related: 6f4cc2ccf8e709d3
generated:
  introduction: 635ea8773a7036d5
  how-templates-are-used: cdf3d56c69689bb1
  choose-who-is-notified-by-default: 47816b250a0a2e39
  template-settings: 10c14730902bf2ef
  example-bottle-trial-review: b65fc5e524f1231b
  create-a-template: d5348139990d5817
  save-an-existing-discussion-as-a-template: 2ab5a876b3a41107
  manage-the-template-list: f6ab62acecbd76fb
  share-templates-between-groups: f289fd61a38367f7
  let-members-create-templates: 95ff41d87b2626ec
  templates-for-non-members: 909090891b169e86
  related: e8226a6237fdb50f
title: Diskussionsskabeloner
title_source: 5ac608aa42806d13
title_generated: c9c61f5bb46344ef
source_revision: e644eea096d1edab6d0ad75029c649f2f098772c
source_file: docs/help/en/user_manual/discussions/templates/index.md
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-30'
---

<!-- translation-section: introduction -->

# Diskussionsskabeloner

Diskussionsskabeloner hjælper din gruppe med at starte diskussioner på samme måde hver gang. En skabelon kan indeholde en titel, kontekst, tags og vejledning til den, der starter diskussionen. Den angiver også standardindstillinger, f.eks. om hele gruppen skal underrettes, og hvilke afstemninger der skal foreslås.

Alle nye diskussioner i en gruppe starter fra en skabelon. Når nogen vælger **Start diskussion**, viser Loomio gruppens skabeloner. Selv **Tom skabelon** er en skabelon, så din gruppe kan også ændre dens standardindstillinger.

Skabeloner egner sig til processer, som din gruppe gentager, f.eks. projektgennemgange, rådgivningsprocesser, mødeforberedelse, beslutninger om finansiering eller godkendelse af dokumenter. Den, der starter diskussionen, kan stadig redigere alt, inden den startes.

<!-- translation-section: how-templates-are-used -->

## Sådan bruges skabeloner

1. Et medlem vælger **Start diskussion** på gruppesiden.
2. Loomio viser en liste over gruppens synlige skabeloner. Hver skabelon vises med titel og undertitel.
3. Medlemmet vælger en skabelon. Loomio åbner formularen til en ny diskussion, udfyldt med indhold fra skabelonen.
4. Skabelonens hjælpetekst vises øverst i formularen som vejledning.
5. Medlemmet redigerer titel, kontekst, tags og invitationsliste og vælger derefter **Start diskussion**.

![Liste over gruppens diskussionsskabeloner, der viser skabelonen Anmodning om regattafinansiering](list.png)

Ændringer i en skabelon påvirker kun diskussioner, der startes efter ændringen. Diskussioner, der allerede er startet fra skabelonen, beholder deres indhold og indstillinger.

<!-- translation-section: choose-who-is-notified-by-default -->

## Vælg, hvem der som standard underrettes

Indstillingen **Inviter** styrer, hvem formularen til en ny diskussion som standard inviterer. Den har to muligheder:

- **Alle i gruppen**: Gruppen vises i diskussionsformularens felt **Inviter**, og alle medlemmer underrettes, når diskussionen starter.
- **Ingen**: Feltet **Inviter** er som udgangspunkt tomt. Ingen underrettes, medmindre forfatteren tilføjer personer.

Loomios indbyggede skabeloner, herunder **Tom skabelon**, bruger **Alle i gruppen**. Hvis din gruppe ikke ønsker, at alle nye diskussioner skal underrette alle medlemmer, skal du redigere de skabeloner, gruppen bruger, og sætte **Inviter** til **Ingen**.

![Formular til ny diskussion forudfyldt fra skabelonen Anmodning om regattafinansiering](use.png)

Forfatteren kan altid ændre invitationslisten, før diskussionen startes. Forfatteren kan fjerne gruppen, så ingen underrettes, eller tilføje bestemte personer i stedet. Denne indstilling påvirker kun notifikationer. Gruppens medlemmer kan stadig finde og læse diskussionen i gruppen, uanset hvilken mulighed du vælger.

Gruppen føjes kun til invitationslisten, når forfatteren har tilladelse til at underrette hele gruppen. Gruppeadmins og moderatorer kan altid gøre dette. Medlemmer kan gøre det, når [Medlemmer kan underrette alle i gruppen](/en/user_manual/groups/settings/permissions#members-can-notify-everyone-in-the-group) er aktiveret.

<!-- translation-section: template-settings -->

## Skabelonindstillinger

Gruppeadmins og moderatorer kan redigere en skabelon fra handlingsmenuen ved siden af den i skabelonlisten. Formularen har disse indstillinger:

![Indstillingsformular for diskussionsskabelonen Anmodning om regattafinansiering](form.png)

- **Skabelontitel**: Det korte navn, der vises i skabelonlisten.
- **Skabelonens undertitel**: En linje, der forklarer, hvornår skabelonen skal bruges.
- **Hjælp til skabeloner**: Vejledning, der vises øverst i formularen til en ny diskussion. Brug den til at forklare processen og linke til ressourcer. Den er ikke en del af diskussionen.
- **Gruppe**: Om skabelonen starter en diskussion i gruppen eller en direkte diskussion. En direkte diskussion er kun synlig for de personer, der er inviteret til den.
- **Standardtitel**: En titel, der udfyldes for hver ny diskussion. Forfatteren kan redigere den.
- **Eksempeltitel**: Et eksempel, der vises i et tomt titelfelt. Brug det, når en standardtitel ikke ville passe til alle diskussioner.
- **Tags**: Tags, der føjes til hver ny diskussion. Forfatteren kan fjerne dem.
- **Beskrivelse**: Diskussionens indledende tekst. Brug overskrifter, spørgsmål eller links til at vejlede folk i, hvad de skal skrive.
- **Inviter**: Om alle i gruppen skal inviteres som standard. Se [Vælg, hvem der som standard underrettes](#choose-who-is-notified-by-default).
- **Skabeloner til afstemninger**: Afstemninger, der foreslås til denne proces. De vises i formularen til en ny diskussion. De vises også først, når nogen starter en afstemning i diskussionen. De starter ikke automatisk.
- **Kun én afstemning ad gangen**: Forhindrer, at en ny afstemning starter, før den aktuelle afstemning er lukket. Er som standard ikke markeret for nye skabeloner.
- **Kommentarlængdegrænse**: En valgfri maksimal længde for kommentarer.
- **Kun admins kan vedhæfte filer**: Begrænser nye filer og billeder i teksten til gruppeadmins, moderatorer og trådadmins i diskussioner, der startes fra denne skabelon.

Brug kun en standardtitel, når den vil blive ved med at passe. Skriv ellers en eksempeltitel, der opfordrer forfatteren til at navngive den konkrete gennemgang, periode, det konkrete dokument eller den konkrete beslutning.

<!-- translation-section: example-bottle-trial-review -->

## Eksempel: anmodning om regattafinansiering

All Hands Sailing Club bruger en standardskabelon, hver gang en flåde anmoder om regattafinansiering. Skabelonen hedder "Anmodning om regattafinansiering" og har en standardtitel. Den tilføjer tagget "Regatta & finansiering". Skabelonens kontekst indeholder en budgetoversigtstabel og beder om et tjek af reserverne fra kassereren før afstemning. Den anbefaler et stemningstjek efterfulgt af Samtykke.

Dette fungerer som skabelon, fordi formålet og datagrundlaget er det samme i hver runde. Kun observationerne og beslutningerne ændrer sig.

<!-- translation-section: create-a-template -->

## Opret en skabelon

Gruppeadmins og moderatorer kan klikke på **Ny skabelon** i skabelonlisten. Brug et eksempel fra Loomios galleri, eller start med en tom skabelon, tilpas den, og gem den.

Du kan søge eller filtrere i galleriet. Et eksempel føjes først til din gruppe, når du gemmer det.

<!-- translation-section: save-an-existing-discussion-as-a-template -->

### Gem en eksisterende diskussion som skabelon

Vælg **Gem som skabelon** fra handlingsmenuen under en diskussions kontekst. Den nye skabelon beholder diskussionens titel, kontekst, tags og trådindstillinger. Tilføj en undertitel til skabelonen, gennemgå indholdet, og vælg **Gem skabelon**. Den gemte skabelon vises i gruppens skabelonliste.

Gruppeadmins og moderatorer kan bruge denne handling. Medlemmer kan også bruge den, når [Medlemmer kan oprette skabeloner](/en/user_manual/groups/settings/permissions#members-can-create-templates) er aktiveret. Handlingen er tilgængelig for diskussioner i en gruppe.

<!-- translation-section: manage-the-template-list -->

## Administrer skabelonlisten

Når en gruppe oprettes, tilføjer Loomio et sæt skabeloner, der passer til gruppetypen. Kun **Tom skabelon** og **Øvelsesdiskussion** er synlige til at begynde med. De andre er skjulte, og admins kan gøre dem synlige.

Gruppeadmins og moderatorer kan bruge handlingsmenuen ved siden af en skabelon til at:

- redigere dens indhold og indstillinger;
- skjule den fra skabelonlisten;
- gøre den synlig fra **Skjulte skabeloner**;
- ændre rækkefølgen af synlige skabeloner (kun gruppeadmins);
- eksportere den som en JSON-fil; eller
- slette den.

Når du skjuler en skabelon, bevares den til senere brug. Hvis du sletter en skabelon, slettes de diskussioner, der er startet fra den, ikke.

<!-- translation-section: share-templates-between-groups -->

## Del skabeloner mellem grupper

Vælg **Eksportér json** i en skabelons handlingsmenu for at downloade den som en fil. Vælg **Ny skabelon** og derefter **Importér json** for at bruge den i en anden gruppe. Formularen åbnes med det importerede indhold, så du kan gennemgå det, før du gemmer.

Links til brugerdefinerede afstemningsskabeloner er ikke med i filen. Eksportér og importér disse afstemningsskabeloner separat.

<!-- translation-section: let-members-create-templates -->

## Lad medlemmer oprette skabeloner

Som standard kan kun gruppeadmins og moderatorer oprette og redigere skabeloner. En gruppeadmin kan aktivere [Medlemmer kan oprette skabeloner](/en/user_manual/groups/settings/permissions#members-can-create-templates) under **Gruppeindstillinger** → **Rettigheder**.

Når dette er aktiveret, kan medlemmer oprette diskussions- og afstemningsskabeloner og administrere de skabeloner, de selv har oprettet. Gruppeadmins og moderatorer kan administrere alle brugerdefinerede skabeloner i gruppen. Et medlems skabelon vises i gruppens skabelonliste, så snart den er gemt, så aftal en praksis for navngivning og gennemgang, før du aktiverer denne rettighed.

<!-- translation-section: templates-for-non-members -->

## Skabeloner til ikke-medlemmer

Hvis **Ikke-medlemmer kan starte diskussioner** er aktiveret, vælger personer uden for gruppen fra den samme skabelonliste. Deres diskussionsformular inviterer aldrig gruppen som standard. Se [Indsaml private indlæg](/en/user_manual/discussions/private_submissions).

<!-- translation-section: related -->

## Relateret

- [Afstemningsskabeloner](/en/user_manual/polls/poll_templates)
