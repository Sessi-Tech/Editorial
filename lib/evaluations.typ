// ---------------------------------------------------------------
// Évaluation, entraînement, corrigés et remédiation.
// ---------------------------------------------------------------
#import "styles.typ": *
#import "fonctions-communes.typ": *
#import "exercices.typ": case

// Exercice à choix multiple
#let choix-multiple(titres, solution: none, titre: none) = {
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
        grid(columns: (1fr, auto), column-gutter: 8pt, align: horizon,
          text(font: police-texte, size: 9.5pt, fill: encre)[#t],
          align(right, case),
        )
      }
      if solution != none {
        seulement(("guide",), bloc-correction(solution))
      }
    }, breakable: false, pictogramme: "✎")
  })
}

// Auto-évaluation de fin de chapitre
#let je-me-teste(corps) = rubrique("Je me teste", couleur-exercice, "✓", corps)

// Résolution guidée
#let je-reussis(titre: none, corps) = {
  let intitule = if titre == none [Je réussis] else [Je réussis — #titre]
  rubrique(intitule, couleur-exercice, "→", corps)
}

// Entraînement complémentaire
#let je-mentraine(titre: none, corps) = {
  let intitule = if titre == none [Je m’entraîne] else [Je m’entraîne — #titre]
  rubrique(intitule, couleur-exercice, "◆", corps)
}

// Corrigés réservés au guide pédagogique
#let corrige(corps) = seulement(
  ("guide",),
  boite("Corrigé", couleur-solution, corps, pictogramme: "✓"),
)

#let remediation(corps) = seulement(
  ("guide",),
  boite("Remédiation", couleur-enseignant, corps, pictogramme: "↶"),
)
