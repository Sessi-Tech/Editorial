// ---------------------------------------------------------------
// Modules et bilans de fin de module.
// ---------------------------------------------------------------
#import "styles.typ": *
#import "fonctions-communes.typ": *

// Page d’ouverture du module — « Découvrons le module »
#let module(
  n,
  titre,
  chapitres: (),
  objectifs: (),
  competences: (),
  situation: none,
  visuel: none,
  question: none,
) = {
  page(columns: 1)[
    #metadata("Module " + str(n) + " — " + titre) <module-etiquette>
    #heading(level: 1, numbering: none)[Module #n — #titre]
    #if visuel != none {
      visuel
      v(0.4cm)
    }
    #block(
      width: 100%,
      below: 10pt,
      inset: 13pt,
      radius: 5pt,
      breakable: false,
      fill: couleur-retiens.lighten(93%),
      stroke: (
        left: 3.5pt + couleur-retiens,
        top: 0.5pt + couleur-retiens.lighten(70%),
        right: 0.5pt + couleur-retiens.lighten(70%),
        bottom: 0.5pt + couleur-retiens.lighten(70%),
      ),
    )[
      #text(font: police-titre, size: 9.5pt, weight: "bold", fill: couleur-retiens)[#upper[▣ Chapitres]]
      #v(0.4em)
      #list(..chapitres)
      #v(0.8em)
      #line(length: 100%, stroke: 0.4pt + couleur-retiens.lighten(60%))
      #v(0.8em)
      #text(font: police-titre, size: 9.5pt, weight: "bold", fill: couleur-retiens)[#upper[◎ Objectifs]]
      #v(0.4em)
      #list(..objectifs)
      #if competences != () {
        v(0.8em)
        text(font: police-titre, size: 9.5pt, weight: "bold", fill: couleur-retiens)[#upper[✓ Compétences]]
        v(0.35em)
        list(..competences)
      }
    ]
    #if situation != none {
      v(0.5cm)
      situation
    }
    #if question != none {
      v(0.4cm)
      boite("Question directrice", couleur-astuce, question, pictogramme: "?")
    }
  ]
}

// Bilan de fin de module — « Je fais le point »
#let module-bilan(titre, corps) = seulement(
  ("cahier", "guide"),
  page(columns: 1)[
    #heading(level: 1, numbering: none)[Je fais le point — #titre]
    #corps
  ],
)
