#import "/lib/blocs.typ": *

= Découvrir les réseaux informatiques et Internet <ch-reseaux-internet>

#ouverture(
  accroche: [
    Une imprimante partagée, un message envoyé à l’autre bout du monde : tout passe par des réseaux.
  ],
  question: [
    Comment les appareils communiquent-ils entre eux, et quelle différence y a-t-il entre Internet et le Web ?
  ],
)[
  Ce chapitre t’aide à comprendre le réseau local, le rôle du routeur, du serveur et du navigateur,
  puis à adopter des usages prudents en ligne.
]

#je-revois[
  Tu sais qu’un appareil numérique reçoit, traite et conserve des informations. Tu vas voir
  comment ces informations circulent entre plusieurs appareils reliés par un réseau.
]

#mots-clefs[
  réseau informatique, réseau local, routeur, serveur, navigateur, Internet, Web,
  service en ligne, mot de passe
]

#je-m-interroge[
  - Que partagent les ordinateurs d’une salle de classe ?
  - Quand tu envoies un message, par où peut-il passer avant d’arriver ?
  - Le Web et Internet désignent-ils la même chose ?
]

#cours[
  Un *réseau informatique* relie plusieurs appareils pour leur permettre d’échanger des informations ou de partager des ressources, comme une imprimante. Les appareils peuvent être reliés par des câbles ou sans fil. Un réseau peut être petit, comme celui d’une maison ou d’une école, ou relier des réseaux du monde entier.
]

== Le réseau local

#cours[
  Le réseau d’une maison ou d’une école est un *réseau local*. Il peut relier des ordinateurs, des tablettes, une imprimante et un point d’accès sans fil. Tous les appareils reliés ne sont pas forcément autorisés à accéder aux mêmes fichiers : des règles et des mots de passe peuvent protéger les ressources.
]

#definition("Réseau local")[
  Réseau limité à un lieu, comme une maison ou une école, qui relie des appareils
  pour échanger des informations ou partager une ressource.
]

#figure(image("../ressources/images/reseau-local.svg", width: 76%), caption: [Les appareils d’un réseau local communiquent par l’intermédiaire du routeur])

#je-cherche(titre: "Repérer les rôles dans un réseau")[
  Observe le schéma du réseau local. Réponds :
  - Quels appareils peuvent envoyer une information ?
  - Quel équipement relie le réseau à l’extérieur ?
  - Quelle ressource peut être partagée sans être copiée sur chaque appareil ?
  #document(titre: "Les rôles du réseau")[
    Le routeur fait circuler les informations entre les appareils et les réseaux.
    Le serveur fournit un service ou des données. Le navigateur demande et affiche des pages Web.
  ]
]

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
  #tableau(
    2,
    caption: [Étapes du trajet d’un message],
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

#je-me-documente(titre: "Un réseau mondial")[
  Internet relie des milliers de réseaux par des câbles terrestres, des câbles sous-marins,
  des satellites et des équipements sans fil. Aucun ordinateur unique ne « contient » Internet :
  chaque message est découpé en paquets qui peuvent emprunter des chemins différents avant
  d’arriver à destination.
]

#culture-sciences[
  Le Web a été proposé au début des années 1990 par Tim Berners-Lee pour partager des documents
  entre chercheurs. Il a fallu créer des adresses, des liens et des navigateurs pour que
  tout le monde puisse consulter ces pages.
]

#le-sais-tu[
  La plupart des échanges passent par des câbles sous-marins posés au fond des océans.
  Un message peut ainsi traverser plusieurs pays avant d’atteindre son destinataire.
]

#atelier-sciences(titre: "Fabriquer un réseau de cartes")[
  Avec des étiquettes, représente un réseau local : deux ordinateurs, une tablette,
  une imprimante, un routeur et un point d’accès sans fil. Relie les éléments par des
  ficelles de deux couleurs : une couleur pour le câble, une autre pour le sans-fil.
  Ajoute une légende et explique ce que le routeur permet de faire.
]

#schema-bilan[
  - *Réseau local* : relie les appareils d’un lieu pour échanger ou partager.
  - *Internet* : ensemble mondial de réseaux reliés entre eux.
  - *Web* : service d’Internet qui permet de consulter des pages reliées par des liens.
  - *Routeur* : achemine les informations ; *serveur* : fournit un service ; *navigateur* : affiche les pages.
  - En ligne : je protège mes informations et je demande de l’aide en cas de doute.
]

#je-retiens[
  - Un réseau relie des appareils pour échanger des informations ou partager des ressources.
  - Internet relie des réseaux ; le Web est un des services qui l’utilisent.
  - Le routeur aide à acheminer les informations, le serveur fournit un service et le navigateur affiche le Web.
  - En ligne, je protège mes informations et je demande de l’aide en cas de doute.
]

#je-me-teste[
  Vérifie que tu distingues Internet, le Web et les équipements du réseau.
  #choix-multiple(
    (
      [Le Web et Internet sont exactement la même chose.],
      [Le navigateur affiche des pages Web.],
      [Un serveur peut fournir une page demandée par un navigateur.],
      [Un routeur sert seulement à imprimer des documents.],
    ),
    titre: "Choisis les affirmations exactes",
    solution: [Affirmations exactes : 2 et 3. Le Web est un service d’Internet ; le routeur achemine les informations.],
  )
  #lignes(n: 2)
]

#je-reussis(titre: "Décrire un trajet")[
  *Je comprends* : une page Web demandée par un navigateur passe par le réseau, un serveur la fournit
  et le navigateur l’affiche.
  *Je réalise* : remets dans l’ordre : le serveur envoie la page, l’élève saisit l’adresse,
  le navigateur affiche la page, le réseau achemine la demande.
  #coup-de-pouce[
    Commence par l’élève, puis suis la demande jusqu’au serveur et le retour de la page.
  ]
  #lignes(n: 3)
]

#je-mentraine(titre: "Protéger le réseau de la classe")[
  Cite deux règles qui protègent les appareils et les informations d’un réseau local.
  Explique pourquoi chacune est utile.
  #lignes(n: 3)
]

#defi-scientifique(titre: "Représenter le réseau d’une classe")[
  Imagine le réseau d’une classe ou d’une école. Dessine un routeur, au moins trois appareils
  et une ressource partagée. Relie les éléments et ajoute des légendes.
  #cadre(h: 6cm)
  Explique en une phrase ce que permet ce réseau.
  #lignes(n: 2)
]

#note-enseignant[
  Le schéma est volontairement simplifié : il représente des liens et des rôles, pas le câblage réel de l’établissement. Rappeler qu’aucun identifiant personnel ne doit apparaître dans le dessin.
]

#corrige[
  Test : 1 faux, 2 vrai, 3 vrai, 4 faux. \\
  Je réussis : l’élève saisit l’adresse → le réseau achemine la demande → le serveur envoie la page → le navigateur affiche la page. \\
  Je m’entraîne : accepter deux règles cohérentes (mot de passe, réseau autorisé, sauvegarde, demande à un adulte).
]

#remediation[
  Refaire le schéma d’un réseau local en nommant chaque élément et son rôle.
  Pour Internet et le Web, utiliser une comparaison : Internet est le réseau de routes, le Web est l’un des véhicules qui y circulent.
]
