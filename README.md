# Collection « Initiation à l'informatique au primaire » — projet Typst

Trois tomes (T1 CI–CP, T2 CE1–CE2, T3 CM1–CM2), chacun produisant trois PDF :
livre de cours, cahier d'activités, guide de l'enseignant (9 PDF au total).
Chaque chapitre est écrit **une seule fois** ; les blocs décident de ce qui apparaît dans chaque PDF.

## Installation

```
cargo install --locked typst-cli      # ou binaire depuis github.com/typst/typst/releases
make fonts                            # vérifie les polices (voir fonts/README.md)
```

## Commandes

| Commande | Effet |
|---|---|
| `make` | les 9 PDF dans `build/` |
| `make t3` | les 3 PDF du tome 3 (`t1`, `t2`, `t3`) |
| `make cours` | le livre de cours des 3 tomes (`cahier`, `guide` de même) |
| `make watch T=t3-cm1-cm2 V=cours` | recompile à chaque sauvegarde |
| `make PDFOPTS="--pdf-standard a-2b"` | PDF/A pour l'archivage |
| `make clean` | vide `build/` |

## Arborescence

```
lib/theme.typ       polices, couleurs des blocs, libellés
lib/blocs.typ       blocs pédagogiques (#cours, #exercice, #solution…)
lib/gabarit.typ     page de titre, table des matières, mise en page
tomes/<tome>/
  meta.typ          titre, niveau, couleur, taille de texte, version
  contenu.typ       ordre des modules et chapitres
  chapitres/        un fichier par chapitre (01-xxx.typ)
  images/           figures du tome
  cours.typ cahier.typ guide.typ    points d'entrée (3 lignes chacun)
scripts/nouveau-chapitre.sh
build/              PDF générés (ignoré par git)
```

## Quel bloc dans quel PDF

| Bloc | Cours | Cahier | Guide |
|---|:-:|:-:|:-:|
| texte brut, `#astuce[]`, `#attention[]`, `#activite[]` | ✔ | ✔ | ✔ |
| `#cours[]`, `#je-retiens[]` | ✔ | | ✔ |
| `#exercice[]` (numéroté 1.1, 1.2…) | | ✔ | ✔ |
| `#solution[]`, `#note-enseignant[]` | | | ✔ |

Aides pour le cahier : `#lignes(n: 3)` (lignes de réponse), `#cadre(h: 5cm)` (cadre à dessiner),
`#case` (case à cocher). Le texte hors de `#cours[]` apparaît partout : réserver `#cours[]`
au texte qui ne doit pas figurer dans le cahier.

## Écrire

- Nouveau chapitre : `scripts/nouveau-chapitre.sh t3-cm1-cm2 03 programmation "Programmer avec Scratch"`
  (crée le fichier et l'ajoute à `contenu.typ`).
- Nouveau module : `#module(2, "Titre")` dans `contenu.typ`, avant ses chapitres.
- Image : `#figure(image("../images/fichier.svg", width: 60%), caption: [Légende])`
  (chemin relatif au fichier du chapitre ; préférer SVG ou PNG ≥ 300 dpi).
- Renvoi : étiqueter un titre `= Titre <ch-fichiers>` puis écrire `@ch-fichiers`.
- Ne pas mettre de mise en forme en dur dans les chapitres : tout passe par les blocs et `lib/`.

## Nouvelle identité de tome

Modifier uniquement `tomes/<tome>/meta.typ` (couleur, taille du texte, titres, version).
Les exemples de chapitres fournis sont des **modèles** à remplacer par la table des matières réelle.

## Versionnement

```
git init && git add . && git commit -m "Squelette"
git tag t3-v0.1
```

# Editorial
