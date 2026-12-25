#import "/lib/blocs.typ": *

= Découvrir le tableur et représenter des données <ch-tableur>

#figure(image("../images/tableur-graphique.svg", width: 76%), caption: [Des données en tableau peuvent être représentées par un graphique])

#cours[
  Un tableur est un logiciel qui organise des informations en tableau et peut effectuer des calculs. Une feuille est formée de lignes numérotées et de colonnes repérées par des lettres. Leur croisement forme une cellule. Son adresse combine la lettre de la colonne et le numéro de la ligne : la cellule de la colonne B et de la ligne 3 s'appelle B3.
]

== Saisir et calculer

#cours[
  Une cellule peut contenir du texte, un nombre ou une date. Je place une seule information par cellule et j'ajoute des en-têtes pour expliquer les colonnes. Une formule commence par le signe =. Par exemple, `=B2+C2` additionne les valeurs des cellules B2 et C2. Si une valeur change, le tableur recalcule le résultat.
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

#note-enseignant[
  La notion de tri et de filtre est réservée au CM2. En CM1, rester sur la saisie, les calculs, la lecture et la représentation des données.
]

#cours[
  *CM2 — Trier et filtrer.* Trier réorganise les lignes selon une colonne, par exemple du plus petit au plus grand. Filtrer masque temporairement les lignes qui ne répondent pas à un critère ; les données ne sont pas supprimées. Je vérifie la colonne choisie et j'enlève le filtre pour retrouver toutes les lignes.
]

#je-retiens[
  - Une cellule est repérée par une adresse comme A1.
  - Une formule commence par `=` ; SOMME additionne et MOYENNE calcule une moyenne.
  - Un tableau bien titré et un graphique adapté facilitent la lecture des résultats.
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

#activite(titre: "Défi numérique — Enquête de classe")[
  Choisis avec l'enseignant une question simple, par exemple le moyen de transport pour venir à l'école. Recueille les réponses sans noter de données personnelles inutiles, compte les réponses par catégorie, puis saisis-les dans un tableur avec des en-têtes. Vérifie le total, crée un graphique en barres titré et rédige une phrase qui décrit un résultat. En CM2, trie le tableau ou applique un filtre, puis explique ce que tu as fait.
]

#note-enseignant[
  Pour une classe jeune, construire le tableau de comptage avant la saisie dans le tableur. Vérifier les réglages régionaux du logiciel si les formules diffèrent.
]
