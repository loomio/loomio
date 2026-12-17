---
sections:
  introduction: 4ec7d13335b07a50
  enable-private-submissions: 013e00c5ac4d7a7e
  set-up-a-private-submission-process: cb0361b8044af3e3
  make-a-submission: 6569e9bec0df508c
  review-submissions: 267be9e3c705c196
generated:
  introduction: 1f16dcbfef81deb0
  enable-private-submissions: 9d408d9e92d0eb38
  set-up-a-private-submission-process: a49fe0334e7c4036
  make-a-submission: fa4d489dac71187a
  review-submissions: df59a04f39bd61a9
title: Recull enviaments privats
title_source: e82ab76916d594f4
title_generated: eafe8622c9018f82
source_revision: d5292319e5aec268f9803c3573f75f68c894a0f5
source_file: docs/help/en/user_manual/discussions/private_submissions/index.md
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-18'
---

<!-- translation-section: introduction -->

# Recull enviaments privats

Fes servir un grup tancat per recollir enviaments privats de persones de fora del grup. Cada enviament es converteix en una discussió independent on la persona que l'ha fet i l'equip de revisió poden intercanviar informació, fer preguntes i registrar una decisió. Les persones que fan enviaments no poden veure altres discussions privades ni altres enviaments del grup.

Això funciona bé per a candidatures quan les dades de les persones candidates o la llista de candidatures s'han de mantenir privades durant la selecció. Una persona pot presentar la seva candidatura o proposar algú altre per a unes eleccions, un comitè o un càrrec a la junta, mentre el comitè de selecció revisa cada candidatura en un fil propi.

Altres usos habituals inclouen:

- Queixes, informes de protecció de persones, preocupacions sobre seguretat i informes d'incidents
- Recursos i peticions de reconsideració d'una decisió sobre un cas individual
- Peticions de mediació, resolució de conflictes o suport personal
- Sol·licituds amb dades personals, econòmiques o sobre els requisits d'accés, com ara ajuts per dificultats econòmiques o beques
- Ofertes en sobre tancat o propostes per a licitacions que s'han de mantenir privades durant l'avaluació

Aquest procés manté els enviaments privats entre les persones que els fan, però no és anònim. Aquestes persones necessiten un compte d'usuari, i tots els membres del grup tancat poden veure tots els enviaments. Revisa qui forma part del grup abans de fer-lo servir per a informació sensible.

<!-- translation-section: enable-private-submissions -->

## Activa els enviaments privats

Has de ser admin del grup o subgrup on vols recollir enviaments.

1. Obre el grup.
2. Obre **Configuració** i tria **Edita la configuració del grup**.
3. Obre **Permisos**.
4. Activa **Els no membres poden iniciar debats**.
5. Desa la configuració del grup.

![La pestanya Permisos de la configuració del grup, amb Els no membres poden iniciar debats ressaltat](non_members_can_start_discussions.png)

Aquesta opció només apareix als grups amb la privacitat establerta en **Obert** o **Tancat**, però no en **Secret**. Si no la veus, obre **Privacitat** a la configuració del grup, estableix **Privacitat del grup** en **Tancat** (recomanat per als enviaments privats) o **Obert** i torna a **Permisos**.

Activar aquest permís no fa públiques les discussions del grup. Una persona que no és membre pot iniciar una discussió i accedir a aquest fil com a convidada, però no pot veure altres discussions privades del grup.

<!-- translation-section: set-up-a-private-submission-process -->

## Configura un procés d'enviaments privats

1. Crea un subgrup dedicat als enviaments i estableix-ne la privacitat en **Tancat**. Un subgrup manté els enviaments separats de la resta de la feina del grup principal.
2. Afegeix l'equip de revisió o el comitè de selecció com a membres del subgrup. Tots els membres del subgrup poden veure tots els enviaments, així que afegeix-hi només les persones que necessitin accés.
3. Crea una o més [plantilles de discussió](/en/user_manual/discussions/templates) al subgrup amb les preguntes i les dades que han de proporcionar les persones que facin enviaments.
4. Estableix l'adhesió en **Només amb invitació** si les persones que fan enviaments no han de poder sol·licitar unir-se al subgrup.
5. [Activa els enviaments privats](#enable-private-submissions) als permisos del subgrup.
6. Prova el procés amb un compte que no sigui membre del subgrup.
7. Comparteix la pàgina del subgrup amb les persones que hagin de fer enviaments. Han d'iniciar sessió amb un compte d'usuari abans de fer un enviament.

<!-- translation-section: make-a-submission -->

## Fes un enviament

La persona que fa l'enviament obre el subgrup i selecciona **Fil nou**. Loomio mostra les plantilles de discussió del subgrup. La persona tria la plantilla adequada, respon les preguntes i inicia la discussió.

![Vista de no membre del subgrup tancat Youth Scholarships que mostra el botó Fil nou i cap enviament privat d'altres sol·licitants](non_member_submission_view.png)

La discussió pertany al subgrup, i Loomio afegeix la persona que ha fet l'enviament com a convidada al fil, sense fer-la membre del subgrup. Pot participar en el seu propi fil amb l'equip de revisió, però no pot veure altres discussions privades ni altres enviaments del subgrup.

<!-- translation-section: review-submissions -->

## Revisa els enviaments

Els membres del subgrup poden veure tots els fils dels enviaments del subgrup. Poden fer preguntes de seguiment i utilitzar comentaris, enquestes o altres eines per completar la revisió.

Si cal que algú altre hi doni la seva opinió, un membre del subgrup amb permís pot convidar aquesta persona al fil. Per exemple, després que algú presenti una candidatura, el comitè pot convidar la persona candidata al fil. La persona convidada s'hi incorpora com a convidada sense obtenir accés a altres discussions privades del subgrup.

Quan es tanqui el termini d'enviaments, desactiva **Els no membres poden iniciar debats**. Els fils dels enviaments existents i l'accés dels convidats es mantenen sense canvis.
