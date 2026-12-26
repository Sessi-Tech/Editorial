// Module — ouverture, chapitres et bilan.
#import "/lib/blocs.typ": *

#module(
  2,
  "Bureautique, données et création multimédia",
  chapitres: (
    [Produire et mettre en forme un document texte],
    [Découvrir le tableur et représenter des données],
    [Créer une présentation numérique],
    [Créer des images, des sons et des vidéos],
  ),
  objectifs: (
    [Créer des documents lisibles et bien organisés],
    [Calculer et représenter des données],
    [Produire et présenter un contenu multimédia],
  ),
  competences: (
    [Mettre en page un document texte],
    [Utiliser un tableur et un graphique],
    [Préparer une présentation et une production multimédia],
  ),
  situation: [
    #situation(titre: "Présenter une enquête")[
      Une classe a recueilli des résultats. À toi de les organiser, de les représenter
      clairement puis de présenter les conclusions dans un document adapté.
    ]
  ],
  question: [
    Quels outils choisir pour écrire, calculer, représenter et présenter les résultats d’une enquête ?
  ],
)
#include "../chapitres/04-document-texte.typ"
#include "../chapitres/05-tableur-donnees.typ"
#include "../chapitres/06-presentation-numerique.typ"
#include "../chapitres/07-creation-multimedia.typ"

#module-bilan("Bureautique, données et création multimédia")[
  #exercice(
    titre: "Préparer une production",
    solution: [
      Saisir les réponses : un tableur. \
      Faire un calcul : un tableur. \
      Représenter les résultats : un tableur, avec un graphique. \
      Présenter à la classe : un logiciel de présentation. \
      Explication : ces outils organisent les réponses, calculent et exposent les conclusions.
    ],
  )[
    Tu dois présenter les résultats d’une enquête de classe. \
    Quel outil utiliserais-tu pour saisir les réponses, faire un calcul, représenter les résultats et les présenter à la classe ? \
    Explique ton choix.
    #lignes(n: 4)
  ]

  #je-me-teste[
    Choisis l’outil adapté à chaque production et justifie ton choix.
    #complete(
      titre: "Associe chaque outil à son usage",
      trous: (
        "Pour rédiger un article illustré : un logiciel de ___.",
        "Pour calculer et représenter des données : un ___.",
        "Pour préparer un exposé oral : un logiciel de ___.",
      ),
    )
  ]

  #corrige[
    Exercice « Préparer une production » : tableur pour saisir et calculer ; graphique du tableur pour représenter ; logiciel de présentation pour exposer. \\
    Test : traitement de texte ; tableur ; présentation.
  ]

  #remediation[
    Faire choisir l’outil à partir de verbes d’action : écrire, calculer, représenter, présenter.
    Faire justifier chaque choix par la tâche réalisée, pas par la préférence personnelle.
  ]
]
