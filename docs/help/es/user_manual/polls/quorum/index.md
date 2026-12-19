---
title: Cuórum
source_revision: d93e440de695331315771f8508cf917397c142e9
source_file: docs/help/en/user_manual/polls/quorum/index.md
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-19'
sections:
  introduction: 636ef6d4a8c3243e
  example-scenario: 4d7f0deadb9e92ec
generated:
  introduction: 976e264f52e87a3c
  example-scenario: 0fe55453e37326b3
title_source: 18ed8b6c5ab90343
title_generated: 654fa046f1980103
---

<!-- translation-section: introduction -->

# Quórum

El quórum es el porcentaje mínimo de votantes con derecho a votar que deben participar para que una encuesta se apruebe. Úsalo cuando tu proceso de decisión requiera un nivel mínimo de participación.

Con la [votación ponderada](/en/user_manual/polls/weighted_voting), el quórum utiliza los pesos de los votos. Por ejemplo, Mateo tiene un peso del voto de `2`, Ryan de `1` y Jo de `1`. Si solo vota Mateo, ha participado la mitad del peso total de los votos con derecho a participar. Si Ryan también vota, la participación alcanza el 75 por ciento y cumple el quórum del 60 por ciento.

Al crear una encuesta, abre **Más configuraciones**, elige **Al menos** o **Más de** en **Quórum** e introduce el porcentaje requerido. Usa **Al menos** cuando alcanzar el porcentaje exacto cumpla el quórum (por ejemplo, 60 por ciento o más), o **Más de** cuando la participación deba estar estrictamente por encima del porcentaje (por ejemplo, más del 50 por ciento para una mayoría estricta). Deja el porcentaje en blanco cuando no se requiera quórum.

![La configuración de Quórum con un quórum de participación del 60 por ciento](./quorum-section.png)

También puedes establecer un quórum en una [plantilla de encuesta](/en/user_manual/polls/poll_templates/) para que las encuestas creadas a partir de esa plantilla lo usen de forma predeterminada.

Si una encuesta se cierra sin alcanzar el quórum, Loomio muestra que no se ha cumplido el quórum. La encuesta no se amplía ni se cancela automáticamente; un admin del hilo puede reabrir la encuesta (si está permitido) o compartir una conclusión que explique qué ocurre a continuación.

<!-- translation-section: example-scenario -->

## Ejemplo de situación

All Hands Sailing Club está votando sobre $2,800 de la reserva de regatas del club para los campeonatos costeros regionales.

Mateo selecciona **Iniciar una votación**, elige una plantilla de propuesta, completa el título, los detalles, las opciones y la duración, introduce **60** con **Al menos** en **Quórum** dentro de **Más configuraciones**, inicia la propuesta e invita a los cinco miembros del comité responsables de la financiación de las regatas en **Gestionar a los votantes**.

Mateo y Ryan votan De acuerdo. El gráfico se actualiza, pero la participación de dos de los cinco votantes con derecho a votar representa solo un 40 por ciento, por lo que aún no se alcanza el quórum.

![Dos de los cinco votos emitidos y el quórum aún sin alcanzar](pie-chart-40.png)

A continuación, Jo vota De acuerdo. Han participado tres de los cinco votantes con derecho a votar, lo que alcanza el quórum del 60 por ciento. El requisito ahora muestra una marca de verificación verde. Mateo puede cerrar la encuesta antes de tiempo o esperar a los votantes restantes.

![Tres de los cinco votos emitidos y el quórum del 60 por ciento alcanzado](pie-chart-60.png)
