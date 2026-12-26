#import "/lib/blocs.typ": *

= Produire et mettre en forme un document texte <ch-document-texte>

#figure(image("../ressources/images/document-texte.svg", width: 64%), caption: [Titre, paragraphes et illustration structurent une page])

#ouverture(
  accroche: [
    Une page bien mise en forme se lit rapidement et donne envie de la lire jusqu’au bout.
  ],
  question: [
    Comment organiser et mettre en forme un document pour qu’il soit clair et agréable à lire ?
  ],
)[
  Ce chapitre t’aide à sélectionner, corriger, mettre en page et enregistrer un texte,
  puis à vérifier sa lisibilité avant de le partager.
]

#je-revois[
  Tu sais ouvrir un document, saisir du texte et modifier quelques caractères.
  Tu vas maintenant organiser une page complète, ajouter des éléments graphiques
  et vérifier que le document reste lisible.
]

#mots-clefs[
  document, caractère, paragraphe, alignement, interligne, marge, image,
  titre, liste, relecture
]

#je-m-interroge[
  - Que remarques-tu en premier sur la page d’un manuel ?
  - Pourquoi certains mots sont-ils en gras ou plus grands ?
  - À quoi servent les marges et les paragraphes ?
]

#cours[
  Un logiciel de traitement de texte sert à écrire, corriger et présenter un document. On peut rédiger une lettre, une recette ou une page de journal. Le texte est composé de caractères regroupés en mots et en paragraphes. Avant de commencer, je réfléchis au lecteur et au but de mon document.
]

== Saisir et modifier du texte

#cours[
  Pour remplacer un mot, je le sélectionne d'abord. Je peux ensuite le supprimer ou saisir le nouveau mot. Les commandes *copier* et *couper* placent une sélection dans le presse-papiers ; *coller* la remet à l'endroit choisi. Copier garde le texte de départ, couper le déplace. Les raccourcis habituels sont Ctrl+C, Ctrl+X et Ctrl+V ; Ctrl+Z annule la dernière action.
]

#activite(titre: "Déplacer une phrase")[
  Dans un court texte préparé par l'enseignant, sélectionne une phrase, coupe-la puis colle-la à la fin. Annule avec Ctrl+Z, puis recommence en la copiant. Observe ce qui change dans le texte d'origine.
]

#je-cherche(titre: "Repérer la structure d’une page")[
  Observe une page de manuel ou d’article. Repère le titre, les paragraphes, une liste
  et éventuellement une image. Réponds :
  - Quel élément annonce le sujet de la page ?
  - Pourquoi le texte est-il découpé en paragraphes ?
  - Quel élément aide à comprendre l’image ?
  #document(titre: "Une page lisible")[
    Un titre annonce le sujet, les paragraphes regroupent les idées, les listes organisent
    les énumérations et les légendes expliquent les images.
  ]
]

== Rendre la page lisible

#cours[
  La mise en forme aide le lecteur à repérer les informations. La police et la taille concernent les caractères ; le gras peut signaler un titre ou un mot important. L'alignement, l'interligne et les retraits concernent les paragraphes. On choisit une taille assez grande et on évite de multiplier les couleurs et les polices. Les marges laissent un espace autour du texte et facilitent la lecture et l'impression.
]

#cours[
  Un titre annonce le sujet. Une liste à puces présente des éléments sans ordre particulier ; une liste numérotée convient à des étapes à suivre. Une image doit être pertinente et ne pas cacher le texte : on l'insère, puis on ajuste sa taille en gardant ses proportions.
]

#astuce[
  Pour déplacer une image sans dérégler la page, commence par la réduire et place-la près du paragraphe qu'elle illustre.
]

== Enregistrer et relire

#cours[
  Enregistrer régulièrement protège mon travail. Je donne au fichier un nom précis et je le place dans le bon dossier. Le format modifiable permet de continuer à écrire ; l'export en PDF conserve généralement la présentation pour la partager ou l'imprimer. Avant de remettre le document, je vérifie l'orthographe, les espaces, les titres, les images et le nom du fichier.
]

#attention[
  Une image trouvée sur Internet n'est pas automatiquement libre à réutiliser. Demande l'autorisation de l'enseignant et indique la source si nécessaire. Ne publie pas de nom complet ni de photo d'un camarade sans autorisation.
]

#definition("Mise en forme")[
  Ensemble des choix qui rendent un document lisible : police, taille, gras, alignement,
  interligne, marges, titres, listes et images.
]

#je-me-documente(titre: "Du manuscrit au document numérique")[
  Avant l’imprimerie, les textes étaient copiés à la main. L’imprimerie a permis de reproduire
  un même texte en de nombreux exemplaires. Aujourd’hui, un traitement de texte permet de
  corriger, mettre en page et partager un document sans le réimprimer à chaque modification.
  Le format modifiable garde le document prêt à être changé ; le format PDF fixe surtout
  sa présentation pour la lecture et l’impression.
]

#culture-sciences[
  Les premiers caractères d’imprimerie mobiles ont été utilisés en Europe au XVe siècle.
  La possibilité de déplacer les lettres a rendu la copie des livres plus rapide et a
  favorisé la diffusion des connaissances.
]

#manipulation(titre: "Repérer les commandes")[
  Sur un traitement de texte, avec l’enseignant, repère les commandes de gras, d’alignement,
  de liste et d’insertion d’image. Note leur nom et leur effet sur un exemple très court.
]

#schema-bilan[
  - *Saisir et modifier* : sélectionner, copier, couper, coller, annuler.
  - *Mettre en forme* : police, taille, gras, alignement, interligne, marges.
  - *Organiser* : titre, paragraphes, listes, image légendée.
  - *Enregistrer et relire* : nom précis, dossier adapté, format choisi, relecture.
]

#je-retiens[
  - Je sélectionne avant de modifier ; copier, couper et coller n'ont pas le même effet.
  - Une mise en forme simple et régulière rend le document facile à lire.
  - J'enregistre, je relis et je choisis un format adapté au partage.
]

#je-me-teste[
  Vérifie tes connaissances sur les commandes et la mise en forme.
  #choix-multiple(
    (
      [Ctrl+C copie la sélection.],
      [Ctrl+X coupe la sélection.],
      [Ctrl+Z enregistre le document.],
      [Une liste numérotée convient à des étapes dans l’ordre.],
    ),
    titre: "Choisis les affirmations exactes",
    solution: [Affirmations exactes : 1, 2 et 4. Ctrl+Z annule la dernière action.],
  )
  - Pourquoi faut-il éviter de multiplier les polices et les couleurs ?
  #lignes(n: 2)
]

#je-reussis(titre: "Mettre en forme un court texte")[
  *Je comprends* : un court texte doit avoir un titre, deux paragraphes et une liste.
  *Je réalise* : indique trois réglages de mise en forme utiles pour une recette de cuisine.
  #coup-de-pouce[
    Pense au titre, aux ingrédients et aux étapes à suivre dans l’ordre.
  ]
  #lignes(n: 3)
]

#je-mentraine(titre: "Repérer les erreurs de présentation")[
  Un exposé a un titre minuscule, un seul paragraphe sans espace et trois polices différentes.
  Propose deux corrections pour le rendre plus lisible.
  #lignes(n: 3)
]

#defi-scientifique(titre: "Journal de classe")[
  Réalise une page de journal de classe avec un titre, un court article relu, une image
  autorisée avec une légende et une liste d’informations ou d’événements. Enregistre le
  document dans le dossier prévu, puis exporte-le en PDF si l'enseignant le demande.
  Relis la page avec un camarade : le titre est-il visible ? Le texte est-il lisible ?
  L'image est-elle bien placée ?
]

#note-enseignant[
  Proposer un texte bref fourni par l'enseignant pour l'activité de sélection. Pour le défi, vérifier les règles de droit à l'image et utiliser une image créée par la classe ou dont la réutilisation est autorisée.
]

#corrige[
  Test : 1 vrai, 2 vrai, 3 faux, 4 vrai. \\
  Je réussis : titre lisible, listes à puces pour les ingrédients, liste numérotée pour les étapes, marges et interligne réguliers. \\
  Je m’entraîne : agrandir et harmoniser le titre, aérer en séparant les idées en paragraphes, limiter le nombre de polices.
]

#remediation[
  Faire comparer deux versions d’une même page, l’une surchargée et l’autre sobre, puis
  faire nommer les trois améliorations les plus utiles.
]

#exercice(titre: "Choisir la bonne commande", solution: [
  Elle sélectionne le paragraphe, le coupe (Ctrl+X), puis le colle (Ctrl+V) au nouvel endroit. \
  Ctrl+Z annule une erreur.
])[
  Léa veut déplacer un paragraphe sans en garder de copie à son emplacement initial. \
  Quelles commandes utilise-t-elle ? \
  Donne aussi le raccourci pour annuler une erreur.
  #lignes(n: 2)
]

#exercice(titre: "Préparer une recette", solution: [
  Organisation : un titre, une liste à puces pour les ingrédients et une liste numérotée pour les étapes. \
  Type de liste pour les étapes : une liste numérotée, à suivre dans l'ordre.
])[
  Propose une organisation pour une recette : titre, ingrédients et étapes. \
  Quel type de liste convient aux étapes ?
  #lignes(n: 3)
]
