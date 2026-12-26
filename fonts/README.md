# Polices

Déposer ici les fichiers `.ttf` / `.otf` utilisés par le projet, afin que la
compilation donne le même résultat sur toutes les machines.

Polices utilisées par `lib/styles.typ` :

- **Fredoka**, **Lexend** et **Nunito** : titres et texte, avec fallbacks ;
- **DejaVu Sans** : fallback général et pictogrammes ;
- **DejaVu Sans Mono** : code.

Les fichiers de polices et leurs licences sont conservés dans ce dossier.
Vérifier les polices reconnues par Typst avec `typst fonts --font-path fonts`
ou `make fonts` depuis un environnement compatible avec le `Makefile`. Si une
police est introuvable, Typst peut utiliser la suivante de la liste ; traiter
les avertissements avant la publication.
