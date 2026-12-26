# Catalogue normalisé des blocs

## 1. Conventions de lecture

### 1.1. Statut

- **Existant vérifié** : fonction présente dans `lib/` et compilée.
- **Existant à améliorer** : fonction présente, mais signature ou comportement à clarifier.
- **Proposé** : fonction absente du code actuel ; à développer après validation.

### 1.2. Types

- **Structurel** : organise le document ou un ensemble de contenus.
- **Pédagogique** : porte une intention d’apprentissage.
- **Documentaire** : apporte une information, un document ou une ressource.
- **Expérimental** : organise une manipulation, une expérience ou un protocole.
- **Évaluatif** : sert à entraîner, évaluer ou corriger.
- **Élémentaire** : brique de contenu simple, souvent utilisée dans un bloc composite.

### 1.3. Supports

- `C` : livre de cours ;
- `K` : cahier d’activités ;
- `G` : guide enseignant ;
- `tous` : les trois supports.

## 2. Blocs structurels et gabarit

| Nom fonctionnel | Nom technique | Type | Supports | Statut | Parents | Enfants | Paramètres | Exemple |
|---|---|---|---|---|---|---|---|---|
| Gabarit du manuel | `manuel` | Structurel / gabarit | tous | Existant vérifié | aucun (point d’entrée) | tout le document | `meta`, `variante`, `body`, `colonnes` | `#show: manuel.with(meta: meta, variante: "cours")` |
| Module | `module` | Structurel | tous | Existant vérifié | `contenu.typ` | listes de chapitres, objectifs, compétences, situation, question | `n`, `titre`, `chapitres`, `objectifs`, `competences`, `situation`, `visuel`, `question` | `#module(1, "Titre", chapitres: ([Ch. 1],), objectifs: ([...],))` |
| Bilan de module | `module-bilan` | Structurel | K, G | Existant vérifié | fichier de module | exercices, QCM, corrigés, synthèse | `titre`, `corps` | `#module-bilan("Titre")[ #exercice(...)[...] ]` |
| Collection | `collection` | Structurel | tous | **Non retenu comme bloc de contenu** | configuration | — | — | Portée par `meta.collection` et `manuel()` |
| Tome | `tome` | Structurel | tous | **Non retenu comme bloc de contenu** | configuration | — | — | Porté par `meta.typ` et `manuel()` |
| Chapitre | convention `= Titre <id>` | Structurel | tous | Existant vérifié (titre natif) | module | sections et blocs de chapitre | titre, étiquette | `= L’ordinateur <ch-ordinateur>` |
| Section | `section` | Structurel | tous | Proposé, optionnel | chapitre, fiche, activité | tout contenu | `titre`, `id`, `corps` | `#section("Les composants")[...]` |
| Fin de chapitre | `fin-de-chapitre` | Structurel | tous | Proposé, optionnel | chapitre | synthèse, renvois | `corps`, `titre` | `#fin-de-chapitre[...]` |

### 2.1. Comportement de `module`

`module` affiche une page d’ouverture avec :

- un titre de niveau 1 non numéroté ;
- éventuellement un visuel ;
- un encadré à deux sections empilées : chapitres, puis objectifs et
  compétences ;
- éventuellement une situation de départ et une question directrice.

Il ne contient pas les chapitres : les `#include` suivent l’appel à `module`.

### 2.2. Comportement de `module-bilan`

`module-bilan` est enveloppé dans `seulement(("cahier", "guide"), ...)`. Dans le
livre de cours, l’appel ne produit rien, y compris aucun saut de page.

## 3. Blocs de chapitre existants

| Nom fonctionnel | Nom technique | Type | Supports | Statut | Parents | Enfants | Paramètres | Exemple |
|---|---|---|---|---|---|---|---|---|
| Ouverture du chapitre | `ouverture` | Pédagogique | tous | Existant vérifié | chapitre | accroche, question, texte | `accroche`, `question`, `corps` | `#ouverture(accroche: [...], question: [...])[...]` |
| Situation de départ | `situation` | Pédagogique | tous | Existant vérifié | module, chapitre, activité | texte, questions | `titre`, `corps` | `#situation(titre: "Le matériel de la classe")[...]` |
| Objectifs | `objectifs` | Pédagogique | tous | Existant à améliorer (0 usage) | module, fiche | liste ou texte | `corps` | `#objectifs[ - Objectif 1 ]` |
| Je m’interroge | `je-m-interroge` | Pédagogique | tous | Existant vérifié | chapitre | questions, listes | `corps` | `#je-m-interroge[ - Question ? ]` |
| Je cherche | `je-cherche` | Pédagogique | tous | Existant vérifié | chapitre | document, activité, questions | `titre`, `corps` | `#je-cherche(titre: "Reconnaître")[...]` |
| Je me documente | `je-me-documente` | Documentaire | tous | Existant vérifié | chapitre, je-cherche | document, texte, schéma | `titre`, `corps` | `#je-me-documente(titre: "Des cartes perforées")[...]` |
| Culture Sciences | `culture-sciences` | Documentaire | tous | Existant vérifié | chapitre | texte, biographie, image | `titre`, `corps` | `#culture-sciences[ *Ada Lovelace* ... ]` |
| Le sais-tu ? | `le-sais-tu` | Documentaire | tous | Existant vérifié | chapitre, activité | texte court | `corps` | `#le-sais-tu[ ... ]` |
| Document | `document` | Documentaire | tous | Existant vérifié | je-cherche, je-me-documente | texte, tableau, image | `titre`, `corps` | `#document(titre: "Rôle des composants")[...]` |
| Cours | `cours` | Pédagogique | C, G | Existant vérifié | chapitre, section | texte explicatif, définition, notion | `corps` | `#cours[ Le processeur exécute... ]` |
| Définition | `definition` | Pédagogique | tous | Existant vérifié | chapitre, cours | texte court | `terme`, `corps` | `#definition("Mémoire vive")[...]` |
| Notion | `notion` | Pédagogique | tous | Existant vérifié | chapitre, cours | texte court | `terme`, `definition` | `#notion("Bit et octet", [...])` |
| Je retiens | `je-retiens` | Pédagogique | C, G | Existant vérifié | chapitre, section | liste, texte | `corps` | `#je-retiens[ - Le processeur traite. ]` |
| Je revois | `je-revois` | Pédagogique | C, G | Existant vérifié | chapitre, section | texte, liste | `corps` | `#je-revois[ Tu sais déjà... ]` |
| Schéma bilan | `schema-bilan` | Pédagogique | C, G | Existant vérifié | chapitre | liste, schéma | `titre`, `corps` | `#schema-bilan(titre: "Le trajet")[...]` |
| Mots-clés | `mots-clefs` | Documentaire | tous | Existant vérifié | chapitre, section | liste de termes | `corps` | `#mots-clefs[ processeur, mémoire ]` |
| Astuce | `astuce` | Pédagogique | tous | Existant vérifié | chapitre, activité, exercice | texte court | `corps` | `#astuce[ Pense au bureau... ]` |
| Attention | `attention` | Pédagogique | tous | Existant vérifié | chapitre, activité | texte court | `corps` | `#attention[ ... ]` |
| Note enseignant | `note-enseignant` | Pédagogique | G | Existant vérifié | chapitre, fiche | texte | `corps` | `#note-enseignant[ ... ]` |

## 4. Activités, expériences et médias

| Nom fonctionnel | Nom technique | Type | Supports | Statut | Parents | Enfants | Paramètres | Exemple |
|---|---|---|---|---|---|---|---|---|
| Activité | `activite` | Pédagogique | tous (solution G) | Existant vérifié | chapitre, atelier | consigne, matériel, questions, lignes | `titre`, `solution`, `corps` | `#activite(titre: "Comparer", solution: [...])[...]` |
| Atelier des sciences | `atelier-sciences` | Expérimental | tous (solution G) | Existant vérifié | chapitre, module | activité, expérience, protocole | `titre`, `solution`, `corps` | `#atelier-sciences(titre: "Flotte ou coule")[...]` |
| Manipulation | `manipulation` | Expérimental | tous | Existant vérifié | chapitre, atelier | consigne, matériel, étapes | `titre`, `corps` | `#manipulation(titre: "Trier")[...]` |
| Défi scientifique | `defi-scientifique` | Pédagogique | tous | Existant vérifié | chapitre, atelier | consigne, critères, cadre | `titre`, `corps` | `#defi-scientifique(titre: "Fiche d’identité")[...]` |
| Projet | `projet` | Pédagogique | tous | Existant vérifié | chapitre, atelier | consigne, étapes, production | `titre`, `corps` | `#projet(titre: "Journal de classe")[...]` |
| Expérience | `experience` | Expérimental | C (C), K, G | **Proposé** | chapitre, atelier | matériel, sécurité, protocole, étapes, observation, résultat, conclusion | `titre`, `securite`, `solution`, `corps` | `#experience(titre: "Circuit")[...]` |
| Protocole | `protocole` | Expérimental | K, G | **Proposé** | expérience, fiche | étapes, consignes | `corps`, `titre` | `#protocole[ #etape(1)[...] ]` |
| Matériel | `materiel` | Élémentaire | K, G | **Proposé** | activité, expérience | liste | `corps`, `liste` | `#materiel[ - Une pile ]` |
| Étape | `etape` | Élémentaire | K, G | **Proposé** | protocole, déroulement, activité | consigne, question, observation | `numero`, `titre`, `corps` | `#etape(1)[ Brancher... ]` |
| Observation | `observation` | Élémentaire | K, G | **Proposé** | expérience, activité | texte, tableau, schéma | `corps` | `#observation[ La lampe brille. ]` |
| Résultat | `resultat` | Élémentaire | K, G | **Proposé** | expérience | texte, tableau | `corps` | `#resultat[ ... ]` |
| Conclusion | `conclusion` | Élémentaire | K, G | **Proposé** | expérience | texte court | `corps` | `#conclusion[ ... ]` |
| Ressource numérique | `ressource-numerique` | Documentaire | tous | Existant vérifié | chapitre, atelier, fiche | type, description, lien | `titre`, `url`, `description`, `type` | `#ressource-numerique("Vidéo", "https://...")` |
| Espace sciences | `espace-sciences` | Documentaire | tous | Existant vérifié | chapitre | texte, questions | `corps` | `#espace-sciences[ ... ]` |
| Lien numérique | `lien-numerique` | Élémentaire | tous | **Proposé** | fiche, ressource | libellé, URL | `url`, `libelle` | `#lien-numerique("https://...", libelle: "Voir")` |
| Référence | `reference` | Documentaire | tous | **Proposé** | document, culture-sciences | texte | `corps` | `#reference[ Source : ... ]` |
| Ressource | `ressource` | Documentaire | tous | **Proposé** | fiche, chapitre | texte, lien | `corps` | `#ressource[ Fiche à imprimer ]` |

## 5. Évaluation, exercices et corrigés

| Nom fonctionnel | Nom technique | Type | Supports | Statut | Parents | Enfants | Paramètres | Exemple |
|---|---|---|---|---|---|---|---|---|
| Exercice | `exercice` | Évaluatif | K, G (solution G) | Existant vérifié | chapitre, module-bilan | consigne, tableau, lignes, cadre, coup-de-pouce | `titre`, `solution`, `corps` | `#exercice(titre: "Entrée ou sortie ?", solution: [...])[...]` |
| Solution | `solution` | Évaluatif | G | Existant vérifié | exercice, guide | texte | `corps` | `#solution[ ... ]` |
| Choix multiple | `choix-multiple` | Évaluatif | K, G | Existant vérifié | je-me-teste, module-bilan | liste de propositions, correction | `titres`, `solution`, `titre` | `#choix-multiple(([A], [B]), solution: [...])` |
| QCM | `qcm` | Évaluatif | K, G | **Proposé** (alias de `choix-multiple`) | je-me-teste, module-bilan | propositions, correction | `questions`, `solution`, `titre` | `#qcm(([A], [B]), solution: [...])` |
| Je me teste | `je-me-teste` | Évaluatif | tous | Existant vérifié | chapitre, module-bilan | exercices, QCM, association, complétion | `corps` | `#je-me-teste[ ... ]` |
| Je réussis | `je-reussis` | Évaluatif | tous | Existant vérifié | chapitre | questions, coup-de-pouce, lignes | `titre`, `corps` | `#je-reussis(titre: "Classer")[...]` |
| Je m’entraîne | `je-mentraine` | Évaluatif | tous | Existant vérifié | chapitre | exercices, questions, lignes | `titre`, `corps` | `#je-mentraine(titre: "Comparer")[...]` |
| Coup de pouce | `coup-de-pouce` | Pédagogique | K, G | Existant vérifié | exercice, je-reussis | texte court | `corps` | `#coup-de-pouce[ Pense au trajet... ]` |
| Corrigé | `corrige` | Évaluatif | G | Existant vérifié | module-bilan, fiche | texte, liste | `corps` | `#corrige[ ... ]` |
| Remédiation | `remediation` | Évaluatif | G | Existant vérifié | module-bilan, fiche | texte, activités | `corps` | `#remediation[ Refaire... ]` |
| Différenciation | `differenciation` | Pédagogique | G | **Proposé** | fiche-enseignant | groupes, adaptations | `corps`, `titre` | `#differenciation[ ... ]` |
| Prolongement | `prolongement` | Pédagogique | G | **Proposé** | fiche-enseignant | activité, recherche | `corps`, `titre` | `#prolongement[ ... ]` |
| Évaluation | `evaluation` | Évaluatif | G | **Proposé** | fiche-enseignant | critères, exercices, grille | `titre`, `corps` | `#evaluation[...]` |
| Association | `association` | Élémentaire | tous | Existant vérifié | je-me-teste, module-bilan | deux paires terme/définition | `terme1`, `terme2`, `definition1`, `definition2` | `#association("Entrée", "Sortie", [...], [...])` |
| Complétion | `complete` | Élémentaire | tous | Existant à améliorer (`texte` inutilisé) | je-me-teste, module-bilan | phrases à trous | `titre`, `texte`, `trous` | `#complete(titre: "Complète", trous: ("Le ___ ...",))` |
| Texte à compléter | `texte-a-completer` | Élémentaire | tous | **Proposé** (alias de `complete`) | je-me-teste, exercice | phrases à trous | `titre`, `trous` | `#texte-a-completer(titre: "Complète", trous: (...))` |
| Tableau | `tableau` | Élémentaire | tous | Existant vérifié | exercice, document, activité | cellules, en-tête | `colonnes`, `caption`, `..cellules` | `#tableau(3, [A], [B], [C])` |
| Glossaire | `glossaire` | Élémentaire / documentaire | tous | Existant vérifié | annexes | liste terme/définition | `entrees` | `#glossaire((("Bit", "..."),))` |
| Lignes | `lignes` | Élémentaire | K | Existant vérifié | exercice, je-reussis, activité | aucune | `n` | `#lignes(n: 3)` |
| Cadre | `cadre` | Élémentaire | K | Existant vérifié | activité, défi, exercice | aucune | `h` | `#cadre(h: 5cm)` |
| Case | `case` | Élémentaire | contexte | Existant vérifié | tableau, qcm | aucune | variable | `#case` |

## 6. Blocs du guide enseignant

| Nom fonctionnel | Nom technique | Type | Supports | Statut | Parents | Enfants | Paramètres | Exemple |
|---|---|---|---|---|---|---|---|---|
| Fiche enseignant | `fiche-enseignant` | Composite / pédagogique | G | **Proposé** | chapitre, dossier guide | objectifs, prérequis, compétences, déroulement, différenciation, remédiation, évaluation | `titre`, `duree`, `corps` | `#fiche-enseignant(titre: "Séance 1", duree: "45 min")[...]` |
| Objectif pédagogique | `objectif-pedagogique` | Pédagogique | G | **Proposé** | fiche-enseignant | texte, liste | `corps` | `#objectif-pedagogique[ ... ]` |
| Prérequis | `prerequis` | Pédagogique | G | **Proposé** | fiche-enseignant, module | texte, liste | `corps` | `#prerequis[ Savoir ouvrir un fichier. ]` |
| Compétences | `competences` | Pédagogique | G | **Proposé** | fiche-enseignant, module | texte, liste | `corps` | `#competences[ ... ]` |
| Déroulement | `deroulement` | Structurel / pédagogique | G | **Proposé** | fiche-enseignant | étapes, durées, consignes, questions | `titre`, `duree`, `corps` | `#deroulement(duree: "45 min")[ #etape(1)[...] ]` |
| Note enseignant | `note-enseignant` | Pédagogique | G | Existant vérifié | fiche-enseignant, chapitre | texte | `corps` | `#note-enseignant[ ... ]` |
| Corrigé | `corrige` | Évaluatif | G | Existant vérifié | module-bilan, fiche | texte | `corps` | `#corrige[ ... ]` |
| Solution | `solution` | Évaluatif | G | Existant vérifié | exercice, fiche | texte | `corps` | `#solution[ ... ]` |
| Remédiation | `remediation` | Évaluatif | G | Existant vérifié | module-bilan, fiche | texte, activité | `corps` | `#remediation[ ... ]` |
| Différenciation | `differenciation` | Pédagogique | G | **Proposé** | fiche-enseignant | texte, groupes | `corps`, `titre` | `#differenciation[ ... ]` |
| Prolongement | `prolongement` | Pédagogique | G | **Proposé** | fiche-enseignant | texte, activité | `corps`, `titre` | `#prolongement[ ... ]` |
| Évaluation | `evaluation` | Évaluatif | G | **Proposé** | fiche-enseignant | critères, grille | `titre`, `corps` | `#evaluation[ ... ]` |

## 7. Blocs élémentaires transversaux

| Nom fonctionnel | Nom technique | Type | Supports | Statut | Paramètres | Rôle |
|---|---|---|---|---|---|---|
| Titre | natif `=` / `heading` | Structurel | tous | Existant vérifié | niveau, titre, étiquette | Structure les chapitres et sections |
| Consigne | `consigne` | Élémentaire | tous | **Proposé** | `corps` | Met en valeur une consigne courte |
| Question | `question` | Élémentaire | tous | **Proposé** | `corps`, `numero` | Met en forme une question numérotée ou non |
| Document | `document` | Documentaire | tous | Existant vérifié | `titre`, `corps` | Encadré documentaire |
| Image / illustration | natif `figure(image(...))` ; alias `illustration` proposé | Élémentaire | tous | Existant natif / alias proposé | chemin, largeur, légende | Ne pas définir `image` pour ne pas masquer Typst |
| Schéma | `schema` | Élémentaire | tous | **Proposé** | `titre`, `caption`, `corps` | Encadré et légende de schéma |
| Tableau | `tableau` | Élémentaire | tous | Existant vérifié | `colonnes`, `caption`, `..cellules` | Tableau simple ou légendé |
| Lignes | `lignes` | Élémentaire | K | Existant vérifié | `n` | Lignes de réponse |
| Cadre | `cadre` | Élémentaire | K | Existant vérifié | `h` | Espace pour dessiner ou coller |
| Texte à compléter | `texte-a-completer` | Élémentaire | tous | **Proposé** | `titre`, `trous` | Alias/wrapper de `complete` |
| Schéma à compléter | `schema-a-completer` | Élémentaire | K | **Proposé** | `titre`, `h`, `corps` | Cadre légendé à compléter |
| Matériel | `materiel` | Élémentaire | K, G | **Proposé** | `corps`, `liste` | Liste du matériel |
| Étape | `etape` | Élémentaire | K, G | **Proposé** | `numero`, `titre`, `corps` | Étape de protocole ou de déroulement |
| Observation | `observation` | Élémentaire | K, G | **Proposé** | `corps` | Recueil d’observations |
| Résultat | `resultat` | Élémentaire | K, G | **Proposé** | `corps` | Résultat d’expérience |
| Conclusion | `conclusion` | Élémentaire | K, G | **Proposé** | `corps` | Conclusion locale |
| Référence | `reference` | Documentaire | tous | **Proposé** | `corps` | Source ou citation |
| Ressource | `ressource` | Documentaire | tous | **Proposé** | `corps` | Ressource complémentaire |
| Lien numérique | `lien-numerique` | Élémentaire | tous | **Proposé** | `url`, `libelle` | Lien cliquable normalisé |

## 8. Décisions de compatibilité

1. `association`, `complete`, `tableau`, `glossaire` et `ressource-numerique`
   restent visibles dans les trois supports. Toute restriction future doit être
   optionnelle et documentée.
2. Les blocs `qcm`, `texte-a-completer`, `methode`, `experience` et
   `fiche-enseignant` sont des ajouts, pas des remplacements.
3. Les paramètres `solution` restent la voie recommandée pour les corrigés
   intégrés à un exercice ou une activité.
4. Les blocs `image`, `table` et `tome` ne doivent pas être créés comme
   fonctions Typst de contenu : risque de collision avec Typst ou avec le
   gabarit.
