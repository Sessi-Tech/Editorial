// Module — ouverture, chapitres et bilan.
#import "/lib/blocs.typ": *

#module(
  4,
  "Culture numérique, IA, éthique et développement durable",
  chapitres: (
    [Protéger ses données et agir en citoyen numérique],
    [Rechercher et vérifier l’information],
    [Comprendre l’intelligence artificielle],
    [Numérique, environnement et équilibre de vie],
  ),
  objectifs: (
    [Protéger ses données et communiquer avec respect],
    [Vérifier les informations et les réponses d’une IA],
    [Adopter des usages responsables et équilibrés],
  ),
  competences: (
    [Protéger ses informations personnelles],
    [Comparer et citer des sources fiables],
    [Questionner les usages du numérique],
  ),
  situation: [
    #situation(titre: "Un message qui circule")[
      Une information douteuse circule dans la classe. Comment la vérifier, protéger
      les personnes concernées et choisir un usage numérique raisonnable ?
    ]
  ],
  question: [
    Comment agir de façon prudente, respectueuse et responsable en ligne ?
  ],
)
#include "../chapitres/12-citoyennete-numerique.typ"
#include "../chapitres/13-recherche-information.typ"
#include "../chapitres/14-intelligence-artificielle.typ"
#include "../chapitres/15-sobriete-numerique.typ"

#module-bilan("Culture numérique, IA, éthique et développement durable")[
  #exercice(
    titre: "Vérifier avant d’agir",
    solution: [
      Vérifier l’auteur et la date. \
      Chercher l’information dans d’autres sources fiables. \
      Examiner le contexte de l’image. \
      Ne pas partager tant que le doute persiste. \
      Demander conseil à un adulte de confiance.
    ],
  )[
    Tu reçois en ligne une image étonnante accompagnée d’une affirmation. \
    Écris trois vérifications à faire avant de la partager. \
    Indique à qui demander de l’aide en cas de doute.
    #lignes(n: 4)
  ]

  #je-me-teste[
    Pour chaque situation, choisis la réaction prudente et responsable.
    #choix-multiple(
      (
        [Partager l’image immédiatement pour prévenir les camarades.],
        [Vérifier l’auteur, la date et d’autres sources avant de partager.],
        [Demander un mot de passe pour vérifier l’information.],
      ),
      titre: "Que fais-tu ?",
      solution: [Il faut vérifier l’auteur, la date et d’autres sources avant de partager, et demander conseil à un adulte de confiance en cas de doute.],
    )
    #association(
      "Information personnelle", "Source fiable",
      "Prénom, photo, voix ou école : elle ne se publie pas sans autorisation.",
      "Auteur identifié, date indiquée, but clair et information confirmée ailleurs.",
    )
  ]

  #corrige[
    Exercice « Vérifier avant d’agir » : examiner l’auteur et la date ; comparer avec d’autres sources ; vérifier le contexte de l’image ; ne pas partager dans le doute ; demander l’aide d’un adulte. \\
    Test : vérifier avant de partager ; ne jamais demander ni donner un mot de passe.
  ]

  #remediation[
    Refaire la démarche de vérification sur une affirmation simple en trois étapes : qui écrit ?, quand ?, que disent d’autres sources ?
    Rappeler qu’une IA peut se tromper et qu’elle ne remplace pas la vérification dans des sources fiables.
  ]
]
