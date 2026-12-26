// ---------------------------------------------------------------
// Gabarit commun : page de titre, appareil critique, mise en page.
// Usage dans cours.typ / cahier.typ / guide.typ :
//   #show: manuel.with(meta: meta, variante: "cours")
// ---------------------------------------------------------------
#import "styles.typ": *
#import "configurations.typ": variante-state, libelles
#import "fonctions-communes.typ": boite

#let manuel(meta: none, variante: "cours", body, colonnes: 1) = {
  let couleur = meta.couleur
  let accent-sombre = couleur.darken(18%)
  let accent-pale = couleur.lighten(92%)
  let etiquette-module = meta.at("etiquette-module", default: false)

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
    hyphenate: false,
  )
  set par(leading: 0.85em, spacing: 1.15em, justify: true, linebreaks: "optimized")
  set list(indent: 0.7em, spacing: 0.4em)
  set enum(indent: 0.7em, spacing: 0.4em)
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
    margin: (left: 2.2cm, right: 2cm, top: 2.2cm, bottom: 2cm),
    columns: colonnes,
    background: if etiquette-module {
      context {
        let page-actuelle = here().page()
        let marqueurs = query(<module-etiquette>)
          .filter(m => m.location().page() <= page-actuelle)
        if marqueurs.len() > 0 {
          let etiquette = marqueurs.last().value
          if etiquette != none {
            place(top + left, dx: 0.22cm, dy: 0.55cm,
              rotate(-90deg, reflow: true, box(
                inset: (x: 5pt, y: 3pt),
                fill: couleur,
                radius: 2pt,
                text(
                  size: 7.5pt,
                  weight: "bold",
                  tracking: 0.35pt,
                  fill: white,
                )[#upper(etiquette)],
              ))
            )
          }
        }
      }
    } else { none },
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
  show heading: set text(font: police-titre)
  show heading: set par(justify: false)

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
      out += block(width: 100%, above: 0.2cm, below: 0.4cm, breakable: false)[
        #block(width: 100%, below: 6pt,
          text(size: 8.5pt, weight: "bold", tracking: 0.6pt, fill: couleur)[#upper(mod)])
        #block(width: 100%, inset: (bottom: 10pt), stroke: (bottom: 1.6pt + couleur))[
          #text(size: 10pt, weight: "bold", tracking: 0.8pt, fill: couleur)[
            CHAPITRE #counter(heading).get().first()
          ]
          #v(2pt)
          #text(size: 22pt, weight: "bold", fill: encre)[#it.body]
        ]
      ]
      let suivants = query(selector(heading.where(level: 1)).after(it.location()))
        .filter(h => h.location() != it.location())
      let sections = if suivants.len() > 0 {
        query(selector(heading.where(level: 2)).after(it.location()).before(suivants.first().location()))
      } else {
        query(selector(heading.where(level: 2)).after(it.location()))
      }
      if sections.len() > 0 {
        let sujets = sections.map(section => section.body)
        out += block(
          width: 100%,
          below: 0.45cm,
          inset: (x: 9pt, y: 7pt),
          fill: surface,
          stroke: (left: 2pt + couleur, bottom: 0.5pt + regle),
          radius: 3pt,
        )[
          #text(size: 9pt, weight: "bold", fill: couleur)[Dans ce chapitre]
          #v(2pt)
          #set text(size: 9pt)
          #list(..sujets)
        ]
      }
    } else {
      out += v(0.2cm)
      out += block(
        width: 100%,
        below: 0.55cm,
        inset: 14pt,
        fill: accent-pale,
        stroke: (left: 4pt + couleur),
        radius: 3pt,
      )[
        #text(size: 21pt, weight: "bold", fill: accent-sombre)[#it.body]
      ]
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
  show table.cell.where(y: 0): set table.cell(fill: couleur)
  show table.cell.where(y: 0): set text(weight: "bold", fill: white, size: 0.95em)

  // --- Page de titre --------------------------------------------
  page(
    margin: (x: 2.2cm, top: 1.55cm, bottom: 1.8cm),
    columns: 1,
    background: align(top + left, rect(width: 100%, height: 4.2cm, fill: couleur)),
    header: none,
    footer: none,
  )[
    #set par(justify: false)
    #set text(fill: white)
    #text(size: 9.5pt, weight: "bold", tracking: 1.2pt)[#upper(meta.collection)]
    #v(0.35cm)
    #text(size: 11.5pt)[#upper("Tome " + str(meta.tome) + "  ·  " + meta.niveau)]
    #v(1.75cm)
    #set text(fill: encre)
    #text(font: police-titre, size: 34pt, weight: "bold")[#meta.titre]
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

  // --- Guide de lecture et appareil critique ---------------------
  variante-state.update(variante)

  page(columns: 1)[
    #set par(justify: false)
    #text(font: police-titre, size: 19pt, weight: "bold", fill: couleur)[Comment utiliser ce manuel ?]
    #v(0.1cm)
    #text(size: 9pt, fill: encre-douce)[Les repères ci-dessous expliquent les principaux blocs. Leur présence dépend du support : cours, cahier d’activités ou guide de l’enseignant.]
    #v(0.25cm)
    #grid(columns: (1fr, 1fr), column-gutter: 8pt, row-gutter: 7pt,
      boite("Ouverture / Je m’interroge", couleur-retiens, [La situation lance le chapitre ; les questions font émerger les idées de départ.], pictogramme: "◈", compact: true),
      boite("Je revois / Mots-clés", couleur-astuce, [Un rappel des acquis et le vocabulaire utile pour comprendre la suite.], pictogramme: "#", compact: true),
      boite("Je cherche / Activité", couleur-activite, [Observer, comparer, manipuler ou créer pour construire les apprentissages.], pictogramme: "⌕", compact: true),
      boite("Cours / Documents", couleur-retiens, [Le cours explique les notions ; les documents et encadrés apportent des exemples.], pictogramme: "▤", compact: true),
      boite("Je retiens / Schéma bilan", couleur-retiens, [Une synthèse pour retrouver les idées et relations essentielles.], pictogramme: "✓", compact: true),
      boite("Je réussis / Je me teste", couleur-exercice, [Une tâche guidée puis une vérification pour voir ce qui est acquis.], pictogramme: "✎", compact: true),
      boite("Je m’entraîne / Défi", couleur-activite, [S’exercer progressivement puis réinvestir les apprentissages dans un projet.], pictogramme: "★", compact: true),
      boite("Astuce / Attention", couleur-astuce, [Une aide de méthode ou un point de vigilance à garder en tête.], pictogramme: "!", compact: true),
      boite("Aides du guide", couleur-solution, [Corrigés et remédiations aident l’enseignant à accompagner les apprentissages.], pictogramme: "✓", compact: true),
    )
    #v(0.2cm)
    #block(width: 100%, breakable: false, inset: 7pt, fill: accent-pale, stroke: (left: 3pt + couleur), radius: 3pt)[
      #text(size: 8.5pt, weight: "bold", fill: accent-sombre)[Repères de navigation]
      #v(1pt)
      #set text(size: 9pt)
      Les modules regroupent les chapitres autour d’un thème. « Je fais le point » est le bilan du module, dans le cahier et le guide. Au début de chaque chapitre, « Dans ce chapitre » annonce les parties qui suivent.
    ]
  ]

  page(columns: 1)[
    #block(width: 100%, inset: (bottom: 8pt), stroke: (bottom: 1.2pt + couleur))[
      #text(size: 9pt, weight: "bold", tracking: 1pt, fill: couleur)[#upper[Sommaire]]
      #v(2pt)
      #text(font: police-titre, size: 19pt, weight: "bold")[#upper[Table des matières]]
    ]
    #v(0.45cm)
    #show outline.entry.where(level: 1): it => {
      v(1.15em, weak: true)
      if it.element.numbering == none {
        text(weight: "bold", fill: couleur)[#it]
      } else {
        strong[#it]
      }
    }
    #outline(title: none, depth: 1)
  ]

  context {
    let figures = query(selector(figure)).len()
    if figures > 0 {
      let tableaux = query(selector(figure.where(kind: table))).len()
      let images = query(selector(figure.where(kind: image))).len()
      let titre = if tableaux == 0 { "Liste des figures" }
        else if images == 0 { "Liste des tableaux" }
        else { "Liste des figures et tableaux" }
      page(columns: 1)[
        #block(width: 100%, inset: (bottom: 6pt), stroke: (bottom: 0.8pt + regle))[
          #text(size: 12pt, weight: "bold", fill: encre)[#titre]
        ]
        #v(0.45cm)
        #show outline.entry: it => {
          v(0.7em, weak: true)
          text(size: 9pt, fill: encre-douce)[#it]
        }
        #outline(title: none, target: selector(figure))
      ]
    }
  }

  // --- Contenu ---------------------------------------------------
  body

  if meta.at("annexes", default: none) != none {
    page(columns: 1)[
      #metadata(none) <module-etiquette>
      #include meta.annexes
    ]
  }
}
