// ---------------------------------------------------------------
// Activités, atelier des sciences et réinvestissement.
// ---------------------------------------------------------------
#import "styles.typ": *
#import "fonctions-communes.typ": *

// Activité ponctuelle (commune aux trois documents)
#let activite(titre: none, solution: none, corps) = {
  let intitule = if titre == none [Activité] else [Activité — #titre]
  boite(intitule, couleur-activite, {
    corps
    if solution != none {
      seulement(("guide",), bloc-correction(solution, titre: "Piste de correction"))
    }
  }, breakable: solution == none, pictogramme: "◆")
}

// Atelier des sciences : expérimentation, manipulation, fabrication
#let atelier-sciences(titre: none, solution: none, corps) = {
  let intitule = if titre == none [L’atelier des sciences] else [L’atelier des sciences — #titre]
  rubrique(intitule, couleur-activite, "⚙", {
    corps
    if solution != none {
      seulement(("guide",), bloc-correction(solution, titre: "Piste de correction"))
    }
  })
}

#let manipulation(titre: none, corps) = {
  let intitule = if titre == none [Manipulation] else [Manipulation — #titre]
  rubrique(intitule, couleur-activite, "⚙", corps)
}

// Mon défi scientifique : réinvestissement dans une situation nouvelle
#let defi-scientifique(titre: none, corps) = {
  let intitule = if titre == none [Mon défi scientifique] else [Mon défi scientifique — #titre]
  rubrique(intitule, couleur-activite, "★", corps)
}

#let projet(titre: none, corps) = {
  let intitule = if titre == none [Projet] else [Projet — #titre]
  rubrique(intitule, couleur-activite, "★", corps)
}
