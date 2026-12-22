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
  introduction: 3a14348aabc3108f
  invite-people-to-vote-in-a-poll: 539d3e60c0734627
  choose-an-audience: 4643b62ec6521357
  check-your-recipients: 6e49f18ce8427bb3
  invite-guests-or-experts: f4609895054abb5b
  remove-people-from-the-poll: 8c71135b866058e2
  remind-people-to-vote: 1e9541a3cafb49d0
  view-notification-history: 3c50cc05fc585d66
  new-members-setting: c682990b201a93bb
  manage-voters-after-saving: d3d7e6c69ae69b2d
  adding-voters-before-vs-after-opening: 8a1296f2bb7f5f52
  remind: f9d95370cfb791a5
title: Gestiona els votants
title_source: 10858faa0464257e
title_generated: 47000dbb3e9c0bff
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-21'
source_revision: 1a05b2922c155f10c3a3c2750afd7a24649fbb1a
source_file: docs/help/en/user_manual/polls/manage_voters/index.md
---

<!-- translation-section: introduction -->

# Gestiona els votants

Tria qui pot votar al pas 2 (**Votants**) quan creïs una proposta o enquesta, i torna a obrir **Gestiona els votants** a l'enquesta en qualsevol moment després per revisar els votants, afegir o eliminar persones o ajustar els pesos del vot.

<!-- translation-section: invite-people-to-vote-in-a-poll -->

<a id="invite-people-to-vote"></a>
<a id="invite-people-to-vote-in-a-poll"></a>
<a id="add-voters-to-the-poll"></a>

## Tria els votants

Quan crees una enquesta, el pas 2 (**Votants**) comença emplenat prèviament amb l'audiència de votants predeterminada de la plantilla: el teu grup (o fil), els seus [delegats](/en/user_manual/groups/delegated_voters) o en blanc perquè puguis triar persones concretes. No es desa ni s'envia res fins al pas 3 (**Obertura i tancament**).

<!-- translation-section: choose-an-audience -->

### Tria els destinataris

Selecciona el camp buit **Trobar o convidar votants** per veure suggeriments. Apareixen en aquest ordre:

- el teu grup
- **Delegats de** el teu grup, si el grup té [votants delegats](/en/user_manual/groups/delegated_voters)
- sales de xat connectades, com ara Slack o Microsoft Teams
- subgrups i el grup principal
- membres individuals

En un [fil directe](/en/user_manual/discussions/direct_discussions), la llista ofereix **Tothom que sigui part del fil** en lloc d'un grup.

![La finestra Gestiona els votants amb suggeriments del grup, els seus delegats, una sala de xat i un subgrup](proposal_invite.png)

<a id="invite-a-subgroup-to-vote"></a>

Selecciona un conjunt de destinataris per incloure aquestes persones alhora. Per exemple, si selecciones **All Hands Sailing Club**, s'hi inclou tothom d'aquest grup. També pots seleccionar una sala de xat connectada per publicar-hi la invitació; publicar en una sala de xat no afegeix els seus membres com a votants.

<!-- translation-section: check-your-recipients -->

### Comprova qui s'hi inclou

Després de seleccionar un conjunt de destinataris, el camp en mostra el nom i quantes persones s'hi inclouran. Comprova aquest nombre abans de continuar.

Selecciona el nom del conjunt de destinataris per desplegar la llista de persones. A continuació, pots seleccionar **×** al costat d'una persona per excloure-la d'aquesta enquesta. Això no l'elimina del grup.

![Els destinataris del grup desplegats en una llista de persones amb nom, cadascuna amb un control per eliminar-la](proposal_invite_expand.png)

<!-- translation-section: invite-guests-or-experts -->

<a id="invite-guests-or-experts"></a>

### Afegeix persones pel nom o el correu electrònic

També pots escriure el nom d'una persona i seleccionar-la entre els suggeriments, o introduir una adreça de correu electrònic per convidar algú nou. Pots afegir diverses persones alhora.

![Una invitació adreçada a un membre del grup i a un convidat per correu electrònic, amb un missatge a punt per enviar](proposal_invite_guest.png)

Els convidats obtenen accés a aquesta enquesta. Si l'enquesta és dins d'un fil, també poden llegir el fil i els seus comentaris. La invitació no els permet comentar al fil, votar a les altres enquestes del fil ni veure altres fils del grup.

<!-- translation-section: new-members-setting -->

### Vots automàtics per a membres nous

Quan se selecciona el grup propi de l'enquesta (o el fil, en un fil directe), **Assigna vots també a qui s'uneixi a aquest grup més endavant** (o **a aquest fil més endavant**) està marcada per defecte perquè els membres futurs rebin un vot automàticament. Desmarca-la quan vulguis un cens de votants fix, com ara per a una elecció amb data límit. Quan convides delegats o persones individuals, els membres nous del grup no reben un vot automàticament.

Quan crees una enquesta, selecciona **Següent: Obertura i tancament** per obrir la votació ara, programar una hora d'obertura o triar **Desa com a esborrany (obre més tard)** (per exemple, si vols ajustar els [pesos del vot](/en/user_manual/polls/weighted_voting) personalitzats abans que s'obri la votació). Consulta [Pas 3: Obertura i tancament](../settings/#open-and-close).

<!-- translation-section: manage-voters-after-saving -->

<a id="engage-people-while-a-poll-is-running"></a>

## Gestiona els votants en una enquesta desada

Selecciona **Gestiona els votants** en qualsevol enquesta en esborrany, programada o oberta per veure la llista actual de votants, afegir o eliminar votants o ajustar els pesos del vot. Els votants existents apareixen amb les persones afegides més recentment primer; escriu un nom a **Trobar o convidar votants** per filtrar la llista o fes servir els controls de pàgina per navegar per llistes més llargues.

<!-- translation-section: adding-voters-before-vs-after-opening -->

### Afegir votants abans o mentre la votació és oberta

- **Abans que s'obri la votació (esborrany o programada):** Afegir persones a **Gestiona els votants** les afegeix silenciosament sense enviar notificacions (**Afegeix votants**). Quan ho tinguis tot a punt per notificar els votants i començar la votació, fes servir **Obre la votació** o **Obertura i tancament** a l'enquesta.
- **Mentre la votació és oberta:** Selecciona persones o conjunts de destinataris, afegeix un missatge opcional per explicar què estan decidint i selecciona **Convida**. Deixa marcada **Enviar notificacions** per notificar les persones que convides, o desmarca-la per afegir-les sense notificació.

Quan el vot automàtic per a membres nous està activat, els admins del fil també el poden desactivar a **Gestiona els votants**.

<!-- translation-section: remove-people-from-the-poll -->

### Elimina votants i edita els pesos del vot

Selecciona el botó de la paperera al costat d'una persona i confirma **Eliminar votant** per retirar-li el dret a vot en aquesta enquesta. Per exemple, una persona que prepara una votació de la junta es pot eliminar si no té dret a votar.

![La finestra Gestiona els votants amb els votants existents i el botó de la paperera d'un votant ressaltat](proposal_invite_remove.png)

No es poden eliminar votants d'una enquesta anònima un cop oberta la votació.

En les enquestes amb [vot ponderat](/en/user_manual/polls/weighted_voting), els admins del fil poden seleccionar el pes al costat del nom de qualsevol votant per editar-lo, o seleccionar **Estableix tots els pesos dels vots** per restablir el pes de tothom. En les enquestes anònimes amb vot ponderat, els pesos del vot només es poden editar abans que s'obri la votació.

<!-- translation-section: remind-people-to-vote -->

## Recorda als votants i consulta l'historial

<!-- translation-section: remind -->

### Recorda a les persones que votin

Selecciona **Recorda** en una enquesta oberta, tria els destinataris (com ara **Persones que no han votat**), afegeix un missatge i selecciona **Recorda** per enviar-lo.

Per enviar un recordatori als votants de diverses enquestes obertes alhora, obre la pestanya **Enquestes**, selecciona les icones de les enquestes que vulguis incloure i tria **Recorda**. Pots enviar el recordatori a les persones que no han votat o a tothom que hagi estat convidat a votar; si alguna de les enquestes seleccionades és anònima, els recordatoris només es poden enviar a tothom que hagi estat convidat a votar.

![Un recordatori adreçat a les persones que no han votat, amb un missatge sobre el termini per prendre la decisió](proposal_remind.png)

<!-- translation-section: view-notification-history -->

### Consulta l'historial de notificacions

Obre el menú de tres punts (**⋯**) de l'enquesta i selecciona **Historial de notificacions** per veure qui ha rebut una invitació, quan s'ha enviat cadascuna i si s'ha llegit, quan aquesta informació estigui disponible.

![L'historial de notificacions amb els destinataris d'una invitació a una enquesta](../settings/proposal_notification_history.png)

<a id="close-early"></a>
<a id="reopen"></a>

Per obrir, reprogramar, tancar abans d'hora o reobrir una enquesta, consulta [Gestionar una enquesta](../settings/#open-reschedule-close-or-reopen).
