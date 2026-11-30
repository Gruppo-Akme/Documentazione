#import "../../Templates/templateDocumentiGenerici.typ": report

#show: report.with(
  titolo: "Analisi dei Requisiti",
  stato: "In verifica",
  versione: "0.2.0",
  tipo-documento: "Documento Esterno",
  indice-depth: 5,
  registro-modifiche: (
    ("0.2.0", "30/11/2026", "Daxin Chen", "Mattia Cadamuro", "Stesura dei casi d'uso UC1–UC20 e relativi diagrammi UML (allineamento al Verbale Esterno 16/11/2026)."),
    ("0.1.0", "23/11/2026", "Pietro Giulio Bassi", "DaXin Chen", "Prima stesura del documento: introduzione, casi d'uso e requisiti."),
  ),
)

= Introduzione <cap:introduzione>

== Scopo del documento <sec:scopo_documento>

Il presente documento di *Analisi dei Requisiti* definisce in modo formale, completo e non ambiguo i requisiti funzionali, di qualità e di vincolo del sistema software *SmartDashboard*, sviluppato da *Akme Group* nell'ambito del progetto didattico del corso di Ingegneria del Software (A.A. 2026/2027) e commissionato dall'azienda proponente *Ergon Informatica S.r.l.* secondo il capitolato d'appalto *C7*.

Questo artefatto costituisce il riferimento contrattuale e tecnico per tutte le successive fasi di progettazione architetturale, codifica, verifica e validazione, assicurando la piena aderenza agli obiettivi espressi dal committente e dai referenti aziendali.

Nello specifico, il documento si articola nei seguenti contenuti:
- la descrizione dettagliata dei casi d'uso principali e secondari del sistema, corredati dai relativi diagrammi UML per illustrare le interazioni tra attori e funzionalità;
- la specifica formale dei requisiti individuati, suddivisi per tipologia e classificati per grado di priorità;
- le matrici di tracciamento bidirezionale tra fonti, casi d'uso e requisiti, volte a garantire la copertura completa e verificabile delle specifiche.

In conformità con le indicazioni del capitolato e con le convenzioni fissate nelle *Norme di Progetto*, i requisiti sono classificati secondo tre livelli di priorità:
- *Obbligatori (O)*: requisiti indispensabili per il funzionamento minimo del sistema (MVP#super[G]) e irrinunciabili per il committente;
- *Desiderabili (D)*: requisiti non strettamente critici per il primo rilascio, ma in grado di apportare un significativo valore aggiunto operativo e analitico;
- *Opzionali / Facoltativi (F)*: funzionalità migliorative o estensioni avanzate implementabili una volta consolidato il nucleo applicativo.

I destinatari principali del presente documento sono:
- *Proponente (Ergon Informatica S.r.l.)*: per validare la corretta comprensione e interpretazione delle specifiche funzionali e di dominio;
- *Committenti (Prof. Tullio Vardanega e Prof. Riccardo Cardin)*: per valutare il rigore metodologico, la chiarezza espositiva e la tracciabilità dell'analisi condotta;
- *Team di Sviluppo (Progettisti e Programmatori)*: come guida vincolante per la definizione dell'architettura e l'implementazione del prodotto;
- *Team di Verifica*: per la progettazione dei test di sistema e di accettazione volti ad accertare il soddisfacimento di ogni requisito.

== Prospettiva del prodotto <sec:prospettiva_prodotto>

*SmartDashboard* si configura come una piattaforma di Business Intelligence#super[G] (BI) self-service end-to-end potenziata da Intelligenza Artificiale (AI). Il sistema nasce dall'esigenza delle aziende operanti nella produzione e nella distribuzione di beni di consumo di liberare i dati operativi (ordini, vendite, movimenti di magazzino, logistica, marginalità) dai sistemi gestionali ERP#super[G], rendendoli immediatamente esplorabili dai decisori aziendali senza dover dipendere continuamente dal reparto IT per la creazione di nuovi report.

Per garantire separazione delle responsabilità, manutenibilità ed evoluzione indipendente dei componenti, il sistema è concepito secondo un'architettura disaccoppiata a tre livelli principali:
1. *Raw Data Store*: livello di ingestione e persistenza che acquisisce e storicizza una copia fedele dei dati grezzi provenienti dal gestionale ERP aziendale tramite connettori standard (ODBC) o middleware dedicato;
2. *Data Warehouse#super[G]*: livello analitico alimentato da processi ETL#super[G] (estrazione, pulizia, normalizzazione e trasformazione), che organizza le informazioni secondo un modello dimensionale a stella (*star schema*) ottimizzato per interrogazioni analitiche ad alte prestazioni su motore colonnare (DuckDB#super[G]);
3. *Web App e Layer AI*: livello applicativo composto da un backend che espone API REST#super[G] controllate (impedendo l'accesso diretto del frontend alla base dati) e da un frontend web responsive. Quest'ultimo ospita l'ambiente di costruzione self-service delle dashboard e un assistente conversazionale basato su Large Language Model (LLM#super[G]) per l'interrogazione in linguaggio naturale e l'interpretazione automatica dei dati.

Gli obiettivi strategici perseguiti dal prodotto sono:
- *Autonomia analitica*: permettere a utenti non tecnici (direzione commerciale, controllo di gestione, responsabili logistici) di comporre e personalizzare report in modo rapido e intuitivo;
- *Accessibilità conversazionale*: abbattere la barriera tecnica nella formulazione delle query, consentendo di generare grafici e indicatori tramite richieste in linguaggio naturale;
- *Supporto decisionale proattivo*: affiancare ai numeri spiegazioni contestuali, rilevamento automatico di anomalie, tendenze e stagionalità;
- *Modularità ed estensibilità*: disaccoppiare la logica applicativa dal motore analitico sottostante, predisponendo l'architettura per l'eventuale supporto multi-database.

== Funzioni del prodotto <sec:funzioni_prodotto>

In accordo con il capitolato d'appalto C7 e con gli incontri di allineamento svolti con Ergon Informatica S.r.l., *SmartDashboard* offre le seguenti macro-funzionalità:
- *Acquisizione e consolidamento dati*: recupero automatico e sincronizzazione dei dati grezzi dal gestionale ERP verso il Raw Data Store e successiva trasformazione tramite pipeline ETL nel Data Warehouse dimensionale;
- *Costruzione self-service di dashboard*: composizione interattiva di viste personalizzate tramite interfaccia *drag & drop* su griglia reattiva, con possibilità di ridimensionare, configurare e salvare le dashboard nel profilo utente;
- *Libreria completa di visualizzazioni*: messa a disposizione di widget analitici eterogenei tra cui grafici (a barre, a linee, a torta), schede KPI, indicatori a quadrante (*gauge*), tabelle standard, tabelle pivot e mappe geografiche;
- *Interattività e filtraggio trasversale*: applicazione dinamica di filtri globali (per intervallo temporale, area geografica, linea di prodotto, agente) ed esplorazione dei dati a diversi livelli di dettaglio (*drill-down*);
- *Assistente AI per Text-to-Analytics#super[G]*: pannello conversazionale integrato capace di interpretare richieste in linguaggio naturale e generare automaticamente i widget e le visualizzazioni pertinenti;
- *Insight automatici e spiegazione indicatori*: generazione proattiva di sintesi narrative su anomalie e scostamenti significativi, unitamente alla spiegazione contestuale su richiesta delle cause sottostanti a uno specifico KPI o andamento;
- *Personalizzazione ed esportazione*: supporto ai temi chiaro/scuro, interfaccia adattiva e possibilità di esportare le dashboard e i relativi dati nei formati standard PDF ed Excel;
- *Autenticazione e persistenza*: gestione dell'accesso riservato agli utenti autenticati con salvataggio lato server delle configurazioni e delle preferenze individuali.

== Caratteristiche utente <sec:caratteristiche_utente>

La piattaforma è progettata per risultare immediata e accessibile anche a personale privo di competenze informatiche o di modellazione dati, differenziando le capacità operative in base al ruolo ricoperto in azienda:

- *Utente Analista#super[G] / Decisore Aziendale* (es. direzione commerciale, controllo di gestione, responsabile logistica): utente autenticato che consulta le dashboard esistenti, applica filtri interattivi, costruisce nuove viste tramite l'editor *drag & drop*, esporta report e utilizza l'assistente AI per generare grafici o ottenere spiegazioni sui fenomeni di business;
- *Amministratore#super[G] di Sistema / Tecnico IT*: utente con privilegi amministrativi incaricato della gestione delle utenze, della configurazione delle sorgenti dati, del monitoraggio dei flussi di ingestione ed ETL e della supervisione del corretto funzionamento della piattaforma.

== Glossario#super[G] <sec:glossario>

Al fine di evitare ambiguità terminologiche e garantire uniformità lessicale tra tutta la documentazione prodotta da *Akme Group*, i termini tecnici, gli acronimi e le locuzioni specifiche del dominio sono definiti all'interno del documento *Glossario*.

Per agevolare la lettura, ogni termine presente nel Glossario viene contrassegnato automaticamente nel testo mediante apice "G".

== Riferimenti <sec:riferimenti>

=== Riferimenti normativi <sec:riferimenti_normativi>
- *Capitolato d'appalto#super[G] C7 — SmartDashboard (Ergon Informatica S.r.l.)*: \
  #link("https://www.math.unipd.it/~tullio/IS-1/2026/Progetto/C7-SD.pdf") \
  _(Ultima consultazione: 23 novembre 2026)_
- *Norme di Progetto* (documento interno di Akme Group, versione corrente): regolamento interno relativo al Way of Working, ai processi di ciclo di vita, alla struttura dei documenti e alle convenzioni redazionali.
- *Regolamento del Progetto Didattico*: \
  #link("https://www.math.unipd.it/~tullio/IS-1/2026/Dispense/T03.pdf") \
  _(Ultima consultazione: 23 novembre 2026)_

=== Riferimenti informativi <sec:riferimenti_informativi>
- *Lezione del Prof. Tullio Vardanega sull'Analisi dei Requisiti (T05)*: \
  #link("https://www.math.unipd.it/~tullio/IS-1/2026/Dispense/T05.pdf") \
  _(Ultima consultazione: 23 novembre 2026)_
- *Lezione del Prof. Riccardo Cardin sui Diagrammi dei Casi d'Uso*: \
  #link("https://www.math.unipd.it/~rcardin/swea/2022/Diagrammi%20Use%20Case.pdf") \
  _(Ultima consultazione: 23 novembre 2026)_
- *Standard ISO/IEC/IEEE 29148:2018* (evoluzione di *ISO/IEC 830:1998*) — _Systems and software engineering — Life cycle processes — Requirements engineering_: \
  #link("https://ieeexplore.ieee.org/document/8559686") \
  _(Ultima consultazione: 23 novembre 2026)_
- *Standard ISO/IEC 12207:1995* — _Information technology — Software life cycle processes_: \
  #link("https://www.math.unipd.it/~tullio/IS-1/2009/Approfondimenti/ISO_12207-1995.pdf") \
  _(Ultima consultazione: 23 novembre 2026)_
- *Glossario* (documento esterno di Akme Group, versione corrente): raccolta delle definizioni dei termini tecnici e di dominio utilizzati nella documentazione di progetto. \
  #link("https://gruppo-akme.github.io/Documentazione/website/glossary.html")

= Casi d'uso <cap:casi_uso>

== Introduzione <sec:casi_uso_intro>

La definizione dei casi d'uso#super[G] rappresenta una fase fondamentale nell'analisi dei requisiti della piattaforma *SmartDashboard* prevista dal capitolato d'appalto *C7*. I casi d'uso permettono di descrivere in maniera chiara, strutturata e verificabile come gli attori interagiscono con il sistema per raggiungere un determinato obiettivo operativo o analitico.

In questo documento, con il termine *Attore* si intende una qualunque entità esterna al sistema considerato che interagisce con lo stato di quest'ultimo, in lettura e/o in scrittura. Con *Sistema* si intende invece l'applicazione web *SmartDashboard* (comprensiva di backend, frontend e layer AI) esposta agli utenti finali e agli amministratori.

Ogni caso d'uso è corredato da una descrizione testuale dettagliata che specifica i seguenti elementi:
- *Attore principale*: l'attore che interagisce attivamente con il sistema avviando il flusso principale del caso d'uso;
- *Attori secondari* (se presenti): eventuali attori o sistemi esterni che intervengono in modo indiretto o passivo nel caso d'uso;
- *Pre-condizioni*: le condizioni sullo stato del sistema che devono essere soddisfatte affinché l'attore possa avviare il caso d'uso;
- *Post-condizioni*: le condizioni sullo stato del sistema che risultano vere al termine dell'esecuzione del flusso principale del caso d'uso;
- *Scenario principale*: la sequenza ordinata di passi che descrive l'interazione tra attore e sistema in assenza di errori o situazioni eccezionali;
- *Scenari alternativi* (se presenti): deviazioni o interruzioni del flusso principale dovute a scelte alternative dell'attore o a condizioni di errore;
- *Inclusioni* (se presenti): riferimenti a casi d'uso il cui comportamento è sempre incluso nell'esecuzione del caso d'uso corrente;
- *Estensioni* (se presenti): riferimenti a casi d'uso che descrivono scenari alternativi o opzionali attivabili al verificarsi di specifiche condizioni.

== Attori <sec:attori>

La piattaforma *SmartDashboard* coinvolge diverse tipologie di attori umani e sistemi esterni, differenziati in base al livello di autenticazione e al ruolo ricoperto all'interno dell'organizzazione. La tabella seguente riporta l'elenco degli attori individuati e una breve descrizione per ciascuno di essi.

#figure(
  table(
    columns: (0.3fr, 0.7fr),
    align: (left, left),
    inset: 8pt,
    table.header([*Attore*], [*Descrizione*]),
    [*Utente non autenticato*], [Un qualunque utente che non abbia ancora eseguito l'accesso alla piattaforma *SmartDashboard*.],
    [*Utente autenticato*], [Un qualunque utente che abbia eseguito l'accesso alla piattaforma *SmartDashboard*. Corrisponde alla generalizzazione di *Visualizzatore*, *Creatore* e *Amministratore di Sistema*.],
    [*Visualizzatore (Viewer)*], [Utente autenticato con permessi di sola lettura che consulta le dashboard esistenti, applica filtri, esplora i dati tramite *drill-down*, esporta report e consulta l'assistente AI senza poter modificare le dashboard.],
    [*Creatore (Editor)*], [Utente autenticato (es. direzione commerciale, controllo di gestione, responsabile logistica/magazzino) abilitato alla creazione e modifica delle dashboard tramite editor *drag & drop* e inserimento automatico di widget tramite l'assistente AI.],
    [*Amministratore#super[G] di Sistema*], [Utente autenticato con privilegi amministrativi incaricato della gestione delle utenze e dei ruoli, del reset delle password, della configurazione delle chiavi API per l'AI, delle sorgenti dati e del monitoraggio dei flussi ETL#super[G].],
    [*Gestionale ERP#super[G]*], [Sistema gestionale aziendale esterno che funge da sorgente primaria dei dati operativi grezzi acquisiti dal *Raw Data Store*.],
  ),
  caption: [Nomi degli attori e relativa descrizione],
) <tab:attori>

== Piattaforma SmartDashboard — Lista dei casi d'uso <sec:lista_casi_uso>

In questa sezione, il termine «sistema» si riferisce alla piattaforma *SmartDashboard*, considerata raggiungibile e operativa.

=== Attore principale — Utente non autenticato <sec:uc_utente_non_autenticato>

L'utente non autenticato è chiunque non abbia ancora effettuato l'accesso alla piattaforma *SmartDashboard* e intenda autenticarsi per usufruire delle funzionalità riservate.

==== UC1 — Autenticazione utente <uc1>

#figure(
  image("/src/shared/diagrammi/uc1_autenticazione.svg", width: 95%),
  caption: [UC1, UC1.1, UC1.2, UC2, UC3 — Autenticazione utente],
) <fig:uc1_autenticazione>

- *Attore principale*: Utente non autenticato
- *Pre-condizioni*:
  - L'Utente non è autenticato nel sistema.
  - L'Utente possiede un account registrato e attivo nella piattaforma.
- *Post-condizioni*:
  - Il sistema riconosce le credenziali e autentica l'Utente con il ruolo associato (*Visualizzatore*, *Creatore* o *Amministratore di Sistema*).
  - L'Utente accede alla propria area personale della web application.
- *Scenario principale*:
  1. L'Utente accede alla pagina di autenticazione della piattaforma.
  2. L'Utente inserisce il proprio identificativo (indirizzo email o nome utente).
  3. L'Utente inserisce la propria password.
  4. L'Utente conferma l'invio delle credenziali e il sistema avvia la sessione autenticata.
- *Scenari alternativi*:
  - L'Utente inserisce credenziali errate o associate a un account inesistente.
  - L'Utente tenta di accedere con un account sospeso dall'amministratore.
  - L'account richiede la verifica tramite autenticazione a due fattori (@uc4).
- *Inclusioni*:
  - @uc1_1
  - @uc1_2
- *Estensioni*:
  - @uc2
  - @uc3

===== UC1.1 — Inserimento identificativo (email/username) <uc1_1>

- *Attore principale*: Utente non autenticato
- *Pre-condizioni*:
  - L'Utente non è autenticato nel sistema.
- *Post-condizioni*:
  - Il sistema riceve l'identificativo inserito dall'Utente.
- *Scenario principale*:
  1. L'Utente inserisce l'indirizzo email o il nome utente associato al proprio account.

===== UC1.2 — Inserimento password <uc1_2>

- *Attore principale*: Utente non autenticato
- *Pre-condizioni*:
  - L'Utente non è autenticato nel sistema.
- *Post-condizioni*:
  - Il sistema riceve la password inserita dall'Utente.
- *Scenario principale*:
  1. L'Utente inserisce la propria password di accesso.

==== UC2 — Autenticazione non riuscita <uc2>

- *Attore principale*: Utente non autenticato
- *Pre-condizioni*:
  - L'Utente non è autenticato nel sistema.
  - L'Utente ha tentato l'accesso inserendo un identificativo inesistente oppure una password errata.
- *Post-condizioni*:
  - Il sistema non autentica l'Utente e non avvia alcuna sessione.
  - Il sistema mostra un messaggio di errore informativo senza esporre dettagli sensibili.
- *Scenario principale*:
  1. L'Utente invia credenziali non valide durante il tentativo di accesso.
  2. Il sistema rileva la mancata corrispondenza delle credenziali.
  3. L'Utente visualizza il messaggio di errore e rimane nella pagina di autenticazione.

==== UC3 — Accesso con account sospeso <uc3>

- *Attore principale*: Utente non autenticato
- *Pre-condizioni*:
  - L'Utente non è autenticato nel sistema.
  - L'Utente ha inserito credenziali valide associate a un account temporaneamente sospeso.
- *Post-condizioni*:
  - Il sistema nega l'accesso alla piattaforma e non avvia alcuna sessione.
  - Viene mostrato un messaggio informativo sullo stato di sospensione dell'account.
- *Scenario principale*:
  1. L'Utente tenta di autenticarsi con le credenziali di un account sospeso.
  2. Il sistema rileva lo stato di sospensione e mostra l'avviso all'Utente.

==== UC4 — Autenticazione a due fattori (2FA) <uc4>

#figure(
  image("/src/shared/diagrammi/uc4_2fa.svg", width: 95%),
  caption: [UC4, UC5, UC6, UC7 — Autenticazione a due fattori (2FA)],
) <fig:uc4_2fa>

- *Attore principale*: Utente non autenticato
- *Pre-condizioni*:
  - L'Utente non è autenticato nel sistema.
  - L'Utente ha superato il primo controllo di email/username e password (@uc1).
  - L'account dell'Utente ha l'autenticazione a due fattori (2FA) abilitata.
- *Post-condizioni*:
  - Il sistema verifica la validità del codice temporaneo e autentica l'Utente con il ruolo associato.
- *Scenario principale*:
  1. Il sistema genera e invia un codice temporaneo di verifica (2FA) all'Utente.
  2. L'Utente inserisce il codice ricevuto nell'apposito campo.
  3. Il sistema valida il codice e completa l'accesso alla piattaforma.
- *Scenari alternativi*:
  - L'Utente inserisce un codice 2FA errato (@uc5).
  - L'Utente inserisce un codice 2FA scaduto (@uc6).
  - L'Utente richiede il re-invio del codice 2FA (@uc7).
- *Estensioni*:
  - @uc5
  - @uc6
  - @uc7

==== UC5 — Codice 2FA errato <uc5>

- *Attore principale*: Utente non autenticato
- *Pre-condizioni*:
  - L'Utente ha superato il primo controllo delle credenziali e ha inserito un codice 2FA non corrispondente a quello generato.
- *Post-condizioni*:
  - Il sistema non completa l'autenticazione e mostra un messaggio di errore.
- *Scenario principale*:
  1. L'Utente invia un codice 2FA errato.
  2. Il sistema rifiuta il codice e segnala l'errore all'Utente.

==== UC6 — Codice 2FA scaduto <uc6>

- *Attore principale*: Utente non autenticato
- *Pre-condizioni*:
  - L'Utente ha inserito un codice 2FA corretto ma oltre il limite temporale di validità.
- *Post-condizioni*:
  - Il sistema non completa l'autenticazione e invita l'Utente a richiedere un nuovo codice.
- *Scenario principale*:
  1. L'Utente invia un codice 2FA scaduto.
  2. Il sistema segnala la scadenza del codice temporaneo.

==== UC7 — Re-invio codice 2FA <uc7>

- *Attore principale*: Utente non autenticato
- *Pre-condizioni*:
  - L'Utente è in attesa di completare la verifica 2FA (@uc4).
- *Post-condizioni*:
  - Il sistema genera un nuovo codice 2FA invalidando il precedente e lo invia all'Utente.
- *Scenario principale*:
  1. L'Utente richiede il re-invio del codice di verifica.
  2. Il sistema genera un nuovo codice temporaneo e lo trasmette all'Utente.

==== UC8 — Impostazione prima password <uc8>

#figure(
  image("/src/shared/diagrammi/uc8_impostazione_password.svg", width: 92%),
  caption: [UC8, UC8.1, UC8.2 — Impostazione prima password],
) <fig:uc8_impostazione_password>

- *Attore principale*: Utente non autenticato
- *Pre-condizioni*:
  - L'Utente non è autenticato nel sistema.
  - L'Utente è stato registrato dall'Amministratore e ha ricevuto l'email con il link di attivazione/impostazione della prima password.
- *Post-condizioni*:
  - La password dell'Utente viene salvata in forma sicura e l'account risulta pronto per l'accesso.
- *Scenario principale*:
  1. L'Utente apre il link di impostazione password ricevuto via email.
  2. L'Utente inserisce la nuova password (@uc8_1).
  3. L'Utente reinserisce la password per conferma (@uc8_2).
  4. Il sistema verifica i criteri di sicurezza e salva la password associandola all'account.
- *Scenari alternativi*:
  - La nuova password e la conferma non coincidono (@uc12).
  - La nuova password non rispetta i criteri minimi di sicurezza (@uc13).
  - Il link di impostazione password è scaduto (@uc14).
- *Inclusioni*:
  - @uc8_1
  - @uc8_2
- *Estensioni*:
  - @uc12
  - @uc13
  - @uc14

===== UC8.1 — Inserimento nuova password <uc8_1>

- *Attore principale*: Utente non autenticato
- *Pre-condizioni*:
  - L'Utente ha aperto un link valido per l'impostazione della password.
- *Post-condizioni*:
  - Il sistema riceve la nuova password digitata dall'Utente.
- *Scenario principale*:
  1. L'Utente digita la nuova password scelta nell'apposito campo.

===== UC8.2 — Conferma nuova password <uc8_2>

- *Attore principale*: Utente non autenticato
- *Pre-condizioni*:
  - L'Utente ha inserito la nuova password (@uc8_1).
- *Post-condizioni*:
  - Il sistema riceve la password di conferma e ne verifica la corrispondenza con la nuova password.
- *Scenario principale*:
  1. L'Utente reinserisce la nuova password nel campo di conferma.

==== UC9 — Richiesta recupero password dimenticata <uc9>

#figure(
  image("/src/shared/diagrammi/uc9_recupero_password.svg", width: 94%),
  caption: [UC9, UC9.1, UC10 — Richiesta recupero password dimenticata],
) <fig:uc9_recupero_password>

- *Attore principale*: Utente non autenticato
- *Pre-condizioni*:
  - L'Utente non è autenticato nel sistema.
- *Post-condizioni*:
  - Il sistema genera un link temporaneo di reimpostazione e lo invia all'indirizzo email dell'Utente.
- *Scenario principale*:
  1. L'Utente seleziona l'opzione di recupero password dalla pagina di accesso.
  2. L'Utente inserisce l'indirizzo email associato al proprio account (@uc9_1).
  3. Il sistema verifica l'esistenza dell'account e invia l'email con il link di reimpostazione.
- *Scenari alternativi*:
  - L'indirizzo email inserito non è associato ad alcun account registrato (@uc10).
- *Inclusioni*:
  - @uc9_1
- *Estensioni*:
  - @uc10

===== UC9.1 — Inserimento email per recupero <uc9_1>

- *Attore principale*: Utente non autenticato
- *Pre-condizioni*:
  - L'Utente ha avviato la procedura di recupero password.
- *Post-condizioni*:
  - Il sistema riceve l'indirizzo email specificato dall'Utente.
- *Scenario principale*:
  1. L'Utente inserisce il proprio indirizzo email nell'apposito campo.

==== UC10 — Email non associata ad alcun account <uc10>

- *Attore principale*: Utente non autenticato
- *Pre-condizioni*:
  - L'Utente ha inviato una richiesta di recupero password inserendo un indirizzo email non presente nel sistema.
- *Post-condizioni*:
  - Il sistema non invia alcuna email di ripristino e informa l'Utente dell'esito della verifica.
- *Scenario principale*:
  1. L'Utente inserisce un indirizzo email non associato ad alcun account.
  2. Il sistema rileva l'assenza dell'account e mostra il relativo messaggio informativo.

==== UC11 — Reimpostazione password dimenticata <uc11>

#figure(
  image("/src/shared/diagrammi/uc11_reimpostazione_password.svg", width: 95%),
  caption: [UC11, UC11.1, UC11.2, UC12, UC13, UC14 — Reimpostazione password dimenticata],
) <fig:uc11_reimpostazione_password>

- *Attore principale*: Utente non autenticato
- *Pre-condizioni*:
  - L'Utente non è autenticato nel sistema.
  - L'Utente ha ricevuto l'email di reimpostazione password (@uc9).
- *Post-condizioni*:
  - La password dell'Utente viene reimpostata in forma sicura.
  - Il sistema registra l'evento nei log di audit.
- *Scenario principale*:
  1. L'Utente clicca sul link temporaneo di reimpostazione ricevuto via email.
  2. L'Utente inserisce la nuova password (@uc11_1).
  3. L'Utente inserisce la conferma della nuova password (@uc11_2).
  4. Il sistema verifica i criteri di sicurezza e aggiorna la password dell'account.
- *Scenari alternativi*:
  - La nuova password e la conferma non coincidono (@uc12).
  - La nuova password non rispetta i criteri di sicurezza (@uc13).
  - Il link di reimpostazione password è scaduto (@uc14).
- *Inclusioni*:
  - @uc11_1
  - @uc11_2
- *Estensioni*:
  - @uc12
  - @uc13
  - @uc14

===== UC11.1 — Inserimento nuova password di ripristino <uc11_1>

- *Attore principale*: Utente non autenticato
- *Pre-condizioni*:
  - L'Utente ha aperto un link valido per la reimpostazione della password.
- *Post-condizioni*:
  - Il sistema riceve la nuova password inserita dall'Utente.
- *Scenario principale*:
  1. L'Utente digita la nuova password desiderata nell'apposito campo.

===== UC11.2 — Conferma nuova password di ripristino <uc11_2>

- *Attore principale*: Utente non autenticato
- *Pre-condizioni*:
  - L'Utente ha inserito la nuova password (@uc11_1).
- *Post-condizioni*:
  - Il sistema riceve la conferma e ne verifica la corrispondenza con la nuova password.
- *Scenario principale*:
  1. L'Utente reinserisce la nuova password nel campo di conferma.

==== UC12 — Password non coincidenti <uc12>

- *Attore principale*: Utente non autenticato
- *Pre-condizioni*:
  - L'Utente sta impostando o modificando la password e ha inserito due valori differenti tra nuova password e campo di conferma.
- *Post-condizioni*:
  - Il sistema annulla il salvataggio della password e mostra un messaggio di errore.
- *Scenario principale*:
  1. L'Utente conferma l'invio di due password non coincidenti.
  2. Il sistema rileva la discrepanza e mostra il messaggio di errore all'Utente.

==== UC13 — Password non conforme ai criteri di sicurezza <uc13>

- *Attore principale*: Utente non autenticato
- *Pre-condizioni*:
  - L'Utente ha inserito una nuova password che non soddisfa i requisiti minimi di sicurezza previsti dalla piattaforma.
- *Post-condizioni*:
  - Il sistema annulla il salvataggio della password e mostra i criteri di sicurezza richiesti.
- *Scenario principale*:
  1. L'Utente invia una password non conforme ai criteri di sicurezza.
  2. Il sistema blocca l'operazione e mostra il messaggio informativo con i requisiti da rispettare.

==== UC14 — Link di impostazione/reimpostazione password scaduto <uc14>

- *Attore principale*: Utente non autenticato
- *Pre-condizioni*:
  - L'Utente ha ricevuto un link temporaneo di impostazione o reimpostazione password il cui periodo di validità è trascorso.
- *Post-condizioni*:
  - Il sistema impedisce la procedura di impostazione/reimpostazione e mostra un messaggio di errore.
- *Scenario principale*:
  1. L'Utente accede tramite il link scaduto.
  2. Il sistema verifica la scadenza del token e notifica l'impossibilità di proseguire.

==== UC15 — Sessione scaduta o token non valido <uc15>

- *Attore principale*: Utente non autenticato
- *Pre-condizioni*:
  - L'Utente disponeva di una sessione precedente il cui token di autenticazione è scaduto o è stato invalidato.
- *Post-condizioni*:
  - Il sistema nega l'accesso alle risorse protette e reindirizza l'Utente alla pagina di autenticazione.
- *Scenario principale*:
  1. L'Utente tenta di interagire con la piattaforma dopo la scadenza della sessione.
  2. Il sistema rileva il token non valido o scaduto e richiede una nuova autenticazione (@uc1).

=== Attore principale — Utente autenticato <sec:uc_utente_autenticato>

L'utente autenticato è chiunque abbia eseguito con successo l'accesso alla piattaforma *SmartDashboard* e disponga di una sessione attiva. Corrisponde alla generalizzazione dei ruoli *Visualizzatore*, *Creatore* e *Amministratore di Sistema* per le funzionalità comuni di gestione sessione, profilo e interfaccia.

==== UC16 — Disconnessione (Logout) <uc16>

#figure(
  image("/src/shared/diagrammi/uc16_uc20_profilo.svg", width: 92%),
  caption: [UC16, UC19, UC20 — Gestione sessione, profilo e tema dell'interfaccia],
) <fig:uc16_uc20_profilo>

- *Attore principale*: Utente autenticato
- *Pre-condizioni*:
  - L'Utente è autenticato nel sistema.
- *Post-condizioni*:
  - Il sistema invalida la sessione corrente e disconnette l'Utente.
  - L'Utente viene reindirizzato alla pagina di autenticazione.
- *Scenario principale*:
  1. L'Utente seleziona il comando di disconnessione dall'interfaccia della web application.
  2. Il sistema termina la sessione utente lato server e rimuove i token di accesso attivi.

==== UC17 — Modifica password <uc17>

#figure(
  image("/src/shared/diagrammi/uc17_modifica_password.svg", width: 95%),
  caption: [UC17, UC17.1, UC11.1, UC12, UC13, UC18 — Modifica password],
) <fig:uc17_modifica_password>

- *Attore principale*: Utente autenticato
- *Pre-condizioni*:
  - L'Utente è autenticato nel sistema.
- *Post-condizioni*:
  - La password dell'Utente viene aggiornata al nuovo valore specificato.
- *Scenario principale*:
  1. L'Utente accede alla sezione del proprio profilo e avvia la modifica della password.
  2. L'Utente inserisce la vecchia password (@uc17_1).
  3. L'Utente inserisce la nuova password (@uc11_1) e la relativa conferma (@uc11_2).
  4. Il sistema verifica la vecchia password, controlla la validità della nuova e salva l'aggiornamento.
- *Scenari alternativi*:
  - La vecchia password inserita non è corretta (@uc18).
  - La nuova password e la conferma non coincidono (@uc12).
  - La nuova password non rispetta i criteri di sicurezza (@uc13).
- *Inclusioni*:
  - @uc17_1
  - @uc11_1
  - @uc11_2
- *Estensioni*:
  - @uc18
  - @uc12
  - @uc13

===== UC17.1 — Inserimento vecchia password <uc17_1>

- *Attore principale*: Utente autenticato
- *Pre-condizioni*:
  - L'Utente è autenticato nel sistema.
- *Post-condizioni*:
  - Il sistema riceve la password attuale inserita dall'Utente per la verifica.
- *Scenario principale*:
  1. L'Utente digita la propria password attuale nell'apposito campo.

==== UC18 — Vecchia password non corretta <uc18>

- *Attore principale*: Utente autenticato
- *Pre-condizioni*:
  - L'Utente è autenticato nel sistema e ha inserito una vecchia password errata durante la procedura di modifica (@uc17).
- *Post-condizioni*:
  - Il sistema annulla la modifica della password e mostra un messaggio di errore.
- *Scenario principale*:
  1. L'Utente invia una password attuale non corrispondente a quella registrata.
  2. Il sistema rileva l'errore e notifica l'Utente senza modificare la password.

==== UC19 — Visualizzazione profilo utente <uc19>

- *Attore principale*: Utente autenticato
- *Pre-condizioni*:
  - L'Utente è autenticato nel sistema.
- *Post-condizioni*:
  - Il sistema mostra i dati del profilo dell'Utente, il ruolo assegnato (*Visualizzatore*, *Creatore* o *Amministratore*) e le preferenze salvate.
- *Scenario principale*:
  1. L'Utente accede alla pagina del proprio profilo personale.
  2. Il sistema recupera e visualizza le informazioni associate all'account.

==== UC20 — Selezione tema dell'interfaccia (Chiaro/Scuro) <uc20>

- *Attore principale*: Utente autenticato
- *Pre-condizioni*:
  - L'Utente è autenticato nel sistema.
- *Post-condizioni*:
  - L'interfaccia grafica della web application adotta il tema selezionato (chiaro o scuro).
  - La preferenza viene salvata lato server nel profilo dell'Utente per le sessioni successive.
- *Scenario principale*:
  1. L'Utente seleziona l'opzione di cambio tema nell'intestazione o nelle impostazioni dell'interfaccia.
  2. Il sistema applica immediatamente il tema scelto (chiaro o scuro) a tutti i componenti visivi.
  3. Il sistema persiste la preferenza associata al profilo dell'Utente.

#colbreak()

  === Attore principale — Visualizzatore (Viewer) <sec:uc_visualizzatore>

Il *Visualizzatore* dispone dei permessi di sola consultazione delle dashboard, esplorazione dati, filtraggio, esportazione e interrogazione in sola lettura dell'assistente AI. Anche i ruoli *Creatore* e *Amministratore di Sistema* ereditano tali capacità di consultazione.

==== UC21 — Consultazione lista delle dashboard accessibili <uc21>

#figure(
  image("/src/shared/diagrammi/uc21_uc25_lista_dashboard.svg", width: 95%),
  caption: [UC21, UC22, UC22.1, UC22.2, UC22.3, UC23, UC24, UC25 — Consultazione e gestione della lista dashboard],
) <fig:uc21_uc25_lista_dashboard>

- *Attore principale*: Visualizzatore
- *Pre-condizioni*:
  - L'Utente è autenticato nel sistema con ruolo *Visualizzatore*, *Creatore* o *Amministratore di Sistema*.
- *Post-condizioni*:
  - Il sistema mostra l'elenco aggiornato delle dashboard salvate accessibili all'Utente.
- *Scenario principale*:
  1. L'Utente accede alla sezione principale dedicata all'elenco delle dashboard.
  2. Il sistema recupera dal server le dashboard visibili per il profilo dell'Utente e le visualizza in elenco (@uc22).
- *Scenari alternativi*:
  - L'Utente filtra l'elenco tramite ricerca per titolo (@uc23).
  - L'Utente modifica il criterio di ordinamento dell'elenco (@uc24).
  - Non sono presenti dashboard salvate o accessibili all'Utente (@uc25).
- *Inclusioni*:
  - @uc22
- *Estensioni*:
  - @uc23
  - @uc24
  - @uc25

==== UC22 — Visualizzazione singola dashboard in lista <uc22>

- *Attore principale*: Visualizzatore
- *Pre-condizioni*:
  - L'Utente sta consultando l'elenco delle dashboard accessibili (@uc21).
  - È disponibile almeno una dashboard visibile per l'Utente.
- *Post-condizioni*:
  - L'Utente visualizza le informazioni sintetiche identificative della singola dashboard nell'elenco.
- *Scenario principale*:
  1. Il sistema renderizza l'elemento riepilogativo della dashboard mostrando il titolo (@uc22_1), la data di ultimo aggiornamento (@uc22_2) e il numero di widget contenuti (@uc22_3).
- *Inclusioni*:
  - @uc22_1
  - @uc22_2
  - @uc22_3

===== UC22.1 — Visualizzazione titolo dashboard <uc22_1>

- *Attore principale*: Visualizzatore
- *Pre-condizioni*:
  - La dashboard è presente nell'elenco delle dashboard accessibili.
- *Post-condizioni*:
  - Il sistema mostra il nome identificativo assegnato alla dashboard.
- *Scenario principale*:
  1. Il sistema visualizza il titolo della dashboard all'interno della scheda o riga dell'elenco.

===== UC22.2 — Visualizzazione data ultimo aggiornamento <uc22_2>

- *Attore principale*: Visualizzatore
- *Pre-condizioni*:
  - La dashboard è presente nell'elenco delle dashboard accessibili.
- *Post-condizioni*:
  - Il sistema mostra data e ora dell'ultima modifica salvata per la dashboard.
- *Scenario principale*:
  1. Il sistema visualizza il riferimento temporale dell'ultimo salvataggio della dashboard.

===== UC22.3 — Visualizzazione numero widget contenuti <uc22_3>

- *Attore principale*: Visualizzatore
- *Pre-condizioni*:
  - La dashboard è presente nell'elenco delle dashboard accessibili.
- *Post-condizioni*:
  - Il sistema mostra il conteggio totale dei widget configurati nella dashboard.
- *Scenario principale*:
  1. Il sistema visualizza il numero di widget presenti all'interno della dashboard.

==== UC23 — Ricerca dashboard per titolo <uc23>

- *Attore principale*: Visualizzatore
- *Pre-condizioni*:
  - L'Utente sta consultando l'elenco delle dashboard accessibili (@uc21).
- *Post-condizioni*:
  - L'elenco visualizzato viene filtrato mostrando esclusivamente le dashboard il cui titolo corrisponde ai criteri inseriti.
- *Scenario principale*:
  1. L'Utente digita una parola chiave o una sottostringa nell'apposito campo di ricerca.
  2. Il sistema aggiorna dinamicamente l'elenco mostrando solo le dashboard pertinenti.

==== UC24 — Ordinamento lista dashboard <uc24>

- *Attore principale*: Visualizzatore
- *Pre-condizioni*:
  - L'Utente sta consultando l'elenco delle dashboard accessibili (@uc21).
- *Post-condizioni*:
  - L'elenco delle dashboard viene riordinato secondo il criterio selezionato dall'Utente.
- *Scenario principale*:
  1. L'Utente seleziona il criterio di ordinamento desiderato (ordine alfabetico per titolo oppure ordine cronologico per data di ultimo aggiornamento).
  2. Il sistema ridispone gli elementi dell'elenco coerentemente con l'ordinamento scelto.

==== UC25 — Visualizzazione stato lista dashboard vuota <uc25>

- *Attore principale*: Visualizzatore
- *Pre-condizioni*:
  - L'Utente accede all'elenco delle dashboard (@uc21) ma non esistono ancora dashboard salvate o associate al proprio profilo.
- *Post-condizioni*:
  - Il sistema mostra una schermata informativa che segnala l'assenza di dashboard disponibili.
- *Scenario principale*:
  1. Il sistema verifica l'assenza di dashboard visibili per l'Utente.
  2. L'Utente visualizza un messaggio informativo dedicato allo stato vuoto.

==== UC26 — Visualizzazione dashboard in modalità consultazione <uc26>

#figure(
  image("/src/shared/diagrammi/uc26_uc28_uc38_consultazione_dashboard.svg", width: 95%),
  caption: [UC26, UC27, UC28, UC38 — Visualizzazione, aggiornamento ed errore di caricamento dashboard],
) <fig:uc26_uc28_uc38_consultazione_dashboard>

- *Attore principale*: Visualizzatore
- *Pre-condizioni*:
  - L'Utente è autenticato nel sistema e ha selezionato una dashboard dall'elenco (@uc21).
- *Post-condizioni*:
  - Il sistema renderizza la dashboard in modalità di sola lettura con tutti i widget configurati popolati dai dati del Data Warehouse#super[G].
- *Scenario principale*:
  1. L'Utente seleziona una dashboard dall'elenco per aprirla.
  2. Il sistema carica il layout della dashboard e interroga le API backend per ottenere i dati aggiornati di ciascun widget (vendite, margini, spedizioni, stato magazzino).
  3. L'Utente visualizza la dashboard completa in sola lettura.
- *Scenari alternativi*:
  - L'Utente consulta la dashboard da un dispositivo mobile (@uc27).
  - L'Utente richiede l'aggiornamento manuale dei dati (@uc28).
  - L'interrogazione ai dati di uno specifico widget fallisce o va in timeout (@uc38).
- *Estensioni*:
  - @uc27
  - @uc28
  - @uc38

==== UC27 — Consultazione dashboard da dispositivo mobile <uc27>

- *Attore principale*: Visualizzatore
- *Pre-condizioni*:
  - L'Utente accede alla piattaforma tramite browser di uno smartphone o tablet ed è autenticato nel sistema.
- *Post-condizioni*:
  - Il sistema presenta l'interfaccia mobile adattiva in sola lettura ottimizzata per schermi ridotti.
- *Scenario principale*:
  1. L'Utente apre una dashboard salvata dal proprio dispositivo mobile (@uc26).
  2. Il sistema adatta automaticamente la disposizione dei widget in un layout verticale *responsive* ottimizzato per la consultazione da mobile.

==== UC28 — Aggiornamento manuale dati dashboard (Refresh) <uc28>

- *Attore principale*: Visualizzatore
- *Pre-condizioni*:
  - L'Utente sta consultando una dashboard (@uc26).
- *Post-condizioni*:
  - Tutti i widget della dashboard vengono ricaricati con i dati più recenti presenti nel Data Warehouse#super[G].
- *Scenario principale*:
  1. L'Utente seleziona il comando di aggiornamento manuale (*Refresh*) nella barra degli strumenti della dashboard.
  2. Il sistema invia una nuova richiesta di interrogazione per tutti i widget attivi e aggiorna le visualizzazioni.

==== UC29 — Visualizzazione widget Scheda KPI <uc29>

#figure(
  image("/src/shared/diagrammi/uc29_uc32_widget_kpi_grafici.svg", width: 95%),
  caption: [UC29, UC29.1, UC29.2, UC30, UC30.1, UC31, UC31.1, UC32, UC32.1 — Visualizzazione widget KPI e grafici standard],
) <fig:uc29_uc32_widget_kpi_grafici>

- *Attore principale*: Visualizzatore
- *Pre-condizioni*:
  - L'Utente sta consultando una dashboard (@uc26) contenente almeno un widget di tipo *Scheda KPI*.
- *Post-condizioni*:
  - L'Utente visualizza l'indicatore sintetico di prestazione e, qualora abilitato sul widget, lo scostamento rispetto al periodo precedente.
- *Scenario principale*:
  1. Il sistema renderizza il widget *Scheda KPI* mostrando il titolo dell'indicatore e il valore sintetico principale (@uc29_1).
- *Scenari alternativi*:
  - Se il confronto temporale è abilitato sulla scheda KPI, il sistema mostra anche lo scostamento rispetto al periodo precedente (@uc29_2).
- *Inclusioni*:
  - @uc29_1
- *Estensioni*:
  - @uc29_2

===== UC29.1 — Visualizzazione valore sintetico KPI <uc29_1>

- *Attore principale*: Visualizzatore
- *Pre-condizioni*:
  - Il widget *Scheda KPI* ha caricato correttamente i dati dal Data Warehouse#super[G].
- *Post-condizioni*:
  - Il sistema mostra il valore aggregato formattato secondo l'unità di misura configurata (es. valuta, quantità, giorni).
- *Scenario principale*:
  1. Il sistema visualizza in evidenza il valore numerico sintetico dell'indicatore (es. fatturato totale, ordini evasi, tempi medi di consegna).

===== UC29.2 — Visualizzazione variazione rispetto al periodo precedente <uc29_2>

- *Attore principale*: Visualizzatore
- *Pre-condizioni*:
  - Il widget *Scheda KPI* (@uc29) ha il confronto temporale abilitato e dispone dei dati del periodo di riferimento.
- *Post-condizioni*:
  - Il sistema mostra lo scostamento percentuale positivo o negativo rispetto al periodo precedente.
- *Scenario principale*:
  1. Il sistema visualizza la variazione percentuale corredata da un indicatore visivo di tendenza (crescita o calo).

==== UC30 — Visualizzazione widget Grafico a barre <uc30>

- *Attore principale*: Visualizzatore
- *Pre-condizioni*:
  - L'Utente sta consultando una dashboard (@uc26) contenente almeno un widget di tipo *Grafico a barre*.
- *Post-condizioni*:
  - L'Utente visualizza il confronto tra categorie o periodi mediante barre proporzionali ai valori delle metriche.
- *Scenario principale*:
  1. Il sistema renderizza il grafico a barre con assi, etichette e serie configurate.
- *Scenari alternativi*:
  - L'Utente ispeziona i valori puntuali delle singole barre tramite tooltip (@uc30_1).
- *Estensioni*:
  - @uc30_1

===== UC30.1 — Ispezione valori tramite tooltip su grafico a barre <uc30_1>

- *Attore principale*: Visualizzatore
- *Pre-condizioni*:
  - Un widget *Grafico a barre* (@uc30) è visualizzato nella dashboard.
- *Post-condizioni*:
  - Il sistema mostra un riquadro informativo (*tooltip*) contenente la categoria e il valore numerico esatto della barra selezionata.
- *Scenario principale*:
  1. L'Utente posiziona il puntatore (o tocca da dispositivo mobile) su una barra del grafico.
  2. Il sistema visualizza il tooltip con i dettagli numerici corrispondenti.

==== UC31 — Visualizzazione widget Grafico a linee <uc31>

- *Attore principale*: Visualizzatore
- *Pre-condizioni*:
  - L'Utente sta consultando una dashboard (@uc26) contenente almeno un widget di tipo *Grafico a linee*.
- *Post-condizioni*:
  - L'Utente visualizza l'andamento temporale di una o più serie di dati (es. fatturato mensile, tempi di percorrenza).
- *Scenario principale*:
  1. Il sistema renderizza il grafico a linee tracciando l'evoluzione delle metriche lungo l'asse temporale.
- *Scenari alternativi*:
  - L'Utente ispeziona i singoli punti della serie tramite tooltip (@uc31_1).
- *Estensioni*:
  - @uc31_1

===== UC31.1 — Ispezione punti temporali tramite tooltip <uc31_1>

- *Attore principale*: Visualizzatore
- *Pre-condizioni*:
  - Un widget *Grafico a linee* (@uc31) è visualizzato nella dashboard.
- *Post-condizioni*:
  - Il sistema mostra un tooltip con l'istante temporale e il valore esatto delle serie in quel punto.
- *Scenario principale*:
  1. L'Utente posiziona il cursore in corrispondenza di un punto lungo la linea del grafico.
  2. Il sistema visualizza il tooltip con il riferimento temporale e i relativi valori.

==== UC32 — Visualizzazione widget Grafico a torta <uc32>

- *Attore principale*: Visualizzatore
- *Pre-condizioni*:
  - L'Utente sta consultando una dashboard (@uc26) contenente almeno un widget di tipo *Grafico a torta* (o ad anello).
- *Post-condizioni*:
  - L'Utente visualizza la ripartizione percentuale di una misura suddivisa per categorie.
- *Scenario principale*:
  1. Il sistema renderizza il grafico a torta suddividendo il totale in settori proporzionali ai valori di ciascuna categoria.
  2. L'Utente consulta la legenda e le quote percentuali associate (@uc32_1).
- *Inclusioni*:
  - @uc32_1

===== UC32.1 — Visualizzazione legenda e percentuali <uc32_1>

- *Attore principale*: Visualizzatore
- *Pre-condizioni*:
  - Un widget *Grafico a torta* (@uc32) è visualizzato nella dashboard.
- *Post-condizioni*:
  - L'Utente legge le associazioni tra colori, etichette di categoria e relativo peso percentuale.
- *Scenario principale*:
  1. Il sistema mostra la legenda del grafico e le percentuali (o i valori al passaggio del cursore) per ogni settore.

==== UC33 — Visualizzazione widget Indicatore a quadrante (Gauge) <uc33>

#figure(
  image("/src/shared/diagrammi/uc33_uc37_widget_avanzati.svg", width: 95%),
  caption: [UC33, UC34, UC34.1, UC34.2, UC35, UC35.1, UC36, UC36.1, UC37 — Visualizzazione widget avanzati e modalità focus],
) <fig:uc33_uc37_widget_avanzati>

- *Attore principale*: Visualizzatore
- *Pre-condizioni*:
  - L'Utente sta consultando una dashboard (@uc26) contenente almeno un widget di tipo *Indicatore a quadrante (Gauge)*.
- *Post-condizioni*:
  - L'Utente visualizza il grado di raggiungimento di un valore target rispetto alle soglie configurate.
- *Scenario principale*:
  1. Il sistema renderizza l'indicatore a quadrante mostrando il valore attuale, l'intervallo di riferimento e le fasce di soglia.

==== UC34 — Visualizzazione widget Tabella standard <uc34>

- *Attore principale*: Visualizzatore
- *Pre-condizioni*:
  - L'Utente sta consultando una dashboard (@uc26) contenente almeno un widget di tipo *Tabella standard*.
- *Post-condizioni*:
  - L'Utente visualizza i dati analitici organizzati in righe e colonne.
- *Scenario principale*:
  1. Il sistema renderizza la tabella con intestazioni di colonna e record restituiti dal Data Warehouse#super[G].
- *Scenari alternativi*:
  - L'Utente ordina i record cliccando sull'intestazione di una colonna (@uc34_1).
  - L'Utente naviga tra le pagine dei record restituiti nella tabella (@uc34_2).
- *Estensioni*:
  - @uc34_1
  - @uc34_2

===== UC34.1 — Ordinamento colonne tabella <uc34_1>

- *Attore principale*: Visualizzatore
- *Pre-condizioni*:
  - Un widget *Tabella standard* (@uc34) è visualizzato nella dashboard.
- *Post-condizioni*:
  - Le righe della tabella vengono ordinate in senso crescente o decrescente rispetto alla colonna selezionata.
- *Scenario principale*:
  1. L'Utente clicca sull'intestazione della colonna desiderata.
  2. Il sistema riordina i record visualizzati alternando l'ordinamento ascendente e discendente.

===== UC34.2 — Paginazione tabella <uc34_2>

- *Attore principale*: Visualizzatore
- *Pre-condizioni*:
  - Un widget *Tabella standard* (@uc34) contiene un numero di record superiore al limite visualizzabile in una singola pagina.
- *Post-condizioni*:
  - Il sistema visualizza la pagina di record richiesta dall'Utente.
- *Scenario principale*:
  1. L'Utente utilizza i controlli di paginazione in calce alla tabella per spostarsi alla pagina successiva, precedente o specifica.
  2. Il sistema aggiorna il sottoinsieme di righe visualizzate.

==== UC35 — Visualizzazione widget Tabella pivot <uc35>

- *Attore principale*: Visualizzatore
- *Pre-condizioni*:
  - L'Utente sta consultando una dashboard (@uc26) contenente almeno un widget di tipo *Tabella pivot*.
- *Post-condizioni*:
  - L'Utente visualizza una matrice multidimensionale con aggregazioni incrociate su righe, colonne e totali.
- *Scenario principale*:
  1. Il sistema renderizza la tabella pivot calcolando i valori aggregati all'incrocio delle dimensioni configurate.
- *Scenari alternativi*:
  - L'Utente espande o comprime i raggruppamenti gerarchici della tabella pivot (@uc35_1).
- *Estensioni*:
  - @uc35_1

===== UC35.1 — Espansione e compressione livelli pivot <uc35_1>

- *Attore principale*: Visualizzatore
- *Pre-condizioni*:
  - Un widget *Tabella pivot* (@uc35) con dimensioni gerarchiche è visualizzato nella dashboard.
- *Post-condizioni*:
  - Il livello di dettaglio delle righe o colonne della tabella pivot viene espanso o compresso.
- *Scenario principale*:
  1. L'Utente clicca sul controllo di espansione/compressione accanto a un raggruppamento gerarchico.
  2. Il sistema mostra o nasconde i sottolivelli corrispondenti ricalcolando la vista.

==== UC36 — Visualizzazione widget Mappa geografica <uc36>

- *Attore principale*: Visualizzatore
- *Pre-condizioni*:
  - L'Utente sta consultando una dashboard (@uc26) contenente almeno un widget di tipo *Mappa geografica*.
- *Post-condizioni*:
  - L'Utente visualizza la distribuzione territoriale delle metriche (regioni, province o aree di consegna) su mappa interattiva.
- *Scenario principale*:
  1. Il sistema renderizza la mappa geografica colorando o marcando le aree territoriali in base all'intensità della metrica.
- *Scenari alternativi*:
  - L'Utente ispeziona i valori associati a una specifica area territoriale (@uc36_1).
- *Estensioni*:
  - @uc36_1

===== UC36.1 — Ispezione area geografica su mappa <uc36_1>

- *Attore principale*: Visualizzatore
- *Pre-condizioni*:
  - Un widget *Mappa geografica* (@uc36) è visualizzato nella dashboard.
- *Post-condizioni*:
  - Il sistema mostra il nome dell'area territoriale e il valore numerico della metrica corrispondente.
- *Scenario principale*:
  1. L'Utente posiziona il cursore o seleziona una regione, provincia o punto di consegna sulla mappa.
  2. Il sistema visualizza il tooltip con i dettagli dell'area selezionata.

==== UC37 — Visualizzazione widget a schermo intero (Focus) <uc37>

- *Attore principale*: Visualizzatore
- *Pre-condizioni*:
  - L'Utente sta consultando una dashboard (@uc26) contenente almeno un widget.
- *Post-condizioni*:
  - Il widget selezionato viene ingrandito temporaneamente a tutto schermo per agevolarne l'analisi dettagliata.
- *Scenario principale*:
  1. L'Utente seleziona il comando di espansione a schermo intero (*Focus*) sull'intestazione di un widget.
  2. Il sistema apre il widget in modalità modale a tutto schermo mantenendone l'interattività.
  3. L'Utente può chiudere la vista *Focus* per tornare alla griglia completa della dashboard.

==== UC38 — Errore caricamento dati di un widget <uc38>

- *Attore principale*: Visualizzatore
- *Pre-condizioni*:
  - L'Utente sta consultando una dashboard (@uc26) e l'interrogazione ai dati di uno specifico widget fallisce o va in timeout.
- *Post-condizioni*:
  - Il sistema mostra un messaggio di errore circoscritto esclusivamente al widget interessato, garantendo la normale fruizione di tutti gli altri widget della dashboard (@uc26).
- *Scenario principale*:
  1. Il backend rileva un errore o un timeout durante l'esecuzione della query per un singolo widget della dashboard.
  2. Il sistema visualizza un avviso informativo all'interno del riquadro del widget fallito senza bloccare il caricamento del resto della dashboard.

==== UC39 — Applicazione filtri trasversali alla dashboard <uc39>

#figure(
  image("/src/shared/diagrammi/uc39_41_filtri_intervallo.svg", width: 95%),
  caption: [UC39, UC40, UC41, UC48 — Applicazione di filtri trasversali alla dashboard],
) <fig:uc39_uc40_filtri>

- *Attore principale*: Visualizzatore
- *Pre-condizioni*:
  - L'Utente sta consultando una dashboard (@uc26).
- *Post-condizioni*:
  - Tutti i widget compatibili della dashboard vengono aggiornati dinamicamente
    in base ai criteri di filtro selezionati.
- *Scenario principale*:
  1. L'Utente interagisce con la barra dei filtri globali della dashboard.
  2. L'Utente imposta uno o più criteri di filtraggio (es. intervallo temporale @uc40).
  3. Il sistema propaga i filtri a tutti i widget compatibili e ne aggiorna le visualizzazioni.
- *Estensioni*:
  - @uc40 — Filtro trasversale per intervallo temporale

==== UC40 — Filtro trasversale per intervallo temporale <uc40>

- *Attore principale*: Visualizzatore
- *Pre-condizioni*:
  - L'Utente sta consultando una dashboard (@uc26) e intende filtrarne i dati
    per periodo tramite la barra dei filtri globali (@uc39).
- *Post-condizioni*:
  - Tutti i widget compatibili della dashboard mostrano esclusivamente i dati
    relativi all'intervallo temporale selezionato.
- *Scenario principale*:
  1. L'Utente apre il selettore temporale nella barra dei filtri della dashboard.
  2. L'Utente sceglie un periodo predefinito (es. anno corrente, ultimo trimestre,
     ultimo mese) oppure specifica una data di inizio e una data di fine personalizzate.
  3. Il sistema applica il filtro temporale e aggiorna tutti i widget della dashboard.
- *Estensioni*:
  - @uc41 — Intervallo temporale non valido
  - @uc48 — Nessun dato disponibile per i filtri selezionati

==== UC41 — Intervallo temporale non valido <uc41>

- *Attore principale*: Visualizzatore
- *Pre-condizioni*:
  - L'Utente sta impostando un filtro temporale (@uc40).
  - La data di inizio selezionata è cronologicamente successiva alla data di fine.
- *Post-condizioni*:
  - Il sistema impedisce l'applicazione del filtro non valido.
  - I widget della dashboard mantengono i dati visualizzati in precedenza.
- *Scenario principale*:
  1. L'Utente specifica una data di inizio successiva alla data di fine.
  2. Il sistema rileva l'incoerenza dell'intervallo temporale e blocca l'aggiornamento.
  3. Il sistema mostra un messaggio di errore che segnala l'intervallo non valido.

==== UC42 — Filtro trasversale per area geografica <uc42>

#figure(
  image("/src/shared/diagrammi/uc42_44_filtri_dimensionali.svg", width: 95%),
  caption: [UC42, UC43, UC44, UC48 — Filtri trasversali dimensionali],
) <fig:uc42_44_filtri_dimensionali>

- *Attore principale*: Visualizzatore
- *Pre-condizioni*:
  - L'Utente sta consultando una dashboard (@uc26).
- *Post-condizioni*:
  - Tutti i widget compatibili della dashboard mostrano esclusivamente i dati relativi all'area geografica, regione o provincia selezionata.
- *Scenario principale*:
  1. L'Utente seleziona il filtro *Area* nella barra dei filtri globali della dashboard.
  2. L'Utente sceglie una o più aree geografiche, regioni o province disponibili.
  3. Il sistema aggiorna in modo coordinato tutti i widget della dashboard in base alla selezione geografica.
- *Estensioni*:
  - @uc48 — Nessun dato disponibile per i filtri selezionati

==== UC43 — Filtro trasversale per linea di prodotto <uc43>

- *Attore principale*: Visualizzatore
- *Pre-condizioni*:
  - L'Utente sta consultando una dashboard (@uc26).
- *Post-condizioni*:
  - Tutti i widget compatibili della dashboard mostrano esclusivamente i dati relativi alla linea o categoria di prodotto selezionata.
- *Scenario principale*:
  1. L'Utente seleziona il filtro *Linea prodotto* nella barra dei filtri globali della dashboard.
  2. L'Utente sceglie una o più linee o categorie di prodotto di interesse.
  3. Il sistema aggiorna tutti i widget della dashboard filtrando le metriche per le linee di prodotto selezionate.
- *Estensioni*:
  - @uc48 — Nessun dato disponibile per i filtri selezionati

==== UC44 — Filtro trasversale per agente o vettore logistico <uc44>

- *Attore principale*: Visualizzatore
- *Pre-condizioni*:
  - L'Utente sta consultando una dashboard (@uc26).
- *Post-condizioni*:
  - Tutti i widget compatibili della dashboard mostrano esclusivamente i dati commerciali o di consegna associati all'agente, cliente o vettore logistico selezionato.
- *Scenario principale*:
  1. L'Utente seleziona il filtro *Agente#super[G]* nella barra dei filtri globali della dashboard.
  2. L'Utente sceglie uno o più agenti, clienti o vettori logistici di interesse.
  3. Il sistema aggiorna tutti i widget della dashboard visualizzando i dati filtrati per i soggetti selezionati.
- *Estensioni*:
  - @uc48 — Nessun dato disponibile per i filtri selezionati

==== UC45 — Combinazione multipla di filtri trasversali <uc45>

#figure(
  image("/src/shared/diagrammi/uc45_47_gestione_filtri.svg", width: 95%),
  caption: [UC45, UC46, UC47, UC41, UC48 — Combinazione e gestione filtri attivi],
) <fig:uc45_47_gestione_filtri>

- *Attore principale*: Visualizzatore
- *Pre-condizioni*:
  - L'Utente sta consultando una dashboard (@uc26).
- *Post-condizioni*:
  - Tutti i criteri di filtro vengono applicati simultaneamente in intersezione logica sull'intera dashboard; tutti i widget mostrano esclusivamente i dati che soddisfano congiuntamente i filtri attivi.
- *Scenario principale*:
  1. L'Utente imposta più criteri trasversali combinati (es. @uc40, @uc42, @uc43, @uc44).
  2. Il sistema combina i filtri attivi ed esegue l'interrogazione verso il Data Warehouse#super[G].
  3. Il sistema aggiorna tutti i widget della dashboard con i dati risultanti dall'intersezione dei filtri.
- *Estensioni*:
  - @uc41 — Intervallo temporale non valido
  - @uc48 — Nessun dato disponibile per i filtri selezionati

==== UC46 — Rimozione singolo filtro trasversale <uc46>

- *Attore principale*: Visualizzatore
- *Pre-condizioni*:
  - L'Utente sta consultando una dashboard (@uc26) su cui è attivo almeno un filtro trasversale.
- *Post-condizioni*:
  - Il singolo criterio di filtro rimosso viene riportato al valore predefinito; gli altri filtri eventualmente attivi restano invariati e tutti i widget vengono ricalcolati di conseguenza.
- *Scenario principale*:
  1. L'Utente individua nella barra dei filtri il criterio singolo da disattivare.
  2. L'Utente rimuove o deseleziona il singolo filtro mantenendo invariati gli altri criteri attivi.
  3. Il sistema aggiorna i widget della dashboard applicando esclusivamente i filtri ancora attivi.

==== UC47 — Reset completo dei filtri trasversali <uc47>

- *Attore principale*: Visualizzatore
- *Pre-condizioni*:
  - L'Utente sta consultando una dashboard (@uc26) con uno o più filtri trasversali modificati rispetto ai valori predefiniti.
- *Post-condizioni*:
  - Tutti i filtri trasversali vengono ripristinati ai rispettivi valori predefiniti e tutti i widget si aggiornano di conseguenza.
- *Scenario principale*:
  1. L'Utente seleziona il comando di ripristino completo dei filtri nella barra dei filtri globali.
  2. Il sistema reimposta simultaneamente tutti i filtri ai valori predefiniti della dashboard.
  3. Il sistema aggiorna tutti i widget della dashboard.

==== UC48 — Nessun dato disponibile per i filtri selezionati <uc48>

- *Attore principale*: Visualizzatore
- *Pre-condizioni*:
  - L'Utente ha applicato un filtro temporale (@uc40).
  - L'intervallo temporale selezionato non restituisce alcun record dal Data Warehouse.
- *Post-condizioni*:
  - Il sistema mostra uno stato informativo nei widget senza generare errori bloccanti.
  - La barra dei filtri rimane attiva per consentire modifiche.
- *Scenario principale*:
  1. Il sistema interroga il Data Warehouse con il filtro temporale selezionato
     e rileva l'assenza di record corrispondenti.
  2. Il sistema mostra nei widget un messaggio informativo che segnala
     l'assenza di dati per il periodo selezionato.
  3. L'Utente può modificare o rimuovere il filtro applicato.

  ==== UC49 — Esplorazione dei dati tramite drill-down <uc49>

#figure(
  image("/src/shared/diagrammi/uc49_50_drill_down_up.svg", width: 95%),
  caption: [UC49, UC50 — Esplorazione dati tramite drill-down e drill-up],
) <fig:uc49_50_drill_down_up>

- *Attore principale*: Visualizzatore
- *Pre-condizioni*:
  - L'Utente sta consultando una dashboard (@uc26) contenente almeno un widget con dimensioni gerarchiche esplorabili (es. *Anno* → *Trimestre* → *Mese*, *Area geografica* → *Regione* → *Provincia*, *Linea prodotto* → *Articolo*).
- *Post-condizioni*:
  - Il widget mostra i dati al livello di dettaglio gerarchico immediatamente inferiore per l'elemento selezionato; il sistema rende visibile il riferimento al livello corrente per consentire la successiva risalita (@uc50).
- *Scenario principale*:
  1. L'Utente interagisce con un elemento di un widget (es. barra di un grafico, riga di una tabella pivot o area su mappa).
  2. Il sistema individua il livello gerarchico successivo associato all'elemento e interroga il Data Warehouse#super[G] per i dati di dettaglio.
  3. Il widget si aggiorna mostrando i valori al livello gerarchico inferiore.

==== UC50 — Risalita gerarchica tramite drill-up <uc50>

- *Attore principale*: Visualizzatore
- *Pre-condizioni*:
  - L'Utente ha precedentemente eseguito almeno un'operazione di drill-down (@uc49) su un widget della dashboard corrente.
- *Post-condizioni*:
  - Il widget torna a visualizzare il livello di aggregazione gerarchica precedente.
- *Scenario principale*:
  1. L'Utente seleziona il controllo di risalita nel widget (es. pulsante *Drill-up* o livello superiore nel percorso di navigazione).
  2. Il sistema recupera i dati aggregati del livello gerarchico superiore.
  3. Il widget si aggiorna ripristinando la vista al livello di aggregazione precedente.

==== UC51 — Esportazione dashboard in PDF <uc51>

#figure(
  image("/src/shared/diagrammi/uc51_54_esportazione.svg", width: 95%),
  caption: [UC51, UC52, UC53, UC54 — Esportazione contenuti e dati],
) <fig:uc51_54_esportazione>

- *Attore principale*: Visualizzatore
- *Pre-condizioni*:
  - L'Utente sta consultando una dashboard (@uc26).
- *Post-condizioni*:
  - Il sistema genera un file `.pdf` che preserva layout, widget e stato dei filtri della dashboard corrente e ne avvia il download sul dispositivo dell'utente.
- *Scenario principale*:
  1. L'Utente seleziona l'opzione di esportazione *PDF* nella barra superiore della dashboard.
  2. Il sistema elabora la vista corrente della dashboard, comprensiva di layout, visualizzazioni e filtri attivi.
  3. Il sistema genera il documento PDF e lo fornisce per il download all'Utente.
- *Estensioni*:
  - @uc54 — Errore durante l'esportazione

==== UC52 — Esportazione dati dashboard in Excel <uc52>

- *Attore principale*: Visualizzatore
- *Pre-condizioni*:
  - L'Utente sta consultando una dashboard (@uc26).
- *Post-condizioni*:
  - Il sistema genera un file `.xlsx` contenente i dati sottostanti ai widget della dashboard, coerenti con i filtri attivi, e ne avvia il download.
- *Scenario principale*:
  1. L'Utente seleziona l'opzione di esportazione *Excel* nella barra superiore della dashboard.
  2. Il sistema raccoglie dal backend i dati sottostanti ai widget filtrati secondo lo stato corrente.
  3. Il sistema genera il file `.xlsx` e ne avvia il download sul dispositivo dell'Utente.
- *Estensioni*:
  - @uc54 — Errore durante l'esportazione

==== UC53 — Esportazione dati singolo widget <uc53>

- *Attore principale*: Visualizzatore
- *Pre-condizioni*:
  - L'Utente sta consultando una dashboard (@uc26) contenente almeno un widget popolato.
- *Post-condizioni*:
  - Il sistema genera un file `.xlsx` o `.csv` contenente i dati specifici del widget selezionato, rispettando i filtri e l'eventuale livello di drill-down attivo, e ne avvia il download.
- *Scenario principale*:
  1. L'Utente apre il menu opzioni di un singolo widget (es. tabella, tabella pivot o grafico).
  2. L'Utente seleziona la funzione di esportazione scegliendo il formato Excel (`.xlsx`) oppure CSV (`.csv`).
  3. Il sistema estrae i dati del singolo widget, genera il file nel formato richiesto e avvia il download.
- *Estensioni*:
  - @uc54 — Errore durante l'esportazione

==== UC54 — Errore durante l'esportazione <uc54>

- *Attore principale*: Visualizzatore
- *Pre-condizioni*:
  - L'Utente ha avviato un'esportazione (@uc51, @uc52 o @uc53).
  - Si è verificato un errore durante la generazione o il download del file.
- *Post-condizioni*:
  - L'esportazione viene interrotta in modo sicuro senza alterare lo stato della dashboard in consultazione.
  - Il sistema mostra una notifica di errore all'Utente.
- *Scenario principale*:
  1. Il sistema rileva l'impossibilità di generare o trasferire correttamente il file di esportazione.
  2. Il sistema interrompe la procedura e mostra una notifica di errore all'Utente.

==== UC55 — Visualizzazione data ultimo aggiornamento Data Warehouse <uc55>

#figure(
  image("/src/shared/diagrammi/uc55_56_stato_dashboard.svg", width: 95%),
  caption: [UC55, UC56 — Stato dati del Data Warehouse e stato vuoto widget],
) <fig:uc55_56_stato_dashboard>

- *Attore principale*: Visualizzatore
- *Pre-condizioni*:
  - L'Utente sta consultando una dashboard (@uc26).
- *Post-condizioni*:
  - L'Utente visualizza nell'intestazione della dashboard il timestamp dell'ultima sincronizzazione completata dei dati dall'ERP#super[G] verso il Data Warehouse#super[G].
- *Scenario principale*:
  1. L'Utente accede alla vista di consultazione di una dashboard.
  2. Il sistema legge i metadati dell'ultima esecuzione ETL#super[G] completata e mostra nell'intestazione della dashboard il riferimento temporale dell'ultimo aggiornamento.
  3. L'Utente verifica l'aggiornamento dei dati consultati.

==== UC56 — Visualizzazione stato vuoto su widget privo di dati <uc56>

- *Attore principale*: Visualizzatore
- *Pre-condizioni*:
  - L'Utente sta consultando una dashboard (@uc26) contenente almeno un widget configurato per il quale non sono ancora presenti dati nel Data Warehouse#super[G].
- *Post-condizioni*:
  - Il widget privo di dati mostra un avviso grafico pulito (_empty state_) al posto di un riquadro vuoto o di un errore tecnico; i restanti widget della dashboard vengono renderizzati regolarmente.
- *Scenario principale*:
  1. Il sistema carica i dati dei widget della dashboard e rileva che per un widget configurato non sono disponibili dati.
  2. Il sistema visualizza nel riquadro del widget interessato un'indicazione grafica chiara dell'assenza di dati.

==== UC57 — Salvataggio combinazione filtri preferita <uc57>

#figure(
  image("/src/shared/diagrammi/uc57_58_filtri_salvati.svg", width: 95%),
  caption: [UC57, UC58, UC48 — Salvataggio e applicazione filtri preferiti],
) <fig:uc57_58_filtri_salvati>

- *Attore principale*: Visualizzatore
- *Pre-condizioni*:
  - L'Utente sta consultando una dashboard (@uc26) e ha selezionato almeno un filtro trasversale.
- *Post-condizioni*:
  - La combinazione corrente di filtri trasversali viene salvata lato server, associata all'account dell'Utente e alla dashboard corrente.
- *Scenario principale*:
  1. L'Utente imposta i criteri desiderati nella barra dei filtri globali.
  2. L'Utente seleziona l'opzione di salvataggio della combinazione di filtri e le assegna un nome identificativo.
  3. Il sistema salva la configurazione dei filtri lato server e conferma l'operazione all'Utente.

==== UC58 — Applicazione combinazione filtri salvata <uc58>

- *Attore principale*: Visualizzatore
- *Pre-condizioni*:
  - L'Utente sta consultando una dashboard (@uc26) per la quale dispone di almeno una combinazione di filtri salvata (@uc57).
- *Post-condizioni*:
  - Tutti i criteri inclusi nella combinazione salvata vengono applicati alla barra dei filtri globali e tutti i widget della dashboard vengono aggiornati di conseguenza.
- *Scenario principale*:
  1. L'Utente apre l'elenco delle combinazioni di filtri preferite nella barra dei filtri della dashboard.
  2. L'Utente seleziona con un clic la combinazione salvata desiderata.
  3. Il sistema imposta i criteri di filtro salvati e aggiorna tutti i widget della dashboard.
- *Estensioni*:
  - @uc48 — Nessun dato disponibile per i filtri selezionati

==== UC59 — Consultazione insight automatici sulla dashboard <uc59>

#figure(
  image("/src/shared/diagrammi/uc59_60_assistente_ai.svg", width: 95%),
  caption: [UC59, UC60 — Assistente AI in modalità consultazione],
) <fig:uc59_60_assistente_ai>

- *Attore principale*: Visualizzatore
- *Pre-condizioni*:
  - L'Utente sta consultando una dashboard (@uc26) con dati disponibili.
  - Il layer AI#super[G] ha generato gli insight automatici sui dati visualizzati nella dashboard corrente.
- *Post-condizioni*:
  - L'Utente legge nel riquadro dedicato i riassunti narrativi generati automaticamente dall'AI riguardo ad anomalie, scostamenti significativi, tendenze e stagionalità.
- *Scenario principale*:
  1. L'Utente apre o aggiorna la dashboard in modalità consultazione.
  2. Il sistema e il layer AI analizzano i dati visualizzati, producendo riassunti narrativi con controlli di coerenza.
  3. L'Utente consulta nel riquadro degli _Insight automatici_ le segnalazioni su anomalie, scostamenti, tendenze e stagionalità.

==== UC60 — Richiesta spiegazione contestuale su un KPI o grafico <uc60>

- *Attore principale*: Visualizzatore
- *Pre-condizioni*:
  - L'Utente sta consultando una dashboard (@uc26) con almeno un KPI#super[G] o grafico visualizzato.
  - Il pannello conversazionale dell'Assistente AI è disponibile in modalità consultazione.
- *Post-condizioni*:
  - L'Utente riceve nel pannello conversazionale una spiegazione contestuale basata sui dati sottostanti al KPI o al grafico indicato; la configurazione e i widget della dashboard restano inalterati.
- *Scenario principale*:
  1. L'Utente osserva un fenomeno o valore di interesse su un KPI o grafico della dashboard (es. un calo delle vendite o uno scostamento del margine).
  2. L'Utente apre il pannello dell'Assistente AI e formula in linguaggio naturale una domanda di approfondimento relativa all'indicatore o al grafico selezionato.
  3. Il sistema elabora la richiesta tramite il layer AI operando esclusivamente sui dati e metadati della piattaforma e ne verifica la coerenza.
  4. L'Assistente AI mostra la spiegazione contestuale nel pannello conversazionale senza modificare la dashboard.
