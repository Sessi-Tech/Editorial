# Collection « Initiation à l’informatique au primaire » — projet Typst

Trois tomes (`tome-01` CI–CP, `tome-02` CE1–CE2, `tome-03` CM1–CM2), chacun
produisant trois PDF : livre de cours, cahier d’activités, guide de
l’enseignant (9 PDF au total). Chaque chapitre est écrit **une seule fois** ;
les blocs décident de ce qui apparaît dans chaque support.

Le référentiel pédagogique est décrit dans
`documentation/architecture/ARCHITECTURE_EDITORIALE.md` et la progression
actuellement documentée dans `documentation/progression-collection.md`.

## Installation

```
cargo install --locked typst-cli      # ou binaire depuis github.com/typst/typst/releases
make fonts                            # vérifie les polices (voir fonts/README.md)
```

## Commandes

| Commande                             | Effet                         |
| ------------------------------------ | ----------------------------- |
| `make`                               | les 9 PDF dans `build/`       |
| `make tome-03` ou `make t3`          | les 3 PDF du tome 3           |
| `make cours`                         | le livre de cours des 3 tomes |
| `make watch T=tome-03 V=cours`       | recompile à chaque sauvegarde |
| `make PDFOPTS="--pdf-standard a-2b"` | PDF/A pour l’archivage        |
| `make clean`                         | vide `build/`                 |

Le `Makefile` utilise des outils de type Unix (`find`, `sed`, `mkdir`, `rm`).
Sous Windows, exécuter les commandes `make` depuis WSL ou Git Bash avec GNU Make
installé. La compilation directe avec Typst reste possible depuis chaque point
d’entrée, avec le dossier de polices du projet.

## Arborescence

```
lib/
  blocs.typ              point d’entrée : réexporte tous les blocs
  fonctions-communes.typ boite, seulement, rubrique
  modules.typ            module, module-bilan
  chapitres.typ          ouverture, je-m-interroge, cours, je-retiens…
  activites.typ          activite, atelier-sciences, defi-scientifique…
  exercices.typ          exercice, solution, lignes, cadre, tableau…
  evaluations.typ        je-me-teste, je-reussis, corrige, remediation…
  medias.typ             ressource-numerique, espace-sciences
  styles.typ             polices, neutres, couleurs des blocs
  configurations.typ     variantes, libellés
  gabarit.typ            couverture, sommaire, chapitres, figures
documentation/           ligne éditoriale, charte, nomenclatures, conventions
ressources/              ressources partagées (images, schémas, vidéos…)
tome-01/ (idem tome-02, tome-03)
  meta.typ               titre, niveau, couleur, taille de texte, version
  contenu.typ            ordre des modules
  cours.typ cahier.typ guide.typ    points d’entrée (3 lignes chacun)
  modules/               module-01.typ… (ouverture, chapitres, bilan)
  chapitres/             un fichier par chapitre (01-xxx.typ)
  evaluations/           évaluations de fin de parcours
  ressources/images/     illustrations propres au tome
  annexes.typ            glossaire et repères (déclaré dans meta.typ)
  sorties/               sorties locales éventuelles
scripts/nouveau-chapitre.sh
build/                   PDF générés (ignoré par git)
```

## Quel bloc dans quel support

| Bloc                                                                                                    | Cours | Cahier | Guide |
| ------------------------------------------------------------------------------------------------------- | :---: | :----: | :---: |
| texte brut, `#objectifs[]`, `#situation()`, `#astuce[]`, `#attention[]`, `#activite[]`, `#mots-clefs[]` |   ✔   |   ✔    |   ✔   |
| `#ouverture[]`, `#je-m-interroge[]`, `#je-cherche[]`, `#je-me-documente[]`, `#culture-sciences[]`       |   ✔   |   ✔    |   ✔   |
| `#atelier-sciences[]`, `#defi-scientifique[]`, `#je-me-teste[]`, `#je-reussis[]`, `#je-mentraine[]`     |   ✔   |   ✔    |   ✔   |
| `#cours[]`, `#je-retiens[]`, `#je-revois[]`, `#schema-bilan[]`                                          |   ✔   |        |   ✔   |
| `#exercice[]` (numéroté 1.1, 1.2…), `#choix-multiple()`                                                 |       |   ✔    |   ✔   |
| `#solution[]`, `#corrige[]`, `#note-enseignant[]`, `#remediation[]`                                     |       |        |   ✔   |
| `#coup-de-pouce[]`                                                                                      |       |   ✔    |   ✔   |

Aides pour le cahier : `#lignes(n: 3)` (lignes de réponse), `#cadre(h: 5cm)`
(cadre à dessiner), `#case` (case à cocher). Le texte hors de `#cours[]`
apparaît partout : réserver `#cours[]` au texte qui ne doit pas figurer dans le
cahier.

## Écrire

- Nouveau chapitre :
  `scripts/nouveau-chapitre.sh tome-03 16 citoyennete "Titre du chapitre"`
  crée le fichier ; ajouter ensuite `#include "../chapitres/16-citoyennete.typ"`
  dans le module concerné (`tome-03/modules/module-0X.typ`).
- Nouveau module : créer `modules/module-0X.typ` avec `#module(...)`, les
  `#include` des chapitres et `#module-bilan(...)`, puis l’inclure dans
  `contenu.typ`.
- Image : `#figure(image("../ressources/images/fichier.svg", width: 60%), caption: [Légende])`
  (légende numérotée par chapitre et reportée dans la liste des figures).
- Tableau : `#tableau(3, caption: [Légende], [A], [B], [C], …)`.
- Renvoi : étiqueter un titre `= Titre <ch-fichiers>` puis écrire `@ch-fichiers`.
- Ne pas mettre de mise en forme en dur dans les chapitres : tout passe par
  les blocs et `lib/`.

## Documentation

- `documentation/ligne-editoriale.md`
- `documentation/progression-collection.md`
- `documentation/charte-graphique.md`
- `documentation/nomenclature-rubriques.md`
- `documentation/nomenclature-blocs.md`
- `documentation/consignes-redactionnelles.md`
- `documentation/conventions-typst.md`
- `documentation/procedures-publication.md`

## Nouvelle identité de tome

Modifier uniquement `tome-0X/meta.typ` (couleur, taille du texte, titres,
version). Les exemples de chapitres de `tome-01` et `tome-02` sont des
**modèles** à remplacer par la table des matières réelle.
