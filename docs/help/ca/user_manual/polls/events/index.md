---
sections:
  introduction: 958c4c9b9649f597
  schedule: bd69f316d2f0152c
  attendance: 9eb0de5f3b42648c
  changes: 12720ea0a416ae43
generated:
  introduction: 5877f7ad94784188
  schedule: d436db0049e6d6bc
  attendance: fe81708b0421da60
  changes: 89f7479cd70e7c0c
title: Confirmació d'assistència
title_source: f9d5e50989eec0cc
title_generated: 195b62c405678b34
source_revision: dbb3f4168778610efb3452d3a1bfa4e2796ca9de
source_file: docs/help/en/user_manual/polls/events/index.md
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-22'
---

<!-- translation-section: introduction -->

# Esdeveniments

Fes servir **Confirmació d'assistència** per programar un esdeveniment i confirmar qui hi assistirà. Els Esdeveniments inclouen una integració completa amb el calendari: les persones convidades reben invitacions de calendari estàndard (`.ics`) i poden acceptar, marcar com a provisional o rebutjar directament des de la seva aplicació de calendari — o respondre a Loomio amb **Hi vaig**, **Potser** o **No assisteixen**.

Tria **Confirmació d'assistència** quan iniciïs una enquesta, tria **Crea un esdeveniment** des del [calendari del grup o del tauler](/en/user_manual/groups/calendar) o tria **Crea un esdeveniment** a la [conclusió d'una enquesta d'horari](/en/user_manual/polls/meeting_polls#share-an-outcome). Una enquesta d'horari troba el millor horari; un Esdeveniment demana a les persones que confirmin l'assistència a l'horari triat.

<!-- translation-section: schedule -->

## Programa un esdeveniment

![Programa un esdeveniment](event_form.png)

Posa un títol a l'Esdeveniment, les hores d'inici i finalització, i una ubicació o un enllaç a la reunió. Tria la zona horària de l'esdeveniment o selecciona **Tot el dia** per a un esdeveniment que duri un o més dies sencers. Defineix una data límit de resposta; per defecte, l'assistència es tanca quan comença l'esdeveniment.

Els Esdeveniments fan servir els mateixos permisos que les altres enquestes. Les persones que poden iniciar enquestes poden crear Esdeveniments, i els admins del fil els poden editar o cancel·lar. Les respostes d'assistència són nominals i tenen el mateix pes.

<!-- translation-section: attendance -->

## Confirma l'assistència i respon des del calendari

![Confirma l'assistència en una enquesta d'Esdeveniment](event_attendance.png)

Convida persones fent servir els controls de votants de l'Esdeveniment. Cada persona convidada rep una invitació de calendari estàndard que funciona amb Google Calendar, Apple Calendar (iCloud), Outlook i Microsoft 365, Fastmail, Proton Mail, Yahoo, Zoho i altres aplicacions de calendari que admeten respostes per correu electrònic (iMIP).

Quan algú respon a la seva aplicació de calendari, Loomio registra automàticament el seu vot:

- **Acceptar** registra **Hi vaig**.
- **Provisional / Potser** registra **Potser**.
- **Rebutjar** registra **No assisteixen**.

Les persones també poden respondre o canviar la seva resposta directament a Loomio fent servir les opcions **Hi vaig**, **Potser** i **No assisteixen**. Si una aplicació de calendari no envia respostes per correu electrònic, fes servir l'enllaç de la invitació per respondre a Loomio.

**Sense resposta** vol dir que Loomio no té cap resposta d'assistència d'aquella persona. No indica si ha rebut o llegit la invitació. La informació de lliurament del correu electrònic està separada de l'assistència.

L'assistència apareix en tres grups — **Hi vaig**, **Potser** i **No assisteixen** — cadascun dels quals mostra un recompte i els avatars dels participants, amb els noms quan hi passes el cursor per sobre o hi poses el focus. Tria **Mostra'n més** per carregar avatars addicionals per a grups més grans. **Sense resposta** apareix per separat a sota.

<!-- translation-section: changes -->

## Canvia o cancel·la un esdeveniment

Editar el títol, la ubicació, els detalls o l'horari de l'esdeveniment envia invitacions de calendari actualitzades a tothom qui n'havia rebut una anteriorment, i actualitza l'entrada a la seva aplicació de calendari. Un canvi en l'hora d'inici o de finalització sol·licita noves confirmacions d'assistència.

Tria **Cancel·la l'esdeveniment** per cancel·lar l'esdeveniment i enviar cancel·lacions de calendari perquè l'esdeveniment quedi marcat com a cancel·lat als calendaris de les persones convidades. Tancar l'assistència abans d'hora posa fi a les respostes mentre manté l'esdeveniment programat.

Si canvies la teva adreça de correu electrònic a Loomio, les teves adreces personals d'invitació de calendari es renoven automàticament perquè les respostes continuïn coincidint amb la teva adreça de correu electrònic actual.

Els Esdeveniments també apareixen als [calendaris del grup i del tauler](/en/user_manual/groups/calendar). Subscriure's al calendari d'un grup permet a les persones seguir les properes activitats; tot i així, continuen responent a cada Esdeveniment (a Loomio o mitjançant la seva invitació de calendari) per confirmar l'assistència.
