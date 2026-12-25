#!/usr/bin/env bash
# Crée un chapitre vide et l’ajoute à la fin de contenu.typ du tome.
# Usage : scripts/nouveau-chapitre.sh t3-cm1-cm2 03 programmation "Programmer avec Scratch"
set -euo pipefail

if [ $# -ne 4 ]; then
  echo "Usage : $0 <tome> <numéro> <slug> \"Titre du chapitre\"" >&2
  exit 1
fi

tome=$1; num=$2; slug=$3; titre=$4
dir="tomes/$tome"
fichier="$dir/chapitres/$num-$slug.typ"

[ -d "$dir" ] || { echo "Tome introuvable : $dir" >&2; exit 1; }
[ ! -e "$fichier" ] || { echo "Existe déjà : $fichier" >&2; exit 1; }
mkdir -p "$dir/chapitres"

cat > "$fichier" <<EOF
#import "/lib/blocs.typ": *

= $titre

#cours[
  Texte du cours…
]

#je-retiens[
  L’essentiel en quelques lignes.
]

#exercice[
  Énoncé…
  #lignes(n: 2)
]
#solution[
  Corrigé…
]
EOF

echo "#include \"chapitres/$num-$slug.typ\"" >> "$dir/contenu.typ"
echo "Créé : $fichier (ajouté à $dir/contenu.typ)"
