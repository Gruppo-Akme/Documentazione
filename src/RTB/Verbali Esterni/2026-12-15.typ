#import "../../Templates/templateVerbali.typ": *

#show: report.with(
  titolo: "Verbale esterno 15/12/2026",
  stato: "Bozza",
  versione: "0.1.0",
  ora-inizio: "17:00",
  ora-fine: "17:45",
  registro-modifiche: (
    ("0.1.0", "16/12/2026", "Marco Giacon", "-", "Prima stesura del documento"),
  ),

odg: (
    "Presentazione degli use case da UC61 a UC139.",
    "Correzzione errori evidenziati nella riunione del 01/12/2026.",
  ),

partecipanti: (
  "Gianluca Carlesso (Ergon Informatica S.r.l. - Referente Aziendale Proponente)",
  "Pietro Giulio Bassi",
  "Roberto Piovesan",
  "Davide Loparco",
  "Mattia Cadamuro",
  "Marco Giacon"
  ),

distribuzione: (
    "Akme Group",
    "Prof. Cardin Riccardo",
    "Prof. Vardanega Tullio",
    "Ergon Informatica S.r.l.",
  ),
  
  verificatore-interno: "",
  left-signature: "",
  verificatore-esterno: "Gianluca Carlesso",
  right-signature: "firma-Carlesso.png",
  tipo-verbale: "esterno",
)

= Introduzione
Il presente verbale attesta lo svolgimento del quarto incontro di chiarimento e approfondimento tenutosi in data *15 dicembre 2026*, in modalità telematica (Microsoft Teams). La riunione è stata organizzata per presentare l'avanzamento dell'analisi degli use case prodotta dal gruppo successivamente all'incontro del *1 dicembre 2026* e per analizzare le correzzioni evidenziate nella medesima riunione.

All'incontro hanno preso parte:
- *Gianluca Carlesso* (Software Developer, Ergon Informatica S.r.l.) - Referente Aziendale Proponente;
- I seguenti componenti del gruppo *Akme Group*:
  - Pietro Giulio Bassi
  - Roberto Piovesan
  - Davide Loparco
  - Mattia Cadamuro
  - Marco Giacon

= Preparazione all'Incontro
In vista dell'incontro, il gruppo si è impegnato a produrre 79 use case (da UC61 a UC139) che rigurdano la creazione delle dashboard, l'assistente AI e l'amministrazione del sistema.
Per visualizzare la lista completa dei casi identificati (UC61-UC139), consultare il documento di Analisi dei Requisiti.

= Resoconto della Riunione
Di seguito viene fornita la rendicontazione di quanto affrontato:

== Presentazione casi d'uso
Il gruppo ha presentato i casi d'uso individuati nelle ultime due settimane di lavoro. In particolare:
 - Dashboard e widget (UC61-UC87)
 - AI, insight e report (UC88-UC110)
 - Amministratore (UC111-UC125)
 - Amministratore di Sistema (UC126-UC138)
 - Gestionale ERP come attore (UC139)

=== Feedback del Proponente
I casi d'uso proposti sono stati accolti positivamente.

== Correzioni evidenziate nella riunione del 01/12/2026
In seguito alla richiesta da parte del proponente di eseguire alcuni accorgimenti sui seguenti punti:
- UC29 - Visualizzazione widget Scheda KPI: spesso il grafico a barre e il grafico a linee vengono visualizzati insieme, motivo per cui ha senso semplificare lo schema UML incorporando i due casi;
- I filtri devono essere dinamici: bisogna pensare a un widget generico che possa essere associato a un dataset, in modo che i filtri vengano generati in base al tipo di dati associati.

Il gruppo ha completato le correzioni richieste, unificando i casi del grafico a barre e del grafico a linee e rendendo i filtri dinamici in base al tipo di dati associati.

= Conclusioni e Decisioni Prese
A seguire, la tabella che riassume le decisioni prese in seguito alla riunione:

#figure(
  table(
    columns: (2.2fr, 2.2fr, 1fr),
    align: (left + horizon, left + horizon, left + horizon),
    stroke: (x, y) => if y == 0 { (bottom: 1.2pt + black) } else { (bottom: 0.6pt + black) },
    fill: none,
    inset: (y: 7pt, x: 5pt),

    [*Decisione / Orientamento*], [*Note e Dettagli*], [*Stato*],
    [Validazione degli Use Case], [Approvazione generale dell'impianto dei 79 use case (da UC61 a UC139) prodotti dal team, che rigurdano la creazione delle dashboard, l'assistente AI e l'amministrazione del sistema.], [Approvato],
    [Correzioni errori precedenti], [Unificazione nello schema UML dei casi d'uso dei grafici a barre e a linee, spesso visualizzati insieme, e introduzione di filtri dinamici generati in base al tipo di dati.], [Approvato],
  ),
  caption: [Principali decisioni e orientamenti emersi],
) <tab-decisioni-esterne>

Il gruppo di lavoro ringrazia come sempre *Ergon Informatica S.r.l.* e il referente *Gianluca Carlesso* per la disponibilità e il supporto forniti nella definizione dei requisiti di progetto.
