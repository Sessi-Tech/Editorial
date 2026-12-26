# Documentation du projet

Ce dossier rassemble les règles de conception, d’écriture et de publication.
En cas de divergence, le code décrit ce qui est implémenté ; les documents
normatifs ci-dessous décrivent ce qui doit guider les prochains changements.

## Références normatives

- `architecture/ARCHITECTURE_EDITORIALE.md` — principes et parcours
  pédagogiques, rôle des supports et décisions éditoriales ;
- `progression-collection.md` — niveaux, état des tomes et progression prévue ;
- `architecture/MATRICE_SUPPORTS.md` — visibilité cible des blocs par support ;
- `nomenclature-rubriques.md` et `nomenclature-blocs.md` — libellés et API
  publique des blocs ;
- `consignes-redactionnelles.md` — règles de rédaction et de contrôle ;
- `charte-graphique.md` — règles visuelles ;
- `conventions-typst.md` — conventions de source Typst ;
- `procedures-publication.md` — compilation et contrôle qualité.

## Documents de diagnostic et de conception

Les fichiers `architecture/AUDIT_ARCHITECTURE.md`,
`architecture/CATALOGUE_BLOCS.md`, `architecture/GUIDE_UTILISATION.md` et
`architecture/HIERARCHIE_BLOCS.md` sont des documents d’analyse ou de conception.
Ils peuvent contenir des propositions non implémentées : ne pas les traiter comme
une API disponible sans vérification dans `lib/`.

## État éditorial

- `tome-03/` contient actuellement 15 chapitres assemblés en quatre modules ;
  la relecture pédagogique et la validation des PDF restent nécessaires.
- `tome-01/` et `tome-02/` sont des gabarits avec un chapitre modèle, pas des
  manuels complets.
- Les décisions de programme, de niveau et de droits des ressources doivent
  être validées avant publication.
