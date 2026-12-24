#import "/lib/blocs.typ": *

= Programmer avec des blocs <ch-programmer-blocs>

#figure(image("../images/blocs-programmation.svg", width: 76%), caption: [Un événement déclenche un script qui combine actions, répétitions et conditions])

#cours[
  Dans un environnement de programmation par blocs, on assemble des blocs comme des pièces de puzzle. Chaque bloc représente une instruction. Scratch est un exemple de cet environnement, mais on peut aussi lire et inventer les programmes sur papier : il n'est pas nécessaire d'avoir accès au logiciel.

  Un projet peut contenir des personnages (appelés *sprites*) et des arrière-plans. Les blocs placés ensemble forment un script. On choisit un événement de départ, par exemple « quand on clique sur le drapeau », puis on ajoute les actions à exécuter.
]

== Déplacements, apparences et événements

#cours[
  Pour déplacer un personnage, on peut lui donner une direction et une distance. Des blocs d'apparence peuvent lui faire dire un texte, changer son costume ou montrer une émotion. Un *événement* déclenche le script : clic sur le drapeau, touche pressée ou message reçu.
]

#activite(titre: "Lire des blocs")[
  Sur papier, représente un script avec ces blocs dans l'ordre : « quand on appuie sur la touche espace », « avancer de 10 pas », « dire Bonjour ! ». Mime le résultat. Que faudrait-il changer pour recommencer le déplacement plusieurs fois ?
]

#je-retiens[
  - Un script est une suite de blocs reliés.
  - Un événement indique quand le script commence.
  - Une répétition simplifie les actions répétées ; une condition permet de réagir à une situation.
]

== Plusieurs personnages et plusieurs scènes

#cours[
  Plusieurs personnages peuvent avoir chacun leur script. Ils peuvent se transmettre un message : un personnage envoie « porte ouverte », un autre réagit à ce message. On peut aussi changer d'arrière-plan pour passer à une autre scène. Il faut prévoir l'ordre des événements pour que l'histoire reste compréhensible.
]

#cours[
  Une *variable* est une boîte qui garde une information que le programme peut consulter ou modifier, par exemple un score. Cette notion est à découvrir en CM2 : en CM1, on peut simplement observer l'idée et suivre l'exemple sans avoir à créer ou manipuler de variable.
]

#astuce[
  Avant d'assembler les blocs, écris le scénario en quelques étapes. Cela aide à choisir les événements et à repérer les scripts de chaque personnage.
]

#exercice(titre: "Compléter un script", solution: [
  « Quand la touche flèche droite est pressée » puis « avancer de 20 pas ». L'événement est la pression de la touche.
])[
  Un personnage doit avancer de 20 pas à chaque pression de la flèche droite. Écris les blocs dans l'ordre et indique l'événement déclencheur.
  #lignes(n: 3)
]

#exercice(titre: "Répéter et conditionner", solution: [
  Exemple : « quand on clique sur le drapeau ; répéter 3 fois [bondir] ; dire “terminé” ». Pour la condition, on peut placer dans la répétition « si le personnage touche l'obstacle, alors s'arrêter, sinon bondir ». L'ordre des blocs doit correspondre au comportement souhaité.
])[
  Décris en blocs un personnage qui fait trois bonds, puis dit « terminé ». Ajoute une condition : s'il touche un obstacle, il s'arrête.
  #lignes(n: 4)
]

#exercice(titre: "Défi numérique — Animation à plusieurs scènes", solution: [
  Réponse libre. Exemple : scène 1, au clic du drapeau le guide dit bonjour ; quand l'élève répond correctement, il envoie « bonne réponse ». À la réception du message, le décor change et le guide félicite le joueur. En CM2, une variable « score » peut augmenter de 1 à chaque bonne réponse.
])[
  Imagine une animation en deux scènes avec deux personnages. Sur papier, indique les arrière-plans, les événements, les actions de chaque personnage et le message qui fait passer à la deuxième scène. Ajoute une répétition ou une condition et, si tu es en CM2, un score conservé dans une variable.
  #cadre(h: 5cm)
  #lignes(n: 4)
]
#note-enseignant[
  Présenter les blocs comme une représentation à lire, assembler ou dessiner. L'accès à Scratch ou à un autre logiciel n'est pas requis ; le travail peut être réalisé oralement ou sur papier.
]
