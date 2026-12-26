#import "/lib/blocs.typ": *

= Découvrir le tableur et représenter des données <ch-tableur>

#figure(image("../ressources/images/tableur-graphique.svg", width: 76%), caption: [Des données en tableau peuvent être représentées par un graphique])

#ouverture(
  accroche: [
    Un tableau bien construit permet de calculer et de comparer des données en un instant.
  ],
  question: [
    Comment saisir, calculer et représenter des données pour répondre à une question ?
  ],
)[
  Ce chapitre t’aide à utiliser les cellules, les formules et les graphiques d’un tableur
  pour organiser des informations et présenter des résultats clairs.
]

#je-revois[
  Tu sais déjà organiser des informations dans un tableau à la main. Tu vas apprendre
  à les saisir dans un tableur, à utiliser des formules et à créer un graphique.
]

#mots-clefs[
  tableur, feuille, ligne, colonne, cellule, adresse, formule, fonction SOMME,
  fonction MOYENNE, graphique, tri, filtre
]

#je-m-interroge[
  - As-tu déjà vu un tableau avec des calculs automatiques ?
  - Comment trouver rapidement le total d’une liste de nombres ?
  - Qu’est-ce qui aide à comparer plusieurs quantités en un coup d’œil ?
]

#cours[
  Un tableur est un logiciel qui organise des informations en tableau et peut effectuer des calculs. Une feuille est formée de lignes numérotées et de colonnes repérées par des lettres. Leur croisement forme une cellule. Son adresse combine la lettre de la colonne et le numéro de la ligne : la cellule de la colonne B et de la ligne 3 s'appelle B3.
]

== Saisir et calculer

#cours[
  Une cellule peut contenir du texte, un nombre ou une date. Je place une seule information par cellule et j'ajoute des en-têtes pour expliquer les colonnes. Une formule commence par le signe =. Par exemple, `=B2+C2` additionne les valeurs des cellules B2 et C2. Si une valeur change, le tableur recalcule le résultat.
]

#definition("Cellule")[
  Croisement d’une ligne et d’une colonne dans une feuille de tableur. Elle est repérée
  par une adresse comme B3 (colonne B, ligne 3).
]

#je-cherche(titre: "Lire un tableau de données")[
  Observe le tableau de l’image ou un tableau fourni par l’enseignant. Réponds :
  - Que représentent les lignes ? les colonnes ?
  - Quelle est l’adresse de la première cellule de données ?
  - Quel calcul pourrait répondre à la question « combien au total ? » ?
  #document(titre: "Tableau et graphique")[
    Un tableau organise les données en lignes et en colonnes. Un graphique en barres
    permet de comparer rapidement les catégories.
  ]
]

#cours[
  La fonction SOMME additionne une série de cellules ; la fonction MOYENNE calcule leur moyenne. Dans de nombreux tableurs, on peut écrire `=SOMME(B2:B5)` pour additionner les cellules de B2 à B5, et `=MOYENNE(B2:B5)` pour en calculer la moyenne. Les noms et séparateurs peuvent varier selon le logiciel utilisé.
]

#activite(titre: "Un tableau de lectures")[
  Avec ton groupe, notez dans un tableau le nombre de livres lus par quatre élèves (prénoms ou codes choisis par l'enseignant, nombres uniquement). Ajoutez un en-tête à chaque colonne. Repérez l'adresse de la première cellule contenant un nombre et comparez vos tableaux.
]

== Lire, trier et représenter

#cours[
  Pour lire un tableau, je repère d'abord les en-têtes, puis je compare les valeurs d'une même colonne. Un graphique permet de voir rapidement des différences. Pour comparer des quantités, un diagramme en barres est souvent pratique. Je donne un titre au graphique, je nomme les axes si nécessaire et je vérifie que les catégories sont compréhensibles.
]

#cours[
  #attention[
    Avant de créer un graphique, vérifie que les bonnes cellules sont sélectionnées et que les en-têtes sont inclus. Un graphique sans titre peut être difficile à comprendre.
  ]
]

#je-me-documente(titre: "Des tableaux dans la vie quotidienne")[
  Les tableurs servent à gérer des budgets, des plannings, des listes d’élèves ou des relevés
  de mesures. Les données sont saisies une seule fois, puis réutilisées pour des calculs,
  des tris et des graphiques. Pour rester fiables, elles doivent être complètes et organisées
  dans des colonnes claires.
]

#culture-sciences[
  Les premiers tableurs électroniques ont été diffusés dans les années 1980. Ils ont remplacé
  les grands registres papier en recalculant automatiquement les résultats lorsque les
  valeurs changeaient. Aujourd’hui, on en utilise aussi pour analyser des mesures scientifiques.
]

#manipulation(titre: "Tester une formule")[
  Sur une feuille ou avec un tableur, place 2, 4, 3 et 5 dans les cellules B2 à B5.
  Écris une formule qui additionne ces valeurs, puis une autre qui calcule leur moyenne.
  Change une valeur et observe ce qui se passe.
]

#espace-sciences[
  Les tableurs aident à exploiter des mesures : température de la semaine, longueur de plantes,
  consommation d’eau. Choisis un relevé simple et imagine le tableau et le graphique qui
  le représenteraient le mieux.
]

#note-enseignant[
  La notion de tri et de filtre est réservée au CM2. En CM1, rester sur la saisie, les calculs, la lecture et la représentation des données.
]

#cours[
  *CM2 — Trier et filtrer.* Trier réorganise les lignes selon une colonne, par exemple du plus petit au plus grand. Filtrer masque temporairement les lignes qui ne répondent pas à un critère ; les données ne sont pas supprimées. Je vérifie la colonne choisie et j'enlève le filtre pour retrouver toutes les lignes.
]

#schema-bilan[
  - *Cellule* : croisement d’une ligne et d’une colonne ; adresse comme B3.
  - *Formule* : commence par `=` ; `=SOMME(B2:B5)` additionne ; `=MOYENNE(B2:B5)` calcule une moyenne.
  - *Graphique* : titre, catégories lisibles et en-têtes vérifiés.
  - *CM2* : trier réorganise les lignes ; filtrer masque temporairement certaines lignes.
]

#je-retiens[
  - Une cellule est repérée par une adresse comme A1.
  - Une formule commence par `=` ; SOMME additionne et MOYENNE calcule une moyenne.
  - Un tableau bien titré et un graphique adapté facilitent la lecture des résultats.
]

#je-me-teste[
  Vérifie tes connaissances sur les cellules, les formules et les graphiques.
  #choix-multiple(
    (
      [Une formule commence par le signe `=`.],
      [A1 désigne la cellule de la colonne A et de la ligne 1.],
      [SOMME calcule une moyenne.],
      [Un graphique sans titre reste facile à comprendre.],
    ),
    titre: "Choisis les affirmations exactes",
    solution: [Affirmations exactes : 1 et 2. SOMME additionne ; MOYENNE calcule une moyenne ; un titre aide à lire le graphique.],
  )
  - Écris une formule qui additionne les cellules B2 et B3.
  #lignes(n: 2)
]

#je-reussis(titre: "Construire une formule")[
  *Je comprends* : une formule commence par `=` et utilise les adresses des cellules.
  *Je réalise* : quatre élèves ont obtenu 5, 3, 4 et 6 points. Écris une formule qui donne
  le total, puis une formule qui donne la moyenne.
  #coup-de-pouce[
    Total = SOMME des cellules ; moyenne = MOYENNE des mêmes cellules.
  ]
  #lignes(n: 3)
]

#je-mentraine(titre: "Choisir le bon graphique")[
  Une classe compare le nombre de livres lus par quatre groupes. Indique quel type de
  graphique convient le mieux et deux éléments à ne pas oublier sur le graphique.
  #lignes(n: 3)
]

#defi-scientifique(titre: "Enquête de classe")[
  Choisis avec l'enseignant une question simple, par exemple le moyen de transport pour venir
  à l'école. Recueille les réponses sans noter de données personnelles inutiles, compte les
  réponses par catégorie, puis saisis-les dans un tableur avec des en-têtes. Vérifie le total,
  crée un graphique en barres titré et rédige une phrase qui décrit un résultat. En CM2,
  trie le tableau ou applique un filtre, puis explique ce que tu as fait.
]

#note-enseignant[
  Pour une classe jeune, construire le tableau de comptage avant la saisie dans le tableur. Vérifier les réglages régionaux du logiciel si les formules diffèrent.
]

#corrige[
  Test : 1 vrai, 2 vrai, 3 faux, 4 faux. Formule possible : `=B2+B3`. \\
  Je réussis : `=SOMME(B2:B5)` donne 18 ; `=MOYENNE(B2:B5)` donne 4,5. \\
  Je m’entraîne : diagramme en barres ; prévoir un titre et des catégories ou des axes lisibles.
]

#remediation[
  Refaire un tableau sur papier avant de passer au logiciel : placer les en-têtes, puis
  les valeurs, puis écrire la formule en nommant les cellules.
]

#exercice(titre: "Adresses et formule", solution: [
  L'adresse est C4. \
  La formule est `=A2+B2`.
])[
  Quelle est l'adresse de la cellule à la colonne C et à la ligne 4 ? \
  Écris une formule qui additionne A2 et B2.
  #lignes(n: 2)
]

#exercice(titre: "Calculer une moyenne", solution: [
  `=SOMME(B2:B5)` donne 14. \
  `=MOYENNE(B2:B5)` donne 3,5.
])[
  Quatre groupes ont trouvé 2, 4, 3 et 5 objets à recycler. \
  Écris une formule de tableur pour additionner les valeurs placées en B2 à B5. \
  Écris une formule pour leur moyenne.
  #lignes(n: 2)
]
