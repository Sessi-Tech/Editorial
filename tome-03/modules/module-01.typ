// Module — ouverture, chapitres et bilan.
#import "/lib/blocs.typ": *

#module(
  1,
  "Architecture, réseaux et logiciels",
  chapitres: (
    [L’ordinateur et les appareils numériques],
    [Systèmes, applications et organisation des fichiers],
    [Découvrir les réseaux informatiques et Internet],
  ),
  objectifs: (
    [Identifier les rôles des composants et des appareils],
    [Organiser et sauvegarder ses fichiers],
    [Comprendre les réseaux et naviguer avec prudence],
  ),
  competences: (
    [Décrire le fonctionnement d’un appareil numérique],
    [Classer et organiser des fichiers],
    [Adopter une connexion prudente],
  ),
  situation: [
    #situation(titre: "Le matériel de la classe")[
      Tu dois expliquer pourquoi un ordinateur fonctionne, ranger les travaux de la classe
      et mettre en place une connexion sûre. Quels mots et quels schémas te seront utiles ?
    ]
  ],
  question: [
    Comment les appareils reçoivent-ils, traitent-ils et conservent-ils les informations,
    et comment se relient-ils en sécurité ?
  ],
)
#include "../chapitres/01-ordinateur.typ"
#include "../chapitres/02-systemes-fichiers.typ"
#include "../chapitres/03-reseaux-internet.typ"

#module-bilan("Architecture, réseaux et logiciels")[
  #exercice(
    titre: "Choisir le bon outil",
    solution: [
      a) logiciel \
      b) réseau \
      c) fichier (et un espace de stockage) \
      d) appareil ou périphérique d’entrée.
    ],
  )[
    Pour chaque situation, indique si tu as surtout besoin d’un appareil, d’un logiciel, d’un fichier ou d’un réseau : \
    a) écrire un texte \
    b) envoyer un document à un camarade \
    c) conserver une photo \
    d) saisir une réponse.
    #lignes(n: 4)
  ]

  #je-me-teste[
    Vérifie que tu distingues un périphérique d’entrée d’un périphérique de sortie
    et que tu reconnais les rôles d’Internet et du Web.
    #association(
      "Entrée", "Sortie",
      "Envoie une information vers l’appareil : clavier, souris, microphone.",
      "Présente une information : écran, haut-parleur, imprimante.",
    )
    #complete(
      titre: "Complète les phrases",
      trous: (
        "Le ___ exécute les instructions ; la mémoire vive garde les informations temporairement.",
        "Le Web est un ___ qui utilise Internet.",
      ),
    )
  ]

  #corrige[
    Exercice « Choisir le bon outil » : a) logiciel ; b) réseau ; c) fichier et espace de stockage ; d) périphérique d’entrée. \
    Test : entrée = clavier, souris, microphone ; sortie = écran, haut-parleur, imprimante. \
    Complète : processeur ; service.
  ]

  #remediation[
    Refaire un classement d’images d’appareils en trois colonnes : entrée, traitement, sortie.
    Pour Internet et le Web, rappeler que le Web est l’un des services d’Internet, au même titre que le courrier électronique.
  ]
]
