#import "/lib/blocs.typ": *

= L’ordinateur et les appareils numériques <ch-ordinateur>

#figure(image("../images/appareils-numeriques.svg", width: 76%), caption: [Quelques appareils numériques du quotidien])

#je-revois[
  Tu sais déjà utiliser un clavier, une souris et un écran. Tu connais aussi
  la différence entre un fichier et un périphérique. Dans ce chapitre, tu relies
  ces acquis aux composants qui reçoivent, traitent et conservent les informations.
]

#mots-clefs[
  appareil numérique, processeur, mémoire vive, stockage, périphérique,
  entrée, sortie, bit, octet
]

#cours[
  Les humains ont inventé des machines pour calculer et traiter des informations. Les premières machines à calculer étaient mécaniques ; aujourd’hui, les appareils numériques peuvent aussi écrire, dessiner, photographier, communiquer ou jouer. Ils traitent des informations codées avec deux signes : *0* et *1*.
]

== Des machines à calculer aux appareils d’aujourd’hui

#cours[
  Une calculatrice, un ordinateur, une tablette et un téléphone sont des appareils numériques. Certains objets du quotidien, comme une montre ou une enceinte connectée, contiennent aussi un petit ordinateur. Chaque appareil est conçu pour plusieurs usages, mais tous peuvent recevoir, traiter et parfois conserver des informations.
]

#activite(titre: "Comparer des appareils")[[Par groupes, observez ou nommez trois appareils numériques. Pour chacun, trouvez un usage et une information qu’il peut recevoir ou produire.]]

== Les composants : processeur, mémoire et stockage

#cours[
  Le *processeur* exécute les instructions et réalise les opérations. La *mémoire vive* (RAM) garde temporairement les informations utilisées pendant que l’appareil fonctionne ; elle se vide généralement quand on l’éteint. Le *stockage* conserve les fichiers plus longtemps, même après l’arrêt de l’appareil.
]

#astuce[
  Pense au bureau de travail : la mémoire vive ressemble à la place disponible sur le bureau ; le stockage ressemble à l’armoire où l’on range les documents.
]

== Entrées, sorties et connexions

#cours[
  Un périphérique d’*entrée* envoie une information vers l’ordinateur : clavier, souris, microphone ou appareil photo. Un périphérique de *sortie* présente une information : écran, haut-parleur ou imprimante. Certains, comme un écran tactile, font les deux. Les ports et les connexions (câble, Wi-Fi, Bluetooth) permettent aux appareils d’échanger des informations.
]

#exercice(titre: "Entrée ou sortie ?", solution: [
  Clavier : entrée \
  Écran : sortie \
  Microphone : entrée \
  Haut-parleur : sortie.
])[
  Coche la meilleure réponse pour chaque appareil.
  #table(
    columns: 3,
    inset: 5pt,
    stroke: 0.6pt + luma(170),
    [Appareil], [Entrée], [Sortie],
    [Clavier], [#case], [#case],
    [Écran], [#case], [#case],
    [Microphone], [#case], [#case],
    [Haut-parleur], [#case], [#case],
  )
]

== Bits et mesure de l’information

#cours[
  Dans un appareil numérique, un *bit* est une information qui peut prendre l’une de deux valeurs : 0 ou 1. Huit bits forment un *octet*. Les fichiers se mesurent souvent en kilo-octets (Ko), méga-octets (Mo) ou giga-octets (Go). En général, un fichier image prend plus de place qu’un court texte, et une vidéo en prend encore davantage.
]

#attention[
  Les unités indiquent une quantité d’information, pas la qualité d’un fichier. Un fichier plus volumineux n’est pas forcément meilleur.
]

== Le trajet de l’information

#cours[
  Une information peut suivre quatre étapes : elle entre dans l’appareil, elle est traitée par le processeur, elle peut être stockée, puis elle est présentée en sortie. Par exemple, quand tu prends une photo, l’appareil reçoit la lumière, traite l’image, l’enregistre et l’affiche à l’écran.
]

#grid(columns: (1fr, auto, 1fr, auto, 1fr, auto, 1fr), column-gutter: 4pt, align: center,
  [#box(inset: 6pt, stroke: 0.7pt + couleur-retiens, radius: 3pt)[Entrée]], [→],
  [#box(inset: 6pt, stroke: 0.7pt + couleur-retiens, radius: 3pt)[Traitement]], [→],
  [#box(inset: 6pt, stroke: 0.7pt + couleur-retiens, radius: 3pt)[Stockage]], [→],
  [#box(inset: 6pt, stroke: 0.7pt + couleur-retiens, radius: 3pt)[Sortie]],
)

#exercice(titre: "Remettre le trajet en ordre", solution: [
  Entrée (1) \
  Traitement (2) \
  Stockage (3) \
  Sortie (4).
])[
  Numérote les étapes de 1 à 4 :
  #table(columns: 2, inset: 4pt, stroke: 0.5pt + luma(180),
    [Étape], [Numéro],
    [Sortie], [#lignes(n: 1)],
    [Traitement], [#lignes(n: 1)],
    [Entrée], [#lignes(n: 1)],
    [Stockage], [#lignes(n: 1)],
  )
]

== Prendre soin de son poste de travail

#cours[
  Pour travailler confortablement, assieds-toi correctement, pose les pieds au sol si possible et garde l’écran à une distance adaptée. Fais des pauses régulières en regardant au loin. Garde les mains propres et sèches, éloigne les boissons du matériel et demande de l’aide avant de brancher ou déplacer un appareil.
]

#activite(titre: "Vérifier son installation")[[Avec l’enseignant, repère un geste qui protège le matériel et un réglage qui rend la posture plus confortable.]]

#je-retiens[
  - Le processeur traite ; la mémoire vive garde temporairement ; le stockage conserve.
  - Les périphériques d’entrée envoient des informations ; ceux de sortie les présentent.
  - Un bit vaut 0 ou 1 ; huit bits forment un octet.
  - Une information peut entrer, être traitée, stockée et ressortir.
]

#exercice(titre: "Défi numérique — La fiche d’identité d’un appareil", solution: [
  Réponses variables. Vérifier que l’appareil, ses usages, ses entrées/sorties et sa connexion sont plausibles ; le dessin doit comporter au moins deux légendes.
])[
  Choisis un appareil numérique. Complète sa fiche et ajoute un dessin légendé : nom, deux usages, un périphérique d’entrée, un périphérique de sortie et une façon de le connecter.
  #lignes(n: 3)
  #cadre(h: 5cm)
]

#note-enseignant[
  Le défi peut se faire sans appareil : les élèves s’appuient sur un appareil connu ou sur des images. Insister sur les différences entre mémoire vive et stockage sans entrer dans les détails techniques.
]
