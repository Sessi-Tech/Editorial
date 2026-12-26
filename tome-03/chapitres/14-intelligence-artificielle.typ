#import "/lib/blocs.typ": *

= Comprendre l'intelligence artificielle <ch-intelligence-artificielle>

#figure(image("../ressources/images/ia-donnees-test.svg", width: 84%), caption: [On entraîne un modèle, puis on le teste avec d’autres exemples])

#ouverture(
  accroche: [
    Une intelligence artificielle peut reconnaître une image ou proposer un texte, mais elle peut aussi se tromper.
  ],
  question: [
    Comment un programme apprend-il à partir d’exemples, et pourquoi faut-il vérifier ses réponses ?
  ],
)[
  Ce chapitre t’aide à comprendre le jeu d’entraînement, le jeu de test, les biais
  et les précautions à prendre avec les outils d’IA.
]

#je-revois[
  Tu sais déjà qu’un programme suit des instructions précises. Tu vas découvrir comment
  il peut aussi s’appuyer sur des exemples pour classer des images ou des textes.
]

#mots-clefs[
  intelligence artificielle, jeu d’entraînement, jeu de test, exemple étiqueté, modèle,
  classement, biais, vérification
]

#je-m-interroge[
  - Comment un programme peut-il reconnaître un chat sur une photo ?
  - Pourquoi une IA peut-elle se tromper sur un cas nouveau ?
  - Que faire d’une réponse d’IA qui semble très convaincante ?
]

#cours[
  Une intelligence artificielle (IA) est un programme qui réalise certaines tâches à partir de règles et souvent d'exemples : reconnaître des images, classer des éléments ou proposer du texte. Elle ne pense pas et ne comprend pas le monde comme une personne. Elle peut être utile, mais ses réponses peuvent être inexactes.
]

== Apprendre à classer

#cours[
  Pour apprendre à distinguer des catégories, un programme reçoit des exemples déjà étiquetés : c'est le *jeu d'entraînement*. On peut ensuite lui présenter des exemples qu'il n'a pas vus : c'est le *jeu de test*. Les résultats du test montrent ce qui fonctionne et ce qui doit être amélioré. Un programme peut se tromper, surtout si ses exemples sont peu nombreux ou ne représentent pas toutes les situations.
]

#definition("Jeu d’entraînement")[
  Ensemble d’exemples déjà étiquetés fournis à un programme pour qu’il apprenne à classer.
  Le jeu de test utilise des exemples nouveaux pour vérifier ce qu’il a réellement appris.
]

#je-cherche(titre: "Entraîner puis tester")[
  Observe le schéma du chapitre. Réponds :
  - Quels exemples servent à apprendre ?
  - Quels exemples servent à vérifier ?
  - Pourquoi ne faut-il pas tester avec les mêmes exemples qu’à l’entraînement ?
  #document(titre: "Deux jeux de données")[
    Le jeu d’entraînement montre des exemples étiquetés. Le jeu de test vérifie si
    le programme classe correctement des exemples qu’il n’a jamais vus.
  ]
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

#notion("Biais", [
  Déséquilibre dans les exemples utilisés par une IA qui peut favoriser certains cas
  et en défavoriser d’autres.
])

#je-me-documente(titre: "Une IA ne comprend pas comme une personne")[
  Un programme d’IA traite de grandes quantités de données et repère des régularités.
  Il ne possède pas d’intention ni de compréhension du monde comme un humain. Il peut donc
  produire une réponse fausse mais bien formulée. Comparer avec des sources fiables et
  demander l’avis d’un adulte reste indispensable.
]

#culture-sciences[
  Les scientifiques utilisent l’IA pour analyser des images médicales, des données climatiques
  ou des observations astronomiques. Dans tous les cas, ils vérifient les résultats et
  gardent un regard critique sur les limites du modèle.
]

#atelier-sciences(titre: "Classer des formes sans écran")[
  Dessinez dix formes différentes en variant la couleur, la taille et le nombre de côtés.
  Établissez une règle de classement à partir de cinq exemples, puis testez-la sur cinq
  nouvelles formes. Notez un cas où la règle échoue et une correction possible.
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

== Mon défi scientifique : comparer une réponse d'IA avec des sources fiables

#defi-scientifique(titre: "Vérificateurs d'affirmations")[
  Avec l'enseignant, choisissez une question simple sans données personnelles. Si l'usage
  d'un outil d'IA est autorisé, demandez une réponse en sa présence ; sinon, utilisez une
  réponse fictive préparée en classe. Relevez une affirmation, vérifiez-la dans deux sources
  fiables, puis classez-la : confirmée, à corriger ou non vérifiée. Présentez aussi une
  limite possible de la réponse.
  #cadre(h: 4cm)
]

#note-enseignant[
  L'activité peut être menée sans service d'IA en ligne avec une réponse fictive préparée par l'enseignant. Ne pas créer de compte élève ni transmettre de données personnelles ; vérifier les conditions et les règles de l'établissement avant tout usage.
]

#schema-bilan[
  - *IA* : programme qui accomplit certaines tâches à partir de règles et d’exemples.
  - *Jeu d’entraînement* : exemples étiquetés qui servent à apprendre.
  - *Jeu de test* : exemples nouveaux qui servent à vérifier.
  - *Biais* : exemples incomplets ou déséquilibrés qui faussent les résultats.
  - *Précaution* : ne pas donner de données personnelles et vérifier chaque réponse.
]

#je-me-teste[
  Vérifie que tu sais distinguer entraînement et test.
  #choix-multiple(
    (
      [Le jeu d’entraînement contient des exemples déjà étiquetés.],
      [Le jeu de test doit contenir exactement les mêmes exemples que l’entraînement.],
      [Un biais peut venir d’exemples trop uniformes.],
      [Une réponse d’IA toujours vraie car elle est bien écrite.],
    ),
    titre: "Choisis les affirmations exactes",
    solution: [Affirmations exactes : 1 et 3. Le test utilise des exemples nouveaux ; une réponse d’IA peut être fausse.],
  )
  #association(
    "Entraînement", "Test",
    "Le programme apprend à partir d’exemples étiquetés.",
    "On vérifie le programme avec des exemples qu’il n’a jamais vus.",
  )
]

#je-reussis(titre: "Repérer un biais")[
  *Je comprends* : un programme entraîné avec des exemples trop limités peut se tromper.
  *Je réalise* : un classificateur a appris seulement avec des chats noirs. Que fera-t-il
  devant un chat blanc ? Propose deux exemples à ajouter pour améliorer l’apprentissage.
  #coup-de-pouce[
    Pense aux couleurs, aux races ou aux formes qui n’étaient pas représentées.
  ]
  #lignes(n: 3)
]

#je-mentraine(titre: "Vérifier une affirmation d’IA")[
  Une IA affirme qu’un animal imaginaire vit dans une forêt réelle. Cite deux actions
  prudentes avant de reprendre cette affirmation dans un travail.
  #lignes(n: 2)
]

#corrige[
  Test : 1 vrai, 2 faux, 3 vrai, 4 faux. \\
  Je réussis : il risque de ne pas reconnaître le chat blanc ; ajouter des chats de couleurs et de tailles variées. \\
  Je m’entraîne : vérifier dans deux sources fiables, demander conseil à l’enseignant, ne pas copier sans vérification.
]

#remediation[
  Refaire le tri d’images « exemples d’entraînement » et « exemples de test ».
  Faire expliquer avec ses mots pourquoi un programme ne « comprend » pas comme une personne.
]
