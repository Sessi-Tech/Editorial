#import "/lib/blocs.typ": *

= Programmer avec des blocs <ch-programmer-blocs>

#figure(image("../ressources/images/blocs-programmation.svg", width: 76%), caption: [Un événement déclenche un script qui combine actions, répétitions et conditions])

#ouverture(
  accroche: [
    Avec des blocs, un programme se lit comme une histoire : un événement déclenche une suite d’actions.
  ],
  question: [
    Comment assembler des blocs pour déplacer un personnage, réagir à un obstacle et transmettre un message ?
  ],
)[
  Ce chapitre t’aide à lire et à écrire des scripts par blocs, même sur papier,
  en utilisant événements, répétitions et conditions.
]

#je-revois[
  Tu sais déjà écrire une séquence d’instructions et repérer une étape mal placée.
  Tu vas maintenant organiser ces instructions en scripts déclenchés par des événements.
]

#mots-clefs[
  programmation par blocs, bloc, script, événement, séquence, répétition, condition,
  personnage, scène, message, variable
]

#je-m-interroge[
  - Qu’est-ce qui déclenche une action dans un jeu ou une animation ?
  - Comment faire répéter un déplacement sans recopier le bloc ?
  - Que doit faire un personnage quand il touche un obstacle ?
]

#cours[
  Dans un environnement de programmation par blocs, on assemble des blocs comme des pièces de puzzle. Chaque bloc représente une instruction. Scratch est un exemple de cet environnement, mais on peut aussi lire et inventer les programmes sur papier : il n'est pas nécessaire d'avoir accès au logiciel.

  Un projet peut contenir des personnages (appelés *sprites*) et des arrière-plans. Les blocs placés ensemble forment un script. On choisit un événement de départ, par exemple « quand on clique sur le drapeau », puis on ajoute les actions à exécuter.
]

== Déplacements, apparences et événements

#cours[
  Pour déplacer un personnage, on peut lui donner une direction et une distance. Des blocs d'apparence peuvent lui faire dire un texte, changer son costume ou montrer une émotion. Un *événement* déclenche le script : clic sur le drapeau, touche pressée ou message reçu.
]

#definition("Script")[
  Suite de blocs reliés entre eux qui décrit les actions exécutées par un personnage
  lorsqu’un événement se produit.
]

#je-cherche(titre: "Lire un script")[
  Observe les blocs de la figure. Réponds :
  - Quel bloc déclenche le script ?
  - Quelles actions se suivent dans le script ?
  - Quel bloc pourrait répéter une action ou vérifier une condition ?
  #document(titre: "Lire des blocs")[
    Un script commence par un événement. Les blocs d’action s’emboîtent les uns sous les autres.
    Les blocs de contrôle contiennent d’autres blocs : répétition ou condition.
  ]
]

#activite(titre: "Lire des blocs")[
  Sur papier, représente un script avec ces blocs dans l'ordre : « quand on appuie sur la touche espace », « avancer de 10 pas », « dire Bonjour ! ». Mime le résultat. Que faudrait-il changer pour recommencer le déplacement plusieurs fois ?
]

#schema-bilan[
  - *Script* : blocs reliés exécutés dans l’ordre.
  - *Événement* : indique quand le script commence.
  - *Répétition* : refait des blocs un nombre de fois donné.
  - *Condition* : « si … alors … sinon … » selon une situation.
  - *Message* : fait réagir un autre personnage.
  - *Variable* (CM2) : garde une information modifiable comme un score.
]

#je-retiens[
  - Un script est une suite de blocs reliés.
  - Un événement indique quand le script commence.
  - Une répétition simplifie les actions répétées ; une condition permet de réagir à une situation.
]

#je-me-teste[
  Vérifie que tu associes chaque bloc à sa fonction.
  #association(
    "Événement", "Condition",
    "Déclenche le script : clic, touche, message reçu.",
    "Choisit une action selon une situation.",
  )
  #complete(
    titre: "Complète les scripts",
    trous: (
      "Pour faire trois bonds, j’utilise un bloc de ___.",
      "Le script commence par un ___ comme « quand on clique sur le drapeau ».",
      "Pour transmettre une information à un autre personnage, j’envoie un ___.",
    ),
  )
  #lignes(n: 2)
]

#je-reussis(titre: "Compléter un script")[
  *Je comprends* : un script commence par un événement et enchaîne des actions.
  *Je réalise* : complète le script pour qu’un personnage avance de 20 pas à chaque
  pression de la flèche droite.
  #coup-de-pouce[
    Commence par « quand la touche flèche droite est pressée », puis ajoute le bloc de déplacement.
  ]
  #lignes(n: 3)
]

#je-mentraine(titre: "Répéter un déplacement")[
  Un personnage doit avancer de 60 pas. Écris un script court qui utilise une répétition
  de trois fois avec « avancer de 20 pas ».
  #lignes(n: 2)
]

#defi-scientifique(titre: "Animation à plusieurs scènes")[
  Imagine une animation en deux scènes avec deux personnages. Sur papier, indique les
  arrière-plans, les événements, les actions de chaque personnage et le message qui fait
  passer à la deuxième scène. Ajoute une répétition ou une condition et, si tu es en CM2,
  un score conservé dans une variable.
  #cadre(h: 5cm)
  #lignes(n: 4)
]

#note-enseignant[
  Présenter les blocs comme une représentation à lire, assembler ou dessiner. L'accès à Scratch ou à un autre logiciel n'est pas requis ; le travail peut être réalisé oralement ou sur papier.
]

#corrige[
  Test : événement = déclenche le script ; condition = choisit une action ; complète : répétition, événement, message. \\
  Je réussis : « quand la touche flèche droite est pressée » puis « avancer de 20 pas ». \\
  Je m’entraîne : « répéter 3 fois : avancer de 20 pas ».
]

#remediation[
  Faire mimer les blocs ou les jouer avec des étiquettes avant de les écrire.
  Refaire distinguer l’événement (quand commence le script) et l’action (ce que fait le personnage).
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

#je-me-documente(titre: "Messages, scènes et variables")[
  Un message permet à un personnage d’avertir un autre personnage qu’une action vient d’avoir lieu.
  Changer d’arrière-plan fait passer le jeu ou l’histoire à une nouvelle scène. Une variable
  garde une information modifiable, comme un score ou un nombre de vies ; on la découvre
  progressivement et on l’utilise surtout en CM2.
]

#culture-sciences[
  La programmation par blocs sert dans de nombreux domaines : création d’histoires animées,
  simulations scientifiques, jeux éducatifs ou pilotage de robots. Elle aide à comprendre
  qu’un programme est une suite d’instructions précises, avant d’écrire du texte de code.
]

#ressource-numerique(
  "Scratch — éditeur de programmation par blocs",
  "https://scratch.mit.edu",
  description: [
    Environnement gratuit pour assembler des blocs, créer des personnages et tester des scripts.
    Utiliser uniquement un compte ou un espace autorisé par l’enseignant.
  ],
  type: "Activité en ligne",
)

#manipulation(titre: "Faire tourner un script sur papier")[
  Découpe six étiquettes-blocs : événement, avancer de 10 pas, avancer de 10 pas,
  répéter 2 fois, dire « terminé », s’arrêter. Assemble-les pour créer un déplacement
  puis une prise de parole. Un camarade vérifie l’ordre.
]

#exercice(titre: "Compléter un script", solution: [
  « Quand la touche flèche droite est pressée » \
  « Avancer de 20 pas » \
  L'événement est la pression de la touche.
])[
  Un personnage doit avancer de 20 pas à chaque pression de la flèche droite. \
  Écris les blocs dans l'ordre. \
  Indique l'événement déclencheur.
  #lignes(n: 3)
]

#exercice(titre: "Répéter et conditionner", solution: [
  Exemple : « quand on clique sur le drapeau ; répéter 3 fois [bondir] ; dire “terminé” ». \
  Condition : dans la répétition, « si le personnage touche l'obstacle, alors s'arrêter, sinon bondir ». \
  L'ordre des blocs doit correspondre au comportement souhaité.
])[
  Décris en blocs un personnage qui fait trois bonds, puis dit « terminé ». \
  Ajoute une condition : s'il touche un obstacle, il s'arrête.
  #lignes(n: 4)
]
