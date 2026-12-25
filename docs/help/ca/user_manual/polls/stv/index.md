---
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
  share-an-outcome: fb4f8a3fd4f4322a
  exporting-ballots: e8609ddd8913e9c6
generated:
  introduction: 78e157a9cab21ed1
  when-to-use-stv: a4a4a5e23cb6f8fd
  creating-an-stv-election: d5619e9f11251c4b
  number-of-seats: fdaed98cc97b7f22
  counting-method: c891621ddd3d43d7
  quota-type: 6494175326eabeb8
  how-voting-works: ce67cf753d4d71d0
  how-counting-works: cb37d2b46d5bf173
  understanding-results: 99c8022297615f36
  method-and-quota: 2ae19c8babee40aa
  elected-candidates: bb319a6669e2abe3
  round-by-round-details: 1a465361d5a60119
  share-an-outcome: ae5f79b2d6e436f3
  exporting-ballots: c2835e33fbca8ca6
title: Elecció
title_source: 4e5c805d417e4c1e
title_generated: 1d747a690f6a2d8d
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-26'
source_revision: cbf9a406fad0f7171cbff35e17f0f78e043a2184
source_file: docs/help/en/user_manual/polls/stv/index.md
---

<!-- translation-section: introduction -->

# Elecció

L'enquesta **Elecció** de Loomio fa servir el **vot únic transferible (STV)**, un mètode de votació preferencial per elegir una o més persones entre diverses candidatures. En eleccions amb diverses places, ofereix representació proporcional i garanteix que les persones elegides reflecteixin la diversitat d'opinions dels votants. Amb una sola plaça, funciona com una votació de segona volta instantània.

<!-- translation-section: when-to-use-stv -->

## Quan cal fer servir Elecció

Fes servir una Elecció quan necessitis:

- Elegir un **comitè, una junta o un conjunt de delegats** entre diverses persones proposades
- Garantir la **representació proporcional**, perquè els sectors minoritaris puguin obtenir places proporcionals al suport que tenen
- Triar **una sola persona guanyadora** amb una votació de segona volta instantània, en què els vots de l'opció amb menys suport es transfereixen a les preferències següents dels votants fins que una opció assoleix la majoria

>[!NOTE]
>STV **no** és el mateix que l'[enquesta de vot preferencial](/en/user_manual/polls/rank) de Loomio. El vot preferencial suma els punts de totes les opcions per obtenir un ordre de preferència global. STV fa servir rondes d'eliminació i transferències de vots, i serveix tant per a eleccions amb una sola plaça com amb diverses places.

<!-- translation-section: creating-an-stv-election -->

## Crear una Elecció

Quan iniciïs una enquesta, tria **Elecció** com a tipus d'enquesta i afegeix les candidatures com a opcions de l'enquesta. Pots personalitzar l'elecció definint el **nombre de places**, el **mètode de recompte** i el **tipus de quota**.

En aquest exemple, All Hands Sailing Club elegeix tres membres del comitè per a mandats de dos anys. El formulari explica la funció, enumera cinc candidatures i fa servir STV escocès amb la quota Droop.

![El formulari d'Elecció que mostra tres places, STV escocès, la quota Droop i cinc candidatures](form.png)

<!-- translation-section: number-of-seats -->

### Nombre de places

Quantes persones s'han d'elegir. Ha de ser com a mínim 1 i inferior al nombre de candidatures. Estableix aquest valor en 1 per fer unes eleccions de segona volta instantània amb una sola plaça.

<!-- translation-section: counting-method -->

### Mètode de recompte

Hi ha dos mètodes disponibles per comptar els vots:

STV escocès
  : Recomanat. El mètode Gregory inclusiu ponderat (WIGM), que es fa servir a les eleccions locals escoceses des del 2007. Té regles ben definides i senzilles. És el més adequat per a la majoria d'organitzacions.
  
STV Meek
  : Un mètode més precís que només es pot calcular amb un ordinador. Quan una persona candidata és elegida, Meek continua transferint la part de cada vot que no necessita a les preferències següents del votant, inclosos els vots que rep més endavant durant el recompte. Quan una persona candidata és eliminada, els vots es tornen a comptar com si no s'hagués presentat mai. Es desaprofiten menys vots que amb STV escocès, però el recompte no es pot comprovar a mà.

<!-- translation-section: quota-type -->

### Tipus de quota

La quota és el nombre mínim de vots que necessita una persona candidata per obtenir una plaça. Pot ser una de les següents:

Droop
  : Recomanada. La quota estàndard per a les eleccions STV, que es fa servir a Irlanda, Austràlia i Escòcia. És la quota més petita que no poden assolir més candidatures que places disponibles. Un conjunt de votants que situa les seves candidatures en primer lloc obté, com a mínim, tantes places com quotes reuneix. Es calcula així:
\\[ floor(\frac{votes}{(seats + 1)}) + 1 \\]

Hare
  : Una quota més alta. Els conjunts de votants amb molts vots en fan servir més per cada plaça que obtenen, de manera que els conjunts més petits tenen més probabilitats d'obtenir les últimes places. Es calcula així:
    \\[ \frac{votes}{seats}\\]

En totes dues fórmules, *votes* és el nombre de paperetes que inclouen almenys una candidatura en l'ordre de preferència.

STV Meek calcula la quota sense arrodonir, com a votes ÷ (seats + 1) per a Droop. Recalcula la quota a cada ronda a partir dels vots que encara tenen les candidatures, i una persona candidata l'ha de superar per ser elegida.
  
  >[!TIP]
  > Droop sempre dona un nombre de vots més petit que Hare. Amb 100 vots i quatre places, la quota Droop és 21 i la quota Hare és 25. Amb 100 vots i una plaça, la quota Droop és 51 (una majoria, més del 50%) i la quota Hare és 100, de manera que Droop és l'opció adequada per a eleccions amb una sola plaça.

<!-- translation-section: how-voting-works -->

## Com funciona la votació

En aquest exemple, All Hands Sailing Club elegeix tres membres per al seu comitè de voluntariat. Els votants arrosseguen les candidatures per sobre de la línia i les ordenen per preferència:

![Una papereta STV amb les candidatures arrossegades per sobre de la línia en ordre de preferència](stv-vote-in-progress.png)

- **Posició 1** = candidatura preferida
- **Posició 2** = segona opció
- Continua ordenant tantes candidatures com vulguis

Els votants han d'ordenar almenys una candidatura, però no cal que les ordenin totes. El nombre de candidatures que un votant pot ordenar no està limitat pel nombre de places: fins i tot en unes eleccions amb una sola plaça, els votants poden indicar preferències alternatives fins a incloure totes les candidatures. Les candidatures que no s'incloguin en l'ordre de preferència no rebran cap suport d'aquell votant.

Les enquestes STV no incorporen cap opció d'abstenció. Els membres que es vulguin abstenir poden simplement no votar. Evita afegir «Abstenció» com a opció de candidatura tret que necessitis registrar les abstencions a la papereta, perquè Loomio la compta com qualsevol altra candidatura: les paperetes que la inclouen en l'ordre de preferència compten per calcular la quota i, si prou votants la situen en primer lloc, pot mantenir-se en el recompte més temps que altres opcions o superar-les.

<!-- translation-section: how-counting-works -->

## Com funciona el recompte
El recompte es fa així:

1. Es calcula una **quota** (el mínim de vots necessaris per obtenir una plaça).
2. Es compten les **Primeres preferències** de cada candidatura.
3. Cada persona candidata que assoleix la quota és **elegida**. Els seus vots excedents (per sobre de la quota) es **transfereixen** a les preferències següents dels votants amb un valor fraccionari, començant per l'excedent més gran. Els vots només es transfereixen a candidatures que encara són al recompte.
4. Si no queda cap excedent per transferir, la persona candidata amb **menys vots és eliminada**. Els seus vots es transfereixen a les preferències següents dels votants amb tot el seu valor.
5. Quan el nombre de candidatures que queden és igual al nombre de places que queden, totes són elegides, encara que no hagin assolit la quota.
6. En cas contrari, el recompte es repeteix des del pas 3 fins que s'omplen totes les places.

El valor fraccionari reparteix només els vots que una persona elegida no necessita. Per exemple, si la quota és 26 i una candidatura té 40 vots, el seu excedent és 14. Cadascuna de les seves 40 paperetes passa a la preferència següent amb un valor de 14 ÷ 40 = 0,35 vots.

En STV escocès, el valor de cada vot transferit s'arrodoneix a la baixa a cinc decimals, com a les eleccions municipals escoceses.

Si dues o més candidatures tenen el nombre més baix de vots, s'elimina la que tenia menys vots a la ronda anterior més recent en què hi havia una diferència.

>[!TIP]
>Una papereta només compta mentre inclou en el seu ordre de preferència alguna candidatura que encara és al recompte. Quan no en queda cap, la papereta queda «esgotada» i deixa de comptar.

<!-- translation-section: understanding-results -->

## Entendre els resultats

Quan es tanca l'enquesta, els resultats es mostren en diverses seccions. En aquestes eleccions, Mei-Ling Zhou, Priya Nair i Mateo Silva ocupen les tres places del comitè:

![Resum dels resultats STV que mostra l'STV escocès, la quota Droop i les tres candidatures elegides](stv-results-summary.png)

<!-- translation-section: method-and-quota -->

### Mètode i quota

A la part superior, hi veuràs el mètode de recompte (STV escocès o STV Meek) i el tipus de quota (Droop o Hare), juntament amb la quota: el nombre de vots que necessitava una persona candidata per obtenir una plaça.

<!-- translation-section: elected-candidates -->

### Candidatures elegides

Una taula resum de les persones elegides amb cinc columnes:

| Columna | Significat |
|--------|---------|
| **Candidat/da** | El nom de la persona candidata elegida |
| **Ronda elegida** | La ronda del recompte en què ha assolit la quota i ha obtingut una plaça. La ronda 1 vol dir que ha guanyat només amb les primeres preferències; les rondes posteriors indiquen que ha necessitat vots transferits de candidatures eliminades o amb excedent. |
| **Primeres preferències** | Quants votants han situat aquesta candidatura com a primera opció. Mostra el suport directe de la candidatura abans de qualsevol transferència de vots. |
| **Recompte final** | El total de vots de la candidatura en el moment de ser elegida. A causa de les transferències de vots, sovint és superior al nombre de primeres preferències. |
| **Excedent** | En quina quantitat el recompte final de la candidatura ha superat la quota (recompte final menys quota). Un excedent més gran indica més suport per sobre del necessari per guanyar. En STV escocès, aquest excedent es redistribueix a les preferències següents dels votants. |

De vegades, les rondes anteriors no permeten desfer un empat. Si l'empat no canvia qui és elegit, el recompte continua. Si ho canvia, el recompte s'atura en aquella ronda. Les candidatures que guanyen sigui quina sigui la manera de resoldre l'empat es mostren com a elegides. Les candidatures que podrien guanyar o perdre segons com es resolgui l'empat es mostren en una taula separada. Loomio les mostra com a empatades en lloc de triar-ne una a l'atzar.

<!-- translation-section: round-by-round-details -->

### Detalls ronda a ronda

Desplega **Detalls ronda a ronda** per veure les transferències de vots i les eliminacions. Cada fila correspon a una candidatura i cada columna a una ronda del recompte. Cada nombre indica els vots que tenia la candidatura a l'inici d'aquella ronda:

![Taula desplegada de detalls ronda a ronda de les eleccions STV que mostra les transferències d'excedent i les rondes d'eliminació](stv-results.png)

El ressaltat verd indica quan una persona candidata ha estat elegida, el vermell indica quan ha estat eliminada i el taronja indica quan ha empatat.

<!-- translation-section: share-an-outcome -->

## Comparteix una conclusió

Quan es tanquin les eleccions, comparteix una conclusió. Indica els noms de les persones elegides i quan comencen a exercir el càrrec. Consulta [Comparteix una conclusió](/en/user_manual/polls/intro_to_decisions#5-share-an-outcome) per saber com funcionen les conclusions.

<!-- translation-section: exporting-ballots -->

## Exportació de paperetes

Un cop tancades les eleccions, les persones que poden veure els resultats poden exportar les paperetes en format BLT per fer un recompte o una auditoria independent. L’exportació conté les ordenacions de candidats per preferència i agrupa les ordenacions idèntiques en una sola fila amb el nombre de paperetes. En les eleccions anònimes, no conté les identitats dels votants, els identificadors de les paperetes, les hores d’enviament ni l’ordre d’enviament. Consulta [Auditoria dels resultats d’una enquesta](/en/user_manual/polls/auditing_results#auditing-election-stv-polls) per saber com combinar la llista de votants i l’exportació BLT en una auditoria.
