#import "/lib/blocs.typ": *

= Systèmes, applications et organisation des fichiers <ch-fichiers>

#figure(image("../images/organiser-fichiers.svg", width: 78%), caption: [Exemple d’arborescence pour un portfolio])

#cours[
  Un appareil numérique fonctionne grâce à un *système d’exploitation*. Il permet à l’appareil de démarrer, de reconnaître ses composants et de lancer des applications. Une *application* est un programme qui aide à réaliser une tâche : écrire, dessiner, calculer ou consulter des informations.
]

== Système d’exploitation et application

#cours[
  Le système d’exploitation organise le fonctionnement général de l’appareil ; les applications servent à des usages particuliers. Par exemple, le système affiche le bureau et gère les fichiers, tandis qu’un traitement de texte permet de rédiger. On ouvre une application depuis une icône ou un menu, puis on la ferme quand on a terminé.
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

#attention[
  Demande l’accord de l’enseignant ou d’un adulte avant de supprimer un fichier ou de modifier un dossier partagé.
]

== Sauvegarder ses travaux

#cours[
  Une sauvegarde est une copie conservée à un autre endroit, par exemple sur l’espace de travail de l’école ou un support autorisé. Elle aide à retrouver son travail si l’appareil tombe en panne ou si un fichier est effacé. Respecte les consignes de l’école et ne copie pas un travail sur un service en ligne sans autorisation.
]

#je-retiens[
  - Le système d’exploitation fait fonctionner l’appareil ; une application sert à une tâche.
  - Les extensions donnent un indice sur le type de fichier.
  - Des noms clairs, des dossiers bien rangés et des sauvegardes protègent le travail.
  - Copier, déplacer, renommer et supprimer sont des actions différentes.
]

#exercice(titre: "Défi numérique — Organiser le portfolio de l’année", solution: [
  Exemple : `Portfolio` contient `Français`, `Maths`, `Sciences` et `Arts`. Dans `Sciences`, `experience-plantes.odt` et `photos-plantes.png`. Sauvegarde dans l’espace de classe prévu par l’enseignant.
])[
  Propose une arborescence pour un portfolio de classe : un dossier principal, au moins trois sous-dossiers, deux noms de fichiers précis et un emplacement de sauvegarde autorisé.
  #cadre(h: 5cm)
  #lignes(n: 2)
]

#note-enseignant[
  Réaliser le défi avec une arborescence fictive si les élèves ne disposent pas d’un compte personnel. Ne pas demander de déposer des travaux sur un service non validé par l’école.
]
