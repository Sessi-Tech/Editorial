#import "/lib/blocs.typ": *

= L’ordinateur et les appareils numériques <ch-ordinateur>

#figure(image("../ressources/images/appareils-numeriques.svg", width: 76%), caption: [Quelques appareils numériques du quotidien])

#ouverture(
  accroche: [
    Un ordinateur, une tablette, un téléphone : tous traitent des informations.
  ],
  question: [
    Comment un appareil numérique reçoit-il, traite-t-il et conserve-t-il les informations ?
  ],
)[
  Ce chapitre t’aide à observer les composants d’un appareil et à comprendre le trajet
  d’une information, de l’entrée à la sortie.
]

#je-revois[
  Tu sais déjà utiliser un clavier, une souris et un écran. Tu connais aussi
  la différence entre un fichier et un périphérique. Dans ce chapitre, tu relies
  ces acquis aux composants qui reçoivent, traitent et conservent les informations.
]

#mots-clefs[
  appareil numérique, processeur, mémoire vive, stockage, périphérique,
  entrée, sortie, bit, octet
]

#je-m-interroge[
  - Que vois-tu sur les appareils de l’image ? Quels usages reconnais-tu ?
  - Que se passe-t-il quand tu appuies sur une touche du clavier ?
  - Comment une photo peut-elle rester dans l’appareil après l’arrêt ?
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

#definition("Mémoire vive")[
  Mémoire temporaire de travail : elle contient les informations en cours d’utilisation
  et s’efface lorsque l’appareil est éteint.
]

#je-cherche(titre: "Reconnaître les composants")[
  Observe un ordinateur ou un schéma légendé. Repère le processeur, la mémoire vive et
  le stockage, puis réponds :
  - Quel composant reçoit les informations envoyées par le clavier ?
  - Où une photo peut-elle être conservée longtemps ?
  - Que se passe-t-il dans la mémoire vive quand on ferme l’appareil ?
  #document(titre: "Rôle des composants")[
    Le processeur traite les instructions. La mémoire vive garde le travail en cours.
    Le stockage garde durablement les fichiers.
  ]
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
  #tableau(
    3,
    caption: [Périphériques d’entrée ou de sortie],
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

#notion("Bit et octet", [
  Un bit est la plus petite information numérique : 0 ou 1. Un octet regroupe huit bits.
])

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
  #tableau(
    2,
    caption: [Étapes du trajet de l’information],
    [Étape], [Numéro],
    [Sortie], [#lignes(n: 1)],
    [Traitement], [#lignes(n: 1)],
    [Entrée], [#lignes(n: 1)],
    [Stockage], [#lignes(n: 1)],
  )
]

#je-me-documente(titre: "Des cartes perforées aux appareils actuels")[
  Les premiers ordinateurs occupaient une pièce entière et utilisaient des cartes
  perforées pour recevoir des instructions. Aujourd’hui, un téléphone tient dans la main,
  mais il contient toujours un processeur, de la mémoire, du stockage et des dispositifs
  d’entrée et de sortie. Les progrès viennent de la miniaturisation et de la vitesse
  des composants.
]

#culture-sciences[
  *Ada Lovelace* a écrit au XIXe siècle une suite d’instructions pour une machine
  à calculer imaginée par Charles Babbage. On la considère souvent comme une pionnière
  de la programmation, bien avant l’invention des ordinateurs électroniques.
]

#le-sais-tu[
  Un smartphone réunit dans un petit boîtier un processeur, de la mémoire vive, du stockage,
  un écran tactile, un appareil photo et plusieurs connexions sans fil.
]

#espace-sciences[
  Les appareils numériques sont partout : calculatrices, montres, bornes, tableaux interactifs.
  Cherche dans la classe trois objets qui contiennent un petit ordinateur et indique
  l’information qu’ils reçoivent et celle qu’ils affichent.
]

== Prendre soin de son poste de travail

#cours[
  Pour travailler confortablement, assieds-toi correctement, pose les pieds au sol si possible et garde l’écran à une distance adaptée. Fais des pauses régulières en regardant au loin. Garde les mains propres et sèches, éloigne les boissons du matériel et demande de l’aide avant de brancher ou déplacer un appareil.
]

#activite(titre: "Vérifier son installation")[[Avec l’enseignant, repère un geste qui protège le matériel et un réglage qui rend la posture plus confortable.]]

#schema-bilan(titre: "Le trajet d’une information")[
  - *Entrée* : clavier, souris, microphone, appareil photo → l’information arrive dans l’appareil.
  - *Traitement* : le processeur exécute les instructions.
  - *Stockage* : la mémoire vive garde temporairement ; le disque ou la mémoire garde durablement.
  - *Sortie* : écran, haut-parleur, imprimante → l’information est présentée.
]

#je-retiens[
  - Le processeur traite ; la mémoire vive garde temporairement ; le stockage conserve.
  - Les périphériques d’entrée envoient des informations ; ceux de sortie les présentent.
  - Un bit vaut 0 ou 1 ; huit bits forment un octet.
  - Une information peut entrer, être traitée, stockée et ressortir.
]

#je-me-teste[
  Réponds par vrai ou faux, puis justifie.
  #choix-multiple(
    (
      [La mémoire vive conserve un fichier après l’arrêt de l’appareil.],
      [Un micro est un périphérique d’entrée.],
      [Huit bits forment un octet.],
      [Une imprimante est un périphérique d’entrée.],
    ),
    titre: "Vrai ou faux ?",
    solution: [Vrai : 2 et 3. Faux : la mémoire vive s’efface à l’arrêt ; l’imprimante est une sortie.],
  )
  - Cite deux composants qui interviennent quand tu photographies un objet.
  #lignes(n: 2)
]

#je-reussis(titre: "Classer des situations")[
  *Je comprends* : pour chaque situation, repère l’information qui entre, l’information présentée
  et le composant qui conserve.
  *Je m’entraîne* : range ces éléments dans un tableau : clavier, écran, photo enregistrée,
  processeur, mémoire vive, micro.
  #coup-de-pouce[
    Pense au trajet : ce qui arrive → ce qui est traité → ce qui est conservé → ce qui ressort.
  ]
  #lignes(n: 3)
]

#je-mentraine(titre: "Comparer deux appareils")[
  Choisis un ordinateur et un téléphone. Donne un périphérique d’entrée, un périphérique
  de sortie et un exemple de fichier que chacun peut conserver.
  #lignes(n: 3)
]

#defi-scientifique(titre: "La fiche d’identité d’un appareil")[
  Choisis un appareil numérique. Complète sa fiche et ajoute un dessin légendé : nom,
  deux usages, un périphérique d’entrée, un périphérique de sortie et une façon de le connecter.
  #lignes(n: 3)
  #cadre(h: 5cm)
]

#note-enseignant[
  Le défi peut se faire sans appareil : les élèves s’appuient sur un appareil connu ou sur des images. Insister sur les différences entre mémoire vive et stockage sans entrer dans les détails techniques.
]

#corrige[
  Test : 1 faux, 2 vrai, 3 vrai, 4 faux. \\
  Je réussis : les informations utiles sont classées selon le trajet entrée → traitement → stockage → sortie. \\
  Je m’entraîne : accepter tout exemple cohérent, par exemple clavier et écran pour calculer, photo ou document enregistré.
]

#remediation[
  Refaire le schéma du trajet de l’information à partir d’un exemple vécu : prendre une photo,
  écrire un texte ou écouter une chanson. Nommer oralement chaque étape.
]
