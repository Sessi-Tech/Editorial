// Module — ouverture, chapitres et bilan.
#import "/lib/blocs.typ": *

#module(
  3,
  "Algorithmique, programmation et robotique",
  chapitres: (
    [Résoudre un problème avec un algorithme],
    [Programmer avec des blocs],
    [Du programme au robot],
    [Concevoir et réaliser un jeu éducatif],
  ),
  objectifs: (
    [Décomposer, ordonner et tester des instructions],
    [Programmer avec événements, boucles et conditions],
    [Concevoir, tester et améliorer une réalisation],
  ),
  competences: (
    [Écrire et tester un algorithme],
    [Lire et produire un script par blocs],
    [Concevoir un jeu et améliorer une solution],
  ),
  situation: [
    #situation(titre: "Concevoir un parcours")[
      Tu dois guider un personnage jusqu’à une arrivée, tenir compte des obstacles
      et transformer tes essais en une suite d’instructions fiable.
    ]
  ],
  question: [
    Comment passer d’une idée à une suite d’instructions claire, testable et réutilisable ?
  ],
)
#include "../chapitres/08-algorithmes.typ"
#include "../chapitres/09-programmer-blocs.typ"
#include "../chapitres/10-robot.typ"
#include "../chapitres/11-jeu-educatif.typ"

#module-bilan("Algorithmique, programmation et robotique")[
  #exercice(
    titre: "Déboguer un parcours",
    solution: [
      Il faut remplacer « avancer de quatre cases » par « avancer de trois cases ». \
      Séquence correcte : avancer de trois cases, tourner à gauche, avancer de deux cases.
    ],
  )[
    Un robot doit avancer de trois cases, tourner à gauche, puis avancer de deux cases. \
    Il avance de quatre cases avant de tourner. \
    Quelle instruction faut-il corriger ? \
    Écris la séquence correcte.
    #lignes(n: 3)
  ]

  #je-me-teste[
    Distingue les instructions qui se suivent de celles qui se répètent ou qui dépendent d’une condition.
    #choix-multiple(
      (
        [Une séquence exécute les instructions les unes après les autres.],
        [Une répétition choisit une action selon une situation.],
        [Une condition permet de refaire une action plusieurs fois.],
      ),
      titre: "Vrai ou faux",
      solution: [Seule la première affirmation est vraie. La répétition répète une action ; la condition choisit selon une situation.],
    )
  ]

  #corrige[
    Exercice « Déboguer un parcours » : remplacer « avancer de quatre cases » par « avancer de trois cases ». \\
    Test : séquence = suite ordonnée ; répétition = refaire ; condition = si… alors… sinon….
  ]

  #remediation[
    Rejouer le parcours avec un pion en oralisant chaque instruction.
    Refaire classer des exemples en trois colonnes : séquence, répétition, condition.
  ]
]
