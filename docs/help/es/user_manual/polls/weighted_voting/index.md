---
sections:
  introduction: 566ce8dda668a638
  set-members-vote-weights: 8bd2b5e12c62cc9a
  use-weighted-voting-in-a-poll: 3ef6a6c6f756931c
  results: f42cf4ba1a8fe022
generated:
  introduction: 690e7cad0a0a7613
  set-members-vote-weights: f12767a63b87715f
  use-weighted-voting-in-a-poll: 06c7ce9e921cec39
  results: 943c010cba409bdc
title: Votación ponderada
title_source: 0b971991dfcacbab
title_generated: 9c00eabb8b2b3ef6
source_revision: 5afc0e1e6af2d772c11f3fd94efc0a183d7c61af
source_file: docs/help/en/user_manual/polls/weighted_voting/index.md
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-30'
---

<!-- translation-section: introduction -->

# Votación ponderada

La votación ponderada permite que algunos votos cuenten más que otros al asignar a cada votante un peso del voto. Por ejemplo:

- Una comunidad de viviendas da un voto a cada propiedad. Un miembro que representa a tres propiedades tiene un peso del voto de `3`.
- Una cooperativa de trabajo concede el derecho a votar tras un período determinado como miembro. Los miembros más recientes reciben un peso del voto de `0`, por lo que pueden participar en la discusión y probar la votación sin afectar al resultado.
- Una empresa da votos a sus accionistas según su participación en el capital. Alguien que posee el 12,5 % de las acciones tiene un peso del voto de `12.5`.

<!-- translation-section: set-members-vote-weights -->

## Establecer los pesos del voto de los miembros

Un admin del grupo puede abrir la pestaña **Integrantes** del grupo, seleccionar **Acciones** y elegir **Editar ponderaciones de voto**. Introduce los pesos del voto (`0` o más, con hasta tres decimales) junto a cada miembro y selecciona **Guardar ponderaciones de voto**. Puedes buscar por nombre o correo electrónico para encontrar a alguien, o seleccionar **Establecer todos los pesos de voto** para establecer el peso del voto predeterminado para todas las personas del grupo.

![Pesos del voto de los miembros del grupo](member-weights.png)

El peso del voto de un miembro se copia en cada encuesta cuando se le añade. Cambiarlo después no afecta a las encuestas existentes.

<!-- translation-section: use-weighted-voting-in-a-poll -->

## Usar votación ponderada en una encuesta

En el formulario de la encuesta, selecciona **Usar votación ponderada**. En las encuestas no anónimas, puedes activar o desactivar la votación ponderada después de que se abra la votación (en las encuestas anónimas, se bloquea cuando se abre la votación). Al desactivarla, todos los pesos del voto de la encuesta pasan a ser `1` y se pierden los pesos del voto personalizados de esa encuesta.

Si tu grupo usa votación ponderada para un proceso habitual, activa **Usar votación ponderada** en una [plantilla de encuesta](/en/user_manual/polls/poll_templates). Las encuestas iniciadas a partir de esa plantilla usarán votación ponderada de forma predeterminada.

![El ajuste Usar votación ponderada en una encuesta](poll-setting.png)

La votación ponderada funciona con estos tipos de encuesta: [Propuesta](/en/user_manual/polls/proposals), [Opción múltiple](/en/user_manual/polls/choose), [Votación por puntos](/en/user_manual/polls/allocate), [Encuesta de valoración](/en/user_manual/polls/score) y [Votación preferencial](/en/user_manual/polls/rank).

Puedes combinar la votación ponderada con la [votación anónima](/en/user_manual/polls/anonymous_voting) en esos mismos tipos de encuesta. Cuando ambos ajustes están activados, configura la encuesta así:

1. En el paso 1 (**Detalles**), activa tanto **Los votos son anónimos** como **Usar votación ponderada**.
2. En el paso 2 (**Votantes**), elige quién votará.
3. En el paso 3 (**Apertura y cierre**), selecciona **Guardar como borrador (abrir después)** si necesitas ajustar pesos del voto individuales más allá de los valores predeterminados de tu grupo.
4. Abre **Gestionar a los votantes** en el borrador de la encuesta para ajustar pesos individuales, eliminar votantes o exportar la lista de votantes para revisarla antes de que comience la votación, y luego selecciona **Abrir votación**.

Una vez que se abre la votación, los pesos del voto se bloquean de forma permanente y cada voto se suma directamente a los totales ponderados en lugar de guardarse como un voto individual. Los resultados muestran solo los totales ponderados, sin el número de votantes por opción.

Puedes seguir añadiendo votantes en **Gestionar a los votantes** mientras una encuesta anónima ponderada está abierta. Cada votante añadido después de abrirla recibe su peso del voto actual en el grupo (o `1` si no es miembro del grupo), y ese peso no se puede cambiar en la encuesta después. Si alguien se une al grupo después de que se abra la votación y necesita un peso personalizado, establece su peso en la página **Integrantes** del grupo antes de añadirlo a la encuesta y deja sin marcar **Dar votos también a quienes se unan a este grupo después** para que no se le añada automáticamente con un peso de `1`.

Selecciona **Gestionar a los votantes** y luego selecciona el peso del voto junto al nombre de alguien para cambiar el peso de un votante, o selecciona **Establecer todos los pesos de voto** para cambiar el de todos. Puedes copiar del grupo el peso del voto de cada miembro o dar a todos el mismo valor. Los votantes que no son miembros del grupo reciben un peso del voto de `1`. En las encuestas anónimas ponderadas, los pesos del voto solo se pueden cambiar antes de que se abra la votación.

![Votantes en una encuesta con pesos del voto individuales](poll-voter-weights.png)

<!-- translation-section: results -->

## Resultados

En las encuestas no anónimas, los resultados muestran los totales sin ponderar y los totales ponderados uno al lado del otro:

- Las encuestas de tipo Propuesta y Opción múltiple muestran **Votos** y **Votos ponderados**.
- Las encuestas de tipo Votación por puntos, Encuesta de valoración y Votación preferencial muestran **Puntos** y **Puntos ponderados**.

En las encuestas ponderadas anónimas, los resultados muestran solo los totales ponderados y los porcentajes, de modo que el número de votantes por opción no pueda combinarse con los totales ponderados para identificar a votantes individuales. Las encuestas de tipo Votación por puntos y Votación preferencial también omiten los promedios por opción; las encuestas de valoración conservan los promedios ponderados.

El gráfico muestra el resultado ponderado. Selecciona el encabezado de una columna para mostrar esa columna en el gráfico. En las encuestas no anónimas, cualquier persona que pueda ver los votos puede ver el peso del voto de cada votante. En las encuestas ponderadas anónimas cerradas, una vez que hayan participado suficientes votantes distintos, cada miembro del grupo, votante de la encuesta y admin de la encuesta puede ver el peso del voto bloqueado de cada votante para que cualquiera pueda auditar los totales; por debajo de ese umbral, cada votante solo ve su propio peso. Consulta [Auditar los resultados de una encuesta](/en/user_manual/polls/auditing_results) para ver cómo verificar los pesos del voto asignados, emitidos y no emitidos.

En las encuestas de tipo Propuesta y Opción múltiple, **No votó** muestra el número de votantes que aún no han votado en **Votos** y el peso del voto restante en **Votos ponderados**. Estas columnas y **% del peso del voto elegible** incluyen en el gráfico a quienes no han votado. **% del peso del voto emitido** deja **No votó** en blanco y lo excluye del gráfico.

Los pesos del voto también se aplican al [quórum](/en/user_manual/polls/quorum) y a los [requisitos de porcentaje de votos](/en/user_manual/polls/vote_share_requirements).

En el ejemplo siguiente, Mateo vota **De acuerdo** con un peso de `2`. Tres personas votan **En desacuerdo**, con pesos de `1`, `0` y `0`. Dos personas, con pesos de `2` y `1`, no han votado.

De acuerdo tiene uno de los cuatro votos emitidos, pero dos tercios del peso del voto emitido. Ha participado la mitad del peso del voto con derecho a votar, por lo que no se ha alcanzado el quórum del 60 por ciento.

![El resultado de una propuesta con votos y votos ponderados](weighted-proposal-result.png)
