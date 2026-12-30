#import "../../Templates/templateVerbali.typ": *

#show: report.with(
  titolo: "Verbale interno 29/12/2026",
  stato: "Bozza",
  versione: "0.1.0",
  ora-inizio: "18:00",
  ora-fine: "19:00",
  registro-modifiche: (
    ("0.1.0", "29/12/2026", "Davide Loparco", "-", "Prima stesura del verbale interno del 29/12/2026"),
  ),
  odg: (
    "Chiusura Sprint 3",
    "Apertura Sprint 4 e assegnazione ruoli",
    "Commento e revisione UC corretti",
    "Commento sul PoC",
    "Confronto sui Requisiti Funzionali",
    "Raccolta domande per colloquio del 05/01/27"
  ),
  partecipanti: (
    "Pietro Giulio Bassi",
    "Mattia Cadamuro",
    "DaXin Chen",
    "Davide Loparco",
    "Roberto Piovesan",
  ),
  distribuzione: (
    "Akme Group",
    "Prof. Cardin Riccardo",
    "Prof. Vardanega Tullio",
  ),
  verificatore-interno: "Roberto Piovesan",
  left-signature: "blank.png",
  tipo-verbale: "Interno",
)

= Informazioni generali
Con il presente verbale si certifica che Akme Group si è riunito in data 29/12/2026 per concludere ufficialmente lo sprint 3 e aprire lo sprint 4 con l'assegnazione dei nuovi ruoli. Sono inoltre stati discussi la correzione degli use case, i requisiti funzionali e sono state raccolte le domande da proporre al prof. Cardin in data 05/01/2027.

= Resoconto

== Chiusura Sprint 3 e avvio dello Sprint 4
Lo Sprint 3 si è conluso mettendo in evidenza la necessità di aggiungere nuovi ruoli a partire dallo Sprint 4: dal 30 dicembre entrano quindi in vigore anche i ruoli del programmatore (per iniziare a sviluppare concretamente il PoC) e dell'amministratore IT (Per gestire le nuove repository). È stato inoltre deciso di raddoppiare le ore lavorative in previsione della sessione di esami invernale, così da poter rallentare un po' il ritmo lavorativo durante lo sprint 5.

== Commento e revisione UC corretti
Durante l'incontro è stato chiarito il comportamento atteso sul repository GitHub per quanto riguarda l'apertura e la gestione delle Pull Request (PR): il *Verificatore* non apre Pull Request, ma si occupa di accettare o rifiutare le PR aperte ed eventualmente apportare piccole modifiche direttamente sul branch interessato; qualora invece siano necessari interventi più consistenti, sarà l'*Analista* a doverli effettuare seguendo le indicazioni del Verificatore. L'apertura delle Pull Request rimane di competenza esclusiva degli Analisti.

== Collegamento degli Use Case d'errore nei diagrammi
Il gruppo ha recepito un'indicazione fornita dal Prof. Riccardo Cardin in merito alla modellazione dei casi d'uso: nei diagrammi, lo Use Case (UC) d'errore deve essere collegato direttamente all'attore. Alla luce di tale chiarimento, il team provvederà a revisionare i diagrammi attualmente presenti nell'Analisi dei Requisiti e ad apportare tutte le modifiche conseguenti, così da garantire piena coerenza strutturale e formale nella rappresentazione dei flussi alternativi e di errore. Contestualmente, durante l'attività di revisione e aggiornamento della documentazione, il gruppo si impegnerà a raccogliere e annotare eventuali ulteriori dubbi, casi limite o domande di carattere modellistico e progettuale, in modo da sottoporli in maniera formale in vista dell'incontro con il Prof. Cardin previsto per il *5 gennaio*.

== Responsabilità su Piano di Qualifica e Norme di Progetto
È stata ribadita la suddivisione delle competenze per la stesura e il mantenimento della documentazione di qualità e di processo, a seguito di alcuni dubbi sorti tra i membri del gruppo:
- Il *Piano di Qualifica* deve essere redatto dai *Verificatori*;
- Le *Norme di Progetto* devono essere redatte e gestite dal *Responsabile*.

= Decisioni e attività
A seguire viene riportata la suddivisione aggiornata delle attività assegnate e delle relative issue su GitHub. Sono state rimosse le issue chiuse o non più presenti rispetto al precedente verbale (\#88 e \#99), mantenute quelle ancora aperte e aggiunte le nuove attività emerse dalla riunione, inclusa la redazione del presente verbale interno.

#figure(
  table(
    columns: (auto, 3fr, 2fr, auto, auto),
    align: (left + horizon, left + horizon, left + horizon, center + horizon, center + horizon),
    stroke: (x, y) => if y == 0 { (bottom: 1.2pt + black) } else { (bottom: 0.6pt + black) },
    fill: none,
    inset: (y: 7pt, x: 6pt),

    [*ID*], [*Azione*], [*Incaricato*], [*Scadenza*], [*Issue*],
    [A1], [Stesura verbale interno odierno (22/12/2026)], [Roberto Piovesan], [29/12/2026], [#link("https://github.com/Gruppo-Akme/Documentazione/issues/102")[\#102]],
    [A2], [Correzione e integrazione dell'Analisi dei Requisiti post-15/12], [Pietro Giulio Bassi, Roberto Piovesan], [28/12/2026], [#link("https://github.com/Gruppo-Akme/Documentazione/issues/89")[\#89]],
    [A3], [Studio individuale delle tecnologie per la fase di PoC], [Tutti], [28/12/2026], [#link("https://github.com/Gruppo-Akme/Documentazione/issues/90")[\#90]],
    [A4], [Avanzamento e verifica documento Norme di Progetto (inclusa sezione agenti) e check esiti RTB anni scorsi], [DaXin Chen], [28/12/2026], [#link("https://github.com/Gruppo-Akme/Documentazione/issues/91")[\#91]],
    [A5], [Avanzamento documento Piano di Qualifica], [Davide Loparco], [28/12/2026], [#link("https://github.com/Gruppo-Akme/Documentazione/issues/92")[\#92]],
    [A6], [Chiusura Sprint 3 nel Piano di Progetto], [DaXin Chen], [29/12/2026], [#link("https://github.com/Gruppo-Akme/Documentazione/issues/86")[\#86]],
    [A7], [Verifica documenti e chiusura Sprint 3], [Davide Loparco], [28/12/2026], [#link("https://github.com/Gruppo-Akme/Documentazione/issues/96")[\#96]],
    [A8], [Inizio stesura dei requisiti funzionali nell'Analisi dei Requisiti], [Davide Loparco, Roberto Piovesan, Pietro Giulio Bassi], [29/12/2026], [#link("https://github.com/Gruppo-Akme/Documentazione/issues/103")[\#103]],
    [A9], [Studio ed esposizione tecnologie PoC], [Mattia Cadamuro, Marco Giacon], [29/12/2026], [#link("https://github.com/Gruppo-Akme/Documentazione/issues/104")[\#104]],
  ), 
)
  caption: [Decisioni intraprese e attività conseguenti],
) <tab-decisioni>