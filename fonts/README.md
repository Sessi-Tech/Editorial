# Polices

Déposer ici les fichiers `.ttf` / `.otf` utilisés par le projet, afin que la
compilation donne le même résultat sur toutes les machines.

Polices attendues par `lib/theme.typ` :

- **Lexend** (texte, conçue pour la lisibilité des jeunes lecteurs) – Google Fonts, licence OFL
- **DejaVu Sans Mono** (code) – souvent déjà installée sur Linux

Vérifier ce que Typst voit : `make fonts`.
Pour changer de police, modifier `police-texte` dans `lib/theme.typ`.
Si une police est introuvable, Typst émet un avertissement et utilise la suivante de la liste.
