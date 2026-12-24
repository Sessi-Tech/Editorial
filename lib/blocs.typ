// ---------------------------------------------------------------
// Blocs pédagogiques.
// Un même chapitre sert aux trois sorties (cours, cahier, guide) :
// chaque bloc s'affiche ou non selon la variante en cours.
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

// Cadre de base
#let boite(titre, couleur, corps, breakable: true, pictogramme: "") = block(
  width: 100%,
  breakable: breakable,
  inset: 10pt,
  radius: 4pt,
  fill: couleur.lighten(88%),
  stroke: (left: 3pt + couleur),
)[
  #grid(columns: (auto, 1fr), column-gutter: 0.45em,
    text(size: 12pt, weight: "bold", fill: couleur.darken(25%))[#pictogramme],
    text(weight: "bold", fill: couleur.darken(25%))[#titre],
  )
  #v(0.3em)
  #corps
]

// --- Contenu de cours -------------------------------------------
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
        stroke: (top: 0.6pt + luma(175)),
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
          stroke: (top: 0.6pt + luma(175)),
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
  boite("Note pour l'enseignant", couleur-enseignant, corps, pictogramme: "●"),
)

// --- Aides pour le cahier ---------------------------------------
// n lignes pour écrire la réponse
#let lignes(n: 3) = seulement(("cahier",), {
  for _ in range(n) {
    v(1.4em)
    line(length: 100%, stroke: 0.5pt + luma(170))
  }
})

// cadre vide pour dessiner ou coller
#let cadre(h: 4cm) = seulement(("cahier",), block(
  width: 100%,
  height: h,
  stroke: 0.7pt + luma(150),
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
// Page de séparation d'un module (titre de niveau 1 non numéroté)
#let module(n, titre, chapitres: (), objectifs: ()) = {
  heading(level: 1, numbering: none)[Module #n — #titre]
  block(
    width: 100%,
    inset: 12pt,
    radius: 4pt,
    fill: couleur-retiens.lighten(92%),
    stroke: (left: 2pt + couleur-retiens),
  )[
    #grid(columns: (1fr, 1fr), column-gutter: 18pt,
      [
        #text(weight: "bold", fill: couleur-retiens.darken(25%))[Chapitres]
        #v(0.4em)
        #list(..chapitres)
      ],
      [
        #text(weight: "bold", fill: couleur-retiens.darken(25%))[Objectifs]
        #v(0.4em)
        #list(..objectifs)
      ],
    )
  ]
}

#let module-bilan(titre) = heading(level: 1, numbering: none)[Je fais le point — #titre]
