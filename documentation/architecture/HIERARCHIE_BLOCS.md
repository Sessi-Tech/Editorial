# Hiérarchie et règles d’imbrication des blocs

## 1. Définitions

### 1.1. Bloc composite

Bloc qui possède une présentation propre et peut contenir plusieurs contenus
spécialisés. Exemples existants : `module`, `ouverture`, `activite`,
`atelier-sciences`, `exercice`, `choix-multiple`.

### 1.2. Bloc conteneur

Bloc qui organise ou masque des contenus sans porter lui-même de discours
pédagogique complet. Exemples : `boite`, `rubrique`, `seulement`,
`module-bilan`, `bloc-correction`.

### 1.3. Bloc élémentaire

Brique simple, sans enfants composites obligatoires. Exemples existants :
`tableau`, `lignes`, `cadre`, `case`, `definition`, `question` (proposé),
`consigne` (proposé), `materiel` (proposé), `etape` (proposé).

### 1.4. Règle de distinction

- Un bloc **composite** a un titre, une intention et une mise en page propres.
- Un bloc **conteneur** reçoit des enfants et applique une politique de
  visibilité ou de mise en page.
- Un bloc **élémentaire** ne doit pas contenir un autre bloc composite lourd,
  sauf exception documentée : par exemple, `tableau` peut contenir `case` ou
  `lignes`.

## 2. Classement des blocs

### 2.1. Blocs composites existants

- `module` : page d’ouverture de module.
- `ouverture` : accroche, question et présentation.
- `je-cherche` : investigation guidée.
- `je-me-documente` : apport documentaire.
- `culture-sciences` : mise en perspective.
- `document` : document encadré.
- `activite` : activité avec solution optionnelle.
- `atelier-sciences` : atelier scientifique.
- `defi-scientifique`, `projet`, `manipulation` : dispositifs pédagogiques.
- `exercice` : exercice avec solution optionnelle.
- `choix-multiple` : QCM.
- `je-me-teste`, `je-reussis`, `je-mentraine` : dispositifs d’évaluation et
  d’entraînement.
- `ressource-numerique` : ressource avec description et lien.
- `module-bilan` : conteneur composite de bilan.

### 2.2. Blocs conteneurs existants

- `boite` : cadre coloré avec titre.
- `rubrique` : `boite` avec visibilité par variante.
- `seulement` : masquage conditionnel.
- `bloc-correction` : encadré de correction.
- `glossaire` : liste structurée de définitions.
- `tableau` : conteneur de cellules.
- `lignes`, `cadre`, `case` : éléments de réponse.

### 2.3. Blocs composites proposés

- `experience` : expérience structurée avec matériel, sécurité, protocole,
  observations, résultat et conclusion.
- `fiche-enseignant` : fiche de préparation complète pour le guide.
- `deroulement` : organisation chronologique de séance.
- `schema-a-completer` : cadre guidé à compléter.
- `texte-a-completer` : alias/wrapper de `complete`.

### 2.4. Blocs élémentaires proposés

`consigne`, `question`, `materiel`, `etape`, `observation`, `resultat`,
`conclusion`, `prerequis`, `competences`, `objectif-pedagogique`,
`differenciation`, `prolongement`, `reference`, `ressource`,
`lien-numerique`, `schema`.

### 2.5. Éléments natifs Typst à conserver

- `=` / `heading` pour les titres ;
- `figure(image(...), caption: [...])` pour les illustrations ;
- `table` reste natif ; le bloc de dialogue est `tableau`.
- Ne pas créer de bloc `image` ou `table` : collision avec les fonctions
  natives Typst.

## 3. Relations parent-enfant

### 3.1. Tableau synthétique

| Relation | Autorisée | Obligatoire | Multiplicité | Restriction / mise en page |
|---|:---:|:---:|---|---|
| `module` > chapitre | Oui (éditoriale) | Recommandée | 1..n | Les chapitres sont inclus par `#include` après `#module(...)`, pas dans son corps |
| `module` > `module-bilan` | Oui | Recommandée | 0..1 | Le bilan suit les chapitres ; visible en cahier et guide |
| chapitre > `section` | Oui | Non | 0..n | Titres niveau 2 natifs ; wrapper `section` optionnel |
| chapitre > blocs pédagogiques | Oui | Oui | 1..n | Ordre éditorial recommandé ; pas de contrainte Typst |
| `je-cherche` > `document`, `experience`, `question` | Oui | Non | 0..n | Contenu libre dans le corps ; encadré unique |
| `activite` > `consigne`, `materiel`, `etape`, `question`, `lignes` | Oui | Non | 0..n | Le corps accepte du contenu libre ; `solution:` va dans le guide |
| `atelier-sciences` > `activite`, `experience`, `ressource-numerique`, `defi-scientifique` | Oui | Non | 0..n | `solution:` guide uniquement |
| `experience` > `materiel`, `securite`, `protocole`, `etape`, `observation`, `resultat`, `conclusion` | Oui (proposé) | Matériel et protocole recommandés | 0..n | Bloc composite non coupé ; les sous-blocs sont ordonnés |
| `exercice` > `consigne`, `question`, `coup-de-pouce`, `lignes`, `cadre` | Oui | Consigne recommandée | 0..n | `coup-de-pouce` visible cahier/guide ; `lignes`/`cadre` cahier seulement ; `solution:` guide |
| `exercice` > `tableau` | Oui | Non | 0..n | Tableau numéroté possible ; ne pas dépasser la largeur utile |
| `choix-multiple` > `case` | Oui | Oui (interne) | 1 par proposition | Le bloc gère lui-même les cases ; ne pas les recréer à la main |
| `module-bilan` > `exercice`, `qcm`, `corrige`, `remediation` | Oui | Non | 0..n | Bilan en page dédiée ; `corrige` et `remediation` guide seulement |
| `fiche-enseignant` > `objectif-pedagogique`, `prerequis`, `competences`, `deroulement`, `differenciation`, `evaluation`, `remediation`, `note-enseignant` | Oui (proposé) | Au moins un enfant | 0..n | Guide uniquement ; sous-blocs en colonne unique |
| `deroulement` > `etape` | Oui (proposé) | Recommandé | 1..n | Étapes numérotées et ordonnées |
| `document` > `question`, `tableau`, `reference`, `schema` | Oui | Non | 0..n | Document lisible et sourcé |
| `definition` / `notion` > texte | Oui | Oui | — | Ne pas imbriquer deux encadrés de définition |
| `boite` / `rubrique` > blocs élémentaires | Oui | — | 0..n | À réserver aux helpers et blocs composites ; pas dans les chapitres |

### 3.2. Relations interdites ou déconseillées

| Imbrication | Décision | Raison |
|---|---|---|
| `module` dans `module` | Interdite | Un module ne contient pas un autre module |
| `chapitre` dans `chapitre` | Interdite | Les chapitres sont des unités de premier niveau |
| `module-bilan` dans un chapitre | Déconseillée | Le bilan appartient au module, pas au chapitre |
| `fiche-enseignant` dans `exercice` | Interdite | Une fiche enseignant est un bloc de guide, pas un exercice |
| `cours` dans `exercice` | Déconseillée | Un exercice peut renvoyer au cours, mais ne doit pas le contenir |
| `solution` dans le corps d’un exercice en cahier | Interdite | La solution doit être dans le guide |
| `lignes` / `cadre` dans le guide | Interdite | Le guide ne propose pas d’espace de réponse vide |
| `note-enseignant` dans le cours ou le cahier | Interdite | Notes réservées au guide |
| `image` comme fonction Typst | Interdite | Collision avec la fonction native `image()` |
| `table` comme fonction Typst | Interdite | Collision avec la fonction native `table()` |
| `boite` / `rubrique` directement dans un chapitre | Déconseillée | Utiliser un bloc nommé ; garder les helpers pour `lib/` |
| `#block`, `#grid`, `#text` dans un chapitre | Déconseillée | Contourne la charte et duplique les styles |

## 4. Blocs composites : fonctionnement détaillé

### 4.1. `module`

Le module n’est pas un conteneur Typst complet. Sa structure réelle est :

```typst
#module(
  1,
  "Architecture, réseaux et logiciels",
  chapitres: ([L’ordinateur], [Systèmes], [Réseaux]),
  objectifs: ([Identifier], [Organiser]),
  competences: ([Décrire], [Classer]),
  situation: [#situation[...][...]],
  question: [Comment... ?],
)
#include "../chapitres/01-ordinateur.typ"
#include "../chapitres/02-systemes-fichiers.typ"
#module-bilan("Architecture, réseaux et logiciels")[
  ...
]
```

Conséquence : la validation « module > chapitre » est éditoriale et
documentaire. Une future version pourrait accepter un corps, mais cela
casserait le schéma existant et n’est pas recommandé à court terme.

### 4.2. `activite`

Signature existante :

```typst
#activite(titre: none, solution: none, corps)
```

Le corps peut contenir du texte, des listes, des tableaux, des questions, des
lignes ou des cadres. La solution n’est jamais rendue dans le cahier : elle est
affichée dans le guide via `bloc-correction`.

Mise en page :

- `boite` dédiée avec pictogramme ;
- en guide, si `solution` est fournie, `breakable: false` pour garder la
  correction avec l’activité ;
- en cours/cahier sans solution, le bloc peut se répartir sur plusieurs pages.

### 4.3. `experience` (proposé)

Signature cible :

```typst
#experience(
  titre: none,
  securite: none,
  solution: none,
  corps,
)
```

Enfants recommandés dans `corps` :

1. `#materiel[...]`
2. `#consigne[...]` / `#protocole[...]`
3. `#etape(1)[...]`, `#etape(2)[...]`
4. `#observation[...]`
5. `#resultat[...]`
6. `#conclusion[...]`

Le bloc `experience` est composite et non coupé (`breakable: false`) ; les
sous-blocs doivent rester courts. Pour les protocoles longs, prévoir une
option `breakable` ou découper en plusieurs expériences.

### 4.4. `exercice`

Signature existante :

```typst
#exercice(titre: none, solution: none, corps)
```

Enfants possibles dans le corps :

- `#consigne[...]` (proposé) ;
- `#question[...]` (proposé) ;
- `#tableau(...)`;
- `#coup-de-pouce[...]` ;
- `#lignes(n: 3)` ;
- `#cadre(h: 5cm)`.

La correction doit être fournie de préférence par le paramètre `solution:` :

```typst
#exercice(
  titre: "Entrée ou sortie ?",
  solution: [Clavier : entrée. Écran : sortie.],
)[
  Coche la bonne réponse.
  #lignes(n: 2)
]
```

Le bloc `solution[...]` autonome reste disponible pour les cas hors exercice,
mais il est moins lisible dans une correction intégrée.

### 4.5. `fiche-enseignant` (proposé)

Signature cible :

```typst
#fiche-enseignant(
  titre,
  duree: none,
  corps,
)
```

Le bloc est rendu uniquement dans le guide. Il est conçu comme un composite de
préparation de séance :

```typst
#fiche-enseignant(titre: "Séance 1 — Les composants", duree: "45 min")[
  #objectif-pedagogique[Identifier le rôle du processeur, de la mémoire et du stockage.]
  #prerequis[Savoir ouvrir et enregistrer un fichier.]
  #competences[Décrire le fonctionnement d’un appareil numérique.]
  #deroulement(duree: "45 min")[
    #etape(1, duree: "5 min")[Rappel des représentations.]
    #etape(2, duree: "15 min")[Observation guidée.]
    #etape(3, duree: "15 min")[Synthèse collective.]
    #etape(4, duree: "10 min")[Entraînement.]
  ]
  #differenciation[...]
  #evaluation[...]
  #remediation[...]
]
```

### 4.6. `module-bilan`

Signature existante :

```typst
#module-bilan(titre, corps)
```

Enfants recommandés :

- `#exercice(...)` (cahier et guide) ;
- `#choix-multiple(...)` ou `#qcm(...)` (cahier et guide) ;
- `#je-me-teste[...]` ;
- `#corrige[...]` (guide) ;
- `#remediation[...]` (guide).

Le bilan démarre sur une nouvelle page et n’est pas affiché dans le cours.

## 5. Conséquences sur la mise en page

1. **Blocs non coupés** : `boite`, `rubrique`, `exercice`, `choix-multiple`,
   `complete`, `association`, `module` et `bloc-correction` utilisent par défaut
   `breakable: false`. Un bloc trop haut est reporté sur la page suivante, ce qui
   peut créer une page partiellement vide ; c’est préférable à un titre orphelin.
2. **Solutions en guide** : `bloc-correction` ajoute un encadré vert à
   l’intérieur du bloc parent. Il ne doit pas être utilisé comme bloc autonome
   dans le cahier.
3. **Blocs à réponse** : `lignes` et `cadre` sont rendus par `seulement(("cahier",), ...)`.
   Dans le guide, ils disparaissent sans laisser de vide.
4. **Tableaux** : `tableau` accepte un nombre de colonnes et des cellules
   positionnelles ; il doit rester dans la largeur utile. Les en-têtes sont
   stylés globalement par `gabarit.typ`.
5. **Images** : utiliser `figure(image(..., width: 76%), caption: [...])` ; la
   légende est numérotée par chapitre via le gabarit.
6. **Rubriques longues** : si un bloc dépasse une page, prévoir explicitement
   `breakable: true` dans une future version ou scinder le contenu.
7. **Sauts de page** : un titre de chapitre numéroté déclenche un saut de page
   faible ; `module` et `module-bilan` créent leurs propres pages.

## 6. Règles de validation

Avant d’ajouter un nouveau bloc, vérifier :

1. le bloc a un nom fonctionnel et un nom technique kebab-case ;
2. son type est clair : composite, conteneur ou élémentaire ;
3. ses parents autorisés et enfants possibles sont documentés ;
4. sa visibilité par support est déclarée dans le registre central ;
5. il ne masque pas une fonction native Typst ;
6. il compile dans les trois supports avec des paramètres par défaut ;
7. il ne duplique pas un bloc existant sans justification ;
8. il est ajouté au `CATALOGUE_BLOCS.md`, à `MATRICE_SUPPORTS.md` et au
   `GUIDE_UTILISATION.md`.
