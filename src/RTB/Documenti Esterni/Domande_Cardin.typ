#import "../../Templates/templateDocumentiGenerici.typ": report

// Sostituisce i segnaposto {{uc_...}} dei diagrammi SVG con i codici UC
// aggiornati dell'Analisi dei Requisiti, senza dipendere dai label del documento sorgente.
#let diagramma-uc(percorso, codici, ..args) = {
  let svg = read(percorso)
  for (chiave, codice) in codici {
    svg = svg.replace("{{" + chiave + "}}", codice)
  }
  image(bytes(svg), format: "svg", ..args)
}

#let codici-lista-dashboard = (
  uc_consultazione_lista_delle_dashboard_accessibili: "UC25",
  uc_visualizzazione_stato_lista_dashboard_vuota: "UC30",
  uc_visualizzazione_lista_dashboard_popolata: "UC26",
  uc_ricerca_dashboard_per_titolo: "UC28",
  uc_ordinamento_lista_dashboard: "UC29",
  uc_visualizzazione_singola_dashboard_in_lista: "UC27",
  uc_visualizzazione_titolo_dashboard: "UC27.1",
  uc_visualizzazione_data_ultimo_aggiornamento: "UC27.2",
  uc_visualizzazione_numero_widget_contenuti: "UC27.3",
)

#let codici-gerarchia-widget = (
  uc_visualizzazione_singolo_widget: "UC31.2",
  uc_visualizzazione_stato_vuoto_su_widget_privo_di_dati: "UC35",
  uc_visualizzazione_singolo_widget_popolato_con_dati: "UC36",
  uc_visualizzazione_widget_a_schermo_intero_focus: "UC44",
  uc_visualizzazione_widget_scheda_kpi: "UC37",
  uc_visualizzazione_widget_grafico_a_barre_o_a_linee: "UC38",
  uc_visualizzazione_widget_grafico_a_torta: "UC39",
  uc_visualizzazione_widget_indicatore_a_quadrante_gauge: "UC40",
  uc_visualizzazione_widget_tabella_standard: "UC41",
  uc_visualizzazione_widget_tabella_pivot: "UC42",
  uc_visualizzazione_widget_mappa_geografica: "UC43",
)

#let codici-widget-kpi-grafici = (
  uc_visualizzazione_widget_scheda_kpi: "UC37",
  uc_visualizzazione_valore_sintetico_kpi: "UC37.1",
  uc_visualizzazione_variazione_rispetto_al_periodo_precedente: "UC45",
  uc_visualizzazione_widget_grafico_a_barre_o_a_linee: "UC38",
  uc_ispezione_valori_o_punti_temporali_tramite_tooltip: "UC46",
  uc_visualizzazione_widget_grafico_a_torta: "UC39",
  uc_visualizzazione_legenda_e_percentuali: "UC39.1",
)

#let codici-generazione-widget-ai = (
  uc_conversazione_con_l_ai_per_la_generazione_di_widget: "UC119",
  uc_invio_prompt_in_linguaggio_naturale: "UC119.1",
  uc_invio_prompt_in_linguaggio_naturale_non_ambiguo: "UC120",
  uc_invio_prompt_in_linguaggio_naturale_ambiguo: "UC121",
  uc_disambiguazione_del_prompt_tramite_chat_con_l_assistente_ai: "UC72.1",
  uc_visualizzazione_anteprima_widget_generato_dall_ai: "UC119.2",
  uc_raffinamento_iterativo_del_widget_tramite_chat: "UC122",
  uc_conversazione_con_l_ai_per_la_generazione_di_widget_con_inserimento_confermato_nella_dashboard: "UC123",
  uc_adattamento_automatico_layout_su_griglia_reattiva: "UC96",
  uc_conversazione_con_l_ai_per_la_generazione_di_widget_con_inserimento_non_confermato_nella_dashboard: "UC124",
  uc_richiesta_ai_su_dati_non_disponibili_nel_modello: "UC125",
  uc_errore_di_elaborazione_o_timeout_dell_assistente_ai: "UC126",
)

#show: report.with(
  titolo: "Revisione dell'Analisi dei Requisiti — Domande per il Prof. Cardin",
  stato: "In revisione",
  versione: "1.0",
  distribuzione: ("Prof. Cardin Riccardo", "Gruppo Akme Group"),
  tipo-documento: "Documento Esterno",
  indice-depth: 2,
)

#set heading(numbering: none)

= Premessa

Il presente documento raccoglie in forma organica le domande e i dubbi emersi dal gruppo *Akme Group* durante la revisione dell'*Analisi dei Requisiti* del progetto *SmartDashboard* (capitolato d'appalto C7, *Ergon Informatica S.r.l.*), da sottoporre al Prof. Riccardo Cardin.

Le domande sono formulate in ordine progressivo e organizzate per tema, con l'obiettivo di chiarire i principali aspetti di modellazione dei casi d'uso e degli attori prima del consolidamento definitivo del documento. Per ciascuna domanda vengono indicati i casi d'uso interessati e, dove utile ai fini della discussione, è riportato il relativo diagramma UML così come presente nell'*Analisi dei Requisiti* (versione 0.8.5).

= Domanda 1 — Gerarchia degli attori e assegnazione dei casi d'uso di consultazione

Nella gerarchia degli attori abbiamo definito *Utente autenticato* come attore astratto, partizionato in tre ruoli concreti e mutuamente esclusivi: *Visualizzatore*, *Creatore* e *Amministratore#super[G] di Sistema*. Poiché i casi d'uso di sola consultazione (UC25–UC75) sono comuni a tutti e tre i ruoli, mentre *Creatore* e *Amministratore di Sistema* aggiungono soltanto le rispettive funzionalità di modifica e amministrazione, per evitare di specializzare un attore concreto (*Visualizzatore*), quale soluzione è la più adatta secondo lo standard UML?

+ Associare tutti i casi d'uso di consultazione direttamente al padre astratto *Utente autenticato*, lasciando *Visualizzatore* come foglia concreta che non aggiunge casi d'uso propri ma istanzia il profilo base; oppure

+ mantenere i casi d'uso di consultazione associati a *Visualizzatore* e collegarli a *Creatore* e *Amministratore di Sistema* tramite semplice associazione, senza generalizzazione tra attori concreti.

= Domanda 2 — Posizionamento di UC28 (Ricerca dashboard per titolo)

Sussiste un dubbio in merito a dove collocare l'attuale UC28 (*Ricerca dashboard per titolo*) rispetto agli altri casi d'uso della lista delle dashboard, come illustrato nella @fig:lista_dashboard.

#figure(
  diagramma-uc("/src/shared/diagrammi/uc21_uc26_lista_dashboard.svg", codici-lista-dashboard, width: 90%),
  caption: [UC25, UC26, UC27, UC27.1, UC27.2, UC27.3, UC28, UC29, UC30 — Consultazione e gestione della lista delle dashboard],
) <fig:lista_dashboard>

Se UC28 viene posto come estensione di UC26 (*Visualizzazione lista dashboard popolata*), quando viene effettuata una ricerca ciò comporta che si possa paradossalmente pervenire a una lista vuota. Se invece UC28 viene posto come estensione di UC25 (*Consultazione lista delle dashboard accessibili*), UC30 (*Visualizzazione stato lista dashboard vuota*) eredita la ricerca come possibilità di effettuare una ricerca. Tuttavia, una ricerca ha senso solo su una lista popolata e può a sua volta condurre allo stato vuoto; legare UC25 a UC28 permette formalmente di avviare una ricerca quando la lista è già vuota.

= Domanda 3 — Diagrammi UML per casi d'uso autonomi

All'interno del documento sono presenti alcuni casi d'uso autonomi, privi di relazioni `<<include>>` o `<<extend>>` con altri casi d'uso. Al momento li abbiamo corredati di un diagramma UML dedicato contenente il solo attore e quel singolo caso d'uso. Vorremmo chiedere se sia corretto mantenere diagrammi UML da un singolo caso d'uso, oppure se convenga raggrupparli in qualche modo.

= Domanda 4 — Ruolo del layer AI nel confine del sistema

Nel nostro capitolato (*SmartDashboard*, C7) abbiamo integrato un layer AI basato sulle API di un provider LLM#super[G] esterno, per funzionalità quali la generazione di widget, gli insight automatici (anomalie e tendenze) e le proposte proattive dell'Assistente Designer. Al momento abbiamo considerato il layer AI come parte interna del sistema, lasciando sempre l'utente umano (*Visualizzatore*, *Creatore* o *Utente autenticato*) come attore principale anche nei casi d'uso in cui è l'AI a rilevare anomalie o ambiguità oppure a proporre suggerimenti.

È corretto mantenere l'utente umano come attore principale considerando il layer AI interno al confine del sistema, oppure in questi casi dovremmo introdurre l'AI (o il servizio LLM#super[G] esterno) come attore principale o secondario?

= Domanda 5 — Modellazione degli scenari di errore

Per evitare di utilizzare `<<extend>>` quando un errore sovrascrive le post-condizioni, abbiamo modellato gli scenari di errore come casi d'uso indipendenti, collegati direttamente all'attore e citati nel testo del caso d'uso principale tra gli *Scenari di errore*. Questo approccio è conforme a quanto si aspetta?

= Domanda 6 — Generalizzazioni per esiti mutuamente esclusivi

Per rispettare la mutua esclusione senza ricorrere a `<<extend>>` impropri, abbiamo utilizzato la generalizzazione non solo per specializzare modalità d'azione (come i tipi di filtro in UC51 o di modifica in UC91), ma anche per separare esiti mutuamente esclusivi di un flusso: ad esempio, esito confermato o rifiutato di UC119 in UC123 e UC124, oppure widget vuoto o popolato in UC35 e UC36. In questo modo si ottiene un caso d'uso padre che, nelle post-condizioni, si riferisce al flusso dei casi d'uso figli. Un tale utilizzo della generalizzazione è accettabile? Un esempio è riportato nella @fig:generazione_widget_ai.

#figure(
  diagramma-uc("/src/shared/diagrammi/uc112_uc119_generazione_widget_ai.svg", codici-generazione-widget-ai, width: 95%),
  caption: [UC119, UC119.1, UC119.2, UC120, UC121, UC122, UC123, UC124, UC125, UC126, UC72.1, UC96 — Conversazione con l'AI per la generazione di widget],
) <fig:generazione_widget_ai>

= Domanda 7 — Generalizzazioni per stato dei dati e tipologie di widget

Nel diagramma riportato nella @fig:gerarchia_widget abbiamo pensato di gestire la generalizzazione nel modo seguente: ci troviamo dapprima di fronte a un primo caso mutuamente esclusivo (assenza o presenza di dati) e successivamente di fronte a una pluralità di casi mutuamente esclusivi. Poiché la visualizzazione presa in carico è quella di un solo widget, esso può essere soltanto una delle varie tipologie alla volta. La visualizzazione singola sarebbe quindi "astratta", avendo come concretizzazioni le varie tipologie.

Il modello rispetta adeguatamente la mutua esclusione e i principi di ereditarietà solo da classi astratte enunciati a lezione?

#figure(
  diagramma-uc("/src/shared/diagrammi/uc31_uc40_gerarchia_widget.svg", codici-gerarchia-widget, width: 95%),
  caption: [UC31.2, UC35, UC36, UC37, UC38, UC39, UC40, UC41, UC42, UC43, UC44 — Gerarchia di visualizzazione dei widget e modalità focus],
) <fig:gerarchia_widget>

== Domanda 7.1 — Associazione diretta dell'attore in presenza di relazioni di inclusione

Come domanda aggiuntiva, con riferimento al diagramma della @fig:widget_kpi_grafici, è legittimo riportare nel diagramma un'associazione diretta con l'attore anche se essa è in realtà dipendente da una relazione di inclusione?

Formalmente non esiste alcuna associazione diretta con l'attore, ma ripetere l'associazione risulterebbe estremamente ridondante, lungo e confuso a livello visivo e grafico.

#figure(
  diagramma-uc("/src/shared/diagrammi/uc33_uc42_widget_kpi_grafici.svg", codici-widget-kpi-grafici, width: 90%),
  caption: [UC37, UC37.1, UC38, UC39, UC39.1, UC45, UC46 — Visualizzazione widget KPI e grafici standard],
) <fig:widget_kpi_grafici>

= Ringraziamenti

Il gruppo *Akme Group* ringrazia il Prof. Riccardo Cardin per la disponibilità e per il tempo dedicato alla revisione dei quesiti sopra esposti.
