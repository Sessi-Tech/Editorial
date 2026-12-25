// ---------------------------------------------------------------
// Gabarit commun : page de titre, appareil critique, mise en page.
// Usage dans cours.typ / cahier.typ / guide.typ :
//   #show: manuel.with(meta: meta, variante: "cours")
// ---------------------------------------------------------------
#import "theme.typ": *
#import "blocs.typ": variante-state

#let manuel(meta: none, variante: "cours", body, colonnes: "auto") = {
  let couleur = meta.couleur
  let accent-sombre = couleur.darken(18%)
  let accent-pale = couleur.lighten(92%)

  set document(
    title: meta.titre + " — " + libelles.at(variante),
    author: meta.auteur,
    keywords: ("informatique", "primaire", meta.niveau, libelles.at(variante)),
  )
  set text(
    lang: "fr",
    font: police-texte,
    size: meta.at("taille", default: 11pt),
    fill: encre,
    hyphenate: true,
  )
  set par(leading: 0.86em, spacing: 1.05em, justify: true, linebreaks: "optimized")
  set list(indent: 0.65em, spacing: 0.35em)
  set enum(indent: 0.65em, spacing: 0.35em)
  show raw: set text(font: police-code, size: 0.9em)
  show raw.where(block: true): it => block(
    width: 100%,
    inset: 8pt,
    fill: surface,
    stroke: (left: 2pt + couleur),
    radius: 2pt,
  )[#it]

  // --- Page, en-tête courant et pied de page ---------------------
  set page(
    paper: "a4",
    margin: (left: 2.3cm, right: 1.9cm, top: 2.35cm, bottom: 2.15cm),
    columns: if colonnes == "auto" { 2 } else { colonnes },
    header: {
      set text(size: 8.5pt, fill: encre-douce)
      grid(columns: (1fr, auto),
        [#text(weight: "bold", fill: couleur)[#upper("Tome " + str(meta.tome))] · #meta.titre],
        libelles.at(variante),
      )
      v(3pt)
      line(length: 100%, stroke: 0.5pt + regle)
    },
    footer: context {
      line(length: 100%, stroke: 0.5pt + regle)
      v(3pt)
      grid(columns: (1fr, auto, 1fr),
        text(size: 8.5pt, fill: encre-douce)[#meta.collection],
        align(center, text(size: 8.5pt, fill: encre-douce)[#meta.niveau]),
        align(right, text(size: 8.5pt, weight: "bold", fill: couleur)[#counter(page).display("1")]),
      )
    },
  )

  // --- Titres ---------------------------------------------------
  set heading(numbering: "1.1")

  show heading.where(level: 1): it => {
    let out = counter("exercice").update(0)
    if it.numbering != none {
      out += counter(figure.where(kind: image)).update(0)
      out += counter(figure.where(kind: table)).update(0)
    }
    if it.numbering != none {
      out += pagebreak(weak: true)
      let mods = query(selector(heading.where(level: 1)).before(it.location()))
        .filter(h => h.numbering == none)
      let mod = if mods.len() > 0 { mods.last().body } else [Introduction]
      out += context place(top, scope: "parent", float: true, {
        set block(width: 100%)
        v(0.2cm)
        block(
          width: 100%,
          below: 6pt,
          text(size: 8.5pt, weight: "bold", tracking: 0.6pt, fill: couleur)[#upper(mod)],
        )
        block(width: 100%, inset: (bottom: 10pt), stroke: (bottom: 1.6pt + couleur))[
          #text(size: 10pt, weight: "bold", tracking: 0.8pt, fill: couleur)[
            CHAPITRE #counter(heading).get().first()
          ]
          #v(2pt)
          #text(size: 22pt, weight: "bold", fill: encre)[#it.body]
        ]
        v(0.45cm)
      })
    } else {
      out += v(0.2cm)
      out += block(
        width: 100%,
        inset: 14pt,
        fill: accent-pale,
        stroke: (left: 4pt + couleur),
        radius: 2pt,
      )[
        #text(size: 21pt, weight: "bold", fill: accent-sombre)[#it.body]
      ]
      out += v(0.45cm)
    }
    out
  }

  show heading.where(level: 2): set text(size: 13.5pt, weight: "bold", fill: accent-sombre)
  show heading.where(level: 2): set block(above: 1.5em, below: 0.65em)
  show heading.where(level: 3): set text(size: 11.5pt, weight: "bold", fill: encre)
  show heading.where(level: 3): set block(above: 1.2em, below: 0.5em)

  // --- Figures et tableaux numérotés par chapitre ---------------
  set figure(
    supplement: [Figure],
    numbering: (..nums) => str(counter(heading).get().first()) + "." + str(nums.pos().last()),
  )
  set figure.caption(separator: [ — ])
  show figure.where(kind: table): set figure(supplement: [Tableau])
  show figure.caption: it => block(width: 100%, inset: (top: 5pt), {
    set align(center)
    text(size: 9pt, fill: encre-douce)[#it]
  })
  show figure: set block(above: 1.1em, below: 1.1em, breakable: false)
  show table.cell: set table.cell(stroke: (bottom: 0.5pt + regle))
  show table.cell.where(y: 0): set block(fill: couleur)
  show table.cell.where(y: 0): set text(weight: "bold", fill: white, size: 0.95em)

  // --- Page de titre --------------------------------------------
  page(
    margin: (x: 2.2cm, top: 1.55cm, bottom: 1.8cm),
    columns: 1,
    background: align(top + left, rect(width: 100%, height: 4.2cm, fill: couleur)),
    header: none,
    footer: none,
  )[
    #set text(fill: white)
    #text(size: 9.5pt, weight: "bold", tracking: 1.2pt)[#upper(meta.collection)]
    #v(0.35cm)
    #text(size: 11.5pt)[#upper("Tome " + str(meta.tome) + "  ·  " + meta.niveau)]
    #v(1.75cm)
    #set text(fill: encre)
    #text(size: 34pt, weight: "bold")[#meta.titre]
    #v(0.35cm)
    #text(size: 14pt, fill: encre-douce)[#meta.sous-titre]
    #v(0.9cm)
    #line(length: 3cm, stroke: 2.5pt + couleur)
    #v(0.9cm)
    #box(
      inset: (x: 12pt, y: 7pt),
      fill: accent-pale,
      stroke: (left: 3pt + couleur),
      radius: 2pt,
    )[#text(size: 13pt, weight: "bold", fill: accent-sombre)[#libelles.at(variante)]]
    #v(1fr)
    #line(length: 100%, stroke: 0.6pt + regle)
    #v(0.4cm)
    #grid(columns: (1fr, 1fr),
      [
        #text(size: 8.5pt, fill: encre-douce)[#upper[Auteur]]
        #v(2pt)
        #text(size: 10.5pt)[#meta.auteur]
      ],
      align(right)[
        #text(size: 8.5pt, fill: encre-douce)[#upper[Édition]]
        #v(2pt)
        #text(size: 10.5pt)[#meta.version]
      ],
    )
  ]

  // --- Appareil critique ----------------------------------------
  variante-state.update(variante)

  page(columns: 1)[
    #block(width: 100%, inset: (bottom: 8pt), stroke: (bottom: 1.2pt + couleur))[
      #text(size: 9pt, weight: "bold", tracking: 1pt, fill: couleur)[#upper[Sommaire]]
      #v(2pt)
      #text(size: 19pt, weight: "bold")[#upper[Table des matières]]
    ]
    #v(0.45cm)
    #show outline.entry.where(level: 1): it => {
      v(1.7em, weak: true)
      if it.element.numbering == none {
        text(weight: "bold", fill: couleur)[#it]
      } else {
        strong[#it]
      }
    }
    #show outline.entry.where(level: 2): it => {
      v(0.7em, weak: true)
      text(size: 9.5pt, fill: encre-douce)[#it]
    }
    #outline(title: none, depth: 2)
  ]

  page(columns: 1)[
    #block(width: 100%, inset: (bottom: 6pt), stroke: (bottom: 0.8pt + regle))[
      #text(size: 12pt, weight: "bold", fill: encre)[Liste des figures et tableaux]
    ]
    #v(0.45cm)
    #show outline.entry: it => {
      v(0.5em, weak: true)
      text(size: 9pt, fill: encre-douce)[#it]
      v(1fr, weak: true)
    }
    #outline(title: none, target: selector(figure))
    #v(8fr)
  ]

  // --- Contenu ---------------------------------------------------
  body

  if meta.at("annexes", default: none) != none {
    page(columns: 1)[
      #include meta.annexes
    ]
  }
}
