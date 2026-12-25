// ---------------------------------------------------------------
// Thème commun à toute la collection
// Les couleurs et la taille de texte propres à chaque tome sont
// définies dans tomes/<tome>/meta.typ.
// ---------------------------------------------------------------

// Polices : placer les fichiers .ttf/.otf dans fonts/ (voir fonts/README.md).
// Si la première n'est pas trouvée, Typst prend la suivante.
// Lexend est optimisée pour la lecture rapide des enfants.
#let police-texte = ("Lexend", "Nunito", "Fredoka", "DejaVu Sans")
#let police-titre = ("Fredoka", "Lexend", "Nunito", "DejaVu Sans")
#let police-code = ("DejaVu Sans Mono",)
#let police-picto = ("DejaVu Sans", "Noto Sans Symbols2")

// Neutres éditoriaux (contraste AA sur fond blanc)
#let encre = rgb("#162532")
#let encre-douce = rgb("#485a6b")
#let regle = rgb("#d5dfe8")
#let surface = rgb("#f4f8fb")

// Couleurs sémantiques des blocs (identiques dans tous les tomes)
#let couleur-retiens = rgb("#1d5fa8")
#let couleur-astuce = rgb("#ad6900")
#let couleur-attention = rgb("#b6322c")
#let couleur-exercice = rgb("#6943a6")
#let couleur-solution = rgb("#1c7a4b")
#let couleur-enseignant = rgb("#4a5c6b")
#let couleur-activite = rgb("#0b7f8c")
#let couleur-notion = rgb("#0f766e")

// Libellés des trois documents produits pour chaque tome
#let libelles = (
  cours: "Livre de cours",
  cahier: "Cahier d’activités",
  guide: "Guide de l’enseignant",
)
