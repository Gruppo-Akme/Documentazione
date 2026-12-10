#import "../../Templates/templateVerbali.typ": *

#show: report.with(
  titolo: "Verbale esterno 01/12/2026",
  stato: "Approvato",
  versione: "1.0.0",
  ora-inizio: "17:00",
  ora-fine: "17:40",
  registro-modifiche: (
    ("1.0.0", "04/12/2026", "Pietro Giulio Bassi", "-", "Rilascio Ufficiale documento"),
    ("0.2.0", "03/12/2026", "Davide Loparco", "Mattia Cadamuro", "Completamente e revisione"),
    ("0.1.0", "02/12/2026", "Davide Loparco", "Mattia Cadamuro", "Prima stesura del documento"),
  ),

odg: (
    "Presentazione degli use case individuati",
    "Richiesta e discussione del dataset per i test",
  ),

partecipanti: (
  "Gianluca Carlesso (Ergon Informatica S.r.l. - Referente Aziendale Proponente)",
  "Pietro Giulio Bassi",
  "Roberto Piovesan",
  "Davide Loparco",
  "Mattia Cadamuro"
  ),

distribuzione: (
    "Akme Group",
    "Prof. Cardin Riccardo",
    "Prof. Vardanega Tullio",
    "Ergon Informatica S.r.l.",
  ),
  
  verificatore-interno: "Pietro Giulio Bassi",
  left-signature: "firma-Bassi.jpeg",
  verificatore-esterno: "Gianluca Carlesso",
  right-signature: "firma-Carlesso.png",
  tipo-verbale: "esterno",
)

= Introduzione
Il presente verbale attesta lo svolgimento del terzo incontro di chiarimento e approfondimento tenutosi in data *1 dicembre 2026*, in modalità telematica (Microsoft Teams). La riunione è stata organizzata per presentare gli use case prodotti fino a questo momento e per richiedere il dataset di test.

All'incontro hanno preso parte:
- *Gianluca Carlesso* (Software Developer, Ergon Informatica S.r.l.) - Referente Aziendale Proponente;
- I seguenti componenti del gruppo *Akme Group*:
  - Pietro Giulio Bassi
  - Roberto Piovesan
  - Davide Loparco
  - Mattia Cadamuro

= Preparazione all'Incontro
In vista dell'incontro, il gruppo si è impegnato a produrre 60 use case che spaziano dall'accesso alla piattaforma alla consultazione degli insight automatici.
Per visualizzare la lista completa dei casi identificati (UC1-UC60), consultare il documento di Analisi dei Requisiti.

= Resoconto della Riunione
Di seguito viene fornita la rendicontazione di quanto affrontato:

== Presentazione casi d'uso
Il gruppo ha presentato i casi d'uso individuati nelle ultime due settimane di lavoro. In particolare:
 - Da UC1 a UC15, sono presenti casi d'uso il cui attore principale è l'Utente non Autenticato;
 - Da UC16 a UC20, sono presenti casi d'uso il cui attore principale è l'Utente Autenticato;
 - Da UC21 a UC60, sono presenti casi d'uso il cui attore principale è l'Utente Visualizzatore (Viewer).

=== Feedback del Proponente
I casi d'uso proposti sono stati accolti positivamente, con qualche accorgimento sui seguenti punti:
- UC29 - Visualizzazione widget Scheda KPI: spesso il grafico a barre e il grafico a linee vengono visualizzati insieme, motivo per cui ha senso semplificare lo schema UML incorporando i due casi;
- I filtri devono essere dinamici: bisogna pensare a un widget generico che possa essere associato a un dataset, in modo che i filtri vengano generati in base al tipo di dati associati.

== Richiesta dataset
In seguito alla richiesta da parte del team, durante la videoconferenza è stato illustrato il dataset (ricevuto successivamente dal team via mail una volta conclusa la chiamata).

Su richiesta del proponente, il dataset non verrà pubblicato nella repository di Github per motivi di privacy.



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
    [Validazione degli Use Case], [Approvazione generale dell'impianto dei primi 60 casi d'uso prodotti dal team per gli attori Utente non Autenticato, Autenticato e Visualizzatore.], [Approvato],
    [Ristrutturazione UML per UC29], [Semplificazione dello schema UML unificando i casi d'uso relativi al grafico a barre e al grafico a linee, in quanto spesso visualizzati congiuntamente.], [Approvato],
    [Gestione dinamica dei filtri widget], [Progettazione di un widget generico collegabile a un dataset, tale da generare automaticamente i filtri disponibili in base alla tipologia dei dati associati.], [Approvato],
    [Riservatezza e gestione del dataset di test], [Condivisione privata del dataset via email per i test interni; divieto assoluto di caricare il file nella repository GitHub#super[G] per ragioni di privacy.], [Confermato]
  ),
  caption: [Principali decisioni e orientamenti emersi],
) <tab-decisioni-esterne>

Il gruppo di lavoro ringrazia come sempre *Ergon Informatica S.r.l.* e il referente *Gianluca Carlesso* per la disponibilità e il supporto forniti nella definizione dei requisiti di progetto.
