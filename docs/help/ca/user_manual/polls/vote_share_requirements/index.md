---
sections:
  introduction: bfe672c0f61b33dd
  eligible-voters-and-votes-cast: 7c8fcdebbd66f6db
  different-vote-share-requirements: 82feaa7a04c57c6c
  detailed-example: 53178bd6f88ae9b1
  exclude-from-votes-cast: c5ad27129c142f8e
generated:
  introduction: 596fe61bf6f3e2d2
  eligible-voters-and-votes-cast: 340f45980ba31373
  different-vote-share-requirements: 5d97e83de2675aa1
  detailed-example: a65546a116c9e486
  exclude-from-votes-cast: 393428241884cabb
title: Requisits de percentatge de vots
title_source: a654891ca817844e
title_generated: cd2bf1b83e090fe2
source_revision: d93e440de695331315771f8508cf917397c142e9
source_file: docs/help/en/user_manual/polls/vote_share_requirements/index.md
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-19'
---

<!-- translation-section: introduction -->

# Requisits de percentatge de vots

Estableix un requisit de percentatge de vots per a una opció quan una proposta necessiti un percentatge mínim de suport, o hagi de mantenir-se per sota d'un percentatge màxim d'oposició, per aprovar-se.

Pots combinar els requisits de percentatge de vots amb un [quòrum](/en/user_manual/polls/quorum/) per exigir tant una participació suficient com una distribució concreta dels vots.

Al formulari de la proposta, tria la icona d'edició que hi ha al costat d'una opció.

<!-- translation-section: eligible-voters-and-votes-cast -->

## Votants amb dret a vot i vots emesos

El percentatge es pot calcular a partir dels **Vots emesos** o dels **Votants amb dret a vot**, fent servir una d'aquestes quatre comparacions: **Almenys**, **Més de**, **No més de** o **Menys de**.

**Votants amb dret a vot** fa referència a totes les persones que poden votar a la proposta. **Vots emesos** fa referència només als vots que s'han enviat.

Un requisit d'**Almenys el 75%** dels votants amb dret a vot s'aprova quan el 75 per cent o més de tots els votants amb dret a vot trien aquesta opció. Un requisit de **Més del 50%** dels vots emesos requereix estrictament més de la meitat dels vots enviats, de manera que un empat exacte del 50–50 no s'aprova.

Un requisit basat en els vots emesos avalua només els vots enviats, independentment de la participació total. Afegeix un [quòrum](/en/user_manual/polls/quorum/) quan el teu procés també requereixi un nivell mínim de participació.

Amb el [vot ponderat](/en/user_manual/polls/weighted_voting), totes dues bases de càlcul fan servir els pesos dels vots. **Pes del vot emès** compara el total ponderat d'una opció amb tot el pes del vot emès. **Pes del vot amb dret a vot** el compara amb el pes de tots els votants amb dret a vot, incloses les persones que encara estan sense votar. Per exemple, un votant amb un pes del vot de 70 sobre un total de 100 amb dret a vot pot complir un requisit d'un 60 per cent d'acord calculat a partir del pes del vot amb dret a vot.

<!-- translation-section: exclude-from-votes-cast -->

## Exclou una opció dels vots emesos

Marca **Exclou dels vots emesos** en una opció de resposta —habitualment **Abstenció**— quan les teves normes comptin les abstencions per a la participació i el quòrum, però les deixin fora del percentatge de vots emesos.

Per exemple, en una proposta amb **Sí**, **No** i **Abstenció**, excloure **Abstenció** dels vots emesos i configurar **Sí** amb **Més del 50% dels Vots emesos** vol dir que la proposta s'aprova sempre que més persones votin **Sí** que **No**, independentment de quantes triïn **Abstenció**. Qualsevol persona que voti **Abstenció** continua comptant per a la participació i el quòrum.

Una opció exclosa dels vots emesos no es pot avaluar respecte als **Vots emesos** (ni respecte al **Pes del vot emès**), tot i que encara es pot avaluar respecte als **Votants amb dret a vot** (o al **Pes del vot amb dret a vot**).

<!-- translation-section: different-vote-share-requirements -->

## Diferents requisits de percentatge de vots

Una proposta pot tenir requisits per a més d'una opció. Per exemple:

- L'acord ha de representar almenys el 75 per cent dels votants amb dret a vot.
- L'abstenció ha de representar no més del 30 per cent dels vots emesos.
- El bloqueig ha de representar no més del 0 per cent dels vots emesos.

És habitual configurar una opció amb **No més del 0%**. Això vol dir que la proposta no es pot aprovar si algú tria aquesta opció. Fes-ho servir a **Bloqueig** perquè un sol bloqueig aturi la proposta. La plantilla integrada **Majoria** fa servir **Més del 50% dels Vots emesos** a **Sí**.

Amb el vot ponderat, només un bloqueig amb un pes del vot positiu supera un requisit del 0 per cent. Un bloqueig amb pes `0` no afegeix cap pes al resultat.

També pots afegir requisits a una [plantilla d'enquesta](/en/user_manual/polls/poll_templates/) perquè les propostes noves creades a partir d'aquesta plantilla els facin servir per defecte.

<!-- translation-section: detailed-example -->

## Exemple detallat

All Hands Sailing Club està votant una moció estatutària per fixar les quotes anuals del 2026–27 en 165 $ la tarifa estàndard i 75 $ la tarifa per a estudiants i situacions de dificultat econòmica. Cinc membres del comitè tenen dret a vot.

Els estatuts del club requereixen que almenys el 75 per cent dels votants amb dret a vot hi estiguin d'acord. Ryan edita l'opció **D'acord** de la proposta, n'activa el requisit de percentatge de vots i el configura com a **Almenys el 75% dels votants amb dret a vot**.

![L'opció D'acord amb el requisit d'almenys el 75 per cent dels votants amb dret a vot, mostrant el selector de Votants amb dret a vot i Vots emesos](./agree-vote-option.png)

Ryan també estableix un quòrum del 60 per cent. Ryan i Jo voten d'acord. Tots els vots enviats donen suport a la proposta, però només representen el 40 per cent dels votants amb dret a vot, de manera que no es compleix cap dels dos requisits.

![Dues de les cinc persones han votat d'acord i no es compleix cap dels dos requisits](./first-vote-breakdown.png)

Després, Hannah i Tessa voten d'acord, mentre que Liam vota en desacord. Les cinc persones han votat i s'assoleix el quòrum, i quatre dels cinc votants amb dret a vot hi estan d'acord. El 80 per cent d'acord supera el requisit de percentatge de vots del 75 per cent, de manera que tots dos requisits mostren marques de verificació verdes.

![Les cinc persones han votat i es compleixen tots dos requisits](./final-vote-breakdown.png)
