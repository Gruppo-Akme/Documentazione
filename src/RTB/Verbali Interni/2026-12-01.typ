#import "../../Templates/templateVerbali.typ": *

#show: report.with(
  titolo: "Verbale interno 01/12/2026",
  stato: "Approvato",
  versione: "1.0.0",
  ora-inizio: "18:00",
  ora-fine: "19:00",
  registro-modifiche: (
    ("1.0.0", "4/12/2026", "Pietro Giulio Bassi", "-", "Rilascio ufficiale"),
    ("0.2.0", "3/12/2026", "Roberto Piovesan", "Mattia Cadamuro", "Correzioni ortografiche"),
    ("0.1.0", "2/12/2026", "Roberto Piovesan", "Mattia Cadamuro", "Prima stesura del documento"),
  ),
  odg: (
    "Conclusioni della riunione esterna con Ergon",
    "Adozione di Google Calendar per la gestione interna",
    "Discussione sugli ultimi use case da integrare",
  ),
  partecipanti: (
    "Pietro Giulio Bassi",
    "Chen Daxin",
    "Davide Loparco",
    "Roberto Piovesan",
    "Marco Giacon",
    "Mattia Cadamuro",
  ),
  distribuzione: (
    "Akme Group",
    "Prof. Cardin Riccardo",
    "Prof. Vardanega Tullio",
  ),
  verificatore-interno: "Pietro Giulio Bassi",
  left-signature: "firma-Bassi.jpeg",
  tipo-verbale: "Interno",
)

= Informazioni generali
Con il presente verbale si certifica che Akme Group si è riunito in data 01/12/2026 dalle 18:00 alle 19:00 con l'intento di discutere l'andamento del secondo sprint, traendo innanzitutto le somme dalla riunione esterna tenutasi poco prima con il referente aziendale, con particolare attenzione alle correzioni da lui suggerite in merito ad alcuni casi d'uso. Nel corso dell'incontro, il gruppo ha inoltre deliberato l'adozione di Google Calendar per migliorare l'organizzazione interna e ha individuato in modo coordinato gli ultimi use case da integrare.

= Resoconto


== Conclusioni della riunione esterna con Ergon
Durante la prima parte dell'incontro, il gruppo ha analizzato gli esiti della riunione esterna tenutasi nella medesima giornata con il referente aziendale di Ergon, Gianluca Carlesso. Nel corso del confronto, il referente ha evidenziato alcune imprecisioni e fornito preziose correzioni in merito alla strutturazione di alcuni casi d'uso già redatti; tutti i dettagli puntuali relativi a tali modifiche sono documentati e consultabili all'interno del verbale esterno del 01/12/2026. Inoltre, l'azienda ha ufficialmente fornito al team il dataset di riferimento: tale risorsa permetterà al gruppo di comprendere più a fondo il dominio applicativo e di avviare i primi test esplorativi in vista delle future fasi di sviluppo e realizzazione del Proof of Concept (PoC#super[G]).

== Adozione di Google Calendar per la gestione interna
Con l'avanzare dello sprint e l'aumento del carico documentale, il gruppo ha riscontrato alcune criticità legate al coordinamento interno, in particolare nella gestione asincrona delle scadenze, nella sovrapposizione degli impegni universitari dei singoli membri e nella difficoltà di fissare rapidamente gli incontri tramite i soli canali di messaggistica. Per ovviare a queste problematiche e rendere più trasparente la pianificazione, si è deliberata l'adozione di un calendario condiviso su Google Calendar, sul quale verranno tempestivamente segnate tutte le riunioni interne ed esterne, le disponibilità dei componenti e le principali milestone di consegna.

== Discussione sugli ultimi use case da integrare
Nella fase finale della riunione, il team ha lavorato in modo collegiale per completare l'analisi dei requisiti, individuando le macro-aree funzionali necessarie a coprire gli ultimi use case mancanti per il documento di Analisi dei Requisiti. Nello specifico, la discussione si è concentrata sui seguenti ambiti tematici:
- *Costruzione Self-Service delle Dashboard#super[G]:* definizione delle interazioni utente per la creazione, personalizzazione e disposizione autonoma dei componenti grafici.
- *Assistente AI:* modellazione delle funzionalità intelligenti, includendo la generazione automatica dei widget, la gestione della disambiguazione delle richieste in linguaggio naturale, l'estrazione di insight e il supporto al designer.
- *Gestione Utenze, Ruoli e Sicurezza:* definizione dei permessi di accesso, autenticazione e profilazione degli utenti all'interno della piattaforma.
- *Configurazione Chiavi API AI, Sorgenti Dati, ETL#super[G] e Audit#super[G]:* amministrazione delle integrazioni con i modelli esterni, connessione alle basi di dati, processi di estrazione/trasformazione e tracciamento delle operazioni di sistema.
- *Pipeline Dati e Backend:* gestione dei flussi elaborativi lato server e delle logiche di aggiornamento e persistenza delle informazioni.

Al termine dell'analisi congiunta, la stesura dettagliata di questi casi d'uso è stata ripartita equamente tra i membri del gruppo tramite l'apertura delle relative issue su GitHub#super[G], riportate nella tabella sottostante.


= Decisioni e attività
In data 8/12/2026 alle ore 18:00 è prevista una nuova riunione interna per verificare lo stato di avanzamento della documentazione principale e determinare i nuovi ruoli dello sprint.
A seguire, la suddivisione dello svolgimento delle attività di questa settimana. Vengono riportate tutte le attività in corso, anche se già presenti nel precedente verbale.


#figure(
  table(
    columns: (auto, 3fr, 2fr, auto, auto),
    align: (left + horizon, left + horizon, left + horizon, center + horizon, center + horizon),
    stroke: (x, y) => if y == 0 { (bottom: 1.2pt + black) } else { (bottom: 0.6pt + black) },
    fill: none,
    inset: (y: 7pt, x: 6pt),

    [*ID*], [*Azione*], [*Incaricato*], [*Scadenza*], [*Issue#super[G]*],
    [A1], [Stesura verbale odierno], [Roberto Piovesan], [4/12/2026], [#link("https://github.com/Gruppo-Akme/Documentazione/issues/75")[\#75]],
    [A2], [Aggiornamento Norme di Progetto (Ruolo Responsabile#super[G])], [Roberto Piovesan], [8/12/2026], [#link("https://github.com/Gruppo-Akme/Documentazione/issues/61")[\#61]],
    [A3], [Aggiornamento Norme di Progetto (Ruolo Verificatore#super[G])], [Roberto Piovesan], [8/12/2026],[#link("https://github.com/Gruppo-Akme/Documentazione/issues/62")[\#62]],
    [A4], [Individuazione Use Case da 61 a 80], [Marco Giacon], [8/12/2026], [#link("https://github.com/Gruppo-Akme/Documentazione/issues/70")[\#70]],
    [A5], [Individuazione Use Case da 81 a 100], [Davide Loparco], [8/12/2026], [#link("https://github.com/Gruppo-Akme/Documentazione/issues/71")[\#71]],
    [A6], [Individuazione Use Case da 101 a 125], [Roberto Piovesan], [8/12/2026], [#link("https://github.com/Gruppo-Akme/Documentazione/issues/72")[\#72]],
    [A7], [Individuazione Use Case da 126 a 152], [Chen Daxin], [8/12/2026], [#link("https://github.com/Gruppo-Akme/Documentazione/issues/63")[\#63]],
    [A8], [Aggiornamento Piano di Progetto per la chiusura dello  Sprint#super[G] 2], [Pietro Giulio Bassi], [8/12/2026], [#link("https://github.com/Gruppo-Akme/Documentazione/issues/63")[\#73]],
    [A9], [Stesura verbale esterno 01/12/2026], [Davide Loparco], [4/12/2026], [#link("https://github.com/Gruppo-Akme/Documentazione/issues/77")[\#77]],

  ),
  caption: [Decisioni intraprese e attività conseguenti],
) <tab-decisioni>