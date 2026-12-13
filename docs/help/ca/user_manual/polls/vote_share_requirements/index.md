---
sections:
  introduction: cbaf41b11886d669
  eligible-voters-and-votes-cast: 1eace7b24593e671
  different-vote-share-requirements: 0707fe507dfba2b9
  detailed-example: bd9380153211ad27
generated:
  introduction: 0edc64fbe1de1b51
  eligible-voters-and-votes-cast: 6b065db6102dc624
  different-vote-share-requirements: e2df6a987cbf3b4e
  detailed-example: cde873dc7a53578c
title: Requisits de percentatge de vots
title_source: a654891ca817844e
title_generated: cd2bf1b83e090fe2
source_revision: 193d8527ef01974a0182b345e261d711114e73dd
source_file: docs/help/en/user_manual/polls/vote_share_requirements/index.md
translated:
  provider: codex/gpt-6.1-sol
  'on': '2026-12-09'
---

<!-- translation-section: introduction -->

# Requisits de percentatge de vots

Estableix un requisit de percentatge de vots per a una opció quan una proposta necessiti un percentatge mínim de suport, o hagi de mantenir-se per sota d'un percentatge màxim d'oposició, per aprovar-se.

Pots combinar els requisits de percentatge de vots amb un [quòrum](/en/user_manual/polls/quorum/) per exigir tant una participació suficient com una distribució concreta dels vots.

Al formulari de la proposta, tria la icona d'edició que hi ha al costat d'una opció.

![La icona d'edició al costat de l'opció D'acord](edit-highlight-on-option.png)

<!-- translation-section: eligible-voters-and-votes-cast -->

## Votants amb dret a vot i vots emesos

El percentatge es pot calcular a partir dels **Vots emesos** o dels **Votants amb dret a vot**.

![Tria si un requisit de percentatge de vots es calcula a partir dels vots emesos o dels votants amb dret a vot](./eligible-vs-cast.png)

**Votants amb dret a vot** fa referència a totes les persones que poden votar a la proposta. **Vots emesos** fa referència només als vots que s'han enviat.

Un requisit d'un 75 per cent d'acord entre els votants amb dret a vot només es compleix quan almenys el 75 per cent de tots els votants amb dret a vot trien aquesta opció.

Un requisit d'un 60 per cent d'acord entre els vots emesos es compleix quan el 60 per cent dels vots enviats donen suport a l'opció, independentment de la participació total. Afegeix un quòrum quan el teu procés també requereixi un nivell mínim de participació.

Amb el [vot ponderat](/en/user_manual/polls/weighted_voting), totes dues bases de càlcul fan servir els pesos dels vots. **Pes del vot emès** compara el total ponderat d'una opció amb tot el pes del vot emès. **Pes del vot amb dret a vot** el compara amb el pes de tots els votants amb dret a vot, incloses les persones que encara estan sense votar. Per exemple, un votant amb un pes del vot de 70 sobre un total de 100 amb dret a vot pot complir un requisit d'un 60 per cent d'acord calculat a partir del pes del vot amb dret a vot.

<!-- translation-section: different-vote-share-requirements -->

## Diferents requisits de percentatge de vots

Una proposta pot tenir requisits per a més d'una opció. Per exemple:

- L'acord ha de representar almenys el 75 per cent dels votants amb dret a vot.
- L'abstenció ha de representar com a màxim el 30 per cent dels vots emesos.
- El bloqueig ha de representar com a màxim el 0 per cent dels vots emesos.

És habitual configurar una opció amb **Com a màxim el 0%**. Això vol dir que la proposta no es pot aprovar si algú tria aquesta opció. Fes-ho servir a **Bloqueig** perquè un sol bloqueig aturi la proposta.

Amb el vot ponderat, només un bloqueig amb un pes del vot positiu supera un requisit del 0 per cent. Un bloqueig amb pes `0` no afegeix cap pes al resultat.

També pots afegir requisits a una [plantilla d'enquesta](/en/user_manual/polls/poll_templates/) perquè les propostes noves creades a partir d'aquesta plantilla els facin servir per defecte.

<!-- translation-section: detailed-example -->

## Exemple detallat

La cooperativa Oatmilk està decidint si fa una prova de sis setmanes amb ampolles retornables. Cinc persones tenen dret a vot.

El procés de la cooperativa requereix que almenys el 75 per cent dels votants amb dret a vot hi estiguin d'acord. Jamie edita l'opció **D'acord** de la proposta, n'activa el requisit de percentatge de vots i el configura com a **Almenys el 75% dels votants amb dret a vot**.

![L'opció D'acord amb el requisit d'almenys el 75 per cent dels votants amb dret a vot](./agree-vote-option.png)

Jamie també estableix un quòrum del 60 per cent. Jamie i Samira voten d'acord. Tots els vots enviats donen suport a la proposta, però només representen el 40 per cent dels votants amb dret a vot, de manera que no es compleix cap dels dos requisits.

![Dues de les cinc persones han votat d'acord i no es compleix cap dels dos requisits](./first-vote-breakdown.png)

Després, Alex i Morgan voten d'acord, mentre que Taylor vota en desacord. Les cinc persones han votat i s'assoleix el quòrum, i quatre dels cinc votants amb dret a vot hi estan d'acord. El 80 per cent d'acord supera el requisit de percentatge de vots del 75 per cent, de manera que tots dos requisits mostren marques de verificació verdes.

![Les cinc persones han votat i es compleixen tots dos requisits](./final-vote-breakdown.png)
