---
sections:
  introduction: 05ae0f035d460a8e
  before-voting-opens: f56fb30c73868f11
  who-can-audit: c52a5739e25323a3
  named-polls: 1c031f4364750ee4
  anonymous-unweighted-polls: d645049b156b2894
  anonymous-weighted-polls: b1c780398a60ccaf
  stv-elections: 346cdb2c4af823b4
  scope-of-audit: 0fbf2477c62a6e0e
  auditing-tools: a19d0b541fb1e397
generated:
  introduction: cee13f0fb07a564d
  before-voting-opens: 5d21e6f4cdd6e189
  who-can-audit: c6aa4b236dacfa46
  named-polls: 681b4a61b757bf61
  anonymous-unweighted-polls: e87a3da62d7416a7
  anonymous-weighted-polls: bef03d53aae17962
  stv-elections: 1f588bb9ff542bef
  scope-of-audit: 102b4298e1f535cc
  auditing-tools: db4c1a871f02549a
title: Auditoria dels resultats d'una enquesta
title_source: e2e498696f185576
title_generated: 135f9884000fb0c5
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-26'
source_revision: d3547696230b4d7f4ecefb4154ac0b1b979c96d6
source_file: docs/help/en/user_manual/polls/auditing_results/index.md
---

<!-- translation-section: introduction -->

# Auditoria dels resultats d'una enquesta

<!-- seo-description: Com verificar els votants amb dret a vot, els pesos del vot bloquejats, els totals de participació i els resultats d'enquestes nominals, anònimes, ponderades i STV a Loomio. -->

Loomio ofereix als membres i administradors eines integrades per comprovar qui tenia dret a vot, confirmar que els totals de vots assignats, emesos i no emesos quadren, i verificar els resultats publicats.

Fins on pot arribar una auditoria depèn de si l'enquesta és nominal o [anònima](/en/user_manual/polls/anonymous_voting), de si el [vot ponderat](/en/user_manual/polls/weighted_voting) està activat i de si l'enquesta són unes [Eleccions (STV)](/en/user_manual/polls/stv).

<!-- translation-section: auditing-tools -->

## Eines d'auditoria

La majoria d'auditories fan servir dos espais de Loomio —la pàgina **Vots** i les exportacions de fulls de càlcul de l'enquesta—, juntament amb dues exportacions opcionals per a la revisió prèvia a la votació i les eleccions STV:

- **La pàgina Vots (`View votes`):** Mostra els totals de vots assignats, emesos i sense votar (inclosos els totals del pes del vot a les enquestes ponderades), llista cada votant amb dret a vot indicant qui l'ha convidat i quan s'hi ha unit, marca qualsevol persona afegida després d'obrir la votació (**Afegit després d'obrir**) i et permet cercar o filtrar per **Votat** i **No votat**.
- **Exportacions de fulls de càlcul (`XLSX` i `CSV`):** Disponibles des de **Veure vots** o el menú de l'enquesta un cop es tanca la votació (o mentre els resultats són visibles a les enquestes nominals). Cada fitxer conté tres seccions o fulls: **Enquesta** (configuració, hores d'obertura i tancament, quòrum, i totals assignats, emesos i no emesos), **Opcions** (els resultats calculats) i **Vots** (enquestes nominals) o **Votants** (enquestes anònimes tancades) perquè puguis comprovar les sumes directament a Excel o Google Sheets.
- **Exportació del cens de votants prèvia a la votació (`XLSX` i `CSV`):** Disponible per als admins de l'enquesta a **Gestiona els votants** abans que es tanqui l'enquesta, perquè una persona escrutadora o un segon administrador pugui revisar els votants amb dret a vot i els pesos del vot configurats abans que comenci la votació. Mai inclou si algú ha votat ni cap resultat.
- **Exportació de paperetes BLT (només Eleccions / STV):** Disponible des de **Veure vots** o el menú de l'enquesta un cop es tanquen unes eleccions STV. Llista les classificacions de candidats agrupades sense la identitat dels votants perquè qualsevol persona pugui fer el recompte de les eleccions en una eina de recompte STV independent.

<!-- translation-section: who-can-audit -->

## Qui pot auditar

Qualsevol persona que pugui veure els resultats d'una enquesta tancada pot obrir **Veure vots** i baixar-ne l'exportació **XLSX** o **CSV** (i l'exportació **BLT** per a eleccions STV).

- **Estat de participació (qui ha votat):** A les enquestes anònimes, només es mostra si cada persona ha votat (`vote_cast`) un cop hi han participat prou persones diferents: com a mínim el quòrum de l'enquesta (mesurat en votants), o si no com a mínim la meitat dels votants amb dret a vot, i mai menys de tres votants.
- **Pesos del vot individuals:** A les enquestes ponderades nominals, tothom qui pot veure els vots veu el pes de cada votant. A les enquestes ponderades anònimes tancades, els admins i els membres tenen el mateix accés als resultats i a les dades d'auditoria: un cop assolit el llindar de participació, cada membre del grup, votant de l'enquesta i admin de l'enquesta veu el pes bloquejat de cada votant perquè qualsevol pugui actuar com a escrutador i verificar les sumes ponderades. Per sota d'aquest llindar, cada votant només veu el seu propi pes. Els visitants que no són ni membres del grup ni votants en una enquesta pública només veuen els noms.
- **Adreces de correu electrònic:** Només es mostren als admins del grup, per distingir persones amb el mateix nom.

<!-- translation-section: before-voting-opens -->

## Abans d'obrir la votació

Per a votacions formals, comitès o assemblees generals anuals, prepara i desa el cens de votants abans que comenci la votació:

1. Crea l'enquesta i tria **Desa com a esborrany (obre més tard)** o programa una hora d'obertura futura al pas 3 (**Obertura i tancament**).
2. Obre **Gestiona els votants** per comprovar els votants amb dret a vot i ajustar qualsevol pes del vot individual.
3. Selecciona **Exporta el cens de votants (XLSX)** o **Exporta el cens de votants (CSV)** per desar una còpia dels votants amb dret a vot i els seus pesos configurats abans que comenci la votació.
4. Demana a una persona escrutadora o a una segona administradora que revisi el cens exportat i confirmi el pes del vot total assignat.
5. Obre la votació quan el cens estigui acordat.

A les enquestes anònimes, l'anonimat, el vot ponderat, les eliminacions de votants i els pesos del vot existents queden bloquejats permanentment un cop s'obre la votació. Els admins encara poden afegir votants mentre la votació està oberta i poden exportar el cens de votants actual en qualsevol moment abans del tancament; el cens de votants previ al tancament mai inclou si algú ha votat ni cap resultat.

<!-- translation-section: named-polls -->

## Auditoria d'enquestes nominals

Les enquestes nominals registren la identitat de cada votant juntament amb les seves opcions, les marques de temps i el pes del vot.

1. Baixa l'exportació **XLSX** (o **CSV**) després que l'enquesta es tanqui.
2. Al full **Vots**, confirma que cada fila correspon a un votant amb dret a vot i comprova el seu `vote_weight` (per a enquestes ponderades).
3. Compta les files amb una marca de temps `cast_at` i confirma que el total coincideix amb `vote_count_cast` al full **Enquesta**. Per a enquestes ponderades, suma `vote_weight` per a les files amb vot emès i sense votar i confirma que coincideixen amb `vote_weight_cast` i `vote_weight_uncast`.
4. Recalcula el total de cada opció directament a partir de les columnes per opció del full **Vots** (multiplicant cada elecció per `vote_weight` en enquestes ponderades) i compara'l amb el full **Opcions**.

<!-- translation-section: anonymous-unweighted-polls -->

## Auditoria d'enquestes anònimes no ponderades

Les enquestes anònimes no ponderades emmagatzemen paperetes desvinculades sense identitats de votants, marques de temps ni ordre d'enviament. Les exportacions inclouen el cens de participació i els totals agregats per opció, sense paperetes individuals.

1. Baixa l'exportació **XLSX** (o **CSV**) després que l'enquesta es tanqui.
2. Al full **Votants**, confirma el cens amb dret a vot i revisa qualsevol votant marcat amb `added_after_open`.
3. Quan s'assoleix el llindar de participació, compta les files `vote_cast = TRUE` i `vote_cast = FALSE` i verifica que coincideixen amb `vote_count_cast`, `vote_count_uncast` i `vote_count_eligible` al full **Enquesta**.
4. Al full **Opcions**, quadra els totals d'opcions amb `vote_count_cast`:
   - **Proposta** i **Opció múltiple d'una sola tria:** La suma dels recomptes de vots de les opcions més **Cap de les anteriors** (si està activada) és igual a `vote_count_cast`.
   - **Opció múltiple de diverses tries:** El recompte de cada opció és com a màxim `vote_count_cast`, i el total de seleccions es troba dins dels límits mínim i màxim d'opcions de l'enquesta multiplicats per `vote_count_cast`.
   - **Vot per punts:** El total de punts entre totes les opcions és com a màxim `points_per_voter × vote_count_cast`.
   - **Enquesta de puntuació:** La puntuació total de cada opció es troba entre `score_min × vote_count_cast` i `score_max × vote_count_cast`.
   - **Vot preferencial:** Quan cada votant ordena el mateix nombre d'opcions `n`, el total de punts entre totes les opcions és igual a `vote_count_cast × n × (n + 1) ÷ 2`.

<!-- translation-section: anonymous-weighted-polls -->

## Auditoria d'enquestes anònimes ponderades

A les enquestes anònimes ponderades, Loomio no emmagatzema mai paperetes ponderades individuals ni recomptes de votants per opció. Emmagatzemar una papereta juntament amb un pes distintiu (com ara `12.375`) o combinar recomptes de votants per opció amb totals ponderats podria revelar com han votat votants concrets. En lloc d'això, cada vot se suma directament als totals ponderats de les opcions triades en el moment d'enviar-lo.

1. Compara el cens de votants previ a l'obertura (si s'ha exportat abans d'obrir la votació) amb el full **Votants** de l'exportació **XLSX** o **CSV** tancada per confirmar que els pesos existents no han canviat i identificar qualsevol votant afegit tard (`added_after_open = TRUE`).
2. Al full **Votants**, verifica tant el recompte de persones com les sumes de pesos:
   - Compta les files `vote_cast = TRUE` i `vote_cast = FALSE` respecte a `vote_count_cast` i `vote_count_uncast` al full **Enquesta**.
   - Suma `vote_weight` on `vote_cast = TRUE` i confirma que és igual a `vote_weight_cast`.
   - Suma `vote_weight` on `vote_cast = FALSE` i confirma que és igual a `vote_weight_uncast`.
   - Confirma que `vote_weight_cast + vote_weight_uncast = vote_weight_eligible`.
3. Al full **Opcions**, quadra la columna ponderada `score` amb `vote_weight_cast`:
   - **Proposta** i **Opció múltiple d'una sola tria:** La suma de les puntuacions ponderades de les opcions més `vote_weight_none_of_the_above` (si està activada) és igual a `vote_weight_cast`.
   - **Opció múltiple de diverses tries:** La puntuació ponderada de cada opció és com a màxim `vote_weight_cast`, i la suma de les puntuacions ponderades de les opcions es troba dins de `[choice_count_min, choice_count_max] × vote_weight_cast`.
   - **Vot per punts:** La suma de les puntuacions ponderades de les opcions és com a màxim `points_per_voter × vote_weight_cast`.
   - **Enquesta de puntuació:** La mitjana ponderada `average` de cada opció es troba entre `score_min` i `score_max`, i la seva puntuació ponderada `score` es troba entre `score_min × vote_weight_cast` i `score_max × vote_weight_cast`.
   - **Vot preferencial:** Quan cada votant ordena el mateix nombre d'opcions `n`, la suma de les puntuacions ponderades de les opcions és igual a `vote_weight_cast × n × (n + 1) ÷ 2`.

Per exemple, si tres votants amb pesos `2`, `1` i `1` voten en una Proposta (i un votant amb pes `2` no vota), el full **Votants** suma `4` de pes emès i `2` de pes no emès (`6` amb dret a vot), i els vots ponderats del full **Opcions** entre D'acord, En desacord i Abstenció sumen `4`.

<!-- translation-section: stv-elections -->

## Auditoria d'enquestes d'Eleccions (STV)

Les enquestes d'[Eleccions (STV)](/en/user_manual/polls/stv) sempre són no ponderades i es poden auditar en dos passos: verifica el cens electoral i després fes un recompte independent de les paperetes.

1. Baixa l'exportació **XLSX** (o **CSV**) i comprova el full **Votants** (o el full **Vots** per a eleccions nominals) per confirmar l'elegibilitat i verificar `vote_count_cast + vote_count_uncast = vote_count_eligible`.
2. Baixa l'exportació **BLT** des de **Veure vots** o des del menú de l'enquesta. El fitxer BLT llista les ordenacions de candidats agrupades per patró idèntic amb recomptes de paperetes, sense identitats de votants, identificadors de papereta ni ordre d'enviament.
3. Confirma que la suma dels recomptes de paperetes del fitxer BLT és igual a `vote_count_cast` al full **Enquesta**.
4. Carrega el fitxer BLT en una eina independent de recompte STV configurada amb les mateixes places, el mateix mètode de recompte (Scottish STV o Meek STV) i la mateixa quota (Droop o Hare) per verificar els candidats elegits i les transferències ronda per ronda.

<!-- translation-section: scope-of-audit -->

## Què demostra i què no demostra una auditoria de Loomio

Una auditoria de Loomio permet als admins i als membres verificar de manera independent:

- qui tenia dret a vot, qui el va convidar i si es va afegir algú després d'obrir;
- els pesos del vot exactes bloquejats per a cada votant;
- que els recomptes de votants i els pesos del vot assignats, emesos i no emesos quadren;
- que els totals de les opcions i els càlculs de quòrum quadren amb la participació emesa; i
- per a eleccions STV, que un recompte independent de les ordenacions BLT exportades produeix els mateixos guanyadors.

A les enquestes anònimes, Loomio ofereix una separació a nivell d'aplicació entre les identitats dels votants i les opcions enviades. No ofereix proves criptogràfiques (com ara rebuts verificables d'extrem a extrem) que protegeixin contra un operador de servidor amb accés directe a la base de dades, les còpies de seguretat o el codi en execució. Les organitzacions amb requisits legals de verificació criptogràfica necessiten un sistema de votació dissenyat específicament per a aquest model.
