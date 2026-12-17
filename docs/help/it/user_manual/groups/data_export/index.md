---
title: Esportazione dei dati
source_revision: 333612a2c91a2016b447ce7f64aa59f11b4bf00f
source_file: docs/help/en/user_manual/groups/data_export/index.md
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-17'
sections:
  introduction: 073cd0dcd48cfc5f
  export-data: a0995b894c3738ff
  export-group-data-as-csv: 4a803b2e44f0007b
  export-group-data-as-html: 03bbf2a09c22367a
  export-group-data-as-json: a08f1e1a5edff744
  print-thread-to-pdf: 1a1d0598f4277ba1
  import-your-group-data-on-another-loomio-server: 33d49c6c25be163b
  export-members-as-csv: b1e513c5000db570
  export-polls-as-csv: 2932610806bf37f7
  export-group-data-as-xlsx: '092b5c47c4f66482'
  what-group-exports-exclude: d63c9e2cd2a4d129
  export-individual-poll: c56bc28372511dab
generated:
  introduction: 9357b7c5e13ac6bb
  export-data: 56c6cb44292549ed
  export-group-data-as-csv: f6567fdbba1098b2
  export-group-data-as-html: 6347e98c0fcc7d14
  export-group-data-as-json: 60f58161705a4d93
  print-thread-to-pdf: 15cb1f4b6345bb43
  import-your-group-data-on-another-loomio-server: 11477484a5548500
  export-members-as-csv: e496a12cf899f674
  export-polls-as-csv: b22cd362662d9ceb
  export-group-data-as-xlsx: cef7b1cb44d8f5d2
  what-group-exports-exclude: cc471abba41d2ac7
  export-individual-poll: 3a943d4d0d0bafc8
title_source: 29049648f87b87f5
title_generated: ea7bba9669375d58
---

<!-- translation-section: introduction -->

# Backup o esportazione dei dati del gruppo

<!-- seo-description: Esporta i membri del gruppo Loomio, i sondaggi, gli archivi completi in XLSX e CSV, gli archivi HTML, i backup JSON e i risultati dei singoli sondaggi. -->

Con l'esportazione dei dati del gruppo puoi:

- Verificare l'elenco dei membri del tuo gruppo, i ruoli, i titoli, lo stato di delegato e i pesi di voto in un foglio di calcolo.
- Esportare un registro delle decisioni con tutti i sondaggi e le conclusioni del tuo gruppo e dei sottogruppi.
- Archiviare o analizzare le conversazioni, i commenti, i sondaggi e i voti del tuo gruppo come cartella di lavoro XLSX, tabelle CSV separate o archivio HTML.
- Esportare i risultati di un singolo sondaggio in formato XLSX, CSV o BLT.
- [Stampare o salvare in PDF una conversazione o un sondaggio per conservarne una copia.](#print-thread-to-pdf)
- Trasferire il tuo gruppo, compresi i suoi utenti, le conversazioni, i sondaggi e i file, su un altro server Loomio.

Puoi usare questa funzione per passare dal servizio di hosting di Loomio a un [server gestito da te](https://github.com/loomio/loomio). Se gestisci un tuo server e vuoi passare all'hosting gestito da Loomio negli Stati Uniti, nell'Unione europea o in Australia, [contattaci](/contact).

[Contattaci](/contact) se vuoi trasferire un gruppo da loomio.com a un servizio regionale (loomio.eu per l'Europa o loomio.nz per l'Australia e la Nuova Zelanda).

<!-- translation-section: export-data -->

## Esporta i dati del gruppo

Solo un amministratore del gruppo può esportare i dati del gruppo. Apri **Configurazione** nella pagina del gruppo e seleziona **Esporta i dati del gruppo**.

![Azione Esporta i dati del gruppo nella pagina di configurazione di Oatmilk Cooperative](group_export_group_data.png)

Loomio prepara le esportazioni del gruppo in background e ti invia per email un link per il download quando il file è pronto. I link restano attivi per una settimana.

| Formato | Output | Ideale per |
| --- | --- | --- |
| **Membri (CSV)** | Singolo file `.csv` | Verificare membri, ruoli, titoli, delegati e pesi di voto prima di un voto o di un'assemblea generale |
| **Sondaggi (CSV)** | Singolo file `.csv` | Consultare un registro delle decisioni con sondaggi, conteggi di partecipazione, impostazioni e conclusioni |
| **Tutti i dati del gruppo (XLSX)** | Singola cartella di lavoro `.xlsx` (7 schede) | Aprire tutte le tabelle del gruppo in LibreOffice, Google Sheets, Numbers o Excel senza decomprimere |
| **Tutti i dati del gruppo (CSV zip)** | `.zip` con un `.csv` per tabella | Analizzare l'intera cronologia del gruppo in script o fogli di calcolo senza limiti di lunghezza delle celle |
| **HTML** | Singolo file `.html` | Salvare un archivio leggibile nel browser delle discussioni e dei sondaggi del tuo gruppo |
| **JSON** | Singolo file `.json` | Trasferire il tuo gruppo su un server Loomio gestito da te o effettuare un backup completo |

<!-- translation-section: export-members-as-csv -->

### Esporta i membri come CSV

Seleziona **Esporta i membri come CSV** per generare un singolo file `.csv` che elenca ogni adesione attiva nel gruppo e negli eventuali sottogruppi inclusi, con una riga per membro per gruppo. Quando è pronto, Loomio ti invia per email un link per scaricarlo valido per una settimana.

Colonne incluse:

- `Group ID` e `Group name`
- `User ID`, `User name` e `User email`
- `Admin` e `Moderator`
- `Title`
- `Delegate`
- `Vote weight`
- `Created at` e `Accepted at`

Questa funzione è utile quando prepari un'elezione o un [voto ponderato](/en/user_manual/polls/weighted_voting) e vuoi verificare lo stato di delegato, il ruolo e il peso del voto di ciascuno in un foglio di calcolo prima di aprire il sondaggio.

<!-- translation-section: export-polls-as-csv -->

### Esporta i sondaggi come CSV

Seleziona **Esporta i sondaggi come CSV** per generare un singolo file `.csv` come registro delle decisioni che copre tutti i sondaggi esportabili del gruppo e degli eventuali sottogruppi inclusi. Quando è pronto, Loomio ti invia per email un link per scaricarlo valido per una settimana.

Colonne incluse:

- `ID`, `Key`, `Group ID`, `Group name` e `Topic ID`
- `Title`, `Poll type`, `Author ID` e `Author name`
- `Opened at`, `Closing at` e `Closed at`
- `Vote count cast` e `Vote count eligible`
- `Weighted voting`, `Anonymous` e `Hide results`
- `Outcome statement` e `Poll URL`

Se un sondaggio nasconde i risultati fino alla chiusura del voto ed è ancora aperto, `Outcome statement` viene lasciato vuoto fino alla chiusura del sondaggio. I sondaggi anonimi aperti vengono omessi fino alla loro chiusura.

<!-- translation-section: export-group-data-as-xlsx -->

### Esporta tutti i dati del gruppo come XLSX

Seleziona **Esporta tutti i dati del gruppo come XLSX** per generare una singola cartella di lavoro `.xlsx` in background. Quando è pronta, Loomio ti invia per email un link per scaricarla valido per una settimana.

La cartella di lavoro contiene sette schede (`Groups`, `Memberships`, `Discussions`, `Comments`, `Polls`, `Stances` e `Outcomes`) con le stesse colonne dell'esportazione zip CSV, righe di intestazione bloccate in grassetto e celle di testo scritte in modo sicuro affinché il testo degli utenti non venga mai valutato come formula. Poiché il formato XLSX limita le singole celle a 32.767 caratteri, i post molto lunghi vengono troncati in `.xlsx`; usa l'esportazione zip CSV o JSON quando hai bisogno del testo completo senza troncamenti.

<!-- translation-section: export-group-data-as-csv -->

### Esporta tutti i dati del gruppo come CSV (zip)

Seleziona **Esporta tutti i dati del gruppo come CSV (zip)** per preparare un'esportazione in background. Al termine, Loomio ti invia per email un link (valido per una settimana) per scaricare un archivio `.zip` contenente un file `.csv` separato per ogni tabella:

- `groups.csv` — il gruppo e i sottogruppi inclusi (`ID`, `Key`, `Name`, `Description`, `Created at`)
- `memberships.csv` — le adesioni attive nei gruppi inclusi, con le stesse colonne di **Esporta i membri come CSV**
- `discussions.csv` — le conversazioni delle discussioni conservate (`ID`, `Group ID`, `Group name`, `Topic ID`, `Author ID`, `Author name`, `Title`, `Description`, `Created at`); i sondaggi autonomi compaiono in `polls.csv` anziché qui
- `comments.csv` — i commenti conservati (`ID`, `Group ID`, `Topic ID`, `Author ID`, `Author name`, `Title`, `Body`, `Created at`)
- `polls.csv` — i sondaggi esportabili (`ID`, `Key`, `Group ID`, `Group name`, `Topic ID`, `Author ID`, `Author name`, `Title`, `Details`, `Poll type`, `Weighted voting`, `Anonymous`, `Hide results`, `Vote count cast`, `Vote count eligible`, `Opened at`, `Closing at`, `Closed at`, `Created at`)
- `stances.csv` — i singoli voti (`ID`, `Poll ID`, `Participant ID`, `Author name`, `Weight`, `Reason`, `Latest`, `Cast at`, `Created at`, `Updated at`)
- `outcomes.csv` — le conclusioni registrate dei sondaggi (`ID`, `Poll ID`, `Author ID`, `Statement`, `Created at`, `Updated at`)

`Topic ID` collega le righe che appartengono alla stessa conversazione tra `discussions.csv`, `polls.csv` e `comments.csv`. Poiché ogni tabella si trova in un proprio file CSV con una sola riga di intestazione, puoi aprire qualsiasi file direttamente in LibreOffice, Google Sheets, Numbers, Excel o uno script di analisi dati e ordinarlo o filtrarlo senza pulizia manuale.

<!-- translation-section: export-group-data-as-html -->

### Esporta i dati del gruppo come HTML

Seleziona **Esporta i dati del gruppo come HTML** per generare un singolo archivio HTML leggibile in background. Quando è pronto, Loomio ti invia per email un link per scaricarlo valido per una settimana. Puoi aprire il file offline in qualsiasi browser web.

<!-- translation-section: export-group-data-as-json -->

### Esporta i dati del gruppo come JSON

Usa il formato JSON per creare un backup completo o trasferire i dati del tuo gruppo su un server Loomio gestito da te. Loomio crea l'esportazione in background e ti invia per email un link per scaricarla valido per una settimana.

L'esportazione JSON include:

- Il gruppo, i suoi membri e le richieste di adesione
- Conversazioni, commenti, reazioni, tag, modelli, notifiche e record correlati dei gruppi inclusi
- Sondaggi, opzioni, voti e conclusioni; un sondaggio anonimo viene incluso solo dopo la sua chiusura
- I sottogruppi di cui fai parte
- I sottogruppi aperti, chiusi e visibili al gruppo principale quando esporti il loro gruppo principale come amministratore del gruppo principale, anche se non fai parte di quei sottogruppi
- Riferimenti ai file e alle immagini allegati ai contenuti inclusi

<!-- translation-section: what-group-exports-exclude -->

### Cosa escludono le esportazioni del gruppo

Per proteggere la privacy dei membri e l'integrità del voto, le esportazioni del gruppo (CSV, XLSX, HTML e JSON) non includono:

- I sottogruppi segreti di cui non fai parte, compresi i loro membri e contenuti
- I sottogruppi o i record eliminati o in attesa di eliminazione
- I sondaggi anonimi che non sono stati chiusi
- I voti o le conclusioni dei sondaggi aperti configurati per nascondere i risultati fino alla chiusura del voto (nelle esportazioni CSV, XLSX e HTML)
- I motivi di voto oscurati
- Le conversazioni dirette e i sondaggi che non appartengono al gruppo

<!-- translation-section: export-individual-poll -->

## Esporta un singolo sondaggio

Per esportare i risultati dettagliati e ogni voto di un singolo sondaggio, apri il menu delle azioni del sondaggio (`...`) e seleziona **Esporta risultati (XLSX)** o **Esporta risultati (CSV)**. Chiunque possa visualizzare il sondaggio può esportarlo una volta disponibili i risultati; i sondaggi configurati per nascondere i risultati fino alla chiusura del voto possono essere esportati solo dopo la chiusura.

**Esporta risultati (XLSX)** scarica immediatamente una singola cartella di lavoro `.xlsx` con tre schede ordinate:

- `Poll` — riepilogo chiave-valore dei metadati del sondaggio, dei conteggi di partecipazione, del contesto del gruppo e della conversazione, della conclusione e dell'URL
- `Options` — posizione in classifica di ogni opzione, conteggio dei voti, punteggio non ponderato, punteggio ponderato, percentuali e media
- `Votes` — una riga per ogni elettore con `voter_id`, `voter_name`, `member_title`, `delegate`, `vote_weight`, `created_at`, `updated_at`, `cast_at`, `none_of_the_above`, `reason`, `reason_format` e una colonna per ogni opzione del sondaggio (`cast_at` è vuoto per le persone invitate a votare che non hanno espresso un voto; i timestamp identificativi e i pesi di voto vengono omessi nei sondaggi anonimi)

**Esporta risultati (CSV)** scarica le stesse tre sezioni (`poll`, `poll_options`, `votes`) in un singolo file `.csv`.

Per le elezioni con voto singolo trasferibile (STV), puoi anche selezionare **Schede elettorali di esportazione (BLT)** dal menu delle azioni del sondaggio per scaricare i modelli delle schede in formato OpenSTV `.blt` per una verifica indipendente.

<!-- translation-section: print-thread-to-pdf -->

## Stampa una conversazione in PDF

Per conservare una copia di una singola conversazione nel tuo archivio, apri il suo menu delle azioni e seleziona **Stampa**. Loomio genera una pagina HTML con i commenti, i sondaggi, i voti, le conclusioni e la formattazione della conversazione. Usa lo strumento di stampa del tuo browser per stamparla o salvarla in PDF, oppure copia il contenuto in un altro documento.

![Azione Stampa per la discussione sulle bottiglie a rendere](discussion_print_discussion.png#width-90)

<!-- translation-section: import-your-group-data-on-another-loomio-server -->

## Importa i dati del tuo gruppo su un altro server Loomio

Questa sezione è rivolta agli amministratori che gestiscono un proprio server Loomio. Per le istruzioni di configurazione, consulta il [repository di Loomio](https://github.com/loomio/loomio).

1. Copia il file `.json` nella cartella `import` del container:

```sh
scp your-group-data.json username@some-domain.org:loomio-deploy/import
```

2. Apri la console Rails nel container in esecuzione:

```sh
docker exec -ti loomio-app rails console
```

3. Esegui il servizio di importazione:

```ruby
GroupExportService.import('/import/your-group-data.json')
```
