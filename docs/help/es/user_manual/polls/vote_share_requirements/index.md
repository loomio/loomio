---
title: Requisitos de porcentaje de votos
source_revision: 71806cdae01715d0b92e9b60aa406876cea145fc
source_file: docs/help/en/user_manual/polls/vote_share_requirements/index.md
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-21'
sections:
  introduction: bfe672c0f61b33dd
  eligible-voters-and-votes-cast: 7c8fcdebbd66f6db
  different-vote-share-requirements: 82feaa7a04c57c6c
  detailed-example: 6d0ad050c296a5ae
  exclude-from-votes-cast: acfd9289bb6199b7
generated:
  introduction: 3f959ebbb4e9ae6d
  eligible-voters-and-votes-cast: 55893808cbdee78c
  different-vote-share-requirements: a63cb654da25ba31
  detailed-example: 871aea159e33698d
  exclude-from-votes-cast: bd137ca970803a1d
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

El porcentaje puede basarse en **Votos emitidos** o en **votantes elegibles**, usando una de cuatro comparaciones: **Al menos**, **Más de**, **No más que** o **Menos de**.

**votantes elegibles** se refiere a todas las personas que pueden votar en la propuesta. **Votos emitidos** se refiere únicamente a los votos que se han enviado.

Un requisito de **Al menos 75%** de votantes elegibles se cumple cuando el 75 por ciento o más de todos los votantes elegibles elige esa opción. Un requisito de **Más de 50%** de votos emitidos requiere estrictamente más de la mitad de los votos enviados, por lo que un empate exacto de 50–50 no se aprueba.

Un requisito basado en votos emitidos evalúa únicamente los votos enviados, independientemente de la participación total. Añade un [quórum](/en/user_manual/polls/quorum/) cuando tu proceso también requiera un nivel mínimo de participación.

Con la [votación ponderada](/en/user_manual/polls/weighted_voting), ambas bases usan los pesos del voto. **Peso del voto emitido** compara el total ponderado de una opción con todo el peso del voto emitido. **Peso del voto elegible** lo compara con el peso de todos los votantes elegibles, incluidas las personas que no han votado. Por ejemplo, un votante con 70 de 100 de peso del voto elegible puede cumplir un requisito de un 60 por ciento de acuerdo basado en el peso del voto elegible.

<!-- translation-section: exclude-from-votes-cast -->

## Excluir una opción de los votos emitidos

Marca **Contar solo para el quórum** en una opción **Abstenerse** cuando tus reglas cuenten las abstenciones para la participación y el quórum sin diluir el porcentaje de votos emitidos para otras opciones.

Por ejemplo, en una propuesta con **Sí**, **No** y **Abstenerse**, excluir **Abstenerse** de los votos emitidos y establecer **Sí** en **Más de 50% de Votos emitidos** significa que la propuesta se aprueba siempre que más personas voten **Sí** que **No**, sin importar cuántas elijan **Abstenerse**. Quien vote **Abstenerse** sigue contando para la participación y el quórum.

Una opción excluida de los votos emitidos no puede evaluarse a sí misma frente a **Votos emitidos** (ni **Peso del voto emitido**), aunque sí puede evaluarse frente a **votantes elegibles** (o **Peso del voto elegible**).

<!-- translation-section: different-vote-share-requirements -->

## Distintos requisitos de porcentaje de votos

Una propuesta puede tener requisitos para más de una opción. Por ejemplo:

- De acuerdo debe representar al menos el 75 por ciento de los votantes elegibles.
- Abstención debe representar no más que el 30 por ciento de los votos emitidos.
- Bloqueo debe representar no más que el 0 por ciento de los votos emitidos.

Establecer una opción en **No más que 0%** es una práctica habitual. Significa que la propuesta no puede aprobarse si alguien elige esa opción. Úsalo en **Bloquear** para que un solo bloqueo detenga la propuesta. La plantilla integrada **Mayoría** usa **Más de 50% de Votos emitidos** en **Sí**.

Con la votación ponderada, solo un bloqueo con un peso del voto positivo supera un requisito del 0 por ciento. Un bloqueo con peso `0` no añade peso al resultado.

También puedes añadir requisitos a una [plantilla de encuesta](/en/user_manual/polls/poll_templates/) para que las nuevas propuestas creadas a partir de esa plantilla los usen de forma predeterminada.

<!-- translation-section: detailed-example -->

## Ejemplo detallado

All Hands Sailing Club está votando una moción estatutaria para fijar las cuotas anuales de 2026–27 en $165 para la tarifa estándar y $75 para estudiantes y tarifa reducida. Cinco miembros del comité pueden votar.

Los estatutos del club requieren un **quórum del 60 por ciento** (al menos tres de los cinco miembros votando) y **al menos el 75 por ciento de los votos emitidos** de acuerdo. Ryan edita la opción **De acuerdo** de la propuesta, activa su requisito de porcentaje de votos y lo establece en **Al menos el 75% de los Votos emitidos**.

![La opción De acuerdo requiere al menos el 75 por ciento de los votos emitidos y muestra el selector de Votos emitidos y votantes elegibles](./agree-vote-option.png)

Ryan también establece un quórum del 60 por ciento. Ryan y Jo votan De acuerdo. **De acuerdo** alcanza el 100 por ciento de los votos emitidos —superando el requisito de porcentaje de votos del 75 por ciento—, pero la participación es solo del 40 por ciento, por lo que aún no se alcanza el quórum del 60 por ciento.

![Dos de las cinco personas han votado De acuerdo, cumpliendo el requisito de porcentaje de votos del 75 por ciento pero no el quórum del 60 por ciento](./first-vote-breakdown.png)

Después, Hannah y Tessa votan De acuerdo, mientras que Liam vota En desacuerdo. Las cinco personas han votado (100 por ciento de participación, cumpliendo el quórum del 60 por ciento) y cuatro de los cinco votos emitidos están de acuerdo (80 por ciento, superando el requisito de porcentaje de votos del 75 por ciento), por lo que ambos requisitos muestran marcas de verificación verdes.

![Las cinco personas han votado y se han cumplido ambos requisitos](./final-vote-breakdown.png)
