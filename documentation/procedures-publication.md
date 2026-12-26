# Procédures de publication et contrôle qualité

## Commandes de production

| Commande | Effet |
|---|---|
| `make` | Compile les 9 PDF (3 tomes × 3 supports) dans `build/` |
| `make tome-03` ou `make t3` | Compile les 3 PDF d’un tome |
| `make cours` | Compile le livre de cours des trois tomes |
| `make cahier` / `make guide` | Compile le support correspondant pour les trois tomes |
| `make watch T=tome-03 V=cours` | Recompile à chaque sauvegarde |
| `make PDFOPTS="--pdf-standard a-2b"` | Export PDF/A pour l’archivage |
| `make fonts` | Vérifie les polices disponibles |
| `make clean` | Supprime `build/` |

## Contrôle qualité pédagogique

Pour chaque chapitre, vérifier que :

- les objectifs et prérequis sont explicites ;
- la situation de départ est pertinente et contextualisée ;
- les questions font réellement réfléchir ;
- les activités permettent de construire les connaissances ;
- les expériences sont réalisables et sûres ;
- les explications scientifiques sont exactes ;
- la synthèse reprend les notions essentielles ;
- l’évaluation mesure les objectifs annoncés ;
- les exercices sont progressifs ;
- le défi permet un véritable réinvestissement ;
- le guide aide l’enseignant à conduire et différencier les apprentissages.

## Contrôle qualité technique

Pour chaque tome et chaque support, vérifier :

- la compilation sans erreur ni avertissement ;
- la validité des chemins d’inclusion et d’image ;
- la présence des images et ressources ;
- la cohérence des identifiants et étiquettes ;
- l’absence de pages vides involontaires ;
- la bonne gestion des sauts de page ;
- l’affichage conditionnel des blocs ;
- la présence des solutions dans les supports prévus ;
- la qualité des liens et QR codes ;
- la cohérence des sommaires et renvois ;
- la conformité de la pagination et des formats d’impression.

## Décisions éditoriales à valider avant production

1. Niveau scolaire exact de chaque tome.
2. Programmes et compétences de référence.
3. Nombre de modules et de chapitres par tome.
4. Progression des notions entre les tomes.
5. Format, pagination cible et volume de chaque support.
6. Rubriques obligatoires et facultatives.
7. Politique de corrigés dans le cours, le cahier et le guide.
8. Ressources numériques à produire et à héberger.
9. Nomenclature définitive des fonctions Typst.
10. Règles de compilation et de contrôle qualité.
