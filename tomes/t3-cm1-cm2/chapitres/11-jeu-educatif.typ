#import "/lib/blocs.typ": *

= Concevoir et réaliser un jeu éducatif <ch-jeu-educatif>

#figure(image("../images/jeu-interactif.svg", width: 82%), caption: [Un jeu réagit différemment selon la réponse du joueur])

#cours[
  Un jeu éducatif aide à apprendre tout en jouant. Avant de le créer, on choisit son *but* (par exemple répondre à des questions), les joueurs, le matériel et les règles. Une règle explique comment commencer, ce qu'il faut faire à son tour et comment gagner ou terminer.

  On prépare ensuite le scénario : quelles sont les étapes du jeu ? Quels personnages, décors et interactions faut-il prévoir ? Même un jeu imaginé en blocs peut être construit et testé sur papier, sans ordinateur.
]

== Préparer les actions et les réponses

#cours[
  Pour chaque action du joueur, on prévoit une réponse du jeu. Dans un quiz : « quand le joueur choisit une réponse, si elle est correcte, féliciter ; sinon, donner un indice ». Une séquence indique l'ordre des actions, une répétition peut proposer plusieurs questions et une condition choisit la réponse adaptée.
]

#activite(titre: "Inventer des règles claires")[
  Choisissez un thème appris en classe et imaginez un jeu de questions. Écrivez son but, le nombre de joueurs, le déroulement d'un tour et la règle de fin. Un camarade doit pouvoir expliquer comment jouer en ne lisant que vos règles.
]

#je-retiens[
  - Je définis le but, les règles et les étapes avant de construire le jeu.
  - Je prévois les actions et les réponses du jeu avec des séquences, répétitions et conditions.
  - Je teste avec un camarade, je corrige et j'explique mes choix.
]

== Construire, tester et améliorer

#cours[
  Les personnages, les décors et les messages rendent le jeu compréhensible. Dans une programmation par blocs, un événement déclenche une action ; une condition vérifie la réponse ; une répétition permet de recommencer. Après un premier essai, on cherche les erreurs, les consignes peu claires et les améliorations utiles.
]

#astuce[
  Demande à un camarade de tester sans lui expliquer les étapes à l'avance. Ses questions révèlent souvent une règle manquante ou une consigne ambiguë.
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

#exercice(titre: "Défi numérique — Quiz ou labyrinthe", solution: [
  Réponse libre. Vérifier que le jeu a un but et des règles compréhensibles, que ses étapes sont organisées, qu'il réagit aux actions du joueur, et qu'une correction a été apportée après le test.
])[
  Crée sur papier un quiz de trois questions ou un labyrinthe à parcourir. Prépare le but, les règles, les étapes, les personnages ou le plan, et les réponses aux actions du joueur. Fais tester ton jeu par un camarade, note une erreur ou une difficulté, corrige-la, puis présente ton jeu et explique une amélioration.
  #cadre(h: 5cm)
  #lignes(n: 5)
]
#note-enseignant[
  Le défi peut être un jeu de cartes, un quiz joué oralement, un labyrinthe dessiné ou un scénario de blocs écrit. Aucun logiciel n'est nécessaire.
]
