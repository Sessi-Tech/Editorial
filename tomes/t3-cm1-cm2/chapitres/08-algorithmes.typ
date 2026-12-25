#import "/lib/blocs.typ": *

= Résoudre un problème avec un algorithme <ch-algorithmes>

#figure(image("../images/algorithme-parcours.svg", width: 72%), caption: [Un algorithme ordonne des actions et peut comporter un test])

#je-revois[
  Tu sais déjà suivre une suite d’instructions et répéter une action.
  Tu vas préciser le problème à résoudre, ordonner les étapes et tester la procédure
  pour repérer les erreurs.
]

#mots-clefs[
  algorithme, séquence, répétition, condition, étape, test, erreur, correction
]

#cours[
  Un *algorithme* est une suite ordonnée d'instructions qui permet de résoudre un problème. Avant de l'écrire, on précise le problème et le résultat attendu : que doit-on obtenir à la fin ? On décompose ensuite le travail en petites étapes simples, que l'on peut exécuter dans l'ordre.

  Une procédure peut être écrite avec des mots, dessinée avec des flèches ou représentée par des blocs. Elle peut contenir une *séquence* (des instructions l'une après l'autre), une *répétition* (refaire une action plusieurs fois) ou une *condition* (choisir une action selon une situation).
]

== Comprendre et décomposer

#cours[
  Pour préparer un sac de sport, le résultat attendu est un sac prêt pour l'activité. On peut décomposer le problème ainsi : vérifier l'activité, choisir les affaires nécessaires, les placer dans le sac, puis vérifier qu'on n'a rien oublié. Chaque étape doit être assez précise pour que quelqu'un d'autre puisse la suivre.
]

#activite(titre: "Mettre les étapes en ordre")[
  En binôme, remettez ces instructions dans l'ordre pour préparer un goûter : poser une assiette, se laver les mains, prendre un fruit, ranger ce qui a servi. Expliquez pourquoi votre ordre fonctionne.
]

#je-retiens[
  - Je précise le problème et le résultat attendu.
  - Je découpe la solution en instructions simples et ordonnées.
  - Je teste la procédure, puis je corrige les instructions imprécises ou incorrectes.
]

== Séquences, répétitions et conditions

#cours[
  Une *séquence* exécute les instructions dans l'ordre. Une *répétition* évite de réécrire plusieurs fois la même instruction : « répéter 4 fois : avancer d'une case ». Une *condition* permet de choisir : « si la case est occupée, tourner ; sinon, avancer ». Ces idées servent dans les activités quotidiennes comme dans un programme.
]

#astuce[
  Pour tester, suis les instructions une par une avec un crayon. Si tu ne sais pas quoi faire à une étape, l'instruction manque de précision.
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

#exercice(titre: "Défi numérique — Jeu de parcours", solution: [
  Réponse libre. Vérifier que chaque déplacement est ordonné, que la répétition indique combien de fois agir, que la condition précise quoi faire près d'un obstacle et que le test mène bien à l'arrivée.
])[
  Sur papier, dessine un quadrillage de 5 cases sur 5, un départ, une arrivée et deux obstacles. Écris l'algorithme qui conduit un personnage à l'arrivée. Utilise au moins une répétition et une condition. Échange ton plan avec un camarade, qui le teste sans deviner tes intentions.
  #cadre(h: 5cm)
  #lignes(n: 4)
]
#note-enseignant[
  Le défi se réalise entièrement au crayon. Le parcours peut être joué par un élève qui suit les instructions ; aucun logiciel ni robot n'est nécessaire.
]
