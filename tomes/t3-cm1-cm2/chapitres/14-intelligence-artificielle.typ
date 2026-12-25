#import "/lib/blocs.typ": *

= Comprendre l'intelligence artificielle <ch-intelligence-artificielle>

#figure(image("../images/ia-donnees-test.svg", width: 84%), caption: [On entraîne un modèle, puis on le teste avec d’autres exemples])

#cours[
  Une intelligence artificielle (IA) est un programme qui réalise certaines tâches à partir de règles et souvent d'exemples : reconnaître des images, classer des éléments ou proposer du texte. Elle ne pense pas et ne comprend pas le monde comme une personne. Elle peut être utile, mais ses réponses peuvent être inexactes.
]

== Apprendre à classer

#cours[
  Pour apprendre à distinguer des catégories, un programme reçoit des exemples déjà étiquetés : c'est le *jeu d'entraînement*. On peut ensuite lui présenter des exemples qu'il n'a pas vus : c'est le *jeu de test*. Les résultats du test montrent ce qui fonctionne et ce qui doit être amélioré. Un programme peut se tromper, surtout si ses exemples sont peu nombreux ou ne représentent pas toutes les situations.
]

#activite(titre: "Classer avec des exemples")[
  Sans écran, choisissez un critère clair pour classer des formes dessinées (par exemple : nombre de côtés). Préparez quelques exemples d'entraînement, puis testez la règle sur des formes nouvelles. Notez un cas où votre règle ne suffit pas et comment la corriger.
]

#je-retiens[
  - Une IA suit un programme et utilise des données ou des exemples.
  - Le jeu d'entraînement sert à apprendre ; le jeu de test sert à vérifier.
  - Une réponse d'IA peut être fausse, incomplète ou injuste : je la vérifie.
]

== Limites, biais et usage accompagné

#cours[
  Si les exemples d'entraînement sont incomplets ou déséquilibrés, une IA peut mieux fonctionner pour certains cas que pour d'autres : on parle de *biais*. Elle peut aussi inventer une réponse qui semble convaincante. On vérifie les faits dans des sources fiables et on demande l'avis d'un adulte. Un texte ou une image produits par une machine ne sont pas forcément vrais ni entièrement créés par une personne.
]

#attention[
  En CM1-CM2, on utilise un outil d'IA seulement avec l'accord et l'accompagnement d'un adulte. On ne lui donne jamais son nom complet, son adresse, sa photo, son école, un mot de passe ni une information confidentielle. On ne copie pas sa réponse sans la vérifier et on indique quand une aide de l'IA a été utilisée, selon les consignes de l'enseignant.
]

#activite(titre: "Repérer une limite")[
  Imagine qu'un classificateur d'images a été entraîné seulement avec des dessins de chats noirs. Que pourrait-il faire devant un chat blanc ? Propose deux exemples supplémentaires qui rendraient le test plus juste.
]

#exercice(titre: "Entraînement ou test ?", solution: [
  Les 20 images nommées forment le jeu d'entraînement. \
  Les 5 nouvelles images forment le jeu de test.
])[
  Un programme apprend avec 20 images d'animaux déjà nommées. Ensuite, on lui montre 5 nouvelles images pour voir s'il les classe correctement. \
  Quelle partie est l'entraînement ? \
  Quelle partie est le test ?
  #lignes(n: 2)
]

#exercice(titre: "Une réponse à vérifier", solution: [
  Je vérifie dans plusieurs sources fiables, par exemple un ouvrage documentaire et un site de musée ou d'organisme scientifique. \
  Je demande conseil à l'enseignant et je ne reprends pas l'affirmation tant qu'elle n'est pas confirmée.
])[
  Une IA affirme qu'un animal imaginaire vit dans une forêt réelle. \
  Donne deux actions prudentes avant de reprendre cette affirmation dans un travail.
  #lignes(n: 2)
]

== Défi numérique : comparer une réponse d'IA avec des sources fiables

#activite(titre: "Vérificateurs d'affirmations")[
  Avec l'enseignant, choisissez une question simple sans données personnelles. Si l'usage d'un outil d'IA est autorisé, demandez une réponse en sa présence ; sinon, utilisez une réponse fictive préparée en classe. Relevez une affirmation, vérifiez-la dans deux sources fiables, puis classez-la : confirmée, à corriger ou non vérifiée. Présentez aussi une limite possible de la réponse.
  #cadre(h: 4cm)
]

#note-enseignant[
  L'activité peut être menée sans service d'IA en ligne avec une réponse fictive préparée par l'enseignant. Ne pas créer de compte élève ni transmettre de données personnelles ; vérifier les conditions et les règles de l'établissement avant tout usage.
]
