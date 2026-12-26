#import "/lib/blocs.typ": *

= Du programme au robot <ch-robot>

#figure(image("../ressources/images/robot-capteurs-actionneurs.svg", width: 76%), caption: [Le capteur reçoit une information ; l’actionneur agit])

#ouverture(
  accroche: [
    Un robot ne devine pas : il reçoit des informations et exécute des consignes précises.
  ],
  question: [
    Comment un programme permet-il à un robot de percevoir son environnement et d’agir ?
  ],
)[
  Ce chapitre t’aide à distinguer capteurs et actionneurs, à écrire des consignes
  adaptées et à prévoir les limites d’une mission.
]

#je-revois[
  Tu sais déjà écrire une séquence, une répétition et une condition. Tu vas appliquer
  ces structures à un robot qui doit percevoir des informations et agir en conséquence.
]

#mots-clefs[
  robot, programme, consigne, capteur, actionneur, condition, déplacement, limite,
  sécurité
]

#je-m-interroge[
  - Comment un robot sait-il qu’un obstacle se trouve devant lui ?
  - Quelle différence y a-t-il entre détecter et agir ?
  - Que se passe-t-il si une consigne ne correspond pas aux capacités du robot ?
]

#cours[
  Un *robot* est une machine programmable qui peut accomplir des tâches. Certains robots se déplacent, d'autres manipulent des objets ou aident à observer. Un programme donne des consignes ; le robot les exécute selon ses possibilités.

  Un *capteur* reçoit une information sur l'environnement, par exemple la présence d'un obstacle ou la lumière. Un *actionneur* réalise une action : faire tourner une roue, allumer une lampe ou produire un son.
]

== Consignes et actions

#cours[
  Une consigne associe une instruction à une action : « avancer » fait tourner les roues vers l'avant. Pour qu'un robot réagisse à son environnement, le programme peut utiliser une condition : « si un obstacle est détecté, s'arrêter ; sinon, avancer ». Le robot ne comprend pas une intention vague : les instructions doivent être adaptées à ses capteurs et actionneurs.
]

#definition("Capteur et actionneur")[
  Un capteur reçoit une information sur l’environnement (obstacle, lumière, distance).
  Un actionneur réalise une action (roue, lampe, haut-parleur).
]

#je-cherche(titre: "Analyser une réaction")[
  Observe le schéma du robot. Réponds :
  - Quel élément détecte l’obstacle ?
  - Quel élément arrête les roues ?
  - Que se passerait-il si le programme ne contenait pas de condition ?
  #document(titre: "Percevoir puis agir")[
    Le capteur fournit une information au programme. Le programme décide, puis commande
    un actionneur adapté.
  ]
]

#activite(titre: "Associer les éléments")[
  Pour chacun de ces exemples, indique s'il s'agit d'un capteur ou d'un actionneur : détecteur d'obstacle, roue motorisée, lampe, détecteur de lumière. Explique à quoi sert chaque élément.
]

#schema-bilan[
  - *Robot* : machine programmable qui perçoit et agit.
  - *Capteur* : reçoit une information (obstacle, lumière, distance).
  - *Actionneur* : réalise une action (roue, lampe, son).
  - *Programme* : associe consignes et conditions adaptées aux capteurs.
  - *Limite* : prévoir ce que le robot ne sait pas reconnaître et assurer la surveillance.
]

#je-retiens[
  - Le programme fournit des consignes que le robot exécute.
  - Un capteur reçoit une information ; un actionneur réalise une action.
  - Une condition permet d'adapter l'action à une information détectée.
]

#je-me-teste[
  Vérifie que tu distingues perception et action.
  #choix-multiple(
    (
      [Un capteur de distance fournit une information au programme.],
      [Un moteur de roue est un capteur.],
      [Une condition peut déclencher l’arrêt si un obstacle est détecté.],
      [Un robot comprend automatiquement une intention vague.],
    ),
    titre: "Choisis les affirmations exactes",
    solution: [Affirmations exactes : 1 et 3. Le moteur est un actionneur ; un robot a besoin d’instructions précises.],
  )
  #association(
    "Capteur", "Actionneur",
    "Détecteur d’obstacle, capteur de lumière.",
    "Roue motorisée, lampe, haut-parleur.",
  )
  #lignes(n: 2)
]

#je-reussis(titre: "Écrire une consigne conditionnelle")[
  *Je comprends* : un robot doit avancer si la case devant est libre, sinon s’arrêter.
  *Je réalise* : écris la consigne correspondante, puis ajoute une instruction pour tourner
  à gauche après avoir avancé.
  #coup-de-pouce[
    Utilise la forme « si … alors … sinon … », puis ajoute l’action suivante.
  ]
  #lignes(n: 3)
]

#je-mentraine(titre: "Prévoir une limite")[
  Un robot équipé seulement d’un capteur d’obstacle devant lui doit parcourir une pièce.
  Cite une situation qu’il ne pourra pas détecter et une précaution à prendre.
  #lignes(n: 3)
]

#defi-scientifique(titre: "Mission utile")[
  Imagine une mission pour un robot (par exemple guider quelqu'un ou transporter un objet).
  Dessine son parcours ou décris-le sur papier. Précise un capteur, un actionneur, les
  consignes, une répétition ou une condition, puis une limite de la mission.
  #cadre(h: 5cm)
  #lignes(n: 4)
]

#note-enseignant[
  Toutes les activités peuvent être réalisées avec un pion sur une grille ou par mime. Ne pas supposer l'accès à un robot ni à un simulateur.
]

#corrige[
  Test : 1 vrai, 2 faux, 3 vrai, 4 faux. \\
  Je réussis : « si la case devant est libre, alors avancer d’une case, sinon s’arrêter ; tourner à gauche ». \\
  Je m’entraîne : un obstacle sur le côté ou derrière, un sol glissant, une marche ; prévoir un adulte ou un espace dégagé.
]

#remediation[
  Faire jouer le rôle du robot par un élève qui ne voit que les consignes écrites.
  Refaire classer des images ou des mots en deux colonnes : capteur, actionneur.
]

== Programmer un déplacement

#cours[
  On peut préparer un déplacement sous forme de blocs, le simuler sur une grille ou le jouer en déplaçant un pion. Par exemple : « quand le parcours commence ; répéter 2 fois [avancer d'une case] ; si un obstacle est devant, s'arrêter, sinon tourner à droite ». Le test aide à vérifier que les consignes conduisent au bon endroit.
]

#attention[
  Un robot ne sait pas toujours reconnaître toutes les situations. Il faut prévoir les limites de ses capteurs et ne pas lui confier une tâche dangereuse sans surveillance.
]

#je-me-documente(titre: "Des robots dans notre vie")[
  Certains robots fabriquent des objets dans les usines, explorent des milieux difficiles
  ou assistent des personnes. D’autres sont utilisés pour apprendre à programmer. Dans tous
  les cas, un robot exécute un programme et reste limité par ses capteurs, ses actionneurs
  et la qualité des consignes reçues.
]

#culture-sciences[
  Les premiers automates étaient mécaniques. Aujourd’hui, des robots sous-marins explorent
  les fonds marins et des sondes robotisées étudient d’autres planètes. Chaque mission
  combine des capteurs, un programme et des décisions humaines.
]

#atelier-sciences(titre: "Programmer un robot sur grille")[
  Sur une grille dessinée, place un point de départ, une arrivée et un obstacle. Écris un
  programme en blocs papier : « quand le parcours commence ; répéter … ; si obstacle devant,
  alors s’arrêter, sinon avancer ». Fais exécuter le programme par un camarade qui déplace
  un pion.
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
