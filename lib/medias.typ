// ---------------------------------------------------------------
// Ressources numériques et médias complémentaires.
// ---------------------------------------------------------------
#import "styles.typ": *
#import "fonctions-communes.typ": *

// Renvoi vers une ressource numérique (vidéo, animation, simulation, etc.)
#let ressource-numerique(titre, url, description: none, type: none) = boite(
  "Ressource numérique" + if titre != none { " — " + titre } else { "" },
  couleur-notion, {
    if type != none {
      text(size: 9pt, fill: encre-douce)[Type : #type]
      v(0.25em)
    }
    if description != none {
      description
      v(0.25em)
    }
    link(url)[#url]
  },
  pictogramme: "↗",
)

// Encadré « Mon espace sciences »
#let espace-sciences(corps) = boite(
  "Mon espace sciences",
  couleur-notion,
  corps,
  pictogramme: "◈",
)
