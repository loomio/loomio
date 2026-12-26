---
sections:
  introduction: 6d86b14bb22d38f7
  before-voting-opens: 6e862fda91c88605
  who-can-audit: c52a5739e25323a3
  scope-of-audit: 0fbf2477c62a6e0e
  auditing-tools: 73716a88edc8134b
  checking-eligibility-and-weights: 0f97ce697e4741e4
  reconciling-totals: 4e22e8592cffd52f
  checking-the-vote-count: bca3333a05230f5c
generated:
  introduction: 1e6e7bfb9dad11f0
  before-voting-opens: 7efb0b75ea8c737d
  who-can-audit: c6aa4b236dacfa46
  scope-of-audit: 102b4298e1f535cc
  auditing-tools: 84ced47fc360ecb4
  checking-eligibility-and-weights: f627d3f40b903c72
  reconciling-totals: 8e3f4e480e4ab838
  checking-the-vote-count: 2f9f944c7689793f
title: Auditoria dels resultats d'una enquesta
title_source: e2e498696f185576
title_generated: 135f9884000fb0c5
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-26'
source_revision: 91894722aa3afead977454fbe8ace22bc9db91c8
source_file: docs/help/en/user_manual/polls/auditing_results/index.md
---

<!-- translation-section: introduction -->

# Auditoria dels resultats d'una enquesta

<!-- seo-description: Com verificar els votants amb dret a vot, els pesos del vot bloquejats, els totals de participació i els resultats d'enquestes nominals, anònimes, ponderades i STV a Loomio. -->

Una auditoria ajuda un grup, una junta o una persona escrutadora a verificar que una votació s'ha dut a terme de manera justa i que el resultat publicat quadra. A Loomio, una auditoria respon quatre preguntes pràctiques:

- **Dret a vot:** Hi havia les persones adequades al cens de votants, i s'hi va afegir algú després d'obrir la votació?
- **Pesos:** Cada votant tenia el pes del vot correcte, i els pesos van quedar bloquejats un cop va començar la votació?
- **Conciliació:** Els totals assignats, emesos i no emesos (tant de votants com del pes del vot) quadren?
- **Comprovació del recompte:** Què pots verificar tu mateix en un full de càlcul o en un comptador STV, i què oculta Loomio per protegir l'anonimat dels votants?

Fins on pot arribar una auditoria depèn de si l'enquesta és nominal o [anònima](/en/user_manual/polls/anonymous_voting), de si el [vot ponderat](/en/user_manual/polls/weighted_voting) està activat i de si l'enquesta són unes [Eleccions (STV)](/en/user_manual/polls/stv).

<!-- translation-section: auditing-tools -->

## Eines d'auditoria

La majoria d'auditories fan servir dos espais de Loomio —la pàgina **Vots** i les exportacions de fulls de càlcul de l'enquesta—, juntament amb dues exportacions opcionals per a la revisió prèvia a la votació i les eleccions STV:

- **La pàgina Vots (`View votes`):** Mostra els totals de vots assignats, emesos i sense votar (inclosos els totals del pes del vot a les enquestes ponderades), llista cada votant amb dret a vot indicant qui l'ha convidat i quan s'hi ha unit, marca qualsevol persona afegida després d'obrir la votació (**Afegit després d'obrir**) i et permet cercar o filtrar per **Votat** i **No votat**.
- **Exportacions de fulls de càlcul (`XLSX` i `CSV`):** Disponibles mitjançant **Exporta els resultats** a **Veure vots** o al menú **...** de l'enquesta un cop es tanca la votació (o mentre els resultats són visibles a les enquestes nominals). Cada fitxer conté tres seccions o fulls: **Enquesta** (configuració, hores d'obertura i tancament, quòrum, i totals assignats, emesos i no emesos), **Opcions** (els resultats calculats) i **Vots** (enquestes nominals) o **Votants** (enquestes anònimes tancades) perquè puguis comprovar les sumes directament a Excel o Google Sheets.
- **Exportació del cens de votants prèvia a la votació (`XLSX` i `CSV`):** Disponible per als admins de l'enquesta mitjançant **Exporta el cens de votants** al menú **...** de l'enquesta a les enquestes anònimes o ponderades abans que els resultats estiguin oberts, perquè una persona escrutadora o un segon administrador pugui revisar els votants amb dret a vot i els pesos del vot configurats abans que comenci la votació. Mai inclou si algú ha votat ni cap resultat.
- **Exportació de paperetes BLT (només Eleccions / STV):** Disponible mitjançant **Exporta els resultats** a **Veure vots** o al menú **...** de l'enquesta un cop es tanquen unes eleccions STV. Llista les classificacions de candidats agrupades sense la identitat dels votants perquè qualsevol persona pugui fer el recompte de les eleccions en una eina de recompte STV independent.

![Targeta d'una enquesta ponderada tancada amb Veure vots i Exporta els resultats destacats al menú de l'enquesta](poll-audit-entry.png)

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
2. Obre **Gestiona els votants** per comprovar els votants amb dret a vot, ajustar qualsevol pes del vot individual i confirmar el pes del vot total assignat.
3. Obre el menú **...** de l'enquesta, selecciona **Exporta el cens de votants** i baixa el fitxer **XLSX** o **CSV** per desar una còpia dels votants amb dret a vot i els seus pesos configurats abans que comenci la votació.
4. Demana a una persona escrutadora o a una segona administradora que revisi el cens exportat i confirmi el pes del vot total assignat.
5. Obre la votació quan el cens estigui acordat.

![El quadre de diàleg Exporta el cens de votants que mostra les opcions de baixada XLSX i CSV per a la revisió prèvia a la votació](pre-vote-voter-roll.png)

A les enquestes anònimes, l'anonimat, el vot ponderat, les eliminacions de votants i els pesos del vot existents queden bloquejats permanentment un cop s'obre la votació. Els admins encara poden afegir votants mentre la votació està oberta i poden exportar el cens de votants actual en qualsevol moment abans del tancament; el cens de votants previ al tancament mai inclou si algú ha votat ni cap resultat.

<!-- translation-section: checking-eligibility-and-weights -->

## Comprovació del dret a vot i dels pesos del vot

Comprovar el cens de votants funciona de la mateixa manera en totes les enquestes, siguin nominals o anònimes, ponderades o no ponderades.

Obre **Veure vots** o baixa l'exportació **XLSX** (o **CSV**) de l'enquesta tancada i revisa el full **Vots** (enquestes nominals) o el full **Votants** (enquestes anònimes):

- Confirma que cada fila correspon a un votant amb dret a vot i comprova qui el va convidar i quan s'hi va afegir.
- Revisa qualsevol persona marcada com a **Afegit després d'obrir** (`added_after_open = TRUE` a l'exportació) per confirmar que les incorporacions tardanes eren previstes.
- A les enquestes ponderades, confirma el `vote_weight` de cada votant. Si vas exportar un cens de votants previ a la votació abans d'obrir-la, compara'l amb l'exportació final per confirmar que els pesos dels votants existents no han canviat.

![La pàgina Vots d'una enquesta anònima ponderada tancada, que mostra els totals assignats, emesos i no emesos, Exporta els resultats, els pesos del vot bloquejats i una etiqueta Afegit després d'obrir](votes-page-audit.png)

<!-- translation-section: reconciling-totals -->

## Conciliació dels totals assignats, emesos i no emesos

Conciliar la participació funciona de la mateixa manera en tots els tipus d'enquesta. A l'exportació **XLSX** o **CSV**, compara el full **Vots** (o **Votants**) amb les files de resum del full **Enquesta**:

- **Recompte de votants (totes les enquestes):** Compta les files que han votat —files amb una marca de temps `cast_at` a les enquestes nominals, o `vote_cast = TRUE` a les enquestes anònimes tancades un cop s'assoleix el llindar de participació— i les files que no han votat. Confirma que coincideixen amb `vote_count_cast` i `vote_count_uncast`, i que `vote_count_cast + vote_count_uncast = vote_count_eligible`.
- **Pesos del vot (enquestes ponderades):** Suma `vote_weight` per a les files amb vot emès i les files sense votar, confirma que coincideixen amb `vote_weight_cast` i `vote_weight_uncast`, i confirma que `vote_weight_cast + vote_weight_uncast = vote_weight_eligible`.

Per exemple, si tres votants amb pesos `2`, `1` i `1` emeten el seu vot i un votant amb pes `2` no vota, el full de votants suma `4` de pes emès i `2` de pes no emès (`6` assignats), cosa que coincideix amb `vote_weight_cast = 4`, `vote_weight_uncast = 2` i `vote_weight_eligible = 6` al full **Enquesta**.

<!-- translation-section: checking-the-vote-count -->

## Comprovació del recompte de vots

La manera de verificar els totals de les opcions al full **Opcions** depèn de si l'enquesta és nominal, anònima o unes Eleccions (STV).

### Enquestes nominals (no ponderades i ponderades)

Les enquestes nominals registren la identitat de cada votant juntament amb les seves eleccions, les marques de temps i el pes del vot al full **Vots**. Pots tornar a fer el recompte de tota l'enquesta directament en un full de càlcul: recalcula el total de cada opció a partir de les columnes per opció del full **Vots** (multiplicant cada elecció per `vote_weight` a les enquestes ponderades) i compara els teus totals amb el full **Opcions**.

### Enquestes anònimes (no ponderades i ponderades)

Les enquestes anònimes no inclouen paperetes individuals a les exportacions. A les enquestes anònimes no ponderades, les paperetes s'emmagatzemen sense la identitat dels votants, les marques de temps ni l'ordre d'enviament. A les enquestes anònimes ponderades, Loomio no emmagatzema mai paperetes ponderades individuals ni recomptes de votants per opció: emmagatzemar una papereta juntament amb un pes distintiu (com ara `12.375`) o combinar recomptes de votants per opció amb totals ponderats podria revelar com han votat determinats votants. En lloc d'això, cada vot se suma directament als totals ponderats de les opcions triades en el moment d'enviar-lo.

En lloc de recomptar paperetes individuals, concilia el full **Opcions** amb el **total emès** de l'enquesta: `vote_count_cast` a les enquestes no ponderades, o `vote_weight_cast` a les enquestes ponderades (comparant-lo amb la columna ponderada `score`):

- **Proposta i opció múltiple d'una sola tria:** La suma dels totals de les opcions més **Cap de les anteriors** (`vote_weight_none_of_the_above` a les enquestes ponderades, si està activat) és igual al total emès.
- **Opció múltiple de diverses tries:** El total de cada opció és com a màxim el total emès, i la suma de totes les opcions es troba entre `choice_count_min × cast total` i `choice_count_max × cast total`.
- **Vot per punts:** La suma de totes les opcions és com a màxim `points_per_voter × cast total`.
- **Enquesta de valoració:** La puntuació total de cada opció es troba entre `score_min × cast total` i `score_max × cast total` (i a les enquestes ponderades, la seva mitjana ponderada `average` es troba entre `score_min` i `score_max`).
- **Vot preferencial:** Quan tots els votants ordenen el mateix nombre d'opcions `n`, la suma de totes les opcions és igual a `cast total × n × (n + 1) ÷ 2`.

Seguint l'exemple ponderat anterior, si `vote_weight_cast` és `4` en una Proposta, els vots ponderats entre D'acord, En desacord i Abstenció al full **Opcions** sumaran `4`.

### Enquestes d'Eleccions (STV)

Les enquestes d'[Eleccions (STV)](/en/user_manual/polls/stv) són sempre no ponderades i es poden recomptar de manera independent a partir de les paperetes exportades:

1. Selecciona **Exporta els resultats** a **Veure vots** o al menú **...** de l'enquesta i baixa l'exportació **BLT**. El fitxer BLT llista les ordenacions de candidats agrupades per patró idèntic amb el nombre de paperetes, sense identitats de votants, identificadors de papereta ni ordre d'enviament.
2. Confirma que la suma del nombre de paperetes del fitxer BLT és igual a `vote_count_cast` al full **Enquesta**.
3. Carrega el fitxer BLT en una eina de recompte STV independent configurada amb les mateixes places, el mateix mètode de recompte (Scottish STV o Meek STV) i la mateixa quota (Droop o Hare) per verificar els candidats elegits i les transferències ronda a ronda.

<!-- translation-section: scope-of-audit -->

## Què demostra i què no demostra una auditoria de Loomio

Una auditoria de Loomio permet als admins i als membres verificar de manera independent:

- qui tenia dret a vot, qui el va convidar i si es va afegir algú després d'obrir;
- els pesos del vot exactes bloquejats per a cada votant;
- que els recomptes de votants i els pesos del vot assignats, emesos i no emesos quadren;
- que els totals de les opcions i els càlculs de quòrum quadren amb la participació emesa; i
- per a eleccions STV, que un recompte independent de les ordenacions BLT exportades produeix els mateixos guanyadors.

A les enquestes anònimes, Loomio ofereix una separació a nivell d'aplicació entre les identitats dels votants i les opcions enviades. No ofereix proves criptogràfiques (com ara rebuts verificables d'extrem a extrem) que protegeixin contra un operador de servidor amb accés directe a la base de dades, les còpies de seguretat o el codi en execució. Les organitzacions amb requisits legals de verificació criptogràfica necessiten un sistema de votació dissenyat específicament per a aquest model.
