# Conventions Typst du projet

## Principe général

Chaque chapitre est écrit **une seule fois** dans `<tome>/chapitres/`. Les
blocs choisissent leur affichage selon la variante courante (`cours`, `cahier`
ou `guide`). Il ne faut pas maintenir trois versions séparées d’un même
contenu.

## Arborescence des sources

```text
lib/                    composants communs
documentation/          référentiel éditorial et technique
ressources/             ressources partagées de la collection
tome-01/                contenu du tome 1
  meta.typ              identité et métadonnées du tome
  contenu.typ           assemblage des modules
  cours.typ             point d’entrée du livre de cours
  cahier.typ            point d’entrée du cahier
  guide.typ             point d’entrée du guide
  modules/              ouverture, chapitres et bilan de chaque module
  chapitres/            un fichier par chapitre
  evaluations/          évaluations de fin de parcours
  ressources/           ressources propres au tome
  sorties/              sorties locales éventuelles
```

## Points d’entrée

Chaque support contient trois lignes :

```typst
#import "/lib/gabarit.typ": manuel
#import "meta.typ": meta
#show: manuel.with(meta: meta, variante: "cours")
#include "contenu.typ"
```

## Modules

Un fichier de module importe les blocs, appelle `#module(...)`, inclut ses
chapitres puis ajoute son bilan :

```typst
#import "/lib/blocs.typ": *

#module(
  1,
  "Titre du module",
  chapitres: ([Chapitre 1], [Chapitre 2]),
  objectifs: ([Objectif 1], [Objectif 2]),
  situation: [Situation de départ…],
)
#include "../chapitres/01-chapitre.typ"

#module-bilan("Titre du module")[
  #exercice(...)[...]
]
```

## Chapitres

- Importer les blocs avec `#import "/lib/blocs.typ": *`.
- Écrire le titre de chapitre avec `= Titre <ch-identifiant>`.
- Utiliser les blocs de la bibliothèque plutôt que des styles en dur.
- Les chemins d’images sont relatifs au fichier du chapitre :
  `../ressources/images/fichier.svg`.
- Les titres de niveau 2 structurent les sections internes du chapitre.
- Les compteurs d’exercices et de figures sont réinitialisés à chaque
  chapitre.

## Variantes et blocs conditionnels

La variante est stockée dans `variante-state` (`lib/configurations.typ`) et
positionnée par `manuel()`. Le helper `seulement(("cahier", "guide"), ...)`
limite l’affichage d’un contenu aux supports demandés.

| Élément | cours | cahier | guide |
|---|:-:|:-:|:-:|
| Texte brut, `astuce`, `attention`, `mots-clefs` | ✔ | ✔ | ✔ |
| `cours`, `je-retiens`, `je-revois`, `schema-bilan` | ✔ | | ✔ |
| `exercice`, `choix-multiple` | | ✔ | ✔ |
| `lignes`, `cadre` | | ✔ | |
| `solution`, `corrige`, `note-enseignant`, `remediation` | | | ✔ |

## Chemins et compilation

La compilation se fait depuis la racine du projet (`--root .`). Les imports de
bibliothèque utilisent donc `/lib/...`. Les inclusions de modules et de
chapitres utilisent des chemins relatifs au fichier courant.

## Bonnes pratiques

- Ne pas modifier `lib/` pour adapter un seul chapitre : utiliser les
  paramètres des blocs.
- Ne pas modifier `meta.typ` pour une question de mise en page globale.
- Toute nouvelle fonction de bloc est documentée dans
  `documentation/nomenclature-blocs.md`.
- Les blocs ne multiplient pas les variantes presque identiques : préférer une
  fonction paramétrée.
