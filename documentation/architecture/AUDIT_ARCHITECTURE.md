# Audit de l’architecture existante

> **Document de diagnostic historique.** Il décrit un état observé lors d’un
> audit antérieur et ne constitue pas la source normative du projet. Pour les
> règles actuelles, consulter `ARCHITECTURE_EDITORIALE.md`,
> `MATRICE_SUPPORTS.md` et `documentation/progression-collection.md`. Les
> commandes et résultats de compilation cités ci-dessous doivent être revérifiés
> avant publication.

## 1. Périmètre et méthode

Audit réalisé sur une version antérieure du dépôt avant réécriture. Les
constats ci-dessous reflètent alors les fichiers sources et
distinguent :

- **Existant vérifié** : présent dans le code et compilé ;
- **Existant à améliorer** : présent mais incomplet, ambigu ou incohérent ;
- **Nouveau / proposé** : absent du code actuel, à développer après validation.

L’audit ne conclut pas à une refonte immédiate. Il prépare une migration
progressive compatible avec les chapitres déjà rédigés.

## 2. État du dépôt et compilation

### 2.1. Structure observée

```text
lib/                     bibliothèque commune
  blocs.typ              point d’entrée public des blocs
  gabarit.typ            page, en-tête, pied, couverture, sommaire, annexes
  styles.typ             polices, neutres, couleurs sémantiques
  configurations.typ     variantes et libellés
  fonctions-communes.typ seulement, boite, rubrique, bloc-correction
  modules.typ            module, module-bilan
  chapitres.typ          rubriques de chapitre et de synthèse
  activites.typ          activité, atelier, manipulation, défi, projet
  exercices.typ          exercice, solution, tableau, lignes, cadre, case…
  evaluations.typ        choix-multiple, je-me-teste, corrigé, remédiation…
  medias.typ             ressource-numerique, espace-sciences
documentation/           référentiel éditorial et technique existant
ressources/              ressources partagées
tome-01/                 CI–CP, modèle de structure
tome-02/                 CE1–CE2, modèle de structure
tome-03/                 CM1–CM2, contenu complet
build/                   PDF générés
```

Le dossier `tomes/t3-cm1-cm2/` mentionné dans certaines consignes n’existe plus
dans l’arborescence actuelle : il a été renommé en `tome-03/`. Le fichier
d’assemblage correspondant est `tome-03/contenu.typ`.

### 2.2. Points d’entrée

Chaque tome possède trois points d’entrée :

- `tome-0X/cours.typ` ;
- `tome-0X/cahier.typ` ;
- `tome-0X/guide.typ`.

Ils suivent tous le même schéma :

```typst
#import "/lib/gabarit.typ": manuel
#import "meta.typ": meta
#show: manuel.with(meta: meta, variante: "cours")
#include "contenu.typ"
```

La variante `"cahier"` ou `"guide"` remplace la valeur de `variante`. Le fichier
`contenu.typ` est commun aux trois supports. La sélection du contenu est donc
bien centralisée à l’entrée du document puis dans les blocs.

### 2.3. Compilation vérifiée

- `make` compile les 9 PDF (3 tomes × 3 supports).
- `make -j4` a été exécuté avec succès pendant l’audit.
- Taille des sorties au moment de l’audit :
  - `tome-01` et `tome-02` : 4 pages par support, contenu modèle incomplet ;
  - `tome-03-cours.pdf` : 101 pages ;
  - `tome-03-cahier.pdf` : 117 pages ;
  - `tome-03-guide.pdf` : 136 pages.
- Contrôles automatisés effectués : aucune fuite de balisage Typst dans le texte
  extrait, aucun chevauchement de mots détecté par analyse des boîtes
  englobantes. La lecture directe des images rendues n’est pas disponible dans
  l’environnement de l’assistant ; la validation visuelle finale reste à faire
  par un humain.

## 3. Inventaire technique vérifié

### 3.1. Définitions présentes dans `lib/`

Le dossier `lib/` contient 68 déclarations `#let`, réparties ainsi :

| Catégorie                       | Nombre | Détail                                              |
| ------------------------------- | -----: | --------------------------------------------------- |
| Tokens de style                 |     16 | 4 polices, 4 neutres, 8 couleurs sémantiques        |
| Configuration                   |      3 | `variante-state`, `variantes`, `libelles`           |
| Gabarit                         |      1 | `manuel`                                            |
| Helpers internes                |      4 | `seulement`, `boite`, `rubrique`, `bloc-correction` |
| Blocs ou variables pédagogiques |     44 | dont la variable `case`                             |

Les blocs réellement exportés aux chapitres le sont via :

```typst
#import "/lib/blocs.typ": *
```

`lib/blocs.typ` importe avec `*` les styles, configurations, helpers et blocs.
Les chapitres accèdent donc aussi aux couleurs et aux helpers internes, même si
la convention documentée demande de privilégier les blocs.

### 3.2. Blocs structurels et de mise en page

| Nom technique  | Fichier           | Signature réelle                                                                                                 | Rôle actuel                                                                                  |
| -------------- | ----------------- | ---------------------------------------------------------------------------------------------------------------- | -------------------------------------------------------------------------------------------- |
| `manuel`       | `lib/gabarit.typ` | `manuel(meta: none, variante: "cours", body, colonnes: 1)`                                                       | Applique le gabarit complet : page, en-tête, pied, titres, couverture, sommaire, annexes     |
| `module`       | `lib/modules.typ` | `module(n, titre, chapitres: (), objectifs: (), competences: (), situation: none, visuel: none, question: none)` | Ouvre une page de module et affiche chapitres, objectifs, compétences, situation et question |
| `module-bilan` | `lib/modules.typ` | `module-bilan(titre, corps)`                                                                                     | Affiche un bilan de module uniquement en cahier et guide                                     |

Points importants :

- `manuel` n’est pas un bloc de contenu mais le gabarit du document.
- `module` ne contient pas physiquement les chapitres : il affiche seulement
  leur liste, puis les `#include` de chapitres suivent dans le fichier de
  module. La relation « module > chapitre » est éditoriale, pas une imbrication
  Typst.
- `module-bilan` est bien masqué dans le livre de cours par
  `seulement(("cahier", "guide"), ...)`.

### 3.3. Blocs de chapitre existants

| Nom technique      | Signature réelle                                   | Supports effectifs | Usage dans les tomes |
| ------------------ | -------------------------------------------------- | ------------------ | -------------------: |
| `ouverture`        | `ouverture(accroche: none, question: none, corps)` | tous               |                   15 |
| `je-m-interroge`   | `je-m-interroge(corps)`                            | tous               |                   15 |
| `je-cherche`       | `je-cherche(titre: none, corps)`                   | tous               |                   15 |
| `je-me-documente`  | `je-me-documente(titre: none, corps)`              | tous               |                   15 |
| `culture-sciences` | `culture-sciences(titre: none, corps)`             | tous               |                   15 |
| `le-sais-tu`       | `le-sais-tu(corps)`                                | tous               |                    2 |
| `document`         | `document(titre: none, corps)`                     | tous               |                   14 |
| `cours`            | `cours(corps)`                                     | cours, guide       |                   69 |
| `je-retiens`       | `je-retiens(corps)`                                | cours, guide       |                   18 |
| `je-revois`        | `je-revois(corps)`                                 | cours, guide       |                   15 |
| `schema-bilan`     | `schema-bilan(titre: none, corps)`                 | cours, guide       |                   15 |
| `mots-clefs`       | `mots-clefs(corps)`                                | tous               |                   15 |
| `notion`           | `notion(terme, definition)`                        | tous               |                    3 |
| `definition`       | `definition(terme, corps)`                         | tous               |                   15 |
| `objectifs`        | `objectifs(corps)`                                 | tous               |                    0 |
| `situation`        | `situation(titre: none, corps)`                    | tous               |                    4 |
| `astuce`           | `astuce(corps)`                                    | tous               |                   10 |
| `attention`        | `attention(corps)`                                 | tous               |                   12 |
| `note-enseignant`  | `note-enseignant(corps)`                           | guide              |                   17 |

### 3.4. Blocs d’activités et de médias existants

| Nom technique         | Signature réelle                                                 | Supports effectifs               | Usage |
| --------------------- | ---------------------------------------------------------------- | -------------------------------- | ----: |
| `activite`            | `activite(titre: none, solution: none, corps)`                   | tous ; solution guide uniquement |    20 |
| `atelier-sciences`    | `atelier-sciences(titre: none, solution: none, corps)`           | tous ; solution guide uniquement |     5 |
| `manipulation`        | `manipulation(titre: none, corps)`                               | tous                             |     9 |
| `defi-scientifique`   | `defi-scientifique(titre: none, corps)`                          | tous                             |    15 |
| `projet`              | `projet(titre: none, corps)`                                     | tous                             |     2 |
| `ressource-numerique` | `ressource-numerique(titre, url, description: none, type: none)` | tous                             |     3 |
| `espace-sciences`     | `espace-sciences(corps)`                                         | tous                             |     2 |

### 3.5. Blocs d’évaluation, d’exercice et outils existants

| Nom technique    | Signature réelle                                        | Supports effectifs                        |                            Usage |
| ---------------- | ------------------------------------------------------- | ----------------------------------------- | -------------------------------: |
| `exercice`       | `exercice(titre: none, solution: none, corps)`          | cahier, guide ; solution guide uniquement |                               37 |
| `solution`       | `solution(corps)`                                       | guide                                     |                                2 |
| `choix-multiple` | `choix-multiple(titres, solution: none, titre: none)`   | cahier, guide ; solution guide uniquement |                               14 |
| `je-me-teste`    | `je-me-teste(corps)`                                    | tous                                      |                               19 |
| `je-reussis`     | `je-reussis(titre: none, corps)`                        | tous                                      |                               15 |
| `je-mentraine`   | `je-mentraine(titre: none, corps)`                      | tous                                      |                               15 |
| `coup-de-pouce`  | `coup-de-pouce(corps)`                                  | cahier, guide                             |                               15 |
| `corrige`        | `corrige(corps)`                                        | guide                                     |                               19 |
| `remediation`    | `remediation(corps)`                                    | guide                                     |                               19 |
| `association`    | `association(terme1, terme2, definition1, definition2)` | tous                                      |                                8 |
| `complete`       | `complete(titre: none, texte: none, trous: ())`         | tous                                      |                                8 |
| `tableau`        | `tableau(colonnes, caption: none, ..cellules)`          | tous                                      |                                3 |
| `glossaire`      | `glossaire(entrees)`                                    | tous                                      |                                1 |
| `lignes`         | `lignes(n: 3)`                                          | cahier uniquement                         |                               88 |
| `cadre`          | `cadre(h: 4cm)`                                         | cahier uniquement                         |                               13 |
| `case`           | variable `box` exportée                                 | contexte dépendant                        | utilisé dans les tableaux et QCM |

### 3.6. Helpers internes

| Nom technique     | Fichier                      | Signature                                                                                                 | Fonction                                                         |
| ----------------- | ---------------------------- | --------------------------------------------------------------------------------------------------------- | ---------------------------------------------------------------- |
| `seulement`       | `lib/fonctions-communes.typ` | `seulement(variantes, corps)`                                                                             | Affiche `corps` si la variante courante appartient à `variantes` |
| `boite`           | `lib/fonctions-communes.typ` | `boite(titre, couleur, corps, breakable: false, pictogramme: "")`                                         | Cadre de base coloré avec titre et pictogramme                   |
| `rubrique`        | `lib/fonctions-communes.typ` | `rubrique(titre, couleur, pictogramme, corps, variantes: ("cours", "cahier", "guide"), breakable: false)` | `boite` pré-paramétrée par variantes                             |
| `bloc-correction` | `lib/fonctions-communes.typ` | `bloc-correction(corps, titre: "Correction")`                                                             | Encadré de correction/solution interne                           |

`bloc-correction` est utilisé par `activite`, `atelier-sciences`, `exercice` et
`choix-multiple`. Il n’est pas documenté dans `documentation/nomenclature-blocs.md`.

### 3.7. Styles et identité

`lib/styles.typ` définit :

- `police-texte = ("Lexend", "Nunito", "Fredoka", "DejaVu Sans")` ;
- `police-titre = ("Fredoka", "Lexend", "Nunito", "DejaVu Sans")` ;
- `police-code = ("DejaVu Sans Mono",)` ;
- À la date de cet audit, `police-picto` déclarait `Noto Sans Symbols2` en fallback ; vérifier `lib/styles.typ` pour la configuration actuelle.
- neutres `encre`, `encre-douce`, `regle`, `surface` ;
- huit couleurs sémantiques : `couleur-retiens`, `couleur-astuce`,
  `couleur-attention`, `couleur-exercice`, `couleur-solution`,
  `couleur-enseignant`, `couleur-activite`, `couleur-notion`.

`lib/gabarit.typ` arrange la page A4 en **une seule colonne** par défaut. La
documentation `documentation/charte-graphique.md` indique encore « Deux colonnes
par défaut » : c’est une incohérence documentaire à corriger.

## 4. Mécanisme de gestion des supports

Le mécanisme existant repose sur `lib/configurations.typ` :

```typst
#let variante-state = state("variante", "cours")
#let variantes = ("cours", "cahier", "guide")
```

`manuel()` met à jour `variante-state` avec la variante du point d’entrée. Les
blocs utilisent ensuite :

- soit `seulement(("cahier", "guide"), ...)` directement ;
- soit `rubrique(..., variantes: (...))`, qui appelle `seulement` ;
- soit un paramètre comme `solution:` qui n’est affiché que dans le guide via un
  `seulement(("guide",), ...)`.

### 4.1. Visibilité réellement codée

| Bloc                                                    | cours | cahier | guide |
| ------------------------------------------------------- | :---: | :----: | :---: |
| `cours`                                                 |  oui  |  non   |  oui  |
| `je-retiens`                                            |  oui  |  non   |  oui  |
| `je-revois`                                             |  oui  |  non   |  oui  |
| `schema-bilan`                                          |  oui  |  non   |  oui  |
| `exercice`                                              |  non  |  oui   |  oui  |
| `choix-multiple`                                        |  non  |  oui   |  oui  |
| `coup-de-pouce`                                         |  non  |  oui   |  oui  |
| `module-bilan`                                          |  non  |  oui   |  oui  |
| `solution`, `corrige`, `remediation`, `note-enseignant` |  non  |  non   |  oui  |
| `lignes`, `cadre`                                       |  non  |  oui   |  non  |
| `association`, `complete`, `tableau`, `glossaire`       |  oui  |  oui   |  oui  |
| Tous les autres blocs de chapitre et d’activité         |  oui  |  oui   |  oui  |

### 4.2. Limites du mécanisme actuel

1. **Visibilité dispersée** : les tuples `("cours", "guide")`,
   `("cahier", "guide")`, `("guide",)` sont répétés dans plusieurs fichiers.
2. **Pas de registre central** : impossible de lister ou tester la politique de
   visibilité sans lire chaque fonction.
3. **Noms ambigus** : `variante` est utilisé pour le support ; `cours` désigne à
   la fois une variante et une fonction de bloc.
4. **Effets de bord implicites** : `exercice` et `choix-multiple` appellent
   `counter("exercice").step()`, et `solution`/`corrige`/`remediation` supposent
   le guide sans garde-fou autre que `seulement`.
5. **Extensibilité** : ajouter une variante obligerait à modifier chaque appel
   `seulement`.

### 4.3. Changement déjà effectué avant cet audit

La mise en page est passée à une colonne par défaut (`colonnes: 1`), et les
blocs `choix-multiple` et `complete` ont été corrigés pour ne plus imprimer de
code Typst brut. Ces corrections sont acquises et doivent être préservées.

## 5. Écarts avec l’architecture demandée

### 5.1. Blocs demandés mais absents

Les blocs suivants ne sont pas implémentés dans `lib/` :

- structurels : `collection`, `tome`, `chapitre` (fonction dédiée), `section`,
  `fin-de-chapitre` ;
- cours : `methode` (seule `astuce` existe) ;
- cahier : `experience`, `qcm` (seul `choix-multiple` existe) ;
- guide : `fiche-enseignant`, `objectif-pedagogique`, `prerequis`,
  `competences` (paramètre de `module`, pas bloc), `deroulement`, `protocole`,
  `differenciation`, `prolongement`, `evaluation` ;
- élémentaires : `titre`, `consigne`, `question`, `image`, `schema`,
  `texte-a-completer`, `schema-a-completer`, `materiel`, `etape`, `observation`,
  `resultat`, `conclusion`, `reference`, `ressource`, `lien-numerique` ;
- `situation` existe comme bloc, mais pas comme composite avec sous-blocs
  typés ;
- `module-bilan` existe comme conteneur générique, sans enfants typés.

### 5.2. Blocs existants à améliorer

| Bloc / élément                  | Constat                                                           | Amélioration proposée                                                                             |
| ------------------------------- | ----------------------------------------------------------------- | ------------------------------------------------------------------------------------------------- |
| `seulement`                     | Politique dispersée                                               | Ajouter un registre central `politiques-support` et garder `seulement` comme primitive compatible |
| `module`                        | Liste les chapitres mais ne les inclut pas                        | Conserver le schéma actuel `#module(...)` + `#include` ; ne pas casser les modules existants      |
| `module-bilan`                  | Conteneur libre, sans validation                                  | Documenter les enfants autorisés ; ajouter éventuellement des helpers de synthèse                 |
| `complete`                      | Paramètre `texte` inutilisé                                       | Conservé pour compatibilité ; nouveau bloc/alias `texte-a-completer` plus explicite               |
| `objectifs`                     | Bloc peu utilisé (0 usage direct)                                 | Réutiliser dans `fiche-enseignant` et les pages de module                                         |
| `notion` / `definition`         | Présentations très proches                                        | Conserver les deux noms ; documenter la différence ou factoriser sans casser l’API                |
| `activite` / `atelier-sciences` | Enfants non typés, solution conditionnelle                        | Ajouter des sous-blocs élémentaires (`consigne`, `materiel`, `etape`…) et garder `corps` libre    |
| `exercice`                      | Solution paramétrable mais aussi `solution` autonome              | Recommander `solution:` dans `exercice` ; garder `#solution[...]` pour les cas hors exercice      |
| `tableau`                       | Fonctionne, mais les cellules d’en-tête dépendent du style global | Documenter la convention d’en-tête et les limites de colonnes                                     |
| `glossaire`                     | Utilisé seulement dans les annexes                                | Conserver comme élément de fin de document                                                        |
| `case`                          | Variable exportée, pas bloc                                       | Garder comme primitive ; documenter son usage dans `tableau` et `qcm`                             |

### 5.3. Incohérences documentaires et techniques

1. `documentation/charte-graphique.md` mentionne encore deux colonnes par défaut.
2. `documentation/nomenclature-blocs.md` ne mentionne pas `bloc-correction` ni
   `seulement`, et ne signale pas que `association`, `complete`, `tableau`,
   `glossaire` et `ressource-numerique` sont visibles dans les trois supports.
3. `README.md` indique la bonne matrice générale, mais pas le cas
   `je-revois` / `je-retiens` comme blocs cachés du cahier.
4. `Makefile` calcule `LIBS := $(wildcard lib/*.typ)` : une future
   réorganisation en sous-dossiers `lib/structure/`, `lib/pedagogie/`, etc. ne
   déclencherait pas la recompilation. Il faudra utiliser
   `$(shell find lib -name '*.typ')`.
5. `scripts/nouveau-chapitre.sh` génère encore un chapitre avec `#solution[...]`
   autonome et ne crée pas de module ni de fiche enseignant.
6. `tome-03/contenu.typ` contient du style en dur (`#block`, `#page(columns: 1)`,
   `#text`, `#heading`), de même que `tome-03/annexes.typ`.
7. `tome-03/chapitres/01-ordinateur.typ:119` contient une grille de schéma en
   dur (`#grid`, `#box`) : c’est un schéma pédagogique légitime, mais il devrait
   idéalement devenir un bloc `schema` ou un élément réutilisable.
8. `tome-01` et `tome-02` sont des modèles réduits (4 pages par support) et ne
   permettent pas de valider un contenu complet.

## 6. Synthèse : ce qui est solide, ce qui manque

### 6.1. Points solides

- Source unique : un chapitre alimente les trois supports.
- Séparation correcte entre `meta.typ`, `contenu.typ`, `lib/` et `styles.typ`.
- Gestion centralisée du gabarit dans `manuel()`.
- Bibliothèque déjà riche pour un manuel d’informatique : ouverture, cours,
  activités, exercices, QCM, corrigés, remédiation, lignes et cadres.
- Compilation fiable des 9 PDF et conventions de nommage cohérentes en
  kebab-case.

### 6.2. Manques structurants

- Pas de blocs composite pour le guide enseignant (`fiche-enseignant`,
  `deroulement`, `differenciation`).
- Pas de blocs expérimentaux normalisés (`experience`, `materiel`, `etape`,
  `observation`, `resultat`, `conclusion`).
- Pas de registre unique de visibilité des blocs.
- Pas de séparation en sous-dossiers de `lib/`, alors que la collection va
  grossir avec les blocs enseignant et élémentaires.
- Documentation partiellement désynchronisée du code.

## 7. Décision recommandée

1. **Valider la nomenclature cible et la matrice des supports** avant de créer
   de nouveaux blocs.
2. **Conserver l’API existante** : ne pas renommer `variante` en `support` de
   force, ne pas remplacer `= Titre <id>` par une fonction `chapitre`, ne pas
   supprimer `choix-multiple` au profit de `qcm`.
3. **Ajouter des alias et des blocs complémentaires** plutôt que réécrire :
   `qcm` → `choix-multiple`, `texte-a-completer` → `complete`,
   `methode` → `rubrique` dédiée, etc.
4. **Migrer `lib/` par étapes** avec `lib/blocs.typ` comme façade de
   compatibilité, puis mettre à jour le `Makefile` pour les dépendances
   récursives.
5. **Implémenter en priorité** : registre de visibilité, blocs élémentaires
   (`consigne`, `question`, `materiel`, `etape`, `observation`, `resultat`,
   `conclusion`), puis `experience` et `fiche-enseignant`, puis `qcm` et
   `deroulement`.

## 8. Références de l’audit

- `lib/gabarit.typ`
- `lib/fonctions-communes.typ`
- `lib/modules.typ`
- `lib/chapitres.typ`
- `lib/activites.typ`
- `lib/exercices.typ`
- `lib/evaluations.typ`
- `lib/medias.typ`
- `lib/styles.typ`
- `lib/configurations.typ`
- `lib/blocs.typ`
- `tome-03/contenu.typ`, `tome-03/modules/*.typ`, `tome-03/chapitres/*.typ`
- `tome-03/annexes.typ`, `tome-03/meta.typ`
- `README.md`, `Makefile` et les documents du dossier `documentation/`
