---
title: Requisitos de porcentaje de votos
source_revision: d5292319e5aec268f9803c3573f75f68c894a0f5
source_file: docs/help/en/user_manual/polls/vote_share_requirements/index.md
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-18'
sections:
  introduction: bfe672c0f61b33dd
  eligible-voters-and-votes-cast: 3da20b2702f969f3
  different-vote-share-requirements: 0707fe507dfba2b9
  detailed-example: 53178bd6f88ae9b1
generated:
  introduction: 3f959ebbb4e9ae6d
  eligible-voters-and-votes-cast: fd0bf8b6b433d34b
  different-vote-share-requirements: ce6cd68f7bc22fa4
  detailed-example: d39d0faef046dd4d
title_source: a654891ca817844e
title_generated: 6c881bd77d508e47
---

<!-- translation-section: introduction -->

# Requisitos de porcentaje de votos

Establece un requisito de porcentaje de votos para una opción cuando una propuesta necesite un porcentaje mínimo de apoyo, o deba mantenerse por debajo de un porcentaje máximo de oposición, para aprobarse.

Puedes combinar los requisitos de porcentaje de votos con un [quórum](/en/user_manual/polls/quorum/) para exigir tanto una participación suficiente como una distribución determinada de los votos.

En el formulario de la propuesta, selecciona el icono de edición junto a una opción.

<!-- translation-section: eligible-voters-and-votes-cast -->

## Votantes elegibles y votos emitidos

El porcentaje puede basarse en los **Votos emitidos** o en los **votantes elegibles**.

**votantes elegibles** se refiere a todas las personas que pueden votar en la propuesta. **Votos emitidos** se refiere únicamente a los votos que se han enviado.

Un requisito de un 75 por ciento de acuerdo entre los votantes elegibles solo se cumple cuando al menos el 75 por ciento de todos los votantes elegibles elige esa opción.

Un requisito de un 60 por ciento de acuerdo entre los votos emitidos se cumple cuando el 60 por ciento de los votos enviados apoya la opción, independientemente de la participación total. Añade un quórum cuando tu proceso también requiera un nivel mínimo de participación.

Con la [votación ponderada](/en/user_manual/polls/weighted_voting), ambas bases usan los pesos de los votos. **Peso del voto emitido** compara el total ponderado de una opción con el peso total de los votos emitidos. **Peso del voto elegible** lo compara con el peso de los votos de todos los votantes elegibles, incluidas las personas que no han votado. Por ejemplo, una persona con 70 de las 100 unidades de peso de los votos elegibles puede cumplir un requisito de un 60 por ciento de acuerdo basado en el peso de los votos elegibles.

<!-- translation-section: different-vote-share-requirements -->

## Distintos requisitos de porcentaje de votos

Una propuesta puede tener requisitos para más de una opción. Por ejemplo:

- De acuerdo debe representar al menos el 75 por ciento de los votantes elegibles.
- Abstención debe representar como máximo el 30 por ciento de los votos emitidos.
- Bloqueo debe representar como máximo el 0 por ciento de los votos emitidos.

Establecer una opción en **Como máximo un 0%** es una práctica habitual. Significa que la propuesta no puede aprobarse si alguien elige esa opción. Úsalo en **Bloquear** para que un solo bloqueo detenga la propuesta.

Con la votación ponderada, solo un bloqueo con un peso del voto positivo supera un requisito del 0 por ciento. Un bloqueo con peso `0` no añade peso al resultado.

También puedes añadir requisitos a una [plantilla de encuesta](/en/user_manual/polls/poll_templates/) para que las nuevas propuestas creadas a partir de esa plantilla los usen de forma predeterminada.

<!-- translation-section: detailed-example -->

## Ejemplo detallado

All Hands Sailing Club está votando una moción estatutaria para fijar las cuotas anuales de 2026–27 en $165 para la tarifa estándar y $75 para estudiantes y tarifa reducida. Cinco miembros del comité pueden votar.

Los estatutos del club requieren que al menos el 75 por ciento de los votantes elegibles esté de acuerdo. Ryan edita la opción **De acuerdo** de la propuesta, activa el requisito de porcentaje de votos y lo establece en **Al menos el 75% de los votantes elegibles**.

![La opción De acuerdo requiere al menos el 75 por ciento de los votantes elegibles y muestra el selector de votantes elegibles y votos emitidos](./agree-vote-option.png)

Ryan también establece un quórum del 60 por ciento. Ryan y Jo votan De acuerdo. Todos los votos enviados apoyan la propuesta, pero representan solo el 40 por ciento de los votantes elegibles, por lo que no se cumple ninguno de los dos requisitos.

![Dos de las cinco personas han votado De acuerdo y no se ha cumplido ninguno de los dos requisitos](./first-vote-breakdown.png)

Después, Hannah y Tessa votan De acuerdo, mientras que Liam vota En desacuerdo. Las cinco personas han votado, con lo que se alcanza el quórum, y cuatro de los cinco votantes elegibles están de acuerdo. El 80 por ciento de acuerdo supera el requisito de porcentaje de votos del 75 por ciento, por lo que ambos requisitos muestran marcas de verificación verdes.

![Las cinco personas han votado y se han cumplido ambos requisitos](./final-vote-breakdown.png)
