// ---------------------------------------------------------------
// Gabarit commun : page de titre, table des matières, mise en page.
// Usage dans cours.typ / cahier.typ / guide.typ :
//   #show: manuel.with(meta: meta, variante: "cours")
// ---------------------------------------------------------------
#import "theme.typ": *
#import "blocs.typ": variante-state

#let manuel(meta: none, variante: "cours", body) = {
  let couleur = meta.couleur

  set document(
    title: meta.titre + " — " + libelles.at(variante),
    author: meta.auteur,
  )
  set text(
    lang: "fr",
    font: police-texte,
    size: meta.at("taille", default: 11pt),
  )
  set par(leading: 0.8em, spacing: 1.1em, justify: false)
  set list(indent: 0.6em)
  set enum(indent: 0.6em)
  show raw: set text(font: police-code)

  set page(
    paper: "a4",
    margin: (x: 2cm, top: 2.6cm, bottom: 2.3cm),
    header: {
      set text(size: 9pt, fill: luma(110))
      grid(columns: (1fr, auto), meta.titre, libelles.at(variante))
      v(-4pt)
      line(length: 100%, stroke: 0.4pt + luma(200))
    },
    footer: context align(center, text(size: 9pt, fill: luma(110), counter(page).display("1"))),
  )

  // --- Titres ---------------------------------------------------
  set heading(numbering: "1.1")

  // Niveau 1 : chapitre (numéroté) ou module (non numéroté)
  show heading.where(level: 1): it => {
    pagebreak(weak: true)
    counter("exercice").update(0)
    v(1cm)
    if it.numbering != none {
      block(width: 100%, inset: (bottom: 8pt), stroke: (bottom: 2pt + couleur))[
        #text(size: 11pt, fill: couleur, weight: "bold")[
          Chapitre #context counter(heading).get().first()
        ]
        #linebreak()
        #text(size: 24pt, weight: "bold")[#it.body]
      ]
    } else {
      v(3cm)
      text(size: 30pt, weight: "bold", fill: couleur)[#it.body]
      v(0.3cm)
      line(length: 40%, stroke: 3pt + couleur)
    }
    v(0.6cm)
  }

  // Niveau 2 : section
  show heading.where(level: 2): set text(size: 15pt, fill: couleur)
  show heading.where(level: 2): set block(above: 1.6em, below: 0.9em)

  // Niveau 3 : sous-section
  show heading.where(level: 3): set text(size: 12pt, fill: couleur.darken(20%))
  show heading.where(level: 3): set block(above: 1.3em, below: 0.7em)

  // --- Page de titre ---------------------------------------------
  page(margin: 0pt, fill: couleur, header: none, footer: none)[
    #block(width: 100%, height: 100%, inset: 2.5cm)[
      #set text(fill: white)
      #text(size: 12pt, tracking: 1.5pt)[#upper(meta.collection)]
      #v(0.3cm)
      #text(size: 13pt)[Tome #meta.tome · #meta.niveau]
      #v(2cm)
      #text(size: 38pt, weight: "bold")[#meta.titre]
      #v(0.5cm)
      #text(size: 16pt)[#meta.sous-titre]
      #v(1.2cm)
      #box(
        stroke: 1.2pt + white,
        radius: 4pt,
        inset: (x: 12pt, y: 7pt),
      )[#text(size: 14pt, weight: "bold")[#libelles.at(variante)]]
      #v(1fr)
      #text(size: 11pt)[#meta.auteur \ #meta.version]
    ]
  ]

  // --- Table des matières ----------------------------------------
  variante-state.update(variante)

  show outline.entry.where(level: 1): it => {
    v(0.8em, weak: true)
    if it.element.numbering == none {
      text(weight: "bold", fill: couleur, it)
    } else {
      strong(it)
    }
  }
  outline(title: [Table des matières], depth: 2)

  // --- Contenu ---------------------------------------------------
  body
}
