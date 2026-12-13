#set page(
  width: 25.4cm,
  height: 14.2875cm,
  margin: (x: 1.8cm, top: 1.4cm, bottom: 2.6cm),
  footer-descent: 0.15cm,
  fill: rgb("#f2f2f2"),
  footer: context {
    let pg = counter(page).get().first()
    if pg == 1 {
      grid(
        columns: (1fr, 1fr),
        align(left + horizon)[#image("/src/shared/logo_unipd_scritta.jpg", height: 1.15cm)],
        align(right + horizon)[#image("/src/shared/logo-small1.png", height: 0.95cm)],
      )
    } else {
      line(length: 100%, stroke: 0.8pt + black)
      v(0.25cm)
      grid(
        columns: (1fr, 1fr, 1fr),
        align(left + horizon)[#image("/src/shared/logo_unipd_scritta.jpg", height: 1.05cm)],
        align(center + horizon)[
          #text(size: 11pt)[Diario di bordo \ 14/12/2026]
        ],
        align(right + horizon)[#image("/src/shared/logo-small1.png", height: 0.9cm)],
      )
    }
  },
)

#set text(
  font: "Lato",
  lang: "it",
  size: 18pt,
  fill: rgb("#111111"),
)

#set par(leading: 0.7em, spacing: 0.85em)

// Slide 1: Copertina
#align(center + horizon)[
  #v(-0.4cm)
  #image("/src/shared/logo-big1.png", width: 52%)
  #v(0.35cm)
  #line(length: 72%, stroke: 1.2pt + black)
  #v(0.35cm)
  #text(size: 24pt)[Diario di bordo]
  #v(0.2cm)
  #text(size: 22pt)[14/12/2026]
]

#pagebreak()

// Slide 2: Resoconto
#text(size: 30pt, weight: "bold")[Resoconto]
#v(0.5cm)
- Chiusura Sprint 2 e avvio Sprint 3 (Responsabile: DaXin Chen)
- Retrospettiva e rotazione dei ruoli
- Incontro con Ergon sulla prima parte degli UC
- Correzioni all'*Analisi dei Requisiti* post-incontro
- Aggiornamento *Glossario* e appunti per le *Norme di Progetto*

#pagebreak()

// Slide 3: To-do
#text(size: 30pt, weight: "bold")[To-do]
#v(0.5cm)
- Secondo incontro con Ergon (seconda parte UC)
- Correzioni *Analisi dei Requisiti* segnalate dal Prof. Cardin
- Piano organizzativo per il periodo delle festività
- Palestra e studio individuale tecnologie per il PoC
- Avvio del PoC e prosecuzione del *Piano di Qualifica*

#pagebreak()

// Slide 4: Criticità
#text(size: 30pt, weight: "bold")[Criticità]
#v(0.5cm)
- Coordinamento tra i ruoli durante le festività natalizie
- Gestione delle ore residue del ruolo di Analista

#pagebreak()

// Slide 5: Timeline eventi futuri
#text(size: 30pt, weight: "bold")[Timeline eventi futuri]
#v(0.45cm)
#set text(size: 15pt)

#table(
  columns: (23%, 77%),
  align: (left + horizon, left + horizon),
  stroke: (x, y) => if y == 0 { (bottom: 1.2pt + black) } else { (bottom: 0.5pt + luma(180)) },
  inset: (x: 10pt, y: 10pt),
  table.header([*Data*], [*Evento*]),
  [*14–15/12/2026*], [Incontro con Ergon (seconda parte UC) e verbale esterno],
  [*15–21/12/2026*], [Correzioni *Analisi dei Requisiti* e avanzamento *NdP* / *PdQ*],
  [*10–21/12/2026*], [Studio individuale tecnologie PoC e piano festività],
  [*21–23/12/2026*], [Verifica documenti e chiusura Sprint 3],
  [*Dal 24/12/2026*], [Periodo festivo, avvio *PoC* e avanzamento verso *RTB*],
)
