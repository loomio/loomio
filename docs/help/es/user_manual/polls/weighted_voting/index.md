---
sections:
  introduction: 566ce8dda668a638
  set-members-vote-weights: 2a3d29ebb9840017
  use-weighted-voting-in-a-poll: 72010f67038b04c9
  results: cbb438f53925b3c1
generated:
  introduction: 690e7cad0a0a7613
  set-members-vote-weights: 9d1a5999e6499888
  use-weighted-voting-in-a-poll: dcb444b872d325a5
  results: 74adcfd0156c799d
title: Votación ponderada
title_source: 0b971991dfcacbab
title_generated: 9c00eabb8b2b3ef6
source_revision: 8100bfb740fe27d0aa2d4bfad5105eb8cf6c0cbe
source_file: docs/help/en/user_manual/polls/weighted_voting/index.md
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-19'
---

<!-- translation-section: introduction -->

# Votación ponderada

La votación ponderada permite que algunos votos cuenten más que otros al asignar a cada votante un peso del voto. Por ejemplo:

- Una comunidad de viviendas da un voto a cada propiedad. Un miembro que representa a tres propiedades tiene un peso del voto de `3`.
- Una cooperativa de trabajo concede el derecho a votar tras un período determinado como miembro. Los miembros más recientes reciben un peso del voto de `0`, por lo que pueden participar en la discusión y probar la votación sin afectar al resultado.
- Una empresa da votos a sus accionistas según su participación en el capital. Alguien que posee el 12,5 % de las acciones tiene un peso del voto de `12.5`.

<!-- translation-section: set-members-vote-weights -->

## Establecer los pesos del voto de los miembros

Un admin del grupo puede abrir la página **Integrantes** del grupo y seleccionar **Editar ponderaciones de voto**. Introduce los pesos del voto (`0` o más, con hasta tres decimales) y selecciona **Guardar ponderaciones de voto**. Puedes buscar por nombre o correo electrónico para encontrar a alguien, o seleccionar **Establecer todos los pesos de voto** para dar a todos los miembros el mismo peso del voto.

![Pesos del voto de los miembros del grupo](member-weights.png)

El peso del voto de un miembro se copia en cada encuesta cuando se le añade. Cambiarlo después no afecta a las encuestas existentes.

<!-- translation-section: use-weighted-voting-in-a-poll -->

## Usar votación ponderada en una encuesta

Abre **Más configuraciones** en el formulario de la encuesta y selecciona **Usar votación ponderada**. Puedes activar o desactivar la votación ponderada después de que se abra la votación. Al desactivarla, todos los pesos del voto de la encuesta pasan a ser `1` y se pierden los pesos del voto personalizados de esa encuesta.

Si tu grupo usa votación ponderada para un proceso habitual, activa **Usar votación ponderada** en una [plantilla de encuesta](/en/user_manual/polls/poll_templates). Las encuestas iniciadas a partir de esa plantilla usarán votación ponderada de forma predeterminada.

![El ajuste Usar votación ponderada en una encuesta](poll-setting.png)

La votación ponderada funciona con estos tipos de encuesta: [Propuesta](/en/user_manual/polls/proposals), [Elegir](/en/user_manual/polls/choose), [Puntuar](/en/user_manual/polls/score), [Repartir](/en/user_manual/polls/allocate) y [Ordenar](/en/user_manual/polls/rank).

Puedes combinar la votación ponderada con la [votación anónima](/en/user_manual/polls/anonymous_voting) en esos mismos tipos de encuesta. Cuando ambos ajustes están activados, Loomio bloquea los pesos del voto una vez que se abre la votación y suma cada voto directamente a los totales ponderados en lugar de guardar votos individuales. Los resultados muestran solo los totales ponderados, sin el número de votantes por opción.

En las encuestas no anónimas, selecciona **Gestionar a los votantes** y luego selecciona el peso del voto junto al nombre de alguien para cambiar el peso de un votante, o selecciona **Establecer todos los pesos de voto** para cambiar el de todos. Puedes copiar del grupo el peso del voto de cada miembro o dar a todos el mismo valor. Los votantes que no son miembros del grupo reciben un peso del voto de `1`.

![Votantes en una encuesta con pesos del voto individuales](poll-voter-weights.png)

<!-- translation-section: results -->

## Resultados

En las encuestas no anónimas, los resultados muestran los totales sin ponderar y los totales ponderados uno al lado del otro:

- Las encuestas de tipo Propuesta y Elegir muestran **Votos** y **Votos ponderados**.
- Las encuestas de tipo Puntuar, Repartir y Ordenar muestran **Puntos** y **Puntos ponderados**.

En las encuestas ponderadas anónimas, los resultados muestran solo los totales ponderados y los porcentajes, de modo que el número de votantes por opción no pueda combinarse con los totales ponderados para identificar a votantes individuales.

El gráfico muestra el resultado ponderado. Selecciona el encabezado de una columna para mostrar esa columna en el gráfico. Cualquier persona que pueda ver los votos puede ver el peso del voto de cada votante.

En las encuestas de tipo Propuesta y Elegir, **No votó** muestra el número de votantes que aún no han votado en **Votos** y el peso del voto restante en **Votos ponderados**. Estas columnas y **% del peso del voto elegible** incluyen en el gráfico a quienes no han votado. **% del peso del voto emitido** deja **No votó** en blanco y lo excluye del gráfico.

Los pesos del voto también se aplican al [quórum](/en/user_manual/polls/quorum) y a los [requisitos de porcentaje de votos](/en/user_manual/polls/vote_share_requirements).

En el ejemplo siguiente, Mateo vota **De acuerdo** con un peso de `2`. Tres personas votan **En desacuerdo**, con pesos de `1`, `0` y `0`. Dos personas, con pesos de `2` y `1`, no han votado.

De acuerdo tiene uno de los cuatro votos emitidos, pero dos tercios del peso del voto emitido. Ha participado la mitad del peso del voto con derecho a votar, por lo que no se ha alcanzado el quórum del 60 por ciento.

![El resultado de una propuesta con votos y votos ponderados](weighted-proposal-result.png)
