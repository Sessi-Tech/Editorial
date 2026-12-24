// ---------------------------------------------------------------
// Thème commun à toute la collection
// (la couleur et la taille de texte propres à chaque tome sont
//  définies dans tomes/<tome>/meta.typ)
// ---------------------------------------------------------------

// Polices : placer les fichiers .ttf/.otf dans fonts/ (voir fonts/README.md).
// Si la première n'est pas trouvée, Typst prend la suivante.
#let police-texte = ("Lexend", "DejaVu Sans")
#let police-code = ("DejaVu Sans Mono",)

// Couleurs sémantiques des blocs (identiques dans tous les tomes)
#let couleur-retiens = rgb("#1f6feb")
#let couleur-astuce = rgb("#d98200")
#let couleur-attention = rgb("#d1342f")
#let couleur-exercice = rgb("#7a4bd1")
#let couleur-solution = rgb("#1f8a4c")
#let couleur-enseignant = rgb("#5b6770")
#let couleur-activite = rgb("#0f9aa8")

// Libellés des trois documents produits pour chaque tome
#let libelles = (
  cours: "Livre de cours",
  cahier: "Cahier d'activités",
  guide: "Guide de l'enseignant",
)
