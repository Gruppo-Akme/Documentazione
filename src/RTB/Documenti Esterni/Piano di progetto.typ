#import "../../Templates/templateDocumentiGenerici.typ": report

#show: report.with(
  titolo: "Piano di Progetto",
  stato: "Bozza",
  versione: "0.6.0",
  indice-depth: 4,
  distribuzione: (
    "Akme Group",
    "Ergon Informatica S.r.l.",
    "Prof. Cardin Riccardo",
    "Prof. Vardanega Tullio",
  ),
  tipo-documento: "Documento esterno",
  registro-modifiche: (
    ("0.6.0", "11/12/2026", "DaXin Chen", "Davide Loparco", "Preventivo Sprint 3"),
    ("0.5.1", "09/11/2026", "Pietro Giulio Bassi", "Mattia Cadamuro", "Chiusura Sprint 2: retrospettiva, consuntivo, analisi rischi occorsi, Gantt, grafici e previsione finale"),
    ("0.5.0", "27/11/2026", "Pietro Giulio Bassi", "Mattia Cadamuro", "Preventivo Sprint 2"),
    ("0.4.0", "26/11/2026", "Davide Loparco", "Mattia Cadamuro", "Chiusura Sprint 1: aggiunta retrospettiva, consuntivo di periodo, analisi dei rischi occorsi, Gantt consuntivo e preventivo a finire"),
    ("0.3.0", "17/11/2026", "Pietro Giulio Bassi", "DaXin Chen", "Aggiunta diagramma PERT, grafici di ripartizione ore/costi e diagramma di Gantt per lo Sprint 1; estensione profondità indice"),
    ("0.2.0", "14/11/2026", "Davide Loparco", "DaXin Chen", "Assegnazione ruoli e calcolo preventivo Sprint 1"),
    ("0.1.0", "14/11/2026", "Pietro Giulio Bassi", "DaXin Chen", "Prima stesura del Piano di Progetto: Introduzione, Analisi dei Rischi, Pianificazione a lungo termine"),
  ),
  mostra-indice: true,
)

#set table(
  stroke: (x, y) => if y == 0 { (bottom: 1.2pt + black) } else { (bottom: 0.6pt + black) },
  fill: none,
  inset: (y: 7pt, x: 6pt),
)

#let gantt-sprint(titolo-sprint, giorni, attivita) = {
  let num-giorni = giorni.len()
  let cols = (32%,) + (1fr,) * num-giorni
  let nomi-mesi = (
    "01": "Gennaio", "02": "Febbraio", "03": "Marzo", "04": "Aprile",
    "05": "Maggio", "06": "Giugno", "07": "Luglio", "08": "Agosto",
    "09": "Settembre", "10": "Ottobre", "11": "Novembre", "12": "Dicembre",
  )

  // Raggruppa i giorni consecutivi per mese per l'intestazione superiore
  let gruppi-mesi = ()
  for g in giorni {
    let parts = g.split("/")
    let m = if parts.len() == 2 { parts.at(1) } else { "" }
    if gruppi-mesi.len() > 0 and gruppi-mesi.last().mese == m {
      let ultimo = gruppi-mesi.pop()
      ultimo.count += 1
      gruppi-mesi.push(ultimo)
    } else {
      gruppi-mesi.push((mese: m, count: 1))
    }
  }

  align(center)[
    #block(
      fill: rgb("#f8f9fa"),
      inset: 10pt,
      radius: 6pt,
      stroke: 0.5pt + luma(200),
      [
        #align(left)[
          #text(weight: "bold", size: 10.5pt, fill: rgb("#1a2a3a"))[#titolo-sprint]
        ]
        #v(6pt)
        #table(
          columns: cols,
          align: (left + horizon,) + (center + horizon,) * num-giorni,
          stroke: (x, y) => if y < 2 {
            0.4pt + luma(190)
          } else {
            (x: 0.35pt + luma(225), y: 0.4pt + luma(215))
          },
          inset: (x, y) => if x == 0 { (x: 5pt, y: 4pt) } else if y < 2 { (x: 1pt, y: 4pt) } else { (x: 0pt, y: 4pt) },
          fill: (x, y) => if y == 0 { rgb("#dee2e6") } else if y == 1 { rgb("#e9ecef") } else if calc.odd(y) { rgb("#f8fafc") } else { white },
          table.header(
            table.cell(rowspan: 2)[*Attività / Task*],
            ..gruppi-mesi.map(gm => {
              let nome-mese = nomi-mesi.at(gm.mese, default: gm.mese)
              table.cell(colspan: gm.count)[#text(size: 8pt, weight: "bold", fill: rgb("#1a2a3a"))[#nome-mese]]
            }),
            ..giorni.map(g => {
              let parts = g.split("/")
              let giorno = if parts.len() == 2 { parts.at(0) } else { g }
              text(size: 8pt, weight: "bold", fill: rgb("#1a2a3a"))[#giorno]
            }),
          ),
          ..attivita.map(item => {
            let (nome, inizio, fine, colore) = item
            (
              text(size: 7.2pt)[#nome],
              ..range(num-giorni).map(i => {
                let giorno-corrente = i + 1
                if giorno-corrente >= inizio and giorno-corrente <= fine {
                  let r-left = if giorno-corrente == inizio { 2pt } else { 0pt }
                  let r-right = if giorno-corrente == fine { 2pt } else { 0pt }
                  rect(
                    width: 100%,
                    height: 9pt,
                    fill: colore,
                    radius: (top-left: r-left, bottom-left: r-left, top-right: r-right, bottom-right: r-right),
                  )
                } else {
                  []
                }
              })
            )
          }).flatten()
        )
        #v(6pt)
        #grid(
          columns: (auto, auto, auto),
          column-gutter: 1.5em,
          align: horizon,
          [#box(square(size: 7pt, fill: rgb("#9013FE"), radius: 1.5pt)) #text(7.5pt)[Coordinamento / Resp.]],
          [#box(square(size: 7pt, fill: rgb("#B8E986"), radius: 1.5pt)) #text(7.5pt)[Analisi e Stesura]],
          [#box(square(size: 7pt, fill: rgb("#50E3C2"), radius: 1.5pt)) #text(7.5pt)[Verifica e Automazione]],
        )
      ]
    )
  ]
}

= Introduzione

== Scopo del documento
Il presente documento costituisce il *Piano di Progetto* redatto da *Akme Group* per la realizzazione del progetto didattico relativo al capitolato d'appalto *C7 — SmartDashboard: piattaforma di Business Intelligence#super[G] self-service potenziata da AI*, proposto dall'azienda *Ergon Informatica S.r.l.* nell'ambito del corso di Ingegneria del Software presso l'Università degli Studi di Padova (A.A. 2026/2027).

Il Piano di Progetto ha la finalità di definire in modo strutturato, trasparente e verificabile:
- l'identificazione, la valutazione e le strategie di mitigazione dei rischi di progetto;
- la pianificazione a lungo termine delle attività, delle scadenze e delle risorse umane ed economiche fino al rilascio finale;
- la pianificazione a breve termine articolata secondo un approccio iterativo e incrementale (Agile#super[G]), con dettaglio dei preventivi, dei consuntivi di periodo e delle retrospettive per ciascuno Sprint#super[G].

Essendo un documento soggetto a evoluzione continua, esso verrà aggiornato costantemente al termine di ogni ciclo di sviluppo per monitorare gli scostamenti tra stime e risultati effettivi, ricalibrare l'allocazione delle risorse e garantire il rispetto del budget complessivo.

== Glossario#super[G]
Per evitare ambiguità interpretative e garantire una terminologia condivisa tra tutti i membri del team e gli stakeholder esterni, i termini tecnici, gli acronimi e i concetti specifici di dominio sono definiti nel documento *Glossario*. All'interno del presente testo, ogni prima occorrenza rilevante di un termine presente nel Glossario viene contrassegnata automaticamente in fase di compilazione tramite apposito apice.

== Riferimenti

=== Riferimenti normativi
- *Capitolato d'appalto#super[G] C7 — SmartDashboard (Ergon Informatica S.r.l.)*: \
  #link("https://www.math.unipd.it/~tullio/IS-1/2026/Progetto/C7-SD.pdf") (Ultima consultazione: 14/11/2026)
- *Norme di Progetto* (documento interno di Akme Group, versione corrente): regolamento interno relativo al Way of Working, ai processi di ciclo di vita e alle convenzioni redazionali.
- *Regolamento del Progetto Didattico*: \
  #link("https://www.math.unipd.it/~tullio/IS-1/2026/Dispense/T03.pdf") (Ultima consultazione: 14/11/2026)

=== Riferimenti informativi
- #link("https://gruppo-akme.github.io/Documentazione/output/Candidatura/Lettera_di_presentazione.pdf")[*Lettera di Presentazione*] (documento di candidatura prodotto da Akme Group in data 05/11/2026).
- #link("https://gruppo-akme.github.io/Documentazione/output/Candidatura/preventivo_costi.pdf")[*Dichiarazione degli Impegni e Preventivo Costi*] (documento di candidatura prodotto da Akme Group in data 05/11/2026).
- #link("https://gruppo-akme.github.io/Documentazione/output/Candidatura/Valutazione%20Capitolati.pdf")[*Valutazione dei Capitolati*] (documento interno prodotto da Akme Group in data 05/11/2026).
- #link("https://gruppo-akme.github.io/Documentazione/website/glossary.html")[*Glossario*] (documento interno prodotto da Akme Group, versione corrente).
- *Slide del corso di Ingegneria del Software — Gestione di Progetto e Ciclo di Vita del Software*: \
  #link("https://www.math.unipd.it/~tullio/IS-1/2026/Dispense/T02.pdf") \
  #link("https://www.math.unipd.it/~tullio/IS-1/2026/Dispense/T03.pdf") \
  #link("https://www.math.unipd.it/~tullio/IS-1/2026/Dispense/T04.pdf")

= Analisi e gestione dei rischi

Una gestione rigorosa e proattiva dei rischi è essenziale per prevenire blocchi operativi, sforamenti di budget e ritardi rispetto alle scadenze concordate. Il processo di gestione adottato dal gruppo si articola in quattro fasi cicliche:
+ *Identificazione*: rilevamento continuo dei potenziali fattori di rischio legati all'ambito tecnologico, organizzativo e individuale;
+ *Analisi*: stima della probabilità di occorrenza e della gravità dell'impatto su una scala qualitativa a cinque livelli: *Molto basso*, *Basso*, *Medio*, *Alto*, *Molto alto*;
+ *Pianificazione della mitigazione*: definizione preventiva delle contromisure da attuare per ridurre la probabilità che l'evento si verifichi e delle azioni correttive per contenerne gli effetti;
+ *Monitoraggio e controllo*: verifica sistematica al termine di ogni Sprint durante la fase di retrospettiva.

Ciascun rischio è identificato da un codice univoco nella forma `R[Categoria][Numero]`, suddiviso nelle seguenti categorie:
- *RT (Rischi Tecnologici)*: criticità legate all'architettura a tre livelli, all'ingegneria dei dati e all'integrazione del layer di intelligenza artificiale;
- *RO (Rischi Organizzativi)*: criticità inerenti la stima dei tempi, il coordinamento interno e la comunicazione con il proponente;
- *RP (Rischi Personali)*: criticità connesse alla disponibilità individuale, agli impegni accademici e alle dinamiche interpersonali.

== Rischi tecnologici

=== RT1 — Complessità nella modellazione dimensionale e pipeline ETL#super[G]
#table(
  columns: (28%, 72%),
  align: (left, left),
  [*Codice*], [RT1],
  [*Nome*], [Complessità nella modellazione dimensionale e performance ETL],
  [*Descrizione*], [L'estrazione, pulizia e trasformazione dei dati grezzi provenienti dall'ERP#super[G] aziendale (es. tabelle di vendita, ordini e logistica) verso uno Star Schema ottimizzato su DuckDB#super[G] può presentare complessità strutturali e colli di bottiglia prestazionali su volumi di dati significativi.],
  [*Misure di mitigazione*], [Adottare librerie colonnari ad alte prestazioni dell'ecosistema Python#super[G] come *Polars#super[G]* per la manipolazione dei dati, sfruttare le ottimizzazioni analitiche native di DuckDB e validare precocemente la pipeline sul caso di studio reale fornito da Ergon Informatica S.r.l. durante la fase di Proof of Concept.],
  [*Probabilità*], [Media],
  [*Impatto*], [Alto],
)

=== RT2 — Affidabilità e sicurezza del Layer AI (LLM#super[G])
#table(
  columns: (28%, 72%),
  align: (left, left),
  [*Codice*], [RT2],
  [*Nome*], [Allucinazioni e controllo delle interrogazioni nel Layer AI],
  [*Descrizione*], [L'integrazione di un LLM per la generazione di visualizzazioni da linguaggio naturale (Text-to-Analytics#super[G]), insight automatici e spiegazioni contestuali espone al rischio di risposte imprecise, interpretazioni errate dello schema dati o generazione di query non sicure.],
  [*Misure di mitigazione*], [Utilizzare API commerciali consolidate (es. OpenAI GPT o Anthropic Claude#super[G]) con prompt strutturati arricchiti esclusivamente dai metadati del modello dimensionale. Introdurre un livello intermedio di validazione e guardrail lato backend che impedisca l'esecuzione diretta di query arbitrarie o l'esposizione di dati non autorizzati al frontend.],
  [*Probabilità*], [Alta],
  [*Impatto*], [Alto],
)

=== RT3 — Curva di apprendimento dello stack tecnologico
#table(
  columns: (28%, 72%),
  align: (left, left),
  [*Codice*], [RT3],
  [*Nome*], [Apprendimento delle tecnologie di progetto],
  [*Descrizione*], [L'eterogeneità dello stack richiesto dal capitolato C7 — che combina data engineering (Polars, DuckDB), backend API REST#super[G], frontend interattivo (React#super[G], librerie di charting e layout drag & drop) e orchestrazione LLM — può rallentare le fasi iniziali di prototipazione e sviluppo.],
  [*Misure di mitigazione*], [Avviare uno studio mirato e parallelo fin dai primi Sprint, allocando ore specifiche di formazione. Favorire sessioni interne di allineamento tecnico tra i membri con maggiore esperienza su ciascun ambito e sfruttare gli incontri bisettimanali con i referenti tecnici di Ergon per risolvere tempestivamente eventuali dubbi architetturali.],
  [*Probabilità*], [Alta],
  [*Impatto*], [Medio],
)

== Rischi organizzativi

=== RO1 — Errata stima dei carichi di lavoro e delle tempistiche
#table(
  columns: (28%, 72%),
  align: (left, left),
  [*Codice*], [RO1],
  [*Nome*], [Sottostima o sovrastima dell'impegno orario],
  [*Descrizione*], [La scarsa esperienza del team nella pianificazione di un progetto complesso può portare a stime imprecise delle ore necessarie per completare le attività, causando sforamenti di budget nello Sprint o accumulo di ritardi sulle milestone.],
  [*Misure di mitigazione*], [Scomporre le attività in task atomiche e ben definite tracciate tramite GitHub#super[G] Issues. Adottare un approccio prudenziale nei primi Sprint e ricalibrare sistematicamente le stime durante la Sprint Retrospective#super[G] sulla base dei dati storici raccolti nei consuntivi precedenti.],
  [*Probabilità*], [Media],
  [*Impatto*], [Alto],
)

=== RO2 — Incomprensione o instabilità dei requisiti
#table(
  columns: (28%, 72%),
  align: (left, left),
  [*Codice*], [RO2],
  [*Nome*], [Ambiguità nell'interpretazione dei requisiti di capitolato],
  [*Descrizione*], [Una comprensione non allineata delle funzionalità attese (ad esempio sulle modalità di interazione del dashboard builder, sui formati di esportazione o sulle priorità delle quattro capacità AI) può generare rilavorazioni onerose.],
  [*Misure di mitigazione*], [Seguire l'approccio incrementale consigliato dal capitolato (consolidamento della pipeline BI prima del layer AI). Mantenere un dialogo costante con il referente aziendale Gianluca Carlesso attraverso gli incontri quindicinali di allineamento e validare progressivamente i casi d'uso e i prototipi.],
  [*Probabilità*], [Media],
  [*Impatto*], [Alto],
)

=== RO3 — Squilibrio nella distribuzione dei compiti e dei ruoli
#table(
  columns: (28%, 72%),
  align: (left, left),
  [*Codice*], [RO3],
  [*Nome*], [Assegnazione non ottimale delle risorse nel team],
  [*Descrizione*], [Una ripartizione squilibrata delle attività tra i sei componenti può causare colli di bottiglia su singole figure (in particolare Analisti in fase RTB#super[G] o Programmatori/Verificatori in fase PB#super[G]) e rallentare il flusso di verifica.],
  [*Misure di mitigazione*], [Applicare la rotazione bisettimanale dei ruoli prevista dalla Dichiarazione degli Impegni e monitorare il monte ore residuo individuale ad ogni inizio Sprint, ridistribuendo tempestivamente i compiti in caso di sovraccarichi.],
  [*Probabilità*], [Bassa],
  [*Impatto*], [Medio],
)

== Rischi personali

=== RP1 — Concomitanza con esami e impegni accademici
#table(
  columns: (28%, 72%),
  align: (left, left),
  [*Codice*], [RP1],
  [*Nome*], [Impegni universitari e sessioni d'esame],
  [*Descrizione*], [Tutti i membri del gruppo devono sostenere altri insegnamenti ed esami paralleli al corso di Ingegneria del Software, con picchi di carico durante i parziali e la sessione invernale.],
  [*Misure di mitigazione*], [Rilevare in anticipo le finestre d'esame di ciascun componente, ridurre preventivamente il monte ore pianificato negli Sprint coincidenti con gli appelli e assegnare attività non bloccanti a chi affronta prove accademiche imminenti.],
  [*Probabilità*], [Alta],
  [*Impatto*], [Alto],
)

=== RP2 — Imprevisti personali o indisponibilità temporanee
#table(
  columns: (28%, 72%),
  align: (left, left),
  [*Codice*], [RP2],
  [*Nome*], [Imprevisti personali, familiari o di salute],
  [*Descrizione*], [Eventi imprevisti o impegni extra-universitari possono ridurre improvvisamente la disponibilità oraria di uno o più membri del team.],
  [*Misure di mitigazione*], [Obbligo di comunicazione tempestiva sui canali interni del gruppo non appena emerge l'impedimento, così da consentire al Responsabile#super[G] di riassegnare le task urgenti e assorbire l'impatto senza compromettere la chiusura dello Sprint.],
  [*Probabilità*], [Bassa],
  [*Impatto*], [Medio],
)

=== RP3 — Divergenze organizzative o comunicative interne
#table(
  columns: (28%, 72%),
  align: (left, left),
  [*Codice*], [RP3],
  [*Nome*], [Incomprensioni operative o dissidi interni],
  [*Descrizione*], [Differenze di vedute sulle scelte progettuali o ambiguità nella descrizione delle task possono rallentare il processo decisionale o generare tensioni nel gruppo.],
  [*Misure di mitigazione*], [Adottare template standardizzati per le issue e verbali interni dettagliati per ogni riunione. In caso di disaccordo tecnico o organizzativo, favorire un confronto aperto e costruttivo mediato dal Responsabile di periodo, ricorrendo a votazione a maggioranza o al parere del proponente ove necessario.],
  [*Probabilità*], [Bassa],
  [*Impatto*], [Basso],
)

= Pianificazione nel lungo termine

== Impegno orario e preventivo economico
Come formalizzato nella *Dichiarazione degli Impegni e Preventivo Costi v1.0.0*, Akme Group è composto da 6 membri. Ciascun componente si impegna a erogare *93 ore produttive*, per un monte ore complessivo di *558 ore* e un costo totale preventivato pari a *11.130,00 €*, valore pienamente conforme al vincolo economico massimo previsto dal regolamento didattico per gruppi di sei persone.

La ripartizione iniziale delle ore produttive tra i sei ruoli di progetto per ciascun componente è riportata nella tabella seguente:

#table(
  columns: (28%, 10%, 10%, 10%, 10%, 11%, 10%, 11%),
  align: (left, center, center, center, center, center, center, center),
  table.header([*Componente*], [*Resp.*], [*Amm.*], [*Anal.*], [*Prog.*], [*Progr.*], [*Verif.*], [*Totale*]),
  [Pietro Giulio Bassi], [13], [7], [5], [20], [19], [29], [93],
  [Roberto Piovesan], [7], [8], [5], [25], [30], [18], [93],
  [Marco Giacon], [9], [14], [10], [14], [36], [10], [93],
  [DaXin Chen], [12], [3], [10], [11], [33], [24], [93],
  [Mattia Cadamuro], [15], [11], [9], [10], [28], [20], [93],
  [Davide Loparco], [8], [9], [10], [25], [28], [13], [93],
  [*Totale Ore*], [*64*], [*52*], [*49*], [*105*], [*174*], [*114*], [*558*],
)

Applicando i costi orari ufficiali previsti dal regolamento del corso, il preventivo economico complessivo risulta così strutturato:

#table(
  columns: (34%, 22%, 22%, 22%),
  align: (left, center, center, right),
  table.header([*Ruolo*], [*Ore Totali*], [*Costo Orario*], [*Costo Totale*]),
  [Responsabile], [64], [30,00 €/h], [1.920,00 €],
  [Amministratore#super[G]], [52], [20,00 €/h], [1.040,00 €],
  [Analista#super[G]], [49], [25,00 €/h], [1.225,00 €],
  [Progettista#super[G]], [105], [25,00 €/h], [2.625,00 €],
  [Programmatore#super[G]], [174], [15,00 €/h], [2.610,00 €],
  [Verificatore#super[G]], [114], [15,00 €/h], [1.710,00 €],
  [*Totale Preventivo*], [*558*], [—], [*11.130,00 €*],
)

== Calendario, milestone e Diagramma PERT
Il percorso di sviluppo è scandito dalle due revisioni di avanzamento principali previste dal corso di Ingegneria del Software:
- *Requirements and Technology Baseline (RTB)* — consegna prevista entro il *20/01/2027*: consolidamento dell'analisi dei requisiti, definizione completa delle norme e delle metriche di qualità, e realizzazione di un Proof of Concept (PoC#super[G]) volto a dimostrare la fattibilità tecnica dell'integrazione tra ingestion/ETL (Polars), motore analitico (DuckDB), web application (React) e layer AI;
- *Product Baseline (PB)* — consegna finale prevista entro il *30/03/2027*: completamento della progettazione architetturale, implementazione del Minimum Viable Product (MVP#super[G]) comprensivo di pipeline BI end-to-end, dashboard builder drag & drop e assistente AI conversazionale, validato tramite suite di test automatizzati e corredato dalla documentazione completa.

Di seguito viene illustrata la rete delle dipendenze logiche e temporali tra le macro-attività di progetto tramite il Diagramma PERT definito in fase di pianificazione:

#align(center)[
  #block(
    fill: rgb("#f8f9fa"),
    inset: 16pt,
    radius: 8pt,
    stroke: 0.5pt + luma(180),
    [
      #text(weight: "bold", size: 12pt, fill: rgb("#1a2a3a"))[Diagramma PERT delle Attività - Capitolato C7]
      #v(0.8em)
      
      #let nodeTask(num, textLabel) = block(
        fill: rgb("#4A90E2"),
        inset: (x: 8pt, y: 6pt),
        radius: 6pt,
        stroke: 1pt + rgb("#2A52BE"),
        align(center)[#text(fill: white, weight: "bold", size: 9pt)[#num] \ #text(fill: white, size: 8pt)[#textLabel]]
      )
      
      #let nodeMilestone(num, textLabel) = block(
        fill: rgb("#E94B3C"),
        inset: (x: 8pt, y: 6pt),
        radius: 12pt,
        stroke: 1pt + rgb("#B22222"),
        align(center)[#text(fill: white, weight: "bold", size: 9pt)[#num] \ #text(fill: white, size: 8pt)[#textLabel]]
      )

      #grid(
        columns: (1fr, auto, 1fr, auto, 1fr),
        align: center + horizon,
        row-gutter: 1.2em,
        
        nodeTask("01", "Avvio & WoW Setup"), [#text(12pt)[$-->$]], nodeTask("02", "Analisi ETL & DWH"), [#text(12pt)[$-->$]], nodeTask("03", "Studio Tech DuckDB"),
        grid.cell(colspan: 5)[#v(-0.2em)],
        nodeTask("04", "Progettazione P.o.C."), [#text(12pt)[$-->$]], nodeTask("05", "Sviluppo Pipeline BI"), [#text(12pt)[$-->$]], nodeMilestone("RTB", "Milestone RTB"),
        
        grid.cell(colspan: 5)[#v(0.5em) #line(length: 80%, stroke: 0.5pt + luma(200)) #v(0.5em)],
        
        nodeTask("06", "Design Web App & UI"), [#text(12pt)[$-->$]], nodeTask("07", "Drag & Drop Builder"), [#text(12pt)[$-->$]], nodeTask("08", "Testing BI & Widget"),
        grid.cell(colspan: 5)[#v(-0.2em)],
        nodeTask("09", "Integrazione LLM/AI"), [#text(12pt)[$-->$]], nodeTask("10", "Validazione Finale"), [#text(12pt)[$-->$]], nodeMilestone("PB", "MVP Finale")
      )
      
      #v(0.8em)
      #grid(
        columns: (auto, auto),
        column-gutter: 1.5em,
        align: horizon,
        [#box(square(size: 8pt, fill: rgb("#4A90E2"), radius: 2pt)) #text(8pt)[Attività Progetto]],
        [#box(square(size: 8pt, fill: rgb("#E94B3C"), radius: 4pt)) #text(8pt)[Milestone di Rilascio]]
      )
    ]
  )
]

== Attività previste per la RTB
Nella fase di *Requirements and Technology Baseline*, gli sforzi del team si concentrano sulla definizione metodologica, sull'analisi puntuale del dominio SmartDashboard e sulla validazione tecnologica:

#table(
  columns: (30%, 70%),
  align: (left, left),
  table.header([*Attività / Artefatto*], [*Descrizione e obiettivi*]),
  [*Norme di Progetto*], [Documento interno che formalizza il Way of Working del gruppo: gestione delle configurazioni, flussi Git#super[G], convenzioni di codifica e scrittura in Typst#super[G], processi di verifica e metriche organizzative.],
  [*Analisi dei Requisiti*], [Documento esterno che identifica gli attori, modella i casi d'uso e classifica i requisiti funzionali, non funzionali e di vincolo (obbligatori, desiderabili, facoltativi) della piattaforma SmartDashboard.],
  [*Piano di Progetto*], [Documento esterno aggiornato incrementalmente ad ogni Sprint per rendicontare rischi, preventivi, consuntivi di periodo e avanzamento delle risorse.],
  [*Piano di Qualifica*], [Documento esterno che definisce le strategie di verifica e validazione, gli obiettivi di qualità di processo e prodotto, le metriche e la specifica dei test di sistema.],
  [*Glossario*], [Documento interno continuamente aggiornato contenente le definizioni univoche dei termini tecnici e di dominio adottati dal gruppo.],
  [*Proof of Concept (PoC)*], [Prototipo eseguibile volto a verificare l'integrazione concreta tra il modello dimensionale Star Schema#super[G] su DuckDB, la trasformazione dati con Polars, l'interfaccia React con widget interattivi e le chiamate API verso il modello linguistico.],
)

== Attività previste per la PB
Nella fase di *Product Baseline*, il gruppo consoliderà l'architettura del sistema e svilupperà il prodotto finale pronto per il collaudo:

#table(
  columns: (30%, 70%),
  align: (left, left),
  table.header([*Attività / Artefatto*], [*Descrizione e obiettivi*]),
  [*Specifica Tecnica*], [Documento che descrive l'architettura a tre livelli della piattaforma (Raw Data Store, Data Warehouse#super[G], Web App), i design pattern adottati, lo schema del database relazionale e dimensionale e le interfacce API REST.],
  [*Minimum Viable Product (MVP)*], [Applicazione completa e funzionante comprendente la pipeline ETL, il data warehouse analitico, il costruttore self-service di dashboard con libreria di widget e filtri trasversali, l'esportazione e il pannello assistente AI.],
  [*Manuale Utente*], [Guida operativa destinata agli utilizzatori finali (direzione, vendite, logistica) per la consultazione e creazione delle dashboard e l'utilizzo dell'assistente AI.],
  [*Consolidamento Documentale e Qualità*], [Aggiornamento finale di Analisi dei Requisiti, Piano di Progetto, Piano di Qualifica (con esecuzione completa dei test di unità, integrazione e sistema e relativo cruscotto metriche), Norme di Progetto e Glossario.],
)

= Pianificazione a breve termine

== Metodologia e organizzazione degli Sprint
Akme Group adotta una metodologia di lavoro iterativa e incrementale ispirata al framework Scrum#super[G]. Le iterazioni (*Sprint*) hanno una durata standard di *due settimane*, scelta che bilancia la necessità di frequenti momenti di sincronizzazione e revisione con gli impegni accademici dei singoli componenti.

All'inizio di ciascuno Sprint si tiene una riunione di *Sprint Planning#super[G]* in cui vengono assegnati i ruoli (secondo una rotazione bisettimanale che previene conflitti d'interesse tra chi produce un artefatto e chi lo verifica), definite le task su GitHub Issues e stimato il preventivo orario. Al termine dell'iterazione si svolge la *Sprint Retrospective*, durante la quale si redige il consuntivo di periodo, si analizzano eventuali rischi occorsi e si aggiorna il preventivo a finire. Il coordinamento con l'azienda proponente *Ergon Informatica S.r.l.* avviene tramite incontri di allineamento quindicinali con il referente tecnico Gianluca Carlesso.

== Requirements and Technology Baseline

=== Sprint 1

==== Informazioni generali e attività da svolgere
#table(
  columns: (35%, 65%),
  align: (left, left),
  [*Data di inizio*], [10/11/2026],
  [*Data di fine prevista*], [24/11/2026],
  [*Data di fine reale*], [24/11/2026],
  [*Giorni di ritardo*], [0],
)

Questo primo Sprint inaugura formalmente le attività operative del gruppo per la fase di *Requirements and Technology Baseline* a seguito dell'aggiudicazione del capitolato C7. La riunione di pianificazione iniziale si è svolta in data 10/11/2026, stabilendo una cadenza bisettimanale per la rotazione degli incarichi e fissando un incontro intermedio di verifica dell'avanzamento per il 17/11/2026.

Nel dettaglio, le attività pianificate per lo Sprint 1 sono:
- contatto via mail con l'azienda proponente *Ergon Informatica S.r.l.* per fissare il primo incontro conoscitivo e tecnico, definire i canali di comunicazione e la cadenza degli appuntamenti periodici (Issue#super[G] #link("https://github.com/Gruppo-Akme/Documentazione/issues/45")[\#45]);
- preparazione teorica e studio individuale delle tecnologie proposte nel capitolato C7 e dei diagrammi dei casi d'uso, accompagnata dalla creazione di un documento condiviso per raccogliere quesiti e informazioni in vista del colloquio con il proponente;
- avvio della prima stesura delle *Norme di Progetto*, con focus sul Way of Working, sui canali di comunicazione, sull'organizzazione della repository automatizzata, sulle GitHub Actions#super[G], sulle linee guida per la compilazione locale dei PDF tramite Typst in VS Code e sulle regole di gestione dei registri delle modifiche secondo le indicazioni del Prof. Vardanega (Issue #link("https://github.com/Gruppo-Akme/Documentazione/issues/32")[\#32]);
- avvio della prima stesura del *Piano di Qualifica* (Issue #link("https://github.com/Gruppo-Akme/Documentazione/issues/56")[\#56]);
- avvio della prima stesura del *Piano di Progetto* e definizione della suddivisione dei ruoli e della pianificazione degli Sprint (Issue #link("https://github.com/Gruppo-Akme/Documentazione/issues/43")[\#43]);
- avvio dell'*Analisi dei Requisiti*, fungendo da palestra formativa per la formalizzazione dei casi d'uso da approfondire poi con Ergon (Issue #link("https://github.com/Gruppo-Akme/Documentazione/issues/52")[\#52]);
- aggiornamento del sito web di riferimento della repository automatizzata per il passaggio alla fase RTB, rendendo disponibili i nuovi documenti e oscurando quelli obsoleti della candidatura (Issue #link("https://github.com/Gruppo-Akme/Documentazione/issues/44")[\#44]), oltre alla stesura e verifica dei verbali interni (Issue #link("https://github.com/Gruppo-Akme/Documentazione/issues/42")[\#42] e #link("https://github.com/Gruppo-Akme/Documentazione/issues/53")[\#53]).

==== Diagramma di Gantt preventivo — Sprint 1
Di seguito viene riportata la pianificazione temporale delle attività previste lungo le due settimane dello Sprint 1 (dal 10/11/2026 al 24/11/2026):

#gantt-sprint(
  "Diagramma di Gantt Preventivo — Sprint 1 (10/11/2026 – 24/11/2026)",
  ("10/11", "11/11", "12/11", "13/11", "14/11", "15/11", "16/11", "17/11", "18/11", "19/11", "20/11", "21/11", "22/11", "23/11", "24/11"),
  (
    ("Contatto Ergon e org. colloquio (#45)", 1, 4, rgb("#9013FE")),
    ("Studio tech C7 e diagrammi casi d'uso", 1, 5, rgb("#B8E986")),
    ("Stesura verbale interno 10/11 (#42)", 1, 4, rgb("#B8E986")),
    ("Stesura verbale interno 17/11 (#53)", 8, 11, rgb("#B8E986")),
    ("Prima stesura Piano di Qualifica (#56)", 1, 8, rgb("#B8E986")),
    ("Prima stesura Norme di Progetto (#32)", 2, 12, rgb("#B8E986")),
    ("Prima stesura Piano di Progetto (#43)", 2, 12, rgb("#B8E986")),
    ("Avvio Analisi dei Requisiti (#52)", 5, 13, rgb("#B8E986")),
    ("Aggiornamento sito passaggio RTB (#44)", 3, 8, rgb("#50E3C2")),
    ("Riunione intermedia di allineamento", 8, 8, rgb("#9013FE")),
    ("Verifica documenti e chiusura Sprint (#54)", 11, 15, rgb("#50E3C2")),
  )
)

==== Rischi attesi
Per questo primo periodo di lavoro si ritengono particolarmente rilevanti i seguenti rischi:
- *RO1 (Sottostima o sovrastima dell'impegno orario)*: trattandosi del primo Sprint operativo della fase RTB, la taratura delle ore produttive necessarie per lo studio delle tecnologie e l'impostazione dei nuovi documenti può presentare margini di incertezza;
- *RO2 (Ambiguità nell'interpretazione dei requisiti)*: la formalizzazione iniziale dei casi d'uso nell'Analisi dei Requisiti richiede un confronto diretto con Ergon Informatica S.r.l. per chiarire le aspettative progettuali prima di consolidare le specifiche;
- *RP1 (Impegni universitari)*: la preparazione individuale delle tecnologie di capitolato e la stesura dei documenti devono conciliarsi con gli impegni accademici paralleli dei singoli membri del team;
- *RP3 (Incomprensioni operative)*: l'adozione di un flusso di lavoro prevalentemente asincrono per la redazione simultanea di più documenti in Typst richiede il rigoroso rispetto delle nuove convenzioni sulle Norme di Progetto per evitare sovrapposizioni sui file e difformità nei registri delle modifiche.

==== Preventivo
Come stabilito durante la riunione di pianificazione del 10/11/2026, per lo Sprint 1 i ruoli sono stati assegnati concentrando le risorse sulle figure di *Responsabile* (Davide Loparco), *Analista* (Pietro Giulio Bassi, Roberto Piovesan, Mattia Cadamuro) e *Verificatore* (Marco Giacon, DaXin Chen). Nessuna ora è allocata ai ruoli di Amministratore, Progettista e Programmatore, in quanto l'impegno del periodo è interamente rivolto all'impostazione documentale, allo studio preliminare e al coordinamento con il proponente.

#table(
  columns: (28%, 10%, 10%, 10%, 10%, 11%, 10%, 11%),
  align: (left, center, center, center, center, center, center, center),
  table.header([*Componente*], [*Resp.*], [*Amm.*], [*Anal.*], [*Prog.*], [*Progr.*], [*Verif.*], [*Totale*]),
  [Pietro Giulio Bassi], [—], [—], [5], [—], [—], [—], [5],
  [Roberto Piovesan], [—], [—], [5], [—], [—], [—], [5],
  [Marco Giacon], [—], [—], [—], [—], [—], [5], [5],
  [DaXin Chen], [—], [—], [—], [—], [—], [5], [5],
  [Mattia Cadamuro], [—], [—], [5], [—], [—], [—], [5],
  [Davide Loparco], [5], [—], [—], [—], [—], [—], [5],
  [*Totale Ore*], [*5*], [*0*], [*15*], [*0*], [*0*], [*10*], [*30*],
)

Il costo totale preventivato per lo Sprint 1 ammonta a *675,00 €*, così ripartito per ruolo:
- *Responsabile*: 5 ore × 30,00 €/h = 150,00 €
- *Amministratore*: 0 ore × 20,00 €/h = 0,00 €
- *Analista*: 15 ore × 25,00 €/h = 375,00 €
- *Progettista*: 0 ore × 25,00 €/h = 0,00 €
- *Programmatore*: 0 ore × 15,00 €/h = 0,00 €
- *Verificatore*: 10 ore × 15,00 €/h = 150,00 €

===== Grafico della Suddivisione Oraria Preventiva per Ruolo — Sprint 1
Di seguito viene illustrata la distribuzione visiva delle ore preventivate per lo Sprint 1 ($30h$ complessive):

#align(center)[
  #block(
    fill: rgb("#f8f9fa"),
    inset: 14pt,
    radius: 6pt,
    stroke: 0.5pt + luma(200),
    [
      #grid(
        columns: (1fr, auto),
        align: (left, right),
        [*Distribuzione Ore Ruoli (Preventivo) — Sprint 1*], [*Totale: 100%*]
      )
      #v(6pt)
      #stack(
        dir: ltr,
        rect(width: 50.0%, height: 12pt, fill: rgb("#B8E986")), // Analista (15h)
        rect(width: 33.3%, height: 12pt, fill: rgb("#50E3C2")), // Verificatore (10h)
        rect(width: 16.7%, height: 12pt, fill: rgb("#9013FE")), // Responsabile (5h)
      )
      #v(10pt)
      #grid(
        columns: (1fr, 1fr),
        gutter: 15pt,
        [
          #align(left)[
            #box(square(size: 8pt, fill: rgb("#B8E986"))) *Analista:* 15h (50.0%) \
            #box(square(size: 8pt, fill: rgb("#50E3C2"))) *Verificatore:* 10h (33.3%) \
            #box(square(size: 8pt, fill: rgb("#9013FE"))) *Responsabile:* 5h (16.7%)
          ]
        ],
        [
          #align(left)[
            #box(square(size: 8pt, fill: rgb("#BD10E0"))) *Amministratore:* 0h (0.0%) \
            #box(square(size: 8pt, fill: rgb("#F5A623"))) *Progettista:* 0h (0.0%) \
            #box(square(size: 8pt, fill: rgb("#4A90E2"))) *Programmatore:* 0h (0.0%)
          ]
        ]
      )
    ]
  )
]

===== Grafico della Distribuzione dei Costi Preventivi — Sprint 1
Di seguito viene illustrata la ripartizione percentuale dei costi preventivati per lo Sprint 1 ($675,00€$ complessivi):

#align(center)[
  #block(
    fill: rgb("#f8f9fa"),
    inset: 14pt,
    radius: 6pt,
    stroke: 0.5pt + luma(200),
    [
      #grid(
        columns: (1fr, auto),
        align: (left, right),
        [*Distribuzione Costi per Ruolo (Preventivo) — Sprint 1*], [*Totale: 100%*]
      )
      #v(6pt)
      #stack(
        dir: ltr,
        rect(width: 55.6%, height: 12pt, fill: rgb("#B8E986")), // Analista (375,00 €)
        rect(width: 22.2%, height: 12pt, fill: rgb("#9013FE")), // Responsabile (150,00 €)
        rect(width: 22.2%, height: 12pt, fill: rgb("#50E3C2")), // Verificatore (150,00 €)
      )
      #v(10pt)
      #grid(
        columns: (1fr, 1fr),
        gutter: 15pt,
        [
          #align(left)[
            #box(square(size: 8pt, fill: rgb("#B8E986"))) *Analista:* 375,00 € (55.6%) \
            #box(square(size: 8pt, fill: rgb("#9013FE"))) *Responsabile:* 150,00 € (22.2%) \
            #box(square(size: 8pt, fill: rgb("#50E3C2"))) *Verificatore:* 150,00 € (22.2%)
          ]
        ],
        [
          #align(left)[
            #box(square(size: 8pt, fill: rgb("#BD10E0"))) *Amministratore:* 0,00 € (0.0%) \
            #box(square(size: 8pt, fill: rgb("#F5A623"))) *Progettista:* 0,00 € (0.0%) \
            #box(square(size: 8pt, fill: rgb("#4A90E2"))) *Programmatore:* 0,00 € (0.0%)
          ]
        ]
      )
    ]
  )
]

==== Consuntivo di periodo
Al termine dello Sprint 1, il gruppo ha completato le prime stesure dei documenti fondamentali (*Norme di Progetto*, *Piano di Qualifica*, *Piano di Progetto* e *Analisi dei Requisiti*), aggiornato il sito web per il passaggio alla fase RTB e avviato i contatti con *Ergon Informatica S.r.l.* fissando il primo colloquio tecnico.

===== Diagramma di Gantt consuntivo — Sprint 1
Si riporta il Diagramma di Gantt consuntivo che riflette l'andamento temporale effettivo delle attività. Rispetto alla previsione iniziale, si osservano lievi variazioni di durata dovute alla redistribuzione dello studio tecnico e al posticipo di alcune attività di verifica verso la chiusura del periodo:

#gantt-sprint(
  "Diagramma di Gantt Consuntivo — Sprint 1 (10/11/2026 – 24/11/2026)",
  ("10/11", "11/11", "12/11", "13/11", "14/11", "15/11", "16/11", "17/11", "18/11", "19/11", "20/11", "21/11", "22/11", "23/11", "24/11"),
  (
    ("Contatto Ergon e org. colloquio (#45)", 1, 5, rgb("#9013FE")),
    ("Studio tech C7 e diagrammi casi d'uso", 1, 6, rgb("#B8E986")),
    ("Stesura verbale interno 10/11 (#42)", 1, 3, rgb("#B8E986")),
    ("Stesura verbale interno 17/11 (#53)", 8, 10, rgb("#B8E986")),
    ("Prima stesura Piano di Qualifica (#56)", 2, 9, rgb("#B8E986")),
    ("Prima stesura Norme di Progetto (#32)", 2, 13, rgb("#B8E986")),
    ("Prima stesura Piano di Progetto (#43)", 2, 12, rgb("#B8E986")),
    ("Avvio Analisi dei Requisiti (#52)", 6, 14, rgb("#B8E986")),
    ("Aggiornamento sito passaggio RTB (#44)", 3, 7, rgb("#50E3C2")),
    ("Riunione intermedia di allineamento", 8, 8, rgb("#9013FE")),
    ("Verifica documenti e chiusura Sprint (#54)", 12, 15, rgb("#50E3C2")),
  )
)

Il monte ore totale effettivamente erogato dal gruppo è risultato pari a *30 ore*, in linea con la previsione complessiva ma con una lieve riallocazione interna tra i ruoli:
- il ruolo di *Verificatore* ha impiegato complessivamente *6 ore* (-4 ore rispetto al preventivo), a causa della ridotta mole di artefatti stabili pronti per la verifica nella prima settimana;
- il ruolo di *Analista* ha richiesto *18 ore* (+3 ore rispetto al preventivo), necessarie per approfondire la struttura dell'Analisi dei Requisiti e del Piano di Qualifica;
- il ruolo di *Responsabile* ha impiegato *6 ore* (+1 ora rispetto al preventivo), dovute al coordinamento aggiuntivo per l'organizzazione del colloquio con il proponente e la definizione delle procedure interne.

Per preservare l'equilibrio individuale e rispettare i vincoli complessivi del progetto, le ore in eccesso e in difetto sono state bilanciate tra i membri del team come dettagliato nella tabella seguente (tra parentesi sono indicati gli scostamenti rispetto al preventivo):

#table(
  columns: (28%, 10%, 10%, 10%, 10%, 11%, 10%, 11%),
  align: (left, center, center, center, center, center, center, center),
  table.header([*Componente*], [*Resp.*], [*Amm.*], [*Anal.*], [*Prog.*], [*Progr.*], [*Verif.*], [*Totale*]),
  [Pietro Giulio Bassi], [—], [—], [6 (+1)], [—], [—], [—], [6 (+1)],
  [Roberto Piovesan], [—], [—], [6 (+1)], [—], [—], [—], [6 (+1)],
  [Marco Giacon], [—], [—], [—], [—], [—], [3 (-2)], [3 (-2)],
  [DaXin Chen], [—], [—], [—], [—], [—], [3 (-2)], [3 (-2)],
  [Mattia Cadamuro], [—], [—], [6 (+1)], [—], [—], [—], [6 (+1)],
  [Davide Loparco], [6 (+1)], [—], [—], [—], [—], [—], [6 (+1)],
  [*Totale Ore*], [*6 (+1)*], [*0*], [*18 (+3)*], [*0*], [*0*], [*6 (-4)*], [*30 (0)*],
)

Il costo totale consuntivato per lo Sprint 1 ammonta a *720,00 €* (+45,00 € rispetto ai 675,00 € preventivati, a fronte del medesimo monte ore complessivo di 30 ore), così ripartito per ruolo:
- *Responsabile*: 6 ore × 30,00 €/h = 180,00 € (+30,00 €)
- *Amministratore*: 0 ore × 20,00 €/h = 0,00 € (0,00 €)
- *Analista*: 18 ore × 25,00 €/h = 450,00 € (+75,00 €)
- *Progettista*: 0 ore × 25,00 €/h = 0,00 € (0,00 €)
- *Programmatore*: 0 ore × 15,00 €/h = 0,00 € (0,00 €)
- *Verificatore*: 6 ore × 15,00 €/h = 90,00 € (-60,00 €)

===== Grafico della Suddivisione Oraria Effettiva per Ruolo — Sprint 1
Di seguito viene illustrata la distribuzione visiva delle ore effettivamente consuntivate nello Sprint 1 ($30h$ complessive):

#align(center)[
  #block(
    fill: rgb("#f8f9fa"),
    inset: 14pt,
    radius: 6pt,
    stroke: 0.5pt + luma(200),
    [
      #grid(
        columns: (1fr, auto),
        align: (left, right),
        [*Distribuzione Ore Ruoli (Consuntivo) — Sprint 1*], [*Totale: 100%*]
      )
      #v(6pt)
      #stack(
        dir: ltr,
        rect(width: 60.0%, height: 12pt, fill: rgb("#B8E986")), // Analista (18h)
        rect(width: 20.0%, height: 12pt, fill: rgb("#9013FE")), // Responsabile (6h)
        rect(width: 20.0%, height: 12pt, fill: rgb("#50E3C2")), // Verificatore (6h)
      )
      #v(10pt)
      #grid(
        columns: (1fr, 1fr),
        gutter: 15pt,
        [
          #align(left)[
            #box(square(size: 8pt, fill: rgb("#B8E986"))) *Analista:* 18h (60.0%) \
            #box(square(size: 8pt, fill: rgb("#9013FE"))) *Responsabile:* 6h (20.0%) \
            #box(square(size: 8pt, fill: rgb("#50E3C2"))) *Verificatore:* 6h (20.0%)
          ]
        ],
        [
          #align(left)[
            #box(square(size: 8pt, fill: rgb("#BD10E0"))) *Amministratore:* 0h (0.0%) \
            #box(square(size: 8pt, fill: rgb("#F5A623"))) *Progettista:* 0h (0.0%) \
            #box(square(size: 8pt, fill: rgb("#4A90E2"))) *Programmatore:* 0h (0.0%)
          ]
        ]
      )
    ]
  )
]

===== Grafico della Distribuzione dei Costi Effettivi — Sprint 1
Di seguito viene illustrata la ripartizione percentuale dei costi effettivamente sostenuti nello Sprint 1 ($720,00€$ complessivi):

#align(center)[
  #block(
    fill: rgb("#f8f9fa"),
    inset: 14pt,
    radius: 6pt,
    stroke: 0.5pt + luma(200),
    [
      #grid(
        columns: (1fr, auto),
        align: (left, right),
        [*Distribuzione Costi per Ruolo (Consuntivo) — Sprint 1*], [*Totale: 100%*]
      )
      #v(6pt)
      #stack(
        dir: ltr,
        rect(width: 62.5%, height: 12pt, fill: rgb("#B8E986")), // Analista (450,00 €)
        rect(width: 25.0%, height: 12pt, fill: rgb("#9013FE")), // Responsabile (180,00 €)
        rect(width: 12.5%, height: 12pt, fill: rgb("#50E3C2")), // Verificatore (90,00 €)
      )
      #v(10pt)
      #grid(
        columns: (1fr, 1fr),
        gutter: 15pt,
        [
          #align(left)[
            #box(square(size: 8pt, fill: rgb("#B8E986"))) *Analista:* 450,00 € (62.5%) \
            #box(square(size: 8pt, fill: rgb("#9013FE"))) *Responsabile:* 180,00 € (25.0%) \
            #box(square(size: 8pt, fill: rgb("#50E3C2"))) *Verificatore:* 90,00 € (12.5%)
          ]
        ],
        [
          #align(left)[
            #box(square(size: 8pt, fill: rgb("#BD10E0"))) *Amministratore:* 0,00 € (0.0%) \
            #box(square(size: 8pt, fill: rgb("#F5A623"))) *Progettista:* 0,00 € (0.0%) \
            #box(square(size: 8pt, fill: rgb("#4A90E2"))) *Programmatore:* 0,00 € (0.0%)
          ]
        ]
      )
    ]
  )
]

==== Retrospettiva
Il gruppo ha svolto la *Sprint Retrospective* in data 24/11/2026 (come attestato dal relativo #link("https://gruppo-akme.github.io/Documentazione/output/RTB/Verbali%20Interni/2026-11-24.pdf")[verbale interno]), analizzando gli obiettivi raggiunti, le criticità incontrate e l'impiego effettivo del tempo.

*Obiettivi raggiunti*: tutte le prime stesure dei documenti RTB (*Norme di Progetto*, *Piano di Qualifica*, *Piano di Progetto* e *Analisi dei Requisiti*) sono state avviate secondo le scadenze, il sito web è stato aggiornato per la nuova fase e il colloquio con *Ergon Informatica S.r.l.* è stato pianificato senza ritardi.

*Criticità emerse*:
- *Ambiguità e sottoutilizzo del ruolo di Verificatore*: la scarsa quantità di artefatti maturi nella prima settimana e la definizione ancora imprecisa dei compiti di verifica hanno comportato un impiego di 6 ore contro le 10 preventivate;
- *Incertezze operative sul ruolo di Responsabile e sul flusso Git*: sono emersi dubbi sulla gestione dei rilasci ufficiali (`x.0.0`), sull'aggiornamento del registro delle modifiche e sulla corrispondenza tra _merge_ dei branch e chiusura delle issue.

==== Misure correttive e aggiornamento dell'analisi dei rischi
A valle della retrospettiva, si valuta l'occorrenza dei rischi attesi e si definiscono le conseguenti azioni correttive:
- *RO1 (Sottostima o sovrastima dell'impegno orario)* — *Occorso (impatto basso)*: lo scostamento interno (-4 ore Verificatore, +3 Analista, +1 Responsabile) è stato assorbito mantenendo invariato il monte ore totale di 30 ore;
- *RP3 (Incomprensioni operative)* — *Occorso (impatto basso)*: i dubbi procedurali sui ruoli e sul workflow Git sono stati risolti nella riunione del 24/11/2026;
- *RO2 (Ambiguità nell'interpretazione dei requisiti)* — *Non occorso*: l'impostazione esplorativa dell'Analisi dei Requisiti ha proceduto senza blocchi in attesa del confronto con Ergon;
- *RP1 (Impegni universitari)* — *Non occorso*: nessun ritardo registrato per impegni accademici.

*Misure correttive deliberate*:
- formalizzazione nelle *Norme di Progetto* della responsabilità del Verificatore sull'aggiornamento diretto della propria colonna nel registro delle modifiche;
- attribuzione esclusiva al Responsabile dell'apertura/chiusura di ogni Sprint e dell'approvazione finale (con firma) dei rilasci ufficiali (`x.0.0`);
- adozione di una procedura uniforme di tracciamento tra *Pull Request*, *merge* su branch documentali e chiusura delle *GitHub Issues*.

==== Miglioramento della pianificazione futura
- *Pianificazione a breve termine (Sprint 2)*: ricalibrazione delle ore assegnate al ruolo di Verificatore (ridotte da 10 a 6 ore con un solo verificatore dedicato) a favore del potenziamento del team di Analisti (4 componenti, 22 ore) per accelerare la stesura sistematica dei casi d'uso a valle del colloquio con Ergon;
- *Pianificazione a lungo termine*: il rispetto delle 30 ore complessive conferma la sostenibilità della milestone RTB; i lievi saldi negativi individuali sul ruolo di Analista verranno riassorbiti orizzontalmente nelle iterazioni successive preservando il vincolo di 93 ore pro capite.

==== Preventivo a finire

===== Aggiornamento ore rimanenti
Sottraendo le ore effettivamente erogate nello Sprint 1 dal monte ore totale di progetto (558 ore), si ottiene il prospetto aggiornato delle ore rimanenti per ciascun componente e ruolo:

#table(
  columns: (28%, 10%, 10%, 10%, 10%, 11%, 10%, 11%),
  align: (left, center, center, center, center, center, center, center),
  table.header([*Componente*], [*Resp.*], [*Amm.*], [*Anal.*], [*Prog.*], [*Progr.*], [*Verif.*], [*Totale*]),
  [Pietro Giulio Bassi], [13], [7], [-1 (-6)], [20], [19], [29], [87],
  [Roberto Piovesan], [7], [8], [-1 (-6)], [25], [30], [18], [87],
  [Marco Giacon], [9], [14], [10], [14], [36], [7 (-3)], [90],
  [DaXin Chen], [12], [3], [10], [11], [33], [21 (-3)], [90],
  [Mattia Cadamuro], [15], [11], [3 (-6)], [10], [28], [20], [87],
  [Davide Loparco], [2 (-6)], [9], [10], [25], [28], [13], [87],
  [*Totale Ore Rimanenti*], [*58*], [*52*], [*31*], [*105*], [*174*], [*108*], [*528*],
)

*(Nota: i valori negativi individuali sul ruolo di Analista per Pietro Giulio Bassi e Roberto Piovesan riflettono l'anticipo delle ore di analisi nella fase RTB; tali scostamenti verranno compensati orizzontalmente nelle iterazioni successive riducendo le ore loro allocate su altri ruoli, mantenendo invariato il totale individuale di 93 ore).*

===== Aggiornamento costi
In base alle ore residue calcolate al termine dello Sprint 1, il budget rimanente per il completamento del progetto ammonta a *10.410,00 €*, così ripartito per ruolo:

#table(
  columns: (34%, 22%, 22%, 22%),
  align: (left, center, center, right),
  table.header([*Ruolo*], [*Ore Rimanenti*], [*Costo Orario*], [*Costo Rimanente*]),
  [Responsabile], [58 (-6)], [30,00 €/h], [1.740,00 € (-180,00 €)],
  [Amministratore], [52 (0)], [20,00 €/h], [1.040,00 € (0,00 €)],
  [Analista], [31 (-18)], [25,00 €/h], [775,00 € (-450,00 €)],
  [Progettista], [105 (0)], [25,00 €/h], [2.625,00 € (0,00 €)],
  [Programmatore], [174 (0)], [15,00 €/h], [2.610,00 € (0,00 €)],
  [Verificatore], [108 (-6)], [15,00 €/h], [1.620,00 € (-90,00 €)],
  [*Totale Rimanente*], [*528 (-30)*], [—], [*10.410,00 € (-720,00 €)*],
)

=== Sprint 2

==== Informazioni generali e attività da svolgere
#table(
  columns: (35%, 65%),
  align: (left, left),
  [*Data di inizio*], [25/11/2026],
  [*Data di fine prevista*], [09/12/2026],
  [*Data di fine reale*], [09/12/2026],
  [*Giorni di ritardo*], [0],
)

Il secondo Sprint della fase di *Requirements and Technology Baseline* è stato inaugurato a valle della riunione interna del 24/11/2026. Dopo aver impostato l'ossatura dei principali documenti di progetto durante la prima iterazione, il team concentra ora le proprie risorse sull'approfondimento funzionale del sistema, dedicandosi in modo particolare allo studio e alla modellazione dei casi d'uso della piattaforma *SmartDashboard*.

Un passaggio centrale dell'iterazione è rappresentato dall'incontro di allineamento con i referenti di *Ergon Informatica S.r.l.*, fissato per il *01/12/2026* (seguito da una riunione interna di analisi alle ore 18:00): l'obiettivo del gruppo è presentare una prima base strutturata di casi d'uso per validare le scelte interpretative e direzionare con precisione il lavoro nella seconda metà dello Sprint.

Nel dettaglio, le attività pianificate per lo Sprint 2 sono:
- chiusura formale dello Sprint 1 nel Piano di Progetto con rendicontazione del consuntivo, della retrospettiva e del preventivo a finire (Issue #link("https://github.com/Gruppo-Akme/Documentazione/issues/54")[\#54]);
- stesura e verifica del verbale interno della riunione del 24/11/2026 (Issue #link("https://github.com/Gruppo-Akme/Documentazione/issues/59")[\#59]);
- impostazione della pianificazione e del preventivo per lo Sprint 2 all'interno del Piano di Progetto (Issue #link("https://github.com/Gruppo-Akme/Documentazione/issues/60")[\#60]);
- aggiornamento delle *Norme di Progetto* per formalizzare le nuove regole organizzative emerse in retrospettiva riguardanti le responsabilità del Responsabile (gestione aperture/chiusure Sprint e approvazione rilasci `x.0.0`, Issue #link("https://github.com/Gruppo-Akme/Documentazione/issues/61")[\#61]) e del Verificatore (aggiornamento diretto dei registri delle modifiche, Issue #link("https://github.com/Gruppo-Akme/Documentazione/issues/62")[\#62]);
- individuazione e formalizzazione sistematica dei casi d'uso nell'*Analisi dei Requisiti*:
  - casi d'uso per il ruolo di utente _viewer_ (Issue #link("https://github.com/Gruppo-Akme/Documentazione/issues/64")[\#64]);
  - casi d'uso per gli utenti con permessi di modifica della dashboard#super[G] (Issue #link("https://github.com/Gruppo-Akme/Documentazione/issues/65")[\#65]);
  - casi d'uso da 40 a 60 per il ruolo di Creatore (Issue #link("https://github.com/Gruppo-Akme/Documentazione/issues/69")[\#69]);
  - casi d'uso da 61 a 80 per il Sistema Web App (Issue #link("https://github.com/Gruppo-Akme/Documentazione/issues/70")[\#70]);
  - casi d'uso da 81 a 100 (Issue #link("https://github.com/Gruppo-Akme/Documentazione/issues/71")[\#71]);
  - casi d'uso da 101 a 125 (Issue #link("https://github.com/Gruppo-Akme/Documentazione/issues/72")[\#72]);
  - casi d'uso da 126 a 152 (Issue #link("https://github.com/Gruppo-Akme/Documentazione/issues/63")[\#63]);
- svolgimento del colloquio tecnico con Ergon Informatica S.r.l. del 01/12/2026 e della successiva riunione interna di allineamento, con stesura del verbale esterno (Issue #link("https://github.com/Gruppo-Akme/Documentazione/issues/77")[\#77]), del verbale interno (Issue #link("https://github.com/Gruppo-Akme/Documentazione/issues/75")[\#75]) e aggiornamento finale del Piano di Progetto per la chiusura dello Sprint 2 (Issue #link("https://github.com/Gruppo-Akme/Documentazione/issues/73")[\#73]).

==== Diagramma di Gantt preventivo — Sprint 2
Di seguito viene riportata la pianificazione temporale delle attività previste lungo le due settimane dello Sprint 2 (dal 25/11/2026 al 09/12/2026):

#gantt-sprint(
  "Diagramma di Gantt Preventivo — Sprint 2 (25/11/2026 – 09/12/2026)",
  ("25/11", "26/11", "27/11", "28/11", "29/11", "30/11", "01/12", "02/12", "03/12", "04/12", "05/12", "06/12", "07/12", "08/12", "09/12"),
  (
    ("Stesura verbale interno 24/11 (#59)", 1, 1, rgb("#B8E986")),
    ("Chiusura Sprint 1 nel PdP (#54)", 1, 3, rgb("#B8E986")),
    ("Stesura inizio Sprint 2 nel PdP (#60)", 3, 6, rgb("#9013FE")),
    ("Agg. Norme di Progetto: Resp. e Verif. (#61, #62)", 2, 14, rgb("#B8E986")),
    ("Individuazione UC Utente Viewer (#64)", 2, 7, rgb("#B8E986")),
    ("Individuazione UC Modifica Dashboard#super[G] (#65)", 2, 7, rgb("#B8E986")),
    ("Individuazione UC 40-60 Creatore (#69)", 2, 14, rgb("#B8E986")),
    ("Incontro tecnico con Ergon (01/12)", 7, 7, rgb("#9013FE")),
    ("Riunione interna post-colloquio (01/12)", 7, 7, rgb("#9013FE")),
    ("Stesura verbale interno 01/12 (#75)", 8, 10, rgb("#B8E986")),
    ("Stesura verbale esterno 01/12 (#77)", 8, 10, rgb("#B8E986")),
    ("Individuazione UC 61-80 Web App (#70)", 8, 14, rgb("#B8E986")),
    ("Individuazione UC 81-100 (#71)", 8, 14, rgb("#B8E986")),
    ("Individuazione UC 101-125 (#72)", 8, 14, rgb("#B8E986")),
    ("Individuazione UC 126-152 (#63)", 8, 14, rgb("#B8E986")),
    ("Verifica documenti e chiusura Sprint 2 (#73)", 11, 15, rgb("#50E3C2")),
  )
)

==== Rischi attesi
Per questa seconda iterazione si evidenziano i seguenti fattori di rischio specifici:
- *RO2 (Ambiguità nell'interpretazione dei requisiti di capitolato)*: entrando nel merito della modellazione dei casi d'uso per i diversi profili utente e per l'interazione con l'assistente AI, potrebbero emergere dubbi sull'esatto perimetro funzionale atteso da Ergon Informatica S.r.l., rendendo fondamentale il confronto del 01/12/2026 per evitare rilavorazioni;
- *RO3 (Assegnazione non ottimale delle risorse nel team)*: la concentrazione di quattro membri sul ruolo di Analista e di un solo membro sul ruolo di Verificatore richiede una sincronizzazione costante affinché la produzione dei casi d'uso nella seconda settimana non generi un collo di bottiglia in fase di revisione finale;
- *RO1 (Sottostima o sovrastima dell'impegno orario)*: l'approfondimento puntuale dei flussi principali e alternativi dei casi d'uso potrebbe richiedere un impegno analitico superiore alle ore preventivate qualora dall'incontro con il proponente emergano scenari più articolati del previsto;
- *RP1 (Impegni universitari e sessioni d'esame)*: l'avvicinarsi delle prove intermedie e delle scadenze didattiche degli altri insegnamenti potrebbe ridurre la disponibilità per sessioni sincrone di brainstorming, rendendo necessaria una chiara ripartizione asincrona delle task.

==== Preventivo
In accordo con la rotazione bisettimanale dei ruoli deliberata nella riunione del 24/11/2026, per lo Sprint 2 l'impegno complessivo è stato incrementato a *32 ore produttive*, così suddivise:
- *Responsabile* (Pietro Giulio Bassi): *4 ore* dedicate al coordinamento dello Sprint, all'organizzazione dell'incontro con Ergon e alla supervisione dei rilasci;
- *Analista* (DaXin Chen, Davide Loparco, Marco Giacon, Roberto Piovesan): *22 ore* complessive (6 ore per DaXin Chen, Davide Loparco e Marco Giacon; 4 ore per Roberto Piovesan) focalizzate sull'individuazione e stesura dei casi d'uso e sull'aggiornamento normativo;
- *Verificatore* (Mattia Cadamuro): *6 ore* dedicate alla revisione sistematica dei verbali, dei nuovi casi d'uso e degli aggiornamenti documentali, calibrate sulla base dell'esperienza maturata nello Sprint 1.

Nessuna ora è ancora allocata ai ruoli di Amministratore, Progettista e Programmatore, poiché le attività rimangono focalizzate sull'analisi funzionale e sul consolidamento normativo.

#table(
  columns: (28%, 10%, 10%, 10%, 10%, 11%, 10%, 11%),
  align: (left, center, center, center, center, center, center, center),
  table.header([*Componente*], [*Resp.*], [*Amm.*], [*Anal.*], [*Prog.*], [*Progr.*], [*Verif.*], [*Totale*]),
  [Pietro Giulio Bassi], [4], [—], [—], [—], [—], [—], [4],
  [Roberto Piovesan], [—], [—], [4], [—], [—], [—], [4],
  [Marco Giacon], [—], [—], [6], [—], [—], [—], [6],
  [DaXin Chen], [—], [—], [6], [—], [—], [—], [6],
  [Mattia Cadamuro], [—], [—], [—], [—], [—], [6], [6],
  [Davide Loparco], [—], [—], [6], [—], [—], [—], [6],
  [*Totale Ore*], [*4*], [*0*], [*22*], [*0*], [*0*], [*6*], [*32*],
)

Il costo totale preventivato per lo Sprint 2 ammonta a *760,00 €*, così ripartito per ruolo:
- *Responsabile*: 4 ore × 30,00 €/h = 120,00 €
- *Amministratore*: 0 ore × 20,00 €/h = 0,00 €
- *Analista*: 22 ore × 25,00 €/h = 550,00 €
- *Progettista*: 0 ore × 25,00 €/h = 0,00 €
- *Programmatore*: 0 ore × 15,00 €/h = 0,00 €
- *Verificatore*: 6 ore × 15,00 €/h = 90,00 €

===== Grafico della Suddivisione Oraria Preventiva per Ruolo — Sprint 2
Di seguito viene illustrata la distribuzione visiva delle ore preventivate per lo Sprint 2 ($32h$ complessive):

#align(center)[
  #block(
    fill: rgb("#f8f9fa"),
    inset: 14pt,
    radius: 6pt,
    stroke: 0.5pt + luma(200),
    [
      #grid(
        columns: (1fr, auto),
        align: (left, right),
        [*Distribuzione Ore Ruoli (Preventivo) — Sprint 2*], [*Totale: 100%*]
      )
      #v(6pt)
      #stack(
        dir: ltr,
        rect(width: 68.75%, height: 12pt, fill: rgb("#B8E986")), // Analista (22h)
        rect(width: 18.75%, height: 12pt, fill: rgb("#50E3C2")), // Verificatore (6h)
        rect(width: 12.50%, height: 12pt, fill: rgb("#9013FE")), // Responsabile (4h)
      )
      #v(10pt)
      #grid(
        columns: (1fr, 1fr),
        gutter: 15pt,
        [
          #align(left)[
            #box(square(size: 8pt, fill: rgb("#B8E986"))) *Analista:* 22h (68.75%) \
            #box(square(size: 8pt, fill: rgb("#50E3C2"))) *Verificatore:* 6h (18.75%) \
            #box(square(size: 8pt, fill: rgb("#9013FE"))) *Responsabile:* 4h (12.50%)
          ]
        ],
        [
          #align(left)[
            #box(square(size: 8pt, fill: rgb("#BD10E0"))) *Amministratore:* 0h (0.0%) \
            #box(square(size: 8pt, fill: rgb("#F5A623"))) *Progettista:* 0h (0.0%) \
            #box(square(size: 8pt, fill: rgb("#4A90E2"))) *Programmatore:* 0h (0.0%)
          ]
        ]
      )
    ]
  )
]

===== Grafico della Distribuzione dei Costi Preventivi — Sprint 2
Di seguito viene illustrata la ripartizione percentuale dei costi preventivati per lo Sprint 2 ($760,00€$ complessivi):

#align(center)[
  #block(
    fill: rgb("#f8f9fa"),
    inset: 14pt,
    radius: 6pt,
    stroke: 0.5pt + luma(200),
    [
      #grid(
        columns: (1fr, auto),
        align: (left, right),
        [*Distribuzione Costi per Ruolo (Preventivo) — Sprint 2*], [*Totale: 100%*]
      )
      #v(6pt)
      #stack(
        dir: ltr,
        rect(width: 72.37%, height: 12pt, fill: rgb("#B8E986")), // Analista (550,00 €)
        rect(width: 15.79%, height: 12pt, fill: rgb("#9013FE")), // Responsabile (120,00 €)
        rect(width: 11.84%, height: 12pt, fill: rgb("#50E3C2")), // Verificatore (90,00 €)
      )
      #v(10pt)
      #grid(
        columns: (1fr, 1fr),
        gutter: 15pt,
        [
          #align(left)[
            #box(square(size: 8pt, fill: rgb("#B8E986"))) *Analista:* 550,00 € (72.37%) \
            #box(square(size: 8pt, fill: rgb("#9013FE"))) *Responsabile:* 120,00 € (15.79%) \
            #box(square(size: 8pt, fill: rgb("#50E3C2"))) *Verificatore:* 90,00 € (11.84%)
          ]
        ],
        [
          #align(left)[
            #box(square(size: 8pt, fill: rgb("#BD10E0"))) *Amministratore:* 0,00 € (0.0%) \
            #box(square(size: 8pt, fill: rgb("#F5A623"))) *Progettista:* 0,00 € (0.0%) \
            #box(square(size: 8pt, fill: rgb("#4A90E2"))) *Programmatore:* 0,00 € (0.0%)
          ]
        ]
      )
    ]
  )
]

==== Consuntivo di periodo
Al termine dello Sprint 2, il team ha svolto il primo colloquio tecnico con il referente aziendale di *Ergon Informatica S.r.l.* (01/12/2026) ricevendo il dataset di riferimento, ha completato la modellazione modulare di oltre 150 casi d'uso nell'*Analisi dei Requisiti* e ha consolidato gli aggiornamenti alle *Norme di Progetto* e ai verbali del periodo.

===== Diagramma di Gantt consuntivo — Sprint 2
Si riporta il Diagramma di Gantt consuntivo che riflette l'andamento temporale effettivo delle attività. Rispetto alla pianificazione iniziale, si osserva un leggero anticipo nella chiusura dei verbali e delle modifiche alle Norme di Progetto, a fronte di un'estensione fino all'ultimo giorno dello Sprint delle attività di raffinamento dei casi d'uso post-Ergon e della conseguente verifica documentale:

#gantt-sprint(
  "Diagramma di Gantt Consuntivo — Sprint 2 (25/11/2026 – 09/12/2026)",
  ("25/11", "26/11", "27/11", "28/11", "29/11", "30/11", "01/12", "02/12", "03/12", "04/12", "05/12", "06/12", "07/12", "08/12", "09/12"),
  (
    ("Stesura verbale interno 24/11 (#59)", 1, 2, rgb("#B8E986")),
    ("Chiusura Sprint 1 nel PdP (#54)", 1, 5, rgb("#B8E986")),
    ("Stesura inizio Sprint 2 nel PdP (#60)", 3, 6, rgb("#9013FE")),
    ("Agg. Norme di Progetto: Resp. e Verif. (#61, #62)", 2, 12, rgb("#B8E986")),
    ("Individuazione UC Utente Viewer (#64)", 2, 7, rgb("#B8E986")),
    ("Individuazione UC Modifica Dashboard (#65)", 2, 7, rgb("#B8E986")),
    ("Individuazione UC 40-60 Creatore (#69)", 3, 13, rgb("#B8E986")),
    ("Incontro tecnico con Ergon (01/12)", 7, 7, rgb("#9013FE")),
    ("Riunione interna post-colloquio (01/12)", 7, 7, rgb("#9013FE")),
    ("Stesura verbale interno 01/12 (#75)", 8, 10, rgb("#B8E986")),
    ("Stesura verbale esterno 01/12 (#77)", 8, 10, rgb("#B8E986")),
    ("Individuazione UC 61-80 Web App (#70)", 8, 14, rgb("#B8E986")),
    ("Individuazione UC 81-100 (#71)", 8, 14, rgb("#B8E986")),
    ("Individuazione UC 101-125 (#72)", 8, 15, rgb("#B8E986")),
    ("Individuazione UC 126-152 (#63)", 8, 15, rgb("#B8E986")),
    ("Verifica documenti e chiusura Sprint 2 (#73)", 10, 15, rgb("#50E3C2")),
  )
)

Il monte ore totale effettivamente erogato dal gruppo è risultato pari a *32 ore*, perfettamente in linea con il monte ore preventivato, ma con un lieve bilanciamento interno tra ruoli e componenti:
- il ruolo di *Responsabile* ha impiegato *3 ore* (-1 ora rispetto al preventivo), beneficiando della semplificazione organizzativa introdotta da Google Calendar;
- il ruolo di *Analista* ha richiesto complessivamente *21 ore* (-1 ora rispetto al preventivo), con una lieve ridistribuzione tra i quattro incaricati per riflettere il diverso carico dei blocchi di casi d'uso assegnati (Roberto Piovesan ha svolto 1 ora in più per coprire le modifiche alle Norme di Progetto e i range assegnati, mentre Marco Giacon ha impiegato 2 ore in meno);
- il ruolo di *Verificatore* ha impiegato *8 ore* (+2 ore rispetto al preventivo), necessarie per revisionare accuratamente l'intero corpus dei nuovi casi d'uso, i verbali del 24/11 e del 01/12 e gli aggiornamenti al Piano di Progetto e alle Norme di Progetto.

La ripartizione consuntiva delle ore per ciascun componente è dettagliata nella tabella seguente (tra parentesi sono indicati gli scostamenti rispetto al preventivo):

#table(
  columns: (28%, 10%, 10%, 10%, 10%, 11%, 10%, 11%),
  align: (left, center, center, center, center, center, center, center),
  table.header([*Componente*], [*Resp.*], [*Amm.*], [*Anal.*], [*Prog.*], [*Progr.*], [*Verif.*], [*Totale*]),
  [Pietro Giulio Bassi], [3 (-1)], [—], [—], [—], [—], [—], [3 (-1)],
  [Roberto Piovesan], [—], [—], [5 (+1)], [—], [—], [—], [5 (+1)],
  [Marco Giacon], [—], [—], [4 (-2)], [—], [—], [—], [4 (-2)],
  [DaXin Chen], [—], [—], [6 (0)], [—], [—], [—], [6 (0)],
  [Mattia Cadamuro], [—], [—], [—], [—], [—], [8 (+2)], [8 (+2)],
  [Davide Loparco], [—], [—], [6 (0)], [—], [—], [—], [6 (0)],
  [*Totale Ore*], [*3 (-1)*], [*0*], [*21 (-1)*], [*0*], [*0*], [*8 (+2)*], [*32 (0)*],
)

Il costo totale consuntivato per lo Sprint 2 ammonta a *735,00 €* (-25,00 € rispetto ai 760,00 € preventivati, a fronte del medesimo monte ore complessivo di 32 ore), così ripartito per ruolo:
- *Responsabile*: 3 ore × 30,00 €/h = 90,00 € (-30,00 €)
- *Amministratore*: 0 ore × 20,00 €/h = 0,00 € (0,00 €)
- *Analista*: 21 ore × 25,00 €/h = 525,00 € (-25,00 €)
- *Progettista*: 0 ore × 25,00 €/h = 0,00 € (0,00 €)
- *Programmatore*: 0 ore × 15,00 €/h = 0,00 € (0,00 €)
- *Verificatore*: 8 ore × 15,00 €/h = 120,00 € (+30,00 €)

===== Grafico della Suddivisione Oraria Effettiva per Ruolo — Sprint 2
Di seguito viene illustrata la distribuzione visiva delle ore effettivamente consuntivate nello Sprint 2 ($32h$ complessive):

#align(center)[
  #block(
    fill: rgb("#f8f9fa"),
    inset: 14pt,
    radius: 6pt,
    stroke: 0.5pt + luma(200),
    [
      #grid(
        columns: (1fr, auto),
        align: (left, right),
        [*Distribuzione Ore Ruoli (Consuntivo) — Sprint 2*], [*Totale: 100%*]
      )
      #v(6pt)
      #stack(
        dir: ltr,
        rect(width: 65.625%, height: 12pt, fill: rgb("#B8E986")), // Analista (21h)
        rect(width: 25.00%, height: 12pt, fill: rgb("#50E3C2")), // Verificatore (8h)
        rect(width: 9.375%, height: 12pt, fill: rgb("#9013FE")), // Responsabile (3h)
      )
      #v(10pt)
      #grid(
        columns: (1fr, 1fr),
        gutter: 15pt,
        [
          #align(left)[
            #box(square(size: 8pt, fill: rgb("#B8E986"))) *Analista:* 21h (65.63%) \
            #box(square(size: 8pt, fill: rgb("#50E3C2"))) *Verificatore:* 8h (25.00%) \
            #box(square(size: 8pt, fill: rgb("#9013FE"))) *Responsabile:* 3h (9.38%)
          ]
        ],
        [
          #align(left)[
            #box(square(size: 8pt, fill: rgb("#BD10E0"))) *Amministratore:* 0h (0.0%) \
            #box(square(size: 8pt, fill: rgb("#F5A623"))) *Progettista:* 0h (0.0%) \
            #box(square(size: 8pt, fill: rgb("#4A90E2"))) *Programmatore:* 0h (0.0%)
          ]
        ]
      )
    ]
  )
]

===== Grafico della Distribuzione dei Costi Effettivi — Sprint 2
Di seguito viene illustrata la ripartizione percentuale dei costi effettivamente sostenuti nello Sprint 2 ($735,00€$ complessivi):

#align(center)[
  #block(
    fill: rgb("#f8f9fa"),
    inset: 14pt,
    radius: 6pt,
    stroke: 0.5pt + luma(200),
    [
      #grid(
        columns: (1fr, auto),
        align: (left, right),
        [*Distribuzione Costi per Ruolo (Consuntivo) — Sprint 2*], [*Totale: 100%*]
      )
      #v(6pt)
      #stack(
        dir: ltr,
        rect(width: 71.43%, height: 12pt, fill: rgb("#B8E986")), // Analista (525,00 €)
        rect(width: 16.33%, height: 12pt, fill: rgb("#50E3C2")), // Verificatore (120,00 €)
        rect(width: 12.24%, height: 12pt, fill: rgb("#9013FE")), // Responsabile (90,00 €)
      )
      #v(10pt)
      #grid(
        columns: (1fr, 1fr),
        gutter: 15pt,
        [
          #align(left)[
            #box(square(size: 8pt, fill: rgb("#B8E986"))) *Analista:* 525,00 € (71.43%) \
            #box(square(size: 8pt, fill: rgb("#50E3C2"))) *Verificatore:* 120,00 € (16.33%) \
            #box(square(size: 8pt, fill: rgb("#9013FE"))) *Responsabile:* 90,00 € (12.24%)
          ]
        ],
        [
          #align(left)[
            #box(square(size: 8pt, fill: rgb("#BD10E0"))) *Amministratore:* 0,00 € (0.0%) \
            #box(square(size: 8pt, fill: rgb("#F5A623"))) *Progettista:* 0,00 € (0.0%) \
            #box(square(size: 8pt, fill: rgb("#4A90E2"))) *Programmatore:* 0,00 € (0.0%)
          ]
        ]
      )
    ]
  )
]

==== Retrospettiva
Al termine del secondo ciclo di sviluppo, il gruppo si è riunito per valutare gli obiettivi raggiunti, l'efficacia del coordinamento asincrono e l'impatto del primo confronto tecnico con l'azienda proponente.

*Obiettivi raggiunti*: l'incontro del 01/12/2026 con Gianluca Carlesso (*Ergon Informatica S.r.l.*) ha chiarito i dubbi interpretativi principali e portato alla consegna ufficiale del dataset di riferimento; la suddivisione modulare dell'*Analisi dei Requisiti* in macro-aree e range numerici ha permesso ai quattro Analisti di lavorare in parallelo senza conflitti, completando oltre 150 casi d'uso nei tempi previsti.

*Criticità emerse*:
- *Sovraccarico sul singolo Verificatore*: l'elevata mole di casi d'uso prodotta nella seconda settimana ha generato un picco di revisione (+2 ore rispetto alle 6 preventivate) concentrato su una sola persona;
- *Coordinamento asincrono iniziale*: i soli canali di messaggistica si erano rivelati insufficienti a gestire le disponibilità individuali in concomitanza con gli impegni universitari.

==== Misure correttive e aggiornamento dell'analisi dei rischi
Confrontando i rischi preventivati con quanto accaduto nello Sprint 2:
- *RO2 (Ambiguità nell'interpretazione dei requisiti di capitolato)* — *Occorso (impatto medio)*: i rilievi emersi nel colloquio del 01/12/2026 sono stati recepiti nella seconda settimana senza compromettere la scadenza;
- *RO3 (Assegnazione non ottimale delle risorse nel team)* — *Occorso (impatto basso)*: la presenza di un solo Verificatore a fronte di quattro Analisti ha causato un lieve collo di bottiglia finale (+2 ore), assorbito internamente;
- *RO1 (Sottostima o sovrastima dell'impegno orario)* — *Occorso (impatto basso)*: lievi scostamenti individuali compensati entro il totale di 32 ore (-25,00 € di spesa rispetto al preventivo);
- *RP1 (Impegni universitari e sessioni d'esame)* — *Occorso (impatto basso)*: neutralizzato prima che causasse ritardi.

*Misure correttive adottate*:
- introduzione stabile di *Google Calendar* condiviso (deliberata il 01/12/2026) per sincronizzare riunioni, scadenze e disponibilità;
- raddoppio della capacità di verifica per gli Sprint ad alto carico documentale.

==== Miglioramento della pianificazione futura
- *Pianificazione a breve termine (Sprint 3)*: assegnazione di *due Verificatori* (10 ore complessive) per eliminare colli di bottiglia in chiusura e avvio della transizione dai ruoli di pura analisi (ormai prossimi all'esaurimento del budget orario, con sole 10 ore residue) verso i ruoli di *Progettista* e *Programmatore* in vista del PoC#super[G];
- *Pianificazione a lungo termine*: il completamento della prima stesura integrale degli use case e la disponibilità del dataset aziendale consentono di mantenere inalterata la tabella di marcia verso la milestone RTB, anticipando lo studio tecnico del PoC#super[G] nello Sprint 3.

==== Preventivo a finire

===== Aggiornamento ore rimanenti
Sottraendo le ore effettivamente erogate nello Sprint 2 dal monte ore residuo al termine dello Sprint 1 (528 ore, su 558 totali di progetto), si ottiene il prospetto aggiornato delle ore rimanenti per ciascun componente e ruolo:

#table(
  columns: (28%, 10%, 10%, 10%, 10%, 11%, 10%, 11%),
  align: (left, center, center, center, center, center, center, center),
  table.header([*Componente*], [*Resp.*], [*Amm.*], [*Anal.*], [*Prog.*], [*Progr.*], [*Verif.*], [*Totale*]),
  [Pietro Giulio Bassi], [10 (-3)], [7], [-1], [20], [19], [29], [84 (-3)],
  [Roberto Piovesan], [7], [8], [-6 (-5)], [25], [30], [18], [82 (-5)],
  [Marco Giacon], [9], [14], [6 (-4)], [14], [36], [7], [86 (-4)],
  [DaXin Chen], [12], [3], [4 (-6)], [11], [33], [21], [84 (-6)],
  [Mattia Cadamuro], [15], [11], [3], [10], [28], [12 (-8)], [79 (-8)],
  [Davide Loparco], [2], [9], [4 (-6)], [25], [28], [13], [81 (-6)],
  [*Totale Ore Rimanenti*], [*55 (-3)*], [*52 (0)*], [*10 (-21)*], [*105 (0)*], [*174 (0)*], [*100 (-8)*], [*496 (-32)*],
)

*(Nota: i saldi individuali negativi sul ruolo di Analista per Pietro Giulio Bassi e Roberto Piovesan derivano dalla forte concentrazione delle attività di analisi dei requisiti in questa fase RTB; tali scostamenti verranno riassorbiti orizzontalmente nelle iterazioni successive riducendo le ore loro allocate sui ruoli di progettazione e verifica, così da mantenere inalterato il vincolo di 93 ore produttive per ciascun membro).*

===== Aggiornamento costi
In base alle ore residue calcolate al termine dello Sprint 2, il budget rimanente per il completamento del progetto ammonta a *9.675,00 €*, così ripartito per ruolo:

#table(
  columns: (34%, 22%, 22%, 22%),
  align: (left, center, center, right),
  table.header([*Ruolo*], [*Ore Rimanenti*], [*Costo Orario*], [*Costo Rimanente*]),
  [Responsabile], [55 (-3)], [30,00 €/h], [1.650,00 € (-90,00 €)],
  [Amministratore], [52 (0)], [20,00 €/h], [1.040,00 € (0,00 €)],
  [Analista], [10 (-21)], [25,00 €/h], [250,00 € (-525,00 €)],
  [Progettista], [105 (0)], [25,00 €/h], [2.625,00 € (0,00 €)],
  [Programmatore], [174 (0)], [15,00 €/h], [2.610,00 € (0,00 €)],
  [Verificatore], [100 (-8)], [15,00 €/h], [1.500,00 € (-120,00 €)],
  [*Totale Rimanente*], [*496 (-32)*], [—], [*9.675,00 € (-735,00 €)*],
)

=== Sprint 3

==== Informazioni generali e attività da svolgere
#table(
  columns: (35%, 65%),
  align: (left, left),
  [*Data di inizio*], [10/12/2026],
  [*Data di fine prevista*], [23/12/2026],
  [*Data di fine reale*], [23/12/2026],
  [*Giorni di ritardo*], [0],
)

Il terzo Sprint della fase di *Requirements and Technology Baseline* si apre a seguito della riunione interna del 08/12/2026 e del completamento della stesura dei casi d'uso. L'obiettivo centrale dell'iterazione è validare con *Ergon Informatica S.r.l.* la seconda parte finale dei casi d'uso durante l'incontro fissato per il *15/12/2026 alle ore 17:00*, recepire tempestivamente eventuali correzioni o integrazioni nell'*Analisi dei Requisiti*, far avanzare la documentazione di supporto (*Norme di Progetto* e *Piano di Qualifica*) e avviare lo studio individuale delle tecnologie in preparazione alla fase di *Proof of Concept* (PoC#super[G]).

Nel dettaglio, le attività pianificate per lo Sprint 3 sono:
- chiusura formale dello Sprint 2 nel Piano di Progetto (rendicontazione del consuntivo, della retrospettiva e del preventivo a finire) e stesura della pianificazione dello Sprint 3 (Issue #link("https://github.com/Gruppo-Akme/Documentazione/issues/84")[\#84]);
- stesura del verbale interno relativo alla riunione del 08/12/2026 (Issue #link("https://github.com/Gruppo-Akme/Documentazione/issues/87")[\#87]);
- organizzazione e preparazione della riunione esterna del 15/12/2026 alle ore 17:00 con il proponente per l'esposizione e il confronto sulla seconda parte finale degli use case (Issue #link("https://github.com/Gruppo-Akme/Documentazione/issues/85")[\#85]);
- stesura del verbale esterno dell'incontro del 15/12/2026 con Ergon Informatica S.r.l. (Issue #link("https://github.com/Gruppo-Akme/Documentazione/issues/88")[\#88]);
- correzione e integrazione del documento *Analisi dei Requisiti* a valle del confronto con il proponente (Issue #link("https://github.com/Gruppo-Akme/Documentazione/issues/89")[\#89]);
- studio individuale delle tecnologie previste per la fase di PoC#super[G] (Issue #link("https://github.com/Gruppo-Akme/Documentazione/issues/90")[\#90]);
- prosecuzione della stesura del documento *Norme di Progetto* (Issue #link("https://github.com/Gruppo-Akme/Documentazione/issues/91")[\#91]);
- avanzamento della stesura del documento *Piano di Qualifica* (Issue #link("https://github.com/Gruppo-Akme/Documentazione/issues/92")[\#92]);
- attività sistematiche di verifica documentale a cura dei Verificatori:
  - Verifica documenti e chiusura Sprint (Issue #link("https://github.com/Gruppo-Akme/Documentazione/issues/96")[\#96]);
- chiusura dello Sprint 3 nel Piano di Progetto con consuntivo, retrospettiva e aggiornamento del preventivo a finire (Issue #link("https://github.com/Gruppo-Akme/Documentazione/issues/86")[\#86]).

==== Diagramma di Gantt preventivo — Sprint 3
Di seguito viene riportata la pianificazione temporale delle attività previste lungo le due settimane dello Sprint 3 (dal 10/12/2026 al 23/12/2026):

#gantt-sprint(
  "Diagramma di Gantt Preventivo — Sprint 3 (10/12/2026 – 23/12/2026)",
  ("10/12", "11/12", "12/12", "13/12", "14/12", "15/12", "16/12", "17/12", "18/12", "19/12", "20/12", "21/12", "22/12", "23/12"),
  (
    ("Chiusura Sprint 2 e avvio Sprint 3 PdP (#84)", 1, 3, rgb("#9013FE")),
    ("Stesura verbale interno 08/12 (#87)", 1, 2, rgb("#B8E986")),
    ("Org. riunione esterna Ergon 15/12 (#85)", 2, 6, rgb("#9013FE")),
    ("Incontro con Ergon Informatica (15/12)", 6, 6, rgb("#9013FE")),
    ("Stesura verbale esterno 15/12 (#88)", 7, 9, rgb("#B8E986")),
    ("Correzioni/integrazioni AdR post-15/12 (#89)", 7, 12, rgb("#B8E986")),
    ("Studio individuale tecnologie PoC (#90)", 1, 12, rgb("#B8E986")),
    ("Avanzamento Norme di Progetto (#91)", 2, 11, rgb("#B8E986")),
    ("Avanzamento Piano di Qualifica (#92)", 2, 11, rgb("#B8E986")),
    ("Chiusura Sprint 3 nel PdP (#86)", 12, 14, rgb("#9013FE")),
    ("Verifica documenti e chiusura Sprint (#96)", 11, 14, rgb("#50E3C2")),


  )
)

==== Rischi attesi
Per questa terza iterazione si evidenziano i seguenti fattori di rischio specifici:
- *RO2 (Ambiguità nell'interpretazione dei requisiti)*: il confronto del 15/12/2026 con *Ergon Informatica S.r.l.* sulla seconda parte degli use case potrebbe far emergere necessità di ristrutturazione o approfondimento di alcuni scenari, richiedendo un lavoro aggiuntivo di allineamento sull'*Analisi dei Requisiti*;
- *RT3 (Curva di apprendimento dello stack tecnologico)*: l'avvio dello studio individuale per il PoC#super[G] introduce il rischio di incontrare curve di apprendimento più ripide del previsto nell'integrazione tra motore analitico (DuckDB#super[G]), backend API e layer AI;
- *RO1 (Sottostima o sovrastima dell'impegno orario)*: il monte ore residuo dedicato al ruolo di *Analista* è ormai prossimo all'esaurimento a seguito dell'intenso sforzo analitico degli Sprint 1 e 2; sarà quindi necessario monitorare attentamente le ore impiegate per preservare l'equilibrio complessivo del budget;
- *RP1 (Impegni universitari e festività)*: la concomitanza con la chiusura del periodo didattico e l'avvicinarsi della pausa natalizia potrebbe ridurre le finestre di disponibilità sincrona del team, rendendo fondamentale il rispetto delle scadenze intermedie.

==== Preventivo
In accordo con la rotazione bisettimanale dei ruoli deliberata nella riunione del 08/12/2026, per lo Sprint 3 si preventivano *30 ore produttive* complessive, equamente distribuite tra tutti i componenti del gruppo (5 ore ciascuno):
- *Responsabile* (DaXin Chen): *5 ore* dedicate alla chiusura formale dello Sprint 2, alla pianificazione dello Sprint 3, al coordinamento della riunione del 15/12 con il proponente e alla supervisione dei rilasci;
- *Progettista* (Marco Giacon, Roberto Piovesan): *10 ore* complessive (5 ore ciascuno) dedicate alla definizione e revisione dell'architettura, alle correzioni/integrazioni dell'*Analisi dei Requisiti* post-colloquio, alla redazione dei verbali e all'avanzamento di *Norme di Progetto* e *Piano di Qualifica*;
- *Programmatore* (Mattia Cadamuro): *5 ore* dedicate all'avvio della prototipazione e allo studio operativo delle tecnologie previste per il PoC#super[G];
- *Verificatore* (Pietro Giulio Bassi, Davide Loparco): *10 ore* complessive (5 ore ciascuno) dedicate alla revisione puntuale dell'*Analisi dei Requisiti*, di *Norme di Progetto*, *Piano di Qualifica* e *Piano di Progetto*, rafforzando la capacità di verifica rispetto allo Sprint 2 per evitare colli di bottiglia in chiusura.

Nessuna ora è allocata ai ruoli di Amministratore e Analista per questa iterazione.

#table(
  columns: (28%, 10%, 10%, 10%, 10%, 11%, 10%, 11%),
  align: (left, center, center, center, center, center, center, center),
  table.header([*Componente*], [*Resp.*], [*Amm.*], [*Anal.*], [*Prog.*], [*Progr.*], [*Verif.*], [*Totale*]),
  [Pietro Giulio Bassi], [—], [—], [—], [—], [—], [5], [5],
  [Roberto Piovesan], [—], [—], [—], [5], [—], [—], [5],
  [Marco Giacon], [—], [—], [—], [5], [—], [—], [5],
  [DaXin Chen], [5], [—], [—], [—], [—], [—], [5],
  [Mattia Cadamuro], [—], [—], [—], [—], [5], [—], [5],
  [Davide Loparco], [—], [—], [—], [—], [—], [5], [5],
  [*Totale Ore*], [*5*], [*0*], [*0*], [*10*], [*5*], [*10*], [*30*],
)

Il costo totale preventivato per lo Sprint 3 ammonta a *625,00 €*, così ripartito per ruolo:
- *Responsabile*: 5 ore × 30,00 €/h = 150,00 €
- *Amministratore*: 0 ore × 20,00 €/h = 0,00 €
- *Analista*: 0 ore × 25,00 €/h = 0,00 €
- *Progettista*: 10 ore × 25,00 €/h = 250,00 €
- *Programmatore*: 5 ore × 15,00 €/h = 75,00 €
- *Verificatore*: 10 ore × 15,00 €/h = 150,00 €

===== Grafico della Suddivisione Oraria Preventiva per Ruolo — Sprint 3
Di seguito viene illustrata la distribuzione visiva delle ore preventivate per lo Sprint 3 ($30h$ complessive):

#align(center)[
  #block(
    fill: rgb("#f8f9fa"),
    inset: 14pt,
    radius: 6pt,
    stroke: 0.5pt + luma(200),
    [
      #grid(
        columns: (1fr, auto),
        align: (left, right),
        [*Distribuzione Ore Ruoli (Preventivo) — Sprint 3*], [*Totale: 100%*]
      )
      #v(6pt)
      #stack(
        dir: ltr,
        rect(width: 33.33%, height: 12pt, fill: rgb("#F5A623")), // Progettista (10h)
        rect(width: 33.33%, height: 12pt, fill: rgb("#50E3C2")), // Verificatore (10h)
        rect(width: 16.67%, height: 12pt, fill: rgb("#9013FE")), // Responsabile (5h)
        rect(width: 16.67%, height: 12pt, fill: rgb("#4A90E2")), // Programmatore (5h)
      )
      #v(10pt)
      #grid(
        columns: (1fr, 1fr),
        gutter: 15pt,
        [
          #align(left)[
            #box(square(size: 8pt, fill: rgb("#F5A623"))) *Progettista:* 10h (33.33%) \
            #box(square(size: 8pt, fill: rgb("#50E3C2"))) *Verificatore:* 10h (33.33%) \
            #box(square(size: 8pt, fill: rgb("#9013FE"))) *Responsabile:* 5h (16.67%)
          ]
        ],
        [
          #align(left)[
            #box(square(size: 8pt, fill: rgb("#4A90E2"))) *Programmatore:* 5h (16.67%) \
            #box(square(size: 8pt, fill: rgb("#BD10E0"))) *Amministratore:* 0h (0.0%) \
            #box(square(size: 8pt, fill: rgb("#B8E986"))) *Analista:* 0h (0.0%)
          ]
        ]
      )
    ]
  )
]

===== Grafico della Distribuzione dei Costi Preventivi — Sprint 3
Di seguito viene illustrata la ripartizione percentuale dei costi preventivati per lo Sprint 3 ($625,00€$ complessivi):

#align(center)[
  #block(
    fill: rgb("#f8f9fa"),
    inset: 14pt,
    radius: 6pt,
    stroke: 0.5pt + luma(200),
    [
      #grid(
        columns: (1fr, auto),
        align: (left, right),
        [*Distribuzione Costi per Ruolo (Preventivo) — Sprint 3*], [*Totale: 100%*]
      )
      #v(6pt)
      #stack(
        dir: ltr,
        rect(width: 40.00%, height: 12pt, fill: rgb("#F5A623")), // Progettista (250,00 €)
        rect(width: 24.00%, height: 12pt, fill: rgb("#9013FE")), // Responsabile (150,00 €)
        rect(width: 24.00%, height: 12pt, fill: rgb("#50E3C2")), // Verificatore (150,00 €)
        rect(width: 12.00%, height: 12pt, fill: rgb("#4A90E2")), // Programmatore (75,00 €)
      )
      #v(10pt)
      #grid(
        columns: (1fr, 1fr),
        gutter: 15pt,
        [
          #align(left)[
            #box(square(size: 8pt, fill: rgb("#F5A623"))) *Progettista:* 250,00 € (40.00%) \
            #box(square(size: 8pt, fill: rgb("#9013FE"))) *Responsabile:* 150,00 € (24.00%) \
            #box(square(size: 8pt, fill: rgb("#50E3C2"))) *Verificatore:* 150,00 € (24.00%)
          ]
        ],
        [
          #align(left)[
            #box(square(size: 8pt, fill: rgb("#4A90E2"))) *Programmatore:* 75,00 € (12.00%) \
            #box(square(size: 8pt, fill: rgb("#BD10E0"))) *Amministratore:* 0,00 € (0.0%) \
            #box(square(size: 8pt, fill: rgb("#B8E986"))) *Analista:* 0,00 € (0.0%)
          ]
        ]
      )
    ]
  )
]

==== Consuntivo di periodo
Al termine dello Sprint 3, concluso puntualmente il *23/12/2026*, il gruppo ha svolto l'incontro esterno del 15/12/2026 con *Ergon Informatica S.r.l.* sulla seconda parte dei casi d'uso, ha recepito integralmente le correzioni indicate dal Prof. Cardin nell'*Analisi dei Requisiti*, ha fatto avanzare *Norme di Progetto* e *Piano di Qualifica* e ha avviato lo studio operativo delle tecnologie per il *Proof of Concept* (PoC#super[G]).

===== Diagramma di Gantt consuntivo — Sprint 3
Si riporta il Diagramma di Gantt consuntivo relativo alle attività effettivamente svolte nello Sprint 3, concluso il 23/12/2026 (14 giorni effettivi):

#gantt-sprint(
  "Diagramma di Gantt Consuntivo — Sprint 3 (10/12/2026 – 23/12/2026)",
  ("10/12", "11/12", "12/12", "13/12", "14/12", "15/12", "16/12", "17/12", "18/12", "19/12", "20/12", "21/12", "22/12", "23/12"),
  (
    ("Chiusura Sprint 2 e avvio Sprint 3 PdP (#84)", 1, 3, rgb("#9013FE")),
    ("Stesura verbale interno 08/12 (#87)", 1, 2, rgb("#B8E986")),
    ("Org. riunione esterna Ergon 15/12 (#85)", 2, 6, rgb("#9013FE")),
    ("Incontro con Ergon Informatica (15/12)", 6, 6, rgb("#9013FE")),
    ("Stesura verbale esterno 15/12 (#88)", 7, 9, rgb("#B8E986")),
    ("Revisione/correzioni UC post-Cardin ed Ergon (#89)", 7, 13, rgb("#B8E986")),
    ("Avvio studio tecnologie PoC (#90)", 1, 14, rgb("#B8E986")),
    ("Avanzamento Norme di Progetto (#91)", 2, 11, rgb("#B8E986")),
    ("Avanzamento Piano di Qualifica (#92)", 2, 11, rgb("#B8E986")),
    ("Verifica documenti e chiusura Sprint (#96)", 10, 14, rgb("#50E3C2")),
    ("Chiusura Sprint 3 nel PdP (#86)", 12, 14, rgb("#9013FE")),
  )
)

Il monte ore effettivamente erogato dal gruppo è risultato pari a *35 ore* (+5 ore rispetto alle 30 preventivate), così distribuite:
- il ruolo di *Responsabile* (DaXin Chen) ha rispettato il preventivo di *5 ore*;
- il ruolo di *Progettista* (Roberto Piovesan, Marco Giacon) ha impiegato *12 ore* complessive (+2 ore rispetto alle 10 preventivate, 6 ore ciascuno) per recepire integralmente le correzioni del Prof. Cardin sugli use case oltre agli aggiornamenti documentali;
- il ruolo di *Programmatore* (Mattia Cadamuro) ha rispettato il preventivo di *5 ore*, avviando lo studio e i primi test delle tecnologie per il PoC#super[G];
- il ruolo di *Verificatore* (Pietro Giulio Bassi, Davide Loparco) ha impiegato *13 ore* complessive (+3 ore rispetto alle 10 preventivate: 7 ore Pietro Giulio Bassi e 6 ore Davide Loparco) per revisionare tutto il lavoro corretto sui casi d'uso e assicurare la chiusura puntuale dei documenti.

La ripartizione consuntiva delle ore per ciascun componente è dettagliata nella tabella seguente (tra parentesi gli scostamenti rispetto al preventivo):

#table(
  columns: (28%, 10%, 10%, 10%, 10%, 11%, 10%, 11%),
  align: (left, center, center, center, center, center, center, center),
  table.header([*Componente*], [*Resp.*], [*Amm.*], [*Anal.*], [*Prog.*], [*Progr.*], [*Verif.*], [*Totale*]),
  [Pietro Giulio Bassi], [—], [—], [—], [—], [—], [7 (+2)], [7 (+2)],
  [Roberto Piovesan], [—], [—], [—], [6 (+1)], [—], [—], [6 (+1)],
  [Marco Giacon], [—], [—], [—], [6 (+1)], [—], [—], [6 (+1)],
  [DaXin Chen], [5 (0)], [—], [—], [—], [—], [—], [5 (0)],
  [Mattia Cadamuro], [—], [—], [—], [—], [5 (0)], [—], [5 (0)],
  [Davide Loparco], [—], [—], [—], [—], [—], [6 (+1)], [6 (+1)],
  [*Totale Ore*], [*5 (0)*], [*0*], [*0*], [*12 (+2)*], [*5 (0)*], [*13 (+3)*], [*35 (+5)*],
)

Il costo totale consuntivato per lo Sprint 3 ammonta a *720,00 €* (+95,00 € rispetto ai 625,00 € preventivati), così ripartito per ruolo:
- *Responsabile*: 5 ore × 30,00 €/h = 150,00 € (0,00 €)
- *Amministratore*: 0 ore × 20,00 €/h = 0,00 € (0,00 €)
- *Analista*: 0 ore × 25,00 €/h = 0,00 € (0,00 €)
- *Progettista*: 12 ore × 25,00 €/h = 300,00 € (+50,00 €)
- *Programmatore*: 5 ore × 15,00 €/h = 75,00 € (0,00 €)
- *Verificatore*: 13 ore × 15,00 €/h = 195,00 € (+45,00 €)

===== Grafico della Suddivisione Oraria Effettiva per Ruolo — Sprint 3
Di seguito viene illustrata la distribuzione visiva delle ore effettivamente consuntivate nello Sprint 3 ($35h$ complessive):

#align(center)[
  #block(
    fill: rgb("#f8f9fa"),
    inset: 14pt,
    radius: 6pt,
    stroke: 0.5pt + luma(200),
    [
      #grid(
        columns: (1fr, auto),
        align: (left, right),
        [*Distribuzione Ore Ruoli (Consuntivo) — Sprint 3*], [*Totale: 100%*]
      )
      #v(6pt)
      #stack(
        dir: ltr,
        rect(width: 37.14%, height: 12pt, fill: rgb("#50E3C2")), // Verificatore (13h)
        rect(width: 34.28%, height: 12pt, fill: rgb("#F5A623")), // Progettista (12h)
        rect(width: 14.29%, height: 12pt, fill: rgb("#9013FE")), // Responsabile (5h)
        rect(width: 14.29%, height: 12pt, fill: rgb("#4A90E2")), // Programmatore (5h)
      )
      #v(10pt)
      #grid(
        columns: (1fr, 1fr),
        gutter: 15pt,
        [
          #align(left)[
            #box(square(size: 8pt, fill: rgb("#50E3C2"))) *Verificatore:* 13h (37.14%) \
            #box(square(size: 8pt, fill: rgb("#F5A623"))) *Progettista:* 12h (34.29%) \
            #box(square(size: 8pt, fill: rgb("#9013FE"))) *Responsabile:* 5h (14.29%)
          ]
        ],
        [
          #align(left)[
            #box(square(size: 8pt, fill: rgb("#4A90E2"))) *Programmatore:* 5h (14.29%) \
            #box(square(size: 8pt, fill: rgb("#BD10E0"))) *Amministratore:* 0h (0.0%) \
            #box(square(size: 8pt, fill: rgb("#B8E986"))) *Analista:* 0h (0.0%)
          ]
        ]
      )
    ]
  )
]

===== Grafico della Distribuzione dei Costi Effettivi — Sprint 3
Di seguito viene illustrata la ripartizione percentuale dei costi effettivamente sostenuti nello Sprint 3 ($720,00€$ complessivi):

#align(center)[
  #block(
    fill: rgb("#f8f9fa"),
    inset: 14pt,
    radius: 6pt,
    stroke: 0.5pt + luma(200),
    [
      #grid(
        columns: (1fr, auto),
        align: (left, right),
        [*Distribuzione Costi per Ruolo (Consuntivo) — Sprint 3*], [*Totale: 100%*]
      )
      #v(6pt)
      #stack(
        dir: ltr,
        rect(width: 41.67%, height: 12pt, fill: rgb("#F5A623")), // Progettista (300,00 €)
        rect(width: 27.08%, height: 12pt, fill: rgb("#50E3C2")), // Verificatore (195,00 €)
        rect(width: 20.83%, height: 12pt, fill: rgb("#9013FE")), // Responsabile (150,00 €)
        rect(width: 10.42%, height: 12pt, fill: rgb("#4A90E2")), // Programmatore (75,00 €)
      )
      #v(10pt)
      #grid(
        columns: (1fr, 1fr),
        gutter: 15pt,
        [
          #align(left)[
            #box(square(size: 8pt, fill: rgb("#F5A623"))) *Progettista:* 300,00 € (41.67%) \
            #box(square(size: 8pt, fill: rgb("#50E3C2"))) *Verificatore:* 195,00 € (27.08%) \
            #box(square(size: 8pt, fill: rgb("#9013FE"))) *Responsabile:* 150,00 € (20.83%)
          ]
        ],
        [
          #align(left)[
            #box(square(size: 8pt, fill: rgb("#4A90E2"))) *Programmatore:* 75,00 € (10.42%) \
            #box(square(size: 8pt, fill: rgb("#BD10E0"))) *Amministratore:* 0,00 € (0.0%) \
            #box(square(size: 8pt, fill: rgb("#B8E986"))) *Analista:* 0,00 € (0.0%)
          ]
        ]
      )
    ]
  )
]

==== Retrospettiva
Al termine dello Sprint 3, concluso puntualmente il *23/12/2026*, il gruppo ha valutato gli obiettivi raggiunti e le criticità riscontrate durante le due settimane.

*Obiettivi raggiunti*: completata la validazione della seconda parte dei casi d'uso con *Ergon Informatica S.r.l.* (15/12/2026), allineata l'*Analisi dei Requisiti* ai rilievi del Prof. Cardin, fatti avanzare *Norme di Progetto* e *Piano di Qualifica* e avviato lo studio individuale delle tecnologie (Python, DuckDB#super[G], backend API e layer AI) per il PoC#super[G].

*Criticità emerse*:
- *Revisione estesa degli use case*: i rilievi metodologici ricevuti dal Prof. Cardin hanno imposto una rilettura e correzione integrale degli use case prodotti dai Progettisti, causando uno sforamento di *+5 ore* (+2 Progettisti, +3 Verificatori) rispetto alle 30 ore preventivate pur di rispettare la scadenza del 23/12/2026 e non ritardare l'avvio del PoC#super[G].

==== Misure correttive e aggiornamento dell'analisi dei rischi
Confrontando i rischi attesi con quanto verificatosi nello Sprint 3:
- *RO2 (Ambiguità nell'interpretazione dei requisiti)* — *Occorso (impatto alto)*: le osservazioni fornite dal Prof. Cardin e i chiarimenti emersi con *Ergon Informatica S.r.l.* hanno richiesto una revisione approfondita degli use case già redatti, generando un surplus di lavoro di riscrittura e verifica;
- *RO1 (Sottostima o sovrastima dell'impegno orario)* — *Occorso (impatto basso)*: lo sforzo straordinario di revisione sugli use case per rispettare le scadenze e avviare lo studio del PoC#super[G] ha causato uno sforamento contenuto di *+5 ore* rispetto alle 30 preventivate (+2 ore sui Progettisti e +3 ore sui Verificatori);
- *RT3 (Curva di apprendimento dello stack tecnologico)* — *Parzialmente occorso (impatto basso)*: l'avvio dello studio individuale per il PoC#super[G] ha proceduto regolarmente senza blocchi critici, confermando tuttavia la necessità di dedicare tempo pratico mirato nello Sprint successivo;
- *RP1 (Impegni universitari e festività)* — *Non occorso*: grazie alla riorganizzazione interna e al rispetto delle scadenze fino al 23/12/2026, le festività natalizie non hanno provocato ritardi sulle consegne previste.

*Misure correttive deliberate*:
- applicazione sistematica della checklist di verifica metodologica (ispezione dei casi d'uso, precondizioni/postcondizioni e granularità) prima di ogni revisione con i docenti o con la proponente, per evitare rilavorazioni massive;
- monitoraggio più stretto del rischio *RT3* in ingresso alla fase di sviluppo del PoC#super[G] tramite sessioni di allineamento tecnico su Discord.

==== Miglioramento della pianificazione futura
- *Pianificazione a breve termine (Sprint 4)*: spostamento del focus operativo sull'implementazione del *Proof of Concept* e sul completamento del *Piano di Qualifica*, allocando maggiormente i ruoli di *Programmatore* e *Progettista* e pianificando finestre asincrone flessibili per gestire la pausa festiva;
- *Pianificazione a lungo termine*: lo sforamento contenuto di +5 ore (+95,00 €) è ampiamente assorbibile dal margine residuo di *461 ore* (*8.955,00 €*) e non compromette la data obiettivo della milestone RTB né il vincolo complessivo di budget.

==== Preventivo a finire

===== Aggiornamento ore rimanenti
Sottraendo le ore effettivamente erogate nello Sprint 3 (35 ore) dal monte ore residuo al termine dello Sprint 2 (496 ore, su 558 totali di progetto), si ottiene il prospetto aggiornato delle ore rimanenti per ciascun componente e ruolo:

#table(
  columns: (28%, 10%, 10%, 10%, 10%, 11%, 10%, 11%),
  align: (left, center, center, center, center, center, center, center),
  table.header([*Componente*], [*Resp.*], [*Amm.*], [*Anal.*], [*Prog.*], [*Progr.*], [*Verif.*], [*Totale*]),
  [Pietro Giulio Bassi], [10], [7], [-1], [20], [19], [22 (-7)], [77 (-7)],
  [Roberto Piovesan], [7], [8], [-6], [19 (-6)], [30], [18], [76 (-6)],
  [Marco Giacon], [9], [14], [6], [8 (-6)], [36], [7], [80 (-6)],
  [DaXin Chen], [7 (-5)], [3], [4], [11], [33], [21], [79 (-5)],
  [Mattia Cadamuro], [15], [11], [3], [10], [23 (-5)], [12], [74 (-5)],
  [Davide Loparco], [2], [9], [4], [25], [28], [7 (-6)], [75 (-6)],
  [*Totale Ore Rimanenti*], [*50 (-5)*], [*52 (0)*], [*10 (0)*], [*93 (-12)*], [*169 (-5)*], [*87 (-13)*], [*461 (-35)*],
)

===== Aggiornamento costi
In base alle ore residue calcolate al termine dello Sprint 3, il budget rimanente per il completamento del progetto ammonta a *8.955,00 €*, così ripartito per ruolo:

#table(
  columns: (34%, 22%, 22%, 22%),
  align: (left, center, center, right),
  table.header([*Ruolo*], [*Ore Rimanenti*], [*Costo Orario*], [*Costo Rimanente*]),
  [Responsabile], [50 (-5)], [30,00 €/h], [1.500,00 € (-150,00 €)],
  [Amministratore], [52 (0)], [20,00 €/h], [1.040,00 € (0,00 €)],
  [Analista], [10 (0)], [25,00 €/h], [250,00 € (0,00 €)],
  [Progettista], [93 (-12)], [25,00 €/h], [2.325,00 € (-300,00 €)],
  [Programmatore], [169 (-5)], [15,00 €/h], [2.535,00 € (-75,00 €)],
  [Verificatore], [87 (-13)], [15,00 €/h], [1.305,00 € (-195,00 €)],
  [*Totale Rimanente*], [*461 (-35)*], [—], [*8.955,00 € (-720,00 €)*],
)