import 'package:learning/database/models/Docmodel.dart';
import 'package:learning/database/models/Question.dart';

List<Docmodel> StructureAlgolist = [
  Docmodel(
    titre: "Qu'est-ce qu'un algorithme ?",
    developpement:
        "Un algorithme est une suite d'instructions précises, ordonnées et finies "
        "qui permettent de résoudre un problème. "
        "Chaque instruction est simple et non ambiguë. "
        "Un algorithme a toujours une entrée, produit une sortie, "
        "et se termine en un nombre fini d'étapes.",
    exemple:
        "Algorithme : faire du thé\n"
        "1. Faire bouillir de l'eau\n"
        "2. Mettre un sachet de thé dans une tasse\n"
        "3. Verser l'eau bouillante\n"
        "4. Attendre 3 minutes\n"
        "5. Retirer le sachet\n"
        "6. Servir\n\n"
        "Chaque étape est précise, dans le bon ordre, et le processus se termine.",
    questions: [
      Question(
        question:
            "Un algorithme peut-il avoir une infinité d'étapes ?",
        options: [
          "Non, un algorithme doit toujours se terminer",
          "Oui, certains problèmes nécessitent une infinité d'étapes",
          "Oui, si le problème est complexe",
          "Ça dépend du langage de programmation",
        ],
        answerIndex: 0,
        explanation:
            "La finitude est une propriété fondamentale d'un algorithme. "
            "Un processus qui ne se termine pas n'est pas un algorithme.",
      ),
      Question(
        question:
            "L'instruction 'Ajouter un peu de sel' dans une recette de cuisine "
            "est-elle une bonne instruction algorithmique ?",
        options: [
          "Oui, tout le monde comprend",
          "Oui, la précision n'est pas nécessaire",
          "Non, 'un peu' est ambigu — un algorithme exige des instructions précises",
          "Ça dépend du contexte",
        ],
        answerIndex: 2,
        explanation:
            "Un algorithme exige de la précision. 'Un peu' est subjectif. "
            "Une instruction correcte serait : 'Ajouter 5 grammes de sel.'",
      ),
      Question(
        question:
            "Deux algorithmes résolvent le même problème mais l'un a 5 étapes "
            "et l'autre en a 20. Les deux sont-ils valides ?",
        options: [
          "Non, seul l'algorithme le plus court est valide",
          "Oui, plusieurs algorithmes peuvent résoudre le même problème",
          "Non, seul l'algorithme le plus long est complet",
          "Ça dépend du résultat obtenu",
        ],
        answerIndex: 1,
        explanation:
            "Il n'y a pas un seul algorithme correct pour un problème. "
            "Plusieurs solutions peuvent être valides — certaines plus efficaces que d'autres.",
      ),
      Question(
        question:
            "Un élève écrit un algorithme qui fonctionne parfois mais pas toujours. "
            "Est-ce un bon algorithme ?",
        options: [
          "Oui, s'il fonctionne la majorité du temps",
          "Oui, la perfection n'existe pas",
          "Ça dépend du problème",
          "Non, un algorithme doit produire le résultat correct pour toutes les entrées valides",
        ],
        answerIndex: 3,
        explanation:
            "Un algorithme qui échoue sur certains cas n'est pas un algorithme correct. "
            "Il doit fonctionner pour toutes les entrées dans sa plage de validité.",
      ),
      Question(
        question:
            "Quelle est la différence entre un algorithme et un programme ?",
        options: [
          "Il n'y a aucune différence",
          "Un algorithme est la logique de la solution, un programme est cette logique traduite dans un langage",
          "Un programme est plus général qu'un algorithme",
          "Un algorithme est toujours plus court qu'un programme",
        ],
        answerIndex: 1,
        explanation:
            "L'algorithme décrit quoi faire et dans quel ordre. "
            "Le programme est la traduction de cet algorithme dans un langage qu'un ordinateur peut exécuter.",
      ),
    ],
  ),

  Docmodel(
    titre: "La structure séquentielle",
    developpement:
        "La structure séquentielle est la plus simple : les instructions sont exécutées "
        "dans l'ordre où elles sont écrites, de haut en bas, une par une. "
        "L'ordre est crucial — changer l'ordre change le résultat. "
        "C'est la structure de base de tout algorithme.",
    exemple:
        "ALGORITHME calculerPrixFinal\n"
        "  prix ← 5000\n"
        "  remise ← 500\n"
        "  prixFinal ← prix - remise\n"
        "  afficher(prixFinal)\n"
        "FIN ALGORITHME\n\n"
        "Si on échange les lignes 3 et 4, on affiche prixFinal avant de le calculer.",
    questions: [
      Question(
        question:
            "Un élève déplace l'affichage du résultat avant le calcul. "
            "Que se passe-t-il ?",
        options: [
          "Le résultat s'affiche quand même correctement",
          "Le programme refuse de s'exécuter",
          "Le calcul se fait automatiquement avant l'affichage",
          "On affiche la valeur initiale de la variable avant qu'elle soit calculée",
        ],
        answerIndex: 3,
        explanation:
            "En séquentiel, l'ordinateur exécute exactement dans l'ordre écrit. "
            "Afficher avant calculer donne la valeur non initialisée ou zéro.",
      ),
      Question(
        question:
            "Quel est l'ordre correct pour calculer l'aire d'un rectangle ?\n"
            "A. aire ← longueur * largeur\n"
            "B. longueur ← 10\n"
            "C. afficher(aire)\n"
            "D. largeur ← 5",
        options: [
          "B, D, A, C",
          "A, B, C, D",
          "C, A, B, D",
          "B, A, D, C",
        ],
        answerIndex: 0,
        explanation:
            "Il faut d'abord avoir les valeurs (B et D), "
            "ensuite calculer (A), puis afficher (C). "
            "L'ordre logique est B → D → A → C.",
      ),
      Question(
        question:
            "Un programme séquentiel contient 10 instructions. "
            "L'instruction 5 produit une erreur. Qu'arrive-t-il aux instructions 6 à 10 ?",
        options: [
          "Elles s'exécutent normalement",
          "Elles s'exécutent en ignorant l'erreur",
          "Elles ne s'exécutent pas — le programme s'arrête à l'erreur",
          "Elles s'exécutent dans l'ordre inverse",
        ],
        answerIndex: 2,
        explanation:
            "En séquentiel, une erreur arrête l'exécution. "
            "Les instructions suivantes ne sont jamais atteintes.",
      ),
      Question(
        question:
            "Peut-on revenir en arrière dans une structure purement séquentielle ?",
        options: [
          "Oui, avec l'instruction 'retour'",
          "Oui, automatiquement si une instruction échoue",
          "Oui, en répétant les lignes dans le code",
          "Non, la séquence va toujours de haut en bas sans retour",
        ],
        answerIndex: 3,
        explanation:
            "La séquence est unidirectionnelle : de haut en bas. "
            "Pour répéter des instructions, on utilise les boucles.",
      ),
      Question(
        question:
            "Un élève a 3 affectations indépendantes dans son algorithme. "
            "Peut-il les écrire dans n'importe quel ordre ?",
        options: [
          "Oui, si les trois affectations sont vraiment indépendantes (aucune n'utilise le résultat d'une autre)",
          "Non, l'ordre est toujours crucial",
          "Oui, mais seulement si ce sont des entiers",
          "Non, il faut toujours respecter l'ordre alphabétique",
        ],
        answerIndex: 0,
        explanation:
            "Des instructions indépendantes peuvent être réordonnées sans changer le résultat. "
            "Mais dès qu'une dépend du résultat d'une autre, l'ordre est impératif.",
      ),
    ],
  ),

  Docmodel(
    titre: "L'en-tête et le corps d'un algorithme",
    developpement:
        "Un algorithme bien écrit suit une structure claire :\n\n"
        "1. L'en-tête : nom de l'algorithme et déclaration des variables\n"
        "2. Le début : mot-clé DEBUT ou ALGORITHME\n"
        "3. Le corps : les instructions dans l'ordre\n"
        "4. La fin : mot-clé FIN\n\n"
        "Cette structure rend l'algorithme lisible et vérifiable par n'importe qui.",
    exemple:
        "ALGORITHME calculerMoyenne\n"
        "VARIABLES\n"
        "  note1, note2 : Réel\n"
        "  moyenne : Réel\n"
        "DEBUT\n"
        "  note1 ← 14\n"
        "  note2 ← 16\n"
        "  moyenne ← (note1 + note2) / 2\n"
        "  afficher(moyenne)\n"
        "FIN",
    questions: [
      Question(
        question:
            "Un élève oublie la section VARIABLES et déclare ses variables "
            "au milieu du corps de l'algorithme. Quel problème cela crée-t-il ?",
        options: [
          "Aucun, l'emplacement ne change rien",
          "L'algorithme est plus difficile à lire — on ne sait pas d'un coup d'œil quelles variables existent",
          "Les variables ne seront pas reconnues",
          "Le programme sera plus lent",
        ],
        answerIndex: 1,
        explanation:
            "Regrouper les déclarations en en-tête permet de voir immédiatement "
            "toutes les données utilisées. Dispersées dans le corps, elles sont difficiles à retrouver.",
      ),
      Question(
        question:
            "À quoi sert le nom de l'algorithme dans l'en-tête ?",
        options: [
          "À rien, c'est optionnel",
          "À déclarer les variables",
          "À identifier ce que fait l'algorithme — une documentation minimale",
          "À définir le type de sortie",
        ],
        answerIndex: 2,
        explanation:
            "Un nom explicite indique immédiatement le but de l'algorithme. "
            "'calculerMoyenne' est plus clair que 'algo1'.",
      ),
      Question(
        question:
            "Un algorithme n'a pas de mot FIN. Est-ce un problème ?",
        options: [
          "Oui, FIN délimite clairement où s'arrête l'algorithme — son absence crée de la confusion",
          "Non, FIN est optionnel",
          "Non, le programme sait quand il est terminé",
          "Ça dépend du langage",
        ],
        answerIndex: 0,
        explanation:
            "FIN marque la frontière de l'algorithme. "
            "Sans lui, on ne sait pas où s'arrêtent les instructions.",
      ),
      Question(
        question:
            "Peut-on déclarer une variable dans la section VARIABLES "
            "sans jamais l'utiliser dans le corps ?",
        options: [
          "Non, toute variable déclarée doit être utilisée",
          "Oui, c'est une bonne pratique de réserve",
          "Oui, techniquement, mais c'est une mauvaise pratique qui encombre l'algorithme",
          "Non, ça provoque une erreur",
        ],
        answerIndex: 2,
        explanation:
            "Une variable déclarée et inutilisée est un signe de désorganisation. "
            "Elle encombre la section de déclaration sans apporter de valeur.",
      ),
      Question(
        question:
            "Un élève met des instructions de calcul dans la section VARIABLES. "
            "Est-ce correct ?",
        options: [
          "Oui, si elles initialisent les variablesOui, si les calculs sont simples",
          "VARIABLES est réservée aux déclarations — pas aux calculs",
          "Non, la section",
          "Ça dépend du type de calcul",
        ],
        answerIndex: 1,
        explanation:
            "VARIABLES = déclarations uniquement. DEBUT...FIN = instructions et calculs. "
            "Mélanger les deux rend l'algorithme illisible.",
      ),
    ],
  ),

  Docmodel(
    titre: "Lire et écrire dans un algorithme",
    developpement:
        "LIRE est l'instruction qui récupère une valeur saisie par l'utilisateur "
        "et la stocke dans une variable. "
        "ECRIRE (ou AFFICHER) est l'instruction qui affiche une valeur à l'écran. "
        "Ces deux instructions permettent à l'algorithme de communiquer avec l'utilisateur.",
    exemple:
        "ALGORITHME saluer\n"
        "VARIABLES\n"
        "  prenom : Chaîne\n"
        "DEBUT\n"
        "  ECRIRE('Quel est ton prénom ?')\n"
        "  LIRE(prenom)\n"
        "  ECRIRE('Bonjour, ', prenom)\n"
        "FIN",
    questions: [
      Question(
        question:
            "Un élève écrit LIRE avant le message demandant la saisie. "
            "Quel est le problème pour l'utilisateur ?",
        options: [
          "Aucun, l'ordre n'a pas d'importance",
          "Le programme plantera",
          "La valeur ne sera pas lue correctement",
          "L'utilisateur doit saisir sans savoir quoi — il ne voit pas la question",
        ],
        answerIndex: 3,
        explanation:
            "ECRIRE la question avant LIRE la réponse est indispensable pour l'expérience utilisateur. "
            "Saisir sans contexte est déroutant.",
      ),
      Question(
        question:
            "Après LIRE(age), que contient la variable age ?",
        options: [
          "La valeur par défaut du type",
          "La valeur tapée par l'utilisateur au moment de l'exécution",
          "Toujours 0",
          "Le texte 'age'",
        ],
        answerIndex: 1,
        explanation:
            "LIRE transfère la valeur saisie dans la variable. "
            "La variable contient exactement ce que l'utilisateur a tapé.",
      ),
      Question(
        question:
            "Un élève veut afficher : 'Votre score est : 85'. "
            "La valeur 85 est stockée dans 'score'. "
            "Quelle instruction est correcte ?",
        options: [
          "ECRIRE('Votre score est : score')",
          "LIRE('Votre score est : ', score)",
          "AFFICHER(score, 'Votre score est :')",
          "ECRIRE('Votre score est : ', score)",
        ],
        answerIndex: 3,
        explanation:
            "On sépare le texte fixe et la variable dans ECRIRE. "
            "Mettre 'score' entre guillemets afficherait le mot 'score', pas sa valeur.",
      ),
      Question(
        question:
            "Peut-on utiliser LIRE plusieurs fois dans le même algorithme ?",
        options: [
          "Oui, on peut lire autant de valeurs que nécessaire",
          "Non, un seul LIRE par algorithme",
          "Oui, mais seulement pour des variables différentes",
          "Non, les lectures multiples créent des conflits",
        ],
        answerIndex: 0,
        explanation:
            "On peut utiliser LIRE autant de fois que nécessaire. "
            "Chaque LIRE attend une saisie de l'utilisateur pour la variable spécifiée.",
      ),
      Question(
        question:
            "Un algorithme utilise ECRIRE(x) mais x n'a jamais été initialisée. "
            "Qu'affiche-t-il ?",
        options: [
          "La valeur 0",
          "Le nom 'x'",
          "Une valeur indéfinie ou une erreur",
          "Une chaîne vide",
        ],
        answerIndex: 2,
        explanation:
            "Afficher une variable non initialisée donne un résultat imprévisible. "
            "Toujours initialiser ou lire une variable avant de l'afficher.",
      ),
    ],
  ),

  Docmodel(
    titre: "Les opérateurs",
    developpement:
        "Les opérateurs permettent de manipuler les valeurs dans les calculs et les comparaisons.\n\n"
        "Opérateurs arithmétiques : +, -, *, /, MOD (modulo = reste de division)\n"
        "Opérateurs de comparaison : =, ≠, <, >, ≤, ≥\n"
        "Opérateurs logiques : ET, OU, NON\n\n"
        "Les comparaisons retournent un booléen (Vrai ou Faux).",
    exemple:
        "17 MOD 5 = 2  (17 = 3 × 5 + 2, le reste est 2)\n"
        "10 / 3 = 3.33 avec un Réel\n"
        "10 DIV 3 = 3  (division entière)\n\n"
        "Vrai ET Faux = Faux\n"
        "Vrai OU Faux = Vrai\n"
        "NON Vrai = Faux",
    questions: [
      Question(
        question:
            "Un élève calcule 15 MOD 4. Quel est le résultat ?",
        options: [
          "3.75",
          "4",
          "1",
          "3",
        ],
        answerIndex: 3,
        explanation:
            "15 = 3 × 4 + 3. Le reste de la division de 15 par 4 est 3. "
            "Le modulo donne le reste, pas le quotient.",
      ),
      Question(
        question:
            "Pour vérifier si un nombre est pair, un élève écrit : nombre MOD 2 = 0. "
            "Est-ce correct ?",
        options: [
          "Oui, un nombre est pair si son reste par 2 est 0",
          "Non, il faut diviser par 2",
          "Non, il faut utiliser nombre / 2",
          "Oui, mais seulement pour les entiers positifs",
        ],
        answerIndex: 0,
        explanation:
            "Le modulo 2 retourne 0 pour les pairs et 1 pour les impairs. "
            "C'est la méthode standard pour vérifier la parité.",
      ),
      Question(
        question:
            "Quelle est la valeur de : (5 > 3) ET (2 < 1) ?",
        options: [
          "Vrai",
          "Faux",
          "5",
          "3",
        ],
        answerIndex: 1,
        explanation:
            "5 > 3 est Vrai. 2 < 1 est Faux. "
            "Vrai ET Faux = Faux. Le ET n'est Vrai que si les deux conditions sont Vraies.",
      ),
      Question(
        question:
            "Un élève divise deux entiers et stocke le résultat dans un Entier. "
            "Il calcule 7 / 2. Quelle valeur obtiendra-t-il ?",
        options: [
          "3.5",
          "4",
          "3",
          "Une erreur",
        ],
        answerIndex: 2,
        explanation:
            "La division entière tronque la partie décimale. "
            "7 / 2 = 3 dans une division entière. Pour obtenir 3.5, il faut utiliser un Réel.",
      ),
      Question(
        question:
            "Quelle est la valeur de : NON (3 > 5) OU (4 = 4) ?",
        options: [
          "Vrai",
          "Faux",
          "NON",
          "3",
        ],
        answerIndex: 0,
        explanation:
            "3 > 5 est Faux. NON Faux = Vrai. 4 = 4 est Vrai. "
            "Vrai OU Vrai = Vrai.",
      ),
    ],
  ),

  Docmodel(
    titre: "Synthèse — Structure complète d'un algorithme",
    developpement:
        "Un algorithme complet et bien structuré contient :\n\n"
        "1. Un en-tête avec un nom explicite\n"
        "2. Une section VARIABLES avec toutes les déclarations\n"
        "3. Un DEBUT et un FIN clairement marqués\n"
        "4. Des instructions séquentielles dans le bon ordre\n"
        "5. Des LIRE pour les entrées et des ECRIRE pour les sorties\n"
        "6. Des opérations correctement typées",
    exemple:
        "ALGORITHME calculerRemise\n"
        "VARIABLES\n"
        "  prix : Réel\n"
        "  tauxRemise : Réel\n"
        "  remise : Réel\n"
        "  prixFinal : Réel\n"
        "DEBUT\n"
        "  ECRIRE('Entrez le prix : ')\n"
        "  LIRE(prix)\n"
        "  ECRIRE('Entrez le taux de remise (%) : ')\n"
        "  LIRE(tauxRemise)\n"
        "  remise ← prix * tauxRemise / 100\n"
        "  prixFinal ← prix - remise\n"
        "  ECRIRE('Prix final : ', prixFinal)\n"
        "FIN",
    questions: [
      Question(
        question:
            "Dans l'exemple ci-dessus, si on supprime la ligne 'remise ← prix * tauxRemise / 100', "
            "que se passe-t-il au calcul de prixFinal ?",
        options: [
          "prixFinal sera calculé quand même",
          "Le programme s'arrêtera à la déclaration de remise",
          "prixFinal utilisera une valeur indéfinie pour remise — résultat incorrect",
          "remise sera automatiquement calculé",
        ],
        answerIndex: 2,
        explanation:
            "remise est utilisée dans prixFinal. Si elle n'est jamais calculée, "
            "elle contient une valeur indéfinie — le résultat de prixFinal sera faux.",
      ),
      Question(
        question:
            "Un élève oublie d'écrire ECRIRE('Prix final : ', prixFinal) à la fin. "
            "L'algorithme calcule-t-il quand même le prix final ?",
        options: [
          "Non, sans ECRIRE le calcul ne se fait pas",
          "Oui, le calcul se fait — mais l'utilisateur ne voit jamais le résultat",
          "Non, le programme plantera",
          "Oui, et le résultat s'affiche automatiquement",
        ],
        answerIndex: 1,
        explanation:
            "Le calcul et l'affichage sont deux choses distinctes. "
            "On peut calculer sans afficher — mais l'utilisateur ne verra jamais le résultat.",
      ),
      Question(
        question:
            "Quel est l'ordre obligatoire des sections dans un algorithme bien structuré ?",
        options: [
          "DEBUT, VARIABLES, instructions, FIN",
          "VARIABLES, nom, DEBUT, FIN, instructions",
          "Instructions, VARIABLES, DEBUT, FIN",
          "Nom/En-tête, VARIABLES, DEBUT, instructions, FIN",
        ],
        answerIndex: 3,
        explanation:
            "L'en-tête identifie, VARIABLES déclare, "
            "DEBUT...FIN encadre les instructions. Cet ordre garantit la lisibilité.",
      ),
      Question(
        question:
            "Un algorithme calcule correctement mais utilise des noms de variables "
            "comme a, b, c, d. "
            "Un autre utilise prix, taux, remise, prixFinal. "
            "Lequel est meilleur et pourquoi ?",
        options: [
          "Le premier, les noms courts sont plus rapides à écrire",
          "Le second, les noms explicites rendent le code compréhensible sans commentaires",
          "Les deux sont équivalents",
          "Le premier, les noms longs ralentissent l'exécution",
        ],
        answerIndex: 1,
        explanation:
            "Des noms explicites éliminent le besoin de commentaires. "
            "'prixFinal' dit exactement ce que contient la variable — 'a' ne dit rien.",
      ),
      Question(
        question:
            "Un algorithmicien doit-il tester son algorithme avant de le considérer terminé ?",
        options: [
          "Non, si la logique est correcte le test est inutile",
          "Non, l'ordinateur détecte les erreurs automatiquement",
          "Oui, mais seulement pour les algorithmes complexes",
          "Oui, tracer l'algorithme manuellement avec des exemples est indispensable",
        ],
        answerIndex: 3,
        explanation:
            "Même un algorithme logiquement correct peut avoir des erreurs de calcul. "
            "La trace manuelle avec des exemples est la validation indispensable.",
      ),
    ],
  ),
];