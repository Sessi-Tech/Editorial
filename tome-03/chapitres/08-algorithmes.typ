#import "/lib/blocs.typ": *

= Résoudre un problème avec un algorithme <ch-algorithmes>

#figure(image("../ressources/images/algorithme-parcours.svg", width: 72%), caption: [Un algorithme ordonne des actions et peut comporter un test])

#ouverture(
  accroche: [
    Avant de coder, il faut savoir expliquer clairement ce qu’on veut obtenir.
  ],
  question: [
    Comment décomposer un problème en étapes simples et vérifier qu’un algorithme fonctionne ?
  ],
)[
  Ce chapitre t’aide à passer d’un problème concret à une suite d’instructions ordonnée,
  avec des séquences, des répétitions et des conditions.
]

#je-revois[
  Tu sais déjà suivre une suite d’instructions et répéter une action.
  Tu vas préciser le problème à résoudre, ordonner les étapes et tester la procédure
  pour repérer les erreurs.
]

#mots-clefs[
  algorithme, séquence, répétition, condition, étape, test, erreur, correction
]

#je-m-interroge[
  - Comment expliquerais-tu à quelqu’un le chemin jusqu’à la cantine ?
  - Que se passe-t-il si deux instructions sont inversées ?
  - Comment faire répéter une action sans la réécrire plusieurs fois ?
]

#cours[
  Un *algorithme* est une suite ordonnée d'instructions qui permet de résoudre un problème. Avant de l'écrire, on précise le problème et le résultat attendu : que doit-on obtenir à la fin ? On décompose ensuite le travail en petites étapes simples, que l'on peut exécuter dans l'ordre.

  Une procédure peut être écrite avec des mots, dessinée avec des flèches ou représentée par des blocs. Elle peut contenir une *séquence* (des instructions l'une après l'autre), une *répétition* (refaire une action plusieurs fois) ou une *condition* (choisir une action selon une situation).
]

== Comprendre et décomposer

#cours[
  Pour préparer un sac de sport, le résultat attendu est un sac prêt pour l'activité. On peut décomposer le problème ainsi : vérifier l'activité, choisir les affaires nécessaires, les placer dans le sac, puis vérifier qu'on n'a rien oublié. Chaque étape doit être assez précise pour que quelqu'un d'autre puisse la suivre.
]

#definition("Algorithme")[
  Suite ordonnée d’instructions qui permet de résoudre un problème. On peut l’écrire
  avec des mots, des flèches ou des blocs.
]

#je-cherche(titre: "Tester une procédure")[
  Lis ces instructions : « Prends ton cartable. Ouvre-le. Mets le cahier dedans. Ferme-le. »
  Réponds :
  - Quel est le résultat attendu ?
  - Quelle étape manque si le cahier n’est pas sur la table ?
  - Que se passe-t-il si on ferme le cartable avant d’y mettre le cahier ?
  #document(titre: "Une procédure claire")[
    Une procédure précise indique le résultat attendu, les objets nécessaires
    et l’ordre des étapes.
  ]
]

#activite(titre: "Mettre les étapes en ordre")[
  En binôme, remettez ces instructions dans l'ordre pour préparer un goûter : poser une assiette, se laver les mains, prendre un fruit, ranger ce qui a servi. Expliquez pourquoi votre ordre fonctionne.
]

#schema-bilan[
  - *Problème* : préciser le résultat attendu.
  - *Décomposition* : découper en étapes simples et ordonnées.
  - *Séquence* : exécuter les unes après les autres.
  - *Répétition* : refaire une action plusieurs fois.
  - *Condition* : choisir selon une situation (« si … alors … sinon … »).
  - *Test* : suivre chaque étape, repérer l’erreur et corriger.
]

#je-retiens[
  - Je précise le problème et le résultat attendu.
  - Je découpe la solution en instructions simples et ordonnées.
  - Je teste la procédure, puis je corrige les instructions imprécises ou incorrectes.
]

#je-me-teste[
  Vérifie que tu reconnais les trois structures d’un algorithme.
  #choix-multiple(
    (
      [Une séquence exécute les instructions dans l’ordre.],
      [Une répétition choisit entre deux actions possibles.],
      [Une condition commence souvent par « si … alors … sinon … ».],
      [Tester une procédure aide à repérer une instruction mal placée.],
    ),
    titre: "Choisis les affirmations exactes",
    solution: [Affirmations exactes : 1, 3 et 4. La répétition refait une action ; c’est la condition qui choisit.],
  )
  - Pourquoi une instruction vague empêche-t-elle d’exécuter une procédure ?
  #lignes(n: 2)
]

#je-reussis(titre: "Corriger un trajet")[
  *Je comprends* : un robot doit avancer de deux cases puis tourner à droite.
  *Je réalise* : sa procédure est « tourner à droite, avancer d’une case, avancer d’une case ».
  Est-elle correcte ? Corrige-la si nécessaire.
  #coup-de-pouce[
    Vérifie l’ordre des actions et le résultat obtenu à la fin.
  ]
  #lignes(n: 3)
]

#je-mentraine(titre: "Écrire avec une répétition")[
  Écris une procédure qui fait avancer un robot de quatre cases en utilisant une seule
  instruction de répétition.
  #lignes(n: 2)
]

#defi-scientifique(titre: "Jeu de parcours")[
  Sur papier, dessine un quadrillage de 5 cases sur 5, un départ, une arrivée et deux obstacles.
  Écris l'algorithme qui conduit un personnage à l'arrivée. Utilise au moins une répétition
  et une condition. Échange ton plan avec un camarade, qui le teste sans deviner tes intentions.
  #cadre(h: 5cm)
  #lignes(n: 4)
]

#note-enseignant[
  Le défi se réalise entièrement au crayon. Le parcours peut être joué par un élève qui suit les instructions ; aucun logiciel ni robot n'est nécessaire.
]

#corrige[
  Test : 1 vrai, 2 faux, 3 vrai, 4 vrai. \\
  Je réussis : la procédure est incorrecte ; elle tourne d’abord au lieu d’avancer. Corriger : « avancer de deux cases, puis tourner à droite ». \\
  Je m’entraîne : « répéter 4 fois : avancer d’une case ».
]

#remediation[
  Faire exécuter la procédure pas à pas avec un pion ou au tableau. Faire verbaliser
  l’erreur avant de la corriger.
]

== Séquences, répétitions et conditions

#cours[
  Une *séquence* exécute les instructions dans l'ordre. Une *répétition* évite de réécrire plusieurs fois la même instruction : « répéter 4 fois : avancer d'une case ». Une *condition* permet de choisir : « si la case est occupée, tourner ; sinon, avancer ». Ces idées servent dans les activités quotidiennes comme dans un programme.
]

#astuce[
  Pour tester, suis les instructions une par une avec un crayon. Si tu ne sais pas quoi faire à une étape, l'instruction manque de précision.
]

#je-me-documente(titre: "Répéter et choisir")[
  Une *séquence* exécute les instructions les unes après les autres. Une *répétition*
  évite de réécrire une même action : « répéter 4 fois : avancer d’une case ». Une *condition*
  choisit entre deux possibilités : « si la case est libre, avancer ; sinon, s’arrêter ».
  Ces trois structures se retrouvent dans les jeux, les robots et les programmes informatiques.
]

#culture-sciences[
  Les algorithmes servent aussi à trier des données, à calculer un itinéraire ou à organiser
  un emploi du temps. Les mathématiciens étudient depuis longtemps des méthodes pour résoudre
  un problème en un nombre fini d’étapes.
]

#manipulation(titre: "Jouer une procédure")[
  Écris une procédure de quatre étapes pour dessiner une étoile ou ranger des livres.
  Un camarade l’exécute sans rien deviner. Note l’étape ambiguë et corrige-la.
]

#exercice(titre: "Repérer l'erreur", solution: [
  Le robot s'arrête avant d'avoir avancé de deux cases. \
  Correction : « avancer d'une case, avancer d'une case, s'arrêter » ou « répéter 2 fois : avancer d'une case ; puis s'arrêter ».
])[
  Un robot doit avancer de deux cases et s'arrêter. \
  Sa procédure est : « avancer d'une case, s'arrêter, avancer d'une case ». \
  Quel est le problème ? \
  Propose une correction.
  #lignes(n: 3)
]

#exercice(titre: "Écrire une procédure", solution: [
  Exemple : « Répéter 3 fois : si la case à droite est libre, avancer à droite ; sinon, s'arrêter. Puis, si la case au-dessus est libre, avancer ; sinon, s'arrêter. » \
  Les formulations peuvent varier si elles donnent des instructions claires et sûres.
])[
  Écris une suite d'instructions pour traverser un quadrillage de trois cases vers la droite, puis une case vers le haut. \
  Ajoute une condition pour le cas où la case suivante est bloquée.
  #lignes(n: 4)
]

#activite(titre: "Tester et améliorer")[
  Inventez une procédure pour ranger trois livres sur une étagère. Un camarade la suit exactement et signale les étapes ambiguës. Réécrivez ensemble la procédure pour les rendre plus précises.
]
