#import "/lib/blocs.typ": *

= Systèmes, applications et organisation des fichiers <ch-fichiers>

#figure(image("../ressources/images/organiser-fichiers.svg", width: 78%), caption: [Exemple d’arborescence pour un portfolio])

#ouverture(
  accroche: [
    Sur un ordinateur, retrouver un travail peut être aussi important que savoir le créer.
  ],
  question: [
    Comment le système d’exploitation, les applications et les dossiers t’aident-ils à travailler ?
  ],
)[
  Ce chapitre présente le rôle du système d’exploitation, les types de fichiers et
  une méthode simple pour ranger et sauvegarder ses travaux.
]

#je-revois[
  Tu sais déjà reconnaître un fichier et utiliser une application. Tu vas apprendre
  à nommer, classer, déplacer et sauvegarder tes documents pour les retrouver facilement.
]

#mots-clefs[
  système d’exploitation, application, fichier, extension, dossier, arborescence,
  copier, déplacer, sauvegarde
]

#je-m-interroge[
  - Où retrouves-tu un travail enregistré la semaine dernière dans la classe ?
  - Pourquoi deux fichiers ne peuvent-ils pas porter exactement le même nom dans le même dossier ?
  - Que se passe-t-il si tu copies un fichier au lieu de le déplacer ?
]

#cours[
  Un appareil numérique fonctionne grâce à un *système d’exploitation*. Il permet à l’appareil de démarrer, de reconnaître ses composants et de lancer des applications. Une *application* est un programme qui aide à réaliser une tâche : écrire, dessiner, calculer ou consulter des informations.
]

== Système d’exploitation et application

#cours[
  Le système d’exploitation organise le fonctionnement général de l’appareil ; les applications servent à des usages particuliers. Par exemple, le système affiche le bureau et gère les fichiers, tandis qu’un traitement de texte permet de rédiger. On ouvre une application depuis une icône ou un menu, puis on la ferme quand on a terminé.
]

#definition("Système d’exploitation")[
  Logiciel qui démarre l’appareil, reconnaît ses composants, gère les fichiers
  et permet de lancer les applications.
]

#je-cherche(titre: "Observe ton poste de travail")[
  Regarde le bureau d’un ordinateur ou l’écran d’une tablette avec l’enseignant.
  Repère une application, un dossier et un fichier. Réponds :
  - Qu’est-ce qui appartient au système d’exploitation ?
  - Qu’est-ce qui appartient à une application ?
  - Comment sais-tu qu’un élément est un fichier ?
  #document(titre: "Bureau et applications")[
    Le bureau, les menus et la gestion des fichiers font partie du système d’exploitation.
    Une application est ouverte pour réaliser une tâche précise : dessiner, calculer ou rédiger.
  ]
]

#exercice(titre: "Système ou application ?", solution: [
  Programme de dessin : A \
  Logiciel qui gère le démarrage : S.
])[
  Écris *S* pour le système d’exploitation et *A* pour une application.
  #lignes(n: 2)
  Un programme de dessin : (S / A) \
  Le logiciel qui gère le démarrage : (S / A)
]

== Types de fichiers et extensions

#cours[
  Un fichier contient un texte, une image, un son ou une autre information. Son extension, placée après le point dans son nom, donne souvent une indication sur son type : `.odt` ou `.pdf` pour un document, `.png` ou `.jpg` pour une image, `.mp3` pour un son. L’extension est un indice : certains fichiers peuvent avoir d’autres formats.
]

#activite(
  titre: "Classer les extensions",
  solution: [
    Images : `dessin.png` \
    Documents : `histoire.odt`, `affiche.pdf` \
    Son : `musique.mp3`.
  ],
)[
  Classe ces exemples en trois familles : `dessin.png`, `histoire.odt`, `musique.mp3`, `affiche.pdf`.
]

== Créer, nommer et enregistrer

#cours[
  Pour créer un fichier, on utilise une application adaptée. Donne-lui un nom court et précis, puis choisis un emplacement facile à retrouver. Enregistre régulièrement ton travail. Un nom comme `expose-volcans.odt` est plus clair que `nouveau1`. Il vaut mieux éviter les noms vagues et garder l’extension choisie par l’application.
]

#astuce[
  Pour le nom, pense au sujet et, si cela aide, à la date ou à ton prénom : `sciences-volcans-lea` est facile à reconnaître.
]

#exercice(titre: "Choisir un nom clair", solution: [
  `expose-volcans`, car ce nom indique le contenu du fichier.
])[
  Quel nom aiderait le mieux à retrouver un exposé sur les volcans ? Coche une réponse.
  #case `document1`  #case `expose-volcans`  #case `truc`
  Explique ton choix.
  #lignes(n: 2)
]

== Organiser ses dossiers : l’arborescence

#cours[
  Un dossier peut contenir des fichiers et d’autres dossiers, appelés *sous-dossiers*. L’organisation en dossiers et sous-dossiers forme une *arborescence*. On peut, par exemple, créer `Portfolio`, puis `Français`, `Sciences` et `Arts`. Des noms cohérents facilitent les recherches.
]

#notion("Arborescence", [
  Organisation en dossiers et sous-dossiers qui permet de classer et de retrouver des fichiers.
])

#manipulation(titre: "Trier des étiquettes-fichiers")[
  Sur des étiquettes, écris : `expose-volcans.odt`, `photo-plante.png`, `musique.mp3`,
  `brouillon1.odt`, `compte-rendu-sciences.pdf`. Classe-les dans une arborescence fictive
  à trois branches, puis compare ton rangement avec celui d’un camarade.
  Justifie deux choix de nom ou d’emplacement.
]

#exercice(titre: "Construire une arborescence", solution: [
  Réponse libre : vérifier la présence d’un dossier principal, de sous-dossiers clairement nommés et d’une organisation compréhensible.
])[
  Dessine un dossier `Portfolio` et au moins trois sous-dossiers pour les matières de ton choix.
  #cadre(h: 5cm)
]

== Copier, déplacer, renommer et supprimer

#cours[
  *Copier* crée un deuxième exemplaire ; *déplacer* change l’emplacement du fichier ; *renommer* change son nom sans changer son contenu. *Supprimer* envoie souvent le fichier à la corbeille, mais il peut ensuite être difficile de le récupérer. Avant une action, vérifie que tu as sélectionné le bon élément.
]

#je-me-documente(titre: "Pourquoi des extensions ?")[
  L’extension n’est qu’un indice placé après le point dans le nom du fichier. Elle aide
  le système et les applications à savoir quel type de contenu ouvrir. Modifier
  l’extension d’un fichier ne change pas son contenu : une image renommée en `.pdf`
  ne devient pas un document PDF.
]

#culture-sciences[
  Les dossiers et les fichiers existaient bien avant les écrans graphiques. Pendant
  longtemps, on les consultait avec des commandes écrites. Le bureau, les icônes
  et la corbeille reprennent aujourd’hui des objets de la vie réelle pour rendre
  le classement plus facile à comprendre.
]

#attention[
  Demande l’accord de l’enseignant ou d’un adulte avant de supprimer un fichier ou de modifier un dossier partagé.
]

== Sauvegarder ses travaux

#cours[
  Une sauvegarde est une copie conservée à un autre endroit, par exemple sur l’espace de travail de l’école ou un support autorisé. Elle aide à retrouver son travail si l’appareil tombe en panne ou si un fichier est effacé. Respecte les consignes de l’école et ne copie pas un travail sur un service en ligne sans autorisation.
]

#schema-bilan[
  - *Système d’exploitation* : fait démarrer l’appareil, gère les fichiers et lance les applications.
  - *Application* : sert à une tâche précise.
  - *Fichier* : contenu enregistré sous un nom ; l’*extension* donne un indice sur son type.
  - *Dossier et arborescence* : rangent les fichiers pour les retrouver.
  - *Sauvegarde* : copie conservée ailleurs pour éviter une perte.
]

#je-retiens[
  - Le système d’exploitation fait fonctionner l’appareil ; une application sert à une tâche.
  - Les extensions donnent un indice sur le type de fichier.
  - Des noms clairs, des dossiers bien rangés et des sauvegardes protègent le travail.
  - Copier, déplacer, renommer et supprimer sont des actions différentes.
]

#je-me-teste[
  Réponds aux questions puis vérifie avec un camarade.
  #association(
    "Copier", "Déplacer",
    "Crée un deuxième exemplaire du fichier.",
    "Change le fichier d’emplacement sans le dupliquer.",
  )
  #complete(
    titre: "Complète les phrases",
    trous: (
      "Le logiciel qui démarre l’appareil et gère les fichiers est le ___ d’exploitation.",
      "L’ensemble des dossiers et sous-dossiers forme une ___.",
      "Une copie conservée à un autre endroit est une ___.",
    ),
  )
  #lignes(n: 2)
]

#je-reussis(titre: "Choisir la bonne action")[
  *Je comprends* : distinguer copier, déplacer et renommer.
  *Je réalise* : indique l’action à faire pour chacun des cas suivants :
  1. Tu veux garder une copie de ton exposé avant de le modifier.
  2. Tu veux ranger un fichier dans un autre dossier sans le laisser à l’ancien endroit.
  3. Tu veux appeler `nouveau1` ton exposé sur les volcans : `expose-volcans`.
  #coup-de-pouce[
    Copier = garder deux exemplaires ; déplacer = changer de dossier ; renommer = changer le nom.
  ]
  #lignes(n: 3)
]

#je-mentraine(titre: "Proposer un rangement")[
  On te donne cinq fichiers : trois sciences, un français et une image. Propose une arborescence
  de portfolio qui permet de les retrouver facilement.
  #lignes(n: 3)
]

#defi-scientifique(titre: "Organiser le portfolio de l’année")[
  Propose une arborescence pour un portfolio de classe : un dossier principal, au moins trois
  sous-dossiers, deux noms de fichiers précis et un emplacement de sauvegarde autorisé.
  #cadre(h: 5cm)
  #lignes(n: 2)
]

#note-enseignant[
  Réaliser le défi avec une arborescence fictive si les élèves ne disposent pas d’un compte personnel. Ne pas demander de déposer des travaux sur un service non validé par l’école.
]

#corrige[
  Je réussis : 1. copier ; 2. déplacer ; 3. renommer. \\
  Test : copier/déplacer ; système ; arborescence ; sauvegarde. \\
  Je m’entraîne : vérifier la présence d’un dossier principal, de sous-dossiers lisibles et de noms de fichiers précis.
]

#remediation[
  Manipuler des étiquettes ou des enveloppes-dossiers pour rendre concret le passage d’un fichier à un dossier.
  Faire redire oralement ce que chaque action modifie : emplacement, nom ou nombre d’exemplaires.
]
