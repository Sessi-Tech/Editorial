#!/usr/bin/env bash
# Crée un chapitre vide dans un module et l’ajoute à la fin de celui-ci.
# Usage : scripts/nouveau-chapitre.sh tome-03 16 citoyennete "Titre du chapitre"
#         scripts/nouveau-chapitre.sh t3 16 citoyennete "Titre du chapitre"
set -euo pipefail

if [ $# -ne 4 ]; then
  echo "Usage : $0 <tome> <numéro> <slug> \"Titre du chapitre\"" >&2
  exit 1
fi

tome=$1; num=$2; slug=$3; titre=$4
case "$tome" in
  t1|t1-ci-cp) tome=tome-01 ;;
  t2|t2-ce1-ce2) tome=tome-02 ;;
  t3|t3-cm1-cm2) tome=tome-03 ;;
esac

dir="$tome"
fichier="$dir/chapitres/$num-$slug.typ"

[ -d "$dir" ] || { echo "Tome introuvable : $dir" >&2; exit 1; }
[ ! -e "$fichier" ] || { echo "Existe déjà : $fichier" >&2; exit 1; }
mkdir -p "$dir/chapitres"

cat > "$fichier" <<EOF
#import "/lib/blocs.typ": *

= $titre <ch-$slug>

#ouverture(accroche: "Accroche courte.", question: "Question générale ?")[
  Présentation de la situation d’observation.
]

#je-m-interroge[
  Questions d’observation et représentations initiales.
]

#je-cherche[
  Documents, investigation et questions.
]

#je-me-documente[
  Apport documentaire pour approfondir.
]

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

#note-enseignant[
  Conseils de mise en œuvre.
]
EOF

echo "Créé : $fichier"
echo "Ajoutez-le à la fin du module concerné dans $dir/modules/ avec :"
echo "  #include \"../chapitres/$num-$slug.typ\""
