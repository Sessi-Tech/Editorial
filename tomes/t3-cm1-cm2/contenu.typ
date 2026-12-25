// Ordre commun aux trois documents du tome 3.
// Les blocs de chaque chapitre déterminent ce qui apparaît dans chaque variante.
#import "/lib/blocs.typ": module, module-bilan, exercice, solution, lignes, je-retiens

#page(columns: 1)[
  #heading(level: 1, numbering: none)[Avant de commencer]

  #block(
    width: 100%,
    inset: 12pt,
    radius: 4pt,
    fill: rgb("#edf4ff"),
    stroke: (left: 3pt + rgb("#2a7de1")),
  )[
    #text(weight: "bold", fill: rgb("#245a91"))[Comment utiliser ce tome]
    #v(0.4em)
    Cette collection se lit avec le cours, le cahier d’activités et le guide de l’enseignant.
    Les mêmes numéros de chapitres facilitent le passage d’une partie à l’autre.
  ]

  #grid(columns: (1fr, 1fr), column-gutter: 14pt,
    [
      == Repères de niveau
      *CM1* : découvre les notions avec des exemples guidés.

      *CM2* : combine les notions, explique tes choix et prends plus d’initiatives.

      *★* : approfondissement facultatif.

      *Débranché* : activité réalisable sans ordinateur.
    ],
    [
      == Règles d’or
      - Respecte les appareils, les personnes et leurs créations.
      - Protége tes informations personnelles et tes mots de passe.
      - Demande l’aide d’un adulte avant une modification importante.
      - Teste, observe les erreurs et améliore ton travail.
    ],
  )

  #je-retiens[
    Au CM1–CM2, tu peux désormais expliquer comment fonctionne le numérique,
    produire des documents, analyser des données, programmer un projet et agir
    avec prudence. Toute découverte peut commencer sur papier ou avec un appareil partagé.
  ]
]

#module(
  1,
  "Architecture, réseaux et logiciels",
  chapitres: (
    [L’ordinateur et les appareils numériques],
    [Systèmes, applications et organisation des fichiers],
    [Découvrir les réseaux informatiques et Internet],
  ),
  objectifs: (
    [Identifier les rôles des composants et des appareils],
    [Organiser et sauvegarder ses fichiers],
    [Comprendre les réseaux et naviguer avec prudence],
  ),
  situation: [
    #block(
      width: 100%,
      inset: 10pt,
      radius: 4pt,
      fill: rgb("#fff7df"),
      stroke: (left: 2pt + rgb("#d98200")),
    )[
      #text(weight: "bold")[Situation de départ — Le matériel de la classe]
      #v(0.3em)
      Tu dois expliquer pourquoi un ordinateur fonctionne, ranger les travaux de la classe
      et mettre en place une connexion sûre. Quels mots et quels schémas te seront utiles ?
    ]
  ],
)
#include "chapitres/01-ordinateur.typ"
#include "chapitres/02-systemes-fichiers.typ"
#include "chapitres/03-reseaux-internet.typ"

#module-bilan("Architecture, réseaux et logiciels")[
  #exercice(
    titre: "Choisir le bon outil",
    solution: [
      a) logiciel \
      b) réseau \
      c) fichier (et un espace de stockage) \
      d) appareil ou périphérique d’entrée.
    ],
  )[
    Pour chaque situation, indique si tu as surtout besoin d’un appareil, d’un logiciel, d’un fichier ou d’un réseau : \
    a) écrire un texte \
    b) envoyer un document à un camarade \
    c) conserver une photo \
    d) saisir une réponse.
    #lignes(n: 4)
  ]
]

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
  situation: [
    #block(
      width: 100%,
      inset: 10pt,
      radius: 4pt,
      fill: rgb("#fff7df"),
      stroke: (left: 2pt + rgb("#d98200")),
    )[
      #text(weight: "bold")[Situation de départ — Présenter une enquête]
      #v(0.3em)
      Une classe a recueilli des résultats. À toi de les organiser, de les représenter
      clairement puis de présenter les conclusions dans un document adapté.
    ]
  ],
)
#include "chapitres/04-document-texte.typ"
#include "chapitres/05-tableur-donnees.typ"
#include "chapitres/06-presentation-numerique.typ"
#include "chapitres/07-creation-multimedia.typ"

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
]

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
  situation: [
    #block(
      width: 100%,
      inset: 10pt,
      radius: 4pt,
      fill: rgb("#fff7df"),
      stroke: (left: 2pt + rgb("#d98200")),
    )[
      #text(weight: "bold")[Situation de départ — Concevoir un parcours]
      #v(0.3em)
      Tu dois guider un personnage jusqu’à une arrivée, tenir compte des obstacles
      et transformer tes essais en une suite d’instructions fiable.
    ]
  ],
)
#include "chapitres/08-algorithmes.typ"
#include "chapitres/09-programmer-blocs.typ"
#include "chapitres/10-robot.typ"
#include "chapitres/11-jeu-educatif.typ"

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
]

#module(
  4,
  "Culture numérique, IA, éthique et développement durable",
  chapitres: (
    [Protéger ses données et agir en citoyen numérique],
    [Rechercher et vérifier l’information],
    [Comprendre l’intelligence artificielle],
    [Numérique, environnement et équilibre de vie],
  ),
  objectifs: (
    [Protéger ses données et communiquer avec respect],
    [Vérifier les informations et les réponses d’une IA],
    [Adopter des usages responsables et équilibrés],
  ),
  situation: [
    #block(
      width: 100%,
      inset: 10pt,
      radius: 4pt,
      fill: rgb("#fff7df"),
      stroke: (left: 2pt + rgb("#d98200")),
    )[
      #text(weight: "bold")[Situation de départ — Un message qui circule]
      #v(0.3em)
      Une information douteuse circule dans la classe. Comment la vérifier, protéger
      les personnes concernées et choisir un usage numérique raisonnable ?
    ]
  ],
)
#include "chapitres/12-citoyennete-numerique.typ"
#include "chapitres/13-recherche-information.typ"
#include "chapitres/14-intelligence-artificielle.typ"
#include "chapitres/15-sobriete-numerique.typ"

#module-bilan("Culture numérique, IA, éthique et développement durable")[
  #exercice(
    titre: "Vérifier avant d’agir",
    solution: [
      Vérifier l’auteur et la date. \
      Chercher l’information dans d’autres sources fiables. \
      Examiner le contexte de l’image. \
      Ne pas partager tant que le doute persiste. \
      Demander conseil à un adulte de confiance.
    ],
  )[
    Tu reçois en ligne une image étonnante accompagnée d’une affirmation. \
    Écris trois vérifications à faire avant de la partager. \
    Indique à qui demander de l’aide en cas de doute.
    #lignes(n: 4)
  ]
]
