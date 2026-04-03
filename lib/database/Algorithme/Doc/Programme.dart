 import 'package:learning/database/models/Docmodel.dart';
import 'package:learning/database/models/Question.dart';

List<Docmodel> Programmebaselist = [
  Docmodel(
    titre: "Du pseudocode au vrai programme",
    developpement:
        "Le pseudocode est la description logique d'un algorithme en langage naturel. "
        "Un programme est la traduction de ce pseudocode dans un langage de programmation précis. "
        "La logique reste identique — seule la syntaxe change. "
        "Maîtriser le pseudocode permet de passer à n'importe quel langage.",
    exemple:
        "Pseudocode :\nECRIRE('Entrez un nombre')\nLIRE(n)\nresultat ← n * 2\nECRIRE(resultat)\n\n"
        "En Python :\nn = int(input('Entrez un nombre'))\nresultat = n * 2\nprint(resultat)\n\n"
        "La logique est identique, seule la syntaxe diffère.",
    questions: [
      Question(
        question:
            "Un élève comprend parfaitement son pseudocode mais n'arrive pas à le coder. "
            "Quel est le problème probable ?",
        options: [
          "Il ne connaît pas encore la syntaxe du langage — la logique est là, pas la forme",
          "Son pseudocode est incorrect",
          "Le pseudocode est trop long",
          "Il a besoin d'un meilleur ordinateur",
        ],
        answerIndex: 0,
        explanation:
            "La logique et la syntaxe sont deux apprentissages distincts. "
            "Comprendre la logique est l'étape la plus importante — la syntaxe s'apprend ensuite.",
      ),
      Question(
        question:
            "Peut-on exécuter du pseudocode directement sur un ordinateur ?",
        options: [
          "Oui, tous les ordinateurs comprennent le pseudocode",
          "Oui, avec un compilateur spécial",
          "Non, le pseudocode doit être traduit dans un langage de programmation",
          "Ça dépend du système d'exploitation",
        ],
        answerIndex: 2,
        explanation:
            "Le pseudocode est un outil de réflexion pour les humains. "
            "L'ordinateur ne comprend que des langages formels avec une syntaxe précise.",
      ),
      Question(
        question:
            "Un algorithme écrit en pseudocode peut-il être traduit dans plusieurs langages ?",
        options: [
          "Non, chaque algorithme est lié à un seul langage",
          "Oui, la logique est indépendante du langage — on peut traduire vers Python, C, Java, etc.",
          "Oui, mais seulement dans deux langages maximum",
          "Non, la logique change selon le langage",
        ],
        answerIndex: 1,
        explanation:
            "L'algorithme est une abstraction. "
            "La même logique peut être traduite dans n'importe quel langage "
            "en adaptant uniquement la syntaxe.",
      ),
      Question(
        question:
            "Quelle est la première chose à vérifier quand un programme plante "
            "alors que le pseudocode était correct ?",
        options: [
          "Réécrire le pseudocode",
          "Changer de langage de programmation",
          "Redémarrer l'ordinateur",
          "Vérifier la syntaxe du programme — une erreur de traduction entre pseudocode et code",
        ],
        answerIndex: 3,
        explanation:
            "Si le pseudocode est correct et le programme plante, "
            "l'erreur est dans la traduction — syntaxe incorrecte, type mal choisi, etc.",
      ),
      Question(
        question:
            "Un élève modifie son code directement sans mettre à jour son pseudocode. "
            "Quel risque prend-il ?",
        options: [
          "Aucun, le pseudocode n'est plus utile après la traduction",
          "Son pseudocode et son code divergent — il perd la documentation de sa logique",
          "Le code deviendra incorrect",
          "Il sera plus rapide",
        ],
        answerIndex: 1,
        explanation:
            "Le pseudocode est la référence logique. "
            "Si le code diverge du pseudocode, on ne sait plus quelle version représente la vraie logique.",
      ),
    ],
  ),

  Docmodel(
    titre: "Les entrées et sorties d'un programme",
    developpement:
        "Un programme communique avec l'utilisateur via des entrées et des sorties. "
        "Une entrée est une donnée fournie par l'utilisateur (clavier, fichier, capteur). "
        "Une sortie est un résultat produit par le programme (écran, fichier, son). "
        "Un programme sans entrée ni sortie est inutile — il ne communique pas.",
    exemple:
        "Programme de calcul d'IMC :\nEntrée : poids (kg), taille (m)\n"
        "Traitement : IMC ← poids / (taille * taille)\n"
        "Sortie : afficher l'IMC et la catégorie\n\n"
        "Sans l'entrée du poids et de la taille, le calcul est impossible. "
        "Sans la sortie, l'utilisateur ne connaît jamais son IMC.",
    questions: [
      Question(
        question:
            "Un programme calcule correctement mais n'affiche rien. "
            "Est-il utile pour l'utilisateur ?",
        options: [
          "Oui, le calcul a été fait",
          "Oui, si le résultat est stocké quelque part",
          "Ça dépend du programme",
          "Non, sans sortie l'utilisateur ne peut pas utiliser le résultat",
        ],
        answerIndex: 3,
        explanation:
            "Un résultat invisible est inutile pour l'utilisateur. "
            "La sortie est l'objectif final — elle rend le programme utile.",
      ),
      Question(
        question:
            "Un programme demande 5 valeurs à l'utilisateur mais n'en utilise que 3. "
            "Les 2 demandes supplémentaires sont-elles un problème ?",
        options: [
          "Oui, demander des informations inutiles alourdit le programme et gêne l'utilisateur",
          "Non, plus d'entrées c'est mieux",
          "Non, l'ordinateur les ignorera automatiquement",
          "Oui, mais seulement si les valeurs sont de types différents",
        ],
        answerIndex: 0,
        explanation:
            "Un programme ne doit demander que ce dont il a besoin. "
            "Demander des données inutiles est un signe de mauvaise conception.",
      ),
      Question(
        question:
            "Quelle est la bonne pratique avant chaque LIRE dans un programme ?",
        options: [
          "Initialiser la variable à 0",
          "Vérifier que la variable est du bon type",
          "Afficher un message indiquant à l'utilisateur ce qu'il doit saisir",
          "Tester la connexion internet",
        ],
        answerIndex: 2,
        explanation:
            "L'utilisateur doit savoir ce qu'on lui demande. "
            "Un LIRE sans message préalable laisse l'utilisateur devant un curseur vide sans contexte.",
      ),
      Question(
        question:
            "Un programme reçoit 'abc' pour une variable de type Entier. "
            "Que se passe-t-il ?",
        options: [
          "Le programme convertit automatiquement 'abc' en entier",
          "La variable reçoit la valeur 0",
          "Le programme ignore la saisie",
          "Le programme génère une erreur car 'abc' ne peut pas être converti en entier",
        ],
        answerIndex: 3,
        explanation:
            "Un texte non numérique ne peut pas être converti en entier. "
            "C'est un cas d'entrée invalide qu'un programme robuste doit anticiper.",
      ),
      Question(
        question:
            "Pourquoi formater proprement les sorties (avec des labels et des unités) "
            "est-il important ?",
        options: [
          "Pour que l'utilisateur comprenne ce que signifie le résultat affiché",
          "Pour que le programme soit plus rapide",
          "Parce que c'est obligatoire",
          "Pour économiser de la mémoire",
        ],
        answerIndex: 0,
        explanation:
            "Afficher '75' sans contexte est inutile. "
            "'Votre IMC est : 25.3 kg/m²' est immédiatement compréhensible. "
            "Le formatage transforme un nombre en information.",
      ),
    ],
  ),

  Docmodel(
    titre: "Les expressions et calculs",
    developpement:
        "Une expression est une combinaison de valeurs, de variables et d'opérateurs "
        "qui produit une valeur. "
        "Les expressions respectent des priorités : les parenthèses en premier, "
        "ensuite la multiplication et la division, ensuite l'addition et la soustraction. "
        "Une erreur de priorité donne un résultat incorrect sans message d'erreur.",
    exemple:
        "2 + 3 * 4 = 14  (pas 20 — * avant +)\n"
        "(2 + 3) * 4 = 20  (parenthèses en premier)\n\n"
        "Calcul de prix TTC :\nprixHT ← 1000\ntva ← 0.18\n"
        "prixTTC ← prixHT + prixHT * tva    → correct : 1180\n"
        "prixTTC ← prixHT + prixHT * tva    → avec parenthèses : prixHT * (1 + tva) → aussi correct",
    questions: [
      Question(
        question:
            "Un élève calcule : moyenne ← note1 + note2 / 2. "
            "Il a deux notes : 10 et 14. Quel résultat obtient-il ?",
        options: [
          "12",
          "10 + 7 = 17",
          "17",
          "10",
        ],
        answerIndex: 1,
        explanation:
            "Sans parenthèses, la division a priorité sur l'addition. "
            "10 + 14/2 = 10 + 7 = 17. La bonne écriture est : (note1 + note2) / 2 = 12.",
      ),
      Question(
        question:
            "Comment corriger l'expression : surface ← longueur + largeur * 2 "
            "pour calculer le périmètre d'un rectangle ?",
        options: [
          "surface ← longueur + largeur * 2",
          "surface ← longueur * largeur + 2",
          "surface ← (longueur + largeur) * 2",
          "surface ← longueur * 2 + largeur",
        ],
        answerIndex: 2,
        explanation:
            "Le périmètre est 2 × (longueur + largeur). "
            "Les parenthèses forcent l'addition avant la multiplication.",
      ),
      Question(
        question:
            "Un élève divise : x ← 7 / 2 avec x de type Entier. Puis y ← x * 2. "
            "Quelle est la valeur de y ?",
        options: [
          "6",
          "7",
          "3.5",
          "14",
        ],
        answerIndex: 0,
        explanation:
            "7 / 2 = 3 (entier). 3 * 2 = 6. "
            "La perte de la décimale lors de la division entière se propage aux calculs suivants.",
      ),
      Question(
        question:
            "Peut-on utiliser une variable dans une expression avant de lui affecter une valeur ?",
        options: [
          "Oui, sa valeur sera 0",
          "Oui, l'expression sera évaluée plus tard",
          "Non, utiliser une variable non initialisée dans une expression donne un résultat imprévisible",
          "Ça dépend de l'opérateur utilisé",
        ],
        answerIndex: 2,
        explanation:
            "Une variable non initialisée contient une valeur inconnue. "
            "L'inclure dans un calcul propage cette valeur inconnue au résultat.",
      ),
      Question(
        question:
            "Un élève calcule : taux ← 18 / 100 avec deux variables Entier. "
            "taux vaut 0. Pourquoi ?",
        options: [
          "Parce que 18 < 100",
          "Parce que la division entière de 18 par 100 donne 0 — il faut utiliser des Réels",
          "Parce que le taux doit être négatif",
          "Parce qu'il faut multiplier par 100 d'abord",
        ],
        answerIndex: 1,
        explanation:
            "18 / 100 en entier = 0 (quotient de division entière). "
            "Pour obtenir 0.18, il faut déclarer taux en Réel ou écrire 18.0 / 100.",
      ),
    ],
  ),

  Docmodel(
    titre: "Tracer un programme pas à pas",
    developpement:
        "Tracer un programme, c'est simuler son exécution à la main, instruction par instruction. "
        "On maintient un tableau de suivi avec la valeur de chaque variable à chaque étape. "
        "C'est la technique fondamentale pour comprendre et déboguer un programme "
        "sans avoir besoin de l'exécuter sur un ordinateur.",
    exemple:
        "Programme :\na ← 3\nb ← 5\nc ← a + b\na ← c - a\nECRIRE(a, b, c)\n\n"
        "Trace :\nÉtape 1 : a=3\nÉtape 2 : b=5\nÉtape 3 : c=8\nÉtape 4 : a=8-3=5\n"
        "Résultat : a=5, b=5, c=8",
    questions: [
      Question(
        question:
            "Après la trace : x←2, y←x+1, x←y*2, y←x-y. "
            "Quelles sont les valeurs finales de x et y ?",
        options: [
          "x=2, y=3",
          "x=6, y=5",
          "x=4, y=3",
          "x=6, y=3",
        ],
        answerIndex: 3,
        explanation:
            "x←2. y←3. x←6. y←6-3=3. "
            "Tracer étape par étape avec le tableau : x=6, y=3.",
      ),
      Question(
        question:
            "Pendant la trace, un élève obtient un résultat différent de ce qu'il attendait. "
            "Quelle est la bonne réaction ?",
        options: [
          "Ignorer et continuer",
          "Identifier à quelle étape la valeur a divergé et corriger la logique",
          "Recommencer la trace depuis le début",
          "Accepter que le résultat soit faux",
        ],
        answerIndex: 1,
        explanation:
            "La divergence indique exactement où est l'erreur. "
            "Trouver l'étape fautive permet de corriger précisément sans toucher le reste.",
      ),
      Question(
        question:
            "Pourquoi maintenir un tableau avec toutes les variables pendant la trace ?",
        options: [
          "Pour faire du travail supplémentaire",
          "Parce que c'est une obligation",
          "Pour que la trace soit plus longue",
          "Pour ne pas perdre les valeurs intermédiaires et voir clairement l'évolution de chaque variable",
        ],
        answerIndex: 3,
        explanation:
            "Sans tableau, on perd les valeurs précédentes. "
            "Le tableau montre l'état complet du programme à chaque instant.",
      ),
      Question(
        question:
            "Un programme a 100 lignes. Doit-on tracer les 100 lignes ?",
        options: [
          "Non, on trace jusqu'au point suspect ou jusqu'à trouver l'erreur",
          "Oui, toujours tracer tout",
          "Non, on trace seulement la première et la dernière ligne",
          "Oui, sinon la trace est incomplète",
        ],
        answerIndex: 0,
        explanation:
            "La trace est un outil ciblé. "
            "On peut commencer là où on suspecte une erreur et s'arrêter quand on l'a trouvée.",
      ),
      Question(
        question:
            "Un élève trace et obtient le bon résultat final mais via un chemin inattendu. "
            "Son programme est-il correct ?",
        options: [
          "Non, si le chemin est inattendu il y a une erreur",
          "Non, le chemin doit toujours correspondre à la logique prévue",
          "Oui, si le résultat est correct pour toutes les entrées, le programme est correct",
          "Ça dépend du nombre d'instructions",
        ],
        answerIndex: 2,
        explanation:
            "Ce qui compte est que le résultat soit correct pour toutes les entrées valides. "
            "Un chemin différent n'est pas forcément un bug.",
      ),
    ],
  ),

  Docmodel(
    titre: "Les erreurs courantes en programmation",
    developpement:
        "Il existe trois types d'erreurs en programmation :\n\n"
        "1. Erreur de syntaxe : code mal écrit, le compilateur refuse de l'exécuter\n"
        "2. Erreur d'exécution : le programme démarre mais plante pendant l'exécution\n"
        "3. Erreur logique : le programme s'exécute sans erreur mais donne un mauvais résultat\n\n"
        "La plus dangereuse est l'erreur logique — elle passe inaperçue.",
    exemple:
        "Syntaxe : ECRIR('Bonjour')  ← faute de frappe, le compilateur signale une erreur\n\n"
        "Exécution : diviser par une variable qui vaut 0 → division par zéro\n\n"
        "Logique : calculer moyenne ← note1 + note2 / 2 au lieu de (note1 + note2) / 2 "
        "→ le programme tourne mais le résultat est faux",
    questions: [
      Question(
        question:
            "Un programme compile sans erreur mais affiche 17 au lieu de 12 "
            "pour la moyenne de 10 et 14. De quel type d'erreur s'agit-il ?",
        options: [
          "Erreur de syntaxe",
          "Erreur d'exécution",
          "Ce n'est pas une erreur",
          "Erreur logique — le programme tourne mais la logique est incorrecte",
        ],
        answerIndex: 3,
        explanation:
            "L'erreur logique est la plus sournoise. "
            "Le programme fonctionne — mais le résultat est faux. "
            "Seule une vérification manuelle permet de la détecter.",
      ),
      Question(
        question:
            "Quel type d'erreur est immédiatement signalé par le compilateur ?",
        options: [
          "Erreur de syntaxe",
          "Erreur logique",
          "Erreur d'exécution",
          "Toutes les erreurs sont signalées",
        ],
        answerIndex: 0,
        explanation:
            "Le compilateur vérifie la syntaxe avant d'exécuter. "
            "Les erreurs logiques et d'exécution ne sont détectées qu'à l'exécution.",
      ),
      Question(
        question:
            "Un programme divise par une variable qui peut valoir 0. "
            "À quel type d'erreur s'expose-t-il ?",
        options: [
          "Erreur de syntaxe",
          "Erreur d'exécution — division par zéro au moment où la variable vaut 0",
          "Erreur logique",
          "Aucune erreur",
        ],
        answerIndex: 1,
        explanation:
            "La division par zéro est une erreur d'exécution classique. "
            "Elle n'apparaît que quand la variable vaut effectivement 0 pendant l'exécution.",
      ),
      Question(
        question:
            "Un élève corrige toutes les erreurs de syntaxe signalées. "
            "Son programme est-il maintenant correct ?",
        options: [
          "Oui, plus d'erreurs de syntaxe = programme correct",
          "Oui, le compilateur vérifie tout",
          "Pas nécessairement — des erreurs logiques ou d'exécution peuvent encore exister",
          "Ça dépend du langage",
        ],
        answerIndex: 2,
        explanation:
            "Corriger la syntaxe ne garantit pas la correction logique. "
            "Un programme syntaxiquement parfait peut avoir une logique complètement fausse.",
      ),
      Question(
        question:
            "Quelle est la meilleure stratégie pour éviter les erreurs logiques ?",
        options: [
          "Tracer l'algorithme manuellement avant de coder",
          "Compiler souvent",
          "Utiliser un meilleur langage de programmation",
          "Écrire le moins de code possible",
        ],
        answerIndex: 0,
        explanation:
            "La trace manuelle révèle les erreurs logiques avant même d'écrire du code. "
            "C'est la protection la plus efficace contre les résultats incorrects.",
      ),
    ],
  ),

  Docmodel(
    titre: "Synthèse — Écrire un programme complet",
    developpement:
        "Écrire un programme complet suit ce processus :\n\n"
        "1. Comprendre le problème (entrée, sortie, cas limites)\n"
        "2. Écrire le pseudocode\n"
        "3. Tracer le pseudocode manuellement\n"
        "4. Corriger la logique si nécessaire\n"
        "5. Traduire en code\n"
        "6. Tester avec plusieurs cas incluant les cas limites\n\n"
        "Sauter une étape crée des bugs qui coûtent plus de temps à corriger "
        "qu'à prévenir.",
    exemple:
        "Problème : 'Lire deux entiers et afficher le plus grand.'\n\n"
        "Pseudocode :\nLIRE(a)\nLIRE(b)\nSI a > b ALORS\n  ECRIRE(a)\nSINON\n  ECRIRE(b)\nFIN SI\n\n"
        "Trace avec a=5, b=8 : 5 > 8 ? Non → affiche 8 ✓\n"
        "Trace avec a=3, b=3 : 3 > 3 ? Non → affiche 3 (les deux sont égaux, les deux valeurs conviennent) ✓",
    questions: [
      Question(
        question:
            "Un élève teste son programme uniquement avec des valeurs normales. "
            "Il ne teste pas avec des valeurs égales ni des valeurs négatives. "
            "Qu'a-t-il raté ?",
        options: [
          "Rien, les valeurs normales suffisent",
          "Il aurait dû tester avec des nombres plus grands",
          "Les tests de cas limites — son programme peut échouer sur ces cas",
          "Il aurait dû tester avec des chaînes",
        ],
        answerIndex: 2,
        explanation:
            "Les cas normaux valident le comportement habituel. "
            "Les cas limites révèlent les comportements inattendus. "
            "Un programme correctement testé couvre les deux.",
      ),
      Question(
        question:
            "À quelle étape du processus les erreurs sont-elles les moins coûteuses à corriger ?",
        options: [
          "Pendant le codage",
          "Pendant la phase de pseudocode et de trace — avant d'écrire du code",
          "Pendant le test final",
          "Après la livraison",
        ],
        answerIndex: 1,
        explanation:
            "Corriger une ligne de pseudocode prend quelques secondes. "
            "Corriger la même erreur dans du code peut prendre des heures.",
      ),
      Question(
        question:
            "Un programme est correct pour 9 tests sur 10. Est-il fini ?",
        options: [
          "Oui, 90% de réussite c'est suffisant",
          "Oui, la perfection n'est pas atteignable",
          "Ça dépend du contexte d'utilisation",
          "Non, un programme correct doit fonctionner pour tous les cas valides",
        ],
        answerIndex: 3,
        explanation:
            "Le 10ème cas qui échoue est peut-être le plus courant en production. "
            "Un programme doit fonctionner pour tous les cas de sa plage de validité.",
      ),
      Question(
        question:
            "Pourquoi tester avec les cas limites en dernier lieu dans le processus ?",
        options: [
          "Parce qu'ils sont moins importants",
          "Parce qu'on vérifie d'abord la logique principale, puis les cas extrêmes",
          "Parce qu'ils sont toujours identiques",
          "Parce que les cas limites ne cassent jamais un programme correct",
        ],
        answerIndex: 1,
        explanation:
            "On valide d'abord que la logique principale fonctionne. "
            "Ensuite on stresse le programme avec les cas extrêmes.",
      ),
      Question(
        question:
            "Un programme fonctionne parfaitement sur l'ordinateur du développeur "
            "mais pas sur un autre. Quelle pourrait être la cause ?",
        options: [
          "non géré comme variable d'entrée",
          "Le programme a des erreurs de syntaxe",
          "Les deux ordinateurs ont des systèmes d'exploitation différents",
          "Le programme dépend d'une valeur fixe ou d'un contexte local L'autre ordinateur est moins puissant",
        ],
        answerIndex: 3,
        explanation:
            "Un programme robuste ne doit pas dépendre de valeurs fixes non paramétrables. "
            "Tout ce qui peut varier d'un contexte à l'autre doit être une variable.",
      ),
    ],
  ),
];