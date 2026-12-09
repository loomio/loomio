---
sections:
  introduction: 885a154beca10592
  example-scenario: 2c4be2012a2bcba4
generated:
  introduction: 3f28890dddd85bb7
  example-scenario: 29768d4da55b7ebd
title: Quòrum
title_source: 18ed8b6c5ab90343
title_generated: 1f0cc25250f2fd10
source_revision: 193d8527ef01974a0182b345e261d711114e73dd
source_file: docs/help/en/user_manual/polls/quorum/index.md
translated:
  provider: codex/gpt-6.1-sol
  'on': '2026-12-09'
---

<!-- translation-section: introduction -->

# Quòrum

El quòrum és el percentatge mínim de votants amb dret a vot que han de participar perquè una enquesta es pugui aprovar. Fes-lo servir quan el teu procés de decisió requereixi un nivell mínim de participació.

Amb el [vot ponderat](/en/user_manual/polls/weighted_voting), el quòrum es calcula amb els pesos dels vots. Per exemple, Jamie té un pes de `2`, Samira té un pes d'`1` i Alex té un pes d'`1`. Si només vota Jamie, hi ha participat la meitat del pes total amb dret a vot. Si Samira també vota, la participació arriba al 75 per cent i compleix un quòrum del 60 per cent.

Quan creïs una enquesta, obre **Més configuracions** i introdueix el percentatge requerit a **Quòrum**. Deixa el camp en blanc si no cal quòrum.

![La configuració de Quòrum amb un quòrum de participació del 60 per cent](./quorum-section.png)

També pots establir un quòrum en una [plantilla d'enquesta](/en/user_manual/polls/poll_templates/) perquè les enquestes creades amb aquesta plantilla el facin servir per defecte.

Si una enquesta es tanca sense arribar al quòrum, Loomio mostra que no s'ha assolit. L'enquesta no es prorroga ni es cancel·la automàticament: un admin del fil pot reobrir l'enquesta (si està permès) o compartir una conclusió que expliqui què passarà a continuació.

<!-- translation-section: example-scenario -->

## Exemple pràctic

La cooperativa Oatmilk està debatent una prova de sis setmanes amb ampolles retornables i ha d'aprovar el pressupost de la prova.

Jamie selecciona **Inicia una votació**, tria una plantilla de proposta i completa el títol, els detalls, les opcions, la durada i la configuració dels votants.

![El títol, els detalls, les opcions, la durada i la configuració dels votants de la proposta](proposal-options.png)

Jamie limita la votació a les cinc persones responsables del pressupost de la prova. Com que la cooperativa requereix una participació del 60 per cent per a les decisions importants, Jamie introdueix **60** a **Quòrum** i inicia la proposta.

Abans que ningú voti, el panell de resultats mostra que no s'ha assolit el quòrum.

![Cap vot emès i el quòrum del 60 per cent encara no assolit](pie-chart-0.png)

Jamie vota D'acord i Samira vota En desacord. El gràfic s'actualitza, però dos dels cinc votants amb dret a vot representen només un 40 per cent de participació, de manera que encara no s'ha assolit el quòrum.

![Dos dels cinc vots emesos i el quòrum encara no assolit](pie-chart-40.png)

A continuació, Alex vota D'acord. Han participat tres dels cinc votants amb dret a vot i s'ha assolit el quòrum del 60 per cent. Ara el requisit mostra una marca de verificació verda. Jamie pot tancar l'enquesta abans d'hora o esperar que votin la resta de votants.

![Tres dels cinc vots emesos i el quòrum del 60 per cent assolit](pie-chart-60.png)
