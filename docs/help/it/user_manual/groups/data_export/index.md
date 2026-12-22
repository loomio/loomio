---
title: Esportazione dei dati
source_revision: 5e8f23aec8033885137faf1f5e07a260b1dacce4
source_file: docs/help/en/user_manual/groups/data_export/index.md
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-22'
sections:
  introduction: 994b7a3a487231a6
  export-data: 1e1795ba0dc9676c
  export-group-data-as-csv: 4a803b2e44f0007b
  export-group-data-as-html: e3a2df469f63c1ca
  export-group-data-as-json: a08f1e1a5edff744
  import-your-group-data-on-another-loomio-server: 33d49c6c25be163b
  export-members-as-csv: b1e513c5000db570
  export-polls-as-csv: 2932610806bf37f7
  export-group-data-as-xlsx: '092b5c47c4f66482'
  what-group-exports-exclude: d63c9e2cd2a4d129
  export-individual-poll: 5d4a0c8236b802b9
generated:
  introduction: e20f97ea0a645738
  export-data: f02228c6731c44a7
  export-group-data-as-csv: 40d3bfdb6fb3c109
  export-group-data-as-html: 86229f28589b1b77
  export-group-data-as-json: 418d325a125a4d32
  import-your-group-data-on-another-loomio-server: 11477484a5548500
  export-members-as-csv: 15f06dd518daa87b
  export-polls-as-csv: f2b7d250e8c9f162
  export-group-data-as-xlsx: de18a12577c3df20
  what-group-exports-exclude: a6ba954d1f83be09
  export-individual-poll: 19dc122000973920
title_source: 29049648f87b87f5
title_generated: ea7bba9669375d58
---

<!-- translation-section: introduction -->

# Backup o esportazione dei dati del gruppo

<!-- seo-description: Esporta i membri e i sondaggi di un gruppo Loomio, archivi completi in XLSX e CSV, archivi HTML, backup JSON e risultati di singoli sondaggi. -->

Con l'esportazione dei dati del gruppo puoi:

- Verificare in un foglio di calcolo l'elenco dei membri del tuo gruppo, i ruoli, i titoli, lo stato di delegato e i pesi del voto.
- Esportare un registro delle decisioni con tutti i sondaggi e le conclusioni del tuo gruppo e dei sottogruppi.
- Archiviare o analizzare le conversazioni, i commenti, i sondaggi e i voti del tuo gruppo come cartella di lavoro XLSX, tabelle CSV separate o archivio HTML.
- Esportare i risultati di un singolo sondaggio in formato XLSX, CSV o BLT.
- [Stampare o salvare una conversazione in PDF o Markdown](/en/user_manual/discussions/using_discussions#print) per conservarne una copia.
- Trasferire il tuo gruppo, compresi i suoi utenti, le conversazioni, i sondaggi e i file, su un altro server Loomio.

Puoi usare questa funzione per passare dal servizio di hosting di Loomio a un [server gestito da te](https://github.com/loomio/loomio). Se gestisci un tuo server e vuoi passare all'hosting gestito da Loomio negli Stati Uniti, nell'Unione europea o in Australia, [contattaci](/contact).

[Contattaci](/contact) se vuoi trasferire un gruppo da loomio.com a un servizio regionale (loomio.eu per l'Europa o loomio.nz per l'Australia e la Nuova Zelanda).

<!-- translation-section: export-data -->

## Esporta i dati del gruppo

Solo un amministratore del gruppo può esportare i dati del gruppo. Apri **Configurazione** nella pagina del gruppo e seleziona **Esporta i dati del gruppo**.

![Pagina Esporta i dati del gruppo con le opzioni di download in CSV, XLSX, HTML e JSON](group_export_group_data.png)

Loomio prepara le esportazioni del gruppo in background e ti invia per email un link di download quando il file è pronto. I link restano attivi per una settimana.

| Formato | Output | Ideale per |
| --- | --- | --- |
| **Membri (CSV)** | Singolo file `.csv` | Verificare membri, ruoli, titoli, delegati e pesi del voto prima di un voto o di un'assemblea generale |
| **Sondaggi (CSV)** | Singolo file `.csv` | Consultare un registro delle decisioni con sondaggi, conteggi di partecipazione, impostazioni e conclusioni |
| **Tutti i dati del gruppo (XLSX)** | Singola cartella di lavoro `.xlsx` (7 schede) | Aprire tutte le tabelle del gruppo in LibreOffice, Google Sheets, Numbers o Excel senza decomprimere file |
| **Tutti i dati del gruppo (CSV zip)** | Archivio `.zip` con un file `.csv` per tabella | Analizzare l'intera cronologia del gruppo in script o fogli di calcolo senza limiti di lunghezza delle celle |
| **HTML (zip)** | Archivio `.zip` di pagine `.html` collegate | Esplorare offline in un browser web il tuo gruppo, i sottogruppi, le conversazioni, i sondaggi e i membri o stampare le pagine |
| **JSON** | Singolo file `.json` | Trasferire il tuo gruppo su un server Loomio gestito da te o creare un backup completo |

<!-- translation-section: export-members-as-csv -->

### Esporta i membri come CSV

Seleziona **Esporta i membri come CSV** per generare un singolo file `.csv` che elenca ogni adesione attiva nel gruppo e negli eventuali sottogruppi inclusi, con una riga per membro per ciascun gruppo. Quando è pronto, Loomio ti invia per email un link di download valido per una settimana.

Colonne incluse:

- `Group ID` e `Group name`
- `User ID`, `User name` e `User email`
- `Admin` e `Moderator`
- `Title`
- `Delegate`
- `Vote weight`
- `Created at` e `Accepted at`

Questa esportazione è utile quando prepari un'elezione o un [voto ponderato](/en/user_manual/polls/weighted_voting) e vuoi verificare lo stato di delegato, il ruolo e il peso del voto di ciascuno in un foglio di calcolo prima di aprire il sondaggio.

<!-- translation-section: export-polls-as-csv -->

### Esporta i sondaggi come CSV

Seleziona **Esporta i sondaggi come CSV** per generare un singolo registro delle decisioni in formato `.csv` che include tutti i sondaggi esportabili del gruppo e degli eventuali sottogruppi inclusi. Quando è pronto, Loomio ti invia per email un link di download valido per una settimana.

Colonne incluse:

- `ID`, `Key`, `Group ID`, `Group name` e `Topic ID`
- `Title`, `Poll type`, `Author ID` e `Author name`
- `Opened at`, `Closing at` e `Closed at`
- `Vote count cast` e `Vote count eligible`
- `Weighted voting`, `Anonymous` e `Hide results`
- `Outcome statement` e `Poll URL`

Se un sondaggio nasconde i risultati fino alla chiusura del voto ed è ancora aperto, `Outcome statement` viene lasciato vuoto finché il sondaggio non si chiude. I sondaggi anonimi aperti vengono omessi fino alla loro chiusura.

<!-- translation-section: export-group-data-as-xlsx -->

### Esporta tutti i dati del gruppo come XLSX

Seleziona **Esporta tutti i dati del gruppo come XLSX** per generare in background una singola cartella di lavoro `.xlsx`. Quando è pronta, Loomio ti invia per email un link di download valido per una settimana.

La cartella di lavoro contiene sette schede (`Groups`, `Memberships`, `Discussions`, `Comments`, `Polls`, `Stances` e `Outcomes`) con le stesse colonne dell'esportazione CSV zip, righe di intestazione bloccate in grassetto e celle di testo scritte in modo sicuro affinché il testo degli utenti non venga mai interpretato come formula. Poiché il formato XLSX limita le singole celle a 32.767 caratteri, i contenuti molto lunghi vengono troncati in `.xlsx`; usa l'esportazione CSV zip o JSON quando hai bisogno del testo completo senza troncamenti.

<!-- translation-section: export-group-data-as-csv -->

### Esporta tutti i dati del gruppo come CSV (zip)

Seleziona **Esporta tutti i dati del gruppo come CSV (zip)** per preparare un'esportazione in background. Al termine, Loomio ti invia per email un link (valido per una settimana) per scaricare un archivio `.zip` contenente un file `.csv` separato per ciascuna tabella:

- `groups.csv` — il gruppo e i sottogruppi inclusi (`ID`, `Key`, `Name`, `Description`, `Created at`)
- `memberships.csv` — le adesioni attive nei gruppi inclusi, con le stesse colonne di **Esporta i membri come CSV**
- `discussions.csv` — le conversazioni di discussione conservate (`ID`, `Group ID`, `Group name`, `Topic ID`, `Author ID`, `Author name`, `Title`, `Description`, `Created at`); i sondaggi autonomi compaiono in `polls.csv` anziché qui
- `comments.csv` — i commenti conservati (`ID`, `Group ID`, `Topic ID`, `Author ID`, `Author name`, `Title`, `Body`, `Created at`)
- `polls.csv` — i sondaggi esportabili (`ID`, `Key`, `Group ID`, `Group name`, `Topic ID`, `Author ID`, `Author name`, `Title`, `Details`, `Poll type`, `Weighted voting`, `Anonymous`, `Hide results`, `Vote count cast`, `Vote count eligible`, `Opened at`, `Closing at`, `Closed at`, `Created at`)
- `stances.csv` — i singoli voti (`ID`, `Poll ID`, `Participant ID`, `Author name`, `Weight`, `Reason`, `Latest`, `Cast at`, `Created at`, `Updated at`)
- `outcomes.csv` — le conclusioni registrate dei sondaggi (`ID`, `Poll ID`, `Author ID`, `Statement`, `Created at`, `Updated at`)

`Topic ID` collega le righe appartenenti alla stessa conversazione tra `discussions.csv`, `polls.csv` e `comments.csv`. Poiché ogni tabella si trova nel proprio file CSV con una sola riga di intestazione, puoi aprire qualsiasi file direttamente in LibreOffice, Google Sheets, Numbers, Excel o in uno script di analisi dati e ordinarlo o filtrarlo senza pulizia manuale.

<!-- translation-section: export-group-data-as-html -->

### Esporta l'archivio del gruppo come HTML (zip)

Seleziona **Esporta i dati del gruppo come HTML** per generare in background un archivio HTML navigabile offline del tuo gruppo. Quando è pronto, Loomio ti invia per email un link di download valido per una settimana.

Decomprimi il file scaricato e apri `index.html` in qualsiasi browser web. L'archivio rispecchia il layout del tuo gruppo con pagine collegate per:

- Il gruppo principale e ogni sottogruppo incluso, con schede e filtri in tempo reale per **Conversazioni**, **Sondaggi**, **Membri** e **Sottogruppi**
- Ogni conversazione della discussione conservata (`threads/`), inclusi il flusso completo delle attività senza paginazione, i commenti, i risultati dei sondaggi incorporati e i link a ciascun sondaggio
- Ogni sondaggio esportabile (`polls/`), con regole di voto, risultati, conclusioni, singoli voti e motivi (per i sondaggi non anonimi) e commenti sui sondaggi autonomi

Le pagine dell'archivio usano lo stesso layout stampabile che ottieni scegliendo **Stampa** su una conversazione o un sondaggio in Loomio. Gli indirizzi email dei membri sono omessi dall'elenco dei membri.

<!-- translation-section: export-group-data-as-json -->

### Esporta i dati del gruppo in formato JSON

Usa il formato JSON per creare un backup completo o trasferire i dati del tuo gruppo su un server Loomio gestito da te. Loomio prepara l'esportazione in background e ti invia per email un link di download valido per una settimana.

L'esportazione JSON include:

- Il gruppo, i suoi membri e le richieste di adesione
- Conversazioni, commenti, reazioni, tag, modelli, notifiche e record correlati dei gruppi inclusi
- Sondaggi, opzioni, voti e conclusioni; un sondaggio anonimo viene incluso solo dopo la sua chiusura
- I sottogruppi di cui fai parte
- I sottogruppi aperti, chiusi e visibili al gruppo principale quando esporti il loro gruppo principale come amministratore del gruppo principale, anche se non fai parte di quei sottogruppi
- Riferimenti ai file e alle immagini allegati ai contenuti inclusi

<!-- translation-section: what-group-exports-exclude -->

### Cosa escludono le esportazioni del gruppo

Per tutelare la privacy dei membri e l'integrità del voto, le esportazioni del gruppo (CSV, XLSX, HTML e JSON) non includono:

- I sottogruppi segreti di cui non fai parte, compresi i loro membri e contenuti
- I sottogruppi o i record eliminati o in attesa di eliminazione
- I sondaggi anonimi che non sono stati chiusi
- I voti o le conclusioni dei sondaggi aperti configurati per nascondere i risultati fino alla chiusura del voto (nelle esportazioni CSV, XLSX e HTML)
- I motivi dei voti oscurati
- Le conversazioni dirette e i sondaggi che non appartengono al gruppo

<!-- translation-section: export-individual-poll -->

## Esporta un singolo sondaggio

Per esportare i risultati dettagliati e ogni voto di un singolo sondaggio, apri il menu delle azioni del sondaggio (`...`) e seleziona **Stampa**, **Esporta risultati (XLSX)** o **Esporta risultati (CSV)**. Chiunque possa visualizzare il sondaggio può stamparlo e chiunque possa visualizzarlo può esportare in XLSX o CSV non appena i risultati sono disponibili; i sondaggi impostati per nascondere i risultati fino alla chiusura del voto nascondono risultati e voti fino alla chiusura.

**Esporta risultati (XLSX)** scarica immediatamente una singola cartella di lavoro `.xlsx` con tre schede ordinate:

- `Poll` — riepilogo chiave-valore dei metadati del sondaggio, dei conteggi di partecipazione, del contesto del gruppo e della conversazione, della conclusione e dell'URL
- `Options` — posizione in classifica, numero di voti, punteggio non ponderato, punteggio ponderato, percentuali e media di ciascuna opzione
- `Votes` — una riga per elettore con `voter_id`, `voter_name`, `member_title`, `delegate`, `vote_weight`, `created_at`, `updated_at`, `cast_at`, `none_of_the_above`, `reason`, `reason_format` e una colonna per ciascuna opzione del sondaggio (`cast_at` è vuoto per le persone invitate a votare che non hanno espresso un voto; nei sondaggi anonimi i timestamp identificativi e i pesi del voto vengono omessi)

**Esporta risultati (CSV)** scarica le stesse tre sezioni (`poll`, `poll_options`, `votes`) in un singolo file `.csv`.

Per le elezioni con voto singolo trasferibile (STV), puoi anche selezionare **Schede elettorali di esportazione (BLT)** dal menu delle azioni del sondaggio per scaricare le schede in formato OpenSTV `.blt` per una verifica indipendente.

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
