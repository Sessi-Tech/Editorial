# Charte graphique

## Polices

Définies dans `lib/styles.typ` et fournies dans `fonts/`.

| Usage | Variable | Police principale |
|---|---|---|
| Texte courant | `police-texte` | Lexend |
| Titres et libellés de blocs | `police-titre` | Fredoka |
| Code | `police-code` | DejaVu Sans Mono |
| Pictogrammes | `police-picto` | DejaVu Sans |

## Neutres

| Rôle | Variable | Valeur |
|---|---|---|
| Encre principale | `encre` | `#162532` |
| Encre secondaire | `encre-douce` | `#485a6b` |
| Filets et bordures | `regle` | `#d5dfe8` |
| Fonds discrets | `surface` | `#f4f8fb` |

## Couleurs sémantiques des blocs

| Rôle | Variable | Valeur |
|---|---|---|
| Synthèse et mémoire | `couleur-retiens` | `#1d5fa8` |
| Astuce et situation | `couleur-astuce` | `#ad6900` |
| Vigilance | `couleur-attention` | `#b6322c` |
| Exercices et évaluation | `couleur-exercice` | `#6943a6` |
| Corrigés et solutions | `couleur-solution` | `#1c7a4b` |
| Notes enseignant | `couleur-enseignant` | `#4a5c6b` |
| Activités et défis | `couleur-activite` | `#0b7f8c` |
| Notions et culture | `couleur-notion` | `#0f766e` |

## Identité propre à chaque tome

La couleur d’accent, la taille du texte, le titre, le sous-titre et la version
sont définis uniquement dans `<tome>/meta.typ`.

## Mise en page

- Format A4, marges et en-tête/pied communs définis dans `lib/gabarit.typ`.
- Deux colonnes par défaut pour le corps, une colonne pour les pages
  d’ouverture, le sommaire et les annexes.
- Figures et tableaux numérotés par chapitre.
- Les couleurs des blocs sont identiques dans tous les tomes et tous les
  supports.
