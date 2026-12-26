// ---------------------------------------------------------------
// Exercices, corrigés, tableaux, glossaire et aides de réponse.
// ---------------------------------------------------------------
#import "styles.typ": *
#import "configurations.typ": *
#import "fonctions-communes.typ": *

// --- Outils d’association et de complétion ----------------------
#let association(terme1, terme2, definition1, definition2) = block(
  width: 100%,
  breakable: false,
  below: 10pt,
  inset: 11pt,
  radius: 5pt,
  fill: couleur-notion.lighten(92%),
  stroke: (
    left: 3.5pt + couleur-notion,
    top: 0.5pt + couleur-notion.lighten(70%),
    right: 0.5pt + couleur-notion.lighten(70%),
    bottom: 0.5pt + couleur-notion.lighten(70%),
  ),
)[
  #grid(columns: (auto, 1fr), column-gutter: 9pt, align: horizon,
    box(
      width: 1.7em,
      height: 1.7em,
      fill: couleur-notion,
      radius: 4pt,
      align(center + horizon, text(
        font: police-picto,
        size: 10pt,
        weight: "bold",
        fill: white,
      )[#"≈"]),
    ),
    text(
      font: police-titre,
      size: 10.5pt,
      weight: "bold",
      tracking: 0.2pt,
      fill: couleur-notion.darken(20%),
    )[#("Association : " + terme1 + " — " + terme2)],
  )
  #v(6pt)
  #line(length: 100%, stroke: 0.4pt + couleur-notion.lighten(60%))
  #v(7pt)
  #block(inset: (y: 3pt), stroke: (bottom: 0.4pt + couleur-notion.lighten(65%)))[
    #text(weight: "bold", fill: couleur-notion)[#terme1]
    #text(fill: encre-douce)[ — ]
    #text(font: police-texte, size: 9.5pt, fill: encre)[#definition1]
  ]
  #v(5pt)
  #block(inset: (y: 3pt))[
    #text(weight: "bold", fill: couleur-notion)[#terme2]
    #text(fill: encre-douce)[ — ]
    #text(font: police-texte, size: 9.5pt, fill: encre)[#definition2]
  ]
]

#let complete(titre: none, texte: none, trous: ()) = block(
  width: 100%,
  breakable: false,
  below: 10pt,
  inset: 11pt,
  radius: 5pt,
  fill: couleur-astuce.lighten(92%),
  stroke: (
    left: 3.5pt + couleur-astuce,
    top: 0.5pt + couleur-astuce.lighten(70%),
    right: 0.5pt + couleur-astuce.lighten(70%),
    bottom: 0.5pt + couleur-astuce.lighten(70%),
  ),
)[
  #grid(columns: (auto, 1fr), column-gutter: 9pt, align: horizon,
    box(
      width: 1.7em,
      height: 1.7em,
      fill: couleur-astuce,
      radius: 4pt,
      align(center + horizon, text(
        font: police-picto,
        size: 10pt,
        weight: "bold",
        fill: white,
      )[#"□"]),
    ),
    text(
      font: police-titre,
      size: 10.5pt,
      weight: "bold",
      tracking: 0.2pt,
      fill: couleur-astuce.darken(20%),
    )[#upper(titre)],
  )
  #v(6pt)
  #line(length: 100%, stroke: 0.4pt + couleur-astuce.lighten(60%))
  #v(7pt)
  #if trous != () {
    for trou in trous {
      v(0.55em)
      block(
        width: 100%,
        inset: (x: 8pt, y: 5pt),
        fill: white,
        stroke: (bottom: 0.5pt + regle),
        radius: 2pt,
      )[#text(font: police-texte, size: 9.5pt, fill: encre)[#trou]]
    }
  }
]

// --- Exercices (numérotés par chapitre : 3.1, 3.2, ...) ---------
#let exercice(titre: none, solution: none, corps) = {
  let num = context {
    let c = counter(heading).get().first()
    let e = counter("exercice").get().first()
    str(c) + "." + str(e)
  }
  let intitule = if titre == none [Exercice #num] else [Exercice #num — #titre]
  seulement(("cahier", "guide"), {
    counter("exercice").step()
    boite(intitule, couleur-exercice, {
      corps
      if solution != none {
        seulement(("guide",), bloc-correction(solution))
      }
    }, breakable: false, pictogramme: "✎")
  })
}

#let solution(corps) = seulement(
  ("guide",),
  boite("Solution", couleur-solution, corps, pictogramme: "✓"),
)

#let coup-de-pouce(corps) = rubrique(
  "Coup de pouce",
  couleur-astuce,
  "✦",
  corps,
  variantes: ("cahier", "guide"),
)

// --- Tableaux et glossaire --------------------------------------
// Tableau aux couleurs de la collection, avec légende numérotée facultative
#let tableau(colonnes, caption: none, ..cellules) = {
  let t = table(
    columns: colonnes,
    inset: (x: 8pt, y: 6pt),
    stroke: (bottom: 0.5pt + regle),
    ..cellules.pos(),
  )
  if caption == none { t } else { figure(kind: table, caption: caption, t) }
}

// Liste alphabétique de définitions
#let glossaire(entrees) = {
  for (terme, definition) in entrees {
    block(
      width: 100%,
      inset: (y: 4.5pt),
      stroke: (bottom: 0.4pt + regle),
      breakable: false,
    )[
      #text(weight: "bold", fill: couleur-retiens)[#terme]
      #text(fill: encre-douce)[ — ]
      #definition
    ]
  }
}

// --- Aides pour le cahier ---------------------------------------
// n lignes pour écrire la réponse
#let lignes(n: 3) = seulement(("cahier",), {
  for _ in range(n) {
    v(1.4em)
    line(length: 100%, stroke: 0.5pt + regle)
  }
})

// cadre vide pour dessiner ou coller
#let cadre(h: 4cm) = seulement(("cahier",), block(
  width: 100%,
  height: h,
  fill: surface,
  stroke: 0.7pt + regle,
  radius: 3pt,
))

// case à cocher : #case Texte
#let case = box(
  width: 1em,
  height: 1em,
  fill: white,
  stroke: 0.8pt + encre-douce,
  radius: 2pt,
  baseline: 0.1em,
)
