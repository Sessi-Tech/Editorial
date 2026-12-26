// ---------------------------------------------------------------
// Rubriques de chapitre : ouverture, questionnement, recherche,
// documentation, culture scientifique, synthèse et repères.
// ---------------------------------------------------------------
#import "styles.typ": *
#import "configurations.typ": *
#import "fonctions-communes.typ": *

// Notion clé encadrée
#let notion(terme, definition) = boite(
  "Notion — " + terme,
  couleur-notion,
  definition,
  breakable: false,
  pictogramme: "◈",
)

// Définition de vocabulaire scientifique
#let definition(terme, corps) = rubrique(
  "Définition — " + terme,
  couleur-notion,
  "◈",
  corps,
  breakable: false,
)

// Situation de départ (commune aux trois documents)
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

// --- Rubriques du parcours de chapitre ---------------------------
#let ouverture(accroche: none, question: none, corps) = rubrique(
  "Ouverture du chapitre",
  couleur-retiens,
  "◈", {
    if accroche != none {
      block(inset: (bottom: 5pt), text(size: 11.5pt, weight: "bold", fill: couleur-retiens.darken(20%))[#accroche])
    }
    if question != none {
      block(inset: (bottom: 5pt), text(style: "italic", fill: encre-douce)[#question])
    }
    corps
  },
)

#let je-m-interroge(corps) = rubrique(
  "Je m’interroge",
  couleur-activite,
  "?",
  corps,
)

#let je-cherche(titre: none, corps) = {
  let intitule = if titre == none [Je cherche] else [Je cherche — #titre]
  rubrique(intitule, couleur-activite, "⌕", corps)
}

#let je-me-documente(titre: none, corps) = {
  let intitule = if titre == none [Je me documente] else [Je me documente — #titre]
  rubrique(intitule, couleur-retiens, "▤", corps)
}

#let culture-sciences(titre: none, corps) = {
  let intitule = if titre == none [Culture Sciences] else [Culture Sciences — #titre]
  rubrique(intitule, couleur-notion, "✦", corps)
}

#let le-sais-tu(corps) = rubrique(
  "Le sais-tu ?",
  couleur-astuce,
  "✦",
  corps,
)

#let document(titre: none, corps) = {
  let intitule = if titre == none [Document] else [Document — #titre]
  rubrique(intitule, couleur-retiens, "▤", corps)
}

// --- Construction et mémorisation des connaissances ---------------
#let cours(corps) = seulement(("cours", "guide"), corps)

#let je-retiens(corps) = seulement(
  ("cours", "guide"),
  boite("Je retiens", couleur-retiens, corps, pictogramme: "✓"),
)

#let schema-bilan(titre: none, corps) = {
  let intitule = if titre == none [Schéma bilan] else [Schéma bilan — #titre]
  rubrique(intitule, couleur-retiens, "◈", corps, variantes: ("cours", "guide"))
}

#let je-revois(corps) = seulement(
  ("cours", "guide"),
  boite("Je revois", couleur-astuce, corps, pictogramme: "↶"),
)

#let mots-clefs(corps) = boite("Mots-clés", couleur-enseignant, corps, pictogramme: "#")

// --- Accompagnement et repères -----------------------------------
#let astuce(corps) = boite("Astuce", couleur-astuce, corps, pictogramme: "✦")
#let attention(corps) = boite("Attention", couleur-attention, corps, pictogramme: "!")

#let note-enseignant(corps) = seulement(
  ("guide",),
  boite("Note pour l’enseignant", couleur-enseignant, corps, pictogramme: "●"),
)
