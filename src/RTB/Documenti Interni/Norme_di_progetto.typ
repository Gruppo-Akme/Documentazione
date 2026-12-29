#import "../../Templates/templateDocumentiGenerici.typ": report, gloss

#let url-valutazione = "https://gruppo-akme.github.io/Documentazione/output/Candidatura/Valutazione%20Capitolati.pdf"
#let url-preventivo = "https://gruppo-akme.github.io/Documentazione/output/Candidatura/preventivo_costi.pdf"
#let url-sito = "https://gruppo-akme.github.io/Documentazione/website/"
#let url-repo = "https://github.com/Gruppo-Akme/Documentazione"
#let url-capitolato_ = "https://www.math.unipd.it/~tullio/IS-1/2026/Progetto/C7-SD.pdf"
#let url-ApprISO_IEC_IEEEG_12207_1995 = "https://www.math.unipd.it/~tullio/IS-1/2009/Approfondimenti/ISO_12207-1995.pdf"
#let url-Standard_ISO_IEC_9126 = "https://en.wikipedia.org/wiki/ISO/IEC_9126"
#let url-Gloss = "https://gruppo-akme.github.io/Documentazione/website/glossary.html"
#let url-presentazione = "https://gruppo-akme.github.io/Documentazione/output/Candidatura/Lettera_di_presentazione.pdf"
#let url-presentazione-RTB = "manca"
#let url-analisi_requisiti = "manca"
#let url-piano_progetto = "manca"
#let url-piano_qualifica = "manca"
#let url-templateDiarioDiBordo = "https://canva.link/hbcmth8yheox1ep"
#let url-templateDocumentiGenerici = "https://github.com/Gruppo-Akme/Documentazione/blob/main/src/Templates/templateDocumentiGenerici.typ"
#let url-templateLettera = "https://github.com/Gruppo-Akme/Documentazione/blob/main/src/Templates/templateLettera.typ"
#let url-templateVerbali = "https://github.com/Gruppo-Akme/Documentazione/blob/main/src/Templates/templateVerbali.typ"

#show outline: it => { 
  if it.depth == 4 { 
      it 
    } else { 
      let args = it.fields() 
      args.depth = 4 
      outline(..args) 
    } 
  }

#set heading(numbering: "1.1")

#show: report.with(
  titolo: "Norme di progetto",
  tipo-documento: "RTB - Documento interno",
  stato: "Bozza",
  versione: "0.5.0",
  registro-modifiche: (
    ("0.5.0", "29/12/2026", "DaXin Chen", "-", "Completamento capitolo 3 (Verifica e Validazione) e stesura capitolo 4 (Processi organizzativi)"),
    ("0.4.0", "04/12/2026", "Roberto Piovesan", "Mattia Cadamuro", "Aggiornamento ruolo verificatore e Responsabile nella documentazione, paragrafo 3.15"),
    ("0.3.1", "20/11/2026", "Mattia Cadamuro", "Marco Giacon", "Correzione paragrafo 3.1.3.1 e 3.1.3.3"),
    ("0.3.0", "19/11/2026", "Mattia Cadamuro", "Marco Giacon", "Aggiunta capitolo 3 e indici di 3° e 4° profondità"),
    ("0.2.0", "12/11/2026", "Mattia Cadamuro", "Marco Giacon", "Aggiunta capitolo 2 e aggiunta link"),
    ("0.1.0", "10/11/2026", "Mattia Cadamuro", "Marco Giacon", "Creazione e prima stesura documento"),
  ),
  verificatore-interno: "",
  left-signature: "",
)

// Capitoli: grassetto, senza puntini, più spazio sopra
#show outline.entry.where(level: 1): set block(above: 1.2em)
#show outline.entry.where(level: 1): set text(weight: "bold")
#show outline.entry.where(level: 1): set outline.entry(fill: none)

= *Introduzione*
== Scopo del documento
Lo scopo di questo documento è definire il Way of working#super[G] adottato dal gruppo per la gestione del progetto didattico. Il testo descrive l'insieme ordinato di attività e processi di ciclo di vita scelti per soddisfare gli obiettivi prefissati, puntando sempre alla massima efficienza ed efficacia collaborativa. 

Il documento stabilisce incrementalmente le procedure di lavoro, adattando i processi standard alle necessità del gruppo, definendo l'allocazione delle risorse e la pianificazione delle scadenze. Trattandosi di un documento incrementale, subirà aggiornamenti continui parallelamente all'avanzamento del progetto, basandosi sui risultati delle retrospettive di periodo.

== Scopo del prodotto
Il prodotto da realizzare, descritto nel #link(url-capitolato_)[Capitolato#super[G] C7], è SmartDashboard#super[G]. Consiste in una piattaforma di Business Intelligence#super[G] self-service potenziata dall'Intelligenza Artificiale.

L'obiettivo è svincolare i dati aziendali dai sistemi ERP#super[G], rendendoli direttamente fruibili per l'analisi da parte dei decisori aziendali senza richiedere il costante intervento del reparto IT. La piattaforma permetterà agli utenti di costruire dashboard interattive tramite una web app responsive. Il fulcro innovativo del sistema sarà il layer AI integrato, capace di generare visualizzazioni grafiche e fornire insight automatici elaborando richieste poste in linguaggio naturale.

== Glossario#super[G]
La stesura della documentazione e la scrittura del codice richiedono l'uso di una terminologia precisa e condivisa. Al fine di evitare incomprensioni o ambiguità di dominio, il gruppo ha raccolto i termini tecnici e gli acronimi all'interno del documento glossario. 

Per rendere immediata l'individuazione di tali termini, ogni parola afferente al glossario è contrassegnata all'interno del testo aggiungendo una lettera "G" ad apice, tramite l'apposita formattazione tipografica: parola#super[G].

== Riferimenti

=== Riferimenti normativi
- Capitolato d'appalto C7: Ergon - SmartDashboard\
  #link(url-capitolato_)

=== Riferimenti informativi
- Standard ISO/IEC 9126\
  #link(url-Standard_ISO_IEC_9126)
- Standard ISO/IEC 12207:1995\
  #link(url-ApprISO_IEC_IEEEG_12207_1995)
- Glossario\
  #link(url-Gloss)

= *Processi primari*
I processi primari definiti dallo standard *ISO/IEC 12207:1995* racchiudono le attività principali del Ciclo di vita#super[G] del software: acquisizione, fornitura, sviluppo, operazione e manutenzione. Il loro scopo è garantire che i prodotti realizzati rispettino i requisiti e gli obiettivi di qualità prefissati.

Nel contesto del progetto didattico, il gruppo applica i seguenti processi primari:
- #link(<processo-fornitura>)[*Fornitura*]
- #link(<processo-sviluppo>)[*Sviluppo*]

== Fornitura <processo-fornitura>
Il processo di *fornitura* comprende le attività necessarie per pianificare, realizzare e consegnare il prodotto software richiesto. Include l'analisi della domanda del cliente, la definizione degli accordi di fornitura, la pianificazione temporale ed economica delle attività, il controllo dell'avanzamento e il rilascio finale.

L'obiettivo è assicurare che la piattaforma *SmartDashboard* venga sviluppata in modo controllato, tracciabile e conforme alle aspettative dell'azienda proponente *Ergon Informatica S.r.l.* e dei committenti.

=== Strumenti a supporto
Per la gestione interna della fornitura il gruppo utilizza:
- *GitHub#super[G]*: infrastruttura per il controllo di versione e la gestione delle repository di progetto:
  - *GitHub Issues#super[G]*: per suddividere le attività del backlog in compiti atomici assegnabili ai singoli membri e per segnalare eventuali anomalie;
  - *GitHub Projects#super[G]*: per visualizzare lo stato di avanzamento dei compiti tramite bacheca Kanban e diagrammi di Gantt;
- *WhatsApp#super[G]*: per le comunicazioni rapide e asincrone tra i componenti del gruppo;
- *Discord#super[G]*: per lo svolgimento delle riunioni interne da remoto.

Per le comunicazioni e gli incontri con l'azienda proponente vengono impiegati:
- *Gmail*: per le comunicazioni formali e l'invio di documentazione all'azienda tramite l'indirizzo del gruppo (`akmeswe@gmail.com`);
- *Microsoft Teams* / *Zoom*: per gli incontri periodici di allineamento e le sessioni di chiarimento da remoto con i referenti aziendali;
- *Telegram*: per le comunicazioni rapide con l'azienda.

=== Attività previste 
Il processo di fornitura si articola nelle seguenti attività:
- *Inizializzazione*: analisi dei requisiti esposti nel *Capitolato C7* per valutare la fattibilità tecnica ed economica del progetto e individuare i punti da approfondire con la proponente;
- *Preparazione della risposta*: elaborazione della proposta formale di candidatura, comprensiva della stima delle ore produttive necessarie e dei relativi costi;
- *Contrattazione*: confronto con la proponente e i committenti per definire gli obiettivi e giungere all'aggiudicazione dell'appalto;
- *Pianificazione*: suddivisione del tempo di calendario in una successione di periodi brevi (sprint) e individuazione a ritroso delle milestone di progetto. Per ciascun periodo viene calcolato il preventivo delle risorse necessarie, allocando i compiti ai ruoli in base alle disponibilità effettive;
- *Esecuzione e controllo*: realizzazione delle baseline previste per soddisfare le milestone fissate. L'avanzamento viene monitorato regolarmente a fine periodo tramite il consuntivo di periodo (quantitativo) e la retrospettiva (qualitativa), aggiornando di conseguenza la pianificazione futura con il preventivo a finire;
- *Revisione e valutazione*: coordinamento costante con *Ergon* attraverso incontri di allineamento ogni 15 giorni per mostrare lo stato di avanzamento, discutere le difficoltà emerse e riesaminare le priorità, affiancato dalle attività interne di verifica e validazione;
- *Consegna e completamento*: rilascio del prodotto software completo e della relativa documentazione finale nei tempi stabiliti.

=== Documentazione fornita
Di seguito viene elencata la documentazione prodotta da *Akme Group* e destinata alla proponente *Ergon Informatica S.r.l.* e ai committenti *Prof. Tullio Vardanega* e *Prof. Riccardo Cardin*.

==== Valutazione dei capitolati
La #link(url-valutazione)[Valutazione dei capitolati] è un documento che raccoglie l'analisi effettuata dal gruppo su tutti i capitolati proposti, evidenziandone aspetti positivi, criticità e le motivazioni che hanno portato alla scelta del capitolato *C7*.

==== Preventivo#super[G] dei costi
Il #link(url-preventivo)[Preventivo dei costi] è un documento con cui il gruppo formalizza la pianificazione economica e oraria del progetto, specificando il monte ore per ciascun componente, la ripartizione dei ruoli, il criterio di rotazione adottato e il preventivo complessivo dei costi.

==== Lettera di presentazione
La #link(url-presentazione)[Lettera di presentazione] è un documento con cui *Akme Group* si candida formalmente alla realizzazione del *Capitolato C7* proposto da *Ergon Informatica S.r.l.*.

==== Lettera di presentazione RTB
La #link(url-presentazione-RTB)[Lettera di Presentazione RTB] è un documento con cui il gruppo presenta il lavoro svolto per richiedere l'accesso alle revisioni ufficiali legate alle baseline di progetto: la *Requirements and Technology Baseline#super[G]* (RTB#super[G]) e la *Product Baseline* (PB).

==== Analisi dei Requisiti
L'#link(url-analisi_requisiti)[Analisi dei requisiti] è un documento che definisce in modo strutturato i Casi d'uso#super[G] e i requisiti (obbligatori, desiderabili e opzionali) individuati per la piattaforma *SmartDashboard*, mantenendone il tracciamento.

==== Piano di Progetto
Il #link(url-piano_progetto)[Piano di progetto] è un documento che traccia la pianificazione e l'andamento del progetto lungo i vari sprint. Contiene l'analisi dei rischi, le attività pianificate, il preventivo, il consuntivo di periodo, il preventivo a finire e gli esiti delle retrospettive.

==== Piano di Qualifica
Il #link(url-piano_qualifica)[Piano di qualifica] è un documento che raccoglie le strategie di verifica e validazione adottate dal gruppo, le soglie fissate per le metriche di processo e di prodotto, il cruscotto delle misurazioni rilevate a ogni sprint e il resoconto dei test effettuati.

==== Norme di Progetto
Il presente documento, destinato a formalizzare il Way of Working del gruppo, gli strumenti impiegati, le procedure operative e le convenzioni adottate per la stesura di codice e documentazione.

==== Glossario
Il #link(url-Gloss)[Glossario] è un documento che raccoglie e definisce i termini tecnici, di dominio e gli acronimi utilizzati nella documentazione di progetto, garantendo un riferimento univoco per evitare ambiguità.

==== Verbali interni
Resoconti formali delle riunioni svolte tra i soli componenti del gruppo, in cui vengono registrate le discussioni e le decisioni prese.
Possono essere consultati sull'apposito #link(url-sito)[sito web] del gruppo.

==== Verbali esterni
Resoconti formali degli incontri svolti con i referenti dell'azienda proponente *Ergon Informatica S.r.l.*, validati e controfirmati dal referente aziendale.
Possono essere consultati sull'apposito #link(url-sito)[sito web] del gruppo.

== Sviluppo <processo-sviluppo>
Il processo di *sviluppo* comprende tutte le attività tecniche volte alla realizzazione del sistema software *SmartDashboard*. Include l'analisi dei requisiti, la progettazione architetturale e di dettaglio, la codifica, l'integrazione delle componenti e i relativi test.

=== Strumenti a supporto
- *Python#super[G]* (con librerie *Polars#super[G]* / *Pandas#super[G]*): per lo sviluppo delle procedure ETL#super[G] di estrazione e trasformazione dei dati provenienti dal gestionale ERP;
- *PostgreSQL#super[G]*: come database relazionale per il Raw Data Store#super[G], destinato a mantenere una copia fedele e storicizzata dei dati grezzi;
- *DuckDB#super[G]*: come motore analitico OLAP#super[G] colonnare per il Data Warehouse#super[G], strutturato secondo un modello dimensionale (star schema);
- *Angular#super[G]* e *TypeScript#super[G]*: per lo sviluppo della web app responsive, del costruttore di dashboard self-service e della libreria di widget;
- *Visual Studio Code#super[G]*: come ambiente di sviluppo (IDE#super[G]) per la scrittura del codice;
- *StarUML#super[G]*: per la realizzazione dei diagrammi dei casi d'uso e dei diagrammi architetturali UML#super[G].

=== Attività previste
Il processo di sviluppo prevede le seguenti attività:
- *Implementazione del processo*: definizione dell'approccio di sviluppo incrementale, articolato in fasi progressive (dalla piattaforma BI end-to-end fino all'integrazione ed estensione del layer AI);
- *Analisi dei requisiti di sistema*: individuazione delle esigenze degli utenti finali (direzione, vendite, logistica) e definizione delle funzionalità attese dal sistema complessivo;
- *Progettazione dell'architettura di sistema*: definizione dell'architettura di alto livello, mantenendo la separazione logica tra Raw Data Store, Data Warehouse e App;
- *Analisi dei requisiti software*: specifica puntuale dei requisiti funzionali, non funzionali, di dominio e di vincolo per ciascuna componente software, inclusi i controlli di coerenza e i guardrail per il layer AI;
- *Progettazione dell'architettura software*: traduzione dei requisiti in una struttura modulare che definisca componenti, schemi dati, API REST#super[G] e interfacce di comunicazione con l'LLM#super[G];
- *Progettazione dettagliata del software*: definizione di dettaglio dei singoli moduli e delle unità software prima della loro implementazione;
- *Codifica e test del software*: scrittura del codice sorgente delle singole unità software ed esecuzione dei relativi test di unità per verificarne il funzionamento in isolamento;
- *Integrazione del software*: assemblaggio progressivo dei moduli sviluppati (pipeline dati, backend, frontend e assistente AI) verificandone la corretta interazione;
- *Test di qualificazione del software*: esecuzione dei test per verificare che il software soddisfi i requisiti specificati, inclusi i test di regressione al variare dei prompt o del modello AI;
- *Integrazione di sistema*: composizione di tutte le componenti software e dei database nell'ambiente di esecuzione completo;
- *Test di qualificazione del sistema*: verifica della conformità dell'intero sistema rispetto a quanto definito nell'Analisi dei Requisiti;
- *Installazione del software*: predisposizione del prodotto software per l'esecuzione nell'ambiente operativo;
- *Supporto all'accettazione del software*: affiancamento al committente e alla proponente durante i test di accettazione finali.

In relazione alle due baseline principali del progetto didattico, il gruppo concentra nella fase *RTB* l'*analisi dei requisiti* e la realizzazione del *Proof of Concept* (PoC#super[G]) per validare la fattibilità tecnologica. Nella successiva fase *PB* vengono invece approfondite la *progettazione dell'architettura software*, la *progettazione dettagliata* e la *codifica* del prodotto finale.

=== Analisi dei Requisiti
L'attività di *analisi dei requisiti* ha l'obiettivo di raccogliere, analizzare e formalizzare le richieste dell'azienda proponente emerse dal *Capitolato C7* e dagli incontri periodici, traducendole in requisiti non ambigui e verificabili.

L'esito di questa attività è raccolto nel documento di Analisi dei Requisiti, che descrive gli attori coinvolti, i casi d'uso individuati e la tabella di tracciamento dei requisiti.

==== Casi d'uso
I casi d'uso seguono la convenzione di nomenclatura:
#align(center)[
  *`UC[Primario].[Secondario]`*
]
dove:
- *`UC`* è l'acronimo di _Use Case_ (caso d'uso);
- *`[Primario]`* è un codice numerico progressivo che identifica univocamente il caso d'uso principale;
- *`[Secondario]`* è un codice numerico progressivo opzionale che identifica un sotto-caso o uno scenario alternativo legato al caso primario.

Ogni caso d'uso è accompagnato da titolo, attori principali e secondari, precondizioni, postcondizioni, scenario principale ed eventuali estensioni o inclusioni.

==== Requisiti
I requisiti sono identificati univocamente tramite il formato:
#align(center)[
  *`R[Tipologia]-[Codice]-[Priorità]`*
]
dove:
- *`R`* indica il termine requisito;
- *`[Tipologia]`* specifica la categoria del requisito tra:
  - *`F`*: Funzionale;
  - *`NF`*: Non Funzionale (o di qualità);
  - *`D`*: di Dominio;
  - *`V`*: di Vincolo;
- *`[Codice]`* è un identificativo numerico gerarchico e progressivo all'interno della specifica tipologia;
- *`[Priorità]`* indica il livello di importanza concordato per il requisito:
  - *`Obb`*: Obbligatorio, indispensabile per il funzionamento base del sistema;
  - *`Des`*: Desiderabile, non strettamente necessario ma a valore aggiunto riconosciuto;
  - *`Opt`*: Opzionale, implementabile qualora le risorse residue lo consentano.

=== Codifica
L'attività di *codifica*, affidata ai programmatori, traduce le scelte progettuali in codice sorgente funzionante. Per garantire la manutenibilità del software e agevolare il lavoro dei verificatori, il gruppo adotta convenzioni stilistiche uniformi per i linguaggi impiegati.

==== Stile di codifica TypeScript
Per lo sviluppo del frontend e dei componenti della web app in *TypeScript*, il gruppo stabilisce le seguenti convenzioni di nomenclatura:
- *File*: formato `kebab-case`, indicando il ruolo del file nel suffisso (es. `dashboard-grid.component.ts`, `ai-assistant.service.ts`);
- *Classi, Interfacce e Tipi*: formato `PascalCase` (es. `WidgetConfig`, `KpiCardComponent`);
- *Variabili, Proprietà e Metodi*: formato `camelCase` (es. `fetchChartData`, `activeFilters`);
- *Costanti*: formato `UPPER_SNAKE_CASE` per i valori immutabili globali o di configurazione (es. `MAX_QUERY_ROWS`).

==== Stile di codifica Python
Per lo sviluppo delle pipeline ETL, del backend e dell'integrazione con *DuckDB* e il layer AI in *Python*, il gruppo fa riferimento allo standard *PEP 8*, adottando le seguenti convenzioni:
- *File, Moduli e Package*: formato `snake_case` con nomi brevi e descrittivi (es. `etl_pipeline.py`, `duckdb_connector.py`);
- *Classi ed Eccezioni*: formato `PascalCase` (es. `StarSchemaBuilder`, `QueryValidationError`);
- *Funzioni, Metodi e Variabili*: formato `snake_case` (es. `validate_sql_query`, `raw_data_df`);
- *Costanti*: formato `UPPER_SNAKE_CASE` definite a livello di modulo (es. `DEFAULT_TIMEOUT_SECONDS`).

= *Processi di supporto*
Tra i processi di supporto applicati nel progetto si distinguono:
- #link(<processo-documentazione>)[*Documentazione*]
- #link(<gestione-configurazioni>)[*Gestione delle configurazioni*]
- #link(<accertamento-qualita>)[*Accertamento della qualità*]
- #link(<processo-verifica>)[*Verifica*]
- #link(<processo-validazione>)[*Validazione*]

== Documentazione <processo-documentazione>
Il processo di produzione della documentazione consente di tracciare e storicizzare le decisioni prese da *Akme Group*, permettendo a tutti i membri di rimanere allineati in modalità asincrona sulle scelte architetturali, tecnologiche e sull'organizzazione del lavoro.

Una decisione viene documentata esclusivamente se si traduce in un'azione tracciabile e concreta, con un impatto sul ciclo di vita della piattaforma software.

Il processo copre la pianificazione, la progettazione, lo sviluppo e la modifica dei documenti necessari al gruppo per mantenere una metodologia condivisa, oltre a quelli richiesti dall'azienda proponente *Ergon Informatica S.r.l.* e dai committenti per valutare regolarmente l'avanzamento dei lavori su *SmartDashboard*.

=== Strumenti a supporto 
- *Typst#super[G]*: sistema di composizione tipografica digitale adottato per redigere documenti tramite un linguaggio di markup pulito. Offre un sistema di scripting e templating nativo che semplifica la gestione della formattazione dinamica e un caricamento in tempo reale utile per accelerare la stesura dei testi.
- *GitHub*: infrastruttura centrale per il versionamento del codice sorgente della documentazione.
  - *GitHub Issues*: impiegate per assegnare i task di redazione e tracciare le necessità di aggiornamento dei documenti.
  - *GitHub Projects*: utilizzato per visualizzare tramite board Kanban lo stato di avanzamento delle attività di scrittura.
  - *GitHub Pages#super[G]*: servizio per l'hosting e la pubblicazione automatizzata della documentazione stabile tramite il sito web di progetto.
- *Discord*: per il confronto sincrono e le chiamate di allineamento organizzativo durante le fasi di scrittura collettiva.

=== Attività previste
Le attività previste per la gestione documentale si suddividono in:
- *Produzione*: copre le procedure di stesura e verifica applicate dal gruppo, descritte nella @doc-produzione;
- *Manutenzione*: stabilisce i flussi per l'aggiornamento e la correzione di un documento già rilasciato (stato *Verificato*), dettagliate nella @doc-manutenzione.

=== Caratteristiche e struttura dei documenti
Ogni tipologia di documento possiede peculiarità strutturali legate alla propria funzione. Per garantire un'identità visiva coerente ed eliminare le tempistiche di formattazione manuale, il gruppo impiega specifici template Typst.

Tutti i documenti formali (ad eccezione dei diari di bordo) dispongono di un frontespizio contenente:
- Il logo dell'Università di Padova e il logo del gruppo *Akme Group*;
- Il titolo del documento;
- L'identificativo di versione e lo stato di avanzamento (dettagliato nella @doc-stato);
- L'elenco dei destinatari all'interno della voce "Distribuzione".

Le pagine successive includono il *Registro delle modifiche*, una tabella dove ogni riga traccia:
- Il codice della *Versione* rilasciata (vd. @doc-versionamento);
- La *Data* di stesura o verifica;
- Il nome dell'*Autore* (o degli autori) delle modifiche;
- Il nome del *Verificatore#super[G]* che ha controllato il documento;
- Una sintetica *Descrizione* dei cambiamenti apportati.

A seguire figura l'indice del documento e, posizionata nell'ultima pagina, la firma del revisore interno.

==== Documenti incrementali
I documenti come le _Norme di Progetto_, il _Piano di Qualifica_ e il _Piano di Progetto_ possiedono natura *incrementale*, espandendosi parallelamente all'avanzamento tecnologico e organizzativo del progetto. Nelle fasi iniziali, alcune sezioni risultano inevitabilmente incomplete in quanto legate a concetti e metriche non ancora definiti.
Il gruppo considera una versione pubblicabile come stabile e idonea alla fase di pull request (PR) quando le sezioni effettivamente compilate risultano complete e sottoposte a verifica incrociata (vd. @doc-verifica), ignorando temporaneamente le porzioni vuote.

==== Verbali <caratteristiche-struttura-verbali>
I verbali si basano su una variante del frontespizio principale a cui viene aggiunto:
- L'orario di svolgimento della riunione.
- L'elenco formale dei *partecipanti*.
- L'*ordine del giorno*, riportato in forma di elenco numerato;

La struttura interna si suddivide in:
- *Introduzione*: riporta la data, la fascia oraria, la piattaforma e l'obiettivo generale dell'incontro;
- *Resoconto*: suddiviso in sottosezioni dedicate ciascuna a un punto specifico dell'ordine del giorno;
- *Decisioni e attività*: contiene la tabella formale degli *Action Items* assegnati per lo sprint successivo (con ID, Azione, Incaricato, Scadenza e link alla Issue#super[G] su GitHub).
Il file di riferimento per l'impaginazione è #link(url-templateVerbali)[templateVerbali] consultabile nel repository di riferimento.

==== Diari di bordo
I diari di bordo costituiscono presentazioni visive utilizzate in aula per sintetizzare lo stato del gruppo. Rinunciano alla struttura documentale classica in favore di diapositive focalizzate su:
- *Resoconto*: avanzamento delle attività svolte nello sprint appena concluso;
- *To Do*: attività da svolgere nel prossimo sprint;
- *Criticità*: ostacoli tecnici o metodologici incontrati nel periodo appena trascorso.
Il file di riferimento per l'impaginazione è #link(url-templateDiarioDiBordo)[templateDiarioDiBordo].

==== Altri documenti
I restanti elaborati, come l'Analisi dei Requisiti o il Piano di Progetto, presentano un'articolazione logica dettata dai contenuti. Questi vengono generati attraverso l'infrastruttura fornita dal file #link(url-templateDocumentiGenerici)[templateDocumentiGenerici], che raccoglie le macro necessarie alla formattazione.

=== Convenzioni
Per assicurare un'archiviazione strutturata e metodologica, il gruppo segue regole rigorose e condivise durante l'intero ciclo redazionale.

==== Stato di un documento <doc-stato>
Un elaborato attraversa quattro fasi sequenziali:
- *Bozza*: il file è in fase di stesura iniziale o profonda riscrittura. I contenuti sono da ritenersi parziali, non stabili e in lavorazione attiva da parte dell'autore designato.
- *Da verificare*: la scrittura e le modifiche previste per il ticket assegnato sono ultimate. L'autore segnala la conclusione della propria fase e il file entra in attesa di ispezione.
- *Verificato*: l'elaborato è stato controllato da un membro distinto dall'autore (revisore). Viene garantita la fluidità concettuale, l'assenza di refusi e il pieno allineamento con gli standard fissati dal gruppo.
- *Approvato*: l'elaborato è stato controllato e approvato da un membro distinto dall'autore (responsabile). Il responsabile è incaricato di verificare che il documento sia valido e di rilasciarlo come documento `x.0.0`.

==== Versionamento <doc-versionamento>
La catalogazione delle modifiche segue lo standard Semantic Versioning#super[G] (SemVer), strutturato sul triplo indice *`MAJOR.MINOR.PATCH`*:
- *`MAJOR`*: indica stravolgimenti strutturali o rilasci ufficiali di fase. Vale `0` se l'elaborato è una bozza in evoluzione senza una prima validazione. Assume valore `1` in concomitanza del primo rilascio stabile approvato;
- *`MINOR`*: si incrementa per l'aggiunta di interi paragrafi o sezioni (es. un nuovo macro-requisito o un nuovo processo) che non alterano l'impalcatura preesistente del documento;
- *`PATCH`*: viene utilizzato per tracciare interventi marginali come la correzione di errori di battitura, aggiornamenti grammaticali o fix legati all'impaginazione Typst.
L'avanzamento di un livello azzera i contatori subordinati posti alla sua destra.

==== Denominazione e locazione file
Sorgenti Typst e output PDF seguono una chiara gerarchia all'interno della repository web:
#align(center, [`/output/`*`[FASE]`*`/`*`[TIPO_DOCUMENTO]`*`/`*`[NOME_DOCUMENTO]`*`.pdf`])

Dove:
- *`[FASE]`*: cartella relativa al momento progettuale (`Candidatura`, `RTB`, `PB`);
- *`[TIPO_DOCUMENTO]`*: classificazione funzionale (`VerbaliInterni`, `VerbaliEsterni`, `Generale`);
- *`[NOME_DOCUMENTO]`*: 
  - I verbali riportano la data in formato rigido `YYYY-MM-DD` (es. `2026-11-04`);
  - I documenti generici impiegano il CamelCase, con o senza preposizioni mantenute costanti (es. `PianoDiQualifica`, `NormeDiProgetto`).

==== Metadati
I template in uso dipendono dall'assegnazione corretta di metadati nel sorgente.
- `htmlId`: Questa variabile mappa l'elaborato a uno specifico ID nel codice sorgente HTML#super[G] del sito web. Un valore errato o mancante disabilita le ancore di navigazione sulla pagina pubblica.

=== Produzione <doc-produzione>
Il ciclo di vita di un documento si struttura nei tre passaggi descritti a seguire.

==== Scrittura
1. Sulla repository documentale viene aperta una issue dedicata che definisce lo scopo e il perimetro delle modifiche, assegnandola a un autore.
2. Viene staccato un nuovo branch dal ramo dedicato al documento, utilizzando la convenzione `docs/[nome-attività]`, in modo da isolare il lavoro in corso. Alla issue è assegnato il branch relativo.
3. L'autore procede con la redazione su Visual Studio Code, sfruttando l'estensione Tinymist Typst per l'anteprima in tempo reale e seguendo le linee guida stilistiche.
4. Conclusa la stesura, l'autore effettua il push sul branch e sposta virtualmente il documento in stato "Da verificare".

==== Verifica#super[G] <doc-verifica>
Per preservare la massima qualità formale, nessun componente può ispezionare il materiale che ha redatto in prima persona.
- Il verificatore incaricato legge il documento ricercando difetti di ortografia, logica, formattazione e violazioni delle convenzioni di stile.
- Qualora riscontri criticità, richiede esplicitamente le correzioni tramite review comment sulla pull request, restituendo il carico di lavoro all'autore in modo ciclico finché ogni anomalia non risulta sanata.
- Raggiunta l'idoneità, il verificatore approva in modo definitivo la pull request, ratificando lo stato del documento a "Verificato".

==== Pubblicazione
Una volta approvata dal revisore, la pull request viene unita (merge) al branch principale `main`. Tale operazione aziona un workflow automatizzato basato su GitHub Actions#super[G] che si occupa di compilare tutti i file sorgente Typst aggiornati, estrarre i PDF corrispondenti e procedere istantaneamente con il deploy sulla pagina web ufficiale del gruppo.
Il processo qui descritto è stato aggiornato in seguito a delle riflessioni del gruppo riportate dal #link("https://gruppo-akme.github.io/Documentazione/output/RTB/Verbali%20Interni/2026-11-24.pdf")[verbale interno del 24/11/2026]. Il dubbio riguardava come fosse opportuno gestire il rapporto main/branch nella fase di documentazione. Infatti effettuare il merge sul main di un branch significa rendere pubblico il documento, determinando il passaggio da visibilità interna a esterna, azione che secondo quanto riportato dalle discussioni durante i diari di bordo con il professor Vardanega può essere compiuta solo dal responsabile. Il responsabile agisce però in quanto responsabile solo nel momento in cui determina la pubblicazione, quindi una versione ufficiale del documento. Ne consegue che non è possibile pubblicare sul main delle versioni incomplete e non approvate dal responsabile, perché questo le rende visibili sul sito e leggibili da chiunque, nonostante non siano ancora state rese pubbliche. La soluzione allora è stata quella di creare dei branch principali per i vari documenti con il nome ufficiale del documento. Chiunque lavori al documento deve creare un branch specifico, relativo alla issue assegnata, a partire dal branch del documento su cui deve lavorare. Quando termina la issue, la segna come completata e effettua una pull request chiedendo un merge non sul main, perché lo renderebbe pubblico, ma sul branch dedicato al documento. La pull request è gestita dal verificatore. Solo quando si arriverà alla prima o a una successiva versione ufficiale, il branch del documento sarà approvato dal responsabile e pubblicato sul main.

=== Manutenzione <doc-manutenzione>
Ogni file approvato è da considerarsi stabile ma mai definitivo. Se un componente identifica successivamente imprecisioni formali, omissioni o informazioni divenute obsolete a seguito di nuove scelte infrastrutturali o di design (es. l'inclusione di nuovi widget su *SmartDashboard*), ha la responsabilità di aprire un ticket di segnalazione. Questo darà il via a un nuovo ciclo di manutenzione che porterà all'avanzamento della versione e a una successiva fase di ispezione.

== Gestione delle configurazioni <gestione-configurazioni>
Secondo lo standard ISO/IEC 12207:1995, la gestione delle configurazioni è il processo di applicazione di procedure tecniche e amministrative per l'intera durata del ciclo di vita del software. I suoi obiettivi principali sono:
- Identificare e definire le parti che compongono il prodotto software, associandole a specifiche baseline;
- Controllare sistematicamente le modifiche e il rilascio di tali componenti;
- Registrare lo stato di configurazione e le richieste di modifica;
- Assicurare completezza, coerenza e correttezza dei prodotti di progetto.

=== Strumenti a supporto
Il principale strumento a supporto del processo di gestione delle configurazioni è *GitHub*, che permette di gestire in modo centralizzato e sicuro il versionamento del codice di *SmartDashboard* e della relativa documentazione. Attraverso l'integrazione del sistema di *issue tracking* (*GitHub Issues*) e delle *project board* (*GitHub Projects*), il gruppo pianifica le attività, ne monitora costantemente l'avanzamento e mantiene un controllo rigoroso sulla qualità e sulla tracciabilità dell'intero ciclo di sviluppo.

=== Attività previste
Le attività previste da questo processo sono:
- *Identificazione della configurazione*
- *Controllo della configurazione*
- *Registrazione dello stato di configurazione*
- *Valutazione della configurazione*

=== Identificazione della configurazione
L'identificazione della configurazione consiste nell'individuare in modo univoco tutte le componenti documentali e di codice che formeranno il sistema software. 

È necessario stabilire per ogni prodotto software e per le sue versioni:
- La documentazione che ne sancisce la baseline;
- I riferimenti univoci alla versione;
- Altri dettagli utili all'identificazione.
Questa attività trova il suo culmine durante la progettazione architetturale, in cui vengono definiti i moduli del sistema (es. Raw Data Store, Data Warehouse, Web App e modulo AI) che i programmatori dovranno implementare.

=== Controllo della configurazione <controllo-configurazione>
L'attività di controllo della configurazione disciplina le richieste di modifica alla documentazione e al codice sorgente, stabilendo le modalità con cui vengono approvate o respinte. A questo scopo, il gruppo sfrutta l'ecosistema *GitHub* e i suoi moduli integrati (*GitHub Issues* per l'issue tracking e *GitHub Projects* per le board di avanzamento).
- *GitHub Issues*: utilizzate per descrivere le modifiche da apportare. Ogni issue viene assegnata a un membro specifico che ne assume la responsabilità. Una issue standard è composta da:
  - Un identificativo numerico univoco;
  - Un titolo descrittivo della modifica;
  - Una descrizione dettagliata del compito;
  - L'assegnatario (assignee);
  - Le etichette (labels) per classificare l'intervento;
  - Il collegamento a una milestone e al GitHub Project.

- *GitHub Projects*: collegato alle repository del gruppo, permette di organizzare le attività all'interno degli sprint, favorendo la parallelizzazione del lavoro. Consente la visualizzazione del backlog tramite board Kanban e diagrammi di Gantt.

- *Pull Request (PR) e branch protection*: il branch principale (`main`) di tutte le repository è protetto. L'unico modo per integrarvi delle modifiche è l'apertura di una Pull Request, che impone la revisione obbligatoria e l'approvazione del codice o del testo da parte di un verificatore indipendente (Reviewer).

=== Registrazione dello stato di configurazione
Consiste nel tracciare la cronologia e lo stato di tutte le componenti. Il gruppo adotta il Semantic Versioning (SemVer) descritto in dettaglio nella @doc-versionamento.
- Le versioni in bozza partono da `0.0.1`;
- Le prime stesure complete ma non verificate assumono la forma `0.1.0`;
- Le stesure verificate e stabili raggiungono la versione `1.0.0`.
Ogni documento è inoltre provvisto di un registro delle modifiche per storicizzare sistematicamente gli interventi effettuati.

=== Valutazione della configurazione <valutazione-configurazione>
Consiste nel verificare che il software prodotto possieda una completezza funzionale coerente con i requisiti delineati.
Nel documento di Analisi dei Requisiti è presente una matrice di tracciamento, costantemente aggiornata per garantire che il prodotto sviluppato risponda in modo accurato e verificabile alle aspettative dell'azienda proponente *Ergon Informatica S.r.l.*.

== Accertamento della qualità <accertamento-qualita>
L'accertamento della qualità, basato sullo standard ISO/IEC 12207:1995, mira a garantire oggettivamente che i processi e i prodotti software siano conformi ai requisiti prefissati.
Per prevenire conflitti d'interesse, le attività di ispezione e validazione vengono condotte in modo indipendente dai membri che hanno sviluppato il componente o eseguito il processo sotto esame.

=== Attività previste
Il processo di accertamento della qualità comprende:
- *Implementazione del processo*: definizione di procedure di controllo su misura per le dinamiche e le tecnologie di *SmartDashboard*, al fine di assicurare che i risultati rispettino le attese della proponente.
- *Accertamento della qualità di prodotto*: verifica empirica che il software sviluppato soddisfi i requisiti tramite i test redatti dai verificatori e il calcolo periodico delle metriche di prodotto (es. code coverage, test success rate).
- *Accertamento della qualità di processo*: misurazione sistematica delle metriche di processo per assicurare che le metodologie adottate rimangano efficaci, conformi agli standard interni e rispettino il budget allocato.

I risultati di queste misurazioni e i relativi obiettivi (soglie accettabili e ottimali) sono documentati nel Piano di Qualifica. Il documento include un cruscotto di valutazione, aggiornato al termine di ogni sprint, per fornire una visione storica e oggettiva sull'andamento qualitativo del progetto.

== Verifica <processo-verifica>
Il processo di *verifica#super[G]* è un processo tecnico e oggettivo che ha lo scopo di accertare che ogni artefatto prodotto durante il ciclo di vita (documenti, progettazione e codice sorgente) sia conforme ai requisiti specificati e rispetti gli standard qualitativi stabiliti dal gruppo. Il suo obiettivo può essere sintetizzato nella domanda: _«Did I build the system right?»_ («Ho costruito il sistema correttamente?»).

La verifica è un'attività interna al team e si distingue dalla validazione (descritta in @processo-validazione), la quale coinvolge la proponente e verifica invece la rispondenza del prodotto alle attese utente. Le misurazioni quantitative e gli esiti dettagliati delle attività di verifica sono raccolti nel *Piano di Qualifica*.

=== Attività previste
In conformità allo standard *ISO/IEC 12207:1995*, il processo di verifica prevede:
- *Implementazione del processo*: individuazione degli artefatti e dei processi critici da sottoporre a controllo, definizione delle procedure di ispezione e risoluzione delle non conformità rilevate;
- *Attività di verifica*: applicazione sistematica dei controlli su:
  - *Processi*: conformità al Way of Working#super[G] definito nelle presenti Norme di Progetto;
  - *Requisiti*: chiarezza, fattibilità, non ambiguità, coerenza e verificabilità rispetto al Capitolato C7 e agli accordi con *Ergon Informatica S.r.l.*;
  - *Progettazione*: tracciabilità verso i requisiti, correttezza architetturale e modularità dei componenti di *SmartDashboard*;
  - *Codice*: aderenza alla progettazione, rispetto delle convenzioni di codifica (TypeScript e Python), manutenibilità e assenza di difetti;
  - *Integrazione*: corretta interoperabilità tra Raw Data Store, pipeline ETL, Data Warehouse (DuckDB), web app e layer AI;
  - *Documentazione*: correttezza formale, ortografica, grammaticale, stilistica e completezza dei contenuti.

=== Implementazione del processo
Il gruppo adotta un approccio preventivo e continuativo alla verifica: ogni incremento, sia documentale sia di codice, deve essere controllato da un verificatore indipendente (diverso dall'autore) prima di essere integrato nei rami stabili della repository.

In particolare, il ramo principale `main` e i rami dedicati ai documenti sono protetti mediante regole di *branch protection* su GitHub che impongono l'apertura di una Pull Request (vd. @controllo-configurazione) e l'esecuzione automatica dei workflow di *GitHub Actions*. La verifica del codice sorgente viene applicata in modo sistematico durante lo sviluppo dell'MVP#super[G], mentre per il *Proof of Concept* (PoC#super[G]) l'attenzione è concentrata sulla validazione della fattibilità tecnologica.

=== Attività di verifica
Per la verifica della documentazione si applicano le procedure descritte in @doc-verifica. Per gli artefatti software e documentali nel loro complesso, il processo di verifica si avvale di due tecniche complementari: l'*analisi statica* e l'*analisi dinamica*.

==== Analisi statica
L'analisi statica comprende le attività di verifica condotte senza eseguire il codice, concentrandosi su sintassi, struttura, logica e aderenza agli standard al fine di individuare difetti in fase precoce. Il gruppo adotta due metodologie di lettura:
- *Walkthrough*: revisione esplorativa e ad ampio spettro dell'intero artefatto, condotta senza una lista di controllo predefinita. È onerosa in termini di tempo ma molto efficace per individuare problemi strutturali o concettuali; viene impiegata per la prima stesura di documenti critici e nelle revisioni pre-RTB e pre-PB;
- *Inspection (Ispezione)*: lettura mirata e guidata da una *checklist* di controllo focalizzata sugli errori ricorrenti. Risulta più rapida, ripetibile e parzialmente automatizzabile, risultando il metodo preferenziale per la verifica sistematica di verbali, incrementi documentali e Pull Request di codice.

La *checklist di ispezione* adottata dal gruppo copre i seguenti aspetti:
- *Documentazione*: correttezza ortografica e grammaticale, rispetto del template Typst, aggiornamento del registro delle modifiche e della versione, marcatura dei termini di glossario (`#super[G]`), validità dei collegamenti interni ed esterni e coerenza dei contenuti;
- *Codice*: rispetto delle convenzioni di nomenclatura (TypeScript e Python/PEP 8), assenza di codice morto o commentato, chiarezza dei commenti, gestione corretta delle eccezioni e conformità all'architettura definita.

#figure(
  table(
    columns: (1.5fr, 1fr, 2fr),
    inset: 7pt,
    align: left,
    fill: (_, row) => if row == 0 { luma(230) } else { none },
    [*Contesto*], [*Metodo*], [*Motivazione*],
    [Prima stesura di documenti strutturali], [Walkthrough], [Alto rischio di errori logici o di impostazione non coperti da checklist],
    [Verbali e incrementi documentali ricorrenti], [Inspection], [Struttura standardizzata con errori ricorrenti e verificabili tramite checklist],
    [Revisione del codice in Pull Request], [Inspection], [Ripetibile, integrabile con controlli automatici e rapida nel workflow Git],
    [Revisione complessiva pre-RTB / pre-PB], [Walkthrough], [Necessità di garantire coerenza globale e qualità critica prima del rilascio],
  ),
  caption: [Criteri di scelta tra Walkthrough e Inspection]
)

==== Analisi dinamica
L'analisi dinamica verifica il comportamento del software mediante la sua esecuzione su un insieme finito di casi di prova (*test*), allo scopo di rilevare *failure* e rimuovere i relativi *fault* nel codice. I test devono essere:
- *Ripetibili*: devono produrre i medesimi risultati a parità di codice e configurazione su ambienti diversi;
- *Automatizzabili*: devono poter essere eseguiti in modo automatico (anche nelle pipeline CI) avvalendosi, ove necessario, di *driver* (componenti attivi che invocano l'unità sotto test), *stub* (componenti passivi che simulano dipendenze esterne) e *logger* (per la registrazione degli esiti).

Ogni test è identificato univocamente secondo la nomenclatura:
#align(center)[
  *`T[Tipo]-[Numero]`*
]
dove `T` sta per _Test_, `[Tipo]` indica la categoria (`U` per Unità, `I` per Integrazione, `S` per Sistema, `A` per Accettazione) e `[Numero]` è un progressivo univoco nella categoria (es. `TU-01`, `TS-12`). Ogni test assume inoltre uno stato tra: *NI* (Non Implementato), *I* (Implementato ma non eseguito), *NS* (Non Superato / Fallito) e *S* (Superato).

Le tipologie di test adottate dal gruppo sono:
- *Test di unità (`TU`)*: verificano il corretto funzionamento delle singole unità software (funzioni, metodi, classi) in isolamento, combinando test funzionali (_black-box_, basati sulle classi di equivalenza e valori di confine degli input) e test strutturali (_white-box_, mirati alla copertura di istruzioni e rami decisionali);
- *Test di integrazione (`TI`)*: verificano la corretta interazione tra moduli già testati singolarmente, adottando strategie incrementali *bottom-up* (a partire dai moduli con minori dipendenze, tramite *driver*) o *top-down* (a partire dai componenti di alto livello, tramite *stub*);
- *Test di sistema (`TS`)*: verificano il comportamento complessivo di *SmartDashboard* rispetto ai requisiti funzionali e non funzionali definiti nell'Analisi dei Requisiti;
- *Test di regressione*: consistono nella riesecuzione della suite di test a seguito di correzioni o nuove funzionalità per assicurare che non siano stati introdotti difetti in parti già funzionanti, includendo per *SmartDashboard* la verifica di stabilità delle risposte al variare di prompt o configurazioni del modello AI;
- *Test di accettazione (`TA`)*: verificano la conformità del sistema rispetto alle aspettative dell'utente finale in presenza della proponente *Ergon Informatica S.r.l.*.

==== Definition of Done (DoD)
Per stabilire in modo univoco quando un'attività possa considerarsi completata, il gruppo adotta una *Definition of Done* (DoD) condivisa. Un'attività rendicontabile si considera conclusa solo se soddisfa tutti i seguenti criteri:
- Contenuti o codice completi e coerenti con lo scopo definito nella relativa GitHub Issue;
- Assenza di errori grammaticali/ortografici e rispetto delle convenzioni stilistiche (per la documentazione) o superamento dei controlli statici e dei test automatici previsti (per il codice);
- Aggiornamento della versione, dello stato e del *Registro delle modifiche* (per gli artefatti documentali);
- Revisione e approvazione formale della Pull Request da parte di un verificatore diverso dall'autore;
- Corretto aggiornamento dello stato della issue (in `Done`) e delle ore effettive sul *GitHub Project*.

== Validazione <processo-validazione>
Il processo di *validazione#super[G]* è un processo orientato al cliente che accerta che i requisiti individuati e il prodotto software realizzato soddisfino effettivamente le esigenze e le aspettative dell'azienda proponente *Ergon Informatica S.r.l.*. Il suo obiettivo è sintetizzabile nella domanda: _«Did I build the right system?»_ («Ho costruito il sistema giusto?»).

=== Attività previste
Secondo lo standard *ISO/IEC 12207:1995*, il processo di validazione si compone di:
- *Implementazione del processo*: pianificazione delle attività di validazione, definizione dei criteri di accettazione e predisposizione dei casi di test di accettazione in collaborazione con la proponente;
- *Attività di validazione*: esecuzione dei test di accettazione, verifica della copertura dei requisiti concordati e raccolta dei feedback ufficiali della proponente.

=== Implementazione del processo
La validazione si fonda sulla collaborazione iterativa con *Ergon Informatica S.r.l.* fin dalle prime fasi del progetto. Ogni requisito emerso dal Capitolato C7 e dagli incontri periodici viene formalizzato e tracciato nella matrice di tracciamento dell'*Analisi dei Requisiti*, collegando fonti, casi d'uso, requisiti e relativi test nel *Piano di Qualifica*. Ciò consente di verificare in qualsiasi momento quali requisiti siano effettivamente soddisfatti dal sistema.

=== Attività di validazione
Durante lo svolgimento del progetto, il gruppo svolge la validazione attraverso:
- *Confronti periodici e demo di avanzamento*: incontri a cadenza regolare con i referenti di *Ergon Informatica S.r.l.* per validare l'analisi dei casi d'uso, il Proof of Concept e le funzionalità incrementali della piattaforma;
- *Esecuzione dei test di accettazione*: al termine dello sviluppo, il sistema completo viene sottoposto ai test di accettazione definiti nel *Piano di Qualifica*, in presenza della proponente, per confermare il soddisfacimento di tutti i requisiti obbligatori e concordati.

= *Processi organizzativi*
I processi organizzativi affiancano trasversalmente i processi primari e di supporto lungo l'intero ciclo di vita del progetto, fornendo il quadro metodologico, gli strumenti e le competenze necessarie al funzionamento efficace del team.

In conformità allo standard *ISO/IEC 12207:1995*, *Akme Group* adotta i seguenti processi organizzativi:
- #link(<gestione-processi>)[*Gestione dei processi*]
- #link(<processo-infrastruttura>)[*Infrastruttura*]
- #link(<processo-miglioramento>)[*Miglioramento*]
- #link(<processo-formazione>)[*Formazione*]

== Gestione dei processi <gestione-processi>
Il processo di *gestione dei processi* definisce le modalità con cui il gruppo pianifica, assegna, coordina e controlla tutte le attività di progetto, assicurando il rispetto delle scadenze, l'equa distribuzione del carico di lavoro e l'aderenza al budget preventivato.

=== Strumenti a supporto
- *GitHub Issues*: sistema di _Issue Tracking_ utilizzato per formalizzare le singole attività (task), assegnare responsabilità e tracciare la storia operativa;
- *GitHub Projects*: piattaforma integrata con le repository del gruppo per organizzare il backlog di sprint tramite bacheche *Kanban* e pianificazioni temporali (*diagrammi di Gantt*), estendendo le issue con campi personalizzati (stato, priorità, ruolo, ore stimate ed effettive, date di inizio e fine);
- *GitHub Pull Requests e Actions*: per gestire il flusso di revisione e automatizzare le operazioni ricorrenti;
- *Google Calendar*: calendario condiviso per la pianificazione di riunioni interne, incontri con la proponente e scadenze di sprint;
- *Discord* e *WhatsApp*: per il coordinamento sincrono e asincrono interno al team;
- *Gmail*, *Microsoft Teams / Zoom* e *Telegram*: per il coordinamento con *Ergon Informatica S.r.l.* e i docenti committenti.

=== Attività previste
La gestione dei processi si articola nelle seguenti cinque fasi ricorrenti a ogni sprint:
- *Avvio e definizione della portata*: individuazione delle macro-attività necessarie al raggiungimento degli obiettivi di sprint e valutazione della fattibilità rispetto alle risorse orarie disponibili;
- *Pianificazione*: scomposizione delle macro-attività in task atomiche e assegnabili, stima dello sforzo orario per ruolo, definizione delle scadenze e delle dipendenze, documentate nel *Piano di Progetto*;
- *Esecuzione e controllo*: svolgimento delle attività da parte degli assegnatari sotto il monitoraggio periodico del Responsabile, pronto a intervenire in caso di blocchi o scostamenti;
- *Revisione e valutazione*: verifica indipendente dei risultati prodotti da parte del Verificatore secondo la *Definition of Done*;
- *Conclusione*: chiusura formale delle task approvate, registrazione delle ore effettive nel consuntivo di periodo e analisi qualitativa in sede di retrospettiva.

Le attività non rendicontabili (dette di *«palestra»*, quali lo studio individuale delle tecnologie o prove esplorative) vengono comunque tracciate tramite issue dedicate per monitorare l'impegno reale dei componenti, senza incidere sul budget orario rendicontato.

=== Gestione operativa delle issue
Ogni task operativa viene tracciata su *GitHub Issues* e collegata al *GitHub Project* di gruppo, attraversando il seguente flusso di stati:
+ *Backlog*: attività individuata ma non ancora pianificata nello sprint corrente;
+ *Ready*: attività pianificata, dotata di assegnatario, ruolo, stima oraria e scadenza, pronta per essere avviata;
+ *In Progress*: attività presa in carico e attualmente in lavorazione;
+ *In Review*: lavorazione terminata e sottoposta a verifica tramite Pull Request;
+ *Done*: attività approvata dal verificatore secondo la *Definition of Done* e conclusa.

Al completamento della task, l'assegnatario registra le ore effettivamente impiegate e verifica la chiusura dell'issue, mentre il Responsabile utilizza tali dati per redigere il consuntivo di periodo nel *Piano di Progetto*.

=== Ruoli di progetto
*Akme Group* è composto da 6 membri, ciascuno impegnato per *93 ore produttive* complessive (per un totale di *558 ore produttive*). Per favorire una crescita equilibrata di tutte le competenze previste dal corso, il gruppo applica una *rotazione dei ruoli* a ogni sprint, garantendo che ogni componente ricopra ciascun ruolo nel corso del progetto. Un membro può ricoprire più ruoli nello stesso periodo purché ciò non generi conflitti di interesse (in particolare, nessuno può verificare il proprio lavoro).

#figure(
  table(
    columns: (1.1fr, 2.7fr, 0.9fr, 0.8fr),
    inset: 6pt,
    align: (left, left, left, right),
    fill: (_, row) => if row == 0 { luma(230) } else { none },
    [*Ruolo*], [*Compiti e responsabilità*], [*Presenza*], [*Costo*],
    [Responsabile], [Pianifica e coordina le attività, gestisce risorse e rischi, redige verbali e Piano di Progetto, cura i rapporti con gli stakeholder e approva i rilasci ufficiali.], [Tutto il progetto], [30 €/h],
    [Amministratore], [Configura e mantiene l'infrastruttura (repository, CI/CD, template, issue tracking), assicura il rispetto del Way of Working e aggiorna le Norme di Progetto.], [Tutto il progetto], [20 €/h],
    [Analista], [Analizza il dominio e il capitolato, individua casi d'uso e requisiti funzionali/non funzionali e redige l'Analisi dei Requisiti.], [Prevalente in RTB], [25 €/h],
    [Progettista], [Definisce l'architettura del sistema, il modello dimensionale, le API e il design dettagliato delle componenti di SmartDashboard.], [Tra RTB e PB], [25 €/h],
    [Programmatore], [Implementa il codice del PoC e dell'MVP seguendo il design architetturale e le convenzioni di stile, collaborando con i verificatori per i test.], [PoC e fase PB], [15 €/h],
    [Verificatore], [Controlla la qualità di documenti e codice, esegue analisi statica e dinamica, verifica la conformità alle norme e cura il Piano di Qualifica.], [Tutto il progetto], [15 €/h],
  ),
  caption: [Ruoli di progetto, responsabilità e costo orario]
)

=== Assegnazione Ruolo-Documento
La tabella seguente sintetizza le responsabilità dei ruoli rispetto ai principali documenti di progetto, utilizzando la legenda: *R* = Redazione, *V* = Verifica, *A* = Approvazione, *C* = Contribuente.

#figure(
  table(
    columns: (2.2fr, 0.7fr, 0.7fr, 0.7fr, 0.7fr, 0.7fr, 0.7fr),
    inset: 6pt,
    align: (left, center, center, center, center, center, center),
    fill: (_, row) => if row == 0 { luma(230) } else { none },
    [*Documento*], [*Resp*], [*Amm*], [*Anl*], [*Prg*], [*Pgm*], [*Ver*],
    [Norme di Progetto], [A], [R], [C], [C], [C], [V],
    [Piano di Progetto], [R / A], [C], [C], [-], [-], [V],
    [Analisi dei Requisiti], [A], [-], [R], [-], [-], [V],
    [Piano di Qualifica], [A], [C], [-], [-], [-], [R / V],
    [Glossario], [A], [C], [R], [C], [C], [V],
    [Verbali interni ed esterni], [R / A], [-], [-], [-], [-], [V],
    [Specifica Tecnica / Manuale Utente], [A], [-], [C], [R], [C], [V],
  ),
  caption: [Matrice di assegnazione Ruolo-Documento]
)

=== Coordinamento

==== Riunioni
Le riunioni rappresentano il principale momento di allineamento e decisione del team:
- *Riunioni interne*: si svolgono regolarmente a inizio/fine di ogni sprint (tipicamente con cadenza settimanale o bisettimanale) su *Discord* per condurre la retrospettiva, pianificare le attività dello sprint successivo, effettuare la rotazione dei ruoli e risolvere eventuali criticità. Ogni riunione è documentata da un verbale interno con tracciamento delle decisioni verso le relative issue GitHub;
- *Riunioni esterne*: si tengono con cadenza orientativamente quindicinale con i referenti di *Ergon Informatica S.r.l.* tramite *Microsoft Teams* o *Zoom* per chiarire i requisiti, presentare gli avanzamenti e raccogliere feedback. Ogni incontro è formalizzato in un verbale esterno sottoposto a controfirma aziendale.

==== Comunicazioni
- *Interne*: *WhatsApp* è utilizzato per comunicazioni rapide, asincrone e di servizio; *Discord* è impiegato per riunioni strutturate, condivisione schermo e lavoro sincrono collaborativo;
- *Esterne*: le comunicazioni formali con la proponente e i docenti avvengono via *Gmail* attraverso l'indirizzo ufficiale del gruppo (`akmeswe@gmail.com`) a cura del Responsabile di periodo; per chiarimenti operativi rapidi con l'azienda proponente viene inoltre impiegato *Telegram*.

== Infrastruttura <processo-infrastruttura>
Il processo di *infrastruttura* definisce, predispone e mantiene l'insieme degli strumenti software e delle piattaforme collaborative che supportano tutti i processi di progetto.

=== Attività previste
- *Implementazione dell'infrastruttura*: selezione e adozione degli strumenti più idonei rispetto a costi (priorità a soluzioni gratuite o open-source), facilità d'uso, disponibilità cloud e supporto multipiattaforma;
- *Creazione dell'infrastruttura*: configurazione iniziale delle repository, dei template documentali, degli script di automazione e degli spazi di lavoro condivisi;
- *Manutenzione dell'infrastruttura*: gestione ordinaria e straordinaria degli strumenti per assicurarne continuità, affidabilità e aggiornamento nel tempo.

=== Creazione e configurazione degli strumenti

==== Git e GitHub
Tutto il materiale di progetto è ospitato sotto l'organizzazione GitHub del gruppo. Ogni membro configura localmente `git` con nome utente e indirizzo email associati al proprio account GitHub. La repository dedicata alla documentazione (`Documentazione`) presenta la seguente struttura:
- `.github/workflows/`: contiene i file YAML delle *GitHub Actions*, tra cui `deploy.yml` per la compilazione e pubblicazione automatica;
- `compile.sh`: script Bash che orchestra l'intera pipeline locale e remota (annotazione del glossario, compilazione dei file Typst in PDF e aggiornamento del sito web);
- `scripts/`: raccoglie gli script Python di automazione (`glossary_annotator.py` per la marcatura automatica dei termini di glossario e `update_website.py` per l'aggiornamento delle pagine HTML);
- `src/`: contiene i sorgenti `.typ` suddivisi per fase (`Candidatura/`, `RTB/`, `PB/`, `Diario di Bordo/`), i template (`Templates/`), le risorse condivise come loghi, firme, diagrammi e font (`shared/` e symlink `assets/`), le librerie (`lib/`) e il database terminologico (`glossario.json`);
- `output/`: raccoglie i documenti PDF compilati rispecchiando l'alberatura di `src/`;
- `website/`: contiene i sorgenti HTML, CSS e JavaScript del sito pubblico ospitato tramite *GitHub Pages*.

==== Typst e Visual Studio Code
Per garantire uniformità nella redazione dei documenti, il gruppo utilizza *Visual Studio Code* con l'estensione *Tinymist Typst* per la preview istantanea. I template centralizzati in `src/Templates/` (`templateDocumentiGenerici.typ`, `templateVerbali.typ`, `templateLettera.typ`) incapsulano impaginazione, intestazioni, piè di pagina, frontespizio, registro delle modifiche e funzioni helper (es. `report`, `gloss`), garantendo coerenza tipografica su tutti gli elaborati.

==== Automazioni e CI/CD
Ogni push sul ramo principale `main` che interessa i file in `src/`, `output/`, `website/`, `scripts/` o `compile.sh` attiva automaticamente il workflow GitHub Actions `deploy.yml`. La pipeline esegue in sequenza:
+ annotazione dei termini presenti in `src/glossario.json` tramite `scripts/glossary_annotator.py`;
+ compilazione dei sorgenti Typst aggiornati nei relativi PDF dentro `output/` con i font di progetto (`src/shared/fonts`);
+ rigenerazione delle viste pubbliche del sito tramite `scripts/update_website.py` e pubblicazione su *GitHub Pages*.

==== Strumenti di modellazione, presentazione e comunicazione
- *Draw.io* e *StarUML*: utilizzati per la realizzazione dei diagrammi UML dei casi d'uso e dei diagrammi architetturali, esportati e versionati in `src/shared/`;
- *Canva*: utilizzato con template condiviso per la predisposizione rapida delle diapositive dei *Diari di Bordo*;
- *Discord*, *WhatsApp*, *Google Calendar* e *Gmail*: configurati con spazi dedicati e condivisi tra tutti i membri per coordinamento, pianificazione e comunicazioni ufficiali.

=== Manutenzione
La manutenzione dell'infrastruttura è responsabilità dell'*Amministratore* di periodo e si distingue in:
- *Manutenzione ordinaria*: aggiornamenti periodici di template, script, board di *GitHub Projects* e milestone;
- *Manutenzione straordinaria*: introduzione di nuovi strumenti, modifica delle pipeline CI/CD o risoluzione tempestiva di malfunzionamenti segnalati dal team tramite issue dedicata.

== Miglioramento <processo-miglioramento>
Il processo di *miglioramento* mira a valutare periodicamente l'efficacia dei processi adottati e a introdurre azioni correttive o migliorative continue, affinché il Way of Working evolva in base all'esperienza maturata dal gruppo.

=== Attività previste
- *Inizializzazione dei processi*: definizione e formalizzazione iniziale delle norme e delle procedure all'interno delle presenti *Norme di Progetto*;
- *Valutazione dei processi*: misurazione oggettiva dell'andamento dei processi tramite le metriche definite nel *Piano di Qualifica* e analisi qualitativa delle criticità emerse durante lo sprint;
- *Miglioramento dei processi*: pianificazione, attuazione e consolidamento delle modifiche procedurali volte a risolvere le inefficienze rilevate.

=== Ciclo PDCA e Retrospettiva
Il miglioramento continuo è attuato applicando iterativamente il ciclo *PDCA (Plan–Do–Check–Act)* a ogni sprint:
- *Plan*: durante la retrospettiva di fine sprint, il gruppo analizza cosa ha funzionato, quali criticità si sono verificate e quali scostamenti emergono dalle metriche, definendo concrete azioni correttive;
- *Do*: le nuove pratiche o gli aggiustamenti procedurali vengono applicati operativamente nello sprint successivo;
- *Check*: al termine dello sprint si verifica, tramite i dati di consuntivo nel *Piano di Progetto* e il cruscotto del *Piano di Qualifica*, se l'intervento ha prodotto il beneficio atteso;
- *Act*: le modifiche efficaci vengono formalizzate aggiornando le *Norme di Progetto*, mentre quelle inefficaci vengono scartate o riformulate.

== Formazione <processo-formazione>
Il processo di *formazione* assicura che tutti i componenti di *Akme Group* acquisiscano e consolidino le competenze metodologiche e tecnologiche necessarie allo svolgimento delle attività di progetto.

=== Attività previste
- *Pianificazione della formazione*: individuazione delle lacune di competenza rispetto agli strumenti e alle tecnologie richieste dal Capitolato C7, definendo gli argomenti prioritari da approfondire;
- *Erogazione della formazione*: svolgimento delle attività di studio individuale e confronto collettivo;
- *Valutazione della formazione*: verifica pratica dell'effettiva acquisizione delle competenze mediante l'applicazione diretta su task operative e sullo sviluppo del PoC.

=== Ambiti tecnologici e metodologici
Sulla base dei requisiti di *SmartDashboard* e del Way of Working adottato, le principali aree di formazione riguardano:
- *Infrastruttura e documentazione*: Git, GitHub (Issues, Projects, Actions), Typst, Draw.io e standard UML;
- *Dati e backend*: Python (Polars/Pandas), modellazione dimensionale (_star schema_), PostgreSQL, DuckDB e integrazione di modelli LLM con guardrail di sicurezza;
- *Frontend e containerizzazione*: Angular, TypeScript e Docker per la riproducibilità dell'ambiente di esecuzione.

=== Modalità operative
La formazione si svolge attraverso tre canali complementari:
- *Apprendimento autonomo («palestra»)*: studio individuale della documentazione ufficiale, tutorial e sperimentazione pratica su piccoli prototipi;
- *Apprendimento collaborativo*: sessioni di confronto sincrono su *Discord* e lavoro in sottogruppi (in particolare durante la realizzazione del *Proof of Concept*) per condividere soluzioni, best practice e ridurre la curva di apprendimento;
- *Trasferimento di conoscenze nella rotazione dei ruoli*: al cambio di sprint, il membro uscente da un ruolo (es. Responsabile o Amministratore) affianca brevemente il subentrante per trasferire procedure, automatismi e contesto operativo, garantendo continuità.

Tutte le ore dedicate alla formazione sono considerate *non produttive* (non rendicontate nel budget economico), ma vengono comunque monitorate dal team per equilibrare il carico complessivo di ciascun componente.
