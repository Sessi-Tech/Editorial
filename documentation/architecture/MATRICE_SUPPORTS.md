# Matrice de répartition des blocs par support

## 1. Légende

| Symbole | Signification |
|---|---|
| **P** | Présence principale : le bloc est conçu pour ce support |
| **I** | Présence intégrée : le bloc apparaît à l’intérieur d’un bloc parent |
| **C** | Présence conditionnelle : selon le paramètre, le chapitre ou la variante |
| **—** | Absence du bloc dans ce support |

Les colonnes reprennent les trois supports demandés :

| Bloc | Livre de cours | Cahier d’activités | Guide enseignant |
|---|---|---|---|

La mention **Proposé** signale un bloc non encore implémenté. Les blocs
existants ont été vérifiés dans le code actuel.

## 2. Matrice cible des blocs

### 2.1. Structure et ouverture

| Bloc | Livre de cours | Cahier d’activités | Guide enseignant | Statut / traitement |
|---|:---:|:---:|:---:|---|
| `module` | P | P | P | Existant ; même page d’ouverture dans les trois supports |
| `module-bilan` | — | P | P | Existant ; masqué dans le cours |
| `chapitre` | P | P | P | Existant via `= Titre <id>` |
| `section` | P | P | P | Proposé, optionnel ; wrapper de titre niveau 2 |
| `fin-de-chapitre` | C | C | C | Proposé, optionnel ; selon la structure du chapitre |
| `ouverture` | P | P | P | Existant ; accroche et question communes |
| `situation` | P | P | P | Existant ; surtout dans la page de module |
| `objectifs` | P | P | P | Existant ; à réutiliser dans les fiches |
| `objectif-pedagogique` | — | — | P | Proposé ; formulation enseignant |

### 2.2. Questionnement, cours et documents

| Bloc | Livre de cours | Cahier d’activités | Guide enseignant | Statut / traitement |
|---|:---:|:---:|:---:|---|
| `je-m-interroge` | P | P | P | Existant ; mêmes questions, mise en forme adaptée |
| `je-revois` | P | — | P | Existant ; absent du cahier aujourd’hui |
| `mots-clefs` | P | P | P | Existant ; visible partout |
| `je-cherche` | P | P | P | Existant ; peut contenir document, activité, questions |
| `cours` | P | — | P | Existant ; développement complet dans le cours et le guide |
| `je-me-documente` | P | P | P | Existant ; apport documentaire |
| `culture-sciences` | P | P | P | Existant ; culture commune |
| `le-sais-tu` | P | P | P | Existant ; encadré court |
| `document` | P | P | P | Existant ; souvent I dans `je-cherche` ou `je-me-documente` |
| `definition` | P | P | P | Existant ; I possible dans `cours` |
| `notion` | P | P | P | Existant ; encadré de notion clé |
| `methode` | P | I | I | Proposé ; méthode ou démarche |
| `schema-bilan` | P | — | P | Existant ; synthèse visuelle |
| `je-retiens` | P | — | P | Existant ; absent du cahier aujourd’hui |
| `astuce` | P | P | P | Existant ; aide ponctuelle |
| `attention` | P | P | P | Existant ; point de vigilance |
| `ressource-numerique` | P | P | P | Existant ; lien ou ressource |
| `espace-sciences` | P | P | P | Existant ; prolongement documentaire |
| `ressource` | P | I | I | Proposé ; fiche ou document complémentaire |
| `reference` | I | I | I | Proposé ; source dans un document |

### 2.3. Activités, expériences et défis

| Bloc | Livre de cours | Cahier d’activités | Guide enseignant | Statut / traitement |
|---|:---:|:---:|:---:|---|
| `activite` | P | P | P | Existant ; `solution:` visible dans le guide seulement |
| `atelier-sciences` | P | P | P | Existant ; `solution:` visible dans le guide seulement |
| `manipulation` | P | P | P | Existant ; consigne de manipulation |
| `defi-scientifique` | P | P | P | Existant ; réinvestissement |
| `projet` | P | P | P | Existant ; production longue |
| `experience` | C | P | P | Proposé ; démonstration dans le cours, pratique dans le cahier, protocole dans le guide |
| `protocole` | — | I | P | Proposé ; dans `experience` côté cahier, développé côté guide |
| `materiel` | — | I | I | Proposé ; liste dans activité ou expérience |
| `etape` | — | I | I | Proposé ; étape de protocole ou de déroulement |
| `observation` | — | I | I | Proposé ; recueil d’observations |
| `resultat` | — | I | I | Proposé ; résultat d’expérience |
| `conclusion` | — | I | I | Proposé ; conclusion locale |
| `consigne` | I | P | I | Proposé ; consigne courte |
| `question` | I | P | I | Proposé ; question numérotée ou non |
| `schema` | P | P | P | Proposé ; schéma légendé |
| `schema-a-completer` | — | P | — | Proposé ; schéma à compléter |
| `illustration` | P | P | P | Proposé comme alias de `figure(image(...))` ; ne pas nommer `image` |

### 2.4. Évaluation, entraînement et corrigés

| Bloc | Livre de cours | Cahier d’activités | Guide enseignant | Statut / traitement |
|---|:---:|:---:|:---:|---|
| `exercice` | — | P | P | Existant ; correction intégrée au guide via `solution:` |
| `solution` | — | — | P | Existant ; guide uniquement |
| `choix-multiple` | — | P | P | Existant ; correction guide uniquement |
| `qcm` | — | P | P | Proposé ; alias de `choix-multiple` |
| `je-me-teste` | P | P | P | Existant ; auto-évaluation dans tous les supports |
| `je-reussis` | P | P | P | Existant ; peut contenir `coup-de-pouce` et `lignes` |
| `je-mentraine` | P | P | P | Existant |
| `coup-de-pouce` | — | P | P | Existant ; aide dans le cahier et le guide |
| `corrige` | — | — | P | Existant |
| `remediation` | — | — | P | Existant |
| `differenciation` | — | — | P | Proposé |
| `prolongement` | — | — | P | Proposé |
| `evaluation` | — | — | P | Proposé ; grille/critères enseignant |
| `association` | P | P | P | Existant ; visible partout actuellement |
| `complete` | P | P | P | Existant ; visible partout actuellement |
| `texte-a-completer` | P | P | P | Proposé ; alias de `complete` |
| `tableau` | P | P | P | Existant ; visible partout, souvent I dans exercice |
| `glossaire` | P | P | P | Existant ; annexes dans tous les supports |

### 2.5. Aides de réponse et éléments de cahier

| Bloc | Livre de cours | Cahier d’activités | Guide enseignant | Statut / traitement |
|---|:---:|:---:|:---:|---|
| `lignes` | — | P | — | Existant ; uniquement cahier |
| `cadre` | — | P | — | Existant ; uniquement cahier |
| `case` | — | I | I | Existant ; case à cocher dans tableaux/QCM |
| `materiel` | — | I | I | Proposé ; voir activités |
| `etape` | — | I | I | Proposé ; voir protocoles |
| `observation` | — | I | I | Proposé ; voir expériences |
| `resultat` | — | I | I | Proposé ; voir expériences |
| `conclusion` | — | I | I | Proposé ; voir expériences |
| `schema-a-completer` | — | P | — | Proposé |

### 2.6. Guide enseignant

| Bloc | Livre de cours | Cahier d’activités | Guide enseignant | Statut / traitement |
|---|:---:|:---:|:---:|---|
| `fiche-enseignant` | — | — | P | Proposé ; composite de préparation de séance |
| `objectif-pedagogique` | — | — | P | Proposé |
| `prerequis` | — | — | P | Proposé |
| `competences` | — | — | P | Proposé |
| `deroulement` | — | — | P | Proposé |
| `note-enseignant` | — | — | P | Existant |
| `corrige` | — | — | P | Existant |
| `solution` | — | — | P | Existant |
| `remediation` | — | — | P | Existant |
| `differenciation` | — | — | P | Proposé |
| `prolongement` | — | — | P | Proposé |
| `evaluation` | — | — | P | Proposé |
| `module-bilan` | — | P | P | Existant ; présent dans les deux supports |

## 3. Différences de traitement d’un même bloc

| Bloc | Livre de cours | Cahier d’activités | Guide enseignant |
|---|---|---|---|
| `ouverture` | Accroche et question, sans lignes | Accroche, question et espace éventuel | Même ouverture + intention pédagogique dans la fiche |
| `cours` | Texte complet, structuré, avec définitions et schémas | Absent ; peut être résumé par un `je-retiens` si décision éditoriale | Texte complet, accompagné de notes et de remédiations |
| `exercice` | Absent | Énoncé, tableau, `lignes`, `cadre`, `coup-de-pouce` | Énoncé + correction intégrée via `solution:` |
| `choix-multiple` / `qcm` | Absent | Propositions avec cases à cocher | Propositions + correction et explicitation |
| `activite` | Situation et consigne | Situation, consigne, matériel, questions, espaces de réponse | Consigne + piste de correction si fournie |
| `atelier-sciences` | Présentation de l’atelier | Protocole et espace de manipulation | Protocole, sécurité, correction et différenciation |
| `experience` (proposé) | C : démonstration ou exemple commenté | P : matériel, protocole, observations, résultat, conclusion | P : protocole complet, sécurité, erreurs fréquentes, correction |
| `module-bilan` | Absent | Exercices, QCM, synthèse | Exercices, QCM, corrigés, remédiation |
| `note-enseignant` | Absent | Absent | Notes de mise en œuvre |
| `lignes` / `cadre` | Absents | Présents | Absents : le guide ne propose pas d’espace de réponse vide |
| `fiche-enseignant` (proposé) | Absente | Absente | Préparation complète de séance |
| `ressource-numerique` | Lien et description | Lien et description | Lien, description et conseils d’usage |

## 4. Règles de visibilité à centraliser

### 4.1. État actuel

La visibilité est codée par des appels dispersés :

```typst
#let cours(corps) = seulement(("cours", "guide"), corps)
#let exercice(titre: none, solution: none, corps) = {
  seulement(("cahier", "guide"), { ... })
}
```

### 4.2. Cible recommandée

Un registre central dans `lib/` doit être la référence unique :

```typst
#let politiques-support = (
  cours: (true, false, false),   // cours, cahier, guide
  cahier: (false, true, true),
  guide: (false, true, true),
  // ...
)
```

Les blocs continuent d’appeler un helper lisible, par exemple
`#selon-support("exercice", ...)`, tandis que `seulement(...)` reste disponible
pour les cas particuliers et pour la compatibilité.

### 4.3. Règles de contrôle

1. Un bloc déclaré `guide` ne doit jamais dépendre d’un contenu `cahier` pour
   exister.
2. `lignes` et `cadre` ne doivent pas apparaître dans le guide.
3. `solution`, `corrige`, `remediation`, `note-enseignant` et
   `fiche-enseignant` ne doivent jamais apparaître dans le cours ou le cahier.
4. `module-bilan` doit rester absent du cours.
5. Les blocs communs (`association`, `complete`, `tableau`, `glossaire`,
   `ressource-numerique`) restent visibles partout tant qu’une décision
   éditoriale contraire n’est pas validée.

## 5. Points à arbitrer

- Faut-il autoriser `je-retiens` et `je-revois` dans le cahier ? Aujourd’hui,
  ils sont masqués dans ce support. La liste de blocs du cahier fournie dans la
  demande les mentionne, ce qui constitue un écart à trancher.
- Faut-il rendre `experience` visible dans le cours en mode démonstration
  (`C`) ou l’y masquer complètement ?
- Faut-il conserver `association` et `complete` dans le cours ? Ils y sont
  actuellement visibles, alors qu’ils sont surtout des outils de cahier.
- Faut-il créer `objectif-pedagogique` comme alias de `objectifs` côté guide,
  ou conserver seulement `objectifs` ?
