#import "../../Templates/templateDocumentiGenerici.typ": report
#import "../../lib/libRequisiti.typ": uc, uc-diagram, setup-uc
#show: setup-uc

#show: report.with(
  titolo: "Analisi dei Requisiti",
  stato: "In verifica",
  versione: "0.8.5",
  tipo-documento: "Documento Esterno",
  indice-depth: 5,
  registro-modifiche: (
    ("0.8.5", "30/12/2026", "Pietro Giulio Bassi", "Davide Loparco", "Risoluzione contraddizione circolare UC148/UC149, rimozione passo 4 in UC110, ricollocazione UC110–UC113 in Utente autenticato e UC122–UC122.2 in Visualizzatore, correzione refusi Typst, aggiunta Extension Points formali, aggiornamento attore UC68.1 e rimozione riferimento improprio UC9 in UC131, inserimento UC99 e UC101 in UC86, correzione terminazione UC85/UC88, uniformazione scenari di errore ERP/DW/ETL e aggiunta UC condivisione dashboard e Undo/Redo"),
    ("0.8.4", "28/12/2026", "Pietro Giulio Bassi", "Davide Loparco", "Rinumerazione e correzione dettagli UC da 125 a 154 + Revisione finale"),
    ("0.8.3", "28/12/2026", "Pietro Giulio Bassi", "Davide Loparco", "Ristrutturazione totale degli UC da 107 a 125 per adattarsi alle richieste sulla generalizzazione come mutua esclusione del professor Cardin e per gestire correttamente gli scenari di errore, le inclusioni e le estensioni"),
    ("0.8.2", "28/12/2026", "Pietro Giulio Bassi", "Davide Loparco", "Ristrutturazione totale degli UC da 59 a 107 per adattarsi alle richieste sulla generalizzazione come mutua esclusione del professor Cardin e per gestire correttamente gli scenari di errore"),
    ("0.8.1", "27/12/2026", "Pietro Giulio Bassi", "Davide Loparco", " Ristrutturazione totale degli UC da 21 a 58 per adattarsi alle richieste sulla generalizzazione come mutua esclusione del professor Cardin"),
    ("0.8.0", "26/12/2026", "Pietro Giulio Bassi", "Davide Loparco", " Reintegrazione degli EC come UC, revisione complessiva, correzione della logica degli EC e varie correzioni logiche"),
    ("0.7.0", "16/12/2026", "Roberto Piovesan", "Pietro Giulio Bassi", "Distinzione tra Casi d'Uso (UC) e Scenari d'Errore (EC)"),
    ("0.6.1", "13/12/2026", "Roberto Piovesan", "Mattia Cadamuro", "Correzioni e controllo dell'integrità del documento."),
    ("0.6.0", "11/12/2026", "DaXin Chen", "Mattia Cadamuro", "Stesura casi d'uso UC125–UC139 con relativi diagrammi UML."),
    ("0.5.0", "09/12/2026", "Roberto Piovesan", "Mattia Cadamuro", "Stesura casi d'uso UC100–UC124 e relativi diagrammi UML."),
    ("0.4.1", "04/12/2026", "Roberto Piovesan", "Mattia Cadamuro", "Aggiornamento casi d'uso secondo le correzioni del referente aziendale."),
    ("0.4.0", "04/12/2026", "Davide Loparco", "Mattia Cadamuro", "Stesura casi d'uso UC79–UC99 e relativi diagrammi UML."),
    ("0.3.1", "03/12/2026", "Marco Giacon", "Mattia Cadamuro", "Aggiunta diagrammi UML UC60-UC78 e correzioni generali."),
    ("0.3.0", "01/12/2026", "Marco Giacon", "Mattia Cadamuro", "Stesura UC60-UC78."),
    ("0.2.1", "30/11/2026", "Roberto Piovesan", "Mattia Cadamuro", "Stesura casi d'uso UC40–UC59."),
    ("0.2.0", "30/11/2026", "DaXin Chen", "Mattia Cadamuro", "Stesura dei casi d'uso UC1–UC20 e relativi diagrammi UML (allineamento al Verbale Esterno 16/11/2026)."),
    ("0.1.1", "29/11/2026", "Pietro Giulio Bassi", "Mattia Cadamuro", "Stesura casi d'uso UC21–UC39."),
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
1. *Raw Data Store*: livello di ingestione e persistenza che acquisisce e storicizza una copia fedele dei dati grezzi provenienti dal gestionale ERP aziendale tramite connettori standard (ODBC#super[G]) o middleware dedicato;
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

- *Utente Analista#super[G] / Decisore Aziendale* (es. direzione commerciale, controllo di gestione, responsabile logistica): utente autenticato — distinto operativamente nei profili *Visualizzatore (Viewer)* e *Creatore (Editor)* — che consulta le dashboard esistenti, applica filtri interattivi, costruisce nuove viste tramite l'editor *drag & drop*, esporta report e utilizza l'assistente AI per generare grafici o ottenere spiegazioni sui fenomeni di business;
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
- *Scenari alternativi* (se presenti): deviazioni o interruzioni del flusso principale dovute a scelte alternative dell'attore o a condizioni non di errore;
- *Scenari di errore* (se presenti): riferimenti ai casi d'uso che modellano condizioni di fallimento, validazione non riuscita, permessi negati, incompatibilità o *edge case* che interrompono o deviano il flusso principale;
- *Inclusioni* (se presenti): riferimenti a casi d'uso il cui comportamento è sempre incluso nell'esecuzione del caso d'uso corrente;
- *Estensioni* (se presenti): riferimenti a casi d'uso che descrivono scenari alternativi o opzionali attivabili al verificarsi di specifiche condizioni.
- *Generalizzazioni* (se presenti): riferimenti ai casi d'uso specializzati che ereditano comportamento e associazioni dal caso d'uso generale.
=== Struttura e convenzioni dei diagrammi UML <sec:convenzioni_diagrammi>

Ogni gruppo di casi d'uso è corredato da un diagramma UML che ne sintetizza graficamente i confini del sistema, gli attori coinvolti e le relazioni tra le funzionalità. In particolare, vengono utilizzate le seguenti notazioni standard:
- *Confine del sistema* (riquadro): delimita l'ambito applicativo di *SmartDashboard*, separando le funzionalità interne dagli attori esterni;
- *Attori* (figure stilizzate): posti all'esterno del confine, indicano gli utenti o i sistemi che avviano o partecipano alle interazioni;
- *Relazione `<<include>>`*: indica un caso d'uso il cui comportamento è sempre incluso ed eseguito all'interno del caso d'uso base;
- *Relazione `<<extend>>`*: indica un comportamento opzionale o alternativo che estende il caso d'uso base al verificarsi di specifiche condizioni;
- *Generalizzazione* (freccia continua con punta triangolare vuota): indica che un caso d'uso specializzato eredita associazioni e comportamento da un caso d'uso padre più generale;
- *Scenari di errore*: in conformità con la specifica UML 2.5.1, la relazione `<<extend>>` viene utilizzata esclusivamente per gli scenari alternativi che riconducono alle post-condizioni dello scenario principale e non per modellare errori che le sovrascrivono. Gli scenari di errore sono pertanto casi d'uso a tutti gli effetti, inclusi nella numerazione `UC`, ma nei diagrammi vengono collegati direttamente all'attore coinvolto senza frecce `<<extend>>` verso il caso d'uso base; il legame è espresso testualmente nella voce *Scenari di errore*. Per chiarezza espositiva, ogni caso d'uso compare nel proprio diagramma accanto a tutti i suoi scenari di errore.

La @fig:esempio_diagramma mostra un esempio semplificato della struttura adottata nei diagrammi del documento:

#figure(
  image("/src/shared/diagrammi/esempio_diagramma.svg", width: 80%),
  caption: [Esempio diagramma dei casi d'uso UML con attori, confine del sistema e relazioni di inclusione/estensione],
) <fig:esempio_diagramma> 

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
    [*Timer di sistema (Scheduler)*], [Entità temporale automatica che avvia periodicamente le operazioni schedulate dal sistema, quali il recupero in modalità *pull* dei dati dal *Gestionale ERP* via connettore ODBC.],
  ),
  caption: [Nomi degli attori e relativa descrizione],
) <tab:attori>

== Piattaforma SmartDashboard — Lista dei casi d'uso <sec:lista_casi_uso>

In questa sezione, il termine «sistema» si riferisce alla piattaforma *SmartDashboard*, considerata raggiungibile e operativa.

=== Attore principale — Utente non autenticato <sec:uc_utente_non_autenticato>

L'utente non autenticato è chiunque non abbia ancora effettuato l'accesso alla piattaforma *SmartDashboard* e intenda autenticarsi per usufruire delle funzionalità riservate.

#uc("uc_autenticazione_utente", [Autenticazione utente])

#figure(
  uc-diagram("/src/shared/diagrammi/uc1_uc4_autenticazione.svg", width: 90%),
  caption: [@uc_autenticazione_utente, @uc_inserimento_identificativo_email_username, @uc_inserimento_password, @uc_autenticazione_non_riuscita, @uc_accesso_con_account_sospeso, @uc_sessione_scaduta_o_token_non_valido — Autenticazione utente],
) <fig:uc1_uc4_autenticazione>

- *Attore principale*: Utente non autenticato
- *Pre-condizioni*:
  - L'Utente non è autenticato nel sistema e si trova nella pagina di accesso.
  - Per il completamento con successo dell'autenticazione, l'Utente dispone di un account registrato e attivo nella piattaforma.
- *Post-condizioni*:
  - Il sistema riconosce le credenziali e autentica l'Utente con il ruolo associato (*Visualizzatore*, *Creatore* o *Amministratore di Sistema*).
  - L'Utente accede alla propria area personale della web application.
- *Scenario principale*:
  1. L'Utente accede alla pagina di autenticazione della piattaforma.
  2. L'Utente inserisce il proprio identificativo (indirizzo email o nome utente) @uc_inserimento_identificativo_email_username.
  3. L'Utente inserisce la propria password @uc_inserimento_password.
  4. L'Utente conferma l'invio delle credenziali e il sistema avvia la sessione autenticata.
- *Scenari alternativi*:
  - L'account richiede la verifica tramite autenticazione a due fattori (@uc_autenticazione_a_due_fattori_2fa).
- *Scenari di errore*:
  - @uc_autenticazione_non_riuscita — Autenticazione non riuscita
  - @uc_accesso_con_account_sospeso — Accesso con account sospeso
  - @uc_sessione_scaduta_o_token_non_valido — Sessione scaduta o token non valido
- *Inclusioni*:
  - @uc_inserimento_identificativo_email_username — Inserimento identificativo 
  - @uc_inserimento_password — Inserimento password

#uc("uc_inserimento_identificativo_email_username", [Inserimento identificativo (email/username)], sub: true)

- *Attore principale*: Utente non autenticato
- *Pre-condizioni*:
  - L'Utente non è autenticato nel sistema.
- *Post-condizioni*:
  - Il sistema riceve l'identificativo inserito dall'Utente.
- *Scenario principale*:
  1. L'Utente inserisce l'indirizzo email o il nome utente associato al proprio account.

#uc("uc_inserimento_password", [Inserimento password], sub: true)

- *Attore principale*: Utente non autenticato
- *Pre-condizioni*:
  - L'Utente non è autenticato nel sistema.
- *Post-condizioni*:
  - Il sistema riceve la password inserita dall'Utente.
- *Scenario principale*:
  1. L'Utente inserisce la propria password di accesso.

#uc("uc_autenticazione_non_riuscita", [Autenticazione non riuscita])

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

#uc("uc_accesso_con_account_sospeso", [Accesso con account sospeso])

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

#uc("uc_sessione_scaduta_o_token_non_valido", [Sessione scaduta o token non valido])

- *Attore principale*: Utente non autenticato
- *Pre-condizioni*:
  - L'Utente disponeva di una sessione precedente il cui token di autenticazione è scaduto o è stato invalidato.
- *Post-condizioni*:
  - Il sistema nega l'accesso alle risorse protette e reindirizza l'Utente alla pagina di autenticazione.
- *Scenario principale*:
  1. L'Utente tenta di interagire con la piattaforma dopo la scadenza della sessione.
  2. Il sistema rileva il token non valido o scaduto e richiede una nuova autenticazione (@uc_autenticazione_utente).

#uc("uc_autenticazione_a_due_fattori_2fa", [Autenticazione a due fattori (2FA)])

#figure(
  uc-diagram("/src/shared/diagrammi/uc5_uc8_2fa.svg", width: 90%),
  caption: [@uc_autenticazione_a_due_fattori_2fa, @uc_re_invio_codice_2fa, @uc_codice_2fa_errato, @uc_codice_2fa_scaduto — Autenticazione a due fattori (2FA)],
) <fig:uc5_uc8_2fa>

- *Attore principale*: Utente non autenticato
- *Pre-condizioni*:
  - L'Utente non è autenticato nel sistema.
  - L'Utente ha superato il primo controllo di email/username e password (@uc_autenticazione_utente).
  - L'account dell'Utente ha l'autenticazione a due fattori (2FA) abilitata.
- *Post-condizioni*:
  - Il sistema verifica la validità del codice temporaneo e autentica l'Utente con il ruolo associato.
- *Scenario principale*:
  1. Il sistema genera e invia un codice temporaneo di verifica (2FA) all'Utente.
  2. L'Utente inserisce il codice ricevuto nell'apposito campo.
  3. Il sistema valida il codice e completa l'accesso alla piattaforma.
- *Scenari alternativi*:
  - L'Utente richiede il re-invio del codice 2FA (@uc_re_invio_codice_2fa).
- *Scenari di errore*:
  - @uc_codice_2fa_errato — Codice 2FA errato
  - @uc_codice_2fa_scaduto — Codice 2FA scaduto
- *Estensioni*:
  - @uc_re_invio_codice_2fa — Re-invio codice 2FA *(Punto di estensione: durante il passo 2, qualora l'Utente non abbia ricevuto il codice o richieda l'invio di un nuovo codice di verifica)*

#uc("uc_re_invio_codice_2fa", [Re-invio codice 2FA])

- *Attore principale*: Utente non autenticato
- *Pre-condizioni*:
  - L'Utente è in attesa di completare la verifica 2FA (@uc_autenticazione_a_due_fattori_2fa).
- *Post-condizioni*:
  - Il sistema genera un nuovo codice 2FA invalidando il precedente e lo invia all'Utente.
- *Scenario principale*:
  1. L'Utente richiede il re-invio del codice di verifica.
  2. Il sistema genera un nuovo codice temporaneo e lo trasmette all'Utente.

#uc("uc_codice_2fa_errato", [Codice 2FA errato])

- *Attore principale*: Utente non autenticato
- *Pre-condizioni*:
  - L'Utente ha superato il primo controllo delle credenziali e ha inserito un codice 2FA non corrispondente a quello generato.
- *Post-condizioni*:
  - Il sistema non completa l'autenticazione e mostra un messaggio di errore.
- *Scenario principale*:
  1. L'Utente invia un codice 2FA errato.
  2. Il sistema rifiuta il codice e segnala l'errore all'Utente.

#uc("uc_codice_2fa_scaduto", [Codice 2FA scaduto])

- *Attore principale*: Utente non autenticato
- *Pre-condizioni*:
  - L'Utente ha inserito un codice 2FA corretto ma oltre il limite temporale di validità.
- *Post-condizioni*:
  - Il sistema non completa l'autenticazione e invita l'Utente a richiedere un nuovo codice.
- *Scenario principale*:
  1. L'Utente invia un codice 2FA scaduto.
  2. Il sistema segnala la scadenza del codice temporaneo.

#uc("uc_impostazione_prima_password", [Impostazione prima password])

#figure(
  uc-diagram("/src/shared/diagrammi/uc9_uc12_impostazione_password.svg", width: 90%),
  caption: [@uc_impostazione_prima_password, @uc_inserimento_nuova_password_impostazione, @uc_conferma_nuova_password_impostazione, @uc_password_non_coincidenti, @uc_password_non_conforme_ai_criteri_di_sicurezza, @uc_link_di_impostazione_reimpostazione_password_scaduto — Impostazione prima password],
) <fig:uc9_uc12_impostazione_password>

- *Attore principale*: Utente non autenticato
- *Pre-condizioni*:
  - L'Utente non è autenticato nel sistema.
  - L'Utente è stato registrato dall'Amministratore e ha ricevuto l'email con il link di attivazione/impostazione della prima password.
- *Post-condizioni*:
  - La password dell'Utente viene salvata in forma sicura e l'account risulta pronto per l'accesso.
- *Scenario principale*:
  1. L'Utente apre il link di impostazione password ricevuto via email.
  2. L'Utente inserisce la nuova password (@uc_inserimento_nuova_password_impostazione).
  3. L'Utente reinserisce la password per conferma (@uc_conferma_nuova_password_impostazione).
  4. Il sistema verifica i criteri di sicurezza e salva la password associandola all'account.
- *Scenari di errore*:
  - @uc_password_non_coincidenti — Password non coincidenti
  - @uc_password_non_conforme_ai_criteri_di_sicurezza — Password non conforme ai criteri di sicurezza
  - @uc_link_di_impostazione_reimpostazione_password_scaduto — Link di impostazione/reimpostazione password scaduto
- *Inclusioni*:
  - @uc_inserimento_nuova_password_impostazione
  - @uc_conferma_nuova_password_impostazione

#uc("uc_inserimento_nuova_password_impostazione", [Inserimento nuova password], sub: true)

- *Attore principale*: Utente non autenticato
- *Pre-condizioni*:
  - L'Utente ha aperto un link valido per l'impostazione della password.
- *Post-condizioni*:
  - Il sistema riceve la nuova password digitata dall'Utente.
- *Scenario principale*:
  1. L'Utente digita la nuova password scelta nell'apposito campo.

#uc("uc_conferma_nuova_password_impostazione", [Conferma nuova password], sub: true)

- *Attore principale*: Utente non autenticato
- *Pre-condizioni*:
  - L'Utente ha inserito la nuova password (@uc_inserimento_nuova_password_impostazione).
- *Post-condizioni*:
  - Il sistema riceve la password di conferma e ne verifica la corrispondenza con la nuova password.
- *Scenario principale*:
  1. L'Utente reinserisce la nuova password nel campo di conferma.

#uc("uc_password_non_coincidenti", [Password non coincidenti])

- *Attore principale*: Utente non autenticato / Utente autenticato
- *Pre-condizioni*:
  - L'Utente sta impostando o modificando la password e ha inserito due valori differenti tra nuova password e campo di conferma.
- *Post-condizioni*:
  - Il sistema annulla il salvataggio della password e mostra un messaggio di errore.
- *Scenario principale*:
  1. L'Utente conferma l'invio di due password non coincidenti.
  2. Il sistema rileva la discrepanza e mostra il messaggio di errore all'Utente.

#uc("uc_password_non_conforme_ai_criteri_di_sicurezza", [Password non conforme ai criteri di sicurezza])

- *Attore principale*: Utente non autenticato / Utente autenticato
- *Pre-condizioni*:
  - L'Utente ha inserito una nuova password (in fase di attivazione, ripristino o modifica) che non soddisfa i requisiti minimi di sicurezza previsti dalla piattaforma.
- *Post-condizioni*:
  - Il sistema annulla il salvataggio della password e mostra i criteri di sicurezza richiesti.
- *Scenario principale*:
  1. L'Utente invia una password non conforme ai criteri di sicurezza.
  2. Il sistema blocca l'operazione e mostra il messaggio informativo con i requisiti da rispettare.

#uc("uc_link_di_impostazione_reimpostazione_password_scaduto", [Link di impostazione/reimpostazione password scaduto])

- *Attore principale*: Utente non autenticato
- *Pre-condizioni*:
  - L'Utente ha ricevuto un link temporaneo di impostazione o reimpostazione password il cui periodo di validità è trascorso.
- *Post-condizioni*:
  - Il sistema impedisce la procedura di impostazione/reimpostazione e mostra un messaggio di errore.
- *Scenario principale*:
  1. L'Utente accede tramite il link scaduto.
  2. Il sistema verifica la scadenza del token e notifica l'impossibilità di proseguire.

#uc("uc_richiesta_recupero_password_dimenticata", [Richiesta recupero password dimenticata])

#figure(
  uc-diagram("/src/shared/diagrammi/uc13_uc14_recupero_password.svg", width: 90%),
  caption: [@uc_richiesta_recupero_password_dimenticata, @uc_inserimento_email_per_recupero, @uc_email_non_associata_ad_alcun_account — Richiesta recupero password dimenticata],
) <fig:uc13_uc14_recupero_password>

- *Attore principale*: Utente non autenticato
- *Pre-condizioni*:
  - L'Utente non è autenticato nel sistema.
- *Post-condizioni*:
  - Il sistema genera un link temporaneo di reimpostazione e lo invia all'indirizzo email dell'Utente.
- *Scenario principale*:
  1. L'Utente seleziona l'opzione di recupero password dalla pagina di accesso.
  2. L'Utente inserisce l'indirizzo email associato al proprio account (@uc_inserimento_email_per_recupero).
  3. Il sistema verifica l'esistenza dell'account e invia l'email con il link di reimpostazione.
- *Scenari di errore*:
  - @uc_email_non_associata_ad_alcun_account — Email non associata ad alcun account
- *Inclusioni*:
  - @uc_inserimento_email_per_recupero

#uc("uc_inserimento_email_per_recupero", [Inserimento email per recupero], sub: true)

- *Attore principale*: Utente non autenticato
- *Pre-condizioni*:
  - L'Utente ha avviato la procedura di recupero password.
- *Post-condizioni*:
  - Il sistema riceve l'indirizzo email specificato dall'Utente.
- *Scenario principale*:
  1. L'Utente inserisce il proprio indirizzo email nell'apposito campo.

#uc("uc_email_non_associata_ad_alcun_account", [Email non associata ad alcun account])

- *Attore principale*: Utente non autenticato
- *Pre-condizioni*:
  - L'Utente ha inviato una richiesta di recupero password inserendo un indirizzo email non presente nel sistema.
- *Post-condizioni*:
  - Il sistema non invia alcuna email di ripristino e informa l'Utente dell'esito della verifica.
- *Scenario principale*:
  1. L'Utente inserisce un indirizzo email non associato ad alcun account.
  2. Il sistema rileva l'assenza dell'account e mostra il relativo messaggio informativo.

#uc("uc_reimpostazione_password_dimenticata", [Reimpostazione password dimenticata])

#figure(
  uc-diagram("/src/shared/diagrammi/uc15_reimpostazione_password.svg", width: 90%),
  caption: [@uc_reimpostazione_password_dimenticata, @uc_inserimento_nuova_password_di_ripristino, @uc_conferma_nuova_password_di_ripristino, @uc_password_non_coincidenti, @uc_password_non_conforme_ai_criteri_di_sicurezza, @uc_link_di_impostazione_reimpostazione_password_scaduto — Reimpostazione password dimenticata],
) <fig:uc15_reimpostazione_password>

- *Attore principale*: Utente non autenticato
- *Pre-condizioni*:
  - L'Utente non è autenticato nel sistema.
  - L'Utente ha effettuato la richiesta di recupero della password dimenticata (@uc_richiesta_recupero_password_dimenticata).
  - L'Utente ha ricevuto l'email di reimpostazione password (@uc_richiesta_recupero_password_dimenticata).
- *Post-condizioni*:
  - La password dell'Utente viene reimpostata in forma sicura.
  - Il sistema registra l'evento nei log di audit.
- *Scenario principale*:
  1. L'Utente clicca sul link temporaneo di reimpostazione ricevuto via email.
  2. L'Utente inserisce la nuova password (@uc_inserimento_nuova_password_di_ripristino).
  3. L'Utente inserisce la conferma della nuova password (@uc_conferma_nuova_password_di_ripristino).
  4. Il sistema verifica i criteri di sicurezza e aggiorna la password dell'account.
- *Scenari di errore*:
  - @uc_password_non_coincidenti — Password non coincidenti
  - @uc_password_non_conforme_ai_criteri_di_sicurezza — Password non conforme ai criteri di sicurezza
  - @uc_link_di_impostazione_reimpostazione_password_scaduto — Link di impostazione/reimpostazione password scaduto
- *Inclusioni*:
  - @uc_inserimento_nuova_password_di_ripristino
  - @uc_conferma_nuova_password_di_ripristino

#uc("uc_inserimento_nuova_password_di_ripristino", [Inserimento nuova password di ripristino], sub: true)

- *Attore principale*: Utente non autenticato
- *Pre-condizioni*:
  - L'Utente ha aperto un link valido per la reimpostazione della password.
- *Post-condizioni*:
  - Il sistema riceve la nuova password inserita dall'Utente.
- *Scenario principale*:
  1. L'Utente digita la nuova password desiderata nell'apposito campo.

#uc("uc_conferma_nuova_password_di_ripristino", [Conferma nuova password di ripristino], sub: true)

- *Attore principale*: Utente non autenticato
- *Pre-condizioni*:
  - L'Utente ha inserito la nuova password (@uc_inserimento_nuova_password_di_ripristino).
- *Post-condizioni*:
  - Il sistema riceve la conferma e ne verifica la corrispondenza con la nuova password.
- *Scenario principale*:
  1. L'Utente reinserisce la nuova password nel campo di conferma.

=== Attore principale — Utente autenticato <sec:uc_utente_autenticato>

L'utente autenticato è chiunque abbia eseguito con successo l'accesso alla piattaforma *SmartDashboard* e disponga di una sessione attiva. Corrisponde alla generalizzazione dei ruoli *Visualizzatore*, *Creatore* e *Amministratore di Sistema* per le funzionalità comuni di gestione sessione, profilo e interfaccia.

#uc("uc_modifica_password", [Modifica password])

#figure(
  uc-diagram("/src/shared/diagrammi/uc16_uc17_modifica_password.svg", width: 90%),
  caption: [@uc_modifica_password, @uc_inserimento_vecchia_password, @uc_inserimento_nuova_password_modifica, @uc_conferma_nuova_password_modifica, @uc_vecchia_password_non_corretta, @uc_password_non_coincidenti, @uc_password_non_conforme_ai_criteri_di_sicurezza — Modifica password],
) <fig:uc16_uc17_modifica_password>

- *Attore principale*: Utente autenticato
- *Pre-condizioni*:
  - L'Utente è autenticato nel sistema.
- *Post-condizioni*:
  - La password dell'Utente viene aggiornata al nuovo valore specificato.
- *Scenario principale*:
  1. L'Utente accede alla sezione del proprio profilo e avvia la modifica della password.
  2. L'Utente inserisce la vecchia password (@uc_inserimento_vecchia_password).
  3. L'Utente inserisce la nuova password (@uc_inserimento_nuova_password_modifica) e la relativa conferma (@uc_conferma_nuova_password_modifica).
  4. Il sistema verifica la vecchia password, controlla la validità della nuova e salva l'aggiornamento.
- *Scenari di errore*:
  - @uc_vecchia_password_non_corretta — Vecchia password non corretta
  - @uc_password_non_coincidenti — Password non coincidenti
  - @uc_password_non_conforme_ai_criteri_di_sicurezza — Password non conforme ai criteri di sicurezza
- *Inclusioni*:
  - @uc_inserimento_vecchia_password
  - @uc_inserimento_nuova_password_modifica
  - @uc_conferma_nuova_password_modifica

#uc("uc_inserimento_vecchia_password", [Inserimento vecchia password], sub: true)

- *Attore principale*: Utente autenticato
- *Pre-condizioni*:
  - L'Utente è autenticato nel sistema.
- *Post-condizioni*:
  - Il sistema riceve la password attuale inserita dall'Utente per la verifica.
- *Scenario principale*:
  1. L'Utente digita la propria password attuale nell'apposito campo.

#uc("uc_inserimento_nuova_password_modifica", [Inserimento nuova password], sub: true)

- *Attore principale*: Utente autenticato
- *Pre-condizioni*:
  - L'Utente è autenticato nel sistema e ha avviato la modifica della password (@uc_modifica_password).
- *Post-condizioni*:
  - Il sistema riceve la nuova password inserita dall'Utente.
- *Scenario principale*:
  1. L'Utente digita la nuova password desiderata nell'apposito campo.

#uc("uc_conferma_nuova_password_modifica", [Conferma nuova password], sub: true)

- *Attore principale*: Utente autenticato
- *Pre-condizioni*:
  - L'Utente ha inserito la nuova password (@uc_inserimento_nuova_password_modifica).
- *Post-condizioni*:
  - Il sistema riceve la conferma e ne verifica la corrispondenza con la nuova password.
- *Scenario principale*:
  1. L'Utente reinserisce la nuova password nel campo di conferma.

#uc("uc_vecchia_password_non_corretta", [Vecchia password non corretta])

- *Attore principale*: Utente autenticato
- *Pre-condizioni*:
  - L'Utente è autenticato nel sistema e ha inserito una vecchia password errata durante la procedura di modifica (@uc_modifica_password).
- *Post-condizioni*:
  - Il sistema annulla la modifica della password e mostra un messaggio di errore.
- *Scenario principale*:
  1. L'Utente invia una password attuale non corrispondente a quella registrata.
  2. Il sistema rileva l'errore e notifica l'Utente senza modificare la password.

#uc("uc_disconnessione_logout", [Disconnessione (Logout)])

#figure(
  uc-diagram("/src/shared/diagrammi/uc18_uc20_profilo.svg", width: 90%),
  caption: [@uc_disconnessione_logout, @uc_visualizzazione_profilo_utente, @uc_selezione_tema_dell_interfaccia_chiaro_scuro — Gestione sessione, profilo e tema dell'interfaccia],
) <fig:uc18_uc20_profilo>

- *Attore principale*: Utente autenticato
- *Pre-condizioni*:
  - L'Utente è autenticato nel sistema.
- *Post-condizioni*:
  - Il sistema invalida la sessione corrente e disconnette l'Utente.
  - L'Utente viene reindirizzato alla pagina di autenticazione.
- *Scenario principale*:
  1. L'Utente seleziona il comando di disconnessione dall'interfaccia della web application.
  2. Il sistema termina la sessione utente lato server e rimuove i token di accesso attivi.

#uc("uc_visualizzazione_profilo_utente", [Visualizzazione profilo utente])

- *Attore principale*: Utente autenticato
- *Pre-condizioni*:
  - L'Utente è autenticato nel sistema.
- *Post-condizioni*:
  - Il sistema mostra i dati del profilo dell'Utente, il ruolo assegnato (*Visualizzatore*, *Creatore* o *Amministratore*) e le preferenze salvate.
- *Scenario principale*:
  1. L'Utente accede alla pagina del proprio profilo personale.
  2. Il sistema recupera e visualizza le informazioni associate all'account.

#uc("uc_selezione_tema_dell_interfaccia_chiaro_scuro", [Selezione tema dell'interfaccia (Chiaro/Scuro)])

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

#uc("uc_apertura_pannello_conversazionale_dell_assistente_ai", [Apertura pannello conversazionale dell'Assistente AI])

#figure(
  uc-diagram("/src/shared/diagrammi/uc108_uc111_gestione_pannello_ai.svg", width: 90%),
  caption: [@uc_apertura_pannello_conversazionale_dell_assistente_ai, @uc_errore_nell_apertura_del_pannello_conversazionale, @uc_consultazione_storico_messaggi_con_l_assistente_ai, @uc_azzeramento_contesto_conversazione_ai, @uc_adattamento_automatico_layout_su_griglia_reattiva — Gestione pannello conversazionale dell'Assistente AI],
) <fig:uc108_uc111_gestione_pannello_ai>

- *Attore principale*: Utente autenticato
- *Pre-condizioni*:
  - L'Utente è autenticato nel sistema e ha aperto una dashboard in modalità consultazione (@uc_visualizzazione_dashboard_in_modalita_consultazione) o modifica (@uc_passaggio_alla_modalita_costruzione_modifica_edit).
- *Post-condizioni*:
  - Il pannello laterale dell'Assistente AI è visibile e pronto a ricevere richieste in linguaggio naturale contestualizzate alla dashboard corrente.
- *Scenario principale*:
  1. L'Utente seleziona il pulsante di attivazione dell'*Assistente AI* nella barra degli strumenti della dashboard.
  2. Il sistema apre il pannello conversazionale affiancato al canvas, determinando l'adattamento automatico della griglia reattiva (@uc_adattamento_automatico_layout_su_griglia_reattiva).
  3. Il sistema inizializza la sessione conversazionale associandola al contesto della dashboard attiva (sorgenti dati e filtri correnti) e mostra eventuali suggerimenti di domande iniziali.
- *Scenari di errore*:
  - @uc_errore_nell_apertura_del_pannello_conversazionale — Errore nell'apertura del pannello conversazionale
- *Inclusioni*:
  - @uc_adattamento_automatico_layout_su_griglia_reattiva — Adattamento automatico layout su griglia reattiva

#uc("uc_errore_nell_apertura_del_pannello_conversazionale", [Errore nell'apertura del pannello conversazionale])

- *Attore principale*: Utente autenticato
- *Pre-condizioni*:
  - L'Utente è autenticato nel sistema e sta visualizzando una dashboard in modalità consultazione (@uc_visualizzazione_dashboard_in_modalita_consultazione) o modifica (@uc_passaggio_alla_modalita_costruzione_modifica_edit).
  - È stata avviata la procedura di apertura del pannello laterale dell'Assistente AI (passo 1 di @uc_apertura_pannello_conversazionale_dell_assistente_ai).
- *Post-condizioni*:
  - Non viene effettuata l'apertura del pannello conversazionale e compare un messaggio di errore non bloccante.
- *Scenario principale*:
  1. Dopo la selezione del pulsante di apertura del pannello conversazionale, il sistema rileva l'indisponibilità dell'Assistente AI nel prendere in carico la conversazione.
  2. Il sistema non apre il pannello conversazionale e mostra un messaggio di errore non bloccante in cui viene specificata la ragione dell'indisponibilità dell'assistente (eccessivo traffico temporaneo, aggiornamento in corso, server fuori uso).

#uc("uc_consultazione_storico_messaggi_con_l_assistente_ai", [Consultazione storico messaggi con l'Assistente AI])

- *Attore principale*: Utente autenticato
- *Pre-condizioni*:
  - L'Utente è autenticato nel sistema, ha aperto una dashboard e il pannello dell'Assistente AI#super[G] è visibile (@uc_apertura_pannello_conversazionale_dell_assistente_ai).
  - Nella sessione conversazionale attiva sono presenti messaggi scambiati in precedenza tra l'Utente e l'Assistente AI.
- *Post-condizioni*:
  - L'Utente visualizza in ordine cronologico i prompt inviati, le risposte testuali e le eventuali anteprime o riferimenti ai widget generati nella sessione.
- *Scenario principale*:
  1. L'Utente accede o scorre l'area della cronologia all'interno del pannello conversazionale dell'Assistente AI.
  2. Il sistema visualizza in sequenza cronologica i messaggi dell'Utente e le relative risposte dell'Assistente AI, distinguendo mittente, contenuto e riferimento temporale.
  3. L'Utente consulta i messaggi precedenti per rivedere le analisi già eseguite o proseguire l'interazione.

#uc("uc_azzeramento_contesto_conversazione_ai", [Azzeramento contesto conversazione AI])

- *Attore principale*: Utente autenticato
- *Pre-condizioni*:
  - L'Utente è autenticato nel sistema, ha aperto il pannello dell'Assistente AI#super[G] (@uc_apertura_pannello_conversazionale_dell_assistente_ai) ed è presente una conversazione attiva con almeno un messaggio scambiato.
- *Post-condizioni*:
  - La cronologia dei messaggi nella vista corrente viene ripulita e il contesto conversazionale dell'LLM#super[G] viene reinizializzato, lasciando invariati i widget già presenti sulla dashboard.
- *Scenario principale*:
  1. L'Utente seleziona il comando di azzeramento della conversazione (es. *Nuova chat* o *Azzera contesto*) nell'intestazione del pannello AI.
  2. Il sistema svuota l'area dei messaggi della sessione corrente e azzera la memoria dei turni precedenti inoltrata al layer AI.
  3. Il sistema ripresenta la vista iniziale del pannello con i suggerimenti contestualizzati alla dashboard attiva, senza alterare i widget già inseriti o salvati sul canvas.

#pagebreak()

=== Attore principale — Visualizzatore (Viewer) <sec:uc_visualizzatore>

Il *Visualizzatore* dispone dei permessi di sola consultazione delle dashboard, esplorazione dati, filtraggio, esportazione e interrogazione in sola lettura dell'assistente AI. Anche i ruoli *Creatore* e *Amministratore di Sistema* ereditano tali capacità di consultazione.

#uc("uc_consultazione_lista_delle_dashboard_accessibili", [Consultazione lista delle dashboard accessibili])

#figure(
  uc-diagram("/src/shared/diagrammi/uc21_uc26_lista_dashboard.svg", width: 90%),
  caption: [@uc_consultazione_lista_delle_dashboard_accessibili, @uc_visualizzazione_lista_dashboard_popolata, @uc_visualizzazione_singola_dashboard_in_lista, @uc_visualizzazione_titolo_dashboard, @uc_visualizzazione_data_ultimo_aggiornamento, @uc_visualizzazione_numero_widget_contenuti, @uc_ricerca_dashboard_per_titolo, @uc_ordinamento_lista_dashboard, @uc_visualizzazione_stato_lista_dashboard_vuota — Consultazione e gestione della lista dashboard],
) <fig:uc21_uc26_lista_dashboard>

- *Attore principale*: Visualizzatore
- *Pre-condizioni*:
  - L'Utente è autenticato nel sistema con ruolo *Visualizzatore*, *Creatore* o *Amministratore di Sistema*.
- *Post-condizioni*:
  - Il sistema mostra l'elenco delle dashboard salvate accessibili all'Utente (@uc_visualizzazione_lista_dashboard_popolata) oppure, in assenza di dashboard disponibili, una schermata informativa di stato vuoto (@uc_visualizzazione_stato_lista_dashboard_vuota).
- *Scenario principale*:
  1. L'Utente accede alla sezione principale dedicata all'elenco delle dashboard.
  2. Il sistema recupera dal server le dashboard visibili per il profilo dell'Utente.
  3. Se è presente almeno una dashboard accessibile, il sistema visualizza l'elenco popolato (@uc_visualizzazione_lista_dashboard_popolata); altrimenti mostra lo stato di lista vuota (@uc_visualizzazione_stato_lista_dashboard_vuota).
- *Scenari alternativi*:
  - Non sono presenti dashboard salvate o accessibili all'Utente (@uc_visualizzazione_stato_lista_dashboard_vuota).
- *Generalizzazioni*:
  - @uc_visualizzazione_lista_dashboard_popolata — Visualizzazione lista dashboard popolata
  - @uc_visualizzazione_stato_lista_dashboard_vuota — Visualizzazione stato lista dashboard vuota

#uc("uc_visualizzazione_lista_dashboard_popolata", [Visualizzazione lista dashboard popolata])

- *Attore principale*: Visualizzatore
- *Pre-condizioni*:
  - L'Utente ha avviato la consultazione della lista delle dashboard accessibili (@uc_consultazione_lista_delle_dashboard_accessibili).
  - È presente almeno una dashboard visibile per l'Utente.
- *Post-condizioni*:
  - Il sistema mostra l'elenco delle dashboard disponibili per l'Utente con le relative informazioni sintetiche (@uc_visualizzazione_singola_dashboard_in_lista).
- *Scenario principale*:
  1. Il sistema renderizza l'elenco delle dashboard accessibili visualizzando ciascuna dashboard in lista (@uc_visualizzazione_singola_dashboard_in_lista).
- *Scenari alternativi*:
  - L'Utente filtra l'elenco tramite ricerca per titolo (@uc_ricerca_dashboard_per_titolo).
  - L'Utente modifica il criterio di ordinamento dell'elenco (@uc_ordinamento_lista_dashboard).
- *Inclusioni*:
  - @uc_visualizzazione_singola_dashboard_in_lista — Visualizzazione singola dashboard in lista
- *Estensioni*:
  - @uc_ricerca_dashboard_per_titolo — Ricerca dashboard per titolo *(Punto di estensione: al termine del passo 1, qualora l'Utente inserisca una parola chiave nel campo di ricerca per filtrare l'elenco delle dashboard)*
  - @uc_ordinamento_lista_dashboard — Ordinamento lista dashboard *(Punto di estensione: al termine del passo 1, qualora l'Utente selezioni un criterio di ordinamento alfabetico o cronologico per riordinare l'elenco)*

#uc("uc_visualizzazione_singola_dashboard_in_lista", [Visualizzazione singola dashboard in lista])

- *Attore principale*: Visualizzatore
- *Pre-condizioni*:
  - L'Utente sta consultando la lista delle dashboard popolata (@uc_visualizzazione_lista_dashboard_popolata).
  - È disponibile almeno una dashboard visibile per l'Utente.
- *Post-condizioni*:
  - L'Utente visualizza le informazioni sintetiche identificative della singola dashboard nell'elenco.
- *Scenario principale*:
  1. Il sistema renderizza l'elemento riepilogativo della dashboard mostrando il titolo (@uc_visualizzazione_titolo_dashboard), la data di ultimo aggiornamento (@uc_visualizzazione_data_ultimo_aggiornamento) e il numero di widget contenuti (@uc_visualizzazione_numero_widget_contenuti).
- *Inclusioni*:
  - @uc_visualizzazione_titolo_dashboard
  - @uc_visualizzazione_data_ultimo_aggiornamento
  - @uc_visualizzazione_numero_widget_contenuti

#uc("uc_visualizzazione_titolo_dashboard", [Visualizzazione titolo dashboard], sub: true)

- *Attore principale*: Visualizzatore
- *Pre-condizioni*:
  - La dashboard è presente nell'elenco delle dashboard accessibili.
- *Post-condizioni*:
  - Il sistema mostra il nome identificativo assegnato alla dashboard.
- *Scenario principale*:
  1. Il sistema visualizza il titolo della dashboard all'interno della scheda o riga dell'elenco.

#uc("uc_visualizzazione_data_ultimo_aggiornamento", [Visualizzazione data ultimo aggiornamento], sub: true)

- *Attore principale*: Visualizzatore
- *Pre-condizioni*:
  - La dashboard è presente nell'elenco delle dashboard accessibili.
- *Post-condizioni*:
  - Il sistema mostra data e ora dell'ultima modifica salvata per la dashboard.
- *Scenario principale*:
  1. Il sistema visualizza il riferimento temporale dell'ultimo salvataggio della dashboard.

#uc("uc_visualizzazione_numero_widget_contenuti", [Visualizzazione numero widget contenuti], sub: true)

- *Attore principale*: Visualizzatore
- *Pre-condizioni*:
  - La dashboard è presente nell'elenco delle dashboard accessibili.
- *Post-condizioni*:
  - Il sistema mostra il conteggio totale dei widget configurati nella dashboard.
- *Scenario principale*:
  1. Il sistema visualizza il numero di widget presenti all'interno della dashboard.

#uc("uc_ricerca_dashboard_per_titolo", [Ricerca dashboard per titolo])

- *Attore principale*: Visualizzatore
- *Pre-condizioni*:
  - L'Utente sta consultando la lista delle dashboard popolata (@uc_visualizzazione_lista_dashboard_popolata).
- *Post-condizioni*:
  - L'elenco visualizzato viene filtrato mostrando esclusivamente le dashboard il cui titolo corrisponde ai criteri inseriti (ricadendo nello stato vuoto @uc_visualizzazione_stato_lista_dashboard_vuota qualora nessuna dashboard soddisfi il filtro).
- *Scenario principale*:
  1. L'Utente digita una parola chiave o una sottostringa nell'apposito campo di ricerca.
  2. Il sistema aggiorna dinamicamente l'elenco mostrando solo le dashboard pertinenti.

#uc("uc_ordinamento_lista_dashboard", [Ordinamento lista dashboard])

- *Attore principale*: Visualizzatore
- *Pre-condizioni*:
  - L'Utente sta consultando la lista delle dashboard popolata (@uc_visualizzazione_lista_dashboard_popolata).
- *Post-condizioni*:
  - L'elenco delle dashboard viene riordinato secondo il criterio selezionato dall'Utente.
- *Scenario principale*:
  1. L'Utente seleziona il criterio di ordinamento desiderato (ordine alfabetico per titolo oppure ordine cronologico per data di ultimo aggiornamento).
  2. Il sistema ridispone gli elementi dell'elenco coerentemente con l'ordinamento scelto.

#uc("uc_visualizzazione_stato_lista_dashboard_vuota", [Visualizzazione stato lista dashboard vuota])

- *Attore principale*: Visualizzatore
- *Pre-condizioni*:
  - L'Utente accede all'elenco delle dashboard (@uc_consultazione_lista_delle_dashboard_accessibili) ma non esistono dashboard salvate o associate al proprio profilo (oppure nessun risultato soddisfa la ricerca @uc_ricerca_dashboard_per_titolo).
- *Post-condizioni*:
  - Il sistema mostra una schermata informativa che segnala l'assenza di dashboard disponibili.
- *Scenario principale*:
  1. Il sistema verifica l'assenza di dashboard visibili per l'Utente.
  2. L'Utente visualizza un messaggio informativo dedicato allo stato vuoto.

#uc("uc_visualizzazione_dashboard_in_modalita_consultazione", [Visualizzazione dashboard in modalità consultazione])

#figure(
  uc-diagram("/src/shared/diagrammi/uc27_uc30_consultazione_dashboard.svg", width: 90%),
  caption: [@uc_visualizzazione_dashboard_in_modalita_consultazione, @uc_visualizzazione_data_ultimo_aggiornamento_e_copertura_dati_data_warehouse, @uc_visualizzazione_singolo_widget, @uc_consultazione_dashboard_da_dispositivo_mobile, @uc_aggiornamento_manuale_dati_dashboard_refresh, @uc_errore_caricamento_dati_di_un_widget — Visualizzazione e aggiornamento manuale della dashboard],
) <fig:uc27_uc30_consultazione_dashboard>

- *Attore principale*: Visualizzatore
- *Pre-condizioni*:
  - L'Utente è autenticato nel sistema e ha selezionato una dashboard dall'elenco (@uc_consultazione_lista_delle_dashboard_accessibili).
- *Post-condizioni*:
  - Il sistema renderizza la dashboard in modalità di sola lettura con l'indicazione di aggiornamento e copertura dei dati (@uc_visualizzazione_data_ultimo_aggiornamento_e_copertura_dati_data_warehouse) e con tutti i widget configurati (@uc_visualizzazione_singolo_widget).
- *Scenario principale*:
  1. L'Utente seleziona una dashboard dall'elenco per aprirla.
  2. Il sistema carica il layout della dashboard e interroga le API backend per ottenere i dati aggiornati di ciascun widget (vendite, margini, spedizioni, stato magazzino) e i metadati di copertura temporale del Data Warehouse#super[G].
  3. Il sistema visualizza nell'intestazione la data di ultimo aggiornamento e la copertura dei dati (@uc_visualizzazione_data_ultimo_aggiornamento_e_copertura_dati_data_warehouse) e renderizza ciascun widget presente nella dashboard (@uc_visualizzazione_singolo_widget).
- *Scenari alternativi*:
  - L'Utente consulta la dashboard da un dispositivo mobile (@uc_consultazione_dashboard_da_dispositivo_mobile).
  - L'Utente richiede l'aggiornamento manuale dei dati (@uc_aggiornamento_manuale_dati_dashboard_refresh).
- *Scenari di errore*:
  - @uc_errore_caricamento_dati_di_un_widget — Errore caricamento dati di un widget
- *Inclusioni*:
  - @uc_visualizzazione_data_ultimo_aggiornamento_e_copertura_dati_data_warehouse — Visualizzazione data ultimo aggiornamento e copertura dati Data Warehouse
  - @uc_visualizzazione_singolo_widget — Visualizzazione singolo widget
- *Estensioni*:
  - @uc_consultazione_dashboard_da_dispositivo_mobile — Consultazione dashboard da dispositivo mobile *(Punto di estensione: durante i passi 2–3, qualora l'Utente acceda alla dashboard tramite browser di un dispositivo mobile con schermo ridotto)*
  - @uc_aggiornamento_manuale_dati_dashboard_refresh — Aggiornamento manuale dati dashboard (Refresh) *(Punto di estensione: al termine del passo 3, qualora l'Utente selezioni il comando di aggiornamento manuale nella barra degli strumenti della dashboard)*

#uc("uc_visualizzazione_data_ultimo_aggiornamento_e_copertura_dati_data_warehouse", [Visualizzazione data ultimo aggiornamento e copertura dati Data Warehouse], sub: true)

- *Attore principale*: Visualizzatore
- *Pre-condizioni*:
  - L'Utente sta consultando una dashboard (@uc_visualizzazione_dashboard_in_modalita_consultazione).
- *Post-condizioni*:
  - L'Utente visualizza nell'intestazione della dashboard il timestamp dell'ultima sincronizzazione completata dei dati dall'ERP#super[G] verso il Data Warehouse#super[G] e l'indicazione della copertura temporale effettiva dei dati disponibili (es. ultimo periodo caricato in caso di anno in corso parziale).
- *Scenario principale*:
  1. Il sistema legge i metadati dell'ultima esecuzione ETL#super[G] completata e l'estensione temporale dei dataset collegati.
  2. Il sistema mostra nell'intestazione della dashboard sia la data di ultimo aggiornamento sia l'eventuale copertura parziale dei periodi.

#uc("uc_visualizzazione_singolo_widget", [Visualizzazione singolo widget], sub: true)

- *Attore principale*: Visualizzatore
- *Pre-condizioni*:
  - L'Utente sta consultando una dashboard (@uc_visualizzazione_dashboard_in_modalita_consultazione) contenente almeno un widget configurato.
- *Post-condizioni*:
  - Il singolo widget viene renderizzato in base alla disponibilità dei dati nel Data Warehouse#super[G]: mostrando lo stato vuoto informativo se privo di record (@uc_visualizzazione_stato_vuoto_su_widget_privo_di_dati), oppure visualizzando i dati secondo la tipologia di widget configurata (@uc_visualizzazione_singolo_widget_popolato_con_dati).
- *Scenario principale*:
  1. Il sistema verifica l'esito dell'interrogazione al Data Warehouse#super[G] per il singolo widget.
  2. Se la query non restituisce alcun record, il sistema mostra lo stato vuoto informativo (@uc_visualizzazione_stato_vuoto_su_widget_privo_di_dati); altrimenti renderizza il widget popolato con i dati (@uc_visualizzazione_singolo_widget_popolato_con_dati).
- *Generalizzazioni*:
  - @uc_visualizzazione_stato_vuoto_su_widget_privo_di_dati — Visualizzazione stato vuoto su widget privo di dati
  - @uc_visualizzazione_singolo_widget_popolato_con_dati — Visualizzazione singolo widget popolato con dati

#uc("uc_consultazione_dashboard_da_dispositivo_mobile", [Consultazione dashboard da dispositivo mobile])

- *Attore principale*: Visualizzatore
- *Pre-condizioni*:
  - L'Utente accede alla piattaforma tramite browser di uno smartphone o tablet ed è autenticato nel sistema.
- *Post-condizioni*:
  - Il sistema presenta l'interfaccia mobile adattiva in sola lettura ottimizzata per schermi ridotti.
- *Scenario principale*:
  1. L'Utente apre una dashboard salvata dal proprio dispositivo mobile (@uc_visualizzazione_dashboard_in_modalita_consultazione).
  2. Il sistema adatta automaticamente la disposizione dei widget in un layout verticale *responsive* ottimizzato per la consultazione da mobile.

#uc("uc_aggiornamento_manuale_dati_dashboard_refresh", [Aggiornamento manuale dati dashboard (Refresh)])

- *Attore principale*: Visualizzatore
- *Pre-condizioni*:
  - L'Utente sta consultando una dashboard (@uc_visualizzazione_dashboard_in_modalita_consultazione).
- *Post-condizioni*:
  - Tutti i widget della dashboard vengono ricaricati con i dati più recenti presenti nel Data Warehouse#super[G].
- *Scenario principale*:
  1. L'Utente seleziona il comando di aggiornamento manuale (*Refresh*) nella barra degli strumenti della dashboard.
  2. Il sistema invia una nuova richiesta di interrogazione per tutti i widget attivi e aggiorna le visualizzazioni.

#uc("uc_errore_caricamento_dati_di_un_widget", [Errore caricamento dati di un widget])

- *Attore principale*: Visualizzatore
- *Pre-condizioni*:
  - L'Utente sta consultando una dashboard (@uc_visualizzazione_dashboard_in_modalita_consultazione) e l'interrogazione ai dati di uno specifico widget fallisce o va in timeout.
- *Post-condizioni*:
  - Il sistema mostra un messaggio di errore circoscritto esclusivamente al widget interessato, garantendo la normale fruizione di tutti gli altri widget della dashboard (@uc_visualizzazione_dashboard_in_modalita_consultazione).
- *Scenario principale*:
  1. Il backend rileva un errore o un timeout durante l'esecuzione della query per un singolo widget della dashboard.
  2. Il sistema visualizza un avviso informativo all'interno del riquadro del widget fallito senza bloccare il caricamento del resto della dashboard.

#uc("uc_visualizzazione_stato_vuoto_su_widget_privo_di_dati", [Visualizzazione stato vuoto su widget privo di dati])

#figure(
  uc-diagram("/src/shared/diagrammi/uc31_uc40_gerarchia_widget.svg", width: 95%),
  caption: [@uc_visualizzazione_singolo_widget, @uc_visualizzazione_stato_vuoto_su_widget_privo_di_dati, @uc_visualizzazione_singolo_widget_popolato_con_dati, @uc_visualizzazione_widget_scheda_kpi, @uc_visualizzazione_widget_grafico_a_barre_o_a_linee, @uc_visualizzazione_widget_grafico_a_torta, @uc_visualizzazione_widget_indicatore_a_quadrante_gauge, @uc_visualizzazione_widget_tabella_standard, @uc_visualizzazione_widget_tabella_pivot, @uc_visualizzazione_widget_mappa_geografica, @uc_visualizzazione_widget_a_schermo_intero_focus — Gerarchia di visualizzazione dei widget e modalità focus],
) <fig:uc31_uc40_gerarchia_widget>

- *Attore principale*: Visualizzatore
- *Pre-condizioni*:
  - L'Utente sta consultando una dashboard (@uc_visualizzazione_dashboard_in_modalita_consultazione) contenente almeno un widget (@uc_visualizzazione_singolo_widget) per il quale non sono presenti record nel Data Warehouse#super[G] (caso distinto dalla presenza di record con attributi non classificati *N/D* o privi di coordinate geografiche, che vengono invece regolarmente renderizzati).
- *Post-condizioni*:
  - Il widget completamente privo di record mostra un avviso grafico pulito (*empty state*) al posto di un riquadro vuoto o di un errore tecnico; i restanti widget della dashboard vengono renderizzati regolarmente.
- *Scenario principale*:
  1. Il sistema carica i dati dei widget della dashboard e rileva che per un widget configurato la query non restituisce alcun record.
  2. Il sistema visualizza nel riquadro del widget interessato un'indicazione grafica chiara dell'assenza di dati.

#uc("uc_visualizzazione_singolo_widget_popolato_con_dati", [Visualizzazione singolo widget popolato con dati])

- *Attore principale*: Visualizzatore
- *Pre-condizioni*:
  - L'Utente sta consultando una dashboard (@uc_visualizzazione_dashboard_in_modalita_consultazione) contenente almeno un widget (@uc_visualizzazione_singolo_widget) per il quale il Data Warehouse#super[G] restituisce uno o più record.
- *Post-condizioni*:
  - Il widget viene renderizzato in modalità consultazione secondo la specifica tipologia configurata (@uc_visualizzazione_widget_scheda_kpi, @uc_visualizzazione_widget_grafico_a_barre_o_a_linee, @uc_visualizzazione_widget_grafico_a_torta, @uc_visualizzazione_widget_indicatore_a_quadrante_gauge, @uc_visualizzazione_widget_tabella_standard, @uc_visualizzazione_widget_tabella_pivot o @uc_visualizzazione_widget_mappa_geografica).
- *Scenario principale*:
  1. Il sistema verifica che l'interrogazione al Data Warehouse#super[G] relativa al singolo widget (@uc_visualizzazione_singolo_widget) abbia restituito dati validi.
  2. Il sistema delega il rendering alla specializzazione corrispondente alla tipologia di widget configurata (@uc_visualizzazione_widget_scheda_kpi, @uc_visualizzazione_widget_grafico_a_barre_o_a_linee, @uc_visualizzazione_widget_grafico_a_torta, @uc_visualizzazione_widget_indicatore_a_quadrante_gauge, @uc_visualizzazione_widget_tabella_standard, @uc_visualizzazione_widget_tabella_pivot o @uc_visualizzazione_widget_mappa_geografica).
- *Scenari alternativi*:
  - L'Utente espande il singolo widget a schermo intero in modalità focus (@uc_visualizzazione_widget_a_schermo_intero_focus).
- *Generalizzazioni*:
  - @uc_visualizzazione_widget_scheda_kpi — Visualizzazione widget Scheda KPI
  - @uc_visualizzazione_widget_grafico_a_barre_o_a_linee — Visualizzazione widget Grafico a barre o a linee
  - @uc_visualizzazione_widget_grafico_a_torta — Visualizzazione widget Grafico a torta
  - @uc_visualizzazione_widget_indicatore_a_quadrante_gauge — Visualizzazione widget Indicatore a quadrante (Gauge)
  - @uc_visualizzazione_widget_tabella_standard — Visualizzazione widget Tabella standard
  - @uc_visualizzazione_widget_tabella_pivot — Visualizzazione widget Tabella pivot
  - @uc_visualizzazione_widget_mappa_geografica — Visualizzazione widget Mappa geografica
- *Estensioni*:
  - @uc_visualizzazione_widget_a_schermo_intero_focus — Visualizzazione widget a schermo intero (Focus) *(Punto di estensione: al termine del passo 2, qualora l'Utente selezioni il comando di espansione a schermo intero sull'intestazione del widget popolato)*

#uc("uc_visualizzazione_widget_scheda_kpi", [Visualizzazione widget Scheda KPI])

#figure(
  uc-diagram("/src/shared/diagrammi/uc33_uc42_widget_kpi_grafici.svg", width: 90%),
  caption: [@uc_visualizzazione_widget_scheda_kpi, @uc_visualizzazione_valore_sintetico_kpi, @uc_visualizzazione_widget_grafico_a_barre_o_a_linee, @uc_visualizzazione_widget_grafico_a_torta, @uc_visualizzazione_legenda_e_percentuali, @uc_visualizzazione_variazione_rispetto_al_periodo_precedente, @uc_ispezione_valori_o_punti_temporali_tramite_tooltip — Visualizzazione widget KPI e grafici standard],
) <fig:uc33_uc42_widget_kpi_grafici>

- *Attore principale*: Visualizzatore
- *Pre-condizioni*:
  - L'Utente sta consultando una dashboard (@uc_visualizzazione_dashboard_in_modalita_consultazione) contenente almeno un widget di tipo *Scheda KPI* popolato con dati (@uc_visualizzazione_singolo_widget_popolato_con_dati).
- *Post-condizioni*:
  - L'Utente visualizza l'indicatore sintetico di prestazione (@uc_visualizzazione_valore_sintetico_kpi) e, qualora abilitato sul widget, lo scostamento rispetto al periodo precedente (@uc_visualizzazione_variazione_rispetto_al_periodo_precedente).
- *Scenario principale*:
  1. Il sistema renderizza il widget *Scheda KPI* mostrando il titolo dell'indicatore e il valore sintetico principale (@uc_visualizzazione_valore_sintetico_kpi).
- *Scenari alternativi*:
  - Se il confronto temporale è abilitato sulla scheda KPI, il sistema mostra anche lo scostamento rispetto al periodo precedente (@uc_visualizzazione_variazione_rispetto_al_periodo_precedente).
- *Inclusioni*:
  - @uc_visualizzazione_valore_sintetico_kpi — Visualizzazione valore sintetico KPI
- *Estensioni*:
  - @uc_visualizzazione_variazione_rispetto_al_periodo_precedente — Visualizzazione variazione rispetto al periodo precedente *(Punto di estensione: durante il passo 1, qualora il confronto temporale sia abilitato sulla Scheda KPI)*

#uc("uc_visualizzazione_valore_sintetico_kpi", [Visualizzazione valore sintetico KPI], sub: true)

- *Attore principale*: Visualizzatore
- *Pre-condizioni*:
  - Il widget *Scheda KPI* (@uc_visualizzazione_widget_scheda_kpi) ha caricato correttamente i dati dal Data Warehouse#super[G].
- *Post-condizioni*:
  - Il sistema mostra il valore aggregato formattato secondo l'unità di misura configurata (es. valuta, quantità, giorni).
- *Scenario principale*:
  1. Il sistema visualizza in evidenza il valore numerico sintetico dell'indicatore (es. fatturato totale, ordini evasi, tempi medi di consegna).

#uc("uc_visualizzazione_widget_grafico_a_barre_o_a_linee", [Visualizzazione widget Grafico a barre o a linee])

- *Attore principale*: Visualizzatore
- *Pre-condizioni*:
  - L'Utente sta consultando una dashboard (@uc_visualizzazione_dashboard_in_modalita_consultazione) contenente almeno un widget di tipo *Grafico a barre* o *Grafico a linee* popolato con dati (@uc_visualizzazione_singolo_widget_popolato_con_dati).
- *Post-condizioni*:
  - L'Utente visualizza il confronto tra categorie o l'andamento temporale di una o più serie di dati (es. fatturato mensile, tempi di percorrenza) mediante barre proporzionali o linee tracciate sugli assi configurati.
- *Scenario principale*:
  1. Il sistema renderizza il grafico a barre o a linee con assi, etichette e serie configurate.
- *Scenari alternativi*:
  - L'Utente ispeziona i valori puntuali delle singole barre o dei punti lungo la serie tramite tooltip (@uc_ispezione_valori_o_punti_temporali_tramite_tooltip).
- *Estensioni*:
  - @uc_ispezione_valori_o_punti_temporali_tramite_tooltip — Ispezione valori o punti temporali tramite tooltip *(Punto di estensione: al termine del passo 1, qualora l'Utente posizioni il puntatore o tocchi una barra o un punto lungo la serie del grafico)*

#uc("uc_visualizzazione_widget_grafico_a_torta", [Visualizzazione widget Grafico a torta])

- *Attore principale*: Visualizzatore
- *Pre-condizioni*:
  - L'Utente sta consultando una dashboard (@uc_visualizzazione_dashboard_in_modalita_consultazione) contenente almeno un widget di tipo *Grafico a torta* (o ad anello) popolato con dati (@uc_visualizzazione_singolo_widget_popolato_con_dati).
- *Post-condizioni*:
  - L'Utente visualizza la ripartizione percentuale di una misura suddivisa per categorie.
- *Scenario principale*:
  1. Il sistema renderizza il grafico a torta suddividendo il totale in settori proporzionali ai valori di ciascuna categoria.
  2. L'Utente consulta la legenda e le quote percentuali associate (@uc_visualizzazione_legenda_e_percentuali).
- *Inclusioni*:
  - @uc_visualizzazione_legenda_e_percentuali — Visualizzazione legenda e percentuali

#uc("uc_visualizzazione_legenda_e_percentuali", [Visualizzazione legenda e percentuali], sub: true)

- *Attore principale*: Visualizzatore
- *Pre-condizioni*:
  - Un widget *Grafico a torta* (@uc_visualizzazione_widget_grafico_a_torta) è visualizzato nella dashboard.
- *Post-condizioni*:
  - L'Utente legge le associazioni tra colori, etichette di categoria e relativo peso percentuale.
- *Scenario principale*:
  1. Il sistema mostra la legenda del grafico e le percentuali (o i valori al passaggio del cursore) per ogni settore.

#uc("uc_visualizzazione_widget_indicatore_a_quadrante_gauge", [Visualizzazione widget Indicatore a quadrante (Gauge)])

#figure(
  uc-diagram("/src/shared/diagrammi/uc36_uc46_widget_avanzati.svg", width: 90%),
  caption: [@uc_visualizzazione_widget_indicatore_a_quadrante_gauge, @uc_visualizzazione_widget_tabella_standard, @uc_visualizzazione_widget_tabella_pivot, @uc_visualizzazione_widget_mappa_geografica, @uc_ordinamento_colonne_tabella, @uc_paginazione_tabella, @uc_espansione_e_compressione_livelli_pivot, @uc_ispezione_area_geografica_su_mappa — Visualizzazione widget avanzati],
) <fig:uc36_uc46_widget_avanzati>

- *Attore principale*: Visualizzatore
- *Pre-condizioni*:
  - L'Utente sta consultando una dashboard (@uc_visualizzazione_dashboard_in_modalita_consultazione) contenente almeno un widget di tipo *Indicatore a quadrante (Gauge)* popolato con dati (@uc_visualizzazione_singolo_widget_popolato_con_dati).
- *Post-condizioni*:
  - L'Utente visualizza il grado di raggiungimento di un valore target rispetto alle soglie configurate.
- *Scenario principale*:
  1. Il sistema renderizza l'indicatore a quadrante mostrando il valore attuale, l'intervallo di riferimento e le fasce di soglia.

#uc("uc_visualizzazione_widget_tabella_standard", [Visualizzazione widget Tabella standard])

- *Attore principale*: Visualizzatore
- *Pre-condizioni*:
  - L'Utente sta consultando una dashboard (@uc_visualizzazione_dashboard_in_modalita_consultazione) contenente almeno un widget di tipo *Tabella standard* popolato con dati (@uc_visualizzazione_singolo_widget_popolato_con_dati).
- *Post-condizioni*:
  - L'Utente visualizza i dati analitici organizzati in righe e colonne.
- *Scenario principale*:
  1. Il sistema renderizza la tabella con intestazioni di colonna e record restituiti dal Data Warehouse#super[G].
- *Scenari alternativi*:
  - L'Utente ordina i record cliccando sull'intestazione di una colonna (@uc_ordinamento_colonne_tabella).
  - L'Utente naviga tra le pagine dei record restituiti nella tabella (@uc_paginazione_tabella).
- *Estensioni*:
  - @uc_ordinamento_colonne_tabella — Ordinamento colonne tabella *(Punto di estensione: al termine del passo 1, qualora l'Utente clicchi sull'intestazione di una colonna per ordinare i record)*
  - @uc_paginazione_tabella — Paginazione tabella *(Punto di estensione: al termine del passo 1, qualora il numero di record superi il limite per pagina e l'Utente utilizzi i controlli di paginazione)*

#uc("uc_visualizzazione_widget_tabella_pivot", [Visualizzazione widget Tabella pivot])

- *Attore principale*: Visualizzatore
- *Pre-condizioni*:
  - L'Utente sta consultando una dashboard (@uc_visualizzazione_dashboard_in_modalita_consultazione) contenente almeno un widget di tipo *Tabella pivot* popolato con dati (@uc_visualizzazione_singolo_widget_popolato_con_dati).
- *Post-condizioni*:
  - L'Utente visualizza una matrice multidimensionale con aggregazioni incrociate su righe, colonne e totali.
- *Scenario principale*:
  1. Il sistema renderizza la tabella pivot calcolando i valori aggregati all'incrocio delle dimensioni configurate.
- *Scenari alternativi*:
  - L'Utente espande o comprime i raggruppamenti gerarchici della tabella pivot (@uc_espansione_e_compressione_livelli_pivot).
- *Estensioni*:
  - @uc_espansione_e_compressione_livelli_pivot — Espansione e compressione livelli pivot *(Punto di estensione: al termine del passo 1, qualora l'Utente clicchi sul controllo di espansione o compressione accanto a un raggruppamento gerarchico)*

#uc("uc_visualizzazione_widget_mappa_geografica", [Visualizzazione widget Mappa geografica])

- *Attore principale*: Visualizzatore
- *Pre-condizioni*:
  - L'Utente sta consultando una dashboard (@uc_visualizzazione_dashboard_in_modalita_consultazione) contenente almeno un widget di tipo *Mappa geografica* popolato con dati (@uc_visualizzazione_singolo_widget_popolato_con_dati).
- *Post-condizioni*:
  - L'Utente visualizza la distribuzione territoriale delle metriche (regioni, province o aree di consegna) su mappa interattiva.
- *Scenario principale*:
  1. Il sistema renderizza la mappa geografica colorando o marcando le aree territoriali in base all'intensità della metrica.
- *Scenari alternativi*:
  - L'Utente ispeziona i valori associati a una specifica area territoriale (@uc_ispezione_area_geografica_su_mappa).
- *Estensioni*:
  - @uc_ispezione_area_geografica_su_mappa — Ispezione area geografica su mappa *(Punto di estensione: al termine del passo 1, qualora l'Utente posizioni il cursore o selezioni un'area territoriale sulla mappa)*

#uc("uc_visualizzazione_widget_a_schermo_intero_focus", [Visualizzazione widget a schermo intero (Focus)])

- *Attore principale*: Visualizzatore
- *Pre-condizioni*:
  - L'Utente sta consultando una dashboard (@uc_visualizzazione_dashboard_in_modalita_consultazione) contenente almeno un widget popolato con dati (@uc_visualizzazione_singolo_widget_popolato_con_dati).
- *Post-condizioni*:
  - Il widget selezionato viene ingrandito temporaneamente a tutto schermo per agevolarne l'analisi dettagliata.
- *Scenario principale*:
  1. L'Utente seleziona il comando di espansione a schermo intero (*Focus*) sull'intestazione di un widget popolato (@uc_visualizzazione_singolo_widget_popolato_con_dati).
  2. Il sistema apre il widget in modalità modale a tutto schermo mantenendone l'interattività.
  3. L'Utente può chiudere la vista *Focus* per tornare alla griglia completa della dashboard.

#uc("uc_visualizzazione_variazione_rispetto_al_periodo_precedente", [Visualizzazione variazione rispetto al periodo precedente])

- *Attore principale*: Visualizzatore
- *Pre-condizioni*:
  - Il widget *Scheda KPI* (@uc_visualizzazione_widget_scheda_kpi) ha il confronto temporale abilitato e dispone dei dati del periodo di riferimento.
- *Post-condizioni*:
  - Il sistema mostra lo scostamento percentuale positivo o negativo rispetto al periodo precedente.
- *Scenario principale*:
  1. Il sistema visualizza la variazione percentuale corredata da un indicatore visivo di tendenza (crescita o calo).

#uc("uc_ispezione_valori_o_punti_temporali_tramite_tooltip", [Ispezione valori o punti temporali tramite tooltip])

- *Attore principale*: Visualizzatore
- *Pre-condizioni*:
  - Un widget *Grafico a barre o a linee* (@uc_visualizzazione_widget_grafico_a_barre_o_a_linee) è visualizzato nella dashboard.
- *Post-condizioni*:
  - Il sistema mostra un riquadro informativo (*tooltip*) contenente la categoria o l'istante temporale e il valore numerico esatto della barra o del punto selezionato.
- *Scenario principale*:
  1. L'Utente posiziona il puntatore (o tocca da dispositivo mobile) su una barra o in corrispondenza di un punto lungo la linea del grafico.
  2. Il sistema visualizza il tooltip con il riferimento (categoria o istante temporale) e i relativi dettagli numerici.

#uc("uc_ordinamento_colonne_tabella", [Ordinamento colonne tabella])

- *Attore principale*: Visualizzatore
- *Pre-condizioni*:
  - Un widget *Tabella standard* (@uc_visualizzazione_widget_tabella_standard) è visualizzato nella dashboard.
- *Post-condizioni*:
  - Le righe della tabella vengono ordinate in senso crescente o decrescente rispetto alla colonna selezionata.
- *Scenario principale*:
  1. L'Utente clicca sull'intestazione della colonna desiderata.
  2. Il sistema riordina i record visualizzati alternando l'ordinamento ascendente e discendente.

#uc("uc_paginazione_tabella", [Paginazione tabella])

- *Attore principale*: Visualizzatore
- *Pre-condizioni*:
  - Un widget *Tabella standard* (@uc_visualizzazione_widget_tabella_standard) contiene un numero di record superiore al limite visualizzabile in una singola pagina.
- *Post-condizioni*:
  - Il sistema visualizza la pagina di record richiesta dall'Utente.
- *Scenario principale*:
  1. L'Utente utilizza i controlli di paginazione in calce alla tabella per spostarsi alla pagina successiva, precedente o specifica.
  2. Il sistema aggiorna il sottoinsieme di righe visualizzate.

#uc("uc_espansione_e_compressione_livelli_pivot", [Espansione e compressione livelli pivot])

- *Attore principale*: Visualizzatore
- *Pre-condizioni*:
  - Un widget *Tabella pivot* (@uc_visualizzazione_widget_tabella_pivot) con dimensioni gerarchiche è visualizzato nella dashboard.
- *Post-condizioni*:
  - Il livello di dettaglio delle righe o colonne della tabella pivot viene espanso o compresso.
- *Scenario principale*:
  1. L'Utente clicca sul controllo di espansione/compressione accanto a un raggruppamento gerarchico.
  2. Il sistema mostra o nasconde i sottolivelli corrispondenti ricalcolando la vista.

#uc("uc_ispezione_area_geografica_su_mappa", [Ispezione area geografica su mappa])

- *Attore principale*: Visualizzatore
- *Pre-condizioni*:
  - Un widget *Mappa geografica* (@uc_visualizzazione_widget_mappa_geografica) è visualizzato nella dashboard.
- *Post-condizioni*:
  - Il sistema mostra il nome dell'area territoriale e il valore numerico della metrica corrispondente.
- *Scenario principale*:
  1. L'Utente posiziona il cursore o seleziona una regione, provincia o punto di consegna sulla mappa.
  2. Il sistema visualizza il tooltip con i dettagli dell'area selezionata.

#uc("uc_applicazione_filtro_trasversale_alla_dashboard", [Applicazione filtro trasversale alla dashboard])

#figure(
  uc-diagram("/src/shared/diagrammi/uc47_uc53_filtri.svg", width: 90%),
  caption: [@uc_applicazione_filtro_trasversale_alla_dashboard, @uc_applicazione_filtro_trasversale_al_singolo_widget, @uc_filtro_trasversale_per_intervallo_o_granularita_temporale, @uc_intervallo_temporale_non_valido, @uc_filtro_trasversale_dinamico_su_dimensione_o_attributo_disponibile, @uc_applicazione_filtro_trasversale_compatibile_al_widget, @uc_aggiornamento_widget_con_dati_filtrati, @uc_adattamento_del_widget_a_filtro_trasversale_non_compatibile, @uc_nessun_dato_disponibile_per_il_filtro_selezionato — Applicazione filtro trasversale alla dashboard],
) <fig:uc47_uc53_filtri>

- *Attore principale*: Visualizzatore
- *Pre-condizioni*:
  - L'Utente sta consultando una dashboard (@uc_visualizzazione_dashboard_in_modalita_consultazione).
- *Post-condizioni*:
  - Il criterio di filtro trasversale selezionato viene propagato ai singoli widget della dashboard (@uc_applicazione_filtro_trasversale_al_singolo_widget), aggiornando i widget compatibili e adattando quelli non compatibili.
- *Scenario principale*:
  1. L'Utente interagisce con la barra dei filtri globali della dashboard, che espone esclusivamente i criteri ricavati dinamicamente dai metadati dei dati disponibili nella dashboard.
  2. L'Utente imposta un criterio di filtraggio trasversale, specializzato alternativamente come filtro temporale (@uc_filtro_trasversale_per_intervallo_o_granularita_temporale) oppure come filtro dimensionale (@uc_filtro_trasversale_dinamico_su_dimensione_o_attributo_disponibile).
  3. Il sistema propaga il filtro trasversale a ciascun widget presente nella dashboard (@uc_applicazione_filtro_trasversale_al_singolo_widget).
- *Inclusioni*:
  - @uc_applicazione_filtro_trasversale_al_singolo_widget — Applicazione filtro trasversale al singolo widget
- *Generalizzazioni*:
  - @uc_filtro_trasversale_per_intervallo_o_granularita_temporale — Filtro trasversale per intervallo o granularità temporale
  - @uc_filtro_trasversale_dinamico_su_dimensione_o_attributo_disponibile — Filtro trasversale dinamico su dimensione o attributo disponibile

#uc("uc_applicazione_filtro_trasversale_al_singolo_widget", [Applicazione filtro trasversale al singolo widget], sub: true)

- *Attore principale*: Visualizzatore
- *Pre-condizioni*:
  - L'Utente ha impostato un filtro trasversale sulla dashboard (@uc_applicazione_filtro_trasversale_alla_dashboard, specializzato in @uc_filtro_trasversale_per_intervallo_o_granularita_temporale o @uc_filtro_trasversale_dinamico_su_dimensione_o_attributo_disponibile) e il sistema sta valutando il singolo widget presente nel canvas.
- *Post-condizioni*:
  - Il singolo widget viene aggiornato se il filtro è compatibile con i propri metadati (@uc_applicazione_filtro_trasversale_compatibile_al_widget), oppure mantiene la visualizzazione corrente segnalando la non applicabilità del filtro (@uc_adattamento_del_widget_a_filtro_trasversale_non_compatibile).
- *Scenario principale*:
  1. Il sistema verifica se la dimensione o il campo filtrato è presente nei metadati del singolo widget.
  2. In base all'esito della verifica di compatibilità, il sistema adatta il widget al filtro non compatibile (@uc_adattamento_del_widget_a_filtro_trasversale_non_compatibile) oppure applica il filtro compatibile al widget (@uc_applicazione_filtro_trasversale_compatibile_al_widget).
- *Generalizzazioni*:
  - @uc_adattamento_del_widget_a_filtro_trasversale_non_compatibile — Adattamento del widget a filtro trasversale non compatibile
  - @uc_applicazione_filtro_trasversale_compatibile_al_widget — Applicazione filtro trasversale compatibile al widget

#uc("uc_filtro_trasversale_per_intervallo_o_granularita_temporale", [Filtro trasversale per intervallo o granularità temporale])

- *Attore principale*: Visualizzatore
- *Pre-condizioni*:
  - L'Utente sta consultando una dashboard (@uc_visualizzazione_dashboard_in_modalita_consultazione) e intende filtrarne i dati per periodo tramite la barra dei filtri globali (@uc_applicazione_filtro_trasversale_alla_dashboard).
- *Post-condizioni*:
  - Il filtro temporale impostato viene propagato ai singoli widget della dashboard (@uc_applicazione_filtro_trasversale_al_singolo_widget), aggiornando quelli compatibili con i dati relativi all'intervallo o alla selezione temporale impostata.
- *Scenario principale*:
  1. L'Utente apre il selettore temporale nella barra dei filtri della dashboard, che si adatta alla granularità temporale esposta dal dataset (es. intervallo date `da/a` oppure selezione di *Anno*, *Mese* o periodo).
  2. L'Utente sceglie un periodo predefinito oppure specifica un intervallo o i valori temporali di interesse coerenti con la granularità disponibile.

- *Scenari di errore*:
  - @uc_intervallo_temporale_non_valido — Intervallo temporale non valido

#uc("uc_intervallo_temporale_non_valido", [Intervallo temporale non valido])

- *Attore principale*: Visualizzatore
- *Pre-condizioni*:
  - L'Utente sta impostando un filtro temporale sulla dashboard (@uc_filtro_trasversale_per_intervallo_o_granularita_temporale).
  - La selezione temporale risulta incoerente (es. inizio successivo alla fine o non valido rispetto alla granularità temporale disponibile nei dati).
- *Post-condizioni*:
  - Il sistema impedisce l'applicazione del filtro non valido.
  - I widget della dashboard mantengono i dati visualizzati in precedenza.
- *Scenario principale*:
  1. L'Utente specifica un intervallo o un criterio temporale con inizio successivo alla fine o incoerente con la granularità del dataset.
  2. Il sistema rileva l'incoerenza della selezione temporale e blocca l'aggiornamento.
  3. Il sistema mostra un messaggio di errore che segnala l'intervallo o la selezione non valida.

#uc("uc_filtro_trasversale_dinamico_su_dimensione_o_attributo_disponibile", [Filtro trasversale dinamico su dimensione o attributo disponibile])

- *Attore principale*: Visualizzatore
- *Pre-condizioni*:
  - L'Utente sta consultando una dashboard (@uc_visualizzazione_dashboard_in_modalita_consultazione).
  - La barra dei filtri globali espone le dimensioni e gli attributi rilevati automaticamente dai metadati dei widget della dashboard (es. *Canale*, *Mercato*, *Categoria articolo*, *Area*).
- *Post-condizioni*:
  - Il filtro dimensionale impostato viene propagato ai singoli widget della dashboard (@uc_applicazione_filtro_trasversale_al_singolo_widget), aggiornando i widget compatibili e gestendo quelli non compatibili secondo @uc_adattamento_del_widget_a_filtro_trasversale_non_compatibile.
- *Scenario principale*:
  1. L'Utente seleziona nella barra dei filtri globali una dimensione o un attributo disponibile tra quelli ricavati dinamicamente dai metadati della dashboard.
  2. L'Utente sceglie uno o più valori disponibili per tale dimensione (inclusi eventuali valori non classificati come *N/D*).


#uc("uc_applicazione_filtro_trasversale_compatibile_al_widget", [Applicazione filtro trasversale compatibile al widget])

- *Attore principale*: Visualizzatore
- *Pre-condizioni*:
  - È in corso l'applicazione di un filtro trasversale al singolo widget (@uc_applicazione_filtro_trasversale_al_singolo_widget) e il criterio selezionato risulta compatibile con i metadati del widget.
- *Post-condizioni*:
  - Il widget mostra i dati filtrati secondo il criterio selezionato (@uc_aggiornamento_widget_con_dati_filtrati) oppure, qualora l'interrogazione non restituisca record, uno stato informativo di assenza dati (@uc_nessun_dato_disponibile_per_il_filtro_selezionato).
- *Scenario principale*:
  1. Il sistema interroga il Data Warehouse#super[G] applicando il criterio di filtro trasversale ai dati del widget.
  2. Se sono presenti record corrispondenti, il sistema aggiorna il widget con i dati filtrati (@uc_aggiornamento_widget_con_dati_filtrati); altrimenti mostra lo stato informativo di assenza dati (@uc_nessun_dato_disponibile_per_il_filtro_selezionato).
- *Generalizzazioni*:
  - @uc_aggiornamento_widget_con_dati_filtrati — Aggiornamento widget con dati filtrati
  - @uc_nessun_dato_disponibile_per_il_filtro_selezionato — Nessun dato disponibile per il filtro selezionato

#uc("uc_aggiornamento_widget_con_dati_filtrati", [Aggiornamento widget con dati filtrati])

- *Attore principale*: Visualizzatore
- *Pre-condizioni*:
  - È stato applicato un filtro trasversale compatibile al widget (@uc_applicazione_filtro_trasversale_compatibile_al_widget) e l'interrogazione al Data Warehouse#super[G] ha restituito almeno un record.
- *Post-condizioni*:
  - Il widget visualizza i dati aggiornati coerentemente con il filtro trasversale applicato.
- *Scenario principale*:
  1. Il sistema riceve i record filtrati dal Data Warehouse#super[G].
  2. Il sistema renderizza nuovamente il widget mostrando i dati filtrati.

#uc("uc_adattamento_del_widget_a_filtro_trasversale_non_compatibile", [Adattamento del widget a filtro trasversale non compatibile])

- *Attore principale*: Visualizzatore
- *Pre-condizioni*:
  - È in corso l'applicazione di un filtro trasversale al singolo widget (@uc_applicazione_filtro_trasversale_al_singolo_widget) in una dashboard eterogenea (@uc_visualizzazione_dashboard_in_modalita_consultazione).
  - La dimensione o l'attributo filtrato non è presente nei metadati o nei dati del widget considerato.
- *Post-condizioni*:
  - Il widget non compatibile mantiene inalterata la propria visualizzazione ignorando il criterio non applicabile, accompagnato da un indicatore visivo che segnala la non applicabilità del filtro.
- *Scenario principale*:
  1. Il sistema rileva che il widget è privo della dimensione o del campo filtrato.
  2. Il sistema mantiene la visualizzazione corrente del widget e mostra un'indicazione visiva che segnala che il filtro trasversale non è applicabile a quel widget.

#uc("uc_filtro_contestuale_locale_su_singolo_widget", [Filtro contestuale locale su singolo widget])

#figure(
  uc-diagram("/src/shared/diagrammi/uc54_filtro_singolo.svg", width: 90%),
  caption: [@uc_filtro_contestuale_locale_su_singolo_widget, @uc_aggiornamento_widget_con_dati_filtrati_localmente, @uc_nessun_dato_disponibile_per_il_filtro_locale_selezionato — Filtro contestuale locale su singolo widget],
) <fig:uc54_filtro_singolo>

- *Attore principale*: Visualizzatore
- *Pre-condizioni*:
  - L'Utente sta consultando una dashboard (@uc_visualizzazione_dashboard_in_modalita_consultazione) contenente almeno un widget dotato di controlli di filtro locale, soglie sui valori o selettore dinamico di dimensione/misura esposta dal widget stesso.
- *Post-condizioni*:
  - Il singolo widget selezionato viene aggiornato con i dati filtrati localmente (@uc_aggiornamento_widget_con_dati_filtrati_localmente) oppure, in assenza di record corrispondenti, mostra uno stato informativo di assenza dati (@uc_nessun_dato_disponibile_per_il_filtro_locale_selezionato), lasciando inalterati tutti gli altri widget della dashboard.
- *Scenario principale*:
  1. L'Utente individua su uno specifico widget i controlli locali disponibili (es. selettore dinamico di dimensione, filtro su attributi propri del widget o soglie sulle metriche).
  2. L'Utente imposta i criteri o seleziona la dimensione/valori di interesse direttamente sul widget.
  3. Il sistema interroga il Data Warehouse#super[G] limitatamente ai dati del widget selezionato, aggiornandolo con i dati filtrati localmente (@uc_aggiornamento_widget_con_dati_filtrati_localmente) oppure mostrando lo stato informativo di assenza dati (@uc_nessun_dato_disponibile_per_il_filtro_locale_selezionato).
- *Generalizzazioni*:
  - @uc_aggiornamento_widget_con_dati_filtrati_localmente — Aggiornamento widget con dati filtrati localmente
  - @uc_nessun_dato_disponibile_per_il_filtro_locale_selezionato — Nessun dato disponibile per il filtro locale selezionato

#uc("uc_aggiornamento_widget_con_dati_filtrati_localmente", [Aggiornamento widget con dati filtrati localmente])

- *Attore principale*: Visualizzatore
- *Pre-condizioni*:
  - È stato applicato un filtro contestuale locale su un singolo widget (@uc_filtro_contestuale_locale_su_singolo_widget) e l'interrogazione al Data Warehouse#super[G] ha restituito almeno un record.
- *Post-condizioni*:
  - Il singolo widget visualizza i dati aggiornati secondo il criterio locale impostato, lasciando invariati gli altri widget della dashboard.
- *Scenario principale*:
  1. Il sistema riceve dal Data Warehouse#super[G] i record corrispondenti al filtro locale impostato.
  2. Il sistema renderizza il singolo widget con i dati filtrati localmente.

#uc("uc_nessun_dato_disponibile_per_il_filtro_locale_selezionato", [Nessun dato disponibile per il filtro locale selezionato])

- *Attore principale*: Visualizzatore
- *Pre-condizioni*:
  - L'Utente ha applicato un filtro contestuale locale su un singolo widget (@uc_filtro_contestuale_locale_su_singolo_widget).
  - I criteri locali selezionati non restituiscono alcun record dal Data Warehouse#super[G] nel widget interessato.
- *Post-condizioni*:
  - Il sistema mostra uno stato informativo nel widget privo di risultati senza generare errori bloccanti, lasciando inalterati gli altri widget della dashboard.
  - I controlli di filtro locale del widget restano attivi per consentire modifiche.
- *Scenario principale*:
  1. Il sistema interroga il Data Warehouse#super[G] limitatamente ai dati del widget selezionato con il filtro locale impostato e rileva l'assenza di record corrispondenti.
  2. Il sistema mostra nel widget un messaggio informativo che segnala l'assenza di dati per il criterio locale selezionato.
  3. L'Utente può modificare o rimuovere il filtro locale applicato.

#uc("uc_combinazione_multipla_di_filtri_trasversali", [Combinazione multipla di filtri trasversali])

#figure(
  uc-diagram("/src/shared/diagrammi/uc56_uc59_gestione_filtri.svg", width: 90%),
  caption: [@uc_combinazione_multipla_di_filtri_trasversali, @uc_rimozione_singolo_filtro_trasversale, @uc_reset_completo_dei_filtri_trasversali, @uc_applicazione_filtro_trasversale_alla_dashboard — Combinazione e gestione filtri trasversali],
) <fig:uc56_uc59_gestione_filtri>

- *Attore principale*: Visualizzatore
- *Pre-condizioni*:
  - L'Utente sta consultando una dashboard (@uc_visualizzazione_dashboard_in_modalita_consultazione).
- *Post-condizioni*:
  - Tutti i criteri di filtro trasversali impostati vengono applicati simultaneamente in intersezione logica sui rispettivi widget compatibili; ogni widget mostra esclusivamente i dati che soddisfano congiuntamente i filtri trasversali attivi ad esso applicabili.
- *Scenario principale*:
  1. L'Utente imposta in sequenza o congiuntamente più criteri di filtro trasversali (@uc_applicazione_filtro_trasversale_alla_dashboard), combinando filtri temporali (@uc_filtro_trasversale_per_intervallo_o_granularita_temporale) e dimensionali (@uc_filtro_trasversale_dinamico_su_dimensione_o_attributo_disponibile).
  2. Il sistema combina i criteri in intersezione logica e propaga ciascun filtro ai singoli widget compatibili (@uc_applicazione_filtro_trasversale_al_singolo_widget).
  3. I widget della dashboard si aggiornano mostrando i dati risultanti dall'intersezione dei filtri trasversali applicabili.
- *Inclusioni*:
  - @uc_applicazione_filtro_trasversale_alla_dashboard — Applicazione filtro trasversale alla dashboard

#uc("uc_rimozione_singolo_filtro_trasversale", [Rimozione singolo filtro trasversale])

- *Attore principale*: Visualizzatore
- *Pre-condizioni*:
  - L'Utente sta consultando una dashboard (@uc_visualizzazione_dashboard_in_modalita_consultazione) su cui è attivo almeno un filtro trasversale.
- *Post-condizioni*:
  - Il singolo criterio di filtro rimosso viene riportato al valore predefinito; gli altri filtri eventualmente attivi restano invariati e tutti i widget compatibili vengono ricalcolati di conseguenza.
- *Scenario principale*:
  1. L'Utente individua nella barra dei filtri il criterio singolo da disattivare.
  2. L'Utente rimuove o deseleziona il singolo filtro mantenendo invariati gli altri criteri attivi.
  3. Il sistema aggiorna i widget della dashboard applicando esclusivamente i filtri ancora attivi.

#uc("uc_reset_completo_dei_filtri_trasversali", [Reset completo dei filtri trasversali])

- *Attore principale*: Visualizzatore
- *Pre-condizioni*:
  - L'Utente sta consultando una dashboard (@uc_visualizzazione_dashboard_in_modalita_consultazione) con uno o più filtri trasversali modificati rispetto ai valori predefiniti.
- *Post-condizioni*:
  - Tutti i filtri trasversali vengono ripristinati ai rispettivi valori predefiniti e tutti i widget si aggiornano di conseguenza.
- *Scenario principale*:
  1. L'Utente seleziona il comando di ripristino completo dei filtri nella barra dei filtri globali.
  2. Il sistema reimposta simultaneamente tutti i filtri ai valori predefiniti della dashboard.
  3. Il sistema aggiorna tutti i widget della dashboard.

#uc("uc_nessun_dato_disponibile_per_il_filtro_selezionato", [Nessun dato disponibile per il filtro selezionato])

- *Attore principale*: Visualizzatore
- *Pre-condizioni*:
  - L'Utente ha applicato un filtro trasversale compatibile (@uc_applicazione_filtro_trasversale_compatibile_al_widget, anche nell'ambito di una combinazione multipla @uc_combinazione_multipla_di_filtri_trasversali).
  - I criteri selezionati non restituiscono alcun record dal Data Warehouse#super[G] nei widget interessati.
- *Post-condizioni*:
  - Il sistema mostra uno stato informativo nei widget privi di risultati senza generare errori bloccanti.
  - La barra dei filtri trasversali resta attiva per consentire modifiche.
- *Scenario principale*:
  1. Il sistema interroga il Data Warehouse#super[G] con il filtro trasversale selezionato e rileva l'assenza di record corrispondenti nel widget interessato.
  2. Il sistema mostra nel widget un messaggio informativo che segnala l'assenza di dati per il criterio selezionato.
  3. L'Utente può modificare o rimuovere i filtri trasversali applicati.

#uc("uc_esplorazione_dei_dati_tramite_drill_down", [Esplorazione dei dati tramite drill-down])

#figure(
  uc-diagram("/src/shared/diagrammi/uc60_uc61_drill_down_up.svg", width: 90%),
  caption: [@uc_esplorazione_dei_dati_tramite_drill_down, @uc_risalita_gerarchica_tramite_drill_up — Esplorazione dati tramite drill-down e drill-up],
) <fig:uc60_uc61_drill_down_up>

- *Attore principale*: Visualizzatore
- *Pre-condizioni*:
  - L'Utente sta consultando una dashboard (@uc_visualizzazione_dashboard_in_modalita_consultazione) contenente almeno un widget associato a una o più gerarchie dimensionali dichiarate nei metadati del Data Warehouse#super[G] (es. *Anno* → *Mese*, *Linea* → *Settore* → *Famiglia* → *Sottofamiglia* → *Articolo*, *Canale* → *Mercato*, *Paese* → *Regione* → *Provincia* → *Punto consegna*).
- *Post-condizioni*:
  - Il widget mostra i dati al livello di dettaglio gerarchico immediatamente inferiore definito nei metadati per l'elemento selezionato; il sistema rende visibile il percorso gerarchico corrente per consentire la successiva risalita (@uc_risalita_gerarchica_tramite_drill_up).
- *Scenario principale*:
  1. L'Utente interagisce con un elemento di un widget (es. barra di un grafico, riga di una tabella pivot o area su mappa).
  2. Il sistema legge la gerarchia dichiarata nei metadati del widget, individua il livello gerarchico successivo associato all'elemento e interroga il Data Warehouse#super[G] per i dati di dettaglio.
  3. Il widget si aggiorna mostrando i valori al livello gerarchico inferiore.

#uc("uc_risalita_gerarchica_tramite_drill_up", [Risalita gerarchica tramite drill-up])

- *Attore principale*: Visualizzatore
- *Pre-condizioni*:
  - L'Utente ha precedentemente eseguito almeno un'operazione di drill-down (@uc_esplorazione_dei_dati_tramite_drill_down) su un widget della dashboard corrente.
- *Post-condizioni*:
  - Il widget torna a visualizzare il livello di aggregazione gerarchica precedente secondo la gerarchia dichiarata nei metadati.
- *Scenario principale*:
  1. L'Utente seleziona il controllo di risalita nel widget (es. pulsante *Drill-up* o livello superiore nel percorso di navigazione).
  2. Il sistema recupera dai metadati il livello gerarchico superiore e interroga i relativi dati aggregati.
  3. Il widget si aggiorna ripristinando la vista al livello di aggregazione precedente.

#uc("uc_esportazione_dashboard_in_pdf", [Esportazione dashboard in PDF])

#figure(
  uc-diagram("/src/shared/diagrammi/uc62_uc65_esportazione.svg", width: 90%),
  caption: [@uc_esportazione_dashboard_in_pdf, @uc_esportazione_dati_dashboard_in_excel, @uc_esportazione_dati_singolo_widget, @uc_errore_durante_l_esportazione — Esportazione contenuti e dati],
) <fig:uc62_uc65_esportazione>

- *Attore principale*: Visualizzatore
- *Pre-condizioni*:
  - L'Utente sta consultando una dashboard (@uc_visualizzazione_dashboard_in_modalita_consultazione).
- *Post-condizioni*:
  - Il sistema genera un file `.pdf` che preserva layout, widget e stato dei filtri della dashboard corrente e ne avvia il download sul dispositivo dell'utente.
- *Scenario principale*:
  1. L'Utente seleziona l'opzione di esportazione *PDF* nella barra superiore della dashboard.
  2. Il sistema elabora la vista corrente della dashboard, comprensiva di layout, visualizzazioni e filtri attivi.
  3. Il sistema genera il documento PDF e lo fornisce per il download all'Utente.
- *Scenari di errore*:
  - @uc_errore_durante_l_esportazione — Errore durante l'esportazione

#uc("uc_esportazione_dati_dashboard_in_excel", [Esportazione dati dashboard in Excel])

- *Attore principale*: Visualizzatore
- *Pre-condizioni*:
  - L'Utente sta consultando una dashboard (@uc_visualizzazione_dashboard_in_modalita_consultazione).
- *Post-condizioni*:
  - Il sistema genera un file `.xlsx` contenente i dati sottostanti ai widget della dashboard, coerenti con i filtri attivi, e ne avvia il download.
- *Scenario principale*:
  1. L'Utente seleziona l'opzione di esportazione *Excel* nella barra superiore della dashboard.
  2. Il sistema raccoglie dal backend i dati sottostanti ai widget filtrati secondo lo stato corrente.
  3. Il sistema genera il file `.xlsx` e ne avvia il download sul dispositivo dell'Utente.
- *Scenari di errore*:
  - @uc_errore_durante_l_esportazione — Errore durante l'esportazione

#uc("uc_esportazione_dati_singolo_widget", [Esportazione dati singolo widget])

- *Attore principale*: Visualizzatore
- *Pre-condizioni*:
  - L'Utente sta consultando una dashboard (@uc_visualizzazione_dashboard_in_modalita_consultazione) contenente almeno un widget popolato (@uc_visualizzazione_singolo_widget_popolato_con_dati).
- *Post-condizioni*:
  - Il sistema genera un file `.xlsx` o `.csv` contenente i dati specifici del widget selezionato, rispettando i filtri e l'eventuale livello di drill-down attivo, e ne avvia il download.
- *Scenario principale*:
  1. L'Utente apre il menu opzioni di un singolo widget (es. tabella, tabella pivot o grafico).
  2. L'Utente seleziona la funzione di esportazione scegliendo il formato Excel (`.xlsx`) oppure CSV (`.csv`).
  3. Il sistema estrae i dati del singolo widget, genera il file nel formato richiesto e avvia il download.
- *Scenari di errore*:
  - @uc_errore_durante_l_esportazione — Errore durante l'esportazione

#uc("uc_errore_durante_l_esportazione", [Errore durante l'esportazione])

- *Attore principale*: Visualizzatore
- *Pre-condizioni*:
  - L'Utente ha avviato un'esportazione (@uc_esportazione_dashboard_in_pdf, @uc_esportazione_dati_dashboard_in_excel o @uc_esportazione_dati_singolo_widget).
  - Si è verificato un errore durante la generazione o il download del file.
- *Post-condizioni*:
  - L'esportazione viene interrotta in modo sicuro senza alterare lo stato della dashboard in consultazione.
  - Il sistema mostra una notifica di errore all'Utente.
- *Scenario principale*:
  1. Il sistema rileva l'impossibilità di generare o trasferire correttamente il file di esportazione.
  2. Il sistema interrompe la procedura e mostra una notifica di errore all'Utente.

#uc("uc_consultazione_insight_automatici_sulla_dashboard", [Consultazione insight automatici sulla dashboard])

#figure(
  uc-diagram("/src/shared/diagrammi/uc66_uc67_assistente_ai.svg", width: 90%),
  caption: [@uc_consultazione_insight_automatici_sulla_dashboard, @uc_richiesta_spiegazione_contestuale_su_un_kpi_o_grafico, @uc_disambiguazione_del_prompt_tramite_chat_con_l_assistente_ai — Assistente AI in modalità consultazione],
) <fig:uc66_uc67_assistente_ai>

- *Attore principale*: Visualizzatore
- *Pre-condizioni*:
  - L'Utente sta consultando una dashboard (@uc_visualizzazione_dashboard_in_modalita_consultazione) con dati disponibili.
  - Il layer AI#super[G] ha generato gli insight automatici sui dati visualizzati nella dashboard corrente, tenendo conto dei metadati di copertura temporale (@uc_visualizzazione_data_ultimo_aggiornamento_e_copertura_dati_data_warehouse).
- *Post-condizioni*:
  - L'Utente legge nel riquadro dedicato i riassunti narrativi generati automaticamente dall'AI riguardo ad anomalie, scostamenti significativi, tendenze e stagionalità, contestualizzati rispetto all'effettiva estensione temporale dei dati.
- *Scenario principale*:
  1. L'Utente apre o aggiorna la dashboard in modalità consultazione.
  2. Il sistema e il layer AI analizzano i dati visualizzati insieme ai metadati di copertura temporale (evitando falsi allarmi su periodi parziali), producendo riassunti narrativi con controlli di coerenza.
  3. L'Utente consulta nel riquadro degli *Insight automatici* le segnalazioni su anomalie, scostamenti, tendenze e stagionalità.

#uc("uc_richiesta_spiegazione_contestuale_su_un_kpi_o_grafico", [Richiesta spiegazione contestuale su un KPI o grafico])

- *Attore principale*: Visualizzatore
- *Pre-condizioni*:
  - L'Utente sta consultando una dashboard (@uc_visualizzazione_dashboard_in_modalita_consultazione) con almeno un KPI#super[G] o grafico visualizzato.
  - Il pannello conversazionale dell'Assistente AI è disponibile in modalità consultazione.
- *Post-condizioni*:
  - L'Utente riceve nel pannello conversazionale una spiegazione contestuale basata sui dati sottostanti al KPI o al grafico indicato e sui relativi metadati di copertura temporale; la configurazione e i widget della dashboard restano inalterati.
- *Scenario principale*:
  1. L'Utente osserva un fenomeno o valore di interesse su un KPI o grafico della dashboard (es. un calo delle vendite o uno scostamento del margine).
  2. L'Utente apre il pannello dell'Assistente AI (@uc_apertura_pannello_conversazionale_dell_assistente_ai) e formula in linguaggio naturale una domanda di approfondimento relativa all'indicatore o al grafico selezionato.
  3. Il sistema elabora la richiesta tramite il layer AI operando esclusivamente sui dati e metadati della piattaforma (inclusa la copertura temporale dei periodi) e ne verifica la coerenza.
  4. L'Assistente AI mostra la spiegazione contestuale nel pannello conversazionale senza modificare la dashboard.
- *Scenari alternativi*:
  - La domanda formulata dall'Utente risulta ambigua o priva di parametri essenziali per identificare univocamente l'indicatore, la dimensione o il periodo di riferimento (@uc_disambiguazione_del_prompt_tramite_chat_con_l_assistente_ai).
- *Estensioni*:
  - @uc_disambiguazione_del_prompt_tramite_chat_con_l_assistente_ai — Disambiguazione del prompt tramite chat con l'Assistente AI *(Punto di estensione: tra il passo 2 e il passo 3, qualora il layer AI rilevi che la domanda formulata dall'Utente presenta ambiguità semantiche o omette parametri essenziali)*

#uc("uc_disambiguazione_del_prompt_tramite_chat_con_l_assistente_ai", [Disambiguazione del prompt tramite chat con l'Assistente AI], sub: true)

- *Attore principale*: Utente autenticato
- *Pre-condizioni*:
  - L'Utente ha aperto il pannello conversazionale dell'Assistente AI (@uc_apertura_pannello_conversazionale_dell_assistente_ai) e ha inviato un prompt in linguaggio naturale che presenta ambiguità semantiche (es. termini riconducibili a più misure o dimensioni del Data Warehouse#super[G]) oppure omette parametri essenziali (es. metrica, dimensione di raggruppamento o intervallo temporale) per produrre una risposta o una configurazione univoca (@uc_richiesta_spiegazione_contestuale_su_un_kpi_o_grafico oppure @uc_invio_prompt_in_linguaggio_naturale_ambiguo).
- *Post-condizioni*:
  - L'Assistente AI ha chiarito le ambiguità mediante uno scambio conversazionale mirato e ha acquisito i parametri mancanti associandoli al prompt originario, consentendo al sistema di proseguire con l'elaborazione richiesta (@uc_richiesta_spiegazione_contestuale_su_un_kpi_o_grafico oppure @uc_invio_prompt_in_linguaggio_naturale_ambiguo).
- *Scenario principale*:
  1. Il layer AI analizza il prompt ricevuto rispetto al catalogo metadati e al contesto della dashboard attiva, rilevando che la richiesta è sottospecificata o ammette più interpretazioni valide.
  2. L'Assistente AI sospende la generazione diretta (evitando assunzioni arbitrarie) e formula nel pannello conversazionale una domanda di chiarimento sintetica che esplicita le opzioni o i parametri disponibili.
  3. L'Utente risponde in chat selezionando una delle opzioni suggerite o digitando la precisazione in linguaggio naturale.
  4. Il sistema combina il prompt originario con il chiarimento fornito dall'Utente e restituisce il contesto disambiguato al flusso chiamante (@uc_richiesta_spiegazione_contestuale_su_un_kpi_o_grafico oppure @uc_invio_prompt_in_linguaggio_naturale_ambiguo) per completare l'elaborazione.

#uc("uc_aggiornamento_insight_automatici_al_cambio_dei_filtri", [Aggiornamento insight automatici al cambio dei filtri])

#figure(
  uc-diagram("/src/shared/diagrammi/uc120_aggiornamento_insight_filtri.svg", width: 90%),
  caption: [@uc_aggiornamento_insight_automatici_al_cambio_dei_filtri, @uc_rilevamento_automatico_anomalie_e_scostamenti_insight, @uc_rilevamento_automatico_tendenze_e_stagionalita_insight — Aggiornamento insight automatici al cambio dei filtri],
) <fig:uc120_aggiornamento_insight_filtri>

- *Attore principale*: Visualizzatore
- *Pre-condizioni*:
  - L'Utente è autenticato nel sistema e sta consultando una dashboard (@uc_visualizzazione_dashboard_in_modalita_consultazione) su cui sono attivi gli insight automatici (@uc_consultazione_insight_automatici_sulla_dashboard).
  - L'Utente ha modificato lo stato dei filtri della dashboard (applicando, combinando, rimuovendo o resettando uno o più filtri trasversali @uc_applicazione_filtro_trasversale_alla_dashboard, @uc_combinazione_multipla_di_filtri_trasversali, @uc_rimozione_singolo_filtro_trasversale, @uc_reset_completo_dei_filtri_trasversali oppure un filtro contestuale locale @uc_filtro_contestuale_locale_su_singolo_widget).
- *Post-condizioni*:
  - Il riquadro degli *Insight automatici* della dashboard viene aggiornato con i nuovi riassunti narrativi calcolati dal layer AI#super[G] sul sottoinsieme di dati filtrati, includendo l'analisi di anomalie e scostamenti (@uc_rilevamento_automatico_anomalie_e_scostamenti_insight) e di tendenze e stagionalità (@uc_rilevamento_automatico_tendenze_e_stagionalita_insight), contestualizzati rispetto alla copertura temporale effettiva dei dati (@uc_visualizzazione_data_ultimo_aggiornamento_e_copertura_dati_data_warehouse).
- *Scenario principale*:
  1. A seguito di una variazione dei filtri applicati alla dashboard (@uc_applicazione_filtro_trasversale_alla_dashboard, @uc_filtro_contestuale_locale_su_singolo_widget, @uc_combinazione_multipla_di_filtri_trasversali, @uc_rimozione_singolo_filtro_trasversale o @uc_reset_completo_dei_filtri_trasversali), il sistema rileva il cambiamento del contesto analitico corrente e avvia il ricalcolo degli insight automatici.
  2. Il sistema interroga il Data Warehouse#super[G] recuperando i dati aggregati coerenti con i filtri attivi e i relativi metadati di copertura temporale (@uc_visualizzazione_data_ultimo_aggiornamento_e_copertura_dati_data_warehouse).
  3. Il layer AI#super[G] analizza il nuovo sottoinsieme di dati eseguendo il rilevamento automatico di anomalie e scostamenti (@uc_rilevamento_automatico_anomalie_e_scostamenti_insight) e il rilevamento automatico di tendenze e stagionalità (@uc_rilevamento_automatico_tendenze_e_stagionalita_insight), applicando i controlli di coerenza per evitare falsi allarmi su periodi parziali.
  4. Il sistema aggiorna il riquadro degli *Insight automatici* (@uc_consultazione_insight_automatici_sulla_dashboard) mostrando i nuovi riassunti narrativi coerenti con i filtri selezionati.
- *Scenari alternativi*:
  - Qualora i filtri applicati non restituiscano dati sufficienti per l'analisi (@uc_nessun_dato_disponibile_per_il_filtro_selezionato oppure @uc_nessun_dato_disponibile_per_il_filtro_locale_selezionato), il riquadro degli insight automatici mostra un messaggio informativo che segnala l'assenza di dati per i criteri selezionati.
- *Inclusioni*:
  - @uc_rilevamento_automatico_anomalie_e_scostamenti_insight — Rilevamento automatico anomalie e scostamenti (Insight)
  - @uc_rilevamento_automatico_tendenze_e_stagionalita_insight — Rilevamento automatico tendenze e stagionalità (Insight)

#uc("uc_rilevamento_automatico_anomalie_e_scostamenti_insight", [Rilevamento automatico anomalie e scostamenti (Insight)], sub: true)

- *Attore principale*: Visualizzatore
- *Pre-condizioni*:
  - È in corso l'aggiornamento degli insight automatici a seguito di una variazione dei filtri sulla dashboard (@uc_aggiornamento_insight_automatici_al_cambio_dei_filtri).
  - Il sottoinsieme di dati filtrati contiene record sufficienti per il confronto statistico o temporale.
- *Post-condizioni*:
  - Il layer AI#super[G] ha individuato eventuali valori anomali (*outlier*) e scostamenti significativi rispetto ai valori attesi o ai periodi di riferimento e ha prodotto le relative descrizioni sintetiche.
- *Scenario principale*:
  1. Il layer AI#super[G] esamina le metriche e le dimensioni del dataset filtrato confrontandole con i valori storici o di riferimento e tenendo conto della copertura temporale (@uc_visualizzazione_data_ultimo_aggiornamento_e_copertura_dati_data_warehouse).
  2. Il sistema identifica eventuali picchi, cali improvvisi o scostamenti rilevanti rispetto all'andamento atteso.
  3. Il layer AI#super[G] sintetizza in linguaggio naturale le anomalie e gli scostamenti rilevati affinché vengano mostrati nel riquadro degli insight (@uc_aggiornamento_insight_automatici_al_cambio_dei_filtri).

#uc("uc_rilevamento_automatico_tendenze_e_stagionalita_insight", [Rilevamento automatico tendenze e stagionalità (Insight)], sub: true)

- *Attore principale*: Visualizzatore
- *Pre-condizioni*:
  - È in corso l'aggiornamento degli insight automatici a seguito di una variazione dei filtri sulla dashboard (@uc_aggiornamento_insight_automatici_al_cambio_dei_filtri).
  - Il sottoinsieme di dati filtrati dispone di una dimensione temporale con profondità adeguata all'analisi evolutiva.
- *Post-condizioni*:
  - Il layer AI#super[G] ha individuato eventuali trend evolutivi (crescita, stabilità o flessione) e pattern ciclici o stagionali nel dataset filtrato e ha prodotto le relative sintesi narrative.
- *Scenario principale*:
  1. Il layer AI#super[G] analizza la serie temporale delle metriche filtrate escludendo eventuali distorsioni dovute a periodi in corso parziali (@uc_visualizzazione_data_ultimo_aggiornamento_e_copertura_dati_data_warehouse).
  2. Il sistema rileva l'eventuale presenza di tendenze persistenti (crescita o diminuzione) e di ricorrenze stagionali nei dati.
  3. Il layer AI#super[G] genera i riassunti narrativi relativi a tendenze e stagionalità da esporre nel riquadro degli insight (@uc_aggiornamento_insight_automatici_al_cambio_dei_filtri).

#uc("uc_pianificazione_invio_automatico_reportistica", [Pianificazione invio automatico reportistica])

#figure(
  uc-diagram("/src/shared/diagrammi/uc68_uc69_pianificazione_invio_reportistica.svg", width: 90%),
  caption: [@uc_pianificazione_invio_automatico_reportistica, @uc_configurazione_frequenza_formato_e_destinatari_del_report, @uc_parametri_di_pianificazione_report_non_validi — Pianificazione invio automatico reportistica],
) <fig:uc68_uc69_pianificazione_invio_reportistica>

- *Attore principale*: Visualizzatore
- *Pre-condizioni*:
  - L'Utente è autenticato nel sistema (con ruolo *Visualizzatore*, *Creatore* o *Amministratore di Sistema*) e sta consultando una dashboard salvata (@uc_visualizzazione_dashboard_in_modalita_consultazione).
- *Post-condizioni*:
  - Viene registrata lato server una pianificazione ricorrente che genera e invia automaticamente via email il report della dashboard (nel formato e con i filtri configurati) ai destinatari indicati secondo la cadenza stabilita.
- *Scenario principale*:
  1. L'Utente seleziona il comando di pianificazione reportistica (es. *Pianifica invio* / *Report programmati*) nella barra degli strumenti della dashboard.
  2. Il sistema apre la finestra di configurazione della pianificazione.
  3. L'Utente imposta frequenza e orario di esecuzione, formato del file allegato (PDF o Excel), combinazione di filtri da applicare e lista degli indirizzi email dei destinatari (@uc_configurazione_frequenza_formato_e_destinatari_del_report).
  4. L'Utente conferma e salva la pianificazione.
  5. Il sistema valida i parametri inseriti, memorizza la schedulazione nel backend e notifica l'attivazione dell'invio automatico all'Utente.
- *Scenari di errore*:
  - @uc_parametri_di_pianificazione_report_non_validi — Parametri di pianificazione report non validi
- *Inclusioni*:
  - @uc_configurazione_frequenza_formato_e_destinatari_del_report — Configurazione frequenza, formato e destinatari del report

#uc("uc_configurazione_frequenza_formato_e_destinatari_del_report", [Configurazione frequenza, formato e destinatari del report], sub: true)

- *Attore principale*: Visualizzatore
- *Pre-condizioni*:
  - L'Utente ha aperto la finestra di pianificazione dell'invio automatico della reportistica (@uc_pianificazione_invio_automatico_reportistica).
- *Post-condizioni*:
  - Il sistema acquisisce cadenza temporale, formato di esportazione, filtri predefiniti e indirizzi email dei destinatari del report.
- *Scenario principale*:
  1. L'Utente sceglie la ricorrenza di invio (es. giornaliera, settimanale o mensile) e la fascia oraria di esecuzione.
  2. L'Utente seleziona il formato del report allegato (`.pdf` oppure `.xlsx`) e i filtri trasversali da applicare ai dati.
  3. L'Utente inserisce uno o più indirizzi email dei destinatari del report.

#uc("uc_parametri_di_pianificazione_report_non_validi", [Parametri di pianificazione report non validi])

- *Attore principale*: Visualizzatore
- *Pre-condizioni*:
  - L'Utente ha confermato una pianificazione di invio automatico (@uc_pianificazione_invio_automatico_reportistica) con destinatari mancanti, indirizzi email malformati oppure parametri di frequenza incompleti.
- *Post-condizioni*:
  - La pianificazione non viene salvata e il sistema evidenzia i campi non validi nella finestra di configurazione.
- *Scenario principale*:
  1. Il sistema rileva che almeno un parametro obbligatorio è mancante o non rispetta il formato atteso.
  2. Il sistema mostra un messaggio di errore esplicativo mantenendo aperta la maschera di configurazione per consentire la correzione.

#pagebreak()

=== Attore principale — Creatore (Editor) <sec:uc_creatore>

Il *Creatore (Editor)* è l'utente autenticato abilitato alla creazione, modifica, duplicazione ed eliminazione delle dashboard, alla composizione e configurazione dei widget tramite editor *drag & drop*, nonché all'utilizzo proattivo dell'Assistente AI per la generazione di widget e suggerimenti di design. Oltre a tali funzionalità, eredita tutte le capacità di consultazione previste per l'*Utente autenticato* e il *Visualizzatore*.

#uc("uc_creazione_di_una_nuova_dashboard_self_service", [Creazione di una nuova dashboard self-service])

#figure(
  uc-diagram("/src/shared/diagrammi/uc70_uc72_creazione_dashboard.svg", width: 90%),
  caption: [@uc_creazione_di_una_nuova_dashboard_self_service, @uc_titolo_della_dashboard_mancante_non_valido_o_gia_in_uso_per_lo_stesso_utente, @uc_errore_di_inizializzazione_o_di_comunicazione_con_le_api_di_backend — Creazione di una nuova dashboard self-service],
) <fig:uc70_uc72_creazione_dashboard>

- *Attore principale*: Creatore
- *Pre-condizioni*:
  - L'utente è autenticato presso il sistema e si trova nella vista di gestione / elenco delle dashboard.
- *Post-condizioni*:
  - Viene inizializzata una nuova dashboard vuota associata all'account dell'utente e l'interfaccia passa automaticamente alla modalità di costruzione / modifica.
- *Scenario principale*:
  1. L'utente seleziona il comando per la creazione di una nuova dashboard.
  2. Il sistema mostra una maschera d'inserimento richiedendo il titolo identificativo della dashboard e una descrizione opzionale.
  3. L'utente inserisce il titolo desiderato per la dashboard e conferma l'operazione.
  4. Il sistema genera un identificatore univoco per la dashboard e ne inizializza lo schema di configurazione.
  5. Il sistema reindirizza l'utente al canvas della nuova dashboard, attivando la modalità di costruzione / modifica e predisponendo la griglia reattiva e la libreria dei widget.
- *Scenari di errore*:
  - @uc_titolo_della_dashboard_mancante_non_valido_o_gia_in_uso_per_lo_stesso_utente — Titolo della dashboard mancante, non valido o già in uso per lo stesso utente
  - @uc_errore_di_inizializzazione_o_di_comunicazione_con_le_api_di_backend — Errore di inizializzazione o di comunicazione con le API di backend

#uc("uc_titolo_della_dashboard_mancante_non_valido_o_gia_in_uso_per_lo_stesso_utente", [Titolo della dashboard mancante, non valido o già in uso per lo stesso utente])

- *Attore principale*: Creatore
- *Pre-condizioni*:
  - L'utente è autenticato, ha lasciato il campo titolo vuoto o ha inserito un titolo non valido o già utilizzato e ha confermato la creazione della nuova dashboard (@uc_creazione_di_una_nuova_dashboard_self_service).
- *Post-condizioni*:
  - La nuova dashboard non viene inizializzata, il sistema evidenzia l'errore nella maschera d'inserimento mantenendo i dati precedentemente digitati.
- *Scenario principale*:
  1. Il sistema rileva che il campo del titolo è vuoto, errato o viola il vincolo di unicità tra le dashboard dell'utente.
  2. Il sistema mostra un messaggio di errore esplicativo nella maschera d'inserimento.
  3. Il sistema mantiene aperta la maschera permettendo all'utente di inserire un titolo valido senza perdere i dati già digitati.

#uc("uc_errore_di_inizializzazione_o_di_comunicazione_con_le_api_di_backend", [Errore di inizializzazione o di comunicazione con le API di backend])

- *Attore principale*: Creatore
- *Pre-condizioni*:
  - L'utente è autenticato presso il sistema e ha confermato la creazione di una nuova dashboard nella maschera d'inserimento (@uc_creazione_di_una_nuova_dashboard_self_service).
- *Post-condizioni*:
  - La nuova dashboard non viene inizializzata, il sistema notifica l'errore all'utente e mantiene la vista dell'elenco delle dashboard.
- *Scenario principale*:
  1. Il sistema rileva un errore di rete o un fallimento nella creazione della risorsa lato server.
  2. Il sistema notifica l'errore all'utente tramite un messaggio d'avviso.
  3. Il sistema annulla l'operazione e mantiene l'utente nella vista dell'elenco delle dashboard.

#uc("uc_passaggio_alla_modalita_costruzione_modifica_edit", [Passaggio alla modalità costruzione/modifica (Edit)])

#figure(
  uc-diagram("/src/shared/diagrammi/uc73_uc75_passaggio_modalita_costruzione_modifica.svg", width: 90%),
  caption: [@uc_passaggio_alla_modalita_costruzione_modifica_edit, @uc_l_utente_non_dispone_dei_permessi_di_modifica_sulla_dashboard_selezionata, @uc_errore_nell_inizializzazione_dell_ambiente_di_modifica — Passaggio alla modalità costruzione/modifica (Edit)],
) <fig:uc73_uc75_passaggio_modalita_costruzione_modifica>

- *Attore principale*: Creatore
- *Pre-condizioni*:
  - L'utente è autenticato e si trova nella vista di consultazione (sola lettura) di una dashboard esistente (@uc_visualizzazione_dashboard_in_modalita_consultazione).
- *Post-condizioni*:
  - L'interfaccia commuta in modalità di costruzione / modifica, abilitando la griglia reattiva sul canvas, la libreria dei widget e i comandi per la gestione del layout.
- *Scenario principale*:
  1. L'utente seleziona il pulsante per attivare la modalità di modifica (es. "Edit" / "Modifica" nella barra degli strumenti della dashboard).
  2. Il sistema attiva l'ambiente di composizione, rendendo visibili sulla griglia reattiva le maniglie di trascinamento e ridimensionamento sui widget presenti.
  3. Il sistema apre il pannello laterale contenente il catalogo/libreria dei widget disponibili per l'inserimento.
  4. Il sistema abilita i comandi di gestione della dashboard (pulsanti di salvataggio @uc_salvataggio_configurazione_dashboard_lato_server, Undo/Redo @uc_annullamento_ultima_azione_di_modifica_undo e @uc_ripristino_azione_di_modifica_annullata_redo e l'Assistente AI in modalità designer).
- *Scenari di errore*:
  - @uc_l_utente_non_dispone_dei_permessi_di_modifica_sulla_dashboard_selezionata — L'utente non dispone dei permessi di modifica sulla dashboard selezionata
  - @uc_errore_nell_inizializzazione_dell_ambiente_di_modifica — Errore nell'inizializzazione dell'ambiente di modifica

#uc("uc_l_utente_non_dispone_dei_permessi_di_modifica_sulla_dashboard_selezionata", [L'utente non dispone dei permessi di modifica sulla dashboard selezionata])

- *Attore principale*: Creatore
- *Pre-condizioni*:
  - L'utente è autenticato presso il sistema e seleziona il comando di modifica per una dashboard per la quale non possiede i permessi di scrittura.
- *Post-condizioni*:
  - L'interfaccia non commuta in modalità di modifica e la dashboard rimane fruibile esclusivamente in sola lettura.
- *Scenario principale*:
  1. Il sistema rileva che l'utente non possiede i permessi di scrittura sulla dashboard selezionata.
  2. Il sistema mantiene disabilitato o non mostra il pulsante di modifica nella barra degli strumenti.
  3. Il sistema notifica all'utente che la dashboard è fruibile esclusivamente in modalità di consultazione.

#uc("uc_errore_nell_inizializzazione_dell_ambiente_di_modifica", [Errore nell'inizializzazione dell'ambiente di modifica])

- *Attore principale*: Creatore
- *Pre-condizioni*:
  - L'utente è autenticato presso il sistema e ha richiesto l'attivazione della modalità di modifica su una dashboard (@uc_passaggio_alla_modalita_costruzione_modifica_edit).
- *Post-condizioni*:
  - L'ambiente di composizione non viene inizializzato; il sistema notifica l'errore e mantiene la dashboard nella vista di consultazione.
- *Scenario principale*:
  1. Il sistema rileva un errore nel caricamento dei componenti grafici o nell'inizializzazione della griglia reattiva e della libreria dei widget.
  2. Il sistema notifica l'errore all'utente tramite un messaggio d'avviso.
  3. Il sistema annulla l'operazione mantenendo la dashboard nello stato di consultazione (sola lettura).

#uc("uc_rinomina_dashboard", [Rinomina dashboard])

#figure(
  uc-diagram("/src/shared/diagrammi/uc76_uc78_rinomina_dashboard.svg", width: 90%),
  caption: [@uc_rinomina_dashboard, @uc_titolo_della_dashboard_mancante_non_valido_o_gia_in_uso, @uc_errore_di_comunicazione_con_le_api_di_backend_durante_la_rinomina — Rinomina dashboard],
) <fig:uc76_uc78_rinomina_dashboard>

- *Attore principale*: Creatore
- *Pre-condizioni*:
  - L'utente è autenticato presso il sistema e si trova nella vista di gestione / elenco delle dashboard oppure in modalità di costruzione / modifica di una dashboard esistente.
- *Post-condizioni*:
  - Il titolo della dashboard viene aggiornato nel sistema e persistito nel database relazionale lato server.
- *Scenario principale*:
  1. L'utente seleziona il comando per la rinomina della dashboard (es. cliccando sul titolo o sull'icona di modifica).
  2. Il sistema rende editabile il campo di testo contenente il titolo identificativo della dashboard.
  3. L'utente inserisce il nuovo titolo desiderato e conferma l'operazione.
  4. Il sistema convalida il titolo inserito ed invia la richiesta di aggiornamento alle API di backend.
  5. Il sistema aggiorna il titolo della dashboard nell'interfaccia e notifica l'avvenuto salvataggio all'utente.
- *Scenari di errore*:
  - @uc_titolo_della_dashboard_mancante_non_valido_o_gia_in_uso — Titolo della dashboard mancante, non valido o già in uso
  - @uc_errore_di_comunicazione_con_le_api_di_backend_durante_la_rinomina — Errore di comunicazione con le API di backend durante la rinomina

#uc("uc_titolo_della_dashboard_mancante_non_valido_o_gia_in_uso", [Titolo della dashboard mancante, non valido o già in uso])

- *Attore principale*: Creatore
- *Pre-condizioni*:
  - L'utente è autenticato presso il sistema e sta effettuando la modifica del titolo di una dashboard (@uc_rinomina_dashboard).
- *Post-condizioni*:
  - Il titolo della dashboard non viene aggiornato; il sistema evidenzia l'errore nell'interfaccia mantenendo il titolo precedente.
- *Scenario principale*:
  1. Il sistema rileva che il nuovo titolo inserito è vuoto o viola il vincolo di unicità tra le dashboard dell'utente.
  2. Il sistema mostra un messaggio di errore esplicativo in corrispondenza del campo di testo.
  3. Il sistema mantiene aperto il campo di inserimento, consentendo all'utente di inserire un nuovo titolo valido o di annullare l'operazione.

#uc("uc_errore_di_comunicazione_con_le_api_di_backend_durante_la_rinomina", [Errore di comunicazione con le API di backend durante la rinomina])

- *Attore principale*: Creatore
- *Pre-condizioni*:
  - L'utente è autenticato e ha confermato l'inserimento di un nuovo titolo per la dashboard (@uc_rinomina_dashboard).
- *Post-condizioni*:
  - Il titolo della dashboard non viene aggiornato lato server; il sistema notifica l'errore all'utente e ripristina il titolo precedente nell'interfaccia.
- *Scenario principale*:
  1. Il sistema rileva un errore di rete o un fallimento nel salvataggio della risorsa lato server.
  2. Il sistema notifica l'errore all'utente tramite un messaggio d'avviso.
  3. Il sistema annulla l'operazione di rinomina e ripristina il titolo originario della dashboard.

#uc("uc_duplicazione_dashboard_esistente", [Duplicazione dashboard esistente])

#figure(
  uc-diagram("/src/shared/diagrammi/uc79_uc80_duplicazione_dashboard.svg", width: 90%),
  caption: [@uc_duplicazione_dashboard_esistente, @uc_risoluzione_automatica_del_conflitto_di_titolo — Duplicazione dashboard esistente],
) <fig:uc79_uc80_duplicazione_dashboard>

- *Attore principale*: Creatore
- *Pre-condizioni*:
  - L'utente è autenticato presso il sistema e si trova nella vista di gestione / elenco delle dashboard oppure visualizza una propria dashboard salvata.
- *Post-condizioni*:
  - Esiste una nuova dashboard indipendente, associata all'account dell'utente, con la stessa struttura di layout e la stessa configurazione dei widget della dashboard originale.
- *Scenario principale*:
  1. L'utente seleziona il comando per la duplicazione della dashboard desiderata (es. pulsante "Duplica" / "Crea una copia").
  2. Il sistema crea una copia della dashboard, comprensiva di layout, posizioni, dimensioni e impostazioni dei widget.
  3. Il sistema assegna alla copia il titolo "Copia di [Titolo Originale]".
  4. Il sistema salva la nuova dashboard.
  5. Il sistema notifica l'avvenuta duplicazione e rende disponibile la nuova dashboard nell'elenco (oppure vi reindirizza l'utente).
- *Scenari alternativi*:
  - Al passo 3, il titolo generato è già in uso per un'altra dashboard dello stesso utente (@uc_risoluzione_automatica_del_conflitto_di_titolo).
- *Estensioni*:
  - @uc_risoluzione_automatica_del_conflitto_di_titolo — Risoluzione automatica del conflitto di titolo *(Punto di estensione: al passo 3, qualora il titolo generato risulti già in uso per un'altra dashboard dello stesso utente)*

#uc("uc_risoluzione_automatica_del_conflitto_di_titolo", [Risoluzione automatica del conflitto di titolo])

- *Attore principale*: Creatore
- *Pre-condizioni*:
  - L'utente sta duplicando una dashboard (@uc_duplicazione_dashboard_esistente) e il titolo generato dal sistema è già in uso per un'altra sua dashboard.
- *Post-condizioni*:
  - La nuova dashboard ha un titolo diverso da quello di tutte le altre dashboard dell'utente.
- *Scenario principale*:
  1. Il sistema rileva che il titolo generato coincide con quello di un'altra dashboard dell'utente.
  2. Il sistema aggiunge al titolo un numero progressivo tra parentesi (es. "Copia di [Titolo Originale] (1)"), incrementandolo finché il titolo risulta univoco.
  3. Il sistema restituisce il controllo al caso d'uso principale (@uc_duplicazione_dashboard_esistente), che prosegue dal passo 4 con il titolo risolto.

#uc("uc_eliminazione_dashboard", [Eliminazione dashboard])

#figure(
  uc-diagram("/src/shared/diagrammi/uc81_eliminazione_dashboard.svg", width: 90%),
  caption: [@uc_eliminazione_dashboard — Eliminazione dashboard],
) <fig:uc81_eliminazione_dashboard>

- *Attore principale*: Creatore
- *Pre-condizioni*:
  - L'utente è autenticato presso il sistema e si trova nella vista di gestione / elenco delle dashboard oppure visualizza una propria dashboard salvata.
- *Post-condizioni*:
  - La dashboard è eliminata definitivamente dal sistema e non compare più nell'elenco delle dashboard dell'utente.
- *Scenario principale*:
  1. L'utente seleziona il comando di eliminazione della dashboard desiderata (es. pulsante "Elimina" / icona a cestino).
  2. Il sistema mostra una finestra di dialogo di conferma dell'operazione.
  3. L'utente conferma l'eliminazione selezionando il pulsante di conferma (qualora l'utente annulli l'operazione o chiuda la finestra di dialogo, il sistema chiude l'avviso mantenendo invariata la dashboard e terminando il caso d'uso).
  4. Il sistema rimuove definitivamente la dashboard e aggiorna l'elenco mostrando una conferma dell'avvenuta eliminazione.

#uc("uc_aggiunta_widget_alla_dashboard", [Aggiunta widget alla dashboard])

#figure(
  uc-diagram("/src/shared/diagrammi/uc82_uc95_composizione_personalizzazione_widget_drag_drop.svg", width: 90%),
  caption: [@uc_aggiunta_widget_alla_dashboard, @uc_consultazione_libreria_dei_widget, @uc_aggiunta_widget_tramite_drag_drop_sul_canvas, @uc_selezione_tabella_cubo_dati_dal_catalogo_metadati, @uc_configurazione_metriche_e_funzioni_di_aggregazione, @uc_configurazione_dimensioni_di_raggruppamento — Aggiunta widget alla dashboard],
) <fig:uc82_uc95_composizione_personalizzazione_widget_drag_drop>

- *Attore principale*: Creatore
- *Pre-condizioni*:
  - L'utente è autenticato presso il sistema e si trova nella modalità di costruzione o modifica di una propria dashboard (@uc_creazione_di_una_nuova_dashboard_self_service o @uc_passaggio_alla_modalita_costruzione_modifica_edit).
- *Post-condizioni*:
  - Un nuovo widget è posizionato sulla griglia reattiva della dashboard e configurato con sorgente dati, metriche e dimensioni secondo le scelte dell'utente.
- *Scenario principale*:
  1. L'utente consulta la libreria dei widget (@uc_consultazione_libreria_dei_widget).
  2. L'utente trascina il widget selezionato dalla libreria sulla griglia reattiva (@uc_aggiunta_widget_tramite_drag_drop_sul_canvas).
  3. L'utente seleziona la sorgente dati del widget dal catalogo metadati (@uc_selezione_tabella_cubo_dati_dal_catalogo_metadati).
  4. L'utente configura le metriche e le relative funzioni di aggregazione (@uc_configurazione_metriche_e_funzioni_di_aggregazione).
  5. L'utente configura le dimensioni di raggruppamento (@uc_configurazione_dimensioni_di_raggruppamento).
  6. Il sistema renderizza il nuovo widget configurato sulla griglia della dashboard.
- *Scenari di errore*:
  - @uc_rilascio_del_widget_fuori_dalla_griglia — Rilascio del widget fuori dalla griglia
- *Inclusioni*:
  - @uc_consultazione_libreria_dei_widget — Consultazione libreria dei widget
  - @uc_aggiunta_widget_tramite_drag_drop_sul_canvas — Aggiunta widget tramite drag & drop sul canvas
  - @uc_selezione_tabella_cubo_dati_dal_catalogo_metadati — Selezione tabella/cubo dati dal catalogo metadati
  - @uc_configurazione_metriche_e_funzioni_di_aggregazione — Configurazione metriche e funzioni di aggregazione
  - @uc_configurazione_dimensioni_di_raggruppamento — Configurazione dimensioni di raggruppamento

#uc("uc_consultazione_libreria_dei_widget", [Consultazione libreria dei widget], sub: true)

#figure(
  uc-diagram("/src/shared/diagrammi/uc82_1_uc83_consultazione_libreria_widget.svg", width: 90%),
  caption: [@uc_aggiunta_widget_alla_dashboard, @uc_consultazione_libreria_dei_widget, @uc_ricerca_o_filtraggio_widget_nella_libreria — Consultazione e filtraggio della libreria dei widget],
) <fig:uc82_1_uc83_consultazione_libreria_widget>

- *Attore principale*: Creatore
- *Pre-condizioni*:
  - L'utente è autenticato e si trova nell'editor di una propria dashboard durante l'aggiunta di un widget (@uc_aggiunta_widget_alla_dashboard).
- *Post-condizioni*:
  - L'utente visualizza l'elenco dei widget disponibili nella libreria.
- *Scenario principale*:
  1. L'utente apre il pannello laterale della libreria dei widget.
  2. Il sistema mostra i widget disponibili, raggruppati per tipologia (es. scheda KPI, grafico a barre, grafico a linee, tabella).
  3. L'utente scorre il catalogo per esaminare i widget.
- *Scenari alternativi*:
  - L'utente cerca o filtra i widget nella libreria (@uc_ricerca_o_filtraggio_widget_nella_libreria).
- *Estensioni*:
  - @uc_ricerca_o_filtraggio_widget_nella_libreria — Ricerca o filtraggio widget nella libreria *(Punto di estensione: durante il passo 3, qualora l'utente inserisca un testo di ricerca o selezioni un filtro per tipologia nella libreria)*

#uc("uc_aggiunta_widget_tramite_drag_drop_sul_canvas", [Aggiunta widget tramite drag & drop sul canvas], sub: true)

#figure(
  uc-diagram("/src/shared/diagrammi/uc82_2_uc84_uc89_aggiunta_widget_tramite_drag_drop.svg", width: 90%),
  caption: [@uc_aggiunta_widget_alla_dashboard, @uc_aggiunta_widget_tramite_drag_drop_sul_canvas, @uc_rilascio_del_widget_fuori_dalla_griglia, @uc_adattamento_automatico_layout_su_griglia_reattiva — Aggiunta widget tramite drag & drop sul canvas],
) <fig:uc82_2_uc84_uc89_aggiunta_widget_tramite_drag_drop>

- *Attore principale*: Creatore
- *Pre-condizioni*:
  - L'utente è autenticato, si trova nell'editor di una propria dashboard e sta visualizzando la libreria dei widget (@uc_consultazione_libreria_dei_widget).
- *Post-condizioni*:
  - Un nuovo widget, non ancora configurato, è presente sulla griglia nella posizione di rilascio.
- *Scenario principale*:
  1. L'utente seleziona un widget dalla libreria e lo trascina sulla griglia.
  2. Il sistema evidenzia l'area in cui il widget può essere rilasciato.
  3. L'utente rilascia il widget nell'area evidenziata.
  4. Il sistema inserisce il widget nella griglia.
  5. Il sistema adatta il layout agli altri widget presenti (@uc_adattamento_automatico_layout_su_griglia_reattiva).
- *Scenari di errore*:
  - @uc_rilascio_del_widget_fuori_dalla_griglia — Rilascio del widget fuori dalla griglia
- *Inclusioni*:
  - @uc_adattamento_automatico_layout_su_griglia_reattiva — Adattamento automatico layout su griglia reattiva

#uc("uc_selezione_tabella_cubo_dati_dal_catalogo_metadati", [Selezione tabella/cubo dati dal catalogo metadati], sub: true)

#figure(
  uc-diagram("/src/shared/diagrammi/uc82_3_uc90_selezione_tabella_cubo_dati_da_metadati.svg", width: 90%),
  caption: [@uc_aggiunta_widget_alla_dashboard, @uc_selezione_tabella_cubo_dati_dal_catalogo_metadati, @uc_cambio_di_sorgente_dati_con_configurazione_gia_presente — Selezione tabella/cubo dati dal catalogo metadati],
) <fig:uc82_3_uc90_selezione_tabella_cubo_dati_da_metadati>

- *Attore principale*: Creatore
- *Pre-condizioni*:
  - L'utente è autenticato e ha posizionato un widget sulla griglia (@uc_aggiunta_widget_alla_dashboard).
- *Post-condizioni*:
  - Il widget è associato alla sorgente dati scelta e le relative metriche e dimensioni sono disponibili per la configurazione.
- *Scenario principale*:
  1. L'utente apre la sezione di configurazione dei dati del widget.
  2. Il sistema mostra il catalogo delle sorgenti del Data Warehouse#super[G] (es. vendite, ordini, spedizioni, magazzino).
  3. L'utente seleziona la sorgente da associare al widget.
  4. Il sistema associa la sorgente al widget e rende disponibili le sue metriche e dimensioni.
- *Scenari alternativi*:
  - Al passo 3, il widget ha già una sorgente associata e l'utente ne sceglie un'altra (@uc_cambio_di_sorgente_dati_con_configurazione_gia_presente).
- *Estensioni*:
  - @uc_cambio_di_sorgente_dati_con_configurazione_gia_presente — Cambio di sorgente dati con configurazione già presente *(Punto di estensione: al passo 3, qualora il widget disponga già di una sorgente dati associata e l'utente ne selezioni una diversa)*

#uc("uc_configurazione_metriche_e_funzioni_di_aggregazione", [Configurazione metriche e funzioni di aggregazione], sub: true)

- *Attore principale*: Creatore
- *Pre-condizioni*:
  - L'utente è autenticato e ha associato una sorgente dati al widget (@uc_selezione_tabella_cubo_dati_dal_catalogo_metadati).
- *Post-condizioni*:
  - Il widget ha almeno una metrica con la relativa funzione di aggregazione.
- *Scenario principale*:
  1. Il sistema mostra le misure numeriche disponibili nella sorgente (es. fatturato netto, margine, tempi di sosta).
  2. L'utente seleziona una o più misure.
  3. Per ciascuna misura, l'utente sceglie la funzione di aggregazione (es. somma, media, conteggio, minimo, massimo).
  4. Il sistema registra la configurazione e aggiorna l'anteprima del widget.

#uc("uc_configurazione_dimensioni_di_raggruppamento", [Configurazione dimensioni di raggruppamento], sub: true)

- *Attore principale*: Creatore
- *Pre-condizioni*:
  - L'utente è autenticato e ha associato una sorgente dati al widget (@uc_selezione_tabella_cubo_dati_dal_catalogo_metadati).
- *Post-condizioni*:
  - Il widget ha le dimensioni analitiche scelte dall'utente associate ai propri assi o alle proprie categorie.
- *Scenario principale*:
  1. Il sistema mostra le dimensioni analitiche disponibili nella sorgente (es. mese, regione, articolo, agente).
  2. L'utente seleziona una o più dimensioni.
  3. L'utente assegna ciascuna dimensione a un asse o a una categoria del widget, ove previsto dalla tipologia.
  4. Il sistema registra la configurazione e aggiorna l'anteprima del widget.

#uc("uc_ricerca_o_filtraggio_widget_nella_libreria", [Ricerca o filtraggio widget nella libreria])

- *Attore principale*: Creatore
- *Pre-condizioni*:
  - L'utente è autenticato e sta visualizzando la libreria dei widget (@uc_consultazione_libreria_dei_widget).
- *Post-condizioni*:
  - La libreria mostra solo i widget che corrispondono ai criteri indicati dall'utente.
- *Scenario principale*:
  1. L'utente inserisce un testo di ricerca oppure seleziona una tipologia di widget.
  2. Il sistema aggiorna l'elenco mostrando solo i widget corrispondenti.
- *Scenari alternativi*:
  - Nessun widget corrisponde ai criteri: il sistema mostra un messaggio che indica l'assenza di risultati.

#uc("uc_rilascio_del_widget_fuori_dalla_griglia", [Rilascio del widget fuori dalla griglia])

- *Attore principale*: Creatore
- *Pre-condizioni*:
  - L'utente sta trascinando un widget dalla libreria verso la griglia durante l'aggiunta di un widget (@uc_aggiunta_widget_tramite_drag_drop_sul_canvas).
- *Post-condizioni*:
  - Nessun widget viene aggiunto e la dashboard resta invariata.
- *Scenario principale*:
  1. Il sistema rileva che il widget è stato rilasciato fuori dall'area della griglia.
  2. Il sistema annulla l'operazione di inserimento e notifica visivamente l'invalidità dell'area di rilascio.
  3. Il sistema termina l'operazione lasciando la dashboard invariata.

#uc("uc_modifica_widget_esistente", [Modifica widget esistente])

#figure(
  uc-diagram("/src/shared/diagrammi/uc_modifica_widget_esistente.svg", width: 90%),
  caption: [@uc_modifica_widget_esistente, @uc_riposizionamento_widget_sulla_griglia, @uc_ridimensionamento_widget_sulla_griglia, @uc_configurazione_filtri_locali_del_widget, @uc_personalizzazione_titolo_e_descrizione_del_widget, @uc_personalizzazione_stile_e_formattazione_widget, @uc_configurazione_confronto_temporale_su_scheda_kpi, @uc_configurazione_righe_colonne_e_valori_per_tabella_pivot, @uc_configurazione_livello_geografico_per_mappa — Modifica widget esistente],
) <fig:uc_modifica_widget_esistente>

- *Attore principale*: Creatore
- *Pre-condizioni*:
  - L'utente è autenticato presso il sistema, si trova in modalità costruzione o modifica di una propria dashboard (@uc_creazione_di_una_nuova_dashboard_self_service o @uc_passaggio_alla_modalita_costruzione_modifica_edit) e sulla griglia è presente almeno un widget.
- *Post-condizioni*:
  - Il widget selezionato viene aggiornato sul canvas secondo l'intervento di modifica o personalizzazione applicato dall'utente.
- *Scenario principale*:
  1. L'utente seleziona un widget già presente sul canvas della dashboard in modalità costruzione/modifica.
  2. L'utente applica l'intervento di modifica o personalizzazione desiderato (mediante manipolazione diretta sul canvas oppure configurazione nel pannello laterale), specializzato alternativamente come riposizionamento sulla griglia (@uc_riposizionamento_widget_sulla_griglia), ridimensionamento sulla griglia (@uc_ridimensionamento_widget_sulla_griglia), configurazione dei filtri locali (@uc_configurazione_filtri_locali_del_widget), personalizzazione di titolo e descrizione (@uc_personalizzazione_titolo_e_descrizione_del_widget), personalizzazione di stile e formattazione (@uc_personalizzazione_stile_e_formattazione_widget), configurazione del confronto temporale su scheda KPI (@uc_configurazione_confronto_temporale_su_scheda_kpi), configurazione di righe, colonne e valori per tabella pivot (@uc_configurazione_righe_colonne_e_valori_per_tabella_pivot) oppure configurazione del livello geografico per mappa (@uc_configurazione_livello_geografico_per_mappa).
  3. Il sistema applica la modifica al widget selezionato e aggiorna la visualizzazione sul canvas.
- *Generalizzazioni*:
  - @uc_riposizionamento_widget_sulla_griglia — Riposizionamento widget sulla griglia
  - @uc_ridimensionamento_widget_sulla_griglia — Ridimensionamento widget sulla griglia
  - @uc_configurazione_filtri_locali_del_widget — Configurazione filtri locali del widget
  - @uc_personalizzazione_titolo_e_descrizione_del_widget — Personalizzazione titolo e descrizione del widget
  - @uc_personalizzazione_stile_e_formattazione_widget — Personalizzazione stile e formattazione widget
  - @uc_configurazione_confronto_temporale_su_scheda_kpi — Configurazione confronto temporale su scheda KPI
  - @uc_configurazione_righe_colonne_e_valori_per_tabella_pivot — Configurazione righe, colonne e valori per tabella pivot
  - @uc_configurazione_livello_geografico_per_mappa — Configurazione livello geografico per mappa

#uc("uc_riposizionamento_widget_sulla_griglia", [Riposizionamento widget sulla griglia])

#figure(
  uc-diagram("/src/shared/diagrammi/uc85_uc86_uc89_riposizionamento_widget_sulla_griglia_reattiva.svg", width: 90%),
  caption: [@uc_modifica_widget_esistente, @uc_riposizionamento_widget_sulla_griglia, @uc_rilascio_del_widget_in_una_posizione_non_valida, @uc_adattamento_automatico_layout_su_griglia_reattiva — Riposizionamento widget sulla griglia],
) <fig:uc85_uc86_uc89_riposizionamento_widget_sulla_griglia_reattiva>

- *Attore principale*: Creatore
- *Pre-condizioni*:
  - L'utente è autenticato, si trova nell'editor della dashboard (@uc_creazione_di_una_nuova_dashboard_self_service o @uc_passaggio_alla_modalita_costruzione_modifica_edit), nella griglia è presente almeno un widget e l'utente ha avviato la modifica di un widget esistente (@uc_modifica_widget_esistente).
- *Post-condizioni*:
  - Il widget selezionato si trova nella nuova posizione scelta dall'utente.
- *Scenario principale*:
  1. L'utente seleziona un widget presente sulla griglia e lo trascina.
  2. Il sistema mostra un'anteprima della nuova posizione.
  3. L'utente rilascia il widget.
  4. Il sistema aggiorna la posizione del widget.
  5. Il sistema adatta il layout agli altri widget presenti (@uc_adattamento_automatico_layout_su_griglia_reattiva).
- *Scenari di errore*:
  - @uc_rilascio_del_widget_in_una_posizione_non_valida — Rilascio del widget in una posizione non valida
- *Inclusioni*:
  - @uc_adattamento_automatico_layout_su_griglia_reattiva — Adattamento automatico layout su griglia reattiva

#uc("uc_rilascio_del_widget_in_una_posizione_non_valida", [Rilascio del widget in una posizione non valida])

- *Attore principale*: Creatore
- *Pre-condizioni*:
  - L'utente sta trascinando un widget già presente sulla griglia durante il riposizionamento (@uc_riposizionamento_widget_sulla_griglia).
- *Post-condizioni*:
  - Il widget torna nella posizione originale e la dashboard resta invariata.
- *Scenario principale*:
  1. Il sistema rileva che il widget è stato rilasciato in una posizione non valida.
  2. Il sistema annulla il riposizionamento e riporta il widget nella posizione originale.
  3. Il sistema termina l'operazione lasciando il widget nella posizione originale e la dashboard invariata.

#uc("uc_ridimensionamento_widget_sulla_griglia", [Ridimensionamento widget sulla griglia])

#figure(
  uc-diagram("/src/shared/diagrammi/uc87_uc88_uc89_ridimensionamento_widget.svg", width: 90%),
  caption: [@uc_modifica_widget_esistente, @uc_ridimensionamento_widget_sulla_griglia, @uc_dimensioni_del_widget_fuori_dai_limiti_consentiti, @uc_adattamento_automatico_layout_su_griglia_reattiva — Ridimensionamento widget sulla griglia],
) <fig:uc87_uc88_uc89_ridimensionamento_widget>

- *Attore principale*: Creatore
- *Pre-condizioni*:
  - L'utente è autenticato, si trova nell'editor della dashboard (@uc_creazione_di_una_nuova_dashboard_self_service o @uc_passaggio_alla_modalita_costruzione_modifica_edit), nella griglia è presente almeno un widget e l'utente ha avviato la modifica di un widget esistente (@uc_modifica_widget_esistente).
- *Post-condizioni*:
  - Il widget selezionato ha la larghezza e l'altezza scelte dall'utente.
- *Scenario principale*:
  1. L'utente seleziona un widget e trascina uno dei suoi bordi o angoli.
  2. Il sistema mostra un'anteprima delle nuove dimensioni.
  3. L'utente rilascia il controllo di ridimensionamento.
  4. Il sistema aggiorna larghezza e altezza del widget.
  5. Il sistema adatta il layout agli altri widget presenti (@uc_adattamento_automatico_layout_su_griglia_reattiva).
- *Scenari di errore*:
  - @uc_dimensioni_del_widget_fuori_dai_limiti_consentiti — Dimensioni del widget fuori dai limiti consentiti
- *Inclusioni*:
  - @uc_adattamento_automatico_layout_su_griglia_reattiva — Adattamento automatico layout su griglia reattiva

#uc("uc_dimensioni_del_widget_fuori_dai_limiti_consentiti", [Dimensioni del widget fuori dai limiti consentiti])

- *Attore principale*: Creatore
- *Pre-condizioni*:
  - L'utente sta ridimensionando un widget presente sulla griglia (@uc_ridimensionamento_widget_sulla_griglia) e le dimensioni richieste superano il limite minimo o massimo consentito.
- *Post-condizioni*:
  - Il widget assume la dimensione del limite consentito più vicino a quella richiesta.
- *Scenario principale*:
  1. Il sistema rileva che le dimensioni richieste superano il limite minimo o massimo consentito.
  2. Il sistema applica al widget il limite più vicino alle dimensioni richieste.
  3. Il sistema restituisce il controllo al caso d'uso principale (@uc_ridimensionamento_widget_sulla_griglia), che prosegue dal passo 4 con le dimensioni risolte.

#uc("uc_adattamento_automatico_layout_su_griglia_reattiva", [Adattamento automatico layout su griglia reattiva])

- *Attore principale*: Creatore
- *Pre-condizioni*:
  - La dashboard contiene almeno un widget sulla griglia e si è verificato un evento che modifica il layout (aggiunta, spostamento, ridimensionamento, duplicazione o rimozione di un widget, oppure apertura/chiusura del pannello laterale AI o cambio di risoluzione dello schermo).
- *Post-condizioni*:
  - I widget sono disposti sulla griglia senza sovrapposizioni e nel rispetto dei vincoli del layout reattivo.
- *Scenario principale*:
  1. Il sistema rileva l'evento che modifica il layout.
  2. Il sistema ricalcola la posizione dei widget interessati.
  3. Il sistema aggiorna la visualizzazione della griglia.

#uc("uc_cambio_di_sorgente_dati_con_configurazione_gia_presente", [Cambio di sorgente dati con configurazione già presente])

- *Attore principale*: Creatore
- *Pre-condizioni*:
  - L'utente sta selezionando la sorgente dati di un widget (@uc_selezione_tabella_cubo_dati_dal_catalogo_metadati) e il widget ha già una sorgente associata.
- *Post-condizioni*:
  - Il widget è associato alla nuova sorgente e non contiene più metriche, dimensioni e filtri incompatibili con essa.
- *Scenario principale*:
  1. Il sistema rileva che il widget ha già una sorgente dati associata e che l'utente ne ha scelto un'altra.
  2. Il sistema rimuove dal widget le metriche, le dimensioni e i filtri non compatibili con la nuova sorgente.
  3. Il sistema restituisce il controllo al caso d'uso principale (@uc_selezione_tabella_cubo_dati_dal_catalogo_metadati), che prosegue dal passo 4 con la nuova sorgente.

#uc("uc_configurazione_filtri_locali_del_widget", [Configurazione filtri locali del widget])

- *Attore principale*: Creatore
- *Pre-condizioni*:
  - L'utente è autenticato, sta modificando un widget esistente sulla griglia (@uc_modifica_widget_esistente) e il widget dispone di una sorgente dati associata (@uc_selezione_tabella_cubo_dati_dal_catalogo_metadati).
- *Post-condizioni*:
  - Il widget applica le condizioni di filtro impostate dall'utente; gli altri widget della dashboard non sono influenzati.
- *Scenario principale*:
  1. L'utente apre la sezione dei filtri del widget.
  2. L'utente seleziona il campo su cui filtrare.
  3. L'utente sceglie l'operatore di confronto e il valore.
  4. L'utente conferma il filtro.
  5. Il sistema applica il filtro al widget e aggiorna l'anteprima.
- *Scenari di errore*:
  - @uc_valore_del_filtro_non_valido_per_il_campo_scelto — Valore del filtro non valido per il campo scelto

#uc("uc_valore_del_filtro_non_valido_per_il_campo_scelto", [Valore del filtro non valido per il campo scelto])

- *Attore principale*: Creatore
- *Pre-condizioni*:
  - L'utente sta configurando un filtro locale del widget (@uc_configurazione_filtri_locali_del_widget) e ha confermato un valore non valido per il campo scelto.
- *Post-condizioni*:
  - Il filtro non viene applicato; il widget resta invariato.
- *Scenario principale*:
  1. Il sistema rileva che il valore inserito non è valido per il campo scelto.
  2. Il sistema segnala l'errore con un messaggio esplicativo in corrispondenza del valore inserito.
  3. Il sistema mantiene aperta la sezione dei filtri, permettendo all'utente di correggere il valore o di annullare l'operazione.

#uc("uc_personalizzazione_titolo_e_descrizione_del_widget", [Personalizzazione titolo e descrizione del widget])

- *Attore principale*: Creatore
- *Pre-condizioni*:
  - L'utente è autenticato e ha selezionato un widget esistente presente sulla griglia per modificarlo (@uc_modifica_widget_esistente).
- *Post-condizioni*:
  - Il widget mostra il titolo e l'eventuale sottotitolo indicati dall'utente.
- *Scenario principale*:
  1. L'utente apre la sezione di personalizzazione dell'intestazione del widget.
  2. L'utente inserisce o modifica il titolo.
  3. L'utente inserisce o modifica, facoltativamente, il sottotitolo esplicativo.
  4. Il sistema aggiorna l'intestazione del widget.

#uc("uc_personalizzazione_stile_e_formattazione_widget", [Personalizzazione stile e formattazione widget])

- *Attore principale*: Creatore
- *Pre-condizioni*:
  - L'utente è autenticato e ha selezionato un widget esistente presente sulla griglia per modificarlo (@uc_modifica_widget_esistente).
- *Post-condizioni*:
  - Il widget è visualizzato con lo stile e la formattazione scelti dall'utente.
- *Scenario principale*:
  1. L'utente apre la sezione di stile del widget.
  2. L'utente imposta i colori del widget.
  3. L'utente sceglie l'unità di misura (es. valuta, percentuale, ore/giorni) e il numero di decimali.
  4. L'utente definisce le eventuali soglie visive (es. colore diverso oltre un valore limite).
  5. Il sistema aggiorna l'aspetto del widget.

#uc("uc_configurazione_confronto_temporale_su_scheda_kpi", [Configurazione confronto temporale su scheda KPI])

- *Attore principale*: Creatore
- *Pre-condizioni*:
  - L'utente è autenticato, sta modificando una scheda KPI esistente sulla griglia (@uc_modifica_widget_esistente) e ha configurato almeno una metrica (@uc_configurazione_metriche_e_funzioni_di_aggregazione).
- *Post-condizioni*:
  - La scheda KPI mostra la variazione della metrica rispetto al periodo di confronto scelto.
- *Scenario principale*:
  1. L'utente abilita il confronto temporale sulla scheda KPI.
  2. L'utente sceglie il periodo di confronto (es. periodo precedente).
  3. Il sistema calcola la variazione rispetto al periodo di confronto.
  4. Il sistema mostra la variazione sulla scheda KPI.
- *Scenari di errore*:
  - @uc_sorgente_dati_priva_di_dimensione_temporale — Sorgente dati priva di dimensione temporale

#uc("uc_sorgente_dati_priva_di_dimensione_temporale", [Sorgente dati priva di dimensione temporale])

- *Attore principale*: Creatore
- *Pre-condizioni*:
  - L'utente sta configurando il confronto temporale di una scheda KPI (@uc_configurazione_confronto_temporale_su_scheda_kpi) e la sorgente dati associata al widget non dispone di una dimensione temporale.
- *Post-condizioni*:
  - Il confronto temporale non viene abilitato e la scheda KPI resta invariata.
- *Scenario principale*:
  1. Il sistema rileva che la sorgente dati del widget non dispone di una dimensione temporale.
  2. Il sistema segnala all'utente che il confronto temporale non è disponibile per la sorgente selezionata.
  3. Il sistema interrompe il caso d'uso di configurazione (@uc_configurazione_confronto_temporale_su_scheda_kpi) lasciando la scheda KPI invariata.

#uc("uc_configurazione_righe_colonne_e_valori_per_tabella_pivot", [Configurazione righe, colonne e valori per tabella pivot])

#figure(
  uc-diagram("/src/shared/diagrammi/uc97_uc98_configurazione_tabella_pivot.svg", width: 90%),
  caption: [@uc_configurazione_righe_colonne_e_valori_per_tabella_pivot, @uc_associazione_dimensioni_alle_righe, @uc_associazione_dimensioni_alle_colonne, @uc_configurazione_metriche_e_aggregazioni_nelle_celle, @uc_configurazione_tabella_pivot_incompleta — Configurazione righe, colonne e valori per tabella pivot],
) <fig:uc97_uc98_configurazione_tabella_pivot>

- *Attore principale*: Creatore
- *Pre-condizioni*:
  - L'Utente è autenticato nel sistema, sta modificando un widget di tipo *Tabella pivot* esistente sulla griglia (@uc_modifica_widget_esistente) e ha associato una sorgente dati (@uc_selezione_tabella_cubo_dati_dal_catalogo_metadati).
- *Post-condizioni*:
  - La tabella pivot mostra la matrice multidimensionale con le dimensioni assegnate agli assi di riga/colonna e le misure aggregate nelle celle.
- *Scenario principale*:
  1. L'Utente apre la sezione di configurazione strutturale del widget *Tabella pivot*.
  2. L'Utente associa una o più dimensioni analitiche all'asse delle *Righe* (@uc_associazione_dimensioni_alle_righe).
  3. L'Utente associa una o più dimensioni analitiche all'asse delle *Colonne* (@uc_associazione_dimensioni_alle_colonne).
  4. L'Utente seleziona una o più metriche con relative funzioni di aggregazione per popolare i *Valori* delle celle (@uc_configurazione_metriche_e_aggregazioni_nelle_celle).
  5. Il sistema calcola le aggregazioni incrociate e i totali parziali/generali, aggiornando l'anteprima della tabella pivot.
- *Scenari di errore*:
  - @uc_configurazione_tabella_pivot_incompleta — Configurazione tabella pivot incompleta
- *Inclusioni*:
  - @uc_associazione_dimensioni_alle_righe — Associazione dimensioni alle righe
  - @uc_associazione_dimensioni_alle_colonne — Associazione dimensioni alle colonne
  - @uc_configurazione_metriche_e_aggregazioni_nelle_celle — Configurazione metriche e aggregazioni nelle celle

#uc("uc_associazione_dimensioni_alle_righe", [Associazione dimensioni alle righe], sub: true)

- *Attore principale*: Creatore
- *Pre-condizioni*:
  - L'Utente sta configurando una *Tabella pivot* (@uc_configurazione_righe_colonne_e_valori_per_tabella_pivot).
- *Post-condizioni*:
  - Le dimensioni selezionate sono assegnate all'asse delle righe della tabella pivot.
- *Scenario principale*:
  1. L'Utente seleziona una o più dimensioni analitiche dalla sorgente dati (es. area geografica, linea di prodotto) e le assegna all'area *Righe*.

#uc("uc_associazione_dimensioni_alle_colonne", [Associazione dimensioni alle colonne], sub: true)

- *Attore principale*: Creatore
- *Pre-condizioni*:
  - L'Utente sta configurando una *Tabella pivot* (@uc_configurazione_righe_colonne_e_valori_per_tabella_pivot).
- *Post-condizioni*:
  - Le dimensioni selezionate sono assegnate all'asse delle colonne della tabella pivot.
- *Scenario principale*:
  1. L'Utente seleziona una o più dimensioni analitiche dalla sorgente dati (es. anno, trimestre) e le assegna all'area *Colonne*.

#uc("uc_configurazione_metriche_e_aggregazioni_nelle_celle", [Configurazione metriche e aggregazioni nelle celle], sub: true)

- *Attore principale*: Creatore
- *Pre-condizioni*:
  - L'Utente sta configurando una *Tabella pivot* (@uc_configurazione_righe_colonne_e_valori_per_tabella_pivot).
- *Post-condizioni*:
  - Almeno una metrica con la relativa funzione di aggregazione è associata ai valori delle celle della tabella pivot.
- *Scenario principale*:
  1. L'Utente seleziona una o più misure numeriche e ne imposta la funzione di aggregazione (es. somma, media, conteggio) nell'area *Valori*.

#uc("uc_configurazione_tabella_pivot_incompleta", [Configurazione tabella pivot incompleta])

- *Attore principale*: Creatore
- *Pre-condizioni*:
  - L'Utente sta configurando una *Tabella pivot* (@uc_configurazione_righe_colonne_e_valori_per_tabella_pivot) senza aver specificato almeno una metrica o una dimensione di raggruppamento.
- *Post-condizioni*:
  - Il sistema non esegue l'interrogazione analitica e segnala i campi obbligatori mancanti.
- *Scenario principale*:
  1. Il sistema rileva che mancano le metriche o le dimensioni necessarie per costruire la matrice pivot.
  2. Il sistema mostra un messaggio indicativo nell'anteprima del widget invitando a completare la configurazione.

#uc("uc_configurazione_livello_geografico_per_mappa", [Configurazione livello geografico per mappa])

#figure(
  uc-diagram("/src/shared/diagrammi/uc99_uc100_configurazione_livello_geografico_mappa.svg", width: 90%),
  caption: [@uc_configurazione_livello_geografico_per_mappa, @uc_sorgente_dati_priva_di_attributi_geografici_compatibili — Configurazione livello geografico per mappa],
) <fig:uc99_uc100_configurazione_livello_geografico_mappa>

- *Attore principale*: Creatore
- *Pre-condizioni*:
  - L'Utente è autenticato nel sistema, sta modificando un widget di tipo *Mappa geografica* esistente sulla griglia (@uc_modifica_widget_esistente) e ha associato una sorgente dati (@uc_selezione_tabella_cubo_dati_dal_catalogo_metadati).
- *Post-condizioni*:
  - Il widget *Mappa geografica* visualizza i dati aggregati secondo la granularità territoriale selezionata (nazione, regione o provincia).
- *Scenario principale*:
  1. L'Utente apre il pannello di configurazione del widget *Mappa geografica*.
  2. L'Utente seleziona l'attributo geografico della sorgente dati da mappare.
  3. L'Utente imposta il livello di granularità territoriale desiderato (*Nazione*, *Regione* o *Provincia*).
  4. Il sistema aggrega la metrica configurata al livello geografico scelto e aggiorna la resa visiva della mappa.
- *Scenari di errore*:
  - @uc_sorgente_dati_priva_di_attributi_geografici_compatibili — Sorgente dati priva di attributi geografici compatibili

#uc("uc_sorgente_dati_priva_di_attributi_geografici_compatibili", [Sorgente dati priva di attributi geografici compatibili])

- *Attore principale*: Creatore
- *Pre-condizioni*:
  - L'Utente sta configurando un widget *Mappa geografica* (@uc_configurazione_livello_geografico_per_mappa) su una sorgente dati priva di dimensioni territoriali riconosciute.
- *Post-condizioni*:
  - La mappa non viene popolata e il sistema notifica l'incompatibilità della sorgente dati.
- *Scenario principale*:
  1. Il sistema rileva che la sorgente dati non dispone di campi geografici mappabili.
  2. Il sistema mostra un messaggio di avviso all'interno del pannello di configurazione del widget.

#uc("uc_duplicazione_widget_sul_canvas", [Duplicazione widget sul canvas])

#figure(
  uc-diagram("/src/shared/diagrammi/uc101_uc103_gestione_canvas.svg", width: 90%),
  caption: [@uc_duplicazione_widget_sul_canvas, @uc_rimozione_widget_dal_canvas, @uc_anteprima_dashboard_in_costruzione, @uc_adattamento_automatico_layout_su_griglia_reattiva — Gestione widget e anteprima dashboard sul canvas],
) <fig:uc101_uc103_gestione_canvas>

- *Attore principale*: Creatore
- *Pre-condizioni*:
  - L'Utente è autenticato nel sistema, si trova in modalità costruzione/modifica (@uc_passaggio_alla_modalita_costruzione_modifica_edit) e sulla griglia è presente almeno un widget configurato.
- *Post-condizioni*:
  - Un nuovo widget identico per tipologia, sorgente dati, metriche, dimensioni, filtri locali e stile viene aggiunto sulla griglia della stessa dashboard.
- *Scenario principale*:
  1. L'Utente apre il menu contestuale di un widget presente sulla griglia.
  2. L'Utente seleziona il comando di duplicazione (*Duplica widget*).
  3. Il sistema clona la configurazione completa del widget e inserisce la copia sulla griglia in una posizione libera adiacente.
  4. Il sistema adatta il layout della griglia reattiva (@uc_adattamento_automatico_layout_su_griglia_reattiva).
- *Inclusioni*:
  - @uc_adattamento_automatico_layout_su_griglia_reattiva — Adattamento automatico layout su griglia reattiva

#uc("uc_rimozione_widget_dal_canvas", [Rimozione widget dal canvas])

- *Attore principale*: Creatore
- *Pre-condizioni*:
  - L'Utente è autenticato nel sistema, si trova in modalità costruzione/modifica (@uc_passaggio_alla_modalita_costruzione_modifica_edit) e sulla griglia è presente almeno un widget.
- *Post-condizioni*:
  - Il widget selezionato viene rimosso dalla griglia della dashboard e la sua configurazione non è più presente nella sessione di modifica corrente.
- *Scenario principale*:
  1. L'Utente seleziona il comando di rimozione (es. icona cestino o *Rimuovi widget*) sull'intestazione del widget da eliminare.
  2. Il sistema rimuove il widget dal canvas della dashboard.
  3. Il sistema ricalcola la disposizione dei widget rimanenti sulla griglia reattiva (@uc_adattamento_automatico_layout_su_griglia_reattiva).
- *Inclusioni*:
  - @uc_adattamento_automatico_layout_su_griglia_reattiva — Adattamento automatico layout su griglia reattiva

#uc("uc_anteprima_dashboard_in_costruzione", [Anteprima dashboard in costruzione])

- *Attore principale*: Creatore
- *Pre-condizioni*:
  - L'Utente è autenticato nel sistema e si trova in modalità costruzione/modifica (@uc_passaggio_alla_modalita_costruzione_modifica_edit) di una dashboard.
- *Post-condizioni*:
  - L'interfaccia mostra temporaneamente la resa grafica e interattiva della dashboard come apparirebbe in modalità consultazione, senza alterare né persistere definitivamente le modifiche non ancora salvate.
- *Scenario principale*:
  1. L'Utente seleziona il comando *Anteprima* nella barra degli strumenti dell'editor.
  2. Il sistema nasconde temporaneamente la libreria dei widget e le maniglie di modifica, rendendo attivi i filtri trasversali e le interazioni di consultazione.
  3. L'Utente verifica l'impaginazione e il comportamento interattivo dei widget.
  4. L'Utente chiude la modalità anteprima per tornare all'ambiente di modifica.

#uc("uc_salvataggio_configurazione_dashboard_lato_server", [Salvataggio configurazione dashboard lato server])

#figure(
  uc-diagram("/src/shared/diagrammi/uc104_uc105_salvataggio_configurazione_dashboard.svg", width: 90%),
  caption: [@uc_salvataggio_configurazione_dashboard_lato_server, @uc_errore_durante_il_salvataggio_della_dashboard — Salvataggio configurazione dashboard lato server],
) <fig:uc104_uc105_salvataggio_configurazione_dashboard>

- *Attore principale*: Creatore
- *Pre-condizioni*:
  - L'Utente è autenticato nel sistema, si trova in modalità costruzione/modifica (@uc_passaggio_alla_modalita_costruzione_modifica_edit) e ha apportato una o più modifiche alla dashboard.
- *Post-condizioni*:
  - La configurazione completa della dashboard (titolo, layout, posizioni, dimensioni, impostazioni dei widget e filtri predefiniti) viene persistita lato server e risulta disponibile alle successive aperture.
- *Scenario principale*:
  1. L'Utente seleziona il comando *Salva* nella barra degli strumenti dell'editor.
  2. Il sistema serializza lo stato corrente della dashboard e lo invia alle API di backend.
  3. Il backend valida e salva la configurazione nel database applicativo, aggiornando la data di ultima modifica.
  4. Il sistema mostra una notifica di avvenuto salvataggio e azzera l'indicatore di modifiche non salvate.
- *Scenari di errore*:
  - @uc_errore_durante_il_salvataggio_della_dashboard — Errore durante il salvataggio della dashboard

#uc("uc_errore_durante_il_salvataggio_della_dashboard", [Errore durante il salvataggio della dashboard])

- *Attore principale*: Creatore
- *Pre-condizioni*:
  - L'Utente ha avviato il salvataggio della dashboard (@uc_salvataggio_configurazione_dashboard_lato_server), ma si verifica un errore di comunicazione o di validazione lato server.
- *Post-condizioni*:
  - Le modifiche non vengono perse sul client e l'indicatore di modifiche non salvate rimane attivo.
- *Scenario principale*:
  1. Il sistema rileva il fallimento della richiesta di salvataggio verso le API backend.
  2. Il sistema mostra una notifica di errore all'Utente mantenendo intatto lo stato corrente nell'editor.

#uc("uc_annullamento_modifiche_non_salvate", [Annullamento modifiche non salvate])

#figure(
  uc-diagram("/src/shared/diagrammi/uc106_annullamento_modifiche_non_salvate.svg", width: 90%),
  caption: [@uc_annullamento_modifiche_non_salvate — Annullamento modifiche non salvate],
) <fig:uc106_annullamento_modifiche_non_salvate>

- *Attore principale*: Creatore
- *Pre-condizioni*:
  - L'Utente è autenticato nel sistema, si trova in modalità costruzione/modifica (@uc_passaggio_alla_modalita_costruzione_modifica_edit) e ha effettuato modifiche non ancora salvate rispetto all'ultima versione persistita.
- *Post-condizioni*:
  - Tutte le modifiche apportate nella sessione di editing corrente vengono scartate e la dashboard viene ripristinata all'ultima versione salvata sul server.
- *Scenario principale*:
  1. L'Utente seleziona il comando *Annulla modifiche* (o *Ripristina ultima versione*) nella barra degli strumenti dell'editor.
  2. Il sistema mostra una finestra di dialogo di conferma avvisando che tutte le modifiche non salvate andranno perse.
  3. L'Utente conferma l'operazione selezionando *Scarta modifiche* (qualora l'Utente annulli l'operazione nella finestra di dialogo, il sistema chiude l'avviso mantenendo intatte le modifiche correnti nell'editor e terminando il caso d'uso).
  4. Il sistema ricarica l'ultima configurazione salvata lato server e aggiorna il canvas.

#uc("uc_avviso_di_uscita_con_modifiche_non_salvate", [Avviso di uscita con modifiche non salvate])

#figure(
  uc-diagram("/src/shared/diagrammi/uc107_avviso_uscita_modifiche_non_salvate.svg", width: 90%),
  caption: [@uc_avviso_di_uscita_con_modifiche_non_salvate — Avviso di uscita con modifiche non salvate],
) <fig:uc107_avviso_uscita_modifiche_non_salvate>

- *Attore principale*: Creatore
- *Pre-condizioni*:
  - L'Utente è autenticato nel sistema, si trova in modalità costruzione/modifica (@uc_passaggio_alla_modalita_costruzione_modifica_edit) e sono presenti modifiche non ancora salvate (@uc_salvataggio_configurazione_dashboard_lato_server).
- *Post-condizioni*:
  - Le modifiche non salvate vengono scartate e il sistema completa la navigazione richiesta dall'Utente abbandonando l'editor.
- *Scenario principale*:
  1. L'Utente tenta di uscire dall'editor (es. tornando all'elenco dashboard, chiudendo la scheda del browser o passando alla consultazione senza salvare).
  2. Il sistema rileva la presenza di modifiche non salvate, blocca temporaneamente la navigazione e mostra una finestra di dialogo di conferma avvisando che le modifiche non salvate andranno perse.
  3. L'Utente conferma l'uscita senza salvare (qualora l'Utente annulli l'operazione selezionando *Annulla* o *Resta nell'editor*, il sistema chiude la finestra di dialogo mantenendo attiva la sessione di modifica con tutte le modifiche correnti intatte e terminando il caso d'uso).
  4. Il sistema scarta lo stato temporaneo dell'editor e completa la navigazione verso la destinazione selezionata.

#uc("uc_annullamento_ultima_azione_di_modifica_undo", [Annullamento ultima azione di modifica (Undo)])

#figure(
  uc-diagram("/src/shared/diagrammi/uc_undo_redo_dashboard.svg", width: 90%),
  caption: [@uc_annullamento_ultima_azione_di_modifica_undo, @uc_ripristino_azione_di_modifica_annullata_redo, @uc_adattamento_automatico_layout_su_griglia_reattiva — Annullamento e ripristino delle azioni di modifica nell'editor (Undo/Redo)],
) <fig:uc_undo_redo_dashboard>

- *Attore principale*: Creatore
- *Pre-condizioni*:
  - L'Utente è autenticato nel sistema, si trova in modalità costruzione/modifica (@uc_passaggio_alla_modalita_costruzione_modifica_edit) e ha eseguito almeno un'azione di modifica nella sessione corrente presente nello storico delle operazioni annullabili.
- *Post-condizioni*:
  - Lo stato del canvas e della configurazione dei widget viene riportato al passo immediatamente precedente l'ultima modifica eseguita, l'operazione annullata viene registrata nello storico di ripristino (*Redo*) e il layout della griglia viene aggiornato (@uc_adattamento_automatico_layout_su_griglia_reattiva).
- *Scenario principale*:
  1. L'Utente seleziona il comando *Undo* (Annulla ultima azione) nella barra degli strumenti dell'editor.
  2. Il sistema recupera dallo storico locale della sessione lo stato precedente all'ultima modifica effettuata e lo ripristina sul canvas.
  3. Il sistema aggiorna lo stato di abilitazione dei comandi *Undo* e *Redo* e adatta automaticamente la disposizione dei widget sulla griglia reattiva (@uc_adattamento_automatico_layout_su_griglia_reattiva).
- *Inclusioni*:
  - @uc_adattamento_automatico_layout_su_griglia_reattiva — Adattamento automatico layout su griglia reattiva

#uc("uc_ripristino_azione_di_modifica_annullata_redo", [Ripristino azione di modifica annullata (Redo)])

- *Attore principale*: Creatore
- *Pre-condizioni*:
  - L'Utente è autenticato nel sistema, si trova in modalità costruzione/modifica (@uc_passaggio_alla_modalita_costruzione_modifica_edit) e ha precedentemente annullato almeno un'azione tramite *Undo* (@uc_annullamento_ultima_azione_di_modifica_undo) senza aver eseguito nuove modifiche successive che abbiano invalidato lo storico di ripristino.
- *Post-condizioni*:
  - L'ultima azione annullata viene riapplicata al canvas e alla configurazione dei widget, aggiornando lo storico delle operazioni e la disposizione della griglia reattiva (@uc_adattamento_automatico_layout_su_griglia_reattiva).
- *Scenario principale*:
  1. L'Utente seleziona il comando *Redo* (Ripristina azione) nella barra degli strumenti dell'editor.
  2. Il sistema recupera l'ultima modifica annullata dallo storico di ripristino e la riapplica al canvas della dashboard.
  3. Il sistema aggiorna la disponibilità dei comandi *Undo* e *Redo* e adatta automaticamente il layout sulla griglia reattiva (@uc_adattamento_automatico_layout_su_griglia_reattiva).
- *Inclusioni*:
  - @uc_adattamento_automatico_layout_su_griglia_reattiva — Adattamento automatico layout su griglia reattiva

#uc("uc_condivisione_e_pubblicazione_dashboard_verso_i_visualizzatori", [Condivisione e pubblicazione dashboard verso i Visualizzatori])

#figure(
  uc-diagram("/src/shared/diagrammi/uc_condivisione_pubblicazione_dashboard.svg", width: 90%),
  caption: [@uc_condivisione_e_pubblicazione_dashboard_verso_i_visualizzatori, @uc_selezione_destinatari_e_permessi_di_consultazione_dashboard, @uc_errore_nella_condivisione_o_pubblicazione_della_dashboard — Condivisione e pubblicazione dashboard verso i Visualizzatori],
) <fig:uc_condivisione_pubblicazione_dashboard>

- *Attore principale*: Creatore
- *Pre-condizioni*:
  - L'Utente è autenticato nel sistema con ruolo *Creatore* (o *Amministratore di Sistema*) e dispone di una dashboard salvata lato server (@uc_salvataggio_configurazione_dashboard_lato_server) di cui detiene i diritti di gestione.
- *Post-condizioni*:
  - La dashboard risulta pubblicata e condivisa in sola lettura con i *Visualizzatori* o i profili autorizzati selezionati, diventando accessibile nel loro elenco delle dashboard (@uc_consultazione_lista_delle_dashboard_accessibili).
- *Scenario principale*:
  1. L'Utente seleziona il comando *Condividi / Pubblica* nella barra degli strumenti della dashboard o dal menu opzioni nell'elenco delle dashboard.
  2. Il sistema apre la finestra di configurazione della pubblicazione e della visibilità della dashboard.
  3. L'Utente imposta lo stato di pubblicazione e seleziona i destinatari autorizzati alla consultazione in sola lettura (@uc_selezione_destinatari_e_permessi_di_consultazione_dashboard).
  4. L'Utente conferma l'operazione; il sistema valida i destinatari, aggiorna le politiche di accesso lato server e rende la dashboard consultabile (@uc_visualizzazione_dashboard_in_modalita_consultazione) ai *Visualizzatori* abilitati.
- *Scenari di errore*:
  - @uc_errore_nella_condivisione_o_pubblicazione_della_dashboard — Errore nella condivisione o pubblicazione della dashboard
- *Inclusioni*:
  - @uc_selezione_destinatari_e_permessi_di_consultazione_dashboard — Selezione destinatari e permessi di consultazione dashboard

#uc("uc_selezione_destinatari_e_permessi_di_consultazione_dashboard", [Selezione destinatari e permessi di consultazione dashboard], sub: true)

- *Attore principale*: Creatore
- *Pre-condizioni*:
  - L'Utente ha aperto la finestra di condivisione e pubblicazione di una propria dashboard (@uc_condivisione_e_pubblicazione_dashboard_verso_i_visualizzatori).
- *Post-condizioni*:
  - Il sistema acquisisce l'elenco degli utenti con ruolo *Visualizzatore* o dei gruppi/profili aziendali abilitati alla consultazione in sola lettura (oppure l'eventuale revoca dell'accesso).
- *Scenario principale*:
  1. L'Utente seleziona dall'elenco degli utenti o profili disponibili i *Visualizzatori* autorizzati ad accedere alla dashboard in modalità di sola lettura (oppure rimuove eventuali condivisioni precedentemente attive).
  2. Il sistema registra la selezione dei destinatari nella maschera di condivisione.

#uc("uc_errore_nella_condivisione_o_pubblicazione_della_dashboard", [Errore nella condivisione o pubblicazione della dashboard])

- *Attore principale*: Creatore
- *Pre-condizioni*:
  - L'Utente ha confermato la condivisione o pubblicazione di una dashboard (@uc_condivisione_e_pubblicazione_dashboard_verso_i_visualizzatori), ma non ha selezionato alcun destinatario valido oppure si verifica un errore di comunicazione con le API di backend.
- *Post-condizioni*:
  - Le politiche di visibilità della dashboard non vengono alterate e il sistema mostra un messaggio di errore esplicativo.
- *Scenario principale*:
  1. Il sistema rileva l'assenza di destinatari selezionati per la pubblicazione oppure un fallimento nell'aggiornamento delle autorizzazioni lato server.
  2. Il sistema interrompe l'operazione lasciando invariata la visibilità precedente della dashboard e notifica l'errore all'Utente.

#uc("uc_conversazione_con_l_ai_per_la_generazione_di_widget", [Conversazione con l'AI per la generazione di widget])

#figure(
  uc-diagram("/src/shared/diagrammi/uc112_uc119_generazione_widget_ai.svg", width: 95%),
  caption: [@uc_conversazione_con_l_ai_per_la_generazione_di_widget, @uc_invio_prompt_in_linguaggio_naturale, @uc_visualizzazione_anteprima_widget_generato_dall_ai, @uc_invio_prompt_in_linguaggio_naturale_non_ambiguo, @uc_invio_prompt_in_linguaggio_naturale_ambiguo, @uc_raffinamento_iterativo_del_widget_tramite_chat, @uc_conversazione_con_l_ai_per_la_generazione_di_widget_con_inserimento_confermato_nella_dashboard, @uc_conversazione_con_l_ai_per_la_generazione_di_widget_con_inserimento_non_confermato_nella_dashboard, @uc_richiesta_ai_su_dati_non_disponibili_nel_modello, @uc_errore_di_elaborazione_o_timeout_dell_assistente_ai, @uc_disambiguazione_del_prompt_tramite_chat_con_l_assistente_ai, @uc_adattamento_automatico_layout_su_griglia_reattiva — Conversazione con l'AI per la generazione di widget],
) <fig:uc112_uc119_generazione_widget_ai>

- *Attore principale*: Creatore
- *Pre-condizioni*:
  - L'Utente è autenticato con ruolo *Creatore* (o *Amministratore di Sistema*), si trova in modalità costruzione/modifica (@uc_passaggio_alla_modalita_costruzione_modifica_edit) e ha aperto il pannello conversazionale dell'Assistente AI (@uc_apertura_pannello_conversazionale_dell_assistente_ai).
- *Post-condizioni*:
  - La conversazione con l'Utente riguardo alla richiesta iniziale di generare un widget si conclude con esito certo, determinando alternativamente l'inserimento del widget generato nella griglia reattiva della dashboard (@uc_conversazione_con_l_ai_per_la_generazione_di_widget_con_inserimento_confermato_nella_dashboard) oppure il mancato inserimento del widget nella dashboard (@uc_conversazione_con_l_ai_per_la_generazione_di_widget_con_inserimento_non_confermato_nella_dashboard).
- *Scenario principale*:
  1. L'Utente avvia la conversazione nel pannello dell'Assistente AI inviando un prompt in linguaggio naturale per richiedere la generazione di un widget (@uc_invio_prompt_in_linguaggio_naturale).
  2. Il layer AI interpreta la richiesta rispetto ai metadati dello schema dimensionale del Data Warehouse#super[G], valida la specifica generata ed esegue l'interrogazione analitica in sola lettura.
  3. Il sistema mostra all'Utente l'anteprima del widget generato dall'AI nel pannello conversazionale, chiede conferma dell'anteprima e raccoglie la risposta dell'Utente (@uc_visualizzazione_anteprima_widget_generato_dall_ai).
  4. In base all'esito della conversazione e alla risposta raccolta dall'Utente, il flusso converge alternativamente verso la conclusione con inserimento confermato nella dashboard (@uc_conversazione_con_l_ai_per_la_generazione_di_widget_con_inserimento_confermato_nella_dashboard) oppure verso la conclusione con inserimento non confermato nella dashboard (@uc_conversazione_con_l_ai_per_la_generazione_di_widget_con_inserimento_non_confermato_nella_dashboard).
- *Scenari alternativi*:
  - Dopo aver visualizzato l'anteprima (@uc_visualizzazione_anteprima_widget_generato_dall_ai), l'Utente richiede modifiche iterando il raffinamento del widget tramite chat (@uc_raffinamento_iterativo_del_widget_tramite_chat); al termine dell'elaborazione viene rieseguita la visualizzazione dell'anteprima (@uc_visualizzazione_anteprima_widget_generato_dall_ai), rientrando nel ciclo conversazionale di @uc_conversazione_con_l_ai_per_la_generazione_di_widget fino a convergere su @uc_conversazione_con_l_ai_per_la_generazione_di_widget_con_inserimento_confermato_nella_dashboard o @uc_conversazione_con_l_ai_per_la_generazione_di_widget_con_inserimento_non_confermato_nella_dashboard.
- *Scenari di errore*:
  - @uc_richiesta_ai_su_dati_non_disponibili_nel_modello — Richiesta AI su dati non disponibili nel modello
  - @uc_errore_di_elaborazione_o_timeout_dell_assistente_ai — Errore di elaborazione o timeout dell'Assistente AI
- *Inclusioni*:
  - @uc_invio_prompt_in_linguaggio_naturale — Invio prompt in linguaggio naturale
  - @uc_visualizzazione_anteprima_widget_generato_dall_ai — Visualizzazione anteprima widget generato dall'AI
- *Estensioni*:
  - @uc_raffinamento_iterativo_del_widget_tramite_chat — Raffinamento iterativo del widget tramite chat *(Punto di estensione: al termine di @uc_visualizzazione_anteprima_widget_generato_dall_ai, qualora l'Utente richieda modifiche al widget proposto; al termine dell'elaborazione di @uc_raffinamento_iterativo_del_widget_tramite_chat viene rieseguita la visualizzazione dell'anteprima @uc_visualizzazione_anteprima_widget_generato_dall_ai, facendo rientrare il flusso nel ciclo di @uc_conversazione_con_l_ai_per_la_generazione_di_widget fino a convergere su @uc_conversazione_con_l_ai_per_la_generazione_di_widget_con_inserimento_confermato_nella_dashboard o @uc_conversazione_con_l_ai_per_la_generazione_di_widget_con_inserimento_non_confermato_nella_dashboard)*
- *Generalizzazioni*:
  - @uc_conversazione_con_l_ai_per_la_generazione_di_widget_con_inserimento_confermato_nella_dashboard — Conversazione con l'AI per la generazione di widget con inserimento confermato nella dashboard
  - @uc_conversazione_con_l_ai_per_la_generazione_di_widget_con_inserimento_non_confermato_nella_dashboard — Conversazione con l'AI per la generazione di widget con inserimento non confermato nella dashboard

#uc("uc_invio_prompt_in_linguaggio_naturale", [Invio prompt in linguaggio naturale], sub: true)

- *Attore principale*: Creatore
- *Pre-condizioni*:
  - L'Utente si trova in modalità costruzione/modifica (@uc_passaggio_alla_modalita_costruzione_modifica_edit), ha aperto il pannello conversazionale dell'Assistente AI (@uc_apertura_pannello_conversazionale_dell_assistente_ai) e ha avviato una conversazione per la generazione di un widget (@uc_conversazione_con_l_ai_per_la_generazione_di_widget).
- *Post-condizioni*:
  - Il prompt testuale dell'Utente viene acquisito, registrato nello storico della conversazione e inoltrato al layer AI unitamente al contesto della dashboard attiva, risultando specializzato alternativamente come prompt non ambiguo (@uc_invio_prompt_in_linguaggio_naturale_non_ambiguo) oppure come prompt ambiguo (@uc_invio_prompt_in_linguaggio_naturale_ambiguo).
- *Scenario principale*:
  1. L'Utente digita una richiesta in linguaggio naturale nel campo di testo del pannello AI descrivendo il widget desiderato (oppure seleziona uno dei suggerimenti proposti) e ne conferma l'invio.
  2. Il sistema verifica che il messaggio non sia vuoto, lo aggiunge alla cronologia della chat e lo trasmette al layer AI insieme ai metadati dello schema dimensionale del Data Warehouse#super[G].
  3. Il layer AI valuta la chiarezza semantica e la completezza dei parametri del prompt: se la richiesta è univoca e completa, l'invio si specializza in prompt non ambiguo (@uc_invio_prompt_in_linguaggio_naturale_non_ambiguo); se invece presenta ambiguità o parametri mancanti, l'invio si specializza in prompt ambiguo (@uc_invio_prompt_in_linguaggio_naturale_ambiguo).
- *Scenari di errore*:
  - @uc_richiesta_ai_su_dati_non_disponibili_nel_modello — Richiesta AI su dati non disponibili nel modello
  - @uc_errore_di_elaborazione_o_timeout_dell_assistente_ai — Errore di elaborazione o timeout dell'Assistente AI
- *Generalizzazioni*:
  - @uc_invio_prompt_in_linguaggio_naturale_non_ambiguo — Invio prompt in linguaggio naturale non ambiguo
  - @uc_invio_prompt_in_linguaggio_naturale_ambiguo — Invio prompt in linguaggio naturale ambiguo

#uc("uc_visualizzazione_anteprima_widget_generato_dall_ai", [Visualizzazione anteprima widget generato dall'AI], sub: true)

- *Attore principale*: Creatore
- *Pre-condizioni*:
  - Il layer AI ha completato con successo la generazione e la validazione della configurazione di un widget e il backend ha restituito i relativi dati analitici (@uc_conversazione_con_l_ai_per_la_generazione_di_widget oppure @uc_raffinamento_iterativo_del_widget_tramite_chat).
- *Post-condizioni*:
  - L'Utente visualizza nel pannello conversazionale l'anteprima del widget proposto popolata con i dati reali del Data Warehouse#super[G] e il sistema ha chiesto conferma dell'anteprima raccogliendo la risposta dell'Utente (conferma di inserimento, richiesta di raffinamento o rifiuto) senza eseguire ulteriori operazioni sul canvas della dashboard.
- *Scenario principale*:
  1. Il sistema riceve la configurazione validata del widget e i relativi dati restituiti dall'interrogazione analitica al Data Warehouse#super[G].
  2. Il sistema renderizza nel messaggio di risposta dell'Assistente AI il riquadro di anteprima del widget proposto (comprensivo di grafico o indicatore, titolo suggerito e sintesi dei parametri configurati) e chiede all'Utente la conferma dell'anteprima.
  3. Il sistema rende disponibili i controlli per confermare l'inserimento nella dashboard, richiedere modifiche tramite chat oppure rifiutare la proposta, raccogliendo la risposta dell'Utente senza effettuare ulteriori operazioni.

#uc("uc_invio_prompt_in_linguaggio_naturale_non_ambiguo", [Invio prompt in linguaggio naturale non ambiguo])

- *Attore principale*: Creatore
- *Pre-condizioni*:
  - L'Utente ha inviato un prompt in linguaggio naturale per la generazione di un widget (@uc_invio_prompt_in_linguaggio_naturale).
  - Il testo della richiesta individua in modo univoco e completo gli elementi analitici necessari (tipologia di visualizzazione o intento analitico, misure e dimensioni) rispetto ai metadati del Data Warehouse#super[G].
- *Post-condizioni*:
  - Il prompt non ambiguo viene acquisito direttamente dal layer AI senza necessità di chiarimenti preliminari, consentendo di procedere alla generazione e validazione della proposta di widget (@uc_conversazione_con_l_ai_per_la_generazione_di_widget).
- *Scenario principale*:
  1. Il layer AI analizza il prompt ricevuto (@uc_invio_prompt_in_linguaggio_naturale) e verifica che tutti i parametri necessari per determinare sorgente dati, metriche, aggregazioni e dimensioni siano univocamente identificabili nel catalogo metadati.
  2. Il sistema valida l'assenza di ambiguità semantiche e inoltra direttamente l'intento analitico alla fase di generazione della specifica del widget (@uc_conversazione_con_l_ai_per_la_generazione_di_widget).
- *Scenari di errore*:
  - @uc_richiesta_ai_su_dati_non_disponibili_nel_modello — Richiesta AI su dati non disponibili nel modello
  - @uc_errore_di_elaborazione_o_timeout_dell_assistente_ai — Errore di elaborazione o timeout dell'Assistente AI

#uc("uc_invio_prompt_in_linguaggio_naturale_ambiguo", [Invio prompt in linguaggio naturale ambiguo])

- *Attore principale*: Creatore
- *Pre-condizioni*:
  - L'Utente ha inviato un prompt in linguaggio naturale per la generazione di un widget (@uc_invio_prompt_in_linguaggio_naturale).
  - Il testo della richiesta presenta ambiguità semantiche (es. termini riconducibili a più misure o dimensioni del Data Warehouse#super[G]) oppure omette parametri essenziali per configurare un widget univoco.
- *Post-condizioni*:
  - L'ambiguità del prompt viene risolta tramite disambiguazione conversazionale (@uc_disambiguazione_del_prompt_tramite_chat_con_l_assistente_ai) e il prompt chiarito viene inoltrato al layer AI per generare la specifica del widget (@uc_conversazione_con_l_ai_per_la_generazione_di_widget).
- *Scenario principale*:
  1. Il layer AI analizza il prompt ricevuto (@uc_invio_prompt_in_linguaggio_naturale) rispetto al catalogo metadati e rileva che la richiesta è sottospecificata o ammette più interpretazioni valide.
  2. Il sistema attiva la disambiguazione del prompt tramite chat con l'Assistente AI (@uc_disambiguazione_del_prompt_tramite_chat_con_l_assistente_ai), formulando domande mirate all'Utente e acquisendo i parametri di chiarimento.
  3. Una volta risolte le ambiguità, il sistema combina il prompt originario con le precisazioni raccolte e restituisce il contesto univoco al flusso di generazione del widget (@uc_conversazione_con_l_ai_per_la_generazione_di_widget).
- *Scenari di errore*:
  - @uc_richiesta_ai_su_dati_non_disponibili_nel_modello — Richiesta AI su dati non disponibili nel modello
  - @uc_errore_di_elaborazione_o_timeout_dell_assistente_ai — Errore di elaborazione o timeout dell'Assistente AI
- *Inclusioni*:
  - @uc_disambiguazione_del_prompt_tramite_chat_con_l_assistente_ai — Disambiguazione del prompt tramite chat con l'Assistente AI

#uc("uc_raffinamento_iterativo_del_widget_tramite_chat", [Raffinamento iterativo del widget tramite chat])

- *Attore principale*: Creatore
- *Pre-condizioni*:
  - L'Utente è impegnato in una conversazione con l'AI per la generazione di un widget (@uc_conversazione_con_l_ai_per_la_generazione_di_widget) e ha visualizzato l'anteprima del widget proposto nel pannello conversazionale (@uc_visualizzazione_anteprima_widget_generato_dall_ai), scegliendo di richiederne una modifica anziché confermare o rifiutare l'inserimento.
- *Post-condizioni*:
  - La configurazione del widget proposto viene aggiornata secondo le istruzioni espresse in chat e al termine dell'elaborazione viene rieseguita la visualizzazione dell'anteprima (@uc_visualizzazione_anteprima_widget_generato_dall_ai), facendo rientrare il flusso nel ciclo conversazionale di @uc_conversazione_con_l_ai_per_la_generazione_di_widget fino a convergere su @uc_conversazione_con_l_ai_per_la_generazione_di_widget_con_inserimento_confermato_nella_dashboard o @uc_conversazione_con_l_ai_per_la_generazione_di_widget_con_inserimento_non_confermato_nella_dashboard.
- *Scenario principale*:
  1. Dopo aver esaminato l'anteprima proposta (@uc_visualizzazione_anteprima_widget_generato_dall_ai), l'Utente invia un messaggio di follow-up nel pannello conversazionale specificando le modifiche desiderate al widget (es. cambio tipologia di grafico, modifica del raggruppamento, aggiunta di un filtro o variazione del titolo).
  2. Il layer AI elabora la richiesta integrando la configurazione del widget precedente presente nel contesto della conversazione.
  3. Il backend valida la configurazione aggiornata rispetto al catalogo metadati ed esegue nuovamente l'interrogazione analitica in sola lettura sul Data Warehouse#super[G].
  4. Al termine dell'elaborazione viene rieseguita la visualizzazione dell'anteprima aggiornata del widget (@uc_visualizzazione_anteprima_widget_generato_dall_ai), così il flusso rientra nel ciclo di @uc_conversazione_con_l_ai_per_la_generazione_di_widget fino a convergere sull'inserimento confermato (@uc_conversazione_con_l_ai_per_la_generazione_di_widget_con_inserimento_confermato_nella_dashboard) oppure sull'inserimento non confermato (@uc_conversazione_con_l_ai_per_la_generazione_di_widget_con_inserimento_non_confermato_nella_dashboard).
- *Scenari di errore*:
  - @uc_richiesta_ai_su_dati_non_disponibili_nel_modello — Richiesta AI su dati non disponibili nel modello
  - @uc_errore_di_elaborazione_o_timeout_dell_assistente_ai — Errore di elaborazione o timeout dell'Assistente AI

#uc("uc_conversazione_con_l_ai_per_la_generazione_di_widget_con_inserimento_confermato_nella_dashboard", [Conversazione con l'AI per la generazione di widget con inserimento confermato nella dashboard])

- *Attore principale*: Creatore
- *Pre-condizioni*:
  - L'Utente ha completato la generazione (ed eventuale raffinamento) di un widget tramite conversazione con l'AI (@uc_conversazione_con_l_ai_per_la_generazione_di_widget) e, durante la visualizzazione dell'anteprima (@uc_visualizzazione_anteprima_widget_generato_dall_ai), ha confermato l'inserimento del widget nella dashboard.
- *Post-condizioni*:
  - La conversazione relativa alla richiesta iniziale di generazione del widget si conclude positivamente e il widget proposto viene istanziato sulla griglia reattiva della dashboard corrente come componente nativo modificabile, adattando il layout (@uc_adattamento_automatico_layout_su_griglia_reattiva) e segnalando la presenza di modifiche non salvate.
- *Scenario principale*:
  1. A seguito della conferma dell'anteprima raccolta dall'Utente (@uc_visualizzazione_anteprima_widget_generato_dall_ai), il sistema istanzia il widget sulla griglia reattiva della dashboard applicando la configurazione validata dall'AI.
  2. Il sistema adatta automaticamente la disposizione dei widget sulla griglia reattiva (@uc_adattamento_automatico_layout_su_griglia_reattiva) e attiva l'indicatore di modifiche non ancora salvate.
  3. Il sistema conferma in chat l'avvenuto inserimento del widget sul canvas, concludendo la conversazione.
- *Inclusioni*:
  - @uc_adattamento_automatico_layout_su_griglia_reattiva — Adattamento automatico layout su griglia reattiva

#uc("uc_conversazione_con_l_ai_per_la_generazione_di_widget_con_inserimento_non_confermato_nella_dashboard", [Conversazione con l'AI per la generazione di widget con inserimento non confermato nella dashboard])

- *Attore principale*: Creatore
- *Pre-condizioni*:
  - L'Utente ha avviato una conversazione con l'AI per la generazione di un widget (@uc_conversazione_con_l_ai_per_la_generazione_di_widget) e, a fronte dell'anteprima proposta (@uc_visualizzazione_anteprima_widget_generato_dall_ai), ha rifiutato/scartato la proposta oppure ha scelto di non confermare l'inserimento nella dashboard.
- *Post-condizioni*:
  - La conversazione relativa alla richiesta iniziale di generazione del widget si conclude senza apportare alcuna modifica al canvas della dashboard, lasciando invariati i widget preesistenti.
- *Scenario principale*:
  1. A seguito della risposta negativa o dello scarto espresso dall'Utente sull'anteprima proposta (@uc_visualizzazione_anteprima_widget_generato_dall_ai), il sistema annulla la procedura di inserimento del widget.
  2. Il sistema contrassegna la proposta come non confermata disabilitando i comandi di inserimento associati.
  3. Il canvas della dashboard rimane invariato e la conversazione corrente termina rendendo il pannello AI disponibile per eventuali nuove richieste.

#uc("uc_richiesta_ai_su_dati_non_disponibili_nel_modello", [Richiesta AI su dati non disponibili nel modello])

- *Attore principale*: Creatore
- *Pre-condizioni*:
  - Il *Creatore* ha avviato una conversazione per la generazione di un widget tramite AI (@uc_conversazione_con_l_ai_per_la_generazione_di_widget, incluse le fasi @uc_invio_prompt_in_linguaggio_naturale, @uc_invio_prompt_in_linguaggio_naturale_non_ambiguo, @uc_invio_prompt_in_linguaggio_naturale_ambiguo o @uc_raffinamento_iterativo_del_widget_tramite_chat) richiedendo metriche, attributi o dimensioni non esposti nel modello dimensionale (*Star Schema*#super[G]) corrente.
- *Post-condizioni*:
  - L'Assistente AI interrompe la creazione del widget senza modificare la dashboard e notifica l'Utente circa l'assenza delle metriche o dimensioni richieste nel modello dati, suggerendo le entità compatibili disponibili.
- *Scenario principale*:
  1. Durante la mappatura semantica della richiesta sul modello dimensionale del Data Warehouse#super[G], il layer AI rileva che una o più metriche o dimensioni indicate non sono definite nello schema analitico.
  2. Il sistema annulla la generazione o l'aggiornamento dell'anteprima ed espone in chat un messaggio informativo che chiarisce quali elementi non sono modellati e quali dimensioni/misure alternative sono interrogabili.

#uc("uc_errore_di_elaborazione_o_timeout_dell_assistente_ai", [Errore di elaborazione o timeout dell'Assistente AI])

- *Attore principale*: Creatore
- *Pre-condizioni*:
  - Il *Creatore* ha inviato un prompt o una richiesta di raffinamento nell'ambito della conversazione per la generazione di un widget (@uc_conversazione_con_l_ai_per_la_generazione_di_widget, @uc_invio_prompt_in_linguaggio_naturale o @uc_raffinamento_iterativo_del_widget_tramite_chat), ma il servizio AI restituisce un errore o non risponde entro il tempo limite previsto.
- *Post-condizioni*:
  - Il sistema segnala il mancato completamento dell'elaborazione senza alterare lo stato della dashboard e consente di riprovare.
- *Scenario principale*:
  1. Il backend rileva un errore tecnico del provider LLM#super[G], una risposta non valida rispetto ai controlli di coerenza oppure il superamento del timeout configurato durante l'elaborazione della richiesta.
  2. Il sistema interrompe in sicurezza l'elaborazione corrente e mostra un messaggio di errore informativo nel pannello conversazionale, riabilitando il campo di input per consentire un nuovo tentativo.


#uc("uc_proposta_proattiva_di_widget_pertinenti_designer", [Proposta proattiva di widget pertinenti (Designer)])

#figure(
  uc-diagram("/src/shared/diagrammi/uc121_uc124_assistente_designer.svg", width: 90%),
  caption: [@uc_proposta_proattiva_di_widget_pertinenti_designer, @uc_analisi_contesto_dashboard_da_parte_dell_assistente_designer, @uc_gestione_errore_o_timeout_del_servizio_llm, @uc_proposta_proattiva_di_widget_pertinenti_designer_accettata, @uc_proposta_proattiva_di_widget_pertinenti_designer_rifiutata, @uc_adattamento_automatico_layout_su_griglia_reattiva — Assistente Designer proattivo],
) <fig:uc121_uc124_assistente_designer>

- *Attore principale*: Creatore
- *Pre-condizioni*:
  - Il *Creatore* è in modalità di costruzione o modifica di una dashboard (@uc_creazione_di_una_nuova_dashboard_self_service o @uc_passaggio_alla_modalita_costruzione_modifica_edit) con il pannello dell'Assistente AI attivo (@uc_apertura_pannello_conversazionale_dell_assistente_ai).
  - L'Assistente Designer ha completato l'analisi del contesto della dashboard corrente (@uc_analisi_contesto_dashboard_da_parte_dell_assistente_designer) e il servizio LLM#super[G] è operativo.
- *Post-condizioni*:
  - L'interazione relativa alla proposta proattiva del widget si conclude con esito certo, determinando alternativamente l'accettazione e l'inserimento del widget nella dashboard (@uc_proposta_proattiva_di_widget_pertinenti_designer_accettata) oppure il rifiuto della proposta (@uc_proposta_proattiva_di_widget_pertinenti_designer_rifiutata).
- *Scenario principale*:
  1. A seguito dell'analisi del contesto della dashboard (@uc_analisi_contesto_dashboard_da_parte_dell_assistente_designer), l'Assistente Designer individua una visualizzazione complementare rilevante per completare l'analisi.
  2. Il sistema presenta nel pannello conversazionale una proposta chiara che spiega il valore del widget suggerito rispetto ai contenuti già presenti.
  3. Il *Creatore* valuta la proposta e il flusso converge alternativamente verso l'accettazione del suggerimento (@uc_proposta_proattiva_di_widget_pertinenti_designer_accettata) oppure verso il rifiuto del suggerimento (@uc_proposta_proattiva_di_widget_pertinenti_designer_rifiutata).
- *Scenari di errore*:
  - @uc_gestione_errore_o_timeout_del_servizio_llm — Gestione errore o timeout del servizio LLM
- *Inclusioni*:
  - @uc_analisi_contesto_dashboard_da_parte_dell_assistente_designer — Analisi contesto dashboard da parte dell'Assistente Designer
- *Generalizzazioni*:
  - @uc_proposta_proattiva_di_widget_pertinenti_designer_accettata — Proposta proattiva di widget pertinenti (Designer) accettata
  - @uc_proposta_proattiva_di_widget_pertinenti_designer_rifiutata — Proposta proattiva di widget pertinenti (Designer) rifiutata

#uc("uc_analisi_contesto_dashboard_da_parte_dell_assistente_designer", [Analisi contesto dashboard da parte dell'Assistente Designer], sub: true)

- *Attore principale*: Creatore
- *Pre-condizioni*:
  - Il *Creatore* sta componendo o modificando una dashboard (@uc_creazione_di_una_nuova_dashboard_self_service o @uc_passaggio_alla_modalita_costruzione_modifica_edit) e ha attivato il supporto dell'Assistente AI (@uc_apertura_pannello_conversazionale_dell_assistente_ai).
  - I metadati del catalogo del Data Warehouse#super[G] (tabelle dei fatti e dimensioni come vendite, margini, ordini, spedizioni, magazzino, prodotti, clienti e copertura temporale @uc_visualizzazione_data_ultimo_aggiornamento_e_copertura_dati_data_warehouse) sono accessibili al layer AI#super[G].
- *Post-condizioni*:
  - Il sistema ha determinato il perimetro informativo della dashboard corrente (widget già presenti, metriche e dimensioni già trattate, eventuali lacune o aree complementari) e ha prodotto una base contestuale coerente per formulare proposte (@uc_proposta_proattiva_di_widget_pertinenti_designer).
- *Scenario principale*:
  1. Il sistema legge la configurazione della dashboard corrente, includendo i widget già posizionati sul canvas e i relativi campi/filtri attivi.
  2. L'Assistente Designer incrocia tali informazioni con i metadati delle sorgenti disponibili nel Data Warehouse#super[G] e con la copertura temporale dei dati.
  3. Il sistema individua metriche, dimensioni o viste correlate non ancora rappresentate e prepara il contesto per la proposta proattiva (@uc_proposta_proattiva_di_widget_pertinenti_designer).

#uc("uc_gestione_errore_o_timeout_del_servizio_llm", [Gestione errore o timeout del servizio LLM])

- *Attore principale*: Creatore
- *Pre-condizioni*:
  - È in corso un'elaborazione del layer AI#super[G] legata all'Assistente Designer (@uc_proposta_proattiva_di_widget_pertinenti_designer o @uc_analisi_contesto_dashboard_da_parte_dell_assistente_designer).
  - Il servizio LLM#super[G] non è raggiungibile, va in timeout oppure la risposta generata non supera i controlli di coerenza sintattica o semantica.
- *Post-condizioni*:
  - Il sistema gestisce l'anomalia in modo non bloccante, preservando lo stato della dashboard e della sessione utente.
  - Il *Creatore* riceve una segnalazione chiara dell'errore e può riprovare o procedere manualmente.
- *Scenario principale*:
  1. Il sistema rileva l'indisponibilità del servizio LLM#super[G], il superamento del timeout configurato o l'esito negativo dei controlli di coerenza sulla risposta.
  2. Il sistema interrompe in sicurezza l'elaborazione AI e impedisce l'applicazione di configurazioni non valide o incoerenti.
  3. Il sistema mostra nel pannello dell'Assistente AI un messaggio di errore comprensibile e non bloccante, consentendo al *Creatore* di riprovare o operare manualmente tramite l'aggiunta o la modifica dei widget sull'editor (@uc_aggiunta_widget_alla_dashboard o @uc_modifica_widget_esistente).

#uc("uc_proposta_proattiva_di_widget_pertinenti_designer_accettata", [Proposta proattiva di widget pertinenti (Designer) accettata])

- *Attore principale*: Creatore
- *Pre-condizioni*:
  - L'Assistente Designer ha formulato una proposta proattiva di widget nella chat (@uc_proposta_proattiva_di_widget_pertinenti_designer).
  - Il *Creatore* conferma l'inserimento nella dashboard del widget proposto.
- *Post-condizioni*:
  - Il widget suggerito viene generato e aggiunto direttamente nella dashboard senza richiedere *drag & drop* manuale, adattando il layout della griglia reattiva (@uc_adattamento_automatico_layout_su_griglia_reattiva) e restando in attesa del salvataggio della dashboard (@uc_salvataggio_configurazione_dashboard_lato_server).
- *Scenario principale*:
  1. Il *Creatore* conferma esplicitamente il suggerimento proposto dall'Assistente Designer nella chat.
  2. Il sistema valida la configurazione del widget rispetto ai dati e ai metadati del Data Warehouse#super[G] ed esegue l'interrogazione tramite il backend.
  3. Il sistema inserisce automaticamente il widget nella dashboard, aggiorna la griglia reattiva (@uc_adattamento_automatico_layout_su_griglia_reattiva) e mostra la nuova visualizzazione popolata.
- *Inclusioni*:
  - @uc_adattamento_automatico_layout_su_griglia_reattiva — Adattamento automatico layout su griglia reattiva

#uc("uc_proposta_proattiva_di_widget_pertinenti_designer_rifiutata", [Proposta proattiva di widget pertinenti (Designer) rifiutata])

- *Attore principale*: Creatore
- *Pre-condizioni*:
  - L'Assistente Designer ha mostrato una proposta proattiva di widget nella chat (@uc_proposta_proattiva_di_widget_pertinenti_designer).
  - Il *Creatore* declina la proposta dell'Assistente Designer.
- *Post-condizioni*:
  - Il widget suggerito non viene inserito nella dashboard e la configurazione corrente rimane invariata.
  - Il pannello di chat resta disponibile per proseguire l'interazione o ricevere nuove richieste.
- *Scenario principale*:
  1. Il *Creatore* seleziona l'opzione di rifiuto o ignora la proposta presentata dall'Assistente Designer nella chat.
  2. Il sistema chiude o archivia il suggerimento corrente senza apportare modifiche al canvas o ai widget della dashboard.
  3. Il *Creatore* può continuare la costruzione della dashboard o inviare nuove richieste all'Assistente AI (@uc_conversazione_con_l_ai_per_la_generazione_di_widget).

#pagebreak()

=== Attore principale — Amministratore di Sistema (Tecnico IT) <sec:uc_amministratore_di_sistema>

L'*Amministratore di Sistema* (Tecnico IT) dispone dei permessi amministrativi per la gestione delle utenze e dei ruoli, la configurazione sicura delle chiavi API del layer AI, l'amministrazione delle sorgenti dati e del motore analitico, la supervisione delle pipeline ETL#super[G] e il monitoraggio degli audit log e dello stato della piattaforma. Oltre a tali funzionalità amministrative e tecniche, eredita le capacità di consultazione e fruizione previste per l'*Utente autenticato* e il *Visualizzatore*.

#uc("uc_visualizzazione_dashboard_amministrativa", [Visualizzazione dashboard amministrativa])
#figure(
  uc-diagram("/src/shared/diagrammi/uc125_uc128_dashboard_lista_utenti.svg", width: 90%),
  caption: [@uc_visualizzazione_dashboard_amministrativa, @uc_visualizzazione_lista_utenti, @uc_visualizzazione_singolo_utente_in_lista, @uc_visualizzazione_email_utente, @uc_visualizzazione_ruolo_utente, @uc_visualizzazione_stato_account, @uc_ricerca_e_filtraggio_lista_utenti — Dashboard#super[G] amministrativa e gestione lista utenti],
) <fig:uc125_uc128_dashboard_lista_utenti>

- *Attore principale*: Amministratore di Sistema
- *Pre-condizioni*:
  - L'*Amministratore di Sistema* è autenticato sulla piattaforma (@uc_autenticazione_utente) con ruolo amministrativo.
- *Post-condizioni*:
  - L'*Amministratore di Sistema* visualizza l'area di amministrazione con la panoramica dello stato del sistema e i collegamenti alle sezioni operative (gestione utenti, configurazione Layer AI, sorgenti dati ed ETL).
- *Scenario principale*:
  1. L'*Amministratore di Sistema* accede all'area amministrativa della piattaforma.
  2. Il sistema verifica i privilegi amministrativi e carica la dashboard di amministrazione.
  3. Il sistema presenta gli indicatori sintetici dello stato dei servizi (backend, database, Layer AI, ultime esecuzioni ETL) e il menu delle funzioni di gestione.

#uc("uc_visualizzazione_lista_utenti", [Visualizzazione lista utenti])
- *Attore principale*: Amministratore di Sistema
- *Pre-condizioni*:
  - L'*Amministratore di Sistema* è autenticato sulla piattaforma (@uc_autenticazione_utente) con ruolo amministrativo.
- *Post-condizioni*:
  - L'*Amministratore di Sistema* visualizza l'elenco degli account registrati sulla piattaforma con le relative informazioni sintetiche (@uc_visualizzazione_singolo_utente_in_lista).
- *Scenario principale*:
  1. L'*Amministratore di Sistema* seleziona la sezione *Gestione Utenti* dal pannello amministrativo.
  2. Il sistema recupera dal database relazionale di servizio l'elenco degli account utente configurati.
  3. Il sistema mostra la lista utenti, includendo per ciascun account i dettagli sintetici (@uc_visualizzazione_singolo_utente_in_lista).
- *Inclusioni*:
  - @uc_visualizzazione_singolo_utente_in_lista — Visualizzazione singolo utente in lista

#uc("uc_visualizzazione_singolo_utente_in_lista", [Visualizzazione singolo utente in lista])
- *Attore principale*: Amministratore di Sistema
- *Pre-condizioni*:
  - L'*Amministratore di Sistema* sta consultando la lista utenti (@uc_visualizzazione_lista_utenti) ed è presente almeno un account registrato.
- *Post-condizioni*:
  - Per ciascun utente presente in elenco sono visibili indirizzo email (@uc_visualizzazione_email_utente), ruolo assegnato (@uc_visualizzazione_ruolo_utente) e stato dell'account (@uc_visualizzazione_stato_account).
- *Scenario principale*:
  1. Il sistema renderizza la riga relativa al singolo account nella lista utenti.
  2. Il sistema espone l'indirizzo email dell'utente (@uc_visualizzazione_email_utente), il ruolo ricoperto tra *Visualizzatore*, *Creatore* o *Amministratore* (@uc_visualizzazione_ruolo_utente) e lo stato corrente dell'account (*attivo* o *sospeso*, @uc_visualizzazione_stato_account).
- *Inclusioni*:
  - @uc_visualizzazione_email_utente — Visualizzazione email utente
  - @uc_visualizzazione_ruolo_utente — Visualizzazione ruolo utente
  - @uc_visualizzazione_stato_account — Visualizzazione stato account

#uc("uc_visualizzazione_email_utente", [Visualizzazione email utente], sub: true)
- *Attore principale*: Amministratore di Sistema
- *Pre-condizioni*:
  - È in corso la visualizzazione di un singolo utente all'interno della lista utenti (@uc_visualizzazione_singolo_utente_in_lista).
- *Post-condizioni*:
  - L'indirizzo email associato all'account utente viene mostrato nella vista elenco.
- *Scenario principale*:
  1. Il sistema estrae e visualizza l'indirizzo email identificativo dell'account utente nella colonna dedicata.

#uc("uc_visualizzazione_ruolo_utente", [Visualizzazione ruolo utente], sub: true)
- *Attore principale*: Amministratore di Sistema
- *Pre-condizioni*:
  - È in corso la visualizzazione di un singolo utente all'interno della lista utenti (@uc_visualizzazione_singolo_utente_in_lista).
- *Post-condizioni*:
  - Il ruolo assegnato all'utente (*Visualizzatore*, *Creatore* o *Amministratore*) viene mostrato nella vista elenco.
- *Scenario principale*:
  1. Il sistema legge il profilo autorizzativo dell'account e visualizza il ruolo attualmente associato all'utente.

#uc("uc_visualizzazione_stato_account", [Visualizzazione stato account], sub: true)
- *Attore principale*: Amministratore di Sistema
- *Pre-condizioni*:
  - È in corso la visualizzazione di un singolo utente all'interno della lista utenti (@uc_visualizzazione_singolo_utente_in_lista).
- *Post-condizioni*:
  - Lo stato operativo corrente dell'account (*attivo* o *sospeso*) viene mostrato nella vista elenco.
- *Scenario principale*:
  1. Il sistema verifica lo stato di abilitazione dell'account e mostra un indicatore visivo corrispondente allo stato (*attivo* o *sospeso*).

#uc("uc_ricerca_e_filtraggio_lista_utenti", [Ricerca e filtraggio lista utenti])
- *Attore principale*: Amministratore di Sistema
- *Pre-condizioni*:
  - L'*Amministratore di Sistema* sta consultando la lista utenti (@uc_visualizzazione_lista_utenti).
- *Post-condizioni*:
  - La lista utenti visualizzata risulta filtrata in base ai criteri testuali (email o nominativo) o ai filtri per ruolo/stato impostati dall'Amministratore.
- *Scenario principale*:
  1. L'*Amministratore di Sistema* inserisce una stringa di ricerca oppure seleziona un filtro per ruolo o stato account.
  2. Il sistema aggiorna dinamicamente l'elenco mostrando esclusivamente gli account che soddisfano i criteri selezionati.

#uc("uc_creazione_nuovo_account_utente", [Creazione nuovo account utente])
#figure(
  uc-diagram("/src/shared/diagrammi/uc129_uc131_creazione_ruoli_utente.svg", width: 90%),
  caption: [@uc_creazione_nuovo_account_utente, @uc_inserimento_email_nuovo_utente, @uc_assegnazione_ruolo_nuovo_utente, @uc_email_gia_utilizzata_in_creazione_utente, @uc_modifica_ruolo_e_permessi_utente — Creazione account e gestione ruoli utente],
) <fig:uc129_uc131_creazione_ruoli_utente>

- *Attore principale*: Amministratore di Sistema
- *Pre-condizioni*:
  - L'*Amministratore di Sistema* è autenticato sulla piattaforma (@uc_autenticazione_utente) con ruolo amministrativo ed è nella sezione di gestione utenti (@uc_visualizzazione_lista_utenti).
- *Post-condizioni*:
  - Viene creato un nuovo account utente nel sistema con indirizzo email e ruolo assegnato (*Visualizzatore*, *Creatore* o *Amministratore*) e viene inviata all'utente l'email contenente il link temporaneo di attivazione per la successiva impostazione della prima password.
- *Scenario principale*:
  1. L'*Amministratore di Sistema* avvia la creazione di un nuovo account selezionando l'apposito comando.
  2. L'*Amministratore di Sistema* inserisce l'indirizzo email del nuovo utente (@uc_inserimento_email_nuovo_utente).
  3. L'*Amministratore di Sistema* assegna il ruolo da attribuire all'account tra *Visualizzatore*, *Creatore* o *Amministratore* (@uc_assegnazione_ruolo_nuovo_utente).
  4. Il sistema valida i dati, registra il nuovo account nel database relazionale di servizio e invia all'indirizzo indicato l'email contenente il link temporaneo per l'impostazione della prima password.
- *Scenari di errore*:
  - @uc_email_gia_utilizzata_in_creazione_utente — Email già utilizzata in creazione utente
- *Inclusioni*:
  - @uc_inserimento_email_nuovo_utente — Inserimento email nuovo utente
  - @uc_assegnazione_ruolo_nuovo_utente — Assegnazione ruolo nuovo utente

#uc("uc_inserimento_email_nuovo_utente", [Inserimento email nuovo utente], sub: true)
- *Attore principale*: Amministratore di Sistema
- *Pre-condizioni*:
  - È in corso la creazione di un nuovo account utente (@uc_creazione_nuovo_account_utente).
- *Post-condizioni*:
  - L'indirizzo email del nuovo utente è stato inserito e validato sintatticamente ed è risultato univoco nel sistema.
- *Scenario principale*:
  1. L'*Amministratore di Sistema* digita l'indirizzo email del nuovo utente nel modulo di registrazione.
  2. Il sistema verifica il formato dell'indirizzo email e controlla che non risulti già associato a un altro account (@uc_email_gia_utilizzata_in_creazione_utente).

#uc("uc_assegnazione_ruolo_nuovo_utente", [Assegnazione ruolo nuovo utente], sub: true)
- *Attore principale*: Amministratore di Sistema
- *Pre-condizioni*:
  - È in corso la creazione di un nuovo account utente (@uc_creazione_nuovo_account_utente).
- *Post-condizioni*:
  - Al nuovo account risulta associato uno dei ruoli previsti dalla piattaforma (*Visualizzatore*, *Creatore* o *Amministratore*).
- *Scenario principale*:
  1. L'*Amministratore di Sistema* seleziona il ruolo da assegnare al nuovo account dall'elenco dei profili disponibili.
  2. Il sistema associa il ruolo selezionato alla richiesta di creazione dell'account.

#uc("uc_email_gia_utilizzata_in_creazione_utente", [Email già utilizzata in creazione utente])
- *Attore principale*: Amministratore di Sistema
- *Pre-condizioni*:
  - L'*Amministratore di Sistema* sta creando un nuovo account utente (@uc_creazione_nuovo_account_utente) e ha inserito un indirizzo email (@uc_inserimento_email_nuovo_utente).
  - L'indirizzo email inserito è già associato a un account esistente nel database della piattaforma.
- *Post-condizioni*:
  - La creazione del nuovo account viene bloccata senza generare duplicati e l'Amministratore viene informato del conflitto.
- *Scenario principale*:
  1. Durante la validazione dell'indirizzo email inserito, il sistema rileva la presenza di un account già registrato con lo stesso indirizzo.
  2. Il sistema impedisce il salvataggio del nuovo account e mostra un messaggio di errore chiaro invitando a inserire un indirizzo email differente.

#uc("uc_modifica_ruolo_e_permessi_utente", [Modifica ruolo e permessi utente])
- *Attore principale*: Amministratore di Sistema
- *Pre-condizioni*:
  - L'*Amministratore di Sistema* è autenticato sulla piattaforma (@uc_autenticazione_utente) con ruolo amministrativo ed ha individuato un account esistente nella lista utenti (@uc_visualizzazione_lista_utenti).
- *Post-condizioni*:
  - Il ruolo e i relativi permessi dell'account selezionato risultano aggiornati nel database relazionale di servizio.
- *Scenario principale*:
  1. L'*Amministratore di Sistema* seleziona un account dalla lista utenti e apre la funzione di modifica profilo/ruolo.
  2. L'*Amministratore di Sistema* sceglie il nuovo ruolo tra *Visualizzatore*, *Creatore* o *Amministratore* e conferma l'aggiornamento.
  3. Il sistema salva la modifica, aggiorna i permessi associati all'account e mostra conferma dell'operazione.

#uc("uc_reset_password_utente_da_parte_dell_amministratore", [Reset password utente da parte dell'Amministratore])
#figure(
  uc-diagram("/src/shared/diagrammi/uc132_uc133_reset_sospensione_utente.svg", width: 90%),
  caption: [@uc_reset_password_utente_da_parte_dell_amministratore, @uc_sospensione_account_utente — Reset password e sospensione account utente],
) <fig:uc132_uc133_reset_sospensione_utente>

- *Attore principale*: Amministratore di Sistema
- *Pre-condizioni*:
  - L'*Amministratore di Sistema* è autenticato sulla piattaforma (@uc_autenticazione_utente) con ruolo amministrativo ed è nella sezione di gestione utenti (@uc_visualizzazione_lista_utenti).
- *Post-condizioni*:
  - Viene avviato il ripristino della password per l'account utente selezionato (tramite invio di un link di reimpostazione o generazione di una password temporanea), previa conferma esplicita.
- *Scenario principale*:
  1. L'*Amministratore di Sistema* seleziona un account utente dalla lista utenti (@uc_visualizzazione_lista_utenti) e avvia la procedura di reset della password.
  2. Il sistema mostra una finestra di dialogo di conferma riepilogando l'account interessato dal reset della password.
  3. L'*Amministratore di Sistema* conferma l'operazione di reset selezionando il pulsante di conferma (qualora l'Amministratore annulli l'operazione o chiuda la finestra di dialogo, il sistema chiude l'avviso mantenendo invariate le credenziali dell'utente e terminando il caso d'uso).
  4. Il sistema invalida le credenziali correnti o genera il token di reimpostazione e invia all'utente le istruzioni per impostare una nuova password.

#uc("uc_sospensione_account_utente", [Sospensione account utente])
- *Attore principale*: Amministratore di Sistema
- *Pre-condizioni*:
  - L'*Amministratore di Sistema* è autenticato sulla piattaforma (@uc_autenticazione_utente) con ruolo amministrativo ed è nella sezione di gestione utenti (@uc_visualizzazione_lista_utenti).
  - L'account utente selezionato risulta attualmente in stato *attivo*.
- *Post-condizioni*:
  - L'accesso dell'utente selezionato viene temporaneamente disabilitato e lo stato dell'account risulta *sospeso* (@uc_visualizzazione_stato_account), impedendo nuovi accessi (@uc_accesso_con_account_sospeso).
- *Scenario principale*:
  1. L'*Amministratore di Sistema* seleziona un account utente attivo dalla lista utenti (@uc_visualizzazione_lista_utenti) e avvia la sospensione dell'account.
  2. Il sistema mostra una finestra di dialogo di conferma indicando che l'utente non potrà più accedere finché l'account resterà sospeso.
  3. L'*Amministratore di Sistema* conferma la sospensione dell'account selezionando il pulsante di conferma (qualora l'Amministratore annulli l'operazione o chiuda la finestra di dialogo, il sistema chiude l'avviso mantenendo l'account attivo e terminando il caso d'uso).
  4. Il sistema aggiorna lo stato dell'account a *sospeso*, revoca eventuali sessioni attive e mostra notifica di avvenuta sospensione.

#uc("uc_riattivazione_account_utente", [Riattivazione account utente])
#figure(
  uc-diagram("/src/shared/diagrammi/uc134_uc135_riattivazione_eliminazione_utente.svg", width: 90%),
  caption: [@uc_riattivazione_account_utente, @uc_eliminazione_account_utente — Riattivazione ed eliminazione account utente],
) <fig:uc134_uc135_riattivazione_eliminazione_utente>

- *Attore principale*: Amministratore di Sistema
- *Pre-condizioni*:
  - L'*Amministratore di Sistema* è autenticato sulla piattaforma (@uc_autenticazione_utente) con ruolo amministrativo ed è nella sezione di gestione utenti (@uc_visualizzazione_lista_utenti).
  - L'account utente selezionato risulta in stato *sospeso* (@uc_visualizzazione_stato_account).
- *Post-condizioni*:
  - L'account utente selezionato torna allo stato *attivo* (@uc_visualizzazione_stato_account) e l'utente può nuovamente autenticarsi e accedere alla piattaforma secondo il proprio ruolo (@uc_autenticazione_utente).
- *Scenario principale*:
  1. L'*Amministratore di Sistema* seleziona un account utente sospeso dalla lista utenti (@uc_visualizzazione_lista_utenti) e avvia la riattivazione dell'account.
  2. Il sistema mostra una finestra di dialogo di conferma riepilogando l'account da riattivare.
  3. L'*Amministratore di Sistema* conferma la riattivazione dell'account selezionando il pulsante di conferma (qualora l'Amministratore annulli l'operazione o chiuda la finestra di dialogo, il sistema chiude l'avviso mantenendo l'account sospeso e terminando il caso d'uso).
  4. Il sistema imposta lo stato dell'account su *attivo* e mostra conferma dell'operazione.

#uc("uc_eliminazione_account_utente", [Eliminazione account utente])
- *Attore principale*: Amministratore di Sistema
- *Pre-condizioni*:
  - L'*Amministratore di Sistema* è autenticato sulla piattaforma (@uc_autenticazione_utente) con ruolo amministrativo ed è nella sezione di gestione utenti (@uc_visualizzazione_lista_utenti).
- *Post-condizioni*:
  - L'account utente selezionato viene rimosso definitivamente dal sistema, previa conferma esplicita, e non può più accedere alla piattaforma.
- *Scenario principale*:
  1. L'*Amministratore di Sistema* seleziona un account utente dalla lista utenti (@uc_visualizzazione_lista_utenti) e avvia l'eliminazione definitiva dell'account.
  2. Il sistema mostra una finestra di dialogo di conferma evidenziando la natura irreversibile dell'eliminazione dell'account.
  3. L'*Amministratore di Sistema* conferma esplicitamente l'eliminazione selezionando il pulsante di conferma (qualora l'Amministratore annulli l'operazione o chiuda la finestra di dialogo, il sistema chiude l'avviso mantenendo invariato l'account e terminando il caso d'uso).
  4. Il sistema elimina l'account dal database relazionale di servizio, revoca eventuali sessioni attive e conferma l'avvenuta rimozione.

#uc("uc_configurazione_chiavi_api_per_l_intelligenza_artificiale", [Configurazione chiavi API per l'Intelligenza Artificiale])
#figure(
  uc-diagram("/src/shared/diagrammi/uc136_uc139_configurazione_layer_ai.svg", width: 90%),
  caption: [@uc_configurazione_chiavi_api_per_l_intelligenza_artificiale, @uc_test_connettivita_api_layer_ai, @uc_configurazione_parametri_operativi_layer_ai, @uc_errore_o_chiave_api_ai_non_valida — Configurazione e verifica del Layer AI],
) <fig:uc136_uc139_configurazione_layer_ai>

- *Attore principale*: Amministratore di Sistema
- *Pre-condizioni*:
  - L'*Amministratore di Sistema* è autenticato sulla piattaforma (@uc_autenticazione_utente) con ruolo amministrativo ed è nella sezione di configurazione del sistema o del Layer AI#super[G] (@uc_visualizzazione_dashboard_amministrativa).
- *Post-condizioni*:
  - Le chiavi API per i provider LLM#super[G] vengono memorizzate in modo cifrato lato server (senza mai essere esposte in chiaro al frontend) e sono disponibili per i moduli di Intelligenza Artificiale.
- *Scenario principale*:
  1. L'*Amministratore di Sistema* accede alla sezione *Configurazione Layer AI*.
  2. L'*Amministratore di Sistema* seleziona il provider LLM e inserisce o aggiorna la relativa chiave API segreta.
  3. Il sistema valida il formato della chiave, la cifra tramite le chiavi di sicurezza del backend e la salva nella configurazione protetta.
  4. Il sistema conferma il salvataggio mascherando il valore della chiave nell'interfaccia utente.
- *Scenari di errore*:
  - @uc_errore_o_chiave_api_ai_non_valida — Errore o chiave API AI non valida

#uc("uc_test_connettivita_api_layer_ai", [Test connettività API Layer AI])
- *Attore principale*: Amministratore di Sistema
- *Pre-condizioni*:
  - L'*Amministratore di Sistema* è autenticato sulla piattaforma (@uc_autenticazione_utente) con ruolo amministrativo ed è nella sezione di configurazione del Layer AI#super[G] (@uc_visualizzazione_dashboard_amministrativa).
  - Risulta configurata almeno una chiave API per il provider LLM#super[G] selezionato (@uc_configurazione_chiavi_api_per_l_intelligenza_artificiale).
- *Post-condizioni*:
  - Il sistema verifica l'effettiva raggiungibilità del servizio LLM e la validità delle credenziali API configurate, mostrando l'esito del test.
- *Scenario principale*:
  1. L'*Amministratore di Sistema* avvia il test di connettività dal pannello di configurazione del Layer AI.
  2. Il sistema effettua una chiamata di verifica utilizzando la chiave API configurata e i parametri operativi attivi (@uc_configurazione_parametri_operativi_layer_ai).
  3. Il provider AI risponde correttamente e il sistema mostra un messaggio di esito positivo con i tempi di risposta rilevati.
- *Scenari di errore*:
  - @uc_errore_o_chiave_api_ai_non_valida — Errore o chiave API AI non valida

#uc("uc_configurazione_parametri_operativi_layer_ai", [Configurazione parametri operativi Layer AI])
- *Attore principale*: Amministratore di Sistema
- *Pre-condizioni*:
  - L'*Amministratore di Sistema* è autenticato sulla piattaforma (@uc_autenticazione_utente) con ruolo amministrativo ed è nella sezione di configurazione del Layer AI#super[G] (@uc_visualizzazione_dashboard_amministrativa).
- *Post-condizioni*:
  - I parametri operativi del Layer AI (modello LLM#super[G] selezionato, timeout massimo di risposta, temperatura o limiti di token/richieste) risultano salvati e applicati alle successive elaborazioni AI.
- *Scenario principale*:
  1. L'*Amministratore di Sistema* modifica i parametri operativi del modulo AI (es. modello da utilizzare, timeout e vincoli di generazione).
  2. Il sistema verifica che i valori rientrino negli intervalli consentiti.
  3. Il sistema salva i nuovi parametri di configurazione e conferma l'aggiornamento.

#uc("uc_errore_o_chiave_api_ai_non_valida", [Errore o chiave API AI non valida])
- *Attore principale*: Amministratore di Sistema
- *Pre-condizioni*:
  - L'*Amministratore di Sistema* sta salvando una chiave API (@uc_configurazione_chiavi_api_per_l_intelligenza_artificiale) oppure eseguendo un test di connettività API del Layer AI#super[G] (@uc_test_connettivita_api_layer_ai).
  - La chiave API inserita è vuota, revocata, priva di autorizzazioni o il servizio LLM#super[G] risulta irraggiungibile.
- *Post-condizioni*:
  - Il sistema segnala il problema riscontrato con un messaggio diagnostico chiaro e impedisce l'attivazione di una configurazione non funzionante.
- *Scenario principale*:
  1. Il sistema rileva un errore di autenticazione (es. HTTP 401/403), un formato non valido della chiave oppure un errore di rete/timeout durante la verifica con il provider LLM.
  2. Il sistema interrompe la validazione e visualizza il dettaglio dell'errore nel pannello amministrativo senza compromettere l'operatività generale della piattaforma.

#uc("uc_configurazione_connessione_al_gestionale_erp", [Configurazione connessione al Gestionale ERP])
#figure(
  uc-diagram("/src/shared/diagrammi/uc140_uc142_connessione_erp.svg", width: 90%),
  caption: [@uc_configurazione_connessione_al_gestionale_erp, @uc_parametri_di_connessione_al_gestionale_erp_non_validi, @uc_test_connessione_al_gestionale_erp, @uc_errore_di_connessione_al_gestionale_erp — Configurazione e test connessione al Gestionale ERP],
) <fig:uc140_uc142_connessione_erp>

- *Attore principale*: Amministratore di Sistema
- *Attore secondario*: Gestionale ERP#super[G]
- *Pre-condizioni*:
  - L'*Amministratore di Sistema* è autenticato nel sistema con privilegi amministrativi.
- *Post-condizioni*:
  - I parametri di connessione al gestionale ERP#super[G] (modalità ODBC#super[G] con stringa/credenziali cifrate oppure endpoint/token per middleware JSON#super[G]) sono salvati in modo sicuro nel database di servizio.
- *Scenario principale*:
  1. L'Amministratore accede alla sezione *Sorgenti Dati & Integrazioni* del pannello amministrativo.
  2. Seleziona il connettore verso il gestionale ERP e sceglie la modalità di integrazione (*ODBC* oppure *middleware JSON*).
  3. Compila i parametri richiesti (host, porta, nome database, credenziali di accesso in sola lettura o endpoint/chiave API del middleware).
  4. Conferma il salvataggio; il sistema valida i parametri, cifra le credenziali sensibili e registra la configurazione.
- *Scenari di errore*:
  - @uc_parametri_di_connessione_al_gestionale_erp_non_validi — Parametri di connessione al Gestionale ERP non validi

#uc("uc_parametri_di_connessione_al_gestionale_erp_non_validi", [Parametri di connessione al Gestionale ERP non validi])
- *Attore principale*: Amministratore di Sistema
- *Pre-condizioni*:
  - L'*Amministratore di Sistema* sta configurando la connessione al gestionale ERP#super[G] (@uc_configurazione_connessione_al_gestionale_erp) e ha confermato parametri obbligatori mancanti o sintatticamente non validi (es. host, porta, stringa ODBC#super[G] o endpoint middleware errati).
- *Post-condizioni*:
  - La configurazione non viene salvata, i parametri precedentemente memorizzati restano invariati e il sistema evidenzia i campi errati.
- *Scenario principale*:
  1. Il sistema rileva che almeno un parametro obbligatorio della connessione ERP#super[G] risulta mancante o non conforme al formato atteso.
  2. Il sistema blocca il salvataggio della configurazione e mostra un messaggio di errore esplicativo in corrispondenza dei campi non validi.

#uc("uc_test_connessione_al_gestionale_erp", [Test connessione al Gestionale ERP])
- *Attore principale*: Amministratore di Sistema
- *Attore secondario*: Gestionale ERP#super[G]
- *Pre-condizioni*:
  - L'*Amministratore di Sistema* è autenticato nel sistema.
  - I parametri di connessione al gestionale ERP#super[G] sono stati inseriti o salvati (@uc_configurazione_connessione_al_gestionale_erp).
- *Post-condizioni*:
  - L'Amministratore riceve conferma dell'esito positivo della connessione e della raggiungibilità delle tabelle/endpoint sorgente.
- *Scenario principale*:
  1. L'Amministratore seleziona l'azione *Test connessione* nella schermata di configurazione del connettore ERP.
  2. Il backend tenta di instaurare una sessione di verifica verso il gestionale ERP (via driver ODBC o chiamata al middleware JSON).
  3. Il sistema verifica la corretta autenticazione e la visibilità delle viste/entità esposte e mostra un messaggio di conferma.
- *Scenari di errore*:
  - @uc_errore_di_connessione_al_gestionale_erp — Errore di connessione al Gestionale ERP

#uc("uc_errore_di_connessione_al_gestionale_erp", [Errore di connessione al Gestionale ERP])
- *Attore principale*: Amministratore di Sistema
- *Pre-condizioni*:
  - L'Amministratore ha avviato un test di connessione verso il gestionale ERP#super[G] (@uc_test_connessione_al_gestionale_erp).
  - I parametri di rete o le credenziali sono errati, oppure l'host ERP/middleware non è raggiungibile.
- *Post-condizioni*:
  - La configurazione non viene marcata come attiva e viene mostrato un messaggio diagnostico dettagliato.
- *Scenario principale*:
  1. Il tentativo di connessione verso il gestionale ERP fallisce per timeout, host irraggiungibile o credenziali non valide.
  2. Il sistema intercetta l'eccezione, registra l'evento nei log di sistema e mostra all'Amministratore il dettaglio dell'errore riscontrato.

#uc("uc_configurazione_database_relazionale_di_servizio_raw_data_store", [Configurazione database relazionale di servizio (Raw Data Store)])
#figure(
  uc-diagram("/src/shared/diagrammi/uc143_uc145_database_dw.svg", width: 90%),
  caption: [@uc_configurazione_database_relazionale_di_servizio_raw_data_store, @uc_errore_di_configurazione_o_connessione_al_raw_data_store, @uc_selezione_e_configurazione_motore_analitico_supporto_multi_database, @uc_parametri_di_configurazione_del_motore_analitico_non_validi, @uc_test_connessione_al_data_warehouse, @uc_errore_di_connessione_al_data_warehouse — Configurazione Raw Data Store e Data Warehouse],
) <fig:uc143_uc145_database_dw>

- *Attore principale*: Amministratore di Sistema
- *Pre-condizioni*:
  - L'*Amministratore di Sistema* è autenticato nel sistema con privilegi amministrativi.
- *Post-condizioni*:
  - I parametri di connessione al database relazionale di servizio (*Raw Data Store*#super[G]) sono salvati in modo cifrato e validati.
- *Scenario principale*:
  1. L'Amministratore accede alla sezione *Architettura Dati & Storage* del pannello amministrativo.
  2. Inserisce i parametri di connessione al *Raw Data Store* (host, porta, schema/database, credenziali cifrate, pool di connessioni).
  3. Il sistema verifica la raggiungibilità del database relazionale di servizio e salva la configurazione.
- *Scenari di errore*:
  - @uc_errore_di_configurazione_o_connessione_al_raw_data_store — Errore di configurazione o connessione al Raw Data Store

#uc("uc_errore_di_configurazione_o_connessione_al_raw_data_store", [Errore di configurazione o connessione al Raw Data Store])
- *Attore principale*: Amministratore di Sistema
- *Pre-condizioni*:
  - L'*Amministratore di Sistema* ha confermato i parametri di configurazione del *Raw Data Store*#super[G] (@uc_configurazione_database_relazionale_di_servizio_raw_data_store), ma i parametri risultano non validi oppure il database relazionale non è raggiungibile.
- *Post-condizioni*:
  - La configurazione non viene salvata, la precedente configurazione valida resta invariata e il sistema mostra un messaggio diagnostico dettagliato.
- *Scenario principale*:
  1. Il sistema rileva parametri di connessione non validi oppure l'impossibilità di stabilire la connessione verso il *Raw Data Store*#super[G].
  2. Il sistema annulla il salvataggio, registra l'evento nei log di sistema e mostra all'Amministratore il dettaglio dell'errore riscontrato.

#uc("uc_selezione_e_configurazione_motore_analitico_supporto_multi_database", [Selezione e configurazione motore analitico (Supporto Multi-Database)])
- *Attore principale*: Amministratore di Sistema
- *Pre-condizioni*:
  - L'*Amministratore di Sistema* è autenticato nel sistema con privilegi amministrativi.
- *Post-condizioni*:
  - Il motore analitico del Data Warehouse#super[G] (es. PostgreSQL#super[G], ClickHouse#super[G] o altro DBMS#super[G] supportato dal livello di astrazione) è selezionato, configurato e pronto per le interrogazioni analitiche e i caricamenti ETL#super[G].
- *Scenario principale*:
  1. L'Amministratore accede alla configurazione del *Data Warehouse* nel pannello amministrativo.
  2. Seleziona il driver del motore analitico desiderato tra quelli supportati dal livello di astrazione multi-database.
  3. Inserisce stringa di connessione, credenziali e parametri specifici del motore scelto e salva la configurazione.
- *Scenari di errore*:
  - @uc_parametri_di_configurazione_del_motore_analitico_non_validi — Parametri di configurazione del motore analitico non validi

#uc("uc_parametri_di_configurazione_del_motore_analitico_non_validi", [Parametri di configurazione del motore analitico non validi])
- *Attore principale*: Amministratore di Sistema
- *Pre-condizioni*:
  - L'*Amministratore di Sistema* sta configurando il motore analitico del Data Warehouse#super[G] (@uc_selezione_e_configurazione_motore_analitico_supporto_multi_database) e ha inserito una stringa di connessione o parametri specifici mancanti o non validi per il driver selezionato.
- *Post-condizioni*:
  - La configurazione del motore analitico non viene salvata e il sistema segnala i parametri non validi.
- *Scenario principale*:
  1. Il sistema valida i parametri inseriti rispetto ai requisiti del driver analitico selezionato e rileva valori mancanti o sintatticamente errati.
  2. Il sistema impedisce il salvataggio e mostra un messaggio di errore esplicativo evidenziando i campi da correggere.

#uc("uc_test_connessione_al_data_warehouse", [Test connessione al Data Warehouse])
- *Attore principale*: Amministratore di Sistema
- *Pre-condizioni*:
  - L'Amministratore è autenticato nel sistema.
  - Il motore analitico del Data Warehouse#super[G] è stato configurato (@uc_selezione_e_configurazione_motore_analitico_supporto_multi_database).
- *Post-condizioni*:
  - Il sistema verifica l'operatività del motore analitico selezionato e restituisce l'esito del controllo.
- *Scenario principale*:
  1. L'Amministratore avvia il test di connessione verso il Data Warehouse.
  2. Il backend esegue una query di verifica attraverso il livello di astrazione multi-database.
  3. Il sistema notifica all'Amministratore il corretto funzionamento della connessione.
- *Scenari di errore*:
  - @uc_errore_di_connessione_al_data_warehouse — Errore di connessione al Data Warehouse

#uc("uc_errore_di_connessione_al_data_warehouse", [Errore di connessione al Data Warehouse])
- *Attore principale*: Amministratore di Sistema
- *Pre-condizioni*:
  - L'Amministratore ha avviato un test di connessione verso il Data Warehouse#super[G] (@uc_test_connessione_al_data_warehouse), ma il motore analitico non è raggiungibile oppure le credenziali o i parametri configurati risultano errati.
- *Post-condizioni*:
  - Il sistema mostra un messaggio di errore diagnostico dettagliato senza alterare la configurazione salvata.
- *Scenario principale*:
  1. Il tentativo di esecuzione della query di verifica verso il Data Warehouse#super[G] fallisce per timeout, host irraggiungibile o errore di autenticazione/driver.
  2. Il sistema intercetta l'eccezione, registra l'evento nei log di sistema e mostra all'Amministratore il dettaglio diagnostico dell'errore.

#uc("uc_visualizzazione_catalogo_metadati_dello_star_schema_super_g", [Visualizzazione catalogo metadati dello Star Schema#super[G]])
#figure(
  uc-diagram("/src/shared/diagrammi/uc146_uc147_catalogo_metadati.svg", width: 90%),
  caption: [@uc_visualizzazione_catalogo_metadati_dello_star_schema_super_g, @uc_aggiornamento_catalogo_metadati_per_il_layer_ai — Consultazione e aggiornamento catalogo metadati],
) <fig:uc146_uc147_catalogo_metadati>

- *Attore principale*: Amministratore di Sistema
- *Pre-condizioni*:
  - L'Amministratore è autenticato nel sistema e il Data Warehouse#super[G] è configurato e raggiungibile.
- *Post-condizioni*:
  - L'Amministratore visualizza la struttura delle tabelle dei fatti, delle dimensioni e delle gerarchie esposte dal modello dimensionale (*Star Schema*#super[G]).
- *Scenario principale*:
  1. L'Amministratore accede alla sezione *Catalogo Metadati & Modello Dimensionale*.
  2. Il sistema interroga lo schema del Data Warehouse#super[G] e presenta l'elenco delle tabelle dei fatti, delle dimensioni, delle colonne, dei tipi di dato e delle descrizioni semantiche.
- *Scenari alternativi*:
  - L'Amministratore seleziona una tabella o colonna del catalogo per aggiornarne i metadati semantici destinati al layer AI#super[G] (@uc_aggiornamento_catalogo_metadati_per_il_layer_ai).
- *Estensioni*:
  - @uc_aggiornamento_catalogo_metadati_per_il_layer_ai — Aggiornamento catalogo metadati per il layer AI *(Punto di estensione: al termine del passo 2, qualora l'Amministratore selezioni una tabella o colonna dal catalogo per aggiornarne le descrizioni semantiche, gli alias o la visibilità per il layer AI)*

#uc("uc_aggiornamento_catalogo_metadati_per_il_layer_ai", [Aggiornamento catalogo metadati per il layer AI])
- *Attore principale*: Amministratore di Sistema
- *Pre-condizioni*:
  - L'Amministratore sta consultando il catalogo metadati dello Star Schema#super[G] (@uc_visualizzazione_catalogo_metadati_dello_star_schema_super_g).
- *Post-condizioni*:
  - Le descrizioni semantiche, gli alias e la visibilità delle metriche/dimensioni sono aggiornati e sincronizzati con il contesto del layer AI#super[G].
- *Scenario principale*:
  1. L'Amministratore seleziona una tabella o colonna dal catalogo metadati per modificarne le proprietà semantiche.
  2. L'Amministratore aggiorna la descrizione semantica, gli eventuali sinonimi/alias o l'abilitazione alla consultazione da parte del layer AI#super[G] e dei widget.
  3. Il sistema salva e sincronizza i metadati aggiornati nel catalogo utilizzato per il *grounding* delle richieste AI.

#uc("uc_configurazione_pianificazione_automatica_etl", [Configurazione pianificazione automatica ETL])
#figure(
  uc-diagram("/src/shared/diagrammi/uc148_uc152_gestione_etl.svg", width: 90%),
  caption: [@uc_configurazione_pianificazione_automatica_etl, @uc_avvio_manuale_pipeline_etl, @uc_pipeline_etl_gia_in_esecuzione_o_errore_di_avvio, @uc_visualizzazione_storico_esecuzioni_etl, @uc_visualizzazione_dettagli_singola_esecuzione_etl, @uc_visualizzazione_timestamp_avvio_e_fine_etl, @uc_visualizzazione_esito_esecuzione_etl, @uc_visualizzazione_numero_record_elaborati, @uc_visualizzazione_log_errori_etl — Gestione e monitoraggio pipeline ETL],
) <fig:uc148_uc152_gestione_etl>

- *Attore principale*: Amministratore di Sistema
- *Pre-condizioni*:
  - L'Amministratore è autenticato nel sistema.
  - Le connessioni al *Raw Data Store*#super[G] (@uc_configurazione_database_relazionale_di_servizio_raw_data_store) e al Data Warehouse#super[G] (@uc_selezione_e_configurazione_motore_analitico_supporto_multi_database) sono configurate.
- *Post-condizioni*:
  - La pianificazione temporale (frequenza e finestra oraria) della pipeline ETL#super[G] di trasformazione dal *Raw Data Store* allo *Star Schema*#super[G] è salvata nello scheduler di sistema.
- *Scenario principale*:
  1. L'Amministratore accede alla sezione *Pipeline ETL & Sincronizzazione*.
  2. Imposta l'intervallo o l'espressione di pianificazione periodica (es. ogni ora o esecuzione notturna) e attiva il job automatico.
  3. Il sistema salva la pianificazione e aggiorna la prossima esecuzione programmata.

#uc("uc_avvio_manuale_pipeline_etl", [Avvio manuale pipeline ETL])
- *Attore principale*: Amministratore di Sistema
- *Pre-condizioni*:
  - L'Amministratore è autenticato nel sistema e non vi è già un'esecuzione ETL#super[G] in corso.
- *Post-condizioni*:
  - Viene avviato immediatamente un ciclo di esecuzione ETL#super[G] dal *Raw Data Store*#super[G] verso il Data Warehouse#super[G] e l'esecuzione viene registrata nello storico.
- *Scenario principale*:
  1. L'Amministratore seleziona il comando *Avvia ETL ora* nella sezione di gestione delle pipeline.
  2. Il sistema accoda e avvia in background il job di estrazione, pulizia, normalizzazione e caricamento nello *Star Schema*#super[G].
  3. L'interfaccia mostra lo stato *In esecuzione* e aggiorna lo storico al completamento.
- *Scenari di errore*:
  - @uc_pipeline_etl_gia_in_esecuzione_o_errore_di_avvio — Pipeline ETL già in esecuzione o errore di avvio

#uc("uc_pipeline_etl_gia_in_esecuzione_o_errore_di_avvio", [Pipeline ETL già in esecuzione o errore di avvio])
- *Attore principale*: Amministratore di Sistema
- *Pre-condizioni*:
  - L'*Amministratore di Sistema* ha richiesto l'avvio manuale della pipeline ETL#super[G] (@uc_avvio_manuale_pipeline_etl), ma è già attivo un altro ciclo di esecuzione ETL oppure il servizio di orchestrazione non è disponibile.
- *Post-condizioni*:
  - Non viene avviato alcun job duplicato, lo stato delle esecuzioni attive resta integro e il sistema notifica l'impossibilità di avviare la pipeline.
- *Scenario principale*:
  1. Il sistema verifica lo stato della coda ETL#super[G] e rileva che un'esecuzione è già in corso oppure che lo scheduler/worker non risponde.
  2. Il sistema blocca l'accodamento del nuovo job e mostra un messaggio informativo che segnala il conflitto o l'indisponibilità del servizio.

#uc("uc_visualizzazione_storico_esecuzioni_etl", [Visualizzazione storico esecuzioni ETL])
- *Attore principale*: Amministratore di Sistema
- *Pre-condizioni*:
  - L'Amministratore è autenticato nel sistema.
- *Post-condizioni*:
  - L'Amministratore visualizza la lista cronologica delle esecuzioni ETL#super[G] passate e in corso, con possibilità di ispezionare ciascun job (@uc_visualizzazione_dettagli_singola_esecuzione_etl).
- *Scenario principale*:
  1. L'Amministratore accede al registro *Storico Esecuzioni ETL*.
  2. Il sistema recupera e mostra l'elenco ordinato delle esecuzioni (pianificate e manuali), includendo per ciascuna voce i dettagli sintetici (@uc_visualizzazione_dettagli_singola_esecuzione_etl).
- *Inclusioni*:
  - @uc_visualizzazione_dettagli_singola_esecuzione_etl — Visualizzazione dettagli singola esecuzione ETL

#uc("uc_visualizzazione_dettagli_singola_esecuzione_etl", [Visualizzazione dettagli singola esecuzione ETL])
- *Attore principale*: Amministratore di Sistema
- *Pre-condizioni*:
  - L'Amministratore sta consultando lo storico delle esecuzioni ETL#super[G] (@uc_visualizzazione_storico_esecuzioni_etl) ed è presente almeno un job eseguito.
- *Post-condizioni*:
  - Sono visualizzati in modo chiaro timestamp di avvio e fine (@uc_visualizzazione_timestamp_avvio_e_fine_etl), esito complessivo (@uc_visualizzazione_esito_esecuzione_etl) e numero di record elaborati (@uc_visualizzazione_numero_record_elaborati).
- *Scenario principale*:
  1. Il sistema renderizza i dettagli della singola esecuzione ETL selezionata o elencata.
  2. Il sistema visualizza timestamp di avvio e fine (@uc_visualizzazione_timestamp_avvio_e_fine_etl), esito (@uc_visualizzazione_esito_esecuzione_etl) e conteggio dei record elaborati (@uc_visualizzazione_numero_record_elaborati).
- *Scenari di errore*:
  - @uc_visualizzazione_log_errori_etl — Visualizzazione log errori ETL
- *Inclusioni*:
  - @uc_visualizzazione_timestamp_avvio_e_fine_etl — Visualizzazione timestamp avvio e fine ETL
  - @uc_visualizzazione_esito_esecuzione_etl — Visualizzazione esito esecuzione ETL
  - @uc_visualizzazione_numero_record_elaborati — Visualizzazione numero record elaborati

#uc("uc_visualizzazione_timestamp_avvio_e_fine_etl", [Visualizzazione timestamp avvio e fine ETL], sub: true)
- *Attore principale*: Amministratore di Sistema
- *Pre-condizioni*:
  - L'Amministratore sta visualizzando i dettagli di un'esecuzione ETL#super[G] (@uc_visualizzazione_dettagli_singola_esecuzione_etl).
- *Post-condizioni*:
  - Data/ora di inizio, data/ora di completamento e durata complessiva del job sono visibili all'Amministratore.
- *Scenario principale*:
  1. Il sistema mostra i timestamp di avvio e fine (o lo stato in corso) dell'esecuzione ETL selezionata.

#uc("uc_visualizzazione_esito_esecuzione_etl", [Visualizzazione esito esecuzione ETL], sub: true)
- *Attore principale*: Amministratore di Sistema
- *Pre-condizioni*:
  - L'Amministratore sta visualizzando i dettagli di un'esecuzione ETL#super[G] (@uc_visualizzazione_dettagli_singola_esecuzione_etl).
- *Post-condizioni*:
  - Lo stato finale dell'esecuzione (*Completato*, *Completato con avvisi* o *Fallito*) è chiaramente evidenziato.
- *Scenario principale*:
  1. Il sistema espone l'indicatore di esito del job ETL mediante apposita etichetta di stato.

#uc("uc_visualizzazione_numero_record_elaborati", [Visualizzazione numero record elaborati], sub: true)
- *Attore principale*: Amministratore di Sistema
- *Pre-condizioni*:
  - L'Amministratore sta visualizzando i dettagli di un'esecuzione ETL#super[G] (@uc_visualizzazione_dettagli_singola_esecuzione_etl).
- *Post-condizioni*:
  - Il conteggio dei record letti dal *Raw Data Store*#super[G] e caricati/aggiornati nel Data Warehouse#super[G] è visibile.
- *Scenario principale*:
  1. Il sistema visualizza le metriche quantitative di elaborazione (record estratti, inseriti, aggiornati o scartati).

#uc("uc_visualizzazione_log_errori_etl", [Visualizzazione log errori ETL])
- *Attore principale*: Amministratore di Sistema
- *Pre-condizioni*:
  - L'Amministratore sta visualizzando un'esecuzione ETL#super[G] fallita (@uc_visualizzazione_dettagli_singola_esecuzione_etl).
  - Durante l'esecuzione si sono verificati errori di connessione, violazioni di vincoli o anomalie nei dati sorgente.
- *Post-condizioni*:
  - L'Amministratore visualizza il log diagnostico dettagliato con lo step fallito e la causa dell'errore.
- *Scenario principale*:
  1. L'Amministratore apre il dettaglio degli errori associato a un'esecuzione ETL fallita.
  2. Il sistema mostra lo stack diagnostico, la tabella/fase interessata e la descrizione dell'anomalia per consentire l'intervento correttivo.

=== Attori esterni e automatici — Gestionale ERP e Timer di sistema <sec:uc_gestionale_erp>

Questa sezione raccoglie i casi d'uso di ingestione automatica verso il *Raw Data Store*#super[G]: in modalità *pull* (ODBC#super[G]) il flusso è avviato periodicamente dal *Timer di sistema (Scheduler)* con il *Gestionale ERP*#super[G] come attore secondario, mentre in modalità *push* (middleware JSON#super[G]) l'interazione è avviata dal *Gestionale ERP*.

#uc("uc_estrazione_dati_grezzi_da_gestionale_erp_via_odbc", [Estrazione dati grezzi da Gestionale ERP via ODBC])
#figure(
  uc-diagram("/src/shared/diagrammi/uc153_uc154_estrazione_erp.svg", width: 90%),
  caption: [@uc_estrazione_dati_grezzi_da_gestionale_erp_via_odbc, @uc_errore_durante_l_estrazione_dati_grezzi_da_gestionale_erp_via_odbc, @uc_ricezione_dati_grezzi_da_gestionale_erp_via_middleware_json, @uc_payload_json_malformato_o_incompleto_da_gestionale_erp — Acquisizione dati grezzi dal Gestionale ERP],
) <fig:uc153_uc154_estrazione_erp>

- *Attore principale*: Timer di sistema (Scheduler)
- *Attore secondario*: Gestionale ERP#super[G]
- *Pre-condizioni*:
  - La connessione ODBC#super[G] verso il gestionale ERP#super[G] e il relativo intervallo di sincronizzazione sono configurati e attivi (@uc_configurazione_connessione_al_gestionale_erp).
- *Post-condizioni*:
  - I dati operativi grezzi estratti dal gestionale vengono acquisiti dal livello di ingestione e storicizzati fedelmente nel *Raw Data Store*#super[G].
- *Scenario principale*:
  1. Al raggiungimento dell'intervallo pianificato, il *Timer di sistema* avvia il modulo di ingestione per interrogare il gestionale ERP tramite il connettore ODBC configurato.
  2. Il gestionale ERP espone i record operativi richiesti (ordini, vendite, movimenti di magazzino, tempi di consegna).
  3. Il sistema acquisisce i dati grezzi mantenendo traccia fedele di quanto ricevuto dall'ERP.
- *Scenari di errore*:
  - @uc_errore_durante_l_estrazione_dati_grezzi_da_gestionale_erp_via_odbc — Errore durante l'estrazione dati grezzi da Gestionale ERP via ODBC

#uc("uc_errore_durante_l_estrazione_dati_grezzi_da_gestionale_erp_via_odbc", [Errore durante l'estrazione dati grezzi da Gestionale ERP via ODBC])
- *Attore principale*: Timer di sistema (Scheduler)
- *Attore secondario*: Gestionale ERP#super[G]
- *Pre-condizioni*:
  - È stato avviato un ciclo programmato di estrazione dati via ODBC#super[G] (@uc_estrazione_dati_grezzi_da_gestionale_erp_via_odbc), ma la sorgente ERP#super[G] non è raggiungibile, va in timeout oppure restituisce un errore di interrogazione.
- *Post-condizioni*:
  - Il ciclo di estrazione viene interrotto in sicurezza senza alterare o corrompere i dati già storicizzati nel *Raw Data Store*#super[G] e l'anomalia viene registrata nei log di sistema.
- *Scenario principale*:
  1. Durante il tentativo di connessione o interrogazione via driver ODBC#super[G], il sistema rileva l'irraggiungibilità del gestionale ERP#super[G] o un'eccezione SQL/di rete.
  2. Il sistema interrompe in sicurezza il ciclo di ingestione corrente preservando l'integrità del *Raw Data Store*#super[G].
  3. Il sistema registra i dettagli tecnici dell'errore nei log di sistema per la diagnostica dell'Amministratore.

#uc("uc_ricezione_dati_grezzi_da_gestionale_erp_via_middleware_json", [Ricezione dati grezzi da Gestionale ERP via middleware JSON])
- *Attore principale*: Gestionale ERP#super[G]
- *Pre-condizioni*:
  - L'integrazione tramite middleware JSON#super[G] è configurata e attiva (@uc_configurazione_connessione_al_gestionale_erp).
- *Post-condizioni*:
  - I payload JSON ricevuti dal middleware vengono validati sintatticamente e storicizzati fedelmente nel *Raw Data Store*#super[G].
- *Scenario principale*:
  1. Il gestionale ERP, attraverso il middleware dedicato, trasmette i dati operativi in formato JSON verso l'endpoint di ingestione della piattaforma.
  2. Il sistema riceve i flussi JSON e li archivia fedelmente nel database relazionale di servizio (*Raw Data Store*#super[G]).
- *Scenari di errore*:
  - @uc_payload_json_malformato_o_incompleto_da_gestionale_erp — Payload JSON malformato o incompleto da Gestionale ERP

#uc("uc_payload_json_malformato_o_incompleto_da_gestionale_erp", [Payload JSON malformato o incompleto da Gestionale ERP])
- *Attore principale*: Gestionale ERP#super[G]
- *Pre-condizioni*:
  - Il gestionale ERP#super[G] ha inviato un pacchetto dati tramite middleware JSON#super[G] (@uc_ricezione_dati_grezzi_da_gestionale_erp_via_middleware_json), ma il payload risulta sintatticamente malformato, privo di campi obbligatori o non conforme allo schema atteso.
- *Post-condizioni*:
  - Il pacchetto anomalo viene rifiutato senza alterare i dati validi nel *Raw Data Store*#super[G], viene restituita una risposta di errore al middleware e l'evento viene registrato nei log di sistema.
- *Scenario principale*:
  1. Durante la validazione sintattica e strutturale del payload JSON#super[G] ricevuto, il sistema rileva anomalie di formato o campi obbligatori mancanti.
  2. Il sistema scarta il pacchetto non conforme impedendone la scrittura nel *Raw Data Store*#super[G] e restituisce un esito di errore HTTP al middleware chiamante.
  3. Il sistema registra l'anomalia nei log di sistema affinché sia consultabile dall'Amministratore.