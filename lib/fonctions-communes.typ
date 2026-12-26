// ---------------------------------------------------------------
// Fonctions communes aux blocs éditoriaux et pédagogiques.
// ---------------------------------------------------------------
#import "styles.typ": *
#import "configurations.typ": variante-state

// N’affiche un contenu que dans les variantes demandées
#let seulement(variantes, corps) = context {
  if variante-state.get() in variantes { corps }
}

// Cadre de base de la collection
#let boite(titre, couleur, corps, breakable: false, pictogramme: "", compact: false) = block(
  width: 100%,
  breakable: breakable,
  below: if compact { 0pt } else { 10pt },
  inset: if compact { 7pt } else { 11pt },
  radius: if compact { 4pt } else { 5pt },
  fill: couleur.lighten(92%),
  stroke: (
    left: if compact { 3pt } else { 3.5pt } + couleur,
    top: 0.5pt + couleur.lighten(70%),
    right: 0.5pt + couleur.lighten(70%),
    bottom: 0.5pt + couleur.lighten(70%),
  ),
)[
  #set par(justify: false)
  #grid(columns: (auto, 1fr), column-gutter: if compact { 6pt } else { 9pt }, align: horizon,
    box(
      width: if compact { 1.35em } else { 1.7em },
      height: if compact { 1.35em } else { 1.7em },
      fill: couleur,
      radius: if compact { 3pt } else { 4pt },
      align(center + horizon, text(
        font: police-picto,
        size: if compact { 8.5pt } else { 10pt },
        weight: "bold",
        fill: white,
      )[#pictogramme]),
    ),
    text(
      font: police-titre,
      size: if compact { 8.5pt } else { 10.5pt },
      weight: "bold",
      tracking: if compact { 0.1pt } else { 0.2pt },
      fill: couleur.darken(20%),
    )[#upper(titre)],
  )
  #v(if compact { 3pt } else { 6pt })
  #line(length: 100%, stroke: 0.4pt + couleur.lighten(60%))
  #v(if compact { 4pt } else { 7pt })
  #if compact { set text(size: 9pt) }
  #corps
]

// Rubrique générique, utilisée par les nouveaux blocs éditoriaux
#let rubrique(titre, couleur, pictogramme, corps, variantes: ("cours", "cahier", "guide"), breakable: false) = {
  seulement(variantes, boite(titre, couleur, corps, breakable: breakable, pictogramme: pictogramme))
}

#let bloc-correction(corps, titre: "Correction") = block(
  width: 100%,
  breakable: false,
  above: 6pt,
  inset: (x: 10pt, y: 7pt),
  fill: couleur-solution.lighten(94%),
  stroke: (left: 2pt + couleur-solution),
  radius: 3pt,
)[
  #text(font: police-titre, size: 9.5pt, weight: "bold", fill: couleur-solution)[#upper("✓ " + titre)]
  #v(3pt)
  #corps
]
