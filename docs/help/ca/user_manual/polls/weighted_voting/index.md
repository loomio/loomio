---
sections:
  introduction: 566ce8dda668a638
  set-members-vote-weights: 8bd2b5e12c62cc9a
  use-weighted-voting-in-a-poll: 3ef6a6c6f756931c
  results: f42cf4ba1a8fe022
generated:
  introduction: 9c9f0746e90be4a7
  set-members-vote-weights: 2eca4b72066ecd71
  use-weighted-voting-in-a-poll: d9eeac9c55012258
  results: 1703fe99fb12e1f4
title: Vot ponderat
title_source: 0b971991dfcacbab
title_generated: d4742e98ab7f8a0d
source_revision: 5afc0e1e6af2d772c11f3fd94efc0a183d7c61af
source_file: docs/help/en/user_manual/polls/weighted_voting/index.md
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-30'
---

<!-- translation-section: introduction -->

# Vot ponderat

El vot ponderat permet que alguns vots comptin més que d'altres assignant un pes del vot a cada votant. Per exemple:

- Una comunitat d'habitatges dona un vot a cada propietat. Un membre que representa tres propietats té un pes del vot de `3`.
- Una cooperativa de treball concedeix el dret a vot després d'un període determinat com a membre. Els membres més nous reben un pes del vot de `0`, de manera que poden participar en la discussió i provar de votar sense afectar el resultat.
- Una empresa dona vots als accionistes segons la seva participació en la propietat. Algú que té el 12,5% de les accions té un pes del vot de `12.5`.

<!-- translation-section: set-members-vote-weights -->

## Estableix el pes del vot dels membres

Un admin del grup pot obrir la pestanya **Membres** del grup, seleccionar **Accions** i triar **Edita el pes dels vots**. Introdueix els pesos (`0` o més, amb un màxim de tres decimals) al costat de cada membre i selecciona **Desa el pes dels vots**. Pots cercar per nom o correu electrònic per trobar algú, o seleccionar **Estableix tots els pesos dels vots** per establir el pes del vot per defecte per a tothom al grup.

![Pesos dels vots dels membres del grup](member-weights.png)

El pes del vot d'un membre es copia a cada enquesta quan s'hi afegeix el membre. Canviar-lo més endavant no afecta les enquestes existents.

<!-- translation-section: use-weighted-voting-in-a-poll -->

## Utilitza el vot ponderat en una enquesta

Al formulari de l'enquesta, selecciona **Utilitza el vot ponderat**. En les enquestes nominals, pots activar o desactivar el vot ponderat després que s'obri la votació (en les enquestes anònimes, es bloqueja quan s'obre la votació). Si el desactives, tots els pesos dels vots de l'enquesta es restableixen a `1` i es perden els pesos personalitzats d'aquella enquesta.

Si el teu grup utilitza el vot ponderat per a un procés habitual, activa **Utilitza el vot ponderat** en una [plantilla d'enquesta](/en/user_manual/polls/poll_templates). Les enquestes creades a partir d'aquesta plantilla utilitzaran el vot ponderat per defecte.

![L'opció Utilitza el vot ponderat en una enquesta](poll-setting.png)

El vot ponderat funciona amb aquests tipus d'enquesta: [Proposta](/en/user_manual/polls/proposals), [Opció múltiple](/en/user_manual/polls/choose), [Vot per punts](/en/user_manual/polls/allocate), [Enquesta de valoració](/en/user_manual/polls/score) i [Vot preferencial](/en/user_manual/polls/rank).

Pots combinar el vot ponderat amb la [votació anònima](/en/user_manual/polls/anonymous_voting) en aquests mateixos tipus d'enquesta. Quan totes dues configuracions estan activades, configura l'enquesta així:

1. Al pas 1 (**Detalls**), activa **Els vots són anònims** i **Utilitza el vot ponderat**.
2. Al pas 2 (**Votants**), tria qui votarà.
3. Al pas 3 (**Obertura i tancament**), selecciona **Desa com a esborrany (obre més tard)** si necessites ajustar els pesos dels vots individuals més enllà dels valors per defecte del teu grup.
4. Obre **Gestiona els votants** a l'esborrany de l'enquesta per ajustar els pesos individuals, eliminar votants o exportar la llista de votants per revisar-la abans que comenci la votació i, tot seguit, selecciona **Obre la votació**.

Un cop s'obre la votació, els pesos dels vots es bloquegen permanentment i cada vot se suma directament als totals ponderats en lloc d'emmagatzemar-se com una papereta individual. Els resultats només mostren els totals ponderats, sense el recompte de votants per opció.

Encara pots afegir votants a **Gestiona els votants** mentre una enquesta anònima amb vot ponderat està oberta. Cada votant afegit després de l'obertura rep el seu pes del vot actual al grup (o `1` si no és membre del grup), i aquest pes no es pot canviar a l'enquesta més endavant. Si algú s'uneix al grup després que s'obri la votació i necessita un pes personalitzat, estableix el seu pes a la pàgina **Membres** del grup abans d'afegir-lo a l'enquesta, i deixa desmarcada l'opció **Assigna vots també a qui s'uneixi a aquest grup més endavant** perquè no s'afegeixi automàticament amb un pes de `1`.

Selecciona **Gestiona els votants** i després selecciona el pes al costat del nom d'algú per canviar el pes d'un votant, o selecciona **Estableix tots els pesos dels vots** per canviar el de tothom. Pots copiar el pes de cada membre del grup o donar el mateix valor a tothom. Els votants que no són membres del grup reben un pes de `1`. En les enquestes anònimes amb vot ponderat, els pesos dels vots només es poden canviar abans que s'obri la votació.

![Votants d'una enquesta amb pesos dels vots individuals](poll-voter-weights.png)

<!-- translation-section: results -->

## Resultats

En les enquestes nominals, els resultats mostren els totals sense ponderar i els totals ponderats de costat:

- Les enquestes de Proposta i Opció múltiple mostren **Vots** i **Vots ponderats**.
- Les enquestes de Vot per punts, Enquesta de valoració i Vot preferencial mostren **Puntuació** i **Punts ponderats**.

En les enquestes anònimes amb vot ponderat, els resultats només mostren els totals ponderats i els percentatges, de manera que el recompte de votants per opció no es pot combinar amb els totals ponderats per identificar votants individuals. Les enquestes de Vot per punts i Vot preferencial també ometen les mitjanes per opció; les enquestes de valoració mantenen les mitjanes ponderades.

El gràfic mostra el resultat ponderat. Selecciona la capçalera d'una columna per representar aquella columna al gràfic. En les enquestes nominals, qualsevol persona que pugui veure els vots pot veure el pes de cada votant. En les enquestes anònimes amb vot ponderat tancades, un cop hi han participat prou votants diferents, cada membre del grup, votant de l'enquesta i admin de l'enquesta veu el pes bloquejat de cada votant perquè qualsevol pugui auditar els totals; per sota d'aquest llindar, cada votant només veu el seu propi pes. Consulta [Auditar els resultats de les enquestes](/en/user_manual/polls/auditing_results) per saber com verificar els pesos dels vots assignats, emesos i no emesos.

A les enquestes de Proposta i Opció múltiple, **No votat** mostra el nombre de votants que queden sense votar a **Vots** i el pes que queda sense votar a **Vots ponderats**. Aquestes columnes i **% del pes del vot amb dret a vot** inclouen al gràfic les persones que encara no han votat. **% del pes del vot emès** deixa **No votat** en blanc i l'exclou del gràfic.

Els pesos dels vots també s'apliquen al [quòrum](/en/user_manual/polls/quorum) i als [requisits de proporció de vots](/en/user_manual/polls/vote_share_requirements).

A l'exemple següent, Mateo vota **D'acord** amb un pes de `2`. Tres persones voten **En desacord**, amb pesos de `1`, `0` i `0`. Dues persones, amb pesos de `2` i `1`, encara estan sense votar.

D'acord té un dels quatre vots emesos, però dos terços del pes del vot emès. Ha participat la meitat del pes del vot amb dret a vot, de manera que no s'ha assolit el quòrum del 60 per cent.

![Resultat d'una proposta amb vots i vots ponderats](weighted-proposal-result.png)
