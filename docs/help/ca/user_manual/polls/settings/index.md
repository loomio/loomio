---
sections:
  introduction: 9115902e6fca447b
  add-content: e3c7c62bb0425b9d
  voting-options: 21a5a182cf6ae979
  edit-voting-options: a72bf7042ff1898c
  reminder: be3d4e7f9c1e3e29
  anonymous-voting: e95c834d072182a3
  vote-reason: b5e9bad6c0539705
  hide-results: 70edb487a1a04223
  editing-settings-before-voting-opens: 7dcdb6a4c3f2fd78
  managing-polls: ba0aa9f0f1421ef5
  edit-poll: c3ad4afdb94744ec
  save-as-template: 324025a4cf6ef89d
  notification-history: d74b1b46e1d493c9
  export-poll: 9fbe3cf82d6ad8fe
  print: 2da2e01156057ab4
  delete: a5b07b52a329787f
  save-bookmark: 5415dd146c0190c1
  step-1-details: a787b535329cc1a7
  poll-settings: 232775bd14deff83
  weighted-voting: e58747a73ac730f0
  quorum: 4a03e782f0049b22
  shuffle-options: 4384f5e093ba1536
  step-2-voters: 8a64396289cdeed7
  step-3-open-and-close: c89120bde7b824b4
  open-change-closing-time-close-and-reopen: a12679ecceeceae5
generated:
  introduction: 235eae56bd7269bc
  add-content: 0dc028d218d1648c
  voting-options: bc07439e3b6e0808
  edit-voting-options: bcf04efdb45c059a
  reminder: c92079b2f9158161
  anonymous-voting: cdaead65d3a59a1c
  vote-reason: 6a6e195495de8af2
  hide-results: 592609705c4540a9
  editing-settings-before-voting-opens: 3328781f77d7e96f
  managing-polls: 5a593cf55d9aaf6d
  edit-poll: 3b9575da1f717320
  save-as-template: fdae40a330ed8d07
  notification-history: 3d7304b4724bcd23
  export-poll: 9f2ea5a5b6000755
  print: 15435963a95eab86
  delete: 7a4585df8f0be240
  save-bookmark: 9bfa12719fd899a2
  step-1-details: 2029b31b49901012
  poll-settings: f75c3f5f9693d1ab
  weighted-voting: 9ee3f3510a645cf3
  quorum: 35bc90a142131310
  shuffle-options: 5917a75c139e91ff
  step-2-voters: 5cf94e9721f85251
  step-3-open-and-close: f4f4656b92b0870b
  open-change-closing-time-close-and-reopen: 86ecc1d5ca7f6a46
title: Configuració
title_source: 74a883a037bc227f
title_generated: 32797c3505790a86
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-30'
source_revision: e644eea096d1edab6d0ad75029c649f2f098772c
source_file: docs/help/en/user_manual/polls/settings/index.md
---

<!-- translation-section: introduction -->

# Configuració de propostes i enquestes

Crear una proposta o enquesta segueix tres passos:

1. **Detalls** — títol, detalls, opcions de vot i configuració de l'enquesta.
2. **Votants** — qui pot votar.
3. **Obertura i tancament** — quan s'obre i es tanca la votació, i si cal notificar els votants.

No es desa ni s'envia res fins que acabes el pas 3, de manera que pots anar endavant i enrere lliurement mentre configures la votació.

Després de desar una enquesta, els admins del fil poden tornar a obrir-ne els detalls, gestionar els votants o ajustar l'horari d'obertura i tancament des de la targeta de l'enquesta.

<!-- translation-section: step-1-details -->

## Pas 1: Detalls

Comença triant una plantilla de proposta o enquesta i, tot seguit, revisa'n el títol, els detalls, les opcions de vot i la configuració de l'enquesta.

![El formulari de proposta, des del títol i els detalls fins a les opcions de vot i la configuració](proposal_new.png)

<!-- translation-section: add-content -->

<a id="add-content"></a>

### Títol i detalls

- **Grup:** Comprova que has seleccionat el grup correcte quan creïs una enquesta independent.
- **Títol:** Dona a la teva proposta o enquesta un títol breu i clar.
- **Detalls:** Explica què demanes que decideixin les persones i què passarà si s'aprova la proposta.

Les plantilles inclouen indicacions inicials que pots fer servir o substituir. Pots adjuntar fitxers, inserir imatges i taules, i afegir encapçalaments i llistes amb les [eines de format](/en/user_manual/discussions/formatting) per compartir informació de suport i facilitar la lectura de les propostes més llargues.

<!-- translation-section: voting-options -->

### Opcions de vot

Cada plantilla ofereix opcions de vot predeterminades. Segons la plantilla, pots editar, eliminar, reordenar o afegir opcions per adaptar-les al teu procés de decisió:

- Selecciona la icona del llapis per editar una opció de vot.
- Selecciona la icona de la paperera per eliminar una opció de vot.
- Arrossega l'agafador per canviar l'ordre de les opcions de vot.
- Selecciona **Afegeix una opció** per afegir una opció de vot quan la plantilla permeti opcions personalitzades.

<!-- translation-section: edit-voting-options -->

### Editar les opcions de vot

Selecciona la icona del llapis al costat d'una opció de vot per editar-la:

- **Nom de l'opció:** Un nom breu per a l'opció.
- **Icona:** Una icona per a l'opció, com ara un polze amunt, un polze avall, abstenció o bloqueig.
- **Significat:** Una frase que explica què significa triar aquesta opció.
- **Pregunta sobre el motiu:** Una pregunta que demana als votants que expliquin la seva tria.
- **Requisit de quota de vot** i **Compta només per al quòrum:** Disponibles a les propostes per definir llindars d'aprovació o rebuig, o perquè una opció com ara **Abstenció** compti per al quòrum sense diluir els percentatges de les altres opcions. Consulta [Requisits de quota de vot](/en/user_manual/polls/vote_share_requirements/).

![El quadre de diàleg Edita l'opció de vot que mostra Nom de l'opció, Icona, Significat i Pregunta sobre el motiu](proposal_edit_option.png)

<!-- translation-section: poll-settings -->

### Configuració de l'enquesta

Configura com es registren, es compten i es mostren els vots directament sota les opcions de vot al pas 1.

![Configuració de l'enquesta que mostra la votació anònima, el vot ponderat, el quòrum, els recordatoris, la visibilitat dels resultats i els motius dels vots](settings_advanced.png)

<!-- translation-section: anonymous-voting -->

#### Votació anònima

Quan està activada, Loomio desa els vots separats de les identitats dels votants. Els resultats es mantenen ocults fins que es tanca la votació, i els votants no poden afegir motius als vots, revisar el vot que han emès ni canviar-lo.

Consulta [Votació anònima](/en/user_manual/polls/anonymous_voting) per saber com se separen les identitats dels vots, què es conserva i quins són els límits d'aquesta protecció.

> [!WARNING]
> Un cop s'obre la votació, no pots activar ni desactivar la votació anònima. No pots reobrir una enquesta anònima després que es tanqui.

<!-- translation-section: weighted-voting -->

#### Vot ponderat

Activa **Utilitza el vot ponderat** per donar pesos del vot diferents als votants. Els resultats mostren tant els totals simples com els ponderats (o només els totals ponderats quan es combina amb la votació anònima). Consulta [Vot ponderat](/en/user_manual/polls/weighted_voting/).

<!-- translation-section: quorum -->

#### Quòrum

Defineix el percentatge mínim de votants amb dret a vot (o de pes del vot elegible) que han de participar perquè el resultat sigui vàlid. Deixa-ho en blanc si no necessites quòrum. Consulta [Quòrum](/en/user_manual/polls/quorum/).

<!-- translation-section: reminder -->

#### Recordatori

Envia una notificació «Es tanca aviat» 24 hores abans que es tanqui l'enquesta per fomentar la participació o donar a les persones l'oportunitat de revisar el seu vot.

Opcions:

- Ningú
- Autor
- Persones sense votar (per defecte)
- Tots els votants

En una enquesta anònima que duri almenys 24 hores, Loomio envia automàticament un recordatori durant les últimes 24 hores a les persones amb dret a vot que encara no hagin votat. Aquest recordatori no es pot canviar a la configuració de l'enquesta.

<!-- translation-section: hide-results -->

#### Amaga els resultats

Amaga els resultats de l'enquesta perquè les persones puguin votar sense veure com han votat les altres:

- **No amaguis els resultats:** Els vots i els motius apareixen a mesura que les persones voten.
- **Fins que s'emeti un vot:** Les persones poden veure les opcions votades i els motius dels vots després d'emetre el seu propi vot.
- **Fins que es tanqui la votació:** Els resultats, les respostes als vots i les mencions als motius dels vots es mantenen ocults fins que es tanca l'enquesta. Pots ampliar el termini de tancament mentre l'enquesta és oberta, però no la pots reobrir un cop tancada.

<!-- translation-section: shuffle-options -->

#### Barreja les opcions

Selecciona **Mostra les opcions en ordre aleatori** (disponible en enquestes d'Opció múltiple, Vot per punts, Enquesta de puntuació, Vot preferencial i Elecció) per reduir el biaix d'ordre.

<!-- translation-section: vote-reason -->

#### Motiu del vot

Demana als votants que expliquin per què han votat com ho han fet. Les configuracions disponibles depenen de la plantilla:

- **Opcional:** Els votants poden triar si volen donar un motiu del vot.
- **Obligatori per a desacord o bloqueig:** Els votants han de donar un motiu quan trien una opció amb la icona En desacord o Bloqueig.
- **Obligatori per bloqueig:** Els votants han de donar un motiu quan trien una opció amb la icona Bloqueig.
- **Obligatori:** Cada votant ha de donar un motiu.
- **Desactivat:** Elimina el camp del motiu del vot.

Les configuracions condicionals es basen en la icona de vot i no en el nom de l'opció, de manera que continuen aplicant-se si canvies el nom En desacord per Objecció. La plantilla Consentiment té **Obligatori per a desacord o bloqueig** com a valor predeterminat, la plantilla Consens té **Obligatori per bloqueig**, i les altres plantilles tenen **Opcional**. L'autor de l'enquesta pot canviar aquesta configuració per a una enquesta concreta.

**Limita el motiu a un màxim de 500 caràcters:** Aquesta opció està marcada per defecte per mantenir concisos els motius dels vots. Desmarca-la per permetre motius més llargs.

Quan tinguis llestos els detalls i la configuració, selecciona **Següent: Votants**.

<!-- translation-section: step-2-voters -->

<a id="who-can-vote"></a>

## Pas 2: Votants

Tria qui rebrà un vot. El camp **Trobar o convidar votants** comença emplenat amb el públic votant predeterminat de la plantilla: **Tothom del grup** (o **Tothom que sigui part del fil** en un fil directe), **Delegats** o en blanc per a **Només persones seleccionades**.

![Pas 2 de la creació d'una enquesta que mostra el pas Votants amb All Hands Sailing Club seleccionat](proposal_voters.png)

Pots ajustar els públics, desplegar un grup per eliminar persones concretes o afegir-hi persones per nom o adreça electrònica. Quan se selecciona el grup o el fil propi de l'enquesta, **Assigna vots també a qui s'uneixi a aquest grup més endavant** (o **a aquest fil més endavant**) està marcat per defecte; desmarca-ho per tenir una llista fixa de votants.

Consulta [Gestionar els votants](/en/user_manual/polls/manage_voters) per obtenir tots els detalls sobre com triar públics, convidar convidats i ajustar els pesos del vot individuals.

Tria **Següent: Obertura i tancament** quan estiguis a punt per definir el calendari i les notificacions.

<!-- translation-section: step-3-open-and-close -->

<a id="open-and-close"></a>
<a id="duration"></a>

## Pas 3: Obertura i tancament

Decideix quan s'obre la votació, quan es tanca i si cal notificar els votants.

![Pas 3 de la creació d'una enquesta que mostra la configuració d'horaris d'Obertura i tancament i de notificacions](proposal_open_and_close.png)

- **Quan s'obre la votació?**
  - **Obre la votació ara:** Desa l'enquesta i obre la votació immediatament.
  - **Programa l'hora d'obertura:** Desa l'enquesta i obre la votació automàticament en la data i hora que triïs. Deixa marcada l'opció **Avisar els votants quan s'obri la votació** per notificar-los automàticament quan s'obri, o desmarca-la per obrir-la sense avisar.
  - **Desa com a esborrany (obre més tard):** Desa l'enquesta sense obrir-la i sense cap hora d'obertura definida. Utilitza aquesta opció quan vulguis col·laborar en els detalls, convidar votants gradualment o ajustar pesos del vot personalitzats abans que s'obri la votació.
- **Quan es tanca la votació?** S'emplena automàticament a partir de la durada predeterminada de la plantilla i es mostra en la teva zona horària local. Deixa prou temps perquè la gent pugui votar —per exemple, tancant abans d'una reunió o evitant els caps de setmana perquè els recordatoris arribin en un moment útil.
- **Enviar notificacions:** Quan obris la votació ara, deixa marcada l'opció **Enviar notificacions** per avisar els votants que has seleccionat i, opcionalment, afegeix un missatge breu que expliqui què estan decidint. Desmarca-la per obrir la votació sense enviar notificacions.

Una enquesta necessita com a mínim un votant i una data de tancament futura abans que es pugui obrir la votació.

<!-- translation-section: editing-settings-before-voting-opens -->

### Abans que s'obri la votació

Les persones que poden llegir el fil poden veure una enquesta en esborrany o programada, però no poden votar fins que s'obri la votació. Abans que s'obri la votació, qualsevol persona amb permís per editar l'enquesta encara pot canviar-ne els detalls, les opcions i la configuració —incloses la votació anònima i la visibilitat dels resultats—, i els admins del fil poden afegir o eliminar votants i editar els pesos del vot individuals a [Gestionar els votants](/en/user_manual/polls/manage_voters).

Un cop s'obre la votació, la votació anònima queda bloquejada, els resultats ocults fins al tancament no es poden mostrar abans d'hora i, a les enquestes anònimes, l'eliminació de votants i els pesos del vot queden bloquejats permanentment.

<!-- translation-section: managing-polls -->

## Gestionar una enquesta

Utilitza els botons d'acció de la targeta de l'enquesta o obre el seu menú de tres punts (**⋯**) a la part inferior dreta.

![Una targeta d'enquesta amb el menú de gestió de tres punts obert](proposal_edit.png)

<!-- translation-section: edit-poll -->

### Edita l'enquesta

Tria **Edita** (a la barra d'accions de les enquestes en esborrany o dins del menú de tres punts) per canviar el títol, els detalls, les opcions o la configuració de l'enquesta.

<!-- translation-section: open-change-closing-time-close-and-reopen -->

<a id="close-early"></a>
<a id="reopen"></a>

### Obrir, reprogramar, tancar o reobrir

- **Obre la votació / Obertura i tancament:** En una enquesta en esborrany o programada, obre la votació immediatament, programa una hora d'obertura o ajusta l'hora de tancament i les notificacions d'obertura.
- **Canvia l'hora de tancament:** En una enquesta oberta, prorroga o avança la data i hora de tancament.
- **Tanca abans d'hora:** Finalitza la votació de seguida quan tothom ja hagi votat o l'enquesta ja no hagi de continuar oberta.
- **Reobre:** En una enquesta tancada, defineix una nova data i hora de tancament per tornar a permetre votar. Les enquestes que amaguen els resultats fins que es tanca la votació, incloses les enquestes anònimes, no es poden reobrir; pots prorrogar-ne l'hora de tancament mentre encara estiguin obertes.

<!-- translation-section: save-as-template -->

### Desa com a plantilla

Tria **Desa com a plantilla** per reutilitzar el contingut, les opcions de vot, les explicacions i la configuració de l'enquesta. Revisa el formulari preemplenat, posa un nom i un subtítol a la plantilla i tria **Desa la plantilla**. Les persones del grup la podran triar quan iniciïn una enquesta nova.

Els admins del grup i els moderadors poden desar plantilles. Els membres també en poden desar quan l'opció [Els membres poden crear plantilles](/en/user_manual/groups/settings/permissions#members-can-create-templates) està activada. Consulta [Plantilles d'enquesta](/en/user_manual/polls/poll_templates) per a més detalls.

<!-- translation-section: notification-history -->

### Historial de notificacions

L'**Historial de notificacions** mostra qui ha rebut una notificació i si s'ha llegit cadascuna.

![La finestra modal Historial de notificacions que mostra qui ha rebut una notificació sobre una enquesta i si s'ha llegit cadascuna](proposal_notification_history.png)

<!-- translation-section: export-poll -->

### Exporta els resultats

Tria **Exporta els resultats (XLSX)** o **Exporta els resultats (CSV)** per descarregar l'estat i els resultats de l'enquesta com a full de càlcul per analitzar-los o arxivar-los. Les eleccions STV tancades també es poden exportar en format BLT per fer-ne el recompte.

<!-- translation-section: print -->

### Imprimeix

Obre el menú de tres punts del fil i tria **Imprimeix** per obrir una vista HTML imprimible de la discussió i les seves enquestes. La pots imprimir o desar com a PDF per publicar-la o arxivar-la.

![Un informe HTML imprimible d'una discussió i dels resultats de les seves enquestes](proposal_print.png#width-80)

<!-- translation-section: delete -->

### Suprimeix

Tria **Suprimeix l'enquesta** i confirma per eliminar l'enquesta permanentment. Les enquestes eliminades no es poden recuperar. Al fil hi queda un marcador d'**Element eliminat**.

<!-- translation-section: save-bookmark -->

### Desa el marcador

Tria **Desa el marcador** per afegir l'enquesta als teus marcadors i accedir-hi ràpidament més endavant.
