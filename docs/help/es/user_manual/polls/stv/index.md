---
title: Elección
source_revision: 1de7c0a3b40114e2b45d8096cc3ef0799fd05ab7
source_file: docs/help/en/user_manual/polls/stv/index.md
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-26'
sections:
  introduction: 85c5630174750c70
  when-to-use-stv: afa3242074d43135
  creating-an-stv-election: 49e6b5f98e0be653
  number-of-seats: 2a5074b9749c32ea
  counting-method: b7ff2dce779d15c1
  quota-type: cc4e99132e1ac8ab
  how-voting-works: fe80f797ed3a81cb
  how-counting-works: 794084f981b2cf3f
  understanding-results: 1bc25e0f669fdaf0
  method-and-quota: 90113296c3d59816
  elected-candidates: 7ac0bae756fa5608
  round-by-round-details: e56f85e9e615c724
  exporting-ballots: e8609ddd8913e9c6
  share-an-outcome: fb4f8a3fd4f4322a
generated:
  introduction: a0f262c4804c3668
  when-to-use-stv: 4add93168cfecd15
  creating-an-stv-election: d2f4117b95b92607
  number-of-seats: f1084b871a99a2e5
  counting-method: 30fc98e027c8b30b
  quota-type: 79abb65480b98c09
  how-voting-works: 7a376f0704f8499b
  how-counting-works: b3743a48a8770150
  understanding-results: 90b0e224845f3435
  method-and-quota: f4958531186ad98f
  elected-candidates: a60183a7463555c1
  round-by-round-details: 025fd8ba405b49fc
  exporting-ballots: 7eaaeb3562deb069
  share-an-outcome: a85c0bdde89857af
title_source: 4e5c805d417e4c1e
title_generated: 285512032f135220
---

<!-- translation-section: introduction -->

# Elección

La encuesta **Elección** de Loomio utiliza el **voto único transferible (STV)**, un método de votación preferencial para elegir a uno o más ganadores entre un conjunto de candidatos. En elecciones con varios ganadores, ofrece representación proporcional y garantiza que los candidatos elegidos reflejen la diversidad de opiniones de los votantes. Con un solo ganador, funciona como una votación de segunda vuelta instantánea.

<!-- translation-section: when-to-use-stv -->

## Cuándo usar Elección

Usa una Elección cuando necesites:

- Elegir un **comité, una junta o un conjunto de delegados** entre las personas propuestas
- Garantizar la **representación proporcional**, para que los sectores minoritarios puedan obtener puestos en proporción al apoyo que reciben
- Elegir a un **único ganador** mediante una votación de segunda vuelta instantánea, en la que los votos de la opción con menos votos se transfieren a las siguientes preferencias de los votantes hasta que una opción alcanza la mayoría

>[!NOTE]
>STV **no** es lo mismo que la [encuesta de votación preferencial](/en/user_manual/polls/rank) de Loomio. La votación preferencial suma los puntos de todas las preferencias para obtener un orden de preferencia general. STV utiliza rondas de eliminación y transferencias de votos, y sirve tanto para elecciones con un único ganador como con varios ganadores.

<!-- translation-section: creating-an-stv-election -->

## Crear una Elección

Al iniciar una encuesta, selecciona **Elección** como tipo de encuesta y añade los candidatos como opciones. Puedes personalizar la elección configurando el **número de puestos**, el **método de recuento** y el **tipo de cuota**.

En este ejemplo, All Hands Sailing Club elige a tres miembros del comité para mandatos de dos años. El formulario explica la función, enumera cinco candidatos y utiliza STV escocés con la cuota Droop.

![El formulario de Elección que muestra tres puestos, STV escocés, cuota Droop y cinco candidatos](form.png)

<!-- translation-section: number-of-seats -->

### Número de puestos

Cuántos ganadores se deben elegir. Debe ser al menos 1 y menor que el número de candidatos. Establece este valor en 1 para una elección de segunda vuelta instantánea con un único ganador.

<!-- translation-section: counting-method -->

### Método de recuento

Hay dos métodos disponibles para contar los votos:

STV escocés
  : Recomendado. El método Gregory inclusivo ponderado (WIGM), utilizado en las elecciones locales escocesas desde 2007. Tiene reglas claras y bien definidas. Es el más adecuado para la mayoría de las organizaciones.
  
STV Meek
  : Un método más preciso cuyo recuento solo puede realizar un ordenador. Cuando un candidato resulta elegido, Meek sigue transfiriendo la parte de cada voto que no necesita a las preferencias posteriores del votante, incluidos los votos que recibe más adelante en el recuento. Cuando un candidato queda eliminado, los votos se vuelven a contar como si ese candidato nunca se hubiera presentado. Se desperdician menos votos que con STV escocés, pero el recuento no se puede comprobar a mano.

<!-- translation-section: quota-type -->

### Tipo de cuota

La cuota es el número mínimo de votos que necesita un candidato para obtener un puesto. Puede ser una de las siguientes:

Droop
  : Recomendada. La cuota estándar para las elecciones STV, utilizada en Irlanda, Australia y Escocia. Es la cuota más pequeña que impide que la alcancen más candidatos que puestos disponibles. Un grupo de votantes que sitúa a sus propios candidatos en primer lugar obtiene al menos tantos puestos como cuotas suman sus votos. Se calcula así:
\\[ floor(\frac{votes}{(seats + 1)}) + 1 \\]

Hare
  : Una cuota mayor. Los grupos con muchos votos utilizan más votos por cada puesto que obtienen, por lo que los grupos más pequeños tienen más probabilidades de obtener los últimos puestos. Se calcula así:
    \\[ \frac{votes}{seats}\\]

En ambas fórmulas, *votes* es el número de papeletas que incluyen al menos un candidato en el orden de preferencias.

STV Meek calcula la cuota sin redondear, como votes ÷ (seats + 1) para Droop. Recalcula la cuota en cada ronda a partir de los votos que aún tienen los candidatos, y un candidato debe superarla para resultar elegido.
  
  >[!TIP]
  > La cuota Droop siempre da un número de votos menor que la cuota Hare. Con 100 votos y cuatro puestos, la cuota Droop es 21 y la cuota Hare es 25. Con 100 votos y un puesto, la cuota Droop es 51 (una mayoría, más del 50 %) y la cuota Hare es 100, por lo que Droop es la opción adecuada para las elecciones con un único ganador.

<!-- translation-section: how-voting-works -->

## Cómo funciona la votación

En este ejemplo, All Hands Sailing Club elige a tres miembros para su comité de voluntarios. Los votantes arrastran a los candidatos por encima de la línea y los ordenan por preferencia:

![Una papeleta STV con los candidatos arrastrados por encima de la línea en orden de preferencia](stv-vote-in-progress.png)

- **Preferencia 1** = candidato preferido
- **Preferencia 2** = segunda opción
- Continúa ordenando tantos candidatos como quieras

Los votantes deben ordenar al menos un candidato, pero no necesitan ordenarlos todos. El número de candidatos que un votante puede ordenar no está limitado por el número de puestos: incluso en una elección con un único ganador, los votantes pueden incluir preferencias alternativas hasta ordenar a todos los candidatos. Los candidatos que no incluyan en su orden de preferencias no recibirán ningún apoyo de ese votante.

Las encuestas STV no incluyen una opción de abstención. Los miembros que deseen abstenerse pueden simplemente no votar. Evita añadir «Abstención» como opción de candidato a menos que necesites registrar las abstenciones en la papeleta, porque Loomio la cuenta como cualquier otro candidato: las papeletas que la incluyen en el orden de preferencias cuentan para calcular la cuota y, si suficientes votantes la sitúan en primer lugar, puede permanecer en el recuento más tiempo que otras opciones o ganarles.

<!-- translation-section: how-counting-works -->

## Cómo funciona el recuento
El recuento se realiza así:

1. Se calcula una **cuota** (el mínimo de votos necesarios para obtener un puesto).
2. Se cuentan las **Primeras preferencias** de cada candidato.
3. Cada candidato que alcanza la cuota resulta **elegido**. Sus votos excedentes (por encima de la cuota) se **transfieren** a las siguientes preferencias de los votantes con un valor fraccionario, empezando por el mayor excedente. Los votos solo se transfieren a candidatos que siguen en el recuento.
4. Si no queda ningún excedente por transferir, **se elimina al candidato con menos votos**. Sus votos se transfieren a las siguientes preferencias de los votantes con su valor completo.
5. Cuando el número de candidatos restantes es igual al número de puestos restantes, todos resultan elegidos, aunque no hayan alcanzado la cuota.
6. En caso contrario, el recuento se repite desde el paso 3 hasta cubrir todos los puestos.

El valor fraccionario reparte solo los votos que un ganador no necesita. Por ejemplo, si la cuota es 26 y un candidato tiene 40 votos, su excedente es 14. Cada una de sus 40 papeletas pasa a la siguiente preferencia con un valor de 14 ÷ 40 = 0.35 de un voto.

En STV escocés, el valor de cada voto transferido se redondea hacia abajo a cinco decimales, como en las elecciones municipales escocesas.

Si dos o más candidatos empatan con el menor número de votos, se elimina al que tenía menos votos en la ronda anterior más reciente en la que sus recuentos diferían.

>[!TIP]
>Una papeleta solo cuenta mientras incluya en su orden de preferencias a un candidato que siga en el recuento. Cuando no queda ninguno, la papeleta se considera «agotada» y deja de contar.

<!-- translation-section: understanding-results -->

## Entender los resultados

Cuando se cierra la encuesta, los resultados se muestran en varias secciones. En esta elección, Mei-Ling Zhou, Priya Nair y Mateo Silva ocupan los tres puestos del comité:

![Resumen de resultados STV que muestra STV escocés, la cuota Droop y los tres candidatos elegidos](stv-results-summary.png)

<!-- translation-section: method-and-quota -->

### Método y cuota

En la parte superior verás el método de recuento (STV escocés o STV Meek) y el tipo de cuota (Droop o Hare), junto con la cuota: el número de votos que necesitaba un candidato para obtener un puesto.

<!-- translation-section: elected-candidates -->

### Candidatos elegidos

Una tabla de resumen de los ganadores con cinco columnas:

| Columna | Significado |
|--------|---------|
| **Candidato** | El nombre del candidato elegido |
| **Ronda elegida** | La ronda del recuento en la que alcanzó la cuota y obtuvo un puesto. La ronda 1 significa que ganó solo con las primeras preferencias; las rondas posteriores significan que necesitó votos transferidos de candidatos eliminados o con excedentes. |
| **Primeras preferencias** | Cuántos votantes situaron a este candidato como su primera opción. Muestra el apoyo directo de un candidato antes de cualquier transferencia de votos. |
| **Recuento final** | El recuento de votos del candidato en el momento en que resultó elegido. Debido a las transferencias de votos, suele ser mayor que sus primeras preferencias. |
| **Superávit** | Cuánto superó la cuota el recuento final del candidato (recuento final menos cuota). Un superávit mayor indica más apoyo por encima del necesario para ganar. En STV escocés, este superávit se redistribuye a las siguientes preferencias de los votantes. |

A veces las rondas anteriores no permiten resolver un empate. Si el empate no cambia quién resulta elegido, el recuento continúa. Si lo cambia, el recuento se detiene en esa ronda. Los candidatos que ganan independientemente de cómo se resuelva el empate aparecen como elegidos. Los candidatos que podrían ganar o perder según cómo se resuelva el empate aparecen en una tabla aparte. Loomio los muestra como empatados en lugar de elegir a uno al azar.

<!-- translation-section: round-by-round-details -->

### Detalles ronda por ronda

Despliega **Detalles ronda por ronda** para ver las transferencias de votos y las eliminaciones. Cada fila corresponde a un candidato y cada columna a una ronda del recuento. Cada número indica los votos que tenía el candidato al inicio de esa ronda:

![Tabla desplegada de detalles ronda por ronda de STV que muestra las transferencias de superávit y las rondas de eliminación](stv-results.png)

El resaltado verde indica cuándo resultó elegido un candidato, el rojo cuándo quedó eliminado y el naranja cuándo empató.

<!-- translation-section: share-an-outcome -->

## Comparte una conclusión

Cuando se cierre la elección, comparte una conclusión. Nombra a las personas elegidas e indica cuándo empieza su función. Consulta [Comparte una conclusión](/en/user_manual/polls/intro_to_decisions#5-share-an-outcome) para saber cómo funcionan las conclusiones.

<!-- translation-section: exporting-ballots -->

## Exportar papeletas

Cuando se cierre la elección, las personas que pueden ver los resultados podrán exportar las papeletas en formato BLT para realizar un recuento independiente o una auditoría. La exportación contiene las clasificaciones de los candidatos por orden de preferencia y agrupa las clasificaciones idénticas en una sola fila con el número de papeletas. En las elecciones anónimas, no contiene identidades de votantes, identificadores de papeletas, horas de envío ni orden de envío. Consulta [Auditar los resultados de una encuesta](/en/user_manual/polls/auditing_results#auditing-election-stv-polls) para ver cómo combinar el registro de votantes y la exportación BLT en una auditoría.
