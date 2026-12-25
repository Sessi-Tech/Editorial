// ---------------------------------------------------------------
// Blocs pédagogiques.
// Un même chapitre sert aux trois sorties (cours, cahier, guide) :
// chaque bloc s’affiche ou non selon la variante en cours.
//
//   bloc            cours  cahier  guide
//   #cours[]          x             x
//   #je-retiens[]     x             x
//   #activite[]       x      x      x
//   #exercice[]              x      x
//   #solution[]                     x
//   #note-enseignant[]              x
//   #astuce[] / #attention[]  x     x      x   (toujours)
//   texte brut        x      x      x   (toujours)
// ---------------------------------------------------------------
#import "theme.typ": *

// Variante courante, positionnée par manuel() dans gabarit.typ
#let variante-state = state("variante", "cours")

#let seulement(variantes, corps) = context {
  if variante-state.get() in variantes { corps }
}

// Cadre de base de la collection
#let boite(titre, couleur, corps, breakable: true, pictogramme: "") = block(
  width: 100%,
  breakable: breakable,
  inset: 11pt,
  radius: 5pt,
  fill: couleur.lighten(92%),
  stroke: (
    left: 3.5pt + couleur,
    top: 0.5pt + couleur.lighten(70%),
    right: 0.5pt + couleur.lighten(70%),
    bottom: 0.5pt + couleur.lighten(70%),
  ),
)[
  #grid(columns: (auto, 1fr), column-gutter: 9pt, align: horizon,
    box(
      width: 1.7em,
      height: 1.7em,
      fill: couleur,
      radius: 4pt,
      align(center + horizon, text(
        font: police-picto,
        size: 10pt,
        weight: "bold",
        fill: white,
      )[#pictogramme]),
    ),
    text(
      font: police-titre,
      size: 10.5pt,
      weight: "bold",
      tracking: 0.2pt,
      fill: couleur.darken(20%),
    )[#upper(titre)],
  )
  #v(6pt)
  #line(length: 100%, stroke: 0.4pt + couleur.lighten(60%))
  #v(7pt)
  #corps
]

// Notion clé encadrée (même modèle que les autres rubriques)
#let notion(terme, definition) = boite(
  "Notion — " + terme,
  couleur-notion,
  definition,
  breakable: false,
  pictogramme: "◈",
)

// Nouvel outil : association (associer deux éléments)
#let association(terme1, terme2, definition1, definition2) = block(
  width: 100%,
  breakable: false,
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
      )["≈"]),
    ),
    text(
      font: police-titre,
      size: 10.5pt,
      weight: "bold",
      tracking: 0.2pt,
      fill: couleur-notion.darken(20%),
    )["Association : #terme1 — #terme2"],
  )
  #v(6pt)
  #line(length: 100%, stroke: 0.4pt + couleur-notion.lighten(60%))
  #v(7pt)
  #grid(columns: (1fr, 1fr), column-gutter: 9pt, align: horizon,
    text(font: police-texte, size: 9.5pt, fill: encre)[#definition1],
    text(font: police-texte, size: 9.5pt, fill: encre)[#definition2],
  )
]

// Nouvel outil : compléter un texte
#let complete(titre: none, texte: none, trous: ()) = block(
  width: 100%,
  breakable: false,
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
      )["□"]),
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
  if trous != () {
    for (i, trou) in trous {
      v(0.8em)
      box(
        width: 100%,
        height: 2em,
        fill: white,
        stroke: (bottom: 0.5pt + regle),
        radius: 2pt,
      )[text(font: police-texte, size: 9.5pt, fill: encre)[trou]]
    }
  }
]

// Exercice choix multiple amélioré
#let choix-multiple(titres, solution: none) = {
  let num = context {
    let c = counter(heading).get().first()
    let e = counter("exercice").get().first()
    str(c) + "." + str(e)
  }
  let intitule = if titre == none [Choix multiple #num] else [Choix multiple #num — #titre]
  seulement(("cahier", "guide"), {
    counter("exercice").step()
    boite(intitule, couleur-exercice, {
      for t in titres {
        v(0.5em)
        grid(columns: (1fr, auto), column-gutter: 6pt, align: center,
          [text(font: police-texte, size: 9.5pt, fill: encre)[#t]],
          [box(
              width: 1em,
              height: 1em,
              stroke: 1pt,
              radius: 3pt,
              align(center, horizon),
              fill: white,
            )[#case]],
        )
      }
      if solution != none {
        seulement(("guide",), block(
          width: 100%,
          inset: (top: 7pt),
          stroke: (top: 0.6pt + regle),
        )[
          #text(weight: "bold", fill: couleur-solution)[✓ Correction]
          #v(0.25em)
          #solution
        ])
      }
    }, breakable: false, pictogramme: "✎")
  })
}

// --- Contenu de cours -------------------------------------------
// Situation de départ (scénario commun aux trois documents)
#let situation(titre: none, corps) = {
  let intitule = if titre == none [Situation de départ] else [Situation de départ — #titre]
  boite(intitule, couleur-astuce, corps, pictogramme: "★")
}

// Objectifs d’apprentissage (communs aux trois documents)
#let objectifs(corps) = boite(
  "Objectifs d’apprentissage",
  couleur-retiens,
  corps,
  pictogramme: "◎",
)

#let cours(corps) = seulement(("cours", "guide"), corps)

#let je-retiens(corps) = seulement(
  ("cours", "guide"),
  boite("Je retiens", couleur-retiens, corps, pictogramme: "✓"),
)

#let activite(titre: none, solution: none, corps) = {
  let intitule = if titre == none [Activité] else [Activité — #titre]
  boite(intitule, couleur-activite, {
    corps
    if solution != none {
      seulement(("guide",), block(
        width: 100%,
        inset: (top: 7pt),
        stroke: (top: 0.6pt + regle),
      )[
        #text(weight: "bold", fill: couleur-solution)[✓ Piste de correction]
        #v(0.25em)
        #solution
      ])
    }
  }, breakable: solution == none, pictogramme: "◆")
}

#let astuce(corps) = boite("Astuce", couleur-astuce, corps, pictogramme: "✦")
#let attention(corps) = boite("Attention", couleur-attention, corps, pictogramme: "!")

#let je-revois(corps) = seulement(
  ("cours", "guide"),
  boite("Je revois", couleur-astuce, corps, pictogramme: "↶"),
)

#let mots-clefs(corps) = boite("Mots-clés", couleur-enseignant, corps, pictogramme: "#")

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
        seulement(("guide",), block(
          width: 100%,
          inset: (top: 7pt),
          stroke: (top: 0.6pt + regle),
        )[
          #text(weight: "bold", fill: couleur-solution)[✓ Correction]
          #v(0.25em)
          #solution
        ])
      }
    }, breakable: false, pictogramme: "✎")
  })
}

#let solution(corps) = seulement(
  ("guide",),
  boite("Solution", couleur-solution, corps, pictogramme: "✓"),
)

#let note-enseignant(corps) = seulement(
  ("guide",),
  boite("Note pour l’enseignant", couleur-enseignant, corps, pictogramme: "●"),
)

// --- Tableaux et glossaire --------------------------------------
// Tableau aux couleurs de la collection, avec légende numérotée facultative
#let tableau(colonnes, caption: none, ..cellules) = {
  let t = table(columns: colonnes, inset: 6pt, ..cellules.pos())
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
  width: 0.85em,
  height: 0.85em,
  stroke: 0.8pt,
  radius: 1.5pt,
  baseline: 0.1em,
)

// --- Structure --------------------------------------------------
// Page de séparation d’un module (titre de niveau 1 non numéroté)
#let module(n, titre, chapitres: (), objectifs: (), situation: none) = {
  page(columns: 1)[
    #heading(level: 1, numbering: none)[Module #n — #titre]
    #block(
      width: 100%,
      inset: 13pt,
      radius: 5pt,
      fill: couleur-retiens.lighten(93%),
      stroke: (
        left: 3.5pt + couleur-retiens,
        top: 0.5pt + couleur-retiens.lighten(70%),
        right: 0.5pt + couleur-retiens.lighten(70%),
        bottom: 0.5pt + couleur-retiens.lighten(70%),
      ),
    )[
      #grid(columns: (1fr, 1fr), column-gutter: 18pt,
        [
          #text(font: police-titre, size: 9.5pt, weight: "bold", fill: couleur-retiens)[#upper[▣ Chapitres]]
          #v(0.45em)
          #list(..chapitres)
        ],
        [
          #text(font: police-titre, size: 9.5pt, weight: "bold", fill: couleur-retiens)[#upper[◎ Objectifs]]
          #v(0.45em)
          #list(..objectifs)
        ],
      )
    ]
    #if situation != none {
      v(0.5cm)
      situation
    }
  ]
}

#let module-bilan(titre, corps) = seulement(
  ("cahier", "guide"),
  page(columns: 1)[
    #heading(level: 1, numbering: none)[Je fais le point — #titre]
    #corps
  ],
)
