# Guide d’utilisation de la collection

## 1. Objet

Ce guide s’adresse aux auteurs de contenu et aux enseignants qui modifient les
manuels. Il décrit :

- l’organisation des fichiers ;
- la rédaction d’un chapitre ;
- l’emploi des blocs existants ;
- les blocs proposés à venir ;
- les commandes de compilation et de contrôle.

Tous les exemples sont du code Typst destiné aux fichiers de chapitre. Les
blocs proposés doivent être validés puis implémentés avant d’être utilisés dans
les tomes.

## 2. Arborescence utile

```text
manuel/
├── lib/
│   ├── blocs.typ                 façade : importer ce fichier dans les chapitres
│   ├── gabarit.typ               mise en page générale
│   ├── styles.typ                polices et couleurs
│   ├── configurations.typ        variantes et libellés
│   ├── fonctions-communes.typ    boites, rubriques, corrections
│   └── ...
├── tome-01/                      un dossier par tome
│   ├── meta.typ                  titre, couleur, niveau, annexes
│   ├── contenu.typ               point d’entrée du PDF
│   ├── cours.typ                 variante cours
│   ├── cahier.typ                variante cahier
│   ├── guide.typ                 variante guide
│   ├── chapitres/                contenu des chapitres
│   └── annexes.typ               glossaire, index
├── documentation/
│   └── architecture/             référentiels et spécifications
├── build/                        PDF générés
└── Makefile
```

### 2.1. Règle d’import unique

Dans un chapitre, ne jamais importer les fichiers internes de `lib/`. Utiliser
uniquement :

```typst
#import "/lib/blocs.typ": *
```

Cela garantit que les blocs publics, les styles et les configurations sont
disponibles de la même manière dans les trois variantes.

## 3. Créer un nouveau chapitre

### 3.1. Créer le fichier

```bash
./scripts/nouveau-chapitre.sh 03 reseaux "Réseaux et Internet"
```

Le script crée un fichier dans `tome-03/chapitres/`. Vérifier ensuite son nom
et son emplacement. Le script actuel utilise encore `#solution[...]` ; à
remplacer par le paramètre `solution:` du bloc `exercice` lors de la migration.

### 3.2. Structure recommandée

```typst
#import "/lib/blocs.typ": *
#import "../meta.typ": couleur-tome

= Réseaux et Internet <ch-reseaux>

#ouverture[
  Un réseau permet à plusieurs appareils de communiquer entre eux.
][
  Comment les informations circulent-elles d’un appareil à un autre ?
]

#cours[
  Un réseau informatique relie des appareils qui échangent des données.
  Chaque appareil possède une adresse qui permet de l’identifier.
]

#astuce[
  Un réseau peut être local, comme celui d’une salle informatique, ou
  mondial, comme Internet.
]

#exercice(
  titre: "Identifier un réseau",
  solution: [Le réseau de la salle de classe relie les ordinateurs entre eux.],
)[
  Cite un réseau que tu utilises au quotidien et explique à quoi il sert.
  #lignes(n: 3)
]

#je-me-teste[
  #choix-multiple(
    question: "Que relie un réseau informatique ?",
    propositions: (
      [Des appareils qui échangent des données],
      [Uniquement des imprimantes],
      [Uniquement des sites web],
    ),
    reponse: 1,
  )
]
```

### 3.3. Ajouter le chapitre au module

Dans le fichier du module (`tome-03/modules/01-...typ`) ou dans
`tome-03/contenu.typ`, vérifier que le chapitre est inclus après l’appel
`#module(...)` :

```typst
#include "../chapitres/03-reseaux.typ"
```

Un chapitre inclus sans module parent compile, mais rompt la numérotation et la
progression pédagogique.

## 4. Rédiger avec les blocs existants

### 4.1. Ouvrir un module

```typst
#module(
  1,
  "Architecture, réseaux et logiciels",
  chapitres: (
    [L’ordinateur],
    [Systèmes de fichiers],
    [Réseaux et Internet],
  ),
  objectifs: (
    [Identifier les composants d’un ordinateur],
    [Organiser des fichiers dans une arborescence],
  ),
  competences: (
    [Décrire le fonctionnement d’un appareil numérique],
    [Protéger ses données],
  ),
  situation: [
    Un élève prépare un exposé sur les métiers du numérique.
  ],
  question: [Comment un ordinateur traite-t-il et conserve-t-il l’information ?],
)
```

### 4.2. Développer le cours

```typst
#cours[
  Le processeur exécute les instructions. La mémoire vive stocke
  temporairement les données utilisées. Le disque conserve les fichiers.
]
```

Blocs associés :

```typst
#definition[
  La mémoire vive est une mémoire volatile : son contenu disparaît à l’arrêt
  de l’appareil.
]

#je-retiens[
  Un ordinateur reçoit des informations, les traite, les stocke et les affiche.
]

#schema-bilan[
  #figure(
    image("images/schema-ordinateur.svg", width: 70%),
    caption: [Les grandes parties d’un ordinateur.],
  )
]

#je-revois[
  Les périphériques d’entrée envoient des informations à l’unité centrale.
]
```

### 4.3. Proposer une activité

```typst
#activite(
  titre: "Observer les composants",
  solution: [
    La carte mère relie le processeur, la mémoire et les périphériques.
  ],
)[
  Ouvre le boîtier ou observe le schéma fourni.
  #consigne[Repère le processeur, la mémoire et le disque.]
  #lignes(n: 4)
]
```

Dans le cours et le cahier, la solution n’apparaît pas. Dans le guide, elle est
affichée dans un encadré de correction.

### 4.4. Écrire un exercice

```typst
#exercice(
  titre: "Entrée ou sortie ?",
  solution: [Le clavier est une entrée ; l’écran est une sortie.],
)[
  Pour chaque appareil, indique s’il s’agit d’une entrée ou d’une sortie.
  #tableau(
    colonnes: 3,
    [Appareil], [Entrée], [Sortie],
    [Clavier], [ ], [ ],
    [Écran], [ ], [ ],
  )
]
```

Règles :

- la correction va dans `solution:` ;
- ne pas mettre `#solution[...]` dans le corps d’un exercice de cahier ;
- `#lignes(n: 3)` et `#cadre(h: 5cm)` disparaissent automatiquement du guide ;
- `#coup-de-pouce[...]` est visible dans le cahier et le guide.

### 4.5. Rédiger un QCM

```typst
#choix-multiple(
  question: "Quel composant conserve les fichiers ?",
  propositions: (
    [La mémoire vive],
    [Le disque],
    [Le clavier],
  ),
  reponse: 2,
)[
  Explication : le disque conserve les données même appareil éteint.
]
```

L’explication après le tableau est réservée au guide. Le bloc `qcm` sera un
alias de `choix-multiple` :

```typst
#qcm(
  question: "Quel composant conserve les fichiers ?",
  propositions: ([La mémoire vive], [Le disque], [Le clavier]),
  reponse: 2,
)
```

### 4.6. Différencier les supports

| Besoin | Bloc à utiliser | Supports visibles |
|---|---|---|
| Développement du cours | `cours` | Cours, guide |
| Synthèse d’essentiel | `je-retiens` | Cours, guide |
| Révision rapide | `je-revois` | Cours, guide |
| Schéma de synthèse | `schema-bilan` | Cours, guide |
| Activité à faire | `activite` | Tous |
| Exercice | `exercice` | Cahier, guide |
| QCM | `choix-multiple` / `qcm` | Cahier, guide |
| Auto-évaluation | `je-me-teste` | Tous |
| Bilan de module | `module-bilan` | Cahier, guide |
| Correction | `corrige` / `solution` | Guide |
| Remédiation | `remediation` | Guide |
| Note de mise en œuvre | `note-enseignant` | Guide |
| Espace de réponse | `lignes` / `cadre` | Cahier |
| Case à cocher | `case` | Cahier, guide (dans un tableau) |

## 5. Blocs proposés : usage cible

Ces blocs ne sont pas encore disponibles dans `lib/`. Les exemples servent de
spécification pour l’implémentation future.

### 5.1. Expérience

```typst
#experience(titre: "Mesurer la tension", solution: [La tension vaut environ 4,5 V.])[
  #materiel[Une pile, un voltmètre, deux fils.]
  #protocole[
    #etape(1)[Brancher le voltmètre en dérivation.]
    #etape(2)[Lire la valeur affichée.]
  ]
  #observation[La valeur affichée est stable.]
  #resultat[Le voltmètre indique 4,5 V.]
  #conclusion[La pile fournit une tension continue.]
]
```

### 5.2. Méthode

```typst
#methode(
  titre: "Lire un graphique",
)[
  1. Repérer les axes et leurs unités.
  2. Identifier la grandeur qui varie.
  3. Lire la valeur demandée.
]
```

### 5.3. Fiche enseignant

```typst
#fiche-enseignant(titre: "Séance 1 — Découvrir l’ordinateur", duree: "45 min")[
  #objectif-pedagogique[Identifier les composants principaux d’un ordinateur.]
  #prerequis[Savoir ouvrir et enregistrer un fichier.]
  #competences[Décrire le fonctionnement d’un appareil numérique.]
  #deroulement(duree: "45 min")[
    #etape(1, duree: "5 min")[Recueillir les représentations.]
    #etape(2, duree: "15 min")[Observer et nommer les composants.]
    #etape(3, duree: "15 min")[Mettre en relation avec le schéma.]
    #etape(4, duree: "10 min")[Vérifier les acquis.]
  ]
  #differenciation[
    Pour les élèves en difficulté, fournir la légende du schéma à replacer.
  ]
  #evaluation[
    Observation des réponses et de la participation à l’oral.
  ]
  #prolongement[
    Chercher les composants d’un smartphone et les comparer à ceux d’un PC.
  ]
]
```

### 5.4. Texte à compléter

```typst
#texte-a-completer[
  Un ordinateur reçoit des informations par ses [[périphériques]],
  les traite grâce au [[processeur]] et les affiche sur [[l’écran]].
]
```

`texte-a-completer` est un alias de `complete`. L’implémentation doit garantir
le même rendu et la même visibilité.

### 5.5. Schéma à compléter

```typst
#schema-a-completer(
  image: "images/schema-ordinateur.svg",
  legende: [Complète les légendes du schéma.],
  lignes: 4,
)
```

### 5.6. Question et consigne

```typst
#consigne[Observe le schéma puis réponds aux questions.]
#question[Quel composant traite les informations ?]
#lignes(n: 2)
```

Les blocs `consigne` et `question` doivent rester légers et pouvoir être
utilisés dans `activite`, `exercice`, `je-cherche` ou `experience`.

## 6. Compiler et vérifier

### 6.1. Compilation complète

```bash
make -j4
```

Les PDF sont générés dans `build/`. Vérifier les messages d’avertissement Typst
en fin de compilation.

### 6.2. Compiler un seul fichier

```bash
typst compile tome-01/cours.typ build/tome-01-cours.pdf
typst compile tome-01/cahier.typ build/tome-01-cahier.pdf
typst compile tome-01/guide.typ build/tome-01-guide.pdf
```

Remplacer `tome-01` par le tome concerné et `cours`, `cahier`, `guide` par la
variante.

### 6.3. Vérifier les fuites de code

Deux sources possibles :

- un `#` Typst non voulu dans du texte ;
- un bloc mal fermé ou une accolade mal placée.

Commandes utiles :

```bash
pdftotext build/tome-03-guide.pdf - | grep -nE '#(let|if|for|context|block|text)\b'
```

### 6.4. Vérifier la visibilité des blocs

Contrôles manuels recommandés sur chaque tome :

| Vérification | Commande ou méthode |
|---|---|
| Pas de correction dans le cahier | Rechercher un texte de solution dans `build/tome-XX-cahier.pdf` |
| Notes enseignant absentes du cours/cahier | Rechercher `note-enseignant`, `corrige`, `remediation` |
| `module-bilan` absent du cours | Rechercher `Bilan` ou le titre du bilan |
| `lignes` et `cadre` absents du guide | Vérifier visuellement ou par extraction |
| Pas de page blanche accidentelle | Parcourir les PDF ou compter les pages |
| Pagination correcte | Vérifier la séquence de pages en bas de page |

### 6.5. Vérifier la mise en page

- Les titres de chapitre commencent sur une nouvelle page.
- Le sommaire est à jour et sans dépassement.
- Les tableaux ne dépassent pas la largeur de la page.
- Les blocs non coupés ne laissent pas un titre seul en bas de page.
- Les images et légendes restent groupées.
- Les solutions du guide restent avec l’exercice ou l’activité concernée.

## 7. Modifier un style

### 7.1. Ne pas styler dans les chapitres

À éviter :

```typst
#text(fill: rgb("#ff0000"))[Texte important]
#block(inset: 8pt, stroke: 1pt)[...]
#grid(columns: (1fr, 1fr), [...], [...])
```

À préférer :

```typst
#attention[Texte important]
#astuce[...]
#tableau(colonnes: 2, ...)
```

### 7.2. Modifier les tokens

Les polices, couleurs et espacements globaux se modifient dans
`lib/styles.typ`. Les styles de page et de titres se modifient dans
`lib/gabarit.typ`. Après modification, recompiler les 9 PDF et vérifier
visuellement les pages de couverture, de module, de chapitre et d’annexe.

### 7.3. Couleurs par tome

La couleur de tome est définie dans `tome-0X/meta.typ` et passée à `manuel()` :

```typst
#let meta = (
  titre: "Technologie — Cycle 3",
  couleur: rgb("#2563eb"),
  // ...
)
```

Ne pas coder en dur une couleur de tome dans un chapitre.

## 8. Ajouter un bloc

Procédure recommandée, après validation de l’architecture :

1. Vérifier que le bloc n’existe pas et n’est pas un alias possible.
2. Définir son type : composite, conteneur ou élémentaire.
3. Définir sa signature et ses valeurs par défaut.
4. Déclarer sa politique de support.
5. Implémenter le bloc dans le fichier cible.
6. Le réexporter dans `lib/blocs.typ`.
7. Ajouter un exemple dans un chapitre de test.
8. Compiler les trois variantes et vérifier sa visibilité.
9. Mettre à jour :
   - `CATALOGUE_BLOCS.md` ;
   - `MATRICE_SUPPORTS.md` ;
   - `HIERARCHIE_BLOCS.md` ;
   - `ARCHITECTURE_TECHNIQUE.md` ;
   - ce guide.
10. Ajouter un contrôle dans `make check` si le comportement est critique.

### 8.1. Modèle de bloc simple

```typst
#let ma-rubrique(
  titre: none,
  breakable: false,
  corps,
) = {
  boite(
    titre: titre,
    pictogramme: "💡",
    couleur: couleur-accent,
    breakable: breakable,
  )[#corps]
}
```

### 8.2. Modèle de bloc avec visibilité

```typst
#let mon-bloc(corps) = context {
  if variante-state.get() in ("cahier", "guide") {
    boite(
      titre: "Mon bloc",
      pictogramme: "✏️",
      couleur: couleur-accent,
      breakable: false,
    )[#corps]
  }
}
```

### 8.3. Modèle de bloc avec solution

```typst
#let mon-exercice(
  titre: none,
  solution: none,
  corps,
) = context {
  if variante-state.get() in ("cahier", "guide") {
    boite(
      titre: titre,
      pictogramme: "📝",
      couleur: couleur-accent,
      breakable: solution == none,
    )[#corps #if solution != none { bloc-correction(solution) }]
  }
}
```

## 9. Erreurs fréquentes

| Erreur | Symptôme | Correction |
|---|---|---|
| Accolade ou crochet non fermé | `expected closing delimiter` | Vérifier la fin du bloc |
| `#` devant un mot ordinaire | Fuite de code dans le PDF | Retirer `#` ou échapper `\#` |
| Appel de bloc dans le mauvais support | Contenu inattendu | Vérifier la politique de visibilité |
| `#import` d’un fichier interne de `lib/` | Rupture lors d’un déplacement | Importer `/lib/blocs.typ` |
| `#image` créé comme bloc | Collision Typst | Utiliser `figure(image(...))` |
| Tableau trop large | Débordement | Réduire le nombre de colonnes ou utiliser `width: 100%` |
| Bloc non coupé trop haut | Page très vide | Scinder ou prévoir `breakable: true` |
| Chapitre non inclus | Absent du PDF | Vérifier `#include` dans le module ou `contenu.typ` |
| Solution visible dans le cahier | Fuite pédagogique | Utiliser `solution:` ou `#solution[...]` |
| `module-bilan` visible dans le cours | Contenu de bilan dans le cours | Utiliser `#module-bilan(...)` et vérifier la politique |

## 10. Checklist avant livraison

- [ ] Le chapitre est inclus dans le bon module.
- [ ] Les titres suivent la hiérarchie de la charte.
- [ ] Le cours est dans `cours[...]` ou un bloc dédié.
- [ ] Les exercices ont leur correction dans `solution:`.
- [ ] Les QCM utilisent `choix-multiple` ou `qcm`.
- [ ] Les espaces de réponse sont en cahier uniquement.
- [ ] Les notes enseignant sont dans le guide uniquement.
- [ ] Aucun style en dur n’a été ajouté dans le chapitre.
- [ ] Aucun `#` ne fuit dans le texte.
- [ ] Les 9 PDF compilent sans erreur.
- [ ] Les contrôles de visibilité sont passés.
- [ ] La documentation a été mise à jour si un bloc a été ajouté ou modifié.
