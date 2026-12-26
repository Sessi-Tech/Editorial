#import "/lib/blocs.typ": *

= Concevoir et réaliser un jeu éducatif <ch-jeu-educatif>

#figure(image("../ressources/images/jeu-interactif.svg", width: 82%), caption: [Un jeu réagit différemment selon la réponse du joueur])

#ouverture(
  accroche: [
    Un bon jeu éducatif est amusant, compréhensible… et permet vraiment d’apprendre.
  ],
  question: [
    Comment concevoir, tester et améliorer un jeu qui réagit aux actions du joueur ?
  ],
)[
  Ce chapitre t’aide à définir les règles, préparer les réponses du jeu et utiliser
  séquences, répétitions et conditions pour créer une réalisation testable.
]

#je-revois[
  Tu sais déjà écrire des scripts avec des événements, des répétitions et des conditions.
  Tu vas les réunir pour concevoir un jeu éducatif complet, le tester et l’améliorer.
]

#mots-clefs[
  jeu éducatif, but, règle, joueur, scénario, action, réponse, condition, test,
  amélioration
]

#je-m-interroge[
  - Qu’est-ce qui rend un jeu facile à comprendre dès la première partie ?
  - Que doit faire le jeu si le joueur répond correctement ? s’il se trompe ?
  - Comment savoir si un jeu est réellement amusant et utile ?
]

#cours[
  Un jeu éducatif aide à apprendre tout en jouant. Avant de le créer, on choisit son *but* (par exemple répondre à des questions), les joueurs, le matériel et les règles. Une règle explique comment commencer, ce qu'il faut faire à son tour et comment gagner ou terminer.

  On prépare ensuite le scénario : quelles sont les étapes du jeu ? Quels personnages, décors et interactions faut-il prévoir ? Même un jeu imaginé en blocs peut être construit et testé sur papier, sans ordinateur.
]

== Préparer les actions et les réponses

#cours[
  Pour chaque action du joueur, on prévoit une réponse du jeu. Dans un quiz : « quand le joueur choisit une réponse, si elle est correcte, féliciter ; sinon, donner un indice ». Une séquence indique l'ordre des actions, une répétition peut proposer plusieurs questions et une condition choisit la réponse adaptée.
]

#definition("Règle du jeu")[
  Consigne qui explique comment commencer, ce qu’il faut faire à son tour et comment
  gagner ou terminer la partie.
]

#je-cherche(titre: "Analyser un jeu de quiz")[
  Observe le schéma du jeu. Réponds :
  - Que se passe-t-il quand le joueur choisit une bonne réponse ?
  - Que se passe-t-il quand il se trompe ?
  - Quelle information permettrait de compter les points ?
  #document(titre: "Action et réponse")[
    Un jeu réagit aux actions du joueur. Une condition vérifie la réponse et choisit
    le message ou l’étape suivante.
  ]
]

#activite(titre: "Inventer des règles claires")[
  Choisissez un thème appris en classe et imaginez un jeu de questions. Écrivez son but, le nombre de joueurs, le déroulement d'un tour et la règle de fin. Un camarade doit pouvoir expliquer comment jouer en ne lisant que vos règles.
]

#schema-bilan[
  - *But* et *joueurs* : définir ce qu’on apprend et pour qui.
  - *Règles* : comment commencer, jouer à son tour, gagner ou terminer.
  - *Scénario* : étapes, personnages, décors, actions et réponses.
  - *Structures* : séquence, répétition, condition.
  - *Test et amélioration* : faire essayer, repérer les ambiguïtés, corriger.
]

#je-retiens[
  - Je définis le but, les règles et les étapes avant de construire le jeu.
  - Je prévois les actions et les réponses du jeu avec des séquences, répétitions et conditions.
  - Je teste avec un camarade, je corrige et j'explique mes choix.
]

#je-me-teste[
  Vérifie que tu sais préparer un jeu compréhensible.
  #choix-multiple(
    (
      [Un jeu éducatif n’a pas besoin de règles si l’élève connaît la réponse.],
      [Une condition permet de réagir différemment selon la réponse du joueur.],
      [Les tests avec des camarades aident à repérer les règles ambiguës.],
      [Une répétition permet de poser plusieurs questions sans recopier le script.],
    ),
    titre: "Choisis les affirmations exactes",
    solution: [Affirmations exactes : 2, 3 et 4. Les règles sont indispensables pour comprendre le jeu.],
  )
  #complete(
    titre: "Complète les phrases",
    trous: (
      "Le ___ d’un jeu éducatif indique ce qu’on cherche à apprendre ou à réussir.",
      "Après un premier test, je repère une difficulté et je l’ ___.",
    ),
  )
]

#je-reussis(titre: "Prévoir les réponses du jeu")[
  *Je comprends* : une bonne réponse et une erreur doivent recevoir des retours différents.
  *Je réalise* : pour la question « Combien font 7 × 3 ? », écris le retour prévu si la réponse
  est correcte et si elle est fausse.
  #coup-de-pouce[
    Le retour de bonne réponse peut féliciter ; le retour d’erreur peut donner un indice.
  ]
  #lignes(n: 3)
]

#je-mentraine(titre: "Améliorer une règle")[
  Règle peu claire : « On avance et on gagne. » Reformule-la en deux phrases précises,
  avec un début et une fin.
  #lignes(n: 3)
]

#defi-scientifique(titre: "Quiz ou labyrinthe")[
  Crée sur papier un quiz de trois questions ou un labyrinthe à parcourir. Prépare le but,
  les règles, les étapes, les personnages ou le plan, et les réponses aux actions du joueur.
  Fais tester ton jeu par un camarade, note une erreur ou une difficulté, corrige-la, puis
  présente ton jeu et explique une amélioration.
  #cadre(h: 5cm)
  #lignes(n: 5)
]

#projet(titre: "Organiser un tournoi de jeux éducatifs")[
  En groupe, choisissez trois jeux conçus dans la classe. Préparez une fiche d’accueil,
  un planning de passage et une grille d’observation simple (règles comprises, partie terminée,
  amélioration proposée). Les observateurs notent uniquement des remarques utiles pour
  améliorer les jeux.
]

#note-enseignant[
  Le défi peut être un jeu de cartes, un quiz joué oralement, un labyrinthe dessiné ou un scénario de blocs écrit. Aucun logiciel n'est nécessaire.
]

#corrige[
  Test : 1 faux, 2 vrai, 3 vrai, 4 vrai ; complète : but, améliore ou corrige. \\
  Je réussis : « Bravo ! » si la réponse est 21 ; « Indice : 7 + 7 + 7 » sinon. \\
  Je m’entraîne : « Chaque joueur lance le dé et avance. Celui qui atteint la case arrivée le premier gagne. »
]

#remediation[
  Faire tester une règle à un élève qui ne connaît pas le jeu et noter les questions posées.
  Faire transformer chaque question en trois colonnes : action du joueur, condition, réponse.
]

== Construire, tester et améliorer

#cours[
  Les personnages, les décors et les messages rendent le jeu compréhensible. Dans une programmation par blocs, un événement déclenche une action ; une condition vérifie la réponse ; une répétition permet de recommencer. Après un premier essai, on cherche les erreurs, les consignes peu claires et les améliorations utiles.
]

#astuce[
  Demande à un camarade de tester sans lui expliquer les étapes à l'avance. Ses questions révèlent souvent une règle manquante ou une consigne ambiguë.
]

#je-me-documente(titre: "Un jeu qui apprend")[
  Un jeu éducatif combine un objectif d’apprentissage clair et des règles simples.
  Le joueur doit comprendre ce qu’il apprend, recevoir un retour utile et pouvoir recommencer.
  Les messages, les personnages et les décors servent la compréhension du jeu ; ils ne doivent
  pas gêner la lecture des consignes.
]

#culture-sciences[
  De nombreux jeux de société et jeux numériques servent à apprendre les sciences :
  trier des espèces, simuler une expérience ou résoudre une énigme logique. Les concepteurs
  testent leurs jeux avec de vrais joueurs pour corriger les règles peu claires.
]

#manipulation(titre: "Tester une règle")[
  Écris trois règles pour un jeu de questions. Fais jouer un camarade sans autre explication.
  Note la règle qu’il a mal comprise, puis reformule-la pour la rendre plus claire.
]

#exercice(titre: "Préparer un quiz", solution: [
  Exemple : « Combien font 6 × 4 ? » \
  Réponse attendue : 24. \
  Bonne réponse : « Bravo ! » \
  Mauvaise réponse : « Indice : 6 groupes de 4. »
])[
  Écris deux questions sur un sujet étudié. \
  Prépare une réponse attendue pour chacune. \
  Indique le retour prévu en cas de bonne ou de mauvaise réponse.
  #lignes(n: 4)
]

#exercice(titre: "Décrire les blocs", solution: [
  Exemple : « Quand on clique sur le drapeau ; poser la question ; si la réponse est correcte, dire “Bravo !”, sinon dire “Essaie avec cet indice…” ». \
  Événement de départ : le clic sur le drapeau. \
  Condition : elle vérifie la réponse.
])[
  Décris un script de jeu qui pose une question, attend la réponse, puis félicite le joueur si elle est correcte et lui donne un indice sinon. \
  Indique l'événement de départ et la condition.
  #lignes(n: 4)
]
