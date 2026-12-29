#import "../../Templates/templateVerbali.typ": *

#show: report.with(
  titolo: "Verbale interno 22/12/2026",
  stato: "Approvato",
  versione: "1.0.0",
  ora-inizio: "18:00",
  ora-fine: "19:00",
  registro-modifiche: (
    ("1.0.0", "28/12/2026", "Daxin Chen", "- ", "Firma referente e rilascio ufficiale"),
    ("0.2.0", "27/12/2026", "Roberto Piovesan", "Davide Loparco ", "Aggiornamento e correzioni ortografiche"),
    ("0.1.0", "26/12/2026", "Roberto Piovesan", "Davide Loparco", "Prima stesura del verbale interno del 22/12/2026"),
  ),
  odg: (
    "Esposizione dello stato di avanzamento settimanale",
    "Flusso di lavoro per Pull Request e ruolo del Verificatore",
    "Collegamento degli Use Case d'errore nei diagrammi",
    "Assegnazione dei documenti Piano di Qualifica e Norme di Progetto",
  ),
  partecipanti: (
    "Pietro Giulio Bassi",
    "Mattia Cadamuro",
    "DaXin Chen",
    "Marco Giacon",
    "Davide Loparco",
    "Roberto Piovesan",
  ),
  distribuzione: (
    "Akme Group",
    "Prof. Cardin Riccardo",
    "Prof. Vardanega Tullio",
  ),
  verificatore-interno: "DaXin Chen",
  left-signature: "firma-Chen.png",
  tipo-verbale: "Interno",
)

= Informazioni generali
Con il presente verbale si certifica che Akme Group si è riunito al completo in data 22/12/2026 per fare il punto sull'avanzamento settimanale, chiarire alcuni aspetti operativi relativi al flusso di lavoro su GitHub#super[G] e alla modellazione dei casi d'uso, definire la responsabilità sulla redazione di Piano di Qualifica e Norme di Progetto e ripartire le attività in corso in vista della chiusura dello Sprint#super[G] 3.

= Resoconto

== Esposizione del lavoro svolto nella settimana
Ciascun membro ha esposto brevemente le attività portate avanti nel corso dell'ultima settimana, permettendo al gruppo di allinearsi sullo stato di avanzamento complessivo dei documenti e dello studio individuale per il Proof of Concept (PoC#super[G]).

== Flusso di lavoro per Pull Request e ruolo del Verificatore#super[G]
Durante l'incontro è stato chiarito il comportamento atteso sul repository GitHub per quanto riguarda l'apertura e la gestione delle Pull Request (PR): il *Verificatore* non apre Pull Request, ma si occupa di accettare o rifiutare le PR aperte ed eventualmente apportare piccole modifiche direttamente sul branch interessato; qualora invece siano necessari interventi più consistenti, sarà l'*Analista#super[G]* a doverli effettuare seguendo le indicazioni del Verificatore. L'apertura delle Pull Request rimane di competenza esclusiva degli Analisti.

== Collegamento degli Use Case d'errore nei diagrammi
Il gruppo ha recepito un'indicazione fornita dal Prof. Riccardo Cardin in merito alla modellazione dei casi d'uso: nei diagrammi, lo Use Case (UC) d'errore deve essere collegato direttamente all'attore. Alla luce di tale chiarimento, il team provvederà a revisionare i diagrammi attualmente presenti nell'Analisi dei Requisiti e ad apportare tutte le modifiche conseguenti, così da garantire piena coerenza strutturale e formale nella rappresentazione dei flussi alternativi e di errore. Contestualmente, durante l'attività di revisione e aggiornamento della documentazione, il gruppo si impegnerà a raccogliere e annotare eventuali ulteriori dubbi, casi limite o domande di carattere modellistico e progettuale, in modo da sottoporli in maniera formale in vista dell'incontro con il Prof. Cardin previsto per il *5 gennaio*.

== Responsabilità su Piano di Qualifica e Norme di Progetto
È stata ribadita la suddivisione delle competenze per la stesura e il mantenimento della documentazione di qualità e di processo, a seguito di alcuni dubbi sorti tra i membri del gruppo:
- Il *Piano di Qualifica* deve essere redatto dai *Verificatori*;
- Le *Norme di Progetto* devono essere redatte e gestite dal *Responsabile#super[G]*.

= Decisioni e attività
A seguire viene riportata la suddivisione aggiornata delle attività assegnate e delle relative issue su GitHub. Sono state rimosse le issue chiuse o non più presenti rispetto al precedente verbale (\#88 e \#99), mantenute quelle ancora aperte e aggiunte le nuove attività emerse dalla riunione, inclusa la redazione del presente verbale interno.

#figure(
  table(
    columns: (auto, 3fr, 2fr, auto, auto),
    align: (left + horizon, left + horizon, left + horizon, center + horizon, center + horizon),
    stroke: (x, y) => if y == 0 { (bottom: 1.2pt + black) } else { (bottom: 0.6pt + black) },
    fill: none,
    inset: (y: 7pt, x: 6pt),

    [*ID*], [*Azione*], [*Incaricato*], [*Scadenza*], [*Issue#super[G]*],
    [A1], [Stesura verbale interno odierno (22/12/2026)], [Roberto Piovesan], [29/12/2026], [#link("https://github.com/Gruppo-Akme/Documentazione/issues/102")[\#102]],
    [A2], [Correzione e integrazione dell'Analisi dei Requisiti post-15/12], [Pietro Giulio Bassi, Roberto Piovesan], [28/12/2026], [#link("https://github.com/Gruppo-Akme/Documentazione/issues/89")[\#89]],
    [A3], [Studio individuale delle tecnologie per la fase di PoC], [Tutti], [28/12/2026], [#link("https://github.com/Gruppo-Akme/Documentazione/issues/90")[\#90]],
    [A4], [Avanzamento e verifica documento Norme di Progetto (inclusa sezione agenti)], [DaXin Chen], [28/12/2026], [#link("https://github.com/Gruppo-Akme/Documentazione/issues/91")[\#91]],
    [A5], [Avanzamento documento Piano di Qualifica], [Davide Loparco], [28/12/2026], [#link("https://github.com/Gruppo-Akme/Documentazione/issues/92")[\#92]],
    [A6], [Chiusura Sprint 3 nel Piano di Progetto], [DaXin Chen], [29/12/2026], [#link("https://github.com/Gruppo-Akme/Documentazione/issues/86")[\#86]],
    [A7], [Verifica documenti e chiusura Sprint 3], [Davide Loparco], [28/12/2026], [#link("https://github.com/Gruppo-Akme/Documentazione/issues/96")[\#96]],
    [A8], [Inizio stesura dei requisiti funzionali nell'Analisi dei Requisiti], [Davide Loparco, Roberto Piovesan, Pietro Giulio Bassi], [29/12/2026], [#link("https://github.com/Gruppo-Akme/Documentazione/issues/103")[\#103]],
    [A9], [Studio ed esposizione tecnologie PoC], [Mattia Cadamuro, Marco Giacon], [29/12/2026], [#link("https://github.com/Gruppo-Akme/Documentazione/issues/104")[\#104]],
  ), 
  caption: [Decisioni intraprese e attività conseguenti],
) <tab-decisioni>