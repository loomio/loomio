---
sections:
  introduction: 1fbd8870fffa4778
  example-scenario: 3d9a26fb11dffb60
generated:
  introduction: 340b8b5f4d1f4dd8
  example-scenario: 4d6e519cb8df25dc
title: Quòrum
title_source: 18ed8b6c5ab90343
title_generated: 1f0cc25250f2fd10
source_revision: d5292319e5aec268f9803c3573f75f68c894a0f5
source_file: docs/help/en/user_manual/polls/quorum/index.md
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-18'
---

<!-- translation-section: introduction -->

# Quòrum

El quòrum és el percentatge mínim de votants amb dret a vot que han de participar perquè una enquesta es pugui aprovar. Fes-lo servir quan el teu procés de decisió requereixi un nivell mínim de participació.

Amb el [vot ponderat](/en/user_manual/polls/weighted_voting), el quòrum es calcula amb els pesos dels vots. Per exemple, Mateo té un pes de `2`, Ryan té un pes d'`1` i Jo té un pes d'`1`. Si només vota Mateo, hi ha participat la meitat del pes total amb dret a vot. Si Ryan també vota, la participació arriba al 75 per cent i compleix un quòrum del 60 per cent.

Quan creïs una enquesta, obre **Més configuracions** i introdueix el percentatge requerit a **Quòrum**. Deixa el camp en blanc si no cal quòrum.

![La configuració de Quòrum amb un quòrum de participació del 60 per cent](./quorum-section.png)

També pots establir un quòrum en una [plantilla d'enquesta](/en/user_manual/polls/poll_templates/) perquè les enquestes creades amb aquesta plantilla el facin servir per defecte.

Si una enquesta es tanca sense arribar al quòrum, Loomio mostra que no s'ha assolit. L'enquesta no es prorroga ni es cancel·la automàticament: un admin del fil pot reobrir l'enquesta (si està permès) o compartir una conclusió que expliqui què passarà a continuació.

<!-- translation-section: example-scenario -->

## Exemple pràctic

All Hands Sailing Club està votant si destina 2.800 $ de la reserva de regates del club als campionats costaners regionals.

Mateo selecciona **Inicia una votació**, tria una plantilla de proposta, completa el títol, els detalls, les opcions i la durada, i limita la votació als cinc membres del comitè responsables del finançament de les regates. Com que el club requereix una participació del 60 per cent per a les despeses de la reserva, Mateo introdueix **60** a **Quòrum**, dins de **Més configuracions**, i inicia la proposta.

Mateo i Ryan voten D'acord. El gràfic s'actualitza, però dos dels cinc votants amb dret a vot representen només un 40 per cent de participació, de manera que encara no s'ha assolit el quòrum.

![Dos dels cinc vots emesos i el quòrum encara no assolit](pie-chart-40.png)

A continuació, Jo vota D'acord. Han participat tres dels cinc votants amb dret a vot i s'ha assolit el quòrum del 60 per cent. Ara el requisit mostra una marca de verificació verda. Mateo pot tancar l'enquesta abans d'hora o esperar que votin la resta de votants.

![Tres dels cinc vots emesos i el quòrum del 60 per cent assolit](pie-chart-60.png)
