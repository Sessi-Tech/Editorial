# Architecture technique Typst

## 1. État actuel vérifié

L’architecture actuelle est plate et simple :

```text
lib/
├── blocs.typ              façade publique
├── gabarit.typ            document, page, titres, couverture, sommaire
├── styles.typ             polices, neutres, couleurs
├── configurations.typ     variante-state, variantes, libelles
├── fonctions-communes.typ seulement, boite, rubrique, bloc-correction
├── modules.typ            module, module-bilan
├── chapitres.typ          rubriques de chapitre
├── activites.typ          activité, atelier, manipulation, défi, projet
├── exercices.typ          exercice, solution, tableau, lignes, cadre, case
├── evaluations.typ        choix-multiple, je-me-teste, corrigé, remédiation
└── medias.typ             ressource-numerique, espace-sciences
```

### 1.1. Graphe des dépendances actuel

```text
styles.typ
configurations.typ
       │
       ├── fonctions-communes.typ (importe styles + configurations)
       │        │
       │        ├── modules.typ
       │        ├── chapitres.typ
       │        ├── activites.typ
       │        ├── exercices.typ
       │        ├── evaluations.typ (importe aussi case de exercices)
       │        └── medias.typ
       │
       └── gabarit.typ (importe styles + configurations)

blocs.typ
  └── réexporte styles, configurations, fonctions-communes,
      modules, chapitres, activites, exercices, evaluations, medias
```

Il n’y a pas de cycle de dépendances. En revanche, `blocs.typ` importe tout avec
`*`, ce qui expose aussi les couleurs et les helpers internes aux chapitres.

## 2. Organisation cible proposée

L’arborescence demandée est pertinente, mais une migration brutale casserait
les imports `#import "/lib/blocs.typ": *` et les dépendances du `Makefile`. La
cible recommandée conserve donc `lib/blocs.typ` comme **façade unique** et
regroupe progressivement les fichiers par responsabilité.

```text
lib/
├── blocs.typ                    façade publique, réexporte tout
├── noyau/
│   ├── configurations.typ       variantes, libellés, alias support
│   ├── visibilite.typ           registre central des politiques de support
│   ├── fonctions-communes.typ   seulement, boite, rubrique, bloc-correction
│   └── styles.typ               polices, couleurs, tokens
├── structure/
│   ├── gabarit.typ              manuel() et mise en page globale
│   ├── module.typ               module, module-bilan
│   └── chapitre.typ             section, fin-de-chapitre (optionnels)
├── pedagogie/
│   ├── cours.typ                ouverture, cours, je-retiens, je-revois…
│   ├── activites.typ            activite, manipulation, defi, projet
│   ├── experiences.typ          experience, protocole, materiel, etape…
│   ├── ateliers.typ             atelier-sciences
│   ├── methodes.typ             astuce, attention, methode
│   ├── syntheses.typ            schema-bilan, definition, notion
│   └── medias.typ               ressource-numerique, espace-sciences
├── evaluation/
│   ├── exercices.typ            exercice, solution, lignes, cadre
│   ├── qcm.typ                  choix-multiple, alias qcm
│   ├── bilans.typ               je-me-teste, je-reussis, je-mentraine
│   ├── outils.typ               association, complete, tableau, glossaire, case
│   └── corrections.typ          corrige, remediation, bloc-correction
├── enseignant/
│   ├── fiches.typ               fiche-enseignant
│   ├── deroulement.typ          deroulement, etape
│   ├── differenciation.typ      differenciation, prolongement
│   └── remediation.typ          remediation, evaluation
├── elements/
│   ├── questions.typ            question, consigne
│   ├── tableaux.typ              tableau
│   ├── cadres.typ               cadre, schema-a-completer
│   └── lignes.typ               lignes
└── styles/
    ├── commun.typ                tokens communs
    ├── cours.typ                 surcharges du cours si nécessaire
    ├── cahier.typ                surcharges du cahier si nécessaire
    └── guide.typ                 surcharges du guide si nécessaire
```

### 2.1. Arbitrage sur `styles/`

Aujourd’hui, un seul `lib/styles.typ` suffit. Créer `styles/cours.typ`,
`styles/cahier.typ` et `styles/guide.typ` n’a de sens que lorsqu’il existe de
véritables surcharges de présentation par support. Recommandation :

- phase 1 : conserver `lib/styles.typ` ou le déplacer en `lib/styles/commun.typ`
  avec un fichier `lib/styles.typ` de façade ;
- phase 2 : ajouter les surcharges par support uniquement si des règles
  différentes sont réellement nécessaires.

Éviter la sur-ingénierie : le gabarit actuel gère déjà l’essentiel des
différences par support.

## 3. Rôle des fichiers cibles

| Fichier | Responsabilité |
|---|---|
| `lib/blocs.typ` | Seul point d’import pour les auteurs ; réexporte les blocs publics |
| `lib/noyau/configurations.typ` | `variante-state`, `variantes`, `libelles`, alias `support` |
| `lib/noyau/visibilite.typ` | Registre central `politiques-support`, helper `selon-support` |
| `lib/noyau/fonctions-communes.typ` | `seulement`, `boite`, `rubrique`, `bloc-correction` |
| `lib/noyau/styles.typ` | Polices, neutres, couleurs sémantiques |
| `lib/structure/gabarit.typ` | `manuel()`, couverture, sommaire, titres, figures, annexes |
| `lib/structure/module.typ` | `module`, `module-bilan` |
| `lib/structure/chapitre.typ` | `section`, `fin-de-chapitre` |
| `lib/pedagogie/cours.typ` | `ouverture`, `je-m-interroge`, `cours`, `je-retiens`, `je-revois`, `schema-bilan`, `mots-clefs` |
| `lib/pedagogie/activites.typ` | `activite`, `manipulation`, `defi-scientifique`, `projet` |
| `lib/pedagogie/experiences.typ` | `experience`, `protocole`, `materiel`, `etape`, `observation`, `resultat`, `conclusion` |
| `lib/pedagogie/ateliers.typ` | `atelier-sciences` |
| `lib/pedagogie/methodes.typ` | `astuce`, `attention`, `methode` |
| `lib/pedagogie/syntheses.typ` | `definition`, `notion`, `schema-bilan` |
| `lib/pedagogie/medias.typ` | `ressource-numerique`, `espace-sciences` |
| `lib/evaluation/exercices.typ` | `exercice`, `solution` |
| `lib/evaluation/qcm.typ` | `choix-multiple`, alias `qcm` |
| `lib/evaluation/bilans.typ` | `je-me-teste`, `je-reussis`, `je-mentraine` |
| `lib/evaluation/outils.typ` | `association`, `complete`, `tableau`, `glossaire`, `case` |
| `lib/evaluation/corrections.typ` | `corrige`, `remediation`, `bloc-correction` |
| `lib/enseignant/fiches.typ` | `fiche-enseignant` |
| `lib/enseignant/deroulement.typ` | `deroulement`, `etape` |
| `lib/enseignant/differenciation.typ` | `differenciation`, `prolongement` |
| `lib/enseignant/remediation.typ` | `remediation`, `evaluation`, `prerequis`, `competences` |
| `lib/elements/questions.typ` | `question`, `consigne` |
| `lib/elements/tableaux.typ` | `tableau` |
| `lib/elements/cadres.typ` | `cadre`, `schema-a-completer` |
| `lib/elements/lignes.typ` | `lignes` |

## 4. Règles d’importation et de dépendances

### 4.1. Règle d’or

- Les fichiers de `tome-0X/` importent uniquement `/lib/blocs.typ` et leur
  `meta.typ` local.
- Les fichiers internes de `lib/` importent explicitement ce dont ils ont
  besoin ; `import ...: *` est réservé à la façade `blocs.typ` et aux styles.
- Aucun fichier de `lib/` n’importe un contenu de `tome-0X/`.
- Aucun chapitre n’importe directement un fichier interne de `lib/`.

### 4.2. Imports recommandés

Dans un chapitre :

```typst
#import "/lib/blocs.typ": *
```

Dans un fichier interne :

```typst
#import "../noyau/styles.typ": *
#import "../noyau/fonctions-communes.typ": boite, rubrique, seulement
```

Dans la façade :

```typst
#import "noyau/styles.typ": *
#import "noyau/configurations.typ": *
#import "noyau/fonctions-communes.typ": *
#import "structure/module.typ": *
#import "pedagogie/cours.typ": *
#import "pedagogie/activites.typ": *
#import "pedagogie/experiences.typ": *
#import "pedagogie/ateliers.typ": *
#import "pedagogie/methodes.typ": *
#import "pedagogie/syntheses.typ": *
#import "pedagogie/medias.typ": *
#import "evaluation/exercices.typ": *
#import "evaluation/qcm.typ": *
#import "evaluation/bilans.typ": *
#import "evaluation/outils.typ": *
#import "evaluation/corrections.typ": *
#import "enseignant/fiches.typ": *
#import "enseignant/deroulement.typ": *
#import "enseignant/differenciation.typ": *
#import "enseignant/remediation.typ": *
#import "elements/questions.typ": *
#import "elements/tableaux.typ": *
#import "elements/cadres.typ": *
#import "elements/lignes.typ": *
```

### 4.3. Sens des dépendances

```text
éléments (feuilles)
    ↑
noyau / styles <── pédagogie <── composites pédagogiques
    ↑                  ↑
structure          évaluation <── enseignant
    ↑                  ↑
    └──── blocs.typ (façade) ──── chapitres et modules
```

Règles :

- `elements/` ne dépend que de `noyau/` ;
- `pedagogie/` dépend de `noyau/` et éventuellement de `elements/` ;
- `evaluation/` dépend de `noyau/`, de `elements/` et des corrections ;
- `enseignant/` dépend de `noyau/`, de `elements/`, de `evaluation/` et de
  `pedagogie/` si une fiche réutilise une activité ;
- `structure/` dépend de `noyau/` et de `styles/` ; il ne doit pas dépendre des
  blocs pédagogiques ;
- `blocs.typ` agrège le tout, sans être importé par les fichiers internes.

## 5. Gestion centralisée des supports

### 5.1. Conserver l’API actuelle

`lib/configurations.typ` garde :

```typst
#let variante-state = state("variante", "cours")
#let variantes = ("cours", "cahier", "guide")
```

Ajout compatible possible :

```typst
#let support-state = variante-state
#let support-actuel() = context variante-state.get()
```

Ne pas renommer `variante` dans `manuel()` : les 9 points d’entrée existants
utilisent déjà `variante:`.

### 5.2. Registre central

Créer `lib/noyau/visibilite.typ` avec une table unique :

```typst
#let politiques-support = (
  cours: (true, false, false),
  cahier: (false, true, true),
  guide: (false, true, true),
)

#let variantes = ("cours", "cahier", "guide")

#let visible-dans(nom, politique) = context {
  let courant = variante-state.get()
  let index = variantes.position(courant)
  if index == none { return true }
  politique.at(index, default: true)
}

#let selon-support(nom, politique, corps) = context {
  if visible-dans(nom, politique) { corps }
}

#let seulement(variantes, corps) = context {
  if variante-state.get() in variantes { corps }
}
```

Exemple d’utilisation :

```typst
#let bloc-visible = (
  cours: (true, false, false),
  cahier: (false, true, true),
  guide: (false, true, true),
)

#let exercice(titre: none, solution: none, corps) = {
  selon-support("exercice", bloc-visible.cahier, {
    ...
  })
}
```

### 5.3. Limite de conception

Typst n’a pas de système de types permettant d’interdire statiquement
`#exercice[...]` dans un contexte donné. La centralisation porte donc sur :

- la politique de visibilité ;
- la documentation ;
- les tests de compilation et d’extraction de texte ;
- une éventuelle fonction de contrôle `verifier-support()`.

Il ne faut pas multiplier les `if variante == ...` dans les chapitres. Les
chapitres doivent rester déclaratifs.

## 6. Conventions de nommage

### 6.1. Fichiers et fonctions

- Fonctions de bloc : **kebab-case** en français, sans accent :
  `je-m-interroge`, `mots-clefs`, `defi-scientifique`, `note-enseignant`.
- Paramètres : **kebab-case** ou noms simples : `titre`, `solution`,
  `breakable`, `captions`, `colonnes`.
- Helpers internes : préfixe ou nom explicite (`bloc-correction`,
  `visible-dans`) ; ne pas exposer de helper non documenté dans les chapitres.
- Fichiers : noms au singulier ou pluriel stable selon le contenu ;
  `exercices.typ`, `experiences.typ`, `fiches.typ`.
- Ne pas utiliser d’espaces, d’apostrophes ou d’accents dans les noms de
  fichiers.

### 6.2. Conflits de noms

À éviter absolument :

| Nom | Raison |
|---|---|
| `image` | Masque `image()` de Typst |
| `table` | Masque `table()` de Typst |
| `figure` | Masque `figure()` de Typst |
| `text`, `block`, `grid`, `align`, `page` | Masquent des fonctions natives |
| `tome`, `collection` comme fonctions de contenu | Doublonnent `meta` et `manuel` |

Si un alias est nécessaire, utiliser un nom distinct : `illustration`,
`tableau`, `schema`.

### 6.3. Conventions de paramètres

```typst
#let bloc(
  titre: none,          // titre optionnel
  variantes: none,      // surcharge de visibilité si nécessaire
  breakable: false,     // comportement de pagination
  corps,                // contenu principal en dernier
) = { ... }
```

Règles :

1. Toujours donner une valeur par défaut aux paramètres facultatifs.
2. Garder le contenu principal en dernier argument.
3. Ne pas mélanger paramètres positionnels et nommés sans nécessité.
4. Documenter les paramètres qui pilotent la visibilité.

## 7. Séparation contenu / logique / présentation

| Couche | Emplacement | Contenu autorisé | Contenu interdit |
|---|---|---|---|
| Contenu | `tome-0X/chapitres/`, `tome-0X/modules/` | Titres, appels de blocs, texte pédagogique, `figure(image(...))` | `#block`, `#grid`, couleurs en dur, `seulement` |
| Assemblage | `tome-0X/contenu.typ`, `modules/*.typ` | `#include`, ordre des modules et chapitres | Styles, logique de visibilité |
| Configuration | `tome-0X/meta.typ` | Titre, couleur, niveau, version, annexes | Contenu pédagogique |
| Logique | `lib/` | Politiques de support, composition, compteurs | Textes spécifiques à un chapitre |
| Présentation | `lib/noyau/styles.typ`, `lib/structure/gabarit.typ` | Polices, couleurs, marges, en-têtes | Contenu pédagogique |
| Documentation | `documentation/` | Référentiels, catalogues, procédures | Code exécuté |

### 7.1. Dette technique à traiter

- `tome-03/contenu.typ` : `#block`, `#text`, `#page(columns: 1)` en dur.
- `tome-03/annexes.typ` : `#heading`, `#enum`, `#text` en dur.
- `tome-03/chapitres/01-ordinateur.typ:119` : schéma en `#grid`/`#box` en dur.
- Corriger ces cas après validation, en créant les blocs génériques
  correspondants (`bloc-intro`, `schema`, etc.) plutôt qu’en déplaçant le style
  dans les chapitres.

## 8. Makefile et outillage

### 8.1. Dépendances récursives

Actuel :

```make
LIBS := $(wildcard lib/*.typ)
```

À prévoir dès que `lib/` contient des sous-dossiers :

```make
LIBS := $(shell find lib -name '*.typ')
```

Sinon, modifier un fichier dans `lib/pedagogie/` ne déclencherait pas la
recompilation.

### 8.2. Vérifications automatiques proposées

Ajouter plus tard une cible `make check` qui :

1. compile les 9 PDF ;
2. extrait le texte avec `pdftotext` pour détecter les fuites de code Typst ;
3. vérifie l’absence de mots vides ou de pages accidentellement vides ;
4. vérifie la présence des solutions uniquement dans les guides ;
5. vérifie la présence de `module-bilan` uniquement en cahier/guide.

Ces contrôles ne remplacent pas une relecture humaine, mais évitent les
régressions de visibilité.

## 9. Migration recommandée

### Phase 0 — Validation

Valider la nomenclature, la matrice des supports et les arbitrages listés dans
`ARCHITECTURE_EDITORIALE.md`.

### Phase 1 — Socle sans rupture

1. Créer `lib/noyau/visibilite.typ`.
2. Ajouter les alias `qcm`, `texte-a-completer`, `support-state`.
3. Ajouter les blocs élémentaires sans déplacer les fichiers existants.
4. Mettre à jour `documentation/` et les tests manuels.

### Phase 2 — Blocs composites

1. `experience` + sous-blocs expérimentaux.
2. `fiche-enseignant` + `deroulement`, `differenciation`, `prolongement`.
3. `schema`, `consigne`, `question`, `reference`, `ressource`.

### Phase 3 — Réorganisation des dossiers

1. Déplacer les fichiers dans `lib/noyau/`, `lib/structure/`, etc.
2. Conserver `lib/blocs.typ` comme façade.
3. Mettre à jour `Makefile`, `scripts/nouveau-chapitre.sh` et la documentation.
4. Recompiler les 9 PDF et comparer les sorties.

### Phase 4 — Contrôles et industrialisation

1. Ajouter `make check`.
2. Ajouter des tests de visibilité par extraction de texte.
3. Documenter chaque bloc dans le catalogue et le guide d’utilisation.

## 10. Règle de compatibilité

Toute évolution doit préserver :

- `#import "/lib/blocs.typ": *` dans les chapitres ;
- `#show: manuel.with(meta: meta, variante: "...")` dans les points d’entrée ;
- les signatures existantes de `module`, `module-bilan`, `ouverture`,
  `exercice`, `choix-multiple`, `activite`, `atelier-sciences`, `complete`,
  `association` ;
- le schéma `#module(...)` suivi des `#include` de chapitres ;
- les noms de fichiers et les chemins d’images des chapitres existants.
