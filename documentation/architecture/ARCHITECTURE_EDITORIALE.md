# Architecture éditoriale de la collection

## 1. Principes directeurs

Cette architecture est la référence pédagogique et éditoriale du dépôt. Elle
s’appuie sur la ligne éditoriale et distingue les règles communes de collection,
les choix propres au tome et l’état réel de leur implémentation.

### 1.1. Trois principes non négociables

1. **Source unique** : un module, un chapitre et une activité sont écrits une
   seule fois dans `tome-0X/`. Les blocs décident de ce qui apparaît dans le
   cours, le cahier ou le guide.
2. **Architecture stable, contenus souples** : les rubriques sont normalisées,
   mais toutes ne sont pas obligatoires dans chaque chapitre. Une rubrique
   facultative doit apporter une valeur pédagogique identifiable.
3. **Séparation des responsabilités** :
   - `meta.typ` = identité du tome ;
   - `contenu.typ` = ordre des modules ;
   - `modules/` et `chapitres/` = contenu pédagogique ;
   - `lib/` = logique et présentation des blocs ;
   - `styles.typ` = identité visuelle ;
   - `gabarit.typ` = mise en page du document.

## 2. Hiérarchie éditoriale de référence

```text
Collection « Initiation à l’informatique au primaire »
└── Tome (niveau scolaire, couleur, titre, version)
    └── Module
        ├── Ouverture du module
        │   ├── Chapitres annoncés
        │   ├── Objectifs d’apprentissage
        │   ├── Compétences
        │   ├── Situation de départ
        │   └── Question directrice
        ├── Chapitres
        │   ├── Ouverture du chapitre
        │   ├── Je m’interroge
        │   ├── Je revois
        │   ├── Mots-clés
        │   ├── Je cherche
        │   ├── Cours
        │   ├── Je me documente
        │   ├── Culture Sciences
        │   ├── Atelier des sciences
        │   ├── Activités et expériences
        │   ├── Méthodes et astuces
        │   ├── Je retiens
        │   ├── Je me teste
        │   ├── Je réussis
        │   ├── Je m’entraîne
        │   ├── Défi scientifique ou numérique
        │   └── Note enseignant
        └── Bilan du module
            ├── Exercices
            ├── QCM
            ├── Synthèse
            └── Corrigés et remédiation
```

### 2.1. Justification des choix et état d’application

- **Tome = configuration + contenu** : un tome n’a pas de bloc de contenu
  propre. Il est porté par `meta.typ` (identité) et `manuel()` (gabarit). Un
  bloc `tome` de contenu ferait doublon avec `manuel()` et casserait les points
  d’entrée existants.
- **Module = ouverture + chapitres + bilan** : le fichier de module appelle
  `#module(...)`, inclut les chapitres avec `#include`, puis appelle
  `#module-bilan(...)`. Cette séparation est conservée car elle permet de
  garder les chapitres comme unités de fichier autonomes.
- **Chapitre = titre niveau 1** : il reste écrit avec `= Titre <ch-id>`. Une
  fonction `chapitre(...)` n’est pas imposée pour ne pas casser les chapitres
  existants, les étiquettes et les `show heading`.
- **Section = titre niveau 2** : `== Titre` suffit pour le moment. Un wrapper
  `section(...)` pourra être ajouté plus tard, sans obligation de migration.
- **Bilan de module** : il reste absent du livre de cours, conformément à la
  règle éditoriale existante et à la matrice des supports.
- **Blocs expérimentaux et enseignant** : l’architecture pédagogique les
  recommande, mais ils ne sont pas tous implémentés. Ne pas les utiliser dans
  les sources avant leur ajout et leur documentation.

## 3. Rôle des trois supports

| Support                | Mission                                                                | Contenus privilégiés                                                                                       | Interdits ou à éviter                                        |
| ---------------------- | ---------------------------------------------------------------------- | ---------------------------------------------------------------------------------------------------------- | ------------------------------------------------------------ |
| **Livre de cours**     | Transmettre, expliquer, donner de la culture scientifique              | Ouverture, situation, documents, cours, synthèses, schémas, culture, ressources                            | Corrigés, notes enseignant, lignes de réponse, remédiation   |
| **Cahier d’activités** | Faire observer, manipuler, expérimenter, s’entraîner et s’auto-évaluer | Ouverture, questionnement, activités, expériences, exercices, QCM, lignes, cadres, défis, bilan            | Corrigés détaillés, notes enseignant, remédiation            |
| **Guide enseignant**   | Préparer, conduire, différencier, évaluer et remédier                  | Fiche enseignant, objectifs, prérequis, déroulement, corrigés, remédiation, différenciation, prolongements | Lignes de réponse vides, consignes sans finalité pédagogique |

### 3.1. Règle de non-duplication

Un même bloc peut apparaître dans plusieurs supports, mais son rendu doit rester
adapté :

- le cours développe la connaissance ;
- le cahier propose une tâche ou un espace de réponse ;
- le guide donne l’intention pédagogique, le corrigé ou la remédiation.

Quand un contenu est strictement identique et long, préférer un renvoi ou un
résumé plutôt qu’une duplication intégrale. Le mécanisme Typst actuel permet
déjà de partager le même appel de bloc ; il faut simplement éviter que le guide
ne devienne une copie intégrale du cours sans valeur ajoutée.

## 4. Nomenclature : conserver l’existant et préparer l’avenir

### 4.1. Règle de compatibilité

Les noms existants sont conservés :

| Existant                        | Nom cible demandé     | Décision                                                                                                |
| ------------------------------- | --------------------- | ------------------------------------------------------------------------------------------------------- |
| `variante: "cours"`             | `support`             | Conserver `variante` dans `manuel()` ; ajouter éventuellement un alias `support` sans casser l’existant |
| `choix-multiple`                | `qcm`                 | Conserver `choix-multiple` comme implémentation ; ajouter `qcm` comme alias                             |
| `complete`                      | `texte-a-completer`   | Conserver `complete` ; ajouter `texte-a-completer` comme alias ou wrapper                               |
| `astuce`                        | `methode`             | Conserver `astuce` ; créer `methode` pour les démarches, avec une présentation distincte                |
| `activite` / `atelier-sciences` | `experience`          | Conserver les deux ; créer `experience` pour les protocoles expérimentaux structurés                    |
| titre `= ...`                   | `chapitre`, `section` | Conserver les titres natifs ; ne pas imposer de wrapper                                                 |
| `module`                        | `module`              | Conserver la signature actuelle et le schéma `#module` + `#include`                                     |
| `module-bilan`                  | `module-bilan`        | Conserver ; enrichir éventuellement par des sous-blocs                                                  |
| `note-enseignant`               | `note-enseignant`     | Conserver ; il devient un enfant possible de `fiche-enseignant`                                         |

### 4.2. Noms à ne pas introduire tels quels

- **`image`** : ne pas créer de fonction Typst nommée `image`, car elle
  masquerait la fonction native `image()` de Typst. Utiliser `illustration` ou
  continuer avec `figure(image(...), caption: ...)`.
- **`table`** : ne pas créer de fonction `table` ; le bloc existant `tableau`
  évite déjà ce conflit.
- **`cours`** : le nom est déjà utilisé à la fois pour la variante et pour le
  bloc. Conserver les deux usages, mais documenter clairement la différence.

### 4.3. Familles éditoriales

| Famille                     | Blocs existants                                                                                                                  | Blocs nouveaux proposés                                                                                                  |
| --------------------------- | -------------------------------------------------------------------------------------------------------------------------------- | ------------------------------------------------------------------------------------------------------------------------ |
| Structure                   | `module`, `module-bilan`, titre de chapitre                                                                                      | `section`, `fin-de-chapitre` (optionnels)                                                                                |
| Ouverture et questionnement | `ouverture`, `situation`, `je-m-interroge`, `je-cherche`                                                                         | `question`, `consigne`                                                                                                   |
| Documentation et culture    | `document`, `je-me-documente`, `culture-sciences`, `le-sais-tu`                                                                  | `reference`, `ressource`, `lien-numerique`                                                                               |
| Construction du savoir      | `cours`, `definition`, `notion`, `je-retiens`, `je-revois`, `schema-bilan`                                                       | `methode`                                                                                                                |
| Activités et expériences    | `activite`, `atelier-sciences`, `manipulation`, `defi-scientifique`, `projet`                                                    | `experience`, `materiel`, `etape`, `observation`, `resultat`, `conclusion`, `protocole`                                  |
| Évaluation                  | `exercice`, `choix-multiple`, `je-me-teste`, `je-reussis`, `je-mentraine`, `coup-de-pouce`, `corrige`, `solution`, `remediation` | `qcm`, `evaluation`                                                                                                      |
| Guide enseignant            | `note-enseignant`, `corrige`, `remediation`                                                                                      | `fiche-enseignant`, `objectif-pedagogique`, `prerequis`, `competences`, `deroulement`, `differenciation`, `prolongement` |
| Outils et médias            | `tableau`, `glossaire`, `lignes`, `cadre`, `case`, `association`, `complete`, `ressource-numerique`, `espace-sciences`           | `texte-a-completer`, `schema-a-completer`                                                                                |

## 5. Parcours pédagogique d’un chapitre

Le parcours est une boucle d’apprentissage, pas une liste de cases à cocher.
Les activités doivent produire des traces observables qui alimentent
l’explication et l’évaluation. L’enseignant peut adapter l’ordre si la tâche
l’exige, mais le chapitre doit toujours relier objectifs, activité, synthèse et
évaluation.

L’ordre ci-dessous est une recommandation éditoriale, pas une contrainte
technique imposée par Typst :

1. **Ouverture** : accroche et question directrice.
2. **Je m’interroge** : représentations initiales et questions d’élève.
3. **Je revois** : prérequis et liens avec les acquis (cours, guide).
4. **Mots-clés** : vocabulaire nécessaire.
5. **Je cherche** : investigation, documents, manipulation.
6. **Cours** : construction explicite des savoirs (cours, guide).
7. **Je me documente** : apport documentaire complémentaire.
8. **Culture Sciences** : mise en perspective.
9. **Atelier / activités / expériences** : démarche active et manipulation.
10. **Méthode / astuce / attention** : aides méthodologiques et points de vigilance.
11. **Je retiens** : synthèse mémorisable (cours, guide).
12. **Je me teste** : auto-évaluation.
13. **Je réussis** : résolution guidée.
14. **Je m’entraîne** : entraînement complémentaire.
15. **Défi scientifique ou numérique** : réinvestissement.
16. **Note enseignant** : conseils de mise en œuvre (guide).

Toutes les rubriques ne sont pas obligatoires. Un chapitre court peut omettre
certaines étapes, à condition de conserver la cohérence de la démarche.

## 6. Déclinaison des activités selon le support

Une même activité écrite avec `#activite(...)` produit :

- **Cours** : la situation et la consigne, sans espace de réponse ;
- **Cahier** : la situation, la consigne et les espaces de réponse (`lignes`,
  `cadre`) ;
- **Guide** : la consigne et la piste de correction si `solution:` est fournie.

Le même principe s’applique à `atelier-sciences`, `je-cherche`, `je-reussis`,
`je-mentraine` et `defi-scientifique`.

## 7. Place du guide enseignant

Le guide ne doit pas être un simple double du cours. Il doit contenir :

- les intentions pédagogiques et les prérequis ;
- le déroulement de séance (durée, étapes, modalités) ;
- les corrigés et critères de réussite ;
- les difficultés attendues et la différenciation ;
- les remédiations et prolongements ;
- les notes de mise en œuvre.

Les blocs `fiche-enseignant`, `deroulement`, `differenciation`, `remediation`
et `prolongement` sont donc prioritaires pour transformer le guide en véritable
outil professionnel.

## 8. Décisions éditoriales retenues

- Les variantes restent `cours`, `cahier` et `guide` ; l’API conserve le
  paramètre `variante`.
- Les titres Typst natifs structurent les chapitres et sections. Pas de wrapper
  `chapitre` requis tant qu’il n’apporte pas de fonction éditoriale distincte.
- `choix-multiple` et `complete` restent les noms de blocs implémentés ; ne pas
  documenter `qcm` ou `texte-a-completer` comme disponibles avant la création
  de leurs alias.
- Les figures restent basées sur `figure(image(...), caption: ...)` ; une
  fonction ne doit jamais masquer le constructeur Typst `image()`.
- `je-retiens` et `je-revois` restent absents du cahier selon la matrice
  actuellement documentée. Toute évolution doit être décidée puis reflétée dans
  le code, les tests et la documentation.

## 9. Contrôle d’alignement pédagogique

Pour chaque chapitre, l’équipe éditoriale vérifie la chaîne suivante :

1. un objectif formulé par une action observable de l’élève ;
2. une situation et une activité qui permettent d’exercer cette action ;
3. une explication ou une synthèse qui nomme le savoir construit ;
4. une tâche d’évaluation alignée sur le même objectif ;
5. une correction exploitable et, dans le guide, une remédiation ciblée.

Pour chaque module, vérifier que ses objectifs sont couverts par ses chapitres,
que le bilan mesure ces objectifs et que la situation d’ouverture trouve un
réinvestissement dans le bilan.
