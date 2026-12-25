---
sections:
  introduction: ffcecd2f4297c47d
  how-anonymous-voting-protects-voters: 9573be85521a9f50
  while-voting-is-open: 773cce0aefa7c05f
  votes-cannot-be-changed: 3a99e6c3f48e10ee
  why-anonymous-votes-do-not-have-reasons: 4027d6c1fbf4d29c
  results-and-exports: 54ec14dcdb1ca9a3
  participation-verification: e7bfa5263dde4a0b
  reminders: f711a180ae7c948f
  what-coordinators-and-administrators-can-see: d873cd48677fc324
  limits-of-anonymous-voting: 63bad9a15d9c04f2
  questions: 60cc6f1a0163ec5d
  can-a-coordinator-see-how-i-voted: bfa1baf48f41cdd1
  can-i-see-my-vote-after-submitting-it: 435010e0c2ecf488
  can-i-change-or-withdraw-my-vote: 676d5401bf4d73cc
  will-i-receive-an-email-confirming-my-vote: 9660f10e8ffb9f9c
  does-a-public-poll-reveal-more-information: '087defb00bb8b99f'
  is-anonymous-voting-suitable-for-every-election: 9fae56c0661f0ec9
generated:
  introduction: dedcb648762a225d
  how-anonymous-voting-protects-voters: 28a21679a477bf2c
  while-voting-is-open: '083f672b85924634'
  votes-cannot-be-changed: d4258ac9f8509976
  why-anonymous-votes-do-not-have-reasons: 3ceeac34fd84a951
  results-and-exports: ac2cdbac1e81f70a
  participation-verification: 7a61db0016d6133d
  reminders: 2d8b4b1402c147f3
  what-coordinators-and-administrators-can-see: 90cd8fe5b2c3dbb1
  limits-of-anonymous-voting: ab35eff2517706ed
  questions: 8b346a9ee98ff42b
  can-a-coordinator-see-how-i-voted: 8c1d8e967ea30b9a
  can-i-see-my-vote-after-submitting-it: fc7a704a5c3ea674
  can-i-change-or-withdraw-my-vote: 92dfec71e48edf3c
  will-i-receive-an-email-confirming-my-vote: c222a2fed2033533
  does-a-public-poll-reveal-more-information: ec86db3a9bf58030
  is-anonymous-voting-suitable-for-every-election: f1352cc0bc87e223
title: Votació anònima
title_source: 1bc4567506ad4d51
title_generated: ac3dc0f2ad0a3a56
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-26'
source_revision: cbf9a406fad0f7171cbff35e17f0f78e043a2184
source_file: docs/help/en/user_manual/polls/anonymous_voting/index.md
---

<!-- translation-section: introduction -->

# Votació anònima

La votació anònima, també coneguda com a votació a cegues, separa el registre de qui ha votat dels vots mateixos. Un cop es tanca l'enquesta, qualsevol persona que pugui veure els resultats pot veure qui hi ha participat, però ningú que faci servir Loomio pot vincular un vot amb la persona que l'ha emès.

Aquesta pàgina explica com funciona la votació anònima, quina informació es conserva i quins límits té aquesta protecció.

<!-- translation-section: how-anonymous-voting-protects-voters -->

## Com protegeix els votants la votació anònima

Una enquesta anònima conserva dos conjunts de registres separats:

| Registres de participació | Vots emesos |
| --- | --- |
| Qui té dret a votar | Les opcions o puntuacions seleccionades |
| Qui ha rebut una invitació i de qui | L'enquesta a la qual pertany el vot |
| Si cada persona amb dret a vot ha votat | Cap nom ni compte d'usuari |
| Cap opció ni puntuació seleccionada | Cap vincle amb un registre de participació |

Cap identificador compartit connecta aquests registres. Els vots emesos tampoc no inclouen l'hora d'emissió, els detalls de la invitació, els motius del vot, els fitxers adjunts ni altres metadades que puguin identificar un votant.

Aquesta separació es fa quan es desa el vot; no es basa simplement a amagar els noms a la interfície.

![La configuració Votació anònima en crear una enquesta](anonymous_setting.png)

<!-- translation-section: while-voting-is-open -->

## Mentre la votació és oberta

Els resultats queden ocults per a tothom fins que es tanca l'enquesta, inclosos els admins del fil, del grup i de la instància.

Quan algú vota:

- el seu vot es desa sense el seu nom ni el seu registre de participació;
- el seu registre de participació es marca per indicar que ha votat;
- no es crea cap esdeveniment de vot, notificació, correu electrònic, comentari ni entrada d'activitat;
- no es retorna cap còpia de les opcions que ha triat després d'emetre el vot; i
- la pantalla només confirma que el seu vot s'ha registrat.

![Una enquesta anònima oberta que confirma que el teu vot s'ha registrat amb els resultats ocults fins que es tanqui](anonymous_vote_recorded.png)

El registre de participació no desa l'hora exacta en què ha votat una persona, i els vots emesos no s'ordenen per l'hora d'emissió.

<!-- translation-section: votes-cannot-be-changed -->

## Els vots no es poden canviar

Cada persona amb dret a vot pot votar una vegada. Un vot anònim emès no es pot consultar, canviar, retirar ni substituir, ni tan sols per part d'un admin.

Permetre que algú recuperi o substitueixi el seu vot requeriria un vincle entre aquesta persona i el seu vot, cosa que la votació anònima evita expressament.

Revisa amb cura les teves opcions abans d'emetre el vot.

<!-- translation-section: why-anonymous-votes-do-not-have-reasons -->

## Per què els vots anònims no tenen motius

Els vots anònims no poden incloure un motiu del vot ni un fitxer adjunt. Els motius poden contenir noms, dades personals, maneres d'escriure o mencions que identifiquin el votant, i podrien facilitar que es distingissin vots individuals entre els resultats.

Els participants poden continuar parlant de l'enquesta al seu fil. Aquests comentaris són aportacions habituals amb el nom de qui les fa i no estan vinculats a cap vot anònim.

<!-- translation-section: results-and-exports -->

## Resultats i exportacions

Un cop es tanca l'enquesta, Loomio calcula els resultats a partir dels vots desvinculats i mostra els totals corresponents a aquell tipus d'enquesta.

Loomio no publica els identificadors dels vots, l'ordre d'emissió ni les hores d'emissió. Les exportacions CSV i XLSX de les enquestes contenen resultats agregats i la llista de participació dels votants amb dret a vot, en lloc d'una fila per cada vot. L'única excepció són unes eleccions STV tancades, que també es poden exportar en format BLT per fer un recompte. Una exportació BLT mostra les classificacions dels candidats (agrupades quan coincideixen diverses paperetes) sense la identitat dels votants ni metadades de les paperetes. Consulta [Auditoria dels resultats d'una enquesta](/en/user_manual/polls/auditing_results) per obtenir instruccions de verificació pas a pas.

Quan el [vot ponderat](/en/user_manual/polls/weighted_voting) també està activat en una enquesta anònima, pots ajustar els pesos individuals o eliminar votants a **Gestiona els votants** abans que s'obri la votació. Un cop s'obre la votació, els pesos dels vots es bloquegen permanentment i cada vot emès se suma directament als totals ponderats de cada opció en lloc d'emmagatzemar-se com una papereta individual; els votants afegits mentre la votació està oberta reben el seu pes del vot actual al grup (o `1` si no són membres del grup). Un cop es tanca l'enquesta, els resultats només mostren els totals ponderats, sense el recompte de votants per opció.

Una enquesta anònima no es pot reobrir un cop tancada.

<!-- translation-section: participation-verification -->

## Qui hi ha participat

Un cop es tanca una enquesta anònima, qualsevol persona que pugui veure'n els resultats pot veure qui hi ha participat. Ningú no pot veure aquesta informació mentre la votació és oberta.

Tria **Veure vots** per veure la llista. Sempre mostra qui tenia dret a votar i mai no mostra com ni quan ha votat ningú. Només es mostra si cada persona ha votat quan hi ha participat prou gent: com a mínim el quòrum de l'enquesta (si s'ha establert) o, si no, almenys la meitat dels votants amb dret a vot, i mai menys de tres vots.

![La llista de participació de Veure vots en una enquesta anònima tancada que mostra els votants amb dret a vot sense revelar les seves opcions](anonymous_view_votes.png)

Els membres del grup i els votants de l'enquesta també veuen quan es va unir cada persona al grup i qui la va convidar. Els admins del grup també veuen les adreces electròniques per distingir les persones que tenen el mateix nom. En les enquestes anònimes ponderades tancades, un cop assolit el llindar de participació, els membres del grup, els votants de l'enquesta i els admins de l'enquesta veuen el pes bloquejat de cada votant perquè qualsevol persona del grup pugui verificar les sumes ponderades; per sota d'aquest llindar, cada votant només veu el seu propi pes.

Com que tothom que pot veure els resultats pot veure qui ha votat, un resultat en què tots els vots són per a la mateixa opció pot revelar com han votat les persones. Per exemple, si tots els vots són D'acord, totes les persones que han votat hi estaven d'acord.

Els admins poden afegir votants amb dret a vot abans que s'obri la votació o mentre és oberta, fins i tot després que altres persones hagin votat. Només es poden eliminar votants d'una enquesta anònima abans que s'obri la votació.

<!-- translation-section: reminders -->

## Recordatoris

En una enquesta anònima que dura almenys 24 hores, les persones amb dret a vot que encara estan sense votar reben un únic recordatori automàtic durant les últimes 24 hores.

Loomio selecciona els destinataris només a partir dels registres de participació, sense consultar els vots emesos.

Les enquestes amb un període de votació inferior a 24 hores no envien aquest recordatori automàtic.

<!-- translation-section: what-coordinators-and-administrators-can-see -->

## Què poden veure els admins

A través de l'aplicació, un admin del fil, del grup o de la instància pot tenir accés a:

- l'enquesta i els votants amb dret a vot;
- si cada persona amb dret a vot ha votat (quan el seu rol en permet l'accés i ha votat prou gent); i
- els resultats agregats un cop es tanca l'enquesta.

No poden fer servir l'aplicació per veure:

- quines opcions ha triat una persona;
- vots individuals o patrons de votació;
- quan s'ha emès un vot; ni
- cap motiu del vot, fitxer adjunt, esdeveniment o notificació vinculat a un vot.

<!-- translation-section: limits-of-anonymous-voting -->

## Límits de la votació anònima

La votació anònima impedeix que els usuaris de Loomio vinculin un vot amb un votant. No ofereix protecció criptogràfica davant d'un operador del servidor que pugui inspeccionar la base de dades, les còpies de seguretat, els registres del servidor, la memòria dels processos, el trànsit de xarxa o el codi modificat.

Els resultats mateixos també poden donar pistes. Un grup petit, una votació unànime, una combinació única d'opcions, pesos del vot diferents o elevats, o comentaris compartits fora de l'enquesta poden facilitar que es dedueixi el vot d'una persona.

Tingues en compte la mida del grup i com de delicada és la decisió abans de confiar en la votació anònima a nivell d'aplicació.

<!-- translation-section: questions -->

## Preguntes

<!-- translation-section: can-a-coordinator-see-how-i-voted -->

### Algú pot veure com he votat?

No. Ningú que faci servir Loomio pot vincular-te amb el teu vot. Un cop ha votat prou gent, qualsevol persona que pugui veure els resultats pot veure si hi has participat. Abans d'arribar a aquest llindar, fins i tot el fet de si has votat queda ocult.

<!-- translation-section: can-i-see-my-vote-after-submitting-it -->

### Puc veure el meu vot després d'enviar-lo?

No. Loomio confirma que el teu vot s'ha registrat i esborra les opcions que has seleccionat de la pantalla. No pot recuperar el teu vot sense crear el vincle que la votació anònima evita.

<!-- translation-section: can-i-change-or-withdraw-my-vote -->

### Puc canviar o retirar el meu vot?

No. Com que no hi ha cap vincle entre tu i el teu vot, Loomio no pot identificar quin vot ha de canviar o eliminar.

<!-- translation-section: will-i-receive-an-email-confirming-my-vote -->

### Rebré un correu electrònic de confirmació del meu vot?

No. Quan votes, només es mostra una confirmació a la pantalla i s'actualitza el teu registre de participació. No s'envia cap correu electrònic ni es crea cap notificació ni entrada d'activitat.

<!-- translation-section: does-a-public-poll-reveal-more-information -->

### Una enquesta pública revela més informació?

Quan es tanca una enquesta pública, tothom pot veure'n els resultats i qui hi ha participat. No es poden veure els vots individuals ni els detalls sobre la pertinença al grup i les invitacions.

<!-- translation-section: is-anonymous-voting-suitable-for-every-election -->

### La votació anònima és adequada per a qualsevol elecció?

No. Proporciona una separació entre votants i vots dins de l'aplicació. Les eleccions que requereixen protecció davant dels operadors del servidor o verificació criptogràfica independent necessiten un sistema dissenyat per complir aquests requisits.
