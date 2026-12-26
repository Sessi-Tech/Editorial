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
#let boite(titre, couleur, corps, breakable: false, pictogramme: "") = block(
  width: 100%,
  breakable: breakable,
  below: 10pt,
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
