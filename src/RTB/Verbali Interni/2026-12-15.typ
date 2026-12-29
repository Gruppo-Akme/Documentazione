#import "../../Templates/templateVerbali.typ": *

#show: report.with(
  titolo: "Verbale interno 15/12/2026",
  stato: "Approvato",
  versione: "1.0.0",
  ora-inizio: "18:00",
  ora-fine: "19:00",
  registro-modifiche: (
    ("1.0.0", "21/12/2026", "Daxin Chen", "Davide Loparco", "Versione stabile verbale interno del 15/12/2025"),
    ("0.1.0", "15/12/2026", "Mattia Cadamuro", "Davide Loparco", "Prima stesura del documento verbale interno del 15/12/2025"),
  ),
  odg: (
    "Gestione delle issue dedicate ai Verificatori",
    "Sezione sugli agenti nelle Norme di Progetto",
    "Linee guida sul riutilizzo del codice del PoC",
    "Ripartizione delle attività su Piano di Qualifica e Norme di Progetto",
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
Con il presente verbale si certifica che Akme Group si è riunito al completo in data 15/12/2026 dalle 18:00 alle 19:00, subito dopo l'incontro esterno con l'azienda proponente Ergon Informatica S.r.l., con l'obiettivo di definire i criteri per l'apertura delle issue dedicate ai Verificatori, recepire i chiarimenti forniti dal Prof. Riccardo Cardin durante una precedente lezione in aula in merito alla documentazione sugli agenti nelle Norme di Progetto e al riutilizzo del codice del Proof of Concept (PoC#super[G]), nonché ripartire operativamente l'avanzamento dei documenti Piano di Qualifica e Norme di Progetto.

= Resoconto

== Gestione delle issue dedicate ai Verificatori
Durante l'incontro il gruppo ha discusso le modalità di tracciamento delle attività di verifica su GitHub#super[G], rilevando la necessità di evitare ridondanze nella gestione delle issue. È stato pertanto deliberato che verranno aperte issue specifiche per i Verificatori esclusivamente nel caso in cui essi svolgano attività autonome non direttamente collegate a una issue già assegnata a un Analista#super[G]. Tutte le attività di revisione e controllo relative ai compiti prodotti dagli Analisti rientreranno invece nel normale flusso di verifica della corrispondente issue e della relativa pull request.

== Sezione sugli agenti nelle Norme di Progetto
Il gruppo ha affrontato l'opportunità di introdurre all'interno delle Norme di Progetto una sezione dedicata all'impiego degli agenti nel flusso di lavoro e di sviluppo. In merito a questo punto, il team ha fatto riferimento alla risposta fornita dal Prof. Riccardo Cardin a una domanda posta in classe durante una lezione precedente: l'inserimento di una sezione sugli agenti nelle Norme di Progetto è ritenuto corretto e utile, a condizione che quanto normato corrisponda fedelmente alle pratiche e agli strumenti effettivamente adottati dal gruppo sia durante la realizzazione del PoC sia nella fase finale di sviluppo del prodotto.

== Linee guida sul riutilizzo del codice del PoC
Il gruppo si è inoltre confrontato sull'eventuale riutilizzo, nella fase di progettazione e sviluppo finale (PB#super[G]), del codice scritto per il PoC, richiamando il chiarimento fornito dal Prof. Riccardo Cardin in aula in risposta a un quesito analogo: il codice prototipale sviluppato per il PoC non deve essere riutilizzato direttamente all'interno del prodotto finale; tuttavia, qualora risulti utile, la logica e le soluzioni individuate durante la prototipazione possono essere rielaborate e reimplementate in modo strutturato e pulito.

== Ripartizione delle attività su Piano di Qualifica e Norme di Progetto
Infine, il team ha definito l'assegnazione delle responsabilità operative per l'avanzamento e la verifica della documentazione di processo e qualità prevista nello Sprint#super[G] 3:
- *Avanzamento e verifica del Piano di Qualifica:* affidati a *Davide Loparco* e *Pietro Giulio Bassi*;
- *Avanzamento delle Norme di Progetto:* affidato a *Roberto Piovesan* e *DaXin Chen*, che si occuperanno anche di integrare in modo coerente la sezione dedicata agli agenti secondo le linee guida discusse.

= Decisioni e attività
La prossima riunione interna di allineamento e chiusura dello Sprint 3 è prevista entro il *23/12/2026*, con data e orario esatti coordinati tramite il calendario condiviso su Google Calendar.

A seguire, la suddivisione dello svolgimento delle attività di questa settimana. Vengono riportate tutte le attività in corso, anche se già presenti nel precedente verbale.

#figure(
  table(
    columns: (auto, 3fr, 2fr, auto, auto),
    align: (left + horizon, left + horizon, left + horizon, center + horizon, center + horizon),
    stroke: (x, y) => if y == 0 { (bottom: 1.2pt + black) } else { (bottom: 0.6pt + black) },
    fill: none,
    inset: (y: 7pt, x: 6pt),

    [*ID*], [*Azione*], [*Incaricato*], [*Scadenza*], [*Issue#super[G]*],
    [A1], [Stesura verbale interno odierno (15/12/2026)], [Mattia Cadamuro], [18/12/2026], [#link("https://github.com/Gruppo-Akme/Documentazione/issues/99")[\#99]],
    [A2], [Stesura verbale esterno della riunione del 15/12/2026], [Marco Giacon], [18/12/2026], [#link("https://github.com/Gruppo-Akme/Documentazione/issues/88")[\#88]],
    [A3], [Correzione e integrazione dell'Analisi dei Requisiti post-15/12], [Analisti], [21/12/2026], [#link("https://github.com/Gruppo-Akme/Documentazione/issues/89")[\#89]],
    [A4], [Studio individuale delle tecnologie per la fase di PoC], [Tutti], [21/12/2026], [#link("https://github.com/Gruppo-Akme/Documentazione/issues/90")[\#90]],
    [A5], [Avanzamento documento Norme di Progetto (inclusa sezione agenti)], [Roberto Piovesan, DaXin Chen], [20/12/2026], [#link("https://github.com/Gruppo-Akme/Documentazione/issues/91")[\#91]],
    [A6], [Avanzamento e verifica documento Piano di Qualifica], [Davide Loparco, Pietro Giulio Bassi], [20/12/2026], [#link("https://github.com/Gruppo-Akme/Documentazione/issues/92")[\#92]],
    [A7], [Chiusura Sprint 3 nel Piano di Progetto], [DaXin Chen], [23/12/2026], [#link("https://github.com/Gruppo-Akme/Documentazione/issues/86")[\#86]],
    [A8], [Verifica documenti e chiusura Sprint 3], [Pietro Giulio Bassi, Davide Loparco], [23/12/2026], [#link("https://github.com/Gruppo-Akme/Documentazione/issues/96")[\#96]],
  ),
  caption: [Decisioni intraprese e attività conseguenti],
) <tab-decisioni>
