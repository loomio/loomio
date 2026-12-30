---
sections:
  introduction: 9b2b30212a057b4b
  how-templates-are-used: 6bcbcf7d83cecae7
  choose-who-is-notified-by-default: efed718b93532a8f
  template-settings: ba3924bb6e9bb057
  example-bottle-trial-review: 2c5feb4748205c7d
  create-a-template: 2399eb2fe26ae39f
  save-an-existing-discussion-as-a-template: cc578f64df6c5ffb
  manage-the-template-list: a65135a80a6893e4
  share-templates-between-groups: 2bff30bad2a0eb4a
  let-members-create-templates: 567aab3252edd71f
  templates-for-non-members: ebaf610bf85e81a9
  related: 6f4cc2ccf8e709d3
generated:
  introduction: b6c1eac9c9127ecb
  how-templates-are-used: 9bc3a90b9ae0072a
  choose-who-is-notified-by-default: 3345e20742e726e2
  template-settings: 9db07ee328a5aa78
  example-bottle-trial-review: fab15f590c0cc4d3
  create-a-template: d75fabbf425cea8c
  save-an-existing-discussion-as-a-template: d4e35be506e1c9e1
  manage-the-template-list: 86e1e16f03dadf18
  share-templates-between-groups: 46f91b70cc33ba25
  let-members-create-templates: a50901663b328105
  templates-for-non-members: 925ab5b440d255fa
  related: e32cf3fedb851e76
title: Plantilles de discussió
title_source: 5ac608aa42806d13
title_generated: bd4cd53a93086206
source_revision: e644eea096d1edab6d0ad75029c649f2f098772c
source_file: docs/help/en/user_manual/discussions/templates/index.md
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-30'
---

<!-- translation-section: introduction -->

# Plantilles de discussió

Les plantilles de discussió ajuden el teu grup a iniciar les discussions de la mateixa manera cada vegada. Una plantilla pot proporcionar un títol, un context, etiquetes i instruccions per a la persona que inicia la discussió. També estableix valors per defecte, com ara si cal notificar a tot el grup i quines enquestes cal suggerir.

Cada discussió nova d'un grup comença a partir d'una plantilla. Quan algú tria **Inicia la discussió**, Loomio mostra les plantilles del grup. Fins i tot **Plantilla en blanc** és una plantilla, de manera que el teu grup també en pot canviar els valors per defecte.

Les plantilles van bé per als processos que el teu grup repeteix, com ara revisions de projectes, processos d'assessorament, preparació de reunions, decisions de finançament o aprovacions de documents. La persona que inicia la discussió encara ho pot editar tot abans d'iniciar-la.

<!-- translation-section: how-templates-are-used -->

## Com s'utilitzen les plantilles

1. Un membre tria **Inicia la discussió** a la pàgina del grup.
2. Loomio mostra les plantilles visibles del grup. Cadascuna mostra el títol i el subtítol.
3. El membre tria una plantilla. Loomio obre el formulari de discussió nova, emplenat a partir de la plantilla.
4. L'ajuda de la plantilla apareix a la part superior del formulari com a orientació.
5. El membre edita el títol, el context, les etiquetes i la llista de persones convidades, i després tria **Inicia la discussió**.

![Llista de plantilles de discussió del grup que mostra la plantilla Sol·licitud de finançament de regata](list.png)

Canviar una plantilla només afecta les discussions iniciades després del canvi. Les discussions que ja s'han iniciat a partir de la plantilla conserven el contingut i la configuració.

<!-- translation-section: choose-who-is-notified-by-default -->

## Tria qui rep notificacions per defecte

La configuració **Convida** controla a qui convida per defecte el formulari de discussió nova. Té dues opcions:

- **Tothom del grup**: el grup apareix al camp **Convida** del formulari de discussió, i cada membre rep una notificació quan s'inicia la discussió.
- **Cap**: el camp **Convida** comença buit. Ningú rep cap notificació tret que l'autor hi afegeixi persones.

Les plantilles integrades de Loomio, inclosa **Plantilla en blanc**, fan servir **Tothom del grup**. Si el teu grup no vol que cada discussió nova notifiqui a tots els membres, edita les plantilles que fa servir el grup i estableix **Convida** a **Cap**.

![Formulari de discussió nova emplenat prèviament a partir de la plantilla Sol·licitud de finançament de regata](use.png)

L'autor sempre pot canviar la llista de persones convidades abans d'iniciar la discussió. Pot treure'n el grup per no notificar a ningú, o afegir-hi persones concretes. Aquesta configuració només afecta les notificacions. Els membres del grup poden trobar i llegir la discussió al grup sigui quina sigui l'opció que triïs.

El grup només s'afegeix a la llista de persones convidades quan l'autor té permís per notificar a tot el grup. Els admins del grup i els moderadors sempre ho poden fer. Els membres ho poden fer quan [Els membres poden notificar a tots els membres del grup](/en/user_manual/groups/settings/permissions#members-can-notify-everyone-in-the-group) està activat.

<!-- translation-section: template-settings -->

## Configuració de la plantilla

Els admins del grup i els moderadors poden editar una plantilla des del menú d'accions que hi ha al costat, a la llista de plantilles. El formulari té aquestes opcions de configuració:

![Formulari de configuració de la plantilla de discussió per a Sol·licitud de finançament de regata](form.png)

- **Títol de la plantilla**: el nom breu que es mostra a la llista de plantilles.
- **Subtítol de plantilla**: una línia que explica quan cal fer servir la plantilla.
- **Ajuda amb la plantilla**: instruccions que es mostren a la part superior del formulari de discussió nova. Fes-la servir per explicar el procés i enllaçar recursos. No forma part de la discussió.
- **Grup**: si la plantilla inicia una discussió al grup o una discussió directa. Una discussió directa només és visible per a les persones convidades.
- **Títol per defecte**: un títol que s'emplena a cada discussió nova. L'autor el pot editar.
- **Exemple de títol**: un exemple que es mostra quan el camp del títol és buit. Fes-lo servir quan un títol per defecte no encaixaria amb totes les discussions.
- **Etiquetes**: etiquetes que s'apliquen a cada discussió nova. L'autor les pot treure.
- **Context**: el text inicial de la discussió. Fes servir encapçalaments, preguntes o enllaços per orientar el que escriu la gent.
- **Convida**: si cal convidar tothom del grup per defecte. Consulta [Tria qui rep notificacions per defecte](#choose-who-is-notified-by-default).
- **Plantilles d'enquesta**: enquestes suggerides per a aquest procés. Es mostren al formulari de discussió nova. També apareixen primer quan algú inicia una enquesta a la discussió. No s'inicien automàticament.
- **Només una enquesta alhora**: impedeix que s'iniciï una altra enquesta fins que l'enquesta actual s'hagi tancat. Està desmarcat per defecte a les plantilles noves.
- **Límit de longitud dels comentaris**: una longitud màxima opcional per als comentaris.
- **Només els admins poden afegir fitxers adjunts**: restringeix l'addició de fitxers nous i imatges inserides als admins del grup, moderadors i admins del fil en les discussions iniciades a partir d'aquesta plantilla.

Fes servir un títol per defecte només quan hagi de continuar sent precís. Si no, escriu un exemple de títol que animi l'autor a posar nom a la revisió, el període, el document o la decisió concrets.

<!-- translation-section: example-bottle-trial-review -->

## Exemple: sol·licitud de finançament de regata

All Hands Sailing Club fa servir una plantilla estàndard cada vegada que una flota sol·licita finançament per a una regata. La seva plantilla es diu "Sol·licitud de finançament de regata" i té un títol per defecte. Afegeix l'etiqueta "Regates i finançament". El context inclou una taula de resum pressupostari i demana una comprovació de reserves per part de la tresoreria abans de votar. Recomana un tempteig seguit d'un Consentiment.

Això funciona com a plantilla perquè la finalitat i les dades es mantenen iguals a cada cicle. Només canvien les observacions i les decisions.

<!-- translation-section: create-a-template -->

## Crea una plantilla

Els admins del grup i els moderadors poden triar **Nova plantilla** a la llista de plantilles. Tria un exemple de la galeria de Loomio o comença amb una plantilla en blanc, i després adapta-la i desa-la.

Pots cercar o filtrar la galeria. Un exemple no s'afegeix al teu grup fins que el deses.

<!-- translation-section: save-an-existing-discussion-as-a-template -->

### Desa una discussió existent com a plantilla

Tria **Desa com a plantilla** al menú d'accions que hi ha sota el context d'una discussió. La plantilla nova conserva el títol, el context, les etiquetes i la configuració del fil de la discussió. Afegeix un subtítol de plantilla, revisa el contingut i tria **Desa la plantilla**. La plantilla desada apareix a la llista de plantilles del grup.

Els admins del grup i els moderadors poden fer servir aquesta acció. Els membres també la poden fer servir quan [Els membres poden crear plantilles](/en/user_manual/groups/settings/permissions#members-can-create-templates) està activat. L'acció està disponible per a les discussions d'un grup.

<!-- translation-section: manage-the-template-list -->

## Gestiona la llista de plantilles

Quan es crea un grup, Loomio hi afegeix un conjunt de plantilles adequades al tipus de grup. Al principi només són visibles **Plantilla en blanc** i **Discussió pràctica**. Les altres estan ocultes, i els admins les poden fer visibles.

Els admins del grup i els moderadors poden fer servir el menú d'accions que hi ha al costat d'una plantilla per:

- editar-ne el contingut i la configuració;
- amagar-la de la llista de plantilles;
- fer-la visible des de **Plantilles ocultes**;
- canviar l'ordre de les plantilles visibles (només admins del grup);
- exportar-la com a fitxer JSON; o
- eliminar-la.

Amagar una plantilla la conserva per fer-la servir més endavant. Eliminar una plantilla no elimina les discussions iniciades a partir d'aquesta plantilla.

<!-- translation-section: share-templates-between-groups -->

## Comparteix plantilles entre grups

Tria **Exporta JSON** al menú d'accions d'una plantilla per baixar-la com a fitxer. Per fer-la servir en un altre grup, tria **Nova plantilla** i després **Importa json**. El formulari s'obre amb el contingut importat perquè el puguis revisar abans de desar-lo.

Els enllaços a plantilles d'enquesta personalitzades no s'inclouen al fitxer. Exporta i importa aquestes plantilles d'enquesta per separat.

<!-- translation-section: let-members-create-templates -->

## Permet que els membres creïn plantilles

Per defecte, només els admins del grup i els moderadors poden crear i editar plantilles. Un admin del grup pot activar [Els membres poden crear plantilles](/en/user_manual/groups/settings/permissions#members-can-create-templates) a **Configuració del grup** → **Permisos**.

Quan aquesta opció està activada, els membres poden crear plantilles de discussió i d'enquesta i gestionar les plantilles que han creat. Els admins del grup i els moderadors poden gestionar qualsevol plantilla personalitzada del grup. La plantilla d'un membre apareix a la llista de plantilles del grup un cop desada, així que acordeu criteris per posar-hi nom i revisar-les abans d'activar aquest permís.

<!-- translation-section: templates-for-non-members -->

## Plantilles per a no membres

Si **Els no membres poden iniciar debats** està activat, les persones de fora del grup trien de la mateixa llista de plantilles. El seu formulari de discussió no convida mai el grup per defecte. Consulta [Recull aportacions privades](/en/user_manual/discussions/private_submissions).

<!-- translation-section: related -->

## Contingut relacionat

- [Plantilles d'enquesta](/en/user_manual/polls/poll_templates)
