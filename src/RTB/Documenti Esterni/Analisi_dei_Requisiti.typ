#import "../../Templates/templateDocumentiGenerici.typ": report

#show: report.with(
  titolo: "Analisi dei Requisiti",
  stato: "In verifica",
  versione: "0.6.1",
  tipo-documento: "Documento Esterno",
  indice-depth: 5,
  registro-modifiche: (
    ("0.7.0", "16/12/2026", "Roberto Piovesan", "-", "Distinzione tra Casi d'Uso (UC) e Scenari d'Errore (EC) e aggiornamento diagrammi secondo le correzioni dei docenti."),
    ("0.6.1", "13/12/2026", "Roberto Piovesan", "Mattia Cadamuro", "Correzioni e controllo dell'integrità del documento."),
    ("0.6.0", "11/12/2026", "DaXin Chen", "Mattia Cadamuro", "Stesura casi d'uso UC126–UC140 con relativi diagrammi UML."),
    ("0.5.0", "09/12/2026", "Roberto Piovesan", "Mattia Cadamuro", "Stesura casi d'uso UC101–UC125 e relativi diagrammi UML."),
    ("0.4.1", "04/12/2026", "Roberto Piovesan", "Mattia Cadamuro", "Aggiornamento casi d'uso secondo le correzioni del referente aziendale."),
    ("0.4.0", "04/12/2026", "Davide Loparco", "Mattia Cadamuro", "Stesura casi d'uso UC80–UC100 e relativi diagrammi UML."),
    ("0.3.1", "03/12/2026", "Marco Giacon", "Mattia Cadamuro", "Aggiunta diagrammi UML UC61-UC79 e correzioni generali."),
    ("0.3.0", "01/12/2026", "Marco Giacon", "Mattia Cadamuro", "Stesura UC61-UC79."),
    ("0.2.1", "30/11/2026", "Roberto Piovesan", "Mattia Cadamuro", "Stesura casi d'uso UC41–UC60."),
    ("0.2.0", "30/11/2026", "DaXin Chen", "Mattia Cadamuro", "Stesura dei casi d'uso UC1–UC20 e relativi diagrammi UML (allineamento al Verbale Esterno 16/11/2026)."),
    ("0.1.1", "29/11/2026", "Pietro Giulio Bassi", "Mattia Cadamuro", "Stesura casi d'uso UC21–UC40."),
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
=== Distinzione tra Casi d'Uso (UC) e Scenari d'Errore (EC) <sec:distinzione_uc_ec>

Al fine di garantire maggiore chiarezza espositiva e mantenere il flusso funzionale privo di ridondanze, il presente documento adotta una netta separazione tra *Casi d'Uso* e *Scenari d'Errore*:

- *Casi d'Uso (`UC` - Use Cases)*: descrivono esclusivamente le interazioni nominali, le funzionalità di valore per gli attori e le varianti operative o estensioni che fanno parte del normale comportamento atteso della piattaforma. Sono raccolti nella @sec:lista_casi_uso e raggruppati per attore principale.
- *Scenari d'Errore (`EC` - Error Cases)*: raccolgono in modo centralizzato le condizioni di fallimento, validazione non riuscita, permessi negati, timeout, indisponibilità di servizi esterni o altri *edge case* che interrompono o deviano il flusso principale. Sono isolati nel capitolo @cap:scenari_errore e collegati in modo esplicito ai relativi casi d'uso base tramite la voce *Scenari di errore* e i riferimenti incrociati (`@uc...` / `@ec...`).

=== Struttura e convenzioni dei diagrammi UML <sec:convenzioni_diagrammi>

Ogni gruppo di casi d'uso è corredato da un diagramma UML che ne sintetizza graficamente i confini del sistema, gli attori coinvolti e le relazioni tra le funzionalità. In particolare, vengono utilizzate le seguenti notazioni standard:
- *Confine del sistema* (riquadro): delimita l'ambito applicativo di *SmartDashboard*, separando le funzionalità interne dagli attori esterni;
- *Attori* (figure stilizzate): posti all'esterno del confine, indicano gli utenti o i sistemi che avviano o partecipano alle interazioni;
- *Relazione `<<include>>`*: indica un caso d'uso il cui comportamento è sempre incluso ed eseguito all'interno del caso d'uso base;
- *Relazione `<<extend>>`*: indica un comportamento opzionale o alternativo che estende il caso d'uso base al verificarsi di specifiche condizioni;
- *Collegamento agli `EC` - Error Cases*: ove presenti, gli scenari d'errore vengono richiamati nella descrizione testuale per mantenere chiari i casi limite.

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

==== UC1 — Autenticazione utente <uc1>

#figure(
  image("/src/shared/diagrammi/uc1_autenticazione.svg", width: 95%),
  caption: [UC1, UC1.1, UC1.2 — Autenticazione utente],
) <fig:uc1_autenticazione>

- *Attore principale*: Utente non autenticato
- *Pre-condizioni*:
  - L'Utente non è autenticato nel sistema e si trova nella pagina di accesso.
  - Per il completamento con successo dell'autenticazione, l'Utente dispone di un account registrato e attivo nella piattaforma.
- *Post-condizioni*:
  - Il sistema riconosce le credenziali e autentica l'Utente con il ruolo associato (*Visualizzatore*, *Creatore* o *Amministratore di Sistema*).
  - L'Utente accede alla propria area personale della web application.
- *Scenario principale*:
  1. L'Utente accede alla pagina di autenticazione della piattaforma.
  2. L'Utente inserisce il proprio identificativo (indirizzo email o nome utente).
  3. L'Utente inserisce la propria password.
  4. L'Utente conferma l'invio delle credenziali e il sistema avvia la sessione autenticata.
- *Scenari alternativi*:
  - L'account richiede la verifica tramite autenticazione a due fattori (@uc2).
- *Scenari di errore*:
  - @ec1 — Autenticazione non riuscita
  - @ec2 — Accesso con account sospeso
  - @ec3 — Sessione scaduta o token non valido
- *Inclusioni*:
  - @uc1_1
  - @uc1_2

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

==== UC2 — Autenticazione a due fattori (2FA) <uc2>

#figure(
  image("/src/shared/diagrammi/uc4_2fa.svg", width: 95%),
  caption: [UC2, UC3 — Autenticazione a due fattori (2FA)],
) <fig:uc2_2fa>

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
  - L'Utente richiede il re-invio del codice 2FA (@uc3).
- *Scenari di errore*:
  - @ec4 — Codice 2FA errato
  - @ec5 — Codice 2FA scaduto
- *Estensioni*:
  - @uc3

==== UC3 — Re-invio codice 2FA <uc3>

- *Attore principale*: Utente non autenticato
- *Pre-condizioni*:
  - L'Utente è in attesa di completare la verifica 2FA (@uc2).
- *Post-condizioni*:
  - Il sistema genera un nuovo codice 2FA invalidando il precedente e lo invia all'Utente.
- *Scenario principale*:
  1. L'Utente richiede il re-invio del codice di verifica.
  2. Il sistema genera un nuovo codice temporaneo e lo trasmette all'Utente.

==== UC4 — Impostazione prima password <uc4>

#figure(
  image("/src/shared/diagrammi/uc8_impostazione_password.svg", width: 92%),
  caption: [UC4, UC4.1, UC4.2 — Impostazione prima password],
) <fig:uc4_impostazione_password>

- *Attore principale*: Utente non autenticato
- *Pre-condizioni*:
  - L'Utente non è autenticato nel sistema.
  - L'Utente è stato registrato dall'Amministratore e ha ricevuto l'email con il link di attivazione/impostazione della prima password.
- *Post-condizioni*:
  - La password dell'Utente viene salvata in forma sicura e l'account risulta pronto per l'accesso.
- *Scenario principale*:
  1. L'Utente apre il link di impostazione password ricevuto via email.
  2. L'Utente inserisce la nuova password (@uc4_1).
  3. L'Utente reinserisce la password per conferma (@uc4_2).
  4. Il sistema verifica i criteri di sicurezza e salva la password associandola all'account.
- *Scenari di errore*:
  - @ec6 — Password non coincidenti
  - @ec7 — Password non conforme ai criteri di sicurezza
  - @ec8 — Link di impostazione/reimpostazione password scaduto
- *Inclusioni*:
  - @uc4_1
  - @uc4_2

===== UC4.1 — Inserimento nuova password <uc4_1>

- *Attore principale*: Utente non autenticato
- *Pre-condizioni*:
  - L'Utente ha aperto un link valido per l'impostazione della password.
- *Post-condizioni*:
  - Il sistema riceve la nuova password digitata dall'Utente.
- *Scenario principale*:
  1. L'Utente digita la nuova password scelta nell'apposito campo.

===== UC4.2 — Conferma nuova password <uc4_2>

- *Attore principale*: Utente non autenticato
- *Pre-condizioni*:
  - L'Utente ha inserito la nuova password (@uc4_1).
- *Post-condizioni*:
  - Il sistema riceve la password di conferma e ne verifica la corrispondenza con la nuova password.
- *Scenario principale*:
  1. L'Utente reinserisce la nuova password nel campo di conferma.

==== UC5 — Richiesta recupero password dimenticata <uc5>

#figure(
  image("/src/shared/diagrammi/uc9_recupero_password.svg", width: 94%),
  caption: [UC5, UC5.1 — Richiesta recupero password dimenticata],
) <fig:uc5_recupero_password>

- *Attore principale*: Utente non autenticato
- *Pre-condizioni*:
  - L'Utente non è autenticato nel sistema.
- *Post-condizioni*:
  - Il sistema genera un link temporaneo di reimpostazione e lo invia all'indirizzo email dell'Utente.
- *Scenario principale*:
  1. L'Utente seleziona l'opzione di recupero password dalla pagina di accesso.
  2. L'Utente inserisce l'indirizzo email associato al proprio account (@uc5_1).
  3. Il sistema verifica l'esistenza dell'account e invia l'email con il link di reimpostazione.
- *Scenari di errore*:
  - @ec6 — Email non associata ad alcun account
- *Inclusioni*:
  - @uc5_1

===== UC5.1 — Inserimento email per recupero <uc5_1>

- *Attore principale*: Utente non autenticato
- *Pre-condizioni*:
  - L'Utente ha avviato la procedura di recupero password.
- *Post-condizioni*:
  - Il sistema riceve l'indirizzo email specificato dall'Utente.
- *Scenario principale*:
  1. L'Utente inserisce il proprio indirizzo email nell'apposito campo.

==== UC6 — Reimpostazione password dimenticata <uc6>

#figure(
  image("/src/shared/diagrammi/uc11_reimpostazione_password.svg", width: 95%),
  caption: [UC6, UC6.1, UC6.2 — Reimpostazione password dimenticata],
) <fig:uc6_reimpostazione_password>

- *Attore principale*: Utente non autenticato
- *Pre-condizioni*:
  - L'Utente non è autenticato nel sistema.
  - L'Utente ha ricevuto l'email di reimpostazione password (@uc5_1).
- *Post-condizioni*:
  - La password dell'Utente viene reimpostata in forma sicura.
  - Il sistema registra l'evento nei log di audit.
- *Scenario principale*:
  1. L'Utente clicca sul link temporaneo di reimpostazione ricevuto via email.
  2. L'Utente inserisce la nuova password (@uc6_1).
  3. L'Utente inserisce la conferma della nuova password (@uc6_2).
  4. Il sistema verifica i criteri di sicurezza e aggiorna la password dell'account.
- *Scenari di errore*:
  - @ec7 — Password non coincidenti
  - @ec8 — Password non conforme ai criteri di sicurezza
  - @ec9 — Link di impostazione/reimpostazione password scaduto
- *Inclusioni*:
  - @uc6_1
  - @uc6_2

===== UC6.1 — Inserimento nuova password di ripristino <uc6_1>

- *Attore principale*: Utente non autenticato
- *Pre-condizioni*:
  - L'Utente ha aperto un link valido per la reimpostazione della password.
- *Post-condizioni*:
  - Il sistema riceve la nuova password inserita dall'Utente.
- *Scenario principale*:
  1. L'Utente digita la nuova password desiderata nell'apposito campo.

===== UC6.2 — Conferma nuova password di ripristino <uc6_2>

- *Attore principale*: Utente non autenticato
- *Pre-condizioni*:
  - L'Utente ha inserito la nuova password (@uc6_1).
- *Post-condizioni*:
  - Il sistema riceve la conferma e ne verifica la corrispondenza con la nuova password.
- *Scenario principale*:
  1. L'Utente reinserisce la nuova password nel campo di conferma.

=== Attore principale — Utente autenticato <sec:uc_utente_autenticato>

L'utente autenticato è chiunque abbia eseguito con successo l'accesso alla piattaforma *SmartDashboard* e disponga di una sessione attiva. Corrisponde alla generalizzazione dei ruoli *Visualizzatore*, *Creatore* e *Amministratore di Sistema* per le funzionalità comuni di gestione sessione, profilo e interfaccia.

==== UC7 — Modifica password <uc7>

#figure(
  image("/src/shared/diagrammi/uc17_modifica_password.svg", width: 95%),
  caption: [UC7, UC7.1, UC7.2, UC7.3 — Modifica password],
) <fig:uc7_modifica_password>

- *Attore principale*: Utente autenticato
- *Pre-condizioni*:
  - L'Utente è autenticato nel sistema.
- *Post-condizioni*:
  - La password dell'Utente viene aggiornata al nuovo valore specificato.
- *Scenario principale*:
  1. L'Utente accede alla sezione del proprio profilo e avvia la modifica della password.
  2. L'Utente inserisce la vecchia password (@uc7_1).
  3. L'Utente inserisce la nuova password (@uc7_2) e la relativa conferma (@uc7_3).
  4. Il sistema verifica la vecchia password, controlla la validità della nuova e salva l'aggiornamento.
- *Scenari di errore*:
  - @ec10 — Vecchia password non corretta
  - @ec7 — Password non coincidenti
  - @ec8 — Password non conforme ai criteri di sicurezza
- *Inclusioni*:
  - @uc7_1
  - @uc7_2
  - @uc7_3

===== UC7.1 — Inserimento vecchia password <uc7_1>

- *Attore principale*: Utente autenticato
- *Pre-condizioni*:
  - L'Utente è autenticato nel sistema.
- *Post-condizioni*:
  - Il sistema riceve la password attuale inserita dall'Utente per la verifica.
- *Scenario principale*:
  1. L'Utente digita la propria password attuale nell'apposito campo.

===== UC7.2 — Inserimento nuova password <uc7_2>

- *Attore principale*: Utente autenticato
- *Pre-condizioni*:
  - L'Utente è autenticato nel sistema e ha avviato la modifica della password (@uc7).
- *Post-condizioni*:
  - Il sistema riceve la nuova password inserita dall'Utente.
- *Scenario principale*:
  1. L'Utente digita la nuova password desiderata nell'apposito campo.

===== UC7.3 — Conferma nuova password <uc7_3>

- *Attore principale*: Utente autenticato
- *Pre-condizioni*:
  - L'Utente ha inserito la nuova password (@uc7_2).
- *Post-condizioni*:
  - Il sistema riceve la conferma e ne verifica la corrispondenza con la nuova password.
- *Scenario principale*:
  1. L'Utente reinserisce la nuova password nel campo di conferma.

==== UC8 — Disconnessione (Logout) <uc8>

#figure(
  image("/src/shared/diagrammi/uc16_uc20_profilo.svg", width: 92%),
  caption: [UC8, UC9, UC10 — Gestione sessione, profilo e tema dell'interfaccia],
) <fig:uc8_uc10_profilo>

- *Attore principale*: Utente autenticato
- *Pre-condizioni*:
  - L'Utente è autenticato nel sistema.
- *Post-condizioni*:
  - Il sistema invalida la sessione corrente e disconnette l'Utente.
  - L'Utente viene reindirizzato alla pagina di autenticazione.
- *Scenario principale*:
  1. L'Utente seleziona il comando di disconnessione dall'interfaccia della web application.
  2. Il sistema termina la sessione utente lato server e rimuove i token di accesso attivi.

==== UC9 — Visualizzazione profilo utente <uc9>

- *Attore principale*: Utente autenticato
- *Pre-condizioni*:
  - L'Utente è autenticato nel sistema.
- *Post-condizioni*:
  - Il sistema mostra i dati del profilo dell'Utente, il ruolo assegnato (*Visualizzatore*, *Creatore* o *Amministratore*) e le preferenze salvate.
- *Scenario principale*:
  1. L'Utente accede alla pagina del proprio profilo personale.
  2. Il sistema recupera e visualizza le informazioni associate all'account.

==== UC10 — Selezione tema dell'interfaccia (Chiaro/Scuro) <uc10>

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

==== UC11 — Consultazione lista delle dashboard accessibili <uc11>

#figure(
  image("/src/shared/diagrammi/uc21_uc25_lista_dashboard.svg", width: 95%),
  caption: [UC11, UC12, UC12.1, UC12.2, UC12.3, UC13, UC14, UC15 — Consultazione e gestione della lista dashboard],
) <fig:uc11_uc15_lista_dashboard>

- *Attore principale*: Visualizzatore
- *Pre-condizioni*:
  - L'Utente è autenticato nel sistema con ruolo *Visualizzatore*, *Creatore* o *Amministratore di Sistema*.
- *Post-condizioni*:
  - Il sistema mostra l'elenco aggiornato delle dashboard salvate accessibili all'Utente.
- *Scenario principale*:
  1. L'Utente accede alla sezione principale dedicata all'elenco delle dashboard.
  2. Il sistema recupera dal server le dashboard visibili per il profilo dell'Utente e le visualizza in elenco (@uc12).
- *Scenari alternativi*:
  - L'Utente filtra l'elenco tramite ricerca per titolo (@uc13).
  - L'Utente modifica il criterio di ordinamento dell'elenco (@uc14).
  - Non sono presenti dashboard salvate o accessibili all'Utente (@uc15).
- *Inclusioni*:
  - @uc12
- *Estensioni*:
  - @uc13
  - @uc14
  - @uc15

==== UC12 — Visualizzazione singola dashboard in lista <uc12>

- *Attore principale*: Visualizzatore
- *Pre-condizioni*:
  - L'Utente sta consultando l'elenco delle dashboard accessibili (@uc11).
  - È disponibile almeno una dashboard visibile per l'Utente.
- *Post-condizioni*:
  - L'Utente visualizza le informazioni sintetiche identificative della singola dashboard nell'elenco.
- *Scenario principale*:
  1. Il sistema renderizza l'elemento riepilogativo della dashboard mostrando il titolo (@uc12_1), la data di ultimo aggiornamento (@uc12_2) e il numero di widget contenuti (@uc12_3).
- *Inclusioni*:
  - @uc12_1
  - @uc12_2
  - @uc12_3

===== UC12.1 — Visualizzazione titolo dashboard <uc12_1>

- *Attore principale*: Visualizzatore
- *Pre-condizioni*:
  - La dashboard è presente nell'elenco delle dashboard accessibili.
- *Post-condizioni*:
  - Il sistema mostra il nome identificativo assegnato alla dashboard.
- *Scenario principale*:
  1. Il sistema visualizza il titolo della dashboard all'interno della scheda o riga dell'elenco.

===== UC12.2 — Visualizzazione data ultimo aggiornamento <uc12_2>

- *Attore principale*: Visualizzatore
- *Pre-condizioni*:
  - La dashboard è presente nell'elenco delle dashboard accessibili.
- *Post-condizioni*:
  - Il sistema mostra data e ora dell'ultima modifica salvata per la dashboard.
- *Scenario principale*:
  1. Il sistema visualizza il riferimento temporale dell'ultimo salvataggio della dashboard.

===== UC12.3 — Visualizzazione numero widget contenuti <uc12_3>

- *Attore principale*: Visualizzatore
- *Pre-condizioni*:
  - La dashboard è presente nell'elenco delle dashboard accessibili.
- *Post-condizioni*:
  - Il sistema mostra il conteggio totale dei widget configurati nella dashboard.
- *Scenario principale*:
  1. Il sistema visualizza il numero di widget presenti all'interno della dashboard.

==== UC13 — Ricerca dashboard per titolo <uc13>

- *Attore principale*: Visualizzatore
- *Pre-condizioni*:
  - L'Utente sta consultando l'elenco delle dashboard accessibili (@uc11).
- *Post-condizioni*:
  - L'elenco visualizzato viene filtrato mostrando esclusivamente le dashboard il cui titolo corrisponde ai criteri inseriti.
- *Scenario principale*:
  1. L'Utente digita una parola chiave o una sottostringa nell'apposito campo di ricerca.
  2. Il sistema aggiorna dinamicamente l'elenco mostrando solo le dashboard pertinenti.

==== UC14 — Ordinamento lista dashboard <uc14>

- *Attore principale*: Visualizzatore
- *Pre-condizioni*:
  - L'Utente sta consultando l'elenco delle dashboard accessibili (@uc11).
- *Post-condizioni*:
  - L'elenco delle dashboard viene riordinato secondo il criterio selezionato dall'Utente.
- *Scenario principale*:
  1. L'Utente seleziona il criterio di ordinamento desiderato (ordine alfabetico per titolo oppure ordine cronologico per data di ultimo aggiornamento).
  2. Il sistema ridispone gli elementi dell'elenco coerentemente con l'ordinamento scelto.

==== UC15 — Visualizzazione stato lista dashboard vuota <uc15>

- *Attore principale*: Visualizzatore
- *Pre-condizioni*:
  - L'Utente accede all'elenco delle dashboard (@uc11) ma non esistono ancora dashboard salvate o associate al proprio profilo.
- *Post-condizioni*:
  - Il sistema mostra una schermata informativa che segnala l'assenza di dashboard disponibili.
- *Scenario principale*:
  1. Il sistema verifica l'assenza di dashboard visibili per l'Utente.
  2. L'Utente visualizza un messaggio informativo dedicato allo stato vuoto.

==== UC16 — Visualizzazione dashboard in modalità consultazione <uc16>

#figure(
  image("/src/shared/diagrammi/uc26_uc28_uc38_consultazione_dashboard.svg", width: 95%),
  caption: [UC16, UC17, UC18 — Visualizzazione e aggiornamento manuale della dashboard],
) <fig:uc16_uc18_consultazione_dashboard>

- *Attore principale*: Visualizzatore
- *Pre-condizioni*:
  - L'Utente è autenticato nel sistema e ha selezionato una dashboard dall'elenco (@uc11).
- *Post-condizioni*:
  - Il sistema renderizza la dashboard in modalità di sola lettura con tutti i widget configurati popolati dai dati del Data Warehouse#super[G].
- *Scenario principale*:
  1. L'Utente seleziona una dashboard dall'elenco per aprirla.
  2. Il sistema carica il layout della dashboard e interroga le API backend per ottenere i dati aggiornati di ciascun widget (vendite, margini, spedizioni, stato magazzino).
  3. L'Utente visualizza la dashboard completa in sola lettura.
- *Scenari alternativi*:
  - L'Utente consulta la dashboard da un dispositivo mobile (@uc17).
  - L'Utente richiede l'aggiornamento manuale dei dati (@uc18).
- *Scenari di errore*:
  - @uc27 — Errore caricamento dati di un widget
- *Estensioni*:
  - @uc17
  - @uc18

==== UC17 — Consultazione dashboard da dispositivo mobile <uc17>

- *Attore principale*: Visualizzatore
- *Pre-condizioni*:
  - L'Utente accede alla piattaforma tramite browser di uno smartphone o tablet ed è autenticato nel sistema.
- *Post-condizioni*:
  - Il sistema presenta l'interfaccia mobile adattiva in sola lettura ottimizzata per schermi ridotti.
- *Scenario principale*:
  1. L'Utente apre una dashboard salvata dal proprio dispositivo mobile (@uc16).
  2. Il sistema adatta automaticamente la disposizione dei widget in un layout verticale *responsive* ottimizzato per la consultazione da mobile.

==== UC18 — Aggiornamento manuale dati dashboard (Refresh) <uc18>

- *Attore principale*: Visualizzatore
- *Pre-condizioni*:
  - L'Utente sta consultando una dashboard (@uc16).
- *Post-condizioni*:
  - Tutti i widget della dashboard vengono ricaricati con i dati più recenti presenti nel Data Warehouse#super[G].
- *Scenario principale*:
  1. L'Utente seleziona il comando di aggiornamento manuale (*Refresh*) nella barra degli strumenti della dashboard.
  2. Il sistema invia una nuova richiesta di interrogazione per tutti i widget attivi e aggiorna le visualizzazioni.

==== UC19 — Visualizzazione widget Scheda KPI <uc19>

#figure(
  image("/src/shared/diagrammi/uc29_uc32_widget_kpi_grafici.svg", width: 95%),
  caption: [UC19, UC19.1, UC19.2, UC20, UC20.1, UC21, UC21.1 — Visualizzazione widget KPI e grafici standard],
) <fig:uc19_uc21_widget_kpi_grafici>

- *Attore principale*: Visualizzatore
- *Pre-condizioni*:
  - L'Utente sta consultando una dashboard (@uc16) contenente almeno un widget di tipo *Scheda KPI*.
- *Post-condizioni*:
  - L'Utente visualizza l'indicatore sintetico di prestazione e, qualora abilitato sul widget, lo scostamento rispetto al periodo precedente.
- *Scenario principale*:
  1. Il sistema renderizza il widget *Scheda KPI* mostrando il titolo dell'indicatore e il valore sintetico principale (@uc19_1).
- *Scenari alternativi*:
  - Se il confronto temporale è abilitato sulla scheda KPI, il sistema mostra anche lo scostamento rispetto al periodo precedente (@uc19_2).
- *Inclusioni*:
  - @uc19_1
- *Estensioni*:
  - @uc19_2

===== UC19.1 — Visualizzazione valore sintetico KPI <uc19_1>

- *Attore principale*: Visualizzatore
- *Pre-condizioni*:
  - Il widget *Scheda KPI* ha caricato correttamente i dati dal Data Warehouse#super[G].
- *Post-condizioni*:
  - Il sistema mostra il valore aggregato formattato secondo l'unità di misura configurata (es. valuta, quantità, giorni).
- *Scenario principale*:
  1. Il sistema visualizza in evidenza il valore numerico sintetico dell'indicatore (es. fatturato totale, ordini evasi, tempi medi di consegna).

===== UC19.2 — Visualizzazione variazione rispetto al periodo precedente <uc19_2>

- *Attore principale*: Visualizzatore
- *Pre-condizioni*:
  - Il widget *Scheda KPI* (@uc19) ha il confronto temporale abilitato e dispone dei dati del periodo di riferimento.
- *Post-condizioni*:
  - Il sistema mostra lo scostamento percentuale positivo o negativo rispetto al periodo precedente.
- *Scenario principale*:
  1. Il sistema visualizza la variazione percentuale corredata da un indicatore visivo di tendenza (crescita o calo).

==== UC20 — Visualizzazione widget Grafico a barre o a linee <uc20>

- *Attore principale*: Visualizzatore
- *Pre-condizioni*:
  - L'Utente sta consultando una dashboard (@uc16) contenente almeno un widget di tipo *Grafico a barre* o *Grafico a linee*.
- *Post-condizioni*:
  - L'Utente visualizza il confronto tra categorie o l'andamento temporale di una o più serie di dati (es. fatturato mensile, tempi di percorrenza) mediante barre proporzionali o linee tracciate sugli assi configurati.
- *Scenario principale*:
  1. Il sistema renderizza il grafico a barre o a linee con assi, etichette e serie configurate.
- *Scenari alternativi*:
  - L'Utente ispeziona i valori puntuali delle singole barre o dei punti lungo la serie tramite tooltip (@uc20_1).
- *Estensioni*:
  - @uc20_1

===== UC20.1 — Ispezione valori o punti temporali tramite tooltip <uc20_1>

- *Attore principale*: Visualizzatore
- *Pre-condizioni*:
  - Un widget *Grafico a barre o a linee* (@uc20) è visualizzato nella dashboard.
- *Post-condizioni*:
  - Il sistema mostra un riquadro informativo (*tooltip*) contenente la categoria o l'istante temporale e il valore numerico esatto della barra o del punto selezionato.
- *Scenario principale*:
  1. L'Utente posiziona il puntatore (o tocca da dispositivo mobile) su una barra o in corrispondenza di un punto lungo la linea del grafico.
  2. Il sistema visualizza il tooltip con il riferimento (categoria o istante temporale) e i relativi dettagli numerici.

==== UC21 — Visualizzazione widget Grafico a torta <uc21>

- *Attore principale*: Visualizzatore
- *Pre-condizioni*:
  - L'Utente sta consultando una dashboard (@uc16) contenente almeno un widget di tipo *Grafico a torta* (o ad anello).
- *Post-condizioni*:
  - L'Utente visualizza la ripartizione percentuale di una misura suddivisa per categorie.
- *Scenario principale*:
  1. Il sistema renderizza il grafico a torta suddividendo il totale in settori proporzionali ai valori di ciascuna categoria.
  2. L'Utente consulta la legenda e le quote percentuali associate (@uc21_1).
- *Inclusioni*:
  - @uc21_1

===== UC21.1 — Visualizzazione legenda e percentuali <uc21_1>

- *Attore principale*: Visualizzatore
- *Pre-condizioni*:
  - Un widget *Grafico a torta* (@uc21) è visualizzato nella dashboard.
- *Post-condizioni*:
  - L'Utente legge le associazioni tra colori, etichette di categoria e relativo peso percentuale.
- *Scenario principale*:
  1. Il sistema mostra la legenda del grafico e le percentuali (o i valori al passaggio del cursore) per ogni settore.

==== UC22 — Visualizzazione widget Indicatore a quadrante (Gauge) <uc22>

#figure(
  image("/src/shared/diagrammi/uc33_uc37_widget_avanzati.svg", width: 95%),
  caption: [UC22, UC23, UC23.1, UC23.2, UC24, UC24.1, UC25, UC25.1, UC26, UC27 — Visualizzazione widget avanzati e modalità focus],
) <fig:uc22_uc27_widget_avanzati>

- *Attore principale*: Visualizzatore
- *Pre-condizioni*:
  - L'Utente sta consultando una dashboard (@uc16) contenente almeno un widget di tipo *Indicatore a quadrante (Gauge)*.
- *Post-condizioni*:
  - L'Utente visualizza il grado di raggiungimento di un valore target rispetto alle soglie configurate.
- *Scenario principale*:
  1. Il sistema renderizza l'indicatore a quadrante mostrando il valore attuale, l'intervallo di riferimento e le fasce di soglia.

==== UC23 — Visualizzazione widget Tabella standard <uc23>

- *Attore principale*: Visualizzatore
- *Pre-condizioni*:
  - L'Utente sta consultando una dashboard (@uc16) contenente almeno un widget di tipo *Tabella standard*.
- *Post-condizioni*:
  - L'Utente visualizza i dati analitici organizzati in righe e colonne.
- *Scenario principale*:
  1. Il sistema renderizza la tabella con intestazioni di colonna e record restituiti dal Data Warehouse#super[G].
- *Scenari alternativi*:
  - L'Utente ordina i record cliccando sull'intestazione di una colonna (@uc23_1).
  - L'Utente naviga tra le pagine dei record restituiti nella tabella (@uc23_2).
- *Estensioni*:
  - @uc23_1
  - @uc23_2

===== UC23.1 — Ordinamento colonne tabella <uc23_1>

- *Attore principale*: Visualizzatore
- *Pre-condizioni*:
  - Un widget *Tabella standard* (@uc23) è visualizzato nella dashboard.
- *Post-condizioni*:
  - Le righe della tabella vengono ordinate in senso crescente o decrescente rispetto alla colonna selezionata.
- *Scenario principale*:
  1. L'Utente clicca sull'intestazione della colonna desiderata.
  2. Il sistema riordina i record visualizzati alternando l'ordinamento ascendente e discendente.

===== UC23.2 — Paginazione tabella <uc23_2>

- *Attore principale*: Visualizzatore
- *Pre-condizioni*:
  - Un widget *Tabella standard* (@uc23) contiene un numero di record superiore al limite visualizzabile in una singola pagina.
- *Post-condizioni*:
  - Il sistema visualizza la pagina di record richiesta dall'Utente.
- *Scenario principale*:
  1. L'Utente utilizza i controlli di paginazione in calce alla tabella per spostarsi alla pagina successiva, precedente o specifica.
  2. Il sistema aggiorna il sottoinsieme di righe visualizzate.

==== UC24 — Visualizzazione widget Tabella pivot <uc24>

- *Attore principale*: Visualizzatore
- *Pre-condizioni*:
  - L'Utente sta consultando una dashboard (@uc16) contenente almeno un widget di tipo *Tabella pivot*.
- *Post-condizioni*:
  - L'Utente visualizza una matrice multidimensionale con aggregazioni incrociate su righe, colonne e totali.
- *Scenario principale*:
  1. Il sistema renderizza la tabella pivot calcolando i valori aggregati all'incrocio delle dimensioni configurate.
- *Scenari alternativi*:
  - L'Utente espande o comprime i raggruppamenti gerarchici della tabella pivot (@uc24_1).
- *Estensioni*:
  - @uc24_1

===== UC24.1 — Espansione e compressione livelli pivot <uc24_1>

- *Attore principale*: Visualizzatore
- *Pre-condizioni*:
  - Un widget *Tabella pivot* (@uc24) con dimensioni gerarchiche è visualizzato nella dashboard.
- *Post-condizioni*:
  - Il livello di dettaglio delle righe o colonne della tabella pivot viene espanso o compresso.
- *Scenario principale*:
  1. L'Utente clicca sul controllo di espansione/compressione accanto a un raggruppamento gerarchico.
  2. Il sistema mostra o nasconde i sottolivelli corrispondenti ricalcolando la vista.

==== UC25 — Visualizzazione widget Mappa geografica <uc25>

- *Attore principale*: Visualizzatore
- *Pre-condizioni*:
  - L'Utente sta consultando una dashboard (@uc16) contenente almeno un widget di tipo *Mappa geografica*.
- *Post-condizioni*:
  - L'Utente visualizza la distribuzione territoriale delle metriche (regioni, province o aree di consegna) su mappa interattiva.
- *Scenario principale*:
  1. Il sistema renderizza la mappa geografica colorando o marcando le aree territoriali in base all'intensità della metrica.
- *Scenari alternativi*:
  - L'Utente ispeziona i valori associati a una specifica area territoriale (@uc25_1).
- *Estensioni*:
  - @uc25_1

===== UC25.1 — Ispezione area geografica su mappa <uc25_1>

- *Attore principale*: Visualizzatore
- *Pre-condizioni*:
  - Un widget *Mappa geografica* (@uc25) è visualizzato nella dashboard.
- *Post-condizioni*:
  - Il sistema mostra il nome dell'area territoriale e il valore numerico della metrica corrispondente.
- *Scenario principale*:
  1. L'Utente posiziona il cursore o seleziona una regione, provincia o punto di consegna sulla mappa.
  2. Il sistema visualizza il tooltip con i dettagli dell'area selezionata.

==== UC26 — Visualizzazione widget a schermo intero (Focus) <uc26>

- *Attore principale*: Visualizzatore
- *Pre-condizioni*:
  - L'Utente sta consultando una dashboard (@uc16) contenente almeno un widget.
- *Post-condizioni*:
  - Il widget selezionato viene ingrandito temporaneamente a tutto schermo per agevolarne l'analisi dettagliata.
- *Scenario principale*:
  1. L'Utente seleziona il comando di espansione a schermo intero (*Focus*) sull'intestazione di un widget.
  2. Il sistema apre il widget in modalità modale a tutto schermo mantenendone l'interattività.
  3. L'Utente può chiudere la vista *Focus* per tornare alla griglia completa della dashboard.

==== UC27 — Errore caricamento dati di un widget <uc27>

- *Attore principale*: Visualizzatore
- *Pre-condizioni*:
  - L'Utente sta consultando una dashboard (@uc16) e l'interrogazione ai dati di uno specifico widget fallisce o va in timeout.
- *Post-condizioni*:
  - Il sistema mostra un messaggio di errore circoscritto esclusivamente al widget interessato, garantendo la normale fruizione di tutti gli altri widget della dashboard (@uc16).
- *Scenario principale*:
  1. Il backend rileva un errore o un timeout durante l'esecuzione della query per un singolo widget della dashboard.
  2. Il sistema visualizza un avviso informativo all'interno del riquadro del widget fallito senza bloccare il caricamento del resto della dashboard.

==== UC28 — Applicazione filtri trasversali alla dashboard <uc28>

#figure(
  image("/src/shared/diagrammi/uc39_41_filtri_intervallo.svg", width: 95%),
  caption: [UC28, UC29 — Applicazione di filtri trasversali alla dashboard],
) <fig:uc28_uc29_filtri>

- *Attore principale*: Visualizzatore
- *Pre-condizioni*:
  - L'Utente sta consultando una dashboard (@uc16).
- *Post-condizioni*:
  - Tutti i widget compatibili della dashboard vengono aggiornati dinamicamente
    in base ai criteri di filtro selezionati; eventuali widget non compatibili vengono gestiti secondo quanto previsto in @uc33.
- *Scenario principale*:
  1. L'Utente interagisce con la barra dei filtri globali della dashboard, che espone esclusivamente i criteri ricavati dinamicamente dai metadati dei dati disponibili nella dashboard.
  2. L'Utente imposta uno o più criteri di filtraggio (es. temporale @uc29 o dimensionale @uc31).
  3. Il sistema propaga i filtri in modo selettivo ai soli widget compatibili e ne aggiorna le visualizzazioni.
- *Estensioni*:
  - @uc29 — Filtro trasversale per intervallo o granularità temporale
  - @uc31 — Filtro trasversale dinamico su dimensione o attributo disponibile
  - @uc32 — Adattamento dei widget a filtri non compatibili con i propri dati

==== UC29 — Filtro trasversale per intervallo o granularità temporale <uc29>

- *Attore principale*: Visualizzatore
- *Pre-condizioni*:
  - L'Utente sta consultando una dashboard (@uc16) e intende filtrarne i dati
    per periodo tramite la barra dei filtri globali (@uc28).
- *Post-condizioni*:
  - Tutti i widget compatibili della dashboard mostrano esclusivamente i dati
    relativi all'intervallo o alla selezione temporale impostata.
- *Scenario principale*:
  1. L'Utente apre il selettore temporale nella barra dei filtri della dashboard, che si adatta alla granularità temporale esposta dal dataset (es. intervallo date `da/a` oppure selezione di *Anno*, *Mese* o periodo).
  2. L'Utente sceglie un periodo predefinito oppure specifica un intervallo o i valori temporali di interesse coerenti con la granularità disponibile.
  3. Il sistema applica il filtro temporale e aggiorna i widget compatibili della dashboard.
- *Scenari di errore*:
  - @ec11 — Intervallo temporale non valido
- *Estensioni*:
  - @uc36 — Nessun dato disponibile per i filtri selezionati

==== UC30 — Filtro trasversale dinamico su dimensione o attributo disponibile <uc30>

#figure(
  image("/src/shared/diagrammi/uc42_44_filtri_dimensionali.svg", width: 95%),
  caption: [UC30, UC31, UC32, UC36 — Filtri trasversali dimensionali e contestuali],
) <fig:uc30_32_filtri_dimensionali>

- *Attore principale*: Visualizzatore
- *Pre-condizioni*:
  - L'Utente sta consultando una dashboard (@uc16).
  - La barra dei filtri globali espone le dimensioni e gli attributi rilevati automaticamente dai metadati dei widget della dashboard (es. *Canale*, *Mercato*, *Categoria articolo*, *Area*).
- *Post-condizioni*:
  - Tutti i widget compatibili della dashboard mostrano esclusivamente i dati relativi ai valori selezionati per la dimensione filtrata; eventuali widget non compatibili vengono gestiti secondo @uc32.
- *Scenario principale*:
  1. L'Utente seleziona nella barra dei filtri globali una dimensione o un attributo disponibile tra quelli ricavati dinamicamente dai metadati della dashboard.
  2. L'Utente sceglie uno o più valori disponibili per tale dimensione (inclusi eventuali valori non classificati come *N/D*).
  3. Il sistema propaga il criterio in modo selettivo ai widget che includono la dimensione nei propri dati e aggiorna le relative visualizzazioni.
- *Estensioni*:
  - @uc32 — Adattamento dei widget a filtri non compatibili con i propri dati
  - @uc36 — Nessun dato disponibile per i filtri selezionati

==== UC31 — Filtro contestuale locale su singolo widget <uc31>

- *Attore principale*: Visualizzatore
- *Pre-condizioni*:
  - L'Utente sta consultando una dashboard (@uc16) contenente almeno un widget dotato di controlli di filtro locale, soglie sui valori o selettore dinamico di dimensione/misura esposta dal widget stesso.
- *Post-condizioni*:
  - Il singolo widget selezionato aggiorna la propria visualizzazione in base ai criteri o alla dimensione locale impostata, lasciando inalterati tutti gli altri widget della dashboard.
- *Scenario principale*:
  1. L'Utente individua su uno specifico widget i controlli locali disponibili (es. selettore dinamico di dimensione, filtro su attributi propri del widget o soglie sulle metriche).
  2. L'Utente imposta i criteri o seleziona la dimensione/valori di interesse direttamente sul widget.
  3. Il sistema interroga il Data Warehouse#super[G] limitatamente ai dati del widget selezionato e ne aggiorna la visualizzazione senza impattare il resto della dashboard.
- *Estensioni*:
  - @uc36 — Nessun dato disponibile per i filtri selezionati

==== UC32 — Adattamento dei widget a filtri non compatibili con i propri dati <uc32>

- *Attore principale*: Visualizzatore
- *Pre-condizioni*:
  - L'Utente sta consultando una dashboard (@uc16) eterogenea in cui i widget si basano su sorgenti o schemi dati differenti.
  - È stato applicato un filtro trasversale (@uc28 o @uc30) su una dimensione o attributo non presente nei dati di uno o più widget.
- *Post-condizioni*:
  - I widget compatibili mostrano i dati filtrati secondo il criterio selezionato.
  - I widget non compatibili mantengono inalterata la propria visualizzazione ignorando il criterio non applicabile, accompagnati da un indicatore visivo che segnala la non applicabilità del filtro.
- *Scenario principale*:
  1. Il sistema verifica, per ciascun widget della dashboard, la presenza della dimensione o del campo filtrato nei rispettivi metadati.
  2. Per i widget che espongono la dimensione, il sistema applica il filtro e aggiorna i dati visualizzati.
  3. Per i widget privi della dimensione filtrata, il sistema mantiene la visualizzazione corrente e mostra un'indicazione visiva che segnala che il filtro trasversale non è applicabile a quel widget.

==== UC33 — Combinazione multipla di filtri trasversali <uc33>

#figure(
  image("/src/shared/diagrammi/uc45_47_gestione_filtri.svg", width: 95%),
  caption: [UC33, UC34, UC35, UC36 — Combinazione e gestione filtri attivi],
) <fig:uc33_36_gestione_filtri>

- *Attore principale*: Visualizzatore
- *Pre-condizioni*:
  - L'Utente sta consultando una dashboard (@uc16).
- *Post-condizioni*:
  - Tutti i criteri di filtro vengono applicati simultaneamente in intersezione logica sui rispettivi widget compatibili; ogni widget mostra esclusivamente i dati che soddisfano congiuntamente i filtri attivi ad esso applicabili.
- *Scenario principale*:
  1. L'Utente imposta più criteri di filtro combinati, integrando filtri temporali adattivi (@uc29), filtri dimensionali dinamici (@uc30) ed eventuali filtri contestuali locali sui singoli widget (@uc31).
  2. Il sistema valuta la compatibilità di ciascun filtro con i metadati dei singoli widget, combina i criteri in intersezione logica ed esegue le interrogazioni verso il Data Warehouse#super[G].
  3. Il sistema aggiorna i widget della dashboard con i dati risultanti dall'intersezione dei filtri applicabili.
- *Scenari di errore*:
  - @ec11 — Intervallo temporale non valido
- *Estensioni*:
  - @uc32 — Adattamento dei widget a filtri non compatibili con i propri dati
  - @uc36 — Nessun dato disponibile per i filtri selezionati

==== UC34 — Rimozione singolo filtro trasversale <uc34>

- *Attore principale*: Visualizzatore
- *Pre-condizioni*:
  - L'Utente sta consultando una dashboard (@uc16) su cui è attivo almeno un filtro trasversale.
- *Post-condizioni*:
  - Il singolo criterio di filtro rimosso viene riportato al valore predefinito; gli altri filtri eventualmente attivi restano invariati e tutti i widget compatibili vengono ricalcolati di conseguenza.
- *Scenario principale*:
  1. L'Utente individua nella barra dei filtri il criterio singolo da disattivare.
  2. L'Utente rimuove o deseleziona il singolo filtro mantenendo invariati gli altri criteri attivi.
  3. Il sistema aggiorna i widget della dashboard applicando esclusivamente i filtri ancora attivi.

==== UC35 — Reset completo dei filtri trasversali <uc35>

- *Attore principale*: Visualizzatore
- *Pre-condizioni*:
  - L'Utente sta consultando una dashboard (@uc16) con uno o più filtri trasversali modificati rispetto ai valori predefiniti.
- *Post-condizioni*:
  - Tutti i filtri trasversali vengono ripristinati ai rispettivi valori predefiniti e tutti i widget si aggiornano di conseguenza.
- *Scenario principale*:
  1. L'Utente seleziona il comando di ripristino completo dei filtri nella barra dei filtri globali.
  2. Il sistema reimposta simultaneamente tutti i filtri ai valori predefiniti della dashboard.
  3. Il sistema aggiorna tutti i widget della dashboard.

==== UC36 — Nessun dato disponibile per i filtri selezionati <uc36>

- *Attore principale*: Visualizzatore
- *Pre-condizioni*:
  - L'Utente ha applicato uno o più filtri temporali, dimensionali o locali (@uc29, @uc30, @uc31, @uc33 o @uc57).
  - I criteri selezionati non restituiscono alcun record dal Data Warehouse#super[G] nei widget interessati.
- *Post-condizioni*:
  - Il sistema mostra uno stato informativo nei widget privi di risultati senza generare errori bloccanti.
  - La barra dei filtri e i selettori locali restano attivi per consentire modifiche.
- *Scenario principale*:
  1. Il sistema interroga il Data Warehouse#super[G] con i filtri selezionati e rileva l'assenza di record corrispondenti per uno o più widget compatibili.
  2. Il sistema mostra nei widget interessati un messaggio informativo che segnala l'assenza di dati per i criteri selezionati.
  3. L'Utente può modificare o rimuovere i filtri applicati.

==== UC37 — Esplorazione dei dati tramite drill-down <uc37>

#figure(
  image("/src/shared/diagrammi/uc49_50_drill_down_up.svg", width: 95%),
  caption: [UC37, UC38 — Esplorazione dati tramite drill-down e drill-up],
) <fig:uc37_38_drill_down_up>

- *Attore principale*: Visualizzatore
- *Pre-condizioni*:
  - L'Utente sta consultando una dashboard (@uc26) contenente almeno un widget associato a una o più gerarchie dimensionali dichiarate nei metadati del Data Warehouse#super[G] (es. *Anno* → *Mese*, *Linea* → *Settore* → *Famiglia* → *Sottofamiglia* → *Articolo*, *Canale* → *Mercato*, *Paese* → *Regione* → *Provincia* → *Punto consegna*).
- *Post-condizioni*:
  - Il widget mostra i dati al livello di dettaglio gerarchico immediatamente inferiore definito nei metadati per l'elemento selezionato; il sistema rende visibile il percorso gerarchico corrente per consentire la successiva risalita (@uc38).
- *Scenario principale*:
  1. L'Utente interagisce con un elemento di un widget (es. barra di un grafico, riga di una tabella pivot o area su mappa).
  2. Il sistema legge la gerarchia dichiarata nei metadati del widget, individua il livello gerarchico successivo associato all'elemento e interroga il Data Warehouse#super[G] per i dati di dettaglio.
  3. Il widget si aggiorna mostrando i valori al livello gerarchico inferiore.

==== UC38 — Risalita gerarchica tramite drill-up <uc38>

- *Attore principale*: Visualizzatore
- *Pre-condizioni*:
  - L'Utente ha precedentemente eseguito almeno un'operazione di drill-down (@uc37) su un widget della dashboard corrente.
- *Post-condizioni*:
  - Il widget torna a visualizzare il livello di aggregazione gerarchica precedente secondo la gerarchia dichiarata nei metadati.
- *Scenario principale*:
  1. L'Utente seleziona il controllo di risalita nel widget (es. pulsante *Drill-up* o livello superiore nel percorso di navigazione).
  2. Il sistema recupera dai metadati il livello gerarchico superiore e interroga i relativi dati aggregati.
  3. Il widget si aggiorna ripristinando la vista al livello di aggregazione precedente.

==== UC39 — Esportazione dashboard in PDF <uc39>

#figure(
  image("/src/shared/diagrammi/uc51_54_esportazione.svg", width: 95%),
  caption: [UC39, UC40, UC41— Esportazione contenuti e dati],
) <fig:uc39_41_esportazione>

- *Attore principale*: Visualizzatore
- *Pre-condizioni*:
  - L'Utente sta consultando una dashboard (@uc16).
- *Post-condizioni*:
  - Il sistema genera un file `.pdf` che preserva layout, widget e stato dei filtri della dashboard corrente e ne avvia il download sul dispositivo dell'utente.
- *Scenario principale*:
  1. L'Utente seleziona l'opzione di esportazione *PDF* nella barra superiore della dashboard.
  2. Il sistema elabora la vista corrente della dashboard, comprensiva di layout, visualizzazioni e filtri attivi.
  3. Il sistema genera il documento PDF e lo fornisce per il download all'Utente.
- *Scenari di errore*:
  - @ec12 — Errore durante l'esportazione

==== UC40 — Esportazione dati dashboard in Excel <uc40>

- *Attore principale*: Visualizzatore
- *Pre-condizioni*:
  - L'Utente sta consultando una dashboard (@uc16).
- *Post-condizioni*:
  - Il sistema genera un file `.xlsx` contenente i dati sottostanti ai widget della dashboard, coerenti con i filtri attivi, e ne avvia il download.
- *Scenario principale*:
  1. L'Utente seleziona l'opzione di esportazione *Excel* nella barra superiore della dashboard.
  2. Il sistema raccoglie dal backend i dati sottostanti ai widget filtrati secondo lo stato corrente.
  3. Il sistema genera il file `.xlsx` e ne avvia il download sul dispositivo dell'Utente.
- *Scenari di errore*:
  - @ec12 — Errore durante l'esportazione

==== UC41 — Esportazione dati singolo widget <uc41>

- *Attore principale*: Visualizzatore
- *Pre-condizioni*:
  - L'Utente sta consultando una dashboard (@uc16) contenente almeno un widget popolato.
- *Post-condizioni*:
  - Il sistema genera un file `.xlsx` o `.csv` contenente i dati specifici del widget selezionato, rispettando i filtri e l'eventuale livello di drill-down attivo, e ne avvia il download.
- *Scenario principale*:
  1. L'Utente apre il menu opzioni di un singolo widget (es. tabella, tabella pivot o grafico).
  2. L'Utente seleziona la funzione di esportazione scegliendo il formato Excel (`.xlsx`) oppure CSV (`.csv`).
  3. Il sistema estrae i dati del singolo widget, genera il file nel formato richiesto e avvia il download.
- *Scenari di errore*:
  - @ec12 — Errore durante l'esportazione


==== UC42 — Visualizzazione data ultimo aggiornamento e copertura dati Data Warehouse <uc42>
#figure(
  image("/src/shared/diagrammi/uc55_56_stato_dashboard.svg", width: 95%),
  caption: [UC42, UC43 — Stato dati del Data Warehouse e stato vuoto widget],
) <fig:uc42_43_stato_dashboard>

- *Attore principale*: Visualizzatore
- *Pre-condizioni*:
  - L'Utente sta consultando una dashboard (@uc16).
- *Post-condizioni*:
  - L'Utente visualizza nell'intestazione della dashboard il timestamp dell'ultima sincronizzazione completata dei dati dall'ERP#super[G] verso il Data Warehouse#super[G] e l'indicazione della copertura temporale effettiva dei dati disponibili (es. ultimo periodo caricato in caso di anno in corso parziale).
- *Scenario principale*:
  1. L'Utente accede alla vista di consultazione di una dashboard.
  2. Il sistema legge i metadati dell'ultima esecuzione ETL#super[G] completata e l'estensione temporale dei dataset collegati, mostrando nell'intestazione della dashboard sia la data di ultimo aggiornamento sia l'eventuale copertura parziale dei periodi.
  3. L'Utente verifica lo stato di aggiornamento e la completezza temporale dei dati consultati.

==== UC43 — Visualizzazione stato vuoto su widget privo di dati <uc43>
- *Attore principale*: Visualizzatore
- *Pre-condizioni*:
  - L'Utente sta consultando una dashboard (@uc16) contenente almeno un widget configurato per il quale non sono presenti record nel Data Warehouse#super[G] (caso distinto dalla presenza di record con attributi non classificati *N/D* o privi di coordinate geografiche, che vengono invece regolarmente renderizzati).
- *Post-condizioni*:
  - Il widget completamente privo di record mostra un avviso grafico pulito (*empty state*) al posto di un riquadro vuoto o di un errore tecnico; i restanti widget della dashboard vengono renderizzati regolarmente.
- *Scenario principale*:
  1. Il sistema carica i dati dei widget della dashboard e rileva che per un widget configurato la query non restituisce alcun record.
  2. Il sistema visualizza nel riquadro del widget interessato un'indicazione grafica chiara dell'assenza di dati.

==== UC44 — Salvataggio combinazione filtri preferita <uc44>
#figure(
  image("/src/shared/diagrammi/uc57_58_filtri_salvati.svg", width: 95%),
  caption: [UC44, UC45, UC32, UC36 — Salvataggio e applicazione filtri preferiti],
) <fig:uc44_45_filtri_salvati>

- *Attore principale*: Visualizzatore
- *Pre-condizioni*:
  - L'Utente sta consultando una dashboard (@uc16) e ha selezionato almeno un filtro trasversale.
- *Post-condizioni*:
  - La combinazione corrente di filtri viene salvata lato server in formato parametrico generico (`identificatore dimensione/campo`, `operatore`, `valori`), associata all'account dell'Utente e alla dashboard corrente.
- *Scenario principale*:
  1. L'Utente imposta i criteri desiderati nella barra dei filtri globali.
  2. L'Utente seleziona l'opzione di salvataggio della combinazione di filtri e le assegna un nome identificativo.
  3. Il sistema serializza i criteri attivi mediante i rispettivi identificatori di dimensione/campo, operatori e valori, salva la configurazione lato server e conferma l'operazione all'Utente.

==== UC45 — Applicazione combinazione filtri salvata <uc45>
- *Attore principale*: Visualizzatore
- *Pre-condizioni*:
  - L'Utente sta consultando una dashboard (@uc16) per la quale dispone di almeno una combinazione di filtri salvata (@uc44).
- *Post-condizioni*:
  - Tutti i criteri inclusi nella combinazione salvata compatibili con i metadati correnti vengono applicati alla barra dei filtri globali e propagati ai relativi widget; eventuali criteri riferiti a dimensioni non più disponibili vengono gestiti e segnalati all'Utente.
- *Scenario principale*:
  1. L'Utente apre l'elenco delle combinazioni di filtri preferite nella barra dei filtri della dashboard.
  2. L'Utente seleziona con un clic la combinazione salvata desiderata.
  3. Il sistema verifica la disponibilità nei metadati di ciascuna dimensione salvata, applica i criteri compatibili aggiornando i relativi widget e segnala all'Utente eventuali filtri non più applicabili.
- *Estensioni*:
  - @uc32 — Adattamento dei widget a filtri non compatibili con i propri dati
  - @uc36 — Nessun dato disponibile per i filtri selezionati

==== UC46 — Consultazione insight automatici sulla dashboard <uc46>
#figure(
  image("/src/shared/diagrammi/uc59_60_assistente_ai.svg", width: 95%),
  caption: [UC46, UC47 — Assistente AI in modalità consultazione],
) <fig:uc46_47_assistente_ai>

- *Attore principale*: Visualizzatore
- *Pre-condizioni*:
  - L'Utente sta consultando una dashboard (@uc16) con dati disponibili.
  - Il layer AI#super[G] ha generato gli insight automatici sui dati visualizzati nella dashboard corrente, tenendo conto dei metadati di copertura temporale (@uc42).
- *Post-condizioni*:
  - L'Utente legge nel riquadro dedicato i riassunti narrativi generati automaticamente dall'AI riguardo ad anomalie, scostamenti significativi, tendenze e stagionalità, contestualizzati rispetto all'effettiva estensione temporale dei dati.
- *Scenario principale*:
  1. L'Utente apre o aggiorna la dashboard in modalità consultazione.
  2. Il sistema e il layer AI analizzano i dati visualizzati insieme ai metadati di copertura temporale (evitando falsi allarmi su periodi parziali), producendo riassunti narrativi con controlli di coerenza.
  3. L'Utente consulta nel riquadro degli *Insight automatici* le segnalazioni su anomalie, scostamenti, tendenze e stagionalità.

==== UC47 — Richiesta spiegazione contestuale su un KPI o grafico <uc47>
- *Attore principale*: Visualizzatore
- *Pre-condizioni*:
  - L'Utente sta consultando una dashboard (@uc16) con almeno un KPI#super[G] o grafico visualizzato.
  - Il pannello conversazionale dell'Assistente AI è disponibile in modalità consultazione.
- *Post-condizioni*:
  - L'Utente riceve nel pannello conversazionale una spiegazione contestuale basata sui dati sottostanti al KPI o al grafico indicato e sui relativi metadati di copertura temporale; la configurazione e i widget della dashboard restano inalterati.
- *Scenario principale*:
  1. L'Utente osserva un fenomeno o valore di interesse su un KPI o grafico della dashboard (es. un calo delle vendite o uno scostamento del margine).
  2. L'Utente apre il pannello dell'Assistente AI (@uc76) e formula in linguaggio naturale (@uc85) una domanda di approfondimento relativa all'indicatore o al grafico selezionato.
  3. Il sistema elabora la richiesta tramite il layer AI operando esclusivamente sui dati e metadati della piattaforma (inclusa la copertura temporale dei periodi) e ne verifica la coerenza.
  4. L'Assistente AI mostra la spiegazione contestuale nel pannello conversazionale senza modificare la dashboard.

==== UC48 — Pianificazione invio automatico reportistica <uc48>
#figure(
  image("/src/shared/diagrammi/uc100-pianificazione-invio-reportistica.svg", width: 92%),
  caption: [UC48, UC48.1 — Pianificazione invio automatico reportistica],
) <fig:uc48_pianificazione_invio_reportistica>

- *Attore principale*: Visualizzatore
- *Pre-condizioni*:
  - L'Utente è autenticato nel sistema (con ruolo *Visualizzatore*, *Creatore* o *Amministratore di Sistema*) e sta consultando una dashboard salvata (@uc16).
- *Post-condizioni*:
  - Viene registrata lato server una pianificazione ricorrente che genera e invia automaticamente via email il report della dashboard (nel formato e con i filtri configurati) ai destinatari indicati secondo la cadenza stabilita.
- *Scenario principale*:
  1. L'Utente seleziona il comando di pianificazione reportistica (es. *Pianifica invio* / *Report programmati*) nella barra degli strumenti della dashboard.
  2. Il sistema apre la finestra di configurazione della pianificazione.
  3. L'Utente imposta frequenza e orario di esecuzione, formato del file allegato (PDF o Excel), combinazione di filtri da applicare e lista degli indirizzi email dei destinatari (@uc48_1).
  4. L'Utente conferma e salva la pianificazione.
  5. Il sistema valida i parametri inseriti, memorizza la schedulazione nel backend e notifica l'attivazione dell'invio automatico all'Utente.
- *Scenari di errore*:
  - @ec13 — Parametri di pianificazione report non validi
- *Inclusioni*:
  - @uc48_1 — Configurazione frequenza, formato e destinatari del report

===== UC48.1 — Configurazione frequenza, formato e destinatari del report <uc48_1>
- *Attore principale*: Visualizzatore
- *Pre-condizioni*:
  - L'Utente ha aperto la finestra di pianificazione dell'invio automatico della reportistica (@uc48).
- *Post-condizioni*:
  - Il sistema acquisisce cadenza temporale, formato di esportazione, filtri predefiniti e indirizzi email dei destinatari del report.
- *Scenario principale*:
  1. L'Utente sceglie la ricorrenza di invio (es. giornaliera, settimanale o mensile) e la fascia oraria di esecuzione.
  2. L'Utente seleziona il formato del report allegato (`.pdf` oppure `.xlsx`) e i filtri trasversali da applicare ai dati.
  3. L'Utente inserisce uno o più indirizzi email dei destinatari del report.

=== Attore principale — Creatore (Editor) <sec:uc_creatore>

Il *Creatore (Editor)* è l'utente autenticato abilitato alla creazione, modifica, duplicazione ed eliminazione delle dashboard, alla composizione e configurazione dei widget tramite editor *drag & drop*, nonché all'utilizzo proattivo dell'Assistente AI per la generazione di widget e suggerimenti di design. Oltre a tali funzionalità, eredita tutte le capacità di consultazione previste per l'*Utente autenticato* e il *Visualizzatore*. (Nota: in questa sezione rientrano anche le funzionalità conversazionali comuni dell'Assistente AI avviate da qualsiasi Utente autenticato e l'aggiornamento automatico degli insight in consultazione per il Visualizzatore.)

==== UC49 — Creazione di una nuova dashboard self-service <uc49>
#figure(
  image("/src/shared/diagrammi/uc61_creazione_dashboard.svg", width: 60%),
  caption: [UC49 — Creazione di una nuova dashboard self-service],
) <fig:uc49_creazione_dashboard>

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
  - @ec14 — Titolo della dashboard mancante, non valido o già in uso per lo stesso utente
  - @ec15 — Errore di inizializzazione o di comunicazione con le API di backend

==== UC50 — Passaggio alla modalità costruzione/modifica (Edit) <uc50>
#figure(
  image("/src/shared/diagrammi/uc62_passaggio_modalita_costruzione_modifica.svg", width: 60%),
  caption: [UC50 — Passaggio alla modalità costruzione/modifica (Edit)],
) <fig:uc50_passaggio_modalita_costruzione_modifica>

- *Attore principale*: Creatore
- *Pre-condizioni*:
  - L'utente è autenticato e si trova nella vista di consultazione (sola lettura) di una dashboard esistente.
- *Post-condizioni*:
  - L'interfaccia commuta in modalità di costruzione / modifica, abilitando la griglia reattiva sul canvas, la libreria dei widget e i comandi per la gestione del layout.
- *Scenario principale*:
  1. L'utente seleziona il pulsante per attivare la modalità di modifica (es. "Edit" / "Modifica" nella barra degli strumenti della dashboard).
  2. Il sistema attiva l'ambiente di composizione, rendendo visibili sulla griglia reattiva le maniglie di trascinamento e ridimensionamento sui widget presenti.
  3. Il sistema apre il pannello laterale contenente il catalogo/libreria dei widget disponibili per l'inserimento.
  4. Il sistema abilita i comandi di gestione della dashboard (pulsanti di salvataggio, Undo/Redo e l'Assistente AI in modalità designer).
- *Scenari di errore*:
  - @ec16 — L'utente non dispone dei permessi di modifica sulla dashboard selezionata
  - @ec17 — Errore nell'inizializzazione dell'ambiente di modifica

==== UC51 — Rinomina dashboard <uc51>
#figure(
  image("/src/shared/diagrammi/uc63_rinomina_dashboard.svg", width: 60%),
  caption: [UC51 — Rinomina dashboard],
) <fig:uc51_rinomina_dashboard>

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
  - @ec18 — Titolo della dashboard mancante, non valido o già in uso
  - @ec19 — Errore di comunicazione con le API di backend durante la rinomina

==== UC52 — Duplicazione dashboard esistente <uc52>
#figure(
  image("/src/shared/diagrammi/uc64_duplicazione_dashboard.svg", width: 94%),
  caption: [UC52, UC52.1 — Duplicazione dashboard esistente],
) <fig:uc52_duplicazione_dashboard>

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
- *Estensioni*:
  - Al passo 3, il titolo generato è già in uso per un'altra dashboard dello stesso utente (@uc52_1).

===== UC52.1 — Risoluzione automatica del conflitto di titolo <uc52_1>
- *Attore principale*: Creatore
- *Pre-condizioni*:
  - L'utente sta duplicando una dashboard (@uc52) e il titolo generato dal sistema è già in uso per un'altra sua dashboard.
- *Post-condizioni*:
  - La nuova dashboard ha un titolo diverso da quello di tutte le altre dashboard dell'utente.
- *Scenario principale*:
  1. Il sistema rileva che il titolo generato coincide con quello di un'altra dashboard dell'utente.
  2. Il sistema aggiunge al titolo un numero progressivo tra parentesi (es. "Copia di [Titolo Originale] (1)"), incrementandolo finché il titolo risulta univoco.
  3. Il sistema restituisce il controllo al caso d'uso principale (@uc52), che prosegue dal passo 4 con il titolo risolto.

==== UC53 — Eliminazione dashboard <uc53>
#figure(
  image("/src/shared/diagrammi/uc65_eliminazione_dashboard.svg", width: 94%),
  caption: [UC53, UC53.1, UC53.1.1 — Eliminazione dashboard],
) <fig:uc53_eliminazione_dashboard>

- *Attore principale*: Creatore
- *Pre-condizioni*:
  - L'utente è autenticato presso il sistema e si trova nella vista di gestione / elenco delle dashboard oppure visualizza una propria dashboard salvata.
- *Post-condizioni*:
  - La dashboard è eliminata definitivamente dal sistema e non compare più nell'elenco delle dashboard dell'utente.
- *Scenario principale*:
  1. L'utente seleziona il comando di eliminazione della dashboard desiderata (es. pulsante "Elimina" / icona a cestino).
  2. Il sistema richiede la conferma dell'operazione (@uc53_1).
  3. L'utente conferma l'eliminazione.
  4. Il sistema elimina la dashboard.
  5. Il sistema rimuove la dashboard dall'elenco e mostra un messaggio di conferma dell'avvenuta eliminazione.
- *Inclusioni*:
  - Conferma eliminazione dashboard (@uc53_1).
- *Scenari alternativi*:
  - Al passo 3, l'utente annulla l'operazione: il sistema non modifica la dashboard e termina il caso d'uso (@uc53_1_1).

===== UC53.1 — Conferma eliminazione dashboard <uc53_1>
- *Attore principale*: Creatore
- *Pre-condizioni*:
  - L'utente è autenticato e ha selezionato il comando di eliminazione per una propria dashboard salvata (@uc53).
- *Post-condizioni*:
  - Il sistema ha acquisito la conferma esplicita dell'utente all'eliminazione della dashboard.
- *Scenario principale*:
  1. Il sistema mostra una finestra di dialogo di avviso che richiede conferma esplicita prima di eliminare la dashboard.
  2. L'utente seleziona il pulsante di conferma (es. "Elimina definitivamente").
  3. Il sistema registra la conferma e restituisce il controllo al caso d'uso principale (@uc53).
- *Estensioni*:
  - L'utente annulla l'operazione di eliminazione (@uc53_1_1).

====== UC53.1.1 — Annullamento eliminazione dashboard <uc53_1_1>
- *Attore principale*: Creatore
- *Pre-condizioni*:
  - L'utente è autenticato e si trova nella finestra di dialogo di conferma dell'eliminazione (@uc53_1).
- *Post-condizioni*:
  - Nessuna modifica è apportata alla dashboard; la finestra di dialogo è chiusa.
- *Scenario principale*:
  1. L'utente seleziona il pulsante di annullamento (es. "Annulla") o chiude la finestra di dialogo.
  2. Il sistema chiude la finestra senza modificare la dashboard.
  3. Il sistema interrompe il caso d'uso di eliminazione (@uc53) e la dashboard resta invariata nell'elenco.

==== UC54 — Composizione e personalizzazione widget tramite drag & drop <uc54>
#figure(
  image("/src/shared/diagrammi/uc66_composizione_personalizzazione_widget_drag&drop.svg", width: 94%),
  caption: [UC54, UC55, UC57, UC58, UC61, UC62, UC63, UC64, UC65, UC66, UC67 — Composizione e personalizzazione widget tramite drag & drop],
) <fig:uc54_67_composizione_personalizzazione_widget_drag_drop>

- *Attore principale*: Creatore
- *Pre-condizioni*:
  - L'utente è autenticato presso il sistema e ha aperto l'editor di una propria dashboard.
- *Post-condizioni*:
  - La dashboard contiene uno o più widget posizionati sulla griglia e configurati secondo le scelte dell'utente.
- *Scenario principale*:
  1. L'utente consulta la libreria dei widget (@uc55).
  2. L'utente trascina un widget dalla libreria sulla griglia (@uc57).
  3. L'utente seleziona la sorgente dati del widget (@uc61).
  4. L'utente configura le metriche e le relative aggregazioni (@uc62).
  5. L'utente configura le dimensioni di raggruppamento (@uc63).
  6. Il sistema mostra il widget configurato nella griglia.
- *Inclusioni*:
  - Consultazione libreria dei widget (@uc55).
  - Aggiunta widget tramite drag & drop sul canvas (@uc57).
  - Selezione tabella/cubo dati dal catalogo metadati (@uc61).
  - Configurazione metriche e funzioni di aggregazione (@uc62).
  - Configurazione dimensioni di raggruppamento (@uc63).
- *Estensioni*:
  - L'utente riposiziona un widget sulla griglia (@uc58).
  - L'utente imposta filtri locali sul widget (@uc64).
  - L'utente personalizza titolo e descrizione del widget (@uc65).
  - L'utente personalizza stile e formattazione del widget (@uc66).
  - L'utente configura il confronto temporale su una scheda KPI (@uc67).

==== UC55 — Consultazione libreria dei widget <uc55>
#figure(
  image("/src/shared/diagrammi/uc67_consultazione_libreria_widget.svg", width: 94%),
  caption: [UC55, UC56 — Consultazione e filtraggio della libreria dei widget],
) <fig:uc55_56_consultazione_libreria_widget>

- *Attore principale*: Creatore
- *Pre-condizioni*:
  - L'utente è autenticato e si trova nell'editor di una propria dashboard.
- *Post-condizioni*:
  - L'utente visualizza l'elenco dei widget disponibili nella libreria.
- *Scenario principale*:
  1. L'utente apre il pannello laterale della libreria dei widget.
  2. Il sistema mostra i widget disponibili, raggruppati per tipologia (es. scheda KPI, grafico a barre, grafico a linee, tabella).
  3. L'utente scorre il catalogo per esaminare i widget.
- *Estensioni*:
  - L'utente cerca o filtra i widget nella libreria (@uc56).

==== UC56 — Ricerca o filtraggio widget nella libreria <uc56>
- *Attore principale*: Creatore
- *Pre-condizioni*:
  - L'utente è autenticato e sta visualizzando la libreria dei widget (@uc55).
- *Post-condizioni*:
  - La libreria mostra solo i widget che corrispondono ai criteri indicati dall'utente.
- *Scenario principale*:
  1. L'utente inserisce un testo di ricerca oppure seleziona una tipologia di widget.
  2. Il sistema aggiorna l'elenco mostrando solo i widget corrispondenti.
- *Scenari alternativi*:
  - Nessun widget corrisponde ai criteri: il sistema mostra un messaggio che indica l'assenza di risultati.

==== UC57 — Aggiunta widget tramite drag & drop sul canvas <uc57>
#figure(
  image("/src/shared/diagrammi/uc69_aggiunta_widget_tramite_drag&drop.svg", width: 94%),
  caption: [UC57, UC60 — Aggiunta widget tramite drag & drop sul canvas],
) <fig:uc57_60_aggiunta_widget_tramite_drag_drop>

- *Attore principale*: Creatore
- *Pre-condizioni*:
  - L'utente è autenticato, si trova nell'editor di una propria dashboard e sta visualizzando la libreria dei widget (@uc55).
- *Post-condizioni*:
  - Un nuovo widget, non ancora configurato, è presente sulla griglia nella posizione di rilascio.
- *Scenario principale*:
  1. L'utente seleziona un widget dalla libreria e lo trascina sulla griglia.
  2. Il sistema evidenzia l'area in cui il widget può essere rilasciato.
  3. L'utente rilascia il widget nell'area evidenziata.
  4. Il sistema inserisce il widget nella griglia.
  5. Il sistema adatta il layout agli altri widget presenti (@uc60).
- *Scenari di errore*:
  - @ec20 — Rilascio del widget fuori dalla griglia
- *Inclusioni*:
  - Adattamento automatico layout su griglia reattiva (@uc60).

==== UC58 — Riposizionamento widget sulla griglia <uc58>
#figure(
  image("/src/shared/diagrammi/uc70_riposizionamento_widget_sulla_griglia.svg", width: 94%),
  caption: [UC58, UC60 — Riposizionamento widget sulla griglia],
) <fig:uc58_60_riposizionamento_widget_sulla_griglia_reattiva>

- *Attore principale*: Creatore
- *Pre-condizioni*:
  - L'utente è autenticato e nella griglia della dashboard è presente almeno un widget.
- *Post-condizioni*:
  - Il widget selezionato si trova nella nuova posizione scelta dall'utente.
- *Scenario principale*:
  1. L'utente seleziona un widget presente sulla griglia e lo trascina.
  2. Il sistema mostra un'anteprima della nuova posizione.
  3. L'utente rilascia il widget.
  4. Il sistema aggiorna la posizione del widget.
  5. Il sistema adatta il layout agli altri widget presenti (@uc60).
- *Scenari di errore*:
  - @ec21 — Rilascio del widget in una posizione non valida
- *Inclusioni*:
  - Adattamento automatico layout su griglia reattiva (@uc60).

==== UC59 — Ridimensionamento widget sulla griglia <uc59>
#figure(
  image("/src/shared/diagrammi/uc71_ridimensionamento_widget.svg", width: 94%),
  caption: [UC59, UC60 — Ridimensionamento widget sulla griglia],
) <fig:uc59_60_ridimensionamento_widget>

- *Attore principale*: Creatore
- *Pre-condizioni*:
  - L'utente è autenticato e nella griglia della dashboard è presente almeno un widget.
- *Post-condizioni*:
  - Il widget selezionato ha la larghezza e l'altezza scelte dall'utente.
- *Scenario principale*:
  1. L'utente seleziona un widget e trascina uno dei suoi bordi o angoli.
  2. Il sistema mostra un'anteprima delle nuove dimensioni.
  3. L'utente rilascia il controllo di ridimensionamento.
  4. Il sistema aggiorna larghezza e altezza del widget.
  5. Il sistema adatta il layout agli altri widget presenti (@uc60).
- *Scenari di errore*:
  - @ec22 — Dimensioni del widget fuori dai limiti consentiti
- *Inclusioni*:
  - Adattamento automatico layout su griglia reattiva (@uc60).

==== UC60 — Adattamento automatico layout su griglia reattiva <uc60>
- *Attore principale*: Creatore
- *Pre-condizioni*:
  - La dashboard contiene almeno un widget sulla griglia e si è verificato un evento che modifica il layout (aggiunta, spostamento o ridimensionamento di un widget, oppure cambio di risoluzione dello schermo).
- *Post-condizioni*:
  - I widget sono disposti sulla griglia senza sovrapposizioni e nel rispetto dei vincoli del layout reattivo.
- *Scenario principale*:
  1. Il sistema rileva l'evento che modifica il layout.
  2. Il sistema ricalcola la posizione dei widget interessati.
  3. Il sistema aggiorna la visualizzazione della griglia.

==== UC61 — Selezione tabella/cubo dati dal catalogo metadati <uc61>
#figure(
  image("/src/shared/diagrammi/uc73_selezione_tabella_cubo_dati_da_metadati.svg", width: 94%),
  caption: [UC61, UC61.1 — Selezione tabella/cubo dati dal catalogo metadati],
) <fig:uc61_selezione_tabella_cubo_dati_da_metadati>

- *Attore principale*: Creatore
- *Pre-condizioni*:
  - L'utente è autenticato e ha selezionato un widget presente sulla griglia.
- *Post-condizioni*:
  - Il widget è associato alla sorgente dati scelta e le relative metriche e dimensioni sono disponibili per la configurazione.
- *Scenario principale*:
  1. L'utente apre la sezione di configurazione dei dati del widget.
  2. Il sistema mostra il catalogo delle sorgenti del Data Warehouse (es. vendite, ordini, spedizioni, magazzino).
  3. L'utente seleziona la sorgente da associare al widget.
  4. Il sistema associa la sorgente al widget e rende disponibili le sue metriche e dimensioni.
- *Scenari alternativi*:
  - Al passo 3, il widget ha già una sorgente associata e l'utente ne sceglie un'altra (@uc61_1).
- *Estensioni*:
  - @uc61_1 — Cambio di sorgente dati con configurazione già presente

===== UC61.1 — Cambio di sorgente dati con configurazione già presente <uc61_1>
- *Attore principale*: Creatore
- *Pre-condizioni*:
  - L'utente sta selezionando la sorgente dati di un widget (@uc61) e il widget ha già una sorgente associata.
- *Post-condizioni*:
  - Il widget è associato alla nuova sorgente e non contiene più metriche, dimensioni e filtri incompatibili con essa.
- *Scenario principale*:
  1. Il sistema rileva che il widget ha già una sorgente dati associata e che l'utente ne ha scelta un'altra.
  2. Il sistema rimuove dal widget le metriche, le dimensioni e i filtri non compatibili con la nuova sorgente.
  3. Il sistema restituisce il controllo al caso d'uso principale (@uc61), che prosegue dal passo 4 con la nuova sorgente.

==== UC62 — Configurazione metriche e funzioni di aggregazione <uc62>
- *Attore principale*: Creatore
- *Pre-condizioni*:
  - L'utente è autenticato e ha associato una sorgente dati al widget (@uc61).
- *Post-condizioni*:
  - Il widget ha almeno una metrica con la relativa funzione di aggregazione.
- *Scenario principale*:
  1. Il sistema mostra le misure numeriche disponibili nella sorgente (es. fatturato netto, margine, tempi di sosta).
  2. L'utente seleziona una o più misure.
  3. Per ciascuna misura, l'utente sceglie la funzione di aggregazione (es. somma, media, conteggio, minimo, massimo).
  4. Il sistema registra la configurazione e aggiorna l'anteprima del widget.

==== UC63 — Configurazione dimensioni di raggruppamento <uc63>
- *Attore principale*: Creatore
- *Pre-condizioni*:
  - L'utente è autenticato e ha associato una sorgente dati al widget (@uc61).
- *Post-condizioni*:
  - Il widget ha le dimensioni analitiche scelte dall'utente associate ai propri assi o alle proprie categorie.
- *Scenario principale*:
  1. Il sistema mostra le dimensioni analitiche disponibili nella sorgente (es. mese, regione, articolo, agente).
  2. L'utente seleziona una o più dimensioni.
  3. L'utente assegna ciascuna dimensione a un asse o a una categoria del widget, ove previsto dalla tipologia.
  4. Il sistema registra la configurazione e aggiorna l'anteprima del widget.

==== UC64 — Configurazione filtri locali del widget <uc64>
- *Attore principale*: Creatore
- *Pre-condizioni*:
  - L'utente è autenticato e ha associato una sorgente dati al widget (@uc61).
- *Post-condizioni*:
  - Il widget applica le condizioni di filtro impostate dall'utente; gli altri widget della dashboard non sono influenzati.
- *Scenario principale*:
  1. L'utente apre la sezione dei filtri del widget.
  2. L'utente seleziona il campo su cui filtrare.
  3. L'utente sceglie l'operatore di confronto e il valore.
  4. L'utente conferma il filtro.
  5. Il sistema applica il filtro al widget e aggiorna l'anteprima.
- *Scenari di errore*:
  - @ec23 — Valore del filtro non valido per il campo scelto

==== UC65 — Personalizzazione titolo e descrizione del widget <uc65>
- *Attore principale*: Creatore
- *Pre-condizioni*:
  - L'utente è autenticato e ha selezionato un widget presente sulla griglia.
- *Post-condizioni*:
  - Il widget mostra il titolo e l'eventuale sottotitolo indicati dall'utente.
- *Scenario principale*:
  1. L'utente apre la sezione di personalizzazione dell'intestazione del widget.
  2. L'utente inserisce o modifica il titolo.
  3. L'utente inserisce o modifica, facoltativamente, il sottotitolo esplicativo.
  4. Il sistema aggiorna l'intestazione del widget.

==== UC66 — Personalizzazione stile e formattazione widget <uc66>
- *Attore principale*: Creatore
- *Pre-condizioni*:
  - L'utente è autenticato e ha selezionato un widget presente sulla griglia.
- *Post-condizioni*:
  - Il widget è visualizzato con lo stile e la formattazione scelti dall'utente.
- *Scenario principale*:
  1. L'utente apre la sezione di stile del widget.
  2. L'utente imposta i colori del widget.
  3. L'utente sceglie l'unità di misura (es. valuta, percentuale, ore/giorni) e il numero di decimali.
  4. L'utente definisce le eventuali soglie visive (es. colore diverso oltre un valore limite).
  5. Il sistema aggiorna l'aspetto del widget.

==== UC67 — Configurazione confronto temporale su scheda KPI <uc67>
- *Attore principale*: Creatore
- *Pre-condizioni*:
  - L'utente è autenticato, ha selezionato una scheda KPI e ha configurato almeno una metrica (@uc62).
- *Post-condizioni*:
  - La scheda KPI mostra la variazione della metrica rispetto al periodo di confronto scelto.
- *Scenario principale*:
  1. L'utente abilita il confronto temporale sulla scheda KPI.
  2. L'utente sceglie il periodo di confronto (es. periodo precedente).
  3. Il sistema calcola la variazione rispetto al periodo di confronto.
  4. Il sistema mostra la variazione sulla scheda KPI.
- *Scenari di errore*:
  - @ec24 — Sorgente dati priva di dimensione temporale

==== UC68 — Configurazione righe, colonne e valori per tabella pivot <uc68>
#figure(
  image("/src/shared/diagrammi/uc80-configurazione-tabella-pivot.svg", width: 94%),
  caption: [UC68, UC68.1, UC68.2, UC68.3 — Configurazione righe, colonne e valori per tabella pivot],
) <fig:uc68-configurazione-tabella-pivot>

- *Attore principale*: Creatore
- *Pre-condizioni*:
  - L'Utente è autenticato nel sistema e ha selezionato un widget di tipo *Tabella pivot* sulla griglia con una sorgente dati associata (@uc61).
- *Post-condizioni*:
  - La tabella pivot mostra la matrice multidimensionale con le dimensioni assegnate agli assi di riga/colonna e le misure aggregate nelle celle.
- *Scenario principale*:
  1. L'Utente apre la sezione di configurazione strutturale del widget *Tabella pivot*.
  2. L'Utente associa una o più dimensioni analitiche all'asse delle *Righe* (@uc68_1).
  3. L'Utente associa una o più dimensioni analitiche all'asse delle *Colonne* (@uc68_2).
  4. L'Utente seleziona una o più metriche con relative funzioni di aggregazione per popolare i *Valori* delle celle (@uc68_3).
  5. Il sistema calcola le aggregazioni incrociate e i totali parziali/generali, aggiornando l'anteprima della tabella pivot.
- *Scenari di errore*:
  - @ec25 — Configurazione tabella pivot incompleta
- *Inclusioni*:
  - @uc68_1
  - @uc68_2
  - @uc68_3

===== UC68.1 — Associazione dimensioni alle righe <uc68_1>
- *Attore principale*: Creatore
- *Pre-condizioni*:
  - L'Utente sta configurando una *Tabella pivot* (@uc68).
- *Post-condizioni*:
  - Le dimensioni selezionate sono assegnate all'asse delle righe della tabella pivot.
- *Scenario principale*:
  1. L'Utente seleziona una o più dimensioni analitiche dalla sorgente dati (es. area geografica, linea di prodotto) e le assegna all'area *Righe*.

===== UC68.2 — Associazione dimensioni alle colonne <uc68_2>
- *Attore principale*: Creatore
- *Pre-condizioni*:
  - L'Utente sta configurando una *Tabella pivot* (@uc68).
- *Post-condizioni*:
  - Le dimensioni selezionate sono assegnate all'asse delle colonne della tabella pivot.
- *Scenario principale*:
  1. L'Utente seleziona una o più dimensioni analitiche dalla sorgente dati (es. anno, trimestre) e le assegna all'area *Colonne*.

===== UC68.3 — Configurazione metriche e aggregazioni nelle celle <uc68_3>
- *Attore principale*: Creatore
- *Pre-condizioni*:
  - L'Utente sta configurando una *Tabella pivot* (@uc68).
- *Post-condizioni*:
  - Almeno una metrica con la relativa funzione di aggregazione è associata ai valori delle celle della tabella pivot.
- *Scenario principale*:
  1. L'Utente seleziona una o più misure numeriche e ne imposta la funzione di aggregazione (es. somma, media, conteggio) nell'area *Valori*.

==== UC69 — Configurazione livello geografico per mappa <uc69>
#figure(
  image("/src/shared/diagrammi/uc81-configurazione-livello-geografico-mappa.svg", width: 60%),
  caption: [UC69 — Configurazione livello geografico per mappa],
) <fig:uc69-configurazione-livello-geografico-mappa>

- *Attore principale*: Creatore
- *Pre-condizioni*:
  - L'Utente è autenticato nel sistema e ha selezionato un widget di tipo *Mappa geografica* sulla griglia con una sorgente dati associata (@uc61).
- *Post-condizioni*:
  - Il widget *Mappa geografica* visualizza i dati aggregati secondo la granularità territoriale selezionata (nazione, regione o provincia).
- *Scenario principale*:
  1. L'Utente apre il pannello di configurazione del widget *Mappa geografica*.
  2. L'Utente seleziona l'attributo geografico della sorgente dati da mappare.
  3. L'Utente imposta il livello di granularità territoriale desiderato (*Nazione*, *Regione* o *Provincia*).
  4. Il sistema aggrega la metrica configurata al livello geografico scelto e aggiorna la resa visiva della mappa.
- *Scenari di errore*:
  - @ec26 — Sorgente dati priva di attributi geografici compatibili

==== UC70 — Duplicazione widget sul canvas <uc70>
#figure(
  image("/src/shared/diagrammi/uc82_uc84_gestione_canvas.svg", width: 88%),
  caption: [UC70, UC71, UC72, UC60 — Gestione widget e anteprima dashboard sul canvas],
) <fig:uc70_uc72_gestione_canvas>

- *Attore principale*: Creatore
- *Pre-condizioni*:
  - L'Utente è autenticato nel sistema, si trova in modalità costruzione/modifica (@uc50) e sulla griglia è presente almeno un widget configurato.
- *Post-condizioni*:
  - Un nuovo widget identico per tipologia, sorgente dati, metriche, dimensioni, filtri locali e stile viene aggiunto sulla griglia della stessa dashboard.
- *Scenario principale*:
  1. L'Utente apre il menu contestuale di un widget presente sulla griglia.
  2. L'Utente seleziona il comando di duplicazione (*Duplica widget*).
  3. Il sistema clona la configurazione completa del widget e inserisce la copia sulla griglia in una posizione libera adiacente.
  4. Il sistema adatta il layout della griglia reattiva (@uc60).
- *Inclusioni*:
  - @uc60

==== UC71 — Rimozione widget dal canvas <uc71>
- *Attore principale*: Creatore
- *Pre-condizioni*:
  - L'Utente è autenticato nel sistema, si trova in modalità costruzione/modifica (@uc50) e sulla griglia è presente almeno un widget.
- *Post-condizioni*:
  - Il widget selezionato viene rimosso dalla griglia della dashboard e la sua configurazione non è più presente nella sessione di modifica corrente.
- *Scenario principale*:
  1. L'Utente seleziona il comando di rimozione (es. icona cestino o *Rimuovi widget*) sull'intestazione del widget da eliminare.
  2. Il sistema rimuove il widget dal canvas della dashboard.
  3. Il sistema ricalcola la disposizione dei widget rimanenti sulla griglia reattiva (@uc60).
- *Inclusioni*:
  - @uc60

==== UC72 — Anteprima dashboard in costruzione <uc72>
- *Attore principale*: Creatore
- *Pre-condizioni*:
  - L'Utente è autenticato nel sistema e si trova in modalità costruzione/modifica (@uc50) di una dashboard.
- *Post-condizioni*:
  - L'interfaccia mostra temporaneamente la resa grafica e interattiva della dashboard come apparirebbe in modalità consultazione, senza alterare né persistere definitivamente le modifiche non ancora salvate.
- *Scenario principale*:
  1. L'Utente seleziona il comando *Anteprima* nella barra degli strumenti dell'editor.
  2. Il sistema nasconde temporaneamente la libreria dei widget e le maniglie di modifica, rendendo attivi i filtri trasversali e le interazioni di consultazione.
  3. L'Utente verifica l'impaginazione e il comportamento interattivo dei widget.
  4. L'Utente chiude la modalità anteprima per tornare all'ambiente di modifica.

==== UC73 — Salvataggio configurazione dashboard lato server <uc73>
#figure(
  image("/src/shared/diagrammi/uc85-salvataggio.dashboard-server.svg", width: 60%),
  caption: [UC73 — Salvataggio configurazione dashboard lato server],
) <fig:uc73_salvataggio_configurazione_dashboard>

- *Attore principale*: Creatore
- *Pre-condizioni*:
  - L'Utente è autenticato nel sistema, si trova in modalità costruzione/modifica (@uc50) e ha apportato una o più modifiche alla dashboard.
- *Post-condizioni*:
  - La configurazione completa della dashboard (titolo, layout, posizioni, dimensioni, impostazioni dei widget e filtri predefiniti) viene persistita lato server e risulta disponibile alle successive aperture.
- *Scenario principale*:
  1. L'Utente seleziona il comando *Salva* nella barra degli strumenti dell'editor.
  2. Il sistema serializza lo stato corrente della dashboard e lo invia alle API di backend.
  3. Il backend valida e salva la configurazione nel database applicativo, aggiornando la data di ultima modifica.
  4. Il sistema mostra una notifica di avvenuto salvataggio e azzera l'indicatore di modifiche non salvate.
- *Scenari di errore*:
  - @ec27 — Errore durante il salvataggio della dashboard

==== UC74 — Annullamento modifiche non salvate <uc74>
#figure(
  image("/src/shared/diagrammi/uc86-annullamento-modifiche-non-salvate.svg", width: 95%),
  caption: [UC74, UC74.1, UC74.1.1 — Annullamento modifiche non salvate],
) <fig:uc74_annullamento_modifiche_non_salvate>

- *Attore principale*: Creatore
- *Pre-condizioni*:
  - L'Utente è autenticato nel sistema, si trova in modalità costruzione/modifica (@uc50) e ha effettuato modifiche non ancora salvate rispetto all'ultima versione persistita.
- *Post-condizioni*:
  - Tutte le modifiche apportate nella sessione di editing corrente vengono scartate e la dashboard viene ripristinata all'ultima versione salvata sul server.
- *Scenario principale*:
  1. L'Utente seleziona il comando *Annulla modifiche* (o *Ripristina ultima versione*) nella barra degli strumenti dell'editor.
  2. Il sistema richiede conferma dell'intenzione di scartare le modifiche correnti (@uc74_1).
  3. L'Utente conferma l'operazione.
  4. Il sistema ricarica l'ultima configurazione salvata lato server e aggiorna il canvas.
- *Scenari alternativi*:
  - Al passo 3, l'Utente annulla l'operazione nella finestra di dialogo mantenendo le modifiche nell'editor (@uc74_1_1).
- *Inclusioni*:
  - @uc74_1

===== UC74.1 — Conferma scarto modifiche non salvate <uc74_1>
- *Attore principale*: Creatore
- *Pre-condizioni*:
  - L'Utente ha selezionato il comando di annullamento delle modifiche non salvate (@uc74).
- *Post-condizioni*:
  - Il sistema acquisisce la conferma esplicita dell'Utente a scartare le modifiche correnti.
- *Scenario principale*:
  1. Il sistema mostra una finestra di dialogo avvisando che tutte le modifiche non salvate andranno perse.
  2. L'Utente conferma l'operazione (es. selezionando *Scarta modifiche*).
  3. Il sistema registra la conferma e restituisce il controllo al caso d'uso principale (@uc74).
- *Estensioni*:
  - @uc74_1_1

====== UC74.1.1 — Annullamento dello scarto delle modifiche <uc74_1_1>
- *Attore principale*: Creatore
- *Pre-condizioni*:
  - L'Utente sta visualizzando la finestra di dialogo di conferma scarto modifiche (@uc74_1).
- *Post-condizioni*:
  - La finestra di dialogo viene chiusa e le modifiche correnti nell'editor restano intatte.
- *Scenario principale*:
  1. L'Utente seleziona il comando *Annulla* nella finestra di dialogo.
  2. Il sistema chiude l'avviso e interrompe l'annullamento (@uc74) lasciando invariato il canvas.

==== UC75 — Avviso di uscita con modifiche non salvate <uc75>
#figure(
  image("/src/shared/diagrammi/uc87-avviso-uscita-modifiche-non-salvate.svg", width: 95%),
  caption: [UC75, UC75.1, UC75.2 — Avviso di uscita con modifiche non salvate],
) <fig:uc75_avviso_uscita_modifiche_non_salvate>

- *Attore principale*: Creatore
- *Pre-condizioni*:
  - L'Utente è autenticato nel sistema, si trova in modalità costruzione/modifica (@uc50) e sono presenti modifiche non ancora salvate (@uc73).
- *Post-condizioni*:
  - Il sistema impedisce la perdita accidentale del lavoro chiedendo conferma esplicita prima di abbandonare l'editor.
- *Scenario principale*:
  1. L'Utente tenta di uscire dall'editor (es. tornando all'elenco dashboard, chiudendo la scheda del browser o passando alla consultazione senza salvare).
  2. Il sistema rileva la presenza di modifiche non salvate e blocca temporaneamente la navigazione.
  3. Il sistema mostra una finestra di dialogo di conferma avvisando che le modifiche non salvate andranno perse.
  4. L'Utente sceglie se confermare l'uscita (@uc75_1) oppure annullarla per restare nell'editor (@uc75_2).
- *Estensioni*:
  - @uc75_1
  - @uc75_2

===== UC75.1 — Conferma uscita senza salvare <uc75_1>
- *Attore principale*: Creatore
- *Pre-condizioni*:
  - L'Utente visualizza l'avviso di uscita con modifiche non salvate (@uc75).
- *Post-condizioni*:
  - Le modifiche non salvate vengono scartate e il sistema completa la navigazione richiesta dall'Utente.
- *Scenario principale*:
  1. L'Utente seleziona l'opzione di uscita senza salvare.
  2. Il sistema scarta lo stato temporaneo dell'editor e reindirizza l'Utente alla destinazione selezionata.

===== UC75.2 — Annullamento uscita e ritorno all'editor <uc75_2>
- *Attore principale*: Creatore
- *Pre-condizioni*:
  - L'Utente visualizza l'avviso di uscita con modifiche non salvate (@uc75).
- *Post-condizioni*:
  - La navigazione viene interrotta e l'Utente rimane nell'editor con tutte le modifiche correnti intatte.
- *Scenario principale*:
  1. L'Utente seleziona il comando *Annulla* (o *Resta nell'editor*).
  2. Il sistema chiude la finestra di dialogo mantenendo attiva la sessione di modifica.

==== UC76 — Apertura pannello conversazionale dell'Assistente AI <uc76>
#figure(
  image("/src/shared/diagrammi/uc88-91-interazioni-pannello-ai.svg", width: 92%),
  caption: [UC76, UC77, UC78, UC79, UC60 — Gestione pannello conversazionale dell'Assistente AI],
) <fig:uc76_79_gestione_pannello_ai>

- *Attore principale*: Utente autenticato
- *Pre-condizioni*:
  - L'Utente è autenticato nel sistema e ha aperto una dashboard in modalità consultazione (@uc16) o modifica (@uc50).
- *Post-condizioni*:
  - Il pannello laterale dell'Assistente AI è visibile e pronto a ricevere richieste in linguaggio naturale contestualizzate alla dashboard corrente.
- *Scenario principale*:
  1. L'Utente seleziona il pulsante di attivazione dell'*Assistente AI* nella barra degli strumenti della dashboard.
  2. Il sistema apre il pannello conversazionale affiancato al canvas, adattando lo spazio visivo dei widget sulla griglia reattiva (@uc60).
  3. Il sistema inizializza la sessione conversazionale associandola al contesto della dashboard attiva (sorgenti dati e filtri correnti) e mostra eventuali suggerimenti di domande iniziali.
- *Inclusioni*:
  - @uc60

==== UC77 — Chiusura pannello conversazionale dell'Assistente AI <uc77>
- *Attore principale*: Utente autenticato
- *Pre-condizioni*:
  - L'Utente è autenticato nel sistema e sta visualizzando una dashboard in modalità consultazione (@uc16) o modifica (@uc50).
  - Il pannello laterale dell'Assistente AI risulta attualmente aperto (@uc76).
- *Post-condizioni*:
  - Il pannello conversazionale dell'Assistente AI viene chiuso e il canvas della dashboard riacquista l'intera larghezza disponibile, adattando il layout dei widget (@uc60).
  - Lo storico dei messaggi della sessione corrente rimane conservato per un'eventuale riapertura successiva (@uc76).
- *Scenario principale*:
  1. L'Utente seleziona il comando di chiusura (es. icona *Chiudi* o pulsante *Assistente AI*) sull'intestazione del pannello conversazionale o nella barra degli strumenti.
  2. Il sistema chiude il pannello laterale preservando in memoria lo stato della sessione conversazionale attiva.
  3. Il sistema espande il canvas della dashboard alla larghezza completa e ridispone i widget sulla griglia reattiva (@uc60).
- *Inclusioni*:
  - @uc60

==== UC78 — Consultazione storico messaggi con l'Assistente AI <uc78>
- *Attore principale*: Utente autenticato
- *Pre-condizioni*:
  - L'Utente è autenticato nel sistema, ha aperto una dashboard e il pannello dell'Assistente AI#super[G] è visibile (@uc76).
  - Nella sessione conversazionale attiva sono presenti messaggi scambiati in precedenza tra l'Utente e l'Assistente AI.
- *Post-condizioni*:
  - L'Utente visualizza in ordine cronologico i prompt inviati, le risposte testuali e le eventuali anteprime o riferimenti ai widget generati nella sessione.
- *Scenario principale*:
  1. L'Utente accede o scorre l'area della cronologia all'interno del pannello conversazionale dell'Assistente AI.
  2. Il sistema visualizza in sequenza cronologica i messaggi dell'Utente e le relative risposte dell'Assistente AI, distinguendo mittente, contenuto e riferimento temporale.
  3. L'Utente consulta i messaggi precedenti per rivedere le analisi già eseguite o proseguire l'interazione.

==== UC79 — Azzeramento contesto conversazione AI <uc79>
- *Attore principale*: Utente autenticato
- *Pre-condizioni*:
  - L'Utente è autenticato nel sistema, ha aperto il pannello dell'Assistente AI#super[G] (@uc76) ed è presente una conversazione attiva con almeno un messaggio scambiato.
- *Post-condizioni*:
  - La cronologia dei messaggi nella vista corrente viene ripulita e il contesto conversazionale dell'LLM#super[G] viene reinizializzato, lasciando invariati i widget già presenti sulla dashboard.
- *Scenario principale*:
  1. L'Utente seleziona il comando di azzeramento della conversazione (es. *Nuova chat* o *Azzera contesto*) nell'intestazione del pannello AI.
  2. Il sistema svuota l'area dei messaggi della sessione corrente e azzera la memoria dei turni precedenti inoltrata al layer AI.
  3. Il sistema ripresenta la vista iniziale del pannello con i suggerimenti contestualizzati alla dashboard attiva, senza alterare i widget già inseriti o salvati sul canvas.

==== UC80 — Generazione widget tramite AI <uc80>
#figure(
  image("/src/shared/diagrammi/uc92-96-102-generazione-widget-ai.svg", width: 95%),
  caption: [UC80, UC81, UC82, UC83, UC84, UC60 — Generazione, anteprima, raffinamento e inserimento widget tramite AI],
) <fig:uc80_84_generazione_widget_ai>

- *Attore principale*: Creatore
- *Pre-condizioni*:
  - L'Utente è autenticato con ruolo *Creatore* (o *Amministratore di Sistema*), si trova in modalità costruzione/modifica (@uc50) e ha inviato un prompt analitico valido nell'Assistente AI (@uc85).
- *Post-condizioni*:
  - Il layer AI traduce la richiesta in linguaggio naturale in una specifica strutturata di widget (tipologia, sorgente dati, metriche, aggregazioni, dimensioni ed eventuali filtri), validata rispetto al catalogo metadati del Data Warehouse.
- *Scenario principale*:
  1. Il layer AI riceve il prompt dell'Utente (@uc85) corredato dai metadati dello schema dimensionale del Data Warehouse.
  2. Il modello LLM interpreta l'intento analitico (es. andamento temporale, confronto tra categorie, ripartizione o indicatore sintetico) e determina la tipologia di widget, le misure, le dimensioni di raggruppamento e gli eventuali filtri.
  3. Il backend verifica la coerenza sintattica e semantica della configurazione generata rispetto al catalogo metadati ed esegue l'interrogazione analitica in sola lettura sul Data Warehouse.
  4. Il sistema restituisce la proposta di widget generata per la visualizzazione in anteprima (@uc81).
- *Scenari alternativi*:
  - La richiesta risulta ambigua o priva di parametri essenziali per configurare il widget (@uc86).
- *Scenari di errore*:
  - @ec29 — Richiesta AI su dati non disponibili nel modello
- *Inclusioni*:
  - @uc81 — Visualizzazione anteprima widget generato dall'AI

==== UC81 — Visualizzazione anteprima widget generato dall'AI <uc81>
- *Attore principale*: Creatore
- *Pre-condizioni*:
  - Il layer AI ha completato con successo la generazione e la validazione di una proposta di widget (@uc80).
- *Post-condizioni*:
  - L'Utente visualizza all'interno del pannello conversazionale un'anteprima interattiva del widget proposto, popolata con i dati reali del Data Warehouse, prima dell'inserimento nella dashboard.
- *Scenario principale*:
  1. Il sistema riceve la configurazione validata del widget e i relativi dati restituiti dal backend.
  2. Il sistema renderizza nel messaggio di risposta dell'Assistente AI un riquadro di anteprima contenente il grafico o indicatore proposto, il titolo suggerito e una sintesi dei parametri configurati (sorgente, metrica, dimensione).
  3. Il sistema rende disponibili i controlli per confermare l'inserimento (@uc82), richiedere modifiche tramite chat (@uc83) oppure scartare la proposta (@uc84).
- *Estensioni*:
  - @uc82 — Conferma e inserimento widget generato dall'AI
  - @uc83 — Raffinamento iterativo del widget tramite chat
  - @uc84 — Rifiuto o scarto dell'anteprima widget proposta

==== UC82 — Conferma e inserimento widget generato dall'AI <uc82>
- *Attore principale*: Creatore
- *Pre-condizioni*:
  - L'Utente è in modalità costruzione/modifica (@uc50) e sta visualizzando l'anteprima di un widget generato dall'AI nel pannello conversazionale (@uc81).
- *Post-condizioni*:
  - Il widget proposto viene inserito sulla griglia reattiva della dashboard corrente come componente nativo modificabile, mantenendo invariati gli altri widget presenti.
- *Scenario principale*:
  1. L'Utente seleziona il comando di conferma (es. *Aggiungi alla dashboard* / *Inserisci widget*) nel riquadro di anteprima.
  2. Il sistema istanzia il widget sulla griglia reattiva della dashboard applicando la configurazione generata dall'AI.
  3. Il sistema adatta automaticamente la disposizione dei widget sulla griglia (@uc60) e segnala la presenza di modifiche non ancora salvate.
  4. Il sistema conferma in chat l'avvenuto inserimento del widget sul canvas.
- *Inclusioni*:
  - @uc60 — Adattamento automatico layout su griglia reattiva

==== UC83 — Raffinamento iterativo del widget tramite chat <uc83>
- *Attore principale*: Creatore
- *Pre-condizioni*:
  - L'Utente sta visualizzando l'anteprima di un widget generato dall'AI nel pannello conversazionale (@uc81).
- *Post-condizioni*:
  - La configurazione del widget proposto viene aggiornata secondo le nuove istruzioni espresse in linguaggio naturale e viene mostrata una nuova anteprima aggiornata.
- *Scenario principale*:
  1. L'Utente invia un messaggio di follow-up nel pannello AI specificando le modifiche desiderate al widget proposto (es. cambio tipologia di grafico, modifica del raggruppamento, aggiunta di un filtro o variazione del titolo) (@uc85).
  2. Il layer AI elabora la richiesta integrando la configurazione del widget precedente presente nel contesto conversazionale.
  3. Il backend valida la configurazione aggiornata e ricalcola i dati sul Data Warehouse.
  4. Il sistema mostra nella chat la nuova anteprima aggiornata del widget (@uc81), pronta per essere confermata (@uc82), ulteriormente affinata o scartata (@uc84).

==== UC84 — Rifiuto o scarto dell'anteprima widget proposta <uc84>
- *Attore principale*: Creatore
- *Pre-condizioni*:
  - L'Utente sta visualizzando l'anteprima di un widget generato dall'AI nel pannello conversazionale (@uc81).
- *Post-condizioni*:
  - La proposta di widget viene scartata senza apportare alcuna modifica al canvas della dashboard.
- *Scenario principale*:
  1. L'Utente seleziona il comando di rifiuto (es. *Scarta* / *Annulla*) sul riquadro di anteprima del widget proposto.
  2. Il sistema contrassegna la proposta come scartata disabilitando i comandi di inserimento associati.
  3. Il canvas della dashboard rimane invariato e l'Utente può formulare una nuova richiesta in chat.

==== UC85 — Invio prompt in linguaggio naturale <uc85>
#figure(
  image("/src/shared/diagrammi/uc97-101-prompt-e-chiarimenti-ai.svg", width: 95%),
  caption: [UC85, UC86, UC87, UC88 — Invio prompt in linguaggio naturale e gestione richieste ambigue],
) <fig:uc85_88_prompt_e_chiarimenti_ai>

- *Attore principale*: Utente autenticato
- *Pre-condizioni*:
  - L'Utente è autenticato nel sistema e ha aperto il pannello conversazionale dell'Assistente AI (@uc76).
- *Post-condizioni*:
  - Il prompt testuale dell'Utente viene acquisito, registrato nello storico della conversazione e inoltrato al layer AI unitamente al contesto operativo della dashboard attiva (ruolo utente, sorgenti dati e filtri correnti).
- *Scenario principale*:
  1. L'Utente digita una richiesta in linguaggio naturale nel campo di testo del pannello AI (oppure seleziona uno dei suggerimenti proposti).
  2. L'Utente conferma l'invio del messaggio tramite l'apposito pulsante o il tasto *Invio*.
  3. Il sistema verifica che il messaggio non sia vuoto, lo aggiunge alla cronologia della chat e mostra un indicatore di elaborazione in corso.
  4. Il sistema trasmette il prompt e il contesto della dashboard alle API di backend del layer AI.
- *Scenari alternativi*:
  - Il prompt inviato risulta ambiguo o incompleto rispetto ai metadati della piattaforma (@uc86).
- *Scenari di errore*:
  - @ec28 — Errore di elaborazione o timeout dell'Assistente AI
- *Estensioni*:
  - @uc86 — Rilevamento richiesta all'Assistente AI ambigua o incompleta

==== UC86 — Rilevamento richiesta all'Assistente AI ambigua o incompleta <uc86>
- *Attore principale*: Utente autenticato
- *Pre-condizioni*:
  - L'Utente ha inviato un prompt in linguaggio naturale all'Assistente AI (@uc85).
  - Il testo della richiesta presenta ambiguità semantiche (es. termini riconducibili a più misure o dimensioni del Data Warehouse) oppure omette parametri essenziali per produrre una risposta o un widget univoco.
- *Post-condizioni*:
  - Il sistema sospende l'esecuzione della query o la generazione diretta del widget, evitando assunzioni arbitrarie, e attiva la richiesta di chiarimento verso l'Utente (@uc87).
- *Scenario principale*:
  1. Il layer AI analizza il prompt ricevuto rispetto al catalogo metadati e al contesto della dashboard attiva.
  2. Il sistema rileva che la richiesta è sottospecificata o ammette più interpretazioni valide (es. ambiguità tra *fatturato netto* e *margine lordo*, oppure assenza della dimensione di raggruppamento).
  3. Il sistema interrompe la generazione diretta e avvia il flusso di chiarimento conversazionale (@uc87).
- *Inclusioni*:
  - @uc87 — Richiesta di chiarimento da parte dell'Assistente AI

==== UC87 — Richiesta di chiarimento da parte dell'Assistente AI <uc87>
- *Attore principale*: Utente autenticato
- *Pre-condizioni*:
  - Il sistema ha rilevato un'ambiguità o un'incompletezza nel prompt inviato dall'Utente (@uc86).
- *Post-condizioni*:
  - L'Assistente AI mostra un messaggio con domande mirate e opzioni suggerite; alla risposta dell'Utente (@uc88), l'elaborazione riprende integrando il contesto chiarito.
- *Scenario principale*:
  1. L'Assistente AI formula nel pannello conversazionale una domanda di chiarimento sintetica che esplicita le alternative disponibili.
  2. L'Utente risponde selezionando una delle opzioni suggerite o digitando la precisazione in linguaggio naturale (@uc88).
  3. Il layer AI combina il prompt originario con il chiarimento fornito e completa l'elaborazione richiesta (spiegazione contestuale @uc47 oppure generazione del widget @uc80).
- *Estensioni*:
  - @uc88 — Risposta dell'utente alle domande di chiarimento AI

==== UC88 — Risposta dell'utente alle domande di chiarimento AI <uc88>
- *Attore principale*: Utente autenticato
- *Pre-condizioni*:
  - L'Assistente AI ha posto una domanda di chiarimento in chat a fronte di una richiesta ambigua o incompleta (@uc87).
- *Post-condizioni*:
  - I dettagli forniti dall'Utente vengono acquisiti e associati al contesto del prompt originario, consentendo all'Assistente AI di completare l'interrogazione o generare il widget richiesto.
- *Scenario principale*:
  1. L'Utente legge le domande o le opzioni proposte dall'Assistente AI nel pannello conversazionale (@uc87).
  2. L'Utente seleziona una delle opzioni suggerite oppure inserisce una risposta testuale con i parametri mancanti (es. periodo temporale, metrica o dimensione di raggruppamento).
  3. Il sistema trasmette il chiarimento al layer AI, che risolve l'ambiguità e riprende l'esecuzione del flusso richiesto.

==== UC89 — Rilevamento automatico anomalie e scostamenti (Insight) <uc89>
- *Attore principale*: Visualizzatore
- *Pre-condizioni*:
  - È in corso la generazione o l'aggiornamento degli insight automatici sul perimetro dati della dashboard (@uc46 o @uc91).
  - I dati analitici e i metadati di copertura temporale dei periodi sono accessibili al layer AI.
- *Post-condizioni*:
  - Il sistema ha individuato le eventuali anomalie e gli scostamenti significativi nei dati correnti (es. cali di margine, picchi nei tempi di consegna o scostamenti rispetto ai periodi di confronto), tenendo conto dei periodi parziali, rendendoli disponibili per la visualizzazione.
- *Scenario principale*:
  1. Il layer AI analizza le metriche e le dimensioni presenti nel set di dati corrente della dashboard.
  2. Il sistema verifica i metadati di copertura temporale per evitare falsi allarmi su periodi parziali o incompleti.
  3. Il sistema identifica anomalie o scostamenti rilevanti e genera i relativi riassunti narrativi verificati per coerenza.

==== UC90 — Rilevamento automatico tendenze e stagionalità (Insight) <uc90>
- *Attore principale*: Visualizzatore
- *Pre-condizioni*:
  - È in corso la generazione o l'aggiornamento degli insight automatici sul perimetro dati della dashboard (@uc46 o @uc91).
  - I dati esaminati presentano una copertura temporale e una granularità idonee all'analisi evolutiva.
- *Post-condizioni*:
  - Il sistema ha estratto le principali tendenze evolutive e i pattern stagionali nei dati correnti (es. andamenti di vendita o ciclicità per periodo/linea), rendendoli disponibili per il riquadro degli insight.
- *Scenario principale*:
  1. Il layer AI esamina l'evoluzione temporale delle metriche e delle dimensioni attive nel perimetro dati della dashboard.
  2. Il sistema tiene conto della copertura temporale effettiva dei periodi per non distorcere l'interpretazione di trend e ricorrenze stagionali.
  3. Il sistema sintetizza tendenze e stagionalità significative in brevi riassunti narrativi coerenti con i dati.

==== UC91 — Aggiornamento insight automatici al cambio dei filtri <uc91>
#figure(
  image("/src/shared/diagrammi/uc103_105_insight_ai.svg", width: 95%),
  caption: [UC89, UC90, UC91 — Generazione e aggiornamento automatico degli insight AI],
) <fig:uc89_91_insight_ai>

- *Attore principale*: Visualizzatore
- *Pre-condizioni*:
  - L'Utente sta consultando o modificando una dashboard (@uc16, @uc49 o @uc50) con dati disponibili e riquadro degli insight automatici attivo (@uc46).
  - Il layer AI e i metadati di copertura temporale (@uc42) sono disponibili per la dashboard corrente.
- *Post-condizioni*:
  - Gli insight automatici visualizzati nella dashboard risultano riallineati al perimetro filtrato e includono i rilevamenti aggiornati di anomalie/scostamenti (@uc89) e tendenze/stagionalità (@uc90).
- *Scenario principale*:
  1. L'Utente applica, modifica o rimuove uno o più filtri sulla dashboard (filtri trasversali @uc28, temporali @uc29, dimensionali @uc30, combinazioni multiple @uc33 o reset @uc35).
  2. Il sistema rileva l'aggiornamento dei dati visualizzati sui widget compatibili e invoca il layer AI per ricalcolare gli insight sul nuovo set di dati.
  3. Il sistema esegue il rilevamento automatico di anomalie e scostamenti (@uc89) e di tendenze e stagionalità (@uc90), verificando la coerenza rispetto alla copertura temporale.
  4. Il sistema aggiorna il riquadro degli insight automatici con i nuovi testi contestualizzati.
- *Inclusioni*:
  - @uc89 — Rilevamento automatico anomalie e scostamenti (Insight)
  - @uc90 — Rilevamento automatico tendenze e stagionalità (Insight)

==== UC92 — Analisi contesto dashboard da parte dell'Assistente Designer <uc92>
- *Attore principale*: Creatore
- *Pre-condizioni*:
  - Il *Creatore* sta componendo o modificando una dashboard (@uc49 o @uc50) e ha attivato il supporto dell'Assistente AI (@uc76).
  - I metadati del catalogo del Data Warehouse (tabelle dei fatti e dimensioni come vendite, margini, ordini, spedizioni, magazzino, prodotti, clienti e copertura temporale @uc42) sono accessibili al layer AI.
- *Post-condizioni*:
  - Il sistema ha determinato il perimetro informativo della dashboard corrente (widget già presenti, metriche e dimensioni già trattate, eventuali lacune o aree complementari) e ha prodotto una base contestuale coerente per formulare proposte (@uc93).
- *Scenario principale*:
  1. Il sistema legge la configurazione della dashboard corrente, includendo i widget già posizionati sul canvas e i relativi campi/filtri attivi.
  2. L'Assistente Designer incrocia tali informazioni con i metadati delle sorgenti disponibili nel Data Warehouse e con la copertura temporale dei dati.
  3. Il sistema individua metriche, dimensioni o viste correlate non ancora rappresentate e prepara il contesto per la proposta proattiva (@uc93).

==== UC93 — Proposta proattiva di widget pertinenti (Designer) <uc93>
#figure(
  image("/src/shared/diagrammi/uc106_110_assistente_designer.svg", width: 95%),
  caption: [UC92, UC93, UC94, UC95 — Assistente Designer proattivo],
) <fig:uc92_95_assistente_designer>

- *Attore principale*: Creatore
- *Pre-condizioni*:
  - Il *Creatore* è in modalità di costruzione o modifica di una dashboard (@uc49 o @uc50) con il pannello dell'Assistente AI attivo (@uc76).
  - L'Assistente Designer ha completato l'analisi del contesto della dashboard corrente (@uc92) e il servizio LLM è operativo.
- *Post-condizioni*:
  - All'interno del pannello di chat viene mostrato un suggerimento contestuale con la proposta di uno o più widget pertinenti (es. margine per linea di prodotto, monitoraggio ordini in calo, tempi di consegna o stato magazzino), in attesa di conferma (@uc94) o rifiuto (@uc95) da parte del *Creatore*.
- *Scenario principale*:
  1. A seguito dell'analisi del contesto della dashboard (@uc92), l'Assistente Designer individua una visualizzazione complementare rilevante per completare l'analisi.
  2. Il sistema presenta nel pannello conversazionale una proposta chiara che spiega il valore del widget suggerito rispetto ai contenuti già presenti.
  3. Il *Creatore* valuta la proposta e può accettarla per l'inserimento automatico (@uc94) oppure declinarla (@uc95).
- *Scenari di errore*:
  - @ec30 — Gestione errore o timeout del servizio LLM
- *Inclusioni*:
  - @uc92 — Analisi contesto dashboard da parte dell'Assistente Designer
- *Estensioni*:
  - @uc94 — Accettazione suggerimento dell'Assistente Designer
  - @uc95 — Rifiuto suggerimento dell'Assistente Designer

==== UC94 — Accettazione suggerimento dell'Assistente Designer <uc94>
- *Attore principale*: Creatore
- *Pre-condizioni*:
  - L'Assistente Designer ha formulato una proposta proattiva di widget nella chat (@uc93).
  - Il *Creatore* conferma l'inserimento nella dashboard del widget proposto.
- *Post-condizioni*:
  - Il widget suggerito viene generato e aggiunto direttamente nella dashboard senza richiedere *drag & drop* manuale, adattando il layout della griglia reattiva (@uc60) e restando in attesa del salvataggio della dashboard (@uc73).
- *Scenario principale*:
  1. Il *Creatore* conferma esplicitamente il suggerimento proposto dall'Assistente Designer nella chat.
  2. Il sistema valida la configurazione del widget rispetto ai dati e ai metadati del Data Warehouse ed esegue l'interrogazione tramite il backend.
  3. Il sistema inserisce automaticamente il widget nella dashboard, aggiorna la griglia reattiva (@uc60) e mostra la nuova visualizzazione popolata.

==== UC95 — Rifiuto suggerimento dell'Assistente Designer <uc95>
- *Attore principale*: Creatore
- *Pre-condizioni*:
  - L'Assistente Designer ha mostrato una proposta proattiva di widget nella chat (@uc93).
  - Il *Creatore* declina la proposta dell'Assistente Designer.
- *Post-condizioni*:
  - Il widget suggerito non viene inserito nella dashboard e la configurazione corrente rimane invariata.
  - Il pannello di chat resta disponibile per proseguire l'interazione o ricevere nuove richieste.
- *Scenario principale*:
  1. Il *Creatore* seleziona l'opzione di rifiuto o ignora la proposta presentata dall'Assistente Designer nella chat.
  2. Il sistema chiude o archivia il suggerimento corrente senza apportare modifiche al canvas o ai widget della dashboard.
  3. Il *Creatore* può continuare la costruzione della dashboard o inviare nuove richieste all'Assistente AI (@uc85).

=== Attore principale — Amministratore di Sistema (Tecnico IT) <sec:uc_amministratore_di_sistema>

L'*Amministratore di Sistema* (Tecnico IT) dispone dei permessi amministrativi per la gestione delle utenze e dei ruoli, la configurazione sicura delle chiavi API del layer AI, l'amministrazione delle sorgenti dati e del motore analitico, la supervisione delle pipeline ETL#super[G] e il monitoraggio degli audit log e dello stato della piattaforma. Oltre a tali funzionalità amministrative e tecniche, eredita le capacità di consultazione e fruizione previste per l'*Utente autenticato* e il *Visualizzatore*.

==== UC96 — Visualizzazione dashboard amministrativa <uc96>
#figure(
  image("/src/shared/diagrammi/uc111_114_dashboard_lista_utenti.svg", width: 95%),
  caption: [UC96, UC97, UC98, UC99 — Dashboard amministrativa e gestione lista utenti],
) <fig:uc96_99_dashboard_lista_utenti>

- *Attore principale*: Amministratore di Sistema
- *Pre-condizioni*:
  - L'*Amministratore di Sistema* è autenticato sulla piattaforma (@uc1) con ruolo amministrativo.
- *Post-condizioni*:
  - L'*Amministratore di Sistema* visualizza la vista di sintesi sullo stato della piattaforma (utenti attivi, sorgenti dati, configurazione chiavi API del layer AI, esecuzioni ETL e stato di sistema).
- *Scenario principale*:
  1. L'*Amministratore di Sistema* accede alla sezione amministrativa della web application.
  2. Il sistema recupera tramite API backend i dati di sintesi su utenze, connettività verso il gestionale ERP e il Data Warehouse, stato delle pipeline ETL, configurazione del layer AI e attività recenti.
  3. Il sistema presenta la dashboard amministrativa aggiornata.

==== UC97 — Visualizzazione lista utenti <uc97>
- *Attore principale*: Amministratore di Sistema
- *Pre-condizioni*:
  - L'*Amministratore di Sistema* è autenticato sulla piattaforma (@uc1) con ruolo amministrativo.
- *Post-condizioni*:
  - L'*Amministratore di Sistema* visualizza l'elenco degli account registrati sulla piattaforma con le relative informazioni sintetiche (@uc98).
- *Scenario principale*:
  1. L'*Amministratore di Sistema* accede alla sezione di gestione utenti.
  2. Il sistema interroga il backend e carica l'elenco degli utenti registrati salvati nel database relazionale di servizio.
  3. Il sistema mostra la lista utenti, includendo per ciascun account i dettagli sintetici (@uc98).
- *Inclusioni*:
  - @uc98 — Visualizzazione singolo utente in lista

==== UC98 — Visualizzazione singolo utente in lista <uc98>
- *Attore principale*: Amministratore di Sistema
- *Pre-condizioni*:
  - L'*Amministratore di Sistema* sta consultando la lista utenti (@uc97) ed è presente almeno un account registrato.
- *Post-condizioni*:
  - Per ciascun utente presente in elenco sono visibili indirizzo email (@uc98_1), ruolo assegnato (@uc98_2) e stato dell'account (@uc98_3).
- *Scenario principale*:
  1. Il sistema renderizza ciascuna riga o scheda dell'elenco utenti a partire dai dati restituiti dal backend.
  2. Il sistema espone l'indirizzo email dell'utente (@uc98_1), il ruolo ricoperto tra *Visualizzatore*, *Creatore* o *Amministratore* (@uc98_2) e lo stato corrente dell'account (*attivo* o *sospeso*, @uc98_3).
- *Inclusioni*:
  - @uc98_1 — Visualizzazione email utente
  - @uc98_2 — Visualizzazione ruolo utente
  - @uc98_3 — Visualizzazione stato account

===== UC98.1 — Visualizzazione email utente <uc98_1>
- *Attore principale*: Amministratore di Sistema
- *Pre-condizioni*:
  - È in corso la visualizzazione di un singolo utente all'interno della lista utenti (@uc98).
- *Post-condizioni*:
  - L'indirizzo email associato all'account dell'utente è visibile all'*Amministratore di Sistema*.
- *Scenario principale*:
  1. Il sistema legge l'indirizzo email dell'account dal record utente.
  2. Il sistema mostra l'indirizzo email nel dettaglio sintetico dell'utente in elenco.

===== UC98.2 — Visualizzazione ruolo utente <uc98_2>
- *Attore principale*: Amministratore di Sistema
- *Pre-condizioni*:
  - È in corso la visualizzazione di un singolo utente all'interno della lista utenti (@uc98).
- *Post-condizioni*:
  - Il ruolo assegnato all'account (*Visualizzatore*, *Creatore* o *Amministratore*) è visibile all'*Amministratore di Sistema*.
- *Scenario principale*:
  1. Il sistema legge il ruolo assegnato all'account dell'utente.
  2. Il sistema mostra il ruolo corrispondente (*Visualizzatore*, *Creatore* o *Amministratore*) nel dettaglio dell'utente in elenco.

===== UC98.3 — Visualizzazione stato account <uc98_3>
- *Attore principale*: Amministratore di Sistema
- *Pre-condizioni*:
  - È in corso la visualizzazione di un singolo utente all'interno della lista utenti (@uc98).
- *Post-condizioni*:
  - Lo stato corrente dell'account (*attivo* o *sospeso*) è visibile all'*Amministratore di Sistema*.
- *Scenario principale*:
  1. Il sistema legge lo stato operativo dell'account dell'utente.
  2. Il sistema mostra l'indicazione dello stato (*attivo* o *sospeso*) nel dettaglio dell'utente in elenco.

==== UC99 — Ricerca e filtraggio lista utenti <uc99>
- *Attore principale*: Amministratore di Sistema
- *Pre-condizioni*:
  - L'*Amministratore di Sistema* sta consultando la lista utenti (@uc97).
- *Post-condizioni*:
  - L'elenco visualizzato mostra esclusivamente gli utenti che soddisfano i criteri di ricerca testuale o i filtri impostati (per email, ruolo o stato dell'account).
- *Scenario principale*:
  1. L'*Amministratore di Sistema* inserisce una parola chiave di ricerca (es. sull'email) oppure seleziona uno o più filtri per ruolo (*Visualizzatore*, *Creatore*, *Amministratore*) o stato (*attivo*, *sospeso*).
  2. Il sistema filtra i record in base ai criteri indicati e aggiorna l'elenco degli utenti mostrati.
  3. L'*Amministratore di Sistema* consulta i risultati filtrati o reimposta i criteri per tornare all'elenco completo.

==== UC100 — Creazione nuovo account utente <uc100>
#figure(
  image("/src/shared/diagrammi/uc115_117_creazione_ruoli_utente.svg", width: 95%),
  caption: [UC100, UC100.1, UC100.2, UC101 — Creazione account e gestione ruoli utente],
) <fig:uc100_101_creazione_ruoli_utente>

- *Attore principale*: Amministratore di Sistema
- *Pre-condizioni*:
  - L'*Amministratore di Sistema* è autenticato sulla piattaforma (@uc1) con ruolo amministrativo ed è nella sezione di gestione utenti (@uc97).
- *Post-condizioni*:
  - Viene creato un nuovo account utente nel sistema con indirizzo email e ruolo assegnato (*Visualizzatore*, *Creatore* o *Amministratore*), in attesa dell'impostazione della password iniziale tramite email (@uc4) e con invio della relativa notifica/link.
- *Scenario principale*:
  1. L'*Amministratore di Sistema* avvia la procedura di creazione di un nuovo account utente.
  2. L'*Amministratore di Sistema* inserisce l'indirizzo email del nuovo utente (@uc100_1).
  3. L'*Amministratore di Sistema* assegna il ruolo da attribuire all'account tra *Visualizzatore*, *Creatore* o *Amministratore* (@uc100_2).
  4. Il sistema valida i dati, registra il nuovo account nel database relazionale di servizio e invia l'email per l'impostazione della prima password (@uc4).
- *Scenari di errore*:
  - @ec31 — Email già utilizzata in creazione utente
- *Inclusioni*:
  - @uc100_1 — Inserimento email nuovo utente
  - @uc100_2 — Assegnazione ruolo nuovo utente

===== UC100.1 — Inserimento email nuovo utente <uc100_1>
- *Attore principale*: Amministratore di Sistema
- *Pre-condizioni*:
  - È in corso la creazione di un nuovo account utente (@uc100).
- *Post-condizioni*:
  - L'indirizzo email del nuovo utente è acquisito e validato formalmente per la registrazione dell'account.
- *Scenario principale*:
  1. L'*Amministratore di Sistema* digita l'indirizzo email da associare al nuovo account.
  2. Il sistema verifica il formato dell'indirizzo email e controlla che non risulti già associato a un altro account (@ec31).

===== UC100.2 — Assegnazione ruolo nuovo utente <uc100_2>
- *Attore principale*: Amministratore di Sistema
- *Pre-condizioni*:
  - È in corso la creazione di un nuovo account utente (@uc100).
- *Post-condizioni*:
  - Il ruolo selezionato (*Visualizzatore*, *Creatore* o *Amministratore*) è associato al nuovo account per determinarne i permessi sulla piattaforma.
- *Scenario principale*:
  1. L'*Amministratore di Sistema* seleziona il ruolo da attribuire al nuovo utente tra *Visualizzatore* (sola consultazione, filtri, esportazioni e interrogazione in sola lettura dell'assistente AI), *Creatore* (consultazione più creazione, modifica ed eliminazione dashboard e uso dell'Assistente AI per generare/inserire widget) o *Amministratore* (gestione utenze, configurazione chiavi API AI, sorgenti dati, ETL e audit).
  2. Il sistema associa il ruolo scelto alla configurazione del nuovo account.

==== UC101 — Modifica ruolo e permessi utente <uc101>
- *Attore principale*: Amministratore di Sistema
- *Pre-condizioni*:
  - L'*Amministratore di Sistema* è autenticato sulla piattaforma (@uc1) con ruolo amministrativo ed ha individuato un account esistente nella lista utenti (@uc97).
- *Post-condizioni*:
  - Il ruolo dell'utente selezionato viene aggiornato tra *Visualizzatore*, *Creatore* e *Amministratore* e i relativi permessi applicativi risultano effettivi sulle successive operazioni e richieste API.
- *Scenario principale*:
  1. L'*Amministratore di Sistema* seleziona un utente registrato e accede alla modifica del ruolo assegnato.
  2. L'*Amministratore di Sistema* sceglie il nuovo ruolo tra *Visualizzatore*, *Creatore* o *Amministratore* e conferma l'aggiornamento.
  3. Il sistema aggiorna il ruolo dell'utente sul server e applica i permessi corrispondenti alle sue sessioni e richieste API.

==== UC102 — Reset password utente da parte dell'Amministratore <uc102>
#figure(
  image("/src/shared/diagrammi/uc118_119_reset_sospensione_utente.svg", width: 95%),
  caption: [UC102, UC102.1, UC103, UC103.1 — Reset password e sospensione account utente],
) <fig:uc102_103_reset_sospensione_utente>

- *Attore principale*: Amministratore di Sistema
- *Pre-condizioni*:
  - L'*Amministratore di Sistema* è autenticato sulla piattaforma (@uc1) con ruolo amministrativo ed è nella sezione di gestione utenti (@uc97).
- *Post-condizioni*:
  - Viene avviato il ripristino della password per l'account utente selezionato (tramite invio di un link di reimpostazione o generazione di una password temporanea), previa conferma esplicita (@uc102_1).
- *Scenario principale*:
  1. L'*Amministratore di Sistema* seleziona un account utente dalla lista utenti (@uc97) e avvia la procedura di reset della password.
  2. Il sistema richiede conferma dell'operazione di reset (@uc102_1).
  3. L'*Amministratore di Sistema* conferma il reset della password (@uc102_1).
  4. Il sistema avvia il ripristino della password per l'account selezionato (inviando il link di reimpostazione o generando la password temporanea) e aggiorna lo stato delle credenziali sul server.
- *Inclusioni*:
  - @uc102_1 — Conferma reset password utente

===== UC102.1 — Conferma reset password utente <uc102_1>
- *Attore principale*: Amministratore di Sistema
- *Pre-condizioni*:
  - L'*Amministratore di Sistema* ha avviato il reset della password per un account utente selezionato (@uc102).
- *Post-condizioni*:
  - L'operazione di reset della password è confermata e viene eseguita sul sistema.
- *Scenario principale*:
  1. Il sistema espone una richiesta di conferma esplicita per il reset della password dell'utente selezionato.
  2. L'*Amministratore di Sistema* conferma l'operazione, consentendo al sistema di procedere con il ripristino della password.

==== UC103 — Sospensione account utente <uc103>
- *Attore principale*: Amministratore di Sistema
- *Pre-condizioni*:
  - L'*Amministratore di Sistema* è autenticato sulla piattaforma (@uc1) con ruolo amministrativo ed è nella sezione di gestione utenti (@uc97).
  - L'account utente selezionato non risulta già sospeso.
- *Post-condizioni*:
  - L'accesso dell'utente selezionato viene temporaneamente disabilitato e lo stato dell'account risulta *sospeso* (@uc98_3), impedendo nuovi accessi (@ec2).
- *Scenario principale*:
  1. L'*Amministratore di Sistema* seleziona un account utente attivo dalla lista utenti (@uc97) e avvia la sospensione dell'account.
  2. Il sistema richiede conferma della sospensione dell'account (@uc103_1).
  3. L'*Amministratore di Sistema* conferma la sospensione dell'account (@uc103_1).
  4. Il sistema imposta lo stato dell'account su *sospeso* nel database relazionale di servizio e disabilita temporaneamente l'accesso dell'utente.
- *Inclusioni*:
  - @uc103_1 — Conferma sospensione utente

===== UC103.1 — Conferma sospensione utente <uc103_1>
- *Attore principale*: Amministratore di Sistema
- *Pre-condizioni*:
  - L'*Amministratore di Sistema* ha avviato la sospensione di un account utente selezionato (@uc103).
- *Post-condizioni*:
  - La sospensione dell'account utente è confermata e il sistema procede a disabilitare temporaneamente l'accesso.
- *Scenario principale*:
  1. Il sistema richiede conferma esplicita prima di sospendere l'account utente selezionato.
  2. L'*Amministratore di Sistema* conferma la sospensione, permettendo al sistema di aggiornare lo stato dell'account a *sospeso*.

==== UC104 — Riattivazione account utente <uc104>
#figure(
  image("/src/shared/diagrammi/uc120_121_riattivazione_eliminazione_utente.svg", width: 95%),
  caption: [UC104, UC104.1, UC105, UC105.1 — Riattivazione ed eliminazione account utente],
) <fig:uc104_105_riattivazione_eliminazione_utente>

- *Attore principale*: Amministratore di Sistema
- *Pre-condizioni*:
  - L'*Amministratore di Sistema* è autenticato sulla piattaforma (@uc1) con ruolo amministrativo ed è nella sezione di gestione utenti (@uc97).
  - L'account utente selezionato risulta in stato *sospeso* (@uc98_3).
- *Post-condizioni*:
  - L'account utente selezionato torna allo stato *attivo* (@uc98_3) e l'utente può nuovamente autenticarsi e accedere alla piattaforma secondo il proprio ruolo (@uc1).
- *Scenario principale*:
  1. L'*Amministratore di Sistema* seleziona un account utente sospeso dalla lista utenti (@uc97) e avvia la riattivazione dell'account.
  2. Il sistema richiede conferma della riattivazione dell'account (@uc104_1).
  3. L'*Amministratore di Sistema* conferma la riattivazione dell'account (@uc104_1).
  4. Il sistema imposta lo stato dell'account su *attivo* nel database relazionale di servizio e riabilita l'accesso dell'utente.
- *Inclusioni*:
  - @uc104_1 — Conferma riattivazione utente

===== UC104.1 — Conferma riattivazione utente <uc104_1>
- *Attore principale*: Amministratore di Sistema
- *Pre-condizioni*:
  - L'*Amministratore di Sistema* ha avviato la riattivazione di un account utente sospeso (@uc104).
- *Post-condizioni*:
  - La riattivazione dell'account utente è confermata e il sistema procede a ripristinare l'accesso.
- *Scenario principale*:
  1. Il sistema richiede conferma esplicita prima di riattivare l'account utente selezionato.
  2. L'*Amministratore di Sistema* conferma la riattivazione, permettendo al sistema di aggiornare lo stato dell'account ad *attivo*.

==== UC105 — Eliminazione account utente <uc105>
- *Attore principale*: Amministratore di Sistema
- *Pre-condizioni*:
  - L'*Amministratore di Sistema* è autenticato sulla piattaforma (@uc1) con ruolo amministrativo ed è nella sezione di gestione utenti (@uc97).
  - Esiste un account utente selezionato da rimuovere definitivamente.
- *Post-condizioni*:
  - L'account utente selezionato viene rimosso definitivamente dal sistema, previa conferma esplicita (@uc105_1), e non può più accedere alla piattaforma.
- *Scenario principale*:
  1. L'*Amministratore di Sistema* seleziona un account utente dalla lista utenti (@uc97) e avvia l'eliminazione definitiva dell'account.
  2. Il sistema richiede conferma dell'eliminazione dell'account (@uc105_1).
  3. L'*Amministratore di Sistema* conferma l'eliminazione dell'account (@uc105_1).
  4. Il sistema rimuove definitivamente l'account dal database relazionale di servizio e invalida eventuali sessioni attive associate.
- *Inclusioni*:
  - @uc105_1 — Conferma eliminazione utente

===== UC105.1 — Conferma eliminazione utente <uc105_1>
- *Attore principale*: Amministratore di Sistema
- *Pre-condizioni*:
  - L'*Amministratore di Sistema* ha avviato l'eliminazione di un account utente selezionato (@uc105).
- *Post-condizioni*:
  - L'eliminazione definitiva dell'account utente è confermata e il sistema procede alla rimozione.
- *Scenario principale*:
  1. Il sistema richiede conferma esplicita prima di eliminare definitivamente l'account utente selezionato.
  2. L'*Amministratore di Sistema* conferma l'eliminazione, permettendo al sistema di procedere con la rimozione dell'account.

==== UC106 — Configurazione chiavi API per l'Intelligenza Artificiale <uc106>
#figure(
  image("/src/shared/diagrammi/uc122_125_configurazione_layer_ai.svg", width: 60%),
  caption: [UC106, UC107, UC108 — Configurazione e verifica del Layer AI],
) <fig:uc106_108_configurazione_layer_ai>

- *Attore principale*: Amministratore di Sistema
- *Pre-condizioni*:
  - L'*Amministratore di Sistema* è autenticato sulla piattaforma (@uc1) con ruolo amministrativo ed è nella sezione di configurazione del sistema o del Layer AI (@uc96).
- *Post-condizioni*:
  - La chiave API del provider LLM commerciale selezionato viene salvata o ruotata in sicurezza sul lato server senza esporla al frontend o nei repository, risultando disponibile per le successive chiamate del Layer AI.
- *Scenario principale*:
  1. L'*Amministratore di Sistema* accede alla sezione di configurazione del Layer AI e seleziona l'inserimento, l'aggiornamento o la rotazione della chiave API per il provider LLM.
  2. L'*Amministratore di Sistema* inserisce la chiave API richiesta e avvia il salvataggio.
  3. Il sistema memorizza la chiave in modo sicuro sul server e conferma l'avvenuta configurazione.
- *Scenari di errore*:
  - @ec32 — Errore o chiave API AI non valida

==== UC107 — Test connettività API Layer AI <uc107>
- *Attore principale*: Amministratore di Sistema
- *Pre-condizioni*:
  - L'*Amministratore di Sistema* è autenticato sulla piattaforma (@uc1) con ruolo amministrativo ed è nella sezione di configurazione del Layer AI (@uc96).
  - Risulta configurata almeno una chiave API per il provider LLM selezionato (@uc106).
- *Post-condizioni*:
  - Il sistema notifica all'*Amministratore di Sistema* l'esito della verifica di raggiungibilità e autenticazione verso il servizio LLM.
- *Scenario principale*:
  1. L'*Amministratore di Sistema* avvia il test di connettività verso l'API del Layer AI.
  2. Il sistema effettua una chiamata di verifica utilizzando la chiave API configurata e i parametri operativi attivi (@uc108).
  3. Il sistema riceve riscontro positivo dal servizio LLM e mostra l'esito favorevole del test.
- *Scenari di errore*:
  - @ec32 — Errore o chiave API AI non valida

==== UC108 — Configurazione parametri operativi Layer AI <uc108>
- *Attore principale*: Amministratore di Sistema
- *Pre-condizioni*:
  - L'*Amministratore di Sistema* è autenticato sulla piattaforma (@uc1) con ruolo amministrativo ed è nella sezione di configurazione del Layer AI (@uc96).
- *Post-condizioni*:
  - I parametri operativi del Layer AI (modello LLM selezionato, timeout delle richieste e limiti di utilizzo) vengono salvati sul server e applicati alle successive elaborazioni dell'assistente.
- *Scenario principale*:
  1. L'*Amministratore di Sistema* accede alla configurazione dei parametri operativi del Layer AI.
  2. L'*Amministratore di Sistema* imposta il modello LLM da utilizzare, il timeout delle richieste e gli eventuali limiti di utilizzo.
  3. Il sistema valida i parametri inseriti, li salva lato server e conferma l'aggiornamento della configurazione.

==== UC109 — Configurazione connessione al Gestionale ERP <uc109>
#figure(
  image("/src/shared/diagrammi/uc126_128_connessione_erp.svg", width: 60%),
  caption: [UC109, UC110 — Configurazione e test connessione al Gestionale ERP],
) <fig:uc109_110_connessione_erp>

- *Attore principale*: Amministratore di Sistema
- *Attore secondario*: Gestionale ERP#super[G]
- *Pre-condizioni*:
  - L'Amministratore è autenticato nel sistema con privilegi amministrativi.
- *Post-condizioni*:
  - I parametri di connessione al gestionale ERP (connettore ODBC o endpoint del middleware JSON, credenziali e intervallo di sincronizzazione) vengono salvati lato server in forma sicura.
- *Scenario principale*:
  1. L'Amministratore accede alla sezione di configurazione delle sorgenti dati.
  2. L'Amministratore seleziona la modalità di integrazione con il gestionale ERP (connettore ODBC oppure middleware JSON).
  3. L'Amministratore inserisce o aggiorna i parametri di connessione e le relative credenziali.
  4. L'Amministratore salva la configurazione.

==== UC110 — Test connessione al Gestionale ERP <uc110>
- *Attore principale*: Amministratore di Sistema
- *Attore secondario*: Gestionale ERP#super[G]
- *Pre-condizioni*:
  - L'Amministratore è autenticato nel sistema.
  - I parametri di connessione al gestionale ERP sono stati inseriti o salvati (@uc109).
- *Post-condizioni*:
  - Il sistema verifica la raggiungibilità della sorgente ERP e mostra l'esito positivo della connessione.
- *Scenario principale*:
  1. L'Amministratore seleziona il comando di verifica della connessione verso il gestionale ERP.
  2. Il backend tenta l'handshake e l'autenticazione verso il connettore ODBC o il middleware JSON configurato.
  3. Il sistema conferma che la sorgente ERP è raggiungibile e operativa.
- *Scenari di errore*:
  - @ec33 — Errore di connessione al Gestionale ERP

==== UC111 — Configurazione database relazionale di servizio (Raw Data Store) <uc111>
#figure(
  image("/src/shared/diagrammi/uc129_131_database_dw.svg", width: 95%),
  caption: [UC111, UC112, UC113 — Configurazione Raw Data Store e Data Warehouse],
) <fig:uc111_113_database_dw>

- *Attore principale*: Amministratore di Sistema
- *Pre-condizioni*:
  - L'Amministratore è autenticato nel sistema.
- *Post-condizioni*:
  - La configurazione del database relazionale di servizio (es. PostgreSQL, MySQL o MariaDB) destinato al *Raw Data Store* e alla persistenza delle configurazioni utente viene salvata lato server.
- *Scenario principale*:
  1. L'Amministratore accede alle impostazioni di persistenza dati.
  2. L'Amministratore seleziona il DBMS relazionale e inserisce host, porta, nome del database e credenziali di accesso.
  3. L'Amministratore conferma e salva la configurazione.

==== UC112 — Selezione e configurazione motore analitico (Supporto Multi-Database) <uc112>
- *Attore principale*: Amministratore di Sistema
- *Pre-condizioni*:
  - L'Amministratore è autenticato nel sistema.
- *Post-condizioni*:
  - Il motore analitico del Data Warehouse#super[G] viene configurato tramite il livello di astrazione multi-database (*sorgente pluggable*), impostando DuckDB#super[G] come motore predefinito oppure un motore alternativo supportato.
- *Scenario principale*:
  1. L'Amministratore accede alla sezione di configurazione del Data Warehouse.
  2. L'Amministratore sceglie il motore analitico desiderato tra quelli supportati dall'astrazione *pluggable* (DuckDB predefinito o database alternativi quali PostgreSQL, MySQL/MariaDB, ClickHouse).
  3. L'Amministratore inserisce il percorso del file analitico o i parametri di connessione del database selezionato.
  4. L'Amministratore salva la configurazione.

==== UC113 — Test connessione al Data Warehouse <uc113>
- *Attore principale*: Amministratore di Sistema
- *Pre-condizioni*:
  - L'Amministratore è autenticato nel sistema.
  - Il motore analitico del Data Warehouse#super[G] è stato configurato (@uc112).
- *Post-condizioni*:
  - Il sistema verifica l'operatività del motore analitico selezionato e restituisce l'esito del controllo.
- *Scenario principale*:
  1. L'Amministratore avvia il test di connessione verso il Data Warehouse.
  2. Il backend esegue una query di verifica attraverso il livello di astrazione multi-database.
  3. Il sistema notifica all'Amministratore il corretto funzionamento della connessione.
- *Scenari di errore*:
  - Il motore analitico non è raggiungibile o i parametri sono errati: il sistema mostra un messaggio di errore diagnostico senza alterare la configurazione salvata.

==== UC114 — Visualizzazione catalogo metadati dello Star Schema <uc114>
#figure(
  image("/src/shared/diagrammi/uc132_133_catalogo_metadati.svg", width: 92%),
  caption: [UC114, UC115 — Consultazione e aggiornamento catalogo metadati],
) <fig:uc114_115_catalogo_metadati>

- *Attore principale*: Amministratore di Sistema
- *Pre-condizioni*:
  - L'Amministratore è autenticato nel sistema.
  - Il Data Warehouse#super[G] è connesso e contiene lo schema dimensionale (*star schema*).
- *Post-condizioni*:
  - Il sistema mostra l'elenco delle tabelle dei fatti (es. vendite, ordini, consegne), delle tabelle dimensione (es. clienti, articoli, agenti, tempo) e dei relativi campi.
- *Scenario principale*:
  1. L'Amministratore accede alla sezione dedicata al catalogo dei metadati.
  2. Il sistema interroga lo schema del Data Warehouse e visualizza le tabelle, le relazioni e i tipi di dato disponibili.

==== UC115 — Aggiornamento catalogo metadati per il layer AI <uc115>
- *Attore principale*: Amministratore di Sistema
- *Pre-condizioni*:
  - L'Amministratore è autenticato nel sistema e il Data Warehouse#super[G] è connesso e contiene lo schema dimensionale (*star schema*).
- *Post-condizioni*:
  - Le descrizioni semantiche e gli alias dei campi e delle tabelle dello *star schema* vengono aggiornati e resi disponibili al layer AI#super[G] per migliorare l'interpretazione delle richieste in linguaggio naturale.
- *Scenario principale*:
  1. L'Amministratore seleziona una tabella o colonna dal catalogo metadati (@uc114).
  2. L'Amministratore inserisce o modifica la descrizione semantica di dominio (es. vendite, margini, tempi di sosta, stato magazzino).
  3. L'Amministratore salva l'aggiornamento dei metadati.
- *Inclusioni*:
  - @uc114

==== UC116 — Configurazione pianificazione automatica ETL <uc116>
#figure(
  image("/src/shared/diagrammi/uc134_138_gestione_etl.svg", width: 98%),
  caption: [UC116, UC117, UC118, UC119 — Gestione e monitoraggio pipeline ETL],
) <fig:uc116_119_gestione_etl>

- *Attore principale*: Amministratore di Sistema
- *Pre-condizioni*:
  - L'Amministratore è autenticato nel sistema.
  - Le connessioni al *Raw Data Store* (@uc111) e al Data Warehouse#super[G] (@uc112) sono configurate.
- *Post-condizioni*:
  - La schedulazione automatica della pipeline ETL#super[G] viene salvata e attivata secondo la frequenza impostata.
- *Scenario principale*:
  1. L'Amministratore accede alla sezione di gestione della pipeline ETL.
  2. L'Amministratore imposta l'intervallo o l'orario di esecuzione automatica dei flussi di trasformazione.
  3. L'Amministratore salva la pianificazione.

==== UC117 — Avvio manuale pipeline ETL <uc117>
- *Attore principale*: Amministratore di Sistema
- *Pre-condizioni*:
  - L'Amministratore è autenticato nel sistema.
  - Non è già in corso un'esecuzione bloccante della stessa pipeline ETL#super[G].
- *Post-condizioni*:
  - Il sistema avvia immediatamente un job ETL di estrazione, pulizia, normalizzazione e caricamento nel Data Warehouse#super[G].
- *Scenario principale*:
  1. L'Amministratore seleziona il comando di esecuzione immediata della pipeline ETL.
  2. Il sistema accoda e avvia il processo ETL mostrando lo stato di avanzamento.

==== UC118 — Visualizzazione storico esecuzioni ETL <uc118>
- *Attore principale*: Amministratore di Sistema
- *Pre-condizioni*:
  - L'Amministratore è autenticato nel sistema.
- *Post-condizioni*:
  - Il sistema mostra l'elenco cronologico delle esecuzioni della pipeline ETL#super[G] con le informazioni sintetiche di ciascun job.
- *Scenario principale*:
  1. L'Amministratore accede alla sezione dedicata allo storico delle esecuzioni ETL.
  2. Il sistema recupera e visualizza la lista dei job eseguiti ordinati dal più recente al meno recente.
- *Inclusioni*:
  - @uc119

==== UC119 — Visualizzazione dettagli singola esecuzione ETL <uc119>
- *Attore principale*: Amministratore di Sistema
- *Pre-condizioni*:
  - L'Amministratore sta consultando lo storico delle esecuzioni ETL (@uc118) ed è presente almeno un job eseguito.
- *Post-condizioni*:
  - Per ogni esecuzione ETL mostrata (o selezionata) nello storico, il sistema espone i dettagli completi relativi a timestamp, esito e numero di record elaborati.
- *Scenario principale*:
  1. Il sistema recupera i dettagli riepilogativi dell'esecuzione ETL dalla lista storica.
  2. Il sistema visualizza timestamp di avvio e fine (@uc119_1), esito (@uc119_2) e conteggio dei record elaborati (@uc119_3).
- *Scenari di errore*:
  - @ec34 — Visualizzazione log errori ETL
- *Inclusioni*:
  - @uc119_1
  - @uc119_2
  - @uc119_3

===== UC119.1 — Visualizzazione timestamp avvio e fine ETL <uc119_1>
- *Attore principale*: Amministratore di Sistema
- *Pre-condizioni*:
  - L'Amministratore sta visualizzando i dettagli di un'esecuzione ETL (@uc119).
- *Post-condizioni*:
  - Il sistema mostra data e ora di avvio e di conclusione (o durata) del job selezionato.
- *Scenario principale*:
  1. L'Amministratore visualizza gli istanti temporali di esecuzione del job ETL.

===== UC119.2 — Visualizzazione esito esecuzione ETL <uc119_2>
- *Attore principale*: Amministratore di Sistema
- *Pre-condizioni*:
  - L'Amministratore sta visualizzando i dettagli di un'esecuzione ETL (@uc119).
- *Post-condizioni*:
  - Il sistema mostra lo stato finale o corrente dell'esecuzione (*completato*, *in corso* o *fallito*).
- *Scenario principale*:
  1. L'Amministratore visualizza l'esito del job ETL.

===== UC119.3 — Visualizzazione numero record elaborati <uc119_3>
- *Attore principale*: Amministratore di Sistema
- *Pre-condizioni*:
  - L'Amministratore sta visualizzando i dettagli di un'esecuzione ETL (@uc119).
- *Post-condizioni*:
  - Il sistema mostra il numero di record estratti dal *Raw Data Store*, trasformati e caricati nel Data Warehouse#super[G].
- *Scenario principale*:
  1. L'Amministratore visualizza i contatori dei record elaborati dal job ETL.

=== Attori esterni e automatici — Gestionale ERP e Timer di sistema <sec:uc_gestionale_erp>

Questa sezione raccoglie i casi d'uso di ingestione automatica verso il *Raw Data Store*: in modalità *pull* (ODBC) il flusso è avviato periodicamente dal *Timer di sistema (Scheduler)* con il *Gestionale ERP* come attore secondario, mentre in modalità *push* (middleware JSON) l'interazione è avviata dal *Gestionale ERP*.

==== UC120 — Estrazione dati grezzi da Gestionale ERP via ODBC <uc120>
#figure(
  image("/src/shared/diagrammi/uc139_140_estrazione_erp.svg", width: 60%),
  caption: [UC120, UC121 — Acquisizione dati grezzi dal Gestionale ERP],
) <fig:uc120_121_estrazione_erp>

- *Attore principale*: Timer di sistema (Scheduler)
- *Attore secondario*: Gestionale ERP#super[G]
- *Pre-condizioni*:
  - La connessione ODBC verso il gestionale ERP e il relativo intervallo di sincronizzazione sono configurati e attivi (@uc109).
- *Post-condizioni*:
  - I dati operativi grezzi estratti dal gestionale vengono acquisiti dal livello di ingestione e storicizzati fedelmente nel *Raw Data Store*.
- *Scenario principale*:
  1. Al raggiungimento dell'intervallo pianificato, il *Timer di sistema* avvia il modulo di ingestione per interrogare il gestionale ERP tramite il connettore ODBC configurato.
  2. Il gestionale ERP espone i record operativi richiesti (ordini, vendite, movimenti di magazzino, tempi di consegna).
  3. Il sistema acquisisce i dati grezzi mantenendo traccia fedele di quanto ricevuto dall'ERP.
- *Scenari di errore*:
  - La sorgente ERP non è raggiungibile o restituisce un errore: il ciclo di estrazione viene interrotto in sicurezza e l'errore viene registrato nei log di sistema.

==== UC121 — Ricezione dati grezzi da Gestionale ERP via middleware JSON <uc121>
- *Attore principale*: Gestionale ERP#super[G]
- *Pre-condizioni*:
  - L'integrazione tramite middleware JSON è configurata e attiva (@uc109).
- *Post-condizioni*:
  - I payload JSON ricevuti dal middleware vengono validati sintatticamente e storicizzati fedelmente nel *Raw Data Store*.
- *Scenario principale*:
  1. Il gestionale ERP, attraverso il middleware dedicato, trasmette i dati operativi in formato JSON verso l'endpoint di ingestione della piattaforma.
  2. Il sistema riceve i flussi JSON e li archivia fedelmente nel database relazionale di servizio (*Raw Data Store*).
- *Scenari di errore*:
  - Il payload ricevuto risulta malformato o incompleto: il sistema rifiuta il pacchetto anomalo e registra l'errore per l'Amministratore.

= Scenari d'Errore<cap:scenari_errore>

== EC1 — Autenticazione non riuscita <ec1>

- *Caso d'uso base*: UC1 — Autenticazione utente — @uc1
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

== EC2 — Accesso con account sospeso <ec2>

- *Caso d'uso base*: UC1 — Autenticazione utente — @uc1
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

== EC3 — Sessione scaduta o token non valido <ec3>

- *Caso d'uso base*: UC1 — Autenticazione utente — @uc1
- *Attore principale*: Utente non autenticato
- *Pre-condizioni*:
  - L'Utente disponeva di una sessione precedente il cui token di autenticazione è scaduto o è stato invalidato.
- *Post-condizioni*:
  - Il sistema nega l'accesso alle risorse protette e reindirizza l'Utente alla pagina di autenticazione.
- *Scenario principale*:
  1. L'Utente tenta di interagire con la piattaforma dopo la scadenza della sessione.
  2. Il sistema rileva il token non valido o scaduto e richiede una nuova autenticazione (@uc1).

== EC4 — Codice 2FA errato <ec4>

- *Caso d'uso base*: UC3 — Autenticazione a due fattori — @uc2
- *Attore principale*: Utente non autenticato
- *Pre-condizioni*:
  - L'Utente ha superato il primo controllo delle credenziali e ha inserito un codice 2FA non corrispondente a quello generato.
- *Post-condizioni*:
  - Il sistema non completa l'autenticazione e mostra un messaggio di errore.
- *Scenario principale*:
  1. L'Utente invia un codice 2FA errato.
  2. Il sistema rifiuta il codice e segnala l'errore all'Utente.

== EC5 — Codice 2FA scaduto <ec5>

- *Caso d'uso base*: UC3 — Autenticazione a due fattori — @uc2
- *Attore principale*: Utente non autenticato
- *Pre-condizioni*:
  - L'Utente ha inserito un codice 2FA corretto ma oltre il limite temporale di validità.
- *Post-condizioni*:
  - Il sistema non completa l'autenticazione e invita l'Utente a richiedere un nuovo codice.
- *Scenario principale*:
  1. L'Utente invia un codice 2FA scaduto.
  2. Il sistema segnala la scadenza del codice temporaneo.

== EC6 — Email non associata ad alcun account <ec6>

- *Caso d'uso base*: UC5 — Recupero password — @uc5
- *Attore principale*: Utente non autenticato
- *Pre-condizioni*:
  - L'Utente ha inviato una richiesta di recupero password inserendo un indirizzo email non presente nel sistema.
- *Post-condizioni*:
  - Il sistema non invia alcuna email di ripristino e informa l'Utente dell'esito della verifica.
- *Scenario principale*:
  1. L'Utente inserisce un indirizzo email non associato ad alcun account.
  2. Il sistema rileva l'assenza dell'account e mostra il relativo messaggio informativo.

== EC7 — Password non coincidenti <ec7>

- *Caso d'uso base*: UC5 — Recupero password — @uc5
- *Attore principale*: Utente non autenticato / Utente autenticato
- *Pre-condizioni*:
  - L'Utente sta impostando o modificando la password e ha inserito due valori differenti tra nuova password e campo di conferma.
- *Post-condizioni*:
  - Il sistema annulla il salvataggio della password e mostra un messaggio di errore.
- *Scenario principale*:
  1. L'Utente conferma l'invio di due password non coincidenti.
  2. Il sistema rileva la discrepanza e mostra il messaggio di errore all'Utente.

== EC8 — Password non conforme ai criteri di sicurezza <ec8>

- *Caso d'uso base*: UC5 — Recupero password — @uc5
- *Attore principale*: Utente non autenticato / Utente autenticato
- *Pre-condizioni*:
  - L'Utente ha inserito una nuova password (in fase di attivazione, ripristino o modifica) che non soddisfa i requisiti minimi di sicurezza previsti dalla piattaforma.
- *Post-condizioni*:
  - Il sistema annulla il salvataggio della password e mostra i criteri di sicurezza richiesti.
- *Scenario principale*:
  1. L'Utente invia una password non conforme ai criteri di sicurezza.
  2. Il sistema blocca l'operazione e mostra il messaggio informativo con i requisiti da rispettare.

== EC9 — Link di impostazione/reimpostazione password scaduto <ec9>

- *Caso d'uso base*: UC5 — Recupero password — @uc5
- *Attore principale*: Utente non autenticato
- *Pre-condizioni*:
  - L'Utente ha ricevuto un link temporaneo di impostazione o reimpostazione password il cui periodo di validità è trascorso.
- *Post-condizioni*:
  - Il sistema impedisce la procedura di impostazione/reimpostazione e mostra un messaggio di errore.
- *Scenario principale*:
  1. L'Utente accede tramite il link scaduto.
  2. Il sistema verifica la scadenza del token e notifica l'impossibilità di proseguire.

== EC10 — Vecchia password non corretta <ec10>

- *Caso d'uso base*: UC5 — Recupero password — @uc5
- *Attore principale*: Utente autenticato
- *Pre-condizioni*:
  - L'Utente è autenticato nel sistema e ha inserito una vecchia password errata durante la procedura di modifica (@uc7).
- *Post-condizioni*:
  - Il sistema annulla la modifica della password e mostra un messaggio di errore.
- *Scenario principale*:
  1. L'Utente invia una password attuale non corrispondente a quella registrata.
  2. Il sistema rileva l'errore e notifica l'Utente senza modificare la password.

== EC11 — Intervallo temporale non valido <ec11>

- *Caso d'uso base*: UC29 — Filtro trasversale per intervallo o granularità temporale — @uc29
- *Attore principale*: Visualizzatore
- *Pre-condizioni*:
  - L'Utente sta impostando un filtro temporale (@uc29 o @uc34).
  - La selezione temporale risulta incoerente (es. inizio successivo alla fine o non valido rispetto alla granularità temporale disponibile nei dati).
- *Post-condizioni*:
  - Il sistema impedisce l'applicazione del filtro non valido.
  - I widget della dashboard mantengono i dati visualizzati in precedenza.
- *Scenario principale*:
  1. L'Utente specifica un intervallo o un criterio temporale con inizio successivo alla fine o incoerente con la granularità del dataset.
  2. Il sistema rileva l'incoerenza della selezione temporale e blocca l'aggiornamento.
  3. Il sistema mostra un messaggio di errore che segnala l'intervallo o la selezione non valida.

  == EC12 — Errore durante l'esportazione <ec12>

- *Casi d'uso base*: 
  - UC39 — Esportazione dashboard in PDF — @uc39, 
  - UC40 — Esportazione dashboard in Excel — @uc40, 
  - UC41 — Esportazione dati singolo widget — @uc41
- *Attore principale*: Visualizzatore
- *Pre-condizioni*:
  - L'Utente ha avviato un'esportazione (@uc39, @uc40 o @uc41).
  - Si è verificato un errore durante la generazione o il download del file.
- *Post-condizioni*:
  - L'esportazione viene interrotta in modo sicuro senza alterare lo stato della dashboard in consultazione.
  - Il sistema mostra una notifica di errore all'Utente.
- *Scenario principale*:
  1. Il sistema rileva l'impossibilità di generare o trasferire correttamente il file di esportazione.
  2. Il sistema interrompe la procedura e mostra una notifica di errore all'Utente.

== EC13 — Parametri di pianificazione report non validi <ec13>

- *Caso d'uso base*: UC48 — Pianificazione invio automatico reportistica — @uc48
- *Attore principale*: Visualizzatore
- *Pre-condizioni*:
  - L'Utente ha confermato una pianificazione di invio automatico (@uc48) con destinatari mancanti, indirizzi email malformati oppure parametri di frequenza incompleti.
- *Post-condizioni*:
  - La pianificazione non viene salvata e il sistema evidenzia i campi non validi nella finestra di configurazione.
- *Scenario principale*:
  1. Il sistema rileva che almeno un parametro obbligatorio è mancante o non rispetta il formato atteso.
  2. Il sistema mostra un messaggio di errore esplicativo mantenendo aperta la maschera di configurazione per consentire la correzione.

== EC14 — Titolo della dashboard mancante, non valido o già in uso per lo stesso utente <ec14>

- *Caso d'uso base*: UC49 — Creazione di una nuova dashboard self-service — @uc49
- *Attore principale*: Creatore
- *Pre-condizioni*:
  - L'utente è autenticato, ha lasciato il campo titolo vuoto e ha confermato la creazione della nuova dashboard.
- *Post-condizioni*:
  - La nuova dashboard non viene inizializzata, il sistema evidenzia l'errore nella maschera d'inserimento mantenendo i dati precedentemente digitati.
- *Scenario principale*:
  1. Il sistema rileva che il campo del titolo è vuoto, errato o viola il vincolo di unicità tra le dashboard dell'utente.
  2. Il sistema mostra un messaggio di errore esplicativo nella maschera d'inserimento.
  3. Il sistema mantiene aperta la maschera permettendo all'utente di inserire un titolo valido senza perdere i dati già digitati.

== EC15 — Errore di inizializzazione o di comunicazione con le API di backend <ec15>

- *Caso d'uso base*: UC49 — Creazione di una nuova dashboard self-service — @uc49
- *Attore principale*: Creatore
- *Pre-condizioni*:
  - L'utente è autenticato presso il sistema e ha confermato la creazione di una nuova dashboard nella maschera d'inserimento.
- *Post-condizioni*:
  - La nuova dashboard non viene inizializzata, il sistema notifica l'errore all'utente e mantiene la vista dell'elenco delle dashboard.
- *Scenario principale*:
  1. Il sistema rileva un errore di rete o un fallimento nella creazione della risorsa lato server.
  2. Il sistema notifica l'errore all'utente tramite un messaggio d'avviso.
  3. Il sistema annulla l'operazione e mantiene l'utente nella vista dell'elenco delle dashboard.

== EC16 — L'utente non dispone dei permessi di modifica sulla dashboard selezionata <ec16>

- *Caso d'uso base*: UC50 — Passaggio alla modalità costruzione/modifica (Edit) — @uc50
- *Attore principale*: Creatore
- *Pre-condizioni*:
  - L'utente è autenticato presso il sistema e seleziona il comando di modifica per una dashboard per la quale non possiede i permessi di scrittura.
- *Post-condizioni*:
  - L'interfaccia non commuta in modalità di modifica e la dashboard rimane fruibile esclusivamente in sola lettura.
- *Scenario principale*:
  1. Il sistema rileva che l'utente non possiede i permessi di scrittura sulla dashboard selezionata.
  2. Il sistema mantiene disabilitato o non mostra il pulsante di modifica nella barra degli strumenti.
  3. Il sistema notifica all'utente che la dashboard è fruibile esclusivamente in modalità di consultazione.

== EC17 — Errore nell'inizializzazione dell'ambiente di modifica <ec17>

- *Caso d'uso base*: UC50 — Passaggio alla modalità costruzione/modifica (Edit) — @uc50
- *Attore primario*: Utente autenticato.
- *Pre-condizioni*:
  - L'utente è autenticato presso il sistema e ha richiesto l'attivazione della modalità di modifica su una dashboard.
- *Post-condizioni*:
  - L'ambiente di composizione non viene inizializzato; il sistema notifica l'errore e mantiene la dashboard nella vista di consultazione.
- *Scenario principale*:
  1. Il sistema rileva un errore nel caricamento dei componenti grafici o nell'inizializzazione della griglia reattiva e della libreria dei widget.
  2. Il sistema notifica l'errore all'utente tramite un messaggio d'avviso.
  3. Il sistema annulla l'operazione mantenendo la dashboard nello stato di consultazione (sola lettura).

== EC18 — Titolo della dashboard mancante, non valido o già in uso <ec18>

- *Caso d'uso base*: UC51 — Rinomina dashboard — @uc51
- *Attore principale*: Creatore
- *Pre-condizioni*:
  - L'utente è autenticato presso il sistema e sta effettuando la modifica del titolo di una dashboard (@uc51).
- *Post-condizioni*:
  - Il titolo della dashboard non viene aggiornato; il sistema evidenzia l'errore nell'interfaccia mantenendo il titolo precedente.
- *Scenario principale*:
  1. Il sistema rileva che il nuovo titolo inserito è vuoto o viola il vincolo di unicità tra le dashboard dell'utente.
  2. Il sistema mostra un messaggio di errore esplicativo in corrispondenza del campo di testo.
  3. Il sistema mantiene aperto il campo di inserimento, consentendo all'utente di inserire un nuovo titolo valido o di annullare l'operazione.

== EC19 — Errore di comunicazione con le API di backend durante la rinomina <ec19>

- *Caso d'uso base*: UC51 — Rinomina dashboard — @uc51
- *Attore principale*: Creatore
- *Pre-condizioni*:
  - L'utente è autenticato e ha confermato l'inserimento di un nuovo titolo per la dashboard (@uc51).
- *Post-condizioni*:
  - Il titolo della dashboard non viene aggiornato lato server; il sistema notifica l'errore all'utente e ripristina il titolo precedente nell'interfaccia.
- *Scenario principale*:
  1. Il sistema rileva un errore di rete o un fallimento nel salvataggio della risorsa lato server.
  2. Il sistema notifica l'errore all'utente tramite un messaggio d'avviso.
  3. Il sistema annulla l'operazione di rinomina e ripristina il titolo originario della dashboard.

== EC20 — Rilascio del widget fuori dalla griglia <ec20>

- *Caso d'uso base*: UC57 — Aggiunta widget tramite drag & drop sul canvas — @uc57
- *Attore principale*: Creatore
- *Pre-condizioni*:
  - L'utente sta trascinando un widget dalla libreria verso la griglia durante l'aggiunta di un widget (@uc57).
- *Post-condizioni*:
  - Nessun widget viene aggiunto e la dashboard resta invariata.
- *Scenario principale*:
  1. Il sistema rileva che il widget è stato rilasciato fuori dall'area della griglia.
  2. Il sistema annulla l'operazione di inserimento.
  3. Il sistema restituisce il controllo al caso d'uso principale (@uc57), lasciando la dashboard invariata.

== EC21 — Rilascio del widget in una posizione non valida <ec21>

- *Caso d'uso base*: UC58 — Riposizionamento widget sulla griglia — @uc58
- *Attore principale*: Creatore
- *Pre-condizioni*:
  - L'utente sta trascinando un widget già presente sulla griglia durante il riposizionamento (@uc58).
- *Post-condizioni*:
  - Il widget torna nella posizione originale e la dashboard resta invariata.
- *Scenario principale*:
  1. Il sistema rileva che il widget è stato rilasciato in una posizione non valida.
  2. Il sistema annulla il riposizionamento e riporta il widget nella posizione originale.
  3. Il sistema restituisce il controllo al caso d'uso principale (@uc58).

== EC22 — Dimensioni del widget fuori dai limiti consentiti <ec22>

- *Caso d'uso base*: UC59 — Ridimensionamento widget sulla griglia — @uc59
- *Attore principale*: Creatore
- *Pre-condizioni*:
  - L'utente sta ridimensionando un widget presente sulla griglia (@uc59) e le dimensioni richieste superano il limite minimo o massimo consentito.
- *Post-condizioni*:
  - Il widget assume la dimensione del limite consentito più vicino a quella richiesta.
- *Scenario principale*:
  1. Il sistema rileva che le dimensioni richieste superano il limite minimo o massimo consentito.
  2. Il sistema applica al widget il limite più vicino alle dimensioni richieste.
  3. Il sistema restituisce il controllo al caso d'uso principale (@uc59), che prosegue dal passo 4 con le dimensioni risolte.

== EC23 — Valore del filtro non valido per il campo scelto <ec23>

- *Caso d'uso base*: UC64 — Configurazione filtri locali del widget — @uc64
- *Attore principale*: Creatore
- *Pre-condizioni*:
  - L'utente sta configurando un filtro locale del widget (@uc64) e ha confermato un valore non valido per il campo scelto.
- *Post-condizioni*:
  - Il filtro non viene applicato; il widget resta invariato.
- *Scenario principale*:
  1. Il sistema rileva che il valore inserito non è valido per il campo scelto.
  2. Il sistema segnala l'errore con un messaggio esplicativo in corrispondenza del valore inserito.
  3. Il sistema mantiene aperta la sezione dei filtri, permettendo all'utente di correggere il valore o di annullare l'operazione.

== EC24 — Sorgente dati priva di dimensione temporale <ec24>

- *Caso d'uso base*: UC67 — Configurazione confronto temporale su scheda KPI — @uc67
- *Attore principale*: Creatore
- *Pre-condizioni*:
  - L'utente sta configurando il confronto temporale di una scheda KPI (@uc67) e la sorgente dati associata al widget non dispone di una dimensione temporale.
- *Post-condizioni*:
  - Il confronto temporale non viene abilitato e la scheda KPI resta invariata.
- *Scenario principale*:
  1. Il sistema rileva che la sorgente dati del widget non dispone di una dimensione temporale.
  2. Il sistema segnala all'utente che il confronto temporale non è disponibile per la sorgente selezionata.
  3. Il sistema interrompe il caso d'uso di configurazione (@uc67) lasciando la scheda KPI invariata.

== EC25 — Configurazione tabella pivot incompleta <ec25>

- *Caso d'uso base*: UC68 — Configurazione righe, colonne e valori per tabella pivot — @uc68
- *Attore principale*: Creatore
- *Pre-condizioni*:
  - L'Utente sta configurando una *Tabella pivot* (@uc68) senza aver specificato almeno una metrica o una dimensione di raggruppamento.
- *Post-condizioni*:
  - Il sistema non esegue l'interrogazione analitica e segnala i campi obbligatori mancanti.
- *Scenario principale*:
  1. Il sistema rileva che mancano le metriche o le dimensioni necessarie per costruire la matrice pivot.
  2. Il sistema mostra un messaggio indicativo nell'anteprima del widget invitando a completare la configurazione.

== EC26 — Sorgente dati priva di attributi geografici compatibili <ec26>

- *Caso d'uso base*: UC69 — Configurazione livello geografico per mappa — @uc69
- *Attore principale*: Creatore
- *Pre-condizioni*:
  - L'Utente sta configurando un widget *Mappa geografica* (@uc69) su una sorgente dati priva di dimensioni territoriali riconosciute.
- *Post-condizioni*:
  - La mappa non viene popolata e il sistema notifica l'incompatibilità della sorgente dati.
- *Scenario principale*:
  1. Il sistema rileva che la sorgente dati non dispone di campi geografici mappabili.
  2. Il sistema mostra un messaggio di avviso all'interno del pannello di configurazione del widget.

== EC27 — Errore durante il salvataggio della dashboard <ec27>

- *Caso d'uso base*: UC73 — Salvataggio configurazione dashboard lato server — @uc73
- *Attore principale*: Creatore
- *Pre-condizioni*:
  - L'Utente ha avviato il salvataggio della dashboard (@uc73), ma si verifica un errore di comunicazione o di validazione lato server.
- *Post-condizioni*:
  - Le modifiche non vengono perse sul client e l'indicatore di modifiche non salvate rimane attivo.
- *Scenario principale*:
  1. Il sistema rileva il fallimento della richiesta di salvataggio verso le API backend.
  2. Il sistema mostra una notifica di errore all'Utente mantenendo intatto lo stato corrente nell'editor.

#pagebreak()

== EC28 — Errore di elaborazione o timeout dell'Assistente AI <ec28>

- *Caso d'uso base*: UC85 — Invio prompt in linguaggio naturale — @uc85
- *Attore principale*: Utente autenticato
- *Pre-condizioni*:
  - L'Utente ha inviato un prompt in linguaggio naturale (@uc85), ma il servizio AI restituisce un errore o non risponde entro il tempo limite previsto.
- *Post-condizioni*:
  - Il sistema segnala il mancato completamento dell'elaborazione senza alterare lo stato della dashboard e consente di riprovare.
- *Scenario principale*:
  1. Il backend rileva un errore tecnico del provider LLM o un timeout durante l'elaborazione della richiesta.
  2. Il sistema mostra un messaggio di errore informativo nella chat e riabilita il campo di input per permettere un nuovo invio.

== EC29 — Richiesta AI su dati non disponibili nel modello <ec29>

- *Caso d'uso base*: UC80 — Generazione widget tramite AI — @uc80
- *Attore principale*: Creatore
- *Pre-condizioni*:
  - Il Creatore ha avviato la generazione di un widget tramite AI (@uc80) richiedendo metriche, attributi o dimensioni non esposti nel modello dimensionale (Star Schema) corrente.
- *Post-condizioni*:
  - L'Assistente AI interrompe la creazione del widget e notifica l'Utente circa l'assenza delle metriche o dimensioni richieste nel modello dati, suggerendo le entità compatibili disponibili.
- *Scenario principale*:
  1. Durante la mappatura semantica della richiesta sul modello dimensionale (@uc80), il layer AI rileva che una o più metriche o dimensioni indicate non sono definite nello schema analitico.
  2. Il sistema annulla la generazione dell'anteprima ed espone in chat un messaggio informativo che chiarisce quali elementi non sono modellati e quali dimensioni/misure alternative sono interrogabili.

== EC30 — Gestione errore o timeout del servizio LLM <ec30>

- *Caso d'uso base*: UC93 — Proposta proattiva di widget pertinenti (Designer) — @uc93
- *Attore principale*: Creatore
- *Pre-condizioni*:
  - È in corso un'elaborazione del layer AI legata all'Assistente Designer (@uc92 o @uc93).
  - Il servizio LLM non è raggiungibile, va in timeout oppure la risposta generata non supera i controlli di coerenza sintattica o semantica.
- *Post-condizioni*:
  - Il sistema gestisce l'anomalia in modo non bloccante, preservando lo stato della dashboard e della sessione utente.
  - Il *Creatore* riceve una segnalazione chiara dell'errore e può riprovare o procedere manualmente.
- *Scenario principale*:
  1. Il sistema rileva l'indisponibilità del servizio LLM, il superamento del timeout configurato o l'esito negativo dei controlli di coerenza sulla risposta.
  2. Il sistema interrompe in sicurezza l'elaborazione AI e impedisce l'applicazione di configurazioni non valide o incoerenti.
  3. Il sistema mostra nel pannello dell'Assistente AI un messaggio di errore comprensibile e non bloccante, consentendo al *Creatore* di riprovare o operare tramite l'editor *drag & drop* (@uc54).

== EC31 — Email già utilizzata in creazione utente <ec31>

- *Caso d'uso base*: UC100 — Creazione nuovo account utente — @uc100
- *Attore principale*: Amministratore di Sistema
- *Pre-condizioni*:
  - L'*Amministratore di Sistema* sta creando un nuovo account utente (@uc100) e ha inserito un indirizzo email (@uc100_1).
  - L'indirizzo email inserito è già associato a un altro account registrato sulla piattaforma.
- *Post-condizioni*:
  - La registrazione del nuovo account viene bloccata e l'account esistente resta invariato.
  - L'*Amministratore di Sistema* riceve una segnalazione chiara del conflitto sull'indirizzo email.
- *Scenario principale*:
  1. Il sistema rileva che l'indirizzo email inserito corrisponde già a un account presente nel database relazionale di servizio.
  2. Il sistema blocca la creazione del nuovo utente.
  3. Il sistema mostra un messaggio di errore che informa che l'indirizzo email è già in uso, consentendo di indicarne uno differente.

== EC32 — Errore o chiave API AI non valida <ec32>

- *Casi d'uso base*:
  - UC106 — Configurazione chiavi API per l'Intelligenza Artificiale — @uc106
  - UC107 — Test connettività API Layer AI — @uc107
- *Attore principale*: Amministratore di Sistema
- *Pre-condizioni*:
  - L'*Amministratore di Sistema* sta salvando una chiave API (@uc106) oppure eseguendo un test di connettività API del Layer AI (@uc107).
  - La chiave API inserita o configurata è scaduta, errata o priva di quota (oppure la verifica del servizio LLM non va a buon fine).
- *Post-condizioni*:
  - Il sistema impedisce l'attivazione di una configurazione non valida o segnala l'anomalia senza esporre la chiave in chiaro o bloccare la piattaforma.
- *Scenario principale*:
  1. Il sistema rileva che la chiave API è scaduta, errata, priva di quota o non supera la verifica con il provider LLM.
  2. Il sistema blocca l'operazione o registra l'esito negativo del test.
  3. Il sistema notifica all'*Amministratore di Sistema* l'errore riscontrato.

== EC33 — Errore di connessione al Gestionale ERP <ec33>

- *Caso d'uso base*: UC110 — Test connessione al Gestionale ERP — @uc110
- *Attore principale*: Amministratore di Sistema
- *Pre-condizioni*:
  - L'Amministratore ha avviato un test di connessione verso il gestionale ERP (@uc110).
  - La connessione non è riuscita per irraggiungibilità dell'host, timeout o credenziali non valide.
- *Post-condizioni*:
  - Il sistema segnala il fallimento del test mostrando i dettagli diagnostici dell'errore.
- *Scenario principale*:
  1. Il sistema rileva il fallimento del tentativo di connessione verso l'ERP.
  2. L'Amministratore visualizza il messaggio di errore con la causa diagnostica rilevata.

== EC34 — Visualizzazione log errori ETL <ec34>

- *Caso d'uso base*: UC119 — Visualizzazione dettagli singola esecuzione ETL — @uc119
- *Attore principale*: Amministratore di Sistema
- *Pre-condizioni*:
  - L'Amministratore sta visualizzando un'esecuzione ETL fallita (@uc119).
- *Post-condizioni*:
  - Il sistema mostra il registro dettagliato degli errori e degli eventuali record anomali rilevati durante l'esecuzione.
- *Scenario principale*:
  1. L'Amministratore seleziona la visualizzazione dei log di errore del job fallito.
  2. Il sistema mostra le segnalazioni tecniche e i riferimenti ai record che hanno causato l'anomalia.
