import 'package:learning/database/models/Docmodel.dart';
import 'package:learning/database/models/Question.dart';

List<Docmodel> Cuplist = [
  Docmodel(
    titre: "Qu'est-ce que comprendre un problème ?",
    developpement:
        "Comprendre un problème, c'est savoir exactement ce qu'on te demande avant d'écrire quoi que ce soit. "
        "Un algorithme mal compris donne une solution inutile, même si le code fonctionne. "
        "La première chose à faire est donc de lire l'énoncé au moins deux fois, "
        "non pas pour chercher la solution, mais pour saisir ce qu'on te demande réellement.",
    exemple:
        "Énoncé : 'On te donne une liste de nombres. Trouve le plus grand.'\n"
        "Un élève pressé commence à trier la liste entière. "
        "Pourtant on ne demande pas de trier — on demande juste le maximum. "
        "Il a codé sans comprendre.\n\n"
        "Autre exemple : 'Vérifie si un mot est un palindrome.'\n"
        "Un élève retourne le mot et affiche le résultat au lieu de répondre "
        "par oui ou non. Il a résolu autre chose que ce qui était demandé.",
    questions: [
      Question(
        question:
            "Ton professeur te dit : 'Calcule l'âge moyen des élèves de la classe.' "
            "Tu écris un programme qui affiche tous les âges un par un. As-tu bien compris ?",
        options: [
          "Non, on demande un seul nombre : la moyenne, pas la liste des âges",
          "Oui, afficher les âges aide à calculer la moyenne",
          "Oui, c'est la même chose",
          "On ne peut pas savoir sans plus d'informations",
        ],
        answerIndex: 0,
        explanation:
            "Afficher les âges ne répond pas à la question. "
            "On demande un calcul — un seul résultat numérique. "
            "Agir sans comprendre mène à résoudre autre chose.",
      ),
      Question(
        question:
            "Tu lis un énoncé une seule fois et tu commences à coder. "
            "Ton programme fonctionne mais le résultat est faux. Quelle est la cause la plus probable ?",
        options: [
          "Un bug dans le langage de programmation",
          "L'ordinateur a fait une erreur de calcul",
          "Tu as mal compris ce qu'on te demandait dès le départ",
          "L'énoncé était mal écrit",
        ],
        answerIndex: 2,
        explanation:
            "Un programme qui tourne sans erreur mais donne un mauvais résultat "
            "est presque toujours le signe d'une mauvaise compréhension de l'énoncé.",
      ),
      Question(
        question:
            "L'énoncé dit : 'Affiche le nombre de voyelles dans un mot.' "
            "Un élève affiche toutes les voyelles du mot. A-t-il bien compris ?",
        options: [
          "Oui, c'est la même chose",
          "Non, on demande un nombre, pas une liste de lettres",
          "Oui, afficher les voyelles suffit",
          "On ne peut pas savoir",
        ],
        answerIndex: 1,
        explanation:
            "L'énoncé demande un comptage, donc un nombre entier. "
            "Afficher les lettres elles-mêmes est une réponse à une autre question.",
      ),
      Question(
        question:
            "Deux élèves lisent le même énoncé : 'Trouve le mot le plus long dans une phrase.' "
            "Élève A affiche le mot. Élève B affiche le nombre de lettres de ce mot. "
            "Qui a bien compris ?",
        options: [
          "Élève B, car la longueur est plus utile",
          "Les deux ont bien compris",
          "Aucun des deux",
          "Élève A, car on demande le mot lui-même",
        ],
        answerIndex: 3,
        explanation:
            "L'énoncé dit 'trouve le mot', donc la sortie attendue est le mot lui-même. "
            "Élève B a résolu une autre question sans s'en rendre compte.",
      ),
      Question(
        question:
            "Un élève reçoit cet énoncé : 'Dis si une liste est triée dans l'ordre croissant.' "
            "Il trie la liste et l'affiche. Qu'a-t-il fait de faux ?",
        options: [
          "Il a trié dans le mauvais ordre",
          "Il a modifié la liste au lieu de simplement vérifier si elle l'était déjà",
          "Il aurait dû afficher chaque élément séparément",
          "Rien, c'est correct",
        ],
        answerIndex: 1,
        explanation:
            "L'énoncé demande une vérification — répondre oui ou non. "
            "Pas de modification, pas d'affichage de liste. "
            "Comprendre c'est saisir ce qu'on demande, pas ce qu'on pourrait faire.",
      ),
    ],
  ),

  Docmodel(
    titre: "Identifier l'entrée",
    developpement:
        "L'entrée, c'est ce que le problème te fournit comme données de départ. "
        "Tu dois savoir précisément ce que tu reçois : un nombre, une liste, une chaîne de caractères ? "
        "Sans connaître l'entrée, tu ne sais pas sur quoi ton algorithme va travailler. "
        "Repère dans l'énoncé les mots comme 'on te donne', 'tu reçois', 'l'utilisateur saisit' — "
        "ils indiquent presque toujours l'entrée.",
    exemple:
        "Énoncé 1 : 'On te donne une liste de nombres entiers. Trouve le plus grand.'\n"
        "Entrée : une liste d'entiers. Exemple : [3, 7, 2, 9, 1]\n\n"
        "Énoncé 2 : 'L'utilisateur saisit un mot. Dis si c'est un palindrome.'\n"
        "Entrée : une chaîne de caractères. Exemple : 'radar'",
    questions: [
      Question(
        question:
            "Énoncé : 'On te donne le prix d'un article et une remise en pourcentage. "
            "Calcule le prix final.' Un élève utilise directement le prix sans tenir compte "
            "de la remise. Qu'a-t-il raté ?",
        options: [
          "Il a mal choisi son langage",
          "Il aurait dû utiliser une liste",
          "Rien, le prix seul suffit",
          "Il a identifié une seule entrée alors qu'il y en a deux",
        ],
        answerIndex: 3,
        explanation:
            "L'énoncé donne deux données : le prix ET la remise. "
            "Ignorer une entrée, c'est résoudre un problème incomplet.",
      ),
      Question(
        question:
            "Énoncé : 'L'utilisateur saisit son année de naissance. Calcule son âge.' "
            "Un élève écrit un programme qui demande aussi le mois et le jour. "
            "A-t-il bien identifié l'entrée ?",
        options: [
          "Non, l'énoncé ne donne que l'année — il ajoute des données non demandées",
          "Oui, plus d'informations c'est mieux",
          "Oui, l'âge exact nécessite le mois et le jour",
          "On ne peut pas savoir",
        ],
        answerIndex: 0,
        explanation:
            "L'entrée est uniquement ce que l'énoncé mentionne. "
            "Ajouter des données non demandées sort du cadre du problème.",
      ),
      Question(
        question:
            "Énoncé : 'On te donne une phrase. Compte le nombre de mots.' "
            "Quelle est l'entrée ?",
        options: [
          "Un nombre entier",
          "Une liste de mots",
          "Une chaîne de caractères représentant une phrase",
          "Un tableau de lettres",
        ],
        answerIndex: 2,
        explanation:
            "Une phrase est une chaîne de caractères. "
            "C'est ce que l'algorithme reçoit au départ — pas encore les mots séparés.",
      ),
      Question(
        question:
            "Deux élèves lisent : 'On te donne deux listes de nombres. "
            "Fusionne-les en une seule liste triée.' "
            "Élève A dit : l'entrée est une liste. Élève B dit : l'entrée est deux listes. "
            "Qui a raison ?",
        options: [
          "Élève A, une liste suffit",
          "Les deux ont raison",
          "Ni l'un ni l'autre",
          "Élève B, il y a bien deux listes en entrée",
        ],
        answerIndex: 3,
        explanation:
            "L'énoncé dit clairement 'deux listes'. "
            "Mal identifier le nombre d'entrées mène à un algorithme incomplet.",
      ),
      Question(
        question:
            "Énoncé : 'Affiche tous les nombres pairs entre 1 et N.' "
            "Un élève suppose que N vaut toujours 100 et code en dur cette valeur. "
            "Qu'a-t-il mal compris ?",
        options: [
          "Il n'a pas reconnu que N est une entrée variable fournie par l'utilisateur",
          "Il a mal compris ce qu'est un nombre pair",
          "Il aurait dû utiliser une liste",
          "Rien, 100 est une bonne valeur par défaut",
        ],
        answerIndex: 0,
        explanation:
            "N est une entrée — sa valeur change selon l'utilisateur. "
            "Coder une valeur fixe en dur revient à ignorer l'entrée du problème.",
      ),
    ],
  ),

  Docmodel(
    titre: "Identifier la sortie",
    developpement:
        "La sortie, c'est le résultat que ton algorithme doit produire. "
        "Elle doit correspondre exactement à ce que l'énoncé demande — ni plus, ni moins. "
        "Repère les mots comme 'affiche', 'retourne', 'calcule', 'dis si' — "
        "ils pointent vers la sortie attendue. "
        "Confondre la sortie avec autre chose est une erreur très fréquente.",
    exemple:
        "Énoncé 1 : 'Trouve le plus grand nombre dans [3, 7, 2, 9, 1].'\n"
        "Sortie : 9 — un seul entier, pas la liste triée.\n\n"
        "Énoncé 2 : 'Dis si le mot radar est un palindrome.'\n"
        "Sortie : Oui — une réponse booléenne, pas le mot retourné.",
    questions: [
      Question(
        question:
            "Énoncé : 'On te donne une liste de notes. Dis si l'élève a réussi.' "
            "Un élève retourne la moyenne calculée. A-t-il produit la bonne sortie ?",
        options: [
          "Oui, la moyenne permet de savoir s'il a réussi",
          "Non, on demande une réponse oui/non, pas un nombre",
          "Oui, c'est plus précis d'afficher la moyenne",
          "Ça dépend de la note de passage",
        ],
        answerIndex: 1,
        explanation:
            "L'énoncé dit 'dis si' — la sortie est donc une réponse booléenne. "
            "Retourner la moyenne est une étape de calcul intermédiaire, pas la sortie finale.",
      ),
      Question(
        question:
            "Énoncé : 'Trouve tous les doublons dans une liste.' "
            "Élève A retourne une liste des doublons. "
            "Élève B retourne le nombre de doublons. "
            "Qui a bien compris ?",
        options: [
          "Élève B, car compter suffit",
          "Les deux, c'est pareil",
          "Élève A, car on demande de trouver les doublons eux-mêmes",
          "Aucun des deux",
        ],
        answerIndex: 2,
        explanation:
            "'Trouve tous les doublons' signifie retourner les éléments, "
            "pas leur nombre. La sortie doit coller exactement aux mots de l'énoncé.",
      ),
      Question(
        question:
            "Énoncé : 'Calcule le périmètre d'un rectangle.' "
            "Un élève affiche aussi l'aire en bonus. Est-ce correct ?",
        options: [
          "Non, on ne demande que le périmètre — afficher l'aire sort du cadre",
          "Oui, plus d'informations c'est toujours utile",
          "Oui, si l'aire est correcte",
          "Ça dépend du professeur",
        ],
        answerIndex: 0,
        explanation:
            "La sortie doit être exactement ce qui est demandé. "
            "Ajouter des informations non demandées, même correctes, "
            "montre qu'on n'a pas bien cerné la sortie attendue.",
      ),
      Question(
        question:
            "Énoncé : 'Trie une liste de prénoms par ordre alphabétique.' "
            "Un élève retourne la liste triée. Un autre affiche juste le premier prénom. "
            "Qui a produit la bonne sortie ?",
        options: [
          "Le second, car le premier suffît",
          "Les deux sont corrects",
          "Le premier, car on demande la liste entière triée",
          "Aucun des deux",
        ],
        answerIndex: 2,
        explanation:
            "'Trie la liste' signifie retourner la liste complète dans le bon ordre. "
            "Retourner seulement le premier élément est une sortie incomplète.",
      ),
      Question(
        question:
            "Énoncé : 'Dis combien de fois la lettre e apparaît dans un mot.' "
            "Un élève affiche les positions de chaque e dans le mot. "
            "A-t-il produit la bonne sortie ?",
        options: [
          "Oui, les positions permettent de compter",
          "Non, on demande un nombre — pas les positions",
          "Oui, c'est plus précis",
          "Ça dépend du mot",
        ],
        answerIndex: 1,
        explanation:
            "'Combien de fois' attend un entier — le comptage. "
            "Les positions sont des informations différentes, non demandées.",
      ),
    ],
  ),

  Docmodel(
    titre: "Repérer les cas limites",
    developpement:
        "Les cas limites sont des situations particulières que l'énoncé ne mentionne pas toujours, "
        "mais que ton algorithme doit savoir gérer. "
        "Si tu ne les anticipes pas, ton programme risque de planter ou de donner un résultat incorrect. "
        "Pose-toi toujours ces questions : et si l'entrée est vide ? et si elle n'a qu'un seul élément ? "
        "et si les valeurs sont négatives ou toutes identiques ?",
    exemple:
        "Problème 1 : trouver le maximum dans une liste.\n"
        "Cas limite — liste vide : [] → pas de maximum, on doit le signaler.\n"
        "Cas limite — un seul élément : [5] → le maximum est 5.\n"
        "Cas limite — valeurs négatives : [-3, -7, -1] → le maximum est -1.\n\n"
        "Problème 2 : vérifier si un mot est un palindrome.\n"
        "Cas limite — mot vide : '' → on considère qu'un mot vide n'est pas un palindrome.\n"
        "Cas limite — un seul caractère : 'a' → c'est toujours un palindrome.",
    questions: [
      Question(
        question:
            "Un élève écrit un algorithme qui calcule la moyenne d'une liste. "
            "Il teste avec [10, 12, 8] et ça marche. "
            "Il soumet sans tester avec []. Que risque-t-il ?",
        options: [
          "Rien, le programme fonctionnera toujours",
          "Un résultat négatif",
          "Le programme affichera 0",
          "Une division par zéro car la liste vide a 0 éléments",
        ],
        answerIndex: 3,
        explanation:
            "La moyenne divise par le nombre d'éléments. "
            "Si la liste est vide, on divise par zéro — erreur fatale. "
            "Tester seulement les cas normaux ne suffit pas.",
      ),
      Question(
        question:
            "Algorithme : 'Retourne le deuxième plus grand nombre d'une liste.' "
            "Un élève ne teste pas avec une liste d'un seul élément. "
            "Que se passera-t-il dans ce cas ?",
        options: [
          "Il retournera 0",
          "Le programme plantera car il n'y a pas de deuxième élément",
          "Il retournera le seul élément",
          "Il retournera une liste vide",
        ],
        answerIndex: 1,
        explanation:
            "S'il n'y a qu'un élément, il n'existe pas de deuxième plus grand. "
            "Ce cas doit être détecté et géré avant tout calcul.",
      ),
      Question(
        question:
            "Énoncé : 'Calcule la somme des nombres positifs d'une liste.' "
            "Un élève reçoit [-3, -1, -7]. Son programme retourne 0. "
            "Est-ce un bug ou un comportement correct ?",
        options: [
          "C'est un bug, il devrait retourner -11",
          "C'est un bug, il devrait planter",
          "On ne peut pas savoir",
          "C'est correct, il n'y a aucun nombre positif donc la somme est 0",
        ],
        answerIndex: 3,
        explanation:
            "Si aucun nombre n'est positif, la somme est bien 0. "
            "Ce n'est pas un bug — c'est un cas limite correctement géré.",
      ),
      Question(
        question:
            "Un élève écrit un algorithme de tri. Il teste avec [5, 2, 8, 1]. "
            "Il oublie de tester avec [3, 3, 3, 3]. Quel problème peut surgir ?",
        options: [
          "Son algorithme pourrait boucler indéfiniment ou produire un résultat incorrect",
          "Aucun, les éléments identiques ne posent pas de problème",
          "Le programme affichera une liste vide",
          "Le tri sera dans le mauvais sens",
        ],
        answerIndex: 0,
        explanation:
            "Certains algorithmes de tri gèrent mal les éléments identiques. "
            "Tester ce cas limite est indispensable pour valider la robustesse.",
      ),
      Question(
        question:
            "Énoncé : 'Divise chaque nombre d'une liste par le premier élément.' "
            "Un élève reçoit [0, 4, 8]. Que doit-il faire ?",
        options: [
          "Diviser normalement, 0 est un nombre comme les autres",
          "Ignorer le premier élément et diviser par le suivant",
          "Détecter que le premier élément est 0 et signaler qu'on ne peut pas diviser par zéro",
          "Retourner une liste vide",
        ],
        answerIndex: 2,
        explanation:
            "Diviser par zéro est une erreur mathématique. "
            "Ce cas limite doit être anticipé et traité avant toute division.",
      ),
    ],
  ),

  Docmodel(
    titre: "Reformuler le problème avec ses propres mots",
    developpement:
        "C'est la dernière vérification avant de commencer à chercher une solution. "
        "Si tu peux expliquer le problème clairement sans regarder l'énoncé, "
        "c'est la preuve que tu l'as vraiment compris. "
        "Une bonne reformulation mentionne toujours trois choses : "
        "l'entrée, la sortie et les cas limites.",
    exemple:
        "Énoncé 1 : 'On te donne une liste de nombres entiers. Trouve le plus grand.'\n"
        "Reformulation : 'Je reçois une liste d'entiers. Je parcours cette liste "
        "et je retourne le plus grand. Si la liste est vide, je signale qu'il "
        "n'y a pas de résultat. Si elle a un seul élément, c'est lui le maximum.'\n\n"
        "Énoncé 2 : 'Dis si un mot donné est un palindrome.'\n"
        "Reformulation : 'Je reçois un mot. Je vérifie s'il se lit pareil "
        "dans les deux sens et je réponds oui ou non. Si le mot est vide "
        "ou a un seul caractère, je gère ces cas séparément.'",
    questions: [
      Question(
        question:
            "Un élève reformule ainsi : 'Je dois trier les nombres.' "
            "L'énoncé était : 'Trouve le plus grand nombre d'une liste.' "
            "Que révèle cette reformulation ?",
        options: [
          "Qu'il a bien compris",
          "Que sa reformulation est trop courte",
          "Qu'il manque l'entrée dans sa reformulation",
          "Qu'il a confondu la sortie — trier n'est pas la même chose que trouver le maximum",
        ],
        answerIndex: 3,
        explanation:
            "Une mauvaise reformulation révèle une mauvaise compréhension. "
            "Trier et trouver le maximum sont deux problèmes différents.",
      ),
      Question(
        question:
            "Deux élèves reformulent le même problème. "
            "Élève A : 'Je reçois une liste, je retourne le maximum.' "
            "Élève B : 'Je reçois une liste d'entiers, je retourne le plus grand. "
            "Si la liste est vide, je signale qu'il n'y a pas de résultat.' "
            "Laquelle est la meilleure reformulation ?",
        options: [
          "Élève B, car il mentionne le type de l'entrée et gère les cas limites",
          "Élève A, c'est plus simple",
          "Les deux sont équivalentes",
          "Aucune des deux n'est correcte",
        ],
        answerIndex: 0,
        explanation:
            "Une bonne reformulation couvre l'entrée précise, la sortie et les cas limites. "
            "La version de l'élève B est complète et montre une vraie compréhension.",
      ),
      Question(
        question:
            "Un élève bloque complètement quand on lui demande de reformuler "
            "un énoncé sans le regarder. Que doit-il faire ?",
        options: [
          "Commencer à coder quand même",
          "Relire l'énoncé et identifier entrée, sortie et cas limites avant de réessayer",
          "Demander la solution directement",
          "Passer à un autre problème",
        ],
        answerIndex: 1,
        explanation:
            "Bloquer sur la reformulation signifie qu'on n'a pas encore compris. "
            "Il faut revenir aux étapes précédentes, pas forcer le code.",
      ),
      Question(
        question:
            "Énoncé : 'Vérifie si tous les nombres d'une liste sont positifs.' "
            "Quelle reformulation est correcte ?",
        options: [
          "'Je reçois une liste. Je retourne tous les nombres positifs.'",
          "'Je reçois une liste. Je compte les nombres positifs.'",
          "'Je reçois une liste d'entiers. Je réponds oui si tous sont strictement supérieurs à 0, non sinon. Si la liste est vide, je réponds oui car il n'y a aucun nombre négatif.'",
          "'Je trie la liste et je vérifie le premier élément.'",
        ],
        answerIndex: 2,
        explanation:
            "La bonne reformulation identifie l'entrée, la sortie booléenne "
            "et gère le cas limite de la liste vide — qui répond oui par convention.",
      ),
      Question(
        question:
            "Un élève reformule : 'Je reçois deux nombres et je retourne leur somme.' "
            "L'énoncé était : 'Calcule la différence entre le plus grand et le plus petit de deux nombres.' "
            "Combien d'erreurs y a-t-il dans sa reformulation ?",
        options: [
          "Deux : il a dit somme au lieu de différence, et il n'a pas mentionné qu'on prend le plus grand moins le plus petit",
          "Aucune, somme et différence c'est pareil",
          "Une seule : il a dit somme au lieu de différence",
          "Trois erreurs ou plus",
        ],
        answerIndex: 0,
        explanation:
            "Il confond l'opération demandée et oublie la précision 'plus grand moins plus petit'. "
            "Une reformulation approximative mène toujours à un algorithme incorrect.",
      ),
    ],
  ),

  Docmodel(
    titre: "Synthèse — Les 4 questions à toujours poser",
    developpement:
        "Avant de résoudre n'importe quel problème algorithmique, pose-toi toujours "
        "ces 4 questions dans l'ordre. Elles forment une méthode complète et fiable "
        "qui s'applique à tous les problèmes, simples ou complexes.\n\n"
        "1. Qu'est-ce qu'on me donne ? → l'entrée\n"
        "2. Qu'est-ce qu'on attend de moi ? → la sortie\n"
        "3. Y a-t-il des cas limites à gérer ?\n"
        "4. Puis-je reformuler le problème avec mes propres mots ?",
    exemple:
        "Problème : 'On te donne une liste de prénoms. Affiche uniquement "
        "ceux qui commencent par la lettre A.'\n\n"
        "Étape 1 — Entrée : une liste de chaînes de caractères. "
        "Ex : ['Alice', 'Bob', 'Axel', 'Marie']\n"
        "Étape 2 — Sortie : une liste filtrée. Ex : ['Alice', 'Axel']\n"
        "Étape 3 — Cas limites : liste vide → retourner une liste vide. "
        "Aucun prénom ne commence par A → retourner une liste vide.\n"
        "Étape 4 — Reformulation : 'Je reçois une liste de prénoms. "
        "Je garde uniquement ceux qui commencent par A et je les retourne. "
        "Si la liste est vide ou qu'aucun prénom ne correspond, je retourne une liste vide.'",
    questions: [
      Question(
        question:
            "Un élève reçoit cet énoncé : 'Trouve la note la plus basse dans une liste de notes.' "
            "Il identifie l'entrée et la sortie mais ne pose pas la question des cas limites. "
            "Que risque-t-il si on lui donne une liste vide ?",
        options: [
          "Rien, son programme retournera 0",
          "Il retournera la moyenne",
          "Son programme plantera ou retournera une valeur incorrecte",
          "Son programme triera la liste automatiquement",
        ],
        answerIndex: 2,
        explanation:
            "Sans gérer le cas de la liste vide, l'algorithme "
            "tentera d'accéder à un élément inexistant — erreur garantie.",
      ),
      Question(
        question:
            "Énoncé : 'On te donne une liste de mots. Retourne ceux qui ont plus de 5 lettres.' "
            "Un élève applique les 4 questions. Pour la question 3, il identifie : "
            "liste vide → retourner liste vide. Aucun mot de plus de 5 lettres → retourner liste vide. "
            "A-t-il bien géré les cas limites ?",
        options: [
          "Non, il aurait dû aussi vérifier les mots avec exactement 5 lettres",
          "Oui, ses deux cas limites sont pertinents et corrects",
          "Non, une liste vide n'est pas un cas limite",
          "Non, il faut toujours au moins 3 cas limites",
        ],
        answerIndex: 1,
        explanation:
            "Les deux cas identifiés sont les plus importants ici. "
            "L'énoncé dit 'plus de 5 lettres', donc 5 lettres exactement est exclu — pas un cas limite ambigu.",
      ),
      Question(
        question:
            "Un élève saute directement à la question 4 (reformulation) "
            "sans avoir fait les questions 1, 2 et 3. "
            "Que se passera-t-il probablement ?",
        options: [
          "Sa reformulation sera parfaite car il est doué",
          "L'ordre n'a aucune importance",
          "Il ira plus vite et obtiendra le même résultat",
          "Sa reformulation sera incomplète ou incorrecte car elle repose sur une compréhension floue",
        ],
        answerIndex: 3,
        explanation:
            "La reformulation est une synthèse des 3 premières questions. "
            "Sans les avoir posées, on reformule dans le vide — erreurs assurées.",
      ),
      Question(
        question:
            "Énoncé : 'Calcule la factorielle d'un nombre entier N.' "
            "Un élève identifie : entrée = N (entier), sortie = N! (entier). "
            "Quel cas limite critique a-t-il oublié ?",
        options: [
          "N = 1",
          "N = 0, car 0! = 1 par convention et beaucoup d'algorithmes le ratent",
          "N = 100, car le résultat est trop grand",
          "Il n'a rien oublié",
        ],
        answerIndex: 1,
        explanation:
            "0! = 1 est une convention mathématique. "
            "Beaucoup d'algorithmes naïfs retournent 0 ou plantent sur ce cas. "
            "C'est un cas limite classique à toujours anticiper.",
      ),
      Question(
        question:
            "Tu reçois cet énoncé : 'On te donne une liste de températures. "
            "Dis si la température a augmenté chaque jour sans exception.' "
            "Applique les 4 questions. Quelle reformulation est la plus complète ?",
        options: [
          "est strictement supérieur au précédent, non sinon. ",
          "Si la liste est vide ou a un seul élément, je retourne oui.'",
          "'Je retourne le maximum de la liste.'",
          "'Je reçois une liste de nombres. Je retourne oui si chaque élément 'Je vérifie si les températures montent.''Je trie la liste et je vérifie si elle est dans l'ordre croissant.'",
        ],
        answerIndex: 3,
        explanation:
            "La bonne reformulation couvre l'entrée (liste de nombres), "
            "la sortie (oui/non), la logique précise (chaque élément strictement supérieur au précédent) "
            "et les cas limites (liste vide ou un seul élément). C'est la méthode complète.",
      ),
    ],
  ),
];