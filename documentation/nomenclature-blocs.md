# Nomenclature des blocs Typst

Tous les blocs s’importent depuis `lib/blocs.typ` :

```typst
#import "/lib/blocs.typ": *
```

## Structure

| Bloc | Signature simplifiée | Fonction |
|---|---|---|
| `module` | `module(n, titre, chapitres: (), objectifs: (), competences: (), situation: none, visuel: none, question: none)` | Ouvrir un module |
| `module-bilan` | `module-bilan(titre)[...]` | Bilan de fin de module |

## Chapitre et contenus

| Bloc | Signature simplifiée | Variantes affichées |
|---|---|---|
| `ouverture` | `ouverture(accroche: none, question: none)[...]` | Toutes |
| `je-m-interroge` | `je-m-interroge[...]` | Toutes |
| `je-cherche` | `je-cherche(titre: none)[...]` | Toutes |
| `je-me-documente` | `je-me-documente(titre: none)[...]` | Toutes |
| `culture-sciences` | `culture-sciences(titre: none)[...]` | Toutes |
| `le-sais-tu` | `le-sais-tu[...]` | Toutes |
| `je-revois` | `je-revois[...]` | cours, guide |
| `cours` | `cours[...]` | cours, guide |
| `je-retiens` | `je-retiens[...]` | cours, guide |
| `schema-bilan` | `schema-bilan(titre: none)[...]` | cours, guide |
| `mots-clefs` | `mots-clefs[...]` | Toutes |
| `definition` | `definition(terme)[...]` | Toutes |
| `notion` | `notion(terme, definition)` | Toutes |
| `document` | `document(titre: none)[...]` | Toutes |

## Activités et réinvestissement

| Bloc | Signature simplifiée | Variantes affichées |
|---|---|---|
| `activite` | `activite(titre: none, solution: none)[...]` | Toutes (solution : guide) |
| `atelier-sciences` | `atelier-sciences(titre: none, solution: none)[...]` | Toutes |
| `manipulation` | `manipulation(titre: none)[...]` | Toutes |
| `defi-scientifique` | `defi-scientifique(titre: none)[...]` | Toutes |
| `projet` | `projet(titre: none)[...]` | Toutes |

## Exercices et évaluation

| Bloc | Signature simplifiée | Variantes affichées |
|---|---|---|
| `exercice` | `exercice(titre: none, solution: none)[...]` | cahier, guide |
| `solution` | `solution[...]` | guide |
| `je-me-teste` | `je-me-teste[...]` | Toutes |
| `je-reussis` | `je-reussis(titre: none)[...]` | Toutes |
| `je-mentraine` | `je-mentraine(titre: none)[...]` | Toutes |
| `choix-multiple` | `choix-multiple(titres, solution: none, titre: none)` | cahier, guide |
| `corrige` | `corrige[...]` | guide |
| `remediation` | `remediation[...]` | guide |
| `coup-de-pouce` | `coup-de-pouce[...]` | cahier, guide |

## Aides de réponse (cahier)

| Bloc | Signature | Effet |
|---|---|---|
| `lignes` | `lignes(n: 3)` | Lignes d’écriture |
| `cadre` | `cadre(h: 4cm)` | Cadre pour dessiner ou coller |
| `case` | `#case Texte` | Case à cocher |
| `tableau` | `tableau(colonnes, caption: none, ...cellules)` | Tableau légendé |
| `glossaire` | `glossaire((("Terme", "Définition"),))` | Liste de définitions |

## Accompagnement et médias

| Bloc | Signature simplifiée | Variantes affichées |
|---|---|---|
| `astuce` | `astuce[...]` | Toutes |
| `attention` | `attention[...]` | Toutes |
| `note-enseignant` | `note-enseignant[...]` | guide |
| `ressource-numerique` | `ressource-numerique(titre, url, description: none, type: none)` | Toutes |
| `espace-sciences` | `espace-sciences[...]` | Toutes |
| `association` | `association(terme1, terme2, def1, def2)` | Toutes |
| `complete` | `complete(titre: none, texte: none, trous: ())` | Toutes |

## Implémentation

| Fichier | Responsabilité |
|---|---|
| `lib/blocs.typ` | Point d’entrée et réexport des blocs |
| `lib/fonctions-communes.typ` | `boite`, `seulement`, `rubrique` |
| `lib/modules.typ` | `module`, `module-bilan` |
| `lib/chapitres.typ` | Rubriques de chapitre |
| `lib/activites.typ` | Activités et défis |
| `lib/exercices.typ` | Exercices, tableaux, aides de réponse |
| `lib/evaluations.typ` | Auto-évaluation, entraînement, corrigés |
| `lib/medias.typ` | Ressources numériques |
| `lib/styles.typ` | Polices, couleurs, neutres |
| `lib/configurations.typ` | Variantes et libellés |
| `lib/gabarit.typ` | Page de titre, appareil critique, mise en page |
