#import "../../Templates/templateVerbali.typ": *

#show: report.with(
  titolo: "Verbale interno 09/12/2026",
  stato: "Approvato",
  versione: "0.1.0",
  ora-inizio: "18:00",
  ora-fine: "19:00",
  registro-modifiche: (
    ("0.1.0", "11/12/2026", "Mattia Cadamuro", "Davide Loparco", "Prima stesura del documento"),
  ),
  odg: (
    "Retrospettiva e chiusura dello Sprint 2",
    "Assegnazione dei ruoli per lo Sprint 3",
    "Pianificazione delle attività dello Sprint 3",
    "Preparazione al secondo incontro con Ergon e verifica degli use case",
    "Calendario festività, studio tecnologie e avvio del PoC",
    "Avanzamento di Piano di Qualifica e Norme di Progetto",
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
  left-signature: "blank.png",
  tipo-verbale: "Interno",
)

= Informazioni generali
Con il presente verbale si certifica che Akme Group si è riunito in data 09/12/2026 dalle 18:00 alle 19:00 per la retrospettiva e chiusura dello Sprint#super[G] 2, l'assegnazione dei ruoli e la pianificazione dello Sprint 3 (10/12/2026 – 23/12/2026), l'organizzazione del prossimo incontro con Ergon e l'avanzamento di documenti e studio tecnologico.

= Resoconto

== Retrospettiva e chiusura dello Sprint 2
Il gruppo valuta positivamente lo Sprint 2 (25/11/2026 – 09/12/2026): sono stati completati i casi d'uso previsti, il confronto del 01/12/2026 con Ergon Informatica S.r.l. ha chiarito diversi aspetti fornendo il dataset di riferimento e Google Calendar ha migliorato il coordinamento asincrono.

Sono tuttavia emerse due criticità da monitorare nello Sprint 3: il picco di lavoro di verifica gravato su un solo Verificatore#super[G] in chiusura e l'erosione del monte ore residuo del ruolo di Analista#super[G]. Il consuntivo e la retrospettiva dettagliata sono rimandati al Piano di Progetto.

== Assegnazione dei ruoli per lo Sprint 3
Secondo la rotazione bisettimanale dei ruoli e recependo l'indicazione del Responsabile#super[G] uscente Pietro Giulio Bassi di escludere chi aveva già svolto il ruolo di Responsabile (Davide Loparco e Pietro Giulio Bassi), per lo Sprint 3 (10/12/2026 – 23/12/2026) la guida passa a DaXin Chen. Per evitare colli di bottiglia in chiusura vengono inoltre affiancati due Verificatori, mentre Mattia Cadamuro redige il verbale odierno.

#figure(
  block(
    width: auto,
    table(
      columns: (auto, auto),
      align: (left + horizon, left + horizon),
      stroke: (x, y) => if y == 0 { (bottom: 1.2pt + black) } else { (bottom: 0.6pt + black) },
      fill: none,
      inset: (y: 7pt, x: 6pt),

      [*Ruolo*], [*Incaricato*],
      [Responsabile], [DaXin Chen],
      [Analista], [Mattia Cadamuro],
      [Analista], [Marco Giacon],
      [Analista], [Roberto Piovesan],
      [Verificatore], [Pietro Giulio Bassi],
      [Verificatore], [Davide Loparco],
    ),
  ),
  caption: [Ruoli assegnati per lo Sprint 3],
) <tab-ruoli>

== Pianificazione delle attività dello Sprint 3
Definiti i ruoli, il nuovo Responsabile DaXin Chen e il verbalizzante Mattia Cadamuro hanno definito il backlog dello Sprint 3, formalizzato tramite le issue su GitHub#super[G] e riportato nel Piano di Progetto. La chiusura è fissata al 23/12/2026, con verifica dedicata sul documento.

== Preparazione al secondo incontro con Ergon e verifica degli use case
Per validare la seconda parte dei casi d'uso, il gruppo ha fissato il terzo incontro con Ergon Informatica S.r.l. per il *15/12/2026 alle ore 17:00*. Oltre al controllo preventivo degli use case, a valle del colloquio sono previsti il verbale esterno, le integrazioni all'Analisi dei Requisiti e la relativa verifica.

== Calendario festività, studio tecnologie e avvio del PoC#super[G]
In vista della pausa natalizia, il gruppo manterrà aggiornato Google Calendar con disponibilità e scadenze per garantire continuità dopo il 23/12/2026. Parallelamente, ogni componente avvierà lo studio individuale dello stack di *SmartDashboard* (DuckDB#super[G], backend API e AI) anche tramite il dataset aziendale, preparando l'avvio del PoC dal 26/12/2026.

== Avanzamento di Piano di Qualifica e Norme di Progetto
Per consolidare la documentazione in vista della milestone RTB#super[G], lo Sprint 3 prevede lo studio e l'avanzamento del Piano di Qualifica e l'aggiornamento del *way of working* nelle Norme di Progetto, seguiti dalla verifica congiunta di entrambi i documenti.

= Decisioni e attività
Il *15/12/2026* si terranno l'incontro con Ergon alle *17:00* e una riunione interna di allineamento alle *18:00*; la chiusura dello Sprint 3 è prevista per il *23/12/2026*. A seguire il riepilogo delle attività assegnate.

#figure(
  table(
    columns: (auto, 3fr, 2fr, auto, auto),
    align: (left + horizon, left + horizon, left + horizon, center + horizon, center + horizon),
    stroke: (x, y) => if y == 0 { (bottom: 1.2pt + black) } else { (bottom: 0.6pt + black) },
    fill: none,
    inset: (y: 7pt, x: 6pt),

    [*ID*], [*Azione*], [*Incaricato*], [*Scadenza*], [*Issue#super[G]*],
    [A1], [Chiusura Sprint 2 e pianificazione Sprint 3 nel Piano di Progetto], [DaXin Chen], [12/12/2026], [#link("https://github.com/Gruppo-Akme/Documentazione/issues/84")[\#84]],
    [A2], [Stesura verbale interno odierno (09/12/2026)], [Mattia Cadamuro], [11/12/2026], [#link("https://github.com/Gruppo-Akme/Documentazione/issues/87")[\#87]],
    [A3], [Organizzazione riunione esterna del 15/12/2026 con Ergon Informatica S.r.l.], [DaXin Chen], [15/12/2026], [#link("https://github.com/Gruppo-Akme/Documentazione/issues/85")[\#85]],
    [A4], [Stesura verbale esterno della riunione del 15/12/2026], [Analisti], [18/12/2026], [#link("https://github.com/Gruppo-Akme/Documentazione/issues/88")[\#88]],
    [A5], [Verifica, correzione e integrazione dell'Analisi dei Requisiti post-15/12], [Analisti], [21/12/2026], [#link("https://github.com/Gruppo-Akme/Documentazione/issues/89")[\#89]],
    [A6], [Studio individuale delle tecnologie per la fase di PoC], [Tutti], [21/12/2026], [#link("https://github.com/Gruppo-Akme/Documentazione/issues/90")[\#90]],
    [A7], [Avanzamento documento Norme di Progetto], [Analisti], [20/12/2026], [#link("https://github.com/Gruppo-Akme/Documentazione/issues/91")[\#91]],
    [A8], [Studio e avanzamento documento Piano di Qualifica], [Analisti], [20/12/2026], [#link("https://github.com/Gruppo-Akme/Documentazione/issues/92")[\#92]],
    [A9], [Verifica aggiornamenti Analisi dei Requisiti], [Pietro Giulio Bassi, Davide Loparco], [22/12/2026], [#link("https://github.com/Gruppo-Akme/Documentazione/issues/94")[\#94]],
    [A10], [Verifica avanzamento Norme di Progetto e Piano di Qualifica], [Pietro Giulio Bassi, Davide Loparco], [22/12/2026], [#link("https://github.com/Gruppo-Akme/Documentazione/issues/95")[\#95]],
    [A11], [Chiusura Sprint 3 nel Piano di Progetto], [DaXin Chen], [23/12/2026], [#link("https://github.com/Gruppo-Akme/Documentazione/issues/86")[\#86]],
    [A12], [Verifica Piano di Progetto (Sprint 2 e chiusura Sprint 3)], [Pietro Giulio Bassi, Davide Loparco], [23/12/2026], [#link("https://github.com/Gruppo-Akme/Documentazione/issues/96")[\#96]],
  ),
  caption: [Decisioni intraprese e attività conseguenti],
) <tab-decisioni>
