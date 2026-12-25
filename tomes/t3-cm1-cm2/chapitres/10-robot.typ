#import "/lib/blocs.typ": *

= Du programme au robot <ch-robot>

#figure(image("../images/robot-capteurs-actionneurs.svg", width: 76%), caption: [Le capteur reçoit une information ; l’actionneur agit])

#cours[
  Un *robot* est une machine programmable qui peut accomplir des tâches. Certains robots se déplacent, d'autres manipulent des objets ou aident à observer. Un programme donne des consignes ; le robot les exécute selon ses possibilités.

  Un *capteur* reçoit une information sur l'environnement, par exemple la présence d'un obstacle ou la lumière. Un *actionneur* réalise une action : faire tourner une roue, allumer une lampe ou produire un son.
]

== Consignes et actions

#cours[
  Une consigne associe une instruction à une action : « avancer » fait tourner les roues vers l'avant. Pour qu'un robot réagisse à son environnement, le programme peut utiliser une condition : « si un obstacle est détecté, s'arrêter ; sinon, avancer ». Le robot ne comprend pas une intention vague : les instructions doivent être adaptées à ses capteurs et actionneurs.
]

#activite(titre: "Associer les éléments")[
  Pour chacun de ces exemples, indique s'il s'agit d'un capteur ou d'un actionneur : détecteur d'obstacle, roue motorisée, lampe, détecteur de lumière. Explique à quoi sert chaque élément.
]

#je-retiens[
  - Le programme fournit des consignes que le robot exécute.
  - Un capteur reçoit une information ; un actionneur réalise une action.
  - Une condition permet d'adapter l'action à une information détectée.
]

== Programmer un déplacement

#cours[
  On peut préparer un déplacement sous forme de blocs, le simuler sur une grille ou le jouer en déplaçant un pion. Par exemple : « quand le parcours commence ; répéter 2 fois [avancer d'une case] ; si un obstacle est devant, s'arrêter, sinon tourner à droite ». Le test aide à vérifier que les consignes conduisent au bon endroit.
]

#attention[
  Un robot ne sait pas toujours reconnaître toutes les situations. Il faut prévoir les limites de ses capteurs et ne pas lui confier une tâche dangereuse sans surveillance.
]

#exercice(titre: "Capteur ou actionneur ?", solution: [
  Le capteur de distance ou détecteur d'obstacle fournit l'information. \
  Les moteurs des roues, qui sont des actionneurs, réalisent l'arrêt.
])[
  Un robot reçoit l'information « obstacle devant » puis arrête ses roues. \
  Quel élément fournit l'information ? \
  Quels éléments réalisent l'action ?
  #lignes(n: 3)
]

#exercice(titre: "Écrire une consigne", solution: [
  Exemple : « Si la case devant est libre, avancer d'une case ; sinon, s'arrêter. » \
  « Tourner à gauche. » \
  « Répéter 2 fois : avancer d'une case. »
])[
  Sur une grille, un robot doit avancer d'une case, tourner à gauche, puis avancer de deux cases. \
  Écris les instructions dans l'ordre. \
  Ajoute une condition si la première case est bloquée.
  #lignes(n: 4)
]

#activite(titre: "Usages et limites")[
  Choisissez une tâche utile qu'un robot pourrait accomplir à l'école ou à la maison. Dites quelle information il devrait détecter, quelle action il réaliserait et une situation qu'il pourrait mal comprendre.
]

#exercice(titre: "Défi numérique — Mission utile", solution: [
  Réponse libre. Vérifier que la mission est utile et réalisable, qu'un capteur et un actionneur sont identifiés correctement, que les consignes sont ordonnées et qu'une limite ou un risque est nommé.
])[
  Imagine une mission pour un robot (par exemple guider quelqu'un ou transporter un objet). Dessine son parcours ou décris-le sur papier. Précise un capteur, un actionneur, les consignes, une répétition ou une condition, puis une limite de la mission.
  #cadre(h: 5cm)
  #lignes(n: 4)
]
#note-enseignant[
  Toutes les activités peuvent être réalisées avec un pion sur une grille ou par mime. Ne pas supposer l'accès à un robot ni à un simulateur.
]
