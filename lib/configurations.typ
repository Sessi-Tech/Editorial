// ---------------------------------------------------------------
// Configuration commune : supports, libellés et variante courante.
// ---------------------------------------------------------------

// Variante courante, positionnée par manuel() dans gabarit.typ
#let variante-state = state("variante", "cours")

// Les trois supports de chaque tome
#let variantes = ("cours", "cahier", "guide")

// Libellés des trois documents produits pour chaque tome
#let libelles = (
  cours: "Livre de cours",
  cahier: "Cahier d’activités",
  guide: "Guide de l’enseignant",
)
