#import "/lib/blocs.typ": *

= Découvrir les réseaux informatiques et Internet <ch-reseaux-internet>

#cours[
  Un *réseau informatique* relie plusieurs appareils pour leur permettre d’échanger des informations ou de partager des ressources, comme une imprimante. Les appareils peuvent être reliés par des câbles ou sans fil. Un réseau peut être petit, comme celui d’une maison ou d’une école, ou relier des réseaux du monde entier.
]

== Le réseau local

#cours[
  Le réseau d’une maison ou d’une école est un *réseau local*. Il peut relier des ordinateurs, des tablettes, une imprimante et un point d’accès sans fil. Tous les appareils reliés ne sont pas forcément autorisés à accéder aux mêmes fichiers : des règles et des mots de passe peuvent protéger les ressources.
]

#figure(image("../images/reseau-local.svg", width: 76%), caption: [Les appareils d’un réseau local communiquent par l’intermédiaire du routeur])

#activite(titre: "Repérer des connexions")[[Sur un dessin ou dans la salle, repère deux appareils qui peuvent être reliés au réseau local. Indique une ressource qu’ils pourraient partager.]]

== Internet et Web

#cours[
  *Internet* est un immense ensemble de réseaux reliés entre eux. Le *Web* est un service qui fonctionne grâce à Internet : il permet de consulter des pages reliées par des liens. Le courrier électronique et certains jeux en ligne utilisent aussi Internet, mais ne sont pas des pages du Web.
]

#exercice(titre: "Internet ou Web ?", solution: [
  La deuxième phrase est juste : le Web utilise Internet, qui permet aussi d’autres services.
])[
  Coche la phrase juste.
  #case Internet et le Web désignent exactement la même chose.
  #case Le Web est un service qui utilise Internet.
  #case Internet ne relie que des pages Web.
]

== Routeur, serveur et navigateur

#cours[
  Un *routeur* aide les informations à circuler entre des appareils ou des réseaux. Un *serveur* est un ordinateur qui fournit des données ou un service à d’autres appareils : il peut, par exemple, envoyer une page Web demandée. Un *navigateur* est l’application utilisée pour afficher et consulter des pages Web.
]

#astuce[
  Pour retenir : le navigateur demande une page, le serveur la fournit et le réseau transporte les informations.
]

== Le trajet d’un message

#cours[
  Quand tu envoies un message, ton appareil le transmet au réseau. Des équipements acheminent les données vers le service ou l’appareil destinataire. Celui-ci reçoit le message et peut l’afficher. Le trajet exact peut varier ; il n’est pas nécessaire de connaître tous les détails techniques pour comprendre que les données passent par plusieurs étapes.
]

#exercice(titre: "Remettre les étapes en ordre", solution: [
  1. Tu écris le message. \
  2. Tu appuies sur envoyer. \
  3. Le réseau l’achemine. \
  4. Le destinataire le reçoit.
])[
  Numérote de 1 à 4 le trajet simplifié d’un message :
  #table(columns: 2, inset: 4pt, stroke: 0.5pt + luma(180),
    [Étape], [Numéro],
    [Le destinataire le reçoit], [#lignes(n: 1)],
    [Tu écris le message], [#lignes(n: 1)],
    [Le réseau l’achemine], [#lignes(n: 1)],
    [Tu appuies sur envoyer], [#lignes(n: 1)],
  )
]

== Se connecter avec prudence

#cours[
  Utilise seulement les comptes et réseaux autorisés. Ne communique pas ton mot de passe et ne partage pas d’informations personnelles avec des inconnus. Avant d’ouvrir un lien ou de télécharger un fichier, demande conseil si tu ne sais pas d’où il vient. En cas de message inquiétant, arrête-toi et préviens un adulte de confiance.
]

#attention[
  Une adresse ou un message qui semble familier n’est pas toujours fiable. Ne réponds pas seul à une demande inhabituelle : montre-la à un adulte.
]

== Quelques services en ligne

#cours[
  La messagerie permet d’échanger des messages ; le stockage en ligne conserve des fichiers sur un service distant ; le travail partagé permet à plusieurs personnes de consulter ou modifier un document. Ces services nécessitent une connexion et doivent être utilisés selon les règles données par l’école.
]

#je-retiens[
  - Un réseau relie des appareils pour échanger des informations ou partager des ressources.
  - Internet relie des réseaux ; le Web est un des services qui l’utilisent.
  - Le routeur aide à acheminer les informations, le serveur fournit un service et le navigateur affiche le Web.
  - En ligne, je protège mes informations et je demande de l’aide en cas de doute.
]

#exercice(titre: "Défi numérique — Représenter le réseau d’une classe", solution: [
  Réponse libre. Vérifier que plusieurs appareils sont reliés, qu’un routeur ou point d’accès est identifié, et qu’une ressource (par exemple une imprimante) est partagée. Le réseau permet notamment d’échanger des informations ou d’utiliser cette ressource.
])[
  Imagine le réseau d’une classe ou d’une école. Dessine un routeur, au moins trois appareils et une ressource partagée. Relie les éléments et ajoute des légendes.
  #cadre(h: 6cm)
  Explique en une phrase ce que permet ce réseau.
  #lignes(n: 2)
]

#note-enseignant[
  Le schéma est volontairement simplifié : il représente des liens et des rôles, pas le câblage réel de l’établissement. Rappeler qu’aucun identifiant personnel ne doit apparaître dans le dessin.
]
